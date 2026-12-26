"""Multi-part assembly with explicit coordinate systems.

Three coordinate systems are kept apart on purpose:
  * part coordinates     - original coordinates of `Part.geometry`, `Part.ref_points`, `Part.frames`
  * assembly coordinates - global; an `Instance` maps part -> assembly through its `Placement`
  * print coordinates    - `to_print_pose()` lays a part on the bed; NEVER used for assembly or interference checks
"""
from __future__ import annotations

import csv
import io
import math
from dataclasses import dataclass, field
from typing import Optional, Sequence

import cadquery as cq
import numpy as np

from ..core.geometry import Geometry, Vec3, vec3
from ..core.types import Frame, Part
from ..errors import AssemblyError, ParameterError


# --------------------------------------------------------------------------- placement
def _rot_x(a):
    c, s = math.cos(a), math.sin(a)
    return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])


def _rot_y(a):
    c, s = math.cos(a), math.sin(a)
    return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])


def _rot_z(a):
    c, s = math.cos(a), math.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])


@dataclass(frozen=True)
class Placement:
    """Rigid transform part -> parent: p' = R p + t (R orthonormal, right-handed)."""

    R: tuple = ((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0))
    t: Vec3 = (0.0, 0.0, 0.0)

    def __post_init__(self):
        R = np.array(self.R, dtype=float)
        if R.shape != (3, 3) or not np.allclose(R @ R.T, np.eye(3), atol=1e-6) or np.linalg.det(R) < 0.999:
            raise ParameterError("Placement rotation must be a proper rotation matrix")
        vec3(self.t, "translation")

    @staticmethod
    def from_euler(translation: Sequence[float] = (0, 0, 0), rotation_deg: Sequence[float] = (0, 0, 0)) -> "Placement":
        """Rotate about X, then Y, then Z (global axes through the part origin), then translate."""
        rx, ry, rz = (math.radians(a) for a in rotation_deg)
        R = _rot_z(rz) @ _rot_y(ry) @ _rot_x(rx)
        return Placement(tuple(map(tuple, R.tolist())), vec3(translation, "translation"))

    @property
    def matrix(self) -> np.ndarray:
        m = np.eye(4)
        m[:3, :3] = np.array(self.R)
        m[:3, 3] = self.t
        return m

    def point(self, p: Sequence[float]) -> Vec3:
        v = np.array(self.R) @ np.array(p, dtype=float) + np.array(self.t)
        return tuple(float(c) for c in v)  # type: ignore[return-value]

    def direction(self, d: Sequence[float]) -> Vec3:
        v = np.array(self.R) @ np.array(d, dtype=float)
        return tuple(float(c) for c in v)  # type: ignore[return-value]

    def then(self, other: "Placement") -> "Placement":
        """self followed by `other` (apply self first)."""
        R = np.array(other.R) @ np.array(self.R)
        t = np.array(other.R) @ np.array(self.t) + np.array(other.t)
        return Placement(tuple(map(tuple, R.tolist())), tuple(float(c) for c in t))  # type: ignore[arg-type]

    def apply(self, g: Geometry) -> Geometry:
        m = self.matrix
        if np.allclose(m, np.eye(4)):
            return g
        from OCP.gp import gp_Trsf
        trsf = gp_Trsf()
        trsf.SetValues(*[float(m[r, c]) for r in range(3) for c in range(4)])
        return Geometry(g.shape.moved(cq.Location(trsf)))


def frame_matrix(f: Frame) -> np.ndarray:
    z = np.array(f.z_dir, dtype=float)
    x = np.array(f.x_dir, dtype=float)
    z /= np.linalg.norm(z)
    x = x - z * (x @ z)
    n = np.linalg.norm(x)
    if n < 1e-9:
        raise AssemblyError("frame x_dir is parallel to z_dir")
    x /= n
    y = np.cross(z, x)
    return np.column_stack([x, y, z])


# --------------------------------------------------------------------------- instances
@dataclass
class Instance:
    name: str
    part: Part
    placement: Placement = field(default_factory=Placement)
    fixed: bool = False

    def geometry(self) -> Geometry:
        """Assembly-coordinate geometry (uses part.geometry, never the print pose)."""
        return self.placement.apply(self.part.geometry)

    def ref_point(self, name: str) -> Vec3:
        if name not in self.part.ref_points:
            raise AssemblyError(f"part {self.part.name!r} has no reference point {name!r}; known: {sorted(self.part.ref_points)}")
        return self.placement.point(self.part.ref_points[name])

    def frame(self, name: str) -> Frame:
        if name not in self.part.frames:
            raise AssemblyError(f"part {self.part.name!r} has no frame {name!r}; known: {sorted(self.part.frames)}")
        f = self.part.frames[name]
        return Frame(self.placement.point(f.origin), self.placement.direction(f.x_dir), self.placement.direction(f.z_dir))


@dataclass
class Constraint:
    """Declarative design constraint, evaluated by `Assembly.check_constraints()` (no solver)."""

    kind: str  # no_interference | min_gap | max_distance | coincident_frames
    a: str
    b: str
    value: float = 0.0
    frame_a: str = ""
    frame_b: str = ""
    description: str = ""


class Assembly:
    def __init__(self, name: str = "assembly"):
        self.name = name
        self.instances: dict[str, Instance] = {}
        self.constraints: list[Constraint] = []

    # ---- building
    def add(self, part: Part, name: Optional[str] = None, translation: Sequence[float] = (0, 0, 0),
            rotation_deg: Sequence[float] = (0, 0, 0), placement: Optional[Placement] = None, fixed: bool = False) -> Instance:
        name = name or part.name
        if name in self.instances:
            raise AssemblyError(f"instance name {name!r} already used")
        pl = placement or Placement.from_euler(translation, rotation_deg)
        inst = Instance(name, part, pl, fixed)
        self.instances[name] = inst
        return inst

    def __getitem__(self, name: str) -> Instance:
        if name not in self.instances:
            raise AssemblyError(f"unknown instance {name!r}; known: {sorted(self.instances)}")
        return self.instances[name]

    def mate(self, inst: str, frame: str, to_inst: str, to_frame: str, offset: Sequence[float] = (0, 0, 0),
             flip: bool = True, spin_deg: float = 0.0) -> Instance:
        """Place `inst` so its `frame` coincides with `to_inst.to_frame` (flip=True: z axes opposed = face-to-face).

        `offset` is expressed in the target frame; `spin_deg` rotates about the mated z axis. Fixed instances cannot move.
        """
        i, t = self[inst], self[to_inst]
        if i.fixed:
            raise AssemblyError(f"instance {inst!r} is fixed and cannot be mated")
        fl = i.part.frames.get(frame)
        if fl is None:
            raise AssemblyError(f"part {i.part.name!r} has no frame {frame!r}; known: {sorted(i.part.frames)}")
        tf = t.frame(to_frame)
        Rt = frame_matrix(tf)
        if flip:
            Rt = Rt @ np.diag([1.0, -1.0, -1.0])  # rotate 180 deg about the frame x axis
        Rt = Rt @ _rot_z(math.radians(spin_deg))
        Rl = frame_matrix(fl)
        R = Rt @ Rl.T
        org = np.array(tf.origin) + frame_matrix(tf) @ np.array(offset, dtype=float)
        tr = org - R @ np.array(fl.origin)
        i.placement = Placement(tuple(map(tuple, R.tolist())), tuple(float(c) for c in tr))  # type: ignore[arg-type]
        return i

    def constrain(self, kind: str, a: str, b: str, value: float = 0.0, frame_a: str = "", frame_b: str = "", description: str = "") -> Constraint:
        if kind not in ("no_interference", "min_gap", "max_distance", "coincident_frames"):
            raise AssemblyError(f"unknown constraint kind {kind!r}")
        self[a], self[b]
        c = Constraint(kind, a, b, float(value), frame_a, frame_b, description)
        self.constraints.append(c)
        return c

    # ---- queries
    def world_geometry(self, name: str) -> Geometry:
        return self[name].geometry()

    def distance(self, a: str, b: str) -> float:
        """Minimum distance between two instances (0 when touching or overlapping)."""
        return float(self.world_geometry(a).shape.distance(self.world_geometry(b).shape))

    def interference_volume(self, a: str, b: str) -> float:
        ga, gb = self.world_geometry(a), self.world_geometry(b)
        la, ha = ga.bbox()
        lb, hb = gb.bbox()
        if any(ha[i] < lb[i] - 1e-6 or hb[i] < la[i] - 1e-6 for i in range(3)):
            return 0.0
        return ga.intersection_volume(gb)

    def interference_matrix(self, tol_mm3: float = 1e-3) -> list[dict]:
        names = list(self.instances)
        out = []
        for i in range(len(names)):
            for j in range(i + 1, len(names)):
                v = self.interference_volume(names[i], names[j])
                if v > tol_mm3:
                    out.append({"a": names[i], "b": names[j], "volume_mm3": v})
        return out

    def check_constraints(self) -> list[dict]:
        res = []
        for c in self.constraints:
            if c.kind == "no_interference":
                v = self.interference_volume(c.a, c.b)
                ok = v <= max(c.value, 1e-3)
                res.append({"constraint": c.kind, "a": c.a, "b": c.b, "status": "PASS" if ok else "FAIL", "measured": v,
                            "limit": max(c.value, 0.0), "detail": f"intersection volume {v:.4f} mm3"})
            elif c.kind == "min_gap":
                d = self.distance(c.a, c.b)
                res.append({"constraint": c.kind, "a": c.a, "b": c.b, "status": "PASS" if d >= c.value - 1e-6 else "FAIL",
                            "measured": d, "limit": c.value, "detail": f"distance {d:.4f} mm, required >= {c.value}"})
            elif c.kind == "max_distance":
                d = self.distance(c.a, c.b)
                res.append({"constraint": c.kind, "a": c.a, "b": c.b, "status": "PASS" if d <= c.value + 1e-6 else "FAIL",
                            "measured": d, "limit": c.value, "detail": f"distance {d:.4f} mm, required <= {c.value}"})
            else:
                fa, fb = self[c.a].frame(c.frame_a), self[c.b].frame(c.frame_b)
                d = float(np.linalg.norm(np.array(fa.origin) - np.array(fb.origin)))
                res.append({"constraint": c.kind, "a": c.a, "b": c.b, "status": "PASS" if d <= max(c.value, 1e-6) + 1e-6 else "FAIL",
                            "measured": d, "limit": c.value, "detail": f"frame origin distance {d:.4f} mm"})
        return res

    def clearance_report(self, min_gap: float) -> list[dict]:
        """Pairs that do not overlap but are closer than `min_gap` (touching pairs reported with distance 0)."""
        names = list(self.instances)
        rows = []
        for i in range(len(names)):
            for j in range(i + 1, len(names)):
                v = self.interference_volume(names[i], names[j])
                d = 0.0 if v > 1e-3 else self.distance(names[i], names[j])
                if d < min_gap:
                    rows.append({"a": names[i], "b": names[j], "distance_mm": d, "overlap_mm3": v})
        return rows

    # ---- outputs
    def to_cq(self) -> cq.Assembly:
        asm = cq.Assembly(name=self.name)
        palette = [(0.2, 0.5, 0.8), (0.1, 0.6, 0.2), (0.9, 0.6, 0.2), (0.7, 0.3, 0.6), (0.6, 0.6, 0.6)]
        for k, (n, inst) in enumerate(self.instances.items()):
            r, g, b = palette[k % len(palette)]
            asm.add(cq.Workplane("XY").newObject([inst.geometry().shape]), name=n, color=cq.Color(r, g, b, 1))
        return asm

    def export_step(self, path) -> "Path":  # noqa: F821
        from pathlib import Path
        p = Path(path)
        p.parent.mkdir(parents=True, exist_ok=True)
        self.to_cq().export(str(p), exportType="STEP")
        if not p.is_file() or p.stat().st_size == 0:
            raise AssemblyError(f"assembly STEP export failed: {p}")
        return p

    def exploded(self, distance: float = 20.0, mode: str = "radial", axis: Sequence[float] = (0, 0, 1),
                 order: Optional[Sequence[str]] = None) -> dict[str, Geometry]:
        """Exploded copy of the assembly geometry (assembly coordinates, instance placements untouched).

        radial: each instance moves away from the assembly centre by `distance` * unit vector;
        axis:   instances are stacked along `axis`, `distance` apart, ordered by their centre (or by explicit `order`, first = not moved).
        """
        geoms = {n: i.geometry() for n, i in self.instances.items()}
        cen = {n: np.array([(a + b) / 2 for a, b in zip(*g.bbox())]) for n, g in geoms.items()}
        mid = np.mean(list(cen.values()), axis=0)
        out = {}
        if mode == "radial":
            for n, g in geoms.items():
                v = cen[n] - mid
                nv = np.linalg.norm(v)
                u = v / nv if nv > 1e-6 else np.array([0, 0, 1.0])
                out[n] = g.translate(*(u * distance))
        elif mode == "axis":
            ax = np.array(axis, dtype=float)
            ax /= np.linalg.norm(ax)
            if order is not None and set(order) != set(geoms):
                raise AssemblyError(f"order must list every instance exactly once: {sorted(geoms)}")
            order = list(order) if order is not None else sorted(geoms, key=lambda n: float(cen[n] @ ax))
            for k, n in enumerate(order):
                out[n] = geoms[n].translate(*(ax * distance * k))
        else:
            raise ParameterError("mode must be 'radial' or 'axis'")
        return out

    def bom(self) -> list[dict]:
        rows: dict[str, dict] = {}
        for n, inst in self.instances.items():
            p = inst.part
            r = rows.setdefault(p.name, {"part": p.name, "qty": 0, "instances": [], "material": p.material or "",
                                         "volume_mm3": round(p.geometry.volume, 3), "size_mm": [round(v, 3) for v in p.geometry.size],
                                         "kind": p.metadata.get("kind", "part"), "note": p.metadata.get("note", "")})
            r["qty"] += 1
            r["instances"].append(n)
        return list(rows.values())

    def bom_csv(self) -> str:
        buf = io.StringIO()
        w = csv.writer(buf)
        w.writerow(["part", "qty", "material", "volume_mm3", "size_x", "size_y", "size_z", "kind", "instances", "note"])
        for r in self.bom():
            w.writerow([r["part"], r["qty"], r["material"], r["volume_mm3"], *r["size_mm"], r["kind"], ";".join(r["instances"]), r["note"]])
        return buf.getvalue()


# --------------------------------------------------------------------------- print coordinates
def to_print_pose(part: Part, down: str = "-Z") -> Geometry:
    """Return the part in *print coordinates*: chosen face direction down on the bed, centred on XY, min z = 0.

    The result is for slicing only; assembly code never uses it. `down` is the direction (in part coordinates)
    that should point to the bed: '-Z' (as modelled), '+Z', '-X', '+X', '-Y', '+Y'.
    """
    table = {"-Z": ((0, 0, 0)), "+Z": ((180, 0, 0)), "-X": ((0, 90, 0)), "+X": ((0, -90, 0)), "-Y": ((-90, 0, 0)), "+Y": ((90, 0, 0))}
    if down not in table:
        raise ParameterError(f"down must be one of {sorted(table)}")
    g = part.geometry.transform(rotate_deg=table[down])
    lo, hi = g.bbox()
    return g.translate(-(lo[0] + hi[0]) / 2, -(lo[1] + hi[1]) / 2, -lo[2])
