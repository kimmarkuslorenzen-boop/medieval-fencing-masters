#!/usr/bin/env bash
# Rebuilds assets/pose/pose.js (offline bundle, no CDN at runtime) from
# app.js = the HEMA-Pose prototype (hema_pose_stable.html) adapted for the
# app: local three.js 0.160.0 + OrbitControls, preserveDrawingBuffer, touch
# picking, localStorage presets, host bridge (PoseBridge / postMessage).
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
cp app.js "$work/"
(cd "$work" && npm init -y >/dev/null && npm i three@0.160.0 esbuild@0.24.0 --silent &&
  ./node_modules/.bin/esbuild app.js --bundle --minify --format=iife \
    --target=es2019 --alias:three/addons=three/examples/jsm --outfile=pose.js)
cp "$work/pose.js" ../../assets/pose/pose.js
cp pose.html ../../assets/pose/pose.html
cp "$work/node_modules/three/LICENSE" ../../assets/pose/LICENSE-three.txt
rm -rf "$work"
