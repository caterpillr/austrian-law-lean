# Bericht: HeizKG Paket 1 (§§ 0, 1, 2, 5 bis 11, 14, 15), 22. 12. 2026

Branch `heizkg-1` im Worktree `~/p/austrian-law-lean-heizkg1`. Vier neue Module in `AustrianLawLean/HeizKG/`. In `HeizKG/Aufteilung` ist nur der Abschnitt ‚Nicht modelliert‘ im Kopf berichtigt; keine Definition geändert.

## Ergebnis

12 Dokumente erfasst. `tools/stellen.py --streng` für die vier neuen Module: 41/41 Absätze, 99/99 Sätze zugeordnet, 0 Fehler, 0 Warnungen. `tools/hinweise.py`: 0 Fehler, 0 Hinweise. Rechtsstand: `tools/integrieren.py --eintraege`, `tools/ris.py stand --hash-nachtragen` (12 neu, § 0 ohne Normtext, Hash dafür von Hand); die Vorfassungen stehen als `historisch`; `notiz` bei §§ 5, 6, 9, 10 berichtigt; sechs Judikatur-Einträge ergänzt.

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

* § 29 Abs 10: Kostenbegriffe (§ 2 Z 9, 10), Versorgungsfläche für Kälte, § 9 Abs 1 und 2 und § 10 Abs 2 nur für Perioden ab 31. Dezember 2021; davor ‚altes Recht‘ oder nichts (Annahme).
* § 29 Abs 1c: § 2 Z 5 und 6 erst für Perioden, die nach dem 30. Juni 2002 beginnen.
* § 29 Abs 1e: § 5 Abs 2 bis 4 (Ausspruch), § 7 Abs 1 Satz 3 und § 8 Abs 1 Satz 3 erst ab 5. Juni 2021.
* § 29 Abs 1d: § 11 Abs 4 (COVID) bis 31. Dezember 2020.
* Art. 9, Art. 10 § 2 und Art. 32 betreffen nur Verfahren (§§ 24a, 25) und Verträge; für die Funktionen dieses Pakets ohne Folge.
* § 11: Die Schwelle von 25 vH steht nur in den Vorfassungen (`NOR12078883`, `NOR40222982`, `NOR40223005`); die geltende Fassung hat keine. `flaechengrenzeAltesRecht` rechnet sie und lässt die Zwischenzeit offen.

## Vorhandene Module, die etwas nicht beachten (für Paket 2)

* `Aufteilung.verbrauchsprozent`, `trennungsprozent` und `aufteilung`: kein Periodenbeginn. Nach § 29 Abs 10 gelten für Perioden vor dem 31. Dezember 2021 die zuletzt angewendeten Aufteilungsgrundsätze als vereinbart; die Vorfassungen kannten 60 bis 80 vH (§ 9) und 55 bis 75 vH (§ 10).
* `Aufteilung.Vereinbarung`: `einstimmig`, `schriftlich` und `nachfolgendePeriode` haben die Voreinstellung `true`.
* `Aufteilung.jedenfallsUnwirtschaftlich`: kein Zeitpunkt (§ 5 Abs 4 gilt erst seit 5. Juni 2021).
* `Abrechnung`: kein Zeitpunkt für die Fassungen (§ 29).

## Rechtsprechung

RIS Justiz, je § erste zehn Treffer mit Text (Paketvorbereitung 22. Dezember 2026), VwGH und VfGH nicht abgefragt. §§ 7, 8, 10, 14, 15: 0 Treffer. Alle vorgelegten Rechtssätze sind gelesen und in den Modulköpfen eingeordnet, keiner gestrichen. Fast alle stammen zu früheren Fassungen.

## Spannungen

Keine formale Spannung. Wortlautfragen in den Modulköpfen:

* § 2 Z 7 (Liegenschaften gleich) und RS0122298 (getrennte Einheiten bei technischer Möglichkeit).
* § 5: Was ohne gerichtlichen Ausspruch gilt, wenn eine Voraussetzung des Abs 1 fehlt.
* § 9: Messung unmöglich, Ermittlung möglich (‚nicht geregelt‘).
* § 11: welche Fassung der Flächengrenze für Perioden zwischen den Stichtagen gilt.

## Annahmen, die eine Gegenprüfung verdienen

* ‚altes Recht‘ für Perioden vor dem 31. Dezember 2021, obwohl § 29 Abs 10 nur die Aufteilungsgrundsätze nennt.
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

## Nicht geprüft

Gate, Negativkontrollen, Vollbau und Seitenbau (Auftrag). `PLAN.md`, `CORRECTIONS.md` unverändert.
