# Forgot-Less — 3D Printable Prototype Enclosures (OpenSCAD)

> **Note:** This repository contains **hardware prototype** enclosures for the [INDIT](https://indit.enricochen.it/negozio) **Forgot-Less** ecosystem. The 3D OpenSCAD models were written by **Gemini**. The technical diagrams were started from a **Gemini** draft and then manually edited and refined.

Parametric 3D-printable prototype enclosures designed in OpenSCAD for support-free (or minimal build-plate-only support) FDM printing in PLA/PETG:

- **Finder** (`cad/finder_case.scad`): Raspberry Pi 5 handheld/sentinel prototype enclosure with an externally isolated AM2302 sensor pod.
- **Smart Tag** (`cad/smart_tag_xiao_nrf52840.scad`): Compact keychain prototype enclosure for the Seeed Studio XIAO nRF52840 (BLE / BLE Sense).

All files in `diagrams/` are editable `.drawio.png` images (standard PNGs with embedded Draw.io XML source).

---

## Repository Structure

```text
forgot-less/
├── README.md
├── assets/
│   └── indit_logo.jpeg
├── cad/
│   ├── finder_case.scad
│   └── smart_tag_xiao_nrf52840.scad
└── diagrams/
    ├── finder_base_shell.drawio.png
    ├── finder_front_cover.drawio.png
    ├── smart_tag_case_base.drawio.png
    └── smart_tag_case_lid.drawio.png
```

---

## 1. Finder (`cad/finder_case.scad`)

Compact two-shell prototype enclosure (`104 x 136 x 44.5 mm`, excluding the top AM2302 pod) with `2.4 mm` walls and FDM-calibrated tolerances (`tol = 0.25 mm`, `tol_long = 0.35 mm`).

- **Base Shell:** Raspberry Pi 5 + Active Cooler standoffs, recessed USB-C Power and dual micro-HDMI ports, 45-degree chamfered microSD/Power slot, RJ45 Ethernet cutout with tool-less snap-fit plug, passive ventilation slots, side grip grooves, and thermally isolated AM2302/DHT22 pod (`3.5 mm` air gap).
- **Front Cover (zero supports):** Internal mounts for HC-SR04/HC-SR04P ultrasonic sensor (with screw-down rear clamp), Raspberry Pi Camera Module 3 (with internal shroud tunnel), HC-SR501 PIR sensor, 3x `5 mm` LEDs, 16x2 I2C LCD, `12 mm` buzzer, and 2x `6x6 mm` tactile buttons with printable caps and brackets.
- **Closure & DfAM:** Hybrid 4x M3 front-entry screws + 2x passive bridged retaining tongues on `+X`, segmented 45-degree ramped alignment lips, and stepped double-bridge counterbores (`0.20 mm` layer height, no internal supports).
- **Exportable `part` modes:** `"assembly"`, `"base"`, `"cover"`, `"parts"`, `"pod_lid"`, `"buttons"`, `"hc_clamp"`, `"eth_plug"`, plus 1:1 tolerance test prints (`"usb_test"`, `"pod_test"`, `"tab_test"`, `"screw_test"`, `"eth_test"`, `"lip_test"`, `"pir_test"`, `"cam_test"`).
- **Fasteners:** 4x M3x12 (or M3x10) for case closure, 2x M2.5x12 for pod lid, 14x M2.5x6 for RPi 5 / LCD / clamps / brackets, 6x M2x6 for Camera Module 3 and PIR.

![Finder Base Shell](diagrams/finder_base_shell.drawio.png)

![Finder Front Cover](diagrams/finder_front_cover.drawio.png)

---

## 2. Smart Tag (`cad/smart_tag_xiao_nrf52840.scad`)

Pocket-sized, support-free keychain prototype enclosure (`26.1 x 30.6 x 9.6 mm` default) for the **Seeed Studio XIAO nRF52840 (BLE / BLE Sense)**.

- **Features:** 4x bottom-entry M2 self-tapping screw closure (`M2x6` default; configurable for `6`, `8`, `10`, or `12 mm`), integrated keychain loop, chamfered USB-C cutout, internal PCB rails and retention pins, optional reset pinhole and LED window, and debossed or embossed logo.
- **Battery Option:** Increase `extra_bottom_h` from `1.2 mm` to `5.5+ mm` (with M2x10/12 screws) to house a LiPo cell under the PCB.
- **Exportable `part` modes:** `"both"` (print-ready layout), `"base"`, `"lid"`, and `"assembled"`.

![Smart Tag Case Base](diagrams/smart_tag_case_base.drawio.png)

![Smart Tag Case Lid](diagrams/smart_tag_case_lid.drawio.png)

---

## Printing Notes

- **Layer height:** `0.20 mm` (aligned with the stepped counterbore bridges) with a `0.4 mm` nozzle in PLA or PETG.
- **Supports:** All covers, lids, and hardware print flat at `Z = 0` with **zero supports**; only the Finder base shell needs build-plate-only supports beneath the external AM2302 pod.
