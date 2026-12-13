# Magnetic laser bore sighter, CAD v2

A 3D-printed PETG bore sighter for makers. Two nested eccentric rings (0.8 mm eccentricity, 72 detents) steer a press-fit laser on a Cardan flexure. A 25×5 mm N52 magnet holds it on the muzzle, and a 100 mAh LiPo with a USB-C charger sits in a keel under the axis. No screws or threads.

![Assembled v2 bore sighter, rear end up. Ring A is green, ring B is purple, and the USB-C dust plug is black.](cad/png/assembly.png)

The project page has the renders, key dimensions, the eccentricity tradeoff, the bill of materials, print and assembly steps, the spin-test calibration, the parameters to measure, and a direct download for every STL:

**https://proletriot.github.io/3DP-mag-boresight/**

GitHub Pages serves the main branch from the repository root.

## In this repository

- [OpenSCAD sources](cad/) — part sizes, `ecc_set`, and `detents` are at the top of [`cad/boresighter.scad`](cad/boresighter.scad). From `cad/`, `./render.sh all` exports the STLs and PNGs, and `./run_checks.sh` runs the fit checks.
- [STL files](cad/stl/) — body, cap, carrier, ring A, ring B, door, dust plug, and two test coupons
- [Renders](cad/png/) — assembly, exploded, section, adjustment close-up, and the power keel
- [Bill of materials](cad/BOM.md)
- [Print and assembly](cad/ASSEMBLY_AND_PRINT.md)
- [Eccentricity vs detents](cad/TRADEOFFS.md)
- [Sanity checks](cad/CHECKS.md)
- [Full CAD package (zip, 770 KB)](downloads/boresighter_cad_v2.zip)

Released under [CC0 1.0](LICENSE).
