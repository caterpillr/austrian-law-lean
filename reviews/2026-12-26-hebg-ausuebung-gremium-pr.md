# Review: Hebammengesetz (Berufsausübung, Gremium, Wahl), 26. 12. 2026

Semantische Prüfung Gesetzestext gegen Modell, Fragen, Befunde (§§ 3, 4, 6, 7, 17, 19, 21, 40 bis 53 HebG). Text: Gesamtfassung vom 26. 12. 2026 aus `.ris-cache/`. Nicht gebaut. Inoffiziell, keine Rechtsauskunft. Klasse 1: keine.

## Klasse 2: direkter Widerspruch

**F1. Nach der Untersagung sagt das Modell „ja“.**
`AustrianLawLean/HebG/Ausuebung.lean`, `darfBeginnen`. Die Zweige `!aufenthaltImInland` und `!nachpruefungNoetig` stehen vor der Auswertung von `nachpruefung`. § 21 Abs 6 Satz 2: Das Gremium hat „die vorübergehende Erbringung von Dienstleistungen als Hebamme mit Bescheid zu untersagen“, ohne Einschränkung auf Leistungen mit Aufenthalt. Gegenbeispiel: `{ musterDienstleistung with nachpruefung := .untersagt, aufenthaltImInland := false }` ergibt `some .ja`, ebenso mit `nachpruefungNoetig := false`. Ein festgestellter, noch offener Unterschied (`.wesentlicherUnterschied`) wird in denselben Zweigen ebenfalls zu `ja`.
Fix: `nachpruefung` zuerst auswerten (`.untersagt` ergibt `.nein`, `.wesentlicherUnterschied` ergibt `.offen`), danach Aufenthalt, Meldung und Nachprüfungsbedarf; dazu zwei Beispiele und `ohne_nachpruefung_sofort` mit der Voraussetzung `nachpruefung = .keine`.

## Klasse 3: überzogen oder unvollständig

**F2. „nein heißt: Die Pflicht besteht“ übersieht Meldepflichten desselben Gesetzes.**
`HebG/Ausuebung.lean`, `nichtVerschwiegen`, `Offenbarung`. Geprüft sind § 6 Abs 4, § 7 Abs 2 und 2a. § 8 Abs 1 verpflichtet zur Anzeige jeder Lebend- und Totgeburt samt medizinischen Daten an die Personenstandsbehörde. Mit allen Feldern `nein` bzw. `false` (nur diese Pflicht liegt vor, `oeffentlichesInteresse` verneint) heißt das Ergebnis, die Anzeige sei von der Verschwiegenheit nicht ausgenommen.
Fix: Feld `gesetzlicheMeldepflicht : Wertung := .offen` (§ 8 Abs 1) in die Oder-Kette, oder den Satz im Docstring ersetzen durch „`nein`: keiner der hier geprüften Gründe greift; andere gesetzliche Pflichten (etwa § 8 Abs 1) sind nicht geprüft“.

## Klasse 4: kleinere Unschärfen

* `Fragen/Hebammengremium.lean`, `frage_nottaufe`: „Offen“ ist vertretbar, weil die Frage nichts zur Obsorge sagt. Die Begründung sollte § 167 Abs 2 ABGB nennen (Eintritt in eine Kirche braucht die Zustimmung des anderen obsorgebetrauten Elternteils): Bei gemeinsamer Obsorge spricht das für „nein“, bei alleiniger Obsorge der Mutter für „ja“, soweit die Taufe als Eintritt gilt.
* `HebG/Ausuebung.lean`, `darfOhneArzt`: `ja` heißt nur „§ 4 steht nicht entgegen“ (§ 2 und § 5 bleiben). Der Tag `p6/abs2` bildet das Weigerungsverbot selbst nicht ab: `darfOhneArzt .nein true` sagt nichts über eine Weigerung. Fix: Docstring einschränken, eventuell `darfVerweigern` (Notfall: `nein`, sonst `offen`).
* `HebG/Ausuebung.lean`, `dauerImRahmen true`: `erstmalig` meint die Gesamtdauer samt Verlängerung; eine einzelne Bewilligung über 18 Monate wäre nicht „bis zur Dauer eines Jahres“. Im Docstring so sagen.
* `HebG/Gremium.lean`, `zweiDrittel s 0 0` ergibt `some .offen`, `einfacheMehrheit` bei null Anwesenden `none`. Ebenso ist `viertelVerlangt 0 0 = true`. Fix: null abfangen.
* `HebG/Wahl.lean`, „Geltungsbeginn“: „Für frühere Tage geben die Funktionen `none`“ gilt nicht für `mandate` und `imErstenWahlgang` (ohne Datum). Nennen.
* Sätze, die nur eine Definition entfalten, sind nicht als solche ausgewiesen: `mehrlingsschwangerschaft_immer`, `fruehgeburt_im_wochenbett`, `ohne_arzt_im_regelfall`, `notfall_bleibt_offen`, `aufbewahrung_zehn_jahre`, `ohne_nachpruefung_sofort`; die letzten zwei stehen in der Modultabelle.
* `tools/stellen.py` warnt ohne Zuordnung: § 42 Abs 3 Satz 2, § 46 Abs 7 Satz 2, § 48 Abs 2 Satz 1, § 49 Abs 6 Satz 1, § 53 Abs 4 Satz 2 und 3. Fix: `@nicht-modelliert` mit Grund.
* `HebG/Pflichten.lean`, „Nicht modelliert“: Nach `Ausuebung` verwiesen wird für § 6 Abs 4 und 6; Abs 2 fehlt in der Aufzählung.

## Ohne Fund geprüft

* Grenztage: 119/120 Minuten; weitere Fortbildung 31. 3./1. 4. 2025; Nachprüfung 2., 4., 5. 5. 2026; Nachweis 2./3. 6. 2026 und 2. 3. 2026; Voranschlag 16./17. 11. 2026; Einberufung 16./17. 3. 2026; Neuwahl 30./31. 3. 2026; Mandate 50, 51, 150, 151, 250, 251; Wahl 5 von 10; Drittel 99/100 von 300.
* Übergang und Inkrafttreten gelesen: §§ 55 bis 61d, § 62 Abs 1 bis 6, § 62a Abs 1 bis 14.
* Im Prüfblatt als wirkungslos geführt und nachgelesen: § 41, § 42c, § 56.
* Rechtsprechung stichprobenweise wiederholt (nur Rechtssätze): VwGH zu § 21 und Justiz zu § 6, je 0 Treffer.
* Alle acht Fragen mit Antwort beginnen mit Ja, Nein oder Offen.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | `darfBeginnen` wertet Untersagung und wesentlichen Unterschied zuerst aus; zwei Beispiele; `ohne_nachpruefung_sofort` mit `nachpruefung = .keine`. |
| F2 | Docstring von `nichtVerschwiegen` sagt, dass andere Pflichten (§ 8 Abs 1) nicht geprüft sind. |
| 4: Nottaufe | § 167 Abs 2 ABGB in der Antwort genannt. |
| 4: darfOhneArzt, dauerImRahmen | Docstrings eingeschränkt; kein `darfVerweigern`. |
| 4: Nullfälle | `zweiDrittel` gibt bei null Anwesenden `none`, `viertelVerlangt 0 0` ist `false`. |
| 4: Geltungsbeginn | Funktionen ohne Datum in `Wahl.lean` genannt. |
| 4: entfaltende Sätze | Als ausgewiesen gekennzeichnet; aus der Modultabelle genommen. |
| 4: stellen-Warnungen | Sechs `@nicht-modelliert` mit Grund. |
| 4: Pflichten | § 6 Abs 2 in der Aufzählung ergänzt. |
