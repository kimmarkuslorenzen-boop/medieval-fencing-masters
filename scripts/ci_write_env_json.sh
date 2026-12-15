#!/usr/bin/env bash
# Creates env.json (gitignored) from the environment variables SUPABASE_URL and
# SUPABASE_ANON_KEY, e.g. from a Codemagic environment variable group.
# Values are never printed.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -z "${SUPABASE_URL:-}" ] || [ -z "${SUPABASE_ANON_KEY:-}" ]; then
  echo "ERROR: SUPABASE_URL and/or SUPABASE_ANON_KEY are not set."
  echo "Add them in Codemagic as an environment variable group named 'hema_supabase'"
  echo "and make sure the workflow lists it under environment.groups."
  exit 1
fi

case "$SUPABASE_URL" in
  https://*) ;;
  *) echo "ERROR: SUPABASE_URL must start with https://"; exit 1 ;;
esac

python3 - << 'PY'
import json, os
with open("env.json", "w") as f:
    json.dump({
        "SUPABASE_URL": os.environ["SUPABASE_URL"].strip(),
        "SUPABASE_ANON_KEY": os.environ["SUPABASE_ANON_KEY"].strip(),
    }, f)
PY
chmod 600 env.json
echo "env.json written (values hidden)."
