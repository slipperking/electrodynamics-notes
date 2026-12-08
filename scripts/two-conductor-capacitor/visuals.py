"""2-D capacitor: constant-panel boundary elements and equal-flux field lines.

The conductors have smooth convex cross-sections, with charges per unit length
+1 and -1. Solve for both unknown equipotentials, using the free-space
logarithmic Green function. No field curves are prescribed or fitted for
appearance. Full field lines are traced before clipping the viewing window.
"""

import json
from pathlib import Path

import numpy as np
from shapely.geometry import LineString, Point, Polygon, box


PROJECT_ROOT = Path(__file__).resolve().parents[2]
OUTPUT_ROOT = PROJECT_ROOT / "build" / "visual-output" / "two-conductor-capacitor"
POSITIVE_CENTER = -2.2 + 0j
NEGATIVE_CENTER = 2.1 + 0j
LINE_COUNT = 24
VIEWPORT = (-4.5, -3.2, 4.5, 3.2)


def surface(angles, negative=False):
    # A support function h gives z=(h+i*h') exp(i*theta). The curvature
    # radius h+h'' is strictly positive for both choices, so neither smooth
    # silhouette develops dents, cusps, or self-intersections.
    if negative:
        h = 1 - 0.10 * np.cos(3 * angles)
        derivative = 0.30 * np.sin(3 * angles)
        scale = (1.15, 1.22)
        center = NEGATIVE_CENTER
    else:
        h = 1 + 0.07 * np.cos(2 * angles) + 0.025 * np.sin(3 * angles)
        derivative = -0.14 * np.sin(2 * angles) + 0.075 * np.cos(3 * angles)
        scale = (1.0, 1.15)
        center = POSITIVE_CENTER
    points = (h + 1j * derivative) * np.exp(1j * angles)
    return center + scale[0] * points.real + 1j * scale[1] * points.imag


def geometry(resolution):
    positive_boundary = surface(np.linspace(-np.pi, np.pi, 2 * resolution + 1))
    negative_boundary = surface(np.linspace(-np.pi, np.pi, 3 * resolution + 1), negative=True)
    starts = np.concatenate([positive_boundary[:-1], negative_boundary[:-1]])
    ends = np.concatenate([positive_boundary[1:], negative_boundary[1:]])
    return positive_boundary, negative_boundary, starts, ends


class Capacitor:
    def __init__(self, resolution):
        self.positive_boundary, self.negative_boundary, self.starts, self.ends = geometry(resolution)
        self.lengths = np.abs(self.ends - self.starts)
        self.tangents = (self.ends - self.starts) / self.lengths
        self.centers = (self.starts + self.ends) / 2
        self.positive_count = len(self.positive_boundary) - 1
        count = len(self.starts)
        matrix = np.zeros((count + 2, count + 2))
        matrix[:count, :count] = np.array([
            self.potential_integrals(point) for point in self.centers
        ])
        matrix[:self.positive_count, count] = -1
        matrix[self.positive_count:count, count + 1] = -1
        matrix[count, :self.positive_count] = self.lengths[:self.positive_count]
        matrix[count + 1, self.positive_count:count] = self.lengths[self.positive_count:]
        rhs = np.zeros(count + 2)
        rhs[-2:] = [1, -1]
        solution = np.linalg.solve(matrix, rhs)
        self.density = solution[:count]
        self.potentials = solution[-2:]

    def potential_integrals(self, point):
        local = (point - self.centers) / self.tangents
        x, y = local.real, np.abs(local.imag)

        def primitive(t):
            return (0.5 * t * np.log(np.maximum(t*t + y*y, 1e-300)) - t
                    + y * np.arctan2(t, y))

        return -(primitive(x + self.lengths / 2)
                 - primitive(x - self.lengths / 2)) / (2 * np.pi)

    def potential(self, point):
        return self.potential_integrals(point) @ self.density

    def field(self, point):
        local = (point - self.centers) / self.tangents
        x, y = local.real, local.imag
        a, b = x + self.lengths / 2, x - self.lengths / 2
        parallel = 0.5 * np.log((a*a + y*y) / (b*b + y*y))
        perpendicular = np.sign(y) * (
            np.arctan2(a, np.abs(y)) - np.arctan2(b, np.abs(y))
        )
        return np.sum(self.density * self.tangents
                      * (parallel + 1j * perpendicular)) / (2 * np.pi)

    def direction(self, point):
        field = self.field(point)
        return field / abs(field)

    def seeds(self, count=LINE_COUNT):
        charges = self.density[:self.positive_count] * self.lengths[:self.positive_count]
        cumulative = np.r_[0, np.cumsum(charges)]
        # Uniform charge increments = uniform electric flux between lines.
        # Cover the entire positive boundary, including the rear surface.
        targets = (np.arange(count) + 0.5) / count
        for target in targets:
            index = np.searchsorted(cumulative, target) - 1
            fraction = (target - cumulative[index]) / charges[index]
            boundary = self.starts[index] + fraction * (self.ends[index] - self.starts[index])
            yield boundary, -1j * self.tangents[index]

    def negative_distances(self, point):
        return ((point - self.starts[self.positive_count:])
                / self.tangents[self.positive_count:]).imag

    def trace(self, seed, normal):
        point = seed + 1e-4 * normal
        points = [seed, point]
        for _ in range(60000):
            distances = self.negative_distances(point)
            # A convex polygon is the intersection of its inward half-planes.
            if np.min(distances) >= -0.001:
                edge = np.argmin(distances)
                inward = 1j * self.tangents[self.positive_count + edge]
                endpoint = point - distances[edge] * inward
                points.append(endpoint)
                return np.array(points)
            positive_distances = ((point - self.starts[:self.positive_count])
                                  / self.tangents[:self.positive_count]).imag
            distance = min(-np.min(distances), -np.min(positive_distances))
            step = min(0.04, max(0.00003, distance * 0.18))
            k1 = self.direction(point)
            k2 = self.direction(point + step * k1 / 2)
            k3 = self.direction(point + step * k2 / 2)
            k4 = self.direction(point + step * k3)
            point += step * (k1 + 2*k2 + 2*k3 + k4) / 6
            points.append(point)
            if abs(point) > 200:
                raise RuntimeError("Field line escaped the plotted capacitor")
        raise RuntimeError("Field line failed to reach the negative conductor")


def verify(model, coarse, curves):
    voltage = model.potentials[0] - model.potentials[1]
    # Independent boundary samples, away from the collocation midpoints.
    samples = model.starts + 0.31 * (model.ends - model.starts)
    errors = np.array([
        abs(model.potential(p) - model.potentials[int(i >= model.positive_count)])
        for i, p in enumerate(samples)
    ])
    normals = -1j * model.tangents
    sample_ids = list(range(len(samples)))
    fields = np.array([model.field(samples[i] + 0.004 * normals[i]) for i in sample_ids])
    tangent_fraction = np.abs((fields / model.tangents[sample_ids]).real) / np.abs(fields)
    charges = model.density * model.lengths
    # Check actual exported polyline tangents against E at their midpoints.
    direction_errors = []
    for curve in curves:
        for a, b in zip(curve[2:-3:12], curve[3:-2:12]):
            field = model.field((a + b) / 2)
            direction_errors.append(abs(((b - a) / abs(b - a) / (field / abs(field))).imag))
    trajectory_errors = []
    visible_errors = []
    window = box(*VIEWPORT)
    for curve, (seed, normal) in zip(curves, coarse.seeds()):
        coarse_curve = coarse.trace(seed, normal)

        def resample(points):
            lengths = np.r_[0, np.cumsum(np.abs(np.diff(points)))]
            return np.interp(np.linspace(0, 1, 500), lengths / lengths[-1], points)

        trajectory_errors.append(np.max(np.abs(resample(curve) - resample(coarse_curve))))
        coarse_line = LineString(np.column_stack([coarse_curve.real, coarse_curve.imag]))
        visible_errors.extend(coarse_line.distance(Point(p.real, p.imag))
                              for p in curve[::5] if window.covers(Point(p.real, p.imag)))
    # Reject intersecting curves and curves penetrating either conductor.
    lines = [LineString(np.column_stack([curve.real, curve.imag])) for curve in curves]
    interiors = [Polygon(np.column_stack([boundary.real, boundary.imag])).buffer(-1e-6)
                 for boundary in (model.positive_boundary, model.negative_boundary)]
    intersections = sum(lines[i].intersects(lines[j])
                        for i in range(len(lines)) for j in range(i))
    interior_crossings = sum(line.intersects(body) for line in lines for body in interiors)
    report = {
        "method": "2D constant-panel boundary element method; analytic panel integrals; RK4 field tracing",
        "panel_count": len(model.starts),
        "charges_per_unit_length": [float(charges[:model.positive_count].sum()),
                                    float(charges[model.positive_count:].sum())],
        "relative_off_collocation_potential_error": float(errors.max() / voltage),
        "relative_voltage_change_on_refinement": float(abs(voltage / (coarse.potentials[0] - coarse.potentials[1]) - 1)),
        "max_near_surface_tangential_field_fraction": float(tangent_fraction.max()),
        "max_polyline_field_direction_sine_error": float(max(direction_errors)),
        "max_trajectory_change_on_refinement": float(max(trajectory_errors)),
        "max_visible_trajectory_change_on_refinement": float(max(visible_errors)),
        "field_line_intersections": intersections,
        "conductor_interior_crossings": interior_crossings,
        "field_line_count": len(curves),
        "flux_between_adjacent_lines": 1 / LINE_COUNT,
        "all_lines_terminate_on_negative_conductor": True,
    }
    assert report["relative_off_collocation_potential_error"] < 0.002
    assert report["relative_voltage_change_on_refinement"] < 0.002
    assert report["max_near_surface_tangential_field_fraction"] < 0.06
    assert report["max_polyline_field_direction_sine_error"] < 0.005
    assert report["max_visible_trajectory_change_on_refinement"] < 0.005, report
    assert intersections == 0
    assert interior_crossings == 0
    assert np.all(model.density[:model.positive_count] > 0)
    assert np.all(model.density[model.positive_count:] < 0)
    return report


def typst_curve(points):
    return "(" + ",".join(f"({p.real:.7f},{p.imag:.7f})" for p in points) + ",)"


def main():
    coarse = Capacitor(80)
    model = Capacitor(160)
    curves = [model.trace(seed, normal) for seed, normal in model.seeds()]
    report = verify(model, coarse, curves)
    segments = []
    for curve in curves:
        clipped = LineString(np.column_stack([curve.real, curve.imag])).intersection(box(*VIEWPORT))
        pieces = [clipped] if clipped.geom_type == "LineString" else list(clipped.geoms)
        for piece in pieces:
            coordinates = np.array(piece.coords)
            segment = coordinates[:, 0] + 1j * coordinates[:, 1]
            middle = len(segment) // 2
            field = model.field((segment[middle] + segment[middle - 1]) / 2)
            # Preserve +Q -> -Q direction even if clipping reorders a piece.
            if ((segment[middle] - segment[middle - 1]) / field).real < 0:
                segment = segment[::-1]
            segments.append(segment)
    report["visible_segments"] = len(segments)
    report["viewport"] = VIEWPORT
    OUTPUT_ROOT.mkdir(parents=True, exist_ok=True)
    content = (
        "// Generated by scripts/two-conductor-capacitor/visuals.py.\n"
        f"#let capacitor-positive-boundary = {typst_curve(model.positive_boundary[:-1])}\n"
        f"#let capacitor-negative-boundary = {typst_curve(model.negative_boundary[:-1])}\n"
        "#let capacitor-field-curves = (\n"
        + "\n".join(typst_curve(curve) + "," for curve in segments) + "\n)\n"
    )
    (OUTPUT_ROOT / "geometry.typ").write_text(content, encoding="utf-8")
    (OUTPUT_ROOT / "lib.typ").write_text('#import "geometry.typ": *\n', encoding="utf-8")
    (OUTPUT_ROOT / "verification.json").write_text(
        json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
