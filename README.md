# Forgot-Less — 3D Printable Enclosures (OpenSCAD)

> **Note:** The 3D OpenSCAD models were written by **Gemini**. The technical diagrams were started from a **Gemini** draft and then manually edited and refined.

Parametric 3D-printable enclosures developed in OpenSCAD for the **Forgot-Less** hardware ecosystem, optimized for support-free (or minimal build-plate-only support) FDM printing:

1. **Finder (`v92-compact`)** — Two-shell Raspberry Pi 5 enclosure with an externally isolated AM2302/DHT22 sensor pod, ultrasonic sensor, Camera Module 3, PIR sensor, 16x2 I2C LCD, buzzer, and tactile buttons (`cad/finder_case_v92_compact.scad`).
2. **Smart Tag (`v5`)** — Pocket-sized keychain enclosure for Seeed Studio XIAO nRF52840 (BLE / BLE Sense) with 4x M2 self-tapping screw closure (`cad/smart_tag_xiao_nrf52840_v5.scad`).

All technical diagrams in `diagrams/` are editable `.drawio.png` files (standard PNG images with embedded Draw.io XML source).

---

## Repository Structure

```text
forgot-less/
├── README.md
├── assets/
│   └── indit_logo.jpeg
├── cad/
│   ├── finder_case_v92_compact.scad
│   └── smart_tag_xiao_nrf52840_v5.scad
└── diagrams/
    ├── finder_v92_base_shell.drawio.png
    ├── finder_v92_front_cover.drawio.png
    ├── smart_tag_v5_case_base.drawio.png
    └── smart_tag_v5_case_lid.drawio.png
```

---

## Part 1: Finder (`v92-compact`)

### 1. Overview and General Specifications

The Finder enclosure (`cad/finder_case_v92_compact.scad`) uses a compact two-shell architecture (rear base shell + front cover) plus a thermally isolated external pod for the environmental sensor, designed for FDM printing with PLA or PETG.

| Parameter | Value | Notes |
| :--- | :--- | :--- |
| **Main enclosure footprint** | `104 x 136 x 44.5 mm` | Excluding top AM2302 sensor pod |
| **Rear base shell height (`base_shell`)** | `36.0 mm` | Compatible with Raspberry Pi 5 + Active Cooler |
| **Front cover height (`front_cover`)** | `8.5 mm` | Flush closure with internal alignment lip |
| **AM2302 pod footprint (`+Y`)** | `56.0 x 19.6 x 16.0 mm` | `3.5 mm` thermal air gap from main body |
| **Wall thickness (`wall`)** | `2.4 mm` | Rigid walls (~6 perimeters with a `0.4 mm` nozzle) |
| **Perimeter corner radius (`corner_r`)** | `6.0 mm` | Ergonomic fillet on vertical corners |
| **Standard mechanical clearance (`tol`)** | `0.25 mm` | Calibrated for FDM printing in PLA / PETG |
| **Long-side clearance (`tol_long`)** | `0.35 mm` | Compensates for slight warping along `+/-X` sides |

### Technical Diagrams

![Finder v92 Base Shell](diagrams/finder_v92_base_shell.drawio.png)

![Finder v92 Front Cover](diagrams/finder_v92_front_cover.drawio.png)

---

### 2. Model Architecture and Components

#### 2.1 Rear Base Shell (`base_shell`)

The rear shell houses the main board, I/O cutouts, ventilation slots, and the external temperature/humidity sensor pod.

* **Raspberry Pi 5 Mounting:**
  * Mounted on 4 cylindrical standoffs matching the asymmetric `58 x 49 mm` hole pattern, `4.5 mm` tall (clearing the underside microSD reader and allowing under-PCB airflow), `5.5 mm` OD, `2.2 mm` pilot hole.
  * **Wall spacing (`rpi_standoff_wall_gap = 1.5`):** outer standoff edges sit `1.50 mm` from the inner `+X` and `-Y` walls, leaving `0.75 mm` clearance for the nominal PCB edge.
* **Side Ports (`+X`, `rpi_port_cutouts`):**
  * Dedicated cutouts for **USB-C Power** (`11.4 x 5.8 mm`) and **2x micro-HDMI** (`8.8 x 5.8 mm`).
  * Each port includes a sharp 90-degree external recess (`1.3 mm` deep, `7.2 mm` high, `12.8 mm` wide for USB-C and `10.8 mm` for micro-HDMI), leaving a `1.1 mm` inner wall so thick cable overmolds seat fully.
* **microSD + Power Button Slot (`-Y` and bottom `-Z`, `microsd_slot_cutout`):**
  * `29.10 mm` wide by `14.4 mm` high opening on the bottom wall with a continuous **45-degree external chamfer on all 3 sides** (left, right, and top up to `Z = 15.7 mm`, support-free).
  * Extends `4.5 mm` onto the bottom face (`-Z`) with a smooth tangent fillet (`r = 2.0 mm`, step-free) for finger access to the microSD card and Power button.
* **RJ45 Ethernet Port (`+Y`, `eth_port_cutout`) and Snap-Fit Plug (`ethernet_plug`):**
  * Square `15.4 x 15.4 mm` cutout (`r = 2.2 mm`), centered at `Z = 16.8 mm`.
  * Paired with a **tool-less snap-fit plug** featuring an outer flange (`18.4 x 18.4 x 1.8 mm`), hollow compliant stem (`15.15 x 15.15 mm`) with snap detents on `+/-X`, and a hidden fingernail pry notch (`6.0 x 1.40 mm`) on the back of the flange.
* **Ventilation and Ergonomics:**
  * 5 rear vents (`35.0 x 3.0 mm`) aligned with 5 vertical left-side vents (`-X`, `17.2 x 3.2 mm`) for passive/active cooling of the Raspberry Pi 5.
  * Vertical side grip grooves (`+/-X`, `0.45 mm` deep) and debossed `"INDIT"` logo + text on the rear face (`0.5 mm` deep at `Z = 0`, support-free).

#### 2.2 External Ventilated ASAIR AM2302 / DHT22 Pod

Integrated on the top edge (`+Y`) of the base shell and closed by the vented `am2302_pod_lid`.

* **Thermal Isolation:** separated from the main shell by a `3.5 mm` air gap via two rounded bridges (`6.5 mm` on `-X`, `13.0 mm` on `+X` with an internal `9.6 x 10.0 mm` cable pass-through) to minimize heat transfer from the Raspberry Pi 5.
* **Cross Ventilation:** 5 vertical slots on the outer top wall (`+Y`) aligned 1:1 with 5 transverse slots on the pod lid.
* **Dual M2.5x12 Fastening:**
  * **Sensor side (`-X`):** internal standoff (`5.2 mm` OD, `4.0 mm` height, `2.60 mm` blind pilot hole). The lid boss (`5.0 mm` OD, `8.2 mm` height) is flatted at `2.30 mm` from hole center toward the AM2302 body to avoid interference while clamping the sensor tab firmly. Two rounded anti-tilt supports cradle the sensor body.
  * **Opposite side (`+X`):** second standoff (`5.2 mm` OD, `5.8 mm` height) mating directly with the second lid boss (`5.2 mm` OD) for flat, flex-free closure.
  * **Deep Counterbores:** `5.4 mm` diameter, `3.4 mm` deep screw-head counterbores (reinforced with `7.0 mm` bosses) seating M2.5x12 screws flush with `3.4 mm` of thread engagement.

#### 2.3 Front Cover (`front_cover`) and Hardware Mounts

All sensors and UI components mount internally on the rear face of the front cover, which prints face-down (`Z = 0`) with **zero supports**.

* **HC-SR04 / HC-SR04P Ultrasonic Sensor (`hc_pos = [0, 51.5]`):**
  * `16.45 mm` transducer holes (`26 mm` pitch, `2.5 mm` front protrusion), PCB registration ribs, and 2 external M2.5 standoffs (`h = 10.9 mm`, `53 mm` pitch).
  * Retained mechanically without glue using **`hcsr04_clamp`**, whose `1.7 mm` contact pads press strictly on the outer PCB edges, leaving `2.2 mm` clearance over the 3 rear SMD ICs.
* **Raspberry Pi Camera Module 3 (`cam_pos = [-23.5, 24.5]`):**
  * 4 M2 standoffs (`21.0 x 12.5 mm` pattern, `5.0 mm` OD, `h = 7.1 mm` keeping the lens recessed and protected `0.5 mm` behind the front face).
  * `12.6 x 12.6 mm` optical window with a 45-degree anti-vignetting front chamfer (`15.4 mm`).
  * **Internal Shroud Tunnel:** `1.2 mm` thick wall (`15.0 x 15.0 mm` outer footprint, `0.50 mm` clearance from M2 standoffs, `5.1 mm` tall above the front wall for a `7.5 mm` total tunnel) blocking light leaks and internal visibility while leaving `2.0 mm` clearance above the PCB (`cam_shroud_gap = 2.0`) for the ribbon connector and SMD parts.
* **HC-SR501 PIR Sensor (`pir_pos = [23.5, 24.5]`):**
  * Positioned symmetrically opposite the camera; `23.25 mm` Fresnel dome cutout and 2 M2 standoffs (`28.0 mm` pitch, `h = 4.0 mm`, `4.6 mm` OD).
* **LED Indicators (`led_y = 4.5`):**
  * 3 holes for `5 mm` LEDs (`5.25 mm` diameter, `10 mm` pitch at `X = -10, 0, +10`) with 45-degree front chamfers.
* **16x2 I2C LCD Display (`lcd_pos = [-6.0, -20.0]`):**
  * Offset left to gain `+4.0 mm` of clearance on the right side for the I2C backpack header and Dupont wires.
  * `71.2 x 24.2 mm` viewing window with 45-degree bezel chamfer and 4 standoffs (`75 x 31 mm` pattern, `h = 6.0 mm`).
* **Buzzer and 2 Tactile Buttons (`btn_y = -50.5`):**
  * **12 mm Buzzer** centered at the bottom with a `12.45 mm` retaining pocket and 5-hole acoustic grille (`2.0 mm` holes).
  * **2x 6x6 mm Tactile Buttons** at `X = +/-24.0 mm` with debossed `"A"` and `"B"` labels. Actuated by 2 printable **`button_cap`** plungers with retention flanges and backed by 2 independent **`single_button_bracket`** clamps mounted on M2.5 standoffs. Each bracket features an exact `6.0 mm` central backing island flanked by widened `2.2 x 7.6 mm` lead slots.

---

### 3. Hybrid Closure and Alignment System

To avoid interfering with the Raspberry Pi 5 PCB and side ports on `+X`, the enclosure uses a hybrid closure:

1. **4 Front-Entry M3x12 (or M3x10) Screws:**
   * Placed in electronics-free zones: `[-45.6, +61.8]`, `[+45.6, +61.8]`, `[-45.6, 0.0]`, and `[-45.6, -61.8]`.
   * Pillars (`8.4 mm` OD) are gusseted orthogonally at 90 degrees to the side walls for maximum stiffness.
   * Blind pilot holes in the base (`3.05 mm` diameter, `8.0 mm` deep, closed rear); clearance holes in the cover (`3.60 mm`) with flush counterbores (`6.4 mm` diameter, `2.6 mm` deep).
2. **2 Passive Retaining Tongues with 90-Degree Bridged Pockets:**
   * Located on the right side of the base (`+X`) at `Y = 0.0 mm` and `Y = -57.4 mm`.
   * Cover tongues (`passive_cover_tongue`) are independent of the perimeter lip and anchored monolithically down to the inner front wall (`Z = 2.4 mm`). Each catch tooth has a flat 90-degree stop face engaging beneath the bridged pocket roof (`passive_retaining_ledge`, printable support-free via 45-degree lower ramps and upper lead-ins).
3. **Segmented Perimeter Alignment Lips (`cover_lips_all`):**
   * Split into segments with **45-degree ramped ends** (`ramped_lip_segment`) to eliminate stress concentrations and layer delamination at 90-degree notches.
   * `2.4 mm` thick, `1.6 mm` tall, with a `0.4 mm` 45-degree outer lead-in chamfer resting on a continuous 45-degree inner shoulder (`cover_shoulder`).

---

### 4. Design for FDM Manufacturing (DfAM)

* **Stepped Double-Bridge Counterbores (`stepped_cb_hole`):** applied to all counterbored holes on the front cover and pod lid. When printing lids face-down (`Z = 0`), two `0.2 mm` bridge steps (a straight slot followed by an orthogonal square) create clean linear bridges before the circular through-hole, eliminating internal supports completely.
* **FDM Hole Shrinkage Compensation:** CAD pilot-hole diameters compensate for typical vertical hole shrinkage (`~0.35 mm`):
  * `m3_pilot_d = 3.05 mm` -> `~2.70 mm` printed (clean bite for M3 screws).
  * `m25_pilot_d = 2.60 mm` -> `~2.25 mm` printed (clean bite for M2.5 screws in the pod).
* **OpenSCAD Performance and Modularity:**
  * Adaptive resolution `$fn = $preview ? 24 : 48` (fast F5 preview, high-resolution F6 render).
  * Heavy 3D `hull()` operations replaced with 2D extrusions (`rounded_box`, vent slots) and conical primitives (`side_grip_grooves`).
  * Optional suppression of logo, text, and grip grooves during F5 preview (`preview_details = false`), always enabled during F6 render/export.

---

### 5. Exportable Parts and Modular Validation Models

Set the `part` variable at the top of `cad/finder_case_v92_compact.scad` to export individual shells, hardware parts, or fast 1:1 test prints that share the exact geometry modules of the full case.

#### Main Parts and Hardware
| `part` Value | Description | Print Orientation / Notes |
| :--- | :--- | :--- |
| `"assembly"` | Full exploded preview with translucent RPi 5 reference outline | F5 preview only |
| `"base"` | Complete rear shell + AM2302 pod | Back face (`Z = 0`) on build plate; build-plate-only supports under pod |
| `"cover"` | Complete front cover | Front face (`Z = 0`) on build plate; **zero supports** |
| `"parts"` | All small hardware on one plate | 2x caps, 2x brackets, HC-SR04 clamp, pod lid, Ethernet plug |
| `"pod_lid"` | Vented AM2302 pod lid only | Outer face (`Z = 0`) on build plate; **zero supports** |
| `"buttons"` | 2x 8 mm button caps + 2x single button brackets | Flat on `Z = 0`; **zero supports** |
| `"hc_clamp"` | HC-SR04P rear retaining clamp only | Flat on `Z = 0`; **zero supports** |
| `"eth_plug"` | Snap-fit Ethernet port plug only | Outer face (`Z = 0`) on build plate; **zero supports** |

#### Fast 1:1 Tolerance Test Models
| `part` Value | What It Validates |
| :--- | :--- |
| `"usb_test"` | L-shaped corner (`+X` and `-Y`) with USB-C / micro-HDMI ports, microSD+Power slot, and 3 RPi 5 standoffs |
| `"pod_test"` / `"pod_test_assembly"` | Full AM2302 pod (flat at `Z = 0`, zero supports) + 2-screw M2.5 lid |
| `"tab_test"` / `"tab_test_assembly"` | Engagement between passive cover tongue and bridged base pocket |
| `"screw_test"` / `"screw_test_assembly"` | Base M3 pilot pillar + cover double-bridge counterbore (selectable via `screw_test_idx`) |
| `"eth_test"` / `"eth_test_assembly"` | RJ45 Ethernet cutout + tool-less snap-fit plug |
| `"lip_test"` / `"lip_test_assembly"` | Clearance and sliding fit of the 45-degree alignment lip (long or short side via `lip_test_zone`) |
| `"pir_test"` | Compact test plate (`38 x 34 mm`) for PIR Fresnel dome hole and M2 standoffs |
| `"cam_test"` | Compact test plate (`32 x 30 mm`) for Camera Module 3 window, shroud tunnel, and 4 M2 standoffs |

---

### 6. Fastener BOM and Slicing Notes

#### Required Fasteners
| Application | Qty | Recommended Screw | Notes |
| :--- | :---: | :--- | :--- |
| Enclosure closure (`cover` -> `base`) | 4 | **M3x12** (or M3x10) pan/socket head | Seated flush on front cover |
| AM2302 pod lid (`pod_lid` -> pod) | 2 | **M2.5x12** pan/socket head | `3.4 mm` deep counterbore, `3.4 mm` engagement |
| Raspberry Pi 5 mounting | 4 | **M2.5x6** (or M2x6) | `2.2 mm` pilot hole standoffs |
| HC-SR04P clamp (`hc_clamp`) | 2 | **M2.5x6** (or M2.5x8) | `2.5 mm` clearance holes on clamp |
| Button brackets (`single_button_bracket`) | 4 | **M2.5x6** (or M2.5x8) | 2 screws per button |
| 16x2 I2C LCD display | 4 | **M2.5x6** | `h = 6.0 mm` standoffs |
| Camera Module 3 | 4 | **M2x6** | `h = 7.1 mm` standoffs, `2.2 mm` pilot hole |
| HC-SR501 PIR sensor | 2 | **M2x6** | `h = 4.0 mm` standoffs, `2.2 mm` pilot hole |

#### Slicing and Tuning Tips
* **Recommended layer height:** `0.20 mm` (matches `bridge_step_h = 0.2` for the stepped counterbore bridges).
* **Base orientation and Ethernet plug fit:** print the base flat with `Z = 0` on the build plate. If printed vertically, XY shrinkage or bridge droop may slightly tighten the RJ45 opening; compensate the plug alone in OrcaSlicer with `-0.10` to `-0.15 mm` *X-Y contour compensation* (or scale X/Y to `98.5%`).
* **Quick tuning parameters:** exposed at the top of the script for fine calibration without altering overall geometry: `tol`, `tol_long`, `rpi_standoff_wall_gap`, `cam_shroud_gap`, `tongue_extra_h`, `m3_pilot_d`, and `m25_pilot_d`.

---

## Part 2: Smart Tag (`v5`)

`cad/smart_tag_xiao_nrf52840_v5.scad` is a compact, support-free FDM keychain enclosure for the **Seeed Studio XIAO nRF52840 (BLE / BLE Sense)** featuring:

* **Outer dimensions:** `26.1 x 30.6 x 9.6 mm` (default `extra_bottom_h = 1.2 mm`; increase to `5.5+ mm` with M2x10/12 screws for a LiPo battery).
* **Closure:** 4x bottom-entry M2 self-tapping screws (`M2x6` default, configurable for `6`, `8`, `10`, or `12 mm`) with automatic counterbore depth adjustment.
* **Features:** integrated keychain loop (`include_loop`), chamfered USB-C cutout for thick cables, internal PCB rails and retention pins, optional reset pinhole (`include_reset_hole`) and LED window (`include_led_window`), and customizable debossed or embossed vector logo.
* **Exportable modes (`part`):** `"both"` (print-ready side-by-side layout), `"base"`, `"lid"`, and `"assembled"`.

### Technical Diagrams

![Smart Tag v5 Case Base](diagrams/smart_tag_v5_case_base.drawio.png)

![Smart Tag v5 Case Lid](diagrams/smart_tag_v5_case_lid.drawio.png)
