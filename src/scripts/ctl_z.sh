#!/bin/bash
G=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law
E=$G/cai67/eng9d/target/release/n6c9d
P5="5,1:0,2:0,3:0,5:0;5,1:0,2:0,4:0,5:0;5,2:0,3:0,4:0,5:0"; M4="4,1:0,2:0;4,1:0,3:0;4,2:0,3:0;4,1:0,2:0,3:0"
OPT="score=2 subs=0 wtry=8 pfix=1 pool=1 wtry2=8 kn=1 rmin=0"
$E n=6 D=9 zp=1 wins=0:10/9~16/9 xrow=10:0:0:0:0:-16 "il=$P5;$M4" icl=127 id=CTL_Z $OPT out=$G/z1_slab/runs/CTL_Z thr=3 wall=600 cert=1 2>&1 | cut -c1-700
echo ZDONE CTL_Z
