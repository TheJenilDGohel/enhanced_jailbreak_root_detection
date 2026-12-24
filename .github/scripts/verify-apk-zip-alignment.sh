#!/usr/bin/env bash
set -euo pipefail
apk=${1:?Usage: verify-apk-zip-alignment.sh APK}
# CI should provision Android SDK Build Tools 35.0.0 or newer.
zipalign=${ZIPALIGN_BIN:?Set ZIPALIGN_BIN to Android SDK Build Tools zipalign}
"$zipalign" -v -c -P 16 4 "$apk"
