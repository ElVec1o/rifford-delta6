# File map

| Path | Content |
|---|---|
| `README.md` | status table, hypotheses, checkers, disclosure |
| `LICENSE.md`, `CITATION.cff`, `.zenodo.json` | licence and metadata |
| `lean/LRSpectrumFull/Delta5/Six/` | Statements, LemmaZ, Lemmas, Assembly (unchanged copies; not built here) |
| `docs/THEOREM6.md` | corrected proof text of Theorem 6, labels per input |
| `docs/Z1_SLAB.md` | Lemma Z (section 1, proof text) and the slab statements |
| `docs/SCOPING.md`, `docs/FIDELITY.md` | scoping of the Lean work; fidelity report Lean statements vs checker inputs |
| `docs/EQUALITY.md`, `docs/M6_40.md` | equality program result; method-M case 1 result |
| `docs/CONTROLS_V9B.md` | negative controls for V9b (additional, from the checker tree) |
| `docs/readers/` | READER.md, READER2.md (reader seat reports) |
| `src/method_M_check_opus2`, `src/equality`, `src/eng9d`, `src/chk9`, `src/chk_hard`, `src/zs_engine` | Rust sources and Cargo files (no target/) |
| `src/chk_hard/chk9_full.diff`, `src/diffs/` | diff of the hardened checker; port diffs |
| `src/scripts`, `src/M6_40` | run and control scripts |
| `src/PROVENANCE.md` | origin path and sha256 of each source file |
| `data/verdict_*.txt`, `data/verdicts_original_checker/` | checker verdicts (hardened; original) |
| `data/certified9.tab`, `data/eq_output.txt`, `data/equality_hashes.txt` | checker table; equality output and hashes |
| `data/certs/` | certificates Z9_1, Z9_4, Z9_5 (small) |
| `data/SHA256SUMS`, `data/ASSETS.md` | hash ledger (sha256, size, label, source path) of all certificates, incl. release assets |
| `scripts/verify_hashes.sh` | recompute the ledger for the files present |
