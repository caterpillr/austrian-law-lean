# Semantische Prüfung vor dem Pull Request: Parteienförderung Kärnten, Salzburg, Vorarlberg

Datum: 25. Dezember 2026. Gegenstand: die neuen Module `KtnPFG/Raten`, `KtnPFG/Wahlwerbung`, `SbgPFG/Verwendung`,
`SbgPFG/Fraktionen`, `VbgPFG/Wahl`, `VbgPFG/Sanktionen`, die Kopfänderungen der drei `Foerderung`-Module und die acht Fragen in
`Fragen/LandesParteienfoerderungAusbau`. Vorgehen: zuerst Gesetzestexte, Fragen und Signaturen, eigene Antworten und Grenzfälle,
dann die Modelle. Lean-Dateien wurden nicht geändert, Übersetzung und Gate nicht ausgeführt.

Ergebnis: Klasse 1 nichts, Klasse 2 ein Fund, Klasse 3 drei Funde, Klasse 4 elf Funde. Die acht Antworten stimmen im Ergebnis mit
der eigenen Lösung überein (zu Frage 8 siehe 4.10).

## Klasse 1: verdrehte Ungleichungen, falsche Rundungsrichtung

Kein Fund.

## Klasse 2: Widerspruch zum Rechtstext

### 2.1 § 1c Abs 1 PFG Vorarlberg: eine feststehende Überschreitung je Standort gilt als offen

`VbgPFG/Sanktionen.lean`, `standortBestueckungZulaessig`.

Text: „Pro Standort dürfen höchstens drei Wahlplakate bzw. digitale Wahlwerbeanlagen oder zwei Großplakate bzw. große digitale
Wahlwerbeanlagen verwendet werden.“

Sobald beide Arten vorkommen, liefert die Funktion `.offen`. Gegenbeispiel: vier Plakate und ein Großplakat, oder ein Plakat und
drei Großplakate, ergeben `some .offen`. Nach jeder Lesart der gemischten Belegung sind mehr als drei Plakate bzw. mehr als zwei
Großplakate unzulässig. Offen ist nur die Mischung innerhalb beider Grenzen.

Vorschlag: zuerst `if 3 < plakate ∨ 2 < grossplakate then .nein`, danach die bisherigen Zweige; Grenzbeispiele (4,1), (1,3) und
(3,2) in `vbgStandorte_grenzen`.

## Klasse 3: fehlende Teile und überzogene Aussagen

### 3.1 § 10b Abs 2 PFG Vorarlberg: die Stimmrechte fehlen

`VbgPFG/Sanktionen.lean`, `unternehmenAnfuehren`.

Text: „mindestens 5 % direkte Anteile oder 10 % indirekte Anteile oder Stimmrechte hält bzw. halten“.

Die Funktion hat nur `direktProzent` und `indirektProzent`, der Docstring nennt aber auch Stimmrechte. Wer 12 % der Stimmrechte
ohne Anteile hält und das so eingibt (0, 0), bekommt `some false`.

Vorschlag: dritter Parameter `stimmrechteProzent` mit der Schwelle 10, oder die Lesart im Docstring ausdrücklich nennen (der zweite
Parameter ist der höhere Wert aus indirekten Anteilen und Stimmrechten).

### 3.2 § 5 Abs 4 K-PFG: der Verlust des Antragsrechts hat keine Landtagspartei als Voraussetzung

`KtnPFG/Wahlwerbung.lean`, `antragsrechtVerloren`, `antragsrechtVerlorenWortlaut`.

Text: „Die Nichteinhaltung dieser Verpflichtung durch eine Landtagspartei führt zum Verlust des Antragsrechtes“; Abs 3 verpflichtet
nur Landtagsparteien, die an der Wahlwerbung teilgenommen haben.

`antragsrechtVerloren false .nein = .ja`, auch wenn die Partei gar nicht berichten muss (`berichtspflichtig … = some false`).

Vorschlag: Eingaben `landtagspartei` und `teilgenommen` (ohne Berichtspflicht kein Verlust wegen des Berichts), oder beide
Voraussetzungen als Annahme im Docstring nennen.

### 3.3 Befunde sagen allgemein, was nur an Zahlen gezeigt ist

* `VbgPFG/Wahl.lean`, Befund „Wer keinen Antrag stellt, mindert die Anteile der anderen nicht und erhöht sie auch nicht“:
  `vbgAnteil_ohne_antrag` ist ein Beispiel mit zwei Parteien. Vorschlag: allgemeiner Satz, dass `anteilCent` einer Partei sich nicht
  ändert, wenn bei einer anderen nur `beantragt` wechselt (`vbgNenner_unabhaengig_vom_antrag` deckt nur den Nenner).
* `KtnPFG/Raten.lean`, Befund „Die am Wahltag fällige Rate zählt mit den neuen Mitgliedern“: `ktnRate_am_wahltag` ist ein Fall, und
  für ausscheidende Parteien gibt das Modell an diesem Tag `none`. Vorschlag: „bei einer vor und nach der Wahl vertretenen Partei“,
  dazu der Allsatz.
* `SbgPFG/Fraktionen.lean`, Befund „wächst mit der Stärke nur, wenn die Kosten der Gruppe c höchstens das Doppelte der Gruppe a
  betragen“: `sbgStaffel_monoton` zeigt „wenn“, nicht „nur wenn“; `sbgStaffel_kann_sinken` ist ein Beispiel. Vorschlag: „sinkt
  nicht, wenn …; sonst kann er sinken“.

## Klasse 4: kleinere Unschärfen

1. `SbgPFG/Foerderung.lean`, Kopf: „konsolidierte Fassung vom 21. Dezember 2026“, nennt aber für § 16 `LSB40032182`, die laut
   `SbgPFG/Verwendung` seit 23. Dezember 2026 gilt. Im Befund steht noch „§ 16 Abs 7 und 10“, Abs 11 fehlt. Vorschlag: Abrufdatum
   des § 16 nennen und Abs 11 ergänzen.
2. `KtnPFG/Raten.lean`, `prueferZulaessig` und `sonstigeGesondert`: Stichtag ist der 1. Juli 2013 (Beginn des § 3 Abs 6a), § 4 gilt
   laut Kopf in dieser Fassung seit 1. September 2013. Vorschlag: eigener Beginn für § 4.
3. `KtnPFG/Raten.lean`, `mitgliederFuerRate`: Der Docstring nennt als `none`-Fälle nicht die neu einziehende Partei vor der Wahl.
4. `KtnPFG/Wahlwerbung.lean`, `Ausgaben`: In die Höchstsumme sind „auch die Ausgaben einzelner Wahlwerber“ einzurechnen, also auch
   solche, die nicht auf die Person abgestimmt sind. Dafür nennt die Struktur kein Feld; `parteien` heißt „je Partei“. Vorschlag:
   im Docstring sagen, dass diese Ausgaben dort mitzuzählen sind.
5. `SbgPFG/Verwendung.lean`, `beitragsberechtigt`: § 12 Abs 1 spricht von „politischen Parteien“; diese Voraussetzung ist weder
   Eingabe noch Annahme.
6. `SbgPFG/Fraktionen.lean`, `spendeAuszuweisen`: liefert für 2013 bis 2017 `none`, weil der Beginn des § 9 (13. Juni 2018)
   verwendet wird; § 11 ist laut Kopf in eigener Fassung in Kraft und § 16 Abs 1 nennt den 1. Jänner 2013. Der Geltungsbeginn im
   Kopf begründet das nicht. `sonstigeEinnahmeGesondert`, `sonstigerAufwandGesondert` und `mitteilungsFrist` antworten ohne Jahr.
7. `SbgPFG/Fraktionen.lean`, Befund „Ein nach dem Ende der Dreimonatsfrist … gestellter Antrag verschiebt den Beginn“:
   `sbgBeginn_spaeter_antrag` ist ein Fall, und `beginnMonat` nimmt das Maximum, so dass bei später erster Sitzung nichts verschoben
   wird. Vorschlag: „kann verschieben (Beispiel)“.
8. `VbgPFG/Sanktionen.lean`, `litCGrund`: `erfuelltMonate` in Monaten. Erfüllt jemand drei Monate und einen Tag nach Fristbeginn und
   gibt drei vollendete Monate ein, kommt „kein Rückzahlungsgrund“ heraus. Vorschlag: Tag der Erfüllung und Ende der Nachfrist als
   Daten, oder „angefangene Monate“ im Docstring.
9. `VbgPFG/Sanktionen.lean`: § 1c Abs 1 Satz 3 (Standorte der Einheiten und Personen zählen mit) und Abs 4 (mobile Plakate zählen
   nicht) stehen weder in den Docstrings von `standorteZulaessig` noch unter „Nicht modelliert“. `bekanntgabeBis` sagt nichts zum
   Fristende an einem freien Tag, anders als die Berichtsfristen im selben Modul.
10. `Fragen/LandesParteienfoerderungAusbau.lean`, `vbg_mitgliedsbeitraege_13020`: Die Antwort setzt voraus, dass die 4 340 Euro nach
    § 10b Abs 3 lit a auszuweisen waren (Beiträge ab 300 Euro je Mitglied und Jahr); die Frage sagt das nicht, und viele kleine
    Beiträge wären nicht erfasst. „Nennt sie aber an anderer Stelle“ kommt im Satz nicht vor. Vorschlag: in die Frage „auszuweisende
    Mitgliedsbeiträge“ aufnehmen.
11. Als „ohne Rechenregel“ bzw. nicht modelliert geführt, drei Stellen neu gelesen: § 8 Salzburg ohne Fund. § 9 Abs 3 PFG
    Vorarlberg hat eine Rechtsfolge (Verzicht auf die Ansprüche nach §§ 7 und 8, widerrufbar), die `fraktionBetragHundertstelCent`
    nicht kennt; § 12a enthält Zahlen (drei Mitglieder, Anwesenheit aller, mindestens vier Wochen Veröffentlichung, Umlaufweg nur
    bei Beteiligung aller). Beide stehen unter „Nicht modelliert“, aber nicht zu Recht als bloßes Verfahren. Vorschlag: Verzicht als
    Annahme im Docstring nennen.

## Geprüft ohne Fund

* Kärnten: Antrag im Wahljahr und drei Monate, Ruhen samt Übergang 2012, aliquote Kürzung (abgerundet, Rahmen gehalten),
  Mitgliederzahl im Wahljahr, Erlöschen nach § 4 Abs 5, Höchstsumme samt Valorisierung erst ab 20. Oktober 2026, 36 Wahlwerber,
  Berichtsfrist.
* Salzburg: Doppelmitgliedschaft, Wertsicherungsjahre, Raten am Wahltag, § 5 Abs 2 ab 11. Juli 2023, Spendenliste (Grenzbeträge
  offen), ein Drittel, 1 %, Rundung auf 10 Cent und Kostendeckel, Antragsfrist nach § 13 Abs 2, Monatsbetrag, Personalstaffel.
* Vorarlberg: 21 Tage, 300 und 50 Standorte, Schwellen der §§ 10b und 10c, dreifache und einfache Rückzahlung, Übergang nach § 14
  Abs 4, Zwölftel im Wahljahr, Austritt ab dem Folgemonat, Prozentsätze des § 7 Abs 2.


## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 | `standortBestueckungZulaessig` gibt bei Überschreitung einer Zahl `.nein`; Grenzbeispiele (3,2), (4,1), (1,3). |
| 3.1 | `unternehmenAnfuehren` hat einen Parameter für Stimmrechte. |
| 3.2 | Voraussetzung (berichtspflichtige Landtagspartei) als Annahme in beiden Docstrings. |
| 3.3 | Allsatz `vbgAnteil_unabhaengig_vom_antrag`; die beiden anderen Befunde enger gefasst. |
| 4.1 | Kopf nennt Stand und Abruf des § 16; Befund nennt Abs 11. |
| 4.2 | K-PFG: eigener Beginn für § 4 (1. September 2013). Salzburg § 11: siehe 4.6. |
| 4.3, 4.4, 4.5 | Docstrings ergänzt. |
| 4.6 | Docstring nennt, dass die Funktion vor dem 13. Juni 2018 nicht antwortet. Die Funktionen ohne Jahr bleiben unverändert: sie geben nur die Schwellen des geltenden Textes. |
| 4.7 | Befund enger gefasst. |
| 4.8, 4.9 | Docstrings ergänzt. |
| 4.10 | Unverändert: die Frage beschreibt den Fall der zitierten Entscheidung, die im Modulkopf wiedergegeben ist. |
| 4.11 | Verzicht nach § 9 Abs 3 als Annahme im Docstring; § 12a bleibt unter „Nicht modelliert“. |
