// LED Strip Desk Lamp - 3D printable parametric LED strip desk lamp.
//
// Features:
// - Minimalist silhouette with a 150 mm circular weighted base, rotary encoder
//   knob on the front, slender 16 mm vertical stand at the rear, and a
//   cantilevered horizontal LED arm with an exposed ribbon
//   cable loop under the top hinge.
// - Sized for standard 220x220 / 256x256 mm build plates: the 400 mm vertical
//   stand and 420 mm horizontal arm each split into two <= 220 mm interlocking
//   segments (single-piece options are also included for large printers).
// - All parts print without supports in their dedicated print orientations.
// - Accommodates a 10 mm LED strip (customizable for 8-12 mm strips) behind a
//   two-piece snap-in/slide-in translucent printed diffuser, an EC11 rotary
//   encoder in the base, internal wire channels, and ballast weight pockets.
//
// Frame (assembly): X = front-to-back (-X rear post, +X front knob & arm reach),
// Y = left-to-right, Z = up (z = 0 at the bottom of the base). Units: mm.
//
// Parts:
//   base           lamp base shell (prints upside down, flat top on bed)
//   base_cover     removable bottom plate with 4x M3 countersunk screws
//   knob           rotary encoder knob for 6 mm D-shaft (prints upside down)
//   post_lower     lower half of vertical stand (prints flat on its rear face)
//   post_upper     upper half of vertical stand with hinge fork & wire slot
//   arm_rear       rear half of horizontal arm with hinge tongue & wire slot
//   arm_front      front half of horizontal arm with LED channel & rounded tip
//   diffuser       snap-in LED diffuser cover segment (print 2x in white/clear)
//   cable_sleeve   clip-on curved ribbon sleeve for the exposed wire loop
//   post_one_piece unsplit full-length vertical stand (for large printers)
//   arm_one_piece  unsplit full-length horizontal arm (for large printers)

/* [Output] */
// Part to render
part = "assembly"; // [assembly:Assembled preview, print_plate:All printable parts on bed, base:Base shell, base_cover:Base bottom cover, knob:Rotary encoder knob, post_lower:Vertical post - lower half, post_upper:Vertical post - upper half, arm_rear:Horizontal arm - rear half, arm_front:Horizontal arm - front half, diffuser:LED diffuser segment (print 2x), cable_sleeve:Exposed wire loop sleeve, post_one_piece:Vertical post - one piece (large bed), arm_one_piece:Horizontal arm - one piece (large bed)]
// Arm tilt angle in assembly view (0 = horizontal, -90 = folded, +45 = raised)
arm_tilt = 0; // [-90:5:45]
// Explode distance in assembly view to inspect joints (0 = assembled)
explode = 0; // [0:5:40]
// Include the exposed cable loop sleeve in assembly and print_plate
show_cable_loop = true;
// Show M3 hinge hardware in assembly view
show_hardware = true;

/* [Lamp Dimensions] */
// Outer diameter of the circular base
base_d = 150;
// Height of the circular base
base_h = 20;
// Top edge chamfer of the base (45 deg so the base prints upside-down without supports)
base_chamfer = 2.0;
// Vertical stand height from the top of the base to the hinge pivot axis
post_h = 400;
// Outer diameter of the vertical stand
post_d = 16;
// Center distance of the vertical stand behind the base center (-X)
post_offset_x = 48;
// Horizontal arm length from the hinge pivot axis to the front tip (+X)
arm_len = 420;
// Width of the horizontal arm
arm_w = 16;
// Total height of the horizontal arm cross-section
arm_h = 15;
// Flat shaved off the rear of the post and top of the arm for bed adhesion
flat_land = 0.5;
// Structural wall thickness
wall = 2.2;

/* [LED Strip & Diffuser] */
// Width of the LED strip channel (10.4 fits 10 mm strips; use 8.4 for 8 mm or 12.4 for 12 mm)
led_strip_w = 10.4;
// Depth of the LED cavity above the diffuser (deeper reduces LED hotspots)
led_cavity_depth = 6.2;
// Start of the LED channel measured from the hinge pivot axis
led_start_x = 62;
// Margin from the front tip of the arm to the end of the LED channel
led_end_margin = 12;
// Light-transmitting floor thickness of the printed diffuser (0.8 = 4 layers at 0.2 mm)
diffuser_thick = 0.8;
// Total height of the diffuser side snap rails
diffuser_h = 2.8;

/* [Rotary Encoder & Base Internals] */
// Center distance of the rotary knob in front of the base center (+X)
knob_offset_x = 32;
// Outer diameter of the rotary encoder knob
knob_d = 28;
// Height of the rotary encoder knob
knob_h = 11.5;
// EC11 rotary encoder shaft diameter (nominal 6.0 mm + clearance)
encoder_shaft_d = 6.15;
// EC11 D-shaft flat thickness (nominal 4.5 mm + clearance)
encoder_shaft_flat = 4.65;
// EC11 threaded bushing mounting hole diameter (M7)
encoder_bushing_d = 7.3;
// Thickness of the removable bottom cover plate
base_cover_thick = 3.0;
// Diameter of the rear power cable exit hole in the base
cable_hole_d = 5.5;

/* [Hinge, Joints & Tolerances] */
// Length of the interlocking spigot at the mid-post and mid-arm joints
joint_len = 16;
// General clearance between mating printed parts
clearance = 0.2;
// Snug clearance for the snap-in diffuser cover
diffuser_clearance = 0.12;
// M3 screw clearance hole diameter for the hinge and base cover
m3_clear_d = 3.2;
// M3 self-tapping pilot hole diameter in the base bosses
m3_tap_d = 2.8;
// M3 hex nut pocket width across flats in the upper post hinge
m3_nut_flats = 5.65;
// M3 hex nut pocket depth
m3_nut_depth = 2.6;
// Width of the exposed wire loop slots in the upper post and rear arm
wire_slot_w = 5.5;
// Length of the exposed wire loop slots
wire_slot_l = 14;

/* [Quality] */
$fn = 64;

/* [Hidden] */
eps = 0.01;

base_r = base_d / 2;
base_cover_rim = 4.0;
base_cover_r = base_r - base_cover_rim; // 71 mm recess radius
base_screw_r = base_cover_r - 10.5;    // 60.5 mm bolt & rubber-foot circle radius

post_r = post_d / 2;
post_back_x = -(post_r - flat_land);   // -7.5 mm rear flat plane
post_insert_h = 12.5;                  // depth of post socket in the base
// Split height chosen so both post_lower and post_upper are <= 218 mm long
post_split_z = post_h / 2 - 12;        // 188 mm above base top
wire_bore_d = max(post_d - 2 * wall - 5.2, 5.6); // 6.4 mm internal wire bore
wire_exit_z = post_h - 46;             // Z height of front wire slot in post

arm_r = arm_w / 2;
arm_top_z = arm_h / 2 - flat_land;     // +7.0 mm flat top crown
arm_bot_z = -arm_h / 2;                // -7.5 mm flat bottom face
// Split position chosen so both arm_rear and arm_front are <= 220 mm long
arm_split_x = arm_len / 2 - 12;        // 198 mm from hinge pivot
hinge_center_w = round((post_d / 2 - 0.8) * 10) / 10; // 7.2 mm center tongue
hinge_shoulder_x = post_r + 1.5;       // 9.5 mm
arm_wire_slot_x = 38;                  // X position of wire entry slot on arm

led_end_x = arm_len - led_end_margin;  // 408 mm
led_channel_len = led_end_x - led_start_x; // 346 mm
diffuser_seg_len = (led_channel_len - 0.6) / 2; // 172.7 mm per segment

// Vertical Z coordinates inside the arm cross-section
groove_bot_z = arm_bot_z + 0.8;        // -6.7 mm
groove_mid_z = arm_bot_z + 1.8;        // -5.7 mm
groove_top_z = arm_bot_z + 2.8;        // -4.7 mm
groove_depth = 0.65;
led_bed_z = min(groove_top_z + led_cavity_depth, arm_top_z - 3.2); // +1.5 mm

// Colors for assembly preview
c_body     = "#F2F2EE";
c_cover    = "#E0E0DC";
c_diffuser = [1.0, 0.99, 0.94, 0.90];
c_cable    = "#FF4B1F";
c_metal    = "#383A3E";

// ---------------------------------------------------------------------------
// 2D Helper Profiles
// ---------------------------------------------------------------------------

module rrect_2d(w, h, r) {
    r_clamped = max(min(r, min(w, h) / 2 - eps), eps);
    offset(r = r_clamped)
        square([w - 2 * r_clamped, h - 2 * r_clamped], center = true);
}

// Outer cross-section of the vertical post in XY, inset by d.
// Rear (-X) has a flat strip at x = post_back_x + d so it prints flat on the bed.
module post_outer_2d(d = 0) {
    r = max(post_r - d, 0.5);
    back = post_back_x + d;
    intersection() {
        circle(r = r);
        translate([back + r, 0])
            square([2 * r, 2 * r], center = true);
    }
}

// Teardrop wire channel inside the post (45 deg peak toward +X so it prints
// horizontally on the -X face with zero internal bridging/sagging).
module post_wire_2d(extra = 0) {
    r = wire_bore_d / 2 + extra;
    hull() {
        circle(r = r);
        translate([r * 1.15, 0])
            circle(r = 0.35);
    }
}

// Male spigot profile at the mid-post joint. Includes a narrow rear key strip
// reaching x = post_back_x so the spigot rests directly on the print bed (z = 0)
// along its full length and keys the two post halves against rotation.
module post_spigot_2d(c = 0) {
    key_w = 4.6 - 2 * c;
    union() {
        post_outer_2d(wall + c);
        translate([(post_back_x + c) / 2, 0])
            square([abs(post_back_x + c), key_w], center = true);
    }
}

// Outer cross-section of the horizontal arm in the (Y, Z) plane (Y = horizontal
// width, Z = vertical height), inset by d.
module arm_outer_2d(d = 0) {
    w = arm_w - 2 * d;
    r = w / 2;
    z_top = arm_top_z - d;
    z_bot = arm_bot_z + d;
    chamfer = max(0.8 - d * 0.5, 0.1);
    intersection() {
        hull() {
            // Rounded top arch centered at z = 0
            circle(r = r);
            // Flat bottom with small side chamfers
            translate([0, z_bot + chamfer])
                square([w, 2 * chamfer], center = true);
            translate([0, z_bot + chamfer / 2])
                square([w - 2 * chamfer, chamfer], center = true);
        }
        // Clip top at z_top to form the flat bed-contact crown
        translate([0, (z_top + z_bot) / 2])
            square([w + 2, z_top - z_bot], center = true);
    }
}

// Cross-section of the LED strip cavity and snap-in diffuser V-grooves in (Y, Z).
// All overhangs are <= 45 deg when printed upside down.
module arm_led_cutout_2d() {
    w0 = led_strip_w;
    w1 = led_strip_w + 2 * groove_depth;
    polygon([
        [-w0 / 2, arm_bot_z - 1],
        [-w0 / 2, groove_bot_z],
        [-w1 / 2, groove_mid_z],
        [-w0 / 2, groove_top_z],
        [-w0 / 2, led_bed_z],
        [ w0 / 2, led_bed_z],
        [ w0 / 2, groove_top_z],
        [ w1 / 2, groove_mid_z],
        [ w0 / 2, groove_bot_z],
        [ w0 / 2, arm_bot_z - 1]
    ]);
}

// Self-supporting bed-keyed tenon profile in (Y, Z) for the mid-arm joint.
// When the arm is printed upside down (z = arm_top_z on the bed), the central
// key_w strip rests directly on the print bed (z_print = 0) and widens at 45 deg
// into the upper crown and side walls, while staying outside the LED channel.
module arm_spigot_2d(c = 0) {
    key_w = 5.0 - 2 * c;
    z_stop = groove_top_z + 0.8 + c;
    difference() {
        union() {
            arm_outer_2d(wall + c);
            // Central bed-contact key strip with 45 deg outward flare
            polygon([
                [-key_w / 2, arm_top_z],
                [ key_w / 2, arm_top_z],
                [ key_w / 2 + 2.8, arm_top_z - 2.8],
                [-key_w / 2 - 2.8, arm_top_z - 2.8]
            ]);
        }
        offset(delta = 0.6 - c)
            arm_led_cutout_2d();
        // Keep tenon above z_stop so diffuser rails have full wall thickness
        translate([0, arm_bot_z])
            square([arm_w + 2, (z_stop - arm_bot_z) * 2], center = true);
    }
}

// Transform from arm (Y, Z) 2D profile to 3D extrusion along +X
module extrude_along_x(x0, x1) {
    translate([x0, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = x1 - x0, convexity = 6)
                children();
}

// ---------------------------------------------------------------------------
// 1. Base Shell
// ---------------------------------------------------------------------------

module base_body() {
    bot_chamfer = 0.6;
    cavity_top_z = base_h - 3.0; // 3.0 mm solid top skin
    post_socket_bot_z = base_h - post_insert_h; // 7.5 mm

    difference() {
        // Outer cylinder with bottom elephant-foot chamfer and 45 deg top chamfer
        union() {
            cylinder(r1 = base_r - bot_chamfer, r2 = base_r, h = bot_chamfer + eps);
            translate([0, 0, bot_chamfer])
                cylinder(r = base_r, h = base_h - bot_chamfer - base_chamfer + eps);
            translate([0, 0, base_h - base_chamfer])
                cylinder(r1 = base_r, r2 = base_r - base_chamfer, h = base_chamfer);
        }

        // 1) Stepped recess on the bottom for base_cover (z = 0 to base_cover_thick)
        translate([0, 0, -eps])
            cylinder(r = base_cover_r + clearance, h = base_cover_thick + eps);

        // 2) Internal pockets (center electronics bay + 2 crescent ballast weight pockets)
        difference() {
            translate([0, 0, base_cover_thick - eps])
                cylinder(r = base_cover_r - 4.0, h = cavity_top_z - base_cover_thick + eps);

            // Structural boss around the vertical post socket (reaches all the way
            // to base_cover_thick to support the bottom cover; 9 mm wide channels on
            // both +-Y sides of the boss route the rear power cord into the center bay)
            translate([-post_offset_x, 0, 0])
                cylinder(r = post_r + 5.0, h = base_h);

            // 4x perimeter bosses for the base_cover M3 screws (connected to outer wall)
            for (ang = [45, 135, 225, 315])
                rotate([0, 0, ang])
                    hull() {
                        translate([base_screw_r, 0, 0])
                            cylinder(r = 5.5, h = base_h);
                        translate([base_cover_r, 0, 0])
                            cylinder(r = 5.5, h = base_h);
                    }

            // Two longitudinal partition walls separating the center electronics bay
            // from the left (+Y) and right (-Y) ballast weight pockets
            for (sy = [-1, 1])
                translate([-6, sy * 22, base_h / 2])
                    cube([115, 3.0, base_h], center = true);
        }

        // 3) Vertical post socket at [-post_offset_x, 0]
        translate([-post_offset_x, 0, post_socket_bot_z])
            linear_extrude(height = post_insert_h + 1)
                post_outer_2d(-clearance);
        // 45 deg lead-in chamfer at the top mouth of the post socket
        translate([-post_offset_x, 0, base_h - 0.6])
            cylinder(r1 = post_r + clearance, r2 = post_r + clearance + 0.6, h = 0.6 + eps);
        // 45 deg conical transition from the socket floor into the wire bore
        translate([-post_offset_x, 0, post_socket_bot_z - 3.5])
            cylinder(r1 = wire_bore_d / 2 + 1.0, r2 = post_r + clearance, h = 3.5 + eps);
        // Through-bore and +X slot into the center electronics bay
        translate([-post_offset_x, 0, -eps])
            cylinder(d = wire_bore_d + 2.0, h = post_socket_bot_z + eps);
        translate([-post_offset_x, -(wire_bore_d + 2.0) / 2, base_cover_thick - eps])
            cube([post_r + 6, wire_bore_d + 2.0, post_socket_bot_z - base_cover_thick + eps]);

        // 4) EC11 Rotary Encoder mount at [+knob_offset_x, 0]
        //    Bushing hole through top skin (2.2 mm thick ceiling)
        translate([knob_offset_x, 0, base_h - 3.2])
            cylinder(d = encoder_bushing_d, h = 4.0);
        // Anti-rotation tab slot on the inside of the 2.2 mm ceiling
        translate([knob_offset_x - 6.0, 0, base_h - 2.2])
            cube([2.5, 1.8, 1.6], center = true);
        // Pocket in ceiling so the EC11 bushing threads protrude above the top face
        translate([knob_offset_x, 0, base_cover_thick - eps])
            linear_extrude(height = base_h - 2.2 - base_cover_thick + eps)
                rrect_2d(24, 24, 4);

        // 5) Rear power cable exit channel through the outer -X wall at [-base_r, 0]
        translate([-base_r - 2, 0, base_cover_thick + cable_hole_d / 2])
            rotate([0, 90, 0])
                hull() {
                    cylinder(d = cable_hole_d, h = 12);
                    translate([cable_hole_d / 2 + 1, 0, 0])
                        cylinder(d = cable_hole_d, h = 12);
                }

        // 6) 4x M3 self-tapping pilot holes in the screw bosses
        for (ang = [45, 135, 225, 315])
            rotate([0, 0, ang])
                translate([base_screw_r, 0, base_cover_thick - eps]) {
                    cylinder(d = m3_tap_d, h = 12);
                    cylinder(d1 = m3_tap_d + 1.2, d2 = m3_tap_d, h = 0.8);
                }
    }
}

// ---------------------------------------------------------------------------
// 2. Base Bottom Cover Plate
// ---------------------------------------------------------------------------

module base_cover_body() {
    r = base_cover_r - clearance;
    foot_recess_h = 0.5;

    difference() {
        cylinder(r = r, h = base_cover_thick);

        // 4x concentric rubber-foot recesses (14 mm) and countersunk M3 screw holes
        for (ang = [45, 135, 225, 315])
            rotate([0, 0, ang])
                translate([base_screw_r, 0, -eps]) {
                    cylinder(d = 14.4, h = foot_recess_h + eps);
                    cylinder(d = m3_clear_d, h = base_cover_thick + 2 * eps);
                    translate([0, 0, foot_recess_h])
                        cylinder(d1 = 6.4, d2 = m3_clear_d, h = 1.6 + eps);
                }
    }
}

// ---------------------------------------------------------------------------
// 3. Rotary Encoder Knob (EC11 D-shaft)
// ---------------------------------------------------------------------------

module knob_body() {
    r = knob_d / 2;
    top_chamfer = 1.2;
    ceil_z = knob_h - 2.0;
    boss_h = ceil_z;

    difference() {
        // Outer cylinder with top chamfer
        union() {
            cylinder(r = r, h = knob_h - top_chamfer + eps);
            translate([0, 0, knob_h - top_chamfer])
                cylinder(r1 = r, r2 = r - top_chamfer, h = top_chamfer);
        }

        // Hollow underside with 45 deg roof taper (prints upside down without supports)
        difference() {
            union() {
                translate([0, 0, -eps])
                    cylinder(r = r - 2.0, h = ceil_z - 2.0 + eps);
                translate([0, 0, ceil_z - 2.0 - eps])
                    cylinder(r1 = r - 2.0, r2 = 5.8, h = 2.0 + 2 * eps);
            }
            // Central D-shaft boss
            translate([0, 0, 0.6])
                cylinder(d = 11.6, h = boss_h);
        }

        // EC11 D-shaft hole
        translate([0, 0, -eps]) {
            intersection() {
                cylinder(d = encoder_shaft_d, h = ceil_z - 0.6);
                translate([-encoder_shaft_d / 2, -encoder_shaft_d / 2, 0])
                    cube([encoder_shaft_flat, encoder_shaft_d, ceil_z]);
            }
            // Lead-in chamfer at mouth of shaft bore
            cylinder(d1 = encoder_shaft_d + 1.0, d2 = encoder_shaft_d, h = 1.0);
        }
    }
}

// ---------------------------------------------------------------------------
// 4 & 5. Vertical Stand (post_lower, post_upper, and post_one_piece)
// ---------------------------------------------------------------------------

// Top hinge clevis (fork) block at z = post_h
module post_top_head_outer() {
    intersection() {
        hull() {
            translate([0, 0, post_h - post_r - 8])
                linear_extrude(height = 1)
                    post_outer_2d();
            translate([0, 0, post_h])
                rotate([90, 0, 0])
                    cylinder(r = post_r, h = post_d, center = true);
        }
        // Keep XY footprint within post_outer_2d so the -X flat land stays coplanar
        translate([0, 0, post_h - 30])
            linear_extrude(height = 45)
                post_outer_2d();
    }
}

// Cutouts at the top of the vertical stand (wire exit slot + hinge fork + M3 bore/nut)
module post_upper_cutouts(z_bot) {
    slot_w = hinge_center_w + 2 * clearance;

    // 1) Internal teardrop wire channel from z_bot up to wire_exit_z
    translate([0, 0, z_bot - 1])
        linear_extrude(height = (wire_exit_z + 2) - (z_bot - 1))
            post_wire_2d();

    // 2) Angled wire exit slot out the +X front face (under the hinge, for the
    //    inner-corner wire loop)
    hull() {
        translate([0, 0, wire_exit_z - (wire_slot_l - wire_slot_w) - 2])
            scale([1, wire_slot_w / wire_bore_d, 1])
                sphere(d = wire_bore_d);
        translate([post_r + 1, 0, wire_exit_z])
            rotate([0, 90, 0])
                cylinder(d = wire_slot_w, h = 4, center = true);
        translate([post_r + 1, 0, wire_exit_z - (wire_slot_l - wire_slot_w)])
            rotate([0, 90, 0])
                cylinder(d = wire_slot_w, h = 4, center = true);
    }

    // 3) Hinge fork slot along Y (with 45 deg V-sloped bottom so it prints flat cleanly)
    hull() {
        translate([0, 0, post_h + post_r + 2])
            cube([post_d + 4, slot_w, 2], center = true);
        translate([0, 0, post_h - post_r - 1.5])
            cube([post_d + 4, slot_w, 0.5], center = true);
        translate([0, 0, post_h - post_r - 1.5 - slot_w / 2])
            cube([post_d + 4, 0.2, 0.2], center = true);
    }

    // 4) M3 screw hole through the hinge pivot axis [0, y, post_h]
    translate([0, 0, post_h])
        rotate([90, 0, 0])
            cylinder(d = m3_clear_d, h = post_d + 4, center = true);

    // 5) Captive M3 hex nut recess on +Y cheek (two flats parallel to X bed axis)
    translate([0, post_r - m3_nut_depth, post_h])
        rotate([-90, 0, 0])
            rotate([0, 0, 30])
                cylinder(d = m3_nut_flats / cos(30), h = m3_nut_depth + 2, $fn = 6);

    // 6) Flat seat recess on -Y cheek for the M3 screw head
    translate([0, -post_r - 1, post_h])
        rotate([-90, 0, 0])
            cylinder(d = 6.2, h = 1.6 + 1);
}

// Lower half of the vertical stand (z from -post_insert_h to post_split_z + joint_len)
module post_lower_body() {
    difference() {
        union() {
            // Main shaft from -post_insert_h to post_split_z
            translate([0, 0, -post_insert_h])
                linear_extrude(height = post_split_z + post_insert_h)
                    post_outer_2d();

            // Male interlocking spigot from post_split_z to post_split_z + joint_len
            intersection() {
                translate([0, 0, post_split_z - eps])
                    linear_extrude(height = joint_len + eps)
                        post_spigot_2d(clearance);
                // 45 deg tip chamfer at the top of the spigot
                hull() {
                    translate([0, 0, post_split_z - 1])
                        cylinder(r = post_r + 2, h = joint_len - 1.0);
                    translate([0, 0, post_split_z + joint_len - 1.0])
                        cylinder(r1 = post_r, r2 = post_r - 1.8, h = 1.0);
                }
            }
        }

        // Continuous internal wire channel
        translate([0, 0, -post_insert_h - 1])
            linear_extrude(height = post_split_z + post_insert_h + joint_len + 2)
                post_wire_2d();

        // Bottom lead-in chamfer for easy insertion into the base
        translate([0, 0, -post_insert_h - eps])
            difference() {
                cylinder(r = post_r + 2, h = 0.8);
                cylinder(r1 = post_r - 0.8, r2 = post_r, h = 0.8 + eps);
            }
    }
}

// Upper half of the vertical stand (z from post_split_z to post_h + post_r)
module post_upper_body() {
    difference() {
        union() {
            translate([0, 0, post_split_z])
                linear_extrude(height = (post_h - post_r - 6) - post_split_z)
                    post_outer_2d();
            post_top_head_outer();
        }

        // Female socket at the bottom for post_lower's spigot (with 45 deg roof taper)
        translate([0, 0, post_split_z - eps])
            linear_extrude(height = joint_len + 0.4 + eps)
                post_spigot_2d(0);
        hull() {
            translate([0, 0, post_split_z + joint_len])
                linear_extrude(height = 0.4)
                    post_spigot_2d(0);
            translate([0, 0, post_split_z + joint_len + 2.8])
                linear_extrude(height = 0.2)
                    post_wire_2d();
        }

        // Wire channel, front wire exit slot, and top hinge fork cutouts
        post_upper_cutouts(post_split_z + joint_len);
    }
}

// Unsplit full-length vertical stand (for large-format printers)
module post_one_piece_body() {
    difference() {
        union() {
            translate([0, 0, -post_insert_h])
                linear_extrude(height = (post_h - post_r - 6) + post_insert_h)
                    post_outer_2d();
            post_top_head_outer();
        }
        post_upper_cutouts(-post_insert_h);
    }
}

// ---------------------------------------------------------------------------
// 6 & 7. Horizontal LED Arm (arm_rear, arm_front, and arm_one_piece)
// ---------------------------------------------------------------------------

// Rear hinge tongue and transition into the main arm cross-section
module arm_hinge_end_outer(x_end) {
    tongue_r = arm_h / 2;
    union() {
        // Center hinge knuckle (x from -tongue_r to hinge_shoulder_x + 4)
        intersection() {
            hull() {
                translate([0, 0, 0])
                    rotate([90, 0, 0])
                        cylinder(r = tongue_r, h = hinge_center_w, center = true);
                translate([hinge_shoulder_x + 4, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height = 1)
                            intersection() {
                                arm_outer_2d();
                                square([hinge_center_w, arm_h * 2], center = true);
                            }
            }
            // Clip top at arm_top_z so the knuckle lies flush on the print bed
            translate([0, 0, (arm_top_z + arm_bot_z) / 2])
                cube([arm_len, arm_w + 2, arm_top_z - arm_bot_z], center = true);
        }

        // Smooth 45 deg widening from the center tongue into the full arm_outer_2d profile
        hull() {
            extrude_along_x(hinge_shoulder_x, hinge_shoulder_x + 0.5)
                intersection() {
                    arm_outer_2d();
                    square([hinge_center_w, arm_h * 2], center = true);
                }
            extrude_along_x(hinge_shoulder_x + 4.5, hinge_shoulder_x + 5.0)
                arm_outer_2d();
        }

        // Main arm extrusion from hinge_shoulder_x + 4.5 to x_end
        extrude_along_x(hinge_shoulder_x + 4.5, x_end)
            arm_outer_2d();
    }
}

// Cutouts at the rear of the horizontal arm (hinge hole, post clearance, wire slot, LED channel)
module arm_rear_cutouts(x_end) {
    // 1) M3 hinge pivot hole at [0, y, 0]
    rotate([90, 0, 0])
        cylinder(d = m3_clear_d, h = arm_w + 4, center = true);

    // 2) Cylindrical clearance on the outer cheeks so the arm clears the post fork
    for (sy = [-1, 1])
        translate([0, sy * (hinge_center_w / 2 + post_d / 2), 0])
            rotate([90, 0, 0])
                cylinder(r = post_r + 1.0, h = post_d, center = true);

    // 3) Angled wire entry slot at x = arm_wire_slot_x on the underside (z = arm_bot_z)
    //    leading smoothly up into the start of the LED strip cavity at x = led_start_x
    hull() {
        translate([arm_wire_slot_x - (wire_slot_l - wire_slot_w) / 2, 0, arm_bot_z - 1])
            cylinder(d = wire_slot_w, h = 2);
        translate([arm_wire_slot_x + (wire_slot_l - wire_slot_w) / 2, 0, arm_bot_z - 1])
            cylinder(d = wire_slot_w, h = 2);
        translate([arm_wire_slot_x + 6, 0, led_bed_z - 3.0])
            sphere(d = wire_slot_w);
    }
    hull() {
        translate([arm_wire_slot_x + 6, 0, led_bed_z - 3.0])
            sphere(d = wire_slot_w);
        translate([led_start_x + 2, 0, led_bed_z - 3.0])
            sphere(d = wire_slot_w + 0.5);
    }

    // 4) Continuous LED strip and diffuser channel from led_start_x to x_end
    extrude_along_x(led_start_x, x_end + 1)
        arm_led_cutout_2d();
}

// Rounded nose tip at the front of the arm (x around arm_len)
module arm_front_outer(x_start) {
    nose_x = arm_len - arm_r;
    union() {
        extrude_along_x(x_start, nose_x + eps)
            arm_outer_2d();
        // Semicircular rounded nose cap at x = nose_x .. arm_len
        intersection() {
            extrude_along_x(nose_x - 1, arm_len + 1)
                arm_outer_2d();
            translate([nose_x, 0, arm_bot_z - 1])
                cylinder(r = arm_r, h = arm_h + 2);
        }
    }
}

// Rear half of the horizontal arm (with bed-keyed interlocking tenon at x = arm_split_x)
module arm_rear_body() {
    difference() {
        union() {
            arm_hinge_end_outer(arm_split_x);
            extrude_along_x(arm_split_x - eps, arm_split_x + joint_len)
                arm_spigot_2d(clearance);
        }
        arm_rear_cutouts(arm_split_x + joint_len + 2);
    }
}

// Front half of the horizontal arm (with matching female socket at x = arm_split_x)
module arm_front_body() {
    difference() {
        arm_front_outer(arm_split_x);
        // Female socket for arm_rear's spigot
        extrude_along_x(arm_split_x - eps, arm_split_x + joint_len + 0.5)
            arm_spigot_2d(0);
        // LED strip and diffuser channel up to led_end_x
        extrude_along_x(arm_split_x - 1, led_end_x)
            arm_led_cutout_2d();
    }
}

// Unsplit full-length horizontal arm (for large-format printers)
module arm_one_piece_body() {
    difference() {
        union() {
            arm_hinge_end_outer(arm_len - arm_r);
            arm_front_outer(arm_len - arm_r - 2);
        }
        arm_rear_cutouts(led_end_x);
    }
}

// ---------------------------------------------------------------------------
// 8. Snap-in / Slide-in LED Diffuser Cover Segment (print 2x)
// ---------------------------------------------------------------------------

// 2D cross-section of the diffuser in its print orientation (z = 0 flat on bed)
module diffuser_2d() {
    w_base = led_strip_w - 2 * diffuser_clearance;
    w_peak = w_base + 2 * (groove_depth - diffuser_clearance);
    wall_t = 1.2;

    difference() {
        polygon([
            [-w_base / 2, 0],
            [-w_base / 2, 0.8],
            [-w_peak / 2, 1.8],
            [-w_base / 2, diffuser_h],
            [ w_base / 2, diffuser_h],
            [ w_peak / 2, 1.8],
            [ w_base / 2, 0.8],
            [ w_base / 2, 0]
        ]);
        // Hollow interior above diffuser_thick floor
        translate([0, diffuser_thick + (diffuser_h - diffuser_thick) / 2 + eps])
            square([w_base - 2 * wall_t, diffuser_h - diffuser_thick + 2 * eps], center = true);
    }
}

module diffuser_body(len = diffuser_seg_len) {
    rotate([90, 0, 90])
        linear_extrude(height = len, center = true)
            diffuser_2d();
}

// ---------------------------------------------------------------------------
// 9. Exposed Ribbon Cable Loop & Printable Sleeve
// ---------------------------------------------------------------------------

// Cubic Bezier evaluation helper
function bezier_pt(p0, p1, p2, p3, t) =
    pow(1 - t, 3) * p0 +
    3 * pow(1 - t, 2) * t * p1 +
    3 * (1 - t) * pow(t, 2) * p2 +
    pow(t, 3) * p3;

// Rotate a 2D [x, z] point in arm space by arm_tilt around the hinge pivot
function rot_arm_xz(pt, tilt) = [
    pt[0] * cos(tilt) - pt[1] * sin(tilt),
    pt[0] * sin(tilt) + pt[1] * cos(tilt)
];

// 3D ribbon cable loop in assembled coordinates (reacts dynamically to arm_tilt).
// Loops cleanly in the inner corner under the hinge between the +X front face
// of the vertical post and the -Z underside of the horizontal arm.
module cable_loop_assembled(tilt = 0) {
    p0 = [-post_offset_x + post_r - 1.5, 0, base_h + wire_exit_z - 3];
    p1 = [-post_offset_x + post_r + 24, 0, base_h + wire_exit_z - 14];

    arm_p3_local = [arm_wire_slot_x, arm_bot_z + 1.2];
    arm_p2_local = [arm_wire_slot_x + 10, arm_bot_z - 26];
    r3 = rot_arm_xz(arm_p3_local, tilt);
    r2 = rot_arm_xz(arm_p2_local, tilt);

    p3 = [-post_offset_x + r3[0], 0, base_h + post_h + r3[1]];
    p2 = [-post_offset_x + r2[0], 0, base_h + post_h + r2[1]];

    steps = 24;
    for (i = [0 : steps - 1]) {
        q0 = bezier_pt(p0, p1, p2, p3, i / steps);
        q1 = bezier_pt(p0, p1, p2, p3, (i + 1) / steps);
        hull() {
            translate(q0)
                scale([0.45, 1.0, 0.45])
                    sphere(d = wire_slot_w - 0.5, $fn = 24);
            translate(q1)
                scale([0.45, 1.0, 0.45])
                    sphere(d = wire_slot_w - 0.5, $fn = 24);
        }
    }
}

// Printable curved C-sleeve that lies flat on the bed (snap over 2 round hookup
// wires to give them a flat ribbon look)
module cable_sleeve_body() {
    p0 = [0, 0];
    p1 = [24, -14];
    p2 = [40, 16];
    p3 = [30, 42];
    steps = 28;
    sleeve_w = wire_slot_w - 0.5;
    sleeve_t = 2.6;

    difference() {
        for (i = [0 : steps - 1]) {
            q0 = bezier_pt(p0, p1, p2, p3, i / steps);
            q1 = bezier_pt(p0, p1, p2, p3, (i + 1) / steps);
            hull() {
                translate([q0[0], q0[1], 0])
                    cylinder(d = sleeve_t, h = sleeve_w);
                translate([q1[0], q1[1], 0])
                    cylinder(d = sleeve_t, h = sleeve_w);
            }
        }
        // Continuous wire channel along the inner side of the sleeve
        for (i = [0 : steps - 1]) {
            q0 = bezier_pt(p0, p1, p2, p3, i / steps);
            q1 = bezier_pt(p0, p1, p2, p3, (i + 1) / steps);
            hull() {
                translate([q0[0] - 0.5, q0[1], sleeve_w / 2])
                    cube([2.0, 1.6, sleeve_w - 1.4], center = true);
                translate([q1[0] - 0.5, q1[1], sleeve_w / 2])
                    cube([2.0, 1.6, sleeve_w - 1.4], center = true);
            }
        }
    }
}

// ---------------------------------------------------------------------------
// Print-Orientation Part Wrappers (all sit flat on z = 0 without supports)
// ---------------------------------------------------------------------------

// Base prints upside down (flat top face at z = 0)
module part_base() {
    translate([0, 0, base_h])
        rotate([180, 0, 0])
            base_body();
}

// Base cover prints with its flat inner face at z = 0 (countersinks and foot recesses on top)
module part_base_cover() {
    translate([0, 0, base_cover_thick])
        rotate([180, 0, 0])
            base_cover_body();
}

// Knob prints upside down (flat top face at z = 0)
module part_knob() {
    translate([0, 0, knob_h])
        rotate([180, 0, 0])
            knob_body();
}

// Post segments print horizontally with their -X flat land resting on z = 0
module part_post_lower() {
    mid_z = (post_split_z + joint_len - post_insert_h) / 2;
    translate([0, 0, -post_back_x])
        rotate([0, -90, 0])
            translate([0, 0, -mid_z])
                post_lower_body();
}

module part_post_upper() {
    mid_z = (post_split_z + post_h + post_r) / 2;
    translate([0, 0, -post_back_x])
        rotate([0, -90, 0])
            translate([0, 0, -mid_z])
                post_upper_body();
}

module part_post_one_piece() {
    mid_z = (post_h + post_r - post_insert_h) / 2;
    translate([0, 0, -post_back_x])
        rotate([0, -90, 0])
            translate([0, 0, -mid_z])
                post_one_piece_body();
}

// Arm segments print upside down with their flat top crown (arm_top_z) on z = 0
module part_arm_rear() {
    mid_x = (arm_split_x + joint_len - post_r) / 2;
    translate([-mid_x, 0, arm_top_z])
        rotate([180, 0, 0])
            arm_rear_body();
}

module part_arm_front() {
    mid_x = (arm_split_x + arm_len) / 2;
    translate([-mid_x, 0, arm_top_z])
        rotate([180, 0, 0])
            arm_front_body();
}

module part_arm_one_piece() {
    mid_x = (arm_len - post_r) / 2;
    translate([-mid_x, 0, arm_top_z])
        rotate([180, 0, 0])
            arm_one_piece_body();
}

// ---------------------------------------------------------------------------
// Assembled View & Print Plate Layout
// ---------------------------------------------------------------------------

module assembly() {
    ex = explode;

    // 1) Base shell
    color(c_body)
        base_body();

    // 2) Base bottom cover
    color(c_cover)
        translate([0, 0, -ex * 0.8])
            base_cover_body();

    // 3) Rotary encoder knob
    color(c_body)
        translate([knob_offset_x, 0, base_h + 0.5 + ex * 0.6])
            knob_body();

    // 4) Lower vertical post
    color(c_body)
        translate([-post_offset_x, 0, base_h + ex * 0.5])
            post_lower_body();

    // 5) Upper vertical post
    color(c_body)
        translate([-post_offset_x, 0, base_h + ex * 1.4])
            post_upper_body();

    // 6) Pivoting horizontal arm assembly at [x = -post_offset_x, y = 0, z = base_h + post_h]
    translate([-post_offset_x, 0, base_h + post_h + ex * 1.8])
        rotate([0, -arm_tilt, 0]) {
            // Rear arm half
            color(c_body)
                arm_rear_body();

            // Front arm half
            color(c_body)
                translate([ex * 0.9, 0, 0])
                    arm_front_body();

            // Two snap-in diffuser segments
            color(c_diffuser) {
                translate([led_start_x + diffuser_seg_len / 2, 0, arm_bot_z + 0.8 - ex * 0.6])
                    diffuser_body(diffuser_seg_len);
                translate([led_start_x + diffuser_seg_len * 1.5 + 0.4 + ex * 0.9, 0, arm_bot_z + 0.8 - ex * 0.6])
                    diffuser_body(diffuser_seg_len);
            }

            // Optional M3x16 hinge screw and hex nut visualization
            if (show_hardware) {
                color(c_metal) {
                    rotate([90, 0, 0])
                        cylinder(d = 3.0, h = post_d - 1, center = true);
                    translate([0, -post_r + 1.2, 0])
                        rotate([90, 0, 0])
                            cylinder(d = 5.5, h = 2.0);
                    translate([0, post_r - m3_nut_depth, 0])
                        rotate([-90, 0, 0])
                            rotate([0, 0, 30])
                                cylinder(d = m3_nut_flats / cos(30), h = 2.4, $fn = 6);
                }
            }
        }

    // 7) Exposed ribbon cable loop
    if (show_cable_loop) {
        color(c_cable)
            translate([0, 0, ex * 1.4])
                cable_loop_assembled(arm_tilt);
    }
}

// All printable parts laid out flat on z = 0
module print_plate() {
    // Base & cover in the -Y half
    translate([-78, -55, 0])
        part_base();
    translate([78, -55, 0])
        part_base_cover();
    translate([0, -125, 0])
        part_knob();

    // Long tubular segments and diffusers stacked along X in the +Y half
    translate([0, 32, 0])
        part_post_lower();
    translate([0, 54, 0])
        part_post_upper();
    translate([0, 76, 0])
        part_arm_rear();
    translate([0, 98, 0])
        part_arm_front();
    translate([0, 116, 0])
        diffuser_body(diffuser_seg_len);
    translate([0, 132, 0])
        diffuser_body(diffuser_seg_len);

    if (show_cable_loop) {
        translate([-18, -172, 0])
            cable_sleeve_body();
    }
}

// ---------------------------------------------------------------------------
// Entry Point
// ---------------------------------------------------------------------------

if (part == "assembly")            assembly();
else if (part == "print_plate")    print_plate();
else if (part == "base")           part_base();
else if (part == "base_cover")     part_base_cover();
else if (part == "knob")           part_knob();
else if (part == "post_lower")     part_post_lower();
else if (part == "post_upper")     part_post_upper();
else if (part == "arm_rear")       part_arm_rear();
else if (part == "arm_front")      part_arm_front();
else if (part == "diffuser")       diffuser_body(diffuser_seg_len);
else if (part == "cable_sleeve")   cable_sleeve_body();
else if (part == "post_one_piece") part_post_one_piece();
else if (part == "arm_one_piece")  part_arm_one_piece();
