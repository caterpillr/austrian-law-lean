# Review: Gesundheitsberufe, Endprüfung (PThG 2024 § 8 Abs 7 und § 55, PlG 2013 § 4 Abs 3)

Prüfung offline nach `.agents/skills/semantische-pruefung/SKILL.md`. Gelesen: `AustrianLawLean/PsychThG/Berechtigung.lean`,
`AustrianLawLean/PsychG/Berechtigung.lean` (beide vollständig), die Änderungen an `AustrianLawLean/Fragen/Gesundheitsberufe.lean`,
`AustrianLawLean/HebG/Berechtigung.lean`, `AustrianLawLean/MTDG/Berechtigung.lean`, `site/befunde.md`, `site/module.md`, `stand/`.
Normtexte aus dem Zwischenspeicher (RIS-Fassung 13. 12. 2026); Rechtssätze `ECLI:AT:VWGH:2022:RA2021110091.L01` und `.L02` aus dem Zwischenspeicher.
Die Wertungs-Operatoren (`Wertung.und`, `oder`, `nicht`, `ofBool`) in `AustrianLawLean/Grundlagen/Wertung.lean` sind Kleene-stark.
Ich habe die Beweise nicht gebaut; die Aussagen habe ich von Hand gegen die Definitionen ausgewertet.

Ergebnis: Klasse 1: 0, Klasse 2: 0, Klasse 3: 6, Klasse 4: 5.

## Zu den Prüfpunkten

**1. § 8 Abs 7 gegen `verwechslungVerstoss`, `taeuschungVerstoss`, `verstoss`.**
- Der Satz hat zwei Untersagungen, verbunden mit „und“. Beide sind als `oder` verknüpft, das stimmt.
- `verwechslungVerstoss` liest „durch hierzu nicht berechtigte Personen“ als `!berechtigt`. Das stimmt. Die Wertung `verwechselbar` bleibt offen, und `und (ofBool …) verwechselbar` liefert bei Fehlen der Tatsachen (`fuehrtAndereBezeichnung = false` oder `berechtigt = true`) korrekt `nein` (feststehend vor offen).
- `taeuschungVerstoss` gilt für alle Personen, auch für Berechtigte. Das ist die als Lesart ausgewiesene Verdrahtung (siehe F3).
- Ich habe keine Stelle gefunden, an der ein Ergebnis `nein` liefert, wo Text oder offene Wertung `offen` verlangen. Ausnahme: der Randfall in F4.

**2. Sätze in `PsychThG/Berechtigung.lean`.** Die Hypothesen sind erfüllbar. Ich habe die Aussagen von Hand gegen die Definitionen ausgewertet:
- `ausnahme_nur_berufsangehoerige`, `inlandsbezug_offen`, `inlandsbezug_ja_verstoss`, `kein_titel_ohne_fuehrung`, `taeuschend_ja_verstoss`, `taeuschend_offen_offen`, `ohne_taeuschung_entscheidet_verwechslung`: Aussage und Docstring stimmen, keine Richtungsfehler.
- Das Gegenbeispiel zu „offen“ in `inlandsbezug_offen` ist ausgeschlossen: Bei `fuehrtAndereBezeichnung = true` ist `verwechslungVerstoss = und ja nein = nein` und die Täuschungshälfte ebenfalls `nein`, das Ergebnis bleibt `offen`.
- `strafrahmen_grenzen` stimmt (250 bis 5 000, jeweils beidseitig).

**3. Rechtsprechung.** Beide »…«-Zitate stehen wörtlich im Rechtssatz (L01 Satz 2, L02 Satz 3). Die Analogie ist ausdrücklich so benannt. Zur Lücke bei L02 siehe F1.

**4. PlG § 4 Abs 3.** Siehe F2. Der Wortlaut „gemäß Abs. 1“ ist nicht mehr als Voreinstellung entschieden. Das Feld `ects` wird für Abs 3 nicht gelesen. Aber die Lesart ist als Tatsachenfeld `abschlussAbs3` an den Aufrufer ausgelagert.

## Klasse 3 (Präzision, Lesarten)

**F1. L02 spricht auch zur Verwechslungsfähigkeit; das Modul lässt das weg und führt das VwGH-Beispiel mit `verwechselbar = .offen`.**
- Datei `AustrianLawLean/PsychThG/Berechtigung.lean`: Abschnitt `## Rechtsprechung` (Zeilen 45 bis 54), Befund „Verwechselbarkeit ist ein eigenes Merkmal“ (Zeilen 67 bis 71), Docstring von `ohne_taeuschung_entscheidet_verwechslung` (Zeilen 210 bis 212) und das erste `example` (Zeilen 222 bis 230).
- Rechtssatz L02, Satz 1: »Die Bezeichnungen "Blitz-Hypnotiseur", "Mental-Suggesteur", "Tiefensuggestion" und "Mental-Suggestion" weisen für sich genommen eine irreführende Verwechslungsfähigkeit mit der Berufsbezeichnung "Psychotherapeut" nicht auf.« Das Modul zitiert nur Satz 3 (Täuschung).
- Der Abschnitt sagt: „Verwechselbarkeit bleibt eine eigene Wertung“, und das Beispiel gibt für die VwGH-Bezeichnungen bei Voreinstellung `offen` das Ergebnis `offen`. Wortlaut der Entscheidung, übertragen als Analogie, spräche dort eher für „nicht verwechslungsfähig“ (`nein`). Das Modell führt also genau die Entscheidung als Beispiel, deren Rechtssatz die zweite Wertung mitentscheidet, und schweigt darüber.
- Die Analogie bleibt eine Analogie (die alte Norm kannte nur das Täuschungsmerkmal). Aber der Rechtssatz-Satz gehört in den Abschnitt `## Rechtsprechung`, mit dem Hinweis, dass er zum alten § 13 Abs 3 erging. Das Beispiel sollte beide Ausgänge (`offen` und `nein`) mit diesem Hinweis zeigen. Der Docstring „so wertete VwGH … Bezeichnungen wie ‚Blitz-Hypnotiseur‘ … nicht täuscht“ ist richtig, sagt aber nicht alles.

**F2. PlG § 4 Abs 3: die offene Lesart ist in ein Tatsachenfeld verlagert und kann nie `offen` ergeben.**
- Datei `AustrianLawLean/PsychG/Berechtigung.lean`: Structure `Fall`, Feld `abschlussAbs3`; `berechtigt` (Zeile 107); Befund (Zeilen 48 bis 53); Docstring von `abs3_ohne_ects`.
- Das Modul sagt, es entscheide nicht. Tatsächlich entscheidet es durch die Konstruktion: Der Aufrufer muss `abschlussAbs3` als `Bool` setzen und mischt dabei die Tatsache (nostrifizierter Abschluss) mit der Rechtsfrage (reicht das ohne 300 ECTS?). Ein Fall „nostrifiziert, 250 ECTS“ ergibt immer `ja` oder `nein`, nie `offen`.
- AGENTS.md 3.2 verlangt, dass bei offenen Lesarten das Modell `.offen` ausgibt oder die Lesart mit Voreinstellung `.offen` als Eingabe führt. Es fehlt die zweite Eingabe (etwa `abs3VerlangtEcts : Wertung := .offen`) und ein Offen-Ausgang von `berechtigt`; `berechtigt` ist heute `Bool`.
- Das Gegenstück (`abs3_ohne_ects`) zeigt nur, dass `ects` nicht gelesen wird, und nicht, dass der Ausgang bei der strengeren Lesart anders wäre. Ein Satz, der den Unterschied an einem Beispiel zeigt (nostrifiziert mit 299 ECTS: lax `berechtigt`, streng nicht), fehlt.
- Außerdem ist `abs3_ohne_ects` (nach dem eigenen Docstring definitionsentfaltend) in der Modultabelle als Schlüsselsatz geführt, ebenso `abs2_ohne_ects`; der zweite trägt den Vermerk „ausgewiesen“ nicht (siehe F8).

**F3. Lesart „Abs 7 gilt auch für Berechtigte“: Begründung im Befund passt nicht zum Wortlaut.**
- Datei `AustrianLawLean/PsychThG/Berechtigung.lean`: Befund „Täuschung ist eine Wertung“ (Zeilen 72 bis 74), `taeuschungVerstoss`, `taeuschend_ja_verstoss`, letztes `example` mit `berechtigt := true`, `taeuschend := .ja`.
- Der Befund begründet: „der Wortlaut nennt keine Ausnahme“. Seit der Ergänzung der ersten Hälfte steht im selben Satz aber „durch hierzu nicht berechtigte Personen“. Die Wortstellung („Die Führung A durch nicht berechtigte Personen und Bezeichnungen, die …, sind untersagt“) lässt zwei Lesarten zu: Die Personenbeschränkung gilt nur für A, oder sie gilt auch für B. Dass die Beschränkung an der zweiten Hälfte nicht hängt, ist eine Lesart und kein „Wortlaut ohne Ausnahme“.
- Auch inhaltlich: Eine berechtigte Person täuscht die eigene Berechtigung nicht vor. Das Modell gibt bei `ja` ein festes `ja` (Verstoß). AGENTS.md: Eine fest verdrahtete Lesart braucht Doc-Kommentar und einen Satz, der den Unterschied zeigt. Der Doc-Kommentar nennt die Lesart, aber mit falscher Begründung, und es fehlt ein Satz oder eine Eingabe, die den Unterschied zeigt. Ein Ausweg: `Wertung`-Eingabe „Abs 7 zweite Hälfte gilt auch für Berechtigte“ mit `.offen`, oder mindestens die Begründung berichtigen.

**F4. Abs 7 erste Hälfte ignoriert die Ausnahme des Abs 4 und das, was der Abs 4 selbst erlaubt.**
- Datei `AustrianLawLean/PsychThG/Berechtigung.lean`: `verwechslungVerstoss` (Zeilen 139 bis 140), Feldbeschreibung `fuehrtAndereBezeichnung` („zusätzliche oder abweichende Bezeichnung“).
- Eine Berufsangehörige mit ruhender Berechtigung (`berechtigt := false` laut Docstring) darf nach Abs 4 „Berufsbezeichnung samt Zusatzbezeichnung sowie die erlernte Methode“ mit Hinweis führen. Gilt die Zusatzbezeichnung als `fuehrtAndereBezeichnung` (die Beschreibung sagt „zusätzliche“), liefert `verwechslungVerstoss = und ja verwechselbar`, also `offen` oder `ja`. Zusatzbezeichnung des Abs 4 und „andere verwechselbare“ Bezeichnung des Abs 7 sind im Gesetz verschieden. Das Feld trennt sie nicht, und `ausnahmeAbs4` wirkt nur auf die Berufsbezeichnung.
- Vorschlag: „andere“ im Feld als „nicht in Abs 1 bis 5 genannt“ festlegen (Doc und Beispiel), oder die Zusatzbezeichnung ausdrücklich unter „Nicht modelliert“ aufführen (steht dort für Abs 2 und 3, nicht aber für den Konflikt mit Abs 7).

**F5. Befund zu Abs 4 Z 3 („Eingabe `berechtigt = true` ergibt dann ‚kein Verstoß‘, eine Lesart“): kein Satz zeigt den Unterschied.**
- Datei `AustrianLawLean/PsychThG/Berechtigung.lean`: Befund „Die Ausnahme des Abs 4 trägt vier Voraussetzungen“ (Zeilen 58 bis 64), `titelVerstoss`.
- Berechtigt, im Ausland tätig, ohne Hinweis: `titelVerstoss = und (ofBool (true && false)) … = nein`. Das ist eine festgelegte Lesart („Hinweis nur nötig, wenn nicht berechtigt“); der Text von Abs 4 Z 3 spricht aber von „Berufsangehörigen“, die ihren Beruf im Ausland ausüben, ohne die Berechtigung auszuschließen. Es gibt weder ein Beispiel noch einen Satz mit dem Unterschied (`berechtigt = true`, `fallgruppeAbs4 = true`, `hinweisNichtausuebung = false`). Der Satz `ausnahme_nur_berufsangehoerige` berührt das nicht.
- Auch Z 1 („Berufstätigkeit beendet“) bei noch bestehender Eintragung ist offen: ob `berechtigt` dort `true` oder `false` ist, hängt vom Aufrufer ab, und beide Eingaben geben verschiedene Ergebnisse.

**F6. PlG: Rechtsprechungsabfrage mit anderer Normbezeichnung als im `stand/`.**
- Datei `AustrianLawLean/PsychG/Berechtigung.lean`, `## Rechtsprechung` (Zeilen 36 bis 37) und Befund Abs 3 („Rechtsprechung dazu gibt es nicht“, Zeile 50).
- Der Abschnitt nennt die Abfrage `ris.py judikatur "PlG 2013 §4"`, abgefragt am 13. Dezember 2026. Die Einträge in `stand/judikatur-allgemein.json` führen die Normen dagegen als `PsychologenG 2013 §4` und `§5`, mit leerem `gesichtet`. Der Commit hat bei PThG genau deshalb neu gesucht („Normbezeichnung des RIS“, `PsychotherapieG 2024 §8` statt `PThG 2024 §8`). Beim PlG ist das offenbar nicht passiert: Null Treffer mit dem Kürzel „PlG 2013“ belegen nichts. Der Befund „Rechtsprechung dazu gibt es nicht“ ist stärker als die Abfrage. Entweder neu abfragen (`PsychologenG 2013 §4`) und das Datum eintragen, oder im Befund „keine gefunden (Abfrage …)“ schreiben.

## Klasse 4 (Prosa, Hausstil)

**F7. Wortlaut von § 8 Abs 7 steht im Dateikopf nur zur Hälfte, und Gesetzesworte stehen in ‚…‘.**
- `AustrianLawLean/PsychThG/Berechtigung.lean`, Kopf: Der „Auszug“ aus § 8 Abs 7 enthält nur die zweite Hälfte („[…] Bezeichnungen, die geeignet sind, … sind untersagt“). Die erste Hälfte, die dieser Commit neu modelliert („Die Führung anderer verwechselbarer Berufs- und Zusatzbezeichnungen durch hierzu nicht berechtigte Personen“), fehlt im Zitat.
- In `## Rechtsprechung` und in den Befunden stehen Gesetzesworte in ‚…‘ („‚verwechselbaren Berufs- und Zusatzbezeichnungen‘“, „‚geeignet …, die Berechtigung … vorzutäuschen‘“, „‚anderer verwechselbarer Berufs- und Zusatzbezeichnungen‘“). Das Hausstilgebot lautet: Normwortlaut in „…“. Zudem steht dort „verwechselbaren“, im Gesetz aber „verwechselbarer“, also nicht wörtlich. Dasselbe beim alten § 13 Abs 3: Er ist Wortlaut einer (alten) Norm, steht aber in ‚…‘ (Zeilen 41 bis 43). Falls das Gate Zitate nicht gegen eine nicht mehr geltende Fassung prüfen kann, wäre das ein Fall für eine kurze Anmerkung im Kopf.

**F8. Definitionsentfaltende Sätze ohne den Vermerk „ausgewiesen“, teils als Schlüsselsätze geführt.**
- `PsychThG/Berechtigung.lean`: `inlandsbezug_offen`, `inlandsbezug_ja_verstoss`, `kein_titel_ohne_fuehrung`, `ausnahme_nur_berufsangehoerige`, `ohne_taeuschung_entscheidet_verwechslung` rechnen nur die Definition für alle Eingaben aus. Das ist als Absicherung legitim, steht aber in `site/befunde.md` und in der Modultabelle als Schlüsselsatz, ohne den Vermerk, dass er die Definition entfaltet.
- `PsychG/Berechtigung.lean`: `abs2_ohne_ects` entfaltet nur `berechtigt` und hat keinen Vermerk (bei `abs3_ohne_ects` steht er), beide stehen in der Modultabelle (`site/module.md`).
- Außerdem: `inlandsbezug_ja_verstoss` heißt „…verstoss“, beweist aber `titelVerstoss` und nicht `verstoss`.

**F9. „Frei ist nur, wer …“ (Befund Abs 4) und `site/befunde.md`: „darf die Berufsbezeichnung … nur führen, wer Berufsangehörige ist …“.**
- `PsychThG/Berechtigung.lean` Zeilen 59 bis 60, `site/befunde.md` (letzter Eintrag, „Ausnahme für nicht ausübende Psychotherapeuten hat vier Voraussetzungen“).
- Der Satz gilt nur für die Ausnahme des Abs 4. Berechtigte (Abs 1) dürfen die Bezeichnung ohnehin führen. Die Aussage „nur“ ist ohne diesen Zusatz zu weit („nach der Ausnahme des Abs 4 …“).

**F10. Zählung im Eintrag in `site/befunde.md`.** Der Eintrag und die Überschrift im Modul sprechen von „vier Voraussetzungen“; der Text nennt Berufsangehörige, Fallgruppe, Hinweis, Inlandsbezug, also vier. Passt. Aber der Satz im Modul, „Lesart zur Fallgruppe Z 3“, steht mitten im Aufzählungspunkt und ist schwer lesbar; eine eigene Zeile wäre klarer (rein sprachlich).

**F11. `Fragen/Gesundheitsberufe.lean`, `frage_psychologin_299_ects`:** Die Antwort sagt „ob Abs 3 … die 300 ECTS verlangt, ist offen und hier ohne Belang“. Das stimmt für die Eingabe (kein Abs-3-Abschluss), ist aber nach der Änderung konsistent mit F2: Dass der Modellausgang davon überhaupt abhängt, bleibt unsichtbar. Kein eigener Fehler.

## Vorgeschichte dieses Durchgangs

Vor diesem Review hat die Endprüfung selbst geändert: Die erste Hälfte des § 8 Abs 7 PThG 2024 (verwechselbare Bezeichnungen durch
nicht Berechtigte) war nicht modelliert, das Ergebnis dort aber „nein“; sie ist jetzt die Wertung `verwechselbar`. Die Rechtsprechung
wurde mit den Normbezeichnungen des RIS (`HebG 1994`, `MTDG 2024`, `PsychotherapieG 2024`, `PsychologenG 2013`) neu gesucht; zu den
geltenden Bestimmungen gibt es keine, zur Vorgängerbestimmung des § 8 Abs 7 VwGH Ra 2021/11/0091 (im Kopf als Analogie). Eine blinde
Neurechnung der vier Fragen (frischer Agent, nur die Gesetzestexte, ohne Antworten und Modell) kam zu denselben Ergebnissen; zu
§ 4 Abs 3 PlG las sie „gemäß Abs. 1“ als „vermutlich wieder 300 ECTS“, was zu F2 passt.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Behoben: Satz 1 des Rechtssatzes L02 (Verwechslungsfähigkeit) steht im Abschnitt `## Rechtsprechung`; der Text sagt, dass der VwGH die Verwechslungsfähigkeit unter dem alten Recht als Teil der Täuschung prüfte und wer sie überträgt, `verwechselbar = .nein` setzt (zweiter Teil des Beispiels). |
| F2 | Behoben: PlG § 4 Abs 3 hat die Wertung `abs3VerlangtEcts` (Voreinstellung `.offen`); `berechtigt` ist jetzt eine `Wertung`. Sätze `abs3_unter_300_haengt_an_lesart` (unter 300 ECTS genau die Verneinung der Lesart) und `abs3_ab_300_ects` (ab 300 ECTS nach beiden Lesarten berechtigt), Beispiel mit 299 ECTS und allen drei Werten. `abs3_ohne_ects` entfällt; `abs2_ohne_ects` ist ausgewiesen und steht nicht in der Modultabelle. |
| F3 | Behoben: Die Reichweite der zweiten Hälfte des § 8 Abs 7 ist die Wertung `abs7AuchBerechtigte` (Voreinstellung `.offen`); für nicht Berechtigte gilt das Verbot ohne Lesart. Satz `berechtigte_taeuschung_haengt_an_lesart`, Beispiel mit `offen` und `nein`; Befund neu begründet (Satzbau offen). Beim PlG bleibt die Täuschung ohne Personenkreis („Jede Bezeichnung“), der Befund sagt, dass die Wertung bei Berechtigten in der Sache selten `ja` sein wird. |
| F4 | Behoben: `fuehrtAndereBezeichnung` meint eine Bezeichnung, die nicht in Abs 1 bis 5 genannt ist; Zusatzbezeichnung und Methode nach Abs 2 bis 4 zählen nicht dazu (Feldbeschreibung). |
| F5 | Behoben: Beispiel zur Lesart des Abs 4 Z 3 (berechtigt, im Ausland, ohne Hinweis, Inlandsbezug: kein Verstoß; mit `berechtigt := false` Verstoß). Z 1 bei bestehender Eintragung: der Aufrufer setzt `berechtigt`, wie im Feld beschrieben; in der Frage zur Psychotherapeutin ist `berechtigt := false` vorgegeben. |
| F6 | Behoben: PlG neu abgefragt (`PsychologenG 2013 §4` bei Vwgh und Justiz, `§5` bei Vwgh, Volltext „Psychologengesetz 2013“), 0 Treffer zu §§ 4, 5; Befund sagt „nicht gefunden“. Ebenso HebG (`HebG 1994 §1`, `§54a`) und MTDG (`MTDG 2024 §3`, `§57`). |
| F7 | Behoben: § 8 Abs 7 ganz im Kopf zitiert; Normwortlaut in Befund und Rechtsprechung in „…“ und wörtlich. Der alte § 13 Abs 3 bleibt in ‚…‘ mit Fassung und Abrufdatum, weil die Zitatprüfung nur gegen die geltenden Normen des Kopfes vergleicht. |
| F8 | Teilweise: `inlandsbezug_ja_verstoss` heißt jetzt `inlandsbezug_ja_titelverstoss`. Die Sätze mit Fallunterscheidung über alle Eingaben (`ausnahme_nur_berufsangehoerige`, `inlandsbezug_offen`, `ohne_taeuschung_entscheidet_verwechslung`, `berechtigte_taeuschung_haengt_an_lesart`) sind Allsätze unter Hypothesen, nicht das Ausrollen einer einzelnen Definition; sie bleiben Schlüsselsätze. |
| F9 | Behoben: „Ohne Berechtigung darf … nur führen, wer …“ im Modul und in `site/befunde.md`. |
| F10, F11 | Anmerkungen; F11 durch F2 erledigt (die Frage nennt die Lesart als offen und für ihren Fall ohne Belang). |
