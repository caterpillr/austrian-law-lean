# Review: B-KJHG 2013 §§ 37, 39, 41, 44 (PR-Branch `pr/bkjhg-mitteilung`)

Reviewer: Claude-Subagent (Gemini nicht verfügbar)

Datum: 18. 12. 2026. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne Netz und ohne `lake`. Die Beweise wurden also nicht
übersetzt, sondern nur gelesen.

Gegenstand: `AustrianLawLean/BKJHG/Mitteilung.lean`, `AustrianLawLean/BKJHG/Verfahren.lean`,
`AustrianLawLean/Faelle/Kindeswohlmitteilung.lean`, `AustrianLawLean/Fragen/Kinderschutz.lean`.
Normtexte: `.ris-cache/NOR40218041.txt` (§ 37), `NOR40149674.txt` (§ 39), `NOR40149676.txt` (§ 41), `NOR40149679.txt` (§ 44).

Klassen: 1 = falsche Rechtsaussage, 2 = Prosa und Theorem passen nicht zusammen, 3 = geringfügig (überzogen, Lesart nicht gezeigt,
Modellierungslücke), 4 = Stil.

## Ergebnis in Kürze

* Klasse 1: 0. Klasse 2: 3. Klasse 3: 10. Klasse 4: 4.
* Alle Blockzitate in „…“ (§ 37 Abs 1, 1a, 2, 3, 4, 5; § 39; § 41; § 44 Abs 1 bis 3) stimmen nach Normalisierung der Leerzeichen
  wörtlich mit den vier Normtexten überein (Skriptvergleich der Zitate im Modulkopf).
* Die Absatzgrenzen sind richtig umgesetzt: Abs 1 (Z 1 bis 6) und Abs 3 (Z 1 bis 3) sind getrennte Rollen, Abs 1a ist eine eigene
  Funktion mit eigenem Fall, Abs 5 nennt nur Abs 1 und 3. Alle Verknüpfungen („und kann … anders nicht verhindert werden“) sind
  Konjunktionen über `Wertung.und`. Grenzen: Abs 2 „zumindest zwei“ ist `2 ≤ n` und beidseitig abgesichert (`abs2_grenze`).
* „Feststehend schlägt offen“ ist in `pflicht`, `pflichtAbs1a`, `auskunft` eingehalten. Es gibt keine stillen Bool-Voreinstellungen,
  nur `.offen` bei Wertungen. Die Ergebnistypen sind ehrlich (`nichtBefreitNachDieserNorm`, `keinePflichtNachDieserNorm`,
  `nichtInAbs5Geregelt`).

## Befunde

### Klasse 2

**F1. Modultabelle von `Verfahren.lean` nennt zwei Sätze, die es nicht gibt.**
Datei `AustrianLawLean/BKJHG/Verfahren.lean`, Zeile 72 (`-- Modultabelle:`), und die erzeugte `site/module.md`.
Genannt sind `auskunft_einkommenshoehe_nicht_erfasst` und `widerruf_nur_bei_beurkundendem_traeger`. Im Modul heißen die Sätze
`auskunft_einkommenshoehe_offen` und `widerruf_beim_beurkundenden_traeger`. Der erste Name sagt zudem „nicht erfasst“ (also `nein`),
während der Satz `offen` beweist und der Modulkopf ausdrücklich „offen, nicht nein“ sagt. Das ist ein Bezeichner ohne Gegenstück und
ein Name, der das Gegenteil des Beweises nahelegt. Abhilfe: Namen ersetzen, danach `python3 tools/module_erzeugen.py`.

**F2. Modultabelle von `Kindeswohlmitteilung.lean` nennt `auskunft_gehalt_nein`.**
Datei `AustrianLawLean/Faelle/Kindeswohlmitteilung.lean`, Zeile 43. Der Satz heißt `auskunft_gehalt_offen` (Zeile 118) und beweist `.offen`.
Die Tabelle behauptet dagegen „nein“. Abhilfe wie F1.

**F3. Befund „Befreit sind nur die drei genannten Bundesabgaben“ ist durch die genannten Sätze nicht belegt.**
Datei `AustrianLawLean/BKJHG/Verfahren.lean`, Befund zu § 41 (Zeilen 54 bis 55) und Deklaration `befreiung`.
Der Befund nennt `befreiung_land_gemeinde_nicht` und `befreiung_sonstiges_nicht`. Der erste beweist nur, dass Land und Gemeinde nie
befreit sind. Der zweite beweist nur, dass ein sonstiges Schriftstück nie befreit ist (Allquantor über die Abgabe, nicht über das
Schriftstück). Dass eine `sonstige` Abgabe (Befund: „etwa Gerichtsgebühren“) bei allen genannten Schriftstücken nicht befreit ist, steht
nur in einem `example` (Vereinbarung nach § 42 mit `.sonstige`). Es gibt keinen Satz, der für alle Schriftstücke die genannte Abgabe
`.sonstige` ausschließt, und kein Satz sagt, dass befreit genau bei den drei Abgaben gilt. Außerdem: Dass Gerichtsgebühren nicht unter
„Rechtsgebühren“ oder „sonstige Verwaltungsabgaben des Bundes“ fallen, steht weder im Normtext noch im Modul belegt. Das ist eine
Annahme, die als Befund auftritt. Abhilfe: ein Satz `befreit_gdw` (befreit genau dann, wenn Schriftstück ≠ `sonstiges` und Abgabe in den
drei genannten) und den Befund auf „im Modell“ beschränken, Gerichtsgebühren als offen oder gar nicht nennen.

### Klasse 3

**F4. Abs 2 und die Personen des Abs 3: Lesart als Wortlaut ausgegeben.**
Datei `Mitteilung.lean`, Kopf, Abschnitt „Modell“ (Abs 2): „Nach dem Wortlaut gilt Abs 2 nur für Abs 1 und 1a, nicht für die Personen
des Abs 3“. Abs 2 spricht von der „Mitteilung gemäß Abs. 1 und 1a“, und Abs 3 sagt „Die Mitteilungspflicht gemäß Abs. 1 trifft auch“
diese Personen. Dass Abs 2 sie erfasst, ist daher mindestens eine zweite vertretbare Lesart; Abs 5 nennt Abs 3 dagegen ausdrücklich.
Die Funktion `abs2Eingehalten` kennt keine Rolle und entscheidet nichts, die Prosa aber behauptet etwas. Abhilfe: „offen“ schreiben.

**F5. Sammelwertungen und Bool-Tatsachen für Wertungsbegriffe.**
`Mitteilung.lean`, `Lage.begruendeterVerdacht` und `Lage.andersNichtVerhinderbar`: Der „begründete Verdacht“, die Art der Gefährdung
(Misshandlung, Quälen, Vernachlässigung, Missbrauch, sonst erhebliche Gefährdung) und die „konkrete erhebliche“ Gefährdung stehen in einer
einzigen `Wertung`. `Inhalt.wahrnehmungenUndSchluesse` führt „alle relevanten Wahrnehmungen“ (ein Wertungsbegriff: „relevant“, „alle“)
und „Schlussfolgerungen“ als ein `Bool`; `nameAdresseKind` und `nameAdressePflichtige` fassen Namen und Adressen zusammen. Die Regel
„Eine Wertung steht je Merkmal“ und „Tatsachen vs. Wertungen getrennt“ ist so nicht eingehalten. Teils gedeckt durch „Nicht modelliert“
(die Wertungen selbst), nicht aber das Bool für „relevant“.

**F6. `Rolle` als Tatsache für Rechtsbegriffe; `sonstige` ergibt hart `nein`.**
`Mitteilung.lean`, `Rolle`, `pflicht_nein_wenn_rolle_sonstige`. „Einrichtungen zur Betreuung oder zum Unterricht“, „Einrichtungen zur
psychosozialen Beratung“, „Behörden“, „gesetzlich geregelte Gesundheitsberufe“ sind Begriffe, deren Grenze strittig sein kann (privater
Sportverein, Nachhilfe, Hebamme, Ordination als „Einrichtung“). Wer die Rolle als `sonstige` eingibt, bekommt ein feststehendes `nein`
und nicht `offen`. „Nicht modelliert“ nennt nur die Frage, wer innerhalb der Einrichtung handelt, nicht die Abgrenzung der Einrichtungsbegriffe.
Abhilfe: Satz in „Nicht modelliert“ aufnehmen, dass die Zuordnung zu einer Rolle eine Eingabe ist (Subsumtion durch den Anwender), und
im Befund „feststehend“ darauf beschränken.

**F7. Fest verdrahtete Lesarten ohne Satz, der den Unterschied zeigt.**
* `erfuellt` (`Mitteilung.lean`): „Mangel ⇒ nicht erfüllt“ ist als Lesart benannt. `erfuellt_nein_bei_mangel` beweist nur das Ergebnis der
  Lesart, nicht den Unterschied zu einer Lesart ohne Rechtsfolge (etwa dass Abs 4 nur den Inhalt regelt). Nach Regel „Offene Lesarten
  nicht im Code entscheiden“ wäre `offen` (oder eine Eingabe) die Voreinstellung. Auch die Folgerung für „Abs 1a“ fehlt (`erfuellt` ist nur Abs 1).
* `befreiung` (`Verfahren.lean`): „des Bundes“ gilt auch für Stempel- und Rechtsgebühren (benannt, aber kein Satz, der den Unterschied zeigt;
  für Verwaltungsabgaben anderer Gebietskörperschaften bleibt das Modell bei `nichtBefreit…`).
* `auskunft` (`Verfahren.lean`): „Jeder Geber kann zu jedem Gegenstand ersucht werden“. `auskunft` liefert damit `.ja` auch für Arbeitgeber
  und Geldleistungen aufgrund von Arbeitslosigkeit oder Sozialversicherungsträger und Beschäftigungsverhältnis. Der Satz „Versicherungs- und
  Beschäftigungsverhältnis sowie Geldleistungen aufgrund von Arbeitslosigkeit“ lässt eine zuordnende Lesart (AMS für Leistungen, Arbeitgeber
  für Beschäftigung) zu. Benannt, aber nicht als `offen` geführt und ohne Beispiel für den Unterschied.

**F8. Abs 5 und Abs 1a: der Befund blendet Abs 1 Z 5 aus.**
`Mitteilung.lean`, `verschwiegenheit`, `Grundlage`, Befund „Abs 5 deckt Abs 1a nicht ausdrücklich“. Der Modulkopf stellt selbst fest, dass
Krankenanstalten zugleich unter Abs 1 Z 5 fallen. Dort wirkt Abs 5. `Grundlage` lässt nur eine einzige Grundlage zu, so dass die
Mitteilung der Krankenanstalt bei Verdacht nach Abs 1 und Abs 1a (beide einschlägig) nicht ausdrückbar ist. „Die Mitteilung nach Abs 1a
ist von ihr nicht erfasst“ stimmt als Wortlautaussage, der Befund erweckt aber den Eindruck einer Lücke für diese Fälle. Abhilfe: im Befund
den Fall, dass zugleich Abs 1 greift, ausdrücklich nennen (Abs 5 wirkt dann über Abs 1), oder `Grundlage` als Menge führen.

**F9. Sätze, die nur eine Definition entfalten, nicht ausgewiesen und teilweise als Schlüsselsatz geführt.**
* `verschwiegenheit_abs1a_nicht_in_abs5` (`⟨rfl, rfl, rfl⟩`, `Mitteilung.lean`): in der Modultabelle als Schlüsselsatz und als Befund geführt, obwohl
  er nur die Definition `verschwiegenheit` wiederholt. Docstring weist das nicht aus.
* `vaterschaft_zustimmung_jeder_traeger` (`rfl`), `abs2_nicht_erforderlich` (`rfl`), `Fall … zwei_fachkraefte` (`abs2Eingehalten .ja 2 = .ja`),
  `rolle_abs1_abs3_disjunkt`, `pflicht_abs1_gleich_abs3`: Sie folgen aus der Konstruktion des Modells. Befund „Abs 1 und Abs 3 sind
  getrennte Gruppen … gleich geregelt“ stellt das als Ergebnis dar, es ist aber die Modellierung selbst (die Rollen sind so aufgeteilt, `pflicht`
  liest nur `erfasst`). Der Docstring von `vaterschaft_zustimmung_jeder_traeger` weist das teilweise aus; die anderen nicht.

**F10. Abs 2: „Fachkräfte“ ist eine bloße Zahl.**
`Mitteilung.lean`, `abs2Eingehalten (erforderlich) (fachkraefte : Nat)`. „Fachkräfte“ ist ein Rechtsbegriff (wer zählt?) und steht auch nicht in
„Nicht modelliert“. Die Zahl wird als Tatsache über die Mitwirkenden angenommen. Außerdem fehlt die Rolle (siehe F4). Ergänzen unter „Nicht modelliert“.

**F11. § 44: „damit im Zusammenhang stehende Erklärungen“ steckt in den Konstruktoren.**
`Verfahren.lean`, `Erklaerung.vaterschaftsanerkennung` und `adoptionszustimmung`. Ob eine Erklärung „damit im Zusammenhang steht“, ist eine
Wertung, hier unsichtbar in den Konstruktoren. Eine Erklärung, die ein Anwender als `sonstige` eingibt, bekommt `keinePflichtNachDieserNorm`
(ehrlich formuliert), die Zuordnung ist aber eine ungenannte Eingabe. Im Widerrufsfall dagegen wird die Frage richtig als `offen` geführt, das
ist inkonsistent.

**F12. Schnittstelle für Offen-Ausgänge unvollständig.**
`Beurkundung` (`Verfahren.lean`, eigener Konstruktor `offen`), `abs2Eingehalten`, `erfuellt` und `pflichtAbs1a` haben weder eine `Verfeinerbar`-Instanz noch einen
Satz `… : Monoton …`. Für `pflicht` und `auskunft` gibt es sie (`pflicht_monoton`, `auskunft_monoton`). Die Regel gilt für neue Fach-Ergebnistypen
mit offenem Ausgang. Für `abs2Eingehalten`, `erfuellt` und `pflichtAbs1a` würde ein Satz `Monoton` helfen.

**F13. Befund „vier Voraussetzungen“ zählt weniger als der Satz.**
`Verfahren.lean`, Befund § 39: „vier Voraussetzungen zugleich (`auskunft_ja_gdw`)“. Der Satz hat sechs Konjunkte (Geber genannt, Gegenstand genannt,
Ersuchen, Einzelfall, unterhaltspflichtige Person, Mitwirkung fehlt). Die Zählung im Befund passt nicht zum Satz.

### Klasse 4

**F14.** `Mitteilung.lean`, Kopf: Zitat „Jugendlicher“ in „…“ steht nicht wörtlich im Normtext („Jugendlichen“, „Jugendliche“). Eigene Wörter oder
Begriffe gehören in ‚…‘ (Hausstil).

**F15.** `Verfahren.lean`, Kopf, Abschnitt „Rechtsprechung“: „keine Rechtsprechung“ in „…“ ist kein Normwortlaut (Hausstil: ‚…‘).

**F16.** `Fragen/Kinderschutz.lean`, `frage_gehalt`: Die Frage setzt „der nicht mitwirkt“ als `mitwirkungFehlt := .ja` voraus, ohne dass die Antwort
das als Annahme kennzeichnet (bei den anderen Fragen steht „Annahme“). Die Antwort „Offen“ bleibt davon unberührt.

**F17.** `Mitteilung.lean`, Kopf: Die Angabe, der RIS-Bestand zeige für das B-KJHG „nur § 0 und §§ 37 bis 47“, ist hier nicht
nachprüfbar (kein Netz, im Cache nur die vier NOR-Texte). Beleg im Review `reviews/2026-12-13-bkjhg-mitteilung.md` prüfen.

## Kurze Gegenprobe der Kernpunkte (ohne Fund)

* § 37 Abs 1: Verdacht und Subsidiarität sind verbunden (und), die Pflicht trifft die Einrichtung. Das Modell gibt `.ja` nur, wenn alle Tatsachen
  stehen und beide Wertungen `ja` sind (`pflicht_ja_gdw`: Äquivalenz, kein Schein-Name). `offen` entsteht nur, wenn nichts feststehend dagegen spricht.
* § 37 Abs 3 Z 3: „sofern sie … nicht in einer im Abs. 1 genannten Einrichtung ausüben“ ist in der Rolle abgebildet und im Docstring genannt.
* § 37 Abs 1a: Die drei Tatsachen und beide Wertungen stimmen mit dem Text überein; Abs 1a neben Abs 1 ist benannt.
* § 39: „im Einzelfall“, „auf Ersuchen“ und „unterhaltspflichtige Person“ sind Eingaben, die Höhe des Einkommens ist `offen`; die Beispiele decken
  alle Ausgänge ab.
* § 44 Abs 3 Satz 2: Der Widerruf beim beurkundenden Träger ist `pflicht`, sonst `offen`. Das trifft den Text („Hat ein Träger eine solche Zustimmung
  beurkundet, so hat er auch ihren Widerruf zu beurkunden“) und überdehnt ihn nicht.
* Keine leeren Voraussetzungen gefunden: `pflicht_bestimmt_bleibt` und `auskunft_einkommenshoehe_offen` haben erfüllbare Hypothesen (die
  Beispiele `lehrkraftVerdacht`, `arbeitgeberAuskunft` erfüllen sie).

Keine Rechtsauskunft. Siehe README.
