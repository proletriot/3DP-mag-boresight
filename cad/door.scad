// door.scad v2 - snap battery door (bottom of keel) and USB-C dust plug.
// door: print flat, outside face down; latch arms point up. No supports.
module door() {
  g = 0.15;
  translate([-cp_w/2+g, y_keel0, z_bay0+g]) cube([cp_w-2*g, door_t, z_bay1-z_bay0-2*g]);             // plate (cell floor)
  translate([-cp_w/2+1.5+g, y_floor-0.75+g, z_bay0-2.3+g]) cube([cp_w-3-2*g, 0.9-2*g, 2.3+eps]);     // front tongue
  // two latch arms at the rear: stop the board's front edge, snap bumps into notches above the tunnel mouth
  for (s=[-1,1]) translate([s*(cp_w/2-1.3)-0.75, 0, 0]) {
    translate([0, y_floor-eps, z_bay1-1.35]) cube([1.5, bp_h+1.3, 1.2]);
    hull() { translate([0, y_floor+bp_h+0.35, z_bay1-0.2]) cube([1.5, 0.9, eps]);
             translate([0, y_floor+bp_h+0.6, z_bay1+0.55]) cube([1.5, 0.4, eps]); }
  }
}
module dust_plug() {   // in body frame, seated in the rear opening. Print flange down.
  translate([0, y_usb, z_brd1+wall]) {
    translate([0,0,0]) linear_extrude(1.5) offset(r=1.5) offset(delta=-1.5) square([plug_w+3, plug_h+2.5], center=true);
    translate([plug_w/2+1.0, -2, 0]) cube([4, 4, 1.5]);                                // pull tab
    translate([0,0,-wall+0.1]) difference() {
      linear_extrude(wall-0.1+eps) offset(r=1) offset(delta=-1) square([plug_w - 2*0.1 - (check_mode?0.2:0), plug_h - 2*0.1 - (check_mode?0.2:0)], center=true);
      translate([0,0,-1]) linear_extrude(wall+3) square([plug_w-3, plug_h-3], center=true);   // hollow = springy rim
    }
    for (s=[-1,1]) translate([s*(plug_w/2-0.1-(check_mode?0.2:0)), 0, -wall+0.1]) cylinder(r=check_mode?0.01:0.2, h=wall-0.1, $fn=8);   // crush ribs
  }
}

