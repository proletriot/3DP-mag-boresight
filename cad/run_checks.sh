#!/bin/bash
# run_checks.sh (v2) - interference / fit checks; each result volume printed (EMPTY = no overlap)
cd "$(dirname "$0")"; mkdir -p stl logs; rm -f stl/check_*.stl
run(){ timeout 600 openscad -D check_mode=true -D 'part="interference"' -D ipair=$1 $3 -o stl/check_$2.stl boresighter.scad > logs/check_$2.log 2>&1; }
for i in 0 1 2 3 4 5 6 7 8 9 10 11 12; do run $i pair$i & done
run 1 pair1b "-D click_a=17" & run 2 pair2b "-D click_a=11 -D click_b=19" & run 3 pair3b "-D click_a=11 -D click_b=19" &
run 0 maxtilt "-D click_b=36" & run 6 pair6b "-D click_b=36" & run 12 pair12b "-D click_a=36" & wait
for f in logs/check_*.log; do n=$(basename $f .log); n=${n#check_}; if grep -qi empty $f; then echo -n "$n:EMPTY "; rm -f stl/check_$n.stl; fi; done; echo
python3 - <<'PY'
import trimesh,glob
for f in sorted(glob.glob('stl/check_*.stl')):
    m=trimesh.load(f,force='mesh'); print(f.split('/')[-1], 'vol=%.3f'%abs(m.volume), m.bounds.round(1).tolist())
tot=0
for p in ['body','cap','carrier','ring_a','ring_b','door','dust_plug','coupon_detent','coupon_flexure']:
    m=trimesh.load('stl/%s.stl'%p,force='mesh'); v=abs(m.volume)/1000
    if not p.startswith('coupon'): tot+=v
    print(p,'watertight',m.is_watertight,m.is_winding_consistent,'%.2f cm3'%v,m.extents.round(1).tolist())
print('solid %.2f cm3, PETG est %.1f g, total %.1f g'%(tot,tot*1.27*0.6,tot*1.27*0.6+18.4+3+2+3))
PY
