# Fidelity report: Delta5/Six/Statements.lean vs engine/checker (2026-12-12)

Script: fid.py (python3 -I, stdlib, <1 s). Sources: z1_slab/run_z.sh, z1_slab/chk/src/main.rs (checker spec Z9_/V9b_), hdr.txt of runs/Z9_{1,2,4,5,6}_R40, chk/Z9_3_fix, cai67/cert9/V9b_40r and V9b_40. Z1_SLAB.md and THEOREM6.md tables read by eye: slab, W, R/b, root rows 18/27/36/45/54/243 agree.

Result: all items MATCH (one transient false MISMATCH in my own V9b decode, fixed: row -81 rho2+801 rho3>=0 gives z2<=(801/81)z1=(89/9)z1).

```
MATCH | slab1 endpoints [a,b] vs run_z B (b) | lean=(Fraction(2, 1),) | source=(Fraction(2, 1),)
MATCH | slab1 a = previous b (slabs tile) | lean=1 | source=1
MATCH | slab1 windows Lean vs run_z.sh | lean=[(2, 8)] | source=[(2, 8)]
MATCH | slab1 windows Lean vs checker spec | lean=[(2, 8)] | source=[(2, 8)]
MATCH | slab1 windows Lean vs engine hdr | lean=[(2, 8)] | source=[(2, 8)]
MATCH | slab1 omega5 bound r Lean vs R/b (R=40, b from run_z) | lean=20 | source=20
MATCH | slab1 omega5 bound Lean vs checker row | lean=20 | source=20
MATCH | slab1 engine hdr root row implies omega5>= | lean=20 | source=20
MATCH | slab1 hdr scale/n (9,6) | lean=('9', '6') | source=('9', '6')
MATCH | slab1 windows within [b/9,8a/9] (in ninths, ceil(b),8a) | lean=True | source=True
MATCH | slab2 endpoints [a,b] vs run_z B (b) | lean=(Fraction(3, 1),) | source=(Fraction(3, 1),)
MATCH | slab2 a = previous b (slabs tile) | lean=2 | source=2
MATCH | slab2 windows Lean vs run_z.sh | lean=[(3, 8), (10, 16)] | source=[(3, 8), (10, 16)]
MATCH | slab2 windows Lean vs checker spec | lean=[(3, 8), (10, 16)] | source=[(3, 8), (10, 16)]
MATCH | slab2 windows Lean vs engine hdr | lean=[(3, 8), (10, 16)] | source=[(3, 8), (10, 16)]
MATCH | slab2 omega5 bound r Lean vs R/b (R=40, b from run_z) | lean=40/3 | source=40/3
MATCH | slab2 omega5 bound Lean vs checker row | lean=40/3 | source=40/3
MATCH | slab2 engine hdr root row implies omega5>= | lean=40/3 | source=40/3
MATCH | slab2 hdr scale/n (9,6) | lean=('9', '6') | source=('9', '6')
MATCH | slab2 windows within [b/9,8a/9] (in ninths, ceil(b),8a) | lean=True | source=True
MATCH | slab3 endpoints [a,b] vs run_z B (b) | lean=(Fraction(4, 1),) | source=(Fraction(4, 1),)
MATCH | slab3 a = previous b (slabs tile) | lean=3 | source=3
MATCH | slab3 windows Lean vs run_z.sh | lean=[(4, 8), (10, 17), (19, 24)] | source=[(4, 8), (10, 17), (19, 24)]
MATCH | slab3 windows Lean vs checker spec | lean=[(4, 8), (10, 17), (19, 24)] | source=[(4, 8), (10, 17), (19, 24)]
MATCH | slab3 windows Lean vs engine hdr | lean=[(4, 8), (10, 17), (19, 24)] | source=[(4, 8), (10, 17), (19, 24)]
MATCH | slab3 omega5 bound r Lean vs R/b (R=40, b from run_z) | lean=10 | source=10
MATCH | slab3 omega5 bound Lean vs checker row | lean=10 | source=10
MATCH | slab3 engine hdr root row implies omega5>= | lean=10 | source=10
MATCH | slab3 hdr scale/n (9,6) | lean=('9', '6') | source=('9', '6')
MATCH | slab3 windows within [b/9,8a/9] (in ninths, ceil(b),8a) | lean=True | source=True
MATCH | slab4 endpoints [a,b] vs run_z B (b) | lean=(Fraction(5, 1),) | source=(Fraction(5, 1),)
MATCH | slab4 a = previous b (slabs tile) | lean=4 | source=4
MATCH | slab4 windows Lean vs run_z.sh | lean=[(5, 8), (10, 17), (19, 26), (28, 32)] | source=[(5, 8), (10, 17), (19, 26), (28, 32)]
MATCH | slab4 windows Lean vs checker spec | lean=[(5, 8), (10, 17), (19, 26), (28, 32)] | source=[(5, 8), (10, 17), (19, 26), (28, 32)]
MATCH | slab4 windows Lean vs engine hdr | lean=[(5, 8), (10, 17), (19, 26), (28, 32)] | source=[(5, 8), (10, 17), (19, 26), (28, 32)]
MATCH | slab4 omega5 bound r Lean vs R/b (R=40, b from run_z) | lean=8 | source=8
MATCH | slab4 omega5 bound Lean vs checker row | lean=8 | source=8
MATCH | slab4 engine hdr root row implies omega5>= | lean=8 | source=8
MATCH | slab4 hdr scale/n (9,6) | lean=('9', '6') | source=('9', '6')
MATCH | slab4 windows within [b/9,8a/9] (in ninths, ceil(b),8a) | lean=True | source=True
MATCH | slab5 endpoints [a,b] vs run_z B (b) | lean=(Fraction(6, 1),) | source=(Fraction(6, 1),)
MATCH | slab5 a = previous b (slabs tile) | lean=5 | source=5
MATCH | slab5 windows Lean vs run_z.sh | lean=[(6, 8), (10, 17), (19, 26), (28, 35), (37, 40)] | source=[(6, 8), (10, 17), (19, 26), (28, 35), (37, 40)]
MATCH | slab5 windows Lean vs checker spec | lean=[(6, 8), (10, 17), (19, 26), (28, 35), (37, 40)] | source=[(6, 8), (10, 17), (19, 26), (28, 35), (37, 40)]
MATCH | slab5 windows Lean vs engine hdr | lean=[(6, 8), (10, 17), (19, 26), (28, 35), (37, 40)] | source=[(6, 8), (10, 17), (19, 26), (28, 35), (37, 40)]
MATCH | slab5 omega5 bound r Lean vs R/b (R=40, b from run_z) | lean=20/3 | source=20/3
MATCH | slab5 omega5 bound Lean vs checker row | lean=20/3 | source=20/3
MATCH | slab5 engine hdr root row implies omega5>= | lean=20/3 | source=20/3
MATCH | slab5 hdr scale/n (9,6) | lean=('9', '6') | source=('9', '6')
MATCH | slab5 windows within [b/9,8a/9] (in ninths, ceil(b),8a) | lean=True | source=True
MATCH | slab6 endpoints [a,b] vs run_z B (b) | lean=(Fraction(27, 4),) | source=(Fraction(27, 4),)
MATCH | slab6 a = previous b (slabs tile) | lean=6 | source=6
MATCH | slab6 windows Lean vs run_z.sh | lean=[(7, 8), (10, 17), (19, 26), (28, 35), (37, 44), (46, 48)] | source=[(7, 8), (10, 17), (19, 26), (28, 35), (37, 44), (46, 48)]
MATCH | slab6 windows Lean vs checker spec | lean=[(7, 8), (10, 17), (19, 26), (28, 35), (37, 44), (46, 48)] | source=[(7, 8), (10, 17), (19, 26), (28, 35), (37, 44), (46, 48)]
MATCH | slab6 windows Lean vs engine hdr | lean=[(7, 8), (10, 17), (19, 26), (28, 35), (37, 44), (46, 48)] | source=[(7, 8), (10, 17), (19, 26), (28, 35), (37, 44), (46, 48)]
MATCH | slab6 omega5 bound r Lean vs R/b (R=40, b from run_z) | lean=160/27 | source=160/27
MATCH | slab6 omega5 bound Lean vs checker row | lean=160/27 | source=160/27
MATCH | slab6 engine hdr root row implies omega5>= | lean=160/27 | source=160/27
MATCH | slab6 hdr scale/n (9,6) | lean=('9', '6') | source=('9', '6')
MATCH | slab6 windows within [b/9,8a/9] (in ninths, ceil(b),8a) | lean=True | source=True
MATCH | level 1/9 in HZ/HM6/HV9b/ZUnit | lean=True | source=True
MATCH | HZ: z5>=40 and R=40 | lean=True | source=True
MATCH | V9b hdr cai67/cert9/V9b_40r/hdr.txt window | lean=[(1, 8)] | source=[(1, 8)]
MATCH | V9b hdr cai67/cert9/V9b_40r/hdr.txt extra root rows vs checker/Lean (z1<=100/9, z1>=81/8, z2<=89/9 z1, z6>=40) | lean=[(-81, 900, 0, 0, 0, 0, 0), (72, -729, 0, 0, 0, 0, 0), (0, -81, 801, 0, 0, 0, 0), (9, 0, 0, 0, 0, 0, -360)] | source=[(-81, 900, 0, 0, 0, 0, 0), (72, -729, 0, 0, 0, 0, 0), (0, -81, 801, 0, 0, 0, 0), (9, 0, 0, 0, 0, 0, -360)]
MATCH | V9b hdr cai67/cert9/V9b_40r/hdr.txt n/scale/lists | lean=('7', '9', 7) | source=('7', '9', 7)
MATCH | V9b hdr cai67/cert9/V9b_40/hdr.txt window | lean=[(1, 8)] | source=[(1, 8)]
MATCH | V9b hdr cai67/cert9/V9b_40/hdr.txt extra root rows vs checker/Lean (z1<=100/9, z1>=81/8, z2<=89/9 z1, z6>=40) | lean=[(-81, 900, 0, 0, 0, 0, 0), (72, -729, 0, 0, 0, 0, 0), (0, -81, 801, 0, 0, 0, 0), (9, 0, 0, 0, 0, 0, -360)] | source=[(-81, 900, 0, 0, 0, 0, 0), (72, -729, 0, 0, 0, 0, 0), (0, -81, 801, 0, 0, 0, 0), (9, 0, 0, 0, 0, 0, -360)]
MATCH | V9b hdr cai67/cert9/V9b_40/hdr.txt n/scale/lists | lean=('7', '9', 7) | source=('7', '9', 7)
MATCH | V9b bounds (81/8,100/9,89/9,40) vs rows
MATCH | V9b Lean text numerals | lean=True | source=True
```

Notes: omega5 bound is R/b with R=40; slab 6 b=27/4 gives 160/27 (engine row 243-1440 rho6, run_z xrow 27:..:-4R). Level 1/9 and window = [1/9,8/9] = Lev (1/9) times. V9b_40r header identical rows to V9b_40. Slab 3 header is the repaired chk/Z9_3_fix copy, as the Lean docstring says. Not checked here: node/fact counts and hashes in the docstring table.
