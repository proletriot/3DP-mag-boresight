// body.scad v2 - main body. Print: REAR face down, axis vertical. No supports.
module arc_sector(r0, r1, a0, a1, h) { rotate([0,0,a0]) rotate_extrude(angle=a1-a0, $fn=fn) translate([r0,0]) square([r1-r0, h]); }
module detent_arms(r_in, z0, h) {
  for (k=[0:2]) rotate([0,0,90+120*k]) {
    arc_sector(r_in+arm_t, r_in+arm_t+arm_relief, 0, arm_ang, h);
    rotate([0,0,arm_ang-2]) arc_sector(r_in-0.1, r_in+arm_t+arm_relief, 0, 2.5, h);
  }
}
module detent_nubs(r_in, z0, nub_len, nub_depth) {
  for (k=[0:2]) rotate([0,0,round((120+120*k)/(360/detents))*(360/detents)]) translate([r_in,0,z0])
    hull() {
      translate([0.1,0,0]) cube([0.2, 1.6*nub_depth, eps], center=true);
      translate([0,0,nub_depth]) linear_extrude(nub_len-nub_depth) polygon([[0.2,-nub_depth*0.8],[0.2,nub_depth*0.8],[-nub_depth,0]]);
    }
}
module slab(r, z) translate([0,0,z]) cylinder(r=r, h=eps);
module keel_shape() {   // chamfered box below the axis
  ch = 2.5;
  hull() for (zz=[keel_z0, keel_z1-eps]) translate([0,0,zz]) linear_extrude(eps)
    polygon([[-keel_hw, 0],[keel_hw, 0],[keel_hw, y_keel0+ch],[keel_hw-ch, y_keel0],[-keel_hw+ch, y_keel0],[-keel_hw, y_keel0+ch]]);
}
module body_outer() {
  cylinder(r=body_r, h=z_head1);
  hull() { slab(body_r, z_head1-eps); slab(waist_r, z_waist0); }
  cylinder(r=waist_r, h=body_len);
  hull() { slab(waist_r, z_waist1); translate([0,0,z_rear0]) cylinder(r=rear_r, h=body_len-z_rear0); }
  keel_shape();
}
module body() {
  difference() {
    union() {
      body_outer();
      for (a=hook_ang) rotate([0,0,a]) translate([body_r-1.4, -3, -cap_t-0.8]) {
        cube([1.4, 6, cap_t+0.8+1]);
        translate([-1.0-clr,0,0]) hull(){ cube([1.4,6,0.8]); translate([1.0+clr,0,0.8+1.0]) cube([0.4,6,eps]); }
      }
    }
    for (a=hook_ang) rotate([0,0,a]) {
      translate([body_r-2.4, -3, -eps]) cube([1.0, 6, 8]);
      for (s=[-1,1]) translate([body_r-2.4, s*3.3-0.3, -eps]) cube([3, 0.6, 8]);
    }
    // magnet pocket with crush ribs
    translate([0,0,-eps]) difference() {
      cylinder(r=mag_d/2+0.15, h=mag_t+eps);
      for (k=[0:7]) rotate([0,0,k*45]) translate([mag_d/2+0.15-mag_rib-0.15,-0.5,0]) cube([1,1,mag_t]);
    }
    // carrier base counterbore (key flat +y), through hole, channel
    translate([0,0,z_bulk0-eps]) intersection(){ cylinder(r=base_d/2+clr/2, h=base_t+eps); translate([-10,-10,0]) cube([20, 10+base_d/2-1+clr/2, 5]); }
    translate([0,0,z_bulk0]) cylinder(r=tail_r+0.25, h=10);
    translate([0,0,z_bulk1]) cylinder(r1=tail_r+0.25, r2=chan_r, h=chan_r-tail_r-0.25+eps);
    translate([0,0,z_bulk1+chan_r-tail_r-0.25]) cylinder(r=chan_r, h=body_len);
    // ---- power bay: cell on the door, lead stash above it, JST plug zone behind ----
    translate([-cp_w/2, y_floor, z_bay0]) cube([cp_w, bay_top - y_floor, z_bay1 - z_bay0]);
    // door opening through the floor + front tongue slot + rear latch notches
    translate([-cp_w/2, y_keel0-1, z_bay0]) cube([cp_w, 1+door_t+eps, z_bay1 - z_bay0]);
    translate([-cp_w/2+1.5, y_floor-0.75, z_bay0-2.3]) cube([cp_w-3, 0.9, 2.3+eps]);
    for (s=[-1,1]) translate([s*(cp_w/2-1.3)-0.9, y_floor+bp_h+0.3, z_bay1-eps]) cube([1.8, 1.0, 0.8]);
    // board tunnel (closed floor), rear wall with USB-C overmold opening
    translate([-bp_w/2, y_floor, z_bay1-eps]) cube([bp_w, bp_h, min(bp_l, body_len - z_bay1)+eps]);
    translate([-bp_w/2, y_floor, z_bay1-eps]) cube([bp_w, y_tun_rear - y_floor, bp_l+eps]);
    // ring A flange sweep (keel extends under it)
    translate([0,0,body_len-eps]) cylinder(r=flange_clear_r, h=keel_z1);
    translate([-bp_w/2, y_floor, z_bay1-eps]) cube([bp_w, bp_h+0.3+1.0, 1.4]);   // mouth relief for latch arms
    translate([0, y_usb, z_brd1-eps]) linear_extrude(wall+1) offset(r=1) offset(delta=-1) square([plug_w, plug_h], center=true);
    // switch pocket in +x keel wall (open to the bay for wiring), actuator slot to the outside
    translate([cp_w/2-0.5, y_sw - sw_w/2 - 0.1, z_sw - sw_l/2 - 0.1]) cube([sw_x0 + sw_h + 0.2 - (cp_w/2-0.5), sw_w+0.2, sw_l+0.2]);
    translate([keel_hw-1.0, y_sw - (act_w+1.0)/2, z_sw - (sw_travel+act_w+0.5)/2]) cube([2, act_w+0.4+0.6, sw_travel+act_w+0.5]);
    // wire hole: bay -> carrier channel near the pivot (laser leads)
    translate([-1.6, bay_top-eps-0.5, z_car0+2.5]) cube([3.2, chan_r, 5]);
    // ring A socket + detent arm reliefs
    translate([0,0,z_sock0]) cylinder(r=sock_r, h=body_len);
    translate([0,0,z_sock0]) detent_arms(sock_r, 0, body_len-z_sock0+eps);
    // index pointer groove (top/rear)
    translate([0, rear_r, body_len-6]) rotate([0,0,45]) cube([1.2,1.2,7]);
    // charge LED window above the board (optional peek; 2 mm)
    translate([bp_w/2-4, y_floor+1, z_bay1+6]) rotate([0,90,0]) cylinder(r=1, h=10, $fn=16);
  }
  translate([0,0,body_len]) mirror([0,0,1]) detent_nubs(sock_r, 0, ring_a_seat-1.5, nd_a+pre_d+rad_clr);
}

