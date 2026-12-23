# AußStrG, Paket 5: §§ 116a bis 142 (Erwachsenenschutz, ausländische Schutzentscheidungen, Pflegschaftssachen)

Stand 23. Dezember 2026. Branch `ausstr-5`. Kein Review durch eine zweite Instanz.

## Umfang

36 Dokumente. Neue Module in `AustrianLawLean/AussStrG/`:

| Modul | Inhalt |
| --- | --- |
| `ErwachsenenschutzVerfahrensrechte` | § 116a |
| `ErwachsenenvertreterVerfahren` | §§ 117 bis 120 |
| `ErwachsenenvertreterBeschluss` | §§ 120a bis 127 |
| `ErwachsenenvertretungAenderung` | §§ 128, 129 |
| `ErwachsenenvertretungKontrolle` | §§ 130, 131 |
| `SchutzentscheidungenAusland` | §§ 131a bis 131g |
| `PflegschaftsAufsicht` | §§ 132, 133 |
| `Pflegschaftsrechnung` | §§ 134 bis 138 |
| `PflegschaftsVerfahrensschutz` | §§ 139 bis 142 |

Geändert: `AussStrG/Geltung.lean` (Geltungsbeginn je Absatz für §§ 117 bis 141, Übergangsregeln), `Fragen/Ausserstreit.lean` (drei Fragen: gegen den Erwachsenenvertreter wehren, Abrechnung als nächste Angehörige, Befristung und Erneuerung), `stand/AussStrG-20003047.json` (37 neue Bestimmungen; `NOR40192635` als ältere Fassung von § 135).

`Geltung` führt nur das Übergangsrecht. Paket 4 wurde nur verwendet, nicht geändert.

## Lesarten

* § 116a Abs 2 Satz 2: eigenhändig nur beim Bestellungsbeschluss; für den einstweiligen Erwachsenenvertreter ‚offen‘, für andere Beschlüsse ‚nichtGeregelt‘.
* § 117 Abs 1 und § 140 Abs 3: fehlt die Voraussetzung des Eingriffs (Anhaltspunkte, Wohl des Minderjährigen), ‚ausgeschlossen‘.
* § 117 Abs 2: drei Monate vor dem 18. Geburtstag auf denselben Monatstag, bei fehlendem Tag der letzte des Monats.
* § 120 Abs 2: verhindert die Person die Erstanhörung (RS0133906) und droht der Nachteil nicht, ‚offen‘. Der Wortlaut kennt nur den Nachteil.
* § 121 Abs 6 Satz 2: § 18 Abs 2 gilt nicht; ohne alle Voraussetzungen ist die Videoverhandlung ausgeschlossen.
* § 122 Abs 2 („nur dann“): ohne Kenntnis und Antrag kein Einstellungsbeschluss (ausgeschlossen).
* § 123 Abs 1 Z 4: die Grenze ist die Höchstfrist aus `ABGB.Erwachsenenschutz.hoechstfrist`.
* § 128 Abs 3: drei Fassungen nach dem Tag; Abklärung bei der Übertragung nie zwingend.
* § 128 Abs 4: ein Antrag am rechnerisch letzten Tag ist rechtzeitig; nach einem freien Endtag ‚offen‘.
* § 131 Abs 2 Satz 3 und Abs 1 Schlussteil Satz 3: die Fortsetzung nach beendeter Behandlung nur für Abs 1.
* § 134: ‚erstes volles Jahr‘ in zwei Lesarten (zwölf Monate, Kalenderjahr); beide gerechnet, keine bevorzugt.
* § 135 Abs 1 und 2 vom 1. bis 31. Juli 2018 nach `NOR40192635` gerechnet (Eltern nur von der laufenden Rechnung befreit).
* § 139 Abs 1 Satz 2: Volljährige und Minderjährige ab dem 14. Geburtstag; darunter ‚ausgeschlossen‘.

Befunde (nur gemeldet, nicht in CORRECTIONS.md): § 131c Abs 1 verweist für Maßnahmen auf ‚§ 131a Abs. 2‘, den es nicht gibt (gelesen als Z 2). § 136 Abs 2 Satz 2 verweist für die Belege auf § 135 Abs 4; die Sammelpflicht steht in § 135 Abs 3 (Abs 4 ist der besondere Auftrag).

## Übergangsrecht

| Bestimmung | Gilt ab / für | Quelle |
| --- | --- | --- |
| §§ 116a bis 131g, 132 bis 141 | 1. Juli 2018, Verfahren, die nach dem 30. Juni 2018 anhängig sind oder werden | § 207m Abs 1 |
| Anhängiges Sachwalterverfahren | Fortsetzung nach neuem Recht, Überweisung bei fehlenden Grundlagen; Abklärung im Ermessen; einstweiliger Sachwalter wird einstweiliger Erwachsenenvertreter | § 207m Abs 3, 4 (`fortsetzung207m`, `abklaerung207m_ermessen`, `einstweiligerWirdErwachsenenvertreter`) |
| §§ 120 Abs 3, 126 Abs 2, 128 Abs 5, 135 Abs 1 und 2, 137 Abs 2 | 1. August 2018 | § 207o |
| § 118 Abs 4, § 120a Satz 5, § 121 Abs 6, § 131 Abs 4 | 14. Juli 2023 | § 207q |
| §§ 131a bis 131g | 1. November 2013, auch ältere Entscheidungen und anhängige Verfahren | § 207j |
| § 131b Abs 4 | 1. September 2022 | § 207p |
| § 128 Abs 3 Z 2 und 3 | 1. Juli 2025, auch eingerichtete Vertretungen | § 207s (`NOR40270044`; ein zweites Dokument ‚§ 207s‘ betrifft § 146 Abs 4 und ist nicht zitiert) |
| § 128 Abs 3 Z 1 | 4. November 2025 | § 207t |
| §§ 134 bis 138 | Rechnungszeiträume, die nach dem 31. Dezember 2004 beginnen | § 204 Abs 7 (`anwendbar134`) |
| § 130 (Sachwalter) | Berichtsfrist nach § 204 Abs 8 | `bericht204Abs8` |

Vorfassungen wurden je Absatz über die NOR-Nummern verglichen. Vor dem 1. Juli 2018 (‚Sachwalter‘) liefern die Funktionen ‚none‘. Seit 2005 unverändert und entsprechend weiter zurück gerechnet sind § 133 Abs 4, § 134, § 136 Abs 2 und 3, § 137 Abs 1, § 139 Abs 2, § 140 Abs 2 und 3 und § 142.

## Schnittstellen zu anderen Paketen

* `SchutzentscheidungenAusland.zwangsmittel131g` verwendet `Durchsetzung.zwangsmittelZulaessig79`.
* `eigenfrist131c` liefert eine `Eigenfrist46` für `Rekurs.rekursRechtzeitig46` und `beantwortungsfristEnde48`; Rekurs und Beantwortung mit eigener Zustellung, Instanz als Eingabe.
* `abaenderung139` verwendet `Abaenderungsantrag.abaenderungAusgeschlossen`.
* `befristungZulaessig123` verwendet `ABGB.Erwachsenenschutz.hoechstfrist`; `erneuerungAnhaengig128` liefert die Eingabe `Befristung.erneuerungAnhaengig` von `abgelaufen`.
* `kostenteilung131` verwendet `kostenteilung124`.
* Entschädigung (§§ 229, 276 ABGB) wird nicht neu gerechnet.
* § 139 Abs 1 Satz 2: Paket 4 führt auf `ausstr-4` `MinderjaehrigeImVerfahren.minderjaehrigAm`; dieses Paket rechnet nur die Grenze 14 (`Datum.vollendetAmAnfang`), Volljährige und Minderjährige ab 14 bekommen dieselbe Antwort, deshalb braucht es die obere Grenze nicht.

## Geänderte veröffentlichte Ergebnisse

`Geltung.stand` hatte für diese Absätze keine eigene Zeile und gab ab 2005 ‚geltendeFassung‘. Jetzt gilt vor dem genannten Tag ‚fruehereFassung‘. Kein Modul rief `stand` für diese Absätze auf.

| Norm | Vorher (Tag zwischen 2005 und Beginn) | Nachher | Bestimmung |
| --- | --- | --- | --- |
| §§ 117, 118 Abs 1 bis 3, 119, 120 Abs 1 und 2 | geltendeFassung | fruehereFassung bis 30.6.2018 | § 207m Abs 1 |
| §§ 121 Abs 1 bis 5, 122, 123, 124, 125, 126 Abs 1, 127 | geltendeFassung | fruehereFassung bis 30.6.2018 | § 207m Abs 1 |
| §§ 128 Abs 1, 2 und 4, 129, 130, 131 Abs 1 bis 3, 132, 133 | geltendeFassung | fruehereFassung bis 30.6.2018 | § 207m Abs 1 |
| §§ 135 Abs 3 und 4, 136 Abs 1, 137 Abs 3, 138, 139, 140, 141 | geltendeFassung | fruehereFassung bis 30.6.2018 | § 207m Abs 1 |
| § 120 Abs 3, § 126 Abs 2, § 128 Abs 5, § 135 Abs 1 und 2, § 137 Abs 2 | geltendeFassung | fruehereFassung bis 31.7.2018 | § 207o |
| § 118 Abs 4, § 121 Abs 6, § 131 Abs 4 | geltendeFassung | fruehereFassung bis 13.7.2023 | § 207q |
| § 128 Abs 3 | geltendeFassung | fruehereFassung bis 3.11.2025 | § 207t |

In `Geltung` sind die `@nicht-modelliert`-Vermerke zu § 204 Abs 7, 8 und § 207m Abs 3, 4 durch Funktionen ersetzt. Keine Signatur geändert.

## Nicht modelliert

* §§ 131b Abs 1, 131e Abs 2: Anerkennung nach dem Haager Erwachsenenschutzübereinkommen (Eingabe `HesueBefund` mit Fundstelle).
* § 122 Abs 3 (Befugnis ohne Voraussetzung).
* §§ 1, 4a, 4b ErwSchVG (Verein und Abklärung), Höhe der Entschädigung (ABGB), Vermögensbekenntnis nach § 66 ZPO im Einzelnen.
* Welche Rechtshandlungen genehmigungsbedürftig sind (§§ 167, 258 ABGB).

## Rechtsprechung

Justiz: alle Rechtssätze zu §§ 116a bis 142 geholt und gesichtet (je Bestimmung, `--anzahl 100`; die Zahlen stehen in den Modulköpfen). Bei §§ 122, 125 und 126 betreffen viele Treffer andere Gesetze gleicher Paragrafennummer oder früheres Recht. VfGH: Rechtssätze je Norm und drei Volltextsuchen; keine Aufhebung. Zurück- oder abgewiesen bzw. abgelehnt: G498/2015, G569/2015, G286/09 (§ 117), G139/2018 (§ 118), G206/2017 und G38/2026 (§ 127), G873/2023, G275/2021, G374/2021 (§ 137). VwGH nicht abgefragt.

## Mutation

`tools/mutiere.py`, `-j 1`, Endstand der neun Module: 833 gültige Mutanten, 562 getötet, 271 überlebt (ein weiterer, `auftragMitLetzterEntscheidung` im Zweig der Antrittsrechnung, seither durch einen Satz getötet und nicht neu gemessen). Die Überlebenden:

* 244 Index-Mutanten `nurGeltend p a` auf einen Absatz mit demselben Geltungsbeginn (gleichwertig).
* 15 vertauschte Argumente von `Wertung.und`/`oder` (gleichwertig, kommutativ).
* 12 sonstige: Jahreszahl in `tageImMonat` für Monate, deren Länge nicht vom Schaltjahr abhängt (`fruehesteEinleitung`, `informationBis`, gleichwertig); Testdaten `v0`; `fassungAb 135 1` gegen `135 2` (gleiches Datum).

`Geltung`: nur die neuen Übergangsfunktionen mutiert (`--def`), 26 gültige, 26 getötet. Die Stichtage in `fassungAb` wurden nicht mutiert; `stand_ausstrg_grenzen_paket5` prüft eine Auswahl an beiden Seiten.

Der erste Lauf zeigte eine echte Lücke: `massnahme133`, `abschlussAnschliessen`, `belegeVorlegen`, `kostenersatz139` und `abaenderung139` hingen am Index eines 2018 geänderten Absatzes, obwohl ihr Absatz seit 2005 unverändert ist, und gaben vor Juli 2018 kein Ergebnis. Behoben; dazu prüft jetzt jedes Modul mit Stichtag den Tag davor und den ersten Tag.

## Prüfungen

`check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py` mit Ausgang 0; `kernlogik.py` 0 harte Verstöße; `stellen.py --streng` ohne Fehler; `zitate.py` und `hinweise.py` ohne Fehler; `doppelte-saetze.py` ohne Ausgabe; geänderte Module und ihre direkten Aufrufer mit `--wfail` gebaut. Kein Gate, kein Vollbau.

## Nicht geprüft

* Keine Sichtprüfung der Webseite und kein Link-Check (braucht den Vollbau).
* Erläuterungen (Materialien) zum 2. ErwSchG wurden nicht gelesen; die Lesarten stützen sich auf Wortlaut und Rechtssätze.
* Rechtsprechung zum Haager Erwachsenenschutzübereinkommen und Literatur.
