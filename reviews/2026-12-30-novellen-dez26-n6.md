# Novellen Dezember 2026, Paket N6: AlVG, AMPFG, ASVG und IG-L

Stand 30. Dezember 2026. Grundlage: Hashvergleich der Fassungen, Wortlaut im RIS und, wo das konsolidierte RIS die
Kundmachung noch nicht zeigt, die Kundmachung (BGBl. I Nr. 125, 137, 138 und 145/2026). Deren Wortlaut steht in den
Modulköpfen kursiv und ohne Dokumentnummer. Künftige Fassungen stehen in `stand/` unter `bekannt`.

## Stellen

| Gesetz | Stelle | gilt ab | was sich ändert | was angepasst wurde |
| --- | --- | --- | --- | --- |
| AlVG | § 1 Abs 2 lit e, § 3 Abs 1 | 1. 1. 2027 | Ausnahme ohne Altersgrenze und ohne Korridorpension | `Versicherungspflicht.einbezogen` mit Tag |
| AlVG | § 22 Abs 1 und 3, § 80 Abs 20 | 1. 1. 2027 | Korridorausnahme nur noch für laufende Bezüge (höchstens 62 Tage Unterbrechung); ausländische Pension schließt ohne Schwelle aus | `Pensionsleistungen` mit Tag, Allaussagen, Befunde-Seite |
| AlVG | § 21 Abs 1 Z 5 und Abs 3, §§ 79, 81 (BGBl. I Nr. 137/2026) | Z 5 rückwirkend 1. 1. 2026, Abs 3 ab 1. 1. 2027 | feste Abzugssätze für das Nettoentgelt (Arbeitslosenversicherung 2,95 %, Arbeiterkammer und Wohnbauförderung je 0,5 %); Nachzahlungen | `nettoAbzugssaetze`, Zitate; Nachzahlung nicht modelliert |
| AlVG | § 39b Abs 6 | 1. 1. 2027 | auch 2028 keine Valorisierung | `anpassungsfaktor` |
| AlVG | § 42 | 1. 1. 2027 | Abgeltung des Wochengelds neu; der Beitragssatz bleibt | keine Rechnung geändert, der neue Abs 5 ist nicht modelliert |
| AlVG | § 70 Abs 3 | 1. 1. 2027 | Befreiung im Beschwerdeverfahren vor dem Bundesverwaltungsgericht | `befreiungImBeschwerdeverfahrenBVwG` |
| AMPFG | § 2a | Außerkrafttreten mit Ablauf 31. 12. 2026 | war schon modelliert (Übergang § 11 Abs 6) | keine Änderung an der Staffel |
| AMPFG | § 11 Abs 7, § 10 Abs 89 (BGBl. I Nr. 138/2026) | 1. 1. 2027 bis 31. 12. 2030 | Selbständige nach § 3 AlVG: 4,43 % statt 5,9 % innerhalb der Grenzen | `beitragSelbstJahr`, Fragen, `steuern.json` |
| ASVG | §§ 32a, 32b, 459f | 1. 1. 2027 | schon mit Datumsweiche oder als Funktion modelliert | nichts zu rechnen |
| ASVG | § 248c, § 828 Abs 2 und 3 | 1. 1. 2027 | außer Kraft; weiter für Beiträge aus Zeiten vor 2027 | `gebuehrtBetrag` mit Beitragszeit |
| ASVG | § 31d Abs 3 (BGBl. I Nr. 145/2026) | 30. 12. 2026 | neue Z 4: mobile Anwendung für das Portal nach § 23 GTelG 2012 | Zitat im Kopf von `Ecard31a` |
| IG-L | ganzes Gesetz (BGBl. I Nr. 125/2026, §§ 54, 55) | außer Kraft seit 29. 12. 2026 | IG-L 2027 ersetzt Art I und VII des alten Gesetzes und das Ozongesetz | Enddatum in den vier Modulen, `altesRechtGilt`, Frage, Befund, `stand/` mit `ausser_kraft`, Hinweis in `GewO.Genehmigung77` und `Nachtraeglich79` |

Änderungstests in `AustrianLawLean/Aenderungen.lean`: `test_alvg22_2027`, `test_ampfg11_abs7`, `test_alvg39b_2028`,
`test_alvg70_2027`, `test_alvg21_abzuege_2027`, `test_alvg1_lite_2027`, `test_asvg248c_2027`, `test_igl_ende`.

## Umfang des IG-L 2027 (eigenes Paket)

55 Paragrafen in 13 Abschnitten und 8 Anlagen. Die alten Module haben 32 Definitionen; ihre Gegenstände kommen neu
wieder: Luftqualitätsnormen und Anlagen 1, 2, 4 bis 7 (§§ 3 bis 6, neue Grenzwerte, Stufe ab 2030), Ausweisung
(§§ 13, 14), Luftqualitätspläne (§§ 16 bis 24), Maßnahmen und Fahrverbote (§§ 25 bis 31), Genehmigungen (§§ 32 bis 34),
Alarmschwellen (§§ 36 bis 38), Schadenersatz und Strafen (§§ 43 bis 45), Übergang (§ 55). Zu rechnen sind vor allem die
Grenzwerte und Überschreitungen, die Fristen für Pläne, die Ausnahmen vom Fahrverbot, die Genehmigungsvoraussetzungen,
der Schadenersatz und die Strafrahmen.

## Prüfungen

Build der geänderten Module und ihrer direkten Importeure mit `--wfail`; `verify/check_sources.sh` (Exit 0);
`tools/stellen.py` (0 Fehler, für die geänderten Module auch mit `--streng`); Übersichtstests; `test_ris.py`,
`test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`; `tools/hinweise.py` und `verify/kernlogik.py` ohne Fehler.
Mutationsprüfung der geänderten Definitionen (bei `Hoeherversicherung248` des ganzen Moduls): kein Überlebender; die
Zahlen stehen in den Modulköpfen.

`verify/zitate_gate.py` meldet zwei Fehlzitate in `EStG/LohnsteuerAbzugsposten.lean`. Die Datei ist in diesem Zweig
unverändert; auf `main` ist der Fehler behoben (Commit 3335fedc8).

`tools/vorpruefung.py` meldet 21 Hinweise: gleiche Satznamen in verschiedenen Modulen, Fragen ohne Ortsangabe,
durchgereichte Eingaben und Module ohne Übersichtslink, alle an bestehenden Funktionen.

## Übersichtsseiten

Nichts ergänzt: Die Änderungen bringen keine neue Frist, Altersgrenze oder Meldepflicht, die Privatpersonen im Alltag
einhalten müssen. Der Wegfall der Altersgrenze in § 1 Abs 2 lit e AlVG betrifft keine Zeile der Altersgrenzen-Seite.

## Offenes

* IG-L 2027 formalisieren; bis dahin auch die Verweise der GewO auf das neue Recht zuordnen.
* Übergang nach § 55 IG-L 2027 (fortgeltende Verordnungen und Programme) ist zitiert, nicht gerechnet.
* BGBl. I Nr. 125, 137, 138 und 145/2026: Wortlaut mit den Dokumentnummern abgleichen, sobald das RIS konsolidiert ist.
* AMPFG § 11 Abs 7: Ob die 4,43 % auch oberhalb der Grenzen gelten, ist Lesart (Annahme 8 im Modul).
* AlVG: die Nachzahlungen nach § 81 Abs 21 und der Wochengeld-Absatz in § 42 sind nicht modelliert.

## Nicht geprüft

* Kein Gesamtbuild und kein Gate, kein Seitenbau und kein Linkcheck.
* Rechtsprechung zu den neuen Fassungen wurde nicht abgefragt.
* Die Verweisdiagramme und die Fälle wurden nur gebaut, nicht neu gegen den Wortlaut gelesen.

## Endkontrolle

Der ganze Unterschied wurde gelesen und am Normtext verglichen: AlVG § 1 Abs 2 lit e, § 22, § 39b Abs 6, § 79 Abs 193, § 80 Abs 20; AMPFG § 2a;
ASVG § 828; dazu die Kundmachungen BGBl. I Nr. 137/2026 und 138/2026 ganz und § 54 IG-L 2027. Keine Änderung nötig.
Nicht nachgelesen: AlVG §§ 3, 42, 70, IG-L 2027 § 50 und § 55, ASVG § 31d.

## Gate

Volles Gate am 30. 12. 2026 auf `12439f772` (gemeinsam mit PR #1588): alle Spalten 0 (Negativkontrollen nicht nötig, Prüfcode unverändert).
