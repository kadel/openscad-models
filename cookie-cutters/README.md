# Cookie Cutters (OpenSCAD)

| Square | Circle |
|---|---|
| ![Square](preview_square.png) | ![Circle](preview_circle.png) |

A parametric square or circle cookie cutter, modelled after a pair of
"Square" and "Circle" cookie cutter STLs. One file makes both shapes. You pick
the shape and the cookie size, and the wall profile stays the same.

## Wall profile

The wall is thin where it cuts and thicker where you press:

| Part | Default |
|---|---|
| Cutting edge | 0.4 mm, tapering to the main wall over 3 mm |
| Main wall | 1.2 mm |
| Fillet into the flange | 1 mm radius |
| Flange | 4 mm wide past the wall, 1.6 mm thick |
| Total height | 15 mm |

The inside wall is straight, and the square keeps sharp inner corners, so
`size` is exactly the size of the cookie. All thickness is added outward.

## Usage

Open [`cookie_cutter.scad`](cookie_cutter.scad) in
[OpenSCAD](https://openscad.org/) and adjust the Customizer parameters:

| Parameter | Meaning |
|---|---|
| `shape` | `square` or `circle` |
| `size` | Side of the square or diameter of the circle, inside the cutter (20 to 150 mm) |
| `height` | Total height |
| `edge_thickness` | Wall at the cutting edge |
| `wall_thickness` | Main wall |
| `taper_height` | Height of the taper from the main wall to the cutting edge |
| `flange_width`, `flange_thickness` | Flange size (`flange_width = 0` removes it) |
| `fillet_radius` | Fillet between the flange and the wall |

[`cookie_cutter_square.stl`](cookie_cutter_square.stl) and
[`cookie_cutter_circle.stl`](cookie_cutter_circle.stl) are exported with the
default parameters (50 mm).

## Printing

The model is in print orientation: the flange lies on the bed and the cutting
edge points up. It prints without supports, and the thin edge is printed last.
Keep `edge_thickness` at or above your nozzle width (0.4 mm for a 0.4 mm
nozzle), or the slicer may drop the top of the wall. Use a food-safe filament
such as PETG if the cutter will touch dough.
