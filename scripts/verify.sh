#!/usr/bin/env bash
set -euo pipefail

target=${1:-.}
if [ -d "$target" ]; then
  target="$target/SHA256SUMS.txt"
fi
[ -f "$target" ] || { echo "verify: missing $target" >&2; exit 1; }

cd "$(dirname "$target")"
target=$(basename "$target")

if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c "$target"
else
  shasum -a 256 -c "$target"
fi
