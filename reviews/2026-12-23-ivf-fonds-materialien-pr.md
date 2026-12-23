# Zweite Gegenprüfung: IVF-Fonds-Gesetz, Materialien und Altfälle

Datum: 23. 12. 2026. Gegenstand: `AustrianLawLean/IVFFondsG/Anspruch.lean`, `Fragen/Kinderwunsch.lean`, `Faelle/Kinderwunsch.lean`,
Zeilen in `CORRECTIONS.md`. Keine Rechtsauskunft.

## Vorgehen

Zuerst Gesetzestext, Materialien, Signaturen und Fragen gelesen und selbst beantwortet, dann Modell und erstes Review verglichen.
Kein Build (Sätze gelesen, nicht vom Kernel nachgerechnet), keine RIS- oder Web-Abfrage.

| Fall | Eigene Antwort | Modell |
|---|---|---|
| Versuchsbeginn 30. 9. 2018 / 1. 10. 2018 | alte Fassung (§ 9a Abs 2) / geltende | `offen` / nach geltendem Recht: gleich |
| zwei Frauen, nur die nicht austragende steril | Nein nach ErläutRV 445 | Nein: gleich |
| vier Versuche, einer behandelte Eileiterschwangerschaft | Wortlaut Nein, Materialien Ja | `offen`: gleich |
| Frau am Tag vor dem 40. Geburtstag / am Geburtstag (Partner ebenso bei 50) | Ja / Nein | gleich |
| übrige Fragen (fünfter Versuch ohne Schwangerschaft, zwei gesunde Frauen) | Nein | gleich |

Der Stichtag ist richtig (§ 9a Abs 2: Beginne „bis 30. September 2018“; § 10 Abs 3). § 9a Abs 1 (§ 4 Abs 6) ändert am Modell nichts.

## Klasse 1 (falsches Rechtsergebnis)

Kein Fund.

## Klasse 2 (irreführend oder unbewiesen)

Die Voraussetzung `altfall a = false` kam in drei allgemeine Sätze, die Docstrings sagen sie nicht:

1. `ohne_genannte_sterilitaet_nie`: „gibt es keinen Anspruch, wie immer die übrigen Tatsachen liegen“. Der Satz beweist das nur ab
   1. 10. 2018 und dort den Grund `keineGenannteSterilitaet`. Gegenbeispiel zur Prosa: `muster` mit `[.andere]` und Beginn
   30. 9. 2018 ergibt `offen`. Ergänzen: „für Versuche ab dem 1. Oktober 2018“.
2. `anspruchW_nein_feststehend`: „alle Anträge“; gilt nicht für Altfälle (dort `offen`). Ebenso ergänzen.
3. `ohne_eileiterschwangerschaft_wortlaut`: „(alle Anträge) … kommt es auf die offene Lesart nicht an“; bei Altfällen ist
   `pruefen` `offen` und nicht `pruefenLesart false`. Ebenso ergänzen.

## Klasse 3 (Lücke)

1. Reichweite von `altfall`: Die ganze Prüfung wird `offen`, auch bei Mängeln nach § 4 Abs 1 bis 3, die § 9a Abs 2 nicht nennt
   (Versuch 2017 ohne genannte Sterilität). Das behauptet nichts Falsches, weil frühere Fassungen nicht modelliert sind. Unter
   „Geltungsbeginn“ begründet „deshalb“ aber nur Abs 4, 4a Z 7 und 6. Ein Satz dazu genügt: Auch die übrigen Voraussetzungen
   werden für Altfälle nicht geprüft.

## Klasse 4 (Wortlaut, Belege)

1. „Materialien“: Die Aussagen über die Ausschussberichte 450 und 551 sind an den vorliegenden Quellen nicht prüfbar; die
   „Erledigung“ des ersten Reviews behandelt nur das Vorblatt. Volltext als gelesen belegen oder die zwei Sätze streichen.
2. „Geltungsbeginn“: „§ 4 seit 7. 7. 2021“ und „BGBl. I Nr. 129/2021 hat § 4 Abs 4a geändert“ sind an den vorliegenden Quellen
   ebenfalls nicht prüfbar (der Gesetzestext nennt nur die Novelle).

## Geprüft ohne Fund

* „Erledigung“ des ersten Reviews: die Änderungen zu 2.1 bis 2.4, zum Vorblatt (die Datei sagt dasselbe), zu `CORRECTIONS.md`,
  zur Dokumentation der Eileiterschwangerschaft und zu Klasse 4 sind vorhanden.
* Die neuen Zitate aus Gesetz und Materialien stehen in den Quellen. Die unveränderten Zitate aus VwGH-Entscheidung und
  Broschüre wurden nicht geprüft (Quellen lagen nicht vor).
* Richtung und Grenzen der übrigen neuen Sätze (`lesart_materialien_weiter`, `verbraucht_nachMaterialien_le`,
  `versuchGedeckt_nachMaterialien`, `pruefen_monoton`, `altfall_grenze`, `fuenfter_nach_eileiter`, `eileiter_*`,
  `nur_partnerin_steril`); `sterilitaet_der_partnerin_unerheblich` ist als Entfaltung ausgewiesen. Die Voraussetzungen sind
  erfüllbar.
* Die drei Zeilen in `CORRECTIONS.md` beschreiben alt und neu richtig (Issue-Nummern nicht geprüft).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| Klasse 2.1 bis 2.3 (Voraussetzung in Docstrings) | Alle drei Docstrings sagen jetzt „ab 1. Oktober 2018“. |
| Klasse 3 (Reichweite von `altfall`) | Unter „Geltungsbeginn“ ergänzt: die ganze Prüfung ist für Altfälle offen. |
| Klasse 4 (§ 4 seit 7. 7. 2021, BGBl. I Nr. 129/2021) | Am RIS-Text von § 4 (`NOR40235176`: Inkrafttreten 07.07.2021, zuletzt geändert durch BGBl. I Nr. 129/2021) bestätigt. |
| Klasse 4 (Ausschussberichte 450 und 551) | Im Modulkopf als auf parlament.gv.at gelesen ausgewiesen; in dieser Prüfung nicht nachgelesen. Unverändert. |

## Nachtrag (Schlussdurchsicht, 23. 12. 2026)

* Ausschussberichte 450 BlgNR 25. GP und 551 BlgNR 24. GP auf parlament.gv.at nachgelesen: Die beiden Aussagen im Modulkopf
  stimmen. 450 sagt zum IVF-Fonds-Gesetz nur allgemein, dass es an die Rechtsprechung angepasst wird; die Begründung in 551
  betrifft nur die Abänderung des § 7.
* Zur Sterilität bei zwei Frauen fehlte der Eintrag unter ‚Spannungen‘ (Vorschlag in Issue #1064). Er ist ergänzt; das
  Ergebnis des Modells ändert sich nicht.
