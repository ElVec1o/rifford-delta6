#!/bin/bash
# usage: run_z.sh SLAB [R] [extra args]    SLAB in 1..6 (Lemma Z statements of Z1_SLAB.md); n=6 unit, thr=3, wall 3000 s.
# Not run by the T1 seat. Launch through small_job0.sh as for cap_lemma/pilot/run_pilot.sh.
G=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law
E=$G/cai67/eng9d/target/release/n6c9d
P5="5,1:0,2:0,3:0,5:0;5,1:0,2:0,4:0,5:0;5,2:0,3:0,4:0,5:0"; M4="4,1:0,2:0;4,1:0,3:0;4,2:0,3:0;4,1:0,2:0,3:0"
OPT="score=2 subs=0 wtry=8 pfix=1 pool=1 wtry2=8 kn=1 rmin=0"
S=$1; R=${2:-40}; shift; shift
case $S in
  1) B=2;    W="0:2/9~8/9";;
  2) B=3;    W="0:3/9~8/9,0:10/9~16/9";;
  3) B=4;    W="0:4/9~8/9,0:10/9~17/9,0:19/9~24/9";;
  4) B=5;    W="0:5/9~8/9,0:10/9~17/9,0:19/9~26/9,0:28/9~32/9";;
  5) B=6;    W="0:6/9~8/9,0:10/9~17/9,0:19/9~26/9,0:28/9~35/9,0:37/9~40/9";;
  6) B=27/4; XR="27:0:0:0:0:-$((4*R))"; W="0:7/9~8/9,0:10/9~17/9,0:19/9~26/9,0:28/9~35/9,0:37/9~44/9,0:46/9~48/9";;
esac
N=Z9_${S}_R$R; O=$G/z1_slab/runs/$N; mkdir -p $O
# xrow: B - R rho_6 >= 0, i.e. omega_5 = z_6/z_1 >= R/B
$E n=6 D=9 zp=1 wins=$W xrow=${XR:-$B:0:0:0:0:-$R} "il=$P5;$M4" icl=127 id=$N $OPT out=$O thr=3 wall=3000 cert=1 "$@" 2>&1 | cut -c1-600
echo ZDONE $N
