#!/bin/bash
# Recompute sha256 and size of every certificate file listed in data/SHA256SUMS that is present
# under data/certs/ (or the directory given as $1). Missing files (release assets not yet extracted) are reported, not failed.
# Line format of data/SHA256SUMS: sha256  size  label/relative-path  original-source-path
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CERTS="${1:-$ROOT/data/certs}"
ok=0; bad=0; miss=0
while read -r h sz rel src; do
  f="$CERTS/$rel"
  if [ ! -f "$f" ]; then miss=$((miss+1)); continue; fi
  h2=$(shasum -a 256 "$f" | cut -d' ' -f1); sz2=$(wc -c < "$f" | tr -d ' ')
  if [ "$h" = "$h2" ] && [ "$sz" = "$sz2" ]; then ok=$((ok+1)); else bad=$((bad+1)); echo "MISMATCH $rel"; fi
done < "$ROOT/data/SHA256SUMS"
echo "ok=$ok mismatch=$bad missing=$miss"
[ "$bad" = 0 ]
