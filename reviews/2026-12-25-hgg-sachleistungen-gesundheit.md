# Review: HGG 2001, Sachleistungen, ärztliche Behandlung und Pflichten (25. 12. 2026)

## Umfang

* `AustrianLawLean/HGG/Sachleistungen.lean`, `AustrianLawLean/HGG/Gesundheit.lean`, `AustrianLawLean/HGG/Pflichten.lean`
* `AustrianLawLean/Fragen/HeeresgebuehrenLeistungen.lean`
* Verweisänderungen in `AustrianLawLean/HGG/Besoldung.lean`, `Bezuege.lean`, `Familienunterhalt.lean`

## Methode

Zuerst nur Gesetzestexte (RIS-Zwischenspeicher), die Fragen ohne Antworten und die Signaturen gelesen und eigene Antworten
notiert, danach der Vergleich mit dem Code. `lake build AustrianLawLean.Fragen.HeeresgebuehrenLeistungen --wfail` ist grün.
Aus dem Prüfblatt nachgelesen: §§ 16, 57, 58. Wiederholt: Rechtssatzabfrage VwGH zu § 19 (0 Treffer, bestätigt) und § 13
(1 Treffer, Ra 2020/10/0055, Inhalt zutreffend wiedergegeben). Zusätzlich § 51 abgefragt (bisher nicht abgefragt).

## Eigene Antworten vorab

* Netzkarte: Nein, außer § 7 Abs 1 Z 2 und § 8 Abs 5. Pflegesachen: Nein beim zweiten Antritt (offen, wenn es der erste
  Ausbildungsdienst nach dem Grundwehrdienst ist). Anwalt: Nein, Deckel dreifacher Bezugsansatz (stichtagsabhängig).
  Privatarzt: Nein ohne Zustimmung und außerhalb § 19 Abs 1. Zahnersatz: Nein. Familienunterhalt: Nein. Meldung nach drei
  Wochen ab Kenntnis: Nein. Vorsorgekasse: Ja.
* Grenztage: § 19 Abs 5 ab 2. 3. 2027; § 18 Abs 4 30. 5. 2027 (Sonntag), 31. 5. offen; § 34 Abs 1 15. 6. 2027 bzw. 19./21. 6.;
  § 33 Abs 2 ab Kenntnis 8. 12. 2026; § 21 Abs 2 1./3. 6. 2030; § 8a ab 1. 9. 2024, § 17 Abs 4 ab 1. 1. 2008.
  Alle Grenztage stimmen mit dem Code überein.

## Funde

Klassen: 1 falsches Rechtsergebnis, 2 irreführende Aussage, 3 kleiner, 4 Stil.

| Nr | Kl. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Fragen/HeeresgebuehrenLeistungen.lean`, `frage_verteidigungskosten`; `HGG/Sachleistungen.lean`, Beispiel zu `verteidigungskosten` | „2026 also 10 567,05 Euro“ ist für 1. 1. bis 30. 6. 2026 falsch: Der Referenzbetrag 3 522,35 gilt erst ab 1. 7. 2026 (BGBl II 220/2026), davor 3 409,83 (`feststellung2025`), Deckel 10 229,49. Auch welcher Tag den Bezugsansatz bestimmt, ist nirgends als Annahme genannt. | „ab 1. Juli 2026“ schreiben, den früheren Wert nennen, die Annahme zum maßgeblichen Tag in den Modulkopf. |
| 2 | 1 | `HGG/Gesundheit.lean`, `ausgeschlossen`/`anwendbar`/`freieBehandlung`; `HGG/Pflichten.lean`, `vorsorgebeitrag` | Die Docstrings verlangen `none` für „jeden anderen Wehrdienst“. Nach § 52 Satz 1 gelten im Aufschubpräsenzdienst die Ansprüche „wie für jenen Wehrdienst, aus dem die Entlassung vorläufig aufgeschoben wurde“. Gegenbeispiel: Aufschubpräsenzdienst nach 14 Monaten Ausbildungsdienst gibt `freieBehandlung … none = some true` und `vorsorgebeitrag … none = some 0`. | Parameter als „Beginn des Ausbildungsdienstes, auch bei anschließendem Aufschubpräsenzdienst (§ 52)“ beschreiben, mit Beispiel; ob die Monatszählung weiterläuft, als Lesart nennen. |
| 3 | 2 | `HGG/Sachleistungen.lean`, `unterkunft` (`.bediensteter`) | Liefert ohne Bedingung `some .gegenVerguetung`. § 13 Abs 4 ist ein „kann“, „wenn und solange dienstliche Gründe dies erfordern“; es gibt keinen Anspruch. Der Docstring erwähnt den Fall nicht. | Fall aus `unterkunft` entfernen (dafür gibt es `zuweisungGegenVerguetung`) oder `none` liefern. |
| 4 | 2 | `HGG/Pflichten.lean`, `hoechststrafe` | Der Docstring sagt „`none` … bei einem gerichtlich strafbaren Tatbestand“, der Code liefert für `.ja` `some 0` (nur `.offen` gibt `none`). | Docstring an den Code anpassen. |
| 5 | 2 | `HGG/Pflichten.lean`, `mitteilungRechtzeitig`, `mitteilung_grenzen` | `some ja` am 14. Tag heißt „rechtzeitig“, § 34 Abs 1 verlangt aber „ehestmöglich, spätestens jedoch“ binnen zwei Wochen. Lesart 2 sagt selbst, dass schon früher eine Verletzung vorliegen kann. | Innerhalb der zwei Wochen `offen` (oder Wertung „ehestmöglich“ als Eingabe), oder in `binnenZweiWochen` umbenennen. |
| 6 | 2 | `HGG/Gesundheit.lean`, `rueckersatz` | § 21 Abs 2 setzt voraus, dass der Bund durch Leistungen oder Kostentragung einen Schaden ersetzt hat, den der Geschädigte sonst nach dem AHG hätte geltend machen können. Weder Eingabe noch Annahme; `ja` entsteht allein aus Verschulden und Frist. | Als Eingabe aufnehmen oder ausdrücklich als Annahme nennen. |
| 7 | 2 | `HGG/Pflichten.lean`, `wohnkosten_nicht_amtswegig`, Befund 1 | Der Satz beweist `none` (nicht geregelt), Name und Befund sagen „nicht“. Zudem ordnet § 24 Abs 2 die Abänderung von Amts wegen auch für die Wohnkostenbeihilfe an. | Umbenennen (etwa `wohnkosten_einleitung_nicht_geregelt`), Befund auf die Einleitung nach § 33 Abs 2 beschränken und § 24 Abs 2 nennen. |
| 8 | 2 | `HGG/Sachleistungen.lean`, `Ausgang.diversion`, `Ausgang.zaehlt`, Abschnitt „Nicht modelliert“ | § 17 Abs 4 Z 1 nennt „nach Mitteilung der Staatsanwaltschaft“ das Ermittlungsverfahren. Ob eine Diversion durch das Gericht nach Anklage zählt, ist offen; das Modell zählt jede Diversion, sagt aber zur Einstellung nach Anklage, Z 1 nenne sie nicht. | Diversion nach Anklage als eigenen Ausgang mit offenem Ergebnis, oder den Konstruktor ausdrücklich auf das Ermittlungsverfahren beschränken. |
| 9 | 2 | `HGG/Pflichten.lean`, `beginnVonAmtsWegen` | Entstehen die Voraussetzungen erst während des Dienstes (etwa Geburt im 4. Monat), sagt § 33 Abs 2 Satz 2 „Monatserster nach Kenntnis“, § 24 Abs 1 und 3 dagegen beim Antrag binnen drei Monaten „ab Entstehen“. Das Modell nennt weder die Annahme noch die Lesart. | Annahme „Voraussetzungen lagen bei Antritt vor“ nennen oder den Fall `offen` führen. |
| 10 | 2 | `HGG/Gesundheit.lean`, Befund 1 | „mit Zustimmung ersetzt der Bund höchstens den Kostensatz“: Ohne vorgesehenen Kostensatz trägt er die tatsächlichen Kosten (§ 19 Abs 4 Satz 3). | „höchstens den Kostensatz, wenn einer vorgesehen ist“. |
| 11 | 3 | `HGG/Gesundheit.lean`, `@key`-Tags | Stellen gelten als modelliert, ohne abgebildet zu sein: Meldepflicht `p19/abs2/s1/satz1` an `extern` (Frage 4 behauptet sie ohne Satz); `p18/abs3` (Umfang der Krankenbehandlung, Bedachtnahme) an `anstaltspflege`; `p18/abs4/satz1` (chirurgische und konservierende Behandlung) an `zahnersatzGebuehrt`; `p18/abs5` (Beistand) an `entbindungstage`; Bestattungskosten `p20/t1/satz1` an `ueberfuehrung`. | Tags auf Satzebene verengen und den Rest als `@nicht-modelliert` führen, oder modellieren. |
| 12 | 3 | `Fragen/HeeresgebuehrenLeistungen.lean` | Fehlende Annahmen: Netzkarte (kein unterversorgtes Gebiet, sonst bleibt § 7 Abs 1 Z 2 gerade für Heimfahrten); Privatarzt (kein Fall des § 19 Abs 1); Meldung (drei Wochen ab Kenntnis, nicht ab der Änderung); Pflegesachen (erster Ausbildungsdienst nach Grundwehrdienst ungeklärt); Familienunterhalt (kein früherer Antrag). | Je einen Halbsatz ergänzen. |
| 13 | 3 | `HGG/Gesundheit.lean`, `zulaessig` | `.oeffentlicheAnstalt` ist `some true`, auch wenn `oeffentlichMoeglich = false`. | `!militaerischMoeglich && oeffentlichMoeglich`. |
| 14 | 3 | `HGG/Gesundheit.lean`, `dreizehnterMonat` (ebenso `vorsorgebeitrag`) | Beginn 29. 2. 2028: Die Klemmregel setzt den 13. Monat auf den 28. 2. 2029, den letzten Tag des zwölften Monats. | Sonderfall behandeln oder als Lesart nennen. |
| 15 | 3 | `HGG/Sachleistungen.lean`, `pruefungsmahlzeit` | Unterscheidet die Mahlzeit nicht; § 14 Abs 4 gibt am Vortag nur das Abendessen, am Folgetag nur das Frühstück. `ja` gilt so auch für das Mittagessen am Vortag. | Mahlzeit als Eingabe oder Ergebnis auf die genannte Mahlzeit benennen. |
| 16 | 3 | `AustrianLawLean.lean`, `site/module.md`, `stand/HGG-2001-20001214.json`; `HGG/Besoldung.lean` | Noch nicht integriert: neue Module nicht importiert, `tools/module_erzeugen.py --pruefen` scheitert, § 8a fehlt im Stand. Besoldung sagt „§§ 8a, 10, 12 bis 21 stehen in …“, §§ 16 und 19a stehen dort nicht. | Integrieren; Verweis auf die tatsächlich modellierten Paragraphen. |
| 17 | 3 | `HGG/Pflichten.lean`, „Rechtsprechung“ | § 51 wurde nicht abgefragt. Die Abfrage ergibt 3 VwGH-Treffer zu § 51 Abs 1 (Zuständigkeit: Ro 2020/11/0023, 2001/11/0227), keinen zu Abs 5. | Abfrage nachtragen. |
| 18 | 4 | alle drei Module, Prüfblatt | Identitäten und Konstanten als Modell (`zurueckzufuehren`, `anstaltspflege`, `bedarfsgegenstaende`, `pruefungsgegenstaende`, `verpflegszuschlag`, `sanitaetszuschlag`, `organVerpflegung`, `bestandsverhaeltnisDurchZuweisung`, `zuweisungGegenVerguetung`); Konstruktor `Entgeltlich.keinAnspruch` unbenutzt; §§ 57 und 58 haben Rechtsfolgen (Abgabenfreiheit, Handlungsfähigkeit Minderjähriger), im Prüfblatt „no effect“ und in keinem „Nicht modelliert“; § 16 enthält eine Preisregel und eine Liste der Berechtigten; „(ohne die früheren §§ 47 Abs 3 und 47)“ ist unverständlich; der Befund zur Grundvergütung im § 49b sagt nichts Belegtes (kein Satz, Ausbildungsdienst ab dem 13. Monat bekommt sie ohnehin nicht). | Bei Gelegenheit bereinigen. |

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Frage nennt Ersatz im August 2026 und den Bezugsansatz seit 1. 7. 2026 als Annahme; Beispiel für die Zeit davor (10 229,49 Euro); Annahme im Kopf von `HGG/Sachleistungen.lean` |
| 2 | Docstrings in `HGG/Gesundheit.lean` und `HGG/Pflichten.lean`: Beim Aufschubpräsenzdienst nach dem Ausbildungsdienst wird dessen Beginn eingegeben |
| 3 | `bediensteter` aus der Unterkunftsfunktion entfernt; nur `zuweisungGegenVerguetung` (Wertung) |
| 4 | Docstring von `hoechststrafe` berichtigt |
| 5 | Umbenannt in `mitteilungInHoechstfrist`; „ehestmöglich“ nicht geprüft |
| 6 | Eingabe `amtshaftungsschadenErsetzt` in `rueckersatz` |
| 7 | Satz umbenannt in `wohnkosten_ohne_aussage`, Befund nennt § 24 Abs 2 |
| 8 | Konstruktor `diversion` auf das Ermittlungsverfahren beschränkt, Abgrenzung genannt |
| 9 | Lesart 0 in `HGG/Pflichten.lean` (§ 24 Abs 1 und 3) |
| 10 | Befund ergänzt |
| 11 | `meldepflicht` und `bestattungskosten` ergänzt, Schlüssel zu § 18 Abs 3 eingegrenzt, Rest unter Nicht modelliert |
| 12 | Annahmen in den Fragen ergänzt |
| 13 | `zulaessig` für die öffentliche Anstalt berichtigt |
| 14 | `dreizehnterMonat` für den 29. 2. berichtigt, mit Beispiel |
| 15 | Docstring nennt Abendessen und Frühstück |
| 16 | Integration folgt in eigenem Schritt; Verweis in `HGG/Besoldung.lean` berichtigt |
| 17 | Abfrage zu § 51 nachgeholt, im Kopf vermerkt |
| 18 | Konstanten entfernt, soweit ohne Aussage; §§ 57, 58 unter Nicht modelliert; Klammersatz und Befund berichtigt. Reine Weitergabefunktionen mit Stichtag bleiben, weil sie den Geltungsbeginn tragen |
