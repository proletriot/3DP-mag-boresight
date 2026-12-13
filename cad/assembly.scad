// assembly.scad v2 - dispatcher
module dispatch() {
  if (part=="cap") cap();
  else if (part=="body") body();
  else if (part=="carrier") carrier();
  else if (part=="ring_a") ring_a();
  else if (part=="ring_b") ring_b();
  else if (part=="door") door();
  else if (part=="dust_plug") dust_plug();
  else if (part=="coupon_detent") coupon_detent();
  else if (part=="coupon_flexure") coupon_flexure();
  else if (part=="assembly") assembly(0);
  else if (part=="exploded") assembly(1);
  else if (part=="section") difference(){ assembly(0); translate([-100,-200,-50]) cube([100,400,300]); }
  else if (part=="section_adj") intersection(){ difference(){ assembly(0); translate([-100,-200,-50]) cube([100,400,300]); } translate([-60,-60,z_sock0-6]) cube([120,120,40]); }
  else if (part=="power_view") power_view();
  else if (part=="interference") interference();
}

