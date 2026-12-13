# Assembly & print guide - magnetic laser bore sighter v2 (concept 3B, rechargeable 1S LiPo)

## Files (cad/)
- boresighter.scad - top level. **Top-level parameters:** ecc_set (ring eccentricity e) and detents drive steer and click together; all bought-part sizes are in the POWER PARTS block, ready for measured values.
- params.scad (derived), body.scad, door.scad (door + dust plug), cap.scad, carrier.scad, rings.scad, coupons.scad, views.scad, assembly.scad
- ./render.sh all -> every STL + PNG views; ./run_checks.sh -> interference/fit checks + mesh check + mass
- STLs are in body coordinates (z = beam axis). This repository contains CAD v2 only.

## v2 defaults
e = 0.8 mm, 72 detents, lever 61.5 mm -> steer ±1.49 deg (±26 mrad, ±23.4 in at 25 yd); ring B click 1.14 mrad = 1.02 in at 25 yd = 3.4 mm at 3 m.

## Design tradeoff (e vs detents)
| e (mm) | detents | steer (± deg) | steer (± in @ 25 yd) | ring B click (mrad) | click (in @ 25 yd) | click (mm @ 3 m) |
|---|---|---|---|---|---|---|
| 1.61 | 72 | 3.00 | 47.1 | 2.29 | 2.06 | 6.9 |
| 1.61 | 96 | 3.00 | 47.1 | 1.71 | 1.54 | 5.1 |
| 1.2 | 72 | 2.23 | 35.1 | 1.70 | 1.53 | 5.1 |
| 1.2 | 96 | 2.23 | 35.1 | 1.28 | 1.15 | 3.8 |
| **0.8** | **72** | **1.49** | **23.4** | **1.14** | **1.02** | **3.4** | **<- chosen v2 default** |
| 0.8 | 96 | 1.49 | 23.4 | 0.85 | 0.77 | 2.6 |

Formulas (params.scad, lever L = 61.5 mm): steer = ±atan(2e/L); ring B click = e·(2π/detents)/L rad (worst-case, tangential). 25 yd = 22.86 m.
Shrink with e (model): e 1.61 -> 1.2 -> 0.8 mm gives ring A OD 32.2 -> 30.6 -> 28.4 mm (flange 40.2 -> 38.6 -> 36.4), ring B OD 20.3 -> 19.5 -> 18.3 (flange 27.3 -> 26.5 -> 25.3), rear socket Ø39.4 -> ~37.4 -> 35.5, waist Ø18.6 -> 17.2 -> 15.9, keel ~1 mm shallower per 0.4 mm of e. The head stays Ø40.35 (set by the cap/cone for 31.75 mm muzzles) and the length stays 82.4 mm (set by the 61.5 mm lever).
96 detents at e = 0.8 would cut the ring B notch depth to ~0.16 mm (0.25 mm land rule) - not recommended without a coupon test.

## What changed from v1
- e 1.61 -> 0.8 mm and 48 -> 72 detents (direct-fit carrier, 61.5 mm lever unchanged). Rings shrink: ring A Ø28.4 (flange Ø36.4), ring B Ø18.3 (flange Ø25.3). Notch depth auto-limited to keep a 0.25 mm land: ring A 0.46 mm, ring B 0.26 mm (v1 0.6/0.45).
- 3xAAA tray and contacts removed. Free-form body: Ø40.35 magnet head, Ø35.5 ring socket, Ø15.9 waist around the carrier channel, and a 22.5 mm wide keel underneath with the LiPo (front, on the door), the lead stash, the JST plug zone and the USB-C charger (rear, port facing rearward below the ring flange).
- Switch on the right side of the keel (actuator through a slot). Carrier wire slot now points down into the power bay.
- Flexure, cap, cone, magnet: unchanged.

## Print settings (PETG)
0.4 mm nozzle, 0.2 mm layers (0.16 for rings), 3 perimeters (rings/carrier: 4), 30-40 % gyroid, 235-245 C, bed 75-85 C, 30-50 % fan, no supports, "detect thin walls" ON. Slow outer walls (25 mm/s) on rings: ring B has a 0.8 mm notch pitch at 72 detents.

| Part | Orientation | Notes |
|---|---|---|
| body | rear face down, axis vertical (76.6 mm tall) | Keel rear wall and USB opening on the bed; head flares at 45 deg. Bridges: bay roof ~12.5 mm, switch pocket 3.9 mm, wire hole. |
| cap | flat back down | 0.8 mm skin, 100 % top/bottom |
| carrier | base disc down | print coupon_flexure first |
| ring_a, ring_b | grip flange down | |
| door | outside face down, latch arms up | |
| dust_plug | flange down | |
All parts fit the QIDI Q2 and the Ender 3 Pro (220 x 220 mm). Largest: body 40.4 x 47.1 x 76.6 mm; coupon_detent 82.3 x 37.0 mm.

## Wiring (1S LiPo 3.7-4.2 V, no boost)
    LiPo 1570 --JST-PH--> 4410 JST socket (front edge of board)
    4410 BAT+ pad --red--> switch outer pin ; switch centre pin --red--> laser RED
    4410 GND pad --black--------------------------------------------> laser BLACK
Leave the 4410 500 mA jumper OPEN (100 mA). Laser leads leave the carrier's downward slot near the pivot and drop through the wire hole into the bay; leave a 15-20 mm slack loop so the wires never tug the carrier. Coil the cell's ~105 mm lead in the stash above the cell.

## Assembly
1. Bench-test the laser at 3.7-4.2 V. Print and test coupon_detent and coupon_flexure.
2. Laser: leads through the carrier rear bore and out the side slot; press in (lens out) until it bottoms.
3. Solder wires to the 4410 BAT+/GND pads. Slide the board rearward through the door opening into the tunnel, USB-C first, until the jack meets the rear opening.
4. Switch: push it into the side pocket from inside the bay, actuator out through the slot; wire it.
5. Carrier: drop it in from the front (key up), leads down the wire hole into the bay. Press in the magnet (clamps the carrier base). Snap on the cap.
6. Ring A (0 dot to the top pointer groove), then ring B (0 dot to ring A's triangle): push in until each clicks.
7. Cell: plug the JST-PH into the board, lay the cell flat on the door side, coil the lead above it. Door: tongue into the front slot, press the rear until both arms click (the arms also stop the board moving forward when USB is plugged). To remove the cell: pry the door at its rear edge, lift the cell out on its lead, unplug at the board.
8. Charge with the door closed: pull the dust plug, plug USB-C (red = charging, green = full), refit the plug.

## 180-degree spin-test calibration
1. Clear the firearm. Seat the sighter on a known-good muzzle or a straight steel rod in a V-block; stable seat. Aim at a wall **at least 3 m** away (farther = more sensitive).
2. Switch on, mark the dot. Rotate the sighter **180 deg** on the muzzle, mark again.
3. The true axis is midway between the marks. Click ring A and/or ring B to move the dot **half the gap** toward the midpoint.
4. Repeat until the leftover shift after a 180 deg turn is **under one click: ~3.4 mm at 3 m with the e = 0.8 default** (it was ~7 mm at 3 m for e = 1.61; in general 1 click = 3 x click_mrad mm at 3 m). Check the 90/270 deg pair too.
5. Note the A/B click numbers on the ticks. Re-check after a drop.

## Use
Clear the firearm, attach, adjust sights to the dot, remove, switch off, confirm with live fire.

## Coupons
- coupon_detent (72 notches, e = 0.8 ring A): click feel, retention, slop. Tune detent_preload, rad_clr, arm_t. Shallow ring B notches (0.26 mm) are the thing to judge.
- coupon_flexure: +/-5 deg x 200 cycles. Tune neck_t/neck_w/neck_len.
