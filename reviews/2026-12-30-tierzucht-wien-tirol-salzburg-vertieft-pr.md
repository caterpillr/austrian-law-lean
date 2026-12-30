# Review: Tierzuchtgesetze Wien 2021, Tirol 2019, Salzburg 2021 (30. 12. 2026)

Zweite Prüfung durch einen frischen KI-Unteragenten (Claude), zuerst nur mit dem Gesetzestext.

Gegen die gespeicherten Gesetzestexte geprüft; keine RIS-Abfrage, kein Build. Kundmachungstage (inkraft Wien 5. 11. 2022) nicht prüfbar.

**Eigene Lesung vor dem Code:** Embryo ohne Tierarzt (Sbg) nein; Stier im selben Betrieb (Wien) ja, Veterinärrecht bleibt; Stiersamen nur leistungsgeprüft (Tirol) nein; Pferdeembryo ohne Prüfung kein Hindernis; zwei Verwaltungsstrafen (Wien) nein; eine Verwaltungsstrafe (Sbg) offen; Anzeige 2. 3. 2026 ab 31. 3. genehmigt; Sitzverlegung 15. 3. erloschen mit Ablauf 30. 9.; Überprüfung 31. 3. verspätet, letzter Tag 30. 3.; Belegschein am 10. 3. 2031 noch aufzubewahren. Alle zehn Antworten stimmen im Ergebnis; fünf Jahre, 3 Monate, 60/90 Tage, 6 Monate, 7 Jahre ohne Rechenfehler.

Klasse 1 = falsches Ergebnis oder falsche Aussage, 2 = fehlende oder unklare Lesart, 3 = Prosa/Satz, 4 = klein.

| # | Kl. | Datei / Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | Köpfe „Geltungsbeginn“ von Wr/Tir/SlbgTZG `Besamung`, `Verfahren`; `aufzubewahren`, `belegAufzubewahren`, `zuchtbuchAufzubewahren`, `entzugGeboten`, `programmstand`, `erloschenAb` | „Für Tage/Ereignisse davor antwortet das Modell `none`“ trifft nicht zu: diese Funktionen haben keine Datumssperre. `belegAufzubewahren false ⟨2018,…⟩ …` rechnet neues Recht, obwohl § 20 Abs 2 Wr, § 21 Abs 3 Tir, § 27 Abs 2 Sbg die alten Pflichten „in der bisherigen Form“ fortführen. | Sperre (`none`) einbauen oder die Aussage auf die gesperrten Funktionen begrenzen und das bei den anderen sagen. |
| 2 | 2 | `TirTZG.Verfahren.anzeige`, `Tierzucht.Verfahren.anzeigestand` (`verweigerungsgrund`) | § 3 Abs 3 Tir: „Erhebt die Behörde … keine begründeten Einwände, so gilt … als genehmigt“; einen Verweigerungs- oder Untersagungsgrund nennt Tirol nicht. Das Modell gibt mit `.ja`/`.offen` trotzdem `offen`. | Für Tirol `verweigerungsgrund := .nein` setzen (wie Sbg `einwandTraegt`) oder die Lesart im Kopf belegen. |
| 3 | 2 | `SlbgTZG.Verfahren.anzeige`, Kopf „Lesarten“ | § 5 Abs 3 knüpft die Fiktion nur an das Ausbleiben der Mitteilung; Abs 5 erlaubt spätere Untersagung. `offen` bei Verweigerungsgrund ist eine sehr schwache Gegenlesart; „der Text lässt offen“ überzieht. | Wortlautergebnis `giltAlsGenehmigt` oder Lesart mit diesem Gegenargument ausweisen. |
| 4 | 3 | `Fragen.salzburg_verwaltungsstrafe` | Die Verwaltungsstrafe ist keine Eingabe; der Satz setzt `verlaesslich := .offen` und erhält `offen`. Er zeigt nichts über die Frage. | Docstring als ausgewiesen kennzeichnen, oder Satz: ohne `gerichtsurteil` folgt `zuverlaessig = p.verlaesslich` (Strafe kommt in § 15 Abs 3 nicht vor). |
| 5 | 3 | `Fragen.tirol_ueberpruefung` | § 3 Abs 1 lit e Tir / Art. 12 Abs 8 betrifft die grenzüberschreitende Durchführung: Zuchtverband aus einem anderen Mitgliedstaat. Die Frage sagt nur „Ihrem Zuchtverband“ (ebenso wäre ein Verband aus einem anderen Bundesland unter § 3 Abs 3 gemeint). Auch die Annahme „31. 3. = Tag der Einbringung bzw. Postaufgabe“ fehlt. | „Zuchtverband aus einem anderen Mitgliedstaat“, „eingebracht (nicht zur Post gegeben vor dem 31.)“. |
| 6 | 3 | `TirTZG.Besamung` Kopf „Befunde“, 1. Punkt | „auch dann nicht, wenn das Zuchtprogramm eine Prüfung fordert“ gilt nur für § 10 lit b; § 3 Abs 2 und § 19 Abs 1 Z 5 verpflichten den Verband, das Programm einzuhalten. | „§ 10 lit b verlangt … nicht; die Bindung an das Programm (§ 3 Abs 2) bleibt.“ |
| 7 | 4 | Modultabelle `sitz_in_wien_noetig`, `sitz_in_tirol_noetig`; auch `keine_loeschpflicht_im_verfahren`, `equidenembryo_nie_pruefpflichtig`, `nie_ohne_voraussetzungen`, `*_ohne_verlaesslichkeit_nie_frei` | Reine Entfaltung der Definition; als Schlüsselsatz bzw. ohne Ausweis (AGENTS 3.2). | Im Docstring ausweisen; in der Modultabelle aussagekräftigeren Satz oder Beispiel nennen. |
| 8 | 4 | `Tierzucht.Besamung.fuenfJahreLaufen` | Für `tag` vor `beginn` `true`: „Pflicht besteht“, bevor belegt/verwendet/eingestellt wurde. | `Datum.le beginn tag &&` oder `Option`. |
| 9 | 4 | `hoechstensDreiMonateAlt`; Wr/Tir/Slbg `Person.angezeigt`, „Nicht modelliert“ | Die Drei-Monats-Regel ist an keine Tätigkeit gebunden; dass die Anzeige Nachweise anschließen muss (§ 12 Abs 4 Wr/Tir, § 15 Abs 4 Sbg), ist weder Eingabe noch in Wien/Tirol ausgewiesen. | Als nicht modelliert nennen oder `angezeigt` als „mit Nachweisen angezeigt“ beschreiben. |
| 10 | 4 | `Tierzucht.Verfahren.loeschpflicht` | § 24 Abs 7 Sbg (frühere Löschung der Strafregisterauskünfte) fehlt im Docstring; nur `SlbgTZG.Verfahren` nennt ihn. `false` heißt dort nicht „darf behalten“. | Halbsatz ergänzen. |

**Ohne Befund:** Samen- und Embryovoraussetzungen (§§ 8–11 Wr, 7–11 Tir, 11–14 Sbg), Selbstbetrieb-Ausnahme, Verbote § 9 Tir, Verlässlichkeit (Wr Gericht/2 Strafen, Tir „schwer“, Sbg nur ordentliches Gericht), Sitzverlegung und Entzug § 2 Sbg, Strafrahmen § 19 Wr/Tir, § 25 Sbg.

## Erledigung

| # | Was geschah |
|---|---|
| 1 | Die Aufbewahrungsfunktionen der sechs Module antworten `none`, wenn der Beginn vor dem Inkrafttreten oder der Stichtag vor dem Beginn liegt; `erloschenAb` und `programmstand` `none` vor dem Inkrafttreten; `entzugGeboten` und `entzugWegenProgramm` dort `offen`. |
| 2 | `TirTZG.Verfahren.anzeige` liest `verweigerungsgrund` nicht mehr; im Docstring begründet. |
| 3 | `SlbgTZG.Verfahren.anzeige` ebenso; die Lesart im Kopf folgt jetzt dem Wortlaut des § 5 Abs 3 und nennt die spätere Untersagung nach Abs 5. |
| 4 | Der Satz gilt jetzt für jede Person ohne gerichtliche Verurteilung: die Verlässlichkeit ist dann die Wertung. |
| 5 | Frage nennt den Verband aus einem anderen Mitgliedstaat und das Einbringen am 31. März. |
| 6 | Befund auf § 10 lit. b begrenzt, § 3 Abs 2 genannt. |
| 7 | Entfaltungen im Docstring ausgewiesen; die Modultabelle nennt andere Sätze oder Funktionen. |
| 8 | Mit Nr. 1 erledigt: Stichtag vor dem Beginn ergibt `none`. |
| 9 | Unter „Nicht modelliert“ der drei Besamungsmodule genannt. |
| 10 | Im Docstring von `loeschpflicht` ergänzt. |

Dazu: `@key` und `@nicht-modelliert` in den neuen Modulen.

## Letzte Durchsicht vor dem PR

Alle Definitionen und Fragen noch einmal gegen die Gesetzestexte gelesen (KI-Agent, Claude). Geändert:

* `TirTZG.Besamung.verwendungStehtNichtEntgegen`: Die Ausnahme des § 8 Abs 5 gilt nur für Samen, der unter Einhaltung der
  veterinärrechtlichen Vorschriften gewonnen wurde; das ist jetzt eine Eingabe (Klasse 2).
* `Fragen.wien_schweigen` nennt die Annahmen (Programm im Herkunftsland rechtmäßig, ganz Wien).
* Köpfe: weitere Verweise des Wiener Textes, die nicht passen (§ 9 Abs 2, § 2 Abs 2, § 3 Abs 1); Lesart zum Stichtag in Salzburg
  (§ 2 Abs 5 Z 1).
