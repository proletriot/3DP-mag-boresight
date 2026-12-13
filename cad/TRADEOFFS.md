# Eccentricity vs detents (lever 61.5 mm)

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
