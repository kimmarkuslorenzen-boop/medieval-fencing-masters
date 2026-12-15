Screenshots and the live sync_report.json are written here by tests.

Web-Smoke (Playwright, November 2026):

- `web_masters.png` – Meister-Tab nach dem Sync
- `web_work_detail.png` – Werkdetail (Meyer) mit Attribution und Digitalisaten
- `web_technique_detail.png` – Technik „Zornhauw“ mit KI-Label, Quelle/Lizenz und Belegstellen
- `web_search.png` – Suche nach „zornhau“
- `web_training.png` – angelegte Trainingseinheit

Abnahme DL-12/14/15/16 + Coburg (Playwright gegen Web-Release-Build, 2. Dez. 2026):

- `web_first_start_spinner.png` – Erststart: Spinner „Katalog wird geladen … 16/22“ statt „Noch keine Meister“
- `web_import_export_sheet.png` – Importieren/Exportieren über den Button in der Bücher-Leiste
- `web_import_done.png` – Ergebnis-Hinweis nach JSON-Import (neu/aktualisiert/übersprungen)
- `web_search_own_master.png` – eigener Meister + eigenes Kapitel in der Suche mit Badge „Eigene Quelle“
- `web_favorites_masters_top.png` – Favorit (Talhoffer) steht oben in der Meisterliste
- `web_favorites_techniques_top.png` – Gruppe „★ Favoriten“ oben in der Technikliste
- `web_chapters_collapsed_talhoffer.png` – Talhoffer-Detail: Kapitel standardmäßig eingeklappt
- `web_coburg_no_fechtbuch_chapters.png` – Coburg Hz.014: keine „Fechtbuch“-Kapitel, „Texte ohne Kapitel · 80 Passagen“
- `web_coburg_passages.png` – die 80 Passagen direkt unter dem Werk
- `web_account_import_export.png` – Konto: Bereich „Daten · Importieren / Exportieren“

Trainingsordner, Blöcke, Import/Export (Playwright gegen Web-Release-Build, 3. Dez. 2026; Daten im Browser angelegt, Foto ist ein generiertes Beispielbild):

- `web_training_00_folder_list_empty.png` – Training-Tab ohne Ordner
- `web_training_01_folder_list.png` – Ordnerliste: eigene Ordner, importierter Ordner mit Badge „Importiert“, übernommene Kopie (3), letzte Session
- `web_training_02_plus_folder_picker.png` – Plus an einer Technik: Ordnerauswahl, „Neuer Ordner“ oben, zuletzt genutzt zuerst
- `web_training_03_chapter_checklist.png` – Plus am Kapitel „Fünf Meisterhaue“: alle Techniken angehakt, eine abgewählt
- `web_training_04_folder_with_blocks.png` – Ordner mit 5 Technik-Blöcken (Quelle/Lizenz, KI-Label) und freiem Block „Ohne Technik“ mit eigenem Foto (Schloss = privat)
- `web_training_05_session_from_folder.png` – Session aus dem Ordner in gespeicherter Reihenfolge, Fortschrittsbalken
- `web_training_06_export_confirm.png` – Export-Übersicht: Zählung, Attributionshinweis, Scans nicht enthalten, eigene Bilder standardmäßig aus, Absender
- `web_training_07a_import_preview.png` – Import-Vorschau vor dem Anlegen
- `web_training_07_import_view_placeholder.png` – importierter Ordner: Banner „Importiert von …“, schreibgeschützt, Platzhalter „Nicht im Katalog“
- `web_training_08_adopted.png` – nach „Übernehmen in meine Ordner“: eigene, editierbare Kopie

Split chapters, Plus on passages, and Talhoffer 1467 (7 Dec 2026, local web release build against the live catalog):

- `web_split_work_tree.png`: Hans von Speyer, the work tree. It is lazy; groups show "N Einträge".
- `web_split_group_start.png`: group "Bogen zwifach" with **Lesen ab 85r** and its page entries 85r, 85v, 85v · 2, …
- `web_split_page_nav.png`: page "85v · 2"; the reader bar shows ‹, "85v · 2 · 3/7" and ›.
- `web_split_jump_list.png`: jump list "Seiten dieser Gruppe · Bogen zwifach".
- `web_split_next_page.png`: after "Nächste Seite", page 86r at 4/7.
- `web_passage_plus_card.png`: passage card with the Plus next to the folio.
- `web_passage_plus_picker.png`: folder picker after Plus on a passage.
- `web_passage_plus_added.png`: snackbar "1 Block zu „Seiten-Training“ hinzugefügt".
- `web_passage_plus_chapter_checklist.png`: Plus on a chapter without techniques (Talhoffer 1467, Langes Schwert). All 67 pages are checked and each can be unchecked.
- `web_passage_plus_folder.png`: folder with passage blocks (book icon, "Seite/Abschnitt", source and licence).
- `web_passage_plus_block_detail.png`: passage block with **Seite im Reader öffnen**.
- `web_talhoffer1467_work.png`: Cod.icon. 394a has only the group "Langes Schwert (fol. 2r–35r)", 67 entries.
- `web_talhoffer1467_group.png`: the group with its plates.
- `web_talhoffer1467_plate_2r.png`: plate 2r, image only. There is no transcription block and no "Übersetzung folgt"; the attribution reads BSB, PDM 1.0.
- `web_talhoffer1467_plate_2r_scan.png`: the BSB scan of fol. 2r.

Training: nested folders, reorder, rename, delete (8 Dec 2026, local web release build against the live catalog):

- `web_training_overview_tree.png`: folder overview with subfolders indented; "1 Block · 6 insgesamt · 2 Unterordner" on the parent.
- `web_training_all_blocks.png`: "Alle Blöcke" view, grouped by folder path.
- `web_training_parent_view.png`: parent folder with "Unterordner", its own block and (below) "Aus Unterordnern" grouped by subfolder.
- `web_training_parent_view_nested.png`: the same page scrolled down.
- `web_training_reorder_before.png`, `web_training_reorder_dragging.png`, `web_training_reorder_after.png`: dragging the first block by its handle below the second; the order is saved.
- `web_training_rename_dialog.png`: rename dialog (pencil icon in the app bar, or ⋮ on a folder in the list).
- `web_training_delete_dialog.png`: delete dialog for a folder with content: Abbrechen / Inhalt verschieben nach … / Alles löschen.


Fiore dei Liberi und Getty-Faksimile (9 Dec 2026, local web release build against the live catalog):

- `web_fiore_masters.png`: Bücher-Tab with "Fiore dei Liberi · Italienische Schule" and its source line.
- `web_fiore_master.png`: master view with biography (Wiktenauer, CC BY-SA 4.0), the four manuscripts (BnF and Morgan have no chapters, link-only) and the Getty chapters.
- `web_fiore_work_tree.png`: work tree of Ms. Ludwig XV 13 with the "Digitalisat" card (92 pages, CC0 1.0, source) and 13 chapters.
- `web_fiore_chapter.png`: chapter "Dolch (9r – 18v, 38r – 38v)": 22 facsimile pages, source and licence above the strip; the chapter has no text yet.
- `web_fiore_getty_image.png`: folio 9r enlarged, with Getty attribution, "Lizenz: CC0 1.0" and links to licence and source.

Training, Plus und ⋮-Menü (10 Dec 2026, local web release build against the live catalog):

- `web_training2_01_overview_menu.png`: overview (top level) with the ⋮ menu of a folder: Umbenennen, Löschen, Nach oben, Nach unten, In anderen Ordner verschieben … ("Nach oben" greyed out for the first entry).
- `web_training2_02_technique_menu.png`: the same ⋮ menu on a technique block inside a folder.
- `web_training2_03_plus_doppelrundstreich.png`: technique page "Doppel-Rundstreich" with "Zum Trainingsordner hinzufügen" (+) first in the top bar.
- `web_training2_04_plus_fiore_master.png`: Fiore dei Liberi (master) with the same + at the top.
- `web_training2_04b_plus_fiore_chapters.png`: tapping it lists the 13 Getty chapters, all checked; each becomes one block with source and licence.
- `web_training2_05_after_new_folder.png`: overview right after "Neuer Ordner": the new folder is in the list, the view stays on the overview.

Version 1.0 „Medieval Fencing Masters“ (Playwright gegen Web-Release-Build, Handy-Format 412×892, 14. Dez. 2026):

- `v1_0_01_start_splash.png` – Start-Splash mit Icon auf dunklem Grund und „MEDIEVAL FENCING MASTERS“
- `v1_0_01b_start_app.png` – Startseite Bücher (Kontosymbol ausgeblendet)
- `v1_0_02_training_fabs.png` – Training mit „Neuer Ordner“ unten an der FAB-Position
- `v1_0_02b_training_folder_session.png` – importierter Ordner mit „Session starten“ unten
- `v1_0_03_chapter_arrows.png` – Kapitel-Reader „85v“ mit den tiefer sitzenden Pfeilen ‹ ›
- `v1_0_04_export_selection.png` – Export eigener Inhalte mit Häkchen
- `v1_0_05_import_overview.png` – Import-Übersicht eigener Inhalte (Anzahlen, Meisternamen)
- `v1_0_05b_training_import_overview.png` – Training-Import-Übersicht mit Häkchen je Ordner und Trainingsverlauf
- `v1_0_06_pose_editor.png` – Pose-Editor im Vollbild mit „Speichern“
- `v1_0_06b_pose_editor_panel.png` – Pose-Editor mit aufgeklapptem Einstellungs-Panel
- `v1_0_07_pose_saved_technique.png` – gespeicherte Pose als privates Bild unter der Technik
- `v1_0_08_about_version.png` – Über die App mit „Version 1.0“

Version 1.01 (Playwright gegen Web-Release-Build, 412×892, 14. Dez. 2026):

- `v1_01_01a_delete_immediately_gone.png` – ✕ auf dem Pose-Bild: sofort weg, die beiden anderen bleiben
- `v1_01_01b_delete_still_gone_after_wait.png` – 2,5 s später unverändert
- `v1_01_01c_delete_persists_after_reload.png` – nach Neuladen weiterhin gelöscht
- `v1_01_02_imported_folder_images_visible.png` – importierter Ordner: mitexportierte Bilder sichtbar
- `v1_01_03_imported_block_pose_button_new_label.png` – importierter Block: „Bild hinzufügen“, „Pose“, neue Beschriftung, Bilder mit ✎/✕
- `v1_01_04_import_overview_images.png` – Import-Übersicht mit „Eigene Bilder und Posen (4)“
- `v1_01_05_imported_technique_block_pose_button.png` – importierter Technik-Block mit Pose-Button und Pose-Bild
- `v1_01_06_about_version_1_01.png` – Über die App: „Version 1.01“

Version 1.02 (Web-Release-Build, 412×915, 15. Dez. 2026):

- `v1_02_02_topbar_menu_open.png` – Menü ⋮ oben: Hilfe, Spenden, Kontakt & Anregungen
- `v1_02_03_help_overview.png` – Hilfe & Anleitung, Übersicht der Abschnitte
- `v1_02_04_help_section_images.png` – aufgeklappter Abschnitt „Eigene Bilder und Posen“
- `v1_02_05_about_version_1_02.png` – Über die App: „Version 1.02 (Build 4)“
