#!/bin/sh
# Print the cross-reference report for EU digital law.
# Usage: tools/crossref/report.sh [--fetch]
#   --fetch  regenerate EuLawLean/CrossRef/Data.lean first (uses the cache in tools/crossref/data)
set -e
cd "$(dirname "$0")/../.."
if [ "$1" = "--fetch" ]; then
  python3 -I tools/crossref/fetch.py
fi
lake build EuLawLean.CrossRef.Data >/dev/null
lake env lean EuLawLean/CrossRef/Report.lean
