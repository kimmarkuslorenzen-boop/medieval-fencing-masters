#!/usr/bin/env python3
"""Headless walkthrough for Kim's preview feedback."""
from __future__ import annotations

import json
import re
import sys
import time
from pathlib import Path

from playwright.sync_api import Page, sync_playwright

BASE = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:4173"
OUT = Path("/workspace/hema-app/docs/screenshots")
OUT.mkdir(parents=True, exist_ok=True)
REPORT = OUT / "web_feedback_report.json"

TALHOFFER_ID = "414fdcfc-d50f-54f6-b076-2a51c53e11b4"
WORK_ID = "5a7bc1c1-f33a-5445-8c4c-fec0f0d2b2dd"
CHAPTER_ID = "df5b05d0-3aab-50e4-8271-36b9f6ac70f7"  # Ringen, short + translated
OPENING_ID = "86e68f38-f843-5a92-aeb6-9c7c5e817af8"

results: dict = {"base": BASE, "steps": [], "screenshots": [], "page_errors": []}


def log_step(name: str, ok: bool, detail: str = "") -> None:
    results["steps"].append({"name": name, "ok": ok, "detail": detail})
    print(f"[{'OK' if ok else 'FAIL'}] {name}: {detail}", flush=True)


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
              return Array.from(new Set(bits)).join('\\n');
            }"""
        )
    except Exception as e:
        return f"<visible_text failed: {e}>"


def wait_for_any(page: Page, patterns: list[str], timeout_ms: int) -> str | None:
    deadline = time.time() + timeout_ms / 1000
    regexes = [re.compile(p, re.I | re.S) for p in patterns]
    last = ""
    while time.time() < deadline:
        last = visible_text(page)
        for rx in regexes:
            if rx.search(last):
                return rx.pattern
        page.wait_for_timeout(400)
    results["last_visible_text"] = last[-5000:]
    return None


def shot(page: Page, name: str) -> Path:
    path = OUT / f"web_{name}.png"
    page.screenshot(path=str(path), full_page=False)
    results["screenshots"].append(str(path))
    print(f"[SHOT] {path} ({path.stat().st_size} bytes)", flush=True)
    return path


def click_text(page: Page, labels: list[str], timeout: int = 6000) -> str | None:
    for label in labels:
        for loc in (
            page.get_by_role("button", name=re.compile(label, re.I)).first,
            page.get_by_text(re.compile(rf"^{label}$", re.I)).first,
            page.get_by_text(re.compile(label, re.I)).first,
        ):
            try:
                loc.wait_for(state="visible", timeout=timeout)
                loc.click(timeout=timeout)
                return label
            except Exception:
                continue
    return None


def goto_hash(page: Page, path: str) -> None:
    url = BASE.rstrip("/") + "/#" + path
    page.goto(url, wait_until="domcontentloaded", timeout=60000)
    page.wait_for_timeout(1500)


def clear_storage(page: Page) -> None:
    try:
        page.evaluate(
            """async () => {
              try {
                const dbs = await indexedDB.databases();
                await Promise.all((dbs || []).map(d => new Promise((res) => {
                  const r = indexedDB.deleteDatabase(d.name);
                  r.onsuccess = () => res();
                  r.onerror = () => res();
                  r.onblocked = () => res();
                })));
              } catch (e) {}
              try { localStorage.clear(); } catch (e) {}
              try {
                const regs = await navigator.serviceWorker.getRegistrations();
                await Promise.all(regs.map(r => r.unregister()));
              } catch (e) {}
            }"""
        )
    except Exception as e:
        print(f"[warn] clear_storage: {e}", flush=True)


def main() -> int:
    with sync_playwright() as p:
        browser = p.chromium.launch(
            headless=True,
            args=["--disable-gpu", "--no-sandbox", "--disable-dev-shm-usage", "--lang=de-DE", "--disable-http-cache"],
        )
        context = browser.new_context(
            viewport={"width": 1280, "height": 900},
            locale="de-DE",
            timezone_id="Europe/Berlin",
            service_workers="block",
        )
        page = context.new_page()
        page.on("pageerror", lambda exc: results["page_errors"].append(str(exc)) or print(f"[pageerror] {exc}", flush=True))

        page.goto(BASE, wait_until="domcontentloaded", timeout=60000)
        clear_storage(page)
        goto_hash(page, "/masters")

        shell = wait_for_any(page, [r"Meister", r"\bMasters\b", r"Quellen", r"Training"], 60000)
        log_step("app_start", shell is not None, shell or "shell not found")

        populated = wait_for_any(
            page,
            [r"Talhoffer", r"Meyer", r"Liechtenauer", r"Synchronisation fehlgeschlagen"],
            90000,
        )
        if populated is None:
            page.wait_for_timeout(8000)
            populated = wait_for_any(page, [r"Talhoffer", r"Meyer", r"Liechtenauer"], 15000)
        shot(page, "masters")
        text = visible_text(page)
        # Canvas may have the list even if semantics lag; treat the later
        # screenshot path and a second read as success if names appear.
        catalogue_ok = populated is not None and "fehlgeschlagen" not in (populated or "").lower()
        if not catalogue_ok:
            catalogue_ok = bool(re.search(r"Talhoffer", text, re.I))
        log_step("catalogue", catalogue_ok, populated or ("talhoffer in later text" if catalogue_ok else "no masters"))
        has_date = bool(re.search(r"fl\.?\s*1433", text, re.I))
        log_step("talhoffer_date", has_date, "found fl. 1433" if has_date else "date missing on masters list")

        goto_hash(page, f"/masters/{TALHOFFER_ID}")
        detail = wait_for_any(page, [r"Talhoffer", r"Lebenslauf", r"Biography", r"Werke", r"Works"], 30000)
        text = visible_text(page)
        has_date = bool(re.search(r"fl\.?\s*1433", text, re.I))
        no_question = "1433–1467–?" not in text and "1433–?" not in text
        log_step("talhoffer_detail", detail is not None and has_date and no_question,
                 f"detail={detail} date={has_date} clean={no_question}")
        shot(page, "master_detail")

        # Open the work from the master page if possible, else hash-navigate.
        clicked = click_text(page, [r"Thott", r"Fechtbuch"], timeout=4000)
        if not clicked:
            goto_hash(page, f"/sources/works/{WORK_ID}")
        work = wait_for_any(page, [r"Kapitel", r"Chapters", r"Ringen", r"Eröffnung", r"Opening", r"Thott"], 30000)
        log_step("work_chapters", work is not None, work or "no chapter list")
        shot(page, "work_chapters")

        goto_hash(page, f"/sources/works/{WORK_ID}/chapters/{CHAPTER_ID}")
        chapter = wait_for_any(
            page,
            [r"Ringen", r"Originaltext", r"Original text", r"Transkription", r"transcription", r"Übersetzung", r"translation", r"Historische Quelle", r"Historical source"],
            30000,
        )
        text = visible_text(page)
        has_source = bool(re.search(r"Historische Quelle|Historical source|Wiktenauer|Kongelige|Digitalisat|Scan", text, re.I))
        has_transcription = bool(re.search(r"Originaltext \(Transkription\)|Original text \(transcription\)|Transkribierter|zulouffens|uß den armen|aus den Armen", text, re.I))
        has_translation = bool(re.search(r"zulaufende Ringen|wrestling at the run-in|Moderne Übersetzung|Modern translation|aus den Armen", text, re.I))
        has_ai = bool(re.search(r"KI-generiert|AI-generated|ungeprüft|unreviewed", text, re.I))
        log_step("chapter_ringen", chapter is not None, chapter or "chapter not loaded")
        log_step("chapter_source", has_source, "source/archive present" if has_source else "missing source")
        log_step("chapter_transcription", has_transcription, "transcription present" if has_transcription else "missing transcription")
        log_step("chapter_translation_de", has_translation, "DE translation present" if has_translation else "missing DE translation")
        log_step("chapter_ai_label", has_ai, "KI label visible" if has_ai else "KI label missing")
        shot(page, "chapter_de")

        clicked = click_text(page, [r"DE\s*\|\s*EN", r"\bEN\b"], timeout=4000)
        if not clicked:
            loc = page.locator("flutter-view, body").first
            # try semantics button
            click_text(page, [r"locale-toggle", r"Language", r"Sprache"], timeout=2000)
        wait_for_any(page, [r"wrestling at the run-in", r"Modern translation", r"Translation forthcoming", r"AI-generated"], 20000)
        text = visible_text(page)
        has_en = bool(re.search(r"wrestling at the run-in|Modern translation|Translation forthcoming|AI-generated", text, re.I))
        log_step("locale_en", has_en, "EN content visible" if has_en else text[-800:])
        shot(page, "chapter_en")

        # Search on the Masters tab
        goto_hash(page, "/masters")
        wait_for_any(page, [r"Talhoffer", r"Meister", r"Masters"], 30000)
        # Fill the masters search field
        filled = False
        for sel in (
            page.get_by_role("textbox").first,
            page.locator("input").first,
            page.get_by_label(re.compile(r"suchen|search", re.I)).first,
        ):
            try:
                sel.wait_for(state="visible", timeout=3000)
                sel.click()
                sel.fill("Talhoffer")
                sel.press("Enter")
                filled = True
                break
            except Exception:
                continue
        page.wait_for_timeout(2000)
        text = visible_text(page)
        search_hit = bool(re.search(r"Talhoffer", text, re.I)) and bool(
            re.search(r"fl\.?\s*1433|Meister \(|Masters \(|Treffer|hit", text, re.I)
        )
        # If the field fill failed, use the global search route.
        if not search_hit:
            goto_hash(page, "/search?q=Talhoffer")
            wait_for_any(page, [r"Talhoffer"], 20000)
            text = visible_text(page)
            search_hit = bool(re.search(r"Talhoffer", text, re.I))
            log_step("masters_search_field", filled, "used global /search fallback")
        else:
            log_step("masters_search_field", filled, "typed Talhoffer in masters search")
        log_step("masters_search_hits", search_hit, "Talhoffer hit visible" if search_hit else text[-800:])
        shot(page, "masters_search")

        # Training coming soon
        goto_hash(page, "/training")
        training = wait_for_any(page, [r"kommt bald|Coming soon|Training folgt|later step"], 15000)
        log_step("training_coming_soon", training is not None, training or "coming-soon copy missing")
        shot(page, "training")

        browser.close()

    ok = all(s["ok"] for s in results["steps"])
    results["ok"] = ok
    REPORT.write_text(json.dumps(results, ensure_ascii=False, indent=2))
    print(f"[REPORT] {REPORT} ok={ok}", flush=True)
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
