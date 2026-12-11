# Review: Datum-Umkehrung und Monatsfrist (PR-Diff `upstream/main..HEAD`)

Unabhängige Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Nur Quelltext gelesen (kein `lake`, wegen des laufenden Baus);
RIS-Abgleich einmal je Norm: § 32 und § 33 AVG, § 108, § 245 und § 210 BAO, § 902 ABGB, § 7 VwGVG. Das frühere Review
`reviews/2026-12-10-datum-umkehrung-monatsfrist.md` wurde nicht herangezogen.

## Ergebnis

Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 4. Kein Fund ändert die Aussage eines Beweises; der eine harte Punkt (Fund 1) bricht
voraussichtlich `verify/check_links.sh`.

Geprüft und in Ordnung:

* Rechtstext: § 32 Abs 2 AVG, § 108 Abs 2 BAO und § 902 Abs 2 ABGB sagen dasselbe wie `plusMonate` (Tag gleicher Zahl, sonst letzter Tag
  des Monats). § 33 Abs 2 AVG und § 108 Abs 3 BAO nennen wörtlich „Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember“; die neuen
  Texte sagen das richtig. § 245 Abs 1 bis 4 BAO (Monat, Hemmung durch Antrag auf Begründung bzw. Verlängerung) und § 7 Abs 4 VwGVG (vier Wochen)
  stimmen mit Docstrings und Fragen überein. § 210 Abs 1 BAO (Fälligkeit mit Ablauf eines Monats nach Bekanntgabe) passt zu `faelligkeitstag`.
* Richtungen: `monatsfrist_laenge` (28 ≤ … ≤ 31), `jahresfrist_laenge` (365 ≤ … ≤ 366), `plusMonate_mono` (`≤`, nicht streng, Gegenbeispiel
  `plusMonate_nicht_streng`), `bao_frist_nie_kuerzer_als_vwgvg` (`vwgvg ≤ bao`), `faelligkeit_mind_28_tage` stimmen mit der Prosa überein.
* Schranken `tageVorJahr_unten` (+396/400 < 1 Tag) und `tageVorJahr_oben` (+699/400 < 1,75 Tage): „weniger als zwei Tage“ im Kopf stimmt.
* Zahlenbeispiele nachgerechnet: 31. 1. 2023 (Dienstag) bis 28. 2. 2023 = 28 Tage; 16. 1. 2026 (Freitag) bis 16. 2. 2026 (Montag) = 31 Tage;
  29. 2. 2024 (Donnerstag) bis 28. 2. 2025 (Freitag) = 365 Tage; 1. 3. 2023 bis 1. 3. 2024 = 366 Tage; 25. 11. 2026 (Mittwoch) bis Montag
  28. 12. 2026 = 33 Tage. Beide Seiten jeder Grenze sind durch Beispiele erreicht, die Hypothesen der Hauptsätze (gültig, ab 2000) sind erfüllbar.
* `ofTag_eq` ist als „ausgewiesen: entfaltet `ofTag`“ gekennzeichnet; `toTag_plusTage`, `ofTag_gueltig`, `toTag_ofTag` sind Folgerungen aus `ofTag_spec`
  und im Docstring nicht als mehr verkauft. Kein Satz gibt eine bloße Definitionsentfaltung als Befund aus.
* Der entfernte Name `monat_mind_vier_wochen_2026_bis_2028` kommt außerhalb historischer Reviews nirgends mehr vor; `bao_frist_nie_kuerzer_als_vwgvg`
  hat nur noch die Aufrufer in `Fragen/Monatsfrist.lean` (passt zur neuen Signatur ohne Voraussetzung `h`). `faelligkeit_ge_28_tage` bleibt (Aufrufer
  in `faelligkeit_mind_28_tage`).

## Klasse 4: kleinere Unschärfen

### 1. Falscher Modulname `AVG.Fristen.verschiebe_mono` im Docstring von `bao_frist_nie_kuerzer_als_vwgvg`

* **Datei:** `AustrianLawLean/BAO/Beschwerde.lean`, Docstring von `bao_frist_nie_kuerzer_als_vwgvg` (Zeile 264: „(`AVG.Fristen.verschiebe_mono`)“).
* **Befund:** `verschiebe_mono` steht in `AustrianLawLean/BAO/Fristen.lean:153` im Namensraum `AustrianLawLean.BAO.Fristen`; im Namensraum `AVG.Fristen`
  gibt es keine solche Deklaration (`grep -rn "theorem verschiebe_mono"` findet genau eine). Andere Stellen schreiben `BAO.Fristen.verschiebe_mono`
  (`UbG/Fristen.lean:110`, `BFAVG/Beschwerde.lean:107`).
* **Folge:** Die Namensauflösung der Webseite (`verify/check_links.sh`, AGENTS.md 3.2) meldet den Namen voraussichtlich als nicht auflösbar; der Pre-Commit-Gate
  schlägt dann fehl. Außerdem führt der Name den Leser zu einem falschen Modul.
* **Vorschlag:** `BAO.Fristen.verschiebe_mono` schreiben. Dieselbe Zeile ist ungewöhnlich lang (Zeilenumbruch nach „Grund:“ fehlt), beim Umschreiben mit umbrechen.

### 2. Veralteter Hinweis „Monotonie von `Datum.plusMonate` ist nicht bewiesen“ in `LAG/Urlaub.lean` und `PLAN.md`

* **Datei:** `AustrianLawLean/LAG/Urlaub.lean`, Docstring von `karenz_verlaengert` (Zeile 217: „die allgemeine Monotonie von `Datum.plusMonate` ist nicht
  bewiesen“); `PLAN.md`, AP 163, Offen 2 g) („`Datum.plusMonate` ist nicht als monoton bewiesen … ein allgemeiner Monotoniesatz in Grundlagen/Datum.lean wäre nützlich“).
* **Befund:** Der Diff beweist mit `plusMonate_mono_monate` genau das, was `karenz_verlaengert` braucht: `n ≤ n' → toTag (plusMonate d n) ≤ toTag (plusMonate d n')`
  für gültige Daten ab 2000. Die Aussage im Docstring ist damit für die Zahl der Monate falsch geworden (auch die Monotonie im Anfangstag ist
  mit `plusMonate_mono` bewiesen). Der Satz `karenz_verlaengert` selbst bleibt auf ein Zahlenbeispiel beschränkt, obwohl die
  allgemeine Aussage („eine Karenz verkürzt die Verjährung nie“) jetzt beweisbar ist.
* **Vorschlag:** Docstring auf den Verweis `Grundlagen.Datum.plusMonate_mono_monate` umstellen und, wenn gewünscht, einen allgemeinen Satz
  `verjaehrt ende stichtag (k + k') = true → verjaehrt ende stichtag k = true` ergänzen (aus `lt` und `toTag_lt`); den Plan-Punkt AP 163 2 g) als erledigt
  vermerken. Die Datei liegt außerhalb des Diffs; der Fund ist eine Folgearbeit.

### 3. Befund zu BAO gegen VwGVG nennt die Annahmen nicht (Befund in `BAO/Beschwerde.lean` und `site/befunde.md`)

* **Dateien:** `AustrianLawLean/BAO/Beschwerde.lean`, `## Befunde`, erster Punkt (Zeilen 84 bis 89); `site/befunde.md`, Punkt „Ein Monat ist nie kürzer als vier Wochen“.
* **Befund:** Beide Texte sagen „bewiesen für jeden Beginntag“ bzw. „für jeden Zustelltag ab 2000 bewiesen“ ohne die Annahmen, die der Satz trägt (AGENTS.md 3.2
  „Befunde klar abgrenzen“): (a) beide Fristen werden mit demselben Kalender `k` der freien Tage verschoben, (b) die VwGVG-Frist ist ohne Hemmung und ohne
  Verlängerung modelliert, (c) die BAO-Seite im Satz ist ebenfalls die Frist ohne Hemmung (mit Hemmung gilt es über `hemmung_nie_verkuerzt`). Der Docstring
  des Satzes und der Dateikopf von `Fragen/Monatsfrist.lean` nennen (a) bis (c) bzw. den Kalender; Befundtext und Webseite nicht.
  „Ein Monat ist nie kürzer als vier Wochen“ im Titel stimmt zudem nur für das rechnerische Ende (beide nach dem Verschieben verglichen: Ende der BAO-Frist
  nicht vor dem Ende der VwGVG-Frist), nicht als Aussage über „Tage“ nach Verschieben; die Länge nach dem Verschieben kann 33 Tage erreichen.
* **Vorschlag:** In beiden Texten einen Halbsatz ergänzen: „beide Fristen mit demselben Kalender der freien Tage verschoben, die VwGVG-Frist ohne Verlängerung;
  eine Hemmung der BAO-Frist verlängert sie nur (`hemmung_nie_verkuerzt`)“.

### 4. „Für jedes Datum“ in Docstrings, die nur ab 2000 gelten (`toTag_plusTage`, `plusTage_gueltig`, `wochentag_plusTage`)

* **Datei:** `AustrianLawLean/Grundlagen/Datum.lean`, Docstring von `toTag_plusTage` („für jedes Datum `d` (auch über Monats-, Jahres- und Jahrhundertgrenzen)“),
  `plusTage_gueltig` („für jedes Datum und jedes `n`“), `wochentag_plusTage`; Kopf, zweiter Punkt („`n` Tageszahlen später“).
* **Befund:** Die Sätze sind ohne Hypothese `2000 ≤ d.jahr` formuliert und im Lean-Sinn richtig. Für `d.jahr < 2000` ist aber `toTag d` laut eigenem Kopf
  („Vor dem Jahr 2000: … zählt nur den Tag im Jahr“) abgeschnitten, sodass „eine Frist von `n` Tagen endet genau `n` Tage später“ kalendarisch nicht stimmt
  (Beispiel: `plusTage ⟨1999, 12, 31⟩ 1` ist `ofTag 365`, also der 31. 12. 2000, nicht der 1. 1. 2000). Der Docstring ist als Aussage über Kalendertage
  überzogen; als Aussage über Tageszahlen stimmt er.
* **Vorschlag:** Im Docstring von `toTag_plusTage` und `wochentag_plusTage` ergänzen „(Tageszahlen; kalendarisch sinnvoll für Daten ab 2000, siehe Kopf
  ‚Vor dem Jahr 2000‘)“; optional zusätzlich die Fassung mit Hypothese `2000 ≤ d.jahr` als eigenen Satz.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `BAO/Beschwerde.lean`, Docstring von `bao_frist_nie_kuerzer_als_vwgvg`: `BAO.Fristen.verschiebe_mono` statt `AVG.Fristen.verschiebe_mono`, Zeile umbrochen. |
| 2 | `LAG/Urlaub.lean`, Docstring von `karenz_verlaengert`: verweist jetzt auf `Grundlagen.Datum.plusMonate_mono_monate` und sagt, dass für `verjaehrt` selbst nur das Beispiel steht. `PLAN.md`, AP 163 Offen 2 g): als erledigt vermerkt (im Integrationscommit). Ein allgemeiner Satz über `verjaehrt` ist nicht ergänzt; er bleibt Folgearbeit. |
| 3 | Befund im Kopf von `BAO/Beschwerde.lean` und Punkt „Ein Monat ist nie kürzer als vier Wochen“ in `site/befunde.md`: Annahmen ergänzt (Ende nach der Verschiebung verglichen, derselbe Kalender, VwGVG-Frist ohne Verlängerung, BAO-Frist ohne Hemmung; eine Hemmung verlängert nur). |
| 4 | `Grundlagen/Datum.lean`: Docstrings von `toTag_plusTage`, `plusTage_gueltig`, `wochentag_plusTage` und der Kopf sagen jetzt, dass die Aussagen kalendarisch nur für Daten ab 2000 gelten; das Beispiel `plusTage ⟨1999, 12, 31⟩ 1` = 31. 12. 2000 ist mit `#eval` nachgerechnet und steht im Docstring. Keine zusätzliche Fassung mit Hypothese. |
