// coupons.scad - quick test prints
// coupon_detent: rear 11 mm of the body socket (with 3 detent arms) + a full ring A. Print socket mouth down, ring flange down.
module coupon_detent() {
  intersection() { translate([0,0,-z_sock0+1]) body(); translate([0,0,0]) cylinder(r=body_r+1, h=body_len-z_sock0+1); }
  translate([2*body_r+6,0,0]) translate([0,0,ring_a_seat+ring_a_flange]) mirror([0,0,1]) ring_a();
}
// coupon_flexure: carrier base + Cardan necks + 15 mm stub, plus a ring holding the base. Print base down.
module coupon_flexure() {
  translate([0,0,-z_bulk0]) intersection(){ carrier(); cylinder(r=10, h=z_car0+15); }
  difference(){ translate([0,0,0]) cylinder(r=10, h=base_t); translate([0,0,-1]) intersection(){ cylinder(r=base_d/2+clr/2, h=5);
    translate([-10,-10,0]) cube([20,10+base_d/2-1+clr/2,5]); } }
}
