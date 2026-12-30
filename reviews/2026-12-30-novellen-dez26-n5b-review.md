# Review N5b: EStG 1988 (AbgÄG 2026 und weitere), Branch novellen-n5b

Nur gelesen, nichts gebaut. Maßgeblich: RIS-Fassung 2. 1. 2027. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 2, K2: 0, K3: 2, K4: 6.** Vor dem Merge beheben: K1-1, K1-2; empfohlen auch K3-1.

## K1 (falsches Rechtsergebnis)

### K1-1 `AustrianLawLean/EStG/Pauschalierung.lean`, `basisGewinnImJahr`: Jahre vor 2026 mit den Sätzen ab 2026
Bedingung ist `2027 ≤ jahr ∨ buchwertabgaengeCent = 0`; gerechnet wird mit `basisGewinn`, also den Sätzen „ab der Veranlagung 2026“.
`basisGewinnImJahr 2025 .sonstige 10000000 0 0 = some 8500000` (15 %). Für 2025 gelten nach § 124b 13,5 % und höchstens 43 200 Euro
(„In Abs. 1 zweiter Teilstrich ist an Stelle des Prozentsatzes ‚12%‘ der Prozentsatz ‚13,5%‘ und … ‚43 200‘ maßgeblich“),
richtig wäre 8 650 000. Frühere Jahre ebenso falsch.
§ 17 Abs 1: „… ab der Veranlagung 2026 15%, höchstens jedoch 63 000 €“.
Vorschlag: `jahr < 2026` → `none`; Testfall 2025.

### K1-2 § 37 Abs 5, Altfälle: die 55 000-Euro-Regel fehlt im Ergebnis und auf der Seite
§ 124b Z 510 Satz 2: „Für Tätigkeiten ab dem 1. Jänner 2027 liegt eine begünstigungsschädliche Erwerbstätigkeit im Sinne des § 37 Abs. 5
in der Fassung vor dem BGBl. I Nr. 129/2026 nicht vor, wenn die (Betriebs-)Einnahmen aus den ausgeübten Tätigkeiten 55.000 Euro im Kalenderjahr nicht übersteigen.“
- `ausserordentlichGrundImJahr` ruft für `jahr < 2027` nur `ausserordentlichGrund` (22 000 / 730 Euro). `altfallSchaedlich` hängt an nichts.
  Beispiel: Aufgabe 2026 mit 61, 2027 Umsatz 30 000 Euro: `ausserordentlichGrundImJahr 2026 true false .nein 61 true 3000000 0 false false = .nein`, richtig `.ja`.
- `site/beitraege/altersgrenzen/EStG.md:2`: „Für 2026 und früher müssen Sie Ihre Erwerbstätigkeit einstellen.“ Falsche Warnung ohne die Ausnahme.
Vorschlag: Tätigkeitsjahr und Einnahmen als Eingaben, für die alte Fassung `altfallSchaedlich` verwenden. Seite ergänzen, etwa:
„Haben Sie bis 2026 aufgegeben, schaden Tätigkeiten ab 2027 nicht, solange die Einnahmen 55 000 Euro im Jahr nicht übersteigen.“

## K3 (fehlende Prüfung / Vollständigkeit)

### K3-1 `AustrianLawLean/EStG/Tarifstellen.lean`: `@key p33/abs7/lita` am alten Wortlaut
`kindermehrbetragBerechtigt` trägt weiter lita, rechnet den Vorbehalt „sofern nicht der (Ehe)Partner nach lit. b Anspruch auf den Kindermehrbetrag hat“
aber nicht (Docstring: „Wortlaut bis 2025“). `kindermehrbetragBerechtigtImJahr` hat keinen `@key`, ebenso `kindermehrLitA`.
Vorschlag: Schlüssel an die neue Funktion.

### K3-2 § 105a (Aktivitätsfreibetrag): eigenes Folgepaket und Übersichtszeilen
`NOR40282714`, § 124b Z 500 (BGBl. I Nr. 88/2026): für Einkünfte nach dem 31. 12. 2026. Wer das Regelpensionsalter erreicht hat, einen Anspruch auf
Alterspension hat und aktiv erwerbstätig ist, kann auf Antrag bis zu 1 250 Euro je Monat abziehen (Pensionsbezieher: mindestens 480 bzw. 408
Versicherungsmonate; dann kein Verkehrsabsetzbetrag, bei Lohn kein 620-Euro-Freibetrag). Z 514 betrifft nur Abs 1 Z 2 Sätze 4 und 5.
Reichweite groß (Weiterarbeit neben oder statt Pension): gehört auf die Beträge-Seite (1 250 Euro monatlich, ab 2027) und als Zeile
„Regelpensionsalter“ auf die Altersgrenzen-Seite, samt eigenem Paket. Kein Fehler dieses Diffs, aber vor 1. 1. 2027 sinnvoll.

## K4 (Text)

1. Modulköpfe (u. a. `Progressionsermaessigung`, `SonstigeEinkuenfte`, `WegzugFolgen`, `Tarifstellen`): „Fassung vom 5./15. Dezember 2026“
   nennt jetzt Dokumente, die erst ab 29. 12. 2026 gelten, während Zitate teils die alte Fassung wiedergeben. Datum anpassen oder alte NOR daneben stehen lassen.
2. `ausserordentlichGrundImJahr`: `gesamterBetrieb` wird vor 2027 stillschweigend ignoriert; im Docstring sagen (der alte Satz 1 nennt „ganzer Betrieb“ nicht).
   Im neuen Zitatblock fehlen Satz 1 mit dem Zusatz „(des gesamten Betriebs oder gesamten Mitunternehmeranteils)“.
3. § 32 Abs 5: Der Kopf zitiert nur Satz 1; Satz 2 („nachhaltig von untergeordneter Bedeutung“, im Code richtig) ergänzen. Satz 3 (Aufteilung) hat keinen `@nicht-modelliert`-Grund.
4. Bericht, Zeile „künftige Fassungen“: §§ 1, 2, 10 und 62 aus der Vergleichsliste fehlen (in `stand/` bzw. `Aenderungen` erfasst). § 1 Abs 4 (13 846 Euro, § 124b Z 505)
   und § 35 (Z 509: Abs 1 erster Teilstrich und Abs 7) nicht eigens erwähnt.
5. `aenderungDurchAufrollenZulaessig` und `abfuhrVorjahresNeuberechnung` rechnen den 15. Februar ohne Verschiebung (2031 ein Samstag); wie bei § 79 Abs 1 im Kopf vermerken.
6. `Aenderungen.lean`, `test_estg17_buchwertabgang`: nach K1-1 um den Fall 2025 ohne Buchwertabgang ergänzen.

## Schwerpunkte, Ergebnis

- Zeitliche Geltung (§ 124b Z 497, 505 bis 514): §§ 16 Z 7/7a, 26 Z 9, 32 Abs 4 Z 1 und Abs 5, 37 Abs 5, 63 Abs 3, 68 Abs 5, 77 Abs 5, 79 Abs 2 stimmen.
  Für §§ 17 und 33 Abs 7 enthält § 124b keine Regel zu BGBl. I Nr. 129/2026; „offen“ für 2026 ist vertretbar. Alte Funktionen bleiben, keine 2026-Auskunft verschwunden.
- § 37: „einmal im Leben“ nur nach neuer Fassung (Z 510 Satz 1), lit a und b, Antrag, sieben Jahre, Tod und Erwerbsunfähigkeit stimmen; Altfälle siehe K1-2.
- Telearbeit, Kindermehrbetrag, Freibetragsbescheid, Verschmutzung: keine durch die Novelle falsch gewordene Frage oder Seite gefunden (grep in Fragen, Fälle, site);
  `befunde.md` zum Mobiliar passt. Kindermehrbetrag 2027 bleibt 700 Euro.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ausserordentlichGrund2027` | § 37 Abs 5 Z 1 bis 3 | stimmt |
| `ausserordentlichGrundImJahr` | § 124b Z 510 | Jahresgrenze stimmt; Altfälle K1-2 |
| `altfallSchaedlich` | Z 510 Satz 2 | stimmt (≤ 55 000), nicht verwendet |
| `kindermehrLitA`, `…BerechtigtImJahr` | § 33 Abs 7 | stimmt; @key K3-1 |
| `basisGewinnImJahr` | § 17 Abs 1 | Abzug stimmt; Jahre K1-1 |
| `telearbeitspauschaleImJahrFreiCent` | § 26 Z 9 | stimmt |
| `telearbeitDifferenzImJahrCent`, `digitaleArbeitsmittelAbzugImJahrCent` | § 16 Abs 1 Z 7, 7a | stimmt |
| `bescheidAbs3MitPflege` | § 63 Abs 3 | stimmt |
| `aenderungDurchAufrollenZulaessig` | § 77 Abs 5 | stimmt (K4-5) |
| `abfuhrVorjahresNeuberechnung` | § 79 Abs 2 | stimmt (K4-5) |
| `recordTagNachFassung` | § 32 Abs 4 Z 1 | stimmt (als Lesart) |
| `photovoltaikZurAnderenQuelle` | § 32 Abs 5 Satz 1, 2 | stimmt |
| `bemessungBeiFestsetzung` | § 27 Abs 6 Z 1 lit f | stimmt (Stichtag als Lesart) |

## Werkzeuge

`vorpruefung.py`: nur Hinweise. `stellen.py`: 0 Fehler. `kernlogik.py`: 0 harte Verstöße. `hinweise.py`: 0 Fehler.
`zitate.py --offline` (geänderte Module): 16 nicht gefundene Zitate, Stichprobe: Richtlinien- und Altzitate, nicht aus den neuen Normzitaten.

## Nicht geprüft

Rechtsprechung (keine neue Entscheidung zitiert), Schlussartikel des BGBl. selbst (nur § 124b), §§ 4, 15, 93, 107 Wort für Wort (nur Zitate im Diff),
§§ 34, 35, 41, 42, 67, 99, 102 künftige Fassungen, `doppelte-saetze.py`, Lean-Bau.
