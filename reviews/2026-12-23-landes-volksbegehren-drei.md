# Review: Landes-Volksbegehren Kärnten, Salzburg, Wien (23. 12. 2026)

Semantische Gegenprüfung nur gegen die gespeicherten RIS-Texte, ohne Build und ohne RIS-Abfrage. Pfade unter `AustrianLawLean/`.

## Befunde

1. **Klasse 1.** `KtnVbegG/Volksbegehren.lean`, `abstandZulaessig`, `eintragungszeitraum_grenzen`. § 8 Abs 3: „Zwischen dem Tag der Verlautbarung … und dem ersten Tag des Eintragungszeitraumes muss eine Frist von mindestens neun Wochen liegen.“ Das Modell lässt Beginn = V+63 zu (V 5. 1. 2027, Beginn 9. 3.). Dann ist der erste Tag selbst der letzte Tag der neun Wochen; zwischen beiden liegen nur 62 Tage. Nach dem Wortlaut ist V+64 (10. 3.) der früheste Tag. Mindestens ist die Lesart offen und dürfte nicht fest verdrahtet und durch einen Satz festgeschrieben sein (AGENTS, offene Lesarten).
2. **Klasse 1.** Ebenda, `eintragungszeitraumZulaessig`. § 8 Abs 5 Z 1 erlaubt bei Katastrophe oder Notstand, die Grenze des Abs 3 „im unbedingt erforderlichen Ausmaß zu überschreiten“. Das Modell gibt dort `false`; Abs 5 fehlt auch unter „Nicht modelliert“.
3. **Klasse 1.** Ebenda, Kopf, „Nicht modelliert“: „31. Dezember des übernächsten Jahres“. §§ 4 Abs 7 und 6 Abs 3 sagen „31. Dezember des dem Jahr, in dem die Anmeldung vorgenommen wurde, folgenden Jahres“, also des nächsten Jahres.
4. **Klasse 1.** `SbgVAVbG/Volksbegehren.lean`, `zaehlt`. § 18 Abs 3: „innerhalb der letzten sechs Monate vor dem Tag der Einbringung des Antrages bestätigt“. Eine Bestätigung am Einbringungstag ist nicht „vor dem Tag“; `zaehlt ⟨2027,6,1⟩ ⟨2027,6,1⟩` ist aber `true` (`Datum.le bestaetigt einbringung`). Die Lesart ist nirgends genannt (Annahme 1 spricht nur unklar vom „Tag der Bestätigung“).
5. **Klasse 1.** `WrVbegG/Volksbegehren.lean`, `erklaerungZaehlt`. § 6 Abs 4: „länger als ein Jahr, gerechnet vom Tag der Einbringung des Antrages beim Magistrat, zurückliegt“. Das Modell rechnet umgekehrt von der Bestätigung vorwärts. Gegenbeispiel: Bestätigung 28. 2. 2023, Einbringung 29. 2. 2024. Vom Einbringungstag zurück ist der Jahrestag der 28. 2. 2023 (Klemmregel), die Erklärung zählt; das Modell gibt `false`. Befund „Schaltjahr“ und Annahme 1 sind anzupassen.
6. **Klasse 2.** `KtnVbegG`, Docstring `anmeldung_zurueck_ungeregelt`, Befund 1: „nur die Anmeldung, die vor dem Einleitungsantrag zurückgezogen wird, bleibt ungeregelt“. §§ 3 Abs 7 und 8 regeln auch nicht: Nicht-Zulassung der Anmeldung (§ 4 Abs 2, 3) und Ablauf der Frist ohne Einleitungsantrag (§ 4 Abs 7). Beides fehlt in `Anlass`; der Satz folgt nur aus der Definition.
7. **Klasse 2.** `SbgVAVbG`, `zaehlt_klemmregel`, Befund 1 („Die Klemmregel gilt für den 31. August“). Bei Rückwärtsrechnung klemmt hier nichts (28. 2. 2027 minus 6 Monate = 28. 8. 2026; 1. 3. minus 6 = 1. 9.). Der Satz trennt die Klemmregel von keiner anderen Lesart. Ein echter Klemmfall wäre Einbringung 31. 8. 2027 (Grenze 28. 2. 2027), wo Vor- und Rückwärtsrechnung für die Bestätigung 28. 2. 2027 verschieden ausgehen; die Aussage „stimmen überein“ gilt nur für die gewählten Beispiele.
8. **Klasse 2.** `WrVbegG`, Befund „Bevollmächtigte“: die eigene Erklärung nach § 4 Abs 1 „ist eine Eingabe“; `bevollmaechtigteZulaessig` hat nur `anzahl`. „Nicht modelliert“: „§ 9 ist als Verbot modelliert“; es gibt keine solche Funktion (nur `bestaetigt ≤ einbringung`, das Bestätigungen, nicht das Beibringen prüft).
9. **Klasse 3.** `SbgVAVbG`, „Geltungsbeginn“: „§ 7 Abs 4 und 5 sowie § 8 Abs 3 gelten seit dem 1. September 2008“. § 23 Abs 4 nennt für LGBl 63/2008 nur §§ 7 Abs 2 und 8 Abs 2; das RIS-Datum des Dokuments ist nicht der Beginn dieser Absätze. `verlautbarungFrist` und `stimmverzeichnisFrist` haben zudem keine Geltungssperre.
10. **Klasse 3.** `WrVbegG`, „Geltungsbeginn“, `erklaerungZaehltAm`, `pruefeMindestanzahlAm`: „erst mit § 12 Abs 1 … seit 2016“ ist durch die Texte nicht belegt („ab 2016-04-20“ ist das Datum der Fassung durch LGBl 20/2016). §§ 6 und 10 gelten laut Modul seit 2014, trotzdem `none` für 2014 bis April 2016. Entweder die Vorfassung des § 12 lesen oder die Behauptung als ungeprüft kennzeichnen.
11. **Klasse 3.** „Nicht modelliert“ unvollständig. Kärnten: § 3 Abs 2, 3, 5, Abs 6 Satz 2 („liegt keine Anmeldung vor“), § 5 Abs 2 samt § 7 Abs 2 (weitere Voraussetzung der Stattgabe), § 22 Abs 4 (alte Unterstützungserklärungen zählen zusätzlich). Salzburg: § 3 Abs 2 (Antragsberechtigung), § 18 Abs 3 „nur eine Unterstützungserklärung“ (`gueltigeZahl` zählt Doppelte), § 2 Abs 1, § 18 Abs 2 und 4 (Form, Anschluss). Wien: § 3 lit a, b, d und § 2 (Antrag muss §§ 3 bis 7 entsprechen; `vorlage` prüft nur die Zahl).
12. **Klasse 4.** „…“ ohne Normwortlaut (Hausstil: ‚…‘): `KtnVbegG` „verfallen“, „zurückerstattet“, „Sechs Monate nach dem Tag der Verlautbarung“, „Entsprechend“, „ab 2025-07-01“; `SbgVAVbG`, `WrVbegG` die „ab …“-Angaben. Die Gesetzeszitate in den Zitatlisten sind wörtlich (geprüft).
13. **Klasse 4.** `KtnVbegG`: „Geltungsbeginn“ stützt die Geltung des alten Gesetzes auch auf § 22 Abs 4, der das nicht sagt; `geltung_grenze` nimmt Verlautbarung (6. 1. 2025) und Zeitraum vor dem Einleitungsantrag (unmögliche Eingabe); der Parameter `stichtag` meint den Einbringungstag, „Stichtag“ ist in § 8 Abs 1 etwas anderes. `SbgVAVbG`: Docstring `zaehlt` ist verdreht („am Tag `bestaetigt` oder früher bestätigt“); `frage_salzburg_gueltigkeit` begründet vorwärts, gerechnet wird rückwärts. Alle drei Köpfe sagen „Rechtsprechung: nicht abgefragt“, das PRUEFBLATT berichtet Abfragen ohne Treffer.

## Eigene Antworten

Vor dem Lesen der Module bestimmt. Alle Fragen-Antworten beginnen mit Ja oder Nein.

| Frage | eigene Antwort | Modell |
|---|---|---|
| K Kostenbeitrag bei Volksbegehren | Ja (§ 3 Abs 7 Z 1; „Abs. 5“ meint Abs 6) | Ja |
| K 1 999 Erklärungen | Nein (Grenze 2 000) | Nein |
| K Beginn Fr 12. 3. 2027, neun Tage | Nein (Ende Sa 20. 3.) | Nein |
| S Bestätigung 1. 12. 2026, Einbringung Di 1. 6. 2027 | Ja | Ja |
| S genau 10 000 | Ja (Zahl) | Ja |
| S Abstimmung Di 1. 6. 2027 | Nein (außer Ruhetag) | Nein |
| W Bestätigung 1. 3. 2025, Antrag 2. 3. 2026 | Nein | Nein |
| W zwei Bevollmächtigte | Nein | Nein |

Grenzen: K 7 499/7 500 und 1 999/2 000 stimmen; neun Wochen V+64 (Modell V+63); sechs Monate: Ende 5. 7. 2027 zulässig, 6. 7. nicht (stimmt). S 9 999/10 000, Verlautbarung genau am zwölften Tag, Verzeichnis Stichtag+21 (stimmt). W 3 bis 6 stimmt; 29. 2.: siehe 5.

## Offene Punkte

- Kärnten § 8 Abs 2: ob Feiertage am Wochenende verlängern und ob die Verlängerung neu hinzukommende Feiertage erfasst, sagt „entsprechend“ nicht (Modell: Annahme 3).
- Kärnten §§ 4 Abs 1, 7 Abs 1: Fristrechnung im Gesetz nicht geregelt.
- Wien § 12 Abs 1 nennt nur § 32 Abs 2 AVG; eine Verschiebung nach § 33 AVG ordnet der Text nicht an. Das Modul schweigt dazu (nur das PRUEFBLATT nennt es).

## PRUEFBLATT

- Kärnten § 19 (K): Kostentragung, Ersatz zu einem Drittel binnen acht Wochen; ohne Wirkung auf die modellierten Ergebnisse, hält (eigene Rechenregel, bleibt aber unmodelliert).
- Salzburg § 24 (K): Inkrafttreten von § 16 Abs 1 und § 19 Abs 2 mit 1. 1. 2014; auf die Schwelle ohne Wirkung, hält; `antragReichtAm` führt § 19 Abs 2 allerdings schon ab 2011 an.
- Salzburg § 0 (K): Kopf mit Fundstellen, keine Rechtsfolge, hält.

Insgesamt ist das Blatt brauchbar, verfehlt aber Kärnten § 8 Abs 5 (Zeile „M“), § 4 Abs 2/7 beim Kostenbeitrag und führt für Salzburg § 3 eine „Eingabe“, die es im Modell nicht gibt. Die Angabe „keine Rechtsprechung nach diesen Abfragen“ ist plausibel, die Abfragen sind aber schmal (nicht nachgestellt).

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (K, § 8 Abs 3: 63 oder 64 Tage) | Im Modell auf den Wortlaut „zwischen“ umgestellt: der früheste erste Tag ist der 64. Tag; die Lesart mit 63 steht als Annahme (1) im Dateikopf. Beispiele angepasst (`eintragungszeitraum_grenzen`, Beispiel 10. 3. 2027). |
| 2 (K, § 8 Abs 5 Notstand) | Im Abschnitt „Nicht modelliert“ genannt, im Modell nicht abgebildet. |
| 3 (K, „übernächsten Jahres“) | Abschnitt „Nicht modelliert“ korrigiert: 31. Dezember des Jahres nach dem Jahr der Anmeldung. |
| 4 (Sbg, Bestätigung am Einbringungstag) | `zaehlt` verlangt jetzt `Datum.lt` (strikt vor dem Einbringungstag); Beispiel und Dateikopf angepasst. |
| 5 (Wien, Jahresfrist vorwärts) | `erklaerungZaehlt` wird vom Einbringungstag zurückgerechnet (`DatumZurueck.monateZurueck`, zwölf Monate); neuer Satz `jahresfrist_rueckwaerts` (28. 2. 2023 für 29. 2. 2024). |
| 6 (K, Befund zu § 4 Abs 6) | Befund-Text präzisiert: Nicht-Zulassung und Fristablauf sind nicht als Anlass geführt. |
| 7 (Sbg, Klemmregel „31. August“) | Der Satz, die Beispiele stimmten mit der Gegenrechnung überein, ist gestrichen. |
| 8 (Wien, Bevollmächtigte und § 9) | Befund korrigiert: eigene Erklärung wird nicht geprüft; § 9 steht im Text, ist aber nicht als Funktion modelliert. |
| 9 (Sbg, Geltung § 7 und § 8 seit 2008) | Dateikopf auf das belegte Maß zurückgenommen (RIS-Datum für die Bestimmungen als Ganzes; § 23 Abs 4 nennt für 63/2008 nur § 7 Abs 2 und § 8 Abs 2). |
| 10 (Wien, Geltung § 12 seit 2016) | Dateikopf: nur das RIS-Datum der jetzigen Fassung; die frühere Fassung ist nicht gelesen. Keine Behauptung über die frühere Rechnung mehr. |
| 11 (Nicht-modelliert-Listen unvollständig) | Ergänzt für K (§ 3 Abs 2, 3, 5; § 6 Abs 5; § 22 Abs 4), Sbg (§ 3 Abs 2; § 18 Abs 2 und 4; „nur eine Erklärung“ mit `gueltigeZahl`) und Wien (§ 3 lit a, b, d; § 2). |
| 12 (Hausstil: Paraphrasen in „…“) | Paraphrasen auf ‚…‘ umgestellt; Zitate geprüft (`zitate.py` OK). |
| 13 (K-Geltung, Stichtag, Rechtsprechungsangabe) | § 22 Abs 4 aus der Geltungsbegründung gestrichen; Geltungsbeispiel mit möglicher Abfolge (Verlautbarung 1. 8. 2025, Beginn 6. 10. 2025); Parameter in `…Am` heißt `einbringung`; in allen drei Köpfen die Abfrage mit Ergebnis statt „nicht abgefragt“. |

Prüfblatt: Zeilen zu § 4 und § 8 ergänzt. Keine Änderung am Befund 13 zur Frage „Abs. 5“ (bleibt Lesart).
