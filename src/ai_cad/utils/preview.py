"""Headless preview rendering (software rasteriser on matplotlib Agg; no GL/display needed)."""
from __future__ import annotations

import warnings
from pathlib import Path
from typing import Optional, Sequence

import numpy as np
import trimesh
from matplotlib.colors import to_rgb

PALETTE = ["#3f7fbf", "#2e9d4a", "#e8a33d", "#b04a8f", "#4aa8b0", "#8a6d3b"]


def _camera(elev, azim):
    e, a = np.radians(elev), np.radians(azim)
    d = np.array([np.cos(e) * np.cos(a), np.cos(e) * np.sin(a), np.sin(e)])  # direction from target to camera
    h = np.array([np.cos(a), np.sin(a), 0.0])
    up = np.array([0, 0, 1.0]) if abs(np.sin(e)) < 0.999 else (-h if elev > 0 else h)  # top view: screen-up = far side
    right = np.cross(up, d); right /= np.linalg.norm(right)
    up = np.cross(d, right)
    return d, right, up


def _raster(parts, elev, azim, px=800):
    """Software z-buffer rasteriser (no GL/X needed). Orthographic camera, Lambert shading. Returns (image, half-extent)."""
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
        per_face = isinstance(color, np.ndarray)
        base = color if per_face else np.array(to_rgb(color))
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
            col = np.clip((base[i] if per_face else base) * shade[i], 0, 1)
            region = img[y0:y1 + 1, x0:x1 + 1]
            region[upd] = col if alpha >= 1 else region[upd] * (1 - alpha) + col * alpha
    return img, half


def render_png(parts: Sequence[tuple[trimesh.Trimesh, "str | np.ndarray", float]], path: str | Path, elev: float = 28, azim: float = -55, title: str = "",
               px: int = 800, colorbar: Optional[tuple[float, float, str, str]] = None) -> Path:
    """Render [(mesh, color, alpha)] to a PNG file (orthographic). `color` may be an (n_faces, 3) RGB array.
    `colorbar=(vmin, vmax, cmap_name, label)` adds a colour bar for per-face colour maps."""
    warnings.filterwarnings("ignore")
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    img, half = _raster(parts, elev, azim, px)
    fig = plt.figure(figsize=(7, 6.6), dpi=110)
    ax = fig.add_subplot(111)
    ax.imshow(img, extent=(-half, half, -half, half))
    if colorbar:
        import matplotlib.cm as cm
        from matplotlib.colors import Normalize
        sm = cm.ScalarMappable(norm=Normalize(colorbar[0], colorbar[1]), cmap=colorbar[2])
        fig.colorbar(sm, ax=ax, label=colorbar[3], shrink=0.7)
    ax.set_title(title, fontsize=10)
    ax.set_xlabel(f"screen right (mm) - elev {elev} azim {azim}")
    ax.set_ylabel("screen up (mm)")
    fig.tight_layout()
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(path)
    plt.close(fig)
    return path


def render_stl_files(stls: Sequence[str | Path], out_dir: str | Path, prefix: str = "preview", views=((28, -55, "iso"), (90, -90, "top"), (0, -90, "front"))) -> list[Path]:
    """Render each requested view of all given STL meshes (shown at their own coordinates, coloured per file)."""
    meshes = [trimesh.load(str(p), force="mesh") for p in stls]
    parts = [(m, PALETTE[i % len(PALETTE)], 1.0) for i, m in enumerate(meshes)]
    return [render_png(parts, Path(out_dir) / f"{prefix}_{name}.png", e, a, f"{prefix} ({name})") for e, a, name in views]
