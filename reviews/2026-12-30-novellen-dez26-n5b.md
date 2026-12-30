# Novellen Dezember 2026, Paket N5b (EStG 1988)

Stand 30. Dezember 2026. Grundlage: Hashvergleich der Gesamtfassung, neuer Text im RIS, BGBl. I Nr. 129/2026
(Abgabenänderungsgesetz 2026) und die Übergangsbestimmungen in § 124b Z 497 und 505 bis 514.

Die neuen Fassungen aus BGBl. I Nr. 129/2026 ohne eigene Übergangsbestimmung (§§ 4, 15, 17, 27, 93, 107 und Teile
der §§ 32, 33) stehen im RIS seit 29. Dezember 2026 in Kraft. Ob sie schon für die Veranlagung 2026 gelten, ist nicht
entschieden; wo es um ein gerechnetes Ergebnis geht, gibt das Modell für 2026 dann „offen“ (kein Betrag).

## Änderungen

| Gesetz | Stelle | gilt ab | was sich ändert | was angepasst wurde |
|---|---|---|---|---|
| EStG | § 17 Abs 1 letzter Satz | 29. 12. 2026 | Buchwertabgänge im Zusammenhang mit bestimmten Einkünften sind zusätzlich zum Pauschale abzuziehen | `Pauschalierung.basisGewinnImJahr` (ab 2027 oder ohne Abgänge ein Betrag, sonst offen), Änderungstest |
| EStG | § 37 Abs 5, § 124b Z 510 | Veranlagung 2027 | ab 60 ohne Einstellung der Erwerbstätigkeit, nur einmal im Leben, nicht für kapitalistische Mitunternehmer; Übergang mit 55 000 Euro für Altfälle | `Progressionsermaessigung.ausserordentlichGrundImJahr` und `altfallSchaedlich`, Änderungstest, neue Zeile auf der Altersgrenzen-Seite |
| EStG | § 63 Abs 3 | 1. 1. 2027 | Pflegemehraufwendungen im Freibetragsbescheid | `Freibetragsbescheid.bescheidAbs3MitPflege`, Änderungstest |
| EStG | § 77 Abs 5, § 124b Z 513 | Lohnzahlungszeiträume nach 2025 | Änderungen der Lohnsteuerberechnung für das Vorjahr durch Aufrollen bis 15. Februar | `LohnkontoEinbehaltung.aenderungDurchAufrollenZulaessig`, Änderungstest |
| EStG | § 79 Abs 2, § 124b Z 513 | wie oben | Neuberechnung für das Vorjahr ist bis 15. Februar abzuführen | `AbfuhrHaftung.abfuhrVorjahresNeuberechnung` |
| EStG | § 26 Z 9 (BGBl. I Nr. 62/2026, § 124b Z 497) | 2027 | Telearbeitspauschale des Arbeitgebers | `Arbeitgeberleistungen.telearbeitspauschaleImJahrFreiCent`, Änderungstest |
| EStG | § 16 Abs 1 Z 7 und 7a (§ 124b Z 497) | 2027 | keine Kürzung um Telearbeitspauschale mehr, keine Differenzwerbungskosten | `WerbungskostenAllgemein.telearbeitDifferenzImJahrCent`, `digitaleArbeitsmittelAbzugImJahrCent` |
| EStG | § 32 Abs 4 Z 1, § 124b Z 507 | 11. 10. 2027 | Tag des Zuflusses für Aufzeichnungen | `SonstigeEinkuenfte.recordTagNachFassung`, Änderungstest |
| EStG | § 32 Abs 5 | Veranlagung 2027 | Photovoltaik-Einkünfte zu einer anderen Einkunftsquelle | `SonstigeEinkuenfte.photovoltaikZurAnderenQuelle` |
| EStG | § 32 Abs 4 Z 2 | 29. 12. 2026 | neuer Satz, die Satzzählung verschiebt sich | Schlüssel nachgezogen; neuer Satz nicht modelliert |
| EStG | § 27 Abs 6 Z 1 lit f letzter Satz | 29. 12. 2026 | bei Festsetzung nur wegen verletzter Nachweispflicht bleibt die spätere Wertminderung außer Ansatz (Ausnahme: Veräußerung bis zum Ende der Beschwerdefrist) | `WegzugFolgen.bemessungBeiFestsetzung`, Änderungstest |
| EStG | § 33 Abs 7 lit a, Fassung ab 2027 | 29. 12. 2026 und 2027 | Kindermehrbetrag: Vorrang des Partners nach lit b; Fassung 2027 | `Absetzbetraege.kindermehrLitA`, `Tarifstellen.kindermehrbetragBerechtigtImJahr`, Änderungstest |
| EStG | §§ 4, 15 Abs 3, 27 Abs 5 Z 7, 93 Abs 3 | 29. 12. 2026 | vergleichbare ausländische Stiftungen; Kapitalertragsteuerabzug nur noch für Z 1 bis 3 | Zitate und Modulköpfe; nicht modelliert |
| EStG | § 107 | 29. 12. 2026 | Verweise auf das ElWG statt ElWOG 2010 | Zitate; Rechnung unverändert |
| EStG | § 68 Abs 5, § 124b Z 512 | Lohnzahlungszeiträume nach 2026 | Verschmutzungszulage unabhängig vom Reinigungsaufwand | Modulkopf |
| EStG | §§ 16, 26, 33, 34, 35, 41, 42, 63, 67, 77, 79, 99, 102 | ab 2027 | künftige Fassungen | in `stand/` als „bekannt“ mit Hash, Dokumentnummern aktualisiert |

Alte Funktionen und alte Veranlagungsjahre bleiben rechenbar. Die betroffenen Modulköpfe zitieren den neuen Text
wörtlich und nennen die Dokumentnummer. Die Gliederung der EStG-Gesamtfassung (`site/gesetze/`) wurde neu geholt.

## Gleichwertige Mutanten

`ausserordentlichGrundImJahr` (Vertauschen von `schonInAnspruchGenommen` und `kapitalistisch`) und
`digitaleArbeitsmittelAbzugImJahrCent` (Vertauschen der beiden Abzugsposten) sind gleichwertig, weil die
Rechnung in diesen Argumenten symmetrisch ist. Alle anderen Mutanten der neuen Definitionen sind getötet.

## Offenes

* Anwendung der neuen §§ 17 und 33 Abs 7 auf die Veranlagung 2026: Das Gesetz sagt nichts.
* § 105a (Aktivitätsfreibetrag, § 124b Z 514) ist nicht modelliert.
* § 16 Abs 1 Z 6 lit e (Ermessen) und die Übergänge für Photovoltaik sind nicht modelliert.
* § 37 Abs 5: Zurückbehaltung von Wirtschaftsgütern und eines kapitalistischen Anteils (Z 3 lit b) nur als Eingabe
  bzw. nicht modelliert.

## Nicht geprüft

* Rechtsprechung und Materialien zu den neuen Sätzen (nur Gesetzestext).
* Richtlinien: keine neue Stelle im Register.

## Prüfungen

Vollbau mit `--wfail`, `stellen.py` (0 Fehler; `--streng` für die geänderten Module 0 Fehler), `check_sources.sh`,
Übersichtstests, `hinweise.py`, `kernlogik.py`, `zitate_gate.py`: ohne Fehler. Kein Gate gelaufen.
