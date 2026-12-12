#!/bin/bash
# hardened chk9 on the six Z certificates and V9b_40r, one at a time, thr=2, same table as the originals
K=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/z1_slab/final/chk_hard/target/release/chk9; G=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law; T=$G/cai67/cert9/certified9.tab
for pair in Z9_1_R40=$G/z1_slab/runs/Z9_1_R40 Z9_2_R40=$G/z1_slab/runs/Z9_2_R40 Z9_4_R40=$G/z1_slab/runs/Z9_4_R40 Z9_5_R40=$G/z1_slab/runs/Z9_5_R40 Z9_6_R40=$G/z1_slab/runs/Z9_6_R40 Z9_3_fix=$G/z1_slab/chk/Z9_3_fix; do
  n=${pair%%=*}; D=${pair#*=}; s=$(date +%s)
  $K $D table=$T thr=2 > /Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/z1_slab/final/chk_hard/verdict_$n.txt 2>&1; e=$(date +%s)
  echo "== $n secs=$((e-s))"; grep -E "PINNED|^stats|^error|VERDICT" /Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/z1_slab/final/chk_hard/verdict_$n.txt | cut -c1-330
done
echo CERTSDONE
