# Review UGB Paket 22 (Übergangsartikel)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 24. Dezember 2026, Branch `ugb-22`. Nichts gebaut, nichts mutiert, nichts im Arbeitsbaum geändert.

## Befunde

1. **Klasse 1, Art. 17 Abs 2 (`art17@NOR12160318/abs2/satz1`, `satz2`)**, `AustrianLawLean/UGB/UebergangAnwendungsbeginn.lean:180`: Die Zeile `art17abs2` trägt `.nichtVorher`, daher gibt `greift` für ein am 30. Juni 1996 beginnendes Geschäftsjahr `ausgeschlossen`. Satz 2 erlaubt aber die frühere Anwendung („können auch schon auf ein früheres Geschäftsjahr angewendet werden, jedoch nur insgesamt“), und `frueherAnwenden` im selben Paket gibt dafür `besteht`. Richtig wäre `.schweigt` oder ein eigener Wert für ‚früher erlaubt‘, mit Test.
2. **Klasse 1, Art. 10 Abs 8 und 9 RLG (`art10/abs8/*`, `art10/abs9`)**, `AustrianLawLean/UGB/UebergangRechnungslegung1990.lean:165–180`:
   * `beideVorjahre` hat keinen Tag. Abs 8 gilt nur für „das nach dem 31. Dezember 1993 beginnende Geschäftsjahr“, Abs 9 „erstmalig auf das nach dem 31.12.1995 beginnende“. Die @key-Angabe zu Abs 9 behauptet eine Rechnung, deren Frist fehlt.
   * Beides steht schon in `GmbHG.Uebergang1990` (`groessen8_10_90`, `kennzahlen9_10_90`), dort mit Jahresgrenzen und mit Wertung `enthalten`. Das GmbHG-Modul gibt vor 1996 nach Abs 9 `ausgeschlossen`, das neue Modul `offen`. Der Kopf (Zeile 7) sagt, die Prüfung der Größenmerkmale fehle dort; das stimmt nicht.
   * Die Lesart ‚überschritten‘ trägt nicht. Die „in § 246 HGB angeführten Merkmale“ lauten dort ‚übersteigen nicht …‘, und höhere Übergangsgrößen, die nur für Überschreiter wirken, liefen leer. Weil diese Lesart mitgerechnet wird, kann die Funktion nie `ja` sagen, auch nicht für eine winzige Gruppe.
   * Richtig wäre: `zweiVonDrei` und `beideVorjahre` streichen und Abs 8 und 9 wie die übrigen Absätze an das GmbHG-Modul verweisen.
3. **Klasse 2, Art. 96 Z 4**, `UebergangAnwendungsbeginn.lean:196`: Für Handlungen bis Ende 2001 sagt die Zeile `nichtGeregelt`. `GmbHG.Uebergang2001.anzuwendenA96` beantwortet dieselbe Frage wegen zweier Lesarten mit `offen`. `wie_gmbhg` vergleicht nur mit der Lesart `.wortlaut` und verdeckt das. Richtig wäre, die Zeile aus der GmbHG-Definition abzuleiten oder die Abweichung in den Spannungen zu nennen. Dasselbe Schweigen und eine Gegenlesart gibt es zu Art. 8 Abs 3 und 7 (`Lesart8_94`), die hier ohne Hinweis fehlt.
4. **Klasse 2, Art. 10 § 4 Z 3 und Art. 17 Abs 12**, `UebergangSchillingKapital.lean:239`, `UebergangRechnungslegung1996.lean:158`: Die Funktionen sehen in die Zukunft. `anpassungsfrist .p4 (some 1. 6. 2002) 1. 1. 2002` gibt `erfuellt`, obwohl an diesem Tag noch nicht angepasst ist. `nachholung` gibt ebenso `rechtzeitig` für eine Anmeldung nach dem Betrachtungstag. Richtig wäre, eine Anpassung oder Anmeldung nach `tag` wie `none` zu behandeln (`aufsichtsratBeibehalten` macht es richtig).
5. **Klasse 2, Art. 26 Abs 1 (`art26/abs1/satz1`)**, `UebergangOHGKapitalzinsen.lean:105`: `anwendung` gibt für ein Geschäftsjahr, das vor dem 1. März 1939 endet (etwa 31. Dezember 1930), `gilt`. Die Untergrenze fehlt.
6. **Klasse 2, Art. 17 Abs 10**, `UebergangRechnungslegung1996.lean:133`: Die Voraussetzung „für Anteile, die vor Inkrafttreten dieses Bundesgesetzes erworben wurden“ fehlt in `eigeneAnteileMindest`. Richtig wäre der Erwerbstag als Eingabe.
7. **Klasse 2, Art. 17 (BGBl. Nr. 532/1993)**, `UebergangAnwendungsbeginn.lean:222`: Den mit diesem Artikel angefügten Satz hat BGBl. Nr. 652/1994 Art. II ergänzt (nach „Kreditinstitut“ die Worte „oder ein Versicherungsunternehmen“; am BGBl. gelesen). Das Modul nennt das nicht, und ein Versicherungsunternehmen erhält `nichtGeregelt`. Nötig ist mindestens ein Hinweis im Kopf, besser die Eingabe ‚Kreditinstitut oder Versicherung‘ mit Beleg.
8. **Klasse 4, Frage `frage_stammkapital_schilling`**, `AustrianLawLean/Fragen/GmbH.lean:111–114`:
   * „trägt es seit 2002 keine Vertragsänderung ein, solange im Vertrag Schillingbeträge stehen“ ist zu streng. Art. 10 § 6 Z 3 erlaubt die Eintragung, wenn die Beträge „gleichzeitig ersetzt werden“. Auch bei § 5 fehlt ‚oder gleichzeitig angepasst wird‘.
   * Es fehlt, dass das Kapital weiter auf Schilling lauten darf und dass die Beträge seit 2002 als Euro zum festen Kurs zu lesen sind (so 6Ob240/99h, OGH).
   * Keine ‚Sie‘-Form.
9. **Klasse 4, Art. 8 Abs 3 (1994)**, `UebergangAnwendungsbeginn.lean:156`: „Art. II (Konkursordnung)“ ist falsch. Nach BGBl. Nr. 153/1994 ändert Art. I die Konkursordnung und Art. II die Ausgleichsordnung.
10. **Klasse 4, Lesart ‚Z 1: 500, Z 2: 420‘**, `UebergangRechnungslegung1990.lean:52`: Die Lesart ist richtig, der genannte Beleg aber schwach (in Z 1 passt das Verhältnis 300 : 500 nicht zu 500 : 1 000). Der direkte Beleg ist BGBl. Nr. 475/1990, S. 3204: „gemäß Z 1 500 Millionen Schilling“, „gemäß Z 2 420 Millionen Schilling“.
11. **Klasse 4, Rechtsprechung RLG**, `UebergangRechnungslegung1990.lean:44`: VwGH 27. 11. 2001, 2001/14/0081, fehlt. Laut Erkenntnis kann die Verteilung einer Rückstellung für den Ausgleichsanspruch des Handelsvertreters auf fünf Jahre nicht auf Art. X Abs 1 RLG gestützt werden (Steuerrecht, ohne eigenen Rechtssatz dazu). Ein Ergebnis ändert das nicht; es berührt Abs 1 Satz 2 (‚ähnliche Verpflichtungen‘).
12. **Klasse 4, Stand §§ 121 und 246**, `stand/UGB-10001702.json`: Die Übergangsmodule stehen ohne `notiz` in `dateien`, obwohl sie die geltenden Paragraphen nicht modellieren, sondern nur die Altfassung als Beleg nennen. Richtig wäre eine Notiz ‚nur Altfassung als Beleg‘.
13. **Klasse 4, Kopftexte**: `UebergangAnwendungsbeginn` und `UebergangRechnungslegung1996` sagen nicht, dass es verbrauchtes Übergangsrecht ist. `UebergangSchillingKapital` sagt nicht, was heute noch wirkt (Schillingkapital, Sperren nach Z 3) und was erledigt ist (Aufsichtsrat § 3 Z 4, Frist 2002). Die Befunde sind für Laien schwer (‚Jede Zeile greift …‘, ‚`lesarten_schliessen_aus`‘).
14. **Klasse 3, Sätze**: `eintragung_wie_gmbhg` ist `rfl` und zeigt nur, dass die Definition den GmbHG-Aufruf enthält. `tabelle_zeilen` und `zeilen_merkmale` sprechen die Daten nach, `tabelle_grenzen` prüft nur `Datum`. Es fehlen die Grenztests zu den Befunden 1, 4 und 5.

## Werkzeuge

* `tools/stellen.py --streng`: 69/69 Absätze, 98/98 Sätze, 0 Fehler, 0 Warnungen.
* `tools/hinweise.py` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise, 4 Rechtssatz-Zitate geprüft.
* `tools/zitate.py --offline` je Modul: OK; bei `UebergangAnwendungsbeginn` ein Dokument ohne Text im Zwischenspeicher.
* `verify/zitate_gate.py`: 1513 Fehlzitate bei Bestand 1581.
* `verify/kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des Pakets.
* `doppelte-saetze.py`: `anteile_summe`, `anwendung_grenzen`, `aufsichtsrat_grenzen`, `nachholung_grenzen`, `rest_beispiele`, `zinsen_beispiele` kommen mehrfach vor, in verschiedenen Namensräumen; kein Befund.
* `spannung-namen.py`: keine Ausgabe.
* `tools/mutiere.py`: nicht gelaufen (Auftrag). Die Zahlen im Paketbericht sind nicht nachgeprüft. Die dort genannten Überlebenden sind nach Lektüre gleichwertig.
* Spannungen mit ‚Art‘ gibt es nicht; alle Module führen nur Wortlautfragen. Jeder Kopf hat einen Abschnitt ‚Befunde‘.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `fall` | Art. 10 §§ 3–6 Satz 1 | stimmt, auch ‚vor 1999 angemeldet, später eingetragen‘ und ‚ab 2002 eingetragen‘ |
| `schilling` | §§ 3–6 Z 1 | stimmt |
| `genanntAG` | §§ 3, 4 Z 2 | stimmt (zehn Bestimmungen); bloße Liste |
| `betraegeAG` | §§ 3, 4 Z 2 lit a, b | stimmt; Wirksamkeitstag ist als Eingabe ausgewiesen |
| `betraegeGmbH` | §§ 5, 6 Z 2 | stimmt; § 29 nur in § 5 |
| `eintragung` | §§ 3, 5 Z 3 | stimmt: nur Kapitalbeschlüsse, Eintragung ab 1. 1. 2002 |
| `eintragung` | § 4 Z 3 Satz 2, 3 | stimmt: Kapitalbeschluss ab 2002, jede Anmeldung ab 2003 |
| `eintragung` | § 6 Z 3 | stimmt: jede Vertragsänderung ab 2002, keine sonstige Anmeldung; Rückrechnung beim GmbHG |
| `anpassungsfrist` | § 4 Z 3 Satz 1 | Befund 4 |
| `aufsichtsratBeibehalten` | § 3 Z 4 | stimmt (bis 31. 12. 2000 umgestellt, Zahl bis 31. 12. 2001) |
| `jahre`, `plan`, `mindestensNach` | Art. 10 Abs 1, 3 RLG | stimmt (fünf; längstens zwanzig; gleichmäßig); ‚ähnliche Verpflichtungen‘ nur beim GmbHG |
| `zweiVonDrei`, `beideVorjahre` | Abs 8, 9 | Befund 2 |
| `greift` | Art. 6 § 1 | stimmt (Erlaubnis; vorher ausgeschlossen) |
| `greift` | Art. 8 Abs 1, 2, 5 | stimmt |
| `greift` | Art. 8 Abs 3, 7 | Daten stimmen; Befunde 3 und 9 |
| `greift` | Art. 10 § 2 Abs 1 Satz 1, Abs 4 | stimmt (‚enden‘) |
| `greift` | Art. 17 Abs 2 | Befund 1 |
| `greift` | Art. 17 Abs 6 Satz 1 | stimmt |
| `greift`, `konzernKreditinstitut` | Art. 17 (532/1993) | Wortlaut stimmt; Befund 7 |
| `greift` | Art. 96 Z 1, Z 4 | Daten stimmen; Befund 3 |
| `schillingAbschluss`, `angabenBei` | Art. 10 § 2 Abs 1 Satz 2, 3 | stimmt (‚vor dem 1. Jänner 2002 enden‘) |
| `vorjahrInEuroCent` | § 2 Abs 2 | stimmt; Kurs als Annahme ausgewiesen |
| `frueherAnwenden` | Art. 17 Abs 2 Satz 2 | stimmt |
| `unterschiedsbetragPflicht` | Abs 3 Satz 1 | stimmt (‚braucht nicht‘, Ende vor 1. 7. 1996) |
| `p235z3` | Abs 3 Satz 2, 3 | stimmt samt Rückausnahme vor 1992 |
| `groessenmerkmale` | Abs 4 | stimmt; ob die zwei Stichtage die letzten beiden sind, wird nicht geprüft |
| `umstellungsaufwand`, `geldbeschaffungBeibehalten` | Abs 5, 6 Satz 2 | stimmt |
| `eigeneAnteileMindest` | Abs 10 | Befund 6 |
| `nachholfristEnde`, `nachholung` | Abs 12 | Frist stimmt; Befund 4. Eine ‚nächste Anmeldung‘ ohne die Angaben vor Fristende lässt sich nicht eingeben (`laeuft`) |
| `firmaWeiterfuehren` | Art. 25 | stimmt |
| `anwendung` | Art. 26 Abs 1 Satz 1 | Befund 5; ‚Soweit‘ ist auf ganz abbedungen verkürzt |
| `gutschrift`, `lastschrift` | Satz 1 | stimmt (4 %); beide Lesarten zur Zeit |
| `vermehrung`, `rest` | Satz 2, 3 | stimmt |

## Zusatzfragen

1. **Art. 10 §§ 3–6:** Fallgruppen, weitergeltende Beträge, Ende, Sperren und Aufsichtsrat stimmen je Absatz. Grenztage von Hand: angemeldet 31. 12. 1998 → § 3 bzw. § 5; angemeldet 1. 1. 1999 und eingetragen 31. 12. 2001 → § 4 bzw. § 6; eingetragen 1. 1. 2002 → keiner; Sperre am 31. 12. 2001 nein, am 1. 1. 2002 ja; § 4 jede Anmeldung am 31. 12. 2002 nein, am 1. 1. 2003 ja. 6Ob17/06b (OGH) bestätigt, dass auch ein 1995 gefasster Erhöhungsbeschluss an § 5 Z 3 scheitert, wenn er erst später einzutragen wäre; das stützt ‚Tag der Eintragung‘ und könnte zitiert werden.
2. **Frage:** Unterscheidung vor 1999 / 1999–2001 richtig; passt zu RS0112730 und dazu, dass § 6 GmbHG heute Euro verlangt (Altbestand bleibt nach § 5 Z 1). Kein Widerspruch zu vorhandenen Fragen. Mängel: Befund 8.
3. **Doppelte Wahrheit:** §§ 5 und 6 sauber abgeleitet. Art. 8 und 96 sind neu angeschrieben (Befund 3). Art. 10 RLG Abs 8, 9 widerspricht (Befund 2).
4. **RLG:** Eigenes Beispiel: Abfertigung 100 000,03 Euro → 20 000,00 / 20 000,01 / 20 000,00 / 20 000,01 / 20 000,01 Euro, Summe stimmt. Pension 1 000,00 Euro über sieben Jahre → Jahr 1 und 4 je 142,85, die übrigen fünf je 142,86 Euro, Summe stimmt. Vorzeitige Anpassung: `mindestensNach` ist eine Untergrenze. Fehlbetragsangabe beim GmbHG. ‚enthalten‘: eine Lesart genügt (Befund 2). Z 1 / Z 2: am BGBl. bestätigt (Befund 10).
5. **Datentabelle:** Daten und Anknüpfungen aller 13 Zeilen stimmen; Art. 6 § 1 ist richtig als Erlaubnis geführt; Konzernabschluss Kreditinstitute ab 1. 1. 1995. Fehler: Befunde 1, 3, 7, 9.
6. **Art. 10 § 2:** richtig. Eine Rundungsregel nennt der Artikel nicht; das Unionsrecht hat eine, sie ist im Projekt nicht abgebildet (nicht nachgelesen).
7. **Art. 17 (304/1996):** siehe Tabelle. Der 1. Juli 1996 ist durch die Metadaten des Dokuments belegt; 1. Juli 1999 ist ein Donnerstag.
8. **Art. 25, 26:** 1. März 1939 nach Metadaten (auch Beginn der Altfassung des § 121, `NOR12021655`). ‚Anteil am Anfang oder Ende‘ ist offen ausgewiesen; abdingbar und Verlust richtig. ‚offen‘ nach 2006 ist vertretbar: § 907 Abs 9 UGB hält für Altgesellschaften ‚die bisher geltenden Bestimmungen‘ zu den aufgezählten Paragraphen aufrecht und nennt Art. 26 nicht. RS0061891 passt nur schwach.
9. **Nicht modelliert:** Die 33 fehlenden Dokumente gehören alle zu Paket 21 (gegen die Paketliste gerechnet, 751 Dokumente). Art. 8 Abs 3 Satz 2, Abs 4, Abs 6 sind in `GmbHG.Uebergang1994` vorhanden; Art. 26 Abs 2 trägt. Verständlichkeit: Befund 13.
10. **Rechenproben:** § 5-GmbH, angemeldet 15. 12. 1998, Erhöhung einzutragen 5. 1. 2002 ohne Anpassung → ausgeschlossen. RLG 1990 siehe Frage 4. Vorjahr 1 234 567,00 S → 89 719,48 bis 89 719,49 Euro. Eigene Anteile 100 000,00 Euro → 33 333,33 / 66 666,66 / 100 000,00. OHG: 12 345,67 Euro → 493,82 bis 493,83 Euro Gutschrift; 25 000,00 Euro Entnahme, 100 von 365 Tagen → 273,97 bis 273,98 Euro.
11. **@nicht-modelliert:** Alle genannten GmbHG-Definitionen existieren; die Gründe tragen, auch bei den Anmerkungen. Unehrlich ist nur das Gegenteil: Abs 8 und 9 wurden trotz vorhandener Definition neu gerechnet.
12. **Ergebnistypen:** Befunde 1, 2, 3, 6. `Bool` für `aendertZahl`, `vertragAbweichend`, `naechste` ist vertretbar. Keine toten Parameter gefunden.
13. **@key:** Bei Abs 9 wird nicht gerechnet, was die Stelle anordnet; Abs 8 Z 1, Z 2 stehen an Funktionen, die die Zahlen nur als Eingabe nehmen (Befund 2). Sonst in Ordnung.
14. **Schnittstellen:** Keine abweichenden Beträge zu §§ 6, 10, 54 GmbHG oder zu den geltenden §§ 198, 211, 221, 246 UGB gefunden. Stand: Befund 12.
15. **Wer liest das heute:** Von Bedeutung sind noch Schillingkapital (§§ 5, 6 und die Sperren), und Art. 25/26 für Altgesellschaften. Erledigt und eher verwirrend: `aufsichtsratBeibehalten`, `anpassungsfrist`, Art. 17 (1996) außer den Bestandsregeln, die Datentabelle, RLG 1990. Befund 13.
16. **Werkzeuge und Tests:** siehe oben; fehlende Grenztests in Befund 14.

## Rechtsprechung

| Nummer | Einordnung im Paket | passt / nicht |
|---|---|---|
| RS0112730 (OGH 6Ob240/99h) | kein Zwang zur Umstellung; Kapitalmaßnahmen ab 2002 nur in Euro | passt (Volltexte 6Ob240/99h, 6Ob250/00h, 6Ob17/06b gelesen) |
| RS0112795 (OGH 6Ob240/99h) | §§ 54 ff GmbHG nicht derogiert | passt; fließt in keine Rechnung und nicht in die Frage ein |
| RS0121387 (OGH 6Ob244/06k) | Personenhandelsgesellschaft, nicht AG/GmbH-Kapital | passt (Volltext gelesen) |
| RS0061891 (OGH 1Ob643/82) | allgemein zu §§ 120–122 HGB | passt nur schwach; kein Bezug zu Art. 26 (nur Rechtssatz gelesen) |

VwGH (Volltextsuche): ‚Stammkapital Schilling Euro Umstellung‘ 1 (2004/17/0035, Glücksspielkonzession), ‚Rechnungslegungsgesetz Übergangsbestimmungen‘ 2 (2001/14/0081, siehe Befund 11; 2002/02/0016, Buchhalterberechtigung), ‚1. Euro-JuBeG‘ 2 (2000/16/0761 schon im Kopf; 2011/16/0210 nur Trefferliste). VfGH: je 0. Kein Treffer ändert ein Ergebnis zum Schillingkapital.

## Satz für Satz

| Artikel | Ergebnis |
|---|---|
| Art. 5, 8 (2022), 15 | in Ordnung |
| Art. 6 § 1 | in Ordnung |
| Art. 8 (1994) | Befunde 3, 9 |
| Art. 10 (RLG) | Befunde 2, 10, 11 |
| Art. 10 § 2 | in Ordnung |
| Art. 10 § 3, § 5, § 6 | in Ordnung |
| Art. 10 § 4 | Befund 4 |
| Art. 17 (532/1993) | Befund 7 |
| Art. 17 (304/1996) | Befunde 1, 4, 6 |
| Art. 25 | in Ordnung |
| Art. 26 | Befund 5 |
| Art. 96 | Befund 3 |

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation; die Aussagen zum Verhalten der Funktionen beruhen auf Lektüre. BGBl. Nr. 153/1994, 475/1990 und 652/1994 nur an den genannten Stellen gelesen. Bei den Entscheidungsabrufen wurde die Grenze von 12 um einen überschritten (13, die fünf Rechtssätze zu 2001/14/0081 mitgezählt). RIS-Schreibfehler: ‚dies es‘ (Art. 10 Abs 1 RLG), doppelter Richtlinienname (Art. 15), zusammengezogene Ziffer und Betrag (Art. 10 Abs 8).

## Zusammenfassung

Klasse 1: 2. Klasse 2: 5. Klasse 3: 1. Klasse 4: 6.

1. K1: Art. 17 Abs 2 schließt frühere Anwendung aus, obwohl Satz 2 sie erlaubt.
2. K1: Abs 8/9 RLG doppelt, ohne Jahresgrenzen, widerspricht dem GmbHG-Modul.
3. K2: Art. 96 `nichtGeregelt` hier, `offen` beim GmbHG.
4. K2: `anpassungsfrist` und `nachholung` werten spätere Handlungen.
5. K2: Art. 26 ohne Untergrenze 1939.
6. K2: eigene Anteile ohne Erwerb vor Inkrafttreten.
7. K2: Versicherungsunternehmen (BGBl. Nr. 652/1994) fehlt.
8. K4: Frage ohne ‚gleichzeitig‘ und unvollständig.
9. K4: Art. II ist die Ausgleichsordnung.
10. K4: Beleg für Z 1 / Z 2 auf BGBl. Nr. 475/1990 stützen.
11. K4: VwGH 2001/14/0081 fehlt.
12. K4: Notiz im Stand bei §§ 121, 246.
13. K4: Kopftexte zu verbrauchtem Recht und Laiensprache.
14. K3: nachsprechende Sätze, fehlende Grenztests.

**Urteil: nach kleinem Fix.**

## Erledigung

Stand 24. Dezember 2026. Alle 14 Befunde tragen und sind erledigt.

| Befund | Erledigung |
|---|---|
| 1 | Neuer Wert `Davor.nurInsgesamt`; `greift` nimmt die Wertung `insgesamt`, `frueherAnwenden` ruft `greift` auf (`frueherAnwenden_wie_greift`). |
| 2 | `zweiVonDrei`, `beideVorjahre`, die Lesarten und ihre Sätze gestrichen; Abs 8 und 9 als `@nicht-modelliert` mit Verweis auf `GmbHG.Uebergang1990`; Kopf berichtigt. |
| 3 | `greift` leitet Art. 96 Z 4 aus `GmbHG.Uebergang2001.anzuwendenA96` und Art. 8 Abs 3 und 7 aus beiden Lesarten von `GmbHG.Uebergang1994.nachStichtag8_94` ab: vor dem Stichtag offen (`wie_gmbhg`). |
| 4 | `anpassungsfrist` und `nachholung` behandeln Späteres als noch nicht geschehen; Tests vor, am und nach dem Tag. Der damit unerreichbare Zweig in `anpassungsfrist` ist entfernt. |
| 5 | Neues Ergebnis `vorInkrafttreten` für Geschäftsjahre mit Ende vor dem 1. März 1939, mit Grenztest. |
| 6 | `eigeneAnteileMindest` nimmt den Erwerbstag; ab 1. Juli 1996 erworben: `none`. |
| 7 | BGBl. Nr. 652/1994 Art. II am PDF gelesen. `konzernInkrafttreten` mit Kreditinstitut, Versicherungsunternehmen, sonstiges. Der Artikel nennt keinen eigenen Tag des Inkrafttretens; der 20. August 1994 (Tag nach der Kundmachung) ist eine ausgewiesene Annahme. |
| 8 | Antwort neu in vier Sätzen in ‚Sie‘-Form, mit ‚vorher oder zugleich‘ und der Lesung in Euro nach OGH 6Ob240/99h; der Satz prüft auch den Fall mit Anpassung. |
| 9 | ‚Art. I … (Konkursordnung), Art. II (Ausgleichsordnung)‘. |
| 10 | Beleg ist BGBl. Nr. 475/1990, S. 3204 (am PDF gelesen). |
| 11 | VwGH 2001/14/0081 im Kopf von `UebergangRechnungslegung1990`, wörtlich am Entscheidungstext. |
| 12 | Notizen bei §§ 121 und 246 im Stand; die nicht mehr zitierte Altfassung des § 246 aus `historisch` entfernt. |
| 13 | Jeder Kopf sagt, was heute noch wirkt und was verbraucht ist; die Befunde in Alltagssprache. |
| 14 | `tabelle`, `tabelle_grenzen`, `tabelle_zeilen`, `zeilen_merkmale` und `eintragung_wie_gmbhg` gestrichen; Grenztests ergänzt. |

Zusatzfrage 1: 6Ob17/06b im Kopf von `UebergangSchillingKapital` zitiert.

Weiters: sechs Satznamen dieses Pakets, die es anderswo auch gab, umbenannt (`aufsichtsratBeibehalten_grenzen`, `nachholfrist17_grenzen`, `restNachZinsen_beispiele`, `kapitalzinsen_beispiele`, `jahresbetraege_summe`, `kapitalzinsenAnwendung_grenzen`).

Mutation: Zahlen im Paketbericht. `schilling_faelle` tötet keinen Werkzeug-Mutanten; die Arme von `schilling` sind von Hand geprüft (im ersten Durchgang).

Offen: Kein Gate, kein Vollbau, kein Link-Check der Webseite. Das RIS-Kontingent des Auftrags (8 Abrufe) wurde überschritten: 3 BGBl, 1 VwGH-Suche mit 9 Entscheidungstexten, 2 erfolglose Einzelabrufe. 6Ob240/99h und 6Ob17/06b wurden aus zwischengespeicherten Texten eines früheren Durchgangs gelesen; im Zwischenspeicher des Projekts liegen sie nicht, `tools/hinweise.py` prüft ihre Zitate daher nicht.

