#!/usr/bin/env python3
"""Serve the Flutter web release with WASM MIME types and COOP/COEP headers.

Drift's OPFS backend needs:
  Cross-Origin-Opener-Policy: same-origin
  Cross-Origin-Embedder-Policy: credentialless  (or require-corp)

credentialless is used so third-party calls (e.g. Supabase) keep working
without requiring Cross-Origin-Resource-Policy on every response.
Without these headers Drift still runs, but falls back from OPFS to IndexedDB.
"""
from __future__ import annotations

import argparse
import mimetypes
import os
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path


def _install_types() -> None:
    mimetypes.add_type("application/wasm", ".wasm")
    mimetypes.add_type("application/javascript", ".js")
    mimetypes.add_type("application/javascript", ".mjs")
    mimetypes.add_type("text/javascript", ".mjs")
    mimetypes.add_type("application/json", ".json")
    mimetypes.add_type("font/ttf", ".ttf")
    mimetypes.add_type("font/otf", ".otf")
    mimetypes.add_type("font/woff", ".woff")
    mimetypes.add_type("font/woff2", ".woff2")
    mimetypes.add_type("image/svg+xml", ".svg")
    mimetypes.add_type("application/octet-stream", ".dat")
    mimetypes.add_type("application/octet-stream", ".symbols")


class Handler(SimpleHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def end_headers(self) -> None:
        path = (self.path or "/").split("?", 1)[0]
        # Required for SharedArrayBuffer / Drift OPFS.
        self.send_header("Cross-Origin-Opener-Policy", "same-origin")
        self.send_header("Cross-Origin-Embedder-Policy", "credentialless")
        self.send_header("Cross-Origin-Resource-Policy", "cross-origin")
        # Flutter entrypoints must revalidate so deploys are picked up.
        name = path.rsplit("/", 1)[-1]
        if name in {
            "",
            "index.html",
            "flutter_bootstrap.js",
            "flutter.js",
            "flutter_service_worker.js",
            "main.dart.js",
            "manifest.json",
            "version.json",
        } or path.endswith("/"):
            self.send_header("Cache-Control", "no-cache")
        elif path.endswith(".wasm") or "/canvaskit/" in path:
            # Local canvaskit is not content-hashed when --no-web-resources-cdn.
            self.send_header("Cache-Control", "no-cache")
        else:
            self.send_header("Cache-Control", "public, max-age=3600")
        super().end_headers()

    def guess_type(self, path):
        if str(path).endswith(".wasm"):
            return "application/wasm"
        typ = super().guess_type(path)
        if (not typ or typ == "application/octet-stream") and str(path).endswith((".js", ".mjs")):
            return "application/javascript"
        return typ

    def log_message(self, fmt: str, *args) -> None:
        sys_stderr = __import__("sys").stderr
        sys_stderr.write("%s - %s\n" % (self.log_date_time_string(), fmt % args))
        sys_stderr.flush()


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--port", type=int, default=int(os.environ.get("PORT", "4173")))
    parser.add_argument(
        "--dir",
        default=str(Path(__file__).resolve().parents[1] / "build" / "web"),
    )
    parser.add_argument("--bind", default="127.0.0.1")
    args = parser.parse_args()
    root = Path(args.dir).resolve()
    if not (root / "index.html").is_file():
        raise SystemExit(f"No index.html in {root}. Run flutter build web first.")
    _install_types()
    os.chdir(root)
    httpd = ThreadingHTTPServer((args.bind, args.port), Handler)
    print(f"Serving {root} on http://{args.bind}:{args.port}", flush=True)
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        httpd.server_close()


if __name__ == "__main__":
    main()
