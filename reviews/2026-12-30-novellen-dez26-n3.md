# Novellen Dezember 2026, Paket N3: GSpG und EAG

Stand 30. Dezember 2026. Grundlage: Hashvergleich der Fassungen und Wortlaut im RIS.

* **GSpG:** BGBl. I Nr. 128/2026, in Kraft seit 29. Dezember 2026 (§ 60 Abs 53), mit späteren Teilen: §§ 31g bis 31i,
  51a und 56a bis 56e ab 1. Jänner 2027 (Abs 54), § 57a ab 2027, § 1 Abs 4 ab 2028 (Abs 55), Teile von § 2 Abs 3 und § 5
  nach dem 30. September 2027.
* **EAG:** BGBl. I Nr. 112/2026, in Kraft ab 1. Jänner 2027; § 5 schon seit 24. Dezember 2026.

## Stellen

| Gesetz | Stelle | gilt ab | was sich ändert | was angepasst wurde |
| --- | --- | --- | --- | --- |
| GSpG | § 2 | 29. 12. 2026 (weitere Fassung ab 1. 10. 2027) | Anbindung an das Rechenzentrum, Kosten, Aufsichtsbehörde | Zitat, Dokumentnummern, Fassung ab 1. 10. 2027 als bekannt |
| GSpG | § 4 | 29. 12. 2026 | Tombolagrenze 10 000 statt 4 000 Euro Spielkapital je Kalenderjahr; Anzeige an die Glücksspielaufsichtsbehörde | Funktion mit dem Tag der Ausspielung als Eingabe, Befunde, Fragen |
| GSpG | § 13 | 29. 12. 2026, Limit ab 1. 10. 2027 | Einzahlungslimit beim Online-Glücksspiel (250 Euro je Woche unter 26, 1 680 Euro je Monat ab 26, Abweichung ab 23) | neues Modul `GSpG.OnlineSpielerschutz` |
| GSpG | § 17 | 29. 12. 2026 | Konzessionsabgabe, Wortlaut der Z 7 | Zitat und Dokumentnummer |
| GSpG | § 25 | 29. 12. 2026 | „18.“ statt „achtzehnte“ | Dokumentnummer, Altersgrenzen-Seite |
| GSpG | §§ 28, 29 | 29. 12. 2026 | zuständige Behörde | Zitat und Dokumentnummer |
| GSpG | § 52 | 29. 12. 2026 | Online-Höchststrafe 1 000 000 Euro; Werbung auch für Spielbanken im EU-/EWR-Ausland; Teilnehmerstrafe entfällt; Ersatzfreiheitsstrafe bis sechs Wochen | Funktionen mit Tattag (und Entscheidungstag, § 1 Abs 2 VStG), Sätze |
| GSpG | § 54 | Sachverhalte ab 2027 (§ 60) | Geld in Gegenständen wird eingezogen | `geldEinziehen` |
| GSpG | § 57 | 29. 12. 2026 | Wortlaut zum Online-Glücksspiel; Video-Lotterie-Terminals entfallen (alte Konzessionen bis 31. 12. 2028). Die Sätze bleiben | Zitate, Landesabgaben-Hinweis |
| GSpG | § 57a | 1. 1. 2027 | Boni und Freispiele, Freibeträge | `einsatzCentNach`, `boniAbzugCent` |
| GSpG | § 59 | 29. 12. 2026 | Vermittlerbegriff, Haftende, Haftungsgrenze, Vermutung, Kündigungsrecht | Funktionen mit Tag, Sätze; die Wettgebühr (GebG) bleibt beim alten Vermittlerbegriff |
| GSpG | § 60 | 29. 12. 2026 | Übergangsbestimmungen | berücksichtigt in den Datumsgrenzen |
| EAG | § 5 | 24. 12. 2026, nochmals 1. 1. 2027 | Begriffsbestimmungen | Dokumentnummern, Zitate |
| EAG | § 10 | 1. 1. 2027 | intelligentes Messgerät nur mit Viertelstundenwerten | `zaehlerOk` mit Tag |
| EAG | §§ 12, 13 | 1. 1. 2027 | Viertelstunden- statt Stundenpreise | Zitate |
| EAG | § 14 | 1. 1. 2027 | Akontierung nach dem Referenzmarktpreis des Kalendermonats | `akontierungsbasis` |
| EAG | § 56 | Förderverträge ab 1. 1. 2027 (§ 103 Abs 15) | nur multifunktionale PV, bis 45 %, höchstens 150 000 Euro | neuer Abschnitt; das alte Recht bleibt für frühere Verträge |
| EAG | § 56a (neu) | 1. 1. 2027 | Zuschuss für Stromspeicher, bis 15 % | neuer Abschnitt, Zeile auf der Fristen-Seite |
| EAG | § 72 | 1. 1. 2027 | Verweise auf das ElWG | Zitat |
| EAG | § 73 | 1. 1. 2027 | keine Förderpauschale für 2027 | `pauschaleCent`, Befunde-Seite, Korrekturliste |
| EAG | §§ 80, 82, 83 | 1. 1. 2027 | Verweise, Verwendung der Herkunftsnachweise | Zitate, Dokumentnummern; keine Rechnung betroffen |

Änderungstests: `AustrianLawLean/Aenderungen.lean` (`test_gspg4_tombola`, `test_gspg52`, `test_gspg59_haftung`,
`test_gspg57a_boni`, `test_eag73_pauschale`, `test_eag_marktpraemie_2027`, `test_eag56_neu`).

## Prüfungen

Gesamtbuild mit `--wfail`, `verify/check_sources.sh`, Zitatprüfung, Hinweise und Kernlogik sind ohne neue Fehler. Die
Mutationsprüfung der geänderten Funktionen lief zweimal; danach bleiben nur Grenzfälle in `Spiel.ausnahme` (ältere Zweige,
nicht geändert) und gleichwertige Mutanten (Monatszahl 202700 statt 202701, Jahresgrenze 2027 in `pauschaleCent`).

`tools/vorpruefung.py` meldet 18 Hinweise: doppelte Satznamen in verschiedenen Modulen, Fragen ohne Ortsangabe und
Module ohne Übersichtslink (bestehende Funktionen; `fristlosKuendbar` hat keine Frist, die man versäumen kann). Zu
`speicherAntragBis` und `klagefristGewahrt` fehlt ein Hinweis auf die Fristenunterbrechung 2020; für die Speicherförderung
ab 2027 spielt sie keine Rolle.

## Von Hand geändert (bitte ansehen)

* `site/umfang.json`: beim GSpG 95 statt 81 Dokumente (samt Bundessumme), weil die Novelle neue Paragrafen bringt und die
  Gliederung sonst nicht zur Zählung passt. Die Gesamtzählung wurde nicht neu geholt.
* `verify/test_uebersicht_altersgrenzen.py`: Dokumentnummer und Prüfsumme der Zeile `spielbank`.

## Offenes

* Nicht modelliert: GSpG §§ 12a, 12b, 14, 31e, 31g bis 31i, 50a, 50b, 51a, 56a bis 56e (Netzsperren, Zahlungssperren),
  Übergang von Gegenständen 2030, § 1 Abs 4 (ab 2028). EAG §§ 56b und 97a, § 88 ab 2028.
* EAG § 15 spricht weiter vom Stundenpreis, §§ 12 und 13 ab 2027 von Viertelstundenpreisen.
* Die Novelle zum EAG enthält eine Anweisung zu § 73, die sich so nicht ausführen lässt (siehe `EAG.Foerdermittel`).
* `tools/stellen.py` meldet vier Fehler bei § 86 BAO (`BAO/Anbringen83a.lean`); diese Dateien hat das Paket nicht geändert.
  Auf `main` gibt es dazu inzwischen eine Korrektur am Rechtsstand.

## Nicht geprüft

* Rechtsprechung zu den neuen Bestimmungen.
* Landesrecht zur Teilnahme an verbotenen Ausspielungen.
* Ob es schon eine Verordnung nach § 58 EAG für 2027 gibt.
