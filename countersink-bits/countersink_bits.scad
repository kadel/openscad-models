// Countersink Bits - Gridfinity 4x3 bin for countersink drill bits.
//
// Re-created from measurements of the "Countersink Bits 6 V2" STL: a solid
// 3U Gridfinity bin with a stacking lip, two rows of 7 bits (3 to 6 mm in
// 0.5 mm steps) and raised size labels. Each bit lies flat: the countersink
// collar sits in a 15 mm deep trough and the shank rests in a U-shaped slot.
//
// Change from the original: all slots are `slot_depth` deep, measured from the
// top surface to the bottom of the slot (13 mm by default), so the bits sit
// lower and their collars stay below the top surface. The original slots were
// only as deep as their width (4 to 7 mm), which left the collars sticking out
// and stopped the bins from stacking.
//
// Frame: X = length (6 mm bit on -X, 3 mm bit on +X), Y = depth (labels on +Y),
// Z = up, z = 0 at the top of the Gridfinity feet. The bin is centered on its
// Gridfinity grid. Units: mm.

/* [Bits] */
// Drill bit diameters, from +X to -X
drill_sizes = [3, 3.5, 4, 4.5, 5, 5.5, 6];
// Slot width = drill diameter + clearance
slot_clearance = 1;
// Slot depth from the top surface to the bottom of the slot, same for all slots
// (at least the widest slot width; the original was slot width, 4 to 7 mm)
slot_depth = 13; // [7:0.5:15]
// Distance between bits
bit_pitch = 21.3333;
// X offset of the middle bit from the bin center
bit_offset = -1;

/* [Labels] */
show_labels = true;
label_font = "Liberation Sans:style=Bold";
label_size = 5.5;
label_height = 0.5;

/* [Hidden] */
$fn = 64;

grid_x = 4;
grid_y = 3;
pitch = 42;
outer_x = grid_x * pitch - 0.5; // 167.5
outer_y = grid_y * pitch - 0.5; // 125.5
outer_r = 3.75;

top_z = 16;     // solid top surface (3U: 21 mm above the bottom of the feet)
floor_z = 1;    // floor of the troughs

// Troughs for the collars [x0, x1, y0, y1]
trough_a = [-77.04, 76.08, -3.42, 29.02];
trough_b = [-77.04, 76.08, -57.07, -26.53];
// Shank slots: row A ends blind in the label wall, row B runs through the
// wall between the troughs.
slot_a_y = [29.02, 45.25];
slot_b_y = [-26.53, -3.42];
label_y = 52.6;

// Stacking lip profile, [inset from outer edge, z]
lip = [[1.2, top_z], [1.9, 16.7], [1.9, 18.6], [0.7, 19.8]];
lip_top = 19.8;

eps = 0.01;

module rrect(w, h, r) {
    offset(r = r) square([w - 2 * r, h - 2 * r], center = true);
}

// Outer outline inset by d (keeps the corners concentric)
module outline(d = 0) {
    rrect(outer_x - 2 * d, outer_y - 2 * d, max(outer_r - d, 0.01));
}

module slab(z0, z1) {
    translate([0, 0, z0]) linear_extrude(z1 - z0) children();
}

// One Gridfinity foot, z from -5 to 0 (standard profile)
module foot() {
    hull() {
        slab(-5, -4.2 + eps) rrect(35.6, 35.6, 0.8);
        slab(-4.2, -4.2 + eps) rrect(37.2, 37.2, 1.6);
    }
    slab(-4.2, -2.4) rrect(37.2, 37.2, 1.6);
    hull() {
        slab(-2.4, -2.4 + eps) rrect(37.2, 37.2, 1.6);
        slab(-0.25 - eps, 0) rrect(41.5, 41.5, outer_r);
    }
}

module body() {
    for (i = [0 : grid_x - 1], j = [0 : grid_y - 1])
        translate([(i - (grid_x - 1) / 2) * pitch, (j - (grid_y - 1) / 2) * pitch, 0])
            foot();
    slab(-0.25, lip_top) outline();
}

module lip_cavity() {
    for (k = [0 : len(lip) - 2])
        hull() {
            slab(lip[k][1], lip[k][1] + eps) outline(lip[k][0]);
            slab(lip[k + 1][1] - eps, lip[k + 1][1]) outline(lip[k + 1][0]);
        }
    slab(lip_top - eps, lip_top + 1) outline(lip[len(lip) - 1][0]);
}

function bit_x(k) = bit_offset + ((len(drill_sizes) - 1) / 2 - k) * bit_pitch;

module trough(t) {
    translate([t[0], t[2], floor_z]) cube([t[1] - t[0], t[3] - t[2], top_z - floor_z + 1]);
}

// U-shaped slot along Y, width w, round bottom
module slot(x, y, w) {
    zc = top_z - max(slot_depth, w) + w / 2;
    translate([x, y[0], 0]) rotate([-90, 0, 0])
        linear_extrude(y[1] - y[0])
            hull() {
                translate([0, -zc]) circle(d = w);
                translate([-w / 2, -(top_z + 1)]) square([w, eps]);
            }
}

function fmt(d) = str(d, " mm");

module labels() {
    for (k = [0 : len(drill_sizes) - 1])
        translate([bit_x(k), label_y, top_z - eps])
            linear_extrude(label_height + eps)
                rotate(180)
                    text(fmt(drill_sizes[k]), size = label_size, font = label_font,
                         halign = "center", valign = "center");
}

module bin() {
    union() {
        difference() {
            body();
            lip_cavity();
            trough(trough_a);
            trough(trough_b);
            for (k = [0 : len(drill_sizes) - 1]) {
                w = drill_sizes[k] + slot_clearance;
                slot(bit_x(k), [slot_a_y[0] - 1, slot_a_y[1]], w);
                // extend into the troughs so no thin skin is left at the wall faces
                slot(bit_x(k), [slot_b_y[0] - 1, slot_b_y[1] + 1], w);
            }
        }
        if (show_labels) labels();
    }
}

bin();
