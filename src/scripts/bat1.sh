#!/bin/bash
# battery 1: Psi_W on unit slabs, R = 16 and 40, three seeds (MEASURED, f64)
D=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/z1_slab
B=$D/zs/target/release/zs
R=$1
for sl in "1 2 2 8" "2 3 3 16" "3 4 4 24" "4 5 5 32" "5 6 6 40" "6 27/4 7 48"; do
 set -- $sl
 for sd in 1 2 3; do $B $1 $2 $R 1500 $sd 40 $3 $4; done
done
echo BATDONE
