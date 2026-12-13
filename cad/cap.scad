// cap.scad - crown-protecting muzzle cap with centering cone. Print: back face down (flat), cone up. No supports.
module cap() {
  difference() {
    rotate_extrude($fn=fn) polygon([[0,0],[body_r,0],[body_r,cap_t],[cone_r1,cap_t],[cone_r0,skin],[0,skin]]);
    // hook notches + lip seats
    for (a = hook_ang) rotate([0,0,a]) {
      translate([body_r-1.4-clr, -(6+2*clr)/2, -eps]) cube([3, 6+2*clr, cap_t+1]);
      translate([body_r-2.4-clr, -(6+2*clr)/2, cap_t-0.8]) cube([3, 6+2*clr, 2]);
    }
    // index mark (top)
    translate([0, body_r-1, cap_t-0.4]) cylinder(r=0.8, h=1, $fn=12);
  }
}
