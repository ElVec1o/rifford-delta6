# Release assets (hash-pinned, not stored in git)

Staged locally in `programme/private/RELEASE/rifford-delta6-assets/` as `.tar.zst` (created with `tar | zstd`). Each archive holds one certificate directory; extract into `data/certs/`.
Contents of each directory are listed file by file, with sha256 and size, in `data/SHA256SUMS`.

| Asset | Certificate | Raw size (du) | Archive size | Archive sha256 |
|---|---|---|---|---|
| `V9b_40r.tar.zst` | V9b_40r (case 4, unit frame) | about 384 MB | 139,544,800 B | 9a37a51ccf0a1c4374505f16aae8afc79416010f52334e2d97371594aea1c436 |
| `Z9_3_fix.tar.zst` | Z9_3_R40, repaired copy | about 397 MB | 133,099,182 B | 8776deac9af20503a7b8dfd26ab628fcdce1833a2add8e285a10a9b34da0280e |
| `Z9_2_R40.tar.zst` | Z9_2_R40 | 44 MB | 15,413,106 B | c95943903c182f5411073abcb8d8382d276526c8756900c79b3b34dc9bdd559c |
| `Z9_6_R40.tar.zst` | Z9_6_R40 | 24 MB | 7,683,737 B | 883060acd96d5713dc9a497d4232eb2758fb3cd9c910aba0b0a867b859674266 |

Certificates Z9_1_R40, Z9_4_R40 and Z9_5_R40 (under 6 MB in all) are stored directly in `data/certs/`.
The original (pre-repair) Z9_3_R40 run directory (about 315 MB) is not staged; the repaired copy is the one the checker accepts.
