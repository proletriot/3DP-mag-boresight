// params.scad v2 - DERIVED values (edit boresighter.scad, not this file)
// Body frame: z=0 at body front face (muzzle side), +z downrange. +y = top, keel/power below (-y).
eps = 0.01;
check_gap = check_mode ? -0.05 : 0;
pre_d   = check_mode ? -0.05 : detent_preload;
pre_pad = check_mode ? -0.05 : pad_preload;

// ---- axial stack (lever drives length, as in v1) ----
z_bulk0 = mag_t;  z_bulk1 = mag_t + bulk_t;
base_t = 1.2; base_d = 12; blk_h = 1.2;
z_n1 = z_bulk0 + base_t;
z_pivot = z_n1 + neck_len + blk_h/2;
z_car0  = z_n1 + 2*neck_len + blk_h;
ax_clr = 0.3;
z_ball = z_pivot + L_set;
// z_ball = zB0 + ring_b_seat/2 ; zB0 = zA1 - ring_b_seat ; zA1 = body_len + ring_a_flange ; body_len = z_sock0 + ring_a_seat + ax_clr
body_len = z_ball + ring_b_seat/2 - ring_a_flange;
z_sock0 = body_len - ring_a_seat - ax_clr;
zA0 = z_sock0 + ax_clr;  zA1 = body_len + ring_a_flange;
zB0 = zA1 - ring_b_seat; zB1 = zA1 + ring_b_flange;
z_tail = zB1 + 1.0;
L_lever = z_ball - z_pivot;
ecc = ecc_set;                                   // top-level e
steer_deg = atan(2*ecc/L_lever);                 // derived +/- steer

// ---- radial stack (rings unchanged from v1) ----
shank_r = laser_d/2 + 1.2;
tail_r  = shank_r + 0.3;
chan_r  = shank_r + (z_sock0 - z_pivot)*tan(steer_deg) + 0.8;
arm_t = 1.2; arm_relief = 1.0; arm_ang = 38;
// notch depth: v1 values, reduced when the notch pitch gets fine (keeps >= 0.25 mm land between V notches)
nd_a = min(0.6,  (2*PI*(shank_r+0.3+2.2+ecc+1.4+0.15+arm_t+arm_relief+ecc+1.4)/detents - 0.25)/2);
nd_b = min(0.45, (2*PI*(shank_r+0.3+2.2+ecc+1.4)/detents - 0.25)/2);
pk_b = tail_r + 0.6 + 0.8 + 0.8;
rb   = pk_b + ecc + 1.4 + nd_b;
bore_a = rb + rad_clr;
pk_a = bore_a + arm_t + arm_relief;
ra   = pk_a + ecc + 1.4 + nd_a;
sock_r = ra + rad_clr;
ra_fl = ra + 4;              // v2: flange no longer limited by body radius (same 40.2 as v1)
rb_fl = rb + 3.5;

// ---- cap / head ----
cone_r0 = muzzle_min_d/2 - 0.35;
cone_r1 = muzzle_max_d/2 + 0.8;
cone_depth = (cone_r1 - cone_r0)*tan(cone_angle);
cap_t = skin + cone_depth;
hook_ang = [0, 90, 180];
body_r = cone_r1 + 3.5;                                          // head radius (cap + hooks for 31.75 mm muzzles)
rear_r = sock_r + arm_t + arm_relief + 1.2;                       // ring socket radius (shrinks with e)
waist_r = chan_r + 1.6;                                           // slim tube around the carrier channel
z_head1 = 9;                                                      // full-radius head ends (hooks, magnet)
z_waist0 = z_head1 + (body_r - waist_r);                          // 45 deg transitions
z_rear0  = z_sock0 - 1;
z_waist1 = z_rear0 - (rear_r - waist_r);

// ---- power keel ----
cp_l = cell_l + 2*cell_swell;  cp_w = cell_w + 2*cell_swell;  cp_t = cell_t + 2*cell_swell;
y_floor = -(ra_fl + 0.5 + plug_h/2) - usb_cv;   // board bottom: USB plug clears ring A flange
y_keel0 = y_floor - door_t;                      // keel bottom
keel_z0 = 1;
z_bay0 = 6;                                      // front wall of bay 5 mm (door tongue slot)
z_cell1 = z_bay0 + cp_l;
z_bay1 = z_cell1 + jst_len;                      // board front edge
bp_l = brd_l + 2*brd_clr; bp_w = brd_w + 2*brd_clr; bp_h = brd_h + brd_clr + 0.1;
z_brd1 = z_bay1 + bp_l;                          // USB-C face (pocket rear face)
keel_z1 = z_brd1 + wall;
bay_top = -(chan_r + wall);                      // lead-stash cavity top (above the cell)
z_sw = 20;  y_sw = y_floor + cp_t + sw_w/2 + 2;  // switch centre
sw_x0 = cp_w/2 + 0.4;                           // switch inner face
keel_hw = max(bp_w/2 + wall, sw_x0 + sw_h + 0.2 + 0.8);
flange_clear_r = ra_fl + 0.7;                    // keel stays outside ring A flange sweep
y_usb = y_floor + usb_cv;
y_tun_rear = y_usb + usb_hh/2 + brd_rear_clr;    // lower tunnel roof under the ring flange

click_mrad = 1000*ecc*(2*PI/detents)/L_lever;
echo(str("BS2_PARAMS body_len=",body_len," keel_rear=",keel_z1," head_d=",2*body_r," rear_d=",2*rear_r," nd_a=",nd_a," nd_b=",nd_b," width=",max(2*body_r, 2*keel_hw),
  " height=",body_r - y_keel0," waist_d=",2*waist_r," L=",L_lever," e=",ecc," ringA_OD=",2*ra," ringA_fl=",2*ra_fl,
  " ringB_OD=",2*rb," ringB_fl=",2*rb_fl," cap_t=",cap_t," total_len=",z_tail+cap_t," overall_len_incl_keel=",max(z_tail,keel_z1)+cap_t,
  " click_B_mrad=",click_mrad," click_in_25yd=",click_mrad*22.86/25.4," click_mm_3m=",click_mrad*3,
  " steer_mrad=",1000*tan(steer_deg)," y_floor=",y_floor," y_usb=",y_usb," z_bay1=",z_bay1," keel_hw=",keel_hw));

