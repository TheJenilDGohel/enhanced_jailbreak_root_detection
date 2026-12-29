#!/usr/bin/env bash
set -euo pipefail

apk=${1:?Usage: verify-elf-alignment.sh APK}
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
unzip -q "$apk" -d "$out"
failed=0
checked=0
while IFS= read -r -d '' so; do
  checked=$((checked + 1))
  if ! headers=$(readelf -Wl "$so"); then
    echo "[FAIL] Cannot read ELF program headers: $so" >&2
    failed=1
    continue
  fi
  aligns=$(awk '$1 == "LOAD" { print $NF }' <<< "$headers")
  if [[ -z "$aligns" ]]; then
    echo "[FAIL] No PT_LOAD segments: $so" >&2
    failed=1
    continue
  fi
  valid=1
  while IFS= read -r align; do
    if [[ ! "$align" =~ ^0x[0-9a-fA-F]+$ ]]; then
      echo "[FAIL] Unrecognized ELF alignment: $align ($so)" >&2
      valid=0
    elif (( align < 16384 )); then
      echo "[FAIL] PT_LOAD alignment $align < 16 KiB: $so" >&2
      valid=0
    fi
  done <<< "$aligns"
  if (( valid )); then
    echo "[OK] PT_LOAD alignment >= 16 KiB: $so"
  else
    failed=1
  fi
done < <(find "$out" -type f \( -path '*/lib/arm64-v8a/*.so' -o -path '*/lib/x86_64/*.so' \) -print0)
if (( checked == 0 )); then
  echo "[FAIL] Expected at least one 64-bit native library in APK" >&2
  failed=1
fi
exit "$failed"
