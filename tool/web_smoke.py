#!/usr/bin/env python3
"""Headless smoke test for the HEMA Flutter web build."""
from __future__ import annotations

import json
import re
import sys
import time
from pathlib import Path

from playwright.sync_api import Page, TimeoutError as PlaywrightTimeout, sync_playwright

BASE = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:4173"
OUT = Path("/workspace/hema-app/docs/screenshots")
OUT.mkdir(parents=True, exist_ok=True)
REPORT = OUT / "web_smoke_report.json"

console_logs: list[dict] = []
page_errors: list[str] = []
results: dict = {
    "base": BASE,
    "steps": [],
    "console": [],
    "page_errors": [],
    "screenshots": [],
}


def log_step(name: str, ok: bool, detail: str = "") -> None:
    item = {"name": name, "ok": ok, "detail": detail}
    results["steps"].append(item)
    status = "OK" if ok else "FAIL"
    print(f"[{status}] {name}: {detail}", flush=True)


def visible_text(page: Page) -> str:
    try:
        return page.evaluate(
            """() => {
              const bits = [];
              const take = (root) => {
                if (!root) return;
                for (const el of root.querySelectorAll('*')) {
                  const t = (el.innerText || el.getAttribute('aria-label') || '').trim();
                  if (t) bits.push(t);
                }
              };
              take(document);
              take(document.querySelector('flt-semantics-host'));
              take(document.querySelector('flutter-view'));
              return Array.from(new Set(bits)).join('\\n');
            }"""
        )
    except Exception as e:
        return f"<visible_text failed: {e}>"


def dump_semantics(page: Page) -> str:
    try:
        return page.evaluate(
            """() => {
              const host = document.querySelector('flt-semantics-host');
              if (!host) return 'NO_SEMANTICS_HOST';
              const nodes = [...host.querySelectorAll('*')].slice(0, 250);
              return nodes.map(el => {
                const label = el.getAttribute('aria-label') || el.getAttribute('flt-semantics-identifier') || '';
                const role = el.getAttribute('role') || el.tagName.toLowerCase();
                const text = (el.innerText || '').trim().slice(0, 120);
                return role + ' | ' + label + ' | ' + text;
              }).join('\\n');
            }"""
        )
    except Exception as e:
        return f"<dump failed: {e}>"


def click_label(page: Page, labels: list[str], timeout: int = 8000) -> str | None:
    for label in labels:
        loc = page.get_by_role("button", name=re.compile(label, re.I)).first
        try:
            loc.wait_for(state="visible", timeout=timeout)
            loc.click(timeout=timeout)
            return label
        except Exception:
            pass
        loc = page.get_by_label(re.compile(label, re.I)).first
        try:
            loc.wait_for(state="visible", timeout=1500)
            loc.click(timeout=1500)
            return label
        except Exception:
            pass
        loc = page.get_by_text(re.compile(rf"^{label}$", re.I)).first
        try:
            loc.wait_for(state="visible", timeout=1500)
            loc.click(timeout=1500)
            return label
        except Exception:
            pass
        loc = page.get_by_text(re.compile(label, re.I)).first
        try:
            loc.wait_for(state="visible", timeout=1500)
            loc.click(timeout=1500)
            return label
        except Exception:
            pass
    return None


def wait_for_any(page: Page, patterns: list[str], timeout_ms: int) -> str | None:
    deadline = time.time() + timeout_ms / 1000
    regexes = [re.compile(p, re.I | re.S) for p in patterns]
    last = ""
    while time.time() < deadline:
        last = visible_text(page)
        for rx in regexes:
            if rx.search(last):
                return rx.pattern
        page.wait_for_timeout(500)
    results["last_visible_text"] = last[-4000:]
    results["semantics_dump"] = dump_semantics(page)
    return None


def shot(page: Page, name: str) -> Path:
    path = OUT / f"web_{name}.png"
    page.screenshot(path=str(path), full_page=False)
    results["screenshots"].append(str(path))
    print(f"[SHOT] {path} ({path.stat().st_size} bytes)", flush=True)
    return path


def main() -> int:
    with sync_playwright() as p:
        browser = p.chromium.launch(
            headless=True,
            args=[
                "--disable-gpu",
                "--no-sandbox",
                "--disable-dev-shm-usage",
                "--lang=de-DE",
            ],
        )
        context = browser.new_context(
            viewport={"width": 1280, "height": 900},
            locale="de-DE",
            timezone_id="Europe/Berlin",
        )
        page = context.new_page()

        def on_console(msg):
            entry = {"type": msg.type, "text": msg.text}
            console_logs.append(entry)
            if msg.type in {"error", "warning"}:
                print(f"[console.{msg.type}] {msg.text}", flush=True)

        def on_page_error(exc):
            page_errors.append(str(exc))
            print(f"[pageerror] {exc}", flush=True)

        page.on("console", on_console)
        page.on("pageerror", on_page_error)

        page.goto(BASE, wait_until="domcontentloaded", timeout=60000)
        log_step("load", True, f"loaded {BASE} title={page.title()}")

        # Flutter bootstrap: flutter-view or canvas
        found_view = False
        for _ in range(60):
            found_view = page.evaluate(
                "() => !!(document.querySelector('flutter-view') || document.querySelector('flt-glass-pane') || document.querySelector('canvas'))"
            )
            if found_view:
                break
            page.wait_for_timeout(500)
        log_step("flutter_view", found_view, "flutter-view/canvas present" if found_view else "no flutter view")

        # Wait until the shell is up (tab labels or app title)
        shell = wait_for_any(
            page,
            [r"Meister", r"\bMasters\b", r"Quellen", r"Sources", r"Training", r"HEMA"],
            60000,
        )
        log_step("app_start", shell is not None, shell or "shell labels not found")
        shot(page, "boot")

        # Wait for sync to populate masters (or show empty/error)
        populated = wait_for_any(
            page,
            [
                r"Meyer",
                r"Liechtenauer",
                r"Ringeck",
                r"Joachim",
                r"Noch keine Meister",
                r"No masters",
                r"Synchronisation fehlgeschlagen",
                r"sync failed",
                r"nicht konfiguriert",
                r"not configured",
            ],
            120000,
        )
        text = visible_text(page)
        has_master = bool(re.search(r"Meyer|Liechtenauer|Ringeck|Joachim", text, re.I))
        empty = bool(re.search(r"Noch keine Meister|No masters", text, re.I))
        failed = bool(re.search(r"fehlgeschlagen|failed|nicht konfiguriert|not configured", text, re.I))
        log_step(
            "sync_data",
            has_master,
            f"match={populated} has_master={has_master} empty={empty} failed={failed}",
        )
        if empty and not has_master:
            clicked = click_label(page, [r"Synchronisieren", r"Sync", r"Refresh"])
            log_step("manual_sync_click", clicked is not None, clicked or "no sync button")
            populated2 = wait_for_any(page, [r"Meyer", r"Liechtenauer", r"Ringeck", r"Joachim"], 90000)
            text = visible_text(page)
            has_master = bool(re.search(r"Meyer|Liechtenauer|Ringeck|Joachim", text, re.I))
            log_step("sync_after_retry", has_master, populated2 or "still no masters")

        shot(page, "masters")

        # Open sources tab
        clicked = click_label(page, [r"Quellen / Techniken", r"Quellen", r"Sources / Techniques", r"Sources"])
        log_step("nav_sources", clicked is not None, clicked or "tab not found")
        page.wait_for_timeout(1500)
        sources_ready = wait_for_any(
            page,
            [r"Werke", r"Works", r"Techniken", r"Techniques", r"Fechtbuch", r"Meyer", r"Kunst des"],
            30000,
        )
        log_step("sources_content", sources_ready is not None, sources_ready or "no works/techniques")

        # Open a work — prefer a known Meyer title, otherwise first work-like text
        work_clicked = click_label(
            page,
            [
                r"Kunst des Fechtens",
                r"Gründtliche Beschreibung",
                r"Fechtbuch",
                r"Rothenburger",
            ],
            timeout=5000,
        )
        if not work_clicked:
            # click a list item under Werke if possible
            work_clicked = click_label(page, [r"Signatur", r"shelfmark", r"Passagen", r"Passages"], timeout=3000)
        log_step("open_work", work_clicked is not None, work_clicked or "no work clicked")
        page.wait_for_timeout(1500)
        work_detail = wait_for_any(
            page,
            [r"Passagen", r"Passages", r"Folio", r"Datierung", r"Dating", r"Signatur", r"Quelle und Lizenz", r"Source and license"],
            20000,
        )
        log_step("work_detail", work_detail is not None, work_detail or "work detail not recognized")
        shot(page, "work_detail")

        # Back to sources hub then open a technique, or go via techniques list
        # Prefer a named technique if already listed; otherwise use back + "Alle anzeigen"
        page.go_back(wait_until="domcontentloaded")
        page.wait_for_timeout(1200)
        # If we are not on sources, click the tab again
        if not re.search(r"Techniken|Techniques|Werke|Works", visible_text(page), re.I):
            click_label(page, [r"Quellen / Techniken", r"Quellen", r"Sources"])
            page.wait_for_timeout(1000)

        tech_clicked = click_label(
            page,
            [r"Zornhau", r"Oberhut", r"Kreutzhut", r"Krumphau", r"Scheitelhau"],
            timeout=5000,
        )
        if not tech_clicked:
            see_all = click_label(page, [r"Alle anzeigen", r"See all", r"View all"], timeout=4000)
            log_step("see_all_techniques", see_all is not None, see_all or "button missing")
            page.wait_for_timeout(1200)
            tech_clicked = click_label(
                page,
                [r"Zornhau", r"Oberhut", r"Kreutzhut", r"Krumphau", r"Scheitelhau"],
                timeout=8000,
            )
        log_step("open_technique", tech_clicked is not None, tech_clicked or "no technique clicked")
        page.wait_for_timeout(1500)
        tech_detail = wait_for_any(
            page,
            [
                r"Belegstellen",
                r"Citations",
                r"Quelle und Lizenz",
                r"Source and license",
                r"KI-generiert",
                r"AI-generated",
                r"Historischer Name",
                r"Historical name",
                r"Moderner Name",
                r"Modern name",
            ],
            20000,
        )
        text = visible_text(page)
        has_attr = bool(re.search(r"Quelle und Lizenz|Source and license|Urheber|License|Lizenz", text, re.I))
        has_ai = bool(re.search(r"KI-generiert|AI-generated|ungeprüft|unreviewed", text, re.I))
        log_step(
            "technique_detail",
            tech_detail is not None,
            f"match={tech_detail} attribution={has_attr} ai_label={has_ai}",
        )
        shot(page, "technique_detail")

        # Search zornhau
        search_clicked = click_label(page, [r"Suche", r"Search"], timeout=5000)
        if not search_clicked:
            # AppBar search icon may only have tooltip
            search_clicked = click_label(page, [r"Suchen", r"searchTitle"], timeout=2000)
        log_step("open_search", search_clicked is not None, search_clicked or "search button missing")
        page.wait_for_timeout(800)

        # Fill search field
        filled = False
        for sel in [
            page.get_by_role("textbox"),
            page.locator("input"),
            page.locator('input[type="text"]'),
            page.locator("textarea"),
        ]:
            try:
                sel.first.wait_for(state="visible", timeout=4000)
                sel.first.fill("zornhau")
                filled = True
                break
            except Exception:
                continue
        if not filled:
            # maybe a semantics text field
            try:
                page.get_by_label(re.compile(r"Suche|Search|Suchen", re.I)).first.fill("zornhau")
                filled = True
            except Exception:
                pass
        log_step("search_fill", filled, "typed zornhau" if filled else "no search field")
        # debounce 300ms + FTS
        hit = wait_for_any(
            page,
            [r"Zornhau", r"zornhau", r"Keine Treffer", r"No results"],
            20000,
        )
        text = visible_text(page)
        has_hits = bool(re.search(r"Zornhau", text, re.I)) and not bool(
            re.search(r"Keine Treffer für .*zornhau|No results for .*zornhau", text, re.I)
        )
        log_step("search_zornhau", has_hits, f"match={hit}")
        shot(page, "search")

        # Training tab: go back to shell if needed then click tab
        # Close search by back if there's a back button, else go to /training
        back = click_label(page, [r"Back", r"Zurück"], timeout=2000)
        if not back:
            page.goto(f"{BASE}/training", wait_until="domcontentloaded")
        else:
            page.wait_for_timeout(600)
            click_label(page, [r"Training"], timeout=5000)
        page.wait_for_timeout(1200)
        training_ready = wait_for_any(
            page,
            [r"Neue Einheit", r"New session", r"Training", r"Noch keine Trainingseinheiten", r"No training"],
            20000,
        )
        log_step("nav_training", training_ready is not None, training_ready or "training screen missing")

        created = False
        new_clicked = click_label(page, [r"Neue Einheit", r"New session", r"Create session", r"Einheit anlegen"], timeout=6000)
        log_step("open_create_session", new_clicked is not None, new_clicked or "FAB missing")
        if new_clicked:
            page.wait_for_timeout(800)
            title_filled = False
            # Two text fields: title and notes
            boxes = page.get_by_role("textbox")
            try:
                boxes.first.wait_for(state="visible", timeout=5000)
                count = boxes.count()
                boxes.nth(0).fill("Playwright-Testeinheit")
                if count > 1:
                    boxes.nth(1).fill("Automatisch angelegt im Web-Smoke-Test")
                title_filled = True
            except Exception as e:
                try:
                    page.get_by_label(re.compile(r"Titel|Title", re.I)).first.fill("Playwright-Testeinheit")
                    title_filled = True
                except Exception as e2:
                    results["create_fill_error"] = f"{e} / {e2}"
            log_step("fill_session", title_filled, "title set" if title_filled else "could not fill title")
            if title_filled:
                saved = click_label(page, [r"^Speichern$", r"^Save$"], timeout=5000)
                if not saved:
                    saved = click_label(page, [r"Speichern", r"Save"], timeout=3000)
                log_step("save_session", saved is not None, saved or "save missing")
                page.wait_for_timeout(1500)
                created = wait_for_any(page, [r"Playwright-Testeinheit"], 15000) is not None
        log_step("create_training_session", created, "session visible in list" if created else "session not visible")
        shot(page, "training")

        results["console"] = console_logs[-80:]
        results["page_errors"] = page_errors
        results["final_url"] = page.url
        results["final_text_excerpt"] = visible_text(page)[-2000:]
        REPORT.write_text(json.dumps(results, indent=2, ensure_ascii=False))
        print(f"Report written to {REPORT}", flush=True)
        context.close()
        browser.close()

    failed = [s for s in results["steps"] if not s["ok"]]
    print("==== SUMMARY ====", flush=True)
    for s in results["steps"]:
        print(f"  {'OK' if s['ok'] else 'FAIL'}  {s['name']}: {s['detail']}", flush=True)
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
