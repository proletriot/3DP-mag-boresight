# Bore sighter BOM (v2, parametric OpenSCAD model in cad/)

Prices are NOT listed: none were verified. Fill in from your supplier.

## Purchased parts (per unit)
| # | Part | Spec | Qty | Link / search |
|---|---|---|---|---|
| 1 | Magnet | N52 NdFeB disc **25 x 5 mm**, axially magnetized, Ni-coated (mag_d / mag_t) | 1 | "N52 25x5mm disc magnet" |
| 2 | Laser module | WOWOONE 6 mm, 650 nm, **5 mW or lower**, brass barrel 6.0 mm OD, ~11 mm long (laser_d / laser_len). **Bench-test at 3.7-4.2 V first** (it is sold as "5V"). If dim or unstable, replace with a 6 mm 650 nm module rated **3-5 V input, 5 mW or lower**. | 1 | "WOWOONE 650nm 5mW 6mm" / "6mm 650nm laser module 3-5V 5mW" |
| 3 | LiPo cell | **Adafruit 1570**: 3.7 V 100 mAh LiPo with protection circuit (PCM), 31 x 11.5 x 3.8 mm, 2-pin JST-PH lead (~105 mm), 3 g | 1 | https://www.adafruit.com/product/1570 |
| 4 | Charger | **Adafruit 4410** Micro-Lipo charger, USB-C, 24 x 19 x 7.2 mm. Leave the 500 mA jumper OPEN (100 mA default = 1C for the 100 mAh cell). | 1 | https://www.adafruit.com/product/4410 |
| 5 | Slide switch | Mini SPDT slide, SS12D00G4-style (body ~8.6 x 3.6 x 3.5 mm, ~4 mm actuator, 3 pins 2.54 mm). Latching (not momentary). | 1 | "SS12D00G4 slide switch" |
| 6 | Hookup wire | 28-30 AWG stranded silicone, red + black, ~20 cm total | - | "30AWG silicone wire" |
| 7 | (optional) | 1.5 mm heat-shrink; Kapton tape over the board underside pads; dry PTFE/graphite lube for the ring bores | - | - |

Removed vs v1: 3x AAA cells and the 3+3 AAA spring/flat contacts.

## Printed parts (PETG)
cap, body, carrier, ring_a, ring_b, door, dust_plug (STLs in cad/stl/). Coupons: coupon_detent (72 notches), coupon_flexure.

Default adjustment: e = 0.8 mm, 72 detents -> steer ±1.49 deg, click 1.14 mrad (1.02 in at 25 yd). See TRADEOFFS.md.

