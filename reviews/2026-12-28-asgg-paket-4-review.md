# Review ASGG Paket 4 (§§ 91 bis 104, Anlage 1, Übergangsartikel, § 40, §§ 4 und 50)

Zweiter Leser, nur gelesen, Umfang `git diff main...asgg-4`. Inoffiziell, keine Rechtsauskunft.
Kurzformen: `A/` = `AustrianLawLean/ASGG/`, `D` = `AustrianLawLean/DHG/Arbeitsgericht.lean`.

**K1: 5 · K2: 6 · K3: 6 · K4: 8**

## K1: falsches Rechtsergebnis

**K1-1 § 40 Abs 2 Z 4: `nein`, wo das Gericht die Person zulassen kann.** `A/Vertretung40.lean:132-146`.
Gesetz: »Vor den Gerichten erster Instanz dürfen sich die Parteien außer durch qualifizierte Personen noch vertreten lassen: … 4. durch jede andere geeignete Person; über die Eignung hat der Vorsitzende durch unanfechtbaren Beschluß zu entscheiden.«
Die Eignung wird nur beim Konstruktor `andere` geprüft. `vertretungErlaubt .erste … (.interessenvertretung .ja false)` ist `nein` (in `asgg_instanzen40` festgeschrieben). Ebenso `nein`: der Arbeitskollege eines Arbeitnehmers (`eigenerDesArbeitgebers`), ein Betriebsratsmitglied für einen Arbeitgeber, ein IEF- oder Träger-Bediensteter außerhalb seiner Lage, ein Verbandsfunktionär ohne Befugnis. Jede dieser Personen kann als geeignete Person zugelassen werden. RS0085617, im Kopf zitiert, sagt zudem, dass die fehlende Befugnis die Wirksamkeit der Handlungen nicht berührt.
Vorschlag: eine Eingabe `geeignet : Wertung` (Voreinstellung `.offen`) in erster Instanz für jede Person verodern; Beispiele anpassen.

**K1-2 § 40 Abs 2 Z 3a: Die Mitgliedschaft der Partei fehlt.** `A/Vertretung40.lean:137`.
Gesetz: »Mitglieder der im Bundesbehindertenbeirat … vertretenen Verbände durch die jeweiligen Funktionäre oder Arbeitnehmer der Verbände, denen die Mitglieder angehören; die Funktionäre und Arbeitnehmer bedürfen hiefür einer Befugnis des jeweiligen Verbandes«.
Verlangt wird nur die Befugnis. `vertretungErlaubt .erste` sagt damit `ja` für jede Partei, auch für einen Arbeitgeber, der keinem Verband angehört.
Vorschlag: Eingabe `parteiMitgliedDesVerbands : Bool`, dazu ein Beispiel ohne Mitgliedschaft.

**K1-3 § 50: Ein Streit nach Abs 2 wird als »ausgeschlossen« ausgegeben.** `D:237-243`, Satz `asgg_alle_ziffern50`.
Z 2: »…, soweit es sich nicht um Rechtsstreitigkeiten nach Abs. 2 handelt«. Abs 2: »Ferner sind Arbeitsrechtssachen …«.
`arbeitsrechtssache50 true (.z2 true) = .ausgeschlossen`. Die Funktion beantwortet, ob es eine Arbeitsrechtssache ist, und das ist hier der Fall (nach Abs 2).
Vorschlag: `.z2 true => .besteht` mit dem Hinweis »über Abs 2«, oder ein eigener Ausgang.

**K1-4 § 40 Abs 5: Die Berufung auf die Vollmacht »genügt« auch bei nicht qualifizierten Personen.** `A/Vertretung40.lean:178-183`.
Gesetz: »Schreitet eine im Abs. 1 Z 2 bis 4 genannte qualifizierte Person als Bevollmächtigter ein, so ersetzt ihre Berufung auf die ihr schriftlich erteilte Bevollmächtigung deren urkundlichen Nachweis.«
`berufungAufVollmachtGenuegt (.interessenvertretung .nein false) false = some .ja`, obwohl `qualifiziert` für dieselbe Person `nein` sagt. Ebenso `.sozialversicherungstraeger` für eine Partei, die kein Träger ist, und `.iefService` außerhalb einer IEF-Sache.
Vorschlag: `Lage` übergeben und an `qualifiziert l p` knüpfen (`ja` nur bei `ja`, `offen` bei `offen`, sonst `none`).

**K1-5 Art 10 § 2 Z 15: »Urteil des Rechtsmittelgerichts« ist nicht »zweite Instanz«.** `A/Uebergang98.lean:340` (`art10z15`).
Gesetz: »der Art. I Z 32 (§ 90 ASGG), wenn das Datum des Urteils des Rechtsmittelgerichts nach dem 31. Dezember 1994 liegt«.
Rechtsmittelgericht ist auch der OGH. Wer nach der Anknüpfung `entscheidungZweiterInstanz` das Berufungsurteil von 1994 eingibt, erhält für das OGH-Urteil von 1995 `false`.
Vorschlag: eigene Anknüpfung »Urteil des Rechtsmittelgerichts«.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1 § 40 Abs 3 Z 1: »nicht geregelt«, obwohl geregelt.** `A/Vertretung40.lean:163-166`. Gesetz: »Dies gilt nicht 1. für den Kostenersatzanspruch«. Vorschlag: `.kostenersatzAnspruch` → `.ausgeschlossen`.

**K2-2 § 40 Abs 7: Das Verbot »wirkt« auch nach seinem Ende.** `A/Vertretung40.lean:209`. `verbotWirktAuf` gibt für jede Handlung ab der Kundmachung `true`, auch Jahre später, obwohl Abs 6 Z 3 höchstens »zwei Jahre« erlaubt. Der Doc-Text sagt, das Ende werde nicht geprüft; die Antwort ist trotzdem ein festes `true`. Vorschlag: Dauer als Eingabe.

**K2-3 Konstanten mit `@key`.** `D:287` (`wahlrechtBeiPersonNach52 := .besteht`, `p4/abs2`) und `A/Vertretung40.lean:186` (`mutwillensstrafeHoechstbetragCent`, `p40/abs6/z1`). Gleiche Fehlerart wie im Review zu Paket 3. Vorschlag: die erste mit Eingaben, beim zweiten den `@key` an `ausspruchNachAbs6`.

**K2-4 `gerichtsstaende4` widerspricht `arbeitsrechtssache50`.** `D:271-277`. `.z2 true` gibt `none`, `.z4 true` und `.z5 true` geben Gerichtsstände, obwohl `arbeitsrechtssache50` alle drei ausschließt. § 4 Abs 1 gilt nur für »die im § 50 Abs. 1 genannten Rechtsstreitigkeiten«. Vorschlag: auch hier `none`, mit Beispiel.

**K2-5 § 91 Abs 4: `nein` ohne die Frage, ob rechtzeitig geltend gemacht wurde.** `A/Berufungsurteil91.lean:119`. Gesetz: »Das Recht auf Rückforderung … verjährt binnen drei Jahren ab dem Zeitpunkt, in dem die zugesprochene Leistung dem Versicherten rechtskräftig aberkannt worden ist.« `nichtVerjaehrt` sagt nach Fristende `nein`, auch wenn der Träger vorher geklagt hat und das Verfahren noch läuft. Vorschlag: Eingabe dafür, oder nur »Frist zur Geltendmachung abgelaufen« behaupten.

**K2-6 Nur eine Rolle je Partei.** `A/Vertretung40.lean`, `ParteiArt`. In Sozialrechtssachen ist die versicherte Person oft zugleich Arbeitnehmer; als `.versicherter` bekommt sie für das Betriebsratsmitglied (Z 2: »Arbeitnehmer durch ein Mitglied des zuständigen Betriebsrats«) `nein`. Vorschlag: getrennte Eingaben.

## K3: fehlende Prüfung

**K3-1 Antworten ohne Stichtag.** Die § 40-Funktionen (`NOR40214643` erst ab 1. Jänner 2020), die § 92-Funktionen, `leistungNachBerufungsurteil` sowie in `D` `arbeitsrechtssache50`, `gerichtsstaende4`, `entsendungsGerichtsstand`. Die Tabelle desselben Pakets nennt Stichtage, die diese Funktionen nicht beachten: Z 9 ab 2017 (§ 98 Abs 30), lit e für Sachverhalte ab 2000 (Abs 8), Z 5a ab 1. Mai 1996, Z 6 und 7 ab 2003. Gleiche Fehlerart wie in Paket 3.

**K3-2 `@nicht-modelliert` für § 49a.** `A/Uebergang98.lean:57-58`. § 49a ist in `Lohnzinsen49a` modelliert und trägt dort die `@key` (mit `@NOR40148637`, was `stellen.py` bei eindeutiger Bezeichnung auf `p49a` zurückführt). Zur Frage 7: Dort muss nach dem Code nichts nachgezogen werden; die zwei Zeilen sind überflüssig und falsch begründet. Nach dem Löschen `stellen.py --streng` laufen lassen (nicht erprobt). Die gegenteilige Angabe im Autorenbericht fand ich am Code nicht bestätigt.

**K3-3 § 98 Abs 11: Vorbehalt fällt weg.** `A/Uebergang98.lean:294`. Gesetz: »…, soweit nicht durch Verordnung gemäß § 46 Abs. 1 letzter Satz … BMVG … etwas anderes angeordnet wird«. `giltNeueFassung .abs11` ist ab 2003 ein festes Ja; die Verordnung wurde nicht gesucht. Vorschlag: suchen oder `offen`.

**K3-4 Vertretung in der Berufung: Fundstelle im ASGG und Ausnahme fehlen.** `A/Vertretung40.lean`, »Spannungen« und `vertretungNoetig`.
* § 59 Abs 1 Z 5 ASGG verlangt die Belehrung über den Vertretungszwang »mit der Maßgabe, daß sich die Parteien im Verfahren vor der zweiten Instanz außer eines Rechtsanwaltes auch einer anderen qualifizierten Person bedienen können«. Das stützt die Lesart besser als § 2 Abs 1 ASGG mit § 27 ZPO und gehört in den Kopf.
* OLG Wien RW0000624: »Auf qualifizierte Vertreter nach § 40 Abs. 1 Z 2 ASGG sind gemäß § 2 ASGG die Bestimmungen des § 28 Abs. 1 ZPO analog anzuwenden.« Wer selbst so qualifiziert ist, braucht danach als Partei keinen Vertreter; `vertretungNoetig .zweite` kennt das nicht, und der Kopf nennt den Satz nicht, obwohl er in der als gelesen angegebenen Trefferliste steht.

**K3-5 Frühjahr 2020.** `A/Berufungsurteil91.lean:113-121`. Dreijahresfristen, die im März und April 2020 liefen (Aberkennung etwa ab März 2017), werden ohne eine mögliche COVID-Hemmung mit `ja` oder `nein` beantwortet. Ob das COVID-19-VwBG auf diese Verjährung wirkt, habe ich nicht geprüft; solange ungeprüft, wäre dort `offen` richtig.

**K3-6 `asgg_stichtage_stimmen` deckt den Befund nicht.** `A/Uebergang98.lean:46, 457`. Der Befund sagt, die Tabelle und die Stichtage der anderen Module stimmten überein. Der Satz vergleicht nur einen Teil: Es fehlen unter anderem §§ 72, 75, 77, 83, die Urteilswirkung ab 1995, `Sozialverfahren75` (Abs 33) und die Stichtage in `KostenVerfahren58`. Vorschlag: ergänzen oder den Befund einschränken.

## K4: Text

**K4-1 Lokaler Pfad im Repository.** `reviews/2026-12-28-asgg-paket-4.md:68` nennt das Mutationsverzeichnis im Heimatverzeichnis. Streichen.

**K4-2 Falsche Gründe bei `@nicht-modelliert`.** `A/Uebergang98.lean:64`: § 98 Abs 2 Satz 2 handelt nicht vom Karenzurlaubsrecht, sondern davon, dass bis zum Inkrafttreten von § 5 Z 2 lit b Bundessozialämtergesetz die regionalen Geschäftsstellen des AMS die Aufgaben der Bundesämter für Soziales wahrnehmen. `:117`: Art 10 § 4 regelt die Zahlungen 1994 nach § 93 Abs 2 ASGG, nicht »andere Gesetze«.

**K4-3 Kopf von `Rechtsbelehrung92` zu MSchG falsch.** `A/Rechtsbelehrung92.lean:6-7`: »etwa vor der einvernehmlichen Auflösung in Mutterschutz«. Nach § 10 Abs 7 MSchG braucht nur eine minderjährige Dienstnehmerin die Bescheinigung, und sie kann auch von einer gesetzlichen Interessenvertretung (AK) kommen.

**K4-4 Fragen.** `AustrianLawLean/Fragen/ArbeitsgerichtVertretung.lean`: Keine der drei Antworten nennt Österreich (nur die Fragen). Antwort 1 beginnt mit »In der ersten Instanz nicht«; klarer: »Nein, nicht in der ersten Instanz.«

**K4-5 Tabelle ungenau.** `A/Uebergang98.lean`: `art10z6` nennt nur die Tagsatzung, der Text auch »die nicht öffentliche Sitzung des Gerichts«. `art32z12` setzt »erster Instanz« hinzu (Text: »wenn die Entscheidung nach dem 31. Dezember 1997 verkündet worden ist«). `art32z8` lässt den Halbsatz »§ 44 – soweit sich dessen Abs. 1 nicht auf § 508 ZPO bezieht« weg.

**K4-6 Kleines in `D`.** `Sprengelgrund.entsendungsArbeitsort` wird nie verwendet. Der erste Teil des Ergebnisses von `gerichtsstaende4` bedeutet »nur«; der Doc-Text sagt das nicht.

**K4-7 Unklarer Satz.** `A/Berufungsurteil91.lean`, Rechtsprechung zu RS0111713: »Nach RS0120722 gilt für die vorläufige Zahlung eines Vorschusses nicht anderes; 10ObS36/06a weicht ›teilweise‹ von der Begründung ab, der Rechtssatz zum Vorschuss steht weiter.« Der erste Halbsatz ist so nicht verständlich; sagen, was RS0120722 betrifft und was nicht.

**K4-8 Seiten und Einleitung.** `A/Berufungsurteil91.lean`, Einleitung: »Gibt das Berufungsgericht Ihrer Klage auf eine Leistung statt, muss die Versicherung schon zahlen« gilt nur für § 65 Abs 1 Z 1, 6 und 8. Die drei Jahre des § 91 Abs 4 gehören auf `site/fristen.md`, die Regel des § 92 auf `site/gerichte.md` und `site/befunde.md` (Vorschlag bei Frage 4).

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `qualifiziert` | § 40 Abs 1 | stimmt |
| `ersteInstanzSonst`, `vertretungErlaubt` | § 40 Abs 2 | Abweichung: K1-1, K1-2, K2-6 |
| `vertretungNoetig` | § 39 Abs 3, § 59, OGH | stimmt bis auf K3-4 |
| `anwaltsfolgeAuch` | § 40 Abs 3 | Abweichung: K2-1 |
| `direktzustellung` | § 40 Abs 4 | stimmt |
| `berufungAufVollmachtGenuegt` | § 40 Abs 5 | Abweichung: K1-4 |
| `mutwillensstrafe…`, `ausspruchNachAbs6` | § 40 Abs 6 | stimmt (`@key`: K2-3) |
| `verbotWirktAuf` | § 40 Abs 7 | Abweichung: K2-2 |
| `leistungNachBerufungsurteil`, `massgeblicherBetrag`, `imUrteilAufzuerlegen` | § 91 Abs 1 | stimmt |
| `rueckforderung91` | § 91 Abs 2 | stimmt als ausgewiesene Lesart |
| `verjaehrungRechnerisch`, `nichtVerjaehrt` | § 91 Abs 4 | Ende stimmt; K2-5, K3-5 |
| `traegtSozialversicherung`, `vomErsatzAusgenommen`, `zahlungApril`, `zahlungOktober`, `anteilTraeger`, `aufteilung` | § 93 | stimmt |
| `zustaendig92`, `verfahren92`, `befreit92` | § 92 | stimmt |
| `eintrag`, `giltNeueFassung` | § 98, Übergangsartikel | Stichtage stimmen; K1-5, K3-3, K4-5 |
| `verweisungAusAsgg` | § 100 | stimmt |
| `gruppen`, `arbeitgeberKreis` | Anl 1 | stimmt |
| `arbeitsrechtssache50` | § 50 | Z 1 bis 9 stimmen bis auf K1-3 |
| `gerichtsstaende4`, `entsendungsGerichtsstand` | § 4 Abs 1 | Listen stimmen; K2-4, K3-1 |
| `wahlrechtBeiPersonNach52` | § 4 Abs 2 | K2-3 |

## Fragen aus dem Auftrag

**0. Bericht, `stand/`, `@key`.** In `stand/` ist nichts verloren (nur Notizen geändert, Dateien ergänzt); die in den neuen Modulen genannten ASGG-Dokumentnummern stehen dort (`NOR40106053` ist eine ZPO-Norm). `@key` mit halber oder keiner Rechnung: K1-2, K2-3. Offene Punkte des Autorenberichts: LSD-BG-Gerichtsstand und Datum zu Abs 33 siehe unten, BMVG-Verordnung siehe K3-3.

**1. § 40.** Qualifiziert (Abs 1): stimmt. Abs 2: K1-1, K1-2. Kosten (Abs 3): K2-1. Vollmacht: K1-4. Ausschluss: K2-2. Gewerkschaft und AK in der Berufung: ja (§ 40 Abs 1 Z 2, § 59 Abs 1 Z 5). Vor dem OGH nur Rechtsanwalt: RS0108295 gelesen, trägt. Die Lesart zur Vertretungspflicht hält (K3-4). § 40 Abs 3 Satz 1 wird auch in `Zustaendigkeitsmangel37` gerechnet; kein Widerspruch, aber ein zweites Modell.

**2. Drei Fragen.** Höchstens fünf Sätze, »Sie«, keine Lean-Namen, verständlich; die Sätze rechnen die Instanzgrenzen. »Unanfechtbar« und »entscheidet die Vereinigung selbst« werden nicht gerechnet. »Österreich« fehlt in den Antworten (K4-4). Frage 1 überschneidet sich etwas mit `Fragen/Gerichte` (»In erster Instanz brauchen Sie keinen Anwalt«), widerspricht ihr aber nicht. Ein leerer Satz fiel mir nicht auf.

**3. §§ 91, 93.** Beginn mit dem Berufungsurteil, Ende mit rechtskräftiger Beendigung, Höhe nach dem letzten Urteil: stimmt. Das »nur« steht nicht im Wortlaut (»Hat der Versicherte … erschlichen, so hat er sie rückzuerstatten«); es stützt sich auf RS0120722 zur vorläufigen Zahlung und ist als Lesart ausgewiesen, kein eigener Befund. Verjährung: K2-5, K3-5. Abs 3 und 5 nicht zu rechnen ist vertretbar; Abs 6 ebenfalls, solange das Versicherungsrecht nicht angeschlossen ist.

**4. § 92.** Zuständigkeit, Verfahren und Gebührenfreiheit stimmen; eine Vertretung ist nicht geregelt. Ja, das gehört auf `site/gerichte.md` und `site/befunde.md`. Vorschlag: »Verlangt ein Gesetz eine Belehrung durch das Arbeits- und Sozialgericht, können Sie in Österreich zu jedem dieser Gerichte gehen, egal wo Sie wohnen. Gerichtsgebühren zahlen Sie dafür nicht (§ 92 ASGG).«

**5. Übergangsrecht, Anlage 1.** Alle Zeilen (rund 80) am Text verglichen: Die Daten stimmen; Abweichungen K1-5, K3-3, K4-5. `asgg_stichtage_stimmen`: K3-6. Abs 33: BGBl. I Nr. 161/2023 wurde am 22. Dezember 2023 kundgemacht, der 23. Dezember 2023 stimmt. Die Tabelle ist richtig und prüfbar, im Kern eine Abschrift mit Anknüpfung; ihr Nutzen entsteht erst, wenn die Funktionen sie verwenden (K3-1). Anlage 1 samt Ausnahmen der Gruppen 5, 6 und 9 stimmt; bei 8b ist die Arbeitnehmereigenschaft nur vorausgesetzt.

**6. §§ 4 und 50.** Alle Ziffern verglichen: K1-3, K2-4. Die alten Funktionen sind unverändert, kein Eintrag in CORRECTIONS nötig. Für Z 1, 3, 5 und 7 fand ich zwischen alten und neuen Funktionen keinen Widerspruch. Die 18 überlebenden Mutanten liegen in den alten Funktionen `einordnung`/`zustaendig` (vorbestehend, nicht einzeln geprüft). LSD-BG §§ 8 bis 10 gelesen: kein Gerichtsstand gefunden.

**7. Abdeckung.** `stellen.py --streng`: 0 Fehler, 21 Warnungen (keine aus den neuen Modulen); für §§ 40 bis 104 365 Stellen, keine ohne Nennung. `@nicht-modelliert`: § 49a (K3-2), Abs 2 Satz 2 und Art 10 § 4 (K4-2); die übrigen in den neuen Modulen sind vertretbar. `ris.py stand --hash-pruefen`: 114 Normen, 0 geändert. `doppelte-saetze.py`: ohne Meldung. Lokale Pfade: K4-1.

**8. Zitate.** `zitate.py` mit Netz für die fünf geänderten Fachdateien: OK. Im Wortlaut gelesen: RS0085610 (Zusammenfassung stimmt), RS0085617, RS0085622, RW0000624, RS0120722, RS0108295.

**9. Umkehrschlüsse, Übergang, neue Texte.** Falsches oder unbegründetes `nein`: K1-1, K2-5, K2-6. `nicht geregelt`, wo geregelt: K2-1. Für frühere Zeiten antwortet das Modell wie heute: K3-1. Modultabellen und Satznamen passen. `site/`: Ergänzungen in Modul- und Fragenliste, `ArbeitsgerichtVertretung` einer Gruppe zugeordnet.

**10. Eigene Grenzfälle (von Hand).** § 91 Abs 4: Aberkennung 10. März 2027, Ende 10. März 2030 (Sonntag): 10. März `ja`, 11. März `offen`, 12. März `nein`. § 98 Abs 31: Klage 30. April 2022 alt, 1. Mai 2022 neu. § 93 Abs 2: Vorjahreszahlung 1000, Kosten 500: Oktober 0; Kosten 499: `none`. § 40 Abs 6: 24 Monate `ja`, 25 `nein`. § 40 Abs 2 Z 3a: Arbeitgeber ohne Verband, Funktionär mit Befugnis: Modell `ja`, richtig wäre die Zulassung nur über Z 4 (K1-2). § 92: Wohnsitz beliebig, jedes Gericht zuständig. § 50: Z 2 mit Abs 2: Modell `ausgeschlossen`, richtig Arbeitsrechtssache (K1-3).

## Werkzeuge

`zitate_gate.py` unter dem Bestand; `check_sources.sh --ohne-tests` OK; `kernlogik.py` 0 harte Verstöße (12 Warnungen, keine aus neuen Dateien); `hinweise.py` 0 Fehler. `zitate.py` lief mit Netz; die Variante `--offline` habe ich nicht gesondert aufgerufen.

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate; `site/build.py` nicht ausgeführt (nur den Diff gelesen). Die Sätze wurden gelesen, nicht vom Kernel geprüft.
* Judikatur: Kontingent ausgeschöpft und um zwei HTTP-Abrufe überzogen (zwei Dokumente je zweimal geholt). RS0125512 nicht im Volltext gelesen (der letzte Abruf traf den Nachbarsatz RS0125511); ebenso nicht RS0085812, RS0085814, RS0111713, RS0134885, RW0000383 (nur `zitate.py`). Entscheidungstexte, VfGH, VwGH und LVwG nicht abgefragt; zu §§ 92 und 50 keine eigene Suche, »0 Treffer« zu § 92 nicht nachgesucht.
* Vorfassungen der §§ 4, 40, 50, 91, 92 nicht gelesen.
* Verordnung nach § 46 Abs 1 BMVG nicht gesucht; COVID-Hemmung nicht geprüft.

## Erledigung

Jeder Befund wurde am Normtext im RIS nachgelesen. Außerdem gefunden und behoben: Seit dem Einmischen von `main` baute
`Uebergang98` nicht, weil `Sozialurteil89.nachsichtMoeglich` ein Argument mehr hat.

| Befund | Erledigung |
|---|---|
| K1-1 | Eingabe `geeignet` (ohne Beschluss `offen`, bei Verneinung `nein`) für jede Person in erster Instanz; qualifizierte und die Personen nach Abs 2 Z 1 bis 3a brauchen sie nicht. Beispiel: Schwester, Kollege, Funktionär ohne Befugnis in `asgg_schwester`. |
| K1-2 | `behindertenverband` verlangt Mitgliedschaft der Partei und Befugnis; Beispiel ohne Mitgliedschaft in `asgg_lagen40`. |
| K1-3 | Eigener Ausgang `ueberAbs2`; `.z2 true` ist Arbeitsrechtssache. |
| K1-4 | Die Vollmacht ersetzt den Nachweis nur bei in der Lage qualifizierten Personen; Beispiele Verband ohne Wirkungsbereich und Träger-Bedienstete bei fremder Partei. |
| K1-5 | Eigene Anknüpfung `urteilRechtsmittelgericht`; Beispiel in `asgg_uebergang_weitere`. |
| K2-1 | `.ausgeschlossen` beim Kostenersatz. |
| K2-2 | `verbotWirktAuf` mit Dauer in Monaten; Ende am gleichen Tag, ohne Verschiebung (Lesart); Beispiele in `asgg_abs7`. |
| K2-3 | `@key` der Mutwillensstrafe an `ausspruchNachAbs6`; `wahlrechtBeiPersonNach52` hängt an Ziffer und Tag. |
| K2-4 | `gerichtsstaende4` gibt bei Ausschluss `none`; für den Streit nach Abs 2 nennt der Kopf § 5 ASGG. |
| K2-5 | Eingabe, ob und wann geltend gemacht wurde; rechtzeitig wahrt (Lesart), unbekannt nach Fristende `offen`. |
| K2-6 | Rollen als getrennte Eingaben. Ein Feld „versichert“ gibt es nicht, weil § 40 daran keine Rechtsfolge knüpft. |
| K3-1 | § 40 ab 1. Jänner 2020 (in der Fassung davor nur „Hauptverband“ statt „Dachverband“), § 91 Abs 1 ab 1995, §§ 4 und 50 für Z 5a, 6, 7, 8, 9 und lit e ab dem Tag nach § 98; davor `offen`. § 92 ist unverändert. |
| K3-2 | Beide Zeilen gelöscht; `stellen.py --streng` 0 Fehler. |
| K3-3 | Der Befund trägt nur zur Hälfte: Nach § 46 Abs 1 zweiter Satz BMVG kann die Verordnung die Einbeziehung nur vorverlegen, ab 2003 bleibt es also bei Ja. Vor 2003 gibt `giltNeueFassung .abs11` jetzt `offen`. Eine Titelsuche im RIS fand keine Verordnung; eine Volltextsuche im Bundesgesetzblatt gab es nicht. |
| K3-4 | § 59 Abs 1 Z 5 und RW0000624 im Kopf; `vertretungNoetig` fragt, ob die Partei selbst nach Z 2 qualifiziert ist (Berufung: dann nicht nötig, unbekannt `offen`). |
| K3-5 | Im Frühjahr 2020 berührte Fristen sind nach dem rechnerischen Ende bis zum verlängerten Ende `offen` (`Grundlagen.GrundverkehrFrist`). |
| K3-6 | Stichtage der §§ 4, 50, 59, 61, 72, 75, 76, 77, 83 und der Euro-Beträge dazu verglichen; der Befund nennt, was verglichen ist. |
| K4-1 bis K4-7 | Umgesetzt (Pfad gestrichen, Gründe berichtigt, MSchG, Fragen, Tabellenzeilen, `entsendungsArbeitsort` entfernt, Satz zu RS0120722). |
| K4-8 | Einleitung berichtigt; § 92 auf `site/gerichte.md` und `site/befunde.md`. Keine Zeile auf `site/fristen.md`: Die Frist bindet den Versicherungsträger, die Seite nennt Fristen, die man selbst einhalten muss. |

RS0125512 und RS0111713 sind jetzt im Wortlaut gelesen; die Zusammenfassung von RS0125512 war zu weit und ist durch den Wortlaut ersetzt.

Mutation: Tabelle im Paketbericht. Die 18 früheren Überlebenden in `einordnung` und `zustaendig` sind mit `einordnung_grenzen` getötet.
Keine Zeile in `CORRECTIONS.md`: Die geänderten Signaturen stehen nicht auf `main`.
