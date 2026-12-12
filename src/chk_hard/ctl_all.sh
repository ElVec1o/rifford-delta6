#!/bin/bash
# hardened chk9: V9b controls (ctl9_both.sh), reader2 mutations, Z controls, plus new hazard controls H1,H2,H4
K=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/z1_slab/final/chk_hard/target/release/chk9; G=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law; T=$G/cai67/cert9/certified9.tab
echo "##### V9b controls (ctl9_both.sh)"; KBIN=$K XDIR=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/z1_slab/final/chk_hard/ctl9_hard bash $G/z1_slab/chk/ctl9_both.sh 2>&1 | cut -c1-400
echo "##### reader2 mutations"
for d in $G/z1_slab/reader2/ctl/*; do echo "== $(basename $d)"; $K $d table=$T thr=1 2>&1 | grep -E "VERDICT|^error|^note: statement" | cut -c1-300; done
echo "##### Z controls (ctlz set)"
for c in falseZ_raw falseZ_zeroed z2_hdrwin z2_dropwin z2_hashflip z2_delitem; do echo "== $c"; $K $G/z1_slab/chk/ctl/$c table=$T thr=2 2>&1 | grep -E "VERDICT|^error" | cut -c1-300; done
echo "== z2_mutated_table_binary: not rerun (needs the mutant source binary; table-vs-header rejection covered by z2_hdrwin)"
echo "##### H2 only= mode on Z9_1 (a small full certificate): must be PARTIAL-NOT-A-VERDICT"
$K $G/z1_slab/runs/Z9_1_R40 table=$T thr=1 only=$(awk 'NR==1{print $1}' $G/z1_slab/runs/Z9_1_R40/done.log) 2>&1 | grep -E "VERDICT|PARTIAL|^error" | cut -c1-300
echo CTLALLDONE
