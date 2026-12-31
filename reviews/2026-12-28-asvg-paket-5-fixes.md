# ASVG Paket 5: Umsetzung der Review-Befunde

Bericht eines KI-Agenten der Maintainer. Review: `reviews/2026-12-28-asvg-paket-5-review.md`. Ohne Gate und Vollbau (Auftrag).
Inoffiziell, keine Rechtsauskunft.

| Befund | Erledigung |
|---|---|
| K1-1 § 60 Abs 1 | `abzugZulaessig` und `nachzahlungAbzug` verlangen, ob der Beitrag auf das gerade nachgezahlte Entgelt entfällt (dann `ja`; Rechtsprechung RS0115819, 9 ObA 222/93, als solche gekennzeichnet). Grenze und Verschulden nur für abzugsfrei ausgezahltes Entgelt; der laufende Beitrag und das rechtzeitige Abziehen bleiben immer zulässig. Frage und Befund neu. |
| K1-2 § 68 Abs 1 Satz 2 | `fristbeginn` nimmt bei verspäteter Meldung den späteren Tag aus Fälligkeit und Meldung. |
| K1-3 § 59 Abs 1 | `aufschlagBp`: 8 Punkte 2011 bis 2016 (`NOR40124929`, § 658 Abs 1 Z 1), 4 Punkte ab 2017 (§ 689 Abs 1 Z 1), vor 2011 `none`. Die Rückwirkung auf nicht vorgeschriebene Zinsen bleibt bei `geaenderterSatzBp`. |
| K1-4 § 70 Abs 2 Satz 2 | `massgeblicheGrenze` (APG, ganzes Jahr, Antrag; 420fache Tagesgrundlage aus `APG.Pensionskonto`) und daraus `pvUeberschreitung`; `apgHoechstgrundlage` entfällt. |
| K1-5 §§ 76, 76a | `herabgesetzteBgl` höchstens der Betrag nach Z 1; `herabgesetzteBglWeiter` hält auch ohne Herabsetzung den Mindestbetrag (bei offener Wertung nur, wenn beide Lesarten ihn ergeben). |
| K3-1 § 67a | Abs 1 bis 3 aller Fassungen seit 1. September 2009 einzeln verglichen (nur ein Gedankenstrich geändert): 20 % ab 2009, davor `none`. Vorfassungen in `stand/`. |
| K3-2 § 76 Abs 1 Z 3 | `bglKvPar16Abs2a` mit den Werten der Anmerkung 2 (2017 bis 2026); die Spannung und die Aussage im Paketbericht sind gestrichen. |
| K3-3 § 68, § 733 | Hemmung mit offenem Ende (`Option`): solange anhängig, nie verjährt, ebenso bei laufender Zahlungserleichterung. § 733 wird nicht gerechnet, aber in `Verzugszinsen59` und `Eintreibung64` genannt. |
| K3-4 Fristen | Tabellenzeile Mahnung (§ 64 Abs 3) mit Satz `wirkt_sozialversicherungMahnung`; § 78 Abs 2 Satz 2 und § 68a Abs 1 als Hinweise (keine Dauer), Prüfsummen nachgezogen. |
| K4-1, K4-2 | Fragen zur Auftraggeberhaftung und zur Nachforderung neu. |
| K4-3 `zahlweise` | Toter Parameter und leerer Satz entfernt; § 61 Abs 3 als `@nicht-modelliert`. |
| K4-4 Texte | Paketbericht (Rechtssatztext), Kopf `Rueckforderung69` (nur 2026 und 2027). |

Zusätzlich: Die Frage zu zwei Jobs rechnet jetzt über `pvUeberschreitung`; zwei Fragennamen waren projektweit doppelt und
heißen nun `frage_mahnung_beitraege` und `frage_zwei_jobs_erstattung`.

## Beispiele zu den K1-Befunden

* 120 000 Cent Beitrag auf nachgezahlte Überstunden, verschuldet, Monate später: vorher `nein`, jetzt `ja`.
* Fällig 31. 1. 2026, gemeldet 5. 1. 2026: Fristbeginn vorher 5. 1., jetzt 31. 1. 2026.
* Zinssatz 2016 bei Basiszinssatz 0: vorher 400, jetzt 800 Basispunkte.
* APG, zwei Versicherungsmonate 2026 mit 17 000 €: ohne Antrag Überschreitung 0, mit Antrag 830 €.
* Beantragt 300 € bei Z 1 = 249,56 €: vorher 300 €, jetzt 249,56 €.

## Geänderte Signaturen

`abzugZulaessig`, `nachzahlungAbzug`, `zahlweise`, `mitHemmung`, `fristende`, `Lauf.hemmung`, `einforderungNochMoeglich`;
neu `aufschlagBp`, `massgeblicheGrenze`, `pvUeberschreitung`, `bglKvPar16Abs2a`; entfallen `apgHoechstgrundlage`.
Keine CORRECTIONS-Zeile: die Module sind neu und noch nicht veröffentlicht.

## Prüfungen

Grün: Bau mit `--wfail` der geänderten Module samt Aufrufern; `module_erzeugen.py --pruefen`; `check_sources.sh --ohne-tests`;
`zitate_gate.py`; `zitate.py` (sieben geänderte ASVG-Module); `hinweise.py --nur-fehler`; `stellen.py --streng` (167/167 Absätze,
409/409 Sätze); `kernlogik.py`; `hash_gate.py`; `test_ris.py`; `test_gesetze.py`; `test_rechtsprechung.py`; alle
`test_uebersicht_*.py`; keine doppelten Satznamen, nichts mehrdeutig.

## Mutation

`tools/mutiere.py` über die geänderten Definitionen: 111 gültige Mutanten, 109 getötet, 2 überlebt, keine Definition ohne Killer.
Beide Überlebende ändern das Verhalten nicht: in `feststellungNochMoeglich` liefern vier Jahre dasselbe wie drei, wenn drei und
fünf übereinstimmen; in `herabgesetzteBgl` liegt der Ersatzwert 1 wie 0 unter der Studierendengrundlage. `bglKvPar16Abs2a` hat
keinen gültigen Mutanten (reine Weitergabe der Werte, im Satz `asvg_jahreswerte76` geprüft).

## Offen

* § 733 (Stundung und Sperren 2020) ist nur genannt.
* Aufschlag und Verzugszinsen vor 2011 sowie Jahreswerte zu § 76 Abs 1 Z 3 für 2013 bis 2016 sind nicht belegt.
* `main` ist nicht eingemischt.
