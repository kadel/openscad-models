// Cookie Cutter - parametric square or circle cookie cutter.
//
// Modelled after the "Square" and "Circle" cookie cutter STLs: a 15 mm tall
// wall around a 50 mm cutting shape, 0.4 mm thin at the cutting edge, widening
// to 1.2 mm over the first 3 mm, and joined to a 4 mm wide, 1.6 mm thick
// flange by a 1 mm fillet. The flange stiffens the cutter and gives a
// comfortable surface to press on.
//
// The model is in print orientation: the flange lies on the bed and the
// cutting edge points up, so the thin edge is printed last and the flange
// needs no supports. Flip the print over to use it.
//
// `size` is the inside of the cutter, the size of the cookie: the side of the
// square or the diameter of the circle. The inside is a straight wall, the
// square keeps sharp inner corners, and all thickness is added outward.
//
// Frame: centered on the origin, Z = up, z = 0 at the bottom of the flange.
// Units: mm.

/* [Shape] */
// Cookie shape
shape = "square"; // [square, circle]
// Cookie size: side of the square or diameter of the circle
size = 50; // [20:1:150]
// Total height of the cutter
height = 15; // [8:0.5:30]

/* [Wall] */
// Wall thickness at the cutting edge (about one nozzle width)
edge_thickness = 0.4; // [0.3:0.05:0.8]
// Wall thickness of the main wall
wall_thickness = 1.2; // [0.8:0.1:2]
// Height over which the wall tapers from the main wall to the cutting edge
taper_height = 3; // [1:0.5:8]

/* [Flange] */
// How far the flange sticks out past the main wall
flange_width = 4; // [0:0.5:10]
// Flange thickness
flange_thickness = 1.6; // [0.8:0.2:4]
// Radius of the fillet between the flange and the wall
fillet_radius = 1; // [0:0.25:3]

/* [Hidden] */
$fa = 1;
$fs = 0.4;
eps = 0.01;
fillet_steps = 8;

assert(shape == "square" || shape == "circle", "shape must be square or circle");
assert(edge_thickness > 0 && edge_thickness <= wall_thickness,
       "edge_thickness must be between 0 and wall_thickness");
assert(flange_thickness + fillet_radius + taper_height < height,
       "height is too small for the flange, fillet and taper");

// Cookie outline, centered on the origin
module cookie_shape() {
    if (shape == "square")
        square(size, center = true);
    else
        circle(d = size);
}

// Thin slab at height z whose outline is the cookie shape grown by t
module slab(z, t) {
    translate([0, 0, z])
        linear_extrude(eps)
            offset(r = t) cookie_shape();
}

// Outer wall profile, [z, thickness measured from the cookie outline], bottom
// to top: flange, fillet into the wall, straight wall, taper to the edge.
function profile() =
    let(
        r = fillet_radius,
        fz = flange_thickness,
        fillet = r > 0 && flange_width > 0
            ? [for (i = [0:fillet_steps])
                  let(a = 90 * i / fillet_steps)
                  [fz + r - r * cos(a), wall_thickness + r - r * sin(a)]]
            : [[fz, wall_thickness]]
    )
    concat(
        flange_width > 0
            ? [[0, wall_thickness + flange_width],
               [fz, wall_thickness + flange_width]]
            : [[0, wall_thickness]],
        fillet,
        [[height - taper_height, wall_thickness],
         [height - eps, edge_thickness]]
    );

// Solid outer body. The cookie shape is convex, so every slab is convex and
// the hull of two neighbouring slabs is an exact loft between them.
module body() {
    p = profile();
    union()
        for (i = [0:len(p) - 2])
            hull() {
                slab(p[i][0], p[i][1]);
                slab(p[i + 1][0], p[i + 1][1]);
            }
}

module cookie_cutter() {
    difference() {
        body();
        translate([0, 0, -1])
            linear_extrude(height + 2) cookie_shape();
    }
}

cookie_cutter();
