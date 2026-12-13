// Magnetic laser bore sighter v2 - concept 3B (double eccentric + Cardan flexure), rechargeable 1S LiPo
// OpenSCAD 2021.01+. Render a part:  openscad -D 'part="body"' -o body.stl boresighter.scad
// v2: 72 detents; 3xAAA tray removed; Adafruit 1570 LiPo + 4410 USB-C charger + SS12D00 switch in a bottom keel.
/* [Part] */
part = "assembly"; // [assembly, exploded, section, section_adj, power_view, body, cap, carrier, ring_a, ring_b, door, dust_plug, coupon_detent, coupon_flexure, interference]
click_a = 0;
click_b = 0;
/* [Printing] */
clr = 0.3;          // general clearance
rad_clr = 0.15;     // radial running clearance of rings
fn = 96;
/* [Magnet] */
mag_d = 25;  mag_t = 5;  mag_rib = 0.25;
/* [Muzzle face] */
skin = 0.8;  muzzle_min_d = 12.7;  muzzle_max_d = 31.75;  cone_angle = 12;
/* [Laser  -- MEASURE] */
laser_d = 6.0;      // barrel OD
laser_len = 11;     // barrel length pressed into carrier
laser_fit = 0.1;
// ===================== POWER PARTS -- MEASURE AND PASTE YOUR VALUES HERE =====================
/* [Cell: Adafruit 1570 100 mAh LiPo w/ PCM -- MEASURE] */
cell_l = 31;        // length incl. PCM fold
cell_w = 11.5;
cell_t = 3.8;       // thickness
cell_swell = 0.5;   // clearance per side (swell room)
jst_len = 9;        // axial room in front of the board for the JST-PH plug + lead bend
/* [Charger: Adafruit 4410 Micro-Lipo USB-C -- MEASURE] */
brd_l = 24;         // along body axis (USB-C end faces rear)
brd_w = 19;
brd_h = 7.2;        // overall height incl. USB-C jack
brd_clr = 0.25;     // pocket clearance per side
usb_cv = 3.2;       // USB-C centreline height above board bottom face
brd_rear_l = 4;     // rear length of board that sits under the ring flange: only the USB-C jack may be tall here
brd_rear_clr = 0.6;
usb_w = 9.0;  usb_hh = 3.3;     // receptacle mouth (info / dummy)
plug_w = 12.4; plug_h = 7.0;    // USB-C cable overmold you will use (rear opening + plug clearance)
/* [Switch: SS12D00-style mini SPDT slide -- MEASURE] */
sw_l = 8.7; sw_w = 3.7; sw_h = 3.6;  // body: length (along z), width, height (actuator side outward)
act_w = 2.0; act_len = 4.0; sw_travel = 2.0;  // actuator width (along z), protrusion, travel
/* [Door / walls] */
door_t = 1.5;       // = keel floor wall
wall = 1.2;
bulk_t = 2;
/* [Adjustment] */
ecc_set = 0.8;       // ring eccentricity e (each ring), mm. Drives steer +/-atan(2e/L) and ring size. v2 default 0.8 (v1 1.61 = +/-3 deg)
L_set = 61.5;        // pivot-to-ball lever (kept from v1)
detents = 72;        // v2 (v1 = 48). Click = e*2pi/detents/L. Must keep 30 deg a multiple of the pitch (12/24/48/72/96...)
detent_preload = 0.3;
pad_preload = 0.2;
ring_a_seat = 8; ring_a_flange = 5; ring_b_seat = 7; ring_b_flange = 5;
/* [Flexure] */
neck_t = 0.5; neck_w = 3; neck_len = 1.5;
/* [Hidden] */
check_mode = false;
tilt_x = 0; tilt_y = 0;
$fn = fn;

include <params.scad>
include <cap.scad>
include <body.scad>
include <carrier.scad>
include <rings.scad>
include <door.scad>
include <coupons.scad>
include <views.scad>
include <assembly.scad>

dispatch();

