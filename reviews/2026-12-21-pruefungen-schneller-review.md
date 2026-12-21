# Review Branch pruefungen-schneller (14 Commits auf afb99ea1)

Gesamturteil: **mergbar, kein K1.** Ich habe keine Stelle gefunden, an der eine Prüfung jetzt etwas übersieht oder ihr Ergebnis ändert.
Die Tests des Branches sind aber an den neuen Caches und Vorfiltern zu schwach: Mehrere Mutationen überleben alle Tests (K2).
Die Gleichheit mit main ist nur durch Einmal-Vergleiche belegt, nicht durch Regressionstests.

Nur gelesen. Mutationen in `/home/hsy/scratch/mut-review-ps` (Kopie von tools/ und verify/, übrige Ordner als Symlinks). Alles mit nice/ionice.

## Gleichheit mit main (Stichprobe, Ausgabe samt Exit-Code verglichen)

- `tools/stellen.py`: identisch (12073/12073 Absätze, 0 Fehler).
- `verify/kernlogik.py`: identisch (2 Warnungen, 0 harte Verstöße).
- `tools/hinweise.py --nur-fehler`: identisch, rc=1 mit den zwei bekannten Fehlern (EO/Einstellung148:101, EO/Wiederversteigerung205:98).
- Hotfix 8836c502 (hinweise-ecli): `git merge-tree` ohne Konflikt. Er ändert `rechtssatz_zitate` (Zeile ~216), der Branch `text = _text_norm(e)` (Zeile ~252). Ich habe den Merge-Baum (fb7f2515) in `/home/hsy/scratch/mut-review-ps-merge` entpackt: `test_hinweise` OK, `hinweise --nur-fehler` meldet 0 Fehler (beide Fehler weg, 10788 geprüft), `test_parallel` OK. Beide vertragen sich.

## K1 (Prüfung übersieht etwas / Ergebnis ändert sich)

Keine. Im Einzelnen geprüft und für gleichwertig befunden:

- **`zitate_gate`** (`verify/zitate_gate.py:36-67`): `NICHT_PRUEFBAR.clear()` je Datei und die spätere Zählung mit `fehlende - bekannt` sind gleichwertig zur alten globalen Menge. Grund: `zitate.pruefen` (`tools/zitate.py:247`) ruft zuerst `text(n)` für alle Nummern der Datei auf, das fügt die fehlenden Nummern der Datei selbst wieder hinzu. Die Menge aus früheren Dateien ändert den Early-Return also nie. Die Rechtsprechungs-IDs (RS, ECLI, JJ…) beginnen nie mit NOR oder L und zählen im Filter `_normen` nicht. Die Sortierung nach `Path.parts` entspricht `sorted(rglob)`.
- **`functools.cache` in `zitate.merken`**: Das gilt nur im Gate (offline, nichts wird nachgeholt), und `_gruppe` richtet es im Worker selbst ein. Das gecachte `None` von `_offline_text` ist hier unbedenklich.
- **`saetze._gf` / `_gf_dateien`**: Fehlschläge werden weiter nicht gemerkt. Die Verzeichnisliste wird bei geänderter mtime neu gelesen. Die Auswahl `sorted(...)[-1]` ist gleich wie vorher.
- **`_nor_index`**: `setdefault` liefert wie `next()` den ersten Treffer. Die Suche in `historisch` läuft wie vorher nur, wenn es keinen aktuellen Treffer gibt.
- **`stand_daten.judikatur_gesetz`**: Die Suche über Anfänge von lang nach kurz gibt dasselbe wie die Suche nach dem längsten Kurznamen. Das gilt auch beim leeren Schlüssel und bei der Wortgrenzenprüfung (weicht die Grenze ab, geht es zum kürzeren Anfang weiter).
- **`_namen_rev` mit `git cat-file --batch`**: Funktioniert in Worktrees (`cwd=w`). Es zählt Bytes und dekodiert erst danach. Das ist sogar robuster als vorher, denn `text=True` hing von der Locale ab.
- **`kernlogik.ohne_kommentare`**: Die Token-Reihenfolge `/-` vor `--` und Zeichenkette vor Literal stimmt mit dem alten Lexer überein. Der letzte Backslash und die unbeendete Zeichenkette sind gleich behandelt. `option_none_treffer`: `isalnum() or '_'` entspricht `\w`, und das Überspringen mit `r < ende` ersetzt das nicht überlappende `finditer`.
- **Vorfilter**: Die „Rz“-Filter in `richtlinien_gate` stimmen, weil beide Muster und `_BARE_RZ_RE` ein literales „Rz“ verlangen. Das gilt auch für den `continue` nach dem Zurücksetzen von `aktuelle_rl`. Der „RS“-Filter passt zu `RS_NUMMER` (case-sensitiv, kein NBSP-Problem, weil es um das Wort selbst geht). Der Filter „Modultabelle“ in `module_erzeugen` passt, denn KURZ, ROH und JEDE sind zeilenweise und case-sensitiv. Der Alias-Vorfilter der Grundrechte-Karte ist ein Obermuster der Alias-Gruppe ohne `\b`.
- **`gesetzesgruppen.pruefer`**: Mengen statt Listen, Tupel für `liste`. Gleich, nur ein ungültiges `titel`-Muster wirft jetzt früher.
- **`importe_aus_datei`**: Es gibt jetzt ein `frozenset`, beide Aufrufer bilden selbst ein `frozenset`. **`site/build.py`**: `stand_normen` war schon gecacht; die neuen Caches kommen nur zusammen mit Dateien, die der Bau nicht verändert.
- **`gesetze_gliederung._json_aus_bytes`**: Der Schlüssel ist der Inhalt, nicht der Zeitstempel. `pruefe` verändert das Ergebnis nicht.

## K2 (Risiko / fehlender Test): Mutationen, die alle Tests überleben

Alle Mutationen wurden in der Kopie angewandt.

1. **`verify/kernlogik.py:294` (Vorfilter `"def" in zeilen[k]`)**
   - Mutation: `"defxx"`. Ergebnis: `test_kernlogik` OK. `kernlogik.py` läuft mit rc=0 und meldet nur „0 Warnungen“ statt 2. Die Warnung ist kein Fehler, das Gate bleibt also grün.
   - Die DEF-Regel und die Warnung haben keinen Test, der Test deckt nur Option-none ab.
   - Fix: In `verify/test_kernlogik.py` einen Test mit `def x : Bool := h == Wertung.ja` ergänzen (Warnung erwartet), außerdem eine Zeile mit `class`/`structure`. Kommt hinzu: Die Mutation `"structurex"` bei Zeile 149 wird dagegen erkannt (21 Fehler).
2. **`verify/kernlogik.py:81-117` (`ohne_kommentare`)**
   - Mutation: `tiefe += -1` (verschachtelte Kommentare werden nicht mehr gezählt). Ergebnis: Tests OK, Gesamtlauf mit identischer Ausgabe.
   - Es gibt keinen Regressionstest, die Gleichheit zum alten Lexer ist nur einmalig geprüft worden.
   - Fix: Den alten zeichenweisen Lexer als Referenz in `test_kernlogik.py` aufnehmen und auf Randfällen vergleichen (verschachtelt, `"` mit Escape, `'"'`, `x'`, unbeendet, `/--`). Dazu ein paar echte Dateien.
3. **`tools/grundrechte_karte.py:157-171` (`vorfilter_fuer`), Aufrufe 201 und 214**
   - Mutation: Rückgabe `"XQXQ"` (Vorfilter trifft nie). Ergebnis: `--pruefen` rc=0, „OK: 0 Fehler“. Nur die Hinweiszeile ändert sich (28 → 39 Einträge ohne Frage), die Seite verliert aber Beziehungen.
   - Fix: Test in `verify/test_umfang_karte.py` oder einem neuen Test: Für alle Einträge soll `any(m.search(...))` mit und ohne Vorfilter dieselben Dateien ergeben. Das ist billig, da beide Seiten gecacht sind.
4. **`tools/saetze.py:652-680` (`_gf_dateien` mtime-Neulesen und „Fehlschlag nicht merken“)**
   - Mutationen: nie neu lesen, und `_GF_PFAD[gesnr] = None` bei Fehlschlag. Ergebnis: `test_stellen` und `test_ris` OK (87 Tests).
   - Das Muster „Fehlschläge nicht merken“, das als Lehre eingeführt wurde, hat keinen Test, und der neue mtime-Weg auch nicht.
   - Fix: Test mit einem temporären Zwischenspeicher (`RIS_CACHE_DIRS`): `_gf("X")` → None, `GF_X_…html` anlegen, `_gf("X")` findet es, danach eine neuere Fassung anlegen (Treffer bleibt aus gutem Grund gemerkt). Ebenso `norm_zu_nor` nach Ersetzen von `saetze._STAND`.
5. **`tools/stand_daten.py:180-188` (Wortgrenze in `judikatur_gesetz`)**
   - Mutation: `and (n == len(norm) or not norm[n].isalnum())` weg. Ergebnis: `test_stand_daten` und `test_merge_stand` OK.
   - Fix: Ein Test, in dem `ziele = {"BGB": …}` und `norm = "BGBl"` kein Gesetz liefert, `"BGB § 1"` aber schon. Gegenprobe: ein kürzerer Anfang bei abweichender Grenze.
6. **`verify/zitate_gate.py` hat keinen Test** (nur `test_parallel` für `parallel.py`).
   - Die Mutation der Sortierung (`key=kv[0]` statt `Path(...).parts`) wird nicht erkannt. Das Ergebnis `uebersprungen` hängt davon ab, welche Datei eine fehlende Nummer zuerst meldet.
   - Fix: Ein Test, der `zaehlen()` mit `PRUEFUNG_PROZESSE=1` und mit 4 Prozessen auf einem kleinen Wegwerf-Baum vergleicht (`ROOT`-Verzeichnis wird dafür heute fest verdrahtet, ggf. Parameter), oder einmal in `check_sources.sh` eine kurze Teilmenge.
7. **`tools/parallel.py:73` (`max_workers=n`)**
   - Mutation: `max_workers=12`. Ergebnis: `test_parallel` OK, denn getestet wird nur `prozesse()`.
   - Fix: Test mit `unittest.mock.patch("concurrent.futures.ProcessPoolExecutor")`, der `max_workers <= 4` prüft; und dass bei `PRUEFUNG_PROZESSE=1` der Pool nicht angelegt wird.

Erkannt wurden: `PRUEFUNG_PROZESSE` wird ignoriert (test_parallel), Ergebnis nicht sortiert (test_parallel), Schlüssel der `hinweise`-Entscheidungscaches vermischt (test_hinweise), Rz-Vorfilter in `richtlinien_gate` (4 Fehler), „RS“-Vorfilter in `hinweise` (5 Fehler), Offset der Größenangabe in `_namen_rev` (3 Fehler).

## K3 (klein)

1. **`tools/stand_daten.py:358-359` (`_namen_rev`)**: Fehlt ein Objekt, schreibt `git cat-file --batch` `<spec> missing` und endet mit rc=0 (nachgestellt). Dann folgt ein `IndexError` bei `split()[2]` statt wie vorher `CalledProcessError`. Beides bricht ab, die Meldung ist aber schlecht. Fix: Zeile prüfen (`parts[1] != "blob"` → `RuntimeError(f"{rev}:{n}: {Zeile}")`). Die Namen kommen aus `ls-tree` derselben Revision, es ist also kaum erreichbar.
2. **`tools/saetze.py:92`**: Der Cache-Schlüssel nutzt `id(s)`. Ein neues, gleich langes `_STAND` kann dieselbe `id` bekommen, wenn das alte freigegeben wurde (Tests setzen `saetze._STAND`, `verify/test_stellen.py:127`; dort bleibt `STAND28` am Leben, aktuell kein Fehler). Fix: `s` selbst im Tupel halten und mit `is` vergleichen.
3. **`tools/saetze.py:652-662`**: Die mtime eines Verzeichnisses hat grobe Auflösung (Kernel-Takt, einige ms). Eine Datei, die im selben Tick wie das erste `scandir` angelegt wird, bliebe unsichtbar. Praktisch unerreichbar (zwischen Fehlschlag und Holen liegt ein HTTP-Aufruf). Fix: Nicht zwischenspeichern, wenn `time.time_ns() - mtime < 2 s`.
4. **`verify/zitate_gate.py:41-43`**: Bei `PRUEFUNG_PROZESSE=1` (oder wenigen Gruppen) läuft `_gruppe` im Hauptprozess und `zitate.merken()` ersetzt dort dauerhaft `_offline_text`/`_register` durch gecachte Fassungen (Merker `zitate._gemerkt`). Heute importiert niemand `zitate_gate`, aber ein späterer Test im selben Prozess sähe veraltete Texte. Fix: im Docstring von `merken` vermerken oder `zaehlen()` ruft `merken` nur im Worker.
5. **AGENTS.md (Zeile mit `python3 verify/test_parallel.py`)**: Inhaltlich richtig, aber zu lang und mischt zwei Themen (Parallelisieren und Cachen). Es fehlen: wer `parallel.py` nutzt (`zitate_gate`), die Obergrenze (4 und Kernzahl), und die Regel „Fehlschläge nicht merken, nur Treffer cachen (`_gf` in saetze.py)“. Vorschlag: zwei kurze Sätze: „`tools/parallel.py`: Schleifen über viele Dateien (heute `verify/zitate_gate.py`) auf höchstens 4 Prozesse verteilen, Ergebnis nach Name sortiert; `PRUEFUNG_PROZESSE=1` schaltet ab. Caches in Prüfwerkzeugen (`functools.cache`) nur für Daten, die der Lauf nicht schreibt, Fehlschläge nie merken.“

## K4 (Hinweis)

- `verify/zitate_gate.py` läuft nicht in der CI (`.github/workflows/*.yml` enthält es nicht), nur im lokalen Gate. `verify/test_parallel.py` läuft über `check_sources.sh` in `lean.yml` (ubuntu-latest, mehrere Kerne, System-Python): keine Probleme zu erwarten. Python 3.14 (forkserver) funktioniert hier (Test grün; `_gruppe`/`quadrat` liegen auf oberster Ebene).
- Fehler in einem Worker: `pool.map` löst die Ausnahme aus, der Aufrufer endet mit Traceback und Exit ≠ 0; ein abgestürzter Worker gibt `BrokenProcessPool`. Der Pool wartet beim Verlassen noch auf laufende Gruppen (kein `cancel_futures`), das ist nur langsam, nicht falsch. Die Kindprozesse erben `nice` des Aufrufers.
- `random.Random(0).shuffle` ist seit Python 3.11 stabil. Die Gruppenbildung hängt nur vom sortierten Namensbestand ab (Test vorhanden). `os.cpu_count()` kennt keine CPU-Affinität (Container mit Limit würden zu viele Prozesse starten), gedeckelt durch 4.
- `functools.lru_cache(maxsize=4)` in `richtlinien_gate._baue_fundstellen_muster_fuer` liefert gemeinsam genutzte Muster und `kanon`-Dict. Heute verändert das niemand; `KUERZEL_ALIASE` wird von keinem Test umgebogen.
- Der Bericht `reviews/2026-12-21-pruefungen-schneller.md` stimmt mit dem Code überein (zwölf thematische Commits plus zwei Berichts-Commits, 14 gesamt); die Behauptung „Ausgaben gleich“ konnte ich für die drei Stichproben bestätigen.
