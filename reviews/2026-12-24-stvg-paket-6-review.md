# Review StVG Paket 6 (§§ 159 bis 182, Übergangsartikel), Zweig stvg-6, HEAD b3e1df9f2

**Urteil: nach kleinem Fix.** Befunde: Klasse 1: 3; Klasse 2: 5; Klasse 3: 3; Klasse 4: 6.

## Befunde

1. **Klasse 1**, § 163 (`p163/t1`), `StVG/MassnahmenZustaendigkeit.lean`, `paragraphenNach163`: § 13a (in Kraft: „Die Justizwache ist als Wachkörper den Vollzugsbehörden beigegeben.“) fehlt, `gilt163 … "13a"` ergibt `.nichtGeregelt`, obwohl er in „§§ 11 bis 15“ liegt. Richtig: `"13a"` aufnehmen und als Grenzfall binden.
2. **Klasse 1**, § 167a Abs 2 (`p167a/abs2/satz2`), `StVG/PsychiatrieAufnahme.lean`, `ubgGilt`: § 37a UbG (Behandlung außerhalb der psychiatrischen Abteilung, `NOR40245888`) liegt in „§§ 33 bis 38“ ‚in der jeweils geltenden Fassung‘ und ergibt `.nichtGeregelt`. Richtig: `"37a"` aufnehmen; im Kopf die Aussage zum Fassungsvergleich um § 37a ergänzen.
3. **Klasse 1**, § 180 Abs 3 Satz 2 (`p180/abs3/satz2`), `StVG/NachEntlassung.lean`, `haftdauer`: Die Grenze gilt nur „bis zur Entscheidung über den Widerruf“; die Funktion kennt diese Entscheidung nicht und antwortet nach einem Monat immer `.ausgeschlossen`. OLG Linz 7Bs151/26v (30. 7. 2026, Text gelesen): »Da bereits eine (nicht rechtskräftige) Entscheidung des Erstgerichts über den Widerruf der bedingten Entlassung ergangen ist, entfällt die in § 180 Abs 3 zweiter Satz StVG normierte Befristung«. Richtig: Parameter für die ergangene (auch nicht rechtskräftige) Entscheidung, danach keine Monatsgrenze aus diesem Satz; Entscheidung im Modulkopf nennen.
4. **Klasse 2**, § 166 Z 2 lit b (`p166/z2/litb/satz1`), `StVG/MassnahmenVollzug.lean`, `unterbrechungZurBehandlung`: „Im übrigen gilt hiefür § 99 dem Sinne nach“ (Satz 2) gilt auch für lit b; gesicherte Unterkunft und Unterhalt und die besondere Gefährlichkeit fehlen, das Ergebnis ist auch ohne Unterkunft `.nichtAusgeschlossen`. Richtig: beide als Eingaben rechnen oder die Lesart, warum lit b sie verdrängt, ausdrücklich führen und `.offen` geben.
5. **Klasse 2**, § 166 Z 2 lit a (`p166/z2/lita`), ebenda, `unterbrechungWieParagraph99`: Die Funktion rechnet mit Tageszahlen ohne `tageRechenbar`; bei Strafantritt vor 2000 (im Maßnahmenvollzug möglich) wird `toTag` falsch (`tageVorJahr` ist vor 2000 null) und die Restzeit zu lang, also `.ausgeschlossen`. Außerdem sind `tag` und `t` zwei unabhängige Daten. Richtig: `none` bei Daten vor 2000, Rechentag aus `tag` ableiten.
6. **Klasse 2**, § 179a Abs 2 Satz 1 (`p179a/abs2/satz1`), `StVG/Nachbetreuung.lean`, `bundUebernimmt`: Ist Abs 2 nicht anwendbar (`sonstWeisung = false`, also Weisung nach Abs 1, oder nicht bedingt entlassen/nachgesehen), ergibt `Folge.wenn` `.ausgeschlossen`. Bei Abs 1 zahlt gerade der Bund (vgl. OLG Linz RL0000126), in anderen Lagen nach § 46 JGG oder § 41 SMG. Richtig: `.nichtGeregelt`, `.ausgeschlossen` nur bei Anspruch aus der Krankenversicherung oder nicht erschwertem Fortkommen.
7. **Klasse 2**, § 166 Z 2 (`p166/z2/satz2`, `lita`), `unterbrechungWieParagraph99`: `forensischOhneStrafe` ergibt für jeden Anlass `.ausgeschlossen`, auch für `ueberfuehrung` (§ 99 Abs 1 Z 3). lit a und RS0133672 betreffen nur Z 1 und Z 2. Richtig: Z 3 nach § 99 ‚dem Sinne nach‘ weiterrechnen oder `.offen`.
8. **Klasse 2**, § 181a Abs 6 (`p181a/abs6/satz3`), `StVG/Uebergang.lean`, `bescheidAusserKraft`, `fristbeginnUndHemmung`: „Wird durch die Zustellung der Lauf einer Frist bestimmt“ und der Zusammenhang mit Abs 5 fehlen; jeder Bescheid ohne fiktive Zustellung ‚tritt außer Kraft‘. Richtig: Voraussetzung als Eingabe.
9. **Klasse 3**, §§ 159 Abs 1 Satz 2, 160 Abs 1 Satz 2, `ortZulaessig`: `@key p159/abs1/satz2` und `p160/abs1/satz2` stehen an einer Funktion, die vom Verweis auf § 8 Abs 4 nichts rechnet (der Kopf sagt ‚in StVG.Anstalten‘). Richtig: `@nicht-modelliert` mit Verweis oder die Funktion dort einbinden.
10. **Klasse 3**, § 163, `paragraphenNach163`: §§ 15a bis 15d gelten als erfasst (‚bis 15‘), während dasselbe Paket in `MassnahmenVerweisung` einen Buchstaben an der oberen Grenze als offen führt. Richtig: eine Lesart für beide, ausdrücklich begründet.
11. **Klasse 3**, § 180 Abs 3 Satz 2, `stvgHaftEinMonat`: Kein Grenzfall für die Lage nach der Entscheidung (folgt aus Befund 3). Richtig: beide Seiten binden.
12. **Klasse 4**, `vorgangZulaessig`: ‚für alle ist nach § 162 das Gericht zuständig‘ ist falsch (§ 162 Abs 2 nennt weder Unterbrechung noch Ausgang; bis 14 Tage entscheidet nach dem Paket selbst die Anstaltsleitung). Richtig: Satz streichen.
13. **Klasse 4**, `besetzung` (§ 162 Abs 3): Die Begründung für `.offen` lässt „sonst als Einzelrichter“ weg. Richtig: offen ist nur, ob die unbedingte Entlassung eine Entscheidung über die „Notwendigkeit der … weiteren Unterbringung“ ist; sonst Einzelrichter.
14. **Klasse 4**, Kopf `MassnahmenVollzug`: ‚Die Betreuung kann ein subjektives Recht sein‘. VwGH 2009/06/0245 (Rechtssatz): »hat ein subjektivöffentliches Recht auf eine entsprechende Behandlung«. Richtig: ‚ist‘.
15. **Klasse 4**, Kopf `Nachbetreuung`, RL0000126: ‚außer eine frühere Weisung …; die Kosten sind dann grundsätzlich nach Abs 2 zu prüfen‘ liest sich, als beträfe die Prüfung nach Abs 2 die Ausnahme. Richtig: Ausnahme ohne Prüfung, sonst Prüfung nach Abs 2.
16. **Klasse 4**, Fehlerseite § 170: Es fehlt, dass § 181 Abs 34 den § 170 ausdrücklich als „in der Fassung des Bundesgesetzes BGBl. I Nr. 91/2026“ in Kraft setzt, und ein Vorbehalt, dass ein Gericht den Fehler als Redaktionsversehen behandeln könnte. ‚gilt damit weiter‘ als Lesart des Wortlauts kennzeichnen.
17. **Klasse 4**, Paketbericht, Stichtagstabelle: § 181 Abs 19 nennt nur § 166, nicht §§ 165, 168, 169, 177; dort ist 1. 1. 2010 nur der älteste gelesene Stand.

## Werkzeuge

* `stellen --streng`: 122/122 Absätze, 202/202 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise; 0 Rechtssatz-Zitate geprüft.
* `zitate_gate`: keine Meldung zu den neuen Modulen, den Fragen oder der Fehlerseite (Offline-Lauf, Dateien ohne Text werden übersprungen).
* `kernlogik`: 0 harte Verstöße; die 2 Warnungen liegen in anderen Modulen.
* `doppelte-saetze`, `spannung-namen`: keine Ausgabe.
* Mutation: nicht neu gelaufen. Die 27 Überlebenden laut Bericht sind nach dem Code gelesen plausibel: vertauschte symmetrische Glieder (ohne Wirkung); Bereichsgrenzen 130/143 (vorher durch `fehlt` ausgeschlossen); `grenzeOffen` bei 152 (nur nicht bestehende Buchstaben); Karfreitagsschalter bei § 126 ZPO (ohne Wirkung); erster Zweig in `entwoehnungsbehandlung` (ja ∧ nein). Ein JSON-Bericht lag nicht vor, die Glieder wurden nicht einzeln zugeordnet. `stvgMassnahmenOrt`, `stvgUebergangsartikel` ohne brechenden Mutanten: hingenommen.
* Spannungen: nur die zu § 170, ‚Art: verweisfehler‘, gültig.

## Wortvergleich (Code gegen Gesetzestext)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| ortZulaessig | §§ 159, 160 Abs 1 | Satz 1 stimmt; Satz 2: Befund 9 |
| strafvollzugDort | §§ 159, 160 Abs 2 | stimmt |
| bestimmtDurch | § 161 Satz 1, 2 (alt und neu) | stimmt |
| weiteresAnsuchen | § 161 Satz 3, § 10 Abs 1a | stimmt |
| andereAnstalt | § 10 Abs 1 (und/oder) | stimmt |
| vollzugsgericht | § 162 Abs 1, 2 | stimmt |
| besetzung | § 162 Abs 2, 3 | stimmt; Befund 13 |
| beschraenkungImGericht | § 162 Abs 2 Z 3 | stimmt |
| gilt163 | § 163 | Befunde 1, 10 |
| gilt, bereiche, nennt152b | §§ 167, 170, 178 Satz 1 | stimmt, Zahl für Zahl |
| anhoerungNoetig | Satz 2 ebenda | stimmt als Lesart |
| stellungnahmeSicherheitsbehoerde | § 167 Abs 2 | stimmt |
| unwertAufzeigen | §§ 164, 168 Abs 2 | stimmt |
| beschraenkung | § 165 Abs 1 Z 1 Satz 2, 3, Z 2 | stimmt (gilt nur für § 21 Abs 1 und über § 166; die Funktion hat dafür keinen Parameter) |
| beschwerdeZuruecklegen | Satz 4 | stimmt |
| abweichungAnordnen | § 166 Z 1 Satz 2 | stimmt |
| unterbrechungWieParagraph99 | § 166 Z 2 Satz 1, 2, lit a | Befunde 5, 7 |
| unterbrechungZurBehandlung | lit b Satz 1, 2 | Dauer und Anlass stimmen; Befund 4 |
| entscheiderUnterbrechung | lit b Satz 3 | stimmt |
| monateVorEnde, entlassungsvollzugBeginnt | §§ 169 Z 3, 177 | stimmt |
| aufnahmePflicht | § 167a Abs 1 | stimmt |
| vorgangZulaessig | Abs 2 Satz 1 | Code stimmt; Befund 12 |
| ubgGilt | Abs 2 Satz 2 | Befund 2 |
| vollzugsgerichtAnstelle…, beschraenkungZulaessig | Abs 2 Z 1, 2 | stimmt |
| kostenTraegtBund, verguetungVereinbarung | Abs 3 | stimmt |
| hausgeldCent | Abs 4, §§ 48 Abs 3, 54 Abs 3 | stimmt |
| massnahmeVorStrafe, entwoehnungNebenStrafe, anhaltungAnzurechnen | § 178a | stimmt (‚mehr als zwei Jahre‘, Rückfall bei Abs 3 nicht genannt) |
| zustaendig | § 179 | stimmt |
| gebotenerSchritt, benachrichtigen | § 180 Abs 2, 4 | stimmt |
| festnahme, kriminalpolizeiVonSichAus | Abs 3 Satz 1 | stimmt, Mehrdeutigkeit offen geführt |
| haftdauer | Abs 3 Satz 2 | Befund 3 |
| unentgeltlicheWeisung, unterstuetzung | § 179a Abs 1 | stimmt |
| bundUebernimmt | Abs 2 Satz 1 | Befund 6 |
| hoehe | Abs 2 Satz 2 | stimmt |
| erfasst, uebertretung | § 180a Abs 1, 2 | stimmt |
| geldstrafeHoechstCent | Abs 1 | stimmt (726 Euro bis 2009 am alten Text bestätigt) |
| identitaetFeststellen, festnahme, behoerde | Abs 3 bis 5 | stimmt |
| paragraph156cAbs1aAnwendbar | § 181 Abs 25 | stimmt |
| weiterfuehrung | § 181a Abs 1, 2, 4 | stimmt |
| giltAlsZugestellt | Abs 5 | stimmt |
| fristbeginnUndHemmung, bescheidAusserKraft | Abs 6 | Befund 8 |
| beschwerdeNachAbs7, berufungGiltAlsBeschwerde, beschwerdeNachAbs8, hinweisPflicht | Abs 7 bis 9 | stimmt, Grenztage gebunden |
| einvernehmen | § 182 Satz 2 | stimmt; ohne Stichtag, obwohl § 182 2026 neu gefasst wurde |
| urteilUebergang, urteilUebergang1987 | Art 7, 10, 12, 20 | an vorhandene Module angeschlossen, stimmt |

## Zusatzfragen

1. **Übergangsrecht.** standP161, mvag2023 (§ 181 Abs 29, 32), P162 (Abs 18), P167a (Abs 20), P179 (Abs 16), P179a (Abs 17), P180 (Abs 19), P180a (Abs 15, 19, 24) passen; Grenztage in den Sätzen gebunden. P166 passt für § 166 (Abs 19); für die übrigen §§ und P167, P178a ist es der älteste gelesene Stand, die Doc-Texte sagen ‚Frühester gelesener Stand‘. Alte Fassungen von §§ 161, 162, 167, 167a, 178, 179a, 180, 180a gegengelesen. Novelle 2026: in §§ 167, 178, 163 berücksichtigt; § 179a kannte die Forensische Ambulanz schon 2009.
2. **§§ 159 bis 163.** Zuordnung richtig; Vollzugsgericht und Senat siehe Befund 13; Abgleich mit § 16 (Fälle des § 24 Abs 2 StGB) stimmt mit OGH RS0088478.
3. **§§ 164 bis 177.** ‚unerlässlich‘, ‚nie ungünstiger‘, Menschenwürde und Beschwerderechte stimmen; 14 Tage und ein Monat stimmen; Befunde 4, 5, 7.
4. **§§ 167, 170, 178 und Fehlerseite.** Listen stimmen, auch §§ 133a, 133b und 152b. Art 1 Z 79 im Bundesgesetzblatt gelesen: ersetzt werden soll die Wendung mit „146 bis 150“, § 170 hat „144 bis 150“. Die Nichtausführbarkeit ist am Text nachprüfbar, nicht bloß Meinung der Anmerkung; Z 80 (§ 178) ist ausführbar. Die Folgerung ist die Wortlautlesart; Befund 16. Eine zweite Seite dazu gibt es nicht. Für Laien im Kern verständlich.
5. **§ 167a.** Aufnahmepflicht, Vollzugsgericht, Kosten bis Aufschub oder Ende, Hausgeld stimmen; Befunde 2, 12.
6. **§ 178a.** Stimmt; OLG Wien 20Bs34/26k (9. 2. 2026) nennt § 178a neben § 24 StGB.
7. **§§ 179, 180.** Übergang mit Rechtskraft, Schritte und Festnahme stimmen; Fristen in Stunden stehen nicht in § 180, sondern im nicht modellierten 9. Hauptstück der StPO. OLG Graz 8Bs72/26p (1. 6. 2026) nennt § 180 Abs 3 eine an § 496 Abs 1 StPO angelehnte Spezialregelung; die §§ 494 bis 498 StPO wurden nicht Satz für Satz verglichen. Befund 3.
8. **§ 179a.** Voraussetzungen und Höhe stimmen; keine Hälfte-Grenze im Gesetz; kein Widerspruch zu § 46 JGG (dort ohne erschwertes Fortkommen, so auch der Text). Befund 6.
9. **§ 180a.** Personenkreis, Versuch, Subsidiarität, Festnahme, Behörde stimmen. Der Betrag ist 1.000 bzw. 2.000 Euro; 7.260 Euro kommt nicht vor.
10. **Uebergang.** Richtig angeschlossen; im Verhältnis zur heutigen Bedeutung eher ausführlich (historische Fenster 2014), aber nicht falsch. Befund 8.
11. **Fragen.** Therapiekosten: deckt sich mit § 179a; die ‚grundsätzlich‘-Vorbehalte sind da. Nicht gesagt wird, dass nach OLG Linz RL0000126 der Weg nach Abs 1 seit dem Ende der alten Verträge 2012 praktisch eingeschränkt war; heutiger Stand ungeprüft. Zustecken: richtig und respektvoll; ‚gilt das Strafgesetz‘ meint bei Suchtmitteln das SMG. Prüfung der Maßnahme: jährlich und sechs Monate stimmen mit § 25 Abs 3 und 4 StGB; Antrag auf Entlassung und Anhörung trägt §§ 152 Abs 1, 152a Abs 1 (dem Sinne nach); ‚persönlich‘ kann nach § 152a Abs 1 auch per Videoübertragung sein.
12. **Nicht modelliert / Rechtsprechung.** Programm- und Einleitungssätze tragen; keine Funktion gibt nur ihre Eingabe als Ergebnis aus, mit Ausnahme reiner Weitergaben (`vollzugsgerichtAnstelle…`, `identitaetFeststellen`, `berufungGiltAlsBeschwerde`), die eine Rechtsfolge benennen. Nachgesucht: VwGH zu §§ 165, 166 (u. a. 2010/06/0080: der Antrag, eine Einrichtung ohne Bewachung zu besuchen, ist ein Antrag auf Unterbrechung; nicht im Paket), VfGH zu § 180 (0), OLG zu § 180 Abs 3 (Befund 3).
13. **Ergebnistypen.** Befunde 4, 5, 6, 8. `gefaehrlich : Bool` ist eine Wertung, stammt aber aus `StVG.Ausgang`. `massnahmeVorStrafe` gibt `none` sowohl für ‚nicht genannt‘ als auch für ‚vor dem Stand‘.
14. **@key.** Ohne Rechnung an der Stelle: Befund 9. Sonst wird gerechnet (teils nur als Benennung der Rechtsfolge).
15. siehe Tabelle unten.
16. Keine geänderten veröffentlichten Ergebnisse (nur Kopftext `Geltung`, Fragen ergänzt). Widerspruch zu früheren Paketen oder StGB nicht gefunden; innerhalb des Pakets Befunde 10, 12.
17. Siehe Werkzeuge. Fehlende Grenzfälle: § 13a, § 37a, Haft nach Entscheidung, Strafantritt vor 2000, lit b ohne Unterkunft.
18. Siehe Werkzeuge.

## Rechtsprechung: Einordnung

| Nummer | Stelle | passt |
|---|---|---|
| RS0088478 | § 162 | ja |
| RW0000243 (Punkte 2, 4) | §§ 162, 179 | ja |
| RS0133672 | § 166 Z 2 | ja für lit a/b; trägt nicht den Ausschluss von Z 3 (Befund 7) |
| RS0131336, RS0108630 | § 166 | ja (nicht gerechnet) |
| RS0084138 | §§ 164, 167a | ja (nicht gerechnet) |
| RS0110008, RS0111740 | § 167a | ja |
| VwGH 2009/06/0256 | § 167a | ja (Rechtssatz gelesen) |
| VwGH 2005/06/0029, 2009/06/0245 | § 166 Z 1 | zu schwach wiedergegeben (Befund 14) |
| RS0088481, RS0133892, RS0113689, RS0113687, RS0088485 | § 179 | ja |
| RS0142710, RS0088489, RS0131974 | § 180 | ja |
| RS0132825, RS0132826, RG0000168, RS0128233, RS0087064 | § 179a | ja |
| RL0000126 | § 179a Abs 1 | im Kern ja, Befund 15 |
| RG0000094, RI0100012, RG0000202, RG0000209, RG0000092 | § 179a | ja (nicht gerechnet) |
| OLG Wien 19Bs74/26k | § 170 | ja (Text: »persönliche Anhörung … mindestens einmal innerhalb von zwei Jahren«) |
| OLG Wien 20Bs34/26k | § 178a | ja |

Rechtssätze nach dem gespeicherten Wortlaut mit Geschäftszahl geprüft; keiner der älteren davon neu im Volltext der Entscheidung gelesen.

## Satz für Satz

§§ 159, 160: Befund 9. § 161: in Ordnung. § 162: 13. § 163: 1, 10. § 164: in Ordnung. § 165: in Ordnung. § 166: 4, 5, 7. § 167: in Ordnung. § 167a: 2, 12. §§ 168, 169, 171, 177: in Ordnung. §§ 170, 178: in Ordnung (16). § 178a: in Ordnung. § 179: in Ordnung. § 179a: 6, 15. § 180: 3, 11. § 180a: in Ordnung. §§ 181, 181b, 182, Art: in Ordnung, soweit gerechnet. § 181a: 8.

## Eigene Mutanten

Keine (laut Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Nichts gebaut, kein Gate, keine Mutation. Die Behauptung, alle Stichtage der Pakete 1 bis 5 seien gegen § 181 verglichen, ist nicht nachgeprüft. Keine Materialien zur Novelle 2026. LVwG OÖ zu § 180a (LVwG-702232/11/KLi/NF) nur als Treffer gesehen. §§ 494 bis 498 StPO nicht Satz für Satz. Die Nachsuche in der Rechtsprechung war gezielt, nicht vollständig.

Keine RIS-Schreibfehler zu melden.

## Erledigung

Alle 17 Befunde wurden am Normtext geprüft und tragen. Keine veröffentlichten Ergebnisse betroffen (Paket 6 ist nicht auf `main`), daher keine Zeile in `CORRECTIONS.md`.

| Nr | Erledigung |
|---|---|
| 1 | § 13a in `paragraphenNach163`; die Liste gegen die Paragraphenliste des StVG abgeglichen (sonst vollständig). |
| 2 | § 37a UbG aufgenommen; § 36a und § 37a gelten erst ab 1. Juli 2023 (so lange gab es sie nicht). |
| 3 | `haftdauer` hat den Tag der Entscheidung über den Widerruf (`Option`); geprüft wird nur die Zeit bis dahin. 7Bs151/26v im Volltext gelesen. |
| 4 | `unterbrechungZurBehandlung` rechnet besondere Gefährlichkeit (Wertung) und gesicherte Unterkunft und Unterhalt; lit b regelt nur Grund und Höchstdauer anders. |
| 5 | Kein eigener Rechentag mehr, er kommt aus `tag`; `none`, wo die Restzeit zu rechnen ist und der Strafantritt vor 2000 liegt. Sonst kein Tag-Rechnen ohne Prüfung im Paket. |
| 6 | `bundUebernimmt`: außerhalb von Abs 2 `nichtGeregelt`. |
| 7 | Überführung (Z 3) auch ohne Strafe gerechnet (lit a betrifft nur Z 1 und 2). |
| 8 | `bescheidAusserKraft` und `fristbeginnUndHemmung` verlangen Abs 5 und eine durch die Zustellung bestimmte Frist; eine Zustellung nach dem 30. Juni 2014 setzt keine Frist in Gang. |
| 9 | § 8 Abs 4 über `StVG.Anstalten` eingebunden (`trennungGewahrt`, `inAnderenRaeumen`). |
| 10 | Eine Lesart: an der oberen Grenze offen (§§ 15a bis 15d, § 150a, § 38a UbG), mit Begründung im Modulkopf; ‚131 bis 133, 134‘ als begründete Ausnahme. |
| 11 | Grenzfälle auf beiden Seiten der Entscheidung. |
| 12 bis 15 | Texte berichtigt (vorgangZulaessig, besetzung, VwGH ‚ist‘, RL0000126). |
| 16 | Fehlerseite um § 181 Abs 34 und den Vorbehalt Redaktionsversehen ergänzt. |
| 17 | Stichtagstabelle im Paketbericht getrennt. |

**Weitere Funde beim Abgleich der Bereiche:** Die §§ 23, 28, 29 und 88 gibt es seit mindestens 2015 nicht; `fehlt` nennt sie jetzt. VwGH 2010/06/0080 gelesen und im Kopf von `StVG.MassnahmenVollzug` eingeordnet (nicht gerechnet).

**Umkehrschluss-Suche in allen Funktionen des Pakets:** geändert `bundUebernimmt`, `beschwerdeNachAbs7`, `beschwerdeNachAbs8` (außerhalb der Voraussetzungen und vor dem 1. Jänner 2014 `nichtGeregelt`, nach dem Fenster `ausgeschlossen`), `UnerlaubterVerkehr.festnahme` (nicht auf frischer Tat: `nichtGeregelt`), `bescheidAusserKraft`. Geprüft und belassen: die Ausschlüsse aus ‚nur‘, ‚dürfen nicht‘, ‚bis zu‘ und ‚mit Ausnahme‘ (§§ 161, 165, 166, 167a, 180a Abs 1 als abschließender Tatbestand einer Strafnorm), die Festnahme nach § 180 Abs 3 (Freiheitsentzug nur mit Grundlage) und `vollzugsgericht`, `zustaendig` (Lesart mit RW0000243).

**§ 182:** Die frühere Fassung (`NOR40203115`) nennt dieselben Paragraphen; die gerechnete Aussage ändert sich nicht, kein Stichtag.

**Offen:** Die Listen der §§ 167, 170, 178 beantworten für Zeiten vor dem 1. November 2026 auch Paragraphen mit Buchstaben, die erst 2026 dazukamen (etwa §§ 20a, 71a, 133b), wie jeden anderen im Bereich. Das Modell prüft nicht, ob es einen Buchstaben-Paragraphen am Stichtag gab.

**Mutation** (`tools/mutiere.py`, `-j 1`, nur die geänderten und neuen Definitionen):

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| MassnahmenZustaendigkeit | 18 | 17 | 1 |
| MassnahmenVerweisung | 24 | 24 | 0 |
| MassnahmenVollzug | 28 | 25 | 3 |
| PsychiatrieAufnahme | 9 | 9 | 0 |
| NachEntlassung | 13 | 12 | 1 |
| Nachbetreuung | 9 | 8 | 1 |
| UnerlaubterVerkehr | 6 | 6 | 0 |
| Uebergang | 64 | 64 | 0 |

Die 6 Überlebenden sind gleichwertig: fünfmal vertauschte Glieder von ‚und‘ bzw. ‚oder‘, einmal `lt` gegen `le` beim früheren der beiden Tage in `haftdauer` (bei Gleichheit derselbe Tag).

## Gate

Volles Gate am 24. Dezember 2026 auf `3e5536118`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
