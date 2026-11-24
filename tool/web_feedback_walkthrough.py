#!/usr/bin/env python3
"""Headless walkthrough for Kim's preview feedback."""
from __future__ import annotations

import json
import subprocess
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
MEYER_ID = "5574c7f2-6646-5ae8-9ec3-b74fd3cefaf9"
MEYER_WORK_ID = "27f48f2f-1082-5f8a-b261-53d91cce8990"
OCHS_CHAPTER_ID = "de7c8057-b9bc-518d-a822-fef418ca5c49"
PFLUG_CHAPTER_ID = "25403126-b760-5b80-afb1-685c30732482"
TAG_CHAPTER_ID = "9664bf52-7770-5cdc-a55c-e1afc2619d0a"
LANGORT_CHAPTER_ID = "5f5fd86f-a59a-5667-8a0e-7fb6c288173c"
EINHORN_CHAPTER_ID = "fc741a8c-28b5-59c7-9414-8cbd916ff09f"
KRUMPHAU_CHAPTER_ID = "24deb669-9325-5aa1-bc20-c0e70638ad30"
ZWERCHHAU_CHAPTER_ID = "166559a7-bcdc-5aca-8efe-e932a194c71b"
KRONHAU_CHAPTER_ID = "88c31042-79d8-5903-8028-1d2d58013f50"
WECHSEL_CHAPTER_ID = "dd75496c-50bc-54a2-8256-4b1dfbeefd33"
NEBENHUT_CHAPTER_ID = "9bfe50f5-c8cd-52a2-adae-99252db0ebcb"
EISENPORT_CHAPTER_ID = "821e6919-24d5-5bb8-bd82-7bf0f69083da"
HUTEN_CHAPTER_ID = "d69e88a5-0be9-5253-93af-de357394c7ff"
LONGSWORD_CHAPTER_ID = "fa46b54e-6178-5e17-b0b5-5ae86f182bfb"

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



def visit_meyer_chapter(
    page: Page,
    slug: str,
    chapter_id: str,
    title_pats: list[str],
    figure_pats: list[str] | None = None,
) -> str:
    page.set_viewport_size({"width": 1280, "height": 2800})
    goto_hash(page, f"/sources/works/{MEYER_WORK_ID}/chapters/{chapter_id}")
    hit = wait_for_any(page, title_pats + [r"Originaltext", r"Transkription", r"Original text"], 30000)
    page.wait_for_timeout(2500)
    # Capture the top of the chapter first so plates above the fold are not scrolled away.
    path = shot(page, f"chapter_{slug}")
    text = combined_text(page, path)
    if figure_pats and not any(re.search(pat, text, re.I) for pat in figure_pats):
        scroll_down(page, ticks=4, delta=900)
        page.wait_for_timeout(1200)
        path = shot(page, f"chapter_{slug}")
        text = combined_text(page, path)
    log_step(f"chapter_{slug}", hit is not None, hit or f"{slug} chapter not loaded")
    if figure_pats:
        has_fig = any(re.search(pat, text, re.I) for pat in figure_pats)
        has_attr = bool(re.search(
            r"gemeinfrei|public domain|Bayerische Staatsbibliothek|digitale-sammlungen|Scan der|Scan from",
            text, re.I,
        ))
        try:
            img_count = page.evaluate("() => document.querySelectorAll('img').length")
        except Exception:
            img_count = 0
        # Also accept in-text letter references when the caption OCR misses "Figur X".
        has_text_ref = bool(re.search(r"(Figur|Figure|Buchstaben)[^\n]{0,40}\b[A-H]\b", text, re.I))
        log_step(
            f"chapter_{slug}_figure",
            has_fig,
            f"figure={has_fig} attr={has_attr} imgs={img_count} text_ref={has_text_ref}",
        )
    return text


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


def ocr_shot(path: Path) -> str:
    try:
        r = subprocess.run(
            ["tesseract", str(path), "stdout", "-l", "deu+eng"],
            capture_output=True,
            text=True,
            timeout=45,
        )
        return r.stdout or ""
    except Exception as e:
        print(f"[warn] ocr failed: {e}", flush=True)
        return ""


def combined_text(page: Page, shot_path: Path | None = None) -> str:
    bits = [visible_text(page)]
    if shot_path and shot_path.exists():
        bits.append(ocr_shot(shot_path))
    return "\n".join(bits)


def nudge_semantics(page: Page) -> None:
    """Click the Flutter view and tab so CanvasKit may populate semantics."""
    try:
        loc = page.locator("flutter-view, flt-glass-pane, body").first
        loc.click(position={"x": 24, "y": 24}, timeout=3000)
    except Exception:
        pass
    try:
        page.keyboard.press("Tab")
        page.wait_for_timeout(300)
        page.keyboard.press("Tab")
    except Exception:
        pass
    page.wait_for_timeout(500)


def scroll_down(page: Page, ticks: int = 8, delta: int = 900) -> None:
    for _ in range(ticks):
        try:
            page.mouse.wheel(0, delta)
        except Exception:
            pass
        try:
            page.keyboard.press("PageDown")
        except Exception:
            pass
        page.wait_for_timeout(350)


def switch_locale(page: Page, target: str) -> None:
    """target is 'DE' or 'EN'."""
    if target.upper() == "EN":
        labels = [r"DE\s*\|\s*EN", r"\bEN\b"]
    else:
        labels = [r"EN\s*\|\s*DE", r"\bDE\b"]
    if click_text(page, labels, timeout=4000):
        return
    click_text(page, [r"locale-toggle", r"Language", r"Sprache"], timeout=2000)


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

        nudge_semantics(page)
        populated = wait_for_any(
            page,
            [r"Talhoffer", r"Meyer", r"Liechtenauer", r"Synchronisation fehlgeschlagen"],
            90000,
        )
        if populated is None:
            nudge_semantics(page)
            page.wait_for_timeout(8000)
            populated = wait_for_any(page, [r"Talhoffer", r"Meyer", r"Liechtenauer"], 20000)
        masters_shot = shot(page, "masters")
        text = combined_text(page, masters_shot)
        catalogue_ok = bool(re.search(r"Talhoffer", text, re.I)) and "fehlgeschlagen" not in text.lower()
        has_date = bool(re.search(r"fl\.?\s*1433", text, re.I))
        log_step("catalogue", catalogue_ok, populated or ("Talhoffer visible" if catalogue_ok else "no masters"))
        log_step("talhoffer_date", has_date, "found fl. 1433" if has_date else "date missing on masters list")

        goto_hash(page, f"/masters/{TALHOFFER_ID}")
        detail = wait_for_any(page, [r"Talhoffer", r"Lebenslauf", r"Biography"], 30000)
        chapters_hit = wait_for_any(
            page,
            [r"Ringen", r"Eröffnung", r"Opening", r"Bellifortis", r"Anonymes Gedicht", r"Hie Lert"],
            45000,
        )
        if chapters_hit is None:
            page.wait_for_timeout(8000)
            chapters_hit = wait_for_any(page, [r"Ringen", r"Bellifortis", r"Anonymes Gedicht"], 15000)
        master_shot = shot(page, "master_detail")
        text = combined_text(page, master_shot)
        has_date = bool(re.search(r"fl\.?\s*1433", text, re.I))
        no_question = "1433–1467–?" not in text and "1433–?" not in text
        chapters_on_master = chapters_hit is not None or bool(re.search(r"Ringen|Eröffnung|Opening|Hie Lert|Bellifortis|Anonymes Gedicht", text, re.I))
        log_step("talhoffer_detail", detail is not None and has_date and no_question,
                 f"detail={detail} date={has_date} clean={no_question}")
        log_step("talhoffer_chapters_on_master", chapters_on_master,
                 "chapters visible on master page" if chapters_on_master else "chapters missing on master page")

        # Deep link to the work page remains valid, even though the main UI skips the works hop.
        goto_hash(page, f"/sources/works/{WORK_ID}")
        work = wait_for_any(page, [r"Kapitel", r"Chapters", r"Ringen", r"Eröffnung", r"Opening", r"Thott"], 30000)
        log_step("work_deeplink", work is not None, work or "work deep link failed")
        shot(page, "work_chapters")

        goto_hash(page, f"/sources/works/{WORK_ID}/chapters/{CHAPTER_ID}")
        chapter = wait_for_any(
            page,
            [r"Ringen", r"Originaltext", r"Original text", r"Transkription", r"transcription", r"Übersetzung", r"translation"],
            30000,
        )
        log_step("chapter_ringen", chapter is not None, chapter or "chapter not loaded")
        chapter_de_shot = shot(page, "chapter_de")
        text = combined_text(page, chapter_de_shot)
        has_wiktenauer = bool(re.search(r"Wiktenauer", text, re.I))
        has_transcription = bool(re.search(r"Originaltext \(Transkription\)|Original text \(transcription\)|zulouffens|uß den armen|aus den Armen", text, re.I))
        has_translation = bool(re.search(r"zulaufende Ringen|wrestling at the run-in|Moderne Übersetzung|Modern translation|aus den Armen", text, re.I))
        has_ai = bool(re.search(r"KI-generiert|AI-generated|ungeprüft|unreviewed", text, re.I))
        has_archive_box = bool(re.search(r"Historische Quellen|Historical Sources", text, re.I))
        log_step("chapter_wiktenauer", has_wiktenauer, "Wiktenauer present" if has_wiktenauer else "Wiktenauer missing")
        log_step("chapter_no_archive_box", not has_archive_box, "archive box removed" if not has_archive_box else "archive box still visible")
        log_step("chapter_transcription", has_transcription, "transcription present" if has_transcription else "missing transcription")
        log_step("chapter_translation_de", has_translation, "DE translation present" if has_translation else "missing DE translation")
        log_step("chapter_ai_label", has_ai, "KI label visible" if has_ai else "KI label missing")


        clicked = click_text(page, [r"DE\s*\|\s*EN", r"\bEN\b"], timeout=4000)
        if not clicked:
            click_text(page, [r"locale-toggle", r"Language", r"Sprache"], timeout=2000)
        wait_for_any(page, [r"wrestling at the run-in", r"Modern translation", r"Translation forthcoming", r"AI-generated"], 20000)
        chapter_en_shot = shot(page, "chapter_en")
        text = combined_text(page, chapter_en_shot)
        has_en = bool(re.search(r"wrestling at the run-in|Modern translation|Translation forthcoming|AI-generated", text, re.I))
        log_step("locale_en", has_en, "EN content visible" if has_en else text[-800:])

        # Back to German before the Meyer path.
        switch_locale(page, "DE")
        wait_for_any(page, [r"Meister", r"Originaltext", r"Moderne Übersetzung", r"Quellen"], 15000)

        # Meyer: master page shows chapters; Ochs has plates + AI translation.
        goto_hash(page, f"/masters/{MEYER_ID}")
        meyer = wait_for_any(page, [r"Joachim Meyer", r"Meyer"], 30000)
        chapters_hit = wait_for_any(
            page,
            [r"\bOchs\b", r"Inhalt des ersten Buchs", r"Langschwert", r"Von dem Manne", r"Vorgeschlagen"],
            45000,
        )
        if chapters_hit is None:
            scroll_down(page, ticks=4, delta=600)
            chapters_hit = wait_for_any(page, [r"\bOchs\b", r"Inhalt des ersten Buchs", r"Langschwert"], 15000)
        text = visible_text(page)
        meyer_chapters = chapters_hit is not None or bool(re.search(r"\bOchs\b|Inhalt des ersten Buchs|Von dem Manne", text, re.I))
        log_step("meyer_detail", meyer is not None, meyer or "meyer master not loaded")
        log_step("meyer_chapters_on_master", meyer_chapters,
                 "chapters visible on Meyer page" if meyer_chapters else "chapters missing on Meyer page")
        shot(page, "meyer_detail")

        # Always hash-navigate so we don't miss a still-loading chapter list.
        # Tall viewport so translation + plates appear without relying on CanvasKit wheel-scroll.
        page.set_viewport_size({"width": 1280, "height": 2800})
        goto_hash(page, f"/sources/works/{MEYER_WORK_ID}/chapters/{OCHS_CHAPTER_ID}")
        ochs = wait_for_any(
            page,
            [r"Ochs", r"Ox", r"1\.6v", r"Originaltext", r"Original text", r"Transkription"],
            30000,
        )
        page.wait_for_timeout(2500)
        click_text(page, [r"Ochs"], timeout=1500)
        scroll_down(page, ticks=6, delta=1200)
        page.wait_for_timeout(2000)
        ochs_de_shot = shot(page, "chapter_ochs_de")
        text = combined_text(page, ochs_de_shot)
        has_ochs_tr = bool(re.search(r"Der obere Teil des Mannes wird dem Ochsen zugeteilt|Hut des Ochsens", text, re.I))
        has_ochs_ai = bool(re.search(r"KI-generiert|AI-generated|ungeprüft|unreviewed", text, re.I))
        has_figure = bool(re.search(r"Figur B|Figure B|Figur C|Figure C", text, re.I))
        has_image_attr = bool(re.search(r"gemeinfrei|public domain|Bayerische Staatsbibliothek|digitale-sammlungen|Scan der|Scan from", text, re.I))
        img_count = 0
        try:
            img_count = page.evaluate("() => document.querySelectorAll('img').length")
        except Exception:
            img_count = 0
        has_image = has_figure or has_image_attr or img_count > 0
        log_step("chapter_ochs", ochs is not None, ochs or "Ochs chapter not loaded")
        log_step("chapter_ochs_translation_de", has_ochs_tr, "Ochs DE translation present" if has_ochs_tr else "Ochs DE translation missing")
        log_step("chapter_ochs_ai_label", has_ochs_ai, "Ochs KI label visible" if has_ochs_ai else "Ochs KI label missing")
        log_step("chapter_ochs_image", has_image,
                 f"figure={has_figure} attr={has_image_attr} imgs={img_count}")

        switch_locale(page, "EN")
        wait_for_any(page, [r"Ox", r"Original text", r"Modern translation", r"upper part of the man"], 25000)
        page.wait_for_timeout(2000)
        scroll_down(page, ticks=6, delta=1200)
        ochs_en_shot = shot(page, "chapter_ochs_en")
        text = combined_text(page, ochs_en_shot)
        has_ochs_en = bool(re.search(r"upper part of the man is assigned to the Ox|Ox guard|letter B|AI-generated|Modern translation", text, re.I))
        log_step("chapter_ochs_en", has_ochs_en, "Ochs EN translation present" if has_ochs_en else text[-800:])

        # Back to German, then the finer chapter tree and newly linked figures.
        switch_locale(page, "DE")
        page.set_viewport_size({"width": 1280, "height": 1600})
        goto_hash(page, f"/sources/works/{MEYER_WORK_ID}")
        work_hit = wait_for_any(page, [r"Langschwert", r"Gründtliche Beschreibung", r"Erstes Buch", r"Vorrede", r"Kapitel"], 45000)
        if work_hit is None:
            scroll_down(page, ticks=6, delta=700)
            work_hit = wait_for_any(page, [r"Langschwert", r"Erstes Buch", r"Vorrede"], 15000)
        log_step("meyer_work", work_hit is not None, work_hit or "Meyer work page not loaded")
        shot(page, "meyer_work")
        clicked_ls = click_text(page, [r"Langschwert", r"Erstes Buch", r"Longsword"], timeout=5000)
        page.wait_for_timeout(1000)
        if not click_text(page, [r"Von den Legern oder Huten", r"Von den Huten", r"\bHuten\b", r"On the postures"], timeout=4000):
            goto_hash(page, f"/sources/works/{MEYER_WORK_ID}/chapters/{HUTEN_CHAPTER_ID}")
        huten_tree = wait_for_any(page, [r"\bPflug\b", r"\bOchs\b", r"Langort", r"Nebenhut", r"Eisenport", r"Unterkapitel", r"Subchapters"], 20000)
        if huten_tree is None:
            goto_hash(page, f"/sources/works/{MEYER_WORK_ID}/chapters/{HUTEN_CHAPTER_ID}")
            huten_tree = wait_for_any(page, [r"\bPflug\b", r"\bOchs\b", r"Langort", r"Nebenhut", r"Eisenport"], 20000)
        tree_shot = shot(page, "huten_tree")
        tree_text = combined_text(page, tree_shot)
        tree_ok = bool(re.search(r"Pflug", tree_text, re.I)) and bool(
            re.search(r"Tag|Olber|Langort|Wechsel|Nebenhut|Eisenport|Ochs", tree_text, re.I)
        )
        log_step(
            "huten_tree",
            tree_ok or huten_tree is not None,
            f"clicked_ls={clicked_ls} hit={huten_tree}",
        )

        visit_meyer_chapter(page, "pflug", PFLUG_CHAPTER_ID, [r"\bPflug\b", r"\bPlow\b"], [r"Figur B", r"Figure B"])
        visit_meyer_chapter(page, "tag", TAG_CHAPTER_ID, [r"Vom Tag", r"\bTag\b", r"From the Roof"], [r"Figur C", r"Figure C"])
        visit_meyer_chapter(page, "langort", LANGORT_CHAPTER_ID, [r"Langort", r"Longpoint"], [r"Figur A", r"Figure A"])
        visit_meyer_chapter(page, "einhorn", EINHORN_CHAPTER_ID, [r"Einhorn", r"Unicorn"], [r"Figur E", r"Figure E"])
        visit_meyer_chapter(page, "krumphau", KRUMPHAU_CHAPTER_ID, [r"Krumphau", r"Crooked cut"])
        # Figur H sits on the Zwerchhau/Windhau plate (p102), now its own chapter after the split.
        visit_meyer_chapter(page, "zwerchhau", ZWERCHHAU_CHAPTER_ID, [r"Zwerchhau", r"Überzwerch", r"Thwart"], [r"Figur H", r"Figure H"])
        visit_meyer_chapter(page, "kronhau", KRONHAU_CHAPTER_ID, [r"Kronhau", r"Crown cut"])
        visit_meyer_chapter(page, "wechsel", WECHSEL_CHAPTER_ID, [r"Wechsel", r"Changer"], [r"Figur F", r"Figure F"])
        visit_meyer_chapter(page, "nebenhut", NEBENHUT_CHAPTER_ID, [r"Nebenhut", r"Side Guard", r"Side guard"])
        visit_meyer_chapter(page, "eisenport", EISENPORT_CHAPTER_ID, [r"Eisenport", r"Iron Gate"], [r"Figur F", r"Figure F"])

        page.set_viewport_size({"width": 1280, "height": 900})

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
