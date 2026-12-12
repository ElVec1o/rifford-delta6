# V9b rejection controls: ported vs original chk9 (seat T2, 2026-12-12)

Ported = z1_slab/chk/target2/release/chk9 (statement-table patch chk9_Z.diff). Original = cai67/chk9/target/release/chk9.
Script: z1_slab/chk/ctl9_both.sh (= cai67/ctl9.sh with K and X taken from env KBIN, XDIR; verdict lines cut at 400 chars instead of 60/200).
Commands (G = .../LP_CHAINS/general_law, J = G/../n6_exact/small_job0.sh):
  KBIN=$G/z1_slab/chk/target2/release/chk9 XDIR=$G/z1_slab/chk/ctl9_ported bash $J 800 $G/z1_slab/chk/logs_v9b ctl9_ported bash $G/z1_slab/chk/ctl9_both.sh
  KBIN=$G/cai67/chk9/target/release/chk9   XDIR=$G/z1_slab/chk/ctl9_orig   bash $J 800 $G/z1_slab/chk/logs_v9b ctl9_orig   bash $G/z1_slab/chk/ctl9_both.sh
Each ran about 1 s (exit=0), ceiling 800 MB, disk 13 GB free. Outputs: logs_v9b/ctl9_{ported,orig}.out. After normalising the directory name the two outputs are byte-identical (diff).
Reference: V9b_40r under ported chk9 = VERDICT PASS ... hash=24e04611565b5b2f (same as original, cert9/V9b_40r.verdict).

| # | Control | Ported | Original | Same |
|---|---------|--------|----------|------|
| 1 | engine n6c9d on false St(5;{1,2,3,4}) at 1/9 (TRUNCATED bad=1), then chk9 | REJECT: done.log line for seed reports bad/unresolved/unproved counts 1 (certificate incomplete) | same | yes |
| 2 | N_6 release L1a (scale 8) under chk9 | REJECT header: scale | same | yes |
| 3a | L2_3 byte flip at offset 40 of 62806 | REJECT | REJECT | yes |
| 3b | flip at 2000 | REJECT | REJECT | yes |
| 3c | flip at 9000 | REJECT | REJECT | yes |
| 4 | L2_3 with empty list table | error: list 2 (f=4) is not in the certified table; REJECT | same | yes |

Notes / surprises:
- No hash is printed on REJECT lines (only PASS carries hash=); the identity evidence is the identical outputs.
- In the original script the flip verdict line was cut to 60 chars, hiding the reason. Rechecked the last flip (9000) uncut with both binaries: error "seed.bin: hash or size mismatch with done.log", then VERDICT REJECT. The earlier flips (40, 2000) show only the truncated REJECT line; their reason was not separately inspected (flip directory is overwritten each loop).
- Control 1 reruns the original engine (cai67/eng9d), so it tests the checker only on a fresh incomplete certificate, not on one that was byte-identical to the Dec 11 run (not compared).
- Controls are the Dec 11 cai67 set. The Z-statement controls (ctlz.sh, falseZ_*, z2_*) are a separate set, not covered here.
- Nothing here claims Delta^1_6 = 1/9.
