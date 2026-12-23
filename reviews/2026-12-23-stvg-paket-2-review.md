# Review StVG Paket 2 (§§ 25 bis 63), Diff f964df2e..71204c8e

Stand 23. Dezember 2026. Nur gelesen, von Hand nachgerechnet und Python-Werkzeuge ausgeführt; kein Lean-Build, keine Mutation, kein Gate, keine Änderung am Worktree.

## Befunde

### Klasse 1 (falsches Recht)

1. **Filme: Rechtsprechung ins Gegenteil verkehrt** (§ 60, Modulkopf, `AustrianLawLean/StVG/Freizeit.lean:56`). Dort steht ‚Die Grundsätze des § 60 sind sinngemäß auf Filme anzuwenden; kein Recht auf einen bestimmten Film‘. VwGH 27. 6. 2006, 2005/06/0345 sagt das Gegenteil: ein Recht auf einen bestimmten DVD-Film »generell zu verneinen, ist unzutreffend«; wer ein Abspielgerät benutzen darf, dem kann ein Anspruch auf bestimmte Filme »vorweg nicht generell verneint werden«. Richtig: kein genereller Ausschluss; Prüfung im Einzelfall nach den Grundsätzen des § 60 und den Zwecken des § 20 (auch VwGH 18. 5. 2010, 2010/06/0065: erziehungswidrige Filme nicht auszufolgen).
2. **§ 60 Abs 1 Satz 1, `p60/abs1/satz1`, `Freizeit.lean:147` `eigenesLesen`:** Erlaubt ist, Bücher zu beschaffen und „eine Zeitung oder Zeitschrift“ zu halten. Die Zahl fehlt: die Funktion gibt auch für die zweite und dritte Zeitung `besteht`. Richtig: Eingabe ‚hält schon eine Zeitung oder Zeitschrift‘ und Test dazu.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

3. **Stichtage fehlen** (alle acht Module). Viele Funktionen haben kein `tag` und antworten für jeden Tag, auch vor dem ältesten gelesenen Stand: etwa `eigenesLesen`, `einsichtZulaessig`, `aufzeichnungenAbzunehmen`, `bildnerischBetaetigen` (§§ 58, 62, 63: 1994), `haarschneidenNurImBeisein`, `badeAngebotGenuegt`, `beleuchtungspflicht`, `nichtraucherTrennen`, `sportZuGestatten` (§ 43: 18. 6. 2009), `hinterlegungNachVerwahrnisgesetz` (verweist auf das Gesetz von 2010, das Modul nennt selbst 2013), `empfaengerAuffordern`, `zuwendungPrivaterAnnehmbar`, `geldbelohnungMoeglich`, `betriebEinzurichten`, `arbeitImSchlafraum`, `inHausordnung`, `geschenkAnnehmen`. Die Übergangstabelle im Paketbericht (‚gelesene Stände je Modul‘) stimmt dafür nicht; ebenso wenig die erste Zeile (§ 26 Abs 3 und § 42 Abs 3 über `Geltung`: `eigenmaechtigesVerlassenVerboten` und `badeAngebotGenuegt` haben keine Weiche, was inhaltlich unschädlich ist). Richtig: Weiche je Funktion oder die Aussage im Modulkopf und Bericht einschränken.
4. **§ 31 Abs 2 mit §§ 34 Abs 2, 42 Abs 3 Satz 4, `BesitzUndBezug.lean:118` und `:131` `darfAusgeben`, Spannung `:49`:** Für die Rücklage kommt bei Körperpflegemitteln und Erstbezug `offen`. § 42 Abs 3 Satz 4 bezeichnet die Gelder selbst als „(Eigengeld)“, § 34 Abs 2 Satz 1 nennt nur das „Eigengeld“: aus diesen Sätzen folgt für die Rücklage nichts. Auch der Satz, die eingeordneten Rechtssätze beantworteten die Rücklagenfrage nicht, ist falsch: VfGH 15. 10. 1976, B104/76 (im Paket selbst bei `Verwahrnisse` zitiert) hält die Ansicht für denkmöglich, die Rücklage falle wegen ihrer Zweckbindung nicht darunter. § 54a Abs 3 (Anschaffungen für das Fortkommen aus Hausgeld und Rücklage, Entscheidung des Anstaltsleiters) ist ein eigener Weg und wird nicht erwähnt. Richtig: `ausgeschlossen` aus diesen Sätzen (mit Hinweis auf § 54a Abs 3) oder `offen` mit dieser Begründung; Spannung berichtigen.
5. **§ 38 Abs 2, `p38/abs2`, `VerpflegungKleidungHaftraum.lean:101`:** Unter dem Schlüssel wird nur die Verpflegung von dritter Seite gerechnet. Es fehlen die reichlichere Kost für Arbeitende und die vom Anstaltsarzt verordneten Abweichungen (beide mit klarer Voraussetzung) und bei der dritten Seite „insoweit“ und „unter Bedachtnahme auf Art und Maß der Anstaltskost“. Weder modelliert noch als `@nicht-modelliert` begründet.
6. **§ 47 Abs 2, `p47/abs2`, `Arbeitspflicht.lean:154` `hausarbeit`:** Der Wortlaut sagt „sind … heranzuziehen“ und enthält kein ‚nur‘. Die Funktion gibt bei erfüllten Merkmalen bloß `nichtAusgeschlossen` und sonst `ausgeschlossen` (Umkehrschluss). Richtig: bei erfüllten Merkmalen `besteht`, sonst höchstens `nichtGeregelt`, oder die Lesart als Auswahlregel offenlegen.
7. **§ 53 Abs 2 Satz 1, `p53/abs2/satz1`, `ArbeitsverguetungAnspruch.lean:129`:** Der Kommentar nennt die Anrechnung auf die Grenze offen, die Funktion gibt aber für jede Zuwendung bis zum Höchstmaß `.ja`, auch wenn die Jahresgrenze längst überschritten ist. „im Ausmaß des Abs. 1“ umfasst auch die Jahresgrenze. Richtig: Jahressumme als Eingabe und darüber `.offen`.
8. **§ 48 Abs 2 Satz 3, `Arbeitspflicht.lean:181` `lehrgangVerguetungCent`:** `none` bedeutet sowohl ‚Stichtag nicht gelesen‘ als auch ‚Lehrgang nicht von der Anstalt, keine Vergütung nach diesem Satz‘. Richtig: zwei unterscheidbare Ergebnisse.

### Klasse 3 (schwacher Satz oder Test)

9. **§ 53 Abs 1 Satz 3, `ArbeitsverguetungAnspruch.lean:114` `jahresgrenze`:** Tage und Monate sind unabhängige Eingaben ohne Zusammenhang; `stvgJahresgrenzeRundung` prüft sogar 87 Tage bei 0 Monaten. Die Zählweise der Monate (volle oder angefangene) ist nicht festgelegt, davon hängt die untere Grenze ab.

### Klasse 4 (Prosa)

10. `Verwahrnisse.lean:40`: ‚Eigengeld durfte für Postgebühren (§ 92) herangezogen werden‘. VfGH B104/76 sagt nur, die Rechtsauffassung sei »denkmöglich«.
11. `Fragen/Strafvollzug.lean:133` `frage_arbeitspflicht`: Es fehlt der praktisch wichtigste Hinweis: die zugewiesene Arbeit nicht verweigern, auch nicht bei eigenen Gesundheitsbedenken, sondern Ansuchen oder Beschwerde; sonst Ordnungswidrigkeit (VwGH 29. 11. 1994, 94/20/0291; VwGH 5. 11. 1986, 86/01/0091). Das Modulwissen steht im Paket, die Antwort sagt nur ‚sage ich das … beschweren‘.
12. `Fragen/Strafvollzug.lean:155` `frage_eigengeld_pfaendung`: (a) ‚Nein‘ auf ‚Kann ein Gläubiger alles pfänden?‘ passt nicht zum eigenen Nachsatz; besser ‚In der Regel nicht‘. (b) Statt eines angenommenen Richtsatzes von 1 300 Euro den für 2026 im Projekt vorhandenen von 1 308,39 Euro nehmen (geschützt 1 308 Euro, pfändbar 692 Euro). (c) Das Zurückbehaltungsrecht nach § 32a Abs 3 steht „dem Bund“ zu, nicht dem Anstaltsleiter (dieser entscheidet über den Verzicht). (d) Der Antwort fehlt das Datum.
13. `VerpflegungKleidungHaftraum.lean:8`: ‚§ 42 Abs 2 … seit 1. Jänner 1996 (§ 181 Abs 4)‘. Nach § 181 Abs 4 gilt § 42 Abs 2 ab 1. Jänner 1994, nur Abs 3 ab 1. Jänner 1996.
14. Zwei Rundungsregeln für dieselbe Größe: `hoechstmass` gibt beim Vollzugskostenbeitrag eine Spanne (ab- und aufgerundet), das veröffentlichte `StVG.Arbeitsverguetung` rundet ab. Ebenso § 48 Abs 3 (`none` bei Rest) gegen § 54 Abs 3 (abgerundet); der Kommentar ‚wie StVG.Arbeitsverguetung‘ (`Arbeitspflicht.lean:74`) führt irre. Angleichen oder benennen.
15. § 61, `Freizeit.lean:173`: ‚im Haftraum‘ wird auch für Satz 2 (Gegenstände zum persönlichen Gebrauch) verlangt; der Wortlaut nennt den Haftraum nur in Satz 1 („Ebenso“). Die Lesart ist nicht offengelegt.

Ohne eigene Nummer, zur Kenntnis: § 32a Abs 2 über 3 000 Euro als `offen` ist offengelegt und vertretbar, aber sehr vorsichtig; die Wendung „auf die Geltendmachung … bis zu einem Betrag von 3 000 Euro ganz oder teilweise zu verzichten“ spricht eher für eine Obergrenze des Verzichts. § 30 Abs 3: VwGH 2191/75 spricht vom Geschenk eines Mitgefangenen; das Modell verlangt die vorherige Erlaubnis für jedes Geschenk (als Lesart benennen). `verfuegbar` verallgemeinert VwGH 89/01/0048 auf jede Verfügung über Eigengeld (offengelegt).

## Zusatzfragen

1. **Übergangsrecht:** § 181 in der Fassung NOR40281246 gelesen, dazu §§ 181a, 181b, 182 und frühere Fassungen von §§ 25, 26, 30, 39, 41, 42, 37.

| Zeile im Bericht | Ergebnis |
|---|---|
| Novelle 1. 11. 2026 (§§ 25 Abs 1, 26 Abs 3, 30 Abs 1, 42 Abs 3) | Stichtag und Fundstelle stimmen (zweiter Abs 34). Gerechnet in `hausordnungGenehmigung`, `geschaeftVerboten`, `darfAusgeben` (Körperpflege); Grenztage 31. 10./1. 11. getestet. § 25 Abs 1 Satz 1 und § 26 Abs 3 sachlich unverändert. |
| 1. 1. 1994 (§ 181 Abs 4) | stimmt; Modulkopf zu § 42 Abs 2 widerspricht (Befund 13); nicht überall gerechnet (Befund 3) |
| 1. 1. 1996 (§ 42 Abs 3) | stimmt laut § 181 Abs 4; in `badeAngebotGenuegt` nicht gerechnet |
| 1. 6. 2000 (§ 48 Abs 3, Abs 8) | stimmt, Grenztage getestet |
| 1. 10. 2002 (§ 38 Abs 2, Abs 11) | stimmt |
| 1. 1. 2002 / 2005 (§ 32a Abs 2, Abs 10 und 13) | stimmt, gerechnet ab 2005 |
| 18. 6. 2009 (Abs 18) | stimmt; § 37 Abs 1 steht nicht in Abs 18, der Wortlaut ist älter (NOR12028196 gleichlautend), ab 2009 zu rechnen ist nur vorsichtig |
| 1. 1. 2010 / 2017 (§ 42 Abs 4, Abs 19) | stimmt; Fassung bis 2009 kennt Satz 2 und 3 nicht; 2010 bis 2016 `offen` für Satz 2 vertretbar. Dass § 41 Abs 1 ebenfalls zum 1. 1. 2010 geändert wurde (Abs 19: Wegfall des Verweises auf § 91 Abs 2), fehlt in der Tabelle |
| 1. 1. 2013 (§ 41 Abs 4, Abs 25) | stimmt; `hinterlegung…` rechnet es nicht (Befund 3) |
| 1. 7. 2026 (Beträge § 52) | stimmt mit `StVG.Arbeitsverguetung` überein |

Nicht alle Funktionen mit neuem Recht brauchen die Weiche; alle geänderten Ergebnisse gehen über `novelle2026`. Vor dem ältesten Stand antworten viele Funktionen trotzdem (Befund 3). §§ 180a (Verwaltungsübertretung), 181a (Vollzugsgericht 2014), 181b (Richtlinienumsetzung) und 182 (Vollziehung) enthalten für §§ 25 bis 63 keine Übergangsregel.

2. **§§ 26, 27, 30, 35, 36:** Ablehnungsgründe richtig verknüpft, ‚offensichtlich‘ nur bei der Menschenwürde; `nichtAusgeschlossen` bei erfülltem Grund ist folgerichtig. § 27: Zweck bei Selbstschädigung, Tätowieren ohne Zweck: richtig. § 30: Geschäftsverbot alt/neu und juristische Person richtig; Geschenk richtig bis auf den Hinweis oben. § 35 und § 36 richtig; ‚in großem Ausmaß‘ nur bei den Gegenständen: richtig. Eine Regel ‚Arbeiten für andere‘ steht in diesen Paragraphen nicht; Ansuchen und Beschwerde (§§ 119, 120) sind spätere Pakete.
3. **§§ 31, 33, 34:** Gewahrsam, Überlassung, Abnahme, wöchentlicher Bezug, Ausnahmen § 112/114, Erstbezug, Vorschuss (2 × 1 168 = 2 336 Cent, ‚soweit‘, auf Ansuchen) richtig. Geldarten: Befund 4; Hausgeld `besteht` ohne die Beschränkungen des § 54 Abs 2 (Ordnungsstrafen), was `bezugsrecht` für den Bezug abfängt.
4. **§§ 32a, 37:** Ursachen, 3 000 Euro, Zurückbehaltung mit den Beschränkungen (vgl OGH 6. 9. 1989, 14Os103/89 zu § 5 GEG), Einbehalt, Verfall mit beiden Voraussetzungen der Ausnahme richtig. Dritteigentum als Wertung; Verwertung beim Verfall regelt § 37 nicht.
5. **§ 41:** Zurückweisung, Empfänger (‚mehr als drei Monate‘), Verwertung, Umwechslung, Verfügung, Ausfolgung, Personaldokumente richtig. § 41 nennt keine Fristen in Tagen; Fristende an freien Tagen stellt sich nicht. Das Verwahrnisgesetz wird nur verwiesen.
6. **§§ 38 bis 40, 42, 43:** keine Mindestmaße im Text; WC-Abtrennung richtig (Satz 3 ab 2017). Rauchen nur als Trennungsgebot; Kleidung richtig; Beleuchtung richtig; religiöse Verpflegung siehe Befund 5. Aufenthalt im Freien richtig.
7. **§§ 44 bis 50:** Arbeitspflicht, Gefahrgrenze, Zuweisung, Außenarbeit, Ausbildung, Arbeitszeit, Ruhezeiten richtig; § 47 Abs 2 Befund 6. § 46 Abs 2 ‚Landesarbeitsamt‘: im AMSG (§§ 73, 76, 78 gelesen) keine Überleitung gefunden; ein AMS-Begleitgesetz war über die Titelsuche nicht auffindbar. Offen lassen ist richtig.
8. **§§ 51, 53, 55:** Sätze und 75 vH stimmen mit `StVG.Arbeitsverguetung`; Hausgeld/Rücklage und Versicherungsanteil werden dort gerechnet. ‚Monatsvergütung‘ mit Stunden als Eingabe ist vertretbar. Rundung: Befund 14. Private Zuwendungen: Befund 7.
9. **§§ 56 bis 63:** Pflicht, Recht und Ermessen sind richtig unterschieden (Aufträge nicht modelliert, § 62 Satz 2 ‚kann‘ als nur-Bedingung). Lücken: Befunde 2 und 3. Die Stunde im Freien steht in § 43.
10. **Pfändung:** § 41 Abs 3 Satz 2 nennt nur § 291a Abs 1 EO mit § 291; Abs 1 ist der allgemeine Grundbetrag ohne Sechstel und ohne Unterhaltsbeträge (Abs 2). Die Lesart folgt dem Wortlaut; auf volle Euro abgerundet (Abs 5). Vorrang nur für vorsätzliche Schäden am Anstaltsgut; Unterhaltsgläubiger haben nach dem Wortlaut keine Ausnahme. Modell richtig.
11. **Fragen:** Arbeitspflicht und Aufenthalt im Freien am Gesetz richtig (Befund 11); Eigengeld Befund 12. ‚Länger ist der Aufenthalt, wenn …‘ gibt Satz 2 (‚ist auszudehnen‘) sinngemäß wieder.
12. **Nicht modelliert:** Begründungen tragen überwiegend. § 46 Abs 2 Satz 2 (Stellungnahme vor Errichtung) hätte eine klare Voraussetzung, ist aber folgenarm. Nur ihre Eingabe geben im Kern zurück: `artDerBeschaeftigungAendern`, `lehrgangAusserhalbGestatten`, `aussenarbeitHeranziehen`, `fernlehrgangTeilnahme` (Verneinung), `verzichtHoechstCent`; als nur-Bedingungen vertretbar. Ungelesene neuere VwGH-Treffer zu §§ 31, 41, 44, 47, 48 (u. a. 2010/06/0095, 2001/07/0133, 99/20/0153) ändern kein Ergebnis. Keine spätere Gegenentscheidung zu den tragenden Sätzen gefunden (keine Volltextsuche).
13. Ergebnistypen: Befunde 3, 6, 7, 8. Tote Parameter nicht gefunden. Tage vor 2000: Befund 3.
14. **@key:** Befund 5 (`p38/abs2` nur zum Teil gerechnet). Die übrigen Schlüssel haben eine rechnende Funktion (`p57/abs2/satz1` nur über die Verneinung des Missbrauchs).
15. **Rechtsprechung** siehe Tabelle unten.
16. **Widersprüche:** zu Paket 1, `Strafzeit`, `Verguenstigungen`, Ausgang, Hausarrest keine gefunden; zu `Arbeitsverguetung` Befund 14. Der Diff ändert an Veröffentlichtem nur `Fragen/Strafvollzug` (drei neue Fragen): kein geändertes Ergebnis.

## Rechtsprechung (Einordnung gegen den Rechtssatz-Text)

| Gericht, Zahl | passt? |
|---|---|
| VwGH 98/20/0208, 99/20/0261, 92/01/0047, 2006/06/0298 | passt |
| VwGH 94/20/0291, 86/01/0091 | passt |
| VwGH 2009/06/0048, 2007/06/0290 | passt |
| VwGH 1963/75 (§ 27) | passt, Zitat stimmt |
| VfGH B297/73 | passt |
| OGH 16Os38/90 (RS0087529, RS0088373) | passt |
| VwGH 2191/75 | passt, betrifft Mitgefangene |
| VwGH Ra 2022/16/0065 | passt |
| VwGH 1963/75 (§ 31), VfGH B450/70 | passt |
| VwGH 2010/06/0065 (elektronische Dateien), 2010/06/0047 | passt |
| OGH 13Os166/73 (RS0088323) | passt |
| OGH 9Os183/79 (RS0088376), VwGH 2010/06/0005 | passt |
| OGH 12Os89/74, 14Os186/10z (RS0088377), 14Os103/89 (RS0059342) | passt |
| VwGH 89/01/0048, 97/20/0720, 1661/72 | passt |
| VfGH B104/76 | **nein** (Befunde 4, 10) |
| VwGH 97/20/0633 (§§ 38, 40), 97/20/0811; VfGH B344/10 | passt |
| VwGH 2006/06/0179, 2006/06/0175, 97/20/0151, 90/18/0171 | passt |
| OGH 1Ob27/95 (RS0104343), 1Ob17/86 ua (RS0049813) | passt |
| OGH 1Ob561/89 (RS0033652), 1Ob330/99g (RS0112952) | passt |
| VwGH 2007/18/0409, 99/20/0247 (§ 53); VfGH G261/2017 | passt |
| VfGH B569/80; VwGH 1579/70, 85/01/0031, 1849/79 | passt |
| OGH 9Os145/78 (RS0088380) | passt |
| VwGH 2005/06/0345 (mit 2010/06/0065 zu Filmen) | **nein, Gegenteil** (Befund 1) |
| VwGH 84/12/0029, 1505/71, 99/20/0389, 99/20/0247 (§ 60), 1580/70; VfGH B2272/98 | passt |

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `inHausordnung` | § 25 Abs 1 S 1 | stimmt (Lesarten offen); ohne Stichtag |
| `hausordnungGenehmigung` | § 25 Abs 1 S 2 | stimmt |
| `ablehnungDerAnordnung` | § 26 Abs 1 S 2 | stimmt |
| `gefaehrdendesZuUnterlassen` | § 26 Abs 2 S 1 | stimmt |
| `eigenmaechtigesVerlassenVerboten` | § 26 Abs 3 S 1 | stimmt |
| `selbstschaedigungOderTaetowierenVerboten` | § 27 | stimmt |
| `geschaeftVerboten` | § 30 Abs 1 | stimmt |
| `geschenkAnnehmen`, `entscheidetUeberGeschenk` | § 30 Abs 3 | stimmt, Lesart ‚jedes Geschenk vorher‘ |
| `anstaltsgutPflicht` | § 35 | stimmt |
| `eigeneMeldepflicht`, `gefahrenMeldepflicht` | § 36 | stimmt |
| `darfAusgeben` | § 31 Abs 2 u. a. | Abweichung (Befund 4) |
| `gewahrsamErlaubt`, `eigeneSacheUeberlassen`, `gegenstandAbzunehmen` | § 33 | stimmt |
| `bezugsrecht`, `zulassungsfaehig`, `erstbezugZuErmoeglichen`, `vorschuss…` | § 34 | stimmt |
| `aufwandsersatzPflicht`, `einbehaltVomHausgeld`, `zurueckbehaltungsrecht` | § 32a Abs 1, 3, 4 | stimmt |
| `verzichtPflicht`, `verzichtHoechstCent` | § 32a Abs 2 | stimmt, über 3 000 Euro vorsichtig |
| `verfallBeimGefangenen`, `verfallSonstImAnstaltsbereich` | § 37 Abs 1 | stimmt |
| `zurueckzuweisen`, `empfaengerAuffordern`, `verwertung`, `auslaendischesGeldUmzuwechseln` | § 41 Abs 1, 2 | stimmt |
| `verfuegbar`, `geschuetztes…`, `pfaendbarEigengeldCent`, `beiEntlassungAuszufolgen` | § 41 Abs 3 | stimmt (Lesarten offengelegt) |
| `hinterlegung…`, `personaldokumentNichtAuszufolgen` | § 41 Abs 4 | stimmt |
| `speisegebotVonDritterSeite` | § 38 Abs 2 | Abweichung (Befund 5) |
| `eigeneKleidungRecht` | § 39 Abs 1 | stimmt |
| `nichtraucherTrennen`, `ausschmueckenRecht`, `beleuchtungspflicht`, `lampeWaehrendNachtruhe`, `laengereBeleuchtung…` | § 40 | stimmt |
| `haarschneiden…`, `zwangsweiseKoerperpflege`, `badeAngebotGenuegt`, `wcAnforderung` | § 42 | stimmt |
| `stundeImFreienRecht`, `aufenthalt…`, `sportZuGestatten` | § 43 | stimmt |
| `arbeitspflichtig`, `zugewieseneArbeitZuVerrichten`, `anstaltsarbeit…`, `artNachP45Abs2Satz2` | §§ 44, 45 | stimmt |
| `betriebEinzurichten`, `artDerBeschaeftigungAendern`, `vertraulicheArbeit…`, `aussenarbeitHeranziehen` | §§ 46, 47 | stimmt |
| `hausarbeit` | § 47 Abs 2 | Abweichung (Befund 6) |
| `berufsausbildungPflicht`, `lehrgangAusserhalbGestatten`, `arbeitstherapieHausgeldCent` | § 48 | stimmt |
| `lehrgangVerguetungCent` | § 48 Abs 2 S 3 | Ergebnistyp (Befund 8) |
| `arbeitImSchlafraum`, `hoechstarbeitszeitEingehalten`, `arbeitAnRuhezeit` | §§ 49, 50 | stimmt |
| `verguetungAnspruch`, `kuerzungOderEntzug`, `hoechstmass`, `ausserordentlicheZulaessig`, `geldbelohnung…` | §§ 51, 53, 55 | stimmt |
| `jahresgrenze` | § 53 Abs 1 S 2, 3 | stimmt als Spanne (Befund 9) |
| `zuwendungPrivaterAnnehmbar` | § 53 Abs 2 | Abweichung (Befund 7) |
| `therapeutischeBetreuung`, `bildungsangebotPflicht`, `fernlehrgangTeilnahme`, `nachVerhaeltnissenMoeglich` | §§ 56 bis 58 | stimmt |
| `eigenesLesen` | §§ 58 Abs 2, 60 | Abweichung (Befund 2) |
| `zurueckhalten…`, `zeitungAbzunehmen` | § 60 Abs 2 | stimmt |
| `arbeitInDerFreizeit` | § 61 | Lesart (Befund 15) |
| `aufzeichnungenFuehren`, `einsichtZulaessig`, `aufzeichnungenAbzunehmen`, `beiEntlassungAuszuhaendigen`, `bildnerischBetaetigen` | §§ 62, 63 | stimmt; ohne Stichtag |

## Werkzeuge

* `stellen --streng`: 83/83 Absätze, 147/147 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise --nur-fehler` und ohne Schalter: 0 Fehler, 0 Hinweise; 8 Rechtssatz-Zitate dort nicht prüfbar, von Hand mitgeprüft (Tabelle).
* `zitate_gate`: Ende mit 0; 1530 Fehlzitate bei Bestand 1581, keine Datei des Pakets in der Ausgabe.
* `kernlogik`: 0 harte Verstöße, 2 Warnungen (andere Gesetze).
* `doppelte-saetze`, `spannung-namen`: ohne Ausgabe.
* Grenztests: es fehlt einer zur Zahl der Zeitungen (Befund 2). Spannungen stehen als ‚Wortlautfragen‘ ohne eigene ‚###‘-Einträge; eine ‚Art‘ ist dafür nicht nötig.
* `mutiere`: nicht ausgeführt (Vorgabe); die Zahlen im Paketbericht (574 / 532 / 42) sind nicht nachgeprüft.

## Satz für Satz

§§ 25, 26, 27, 35, 36, 33, 37, 39, 40, 41, 43, 44, 45, 46, 49, 50, 51, 55, 56, 57, 59, 63: in Ordnung (Stichtage: Befund 3). § 30: in Ordnung mit Lesart. § 31 und § 34 Abs 2: Befund 4. § 32a: in Ordnung. § 38: Befund 5. § 42: Befund 13. § 47: Befund 6. § 48: Befunde 8, 14. § 53: Befunde 7, 9, 14. § 58, § 62: Befund 3. § 60: Befunde 1, 2. § 61: Befund 15.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## RIS-Schreibfehler

§ 62 Satz 1: „Aufzeichungen“ (bereits im Paket genannt).

## Nicht geprüft

* Kein Lean-Build: ob die `decide`-Sätze durchgehen, ist nicht geprüft.
* Rechtsprechung nur an Rechtssätzen, keine Volltexte und keine Volltextsuche. Zur Kontrolle der zitierten Sätze waren deutlich mehr als 20 Abrufe nötig (Trefferlisten je Paragraph mit Text).
* § 291a EO sowie §§ 92 und 132 StVG nur über die Modultexte oder gar nicht gelesen; Materialien zur Novelle 2026 und Art X BGBl. I Nr. 134/2002 nicht gelesen.

## Zahl je Klasse und Urteil

Klasse 1: 2. Klasse 2: 6. Klasse 3: 1. Klasse 4: 6.

1. Kl. 1: Rechtsprechung zu Filmen (2005/06/0345) verkehrt.
2. Kl. 1: zweite Zeitung erlaubt (§ 60 Abs 1).
3. Kl. 2: Stichtage fehlen in vielen Funktionen.
4. Kl. 2: Rücklage `offen`, VfGH B104/76 übersehen.
5. Kl. 2: § 38 Abs 2 nur zum Teil.
6. Kl. 2: Hausarbeit mit Umkehrschluss.
7. Kl. 2: private Zuwendung `.ja` ohne Jahresgrenze.
8. Kl. 2: `none` doppeldeutig beim Lehrgang.
9. Kl. 3: Jahresgrenze mit widersprüchlichen Eingaben.
10. Kl. 4: B104/76 überzeichnet.
11. Kl. 4: Frage Arbeitspflicht ohne Warnung.
12. Kl. 4: Frage Eigengeld.
13. Kl. 4: Beginn § 42 Abs 2.
14. Kl. 4: zwei Rundungen.
15. Kl. 4: Haftraum bei § 61 Satz 2.

**Urteil: nach kleinem Fix** (Befunde 1 und 2 vor der Veröffentlichung; 3 ist mehr Fleißarbeit oder eine ehrliche Einschränkung in Kopf und Bericht).

## Erledigung

Alle 15 Befunde tragen und sind behoben. Geprüft wurden die betroffenen Module und ihre Aufrufer (`lake build --wfail`) und die statischen Prüfungen; kein Gate, kein Vollbau.

| Nr. | Erledigung |
|---|---|
| 1 | VwGH 2005/06/0345 und 2010/06/0065 im Volltext gelesen; Modulkopf berichtigt: kein genereller Ausschluss, Prüfung im Einzelfall. Keine Funktion verneint ein Recht auf einen bestimmten Film. |
| 2 | `eigenesLesen` fragt, ob schon eine Zeitung oder Zeitschrift gehalten wird (`haeltBereitsEine`); Bücher bleiben davon unberührt. Mit Satz. |
| 3 | Funktionen mit datierbarem Wortlaut haben `tag` und geben vor dem ältesten gelesenen Stand keine Antwort, mit Sätzen an den Grenztagen; die übrigen sind in der Tabelle des Paketberichts als solche genannt. |
| 4 | Rücklage nach diesen Sätzen `ausgeschlossen`, mit Hinweis auf § 54a Abs 3 und VfGH B104/76; die falsche Aussage zur Rechtsprechung ist ersetzt. |
| 5 | `reichlichereKostRuecksicht` und `aerztlicheKostRuecksicht` ergänzt; die Verpflegung von dritter Seite verlangt ‚insoweit‘ und Art und Maß der Anstaltskost als Wertungen. |
| 6 | `hausarbeit`: bei erfüllten Merkmalen `besteht`, sonst `nichtGeregelt`. § 47 Abs 1 und § 44 auf denselben Umkehrschluss geprüft: nichts zu ändern. |
| 7 | Jahressumme als Eingabe; über der Jahresgrenze `offen`. |
| 8 | `Lehrgangsverguetung` unterscheidet ‚nicht nach diesem Satz‘ vom Betrag; `none` heißt nur noch ungelesener Stichtag. |
| 9 | `jahresgrenze` rechnet aus Beginn und Ende; Tage, volle und angefangene Monate als Lesarten, widersprüchliche Eingaben sind nicht mehr möglich, ungültige Zeiträume ohne Antwort. |
| 10 | B104/76 als ‚denkmöglich‘ wiedergegeben, nicht als Entscheidung in der Sache. |
| 11 | Antwort zur Arbeitspflicht: nicht verweigern, sondern Ansuchen oder Beschwerde; Ordnungswidrigkeit; mit Stand. |
| 12 | ‚In der Regel nicht‘, Richtsatz 2026 aus dem Projekt (1 308 Euro geschützt, 692 Euro pfändbar), Zurückbehaltung durch den Bund, Verzicht durch den Anstaltsleiter, mit Datum. |
| 13 | § 42 Abs 2 ab 1. Jänner 1994, Abs 3 ab 1. Jänner 1996. |
| 14 | Kostenbeitrag und Arbeitstherapie runden ab wie `StVG.Arbeitsverguetung`; kein veröffentlichtes Ergebnis geändert. |
| 15 | Haftraum bei § 61 Satz 2 als Lesart mit Gegenlesart benannt. |

Ohne eigene Nummer: § 30 Abs 3 ist als Lesart benannt. § 32a Abs 2 über 3 000 Euro bleibt `offen`: ‚bis zu einem Betrag‘ kann den Verzicht oder die erfassten Ansprüche begrenzen; die Spannung nennt jetzt beide Lesarten.

### Mutation

Geänderte und neue Definitionen, `-j 1`: 413 gültige Mutanten, 378 getötet, 35 überlebt. Zehn davon betrafen `jahresgrenze`; zwei Fälle in `stvgJahresgrenzeRundung` töten sie. Die übrigen 25 sind gleichwertig:
19 vertauschen die Argumente von `Wertung.und` oder `Wertung.oder`, drei setzen statt eines Stichtags einen anderen mit demselben Tag, einer ändert die vorher abgefangene Ausnahmemarke für `andererGesetzlicherFall`,
einer einen Rundungszuschlag, den gerade Zahlen nie erreichen, und einer den Monat 1 auf 0 in `jahresTage`, was denselben Tag ergibt.

### Offen

* § 32a Abs 2 über 3 000 Euro.
* Der Weg über § 54a Abs 3 ist nicht gerechnet.
* Vor den gelesenen Ständen gibt es keine Antwort, auch wo der Wortlaut älter sein mag.


## Gate

Volles Gate am 23. Dezember 2026 auf `58111c6b`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
