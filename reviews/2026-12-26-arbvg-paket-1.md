# Paketbericht: ArbVG Paket 1 von 7 (§§ 0 bis 42)

26. Dezember 2026, Branch `arbvg-1`. Vorher schon vorhanden und unverändert: §§ 29 bis 32 (`ArbVG.Betriebsvereinbarung`) und § 40 (`ArbVG.Betriebsrat`).

## Neue Module

| Modul | Inhalt |
| --- | --- |
| `ArbVG.KollektivvertragBegriff1` | §§ 0 bis 3: Geltung, Regelungsinhalt, Günstigkeit |
| `ArbVG.Kollektivvertragsfaehigkeit4` | §§ 4 bis 7 |
| `ArbVG.Kollektivvertragsangehoerigkeit8` | §§ 8 bis 13: Angehörigkeit, Mischbetrieb, Außenseiter, Nachwirkung |
| `ArbVG.KollektivvertragKundmachung14` | §§ 14 bis 17 |
| `ArbVG.SatzungMindestlohntarif18` | §§ 18 bis 28 |
| `ArbVG.Betriebsbegriff33` | §§ 33 bis 36 |
| `ArbVG.Belegschaft37` | §§ 37 bis 39, 41, 42 |
| `Fragen.KollektivvertragUndBetrieb` | acht Fragen |

Dazu drei Punkte in `site/befunde.md`, der Eintrag in `FRAGEN_GRUPPE` (`site/build.py`), `stand/ArbVG-10008329.json` und die erzeugten Dateien.
§ 0 hat keinen Normtext; sein Stand-Eintrag trägt einen von Hand gerechneten Hash.

## Geänderte veröffentlichte Ergebnisse

Nach dem Review (siehe `2026-12-26-arbvg-paket-1-review.md`, „Erledigung“): In `ArbVG.Betriebsvereinbarung` liefert `fruehesterKuendigungstermin` jetzt
`Option Datum` und nur dann einen Termin, wenn beide Lesarten zur Verschiebung des Fristendes dasselbe Monatsende ergeben; `bvKuendigung` ist sonst `offen`
(Zeile in CORRECTIONS.md).

## Nicht modelliert

Die Stellen stehen mit Begründung im Kopf des jeweiligen Moduls unter „Nicht modelliert“ (vor allem Verwaltungsschritte, Kundmachungen, Ordnungsgebote und
Zielbestimmungen). § 272 ist nicht als Fassung geführt; aus ihm ist nur Abs 40 (freie Dienstnehmer) verwendet, Abs 35 ist zitiert.

## Lesarten und Offenes

* § 17 Abs 1 und § 32 Abs 1: Ob das Ende der Dreimonatsfrist nach § 33 Abs 2 AVG vom Wochenende wegrückt, ist offen, wo beide Lesarten verschiedene Termine ergeben (Zugang 30. 11. 2026).
* § 17 Abs 1: Fehlt der Kündigung nur die Einschreibung, ist ihre Wirkung offen.
* § 17 Abs 1: Ob „nach Ablauf eines Jahres“ die Erklärung oder den Termin meint, bleibt in den Grenzfällen offen.
* § 17 Abs 6: Ob die Zwei-Wochen-Frist auch für das Ministerium gilt, ist ein Parameter von `mitteilungBis`.
* § 22 Abs 3 Z 1: Spannung zwischen Wortlaut und OGH RS0117523 (im Kopf von `SatzungMindestlohntarif18`).
* Statt im „Amtsblatt zur Wiener Zeitung“ ist seit 1. Juli 2023 auf EVI zu verlautbaren (§§ 6 Abs 1, 12 Abs 2 WZEVI-Gesetz). Andere COVID-19-Gesetze zur Fristenhemmung wurden nicht geprüft.
* § 28 Abs 3: Ob eine Satzung auf Grund eines Vertrags nach § 18 Abs 4 verdrängt, ist offen.
* Rechtsprechung: Justiz, erste 10 Treffer je Paragraph (§ 36: eigene Abfrage, 22 Treffer, 10 gelesen; zu § 33 nach dem Review einzelne Rechtssätze); VwGH, VfGH und Bundeseinigungsamt nicht abgefragt.

## Mutation (`-j 1`)

Stand vor der Behebung der Review-Befunde; die Mutation der geänderten Definitionen steht im Review unter „Erledigung“.

| Modul | Mutanten (gültig) | getötet | überlebt |
| --- | --- | --- | --- |
| `KollektivvertragBegriff1` | 56 | 55 | 1 |
| `Kollektivvertragsfaehigkeit4` | 35 | 35 | 0 |
| `Kollektivvertragsangehoerigkeit8` | 44 | 44 | 0 |
| `KollektivvertragKundmachung14` | 45 | 43 | 2 |
| `SatzungMindestlohntarif18` | 99 | 99 | 0 |
| `Betriebsbegriff33` | 52 | 52 | 0 |
| `Belegschaft37` | 20 | 20 | 0 |

Die drei Überlebenden ändern das Verhalten nicht: In `teil1Gilt` ist das 5. Hauptstück schon davor behandelt (≤ 4 zu ≤ 5 ist gleichwertig);
in `auflageBis` und `anzeigeBis` sind die vertauschten Summanden gleichwertig.

## Prüfungen

Grün: Bau der neuen Module, `tools/stellen.py --streng` (108/108 Absätze, 200/200 Sätze), `tools/hinweise.py`, `tools/zitate.py` je Datei, `verify/zitate_gate.py`,
`verify/hash_gate.py`, `verify/kernlogik.py` (keine neuen Verstöße), `verify/test_gesetze.py`, `verify/test_ris.py`, `verify/test_rechtsprechung.py`,
`verify/check_sources.sh --ohne-tests`, `tools/module_erzeugen.py --pruefen`.

Nicht gelaufen (Auftrag: kein Gate, kein Vollbau): Gate, Bau der Wurzeldatei und damit die Linkprüfung der Webseite (`site/build.py --check-only`).

## Wortvergleich

| Modul | Funktion | Stelle | Wortlaut (Anfang der ersten Stelle) |
| --- | --- | --- | --- |
| KollektivvertragBegriff1 | `teil1Gilt` | § 1 Abs 1 Satz 1 (und 9 weitere Stellen) | „Die Bestimmungen des I. Teiles gelten – soweit im folgenden nicht anderes bestimmt ist“ |
| KollektivvertragBegriff1 | `istKollektivvertrag` | § 2 Abs 1 | „Kollektivverträge sind Vereinbarungen, die zwischen kollektivvertragsfähigen Körperschaften der Arbeitgeber einerseits und der Arbeitnehmer andererseits“ |
| KollektivvertragBegriff1 | `regelbar` | § 2 Abs 2 Satz 1 (und 7 weitere Stellen) | „Durch Kollektivverträge können geregelt werden:“ |
| KollektivvertragBegriff1 | `gemeinsamZuVergleichen` | § 3 Abs 2 | „Bei der Prüfung, ob eine Sondervereinbarung im Sinne des Abs. 1 günstiger ist als“ |
| KollektivvertragBegriff1 | `sondervereinbarungGueltig` | § 3 Abs 1 Satz 1 (und 1 weitere Stellen) | „Die Bestimmungen in Kollektivverträgen können, soweit sie die Rechtsverhältnisse zwischen Arbeitgebern und Arbeitnehmern regeln,“ |
| Kollektivvertragsfaehigkeit4 | `gesetzlicheFaehig` | § 4 Abs 1 | „Kollektivvertragsfähig sind gesetzliche Interessenvertretungen der Arbeitgeber und der Arbeitnehmer, denen unmittelbar oder mittelbar die“ |
| Kollektivvertragsfaehigkeit4 | `voraussetzungen42` | § 4 Abs 2 Satz 1 (und 4 weitere Stellen) | „Kollektivvertragsfähig sind die auf freiwilliger Mitgliedschaft beruhenden Berufsvereinigungen der Arbeitgeber und der Arbeitnehmer, welche“ |
| Kollektivvertragsfaehigkeit4 | `voraussetzungen43` | § 4 Abs 3 | „Für Arbeitsverhältnisse zu Vereinen, die vermöge der Zahl ihrer Mitglieder, des Umfanges ihrer Tätigkeit“ |
| Kollektivvertragsfaehigkeit4 | `status` | § 5 Abs 1 | „Die Kollektivvertragsfähigkeit im Sinne des § 4 Abs. 2 und 3 ist auf Antrag“ |
| Kollektivvertragsfaehigkeit4 | `aberkennungsPflicht` | § 5 Abs 3 | „Die Kollektivvertragsfähigkeit ist durch das Bundeseinigungsamt von Amts wegen oder auf Antrag einer kollektivvertragsfähigen“ |
| Kollektivvertragsfaehigkeit4 | `vorrangVerdraengt` | § 6 | „Wird einer freiwilligen Berufsvereinigung die Kollektivvertragsfähigkeit gemäß § 5 Abs. 1 zuerkannt und schließt“ |
| Kollektivvertragsfaehigkeit4 | `juristischePersonFaehig` | § 7 | „Für Arbeitsverhältnisse zu juristischen Personen öffentlichen Rechts, die den Vorschriften dieses Hauptstückes unterliegen, sind“ |
| Kollektivvertragsangehoerigkeit8 | `arbeitgeberAngehoerig` | § 8 Satz 1 (und 3 weitere Stellen) | „Kollektivvertragsangehörig sind, sofern der Kollektivvertrag nicht anderes bestimmt, innerhalb seines räumlichen, fachlichen und persönlichen“ |
| Kollektivvertragsangehoerigkeit8 | `kollision` | § 9 Abs 1 (und 3 weitere Stellen) | „Verfügt ein mehrfach kollektivvertragsangehöriger Arbeitgeber über zwei oder mehrere Betriebe, so findet auf die“ |
| Kollektivvertragsangehoerigkeit8 | `personKv` | § 10 Abs 1 (und 1 weitere Stellen) | „Wird ein Arbeitnehmer in zwei oder mehreren Betrieben eines Arbeitgebers oder in organisatorisch abgegrenzten“ |
| Kollektivvertragsangehoerigkeit8 | `unmittelbarVerbindlich` | § 11 Abs 1 | „Die Bestimmungen des Kollektivvertrages sind, soweit sie nicht die Rechtsbeziehungen zwischen den Kollektivvertragsparteien regeln,“ |
| Kollektivvertragsangehoerigkeit8 | `wirksamAb` | § 11 Abs 2 | „Enthält der Kollektivvertrag keine Vorschrift über seinen Wirksamkeitsbeginn, so beginnt seine Wirkung mit dem“ |
| Kollektivvertragsangehoerigkeit8 | `aussenseiterWirkung` | § 12 Abs 1 | „Die Rechtswirkungen des Kollektivvertrages treten auch für Arbeitnehmer eines kollektivvertragsangehörigen Arbeitgebers ein, die nicht“ |
| Kollektivvertragsangehoerigkeit8 | `durchSpaeterenAufgehoben` | § 12 Abs 2 | „Die gemäß Abs. 1 eingetretenen Rechtswirkungen werden durch einen späteren Kollektivvertrag für dessen Geltungsbereich“ |
| Kollektivvertragsangehoerigkeit8 | `nachwirktAm` | § 13 | „Die Rechtswirkungen des Kollektivvertrages bleiben nach seinem Erlöschen für Arbeitsverhältnisse, die unmittelbar vor seinem“ |
| KollektivvertragKundmachung14 | `ausfertigungen` | § 14 Abs 1 | „Jeder Kollektivvertrag ist nach seinem Abschluß unverzüglich von den daran beteiligten kollektivvertragsfähigen Körperschaften der“ |
| KollektivvertragKundmachung14 | `mussHinterlegen` | § 14 Abs 2 | „Auch die im § 4 bezeichneten kollektivvertragsfähigen Körperschaften der Arbeitgeber sowie die juristischen Personen“ |
| KollektivvertragKundmachung14 | `kundmachungVeranlassenBis` | § 14 Abs 3 Satz 1 | „Das Bundesministerium für soziale Verwaltung hat innerhalb einer Woche nach der Hinterlegung die Kundmachung“ |
| KollektivvertragKundmachung14 | `uebermittlungBis` | § 169 (und 1 weitere Stellen) | „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die“ |
| KollektivvertragKundmachung14 | `auflageBis` | § 15 (und 1 weitere Stellen) | „Jeder kollektivvertragsangehörige Arbeitgeber hat den Kollektivvertrag binnen drei Tagen nach dem Tage der Kundmachung“ |
| KollektivvertragKundmachung14 | `kuendigung` | § 17 Abs 1 Satz 1 (und 1 weitere Stellen) | „Enthält der Kollektivvertrag keine Vorschrift über seine Geltungsdauer, so kann er nach Ablauf eines“ |
| KollektivvertragKundmachung14 | `anzeigeBis` | § 17 Abs 2 Satz 1 | „Eine Kündigung gemäß Abs. 1 ist von der Partei, die die Kündigung vorgenommen hat,“ |
| KollektivvertragKundmachung14 | `anzeigeRolle` | § 17 Abs 2 Satz 2 | „Auch die andere Kollektivvertragspartei ist berechtigt, diese Anzeige zu erstatten.“ |
| KollektivvertragKundmachung14 | `erlischtAm` | § 17 Abs 3 Satz 1 (und 1 weitere Stellen) | „Wird einer freiwillige Berufsvereinigung gemäß § 5 Abs. 3 die Kollektivvertragsfähigkeit aberkannt, so erlöschen“ |
| KollektivvertragKundmachung14 | `unverzueglichAnzuzeigen` | § 17 Abs 3 Satz 3 (und 1 weitere Stellen) | „Dieser Umstand ist von der freiwilligen Berufsvereinigung dem Bundesministerium für soziale Verwaltung unverzüglich anzuzeigen.“ |
| KollektivvertragKundmachung14 | `erloeschenKundmachenBis` | § 17 Abs 4 Satz 1 (und 1 weitere Stellen) | „Das Bundesministerium für soziale Verwaltung hat innerhalb einer Woche nach dem Einlagen der Anzeige“ |
| KollektivvertragKundmachung14 | `mitteiltWer` | § 17 Abs 6 | „In den in Abs. 2 angeführten Fällen hat der Hinterleger den Inhalt und das“ |
| KollektivvertragKundmachung14 | `mitteilungBis` | § 17 Abs 6 | „In den in Abs. 2 angeführten Fällen hat der Hinterleger den Inhalt und das“ |
| SatzungMindestlohntarif18 | `istAbs4Vertrag` | § 18 Abs 4 | „Kollektivverträge, die sich auf die Regelung einzelner Arbeitsbedingungen beschränken und deren Wirkungsbereich sich fachlich“ |
| SatzungMindestlohntarif18 | `satzungsfaehig` | § 18 Abs 1 Satz 1 (und 9 weitere Stellen) | „Das Bundeseinigungsamt hat auf Antrag einer kollektivvertragsfähigen Körperschaft, die Partei eines Kollektivvertrages ist, bei“ |
| SatzungMindestlohntarif18 | `abs3aSchliesstInhaltNichtAus` | § 18 Abs 3a Satz 1 | „Ein Kollektivvertrag oder ein Teil eines solchen, der lediglich für Arbeitsverhältnisse gemäß § 1“ |
| SatzungMindestlohntarif18 | `entgeltFreie` | § 18 Abs 3a Satz 2 | „In einem solchen Fall gelten die kollektivvertraglichen Mindestentgelte für jene Arbeitsstunden, die zur Erfüllung“ |
| SatzungMindestlohntarif18 | `satzungWirktAm` | § 19 Abs 1 Satz 1 (und 1 weitere Stellen) | „Die Bestimmungen der gehörig kundgemachten Satzung sind innerhalb ihres räumlichen, fachlichen und persönlichen Geltungsbereiches“ |
| SatzungMindestlohntarif18 | `satzungVerdraengt` | § 19 Abs 2 Satz 1 (und 1 weitere Stellen) | „Kollektivverträge setzen für ihren Geltungsbereich eine bestehende Satzung außer Kraft.“ |
| SatzungMindestlohntarif18 | `verfahrenEingehalten` | § 20 Abs 1 Satz 1 (und 3 weitere Stellen) | „Das Verfahren auf Erklärung eines Kollektivvertrages zur Satzung wird auf Antrag eines gemäß §“ |
| SatzungMindestlohntarif18 | `erklaerungVollstaendig` | § 20 Abs 3 Satz 2 | „In der Erklärung zur Satzung sind der Inhalt, der Geltungsbereich, der Beginn der Wirksamkeit“ |
| SatzungMindestlohntarif18 | `mindestlohntarifZulaessig` | § 22 Abs 1 Satz 1 (und 4 weitere Stellen) | „Das Bundeseinigungsamt hat auf Antrag einer kollektivvertragsfähigen Körperschaft der Arbeitnehmer bei Vorliegen der im“ |
| SatzungMindestlohntarif18 | `niveauZusaetzlichZuBedenken` | § 23 Satz 2 | „Liegen Mindestentgelte unter dem Mindestentgeltniveau in verwandten Wirtschaftszweigen, so ist bei der Neufestsetzung von“ |
| SatzungMindestlohntarif18 | `mltSondervereinbarungGueltig` | § 24 Abs 1 (und 3 weitere Stellen) | „Die Bestimmungen des gehörig kundgemachten Mindestlohntarifes sind innerhalb seines räumlichen, fachlichen und persönlichen Geltungsbereiches“ |
| SatzungMindestlohntarif18 | `mltVerdraengt` | § 24 Abs 3 Satz 1 (und 1 weitere Stellen) | „Kollektivverträge und Satzungen setzen für ihren Geltungsbereich einen bestehenden Mindestlohntarif außer Kraft.“ |
| SatzungMindestlohntarif18 | `tarifNachwirkt` | § 24 Abs 4 (und 1 weitere Stellen) | „Die Rechtswirkungen des Mindestlohntarifes bleiben nach seinem Erlöschen für Arbeitsverhältnisse, die unmittelbar vor seinem“ |
| SatzungMindestlohntarif18 | `raumZulaessig` | § 25 Abs 1 | „Das Bundeseinigungsamt darf einen Mindestlohntarif nur für den Bereich eines oder mehrerer Bundesländer oder“ |
| SatzungMindestlohntarif18 | `antragOrdnungsgemaess` | § 25 Abs 2 Satz 1 (und 3 weitere Stellen) | „Das Verfahren zur Festsetzung eines Mindestlohntarifes wird auf Antrag eines gemäß § 22 Abs.“ |
| SatzungMindestlohntarif18 | `festsetzungVollstaendig` | § 25 Abs 3 (und 2 weitere Stellen) | „Das Bundeseinigungsamt hat vor der Festsetzung die nach dem räumlichen Geltungsbereich des beantragten Mindestlohntarifes“ |
| SatzungMindestlohntarif18 | `lehrlingseinkommenFestzusetzen` | § 26 Abs 1 (und 1 weitere Stellen) | „Das Bundeseinigungsamt hat auf Antrag einer kollektivvertragsfähigen Körperschaft das Lehrlingseinkommen festzusetzen, wenn für den“ |
| SatzungMindestlohntarif18 | `hoehenMassstab` | § 26 Abs 3 | „Bei Festsetzung der Höhe des Lehrlingseinkommens ist auf die für gleiche, verwandte oder ähnliche“ |
| SatzungMindestlohntarif18 | `lehrlingseinkommenNachVereinbarung` | § 28 Abs 1 (und 2 weitere Stellen) | „Das gehörig kundgemachte Lehrlingseinkommen ist innerhalb seines räumlichen, fachlichen und persönlichen Geltungsbereiches unmittelbar rechtsverbindlich.“ |
| SatzungMindestlohntarif18 | `lehrlingseinkommenVerdraengt` | § 28 Abs 3 Satz 1 (und 1 weitere Stellen) | „Kollektivverträge setzen für ihren Geltungsbereich ein festgesetztes Lehrlingseinkommen außer Kraft; Satzungen nur dann, wenn“ |
| Betriebsbegriff33 | `teil2Gilt` | § 33 Abs 2 Z 1 (und 5 weitere Stellen) | „die Betriebe der Land- und Forstwirtschaft, sofern sie nicht Betriebe des Bundes, der Länder,“ |
| Betriebsbegriff33 | `istBetrieb` | § 34 Abs 1 | „Als Betrieb gilt jede Arbeitsstätte, die eine organisatorische Einheit bildet, innerhalb der eine physische“ |
| Betriebsbegriff33 | `urteilBindet` | § 34 Abs 2 Satz 1 (und 1 weitere Stellen) | „Das Gericht hat auf Grund einer Klage festzustellen, ob ein Betrieb im Sinne des“ |
| Betriebsbegriff33 | `klageFeststellung` | § 34 Abs 3 Satz 1 | „Zur Klage im Sinne des Abs. 2 sind bei Vorliegen eines rechtlichen Interesses der“ |
| Betriebsbegriff33 | `gleichstellung` | § 35 Abs 1 | „Das Gericht hat auf Grund einer Klage eine Arbeitsstätte, in der dauernd mehr als“ |
| Betriebsbegriff33 | `gleichstellungBeenden` | § 35 Abs 2 | „Das Gericht hat die Gleichstellung auf Grund einer Klage für beendet zu erklären, wenn“ |
| Betriebsbegriff33 | `klage35` | § 35 Abs 3 | „Zur Klage gemäß Abs. 1 und 2 sind der Betriebsrat, mindestens soviele Arbeitnehmer, als“ |
| Betriebsbegriff33 | `arbeitnehmerImTeil2` | § 36 Abs 2 Satz 1 (und 7 weitere Stellen) | „Als Arbeitnehmer gelten nicht:“ |
| Belegschaft37 | `verstossPara37` | § 37 Abs 1 | „Die Arbeitnehmer dürfen in der Ausübung ihrer betriebsverfassungsrechtlichen Befugnisse nicht beschränkt und aus diesem“ |
| Belegschaft37 | `vorbringenMoeglich` | § 37 Abs 2 | „Die Arbeitnehmer können Anfragen, Wünsche, Beschwerden, Anzeigen oder Anregungen beim Betriebsrat, bei jedem seiner“ |
| Belegschaft37 | `organDarf` | § 39 Abs 3 Satz 2 | „Sie sind nicht befugt, in die Führung und den Gang des Betriebes durch selbständige“ |
| Belegschaft37 | `zutrittZuGewaehren` | § 39 Abs 4 Satz 2 | „Den Vertretern der zuständigen freiwilligen Berufsvereinigung und der gesetzlichen Interessenvertretung der Arbeitnehmer ist in“ |
| Belegschaft37 | `befugnisseFreiwilliger` | § 39 Abs 5 | „Die den zuständigen freiwilligen Berufsvereinigungen der Arbeitgeber und der Arbeitnehmer eingeräumten Befugnisse kommen nur“ |
| Belegschaft37 | `gruppe` | § 41 Abs 2 (und 4 weitere Stellen) | „Die Gruppenversammlung der Arbeiter besteht aus den Arbeitnehmern, die der Gruppe der Arbeiter, die“ |
| Belegschaft37 | `obliegt` | § 42 Abs 1 Satz 1 (und 10 weitere Stellen) | „Der Betriebs(Gruppen)versammlung obliegt:“ |

## Gate

Volles Gate am 26. Dezember 2026 auf `d362f3703`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
