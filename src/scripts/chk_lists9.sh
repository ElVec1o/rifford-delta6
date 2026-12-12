#!/bin/bash
# OPUS_CAI67: check the D=9 list certificates with chk9; a list enters cert9/certified9.tab only on VERDICT PASS (L1 first: menu of L2).
K=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/cai67/chk9/target/release/chk9
C=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/cai67/cert9
TAB=$C/certified9.tab; : > $TAB
for L in "L1a 4 1:0 2:0" "L1b 4 1:0 3:0" "L1c 4 2:0 3:0" "L1d 4 1:0 2:0 3:0" "L2_0 5 1:0 2:0 3:0 4:0 5:0" "L2_1 5 1:0 2:0 3:0 5:0" "L2_2 5 1:0 2:0 4:0 5:0" "L2_3 5 2:0 3:0 4:0 5:0"; do
  set -- $L; id=$1; shift; line="L $*"
  $K $C/$id table=$TAB thr=1 refute=1 > $C/$id.verdict 2>&1
  h=$(grep -o 'VERDICT PASS.*hash=[0-9a-f]*' $C/$id.verdict | grep -o 'hash=[0-9a-f]*' | cut -d= -f2)
  if [ -n "$h" ]; then echo "$line $h" >> $TAB; echo "PASS $id $h"; else echo "FAIL $id"; tail -4 $C/$id.verdict; fi
done
echo CHKLISTS9DONE
