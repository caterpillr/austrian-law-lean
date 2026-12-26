# Bericht: Menü und Suche der Webseite, 26. 12. 2026

Anlass: Ein Baumtest mit 30 Aufgaben in vier von KI gespielten Rollen. Mit dem alten Menü war der erste Klick in 84 von 120
Fällen richtig, mit der neuen Gliederung in 107. Das ersetzt keinen Test mit Menschen.

## Was sich ändert

* **Menü:** fünf Gruppen (Alltag, Fragen und Fälle, Gesetze, Was auffällt, Projekt) mit Zwischentiteln; zuerst steht, was
  Leserinnen und Leser am ehesten suchen. „Alltag“ klappt am breiten Schirm in Spalten auf. Quelle: `MENUE` und
  `UEBERSICHT_GRUPPEN` in `site/build.py`.
* **Seite „Alltag“** (`uebersichten.html`): vier Lebensbereiche mit Links zu Fragen und Gesetzen, dann die Übersichten.
* **Suche:** Alltagswörter je Seite (`site/suche.json`), Paragraphen („§ 1319a ABGB“) springen zur Stelle, Fragen und
  Gruppenseiten sind enthalten. Regeln in `web/src/lib/suchkern.ts`, Tests in `web/test/suche.test.ts`.
* **Titel:** einige Hauptseiten heißen verständlicher (etwa „Leicht übersehen“ statt „Befunde“). Alle Adressen bleiben gleich.

## Prüfungen

Bau mit Astro, `astro check` ohne Fehler, Suchtests grün, keine toten Links auf „Alltag“ und Startseite, keine doppelten
Anker auf allen gebauten Seiten. Keine Änderung an Lean-Modulen und Rechtsergebnissen.

## Gate

Volles Gate am 26. Dezember 2026 auf `92167e554`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
