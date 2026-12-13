# v2 sanity checks (default e = 0.8 mm, 72 detents). OpenSCAD 2021.01 CGAL; mesh checks with trimesh + manifold3d. Re-run: ./run_checks.sh

## Export / manifold
All parts export with exit 0: body, cap, carrier, ring_a, ring_b, door, dust_plug, coupon_detent, coupon_flexure. All are watertight and winding-consistent (trimesh) and pass manifold3d. OpenSCAD prints a 2-manifold warning on coupon_detent only (as in v1); its exported mesh is watertight.
Fixed during checks: tangent edge between the USB opening and the ring-flange relief (body was not watertight) -> relief radius ra_fl + 0.7.

## Interference (check_mode=true turns preloads into 0.05 mm gaps)
| Pair | Pose (clicks A/B) | Result |
|---|---|---|
| body vs carrier | 0/0 | 0.000 mm3 (base disc face contact) |
| body vs carrier, max tilt | 0/36 (2e) | 1.9 mm3, only at the clamped base disc (rigid-rotation artifact, as v1) |
| body vs ring A | 0/0, 17/0 | 0.001 mm3 face contact (fixed: keel used to cut into the ring A flange sweep) |
| ring A vs ring B | 0/0, 11/19 | 0.002 mm3 face contact |
| ring B vs carrier | 0/0, 11/19 | empty |
| ring A vs carrier | 0/0, 0/36 | empty |
| body vs cap | - | 0.000 face contact |
| body vs door / door vs dummies / cell vs board | - | empty |
| body vs dust plug | - | empty (fixed: spigot poked 0.6 mm into the board pocket floor) |
| body vs cell, board, switch, magnet dummies | - | 9.7 mm3, all z 0-5 = magnet crush ribs (intended press fit). Cell, board and switch clear (fixed: switch 0.05 mm proud of pocket) |
| carrier vs dummies | 0/0 | 0.000 |
| USB-C overmold envelope (12.4 x 7 x 25 mm) vs ring A | A = 0 and 36 | empty: 0.5 mm clearance to the flange |

## Fit / clearances
- Cell pocket 32 x 12.5 x 4.8 mm (0.5 mm/side swell) + 9 mm JST plug zone + lead stash above the cell.
- Board tunnel 24.5 x 19.5 x 7.55 mm (0.25/side); last 4 mm under the ring flange only 4.85 mm tall (USB-C jack).
- Switch pocket 8.9 x 3.9 x 4.2 mm, actuator slot 3.0 x 4.5 mm.
- Detent nubs snap to the 5 deg pitch. Notch depth limited to keep 0.25 mm land: ring A 0.46, ring B 0.26 mm.

## Bed fit
Largest: body 40.4 x 47.1 x 76.6 mm; coupon_detent 82.3 x 37.0 x 13 mm. Fits QIDI Q2 and Ender 3 Pro.

## Mass (estimate)
PETG solid volume 53.3 cm3 (v1 83.6) -> ~41 g at ~60 % effective fill; + magnet 18.4 g, cell 3 g, board ~2 g, laser/switch/wire ~3 g => ~67 g. CG ~30 mm behind the muzzle face, a few mm below the axis.

## e / detent tradeoff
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

## Not modelled
Wire bulk, solder joints, board underside parts, exact 4410 JST/LED positions, magnet hold force.
