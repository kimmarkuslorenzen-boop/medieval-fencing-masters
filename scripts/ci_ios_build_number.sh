#!/usr/bin/env bash
# Prints the iOS build number (CFBundleVersion) to use:
#   max(build number in pubspec.yaml, latest TestFlight build number + 1)
# Falls back to the pubspec build number when TestFlight has no builds yet or
# the App Store Connect lookup fails. Needs the App Store Connect integration
# (Codemagic sets APP_STORE_CONNECT_* variables).
set -uo pipefail
cd "$(dirname "$0")/.."

BUNDLE_ID="${BUNDLE_ID:-de.hema.app.hemaApp}"
PUBSPEC_BUILD=$(grep -E '^version:' pubspec.yaml | sed -E 's/^version:[[:space:]]*[^+]*\+([0-9]+).*/\1/')
case "$PUBSPEC_BUILD" in ''|*[!0-9]*) PUBSPEC_BUILD=1 ;; esac

NEXT=$PUBSPEC_BUILD
APP_ID=$(app-store-connect apps list --bundle-id-identifier "$BUNDLE_ID" --strict-match-identifier --json 2>/dev/null \
  | python3 -c 'import json,sys
try:
    d = json.load(sys.stdin)
    d = d if isinstance(d, list) else d.get("data", [])
    print(d[0]["id"] if d else "")
except Exception:
    print("")')

if [ -n "$APP_ID" ]; then
  LATEST=$(app-store-connect get-latest-testflight-build-number "$APP_ID" --all-versions --platform IOS 2>/dev/null | tr -dc '0-9')
  if [ -n "$LATEST" ] && [ $((LATEST + 1)) -gt "$NEXT" ]; then
    NEXT=$((LATEST + 1))
  fi
fi
echo "$NEXT"
