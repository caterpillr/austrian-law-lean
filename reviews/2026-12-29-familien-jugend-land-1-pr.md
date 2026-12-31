# Review: Familien, Kinderbetreuung, Gewaltschutz der Länder (K-FFG, StKBFG 2019, StGschEG), zweiter Durchgang

Geprüft gegen die RIS-Texte (Fassung 29. 12. 2026), zuerst ohne Blick auf das Modell, danach Modell, Sätze, Fragen und die
Erledigungstabelle von `reviews/2026-12-28-familien-jugend-land-1.md`. LVwG Steiermark 41.25-7341/2022 im Volltext gelesen.
Nicht geprüft: kein Lean-Build, die Verordnung nach K-FFG § 6 Abs 4 selbst, das StKBBG, die Suchtreffer-Zahlen der Abschnitte
„Rechtsprechung“ in K-FFG und StGschEG. Klasse 1 falsches Rechtsergebnis, 2 irreführende Aussage, 3/4 klein.

## Klasse 1

### F1 K-FFG: Die Beträge für 2026 sind überholt (`AustrianLawLean/KFFG/Familienzuschuss.lean`, `stufen`, `monatsbetragAm`; Fragen)
§ 6 Abs 4 lässt die Beträge des Pro-Kopf-Einkommens und des Zuschusses jährlich durch Verordnung neu festsetzen. Der
„Sozialratgeber Kärnten 2026“ (Herausgeber: Amt der Kärntner Landesregierung, 5. Auflage August 2026, S. 64,
https://finkenstein.gv.at/fileadmin/finkenstein/03-Buergerservice/Gesundheit/Sozialratgeber-LK-2026.pdf) führt für 2026:
bis 367: 279; 478: 254; 596: 224; 712: 195; 824: 165; 938: 136; 1 084: 112; 1 188: 62 Euro.
Die Frage „2 Erwachsene, 2 Kinder, 36 000 Euro“ (1 071 pro Kopf) ergibt danach **112 Euro, nicht 60**. Zwischen 1 144 und
1 188 sagt das Modell `none`, es gibt aber 62 Euro. `monatsbetragAm` liefert für jeden Tag ab 1. 1. 2026 falsche Werte.
**Behebung:** Verordnung (LGBl) beschaffen (RIS-Wunsch) und als zweite Stufentabelle mit Geltungsdatum führen. Bis dahin:
`monatsbetragAm` ab `datumKey 2026 1 1` `none`, `monatsbetrag` als „Grundbeträge des Gesetzestextes (2025)“ benennen, die Frage
auf das Jahr 2025 beziehen und 2026 ausdrücklich als überholt nennen (Befund „Stufenbeträge“ und „Geltungsbeginn“ ebenso;
der Satz „Die Beträge des § 6 Abs 3 gelten in dieser Fassung“ reicht nicht).
Nebenbei: Die Einkommensspalten derselben Tabelle (770,20 bei 367 für 1 Erwachsenen mit 1 Kind, Faktor 2,1) stützen die
Lesart „1,6 ersetzt 1,0“.

### F2 StKBFG: 30-Stunden-Grenze verkehrt (`AustrianLawLean/StKBFG/Betreuung.lean`, `kostenbeitrag`, `kostenbeitrag_grenze_30`, Befund „Unter 30 Wochenstunden“)
„für ein Betreuungsausmaß von mindestens 30 Wochenstunden kein Kostenbeitrag“ heißt: Mindestens 30 Stunden sind frei. Das
Modell sagt für 29 Stunden `nichtGeregelt` (20 Stunden wären also nicht frei) und für 40 oder 50 Stunden `frei` (gar kein
Beitrag). Dagegen § 9 Abs 1: Im Pflichtjahr sind „nur Betreuungszeiten ersatzfähig …, die nicht über § 8 abgegolten werden
können“, es gibt also beitragspflichtige Zeiten über das freie Ausmaß hinaus. Die Sozialstaffel rechnet je zwei tägliche
Stunden; 30 Wochenstunden sind sechs am Tag, wie im LVwG-Erkenntnis (»für sechs Tagesstunden ohne Verpflegung«).
**Behebung:** `wochenstunden ≤ 30` ergibt `.frei`; darüber ein eigener Ausgang (die ersten 30 Stunden frei, für den Rest
verbietet § 8 nichts). Satz (`29 → frei`, `30 → frei`, `31 → darüber`), Docstring, Befund und Kopf anpassen. Die Antwort der
Frage (30 Stunden) bleibt.

## Klasse 2

### F3 StKBFG: Rechtsprechung falsch wiedergegeben (Modulkopf, „Rechtsprechung“, um Zeile 60)
Die zitierten Worte »pro vollem Betreuungsmonat für höchstens zehn Monate« betreffen nicht den Pflichtjahr-Beitragsersatz,
sondern die frühere Rückerstattung des Elternbeitrags an Eltern vorzeitig eingeschulter Kinder (§ 8 Abs 6 StKBFG, außer
Kraft seit 1. 1. 2024). Das Erkenntnis bestätigt die Obergrenze des § 8 Abs 2 nicht (es zitiert § 8 Abs 2 nur), und
Gegenstand ist kein „Anspruch der Eltern nach dem StKBBG“, sondern ein Antrag nach § 8 Abs 6 StKBFG (iVm § 36 StKBBG).
**Behebung:** „Die Beschwerde betraf die Rückerstattung des Elternbeitrags nach § 8 Abs 6 (damalige Fassung); zu § 8 Abs 1
bis 5 entscheidet das Erkenntnis nichts.“ Zitat und „bestätigt die Obergrenze“ streichen.

### F4 Frage Kostenbeitrag: Annahme verengt die Regel (`AustrianLawLean/Fragen/FamilieJugendLand.lean`, um Zeile 72)
„das Kind besucht einen Kindergarten in der kooperativen oder Integrationsform“. § 8 Abs 1 erfasst alle Kindergärten,
Kinderhäuser, alterserweiterten Gruppen und heilpädagogischen Kindergärten (kooperativ, Integration).
**Behebung:** „Annahme: das Kind besucht eine in § 8 Abs 1 genannte Einrichtung (keine Krippe, keine Tageseltern).“

### F5 StGschEG: „längstens zwei Wochen vor Fristablauf“ ist nicht offen (`AustrianLawLean/StGschEG/Hilfe.lean`, Befund und „Nicht modelliert“)
„längstens … vor“ heißt im österreichischen Sprachgebrauch „spätestens“. Die Lesart „nicht früher als“ würde erlauben, den
Antrag am letzten Tag zu stellen, und gäbe der Frist keinen Zweck. Die Erledigung zu G2 („offen“) trägt nicht.
**Behebung:** als „spätestens zwei Wochen vor Fristablauf“ führen, z. B. `antragRechtzeitig (tageVorFristablauf : Nat) :
Bool := decide (14 ≤ tageVorFristablauf)` mit Grenzsatz 14/13; die Frage zur Höchstdauer um „rechtzeitig beantragt“ ergänzen.

### F6 StKBFG: § 6 Abs 1 lit d fehlt in `gebuehrt`, Befund zu weit
`gebuehrt .halbtag 5 = some .halbtag` gilt nicht für heilpädagogische Kindergärten und Horte (kooperativ, Integration): dort
mindestens 6 Stunden. „Nicht modelliert“ schreibt diese sechs Stunden dem StKBBG zu; sie stehen in § 6 Abs 1 lit d StKBFG.
Der Befund „Eine zu kurze Öffnung senkt die Förderform, sie beendet sie nicht“ widerspricht `oeffnung_halbtag_grenze`
(unter 5 Stunden nichts).
**Behebung:** Docstring „nicht für die Gruppen der lit d; Nachmittagsbetreuung und Tageseltern ausgenommen“, lit d unter
„Nicht modelliert“ richtig zuordnen (oder modellieren); Befund: „senkt die Förderform; unter fünf Stunden gebührt nichts“.

## Klasse 3/4

* F7 `pflichtjahrAnspruch` prüft nur § 8 Abs 1 Z 1; Z 2 (kein Beitrag bis 30 Stunden) fehlt, der Name sagt „Anspruch“.
  Umbenennen (`pflichtjahrFoerdervoraussetzung`) oder Z 2 als Eingabe; kein Satz sichert die Funktion.
* F8 `tagesmutterFoerderungFestgestellt`: Der Parameter `erhalterOeffentlichOderPrivat` ist fast immer wahr; gemeint ist
  „tätig nach § 50 Abs 1 lit b StKBBG“ (§ 3 Abs 3). Die Voraussetzungen des § 4 (§ 29 Abs 2: auch für Tageseltern) sind
  nicht geprüft; umbenennen oder im Docstring sagen.
* F9 StKBFG „Nicht modelliert“: „Ausnahmegenehmigungen … sind eine Eingabe, das Modell rechnet ohne sie“ widerspricht sich;
  es gibt keine Eingabe. „sind nicht modelliert“.
* F10 StGschEG: Das Feld `wohnsitzSteiermark` meint den gewöhnlichen Aufenthalt; `gewoehnlicherAufenthaltSteiermark`.

## Erledigung des ersten Reviews

K1 bis K6, S1 bis S3, S5 bis S8, G1, G3, Q1 halten am Code. S4 hält für die Frage, `kostenbeitrag` selbst ist falsch (F2).
G2 hält nicht (F5). W1 bis W9: Das Wiener Modul ist nicht im Diff. „Nicht erledigt: Verordnungen“ führt zu F1. Die nach dem
Review ergänzte Rechtsprechung zum StKBFG ist falsch (F3).

## Ohne Befund

Verjährung (31. 12. 2027 ist ein Freitag), Monat der Vollendung, Antrags- und Gesamtdauer, Mindestzahlen, Ganztagszahlen,
Rückzahlung der Baukosten, Pflichtjahr-Deckel, Personenkreis und Höchstdauer im StGschEG.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | `monatsbetragAm` gibt ab 1. 1. 2026 `none`; Kopf, Befunde, Nicht modelliert und Frage nennen die Kärntner Familienzuschussverordnung 2026 (20001016, LGBl. Nr. 95/2025). Ihre Beträge sind nicht modelliert, weil die konsolidierte Fassung im RIS nur den Langtitel zeigt; Zahlen aus anderen Quellen sind nicht übernommen. |
| F2 | `kostenbeitrag`: bis 30 Stunden `frei`, darüber `ersteDreissigFrei`, als Lesart mit Gegenlesart; Satz, Befund angepasst. |
| F3 | Zitat und Aussage zur Obergrenze gestrichen; die Entscheidung ist als Fall zu § 8 Abs 6 beschrieben. |
| F4 | Annahme der Frage nennt die Einrichtungen des § 8 Abs 1. |
| F5 | `antragRechtzeitig` (spätestens 14 Tage; arbeitsfreier Stichtag offen) mit Grenzsatz; Befund und Frage angepasst. |
| F6 | `heilpaedMindestzeitErfuellt` (sechs Stunden) mit Satz; Docstring, Befund und Nicht modelliert berichtigt. |
| F7 | Umbenannt in `pflichtjahrZifferEinsErfuellt`, mit Beispiel. |
| F8 | Parameter heißt `traegerNachStKBBG`; Docstring sagt, dass § 4 nicht geprüft ist. |
| F9 | Satz berichtigt. |
| F10 | Feld heißt `gewoehnlicherAufenthaltSteiermark`. |
| aus dem Prüfblatt | Docstring von `monatsbetrag` zum Härtefall (§ 5 Abs 2); Docstring von `rueckzahlung` zur Reichweite (§ 12 Abs 2, ab 14. 9. 2020). |
