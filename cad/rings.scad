// rings.scad - nested eccentric rings A (outer) and B (inner). Local z: 0 = front, flange at rear.
// Print both flange-DOWN (rear face on bed). No supports; only 0.45-0.6 mm notch-top ledges.
module notches(R, nd, z0, h) { for (i=[0:detents-1]) rotate([0,0,i*360/detents]) translate([R,0,z0]) rotate([0,0,45]) translate([-nd/sqrt(2),-nd/sqrt(2),0]) cube([nd*sqrt(2), nd*sqrt(2), h]); }
module grip(R, n, h) { for (i=[0:n-1]) rotate([0,0,i*360/n]) translate([R,0,0]) cylinder(r=0.9, h=h, $fn=12); }
module ticks(R0, R1, Rlong, z) {  // engraved on rear face (z = rear plane)
  for (i=[0:detents-1]) rotate([0,0,90+i*360/detents]) translate([(i%6==0)?Rlong:R0, -0.3, z-0.4]) cube([R1-((i%6==0)?Rlong:R0), 0.6, 1]);
  rotate([0,0,90]) translate([R1-1.2,0,z-0.6]) cylinder(r=0.9,h=1,$fn=16);   // "0" dot
}
module ring_a() {
  H = ring_a_seat + ring_a_flange;
  difference() {
    union() {
      cylinder(r=ra-0.6, h=0.6); translate([0,0,0.6]) cylinder(r1=ra-0.6, r2=ra, h=0.6);
      translate([0,0,1.2]) cylinder(r=ra, h=ring_a_seat-1.2);
      translate([0,0,ring_a_seat]) cylinder(r=ra_fl-0.9, h=ring_a_flange);
      translate([0,0,ring_a_seat]) grip(ra_fl-0.9, 36, ring_a_flange);
    }
    notches(ra, nd_a, 1.2, ring_a_seat-1.2+eps);
    // ring B pocket (eccentric) + arm reliefs
    translate([ecc,0,H-ring_b_seat-0.2]) { cylinder(r=bore_a, h=ring_b_seat+1); detent_arms(bore_a, 0, ring_b_seat+1); }
    // carrier through-hole
    translate([ecc,0,-eps]) cylinder(r=shank_r+ecc+0.9, h=H);
    ticks(ra_fl-3.5, ra_fl-1.4, ra_fl-5, H);
    // pointer for ring B (on A rear face)
    translate([ecc, rb_fl+0.4, H-0.4]) cylinder(r=0.9, h=1, $fn=3);
  }
  translate([ecc,0,H]) mirror([0,0,1]) detent_nubs(bore_a, 0, ring_b_seat-1.4, nd_b+pre_d+rad_clr);
}
module ring_b() {
  H = ring_b_seat + ring_b_flange;
  difference() {
    union() {
      cylinder(r=rb-0.5, h=0.5); translate([0,0,0.5]) cylinder(r1=rb-0.5, r2=rb, h=0.5);
      translate([0,0,1.0]) cylinder(r=rb, h=ring_b_seat-1.0);
      translate([0,0,ring_b_seat]) cylinder(r=rb_fl-0.9, h=ring_b_flange);
      translate([0,0,ring_b_seat]) grip(rb_fl-0.9, 24, ring_b_flange);
    }
    notches(rb, nd_b, 1.0, ring_b_seat-1.0+eps);
    translate([-ecc,0,-eps]) cylinder(r=pk_b, h=H+1);
    ticks(rb_fl-3.0, rb_fl-1.3, rb_fl-4.2, H);
  }
  // kinematic tail seat: 2 rigid lands (30, 150 deg) + 1 compliant pad (270 deg) around the eccentric bore
  translate([-ecc,0,0]) {
    for (a=[30,150]) rotate([0,0,a]) translate([tail_r - check_gap, -0.8, 0]) cube([pk_b-tail_r+check_gap+0.3, 1.6, H]);
    rotate([0,0,200]) arc_sector(tail_r+0.6, tail_r+1.4, 0, 80, H);       // pad beam, root at 200
    rotate([0,0,195]) arc_sector(tail_r+0.6, pk_b+0.3, 0, 7, H);         // root block
    // nub at 270, centred on the tail band (z = ring_b_seat/2 from front), 45deg chamfers both sides
    rotate([0,0,270]) translate([0,0,ring_b_seat/2]) hull() {
      translate([tail_r+0.6,-1,-2.2]) cube([0.4,2,4.4]);
      translate([tail_r-pre_pad,-0.6,-1.0]) cube([0.6,1.2,2.0]);
    }
  }
}
