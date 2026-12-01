// ============================================================================
// FINDER - COMPACT VERSION (v92-compact)
// External enclosure dimensions: 104 x 136 x 44.5 mm (+ top AM2302 pod on +Y)
// v92-compact updates:
//   1. Slightly widened the two through-slots for the 6x6 mm tactile button leads in
//      single_button_bracket(): slot_w increased from 1.7 to 2.2 mm (+0.5 mm, outward to
//      X = +-5.2 mm while keeping the 6.0 mm central island unchanged) and length along Y
//      increased from 7.0 to 7.6 mm (+0.6 mm, leaving 3.2 mm wall on the +-Y edges).
// v91-compact updates (from v89-compact, bot_under_d = 4.5 mm kept):
//   1. Added a 45° chamfer also on the upper outer side of the microSD + Power slot in
//      microsd_slot_cutout() (outer section raised by +1.3 mm up to Z = 15.7 mm over 1.3 mm
//      depth -> continuous 45° bevel on all 3 sides, zero print supports;
//      applied 1:1 to both base_shell() and the usb_test test model).
// v89-compact updates:
//   1. Increased the clearance between the outer edge of the Raspberry Pi 5 standoffs and the
//      inner face of the +X and -Y walls from 0.60 mm to 1.50 mm (rpi_standoff_wall_gap = 1.5):
//      - rpi_right_x = +48.85 mm, rpi_bot_y = -64.85 mm (nominal PCB edge 0.75 mm from walls);
//      - Standoffs: bottom-right [+45.35, -61.35], top-right [+45.35, -3.35], bottom-left [-3.65, -61.35], top-left [-3.65, -3.35];
//      - USB-C/micro-HDMI ports, microSD+Power slot (X in [9.25, 38.35]), rear vents, and the
//        usb_test test model shift automatically accordingly.
// v88-compact updates:
//   1. Eliminated the step on the lower curvature of the microSD + Power slot in
//      microsd_slot_cutout(): limited the internal breakthrough of the vertical section to -L/2 + wall + 0.1
//      (previously protruded by +1.0 mm invading the bottom curve after reducing bot_under_d to 4.5 mm)
//      and set the bottom radius to r = 2.0 mm so the arc starts tangent and continuous at exactly
//      Y = -65.50 mm with no steps (in both base_shell() and usb_test).
// v87-compact updates:
//   1. Reduced by 2.0 mm the length of the bottom (-Z) extension of the
//      microSD + Power slot in microsd_slot_cutout() (bot_under_d from 6.5 to 4.5 mm -> Y up to -63.5 mm),
//      automatically applied to both base_shell() and the usb_test test model.
// v86-compact updates:
//   1. Shifted all 4 Raspberry Pi 5 standoffs along -Y as well so that the outer edge
//      of the 2 lower standoffs (Ø 5.5 mm) is exactly rpi_standoff_wall_gap = 0.60 mm
//      from the inner face of the bottom -Y wall (Y_center = -62.25 mm, rpi_bot_y = -65.75 mm).
//      USB-C and micro-HDMI ports shift automatically along with the standoffs.
//   2. Reduced the width of the microSD + Power slot from the right side by 1.4 mm (bot_slot_x1
//      from rpi_right_x - 9.1 to rpi_right_x - 10.5 -> X in [10.15, 39.25] mm, width 29.10 mm);
//      extracted the reusable module microsd_slot_cutout() shared 1:1 with usb_test.
//   3. Updated the "usb_test" test model (usb_test_base) with a compact L-shaped footprint:
//      now includes both the +X wall (USB-C + 2x micro-HDMI + 2 right standoffs) and the -Y wall
//      (microSD + Power slot + bottom-left RPi 5 standoff at [-2.75, -62.25]).
// v85-compact updates:
//   1. Shifted all 4 Raspberry Pi 5 standoffs (in base_shell() and usb_test_base()) toward +X
//      by +1.65 mm so that the outer edge of the 2 right standoffs (Ø 5.5 mm) is exactly
//      rpi_standoff_wall_gap = 0.60 mm from the inner face of the +X wall (X_center = 46.25 mm).
//      The microSD+Power slot (+1.65 mm), rear vents, and RPi 5 preview ghost
//      are also automatically shifted via rpi_right_x.
//   2. Added a second M2.5x12 screw on the AM2302 pod at the opposite end (+X in base_shell/pod_test,
//      -Y in am2302_pod_lid): internal standoff 5.8 mm tall (bearing directly on the 8.2 mm collar
//      without sensor tab), Ø 2.60 mm pilot hole, and double-bridged counterbore identical to the -X side.
// v84-compact updates:
//   1. Restored the sharp 90° external recess (flat step, not tapered) on the USB-C
//      and 2x micro-HDMI ports in rpi_port_cutouts() (depth 1.3 mm, h = 7.2 mm, width 12.8 / 10.8 / 10.8 mm).
//   2. Added the top-right Raspberry Pi 5 standoff ([+44.6, -2.0]) in usb_test_base() as well
//      and extended usb_test_y1 from -15.0 to +2.0 mm for full support under both right standoffs.
// v83-compact updates:
//   1. Updated the "usb_test" test model (usb_test_base): added the bottom-right
//      Raspberry Pi 5 standoff ([+44.6, -60.0], h = 4.5 mm, OD = 5.5 mm, ID = 2.2 mm)
//      and extended usb_test_y0 from -62.0 to -64.0 mm to ensure full support under the standoff.
// v82-compact updates:
//   1. Resolved interference between the pod lid collar (am2302_pod_lid) and the AM2302 body:
//      - Reduced the lower collar from Ø 6.4 mm to Ø 5.0 mm and flattened it on the side facing the
//        sensor body (-Y) at 2.30 mm from the hole center (gained +0.90 mm clearance from AM2302 body);
//      - M2.5 through-hole set to Ø 3.00 mm (leaves 0.80 mm solid wall on the flattened side);
//      - Upper reinforcement around the counterbore reduced to Ø 7.0 mm and stopped at Z = 3.8 mm
//        (Z_pod = 14.2 mm -> +0.50 mm above AM2302 body), with M2.5x12 counterbore at 3.4 mm depth.
//   2. Fully adapted the internal pod standoff (am2302_pod_internals + pilot hole) to M2.5:
//      - Reduced outer diameter from 6.2 mm (M3) to 5.2 mm (M2.5);
//      - Increased m25_pilot_d to 2.60 mm (~2.25 mm actual after FDM shrinkage, 1.30 mm radial wall).
// v81-compact updates:
//   1. Adapted am2302_pod_lid() for M2.5x12 screws (no changes to base_shell or front_cover):
//      - Deepened the screw head counterbore from 0.6 mm to 3.8 mm (Ø 5.4 mm, stepped double bridge):
//        with M2.5x12 the screw engages 3.8 mm into the 5.0 mm pilot hole (1.2 mm bottom margin) and the
//        head (button or socket head) sits completely flush inside.
//      - Reinforced the upper part of the collar (Ø 7.4 mm up to Z = 4.4 mm, trimmed to the outer edge
//        of the centering lip) to ensure solid walls around the deep counterbore.
// v80-compact updates:
//   1. Converted the AM2302 pod fastener (base_shell, pod_test, and am2302_pod_lid) from M3 to M2.5
//      (the hole in the AM2302 mounting tab accepts M2.5, not M3):
//      - Blind pilot hole in the pod standoff: Ø m25_pilot_d = 2.55 mm (~2.20 mm actual after FDM shrinkage);
//      - Through-hole in am2302_pod_lid(): Ø 3.10 mm (~2.75 mm actual) with double bridge;
//      - M2.5 screw head counterbore (M2.5x16 or M2.5x14): Ø 5.4 mm, depth 0.6 mm.
//      (The 4 cover closure holes remain unchanged for M3 screws: m3_pilot_d = 3.05 mm / through-hole 3.60 mm.)
// v79-compact updates:
//   1. Added an internal light-baffle/tunnel collar around the Camera Module 3 window
//      in front_cover() (wall thickness 1.2 mm -> outer footprint 15.0 x 15.0 mm, 0.50 mm clearance
//      from M2 standoffs; height 5.1 mm above wall -> leaves 2.0 mm clearance above the PCB for
//      ribbon connector and SMDs, hiding the case interior with zero print supports).
//   2. Extracted reusable modules cam_mount_positive() and cam_mount_cutout() and added the
//      quick test model "cam_test" (32 x 30 mm plate, 1:1 with front_cover).
// v78-compact updates:
//   1. Ethernet plug (ethernet_plug): resized the internal fingernail notch (6.0 x 1.40 mm,
//      Z = cap_t - 1.0 .. cap_t) to stay confined within the flange lip (0.225 mm
//      margin from the internal stem: zero unsupported overhangs when printing).
//   2. Fixed the Ethernet plug orientation in the "assembly" preview (rotate([90, 0, 0]),
//      consistent with eth_test_closed).
//   3. Increased build-plate spacing in pod_test_plate() from 3.5 to 7.5 mm to prevent brim/skirt
//      overlap; cleaned up usb_test comment and unused local variables in base_shell().
// v77-compact updates:
//   1. New test model "pod_test" (+ "pod_test_assembly"): complete AM2302 pod with
//      +Y wall section, cable pass-through, standoffs, vents, and M3 boss (Ø 3.05 mm)
//      placed flat at Z = 0 next to am2302_pod_lid() (zero supports).
//   2. Extracted reusable modules am2302_pod_shell_body(), am2302_pod_cutouts(),
//      am2302_pod_internals(), and am2302_pod_pilot_hole() so base_shell() and pod_test
//      share 1:1 geometry.
// v76-compact updates:
//   1. USB-C and 2x micro-HDMI ports (rpi_port_cutouts): removed external recess/enlargement,
//      restored constant-section cutouts across the full wall thickness (wall = 2.4 mm).
//   2. M3 pilot holes on base_shell() and screw_test_base() (4 closure bosses + AM2302 pod boss)
//      increased from 2.90 to 3.05 mm (unified parameter m3_pilot_d = 3.05) for clean M3 threading.
//   3. Ethernet plug (ethernet_plug): moved the fingernail notch from the outer face (Z = 0)
//      to the inner edge of the flange (Z = cap_t - 1.0 .. cap_t, case wall side) so it stays
//      hidden from the front and allows prying from inside outward.
//   4. New test model "pir_test": compact plate (38 x 34 x 2.4 mm) with Fresnel dome hole
//      and 2 M2 standoffs identical 1:1 to front_cover() for testing HC-SR501 PIR fit.
// v75-compact updates:
//   1. Extended cover passive tongues in height by tongue_extra_h (default +0.6 mm): the catch
//      reaches deeper and its bearing face now passes with 0.8 mm margin under the roof
//      of the bridged pocket (previously only 0.2 mm, too tight for print tolerances and bridge sag).
//   2. New test model "tab_test": only the +X base wall with bridged pocket + -X cover wall
//      with tongue, to test the snap fit in a few minutes. "tab_test_assembly" = closed preview.
//   3. New test models: "usb_test" (USB-C + 2x micro-HDMI cutouts), "screw_test" (base boss + cover boss/counterbore
//      for one closure screw, selected via screw_test_idx), "eth_test" (Ethernet slot + snap-in plug).
//   3b. New test model "lip_test": a pair with a lip segment (45° ramp at both ends) + base wall
//      it seats into (long side 0.35 mm clearance or short side 0.25 mm clearance), with "lip_test_assembly".
//   3c. Performance: test models built with 2D clips and simple primitives (no 3D intersection() of full shells);
//      in F5 preview logo, text, and grip grooves are skipped (preview_details = false), F6 export stays complete.
//   4. Zero-geometry-change refactoring: extracted base_hollow_shell(), rpi_port_cutouts(), eth_port_cutout(),
//      cover_shell_and_shoulder(), cover_lips_all(), so test pieces use the exact project geometry.
// v74-compact updates (OpenSCAD F5/F6 performance optimization, unchanged geometry):
//   1. Adaptive resolution: $fn = $preview ? 24 : 48 (smooth F5 preview, 48-segment F6 export).
//   2. Rewrote rounded_box() in 2D (linear_extrude + offset + square) instead of 3D hull()
//      of 4 cylinders (~48 calls per render).
//   3. Optimized side_grip_grooves(): removed 41 3D sphere hull() calls (replaced by
//      cylinders with 45° conical tips, >30x polygon reduction in preview).
//   4. Converted base_shell() ventilation slots to lightweight 2D extrusions instead of 3D hull().
// ============================================================================

// --- PART SELECTION FOR EXPORT ---
// "assembly" = full assembled preview (with translucent RPi 5 ghost)
// "base"     = compact rear shell (104 x 136 x 36.0 mm + realigned AM2302 pod)
// "cover"    = compact front cover (104 x 136 x 8.5 mm, 4 M3 screws + 2 passive tongues)
// "parts"    = small parts on build plate (2x caps + 2x brackets + HC-SR04 clamp + AM2302 pod lid + Eth plug)
// "pod_lid"  = ventilated lid for the AM2302 pod only
// "buttons"  = 2x 8mm caps + 2x single brackets only
// "hc_clamp" = rear HC-SR04P retaining clamp only
// "eth_plug" = screwless snap-in plug for square Ethernet port only
// "tab_test" = SNAP-FIT TEST: 2 parts on plate (base wall with bridged pocket + cover wall with tongue)
// "tab_test_assembly" = closed preview of the 2 tab test parts (use test_explode to separate them)
// "usb_test" = RPI 5 & PORTS TEST: L-corner (+X and -Y) with USB-C/micro-HDMI, microSD+Power slot, and 3 RPi 5 standoffs (2 right + bottom-left)
// "screw_test" = CLOSURE SCREW TEST: base boss (pilot hole) + cover boss (bridged counterbore) + lips
// "screw_test_assembly" = closed preview of the 2 screw test parts
// "eth_test" = ETHERNET TEST: +Y/+X corner of base with RJ45 slot + nearby boss, plus snap-in plug
// "eth_test_assembly" = closed preview of slot + plug
// "lip_test" = LIP TEST: 1 pair (cover section with 45° ramped lip at both ends + base wall)
//              side selected via lip_test_zone ("long" / "short")
// "lip_test_assembly" = closed preview of the lip test pair
// "pir_test" = HC-SR501 PIR TEST: compact plate with Fresnel dome hole and 2 M2 standoffs (1:1 with front_cover)
// "pod_test" = AM2302 POD + LID TEST: complete pod (with +Y wall and cable pass-through, flat at Z=0) + lid side by side
// "pod_test_assembly" = closed preview of the AM2302 pod with lid mounted
// "cam_test" = CAMERA MODULE 3 TEST: compact plate (32 x 30 mm) with chamfered window, light-baffle collar, and 4 M2 standoffs
part = "buttons";

// --- GENERAL PARAMETERS AND FDM TOLERANCES ---
$fn = $preview ? 24 : 48;
preview_details = false; // false = skips logo, text, and grip grooves in preview (F5) to keep UI responsive.
                         // Export (F6) is ALWAYS complete. Set true to show them in preview as well.
show_details = !$preview || preview_details;
tol = 0.25;           // Mechanical clearance for fits and holes (0.2-0.3 for PETG/PLA)
wall = 2.4;           // Wall thickness
corner_r = 6.0;       // External perimeter corner radius

// Compact external dimensions
W = 104;              // Width (+4.0 mm dedicated to I2C pin clearance on the right of the display)
L = 136;              // Compact length
H_base = 36.0;        // Rear shell height (also compatible with Active Cooler)
H_cover = 8.5;        // Front cover height (total = 44.5 mm)
tol_long = 0.35;      // Slightly increased clearance on long sides (±X) against wall bowing
lip_thick = 2.4;      // Reinforced internal centering lip thickness (5-6 solid perimeters)
lip_h = 1.6;          // Vertical lip protrusion beyond H_cover (reduced lever arm to prevent breakage)
lip_chamfer = 0.4;    // 45° lead-in chamfer on upper outer edge (leaves 2.0 mm at tip)
logo_pos = [0, 24.0]; // Engraved rear logo position (solid area above vents)
logo_depth = 0.5;     // Rear engraving depth (leaves 1.9 mm solid wall)
front_engrave_d = 0.45; // Front engraving depth for LED/button icons
grip_depth = 0.45;    // Side grip groove depth

// --- COVER CLOSURE PARAMETERS: 4x M3x12 (OR M3x10) FRONT SCREWS + 2 PASSIVE TONGUES ---
// Coordinates (in base_shell frame) chosen in areas clear of RPi 5, ports, and front sensors:
//   [-45.6, +61.8] top-left corner
//   [+45.6, +61.8] top-right corner (to the right of the Ethernet slot)
//   [-45.6,   0.0] left side centered halfway between top-left and bottom-left corners
//   [-45.6, -61.8] bottom-left corner (right center and bottom-right corner held by 2 passive tongues)
cover_screw_pts = [
    [-45.6,  61.8],
    [ 45.6,  61.8],
    [-45.6,   0.0],
    [-45.6, -61.8]
];
cover_cb_depth = 2.6;    // Counterbore depth for M3 button-head screw on front (~2.2-2.4 mm head sits flush)
cover_cb_d = 6.4;        // Counterbore diameter for M3 button/socket head (max Ø 6.0 mm + clearance)
bridge_step_h = 0.2;     // Single-layer height for stepped double bridge (2x 0.2 mm, zero supports)
base_pilot_depth = 8.0;  // Blind M3 pilot hole depth in base_shell bosses (M3x12 engages ~6.1 mm)
m3_pilot_d = 3.05;       // CAD diameter for M3 pilot hole (compensates ~0.35 mm FDM shrinkage -> ~2.70 mm actual)
m25_pilot_d = 2.60;      // CAD diameter for M2.5 pilot hole in AM2302 pod (compensates ~0.35 mm FDM shrinkage -> ~2.25 mm actual)

// Parameters for the 2 bridged pockets (90°) and passive tongues on the right side (+X base_shell):
//   1. Y =   0.0 mm (centered on right side, replacing the right-side screw)
//   2. Y = -57.4 mm (flush before the bottom-right corner curve, pocket Y_min = -62.0 mm)
passive_tab_w = 5.6;    // Single tongue width along Y
passive_slot_w = 6.2;   // Internal gap between the two bridged pocket side walls (0.30 mm clearance/side)
passive_side_w = 1.5;   // Single side wall thickness of the bridged pocket
passive_ledge_w = passive_slot_w + 2 * passive_side_w; // 9.2 mm total pocket footprint along Y
tongue_extra_h = 0.6;   // Vertical tongue extension (v75): shifts catch deeper under the pocket roof
                        // (roof at Z_base = 31.40). Bearing margin = 0.2 + tongue_extra_h (0.8 mm).
                        // If more margin is needed try 0.8-1.0; 0 reverts to v74 behavior.
test_explode = 0;       // Only for "*_test_assembly" previews: separation distance of test parts
lip_test_zone = "long"; // Side tested by lip_test (single pair): "long" = ±X long side (tol_long 0.35 mm), "short" = ±Y short side (tol 0.25 mm)
lip_test_len = 30.0;    // Length of the tested lip segment (45° ramp at both ends)
lip_test_base_h = 12.0; // Height of base wall pieces for lip_test (short is enough: lip only enters 1.6 mm)
screw_test_idx = 3;     // Screw tested by screw_test: index in cover_screw_pts (0 = top-left, 1 = top-right,
                        // 2 = left-center, 3 = bottom-left). Default 3 = bottom corner, the tightest case.
passive_tab_ys = [
    0.0,
    -(L/2 - corner_r) + passive_ledge_w / 2
];

// --- RASPBERRY PI 5 PARAMETERS (microSD + Power flush on -Y, USB-C/HDMI on +X) ---
rpi_pcb_w = 56.0;        // PCB width (y_loc: from USB-C edge to GPIO edge)
rpi_pcb_l = 85.0;        // PCB length (x_loc: from microSD edge to USB-A/Eth edge)
rpi_pcb_t = 1.6;         // PCB thickness
rpi_standoff_h = 4.5;    // Under-PCB clearance for microSD slot (~2.5 mm) + airflow
rpi_standoff_d = 5.5;    // Raspberry Pi 5 standoff outer diameter
rpi_standoff_wall_gap = 1.5; // Clearance between outer edge of RPi 5 standoffs and inner face of +X and -Y walls
rpi_right_x = W/2 - wall - rpi_standoff_wall_gap - rpi_standoff_d/2 + 3.5;  // +48.85 mm (right standoffs at X = +45.35 mm, 1.50 mm clearance)
rpi_bot_y   = -L/2 + wall + rpi_standoff_wall_gap + rpi_standoff_d/2 - 3.5; // -64.85 mm (bottom standoffs at Y = -61.35 mm, 1.50 mm clearance)
eth_w = 15.4;                   // Ethernet cutout width
eth_h = eth_w;                  // 15.4 mm: height equals width (square opening)
eth_x = 45.6 - 8.4/2 - 1.0 - eth_w/2; // +32.7 mm: 1.0 mm clearance from boss [+45.6, +61.8] (X = 41.4 mm)
eth_z0 = wall + rpi_standoff_h + rpi_pcb_t + 0.6; // 9.1 mm
eth_z_center = eth_z0 + eth_h / 2;                // 16.8 mm (Ethernet horizontal centerline)

// --- FRONT PANEL COMPONENT PLACEMENT ---
hc_pos  = [0, 51.5];     // HC-SR04P centered at top
cam_pos = [-23.5, 24.5]; // Camera Module 3 at [-23.5, 24.5] (+2.5 mm margin from HC-SR04P)
pir_pos = [23.5, 24.5];  // HC-SR501 PIR at [+23.5, 24.5] (symmetric to Camera)
led_x_center = 0;        // Center of the 3x 5mm LEDs (centered on case: X = -10, 0, +10)
led_y   = 4.5;           // Y coordinate of the 3x 5mm LEDs
lcd_pos = [-6.0, -20.0]; // 16x2 I2C LCD: 3.6 mm on left and 15.6 mm (+4.0 mm) on right for I2C pins
btn_y   = -50.5;         // Unified bottom row: buzzer in center, 2 buttons on sides
buz_pos = [0, btn_y];    // 12mm buzzer centered between the two buttons
btn_x   = 24.0;          // Tactile buttons at +-24.0 mm (48 mm pitch)
btn_br_dx = 11.0;        // M2.5 screw half-pitch per single bracket (22 mm between the 2 standoffs)

// --- HC-SR04 / HC-SR04P (MISDIST04) PARAMETERS ---
hc_tx_dx = 13.0;         // Half transducer pitch (26 mm)
hc_tx_d = 16.2 + tol;    // 16 mm transducer holes
hc_tx_len = 12.0;        // Transducer protrusion from PCB
hc_protrude = 2.5;       // Front transducer protrusion (low-profile rigid standoffs)
hc_pcb_thick = 1.6;
hc_ic_clearance = 2.2;   // Rear clearance for the 3 SMD ICs
hc_pcb_z = hc_tx_len - hc_protrude - wall;                  // 7.1 mm
hc_standoff_h = hc_pcb_z + hc_pcb_thick + hc_ic_clearance;  // 10.9 mm
hc_post_dx = 26.5;       // 2 M2.5 standoffs outside the PCB edges (45 mm)

// --- RASPBERRY PI CAMERA MODULE 3 PARAMETERS ---
cam_module_h = 9.0;      // Optics height ABOVE PCB: 9.0 mm Standard | 9.9 mm Wide
cam_recess = 0.5;        // Protective lens recess behind front face
cam_win_in = 12.6;       // Inner square window for autofocus block
cam_win_out = 15.4;      // 45° front anti-vignetting chamfer
cam_standoff_h = cam_module_h - wall + cam_recess;          // 7.1 mm (Standard)
cam_shroud_wall = 1.2;   // Internal light-baffle collar wall thickness (3 perimeters -> 15.0 mm outer, 0.50 mm clearance from standoffs)
cam_shroud_gap = 2.0;    // Clearance between collar top and camera PCB (for ribbon connector and SMDs)
cam_shroud_h = cam_standoff_h - cam_shroud_gap;             // 5.1 mm above wall (7.5 mm total tunnel)

// --- HC-SR501 PIR (PIRMOD) PARAMETERS ---
pir_dome_d = 23.0 + tol; // White Fresnel dome pass-through hole
pir_hole_dx = 14.0;      // Half M2 hole pitch (28 mm)
pir_standoff_h = 4.0;    // Fresnel flange clearance + M2 screw engagement

// --- EXTERNAL VENTILATED ASAIR AM2302 (DHT22) POD PARAMETERS ON TOP SIDE (+Y) ---
am_x_center = -16.0;     // Internal pod X in [-42.0..+10.0] mm (outer [-44.0..+12.0], extended by +8 mm toward +X)
am_gap = 3.5;            // Thermal air gap between case (+Y) and pod
am_in_x = 15.6;          // Internal cavity width for AM2302 (15.1 mm + clearance, along Y on top)
am_in_y = 52.0;          // Internal cavity length extended by +8.0 mm (from 44.0 to 52.0 mm along X on top)
am_wall = 2.0;           // Ventilated cage wall thickness
am_corner_r = 3.0;       // External pod corner radius (concentric internal = am_corner_r - am_wall = 1.0 mm)
am_h_z = 16.0;           // Pod height
am_z0 = eth_z_center - am_h_z / 2; // 8.8 mm: pod centered on Ethernet horizontal axis (Z = 16.8 mm)
am_post_h = 4.0;         // M2.5 standoff and anti-tilt support height
am_screw_offset = 3.45;  // Distance of M2.5 screw axis from -X inner wall (0.35 mm clearance, zero overlap)

// --- 16x2 I2C LCD DISPLAY PARAMETERS ---
lcd_hole_dx = 75.0 / 2;  // Horizontal hole pitch: 75 mm
lcd_hole_dy = 31.0 / 2;  // Vertical hole pitch: 31 mm
lcd_standoff_h = 6.0;    // For ~8.0 mm black bezel (0.4 mm recess)
lcd_win_w = 70.9 + 0.3;  // 71.2 mm (actual display 70.9 mm + 0.15 mm clearance per side)
lcd_win_h = 24.4 + 0.3 - 0.5; // 24.2 mm (display cutout height reduced by 0.5 mm from 24.7 mm)

// --- 6x6 mm TACTILE BUTTONS AND 8 mm CAPS PARAMETERS ---
btn_total_h = 6.0;       // Total 6x6 mm button height (body + actuator = 6.0 mm)
btn_play = 0.2;          // Anti-pre-press clearance
btn_pocket_d = 2.0;      // Pocket depth in bracket
bracket_back_wall = 2.4;
cap_stem_d = 7.6;        // Stem diameter (front hole = 8.0 + tol = 8.25 mm)
cap_stem_h = 4.2;        // Protrudes 1.8 mm on the front face
cap_flange_d = 11.5;
cap_flange_h = 1.6;
btn_standoff_h = (cap_flange_h + btn_play + btn_total_h) - btn_pocket_d;

// --- HELPER MODULE: ROUNDED BOX (2D -> 3D OPTIMIZED, ZERO 3D HULL) ---
module rounded_rect_2d(w, l, r) {
    r_eff = min(r, w/2 - 0.01, l/2 - 0.01);
    offset(r = r_eff)
        square([w - 2*r_eff, l - 2*r_eff], center = true);
}

module rounded_box(w, l, h, r) {
    linear_extrude(height = h, convexity = 2)
        rounded_rect_2d(w, l, r);
}

// --- 2D CLIPPING BOX (rectangle box = [x0, x1, y0, y1]) ---
module box2d(box) {
    translate([box[0], box[2]])
        square([box[1] - box[0], box[3] - box[2]]);
}

// --- HOLLOW SHELL (walls + bottom) CLIPPED IN 2D: same geometry as base_hollow_shell()/cover_shell(), limited to a rectangle ---
// Much lighter than a 3D intersection() of a full shell: used by test models.
module hollow_shell_clipped(h, box) {
    linear_extrude(height = h, convexity = 4)
        intersection() {
            difference() {
                rounded_rect_2d(W, L, corner_r);
                rounded_rect_2d(W - 2*wall, L - 2*wall, corner_r - wall);
            }
            box2d(box);
        }
    linear_extrude(height = wall)
        intersection() {
            rounded_rect_2d(W, L, corner_r);
            box2d(box);
        }
}

// Internal helper for rbox_xy on the XY plane
module rbox_xy(w, d, h, r) {
    rounded_box(w, d, h, r);
}

// --- HELPER MODULE: CONSTANT-RADIUS CYLINDRICAL STANDOFF ---
module standoff(h, d_out, d_in = 0) {
    difference() {
        cylinder(d = d_out, h = h);
        if (d_in > 0)
            translate([0, 0, -0.1])
                cylinder(d = d_in, h = h + 0.2);
    }
}

// --- HELPER MODULE: RAW SCREW BOSS PROFILE (NO intersection(), SAFE IN difference()) ---
module cover_boss_raw(pt, d_boss, z0, h_boss, is_cover = false) {
    sx = pt[0] > 0 ? 1 : -1;
    sy = pt[1] > 0 ? 1 : -1;
    is_corner = abs(pt[1]) > 50;
    x_wall_anchor = sx * (is_cover ? (W/2 - wall - tol - 0.1) : (W/2 - wall + 0.3));
    y_wall_anchor = sy * (is_cover ? (L/2 - wall - tol - 0.1) : (L/2 - wall + 0.3));

    union() {
        // 90° orthogonal web toward the long side wall (±X)
        hull() {
            translate([pt[0], pt[1], z0])
                cylinder(d = d_boss, h = h_boss);
            translate([x_wall_anchor, pt[1], z0 + h_boss/2])
                cube([0.4, d_boss, h_boss], center = true);
        }
        // For corner bosses: 90° orthogonal web also toward the short side wall (±Y)
        if (is_corner) {
            hull() {
                translate([pt[0], pt[1], z0])
                    cylinder(d = d_boss, h = h_boss);
                translate([pt[0], y_wall_anchor, z0 + h_boss/2])
                    cube([d_boss, 0.4, h_boss], center = true);
            }
        }
    }
}

// --- HELPER MODULE: COVER SCREW BOSS TIED AT 90° TO SIDE WALLS ---
// is_cover = false for base_shell, true for front_cover
module cover_boss_filleted(pt, d_boss, z0, h_boss, is_cover = false) {
    intersection() {
        cover_boss_raw(pt, d_boss, z0, h_boss, is_cover);
        // Containment within the rounded wall/lip profile at the corners
        translate([0, 0, z0 - 0.1])
            if (is_cover) {
                rounded_box(W - 2*wall - 2*tol, L - 2*wall - 2*tol, h_boss + 0.2, corner_r - wall);
            } else {
                rounded_box(W - 2*wall + 0.8, L - 2*wall + 0.8, h_boss + 0.2, corner_r - wall + 0.4);
            }
    }
}

// --- HELPER MODULE: THROUGH-HOLE WITH STEPPED DOUBLE-BRIDGE COUNTERBORE (ZERO SUPPORTS) ---
// Printable face down (Z=0): circular counterbore -> 1st straight bridge (d_thru x d_cb slot)
// -> 2nd orthogonal bridge (d_thru x d_thru square) -> circular d_thru hole already open
module stepped_cb_hole(d_cb, h_cb, d_thru, h_tot, step_h = 0.2) {
    // 0. Circular counterbore for screw head
    translate([0, 0, -0.1])
        cylinder(d = d_cb, h = h_cb + 0.1);
    // 1. First bridge step (Z = h_cb .. h_cb + step_h): d_thru slot along X inside d_cb circle
    translate([0, 0, h_cb - 0.02])
        intersection() {
            cylinder(d = d_cb, h = step_h + 0.04);
            translate([-d_thru/2, -d_cb/2, 0])
                cube([d_thru, d_cb, step_h + 0.04]);
        }
    // 2. Second bridge step (Z = h_cb + step_h .. h_cb + 2*step_h): d_thru x d_thru square
    translate([-d_thru/2, -d_thru/2, h_cb + step_h - 0.02])
        cube([d_thru, d_thru, step_h + 0.04]);
    // 3. Upper circular through-hole
    translate([0, 0, h_cb + 2*step_h - 0.02])
        cylinder(d = d_thru, h = h_tot - (h_cb + 2*step_h) + 0.22);
}

// --- HELPER MODULE: CHAMFERED 90° BRIDGED POCKET ON BASE_SHELL (+X) ---
// Two chamfered vertical side walls (45° bottom ramp + 0.30 mm inner lead-in + 0.40 mm outer chamfer)
// + flat bridged roof (6.2 mm span, 90° flat bearing face at Z = 31.40 mm, 0.60 mm upper 45° lead-in)
module passive_retaining_ledge(ty) {
    x_wall_in  = W/2 - wall;        // +49.60 mm
    x_anchor   = x_wall_in + 0.3;   // +49.90 mm
    x_lip_in   = x_wall_in - 1.80;  // +47.80 mm (1.80 mm inward protrusion)
    z_ramp0    = 25.60;             // Start of 45° ramp under the side walls
    z_open0    = 27.40;             // Base of pocket opening (2.0 mm below catch for angled entry)
    z_roof0    = 31.40;             // 90° flat horizontal bearing face (6.2 mm bridge, zero supports)
    z_roof_ch  = 32.80;             // Start of upper 45° lead-in chamfer (0.60 mm)
    z_roof1    = 33.40;             // Roof top (1.0 mm below cover lip at Z = 34.40 mm)
    c_out      = 0.40;              // Outer vertical chamfer on side walls/roof
    c_in       = 0.30;              // Inner funnel vertical lead-in on side walls (leaves 0.80 mm at tip)
    c_top      = 0.60;              // Upper 45° lead-in on bridge edge

    translate([0, ty, 0]) {
        // 1. Two chamfered side walls with 45° lower ramp (zero supports)
        for (sy = [-1, 1]) {
            y_in  = sy * (passive_slot_w / 2);
            y_out = sy * (passive_slot_w / 2 + passive_side_w);
            y_min = min(y_in, y_out);
            // Chamfered 2D plan profile (XY) of a single side wall
            // 45° lower ramp (z_ramp0 -> z_open0)
            hull() {
                translate([x_wall_in, y_min, z_ramp0])
                    cube([x_anchor - x_wall_in, passive_side_w, 0.15]);
                translate([0, 0, z_open0])
                    linear_extrude(height = 0.15)
                        polygon(points = [
                            [x_anchor, y_in],
                            [x_anchor, y_out],
                            [x_lip_in + c_out, y_out],
                            [x_lip_in, y_out - sy * c_out],
                            [x_lip_in, y_in + sy * c_in],
                            [x_lip_in + c_in, y_in]
                        ]);
            }
            // Chamfered vertical body of the side wall up to roof base (z_open0 -> z_roof0 + 0.1)
            translate([0, 0, z_open0])
                linear_extrude(height = (z_roof0 - z_open0) + 0.1)
                    polygon(points = [
                        [x_anchor, y_in],
                        [x_anchor, y_out],
                        [x_lip_in + c_out, y_out],
                        [x_lip_in, y_out - sy * c_out],
                        [x_lip_in, y_in + sy * c_in],
                        [x_lip_in + c_in, y_in]
                    ]);
        }
        // 2. Flat horizontal bridged roof (Z = 31.40 .. 32.80 mm: 100% flat 90° lower bearing face)
        translate([0, 0, z_roof0])
            linear_extrude(height = z_roof_ch - z_roof0)
                polygon(points = [
                    [x_anchor, -passive_ledge_w/2],
                    [x_anchor,  passive_ledge_w/2],
                    [x_lip_in + c_out,  passive_ledge_w/2],
                    [x_lip_in,          passive_ledge_w/2 - c_out],
                    [x_lip_in,         -(passive_ledge_w/2 - c_out)],
                    [x_lip_in + c_out, -passive_ledge_w/2]
                ]);
        // 3. Upper 45° lead-in on bridge roof (Z = 32.80 .. 33.40 mm) for smooth tongue entry
        hull() {
            translate([0, 0, z_roof_ch - 0.05])
                linear_extrude(height = 0.1)
                    polygon(points = [
                        [x_anchor, -passive_ledge_w/2],
                        [x_anchor,  passive_ledge_w/2],
                        [x_lip_in + c_out,  passive_ledge_w/2],
                        [x_lip_in,          passive_ledge_w/2 - c_out],
                        [x_lip_in,         -(passive_ledge_w/2 - c_out)],
                        [x_lip_in + c_out, -passive_ledge_w/2]
                    ]);
            translate([0, 0, z_roof1 - 0.05])
                linear_extrude(height = 0.05)
                    polygon(points = [
                        [x_anchor, -(passive_ledge_w/2 - c_top)],
                        [x_anchor,  (passive_ledge_w/2 - c_top)],
                        [x_lip_in + c_top,  (passive_ledge_w/2 - c_top)],
                        [x_lip_in + c_top, -(passive_ledge_w/2 - c_top)]
                    ]);
        }
    }
}

// --- HELPER MODULE: LIP SEGMENT WITH 45° RAMPED ENDS (ZERO 90° NOTCHES) ---
// axis = "x" for segments along X (±Y short sides), axis = "y" for segments along Y (±X long sides)
// side = +1 or -1 indicates which side the external lip_chamfer faces
module ramped_lip_segment(axis, center_pos, seg_len, wall_out, side) {
    t_bot = lip_thick;
    t_top = lip_thick - lip_chamfer;
    // Transverse center shift between base and top (chamfer on outer side only)
    c_bot = side * (wall_out - t_bot / 2);
    c_top = side * ((wall_out - lip_chamfer) - t_top / 2);
    len_top = max(1.0, seg_len - 2 * lip_h); // 45° ramp down at both ends

    hull() {
        if (axis == "x") {
            translate([center_pos, c_bot, H_cover - 0.05])
                cube([seg_len, t_bot, 0.1], center = true);
            translate([center_pos, c_top, H_cover + lip_h - 0.05])
                cube([len_top, t_top, 0.1], center = true);
        } else {
            translate([c_bot, center_pos, H_cover - 0.05])
                cube([t_bot, seg_len, 0.1], center = true);
            translate([c_top, center_pos, H_cover + lip_h - 0.05])
                cube([t_top, len_top, 0.1], center = true);
        }
    }
}

// --- HELPER MODULE: FLAT-BEARING (90°) PASSIVE TONGUE INDEPENDENT OF LIP ---
// Positioned on the -X side of front_cover (after rotate([0, 180, 0]) aligns with +X on base_shell)
// Detached from the lip and monolithically anchored down to the inner bottom (Z = wall)
module passive_cover_tongue(ty) {
    x_wall_in  = W/2 - wall;               // 49.60 mm
    x_lip_out  = W/2 - wall - tol_long;    // 49.25 mm
    x_lip_in   = x_lip_out - lip_thick;    // 46.85 mm
    x_neck_out = 47.45;                    // 0.35 mm clearance from inner bridge face (47.80 mm)
    x_neck_in  = x_neck_out - 1.80;        // 45.65 mm (1.80 mm stem thickness)
    x_hook_tip = 49.05;                    // 0.55 mm clearance from base wall (49.60 mm); 1.25 mm flat 90° engagement
    r_tip      = 0.8;                      // Side fillet radius of the tongue

    mirror([1, 0, 0])
    translate([0, ty, 0]) {
        // 0. Monolithic anchor base from inner bottom (Z = wall) up to H_cover, fused into -X wall
        translate([(x_lip_in + x_wall_in + 0.3)/2, 0, wall - 0.1])
            rbox_xy((x_wall_in + 0.3) - x_lip_in, passive_tab_w + 1.6, H_cover - wall + 0.1, 0.6);
        // 0b. Transition plinth above H_cover (Z = 8.5 .. 9.8 mm, detached from lips)
        translate([(x_lip_in + x_lip_out)/2, 0, H_cover - 0.1])
            rbox_xy(x_lip_out - x_lip_in, passive_tab_w, 1.4, 0.6);
        // v75: stem, micro-fillet, catch, and lead-in are shifted by tongue_extra_h (in Z_cover, i.e., lower in Z_base)
        te = tongue_extra_h;
        // 1. Sloped transition from base (Z_cover = 9.6 mm) to recessed stem (Z_cover = 10.9 mm -> Z_base = 33.6 mm)
        hull() {
            translate([(x_lip_in + x_lip_out)/2, 0, 9.6])
                rbox_xy(x_lip_out - x_lip_in, passive_tab_w, 0.2, 0.6);
            translate([(x_neck_in + x_neck_out)/2, 0, 10.9])
                rbox_xy(x_neck_out - x_neck_in, passive_tab_w, 0.2, r_tip);
        }
        // 2. Vertical stem up to catch base (Z_cover = 10.9 .. 13.3 + te mm -> Z_base = 33.6 .. 31.2 - te mm)
        translate([(x_neck_in + x_neck_out)/2, 0, 10.9])
            rbox_xy(x_neck_out - x_neck_in, passive_tab_w, 2.4 + te, r_tip);
        // 3. Root micro-fillet (0.35 mm at 45° in the 47.45..47.80 mm gap, reduces overhang to 1.25 mm)
        hull() {
            translate([(x_neck_in + x_neck_out)/2, 0, 12.95 + te])
                rbox_xy(x_neck_out - x_neck_in, passive_tab_w, 0.15, r_tip);
            translate([(x_neck_in + 47.80)/2, 0, 13.30 + te])
                rbox_xy(47.80 - x_neck_in, passive_tab_w, 0.15, r_tip);
        }
        // 4. Passive catch with FLAT 90° bearing face (Z_cover = 13.30 + te .. 14.50 + te)
        //    With te = 0.6: Z_base = 30.60 .. 29.40, bearing face 0.8 mm below pocket roof (31.40)
        translate([(x_neck_in + x_hook_tip)/2, 0, 13.30 + te])
            rbox_xy(x_hook_tip - x_neck_in, passive_tab_w, 1.20, r_tip);
        // 5. Chamfered tip lead-in (Z_cover = 14.50 + te .. 15.10 + te)
        hull() {
            translate([(x_neck_in + x_hook_tip)/2, 0, 14.40 + te])
                rbox_xy(x_hook_tip - x_neck_in, passive_tab_w, 0.15, r_tip);
            translate([(x_neck_in + x_hook_tip - 0.6)/2, 0, 14.95 + te])
                rbox_xy((x_hook_tip - 0.6) - x_neck_in, passive_tab_w - 0.8, 0.15, 0.6);
        }
    }
}

// --- HELPER MODULE: REAR LOGO ENGRAVING (48.0 x 40.4 mm) ---
module rear_logo_2d() {
    polygon(
        points = [
        [-17.724, 15.762], [-19.221, 14.55], [-21.004, 12.695], [-22.574, 10.27], [-23.501, 8.059], [-23.929, 6.205], [-24.0, 3.851], [-23.715, 2.068],
        [-22.859, 0.071], [-22.074, -1.07], [-21.147, -1.997], [-19.649, -3.067], [-17.652, -3.851], [-15.37, -4.208], [-14.657, -5.634], [-13.944, -6.633],
        [-13.302, -7.346], [-12.018, -8.345], [-9.807, -9.272], [-8.594, -9.486], [-5.741, -9.7], [-4.315, -10.128], [-3.459, -10.627], [-2.175, -11.768],
        [-0.749, -14.051], [1.533, -16.832], [3.388, -18.686], [4.672, -19.614], [6.027, -20.184], [7.097, -20.184], [7.81, -19.899], [8.523, -19.328],
        [9.022, -18.615], [9.522, -17.331], [9.878, -15.406], [9.878, -13.195], [10.092, -12.624], [10.591, -12.125], [14.514, -12.125], [15.655, -11.911],
        [17.367, -11.269], [19.364, -9.914], [20.648, -8.63], [21.86, -6.918], [22.645, -5.421], [23.358, -3.566], [24.0, -0.357], [24.0, 2.853],
        [23.715, 4.422], [23.287, 5.848], [22.146, 8.273], [19.863, 11.34], [18.437, 12.767], [16.582, 14.336], [13.872, 16.119], [11.376, 17.403],
        [9.522, 18.187], [7.168, 18.972], [4.672, 19.614], [0.963, 20.113], [-3.031, 20.184], [-7.525, 19.756], [-10.948, 18.972], [-14.514, 17.617],
        [16.226, 2.425], [18.223, 0.143], [18.793, -0.785], [19.435, -2.282], [19.721, -4.422], [19.079, -6.633], [18.508, -7.418], [17.367, -8.487],
        [15.727, -9.343], [14.371, -9.7], [13.516, -9.771], [10.021, -9.629], [8.666, -10.27], [8.095, -10.841], [7.525, -11.982], [7.311, -13.195],
        [7.239, -15.762], [7.025, -16.689], [6.455, -17.474], [6.027, -17.545], [5.385, -17.26], [4.6, -16.618], [3.245, -15.049], [1.177, -12.196],
        [-0.25, -9.914], [4.244, -8.131], [7.881, -6.276], [10.805, -4.422], [12.802, -2.853], [14.514, -1.07], [15.655, 0.785], [16.012, 1.854],
        [16.012, 2.211], [-2.104, 2.568], [-1.961, 1.712], [-2.104, 1.07], [-2.389, 0.642], [-3.245, -0.071], [-4.458, -0.642], [-5.884, -1.07],
        [-8.951, -1.498], [-10.734, -1.498], [-11.519, -1.64], [-12.945, -1.64], [-13.159, -1.498], [-13.016, 0.071], [-12.232, 1.64], [-10.663, 3.138],
        [-9.094, 3.923], [-8.452, 4.137], [-6.526, 4.422], [-5.028, 4.351], [-4.03, 4.137], [-3.103, 3.709], [-2.389, 3.067], [-21.361, 5.848],
        [-20.862, 7.632], [-20.149, 9.058], [-18.651, 11.198], [-16.44, 13.337], [-14.942, 14.336], [-13.801, 14.906], [-13.801, 13.052], [-13.587, 12.125],
        [-12.874, 11.055], [-11.804, 10.27], [-10.52, 9.771], [-8.666, 9.343], [2.461, 8.273], [6.526, 7.56], [8.523, 6.99], [10.449, 6.276],
        [11.661, 5.634], [13.016, 4.422], [13.302, 3.923], [13.444, 3.423], [13.444, 2.496], [12.945, 1.212], [11.947, -0.071], [10.948, -0.999],
        [8.452, -2.853], [5.599, -4.493], [4.6, -4.921], [4.529, -5.064], [4.315, -5.064], [2.033, -6.205], [-2.889, -7.917], [-4.458, -7.346],
        [-8.452, -6.847], [-9.807, -6.49], [-11.019, -5.848], [-12.089, -4.779], [-12.303, -4.279], [-8.166, -3.994], [-5.314, -3.566], [-2.746, -2.782],
        [-1.177, -1.783], [-0.535, -1.141], [0.178, 0.071], [0.464, 1.07], [0.464, 2.354], [0.25, 3.352], [-0.321, 4.422], [-1.391, 5.421],
        [-2.532, 6.062], [-3.53, 6.419], [-6.027, 6.776], [-8.452, 6.562], [-10.663, 5.92], [-12.66, 4.779], [-14.229, 3.281], [-14.799, 2.425],
        [-15.584, 0.571], [-15.798, -1.355], [-15.941, -1.498], [-16.368, -1.498], [-17.866, -0.999], [-18.651, -0.571], [-19.578, 0.143], [-20.434, 1.141],
        [-20.933, 2.068], [-21.361, 3.352], [-10.948, 14.906], [-10.52, 15.62], [-9.807, 16.333], [-9.308, 16.618], [-7.881, 17.046], [-4.529, 17.545],
        [-0.321, 17.617], [2.389, 17.331], [5.884, 16.618], [8.452, 15.762], [10.948, 14.692], [13.516, 13.266], [15.727, 11.626], [17.224, 10.27],
        [19.007, 8.202], [20.291, 6.134], [21.004, 4.422], [21.361, 2.924], [21.504, 0.428], [21.361, 0.357], [20.505, 1.64], [18.865, 3.637],
        [16.796, 5.563], [14.086, 7.418], [11.947, 8.487], [8.309, 9.771], [4.101, 10.698], [0.107, 11.198], [-6.954, 11.768], [-9.379, 12.196],
        [-10.663, 12.767], [-11.091, 13.266], [-11.162, 14.193]
        ],
        paths = [
        [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63],
        [64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96],
        [97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118],
        [119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185],
        [186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218]
        ]
    );
}

// --- HELPER MODULE: "INDIT" TEXT ENGRAVED BELOW REAR LOGO ---
module rear_brand_text_2d() {
    text(
        "INDIT",
        size = 5.5,
        font = "Liberation Sans:style=Bold",
        halign = "center",
        valign = "center",
        spacing = 1.15,
        $fn = 32
    );
}

// --- HELPER MODULE: SIDE GRIP GROOVES (OPTIMIZED, ZERO SPHERE HULLS) ---
module side_grip_grooves(x_wall, y_start, y_end, pitch = 3.0, z0 = 4.5, z1 = 30.0) {
    g_fn = $preview ? 8 : 16;
    for (gy = [y_start : pitch : y_end]) {
        translate([x_wall, gy, z0]) {
            cylinder(d1 = 0.01, d2 = 1.4, h = 0.7, $fn = g_fn);
            translate([0, 0, 0.7])
                cylinder(d = 1.4, h = (z1 - z0) - 1.4, $fn = g_fn);
            translate([0, 0, (z1 - z0) - 0.7])
                cylinder(d1 = 1.4, d2 = 0.01, h = 0.7, $fn = g_fn);
        }
    }
}

// --- HELPER MODULE: FRONT ENGRAVED LABELS ABOVE THE 2 BUTTONS ---
module front_button_labels_2d() {
    // Left button in front view (X_cover = +24.0, Y = -43.2): upright "A"
    translate([24.0, -43.2])
        mirror([1, 0, 0])
            text("A", size = 3.8, font = "Liberation Sans:style=Bold", halign = "center", valign = "center", $fn = 32);

    // Right button in front view (X_cover = -24.0, Y = -43.2): upright "B"
    translate([-24.0, -43.2])
        mirror([1, 0, 0])
            text("B", size = 3.8, font = "Liberation Sans:style=Bold", halign = "center", valign = "center", $fn = 32);
}

// --- MODULE: HOLLOW REAR SHELL BODY (walls + bottom) - used by base_shell() and test models ---
module base_hollow_shell() {
    difference() {
        rounded_box(W, L, H_base, corner_r);
        translate([0, 0, wall])
            rounded_box(W - 2*wall, L - 2*wall, H_base, corner_r - wall);
    }
}

// --- MODULE: RASPBERRY PI 5 PORT CUTOUTS (USB-C + 2x micro-HDMI, +X SIDE) - used by base_shell() and usb_test ---
module rpi_port_cutouts() {
    pcb_z_top = wall + rpi_standoff_h + rpi_pcb_t;
    // --- RASPBERRY PI 5 PORT CUTOUTS (RIGHT +X SIDE, WITH SHARP 90° EXTERNAL RECESS FOR CABLE HOUSINGS) ---
    port_z_center = pcb_z_top + 1.6;
    port_h = 5.8;
    port_recess_h = 7.2; // Sharp 90° external recess height for plastic connector housings
    port_recess_d = 1.3; // External recess depth (leaves 1.1 mm slim inner wall)

    // 1. USB-C Power (x_loc = 11.2 mm -> inner hole 11.4 x 5.8 mm + sharp external recess 12.8 x 7.2 mm)
    translate([W/2 - wall - 1.0, rpi_bot_y + 11.2, port_z_center])
        rotate([0, 90, 0])
            rbox_xy(port_h, 11.4, wall + 2.0, 1.8);
    translate([W/2 - port_recess_d, rpi_bot_y + 11.2, port_z_center])
        rotate([0, 90, 0])
            rbox_xy(port_recess_h, 12.8, port_recess_d + 1.0, 2.2);

    // 2. micro-HDMI 0 (x_loc = 25.8 mm -> inner hole 8.8 x 5.8 mm + sharp external recess 10.8 x 7.2 mm)
    translate([W/2 - wall - 1.0, rpi_bot_y + 25.8, port_z_center])
        rotate([0, 90, 0])
            rbox_xy(port_h, 8.8, wall + 2.0, 1.8);
    translate([W/2 - port_recess_d, rpi_bot_y + 25.8, port_z_center])
        rotate([0, 90, 0])
            rbox_xy(port_recess_h, 10.8, port_recess_d + 1.0, 2.2);

    // 3. micro-HDMI 1 (x_loc = 39.2 mm -> inner hole 8.8 x 5.8 mm + sharp external recess 10.8 x 7.2 mm)
    translate([W/2 - wall - 1.0, rpi_bot_y + 39.2, port_z_center])
        rotate([0, 90, 0])
            rbox_xy(port_h, 8.8, wall + 2.0, 1.8);
    translate([W/2 - port_recess_d, rpi_bot_y + 39.2, port_z_center])
        rotate([0, 90, 0])
            rbox_xy(port_recess_h, 10.8, port_recess_d + 1.0, 2.2);
}

// --- MODULE: SQUARE RJ45 ETHERNET CUTOUT (15.4 x 15.4 mm, CENTER Z = 16.8 mm) - used by base_shell() and eth_test ---
module eth_port_cutout() {
    eth_r = 2.2;
    translate([eth_x, L/2 + 1.0, eth_z_center])
        rotate([90, 0, 0])
            rbox_xy(eth_w, eth_h, wall + 2.0, eth_r);
}

// --- MODULE: MICROSD + POWER SLOT (-Y WALL + BOTTOM -Z EXTENSION) - used by base_shell() and usb_test ---
module microsd_slot_cutout() {
    bot_slot_x0 = rpi_right_x - 39.6;              // 9.25 mm
    bot_slot_x1 = rpi_right_x - 10.5;              // 38.35 mm (reduced by 1.4 mm on the right side vs -9.1)
    bot_slot_cx = (bot_slot_x0 + bot_slot_x1) / 2; // 23.80 mm
    bot_slot_w  = bot_slot_x1 - bot_slot_x0;       // 29.10 mm
    bot_slot_z1 = 14.4;                            // +3.4 mm above Power button
    bot_under_d = 4.5;                             // Bottom (-Z) recess up to Y = -63.5 mm (-2.0 mm vs v86)
    bot_under_r = 2.0;                             // Bottom curve radius (arc starts at Y = -65.50 mm, tangent with no steps)

    // 1. Vertical section on bottom wall (-Y) from Z = -0.1 up to Z = 14.4 mm
    //    Stopped at -L/2 + wall + 0.1 (-65.50 mm) so it does not invade the bottom arc
    translate([bot_slot_cx, -L/2 + wall + 0.1, (bot_slot_z1 - 2.6) / 2])
        rotate([90, 0, 0])
            rbox_xy(bot_slot_w, bot_slot_z1 + 2.6, wall + 1.1, 2.5);

    // Rounded 45° external flare on all 3 sides (+1.5 mm left/right, +1.3 mm top -> Z = 15.7 mm, zero supports)
    bot_flare_top = 1.3;
    hull() {
        translate([bot_slot_cx, -L/2 + 0.1, (bot_slot_z1 + bot_flare_top - 2.6) / 2])
            rotate([90, 0, 0])
                rbox_xy(bot_slot_w + 3.0, bot_slot_z1 + bot_flare_top + 2.6, 0.2, 3.0);
        translate([bot_slot_cx, -L/2 + 1.4, (bot_slot_z1 - 2.6) / 2])
            rotate([90, 0, 0])
                rbox_xy(bot_slot_w, bot_slot_z1 + 2.6, 0.2, 2.5);
    }

    // 2. Bottom (-Z) extension past the edge (Y in [-68.0, -63.5] mm, continuous curve r = 2.0 mm)
    translate([bot_slot_cx, -L/2 + (bot_under_d - 2.6) / 2, -0.1])
        rbox_xy(bot_slot_w, bot_under_d + 2.6, wall + 0.3, bot_under_r);
}

// --- REUSABLE AM2302 POD MODULES (1:1 between base_shell() and pod_test) ---
module am2302_pod_shell_body() {
    pod_len_x      = am_in_y + 2 * am_wall;            // 56.0 mm
    pod_wid_y      = am_in_x + 2 * am_wall;            // 19.6 mm
    pod_cy         = L/2 + am_gap + pod_wid_y/2;       // +81.3 mm
    pod_x_left_in  = am_x_center - am_in_y/2;          // -42.0 mm
    pod_x_right_in = am_x_center + am_in_y/2;          // +10.0 mm
    bridge_sx_w    = 13.0;
    bridge_sx_cx   = pod_x_right_in - bridge_sx_w / 2;        // +3.5 mm
    bridge_dx_w    = bridge_sx_w / 2;                         // 6.5 mm
    bridge_dx_cx   = (pod_x_left_in + 1.0) + bridge_dx_w / 2; // -37.75 mm
    bridge_r       = 2.5;
    bridge_y_end   = L/2 + am_gap + am_wall;                  // 73.5 mm
    bridge_y_len   = 1.0 + am_gap + am_wall;                  // 6.5 mm

    // Right spacer (-X, M3 screw side, rounded, half the width of the left spacer)
    translate([bridge_dx_cx, bridge_y_end, am_z0 + am_h_z/2])
        rotate([90, 0, 0])
            rbox_xy(bridge_dx_w, am_h_z, bridge_y_len, bridge_r);
    // Left spacer (+X, pin/cable pass-through side, rounded, 13.0 mm)
    translate([bridge_sx_cx, bridge_y_end, am_z0 + am_h_z/2])
        rotate([90, 0, 0])
            rbox_xy(bridge_sx_w, am_h_z, bridge_y_len, bridge_r);

    translate([am_x_center, pod_cy, am_z0])
        rounded_box(pod_len_x, pod_wid_y, am_h_z, am_corner_r);
}

module am2302_pod_cutouts() {
    pod_wid_y       = am_in_x + 2 * am_wall;
    pod_cy          = L/2 + am_gap + pod_wid_y/2;
    pod_y_bot_in    = L/2 + am_gap + am_wall;
    pod_y_top_in    = pod_y_bot_in + am_in_x;
    pod_x_right_in  = am_x_center + am_in_y/2;
    pod_r_in        = max(0.5, am_corner_r - am_wall);
    bridge_sx_w     = 13.0;
    bridge_sx_cx    = pod_x_right_in - bridge_sx_w / 2;
    pod_side_slot_h = am_h_z - am_wall - 3.5; // 10.5 mm

    // Internal cavity of the AM2302 pod with rounded corners (r_in = 1.0 mm)
    translate([am_x_center, pod_cy, am_z0 + am_wall])
        rounded_box(am_in_y, am_in_x, am_h_z, pod_r_in);

    // Rounded cable pass-through between case and top pod (9.6 x 10.0 mm)
    translate([bridge_sx_cx, L/2 + am_gap + am_wall + 0.5, am_z0 + am_wall + (am_h_z - am_wall) / 2])
        rotate([90, 0, 0])
            rbox_xy(9.6, 10.0, wall + am_gap + am_wall + 1.5, 2.5);

    // 5 rounded vertical vent slots on the outer top wall (+Y) of the pod
    for (vx = [-12 : 6 : 12]) {
        translate([-18.0 - (vx + 3.6), pod_y_top_in + am_wall + 0.5, am_z0 + am_wall + 1.5 + pod_side_slot_h/2])
            rotate([90, 0, 0])
                rbox_xy(3.2, pod_side_slot_h, am_wall + 0.6, 1.5);
    }
}

module am2302_pod_internals() {
    pod_wid_y      = am_in_x + 2 * am_wall;
    pod_cy         = L/2 + am_gap + pod_wid_y/2;
    pod_y_bot_in   = L/2 + am_gap + am_wall;
    pod_y_top_in   = pod_y_bot_in + am_in_x;
    pod_x_left_in  = am_x_center - am_in_y/2;
    pod_x_right_in = am_x_center + am_in_y/2;
    pad_r          = 1.4;
    pad_wid_y      = 2.4;
    pad_cx         = pod_x_left_in + 23.4;

    // M2.5 standoff on -X side (sensor: h = 4.0 mm, leaves 1.8 mm for the AM2302 tab under the collar)
    translate([pod_x_left_in + am_screw_offset, pod_cy, am_z0 + am_wall - 0.1])
        cylinder(d = 5.2, h = am_post_h + 0.1);

    // Second M2.5 standoff on opposite +X side (h = 5.8 mm: bears directly against the 8.2 mm lid collar)
    translate([pod_x_right_in - am_screw_offset, pod_cy, am_z0 + am_wall - 0.1])
        cylinder(d = 5.2, h = am_post_h + 1.8 + 0.1);

    // 2 symmetric rounded anti-tilt supports (half-capsule r = 1.4 mm)
    hull() {
        translate([pad_cx - pad_r, pod_y_bot_in - 0.2, am_z0 + am_wall - 0.1])
            cube([2 * pad_r, 0.3, am_post_h + 0.1]);
        translate([pad_cx, pod_y_bot_in + pad_wid_y - pad_r, am_z0 + am_wall - 0.1])
            cylinder(r = pad_r, h = am_post_h + 0.1, $fn = 32);
    }
    hull() {
        translate([pad_cx - pad_r, pod_y_top_in - 0.1, am_z0 + am_wall - 0.1])
            cube([2 * pad_r, 0.3, am_post_h + 0.1]);
        translate([pad_cx, pod_y_top_in - pad_wid_y + pad_r, am_z0 + am_wall - 0.1])
            cylinder(r = pad_r, h = am_post_h + 0.1, $fn = 32);
    }
}

module am2302_pod_pilot_hole() {
    pod_wid_y      = am_in_x + 2 * am_wall;
    pod_cy         = L/2 + am_gap + pod_wid_y/2;
    pod_x_left_in  = am_x_center - am_in_y/2;
    pod_x_right_in = am_x_center + am_in_y/2;

    // BLIND M2.5 hole in left -X standoff (Ø m25_pilot_d = 2.60 mm, usable depth 5.0 mm, 1.0 mm closed bottom)
    translate([pod_x_left_in + am_screw_offset, pod_cy, am_z0 + 1.0])
        cylinder(d = m25_pilot_d, h = am_wall + am_post_h - 1.0 + 0.1);

    // BLIND M2.5 hole in second right +X standoff (Ø m25_pilot_d = 2.60 mm, usable depth 6.8 mm, 1.0 mm closed bottom)
    translate([pod_x_right_in - am_screw_offset, pod_cy, am_z0 + 1.0])
        cylinder(d = m25_pilot_d, h = am_wall + am_post_h + 1.8 - 1.0 + 0.1);
}

// ============================================================================
// 1. COMPACT REAR SHELL (104 x 136 x 36.0 mm + TOP +Y AM2302 POD)
// Print with bottom (Z=0) flat on build plate (supports from build plate under pod only)
// ============================================================================
module base_shell() {
    difference() {
        union() {
            difference() {
                union() {
                    // Main hollow outer shell
                    base_hollow_shell();

                    // 4 M2.5 standoffs for Raspberry Pi 5 (actual asymmetric pitch 58 x 49 mm; 1.50 mm clearance from +X and -Y walls)
                    for (x_loc = [3.5, 61.5], y_loc = [3.5, 52.5]) {
                        translate([rpi_right_x - y_loc, rpi_bot_y + x_loc, wall])
                            standoff(rpi_standoff_h, rpi_standoff_d, 2.2);
                    }

                    // 4 Cover mounting bosses tied at 90° to the side walls
                    for (pt = cover_screw_pts) {
                        cover_boss_filleted(pt, 8.4, wall - 0.1, H_base - wall + 0.1, is_cover = false);
                    }

                    // 2 Passive retaining ledges on the right side (+X: centered at Y = 0 and bottom corner Y = -57.4)
                    for (ty = passive_tab_ys) {
                        passive_retaining_ledge(ty);
                    }

                    // --- EXTERNAL VENTILATED POD FOR ASAIR AM2302 (DHT22) ON TOP SIDE (+Y) ---
                    am2302_pod_shell_body();
                }

                // 4 Blind M3 pilot holes at the top of the bosses (Ø m3_pilot_d = 3.05 mm, depth 8.0 mm; rear Z=0 completely closed)
                for (pt = cover_screw_pts) {
                    translate([pt[0], pt[1], H_base - base_pilot_depth])
                        cylinder(d = m3_pilot_d, h = base_pilot_depth + 0.2);
                }

                // Internal cavity, cable pass-through, and 5 vent slots for the AM2302 pod
                am2302_pod_cutouts();

                // --- RASPBERRY PI 5 PORT CUTOUTS (USB-C + 2x micro-HDMI, +X SIDE) ---
                rpi_port_cutouts();

                // --- SQUARE RJ45 ETHERNET CUTOUT (15.4 x 15.4 mm, CENTER Z = 16.8 mm) ---
                eth_port_cutout();

                // --- MICROSD + POWER SLOT EXTENDED PAST THE EDGE ONTO THE BOTTOM (-Z) ---
                microsd_slot_cutout();

                // --- REAR LOGO ENGRAVING (AT Z=0, MIRRORED FOR -Z VIEW, ZERO SUPPORTS) ---
                if (show_details)
                translate([logo_pos[0], logo_pos[1], -0.05])
                    linear_extrude(height = logo_depth + 0.05)
                        mirror([1, 0, 0])
                            rear_logo_2d();

                // --- "INDIT" TEXT CENTERED BELOW REAR LOGO (-Z VIEW, ZERO SUPPORTS) ---
                if (show_details)
                translate([logo_pos[0], -3.8, -0.05])
                    linear_extrude(height = logo_depth + 0.05)
                        mirror([1, 0, 0])
                            rear_brand_text_2d();

                // --- 5 REAR VENTILATION SLOTS (-Z), ALIGNED WITH SIDE SLOTS (-X) ---
                for (vy = [-45 : 8 : -13]) {
                    translate([rpi_right_x - 44.1 + 16.0, vy, -0.5])
                        rbox_xy(35.0, 3.0, wall + 1.0, 1.49);
                }

                // --- 5 VERTICAL SIDE VENT SLOTS (-X) FOR RASPBERRY PI 5 AIRFLOW ---
                for (vy = [-45 : 8 : -13]) {
                    translate([-W/2 - 0.5, vy, 18.0])
                        rotate([0, 90, 0])
                            rbox_xy(17.2, 3.2, wall + 1.0, 1.59);
                }

                // --- VERTICAL SIDE GRIP GROOVES (0.45 mm DEPTH) ---
                // Left side (-X): above the ventilation slots (Y in [-5, +49] mm)
                if (show_details)
                    side_grip_grooves(-W/2 + (0.7 - grip_depth), -5.0, 49.0, pitch = 3.0);
                // Right side (+X): extended above micro-HDMI 1 (Y in [-13, +49] mm)
                if (show_details)
                    side_grip_grooves( W/2 - (0.7 - grip_depth), -13.0, 49.0, pitch = 3.0);


            }

            // Internal M2.5 standoffs and anti-tilt supports for the AM2302 pod
            am2302_pod_internals();
        }

        // Blind M2.5 pilot holes in the AM2302 pod standoffs
        am2302_pod_pilot_hole();
    }
}

// --- MODULE: HOLLOW COVER SHELL + 45° INTERNAL SHOULDER (used by front_cover() and test models) ---
module cover_shell() {
    difference() {
        rounded_box(W, L, H_cover, corner_r);
        translate([0, 0, wall])
            rounded_box(W - 2*wall, L - 2*wall, H_cover, corner_r - wall);
    }
}

module cover_shoulder() {
    lip_step_x  = tol_long + lip_thick;  // 2.75 mm radial step-in on long sides (±X)
    lip_step_y  = tol + lip_thick;       // 2.65 mm radial step-in on short sides (±Y)
    lip_step_z  = max(lip_step_x, lip_step_y); // Clean 45° transition without protruding below lip
    lip_inner_w = W - 2*wall - 2*lip_step_x;   // 93.70 mm (X_in = ±46.85 -> 0.60 mm clear of LCD)
    lip_inner_l = L - 2*wall - 2*lip_step_y;   // 125.90 mm (Y_in = ±62.95 -> 1.45 mm clear of HC-SR04P)
    lip_inner_r = max(1.0, corner_r - wall - lip_thick);
    // Clean 45° internal shoulder (Z = H_cover - lip_step_z .. H_cover, 100% solid support under all lips)
    difference() {
        translate([0, 0, H_cover - lip_step_z])
            rounded_box(W - 1.0, L - 1.0, lip_step_z, corner_r - 0.5);
        hull() {
            translate([0, 0, H_cover - lip_step_z - 0.05])
                rounded_box(W - 2*wall, L - 2*wall, 0.1, corner_r - wall);
            translate([0, 0, H_cover - 0.05])
                rounded_box(lip_inner_w, lip_inner_l, 0.1, lip_inner_r);
        }
    }
}

module cover_shell_and_shoulder() {
    cover_shell();
    cover_shoulder();
}

// --- MODULE: SEGMENTED PERIMETER COVER LIPS (used by front_cover() and test models) ---
module cover_lips_all() {
    x_lip_out   = W/2 - wall - tol_long; // 49.25 mm
    y_lip_out   = L/2 - wall - tol;      // 65.35 mm
    // --- SEGMENTED PERIMETER LIPS WITH 45° RAMPED ENDS FLUSH WITH BOSSES (0.30 mm CLEARANCE) ---
    // 1. Short sides (±Y): 82.2 mm segments (X in [-41.1..+41.1], 0.30 mm from ±41.4 mm bosses)
    ramped_lip_segment("x",  0.0, 82.2, y_lip_out,  1);
    ramped_lip_segment("x",  0.0, 82.2, y_lip_out, -1);

    // 2. Cover +X long side (between the 3 screws at Y = +61.8, 0.0, -61.8 -> Y in [±4.5..±57.3], 0.30 mm clearance)
    ramped_lip_segment("y",  30.90, 52.8, x_lip_out,  1);
    ramped_lip_segment("y", -30.90, 52.8, x_lip_out,  1);

    // 3. Cover -X long side (side of the 2 tongues at Y = 0.0 and Y = -57.4, 0.30 mm micro-gap from plinths):
    //    - Upper segment (Y in [+3.10..+57.30], 54.2 mm: 0.30 mm from top boss and 0.30 mm from plinth at +2.80)
    ramped_lip_segment("y",  30.20, 54.2, x_lip_out, -1);
    //    - Lower segment between the 2 tongues (Y in [-54.30..-3.10], 51.2 mm: 0.30 mm from plinths at -2.80 and -54.60,
    //      with 45° ramps and 0.60 mm clear of LCD standoffs and 0.85 mm clear of LCD PCB)
    ramped_lip_segment("y", -28.70, 51.2, x_lip_out, -1);
}

// --- REUSABLE CAMERA MODULE 3 MODULES (1:1 between front_cover() and cam_test()) ---
module cam_mount_positive() {
    // 4 M2 standoffs (pitch 21.0 x 12.5 mm, d_out = 5.0 mm, d_in = 2.2 mm)
    for (sx = [-1, 1], sy = [0, 12.5]) {
        translate([sx * 10.5, sy, wall])
            standoff(cam_standoff_h, 5.0, 2.2);
    }
    // Internal light-baffle/tunnel collar around the window (15.0 x 15.0 mm outer, h = 5.1 mm above wall)
    shroud_out = cam_win_in + 2 * cam_shroud_wall;
    translate([-shroud_out/2, -shroud_out/2, wall - 0.1])
        cube([shroud_out, shroud_out, cam_shroud_h + 0.1]);
}

module cam_mount_cutout() {
    // Square through-window across front wall and internal collar
    translate([-cam_win_in/2, -cam_win_in/2, -0.1])
        cube([cam_win_in, cam_win_in, wall + cam_shroud_h + 0.3]);
    // 45° front anti-vignetting chamfer
    hull() {
        translate([-cam_win_out/2, -cam_win_out/2, -0.1])
            cube([cam_win_out, cam_win_out, 0.15]);
        translate([-cam_win_in/2, -cam_win_in/2, 1.4])
            cube([cam_win_in, cam_win_in, 0.1]);
    }
}

// ============================================================================
// 2. COMPACT FRONT COVER (104 x 136 x 8.5 mm, 4 M3 SCREWS + 2 PASSIVE TONGUES)
// Print with front face (Z=0) flat on build plate (zero supports)
// ============================================================================
module front_cover() {
    difference() {
        union() {
            // Hollow outer shell + 45° internal shoulder under lips
            cover_shell_and_shoulder();

            // Segmented perimeter lips (see cover_lips_all)
            cover_lips_all();

            // 2 Passive retaining tongues on the right side (centered at Y = 0 and bottom corner Y = -57.4)
            for (ty = passive_tab_ys) {
                passive_cover_tongue(ty);
            }

            // 4 M3 cover mounting bosses (Ø 8.4 mm, mirrored X for alignment after rotate([0, 180, 0]))
            for (pt = cover_screw_pts) {
                cover_boss_filleted([-pt[0], pt[1]], 8.4, wall - 0.1, H_cover - wall + 0.1, is_cover = true);
            }

            // --- HC-SR04P MOUNT (SIDE RIBS + CONSTANT CYLINDRICAL STANDOFFS, HOLES BELOW) ---
            translate([hc_pos[0], hc_pos[1], wall]) {
                for (sx = [-1, 1]) {
                    translate([sx > 0 ? 19.8 : -26.5, -9.5, 0])
                        cube([6.7, 19.0, hc_pcb_z]);
                }
                for (sx = [-1, 1]) {
                    translate([sx * hc_post_dx, 0, 0])
                        standoff(hc_standoff_h, 5.5, 0);
                }
            }

            // --- CAMERA MODULE 3 MOUNT + INTERNAL LIGHT-BAFFLE COLLAR (SYMMETRIC AT X = -23.5 mm) ---
            translate([cam_pos[0], cam_pos[1], 0])
                cam_mount_positive();

            // --- HC-SR501 PIR MOUNT (SYMMETRIC AT X = +23.5 mm, UNIFIED Ø 2.2 mm M2 STANDOFFS) ---
            translate([pir_pos[0], pir_pos[1], wall]) {
                for (sx = [-1, 1]) {
                    translate([sx * pir_hole_dx, 0, 0])
                        standoff(pir_standoff_h, 4.6, 2.2);
                }
            }

            // --- 16x2 I2C LCD DISPLAY MOUNT (SHIFTED TO X = -6.0 mm, +4 mm ON PIN SIDE) ---
            translate([lcd_pos[0], lcd_pos[1], wall]) {
                for (sx = [-1, 1], sy = [-1, 1]) {
                    translate([sx * lcd_hole_dx, sy * lcd_hole_dy, 0])
                        standoff(lcd_standoff_h, 5.5, 2.2);
                }
            }

            // --- 12 mm BUZZER SEAT (CENTERED BETWEEN THE TWO BUTTONS, OUTER RADIUS REDUCED BY 0.5 mm) ---
            translate([buz_pos[0], buz_pos[1], wall]) {
                difference() {
                    cylinder(d = 14.5, h = 5.0);
                    translate([0, 0, -0.1])
                        cylinder(d = 12.2 + tol, h = 5.2);
                }
            }

            // --- 4 M2.5 STANDOFFS FOR THE TWO SEPARATE BUTTON BRACKETS (2 per button) ---
            for (side = [-1, 1], ds = [-1, 1]) {
                translate([side * btn_x + ds * btn_br_dx, btn_y, wall])
                    standoff(btn_standoff_h, 5.5, 2.2);
            }
        }

        // --- FRONT CUTOUTS AND HOLES ---
        // 1. 4 Front M3x12 (or M3x10) screw seats with stepped double bridge (2x 0.2 mm, Ø 3.60 mm holes already open)
        for (pt = cover_screw_pts) {
            translate([-pt[0], pt[1], 0])
                stepped_cb_hole(cover_cb_d, cover_cb_depth, 3.6, H_cover, bridge_step_h);
        }

        // 2. HC-SR04P cutouts: transducer holes + 2 M2.5 holes (100% open down to Z = wall)
        translate([hc_pos[0], hc_pos[1], 0]) {
            for (sx = [-1, 1]) {
                translate([sx * hc_tx_dx, 0, -0.1])
                    cylinder(d = hc_tx_d, h = wall + hc_pcb_z + 0.3);
                translate([sx * hc_post_dx, 0, wall])
                    cylinder(d = 2.2, h = hc_standoff_h + 0.3);
            }
        }

        // 3. Chamfered square window + inner collar cutout for Camera Module 3 autofocus block
        translate([cam_pos[0], cam_pos[1], 0])
            cam_mount_cutout();

        // 4. PIR Fresnel dome hole (limited to wall thickness = 2.4 mm only)
        translate([pir_pos[0], pir_pos[1], -0.1])
            cylinder(d = pir_dome_d, h = wall + 0.2);

        // 5. Three 5 mm LED holes with 45° front cosmetic chamfer (1.0 mm)
        for (i = [-1, 0, 1]) {
            translate([led_x_center + i * 10, led_y, -0.1]) {
                cylinder(d = 5.0 + tol, h = wall + 0.2);
                cylinder(d1 = 7.0 + tol, d2 = 5.0 + tol, h = 1.1);
            }
        }

        // 6. 16x2 LCD display window (71.2 x 24.2 mm) with 45° chamfered bezel (1.2 mm)
        translate([lcd_pos[0] - lcd_win_w/2, lcd_pos[1] - lcd_win_h/2, -0.1])
            cube([lcd_win_w, lcd_win_h, wall + 0.2]);
        hull() {
            translate([lcd_pos[0] - (lcd_win_w/2 + 1.2), lcd_pos[1] - (lcd_win_h/2 + 1.2), -0.1])
                cube([lcd_win_w + 2.4, lcd_win_h + 2.4, 0.15]);
            translate([lcd_pos[0] - lcd_win_w/2, lcd_pos[1] - lcd_win_h/2, 1.2])
                cube([lcd_win_w, lcd_win_h, 0.1]);
        }

        // 9. Front engravings "A" (left) and "B" (right) above the 2 buttons (0.45 mm, zero supports)
        if (show_details)
        translate([0, 0, -0.05])
            linear_extrude(height = front_engrave_d + 0.05)
                front_button_labels_2d();

        // 7. Buzzer sound holes (5-hole pattern)
        translate([buz_pos[0], buz_pos[1], -0.1]) {
            cylinder(d = 2.0, h = wall + 0.2);
            for (a = [0 : 90 : 270]) {
                rotate([0, 0, a])
                    translate([3.2, 0, 0])
                        cylinder(d = 2.0, h = wall + 0.2);
            }
        }

        // 8. Two front holes for button caps (diameter 8.0 + tol = 8.25 mm)
        for (sx = [-1, 1]) {
            translate([sx * btn_x, btn_y, -0.1])
                cylinder(d = 8.0 + tol, h = wall + 0.2);
        }
    }
}

// ============================================================================
// 3. PRINTABLE 8 mm BUTTON CAP WITH STOP FLANGE
// ============================================================================
module button_cap() {
    union() {
        cylinder(d = cap_flange_d, h = cap_flange_h);
        translate([0, 0, cap_flange_h]) {
            cylinder(d = cap_stem_d, h = cap_stem_h - 0.6);
            translate([0, 0, cap_stem_h - 0.6])
                cylinder(d1 = cap_stem_d, d2 = cap_stem_d - 1.0, h = 0.6);
        }
    }
}

// ============================================================================
// 4. SINGLE REAR BRACKET FOR 6x6 mm TACTILE BUTTON (2 identical pcs)
// ============================================================================
module single_button_bracket() {
    br_len = 32;
    br_wid = 14;
    br_h = bracket_back_wall + btn_pocket_d;
    base_pad_x = 6.0;      // Central support island width = exactly 6.0 mm (X in [-3.0, +3.0])
    slot_w = 2.2;          // Single lead pass-through slot width (X in [+-3.0, +-5.2], +0.5 mm vs v91)
    slot_y = 7.6;          // Single slot length along Y (Y in [-3.8, +3.8], +0.6 mm vs v91)
    pocket_x = 8.2;        // Upper recess (X in [-4.1, +4.1]) for lead protrusion
    pocket_y = 6.0 + tol;  // Pocket height along Y = 6.25 mm

    difference() {
        rounded_box(br_len, br_wid, br_h, 5);
        for (bx = [-btn_br_dx, btn_br_dx]) {
            translate([bx, 0, -0.1])
                cylinder(d = 2.5, h = br_h + 0.2);
        }
        // Upper retaining recess
        translate([-pocket_x/2, -pocket_y/2, bracket_back_wall])
            cube([pocket_x, pocket_y, btn_pocket_d + 0.2]);
        // Two through-slots outside the 6.0 mm island (leaves exactly 6.0 mm in center)
        for (sx = [-1, 1]) {
            translate([sx > 0 ? (base_pad_x/2) : -(base_pad_x/2 + slot_w), -slot_y/2, -0.1])
                cube([slot_w, slot_y, br_h + 0.2]);
        }
    }
}

// ============================================================================
// 5. REAR HC-SR04P RETAINING CLAMP (ZERO GLUE, ZERO SUPPORTS)
// ============================================================================
module hcsr04_clamp() {
    cl_len = 61;
    cl_wid = 9;
    cl_bar_h = 2.8;
    pad_w = 1.7; // Rests only on the outer PCB edge (X = +-20.8..+-22.5 mm), clear of U2

    difference() {
        union() {
            rounded_box(cl_len, cl_wid, cl_bar_h, 3.5);
            for (sx = [-1, 1]) {
                translate([sx > 0 ? (22.5 - pad_w) : -22.5, -cl_wid/2 + 1.0, cl_bar_h])
                    cube([pad_w, cl_wid - 2.0, hc_ic_clearance]);
            }
        }
        for (sx = [-1, 1]) {
            translate([sx * hc_post_dx, 0, -0.1])
                cylinder(d = 2.5, h = cl_bar_h + 0.2);
        }
    }
}

// ============================================================================
// 6. VENTILATED LID FOR EXTENDED AM2302 POD (M2.5x12 BUTTON OR SOCKET HEAD SCREW)
// Print with outer face (Z=0) flat on build plate (zero supports)
// ============================================================================
module am2302_pod_lid() {
    pod_w = am_in_x + 2 * am_wall;          // 19.6 mm
    pod_l = am_in_y + 2 * am_wall;          // 56.0 mm (extended by +8.0 mm)
    lid_t = 2.0;
    lip_h_lid = 1.6;
    lip_r_in  = max(0.5, (am_corner_r - am_wall) - tol); // 0.75 mm: concentric with pod cavity (r_in = 1.0 mm)
    collar_h = 8.2;                         // Bears on the AM2302 mounting tab (1.8 mm above standoff)
    hole_y = am_in_y / 2 - am_screw_offset; // +22.55 mm from center (coaxial with M2.5 standoff)

    difference() {
        union() {
            // Outer cap flush with pod
            rounded_box(pod_w, pod_l, lid_t, am_corner_r);
            // Internal centering lip (seats into pod opening with concentric corners)
            translate([0, 0, lid_t])
                difference() {
                    rounded_box(am_in_x - 2*tol, am_in_y - 2*tol, lip_h_lid, lip_r_in);
                    translate([0, 0, -0.1])
                        rounded_box(am_in_x - 2*tol - 2.4, am_in_y - 2*tol - 2.4, lip_h_lid + 0.2, max(0.3, lip_r_in - 0.3));
                }
            // M2.5 collar on sensor side (+Y): slim (Ø 5.0 mm, flattened toward AM2302 body at 2.30 mm from hole center)
            intersection() {
                translate([0, hole_y, lid_t])
                    cylinder(d = 5.0, h = collar_h);
                translate([-6.0, hole_y - 2.30, lid_t - 0.1])
                    cube([12.0, 6.0, collar_h + 0.2]);
            }
            // Second M2.5 collar on opposite side (-Y, Ø 5.2 mm): bears directly against the second pod standoff
            translate([0, -hole_y, lid_t])
                cylinder(d = 5.2, h = collar_h);
            // Upper reinforcements around the 2 counterbores (Ø 7.0 mm, Z = lid_t .. lid_t + 1.8 mm -> Z_pod >= 14.2 mm,
            // trimmed to the pod inner perimeter)
            for (sy_hole = [-1, 1]) {
                intersection() {
                    translate([0, sy_hole * hole_y, lid_t])
                        cylinder(d = 7.0, h = 1.8);
                    translate([0, 0, lid_t - 0.1])
                        rounded_box(am_in_x - 2*tol, am_in_y - 2*tol, 2.0, lip_r_in);
                }
            }
        }

        // 2 M2.5 through-holes (Ø 3.00 mm) with deep counterbore (Ø 5.4 mm, depth 3.4 mm) and stepped double bridge for M2.5x12
        for (sy_hole = [-1, 1]) {
            translate([0, sy_hole * hole_y, 0])
                stepped_cb_hole(5.4, 3.4, 3.0, lid_t + collar_h, bridge_step_h);
        }

        // 5 rounded transverse vent slots aligned 1:1 with the +Y grille of the extended pod
        // (X = -33.6, -27.6, -21.6, -15.6, -9.6 mm)
        for (vy = [-12 : 6 : 12]) {
            translate([0, vy + 5.6, -0.1])
                rbox_xy(am_in_x - 5.6, 3.0, lid_t + 0.2, 1.4);
        }
    }
}

// ============================================================================
// 6B. SCREWLESS SNAP-IN PLUG FOR SQUARE RJ45 ETHERNET PORT
// Print with outer face (Z=0) flat on build plate (zero supports)
// ============================================================================
module ethernet_plug() {
    eth_r = 2.2;

    cap_w = eth_w + 3.0;   // 18.4 mm
    cap_h = eth_h + 3.0;   // 18.4 mm
    cap_t = 1.8;           // Outer flange thickness

    plug_w = eth_w - tol;  // 15.15 mm
    plug_h = eth_h - tol;  // 15.15 mm
    plug_r = max(1.0, eth_r - tol/2);
    plug_d = wall + 0.5;   // 2.9 mm (clears 2.4 mm wall + 0.5 mm engagement)

    difference() {
        union() {
            // Rounded outer flange
            rbox_xy(cap_w, cap_h, cap_t, 3.5);

            // Hollow compliant internal stem (1.5 mm walls) for press-fit retention
            translate([0, 0, cap_t]) {
                difference() {
                    rbox_xy(plug_w, plug_h, plug_d, plug_r);
                    translate([0, 0, -0.1])
                        rbox_xy(plug_w - 3.0, plug_h - 3.0, plug_d + 0.2, max(0.5, plug_r - 1.5));
                }
                // Two side snap-fit ribs/catches on the long walls (+-X)
                for (sx = [-1, 1]) {
                    hull() {
                        translate([sx * (plug_w/2 - 0.1), 0, wall - 0.3])
                            cube([0.5, 7.0, 0.5], center = true);
                        translate([sx * (plug_w/2 + 0.15), 0, wall + 0.1])
                            cube([0.3, 6.0, 0.3], center = true);
                        translate([sx * (plug_w/2 - 0.25), 0, plug_d - 0.15])
                            cube([0.3, 5.5, 0.3], center = true);
                    }
                }
            }
        }

        // Fingernail notch on the INNER lower edge of the flange (6.0 x 1.40 mm, Z = cap_t - 1.0 .. cap_t)
        // Stays entirely within the flange overhang (0.225 mm outside the internal stem: 100% solid support when printing)
        translate([0, -cap_h/2 + 1.40 - 1.50/2, cap_t - 1.0])
            rbox_xy(6.0, 1.50, 1.1, 0.7);
    }
}

// ============================================================================
// 8. SNAP-FIT TEST MODEL: TONGUE ONLY (COVER) + BRIDGED POCKET (BASE)
// Same geometry and Z heights as the full model (uses the exact same modules
// passive_retaining_ledge() and passive_cover_tongue()), just a 28 mm wide wall section.
//   - tab_test_base():  +X base wall (H = 36.0 mm) with bridged pocket at Y = 0. Print with Z=0 on build plate.
//   - tab_test_cover(): -X cover wall (H = 8.5 mm + lip) with tongue at Y = 0. Print with Z=0 on build plate.
// The cover closes just like the real model: rotated 180° and seated on the base rim (Z = 36.0 mm).
// ============================================================================
tab_test_hw = 14.0;      // Half-width (along Y) of both test pieces: 28 mm total
tab_test_depth = 12.0;   // Inward bottom extension (along X) for print stability

module tab_test_base() {
    x_in = W/2 - wall;   // 49.60 mm: inner face of +X wall
    union() {
        // Full-height +X shell wall (36.0 mm)
        translate([x_in, -tab_test_hw, 0])
            cube([wall, 2 * tab_test_hw, H_base]);
        // Support base (same as shell bottom, wall thickness)
        translate([x_in - tab_test_depth, -tab_test_hw, 0])
            cube([tab_test_depth + wall, 2 * tab_test_hw, wall]);
        // 2 triangular side gussets (outside the tongue footprint, |Y| >= 12 mm)
        for (sy = [-1, 1]) {
            translate([0, sy > 0 ? tab_test_hw : -tab_test_hw + 2.0, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = 2.0)
                        polygon([[x_in + 0.1, wall - 0.1], [x_in - tab_test_depth, wall - 0.1], [x_in + 0.1, 22.0]]);
        }
        // Bridged pocket identical to full model
        passive_retaining_ledge(0);
    }
}

module tab_test_cover() {
    lip_step_x = tol_long + lip_thick;        // 2.75 mm (same as front_cover)
    x_in       = W/2 - wall;                  // 49.60 mm
    x_lip_out  = W/2 - wall - tol_long;       // 49.25 mm
    x_sh_in    = W/2 - wall - lip_step_x;     // 46.85 mm: inner tip of 45° shoulder
    lip_step_z = max(lip_step_x, tol + lip_thick); // 2.75 mm (same as front_cover)
    union() {
        // Cover -X wall (height H_cover = 8.5 mm)
        translate([-W/2, -tab_test_hw, 0])
            cube([wall, 2 * tab_test_hw, H_cover]);
        // Bottom (front face, Z = 0..wall)
        translate([-W/2, -tab_test_hw, 0])
            cube([wall + tab_test_depth, 2 * tab_test_hw, wall]);
        // 45° internal shoulder under lip (same profile as front_cover)
        translate([0, tab_test_hw, 0])
            rotate([90, 0, 0])
                linear_extrude(height = 2 * tab_test_hw)
                    polygon([[-x_in - 0.1, H_cover - lip_step_z], [-x_in, H_cover - lip_step_z],
                             [-x_sh_in, H_cover], [-x_in - 0.1, H_cover]]);
        // Lips on both sides of the tongue (0.30 mm gap from plinth, same as real cover)
        ramped_lip_segment("y",  8.1, 10.0, x_lip_out, -1);
        ramped_lip_segment("y", -8.1, 10.0, x_lip_out, -1);
        // Passive tongue (self-positioned on the -X side)
        passive_cover_tongue(0);
    }
}

// Test parts placed side by side on build plate
module tab_test_plate() {
    translate([-60, 0, 0]) tab_test_base();   // X in [-22.4 .. -8.0]
    translate([ 60, 0, 0]) tab_test_cover();  // X in [ +8.0 .. +22.4]
}

// Closed preview (cover rotated 180° and seated on base)
module tab_test_closed() {
    tab_test_base();
    color("orange")
    translate([0, 0, H_base + H_cover + test_explode])
        rotate([0, 180, 0])
            tab_test_cover();
}

// ============================================================================
// 9. TEST MODELS: USB/HDMI PORTS, CLOSURE SCREW, ETHERNET
// Use the exact same modules as the full project (rpi_port_cutouts, eth_port_cutout, cover_boss_filleted,
// stepped_cb_hole, base_hollow_shell, cover_shell_and_shoulder, cover_lips_all) clipped with a block,
// so geometry and Z heights are identical to the real model. All parts print with Z=0 on the build plate.
// ============================================================================

// --- 9A. L-SHAPED RPI 5 & PORTS TEST: USB-C + 2x micro-HDMI (+X) + MICROSD/POWER SLOT (-Y) + 3 RPI 5 STANDOFFS ---
usb_test_x0 = -8.0;      // Covers bottom-left RPi 5 standoff at X = -3.65 mm (r = 2.75 mm) with margin
usb_test_y0 = -L/2 - 1.0;// Includes full bottom -Y wall and rounded bottom-right corner
usb_test_y1 =  0.5;      // Covers top-right RPi 5 standoff at Y = -3.35 mm (r = 2.75 mm) with margin
usb_test_h = 20.0;       // Section height (covers all ports and microSD/Power slot up to Z = 14.4 mm)
usb_test_depth = 14.0;   // Inward depth of the two L-arms

module usb_test_clip_2d() {
    union() {
        // Right arm (+X): USB-C / micro-HDMI ports + 2 right standoffs
        box2d([W/2 - usb_test_depth, W/2 + 1.0, usb_test_y0, usb_test_y1]);
        // Bottom arm (-Y): microSD + Power slot + bottom-left standoff
        box2d([usb_test_x0, W/2 + 1.0, usb_test_y0, -L/2 + usb_test_depth]);
    }
}

module usb_test_base() {
    difference() {
        union() {
            // Shell walls + bottom clipped to the compact L-shaped footprint
            linear_extrude(height = usb_test_h, convexity = 4)
                intersection() {
                    difference() {
                        rounded_rect_2d(W, L, corner_r);
                        rounded_rect_2d(W - 2*wall, L - 2*wall, corner_r - wall);
                    }
                    usb_test_clip_2d();
                }
            linear_extrude(height = wall)
                intersection() {
                    rounded_rect_2d(W, L, corner_r);
                    usb_test_clip_2d();
                }

            // 3 Raspberry Pi 5 standoffs (1.50 mm clearance from +X and -Y walls):
            //   - bottom-right ([+45.35, -61.35]), top-right ([+45.35, -3.35]), bottom-left ([-3.65, -61.35])
            for (pt_loc = [[3.5, 3.5], [61.5, 3.5], [3.5, 52.5]]) {
                translate([rpi_right_x - pt_loc[1], rpi_bot_y + pt_loc[0], wall])
                    standoff(rpi_standoff_h, rpi_standoff_d, 2.2);
            }
        }
        rpi_port_cutouts();
        microsd_slot_cutout();
    }
}

// --- 9B. CLOSURE SCREW: BASE BOSS (M3 pilot hole) + COVER BOSS (double-bridged counterbore) ---
// 30 x 30 mm block centered on the selected screw (screw_test_idx), with shell corner, webs, and nearby lips.
screw_test_half = 15.0;  // Half-side of clipped block

function screw_test_rect(c) = [c[0] - screw_test_half, c[0] + screw_test_half, c[1] - screw_test_half, c[1] + screw_test_half];

module screw_test_box(c, h) {
    translate([c[0] - screw_test_half, c[1] - screw_test_half, -0.1])
        cube([2 * screw_test_half, 2 * screw_test_half, h + 0.1]);
}

module screw_test_base() {
    pt = cover_screw_pts[screw_test_idx];
    difference() {
        union() {
            hollow_shell_clipped(H_base, screw_test_rect(pt));
            cover_boss_filleted(pt, 8.4, wall - 0.1, H_base - wall + 0.1, is_cover = false);
        }
        translate([pt[0], pt[1], H_base - base_pilot_depth])
            cylinder(d = m3_pilot_d, h = base_pilot_depth + 0.2);
    }
}

module screw_test_cover() {
    pt = cover_screw_pts[screw_test_idx];
    c = [-pt[0], pt[1]];   // Mirrored X: aligns with base boss after rotate([0, 180, 0])
    difference() {
        union() {
            hollow_shell_clipped(H_cover, screw_test_rect(c));
            intersection() {
                union() {
                    cover_shoulder();
                    cover_lips_all();
                }
                screw_test_box(c, H_cover + lip_h + 0.5);
            }
            cover_boss_filleted(c, 8.4, wall - 0.1, H_cover - wall + 0.1, is_cover = true);
        }
        translate([c[0], c[1], 0])
            stepped_cb_hole(cover_cb_d, cover_cb_depth, 3.6, H_cover, bridge_step_h);
    }
}

module screw_test_plate() {
    pt = cover_screw_pts[screw_test_idx];
    translate([-pt[0] - 20, -pt[1], 0]) screw_test_base();    // base block on the left
    translate([ pt[0] + 20, -pt[1], 0]) screw_test_cover();   // cover block on the right (cover center = [-pt[0], pt[1]])
}

module screw_test_closed() {
    screw_test_base();
    color("orange")
    translate([0, 0, H_base + H_cover + test_explode])
        rotate([0, 180, 0])
            screw_test_cover();
}

// --- 9C. RJ45 ETHERNET SLOT (+Y wall, with corner and nearby +X boss) + SNAP-IN PLUG ---
eth_test_h = 30.0;       // Block height (slot up to Z = 24.5 mm)
eth_test_x0 = eth_x - 18.0;
eth_test_y0 = L/2 - 18.0;

module eth_test_base() {
    pt = cover_screw_pts[1];   // Boss [+45.6, +61.8] at 1.0 mm from slot
    difference() {
        union() {
            hollow_shell_clipped(eth_test_h, [eth_test_x0, W/2 + 1.0, eth_test_y0, L/2 + 1.0]);
            cover_boss_filleted(pt, 8.4, wall - 0.1, eth_test_h - wall + 0.1, is_cover = false);
        }
        eth_port_cutout();
    }
}

module eth_test_plate() {
    translate([-(eth_test_x0 + W/2 + 1.0)/2, -(eth_test_y0 + L/2 + 1.0)/2, 0]) eth_test_base();
    translate([36, 0, 0]) ethernet_plug();
}

module eth_test_closed() {
    eth_test_base();
    // Plug inserted from outside: flange (1.8 mm) outside, stem pointing inward (rotate([90,0,0]): local Z -> -Y)
    color("gold")
    translate([eth_x, L/2 + 1.8 + test_explode, eth_z_center])
        rotate([90, 0, 0])
            ethernet_plug();
}

// --- 9D. COVER PERIMETER LIP + MATING BASE WALL (SINGLE PAIR) ---
// Lip segment of length lip_test_len with 45° ramps at BOTH ends (same as real cover),
// built with the same parameters and ramped_lip_segment() module as the full model.
//   lip_test_zone = "long"  -> ±X long side (W/2 wall, tol_long = 0.35 mm clearance)
//   lip_test_zone = "short" -> ±Y short side (L/2 wall, tol = 0.25 mm clearance)
// The base piece is the wall (mirrored in X, as after rotate([0, 180, 0])) of height lip_test_base_h.
lip_test_margin = 4.0;   // Wall extending past lip ends
lip_test_depth = 14.0;   // Inward bottom depth
lip_test_half = lip_test_zone == "short" ? L/2 : W/2;
lip_test_gap  = lip_test_zone == "short" ? tol : tol_long;
lip_test_hy   = lip_test_len / 2 + lip_test_margin;

module lip_test_cover() {
    half = lip_test_half;
    x_in = half - wall;
    sh_dz = max(tol_long, tol) + lip_thick;   // 2.75 mm: shoulder height same as cover_shoulder()
    sh_dx = lip_test_gap + lip_thick;         // radial step-in of shoulder tip
    union() {
        // Wall (H_cover = 8.5 mm) and bottom (front face)
        translate([x_in, -lip_test_hy, 0])
            cube([wall, 2 * lip_test_hy, H_cover]);
        translate([half - lip_test_depth, -lip_test_hy, 0])
            cube([lip_test_depth, 2 * lip_test_hy, wall]);
        // 45° internal shoulder under lip
        translate([0, lip_test_hy, 0])
            rotate([90, 0, 0])
                linear_extrude(height = 2 * lip_test_hy)
                    polygon([[x_in + 0.1, H_cover - sh_dz], [x_in, H_cover - sh_dz],
                             [x_in - sh_dx, H_cover], [x_in + 0.1, H_cover]]);
        // Lip with 45° ramp down at both ends
        ramped_lip_segment("y", 0, lip_test_len, half - wall - lip_test_gap, 1);
    }
}

module lip_test_base() {
    half = lip_test_half;
    translate([-half, -lip_test_hy, 0]) {
        cube([wall, 2 * lip_test_hy, lip_test_base_h]);       // wall
        cube([lip_test_depth, 2 * lip_test_hy, wall]);        // bottom
    }
}

module lip_test_plate() {
    c = lip_test_half - lip_test_depth / 2;   // center of the two pieces along X
    translate([-10 + c, 0, 0]) lip_test_base();
    translate([ 10 - c, 0, 0]) lip_test_cover();
}

module lip_test_closed() {
    lip_test_base();
    color("orange")
    translate([0, 0, lip_test_base_h + H_cover + test_explode])
        rotate([0, 180, 0])
            lip_test_cover();
}

// --- 9E. HC-SR501 PIR SENSOR TEST MODEL (1:1 WITH front_cover) ---
// Compact plate (38 x 34 x 2.4 mm) with Fresnel dome hole (Ø 23.25 mm) and 2 M2 standoffs
// (28.0 mm pitch, h = 4.0 mm, d_out = 4.6 mm, d_in = 2.2 mm). Print flat with Z=0 on build plate.
module pir_test() {
    difference() {
        union() {
            rounded_box(38.0, 34.0, wall, 3.0);
            translate([0, 0, wall]) {
                for (sx = [-1, 1]) {
                    translate([sx * pir_hole_dx, 0, 0])
                        standoff(pir_standoff_h, 4.6, 2.2);
                }
            }
        }
        // Fresnel dome hole identical to front_cover()
        translate([0, 0, -0.1])
            cylinder(d = pir_dome_d, h = wall + 0.2);
    }
}

// --- 9F. AM2302 POD + LID TEST MODEL (1:1 WITH base_shell AND am2302_pod_lid) ---
// Complete pod (56 x 19.6 x 16 mm) with +Y wall section (wall = 2.4 mm), spacers,
// cable pass-through (9.6 x 10.0 mm), 5 vent slots, supports, and M2.5 standoff (Ø 5.2 mm / 2.60 mm hole),
// shifted flat to Z = 0 so it prints support-free alongside am2302_pod_lid().
module pod_test_base() {
    pod_len_x = am_in_y + 2 * am_wall;          // 56.0 mm
    pod_wid_y = am_in_x + 2 * am_wall;          // 19.6 mm
    pod_cy    = L/2 + am_gap + pod_wid_y/2;     // +81.3 mm

    translate([-am_x_center, -pod_cy, -am_z0])
        difference() {
            union() {
                difference() {
                    union() {
                        // +Y wall section of base (wall thickness, same am_h_z height as pod)
                        translate([am_x_center - pod_len_x/2, L/2 - wall, am_z0])
                            cube([pod_len_x, wall, am_h_z]);
                        // Pod body + spacers identical 1:1 to base_shell()
                        am2302_pod_shell_body();
                    }
                    // Internal cavity, cable pass-through, and 5 vent slots identical 1:1 to base_shell()
                    am2302_pod_cutouts();
                }
                // M2.5 standoffs and internal supports identical 1:1 to base_shell()
                am2302_pod_internals();
            }
            // Blind M2.5 pilot holes (Ø 2.60 mm) identical 1:1 to base_shell()
            am2302_pod_pilot_hole();
        }
}

module pod_test_plate() {
    // Pod with +Y wall section at top (+Y) and lid rotated along X at bottom (-Y), both flat on Z = 0 (7.5 mm gap)
    translate([0,  17, 0]) pod_test_base();
    translate([0, -16, 0]) rotate([0, 0, 90]) am2302_pod_lid();
}

module pod_test_closed() {
    pod_test_base();
    color("deepskyblue")
    translate([0, 0, am_h_z + 2.0 + test_explode])
        rotate([0, 0, 90])
            rotate([0, 180, 0])
                am2302_pod_lid();
}

// --- 9G. CAMERA MODULE 3 TEST MODEL (1:1 WITH front_cover) ---
// Compact plate (32 x 30 x 2.4 mm) with chamfered window, internal light-baffle collar
// (15.0 x 15.0 mm, h = 5.1 mm), and 4 M2 standoffs (21.0 x 12.5 mm, h = 7.1 mm). Print flat on Z=0.
module cam_test() {
    translate([0, -3.5, 0])
        difference() {
            union() {
                translate([0, 3.5, 0])
                    rounded_box(32.0, 30.0, wall, 3.0);
                cam_mount_positive();
            }
            cam_mount_cutout();
        }
}

// ============================================================================
// 7. TRANSLUCENT RASPBERRY PI 5 GHOST (FOR "assembly" F5 PREVIEW ONLY)
// ============================================================================
module rpi5_preview_ghost() {
    pcb_z = wall + rpi_standoff_h;
    translate([rpi_right_x - rpi_pcb_w, rpi_bot_y, pcb_z]) {
        color([0.1, 0.55, 0.2, 0.45])
            cube([rpi_pcb_w, rpi_pcb_l, rpi_pcb_t]);
        // USB-C and 2x micro-HDMI ports on right edge (+X)
        color("silver") {
            translate([rpi_pcb_w - 6.0, 11.2 - 4.5, rpi_pcb_t]) cube([7.2, 9.0, 3.2]);
            translate([rpi_pcb_w - 6.0, 25.8 - 3.3, rpi_pcb_t]) cube([7.2, 6.6, 3.0]);
            translate([rpi_pcb_w - 6.0, 39.2 - 3.3, rpi_pcb_t]) cube([7.2, 6.6, 3.0]);
            // USB-A + Ethernet block on top edge (+Y)
            translate([2.0, rpi_pcb_l - 18.0, rpi_pcb_t]) cube([52.0, 19.0, 16.0]);
        }
        // 40-pin GPIO header on left edge (-X)
        color("dimgray")
            translate([1.0, 7.0, rpi_pcb_t]) cube([5.1, 50.8, 8.5]);
        // microSD reader under PCB (-Y)
        color("silver")
            translate([rpi_pcb_w - 28.0 - 6.0, -2.5, -2.5]) cube([12.0, 14.0, 2.5]);
        // Power button on bottom edge (-Y, y_loc ~ 11 mm)
        color("red")
            translate([rpi_pcb_w - 11.0 - 2.0, -0.5, rpi_pcb_t]) cube([4.0, 3.0, 2.5]);
    }
}

// ============================================================================
// RENDERING
// ============================================================================
if (part == "base") {
    base_shell();
} else if (part == "cover") {
    front_cover();
} else if (part == "parts") {
    translate([-22,  22, 0]) button_cap();
    translate([  8,  22, 0]) button_cap();
    translate([-24,   0, 0]) single_button_bracket();
    translate([ 14,   0, 0]) single_button_bracket();
    translate([ -5, -20, 0]) hcsr04_clamp();
    translate([ 42,   5, 0]) am2302_pod_lid();
    translate([ 42, -35, 0]) ethernet_plug();
} else if (part == "pod_lid") {
    am2302_pod_lid();
} else if (part == "buttons") {
    translate([-15,  16, 0]) button_cap();
    translate([ 15,  16, 0]) button_cap();
    translate([-20,  -5, 0]) single_button_bracket();
    translate([ 20,  -5, 0]) single_button_bracket();
} else if (part == "hc_clamp") {
    hcsr04_clamp();
} else if (part == "eth_plug") {
    ethernet_plug();
} else if (part == "tab_test") {
    tab_test_plate();
} else if (part == "tab_test_assembly") {
    tab_test_closed();
} else if (part == "usb_test") {
    translate([-(usb_test_x0 + W/2)/2, -(usb_test_y0 + usb_test_y1)/2, 0]) usb_test_base();
} else if (part == "screw_test") {
    screw_test_plate();
} else if (part == "screw_test_assembly") {
    screw_test_closed();
} else if (part == "eth_test") {
    eth_test_plate();
} else if (part == "eth_test_assembly") {
    eth_test_closed();
} else if (part == "lip_test") {
    lip_test_plate();
} else if (part == "lip_test_assembly") {
    lip_test_closed();
} else if (part == "pir_test") {
    pir_test();
} else if (part == "pod_test") {
    pod_test_plate();
} else if (part == "pod_test_assembly") {
    pod_test_closed();
} else if (part == "cam_test") {
    cam_test();
} else {
    // Assembled preview (slight explode)
    base_shell();
    %rpi5_preview_ghost();

    // AM2302 pod lid exploded above the top pod (+Y)
    pod_cy_asm = L/2 + am_gap + (am_in_x + 2 * am_wall)/2;
    color("deepskyblue")
    translate([am_x_center, pod_cy_asm, am_z0 + am_h_z + 10])
        rotate([0, 0, 90])
            rotate([0, 180, 0])
                am2302_pod_lid();

    // Ethernet plug exploded in front of the top slot (+Y, stem facing case)
    color("gold")
    translate([eth_x, L/2 + 14, eth_z_center])
        rotate([90, 0, 0])
            ethernet_plug();

    translate([0, 0, H_base + H_cover + 16])
        rotate([0, 180, 0]) {
            front_cover();

            color("orange")
            for (sx = [-1, 1]) {
                translate([sx * btn_x, btn_y, wall + cap_flange_h])
                    rotate([180, 0, 0])
                        button_cap();
            }

            color("steelblue")
            for (sx = [-1, 1]) {
                translate([sx * btn_x, btn_y, wall + btn_standoff_h + bracket_back_wall + btn_pocket_d])
                    rotate([180, 0, 0])
                        single_button_bracket();
            }

            color("mediumseagreen")
            translate([hc_pos[0], hc_pos[1], wall + hc_standoff_h + 2.8])
                rotate([180, 0, 0])
                    hcsr04_clamp();
        }
}
