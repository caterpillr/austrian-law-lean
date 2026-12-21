# Prüfungen schneller (21. 12. 2026)

Auftrag: die Python-Prüfungen in `verify/` und `tools/`, die das Gate aufruft, schneller machen, **ohne ihr Ergebnis zu ändern**.
Branch `pruefungen-schneller` (von `afb99ea1`). Kein Gate, kein zweiter Vollbau, nichts gepusht.

Die Messung lief auf der gemeinsam genutzten, belasteten Maschine (Load 3–10), alles mit `nice -n 10 ionice -c3`.
Die Zeiten sind Wanduhr-Sekunden und schwanken um etwa ±20 %; wo es zählt, steht die CPU-Zeit dabei.

## 1. Messung: vorher und nachher

### Einzelne Prüfungen (Wanduhr, s)

| Prüfung | vorher | nachher | Hauptursache |
|---|---:|---:|---|
| `verify/kernlogik.py` | 32–39 | 3–4 | Kommentare zeichenweise entfernt; jetzt Regex-Sprünge, Option-none-Suche vom Anker aus |
| `tools/grundrechte_karte.py` (`--pruefen`) | 22–25 | 2,3–2,7 | je Eintrag alle Dateien neu gelesen und durchsucht; jetzt Zwischenspeicher und Vorfilter |
| `verify/stellen` (`tools/stellen.py`) | 51–59 | 7–12 | quadratische Listensuche je Paragraf; `saetze.py` mit Index und Verzeichnisliste |
| `verify/hinweise` (`tools/hinweise.py`) | 28 | 14 | Verzeichnisliste, Entscheidungsdaten, Zeilenvorprüfung je Lauf einmal |
| `verify/zitate_gate.py` | 60 | 12,8 | Texte/Register einmal lesen; 4 Prozesse über `tools/parallel.py` (CPU ≈ 36 s unverändert) |
| `verify/richtlinien_gate.py` (+ Test) | 19,8 | 3,7 | Fundstellenmuster einmal gebaut, Texte ohne „Rz“ übersprungen |
| `tools/gruppen_formal.py --pruefen` | 45–50 | 9–13 | 213 000 Regex-Übersetzungen (Cache-Thrash) auf eine je Kurztitel |
| `verify/test_umfang_karte.py` | 29–37 | 11–18 | `glob` je Instanz, lineare Suche |
| `verify/test_gesetze.py` | 26–35 | 18 | Regeln einmal übersetzen, Sortierungen nicht je Eintrag |
| `verify/test_merge_stand.py` | 16,7 | 8 | `stand_daten` Judikatur-Zuordnung über Normanfänge |
| `verify/test_stand_daten.py` | 5,8 | 2,7 | dito, ein `git cat-file --batch` statt `git show` je Datei |
| `tools/module_erzeugen.py --pruefen` | 2,4 | 0,9 | Zeilenvorfilter „Modultabelle“ |
| `verify/test_integrieren.py` | 180 (CPU 142) | 98 (CPU 75) | folgt aus stellen/zitate/hinweise, die es mehrfach aufruft |
| `verify/test_mutiere.py` | 20,7 | 20,7 | unverändert |
| `verify/test_hinweise.py` | 6,3 | 6,3 | unverändert |
| `verify/test_stellen.py` | 2,3 | 2,3 | unverändert |
| `verify/test_rechtsprechung.py` | 12 | 12 | unverändert (difflib, `setUpClass` 14 s CPU) |
| `verify/test_gesetzesgruppen.py` | 10 | 9,8 | unverändert (Test selbst) |
| `site/build.py` (ohne Profiler, mit API-Index) | 179 | 63 | `kennzahlen`, Importgraph, Befund-Normen, Modultabellen, Rechtsstand je Lauf einmal |
| Astro (`pnpm bau`, 3888 Seiten) | 26 | 26 | unverändert |
| `check_links.py` | 15 | 15 | unverändert (Profil flach) |

### Gate-Spalten (Summe der Einzelzeiten, ohne Wartezeit)

| Gate-Spalte | Gate-Zeit vorher | Summe nachher (geschätzt) | Bemerkung |
|---|---:|---:|---|
| src (`check_sources.sh`) | 200–247 | ≈ 91 (gemessen 239 → 91 mit `bash -x`) | gemessen als ganzes Skript |
| links | 222–263 | ≈ 125 | ApiIndex 20 + build.py 63 + Astro 26 + Links 15 + Rest |
| werkzeuge | 197–240 | ≈ 128 | Summe der fünf Tests 209 → 128 |
| zitate | 63–75 | ≈ 15 | 4 Prozesse |
| stellen | 51–61 | ≈ 8–12 | |
| hinweise | 27–39 | ≈ 14 | |
| kern | 31 | ≈ 4 | |
| karte | 22 | ≈ 3 | |
| richtlinien | 20 | ≈ 4 | |
| golden, snap | 35–44, 29–39 | nicht geändert | Lean-gebunden: `lake env lean --run` bzw. `lake env lean` je Seite (`tools/pruefungen_ausgaben.sh`) |

### Aufschlüsselung `check_sources.sh` (239 → 91 s)

Größte Posten nachher: `test_gesetze` 18, `test_umfang_karte` 13, `test_rechtsprechung` 12, `gruppen_formal --pruefen` 11,
`test_gesetzesgruppen` 10, `test_merge_stand` 8, erster Inline-Python-Block (NOR-Prüfung) 6,4.
Vorher: `gruppen_formal` 49,5, `test_umfang_karte` 37, `test_gesetze` 35, `kernlogik` 32, `richtlinien_gate` 19, `test_merge_stand` 16,7.

## 2. Was geändert wurde

Zwölf kleine thematische Commits (`git log --oneline afb99ea1..HEAD`). Dreimal dieselbe Art von Arbeit:

1. **Doppelte Arbeit entfernt** (Zwischenspeicher je Lauf): Dateien lesen und parsen (`functools.cache`), Muster einmal
   übersetzen (`re`-Cache war bei 213 000 Titelmustern übergelaufen), Verzeichnislisten (`scandir`, Schlüssel: mtime) statt
   `glob` über das rund 17 000 Dateien große `.ris-cache`, ein `git cat-file --batch` statt `git show` je Datei.
2. **Quadratisches aufgelöst**: Wörterbuch-Indizes in `stellen.py` (`tags_je_paragraph`), `saetze.py` (`_nor_index`),
   `gesetzesgruppen.py` (Prüfer je Regel einmal), `stand_daten.py` (Normanfänge von lang nach kurz nachschlagen),
   `test_umfang_karte.py`.
3. **Billige Vorfilter** vor teuren Regex: Grundrechte-Karte (Alias-Muster, das in jedem Treffer vorkommen muss),
   `kernlogik.py` („structure“/„class“/„def“), `richtlinien_gate.py` („Rz“), `hinweise.py` („RS“), `module_erzeugen.py`.
4. **Parallel** (Haralds Muster): neues `tools/parallel.py` (`verteilen(arbeit, namen)`: sortieren, mit `random.Random(0)`
   mischen, 20 gleich große Gruppen, `ProcessPoolExecutor(max_workers=4)`, Ergebnis sortiert zusammenführen).
   Nur `zitate_gate.py` nutzt es, denn nur dort ist die Arbeit CPU-gebunden und gleichmäßig. Umgebungsvariable
   `PRUEFUNG_PROZESSE=1` schaltet es ab. Test: `verify/test_parallel.py` (7 Tests, in `check_sources.sh` eingetragen).
5. **Webseite** (`site/build.py`): Kennzahlen, Importgraph, Befund-Normen, Rechtsstand, Gesetze-Zahl je Lauf einmal;
   Grundrechte-Karte profitiert vom Zwischenspeicher.

Keine neuen Abhängigkeiten (nur Standardbibliothek). Auf Python 3.12, 3.13 und 3.14 geprüft (die CI nutzt das System-Python).

## 3. Ergebnis unverändert?

Ja. Geprüft:

- Ausgaben vor/nachher je Prüfskript gespeichert und verglichen (`diff`): gleich bis auf Zeitangaben und eine zufällige Hash-Zeile
  (`karte`, `stellen`, `hinweise`, `zitate` mit und ohne `PRUEFUNG_PROZESSE=1`, `kern`, `richtlinien_gate`, `gruppen_formal`,
  `check_sources.sh` als Ganzes, `test_integrieren`).
- Alte und neue Funktionen direkt verglichen: `kernlogik.ohne_kommentare` auf allen 3175 `.lean`-Dateien und Randfällen;
  `option_none_treffer` gegen `OPTION_NONE.finditer`; `beziehungen` der Grundrechte-Karte für alle 106 Einträge;
  `judikatur_gesetz` auf 2325 echten und 1805 künstlichen Normen.
- `site/build.py`: `web/.daten` (`diff -rq`) und Standardausgabe in drei Läufen gleich.
- Mutationen (gleiche fünf auf der alten und der neuen Fassung: erfundenes Wort im Zitat, falscher `@key`, unbekannter
  Bezeichner mit UNGELESEN, falsches Modul in `site/grundrechte.json`, `Wertung := .ja`): `zitate_gate`, `stellen`,
  `hinweise`, `karte`, `kernlogik` schlagen jeweils mit **gleicher Ausgabe und gleichem Exit-Code** fehl.
- Tests, die laufen und bestehen: `test_stellen`, `test_hinweise`, `test_kernlogik`, `test_richtlinien`, `test_zitate`,
  `test_gruppen_formal`, `test_gesetzesgruppen`, `test_gesetze`, `test_umfang_karte`, `test_stand_daten`,
  `test_merge_stand`, `test_module_erzeugen`, `test_parallel`, `test_integrieren`.

- Negativkontrollen `nice -n 10 ionice -c3 verify/check_negative.sh` am Ende einmal: **OK, 31 Kontrollen, alle abgelehnt (1350 s)**.

Auffälligkeit, nicht von den Änderungen: `hinweise` meldet in der **alten und der neuen** Fassung zwei Fehler
(`EO/Einstellung148.lean:101`, `EO/Wiederversteigerung205.lean:98`, ECLI:AT:LG00129:2005:RKR0000015). Die Ursache liegt im
aktuellen `.ris-cache` (Änderung durch andere Sitzungen), nicht im Code. Das Gate wird daran unabhängig von diesem Branch rot.

## 4. Vorgeschlagen, nicht geändert (Gate-Skript, CI, Größeres)

Das Gate-Skript `~/scratch/gate-neu.sh` und die CI liegen außerhalb des Auftrags.

1. **Doppelte Spalten im Gate**: `kern` ruft `kernlogik.py` auf, das `check_sources.sh` (Schritt 7) schon ausführt;
   `richtlinien` (`test_richtlinien` + `richtlinien_gate`) wiederholt `richtlinien_gate.py` aus `check_sources.sh`
   (Schritt 8). Eine der beiden Seiten streichen spart je 4–30 s CPU (vorher 31 bzw. 20 s).
2. **Nacheinander laufende `spur_py`-Prüfungen** als zwei bis drei gleichzeitige Spuren laufen lassen (innerhalb der
   CPU-Regeln: höchstens vier Prozesse zugleich).
3. `test_integrieren` (98 s) ist jetzt der größte Einzelposten der `werkzeuge`-Spalte: 36 volle `git checkout` (≈ 17 s) durch
   `sparse`-Klone oder `git worktree` ersetzen.
4. `hinweise`, `stellen` und `test_gesetze` ließen sich ebenfalls mit `tools/parallel.py` verteilen. Dabei ist die
   Reihenfolge der Meldungen zu beachten (zusammenführen in `Path`-Reihenfolge); `hinweise` baut je Prozess einen Index (3,9 s).
5. Verbleibend teuer: Markdown-Umwandlung in `site/build.py` (3317 Aufrufe von `md_zu_html`, im Profil ≈ 65 s), Astro (26 s),
   `check_links.py` (15 s), `test_rechtsprechung` (`difflib`, `setUpClass`), `golden` und `snap` (Lean-gebunden).

## 5. Verfahren zum Nachmessen

```
cd ~/p/austrian-law-lean-ps; source ~/scratch/lean/env.sh
/usr/bin/time -f "%e s wall, %U user, %S sys" nice -n 10 ionice -c3 python3 verify/kernlogik.py
PRUEFUNG_PROZESSE=1 python3 verify/zitate_gate.py   # ohne Prozesse, gleiche Ausgabe
```

## 6. Review und Gate

Das Review (`reviews/2026-12-21-pruefungen-schneller-review.md`) fand keine Stelle, an der eine Prüfung etwas übersieht.
Es bemängelte fehlende Regressionstests für Caches und Vorfilter; sie sind mit a49d9f9f ergänzt.

Volles Gate auf 19769025 (main d6e9ca5b eingemergt): alle 19 Prüfungen grün, einschließlich der 31 Negativkontrollen
(alle abgelehnt, 1866 s). Dauer der umgebauten Prüfungen im Gate, in Klammern das Gate davor:
`src` 151 s (404), `werkzeuge` 112 s (225), `links` 125 s (274), `zitate` 12 s (72), `stellen` 11 s (53), `kern` 3 s (34),
`hinweise` 15 s (29), `karte` 2 s (24). Danach kam main 33e2c5e3 (StPO Pakete 19 und 20, dort eigenes grünes Gate) hinzu;
auf dem gemeinsamen Stand sind kernlogik, zitate, stellen, hinweise, module_erzeugen, hash_gate, test_ris und test_parallel
wiederholt und grün.
