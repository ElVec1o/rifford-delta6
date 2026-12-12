#!/bin/bash
# OPUS_CAI67 controls for the D=9 port. (1) St(5;{1,2,3,4}x{0}) is FALSE at 1/9 (Theorem T, q=5): engine must report bad cells.
# (2) chk9 on a scale-8 certificate of the N_6 release (L1a): must reject.  (3) byte flips in the D=9 L2_3 stream: must reject.
E=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/cai67/eng9d/target/release/n6c9d
K=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/cai67/chk9/target/release/chk9
C=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/cai67/cert9
X=/Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/general_law/cai67/ctl9; rm -rf $X; mkdir -p $X
M4="4,1:0,2:0;4,1:0,3:0;4,2:0,3:0;4,1:0,2:0,3:0"
O="score=2 subs=0 wtry=8 pfix=1 pool=1 wtry2=8 kn=1 rmin=0 cert=1"
echo "== control 1: St(5;{1,2,3,4}) at 1/9 (false)"; $E n=5 D=9 wins=1:0,2:0,3:0,4:0 $O id=LS_5_1:0_2:0_3:0_4:0 out=$X/false5 thr=1 il=$M4 icl=15 stop=1 2>&1 | grep -oE "COMPLETE|TRUNCATED|bad=[0-9]+|unres=[0-9]+" | head -4 | tr '\n' ' '; echo
$K $X/false5 table=$C/certified9.tab thr=1 2>&1 | grep -E "VERDICT|error" | head -2
echo "== control 2: scale-8 certificate (N_6 release L1a) under chk9"; cp -r /Users/vico/Documents/elvec1o/LRC/programme/private/INVENTION_2026_12/LP_CHAINS/n6_exact/cert/L1a $X/L1a8; $K $X/L1a8 table=$C/certified9.tab thr=1 2>&1 | grep -E "VERDICT|error" | head -2
echo "== control 3: byte flips in L2_3 (D=9)"; for off in 40 2000 9000; do rm -rf $X/flip; cp -r $C/L2_3 $X/flip; f=$(ls $X/flip/*.bin | head -1); sz=$(stat -f %z $f); o=$(( off < sz ? off : sz/2 )); printf "$(printf '\\x%02x' $(( ( $(od -An -tu1 -j$o -N1 $f) ^ 4 ) )))" | dd of=$f bs=1 seek=$o conv=notrunc 2>/dev/null; echo -n "flip at $o of $sz: "; $K $X/flip table=$C/certified9.tab thr=1 2>&1 | grep -E "VERDICT" | cut -c1-60; done
echo "== control 4: L2_3 (D=9) checked with an empty list table (its ICW menu lists uncertified): must reject"; : > $X/empty.tab; $K $C/L2_3 table=$X/empty.tab thr=1 2>&1 | grep -E "VERDICT|error" | head -2 | cut -c1-200
echo CTL9DONE
