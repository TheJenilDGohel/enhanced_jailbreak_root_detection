#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf 'int quality_audit_fixture(void) { return 0; }\n' > "$tmp/sample.c"
for align in 4096 16384; do
  mkdir -p "$tmp/$align/lib/x86_64"
  cc -shared -fPIC -Wl,-z,max-page-size="$align" "$tmp/sample.c" -o "$tmp/$align/lib/x86_64/libfixture.so"
  (cd "$tmp/$align" && zip -q -0 -r "$tmp/$align.apk" lib)
  readelf -Wl "$tmp/$align/lib/x86_64/libfixture.so" | grep LOAD
done
mkdir -p "$tmp/mixed/lib/x86_64"
cp "$tmp/4096/lib/x86_64/libfixture.so" "$tmp/mixed/lib/x86_64/libbad.so"
cp "$tmp/16384/lib/x86_64/libfixture.so" "$tmp/mixed/lib/x86_64/libgood.so"
(cd "$tmp/mixed" && zip -q -0 -r "$tmp/mixed.apk" lib)
mkdir -p "$tmp/badelf/lib/x86_64"
printf 'not ELF' > "$tmp/badelf/lib/x86_64/libbroken.so"
(cd "$tmp/badelf" && zip -qr "$tmp/badelf.apk" lib)
mkdir -p "$tmp/empty"
printf 'no native libraries' > "$tmp/empty/file.txt"
(cd "$tmp/empty" && zip -q "$tmp/empty.apk" file.txt)
check() {
  local expected=$1 fixture=$2 code=0
  bash verify-elf-alignment.sh "$tmp/$fixture.apk" || code=$?
  [[ "$code" == "$expected" ]] || { echo "Unexpected $fixture exit $code"; exit 1; }
  echo "PASS $fixture: exit $code (expected $expected)"
}
check 1 4096
check 0 16384
check 1 mixed
check 1 badelf
check 1 empty

# The workflow supplies a pinned Android SDK Build Tools executable. This
# checks APK packaging separately from ELF PT_LOAD alignment.
if [[ -n "${ZIPALIGN_BIN:-}" ]]; then
  if bash verify-apk-zip-alignment.sh "$tmp/16384.apk"; then
    echo 'Unaligned fixture unexpectedly passed ZIP alignment' >&2
    exit 1
  fi
  echo 'PASS unaligned APK rejected'
  "$ZIPALIGN_BIN" -f -P 16 4 "$tmp/16384.apk" "$tmp/aligned.apk"
  bash verify-apk-zip-alignment.sh "$tmp/aligned.apk"
  bash verify-elf-alignment.sh "$tmp/aligned.apk"
  echo 'PASS realigned APK preserves correct ELF and ZIP alignment'
else
  echo 'ZIP fixture checks not executed (ZIPALIGN_BIN unset)'
fi
