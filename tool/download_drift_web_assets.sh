#!/usr/bin/env bash
# Lädt sqlite3.wasm und drift_worker.js passend zur Drift-Version in pubspec.lock.
# Quelle: https://drift.simonbinder.eu/platforms/web/
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION="$(python3 - << 'PY'
import re
from pathlib import Path
lock = Path("pubspec.lock").read_text()
m = re.search(r'\n  drift:\n(?:.*\n){0,8}?    version: "([^"]+)"', lock)
if not m:
    raise SystemExit("drift version not found in pubspec.lock")
print(m.group(1))
PY
)"
BASE="https://github.com/simolus3/drift/releases/download/drift-${VERSION}"
echo "Downloading Drift ${VERSION} web assets..."
curl -fsSL -L -o web/sqlite3.wasm "${BASE}/sqlite3.wasm"
curl -fsSL -L -o web/drift_worker.js "${BASE}/drift_worker.js"
python3 - << 'PY'
from pathlib import Path
w = Path("web/sqlite3.wasm").read_bytes()
j = Path("web/drift_worker.js").read_bytes()
if w[:4] != b"\x00asm":
    raise SystemExit("sqlite3.wasm is not a wasm file")
if j.lstrip().startswith(b"<"):
    raise SystemExit("drift_worker.js looks like HTML")
print(f"ok  web/sqlite3.wasm ({len(w)} bytes)")
print(f"ok  web/drift_worker.js ({len(j)} bytes)")
PY
