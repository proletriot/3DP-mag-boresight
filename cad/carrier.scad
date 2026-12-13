// carrier.scad - laser carrier + Cardan flexure + clamp disc, one part. Body-frame z.
// Print: base disc down, axis vertical (round tail + round laser bore). No supports.
module carrier() {
  difference() {
    union() {
      translate([0,0,z_bulk0]) intersection(){ cylinder(r=base_d/2, h=base_t);
        translate([-10,-10,0]) cube([20, 10+base_d/2-1, 5]); }
      translate([0,0,z_n1+neck_len/2]) cube([neck_w, neck_t, neck_len+2*eps], center=true);      // neck 1: tilts about X
      translate([0,0,z_n1+neck_len+blk_h/2]) cube([neck_w, neck_w, blk_h], center=true);         // Cardan block
      translate([0,0,z_n1+1.5*neck_len+blk_h]) cube([neck_t, neck_w, neck_len+2*eps], center=true); // neck 2: tilts about Y
      translate([0,0,z_car0]) cylinder(r1=neck_w*0.6, r2=shank_r, h=shank_r-neck_w*0.6);         // 45deg-ish flare
      translate([0,0,z_car0+shank_r-neck_w*0.6-eps]) cylinder(r=shank_r, h=z_tail-(z_car0+shank_r-neck_w*0.6));
      translate([0,0,z_ball]) intersection(){ sphere(r=tail_r); cylinder(r=tail_r+1, h=3.2, center=true); }   // crowned contact band
    }
    // wire bore + side exit slot (-y, down to the power bay; v2) near the pivot
    translate([0,0,z_car0+2.6]) cylinder(r=1.5, h=z_tail, $fn=24);
    translate([-1.5, 0, z_car0+3]) rotate([0,0,180]) translate([-3,0,0]) cube([3, shank_r+1, 4]);
    // laser press bore with 3 crush ribs
    translate([0,0,z_tail-laser_len]) difference() {
      cylinder(r=laser_d/2+laser_fit/2, h=laser_len+1, $fn=48);
      for (k=[0:2]) rotate([0,0,k*120]) translate([laser_d/2+laser_fit/2-0.2,-0.4,0]) cube([1,0.8,laser_len+1]);
    }
  }
}
