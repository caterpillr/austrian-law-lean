# B-KUVG Paket 6: alte Rechte, Übergangsschutz und Schlussbestimmungen (§§ 160 bis 298, Übergangsartikel)

Stand 1. Jänner 2027, Gesetzesnummer 10008215. Commit `a048ef9f3` (Zweig `bkuvg-6`). Keine Rechtsauskunft.

## Umfang und Abschnittsgrenzen

164 Dokumente laut RIS-Liste: §§ 160 bis 168d (Übergangsbestimmungen), §§ 169 bis 172 (Schlussbestimmungen), §§ 173 bis 298 (Schlussbestimmungen zu
den Novellen) und die Übergangsartikel (Art. 2, 3, 4, 10, 34, 79). Anlagen führt die RIS-Liste nicht. BGBl. I Nr. 145 bis 149/2026 ändern diese
Bestimmungen nicht; die jüngste Änderung ist BGBl. I Nr. 62/2026 (§ 298).

| Modul unter `AustrianLawLean/BKUVG/` | Inhalt |
|---|---|
| `NachtraeglicheAnerkennung` | Beginn der Unfallversicherungsleistungen bei nachträglich anerkannten Dienstunfällen und Berufskrankheiten (§§ 166, 172 Abs 2, 173, 182, 190, 232, Art. 2) |
| `UebergangAlt` | Weiterversicherung, Altfälle, Anrechnung, Unfallfürsorge der Länder (§§ 160 bis 172) |
| `UebergangAngehoerige` | Bestandsschutz für Angehörige (§§ 174, 187, 217, 221, Art. 2) |
| `UebergangRenten` | Witwerrente, Vorschuss 1997, Funktionäre (§§ 173 Abs 3, 176, 181, 200, Art. 2) |
| `Schlussbestimmungen` | BVAEB-Zuständigkeit, Zustimmungsrechte, Amtsdauer, Impfhonorar, Sonderwochengeld, Reformfonds, Strafgelder (§§ 245 bis 298) |

Dazu `Fragen/BeamtenUebergang.lean` (vier Fragen, Eintrag in `site/build.py` `FRAGEN_GRUPPE`) und `site/beitraege/befunde/BKUVG-6.md`.
`tools/stellen.py --streng`: 410/410 Absätze, 650/650 Sätze zugeordnet; 0 Fehler, 0 Warnungen.

## Tragende Stellen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `NachtraeglicheAnerkennung.beginn` | § 166 Satz 2 | „Wird der Antrag bis zum 30. Juni 1968 gestellt, so fällt die Leistung mit dem 1. Juli 1967“ |
| `NachtraeglicheAnerkennung.beginn` | § 173 Abs 6 Satz 3 | „Wird der Antrag später gestellt, so gebühren die Leistungen ab dem Tag der Antragstellung.“ |
| `UebergangAlt.versichertNach160` | § 160 Abs 1 | „bleiben versichert, solange“ |
| `UebergangAlt.unwirksamNach169` | § 169 | „sind ohne rechtliche Wirkung“ |
| `UebergangAlt.bescheidBis167` | § 167 | „binnen einem Jahr nach der Einbringung des Antrages“ |
| `UebergangAngehoerige.partnerSchutz217` | § 217 Abs 3 | „nicht verwandte, andersgeschlechtliche Personen“ |
| `UebergangAngehoerige.pensionsAusschlussEntfaellt221` | § 221 Abs 3 | „solange sich der maßgebliche Sachverhalt nicht ändert“ |
| `UebergangRenten.funktionaersbeitrag176` | § 176 Abs 6a Satz 2 | „einen Beitrag in der Höhe von 8% der Funktionsgebühr“ |
| `Schlussbestimmungen.impfHonorar263` | § 263 Abs 2 Satz 1 | „ein pauschales Honorar in Höhe von 15 Euro“ |
| `Schlussbestimmungen.strafuebernahmeAnwendbar297` | § 297 Abs 3 | „die nach dem 1. Jänner 2026 mit rechtskräftiger Entscheidung im Verwaltungsstrafverfahren verhängt wurden“ |

## Nicht modelliert

Begründungen mit Rechtsfolge stehen gruppiert in den Modulköpfen: Inkrafttreten und Außerkrafttreten der Novellen samt abgelaufener befristeter
Regeln (vor allem COVID-19), verbrauchte Übergänge (Vertragskündigungen, Verzugszinsen, Beitragssätze einzelner Jahre, Rücklagen), Organisationsrecht
der Zusammenführung zur BVAEB, Vollziehungsklauseln.

## Lesarten und Zweifel

* §§ 173 Abs 4 bis 7 und 182 Abs 3 und 4: Anspruch auch bei spätem Antrag, er beginnt nur später. Gegenlesart: Anspruch nur bei Antrag in der Frist (Satz 1).
* § 292 Abs 2: Der 31. März 2027 bleibt offen (das RIS führt § 263 bis 30. März 2027).
* § 292 Abs 6: Ohne Beginn im Wortlaut bleibt Jänner bis September 2025 offen.
* § 255 Abs 4 und 4a nennen „§ 1 Z 31 und 32“ ohne Absatz; gelesen als § 1 Abs 1.
* § 176 Abs 6 knüpft an Abs-3-Personen an, die ausgeschieden sind, obwohl Abs 3 weiter Tätige beschreibt; beide Merkmale werden getrennt gefragt.
* Fallen Antragsfristen auf ein Wochenende (30. Juni 1968, 31. Mai 1992, 31. Oktober 2027), bleibt der folgende Werktag offen. § 295 wird ohne Verschiebung gerechnet.

## Berührte Bestimmungen anderer Pakete und Teile

* `BKUVG/Angehoerige.lean`: nur ein Satz im Docstring von `anspruch`; der Bestandsschutz (§§ 174, 217, 221) wird in `UebergangAngehoerige.anspruchMitSchutz` daneben gerechnet. Code und Signaturen unverändert; keine geänderten Ergebnisse.
* § 297 Abs 3 betrifft die Anwendbarkeit von § 136 Abs 2, § 245 Abs 2 jene von § 152 (Paket 5). Hier ist nur die Anwendbarkeit gerechnet.
* §§ 257, 266 und 291 betreffen Fassungen von § 90 Abs 1a und 1b; `BKUVG/Dienstunfall` rechnet nur die Fassung 2025 ohne Datumseingabe. Nicht geändert.
* § 200 Abs 3 betrifft § 108 (Paket 4), § 173 Abs 3 betrifft § 32 Abs 3.

## Doppelte Paragrafennummern (`verify/test_ris.py`)

§ 222 ist im RIS zweimal bezeichnet (`NOR40106827` und `NOR40114680`), beide gelten. `UEBERGANGSPARAGRAPHEN` in `verify/test_ris.py` nennt beide Nummern.

## Wortvergleich mit ASVG und GSVG

Fünfwort-Folgen je Paragraph ab § 160 gegen alle Paragrafen von ASVG und GSVG. Gleichlautend: § 169 und § 539 ASVG, § 170a und § 544 ASVG bzw.
§ 253a GSVG. Nahe beieinander: § 174 (ASVG § 548, GSVG § 257), § 192 (GSVG § 280), § 226, § 271, § 279 und § 289 (GSVG §§ 335, 391, 398, 413).
Die übrigen Treffer sind Inkrafttretensformeln. Aus dem Vergleich folgte keine Änderung.

## Rechtsprechung

Nicht abgefragt (Übergangs- und Schlussbestimmungen).

## Mutationsprüfung

`NachtraeglicheAnerkennung` 207 von 207, `UebergangRenten` 123 von 123, `Schlussbestimmungen` 219 von 219 gültigen Mutanten getötet.
`UebergangAlt` 48 getötet, 3 gleichwertige Überlebende; `bkuvg_bemessung_164_ohne_kuerzung` hat keinen brechenden Mutanten.
`UebergangAngehoerige` 48 von 51, 3 Überlebende. Begründungen in den Modulköpfen.

## Übersichtsseiten und Entscheidungsbäume

Neu nur die Befunde-Datei. Keine Fristen- oder Betragseinträge: § 295 ist eine Überweisung zwischen Trägern, § 292 Abs 7 eine Trägerfrist, die Frist
des § 288 ist abgelaufen, der späte Antrag bei Berufskrankheiten hat keine Frist. Die zwei Hinweise von `tools/vorpruefung.py`
(`behandlungsbeitragWienerLinien` lief 2024 aus; `pensionssicherungsbeitrag176` betrifft nur alte Funktionärspensionen) werden so begründet; der dritte
(doppelter Satzname `anspruch_beispiele`) bestand schon. Kein neuer Baum. Bestehende Seiten wurden nur per Textsuche auf Widersprüche geprüft; keine gefunden.

## Prüfungen

Bau der neuen und berührten Module mit `--wfail`; `tools/zitate.py`, `tools/hinweise.py` (auch `--nur-fehler`), `verify/check_sources.sh`,
`verify/zitate_gate.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py`, `test_uebersicht_*.py`: ohne Fehler.
`test_ris.py`: ohne Fehler (§ 222 eingetragen, oben).

## Nicht geprüft

* Kein Gate und kein Vollbau. Die Linkprüfung mit API-Index ist nicht aussagekräftig gelaufen, weil der Wurzelimport die neuen Module nicht gebaut enthält;
  die Befunde-Datei enthält keine Links. `site/build.py --check-only` lief ohne API-Index.
* Verordnungen, Kundmachungen und die Satzung 2027 der BVAEB wurden für diese Bestimmungen nicht gesucht.
* Materialien und Rechtsprechung nicht gelesen.

## Endkontrolle

Alle neuen Funktionen, Fragen und Befunde gegen die §§ 160 bis 298 und die Übergangsartikel gelesen, dazu §§ 1 bis 3. Berichtigt:

* `Schlussbestimmungen.impfBerechtigt263`: Für andere Stellen, anderen Impfstoff und andere Tage schweigt § 263 Abs 1; das Ergebnis ist dort jetzt `offen` statt `nein`.
* `impfHonorar263` und `zuzahlungZulaessig263`: Die Bedingung „vom Bund gestellter Impfstoff“ ist jetzt eine Eingabe; die Frage dazu nannte sie schon, die Funktion nicht.
* Frage zum Gemeindedienst: gilt für Beamte (§ 1 Abs 1 Z 1), nicht für alle Beschäftigten; die Ausnahme nach § 3 Z 2 ist genannt.
* § 222 Abs 2 (Mitglieder des Europäischen Parlaments) ist eine weiter geltende Sonderregel und war als verbraucht bezeichnet; Begründungen zu § 292 Abs 5 und § 294 berichtigt.

Mutation der drei geänderten Funktionen zu § 263: 37 gültige Mutanten, alle getötet. Nicht nachgelesen: Rechtsprechung, Materialien, die Satzung der BVAEB, Art. 3, 4, 10, 34 und 79 nur teilweise.

## Gate

Volles Gate am 1. Jänner 2027 auf `fd2ec1349`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
