// views.scad v2 - assembly, exploded, power view, interference / fit checks
function tail_off(ca, cb) = let(a=ca*360/detents, b=(ca+cb)*360/detents)
   [ecc*cos(a) + ecc*cos(b+180), ecc*sin(a) + ecc*sin(b+180)];
module placed_carrier(ca, cb) {
  t = tail_off(ca, cb);
  ty = (tilt_x!=0||tilt_y!=0) ? tilt_y : atan(t[0]/L_lever);
  tx = (tilt_x!=0||tilt_y!=0) ? tilt_x : -atan(t[1]/L_lever);
  translate([0,0,z_pivot]) rotate([tx,0,0]) rotate([0,ty,0]) translate([0,0,-z_pivot]) children();
}
module placed_ring_a(ca, ex=0) translate([0,0,zA0+ex]) rotate([0,0,ca*360/detents]) children();
module placed_ring_b(ca, cb, ex=0) { a=ca*360/detents; translate([ecc*cos(a), ecc*sin(a), zB0+ex]) rotate([0,0,(ca+cb)*360/detents]) children(); }
// nominal-size dummies of the bought parts (no clearance)
module d_cell(ex=0)  color("orange") translate([-cell_w/2, y_floor+cell_swell-ex, z_bay0+cell_swell]) cube([cell_w, cell_t, cell_l]);
module d_board(ex=0) translate([0, -ex, 0]) {
  color("darkgreen") translate([-brd_w/2, y_floor+brd_clr, z_bay1+brd_clr]) cube([brd_w, 1.6, brd_l]);
  color("silver") translate([-usb_w/2, y_usb-usb_hh/2, z_brd1-7.5]) cube([usb_w, usb_hh, 7.5]);
  color("ivory") translate([-3, y_floor+brd_clr+1.6, z_bay1+brd_clr]) cube([6, 4.5, 5.5]);            // JST-PH header
}
module d_switch(ex=0) color("dimgray") translate([sw_x0+0.1+ex, y_sw, z_sw]) {
  translate([0,-sw_w/2,-sw_l/2]) cube([sw_h, sw_w, sw_l]);
  translate([sw_h, -act_w/2, -act_w/2]) cube([act_len, act_w, act_w]);
}
module dummies(ex) {
  color("silver") translate([0,0,-ex*12]) cylinder(r=mag_d/2, h=mag_t);
  d_cell(ex*30); d_board(ex*50); d_switch(ex*25);
}
module assembly(ex) {
  color("steelblue", 0.9) body();
  color("lightsteelblue") translate([0,0,-ex*25]) mirror([0,0,1]) cap();
  dummies(ex);
  color("tomato") placed_carrier(click_a, click_b) { carrier();
     color("goldenrod") translate([0,0,z_tail-laser_len+ex*30]) cylinder(r=laser_d/2, h=laser_len); }
  color("limegreen") placed_ring_a(click_a, ex*25) ring_a();
  color("mediumpurple") placed_ring_b(click_a, click_b, ex*45) ring_b();
  color("khaki") translate([0,-ex*18,0]) door();
  color("black") translate([0,0,ex*25]) dust_plug();
}
module power_view() {
  color("steelblue", 0.5) body(); dummies(0);
  color("khaki") translate([0,-14,0]) door();
  color("black") translate([0,0,10]) dust_plug();
}
// interference: -D check_mode=true -D ipair=N ; each should render EMPTY (or face contact only)
ipair = 0;
module interference() {
  if (ipair==0) intersection(){ body(); placed_carrier(click_a, click_b) carrier(); }
  if (ipair==1) intersection(){ body(); placed_ring_a(click_a) ring_a(); }
  if (ipair==2) intersection(){ placed_ring_a(click_a) ring_a(); placed_ring_b(click_a, click_b) ring_b(); }
  if (ipair==3) intersection(){ placed_ring_b(click_a, click_b) ring_b(); placed_carrier(click_a, click_b) carrier(); }
  if (ipair==4) intersection(){ body(); door(); }
  if (ipair==5) intersection(){ body(); mirror([0,0,1]) cap(); }
  if (ipair==6) intersection(){ placed_ring_a(click_a) ring_a(); placed_carrier(click_a, click_b) carrier(); }
  if (ipair==7) intersection(){ body(); dummies(0); }
  if (ipair==8) intersection(){ door(); dummies(0); }
  if (ipair==9) intersection(){ body(); dust_plug(); }
  if (ipair==10) intersection(){ d_cell(); d_board(); }
  if (ipair==11) intersection(){ placed_carrier(click_a, click_b) carrier(); dummies(0); }
  // USB plug clearance: overmold envelope 25 mm long behind the port vs ring A flange
  if (ipair==12) intersection(){ placed_ring_a(click_a) ring_a(); translate([0,y_usb,z_brd1]) linear_extrude(25) square([plug_w, plug_h], center=true); }
}

