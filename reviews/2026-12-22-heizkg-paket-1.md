# Bericht: HeizKG Paket 1 (§§ 0, 1, 2, 5 bis 11, 14, 15), 22. 12. 2026

Branch `heizkg-1` im Worktree `~/p/austrian-law-lean-heizkg1`. Vier neue Module in `AustrianLawLean/HeizKG/`. In `HeizKG/Aufteilung` ist nur der Abschnitt ‚Nicht modelliert‘ im Kopf berichtigt; keine Definition geändert.

## Ergebnis

12 Dokumente erfasst. `tools/stellen.py --streng` für die vier neuen Module: 43/43 Absätze, 105/105 Sätze zugeordnet (mit § 4), 0 Fehler, 0 Warnungen. `tools/hinweise.py`: in den Modulen des Pakets keine Meldung (der eine Fehler im Bestand liegt in `ABGB/Bestandvertrag`). Rechtsstand: `tools/integrieren.py --eintraege`, `tools/ris.py stand --hash-nachtragen` (12 neu, § 0 ohne Normtext, Hash dafür von Hand); die Vorfassungen stehen als `historisch`; `notiz` bei §§ 5, 6, 9, 10 berichtigt; sechs Judikatur-Einträge ergänzt.

| Modul | §§ | gerechnet | nur zitiert (`@nicht-modelliert`) |
|---|---|---|---|
| `Begriffe` | 0 bis 2 | Z 1 bis 10 des § 2 | § 0; § 1 Abs 1 (Ziel, in §§ 3, 5, 6 konkretisiert), Abs 2 (Umsetzung); § 2 Einleitung, Z 11 (Anteile sind Eingaben), Z 12 (Wertung) |
| `Ausstattung` | 5 bis 8 | § 5 Abs 1 bis 4, § 6 Abs 1 bis 3, § 7, § 8 | RIS-Anmerkungen |
| `Erfassung` | 9 bis 11 | § 9 Abs 1, 2; § 10 Abs 2; § 11 Abs 1 bis 3, Flächengrenze der Vorfassung | § 9 Abs 3 und § 10 Abs 1 (in `Aufteilung`), RIS-Anmerkung zu § 11 Abs 4 |
| `WechselGrundbuch` | 14, 15 | § 14, § 15 | RIS-Anmerkungen |

Kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug.` oder `implemented_by`.

## Geänderte Ergebnisse

Keine. Vorhandene Definitionen und Aufrufer (`Fragen/Heizkosten`, `Faelle/Heizkostenabrechnung`, `Verhaeltnis`, `Abrechnung`) bleiben unverändert; die Treffer in MRG, WEG, WGG und ZPO verweisen nur auf das HeizKG.

## Übergangsrecht

* § 29 Abs 10: Kostenbegriffe (§ 2 Z 9, 10), Versorgungsfläche für Kälte, § 9 Abs 1 und 2 und § 10 Abs 2 nach geltender Fassung nur für Perioden ab 31. Dezember 2021. Davor sagen die Kostenfunktionen nichts; §§ 9 und 10 liefern bei Periodenende vor dem 5. Juni 2021 ‚altes Recht‘, sonst ‚Übergang offen‘.
* Grenze: ‚altes Recht‘ heißt nur, dass nicht die geltende Fassung gerechnet wird; § 29 Abs 2 bis 9 sind nicht modelliert.
* § 29 Abs 1c: § 2 Z 5 und 6 erst für Perioden, die nach dem 30. Juni 2002 beginnen.
* § 29 Abs 1e: § 5 Abs 2 bis 4 (Ausspruch), § 7 Abs 1 Satz 3, § 8 Abs 1 Satz 3 und § 11 Abs 2a erst ab 5. Juni 2021 (Konstante `Begriffe.inkrafttreten2021`).
* § 29 Abs 1d: § 11 Abs 4 (COVID) vom 6. Mai bis 31. Dezember 2020 (BGBl. I Nr. 35/2020 kundgemacht am 5. Mai 2020); angewendet nur auf Perioden, deren Ende darin liegt (Annahme).
* Art. 9, Art. 10 § 2 und Art. 32 betreffen nur Verfahren (§§ 24a, 25) und Verträge; für die Funktionen dieses Pakets ohne Folge.
* § 11: Die Schwelle von 25 vH steht nur in den Vorfassungen (`NOR12078883`, `NOR40222982`, `NOR40223005`); die geltende Fassung hat keine. `flaechengrenzeAltesRecht` rechnet sie und lässt die Zwischenzeit offen.

## Vorhandene Module, die etwas nicht beachten (für Paket 2, nicht umgesetzt)

* `Aufteilung.verbrauchsprozent`/`aufteilung` und der Kopfbefund ‚Der Rahmen hält immer‘: Nach dem Ausspruch „zur Gänze“ (§ 5 Abs 2) ist nach Fläche aufzuteilen (0 vH Verbrauch); ohne Ausspruchseingabe liefert die Funktion 70 bzw. 90 (zweite Antwort auf dieselbe Frage).
* `Aufteilung.verbrauchsprozent`, `trennungsprozent`: kein Periodenbeginn; nach § 29 Abs 10 gelten für ältere Perioden die letzten Grundsätze (die Vorfassungen kannten 60 bis 80 vH bei § 9 und 55 bis 75 vH bei § 10).
* `Aufteilung.Vereinbarung`: `einstimmig`, `schriftlich`, `nachfolgendePeriode` mit Voreinstellung `true`.
* `Aufteilung.jedenfallsUnwirtschaftlich`: kein Zeitpunkt (§ 5 Abs 4 erst seit 5. Juni 2021).
* `Aufteilung` hat keine Eingabe für die Versorgung nach § 4 Abs 2.
* `Faelle/Heizkostenabrechnung` (Kopf, ‚Nicht modelliert‘): „rechnet mit den Kosten für Heizung und Warmwasser zusammen, wie in § 10 Abs 1 vorgesehen“ ist falsch; § 10 Abs 1 setzt die nach § 9 ermittelten Kostenanteile voraus, § 9 Abs 1 verlangt die Trennung.
* `Fragen/Heizkosten.frage_standard_aufteilung`: ‚Ja, 70 vH‘ ohne Vorbehalt zu § 29 Abs 10 und § 5 Abs 2.
* `Fragen/Heizkosten.frage_neunzig_prozent`: „Alle Wohnungseigentümer und die Hausverwaltung“; § 13 Abs 1 verlangt Abnehmer und Abgeber, die Hausverwaltung ist nicht schon deshalb Abgeber.
* `Aufteilung`, `Abrechnung`, `Verhaeltnis`: § 29 Abs 7 (Geltung nur bei schriftlicher Vereinbarung in Altfällen) nirgends.
* `Abrechnung`: kein Zeitpunkt für die Fassungen (§ 29).

## Rechtsprechung

RIS Justiz, je § erste zehn Treffer mit Text (Paketvorbereitung 22. Dezember 2026), VwGH und VfGH nicht abgefragt. §§ 7, 8, 10, 14, 15: 0 Treffer. Alle vorgelegten Rechtssätze sind gelesen und in den Modulköpfen eingeordnet, keiner gestrichen. Fast alle stammen zu früheren Fassungen.

## Spannungen

Keine formale Spannung. Wortlautfragen in den Modulköpfen:

* § 29 Abs 1e gegen Abs 10: welche Trennungs- und Preisregel für Perioden gilt, die vor dem 31. Dezember 2021 beginnen und nicht vor dem 5. Juni 2021 enden (‚Übergang offen‘).
* § 4 Abs 2: ob die vertraglich geregelten „Erhaltungspflichten“ auch die Betriebsanpassung (§ 7 Abs 1 Satz 3) umfassen.
* § 2 Z 7 (Liegenschaften gleich) und RS0122298 (getrennte Einheiten bei technischer Möglichkeit).
* § 5: Was ohne gerichtlichen Ausspruch gilt, wenn eine Voraussetzung des Abs 1 fehlt.
* § 9: Messung unmöglich, Ermittlung möglich (‚nicht geregelt‘).
* § 11: welche Fassung der Flächengrenze für Perioden zwischen den Stichtagen gilt.

## Annahmen, die eine Gegenprüfung verdienen

* ‚altes Recht‘ bei Periodenende vor dem 5. Juni 2021.
* § 8 Abs 2: ohne Unternehmen prüft der Abgeber (Schluss aus „anstelle des Abgebers“).
* § 11 Abs 4: angewendet nur bei Periodenende zwischen 6. Mai und 31. Dezember 2020.
* § 5 Abs 2: maßgeblich ist der Tag der Entscheidung.
* § 11 Abs 2a: ‚höchstens eine Periode‘ meint unmittelbar aufeinander folgende Perioden.
* § 14 Abs 3: Wechseltag ist der erste Nutzungstag des neuen Abnehmers; der erste Tag der Periode zählt nicht als ‚während‘.
* § 6 Abs 1: Jahresbeträge über die Nutzungsdauer gleich.

## Mutationstest (`tools/mutiere.py`, `-j 1`)

Verzeichnis `~/scratch/mut/heizkg1/`. Erster Lauf über alle vier Module:

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Begriffe` | 77 | 69 | 67 | 2 | 8 |
| `Ausstattung` | 132 | 120 | 111 | 9 | 12 |
| `Erfassung` | 90 | 85 | 82 | 3 | 5 |
| `WechselGrundbuch` | 25 | 21 | 21 | 0 | 4 |
| Summe | 324 | 295 | 281 | 14 | 29 |

* Acht Überlebende durch neue Grenzfälle getötet (Nachlauf der betroffenen Definitionen ohne Überlebende).
* Sechs sind gleichwertig: vertauschte Operanden symmetrischer Wertungsverknüpfungen.
* Sätze ohne brechenden Mutanten (`energieart_beispiele`, `versorgungskosten_beispiele`, `schluessel_bleibt`): je ein gezielter Mutant von Hand bricht sie; `energieart` und `versorgungskosten` hatten keinen gültigen Werkzeug-Mutanten.
* Nach dem Lauf in `Erfassung` geändert (`trennverfahren`: feststehende Ermittlung schlägt die offene Messmöglichkeit; `flaechengrenzeAltesRecht`: nichts vor dem 1. Oktober 1992); Nachlauf beider: 46 gültig, 46 getötet.

## Nach dem Review geändert (Signaturen)

* `Begriffe`: neu `inkrafttreten2021`, `Kostenart.uebrigeBetriebskosten`.
* `Ausstattung`: `erhaltungspflichtVerletzt (liefervertragRegeltErhaltung) (…) : Option Wertung`; `wieErhaltungsarbeit (liefervertragRegeltErhaltung veraenderungBestehenderAnlage) …`; `pruefpflicht : Pruefer × List Anlass` statt `pruefanlaesseDesUnternehmens`.
* `Erfassung`: `trennverfahren` und `anteilPruefen` mit `periodenEnde` und Ausgang `uebergangOffen`; `anteilPruefen` mit `versorgungNach4Abs2`; `selbstablesungZulaessig`, `bekanntgabeFormErfuellt` (`Option Bool`) und `folgeSelbstablesung` (`altesRecht`) mit Stichtag.
* `WechselGrundbuch`: neu `schluesselNachWechsel`; `regelnBeiWechsel` mit `Wechsel`.

Mutation der geänderten Definitionen (`~/scratch/mut/heizkg1/behebung/`, `-j 1`): `Begriffe` 17/17 getötet; `Ausstattung` 56/58, zwei gleichwertig (vertauschte Operanden); `Erfassung` 86/86; `WechselGrundbuch` 14/14, `schluesselNachWechsel` und der Reviewer-Mutant A von Hand gebrochen.

## Nicht geprüft

Gate, Negativkontrollen, Vollbau und Seitenbau (Auftrag). `PLAN.md`, `CORRECTIONS.md` unverändert.

## Gate

Volles Gate am 22. 12. 2026 auf e99b09b3 (main bis af185148; HeizKG Paket 1, PR #1248 und PR #1249 zusammen): alle 18 Prüfungen grün, darunter 31 Negativkontrollen; 216 s. Im ersten Lauf auf 84c70666 (1404 s) war `stellen` rot, weil Texte der Übergangsartikel im Zwischenspeicher fehlten; sie sind geholt.
