"""Phase A7 (part 1): headless preview renders (matplotlib Agg) from the exported STL/STEP files."""
from __future__ import annotations

import sys
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")
import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import trimesh
from matplotlib.colors import to_rgb
from mpl_toolkits.mplot3d.art3d import Poly3DCollection

from ai_cad.exporters.io import export_stl, step_shape
from ai_cad.params import load_config
from ai_cad.models.enclosure import build_base, build_lid, build_pcb_mock

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "outputs"
PRE = OUT / "previews"
PRE.mkdir(parents=True, exist_ok=True)
cfg = load_config(ROOT / "configs" / "enclosure.yaml")

COL = {"base": "#3f7fbf", "pcb": "#2e9d4a", "lid": "#e8a33d"}


def load(path):
    m = trimesh.load(str(path), force="mesh")
    return m


def tmp_mesh(shape, name):
    p = PRE / f"_{name}.stl"
    export_stl(shape, p)
    m = load(p)
    p.unlink()
    return m


def _camera(elev, azim):
    e, a = np.radians(elev), np.radians(azim)
    d = np.array([np.cos(e) * np.cos(a), np.cos(e) * np.sin(a), np.sin(e)])  # direction from target to camera
    h = np.array([np.cos(a), np.sin(a), 0.0])
    up = np.array([0, 0, 1.0]) if abs(np.sin(e)) < 0.999 else (-h if elev > 0 else h)  # top view: screen-up = far side
    right = np.cross(up, d); right /= np.linalg.norm(right)
    up = np.cross(d, right)
    return d, right, up


def render(parts, fname, elev, azim, title, ortho=True, size=(8, 7), dpi=130, px=1000):
    """Software z-buffer rasteriser (no GL/X needed). Orthographic camera, Lambert shading."""
    d, right, up = _camera(elev, azim)
    allv = np.vstack([m.vertices for m, _, _ in parts])
    ctr = (allv.min(0) + allv.max(0)) / 2
    uv = (allv - ctr)
    ru, uu = uv.dot(right), uv.dot(up)
    half = max(np.abs(ru).max(), np.abs(uu).max()) * 1.08
    W = H = px
    scale = W / (2 * half)
    zbuf = np.full((H, W), -np.inf)
    img = np.ones((H, W, 3))
    light = np.array([0.3, -0.4, 0.85]); light /= np.linalg.norm(light)
    headlight = d
    for mesh, color, alpha in parts:
        tri = mesh.triangles - ctr
        sx = tri.dot(right) * scale + W / 2
        sy = H / 2 - tri.dot(up) * scale
        sz = tri.dot(d)
        n = mesh.face_normals
        shade = 0.35 + 0.35 * np.clip(n.dot(light), 0, 1) + 0.3 * np.abs(n.dot(headlight))
        base = np.array(to_rgb(color))
        for i in range(len(tri)):
            if abs(n[i].dot(d)) < 1e-9:
                continue
            x, y, z = sx[i], sy[i], sz[i]
            x0, x1 = int(max(np.floor(x.min()), 0)), int(min(np.ceil(x.max()), W - 1))
            y0, y1 = int(max(np.floor(y.min()), 0)), int(min(np.ceil(y.max()), H - 1))
            if x1 < x0 or y1 < y0:
                continue
            xs, ys = np.meshgrid(np.arange(x0, x1 + 1) + 0.5, np.arange(y0, y1 + 1) + 0.5)
            den = (y[1] - y[2]) * (x[0] - x[2]) + (x[2] - x[1]) * (y[0] - y[2])
            if abs(den) < 1e-12:
                continue
            l0 = ((y[1] - y[2]) * (xs - x[2]) + (x[2] - x[1]) * (ys - y[2])) / den
            l1 = ((y[2] - y[0]) * (xs - x[2]) + (x[0] - x[2]) * (ys - y[2])) / den
            l2 = 1 - l0 - l1
            m = (l0 >= -1e-6) & (l1 >= -1e-6) & (l2 >= -1e-6)
            if not m.any():
                continue
            zz = l0 * z[0] + l1 * z[1] + l2 * z[2]
            sub = zbuf[y0:y1 + 1, x0:x1 + 1]
            upd = m & (zz > sub)
            if not upd.any():
                continue
            sub[upd] = zz[upd]
            col = np.clip(base * shade[i], 0, 1)
            region = img[y0:y1 + 1, x0:x1 + 1]
            region[upd] = col if alpha >= 1 else region[upd] * (1 - alpha) + col * alpha
    fig = plt.figure(figsize=(size[0], size[0] * 0.95), dpi=dpi)
    ax = fig.add_subplot(111)
    ax.imshow(img, extent=(-half, half, -half, half))
    ax.set_title(title, fontsize=10)
    ax.set_xlabel(f"screen right (mm) - view elev {elev} deg azim {azim} deg")
    ax.set_ylabel("screen up (mm)")
    fig.tight_layout()
    fig.savefig(PRE / fname)
    plt.close(fig)
    print("wrote", PRE / fname)


base = load(OUT / "base.stl")
pcb = load(OUT / "pcb_mock.stl")
lid_asm = tmp_mesh(step_shape(OUT / "lid_assembly_pose.step"), "lid_asm")

asm = [(base, COL["base"], 1.0), (pcb, COL["pcb"], 1.0), (lid_asm, COL["lid"], 1.0)]
render(asm, "assembly_iso.png", 28, -55, "Assembly (isometric) - mock PCB, sample dimensions")
render([(base, COL["base"], 1.0), (pcb, COL["pcb"], 1.0), (lid_asm, COL["lid"], 0.35)], "assembly_iso_transparent_lid.png", 35, -55, "Assembly, lid 35 % opaque")

gap = 25.0
explode = [(base, COL["base"], 1.0),
           (pcb.copy().apply_translation((0, 0, gap)), COL["pcb"], 1.0),
           (lid_asm.copy().apply_translation((0, 0, 2 * gap + 10)), COL["lid"], 1.0)]
render(explode, "exploded_iso.png", 22, -55, "Exploded view (Z offsets 25 / 60 mm)", size=(8, 9))

render(asm, "top_view.png", 90, -90, "Top view (lid on)")
render([(base, COL["base"], 1.0), (pcb, COL["pcb"], 1.0)], "top_view_lid_removed.png", 90, -90, "Top view, lid removed (PCB on standoffs)")
render(asm, "side_front_view.png", 0, -90, "Front view (-Y side, USB opening visible)")
render(asm, "side_right_view.png", 0, 0, "Right side view (+X)")

# sections: cut each part with a plane, cap, and render
def cut(mesh, origin, normal):
    return mesh.slice_plane(origin, normal, cap=True)

sec_y = [(cut(m, (0, 0, 0), (0, 1, 0)), c, 1.0) for m, c in ((base, COL["base"]), (pcb, COL["pcb"]), (lid_asm, COL["lid"]))]
render(sec_y, "section_y0.png", 12, -75, "Section through Y=0 (looking from -Y)", ortho=True)
sec_z = [(cut(base, (0, 0, 14), (0, 0, -1)), COL["base"], 1.0), (cut(pcb, (0, 0, 14), (0, 0, -1)), COL["pcb"], 1.0)]
render(sec_z, "section_z14.png", 90, -90, "Section at Z=14 mm (top-down), lid removed")
print("done")
