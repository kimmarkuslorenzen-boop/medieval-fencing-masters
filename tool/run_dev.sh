#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ ! -f env.json ]]; then
  echo "Copy env.json.example to env.json and fill SUPABASE_URL + SUPABASE_ANON_KEY." >&2
  exit 1
fi
flutter run --dart-define-from-file=env.json "$@"
