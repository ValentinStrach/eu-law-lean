#!/bin/sh
# Print the cross-reference report of a domain (digital, consumer, transport or agriculture).
# Usage: tools/crossref/report.sh [--fetch] [domain]
#   --fetch  regenerate EuLawLean/CrossRef/Data/<Domain>.lean first (uses the cache in tools/crossref/data)
#   domain   defaults to digital
set -e
cd "$(dirname "$0")/../.."
if [ "$1" = "--fetch" ]; then
  shift
  python3 -I tools/crossref/fetch.py ${1:-digital}
fi
domain=${1:-digital}
module=$(printf '%s' "$domain" | awk '{ print toupper(substr($0, 1, 1)) substr($0, 2) }')
lake build "EuLawLean.CrossRef.Data.$module" >/dev/null
lake env lean "EuLawLean/CrossRef/Report/$module.lean"
