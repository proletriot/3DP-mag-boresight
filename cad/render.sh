#!/bin/bash
# render.sh (v2) - usage: render.sh part [stl|png] [camera]   |   render.sh all
cd "$(dirname "$0")"
mkdir -p stl png logs
one() { p=$1; mode=$2; cam=$3
if [ "$mode" = "stl" ]; then
  timeout 1500 openscad -D "part=\"$p\"" -o stl/$p.stl boresighter.scad > logs/$p.stl.log 2>&1; echo "$p stl exit $?"; grep -iE "warn|error" logs/$p.stl.log | head -3
else
  extra=""; [ -n "$cam" ] && extra="--camera=$cam"; vw=""; case "$cam" in *,0) vw="--autocenter --viewall";; esac
  timeout 900 xvfb-run -a openscad -D "part=\"$p\"" -o png/$p.png --imgsize=1400,1000 $vw --colorscheme=Tomorrow $extra boresighter.scad > logs/$p.png.log 2>&1; echo "$p png exit $?"
fi; }
if [ "$1" = "all" ]; then
  for p in body cap carrier ring_a ring_b door dust_plug coupon_detent coupon_flexure; do one $p stl & done
  one assembly png "0,0,0,55,0,215,0" & one exploded png "0,0,0,70,0,235,0" & one section png "0,-8,38,90,0,270,230" &
  one power_view png "170,-190,-70,0,-12,36" &
  wait
  python3 -c "from PIL import Image; im=Image.open('png/section.png'); w,h=im.size; im.crop((int(w*0.27),int(h*0.03),int(w*0.93),int(h*0.55))).save('png/section_adj.png')"
else one "$@"; fi

