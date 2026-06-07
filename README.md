# USB Switcher openConnect Plate (capture tray)

A base that mounts a USB switcher to an **openGrid** board via **openConnect** (slots
underneath). Full-height end walls capture the switcher; a small inward **lid** at each end
holds it down; the end walls wrap **3 mm into the back** as a back-stop. The **front and most
of the top stay open** for cables and loading.

![tray](images/tray.png)

## Deliverable
- `stl/usb_switcher_plate.stl` — 115.2 × 61.0 × 24.4 mm, watertight (Genus 0)
- `usb_switcher_plate.scad` — parametric source (re-size for any device)

You also need **4 openConnect snaps** (one per corner slot).

## Device
USB switcher: **108.58 (L) × 54.37 (W) × 16.56 mm tall** (17.56 with feet).

## Design
- **Flat openConnect plate** with **4 corner slots** underneath (4 snaps). 1.5 mm rounded corners.
- **Full-height end walls** (clear the 17.56 mm device + 0.5 mm).
- **Top lids**, 3 mm reach over the device. Underside is a **45° wedge that rises inward**, so
  it prints **support-free** and **doesn't eat the clearance** (low point sits at device-top +
  0.5 mm).
- **Back corner returns** — the end walls wrap 3 mm into the back to stop the switcher sliding
  out; back middle and both long faces stay open for ports.
- **Cohesive corners** — each end (wall + back return) is one rounded L-shaped piece, and its
  outer corners use the **same rounding as the base plate** (`corner_round = plate_corner_rounding`),
  so the chamfer is continuous from the base up through the walls (no seam).
- **3 mm walls** (up from 2 mm) to give room for the corner rounding; the device fit is unchanged.
- **Loads from the front:** slide the switcher in under the lids until its back meets the returns.

## Print
- **Material:** PETG (PLA fine). **Supports:** none needed (lids are self-supporting wedges).
- **Infill:** 15–20%. Orientation: **slots down** on the bed.

## Parameters (source: `usb_switcher_plate.scad`)
| Parameter | Value |
|---|---|
| `device_length` / `device_width` / `device_height` | 108.58 / 54.37 / 17.56 |
| `fit_clearance` | 0.3 (per side; power strip used 0.2) |
| `plate_wall` | 3 |
| `plate_corner_rounding` | 1.0 (walls match this) |
| `top_gap` | 0.5 |
| `lid_overhang` / `lid_thickness` | 3 / 3 (45° wedge) |
| `back_return` | 3 |
| `slot_position` | "Corners" (4 slots) |

## Build from source

This repo references mitufy's generator library as a **git submodule**, so clone with:

```sh
git clone --recurse-submodules <repo-url>
# or, if already cloned:
git submodule update --init
```

**Prerequisites:** OpenSCAD with the **Manifold** backend (snapshot build recommended), and
**BOSL2** installed in your OpenSCAD libraries (https://github.com/BelfrySCAD/BOSL2).

**Regenerate** (from the repo root):
```sh
openscad usb_switcher_plate.scad --backend=manifold -o stl/usb_switcher_plate.stl
```

## Credits & license
Derived from **mitufy's** openConnect plate generators; for the **openGrid** ecosystem by
**David D**; depends on **BOSL2**. Full attribution in [CREDITS.md](CREDITS.md). Released under
**CC BY-SA 4.0** — see [LICENSE](LICENSE).
