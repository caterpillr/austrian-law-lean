# Novellen Dezember 2026, Paket N5 (UGB, BAO § 125, KStG § 7, UStG)

Stand 30. Dezember 2026. Grundlage: Hashvergleich der Gesamtfassungen, neuer Text im RIS, Kundmachungen BGBl. I Nr. 6/2026
(Nachhaltigkeitsberichtsgesetz), Nr. 129/2026 (Abgabenänderungsgesetz 2026) und Nr. 130/2026; Materialien 745 BlgNR XXVIII. GP.

## Änderungen

| Gesetz | Stelle | gilt ab | was sich ändert | was angepasst wurde |
|---|---|---|---|---|
| UGB | § 189 Abs 1 Z 3, Abs 2 Z 2, § 906 Abs 58 | Geschäftsjahre ab 1. 1. 2027 | Schwelle 1 000 000 statt 700 000 Euro, Überschreitung 500 000 statt 300 000 Euro; die Jahre davor zählen an den neuen Werten | `UGB.Rechnungslegung` (Beginn des Geschäftsjahres als Eingabe, Entfall, Gegenlesart), `FirmenbuchFuehrung.gesbrEintragung`, `EStG.Gewinnermittlung`, Fall `Nebenberuflich`, Fragen `frage_bilanzieren` und `frage_bilanzieren_ab_2027`, Beträge-Seite, Befund, Änderungstest |
| BAO | § 125 Abs 1, § 323 Abs 93 | Anwendung ab Kalenderjahr 2027 | Grenze 1 000 000 Euro; für die Umsätze 2025 und 2026 schon die neue Grenze | `BAO.Pflichten120` (Anwendungsjahr und Umsatzjahr als Eingaben, Unklares `none`), Frage zum Hof, Änderungstest |
| UGB | § 198 Abs 7, § 211 Abs 1 Satz 2, § 908 Abs 11 | Geschäftsjahre nach dem 31. 12. 2026 | Disagio nicht mehr abgegrenzt; wesentlicher Finanzierungsaufwand im Erfüllungsbetrag | `BilanzAnsatzInhalt.disagio`, `PassivpostenWertansaetze.aufwandUeberLaufzeit`, Änderungstests |
| KStG | § 7 Abs 3, § 26c Z 104 | Veranlagung 2027 (Umsätze 2025 und 2026 zählen) | Umsatzschwelle für Betriebe gewerblicher Art 1 000 000 statt 700 000 Euro | nur Modulkopf; im Modell wird die Schwelle nicht gerechnet |
| UStG | § 7 Abs 1 Z 3 lit c | Lieferungen ab 1. 1. 2027 | Gepäckausfuhr erst über 100 statt 75 Euro | `UStG.Ausfuhr` (nach dem Tag der Lieferung), Änderungstest |
| UStG | § 3 Abs 3a Z 2 | Umsätze ab 1. 1. 2027 | „Abnehmer gemäß Art. 3 Abs. 4“ statt „Nichtunternehmer“ | `UStG.Lieferung.schnittstelleZ2Greift` (Tag und beide Eigenschaften als Eingaben), Änderungstest |
| UStG | § 25b Abs 1 Z 1 | ab 1. 1. 2027 | Kleinunternehmer mit Befreiung sind ausgenommen | Zitat im Modulkopf; der Personenkreis ist nicht modelliert |
| UStG | Art 3 Abs 6 | ab 1. 1. 2027 | Sonderregelung gilt als Verzicht | Modulkopf; nicht modelliert |
| UStG | § 21 Abs 11 | Fassung ab 1. 1. 2027 | Satz zur elektronischen Zustellung entfällt | Modulköpfe |
| UStG | § 28 Abs 71 und 72 | schon in der Fassung | Übergangsvorschriften | für die Daten oben verwendet |
| UStG | § 26 Abs 3 Z 2 | ab 1. 1. 2027 | Bescheid bei Verdacht eines Finanzvergehens | war schon eingearbeitet |

Die künftigen Fassungen stehen in `stand/` als „bekannt“.

Die Beträge-Seite hat einen neuen Abschnitt „Selbständige und kleine Betriebe“; in `verify/test_uebersicht_betraege.py`
sind dafür die leere Stammtabelle und die Prüfsumme des Fließtexts nachgezogen.

## Offenes

* **BAO in der RIS-Gesamtfassung:** § 125 und § 323 zeigten am 30. 12. 2026 die Änderung aus BGBl. I Nr. 129/2026 noch nicht.
  Modelliert ist die Kundmachung. Beim nächsten Standabgleich prüfen.
* **BAO, Umsatz 2024:** § 323 Abs 93 nennt nur 2025 und 2026. Hängt das Ergebnis davon ab, welche Grenze für 2024 gilt
  oder ob die Pflicht schon vor 2020 bestand, ist es `none`.
* **UGB, Übergang:** Liegt von 2025 und 2026 nur eines über einer Million Euro, gehen die Neuberechnung (§ 906 Abs 58
  Satz 2) und die Fortschreibung der alten Pflicht auseinander; beide stehen im Modul, die Frage nennt das offen.
* **§ 211 neu:** Für den neuen Satz 2 fehlt ein Stellen-Tag, weil die Tags die geltende Fassung zählen; ab 2027
  verschiebt sich dort die Satznummer. Beim Stichtag nachziehen.
* **Nicht in diesem Paket:** UStG Art 1a Abs 1, Art 25a Abs 1a (neu), § 6 Abs 1 Z 19 (Verweis auf das MTD-Gesetz),
  Anlage 1 Z 13 lit e und die Meldung zu den Anlagen 1 bis 3 im Hashvergleich; KStG § 6a (ab 2028) und § 9 Abs 3;
  die übrige BAO und das EStG.

## Prüfungen

* Vollbau mit `--wfail` erfolgreich; `verify/check_sources.sh` Exitcode 0; `verify/zitate_gate.py` und
  `verify/kernlogik.py` ohne Fehler; `tools/hinweise.py --nur-fehler` 0 Fehler.
* `tools/stellen.py`: 13 Fehler, alle im ZDG (behebt Paket N2). `--streng` für die Module mit geänderten Funktionen:
  0 Fehler, 0 Warnungen.
* `tools/zitate.py`: ein nicht gefundenes Zitat in `UGB.Rechnungslegung` (§ 221), das schon vor dem Paket dort stand.
* Mutationstests der geänderten Funktionen: Ergebnisse in den Modulköpfen.

## Nicht geprüft

* Keine neue Rechtsprechungs- oder Richtlinienabfrage zu den geänderten Stellen.
* Welches Gesetz den Satz in § 21 Abs 11 UStG streicht.
* Die Webseite wurde nicht gebaut, Links nicht im Bau geprüft.
