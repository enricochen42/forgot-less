// ============================================================================
// Smart Tag - 3D Case v5 for Seeed Studio XIAO nRF52840 (BLE / BLE Sense)
// 4x M2 self-tapping screw closure (MYHONGLE kit) + keychain loop
// Optimized for support-free FDM printing (0.4 mm nozzle, 0.2 mm layer height)
// ============================================================================

/* [View and Print] */
// Part to generate: "both" (print-ready), "base", "lid", "assembled"
part = "both"; // [both, base, lid, assembled]
// Spacing between base and lid in "both" mode (mm)
part_spacing = 6.0;

/* [Screws (MYHONGLE Pan Head Self-Tapping Kit)] */
// M2 screw length selected from kit (mm): 6 (compact default), 8, 10, 12
screw_len = 6.0; // [6, 8, 10, 12]
// Self-tapping pilot hole diameter in the lid (mm: calibrated at 2.2 mm)
screw_pilot_d = 2.2;
// Clearance hole diameter in the base (mm, oversized for free sliding)
screw_clear_d = 2.6;
// Counterbore diameter for M2 pan head screw (mm)
screw_head_d = 4.6;
// Minimum counterbore depth for M2 screw head (mm, head ~1.5 mm -> flush)
screw_head_h = 1.9;

/* [Keychain Loop] */
// Include integrated keychain loop on the side opposite to USB-C
include_loop = true;
// Inner diameter of keychain loop hole (mm)
loop_inner_d = 5.0;
// Wall width around loop hole (mm: 2.0 mm = 5 perimeters, compact yet strong)
loop_wall = 2.0;
// Loop height/thickness (mm: 2.4 mm like a key, fits standard keyrings)
loop_h = 2.4;

/* [Logo] */
// Logo style: "debossed" (recommended: 0 bridges, 0 supports, PCB retention pins active)
// or "embossed" (raised, lid printed upright)
logo_style = "debossed"; // [debossed, embossed]
// Deboss depth or emboss height (mm)
logo_depth = 0.6;
// Logo width on the lid (mm)
logo_width = 18.0;
// Logo rotation (degrees: 0 = along X, 90 = along Y)
logo_rotation = 0;
// Logo stroke width offset (mm, useful for calibrating with a 0.4 mm nozzle)
logo_offset = 0.0;

/* [Case Options] */
// Extra clearance below PCB (mm): 1.2 mm for wires/pads; for LiPo use 5.5+ mm and M2x10/12 screws
extra_bottom_h = 1.2;
// PCB retention pins under the lid (active in "debossed" mode)
include_pcb_pins = true;
// Add 2 mm through-hole for Reset button access with a pin
include_reset_hole = false;
// Add small LED window near USB-C
include_led_window = false;
// Alignment lip clearance between base and lid (mm)
align_tol = 0.25;

/* [Seeed Studio XIAO nRF52840 PCB Dimensions] */
pcb_l = 21.0;          // PCB length (X axis, USB-C at -X, BLE antenna at +X)
pcb_w = 17.5;          // PCB width (Y axis)
pcb_t = 1.2;           // PCB thickness
pcb_clear = 0.35;      // Per-side clearance around PCB
comp_top_h = 3.8;      // Max component height above PCB (USB-C ~3.2 mm)

/* [Structural Parameters] */
wall_x = 2.2;          // Short-side wall thickness (USB-C and antenna sides)
floor_t = 1.6;         // Base floor thickness
lid_t = 1.8;           // Lid roof thickness (above cavity)
corner_r = 3.2;        // Outer corner fillet radius
align_lip_h = 0.8;     // Anti-shear alignment lip height
$fn = 48;

// ============================================================================
// Derived Calculations
// ============================================================================
inner_l = pcb_l + 2 * pcb_clear;  // 21.7 mm
inner_w = pcb_w + 2 * pcb_clear;  // 18.2 mm

// Position of the 4 M2 screws (along +Y and -Y sides to keep the USB-C wall thin)
screw_x = inner_l / 2 - 2.6;      // +-8.25 mm
screw_y = inner_w / 2 + 3.0;      // +-12.1 mm

outer_l = inner_l + 2 * wall_x;   // 26.1 mm
outer_w = 2 * (screw_y + 3.2);    // 30.6 mm

cavity_h = extra_bottom_h + pcb_t + comp_top_h;
total_h = floor_t + cavity_h + lid_t; // 9.6 mm default

// Split plane between base and lid:
// The base ends just above the PCB; the lid drops down to cover the components,
// ensuring deep thread engagement in the solid side walls of the lid.
base_h = floor_t + extra_bottom_h + pcb_t + 0.2; // 4.2 mm default
lid_h = total_h - base_h;                        // 5.4 mm default

// Screw head counterbore depth: adapts automatically if longer screws are chosen,
// leaving at least 1.3 mm of solid roof above the screw tip
z_seat = max(screw_head_h, total_h - 1.3 - screw_len);
// Pilot hole depth in the lid (upward from the split plane)
pilot_depth = min(lid_h - 1.1, max(2.5, (z_seat + screw_len - base_h) + 0.5));

// USB-C port and external 45-degree chamfer for thick cable housings (-X side)
usbc_w = 10.0;
usbc_plug_w = 13.0;
usbc_recess_d = 1.1;
usbc_z_bottom = floor_t + extra_bottom_h + pcb_t - 0.3; // 3.7 mm
usbc_z_top = floor_t + extra_bottom_h + pcb_t + 3.5;    // 7.5 mm

// ============================================================================
// 2D Logo Geometry (embedded vector path)
// ============================================================================
module logo_2d() {
    points = [
        [-0.3685, 0.3273], [-0.3974, 0.3042], [-0.4422, 0.2565], [-0.4697, 0.2132], [-0.4884, 0.1684], [-0.4986, 0.1207],
        [-0.4986, 0.0701], [-0.4884, 0.0296], [-0.474, -0.0007], [-0.4566, -0.0253], [-0.4436, -0.0383], [-0.4075, -0.0643],
        [-0.3613, -0.0816], [-0.3194, -0.0874], [-0.3078, -0.112], [-0.289, -0.1395], [-0.2688, -0.1597], [-0.2486, -0.1741],
        [-0.2211, -0.1871], [-0.2009, -0.1929], [-0.1069, -0.2045], [-0.0708, -0.2218], [-0.0434, -0.2478], [-0.0231, -0.2825],
        [0.0318, -0.3504], [0.065, -0.3837], [0.0983, -0.4082], [0.1228, -0.4184], [0.1474, -0.4184], [0.159, -0.414],
        [0.1777, -0.3981], [0.1893, -0.3793], [0.198, -0.3548], [0.2038, -0.3201], [0.2052, -0.271], [0.2095, -0.2608],
        [0.2182, -0.2522], [0.2948, -0.2522], [0.3208, -0.2478], [0.3569, -0.2348], [0.3858, -0.2175], [0.4118, -0.1958],
        [0.4393, -0.164], [0.4697, -0.1105], [0.4841, -0.073], [0.4913, -0.0455], [0.4971, -0.0051], [0.4971, 0.0542],
        [0.4913, 0.0903], [0.4812, 0.1236], [0.4581, 0.1727], [0.4379, 0.203], [0.4104, 0.2363], [0.3584, 0.2854],
        [0.2919, 0.3316], [0.224, 0.3663], [0.1488, 0.3938], [0.0968, 0.4068], [0.0535, 0.414], [-0.013, 0.4198],
        [-0.0564, 0.4198], [-0.1416, 0.4126], [-0.2283, 0.3938], [-0.2977, 0.3678], [0.3396, 0.047], [0.3815, -0.0036],
        [0.4017, -0.047], [0.4075, -0.0932], [0.4017, -0.1192], [0.3931, -0.1395], [0.3815, -0.1553], [0.3613, -0.1741],
        [0.3223, -0.1944], [0.2919, -0.2016], [0.211, -0.1987], [0.1951, -0.203], [0.1763, -0.2146], [0.1604, -0.2348],
        [0.1532, -0.2551], [0.1503, -0.3129], [0.1445, -0.3461], [0.1329, -0.362], [0.1243, -0.3634], [0.104, -0.3533],
        [0.0694, -0.3158], [0.0231, -0.2522], [-0.0058, -0.2059], [0.0968, -0.164], [0.1561, -0.1337], [0.2211, -0.0932],
        [0.25, -0.0715], [0.289, -0.0354], [0.315, -0.0007], [0.3266, 0.0238], [0.3324, 0.047], [-0.0419, 0.0412],
        [-0.0434, 0.0267], [-0.052, 0.0123], [-0.0694, -0.0022], [-0.0997, -0.0152], [-0.1517, -0.0267], [-0.1936, -0.0311],
        [-0.2702, -0.0325], [-0.2731, -0.0296], [-0.2717, -0.0007], [-0.2659, 0.0152], [-0.2529, 0.0368], [-0.2254, 0.0629],
        [-0.185, 0.0831], [-0.1373, 0.0918], [-0.1171, 0.0918], [-0.091, 0.0874], [-0.0621, 0.0744], [-0.0491, 0.0614],
        [-0.4451, 0.1105], [-0.4408, 0.1366], [-0.4249, 0.177], [-0.4147, 0.1958], [-0.3873, 0.2334], [-0.3382, 0.2796],
        [-0.2991, 0.3042], [-0.2876, 0.3071], [-0.2876, 0.2738], [-0.2803, 0.2464], [-0.263, 0.2247], [-0.2327, 0.2074],
        [-0.1749, 0.1929], [0.0217, 0.1756], [0.0983, 0.164], [0.1561, 0.151], [0.2081, 0.1337], [0.2442, 0.1149],
        [0.2717, 0.0874], [0.2789, 0.0614], [0.276, 0.0441], [0.2673, 0.0253], [0.2471, -0.0007], [0.2254, -0.021],
        [0.172, -0.06], [0.1171, -0.0918], [0.0549, -0.1221], [0.0101, -0.1409], [-0.0607, -0.164], [-0.1055, -0.1496],
        [-0.1734, -0.1423], [-0.2023, -0.1351], [-0.2298, -0.1207], [-0.2514, -0.099], [-0.2558, -0.0903], [-0.2529, -0.0874],
        [-0.1749, -0.0831], [-0.1069, -0.073], [-0.0607, -0.0585], [-0.0275, -0.0383], [-0.0101, -0.021], [0.0029, 0.0022],
        [0.0087, 0.0224], [0.0087, 0.0499], [0.0043, 0.0701], [-0.0058, 0.0889], [-0.0289, 0.112], [-0.0578, 0.1279],
        [-0.0751, 0.1337], [-0.1301, 0.1409], [-0.1676, 0.138], [-0.2009, 0.1308], [-0.224, 0.1221], [-0.25, 0.1091],
        [-0.2702, 0.0947], [-0.3035, 0.0585], [-0.315, 0.0368], [-0.3266, 0.0051], [-0.328, -0.0195], [-0.3324, -0.0311],
        [-0.3555, -0.0267], [-0.3815, -0.0152], [-0.409, 0.0051], [-0.4234, 0.0224], [-0.435, 0.0426], [-0.4436, 0.0686],
        [-0.2298, 0.3056], [-0.2211, 0.3215], [-0.2095, 0.3345], [-0.1821, 0.349], [-0.1055, 0.3634], [-0.0434, 0.3663],
        [0.0202, 0.3634], [0.091, 0.3519], [0.1358, 0.3403], [0.2081, 0.3129], [0.2572, 0.2883], [0.302, 0.2594],
        [0.3396, 0.229], [0.3858, 0.1799], [0.4133, 0.1395], [0.4306, 0.1033], [0.4422, 0.0571], [0.4451, 0.0325],
        [0.4436, 0.0123], [0.4393, 0.0123], [0.3931, 0.073], [0.3483, 0.1149], [0.2919, 0.1539], [0.2413, 0.1785],
        [0.1763, 0.2016], [0.0867, 0.2218], [0.0087, 0.2319], [-0.1604, 0.2464], [-0.1965, 0.2536], [-0.2168, 0.2623],
        [-0.2298, 0.2738], [-0.2327, 0.2811]
    ];
    paths = [
        [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63],
        [64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94],
        [95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113],
        [114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179],
        [180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211]
    ];
    offset(delta = logo_offset)
        rotate([0, 0, logo_rotation])
            scale([logo_width, logo_width])
                polygon(points = points, paths = paths);
}

// ============================================================================
// Helper Primitives
// ============================================================================
module rounded_rect(l, w, r) {
    r_clamped = min(r, min(l, w) / 2 - 0.01);
    offset(r = r_clamped)
        square([l - 2 * r_clamped, w - 2 * r_clamped], center = true);
}

module rounded_box(l, w, h, r) {
    linear_extrude(height = h)
        rounded_rect(l, w, r);
}

// 45-degree trapezoidal chamfer for USB-C opening (prevents overhangs)
module usbc_chamfer_cut(w_inner, w_outer, depth, z_start, z_end) {
    if (z_end > z_start) {
        translate([-outer_l / 2 - 0.05, 0, z_start])
            linear_extrude(height = z_end - z_start)
                polygon([
                    [0, -w_outer / 2],
                    [depth + 0.05, -w_inner / 2],
                    [depth + 0.05,  w_inner / 2],
                    [0,  w_outer / 2]
                ]);
    }
}

// ============================================================================
// BASE (bottom shell with recessed screw seats and keychain loop)
// ============================================================================
module case_base() {
    loop_outer_r = loop_inner_d / 2 + loop_wall;
    loop_center_x = outer_l / 2 + loop_inner_d / 2 + 1.2;

    difference() {
        union() {
            // Main base body
            rounded_box(outer_l, outer_w, base_h, corner_r);

            // Inner perimeter alignment lip (prevents lateral shift)
            translate([0, 0, base_h - 0.01])
                difference() {
                    rounded_box(inner_l + 1.8, inner_w + 1.8, align_lip_h + 0.01, max(0.8, corner_r - 1.2));
                    translate([0, 0, -0.1])
                        rounded_box(inner_l, inner_w, align_lip_h + 0.3, max(0.5, corner_r - wall_x));
                }

            // Slim keychain loop on +X side (flush at z=0 -> 0 supports)
            if (include_loop) {
                loop_z = min(loop_h, base_h);
                linear_extrude(height = loop_z)
                    hull() {
                        translate([outer_l / 2 - 2.0, 0])
                            square([2.0, loop_outer_r * 2.0], center = true);
                        translate([loop_center_x, 0])
                            circle(r = loop_outer_r);
                    }
            }
        }

        // Main internal cavity
        translate([0, 0, floor_t])
            rounded_box(inner_l, inner_w, base_h + align_lip_h + 1.0, max(0.5, corner_r - wall_x));

        // Keychain loop hole (with lead-in chamfers calibrated to loop_h)
        if (include_loop) {
            loop_z = min(loop_h, base_h);
            translate([loop_center_x, 0, -0.1])
                cylinder(h = loop_z + 0.2, d = loop_inner_d);
            // Lead-in chamfers for smooth keyring sliding
            translate([loop_center_x, 0, -0.05])
                cylinder(h = 0.45, d1 = loop_inner_d + 0.8, d2 = loop_inner_d);
            translate([loop_center_x, 0, loop_z - 0.40])
                cylinder(h = 0.45, d1 = loop_inner_d, d2 = loop_inner_d + 0.8);
        }

        // 4 counterbored through-holes for bottom-entry M2 screws
        for (sx = [-screw_x, screw_x]) {
            for (sy = [-screw_y, screw_y]) {
                // Screw head counterbore
                translate([sx, sy, -0.1])
                    cylinder(h = z_seat + 0.1, d = screw_head_d);
                // M2 shaft clearance hole
                translate([sx, sy, z_seat - 0.1])
                    cylinder(h = base_h - z_seat + 0.3, d = screw_clear_d);
            }
        }

        // Lower USB-C cutout on -X side (if it extends below base_h)
        if (usbc_z_bottom < base_h + align_lip_h) {
            translate([-outer_l / 2 + wall_x / 2 - 0.2, 0, usbc_z_bottom + (base_h + align_lip_h - usbc_z_bottom + 0.5) / 2])
                cube([wall_x + 1.2, usbc_w, base_h + align_lip_h - usbc_z_bottom + 0.5], center = true);
            usbc_chamfer_cut(
                usbc_w,
                usbc_plug_w,
                usbc_recess_d,
                max(1.0, usbc_z_bottom - 0.5),
                base_h + align_lip_h + 0.2
            );
        }
    }

    // PCB support rails along long sides (center kept clear for wires/battery)
    if (extra_bottom_h > 0.2) {
        ledge_w = 1.3;
        ledge_l = inner_l - 3.0;
        for (sy = [-1, 1]) {
            translate([0, sy * (inner_w / 2 - ledge_w / 2 + 0.05), floor_t + extra_bottom_h / 2 - 0.05])
                cube([ledge_l, ledge_w, extra_bottom_h + 0.1], center = true);
        }
    }
}

// ============================================================================
// LID (top shell with logo, M2 pilot holes, and PCB retention pins)
// ============================================================================
module case_lid() {
    lid_cav_h = lid_h - lid_t; // Internal cavity height in lid (3.6 mm)
    pin_h = lid_cav_h - 0.05;  // Lightly touches the top surface of the PCB

    // Local USB-C coordinates relative to lid base (z=0 -> base_h)
    usbc_lid_top = max(0.5, usbc_z_top - base_h);

    difference() {
        union() {
            // Lid body
            rounded_box(outer_l, outer_w, lid_h, corner_r);

            // Raised logo (when embossed)
            if (logo_style == "embossed") {
                translate([0, 0, lid_h - 0.01])
                    linear_extrude(height = logo_depth + 0.01)
                        logo_2d();
            }
        }

        // Internal cavity for components above PCB
        translate([0, 0, -0.05])
            rounded_box(inner_l, inner_w, lid_cav_h + 0.05, max(0.5, corner_r - wall_x));

        // Groove for the base alignment lip
        translate([0, 0, -0.05])
            rounded_box(
                inner_l + 1.8 + 2 * align_tol,
                inner_w + 1.8 + 2 * align_tol,
                align_lip_h + 0.15,
                max(0.8, corner_r - 1.2 + align_tol)
            );

        // 4 blind pilot holes for M2 self-tapping screws (surrounded by solid wall)
        for (sx = [-screw_x, screw_x]) {
            for (sy = [-screw_y, screw_y]) {
                translate([sx, sy, -0.1])
                    cylinder(h = pilot_depth + 0.1, d = screw_pilot_d);
                // Small conical lead-in to start the self-tapping screw straight
                translate([sx, sy, -0.05])
                    cylinder(h = 0.50, d1 = screw_pilot_d + 0.5, d2 = screw_pilot_d);
            }
        }

        // Upper USB-C opening on -X side + 45-degree chamfer
        translate([-outer_l / 2 + wall_x / 2 - 0.2, 0, usbc_lid_top / 2 - 0.1])
            cube([wall_x + 1.2, usbc_w, usbc_lid_top + 0.2], center = true);
        usbc_chamfer_cut(
            usbc_w,
            usbc_plug_w,
            usbc_recess_d,
            -0.1,
            min(lid_cav_h + 0.3, usbc_lid_top + 0.5)
        );

        // Engraved logo (when debossed)
        if (logo_style == "debossed") {
            translate([0, 0, lid_h - logo_depth])
                linear_extrude(height = logo_depth + 0.2)
                    logo_2d();
        }

        // Optional Reset button hole (next to USB-C, -X side)
        if (include_reset_hole) {
            translate([-pcb_l / 2 + 2.8, -5.8, -0.1])
                cylinder(h = lid_h + 0.3, d = 2.0);
        }

        // Optional LED window (near USB-C side)
        if (include_led_window) {
            translate([-pcb_l / 2 + 2.8, 5.2, -0.1])
                cylinder(h = lid_h + 0.3, d = 1.6);
        }
    }

    // PCB retention pins: clamp the PCB vertically along the side edges
    if (include_pcb_pins && logo_style == "debossed") {
        for (px = [-1.5, 6.5]) {
            for (sy = [-1, 1]) {
                translate([px, sy * (pcb_w / 2 - 1.35), lid_cav_h - pin_h])
                    cylinder(h = pin_h + 0.05, d1 = 1.8, d2 = 2.2);
            }
        }
    }
}

// ============================================================================
// Assembly / Print Layout
// ============================================================================
if (part == "base") {
    case_base();
} else if (part == "lid") {
    if (logo_style == "debossed") {
        // Flipped upside down: roof on build plate -> 0 bridges, 0 supports, pins pointing up
        translate([0, 0, lid_h])
            rotate([180, 0, 0])
                case_lid();
    } else {
        case_lid();
    }
} else if (part == "both") {
    // Base on the left (offset slightly to leave room for the loop), lid on the right
    loop_extra = include_loop ? (loop_inner_d + loop_wall + 2.0) : 0;
    translate([-(outer_l / 2 + part_spacing / 2 + loop_extra / 2), 0, 0])
        case_base();
    translate([outer_l / 2 + part_spacing / 2 + loop_extra / 2, 0, 0]) {
        if (logo_style == "debossed") {
            translate([0, 0, lid_h])
                rotate([180, 0, 0])
                    case_lid();
        } else {
            case_lid();
        }
    }
} else if (part == "assembled") {
    // Assembled preview (semi-transparent lid in preview)
    color("SteelBlue") case_base();
    color("White", 0.85)
        translate([0, 0, base_h])
            case_lid();
}
