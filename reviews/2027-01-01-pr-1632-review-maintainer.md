# Review PR #1632 (Rechtsstand 1. Jänner 2027)

Nur gelesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

## Zahl je Klasse

K1: 1 · K2: 0 · K3: 6 · K4: 6

**Vor dem Merge beheben:** K1-1, K3-1, K3-2, K3-3, K3-4. Die übrigen Punkte sind günstig mitzunehmen.

## K1 (falsches oder irreführendes Rechtsergebnis)

### K1-1: Wiener Behandlungsbeitrag, den Beitrag schuldet nicht der Patient
Stellen: `AustrianLawLean/Fragen/PatientenLaender.lean:21-38`; `AustrianLawLean/WrBehandlungsbeitrag/Beitrag.lean` (Kopf, Z. 54 f.); `site/beitraege/befunde/APneu.md:114`.

§ 51a Abs 1 Wr. KAG (`LWI40005303`): „Für Patienten der allgemeinen Gebührenklasse, die ihren Hauptwohnsitz nicht in Wien haben, ist **von jenem Bundesland, in dem der Patient seinen Hauptwohnsitz hat**, ein Behandlungsbeitrag zu leisten, falls dieses Bundesland mit dem Rechtsträger der öffentlichen Krankenanstalt keine Vereinbarung (§ 36 Abs. 6 lit. a) geschlossen hat.“ Die Verordnung stützt sich auf § 51a Abs 2.

Die Fragen („Ich wohne in Niederösterreich … Wie hoch ist der Behandlungsbeitrag pro Pflegetag?“ und die Schwellenfrage) antworten mit 47,96 € und 254,21 € pro Tag. Laien lesen das als eigene Schuld. Das Modul sagt, das Wr. KAG sei nicht gelesen und die Verordnung nenne keinen Schuldner; das Stammgesetz nennt ihn.

Vorschlag: Fragen streichen oder mit der Antwort beginnen: „Diesen Beitrag schulden nicht Sie, sondern Ihr Wohnsitz-Bundesland, wenn es mit dem Spitalsträger nichts vereinbart hat.“ Ebenso Befund, Modulkopf („Wer ihn schuldet“) und Bedingung „keine Vereinbarung“ (Eingabe oder Annahme). „Hauptwohnsitz“ (Gesetz) und „ordentlicher Wohnsitz“ (Verordnung) nennen.

## K3 (fehlende Prüfung, Lücke)

### K3-1: `tools/stellen.py` meldet Fehler, die erst dieser PR verursacht
Die neue `stand/Ooe-PatBestellungVO-20000312.json` teilt die Gesetzesnummer 20000312 mit dem Kärntner WBFG. Dadurch sind die Schlüssel in `AustrianLawLean/KtnWBFG/Grundsaetze.lean:75-80, 128, 157, 158, 168 …` mehrdeutig („§ 1 gibt es mehrmals … LKT40019908, LOO40005254“): 14 Fehler. Auf main meldet dieselbe Datei 0 Fehler.
Vorschlag: dort `20000312/p1@LKT40019908/…` und `p2@LKT40019909/…` schreiben.
Daneben 143 Meldungen „kein Text im Zwischenspeicher“ zu den neuen Dokumenten: nach `saetze.py --holen` erneut laufen lassen. Erst dann ist `--streng` für die neuen Module aussagekräftig.

### K3-2: Salzburg, Meldepflicht bei Verhinderung unvollständig
Stellen: `site/beitraege/meldepflichten/SbgLVBG.md`; `Fragen/SbgVertragsbediensteteDienst.lean:26-31`; `SbgLVBG/Dienstpflichten.lean` (Nicht modelliert: „§ 21 Abs 1“).
§ 21 Abs 1: „hat er dies **ohne Verzug** seinem Vorgesetzten anzuzeigen“. Abs 5: „verliert er für die Dauer der Säumnis den Anspruch auf seine Bezüge“.
Zeile und Frage nennen nur die Bescheinigung ab dem vierten Arbeitstag. Wer danach handelt, meldet sich drei Tage nicht. Außerdem steht als Empfänger „Dienstgeber“, das Gesetz sagt „Vorgesetzten“.
Vorschlag: „Sofort dem Vorgesetzten melden; Bescheinigung ab mehr als drei Arbeitstagen; sonst Verlust der Bezüge für die Säumnis.“

### K3-3: Salzburg, Ende der Geltung fehlt in Übersichtszeilen und Fragen
§ 87 Abs 34: Mit 1. 7. 2027 entfallen §§ 1 bis 21, 28 bis 71 und 72 bis 75; §§ 21a bis 27 gelten neu (LGBl. Nr. 68/2026, Begleitgesetz zum Salzburger Landesbedienstetengesetz). Es tritt also **nicht das ganze L-VBG** außer Kraft. Die Modulköpfe geben das richtig wieder.
Die Zeilen auf Fristen (besonders „3 Jahre“ zu § 56 Abs 2), Beträge und Meldepflichten sowie die Fragen nennen das Datum nicht.
Vorschlag: „(Rechtslage bis 30. Juni 2027)“ ergänzen.

### K3-4: § 16a Abs 3a L-VBG fehlt ganz
„Der Dienstgeber prüft und antwortet … innerhalb einer angemessenen Frist. … Wird trotz Anregung … keine entsprechende Vereinbarung … abgeschlossen, ist dies **schriftlich zu begründen**.“
Weder gerechnet noch unter „Nicht modelliert“ genannt. Die Telearbeitsfrage sagt nur „kein Anspruch“.
Vorschlag: kleine Funktion und in der Antwort: „Lehnt das Land ab, muss es das schriftlich begründen.“

### K3-5: Zehn Module ohne `@key` und `@nicht-modelliert`
`SbgLVBG/` (vier), `OoPatBestellung`, `OoPatEntschaedigung`, `WrBehandlungsbeitrag`, `VbgPflegeheimG`, `BgldEUBAG`, `TirBQAnpV`: kein einziger Stellen-Tag. PAKET.md verlangt je Satz einen. `stellen.py` prüft diese Stellen deshalb nicht.

### K3-6: Verweisfehler in der NÖ Umgebungslärmschutzverordnung nicht unter `site/fehler`
§ 6 Abs 3 Satz 2: „entsprechend § 4 Abs. 2 Z 2“. Geprüft: Das steht schon in der Kundmachung LGBl. Nr. 25/2020, und § 4 Abs 2 hatte auch damals keine Ziffern (die Z 2 steht in Abs 1). LGBl. Nr. 19/2022 hat den Satz nicht berichtigt (§ 4 Abs 1 neu, in § 6 nur Umbenennung Abs 6 → 5).
Es ist also ein Fehler der Vorschrift, keiner der Konsolidierung.
Vorschlag: Eintrag `site/fehler/…`; im Modulkopf „Vermutlich“ beibehalten.

## K4 (Text)

1. `site/beitraege/befunde/APneu.md:116` (Seveso): „Das Modell antwortet deshalb …“ Befunde sagen nichts über das Modell. Satz streichen.
2. `site/beitraege/fristen/KtnOG.md` (§ 16 Abs 2c): Die Frist bindet das Land, nicht die Leserin oder den Leser. „erfahren, ob man weiter bestellt werden soll“ und „früher handeln“ passen nicht. Vorschlag: „Land muss schriftlich mitteilen … Kommt nichts, endet die Leitung; Weiterbestellung braucht Ihre schriftliche Zustimmung.“
3. `Fragen/PatientenLaender.lean` (Sitzungsentschädigung): „Bei einem Gehalt von 3 000 Euro“ ist eine erfundene Zahl. Als Rechenbeispiel kennzeichnen oder weglassen.
4. `WrBehandlungsbeitrag`: Die Beträge stammen aus der Fassung seit 2002 mit heute überholten Anstaltsnamen. Im Text „laut Verordnung in der Fassung seit 2002“ sagen.
5. `Fragen/DienstleistungBerufe2.lean` (Burgenland): Beide Fragen betreffen Fristen der Behörde. Nützlicher für Betroffene ist § 9 Abs 5: unverzügliche schriftliche Information und Antrag auf Überprüfung der Meldung. Auch der Grund „keine Zahl der Tage“ trägt für das Antragsrecht nicht.
6. Fragen kürzen. Streichen: OÖ Ausschreibung vier Wochen, OÖ Stellungnahme sechs Wochen, OÖ Zuhörer, Kärnten Anregung durch den Landeshauptmann, Wien Schwelle, eine der beiden Burgenland-Fristfragen. Behalten: Salzburg (Krank, Telearbeit, 31. Oktober, Alter), Kärnten (keine Mitteilung, Zustimmung, Lehre), Vorarlberg (Verpachtung, Beginn vor Ablauf).

## Übersichtsseiten: fehlende Zeilen (Vorschlag)

1. Fristen: Salzburg, Antrag auf Leistungsfeststellung bis 31. Oktober (§ 21d Abs 1 L-VBG; Rechtslage bis 30. 6. 2027).
2. Fristen: Kärnten, Bewerbung ohne Auswahlverfahren binnen 6 Monaten nach der Weiterverwendungszeit (§ 6 Abs 1b K-OG) bzw. binnen 1 Jahr nach der Ausbildung bei der KABEG (§ 21 Abs 2).
3. Meldepflichten: Vorarlberg, Pflegeheim anzeigen (Errichtung, Betrieb, Verpachtung; §§ 15, 16 PHG).
4. Meldepflichten: Kärnten, Seveso-Betrieb, Mitteilung binnen 1 Jahr (§ 4 Abs 2 Z 2 K-SBG).
5. Altersgrenzen: Salzburg, Aufnahme ab 18, in e, d, p 5, p 4 ab 15 oder nach Schulpflicht (§ 8 L-VBG).

## Geltung und Beträge 2027

* Salzburg: Zum 1. 1. 2027 gilt keine neue Bezügeverordnung; die von 2026 (295,20 €, 3.518,20 €, Pauschalen kp) hat kein Enddatum und gilt weiter.
* L-VBG, K-OG, Vorarlberger PHG: In den Fassungen zum 1. 1. 2027 zeigt sich keine spätere Änderung durch die im Auftrag genannten LGBl. Die LGBl selbst wurden dafür nicht gelesen.

## stand/

Keine Normeinträge verloren. In den fremden Dateien ist nur `indizes` ergänzt; die Änderung ist unschädlich. Die Dateinamen sind eindeutig. Gleiche Nummern in mehreren Ländern: 20000312 (siehe K3-1), 20000350 (OÖ, Vorarlberg, Tirol), 20001056 (Burgenland, FeZG). Nur 20000312 führt derzeit zu Fehlern.

## Stichprobe „behoben“ (mitgelieferte Reviews)

Im Code bestätigt: Salzburg Nr. 1 (§ 41c), 2 (Ersatzbetrag), 7 (Verlängerung), 12 (Eingabe `arzt`); Patienten Nr. 1 (Docstring), 5 (19. Tag); K-OG Nr. 3 („während“), 4 (14. März).

## Wortvergleich

| Funktion(en) | Stelle | Ergebnis |
| --- | --- | --- |
| `aufnahme`, `alterErfuellt` | L-VBG § 8 | stimmt |
| `kerninfoRechtzeitig`, `uebrigeInfoEnde`, `auslandsangaben` | § 9 Abs 3 bis 5 | stimmt |
| `abberufungNachAbs2`, `unzulaessigNachAbs3` | § 14a | stimmt |
| `ausbildungMoeglich`, `abschlussEnde`, `anrechnung` | § 12 | stimmt |
| Entschädigung, Prüfer, Kommission | §§ 12b, 12c | stimmt |
| `telearbeitVereinbar`, `dauerZulaessig`, `telearbeitEnde`, `sofortBeendet` | § 16a | stimmt; Abs 3a fehlt (K3-4) |
| `bescheinigungNoetig`, `untersuchungRechtzeitig`, `bezuegeBeiSaeumnis` | § 21 | stimmt; Abs 1 fehlt (K3-2) |
| Anstoß, Entscheidungsfrist, Wirkung, LVwG | §§ 21b, 21d, 21e | stimmt |
| Zulagen, Spitalsärzte, kp, Pensionskasse | §§ 56, 56a, 70b, VO §§ 3, 4, 6 | stimmt |
| `wechselOhneVerfahren`, Lehrling, KABEG-Absolventen | K-OG §§ 6, 21 | stimmt |
| Ausschreibung, Verfahren, Betrauung, Fristen | §§ 13 bis 16 | stimmt |
| Überprüfung, Gesundheitsberufe | §§ 17, 18, 20, 23 | stimmt |
| Anzeige, Untersagung, Beginn, Übergang | Vbg PHG §§ 15, 16, 19 | stimmt (Lesarten ausgewiesen) |
| `beitragProTag` | Wr. VO §§ 1 bis 4 | Beträge stimmen; Schuldner fehlt (K1-1) |
| Bestellung, Entschädigung | Oö. VO 20000312 §§ 1, 2, 4; 20000350 § 1 | stimmt |
| Seveso-Fristen, Höchstabstände, Strafe 10.000 € | K-SBG §§ 4 bis 8, 10, 12, 16, 17 | stimmt |
| Pegelklassen, Schwellen 60/50 dB, ruhige Fassade 5/20 dB, Zeiträume | NÖ VO §§ 2, 3, 6, 8 | stimmt |
| `rechtzeitig` | Bgld. EU-BA-G § 9 Abs 2, 4 | stimmt |
| Höchstdauer 4/6/6 Wochen, Wiederholungen 1 und 2 | Tir. VO §§ 6, 8, 9 | stimmt |

## Werkzeuge

* `vorpruefung.py`: 6 Hinweise „uebersicht“ (siehe Vorschläge oben).
* `stellen.py`: siehe K3-1.
* `verify/kernlogik.py`: 0 harte Verstöße. `hinweise.py`: 0. `zitate.py --offline`: OK, aber 63 Dokumente ohne Text (nicht geprüft).

## Nicht geprüft

* Kein Build, keine Beweise, kein Gate.
* Zitierte Judikatur (VwGH zu K-OG, VfGH G 3/2020) nicht nachgeschlagen; eigene Judikatursuche nicht durchgeführt.
* RL 2005/36/EG nur aus Kenntnis, nicht am Text; Unionsrecht zur Fristberechnung nicht geprüft.
* MSchG, VKG, BEinstG, Gleichbehandlung, GewO §§ 84a ff., HeimAufG und KSchG-Heimvertrag nicht nachgelesen; in den geprüften Funktionen fiel kein Widerspruch auf.
* Verordnungen zu § 12b L-VBG (Vergütungssätze), § 6 Abs 5 K-OG und § 14 K-SBG nicht gelesen.
* LGBl. Kärnten 70, 72, 92/2026 nicht einzeln gelesen.
