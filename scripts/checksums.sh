#!/usr/bin/env bash
set -euo pipefail

if [ $# -eq 0 ]; then
  echo "usage: $0 <file> [<file>...]" >&2
  echo "writes SHA256SUMS.txt next to the files; all files must share a directory" >&2
  exit 1
fi

dir=$(dirname "$1")
out="$dir/SHA256SUMS.txt"

for f in "$@"; do
  [ -f "$f" ] || { echo "checksums: not a file: $f" >&2; exit 1; }
  [ "$(dirname "$f")" = "$dir" ] || { echo "checksums: files must share a directory: $f" >&2; exit 1; }
  [ "$(basename "$f")" != SHA256SUMS.txt ] || { echo "checksums: refusing to hash SHA256SUMS.txt itself" >&2; exit 1; }
done

{
  for f in "$@"; do
    if command -v sha256sum >/dev/null 2>&1; then
      line=$(sha256sum "$f")
    else
      line=$(shasum -a 256 "$f")
    fi
    printf '%s  %s\n' "${line%% *}" "$(basename "$f")"
  done
} | LC_ALL=C sort > "$out"

echo "wrote $out"
