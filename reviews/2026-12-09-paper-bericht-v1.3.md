# Review vom 9. Dezember 2026: technischer Bericht, Version 1.3 (`paper/oesterreichisches-recht-in-lean4.tex`, Arbeitsstand auf Commit ad45a0d)

Geprüft: die Änderungen gegenüber `bericht-v1.2` (`git diff bericht-v1.2 -- paper/oesterreichisches-recht-in-lean4.tex`) nach AGENTS.md 4.7, 4.11 und 4.12 und `.agents/skills/semantische-pruefung/SKILL.md`,
mit `reviews/2026-12-08-paper-bericht-v1.2.md` als Muster. Gegen `paper/zahlen.tex` (`python3 tools/paper_zahlen.py --pruefen`: OK, Commit ad45a0d), die lokalen `\Z…`-Makros (am Commit ad45a0d nachgezählt),
`tools/paper_zahlen.py` (`review_funde`, `KEINE_GESETZE`), alle 99 gezählten Review-Dateien (Skript) und drei davon von Hand, `stand.json`, `verify/check_sources.sh`, `tools/zitate.py`, `.github/workflows/`,
`PAKET.md`, `SKILL.md`, `PLAN.md` (TODOs vom 9. 12.), `site/verwandte.md`, `AustrianLawLean/ZDG/`, `AustrianLawLean/EPG/`, `AustrianLawLean/Grundlagen/Stufenbau.lean`, `reviews/2026-12-09-ap162.md`,
die READMEs der drei Projekte (`gh api repos/…/readme`, Stand 9. 12. 2026 abends; Commit-Verlauf des kanadischen README) und den Normtext im RIS (`tools/ris.py`: EPG § 5, § 19, § 45).
Das PDF baut (`latexmk -pdf -interaction=nonstopmode -halt-on-error`, mit `-g` erzwungen): 19 Seiten, keine Overfull- und keine Underfull-Meldung, keine undefinierten Verweise.
Nichts geändert, committet, getaggt oder hochgeladen; dieses Review schlägt nur vor.

## Bestätigt ohne Fund

* **Zahlen:** `--pruefen` OK. Lean `v4.37.0-rc1` = `lean-toolchain` am Commit. „sieben“ Tage (3. bis 9. 12.). 114 Reviews, davon 99 mit Klassenüberschriften (dazu 5 Paper-Reviews und 10 ohne Klassen).
  Lokale Makros am Commit ad45a0d nachgezählt: `ZPraxisfaelle` 15, `ZSteuernZeilen` 269, `ZSteuernModell` 258, `ZSteuernAbgeschafft` 10, `ZReviewsRing` 18; „die übrigen vierzehn Fälle“ und „die zwölfte Prüfung“ passen.
* **Tabelle:** Die Definition der Gesetzesverzeichnisse (außer Fälle, Fragen, Prüfungen, Praxisfälle, Grundlagen, Vermögen, Abgaben, Literatur) entspricht `KEINE_GESETZE`. „Normen mit zitierter RIS-Dokumentnummer“: 3 521 Einträge in `stand.json`,
  jeder mit `dokumentnummer`; dazu 181 historische Fassungen im Feld `historisch` (nicht mitgezählt, richtig so). Fünf Einträge werden von keiner Lean-Datei mit Dokumentnummer zitiert; das ändert an der Aussage nichts.
* **Zählung der Funde:** Nachgerechnet 99 Reviews, 30 / 284 / 564 / 608 = 1 486 Funde, 89 Reviews mit Fund der Klassen 1 oder 2, 158 von 163 Abschnitten stimmen mit der Zahl in der Überschrift; die fünf Abweichungen
  (AP 119, 120, 141, 155 zweimal) liegen alle um genau eins daneben, wie die Fußnote sagt. Von Hand: `2026-12-09-ap160a.md` (0/2/6/7, stimmt), `2026-12-05-ap37-ap52-ap74.md` (Klasse 3: 9, stimmt),
  `2026-12-07-ap119.md` (Klasse 3: 9 statt 10, weil der Punkt „**Keine Umsatzsteuer neben der Wettgebühr …**“ am Filter `KEIN_FUND` hängen bleibt). Zur Aussagekraft siehe Fund 4.
* **Quellendisziplin:** `check_sources.sh` Regel 3 prüft jede zitierte `NOR…`/`L??…`-Nummer gegen `stand.json`, `lean.yml` führt das Skript aus („die CI prüft, dass keine fehlt“). § 68 AVG steht in `ZDG/Zivildiensterklaerung.lean` (Z. 61,
  im Referat von VwGH 2013/11/0099) ohne Dokumentnummer und fehlt in `stand.json`: Das Beispiel stimmt. `tools/zitate.py`: Schwelle 25 Zeichen (`len(q) <= 25` wird übersprungen), Auslassungen „[…]“, „…“ trennen Bruchstücke,
  läuft laut PAKET.md beim Paket und in keinem Workflow unter `.github/workflows/`.
* **Grenzen beidseitig:** Der Text in 2.2 deckt sich mit PAKET.md Punkt 3 (letzter Wert, der passt, erster, der nicht passt; Rechenbeispiel für Beträge in Formeln) und mit `SKILL.md` Prüfachse 1 Punkt 2 (fehlende Gegenseite = Klasse 4).
  Alle sechs Fehlerklassen aus 3.5 stehen jetzt in PAKET.md („Häufige Fehler aus früheren Paketen“) und in `SKILL.md` (Punkte 3 und 5, neu Punkt 6 mit den übrigen vier).
* **Verwandte Projekte, soweit belegt:** USA, Kanada und Italien lesen die amtlichen Quellen ein, jede Bestimmung bzw. jeder Rechtsakt als Lean-Wert, und beweisen mit `decide` (USA und Italien `decide +kernel`, Kanada `decide`), welche Verweise ins Leere gehen
  (USA und Italien auch: auf Aufgehobenes). USA: Logikfehler „found in a reading … a reading-only fault is never marked proved“. Kanada: geschichtete Stichproben (F1: 240, F3: 145), von Hand beurteilt, Urteile im Repo. Italien: Doppellesung von 400 Absätzen durch denselben KI-Agenten.
  Repos angelegt am 5., 8. und 9. 12. 2026: „Anfang Dezember“ stimmt. Die Seite `dovevannoinostrisoldi.com/studi/dvns-law` ist erreichbar.
* **EPG:** Im RIS verweist § 19 Abs 2 Z 4 auf „§ 5 Abs. 1 Z 3“; § 5 Abs 1 hat heute nur Z 1 und 2; § 45 Abs 5 Z 2: alte Fassung des § 5 Abs 1 für Partnerschaften, die vor dem Inkrafttreten (1. 8. 2025) begründet wurden. Deckt sich mit Review AP 162 Fund 3 und `EPG/Nichtigkeit.lean`.
* **Unionsrecht (2.4):** `unionsrecht_unvergleichbar` beweist, dass zwischen einer Unionsstufe und jeder nationalen Stufe keine Rangbeziehung besteht; die Aussage für die Bundesverfassung ist davon gedeckt.
* **Ausblick und Grenzen gegen PLAN.md:** Verweisprüfung (zwei Schritte, Übergangsrecht), Fehlerquote an einer Stichprobe (Fragen, Prüfer ohne Kenntnis der Antwort), Mutationstests, unabhängige Nachrechnung: alle vier stehen als TODO bzw. „Zurückgestellt“ in PLAN.md.
* **Stil:** keine Gedankenstriche als Stilmittel, kein Marketing; Titelblatt „Version 1.3, 9. Dezember 2026“ passt zu `\ZahlCommitDatum`. Keine Namen von Privatpersonen im Text (GitHub-Kennungen nur in den Repository-URLs).

---

## Funde

### Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

### Klasse 2: Direkte sachliche Widersprüche

1. **Einleitung: „Diese Projekte prüfen das Recht von außen, … nicht, was es für einen Sachverhalt anordnet.“** Das kanadische README beschreibt seit dem 9. 12. 2026 (Commit 14:02 UTC, „Stage 1“) die Canada Workers Benefit
   (ITA ss. 122.7 bis 122.72) mit 41 Regeln, Formeln als typisierte Ausdrücke über exakte Beträge und „Nine golden fact patterns, computed independently from the statute, reproduce exactly against the encoded formulas in Lean“;
   dazu der Pilot F6 (63 Regeln mit Bedingungen und Vorrangkanten). Auch `site/verwandte.md` nimmt „den kanadischen Pilot mit Formeln“ aus; der Bericht hat die Ausnahme verloren. Die USA halten Regeln als typisierte Normen fest, rechnen aber nicht mit ihnen.
   **Vorschlag:** „Diese Projekte prüfen das Recht vor allem von außen, breit und flach: seine Struktur und seine Verweise. Mit dem Inhalt rechnet nur Kanada, in einem Pilot für eine Sozialleistung (Canada Workers Benefit) mit Formeln und neun nachgerechneten Fällen.“
2. **Grenzen, erster Punkt: „Ob die Definitionen das Gesetz richtig wiedergeben, prüfen Menschen und Modelle in Reviews“.** Der neue zweite Punkt sagt: „Paket, Review und die Nachprüfung des Reviews schreiben Sprachmodelle derselben Familie.“
   Abschnitt 7 nennt keinen menschlichen Review der Module (Harald wählt, entscheidet, gibt frei). Der alte Satz widerspricht dem neuen. **Vorschlag:** „…, prüfen Reviews durch Sprachmodelle, nicht der Kernel.“

3. **Issue-Zahlen (Tabelle 1 und Ausblick): „84 offen / 36 geschlossen“.** `zahlen.tex` hat sie aus dem Lauf für v1.2 übernommen (ohne `--issues`); `gh issue list` am 9. 12. abends: 135 offen, 36 geschlossen.
   **Vorschlag:** vor dem Tag `python3 tools/paper_zahlen.py --axiome --issues` auf dem zu taggenden Commit laufen lassen und `zahlen.tex` übernehmen.

### Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

4. **Zählung der Funde (3.5, Fußnote und Text).** Die Fußnote belegt die Zählung mit 158 von 163 Abschnitten. Diese Abschnitte mit Zahl in der Überschrift gibt es nur in den neueren Reviews (ab 7. 12.); ältere sind anders gegliedert und werden falsch gezählt:
   `2026-12-04-ap13-ap14.md` hat in Klasse 2 zehn Funde als Unterüberschriften („#### 1. …“) und wird mit 0 gezählt; `2026-12-05-ap46-ap54-ap68-ap85.md` nennt in der eigenen Tabelle „Zählung“ 0/3/5/0, das Skript zählt 0/1/0/0 (Funde als „**A-1.“);
   `2026-12-05-datumstyp.md` hat zwei Klasse-4-Funde als Überschrift, gezählt 0. In die andere Richtung zählen Punkte ohne Fund mit („kein Widerspruch gefunden“, „Hinweis ergänzt“, in AP 37/52/74 Punkte 9, 10, 25).
   Damit sind es mindestens 296 statt 284 Funde der Klasse 2 und mindestens 90 statt 89 Reviews mit schwerem Fund. Die Klassen sind außerdem nicht einheitlich definiert (`2026-12-09-ap147c.md`: „Klasse 1: Rechtsfehler im Modell“, „Klasse 2: Aussage falsch oder zu weit“)
   und die Einteilung ist eine Wertung des Reviewers (AP 160a, „Zweifel“; dort steht ein „≤ statt <“ in Klasse 4). „Die 99 Reviews von Paketen“ unterschlägt, dass vier Paket-Reviews ohne Klassen (AP 20 bis 22, 104, 110, WaffG Z 4) fehlen und das Datumstyp-Review kein Paket prüft.
   **Vorschlag:** (a) `FUND` in `paper_zahlen.py` um Unterüberschriften unter einer Klasse („#### n.“) und „**A-1.“ erweitern und neu zählen; (b) Text: „Die \ZahlReviewsPakete{} Reviews, die ihre Funde nach den vier Klassen ordnen, nennen zusammen …“;
   (c) Fußnote ergänzen: „Die Einteilung trifft der jeweilige Reviewer, und ältere Reviews sind anders gegliedert; die Übereinstimmung gilt nur für die neueren mit Zahl in der Überschrift.“;
   (d) statt „mindestens einen sachlichen Fehler fand“: „mindestens einen Fund der Klassen 1 oder 2 meldete“ (Reviews irren ebenfalls, Grenzen Punkt 1).
5. **Quellendisziplin: „Die Datei stand.json verzeichnet jede Dokumentnummer, die ein Modul zitiert“.** Regel 3 und `stand.json` erfassen nur Rechtsvorschriften (`NOR…`, `L??…`). Die Module zitieren 103 verschiedene Dokumentnummern von Entscheidungen (`JJT…`, `JWT…`, `JFR…` usw.), keine steht in `stand.json`.
   **Vorschlag:** „verzeichnet jede Dokumentnummer einer Rechtsvorschrift, die ein Modul zitiert (NOR… im Bundesrecht, LWI…, LNO… usw. im Landesrecht), …“
6. **Einleitung: Italiens Doppellesung „die nicht unabhängig sind“.** Das README sagt „l'indipendenza è limitata e l'accordo è un limite superiore“. **Vorschlag:** „…, deren Unabhängigkeit begrenzt ist.“ (Dasselbe in `site/verwandte.md`, „Die drei Projekte“ und „Was wir übersehen“, Punkt 2.)

### Klasse 4: Kleinere Unschärfen

* **Einleitung, USA:** „in den USA auch Logikfehler, die beim Lesen gefunden … sind“. Beim Lesen gefunden sind dort 31 512 der 65 288 Fehler, davon nur 1 516 Logikfehler; der Rest sind vor allem Wortlautfehler. **Vorschlag:** „in den USA auch Wortlaut- und Logikfehler, die beim Lesen gefunden …“
* **EPG (Grenzen):** „§ 5 Abs 1 Z 3, den das EPaRÄG 2025 gestrichen hat“. Die alte Z 3 (Verwandte) steht erweitert in Z 2; gestrichen ist die Nummer, nicht das Verbot. Dazu Genus („Z 3, den“). **Vorschlag:** „verweist auf §~5 Abs~1 Z~3; seit dem EPaRÄG~2025 hat §~5 Abs~1 nur zwei Ziffern, das Verwandtenverbot steht in Z~2. Für Partnerschaften, die vor dem 1.~August 2025 begründet wurden, gilt die alte Fassung mit Z~3 nach §~45 Abs~5 Z~2 EPG weiter.“
* **`tools/zitate.py`:** „Zitate aus Entscheidungen prüft es nicht“. Das Werkzeug unterscheidet nicht: Ein Rechtssatz-Zitat in „…“ wird gegen den Normtext gesucht und als „nicht gefunden“ gemeldet (Fehlalarm, Review AP 160a „Zweifel“). Es sucht außerdem nur in „…“, nur in Dateien mit mindestens einer Dokumentnummer, und in allen zitierten Dokumenten der Datei zugleich.
  **Vorschlag:** „Das findet erfundene und verfälschte Zitate, keine falsch zugeordneten oder falsch verstandenen. Zitate aus Entscheidungen kann es nicht bestätigen; es meldet sie, und der Autor prüft sie am Entscheidungstext.“
* **Grenzen, Unabhängigkeit:** „ist geplant, aber nicht umgesetzt“. PLAN.md: „Zurückgestellt (Harald, 9. 12. 2026) … Zu aufwändig für jetzt“. **Vorschlag:** „ist vorgesehen, aber zurückgestellt.“ (passt zu „wenn die Mittel reichen“ im Ausblick)
* **2.2, Grenzen beidseitig:** „ältere Module werden nachgerüstet“. Schritt 2 in PLAN.md hat noch keine AP-Nummer. **Vorschlag:** „ältere Module sollen Ring für Ring nachgerüstet werden“.
* **Zusammenfassung:** „…: offene Auslegungsfragen und Fehler, die erst Reviews gefunden haben, und vergleichen den Ansatz …“ liest sich als dritter Punkt der Aufzählung nach dem Doppelpunkt. **Vorschlag:** Satz trennen: „… gefunden haben. Wir vergleichen den Ansatz außerdem mit drei zeitgleichen Projekten, …“
* **Abschnitt 7:** „Diese Prüfungen machen wiederum Sprachmodelle derselben Familie“. Ein Teil der Quellendisziplin sind feste Skripte (CI, `zitate.py`). **Vorschlag:** „Auch diese Prüfungen schreiben und führen Sprachmodelle derselben Familie; …“
* **Kommentar über den `\Z`-Makros:** „gezählt am Commit 4ded081“. Die Werte stimmen am Commit ad45a0d unverändert; **Vorschlag:** Commit im Kommentar auf ad45a0d setzen.

## Offen

* **Fußnote `…/verwandte.html`:** Am 9. 12. gegen 18:20 lieferte die Adresse 404; der Docs-Lauf für die Commits nach 1ef075c lief noch. Vor dem Tag prüfen, dass die Seite erreichbar ist.
* **Kanada, „von Hand beurteilt“:** Das README sagt „judged by hand“, an anderer Stelle „independent verifier“, „lawyer agent“, und `site/verwandte.md` sagt „Erzeuger, Prüfer und Richter sind getrennte Agenten“. Ob die Stichproben von Menschen oder Agenten beurteilt wurden, steht nicht eindeutig da; der Bericht übernimmt die Formulierung des README, das ist vertretbar.
* **`site/verwandte.md`** (nicht Gegenstand dieses Reviews): „132 solche Verweise sind bewiesen“ entspricht nicht mehr dem README (nach den Korrekturen vom 8./9. 12.: 101 interne Verweise ins Leere); der Stage-1-Abschnitt Kanadas (Canada Workers Benefit) fehlt dort noch.
* **Aktualität:** „am 7. Dezember 2026 nicht kundgemacht“ (Aufwertungsverordnung 2027) ist wahr, aber zwei Tage alt; am 9. 12. nicht neu abgefragt.
* Fund 4 (a) ändert Zahlen in `zahlen.tex`; danach `--pruefen` und den Text („fast jedes“) erneut prüfen.

## Urteil

Nach den Vorschlägen zu Fund 1 bis 6 ist der Bericht aus Sicht dieses Reviews tag-reif (`bericht-v1.3`). Fund 1 bis 3 sind sachliche Widersprüche und sollten vor dem Tag behoben werden (Fund 3 durch Neuzählung); Fund 4 betrifft die Ehrlichkeit der neuen Statistik und ist mit einer kleinen Änderung am Zählskript und zwei Sätzen erledigt.
Upload auf aiXiv erst nach Haralds Freigabe.

Inoffiziell, keine Rechtsauskunft.

---

## Anlass: Review der Version 1.2 durch den Hauptagenten (9. 12. 2026)

Die Version 1.3 geht auf ein Review der Version 1.2 (Tag `bericht-v1.2`) im Licht der drei verwandten Projekte zurück
(`site/verwandte.md`). Geprüft gegen Repo und RIS (§ 1 NRWO, § 9 ABGB, Art 15 Abs 6 B-VG); alle genannten Sätze existieren,
die Zahlen des Mietbeispiels gehen auf, Pakete werden erst mit ihrem Review gepusht (Reflog von `origin/main`). Funde:

1. Klasse 3: Zusammenfassung „alle Normen mit ihrer Dokumentnummer im RIS belegt“. Die CI prüft nur, dass jede zitierte
   Dokumentnummer in `stand.json` steht; grob gezählt haben rund 520 von 2 600 zitierten Bestimmungen keinen Eintrag (etwa
   § 68 AVG in `ZDG/Zivildiensterklaerung.lean`, § 153 StGB in `GmbHG/Organe.lean`).
2. Klasse 3: „Nicht gefunden ist nicht ‚gibt es nicht‘“ und „Grundbetrag und geltender Wert“ (2.2) standen als Regeln der
   Bibliothek im Bericht, aber nur in den Ring-11-Einträgen von `PLAN.md`; die „vier vorgeschlagenen“ Fehlerklassen (3.5)
   waren in keiner Anleitung.
3. Klasse 3: Abschnitt KI, „beides findet Fehler, die das jeweils andere übersehen hätte“, ohne Beleg für die Kernel-Seite.
4. Klasse 3: Grenzen ohne die fehlende Unabhängigkeit der Prüfung (Paket, Review, Nachprüfung durch Modelle derselben Familie).
5. Lücke: Verwandte Arbeiten ohne die drei zeitgleichen Lean-Projekte (USA, Kanada, Italien).
6. Lücke: keine Zahl zu den Funden der Reviews, keine Aussage zur eigenen Fehlerquote.
7. Lücke: `tools/zitate.py` (seit 4. 12.) nicht erwähnt.
8. Lücke: Gesetzestext selbst ungeprüft (Verweise ins Leere), Mutationstests, Regel „Grenzen beidseitig“.
9. Veraltet: Zahlen am Commit 4ded081 (seither rund ein Drittel mehr Sätze).
10. Klasse 4: Tabellenzeile „Gesetzesverzeichnisse“ zählte `Praxisfaelle` und `Abgaben` mit.
11. Klasse 4: „Das Unionsrecht steht außerhalb der Rangordnung“, obwohl die zehn Stufen die beiden Unionsstufen enthalten.
12. Klasse 4: Lean-Version nicht genannt (`\ZahlLean` ungenutzt).
13. Klasse 4: Kommentar im Quelltext nannte `aixiv-new-version.sh` statt `paper/aixiv-publish.sh`.

## Eingearbeitet (Hauptagent)

* Funde 1 bis 13 der Version 1.2: Text wie in PLAN.md („Technischer Bericht Version 1.3“) beschrieben; Fund 2 an der Wurzel
  behoben, die sechs Fehlerklassen stehen jetzt in `PAKET.md` („Häufige Fehler“) und im Review-Skill (Prüfachse 1, Punkt 6);
  Fund 10 über `KEINE_GESETZE` in `tools/paper_zahlen.py`.
* Funde 1 bis 6 dieses Reviews und die Punkte der Klasse 4: alle mit dem vorgeschlagenen Text oder sinngleich eingearbeitet.
  Zu Fund 4 ist zusätzlich die Zählung verbessert: Unterüberschriften (`#### 2.`) und Funde der Form `**A-1.` zählen, die
  Aufzählungspunkte unter einer solchen Unterüberschrift nicht, eine Klassenüberschrift, die selbst den Fund nennt und keine
  Aufzählung hat, zählt als ein Fund (`datumstyp`, `ap109`); Zeilen wie „kein Widerspruch gefunden“ zählen nicht. Danach
  `ap13-ap14` Klasse 2: 10, `datumstyp` Klasse 4: 2; Übereinstimmung mit den angegebenen Zahlen unverändert 158 von 163.
  Stichproben der neu gezählten Funde der Klasse 1 (`ap23-ap24`, `ap26-ap27`, `ap40-ap47-ap62`) sind echte Funde.
* `site/verwandte.md`: Italien „Unabhängigkeit begrenzt“, Kanadas erste Stufe der Regelschicht (Canada Workers Benefit,
  5,2 % Feldfehler in der zweiten Lesung, neun Fälle) ergänzt. „132 bewiesene Verweise ins Leere“ bleibt: Das README nennt
  101 interne und 31 externe, zusammen 132.
* Issues und Axiom-Zahl mit `paper_zahlen.py --axiome --issues` erneuert; die lokalen `\Z…`-Makros nachgezählt.
* Offen bleibt der Link auf `verwandte.html` (vor dem Tag prüfen, ob die Seite ausgeliefert wird).
