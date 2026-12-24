# Review AktG Paket 2 (§§ 33 bis 66)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Gelesen: die sieben Module, die drei Fragen, der Paketbericht, die 32 Bestimmungen. Nichts gebaut, keine Mutation, kein Gate, keine eigenen Mutanten. Aussagen über Ergebnisse von Funktionen sind von Hand aus dem Code abgeleitet.

## Befunde

### Klasse 1: falsches Recht

1. **§ 65a Abs 2 und 3 (`p65a/abs3`), EigeneAktien65a.lean:245–258, Test :471–472.** `veraeusserungRechtzeitig65a` und `einzuziehen65a` haben keinen Anteil als Eingabe. Für zulässig erworbene Aktien antworten sie nach drei Jahren immer ‚nicht rechtzeitig‘ und ‚einziehen: ja‘, auch unter zehn Prozent; der Satz `grenzfaelle_ag65a` schreibt das fest. Nach § 65a Abs 2 ist nur „der übersteigende Anteil“ zu veräußern. `zuVeraeussern65a` gibt für denselben Fall 0 aus, und OGH 6Ob56/20h (RS0133131) sagt: »Die Aktiengesellschaft darf zulässigerweise erworbene eigene Aktien, die nicht die 10%-Grenze überschreiten, auch auf Dauer behalten.« Richtig: Grundkapital und Anteil als Eingaben; ohne Überschuss keine Frist und keine Einziehung.
2. **§ 61 Abs 5 (`p61/abs5`), Aktienbuch61.lean:209.** `dividendeVerfallen61` prüft nur, ob der gefragte Tag ab 1. Oktober 2014 liegt. § 262 Abs 32 wendet Abs 5 nur auf Gewinnverwendungsbeschlüsse an, die nach dem 30. September 2014 gefasst werden. Für einen Beschluss von 2012 und eine Frage 2026 antwortet das Modell ‚verfallen‘. Richtig: Tag des Beschlusses als Eingabe, davor `none`.
3. **§ 51 Abs 1 (`p51/abs1`), EigeneAktien65a.lean:135–140.** `uebernahme51 … .gesellschaftSelbst .gruender` und `.bezugsrecht` ergeben ‚erlaubt: nicht geregelt‘. „Die Gesellschaft darf keine eigenen Aktien zeichnen.“ Die Übernahme als Gründer und die Ausübung eines Bezugsrechts sind Wege der Zeichnung; das ist eine falsche Entwarnung. Richtig: `ausgeschlossen`, mindestens beim Bezugsrecht und beim Gründer.
4. **§ 53 Abs 2 (`p53/abs2/satz1`), Kapitalbindung52.lean:51 und :229–249.** RS0080295 ist so gekürzt, dass die tragende Bedingung fehlt. Der Satz lautet: »Diese Verteilungsregel kann für die Verteilung des auf ein durch Hauptversammlungsbeschluß verkürztes Rumpfgeschäftsjahr entfallenden Gewinns nicht nutzbar gemacht werden, wenn nicht - wie dort - unterschiedliche Leistungen sonst gleichberechtigter Aktionäre bei der Gewinnverteilung zu berücksichtigen sind, …«. Er verlangt außerdem für das verkürzte Jahr eine »entsprechende Kürzung« der Prozentsätze »pro rata temporis« (OGH 1Ob586/94). Die Einordnung sagt ‚nicht gerechnet; das Jahr ist eine Eingabe in Tagen‘. Gibt man für ein halbes Rumpfjahr `jahrTage = 182` ein, rechnet `verteilung53` volle vier Prozent. Richtig: Länge des Regeljahres und Tage getrennt, oder der Satz auf vier Prozent mal Jahreslänge; den Auszug vervollständigen.
5. **§ 33 Abs 3 Satz 3 (`p33/abs3/satz3`), Eintragungsfolgen33.lean:113.** Die neun Monate werden vorwärts gerechnet (`plusMonate b 9`). Bei Errichtung am 30. November 2026 wird der Stichtag 28. Februar 2026 abgelehnt, obwohl neun Monate vor dem 30. November der 28. Februar ist. Richtig: `monateZurueck errichtung 9 ≤ b`, wie bei § 58, mit Grenztest am Monatsende.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

6. **§ 53 Abs 2 Satz 2 (`p53/abs2/satz2`), Kapitalbindung52.lean:217, :383–386.** Sind die Einlagen zusammengezählt gleich, wird die Zeit nicht beachtet. A hat 1 000 das ganze Jahr geleistet, B 500 das ganze Jahr und 500 erst 73 Tage: Ergebnis hälftig. Der Satz heißt ‚Die Zeit zählt‘, sein erstes Ergebnis zeigt das Gegenteil. Der Wortlaut lässt beide Lesarten zu. Richtig: Spannung benennen und `offen`, oder zeitgewichtet rechnen.
7. **§ 61 Abs 5, Aktienbuch61.lean:209.** `jemandEingetragen` hat keinen Zeitbezug. Wer erst nach Ablauf des Geschäftsjahres eingetragen wird und den heutigen Stand eingibt, erhält ‚nicht verfallen‘. Richtig: ‚bis zum Ablauf des Geschäftsjahres eingetragen‘.
8. **§ 56 Abs 1 und 3, Kapitalbindung52.lean:306.** Der gute Glaube ist `Bool`, obwohl er eine Wertung ist (die Annahmen nennen ihn selbst neben Wertungen; `GmbHG.rueckersatz83` nimmt `Wertung`). Richtig: `Wertung`.
9. **§ 52 Satz 2, Kapitalbindung52.lean:174.** Ein unzulässiger Erwerb eigener Aktien zu einem marktgerechten Preis ergibt nach der Sicht Rechtsprechung ‚keine Rückgewähr‘. Satz 2 nimmt nur den zulässigen Erwerb aus; ein Beleg für den Fremdvergleich in diesem Fall ist nicht genannt. Richtig: `offen` mit Spannung, oder belegen.
10. **§ 65a Abs 1 und 2, EigeneAktien65a.lean:237.** Das `Bool` `entgegenParagraf65Erworben` macht aus zwei Pflichten eine. Hat die Gesellschaft beide Arten, fällt der zulässige Überschuss weg; je nach Stellung sind `grundkapital`, `anteilZulaessig` oder `anteilUnzulaessig` tot. Richtig: beide Mengen als Ergebnis.
11. **§ 39 Abs 5 (`p39/abs5/satz1`), Gruendungshaftung39.lean:166.** Der Hintermann haftet „in gleicher Weise“, gerechnet wird aber nur Abs 1 Satz 1. Schädigung (Abs 2), Ausfall (Abs 4) und die Leistungspflicht (Abs 1 Satz 2) fehlen.
12. **§ 39 Abs 1 Satz 2 (`p39/abs1/satz2`), Gruendungshaftung39.lean:151.** `gruenderSchuld39` addiert drei Eingaben ohne Haftungsgrund und ohne die Befreiung nach Abs 3. Richtig: an `angabenHaftung39` hängen.
13. **§ 58 Abs 4 Satz 2, Einzahlung57.lean:180.** Für den nicht ausgeschlossenen Aktionär kommt `some 0`; er schuldet die Einlage aber nach § 57 voll. Richtig: `none` oder ‚nicht geregelt‘.
14. **Umkehrschlüsse ohne ‚nur‘.** `verwertung59 .nein` → `keinVerkauf` (§ 59 Abs 3 Satz 1); `umschreibung61` ohne Mitteilung oder Nachweis → `ausgeschlossen` (§ 61 Abs 3, obwohl Abs 4 eine Löschung von Amts wegen kennt); `verguetungZulaessig55` über dem Wert → `ausgeschlossen` (§ 55 erlaubt nur; das Verbot kommt aus § 52). Richtig: ‚nicht geregelt‘ oder auf die verbietende Norm verweisen.
15. **§ 62 Abs 1, Aktienbuch61.lean:229.** `erwerberEintragbar62` sagt ‚ja‘ bei Urkunde und ordentlicher Reihe, auch wenn die Aktie vinkuliert ist und die Zustimmung fehlt. Richtig: Vinkulierung und Zustimmung als Eingaben.
16. **§ 57 Abs 2 Satz 2, Einzahlung57.lean:110.** „nicht ausgeschlossen“ wird `besteht`; das liest sich als bestehender Anspruch. Richtig: `offen` oder ein eigener Wert ‚möglich‘.
17. **§ 54a, Kapitalbindung52.lean:291.** ‚Hälfte des Geschäftsjahres‘ ist fest sechs Monate ab Beginn. Im Rumpfgeschäftsjahr ist das falsch. Richtig: Ende des Geschäftsjahres als Eingabe oder die Annahme ‚zwölf Monate‘ nennen.
18. **Gründe bei ‚nicht modelliert‘, die nicht tragen.** `p45/abs2/satz2` und `p45/abs3/satz2`: Paket 1 rechnet § 24 (`Satzung`), § 25 Abs 4 und 5, §§ 26 und 27 (`PruefungAnmeldung`); nach dem Zusammenführen ist der Verweis anzuschließen. `p59/abs3/satz2`: § 179 Abs 3 gibt Folgen her (anderer Versteigerungsort, Veröffentlichung und Benachrichtigung mindestens 14 Tage vorher, Erlös auszahlen oder hinterlegen). `p46/abs5`: der Text gibt eine Folge (Wirksamkeit nicht ausgeschlossen); ‚keine Funktion hängt davon ab‘ ist kein Grund.

### Klasse 3: schwacher Satz oder Test

19. **@key ohne Rechnung.** `p66/abs2/satz3` (§ 65b kommt in `unwirksam66` nicht vor), `p59/abs1/satz2` (die Pflicht zur Benachrichtigung wird nicht beantwortet), `p57/abs1/satz1` (ob ohne Aufforderung zu zahlen ist, wird nicht gerechnet), `p62/abs1/satz1` (Übertragung durch Indossament wird nicht gerechnet).
20. **Funktionen ohne eigenen Rechtsgehalt** (geben die Eingabe zurück, verknüpfen zwei `Bool` oder liefern eine Konstante): `sorgfaltsmassstab47`, `anmeldungDurchVorstand35`, `giltAlsAktionaer61`, `giltAlsInhaber64`, `anteilEigen66`, `aufforderungRichtig57`, `neueUrkundeVollstaendig58`, `nebenpflichtAngegeben50`, `ausgeuebtVon56`, `pruefpflicht62`; das Feld `stimmabgabeBleibtGueltig` ist immer `true`.
21. **Fehlende Grenztests:** § 51 Abs 1 beim Bezugsrecht; § 33 am Monatsende; § 61 Abs 5 mit altem Beschluss; § 62 vinkuliert bei `erwerberEintragbar62`; § 53 im Rumpfjahr; § 65a mit beiden Arten eigener Aktien.

### Klasse 4: Prosa und Fragen

22. **Frage Dividende, Fragen/Gesellschaften.** Auf ‚Bekommen Sie trotzdem eine Dividende?‘ fehlt das klare Nein: Steht noch der Vorgänger im Buch, gilt er der Gesellschaft als Aktionär. Und bei ‚Melden Sie die Übertragung daher an‘ fehlt die Frist: vor Ablauf des Geschäftsjahres des Beschlusses. Falsche Entwarnung.
23. **Frage Zustimmung.** Es fehlt, dass der Ersatzerwerber „zu den gleichen Bedingungen“ angeboten sein muss (falscher Alarm). ‚niemand darf geschädigt werden‘ ist weiter als „der Gesellschaft, der übrigen Aktionäre und der Gläubiger“.
24. **Frage Grundstück.** Nachgründungsbericht, Prüfung und die gleichgestellten Personen fehlen; ein Halbsatz genügt.
25. **Gruendungshaftung39, Modulkopf.** Die Einträge zu RS0123693/RS0120539 und RS0128186 stehen doppelt; in der Modultabelle fehlen RS0123693, RS0120539, RS0128186.
26. **Eintragungsfolgen33, Annahme 2** nennt ‚unverzüglich‘ eine Wertung; keine Funktion hat eine solche.
27. **§ 41, `organHaftung41`.** Die ungeeignete Stelle führt ohne Verschulden und ohne Schaden zu `besteht`. Das ist eine Lesart und steht nicht bei den Annahmen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| fehlendeAngaben33 | § 33 Abs 1, 2 | stimmt (Z 1 nur als ein Sammelpunkt) |
| eroeffnungsbilanzPflicht33, offeneSchritte33 | § 33 Abs 3 Satz 1, 2 | stimmt |
| stichtagZulaessig33 | § 33 Abs 3 Satz 3 | Nr. 5 |
| bilanzRechtzeitig33 | § 33 Abs 3 Satz 1 | stimmt |
| angabenBeiAnmeldung35, mitteilungspflicht35, anmeldungDurchVorstand35 | § 35 Abs 1, 2 | stimmt |
| unterrichtungspflicht35, folgenWeitererErwerb35 | § 35 Abs 3 | stimmt |
| wissenHintermann39, befreit39, angabenHaftung39, schaedigungHaftung39, ausfallHaftung39 | § 39 Abs 1 bis 4 | stimmt |
| gruenderSchuld39 | § 39 Abs 1 Satz 2 | Nr. 12 |
| hintermannHaftung39 | § 39 Abs 5 | Nr. 11 |
| verheimlicherHaftet40, mitwirkenderHaftet40, ankuendigerHaftet40 | § 40 | stimmt |
| organHaftung41 | § 41 | Nr. 27 |
| prueferErsatz42 | § 42 | stimmt (Grenzen aus dem UGB-Modul) |
| zeitsperreEntfaellt43, verzichtErlaubt43 | § 43 | stimmt |
| klageRechtzeitig44 | § 44 | stimmt |
| giltBeiNachgruendung47, sorgfaltsmassstab47 | § 47 | stimmt |
| gleichgestellt45, pflicht45, unwirksam45 | § 45 Abs 1, § 46 Abs 4 | stimmt |
| fehlendeSchritte45, beschlussZustande45 | § 45 Abs 2 bis 4 | stimmt |
| fehlendeUnterlagen46, gericht46, fehlendeAngaben46 | § 46 Abs 1 bis 3 | stimmt |
| gleichbehandlungVerletzt47a, haftetGlaeubigern48 | §§ 47a, 48 | stimmt |
| nebenpflichtMoeglich50, nebenpflichtAngegeben50, vertragsstrafe50 | § 50 | stimmt |
| rueckgewaehrVerboten52 | § 52 Satz 2 | Nr. 9 |
| anspruchAufGewinn52, verteilungErlaubt54 | §§ 52 Satz 1, 54 | stimmt |
| geleistet53, gewichtet53, gleichesVerhaeltnis53, verteilung53 | § 53 | Nr. 4, 6 |
| hindernisse54a | § 54a | stimmt bis auf Nr. 17 |
| verguetungZulaessig55 | § 55 | Nr. 14 |
| geschuetzt56, glaeubigerHaftung56, rueckforderung56 | § 56 Abs 1, 3 | Nr. 8; Rückzahlungen an die Gesellschaft mindern die Haftung im Modell nicht und sind nicht als Grenze genannt |
| ausgeuebtVon56, klageRechtzeitig56 | § 56 Abs 2, 4 | stimmt |
| aufforderungRichtig57 | § 57 Abs 1 | stimmt |
| folgenDesVerzugs57 | § 57 Abs 2, 3 | Nr. 16 |
| veroeffentlichungenGenuegen58, nachfristGenuegt58, zahlungVorFristablauf58, verlustig58, neueUrkundeVollstaendig58 | § 58 | stimmt (eine verspätete vierte Veröffentlichung macht drei rechtzeitige zunichte: Randfall) |
| ausfallHaftung58 | § 58 Abs 4 Satz 2 | Nr. 13 |
| vermutungNichtZuErlangen59, binnenZweiJahren59, vormannSchuld59, neueUrkundeAushaendigen59 | § 59 Abs 1, 2 | stimmt |
| verwertung59 | § 59 Abs 3 | Nr. 14 |
| befreiung60 | § 60 | stimmt |
| pflichtangaben61, fehlendeAngaben61, giltAlsAktionaer61, stimmrechtKreditinstitut61 | § 61 Abs 1, 2 | stimmt |
| umschreibung61 | § 61 Abs 3 | Nr. 14 |
| loeschungErlaubt61 | § 61 Abs 4 | stimmt |
| dividendeVerfallen61 | § 61 Abs 5 | Nr. 2, 7 |
| pruefpflicht62, zustaendig62, verweigerungErlaubt62, nominierungErsatzerwerber62 | § 62 Abs 1, 2, RS0134022 | stimmt |
| erwerberEintragbar62 | § 62 Abs 1 | Nr. 15 |
| entscheidung62, ersatzerwerberSperrt62 | § 62 Abs 3 | stimmt |
| uebernahme51 | § 51 Abs 1, 2 | Nr. 3 |
| strohmann51 | § 51 Abs 3 | stimmt; der Parametername `fuerRechnungDerGesellschaft` lässt das Tochterunternehmen weg |
| rechteAusuebbar63, vonEinemForderbar63, erklaerungAnEinenGenuegt63 | § 63 | stimmt |
| giltAlsInhaber64, besitzzeit64 | § 64 | stimmt |
| anteilEigen66 | § 66 Abs 1 Satz 3 | stimmt |
| ueberschuss65a, zuVeraeussern65a | § 65a Abs 1, 2 | Nr. 10 |
| veraeusserungRechtzeitig65a, einzuziehen65a | § 65a | Nr. 1 |
| kreditinstitutAusnahme65b, pfandnahmeErlaubt65b, verpfaendung65b | § 65b | stimmt |
| erwerbErlaubt66 | § 66 Abs 1 | stimmt |
| unwirksam66 | § 66 Abs 2 | Satz 1, 2 stimmt; Satz 3 Nr. 19 |

## Zusatzfragen

1. **Nachgründung.** Zehn Prozent des Grundkapitals, gemessen an der Vergütung; genau zehn genügt. Mehrere Verträge werden nicht zusammengerechnet (der Text sagt dazu nichts, das Modul auch nicht). Zwei Jahre und erstes Jahr einschließlich Jahrestag. Drei Viertel des vertretenen Kapitals immer, zusätzlich ein Viertel des gesamten bei Vertragsschluss im ersten Jahr. Ausnahmen, Naheverhältnis und die Folge bei fehlender Zustimmung oder Eintragung stimmen. § 45 Abs 2 Satz 2 und Abs 3 Satz 2 sind rechenbar (Nr. 18).
2. **Kapitalbindung.** Nr. 4, 6, 8, 9, 17. Rechenprobe § 53 von Hand: A und B je 100 000 Nennbetrag, A voll, B halb eingezahlt, Gewinn 10 000: vorweg 4 000 und 2 000, Rest je 2 000, also 6 000 und 4 000. Unterjährig: B zusätzlich 50 000 für 73 Tage, Gewinn 100 000: gewichtet ergäbe 50 800 und 49 200, das Modul gibt 50 000 und 50 000 (Nr. 6). § 54a: Hälfte der durchschnittlichen Dividende der letzten drei Jahre, Zustimmung des Aufsichtsrats; eine Satzungsermächtigung verlangt der Text nicht. RS0105536 passt: OGH 4Ob2078/96h sagt im Volltext, § 56 AktG räume der Aktiengesellschaft einen dem § 83 Abs 1 GmbHG gleichartigen Rückgewähranspruch ein.
3. **Haftung.** Verschulden je Personenkreis, Zeitraum des § 40 Z 3, Sperre und Minderheit (genau ein Fünftel sperrt), Ausnahme beim Vergleich und Beginn des § 44 stimmen. Die Gesamtschuld und die Beweislast des § 39 Abs 3 (‚befreit, wenn‘) sind nicht als Ergebnis abgebildet. Höchstbetrag über § 275 Abs 2 UGB ist angeschlossen. Nr. 11, 12.
4. **Einzahlung.** Dreimal, drei Monate, ein Monat, die Einzelaufforderung bei Vinkulierung, die Vermutung und die zwei Jahre stimmen. § 60 verbietet die Aufrechnung nur dem Aktionär und dem Vormann („sie können gegen diese Pflichten eine Forderung an die Gesellschaft nicht aufrechnen“); die Aufrechnung durch die Gesellschaft ist richtig ‚nicht geregelt‘.
5. **Aktienbuch.** Verfall „mit Ablauf des Geschäftsjahres, in dem der betreffende Gewinnverwendungsbeschluss gefasst wurde“: Zeitpunkt richtig, Übergang und Eintragungsstand falsch (Nr. 2, 7). Löschung, Zuständigkeit, wichtiger Grund, Gericht, Monatsfrist und RS0134022 stimmen.
6. **Eigene Aktien.** Nr. 1, 3, 10. Was ein Modul zu § 65 rechnen sollte:
   * Erwerbsgründe Abs 1, je mit eigener Bedingung: Z 1 notwendig zur Abwendung eines schweren, unmittelbar bevorstehenden Schadens (Wertung); Z 2 unentgeltlich oder Einkaufskommission durch ein Kreditinstitut; Z 3 Gesamtrechtsnachfolge; Z 4 Ermächtigung der Hauptversammlung, höchstens 30 Monate, zum Angebot an Arbeitnehmer, leitende Angestellte, Vorstand oder Aufsichtsrat (auch verbundener Unternehmen); Z 5 Entschädigung von Minderheitsaktionären, soweit gesetzlich vorgesehen; Z 6 Beschluss zur Einziehung; Z 7 Kreditinstitut, Wertpapierhandel, Handelsbestand höchstens fünf Prozent am Ende jedes Tages, niedrigster und höchster Gegenwert, höchstens 30 Monate; Z 8 börsennotiert, Ermächtigung höchstens 30 Monate. Handel als Zweck ausgeschlossen; Ermächtigung zur Einziehung möglich.
   * Abs 1a: Inhalt des Beschlusses (Z 4, 8), Veröffentlichung bei Börsennotierung (Z 4, 6, 8 und Veräußerung außer nach Z 7). Abs 1b: § 47a, Börse oder öffentliches Angebot genügen; andere Veräußerung nur mit Beschluss oder Ermächtigung.
   * Abs 2: Zehn-Prozent-Grenze samt Bestand (Z 1, 4, 7, 8); Rücklage nach § 229 Abs 1a UGB (Z 1, 4, 5, 7, 8); volle Leistung des Ausgabebetrags (Z 1, 2, 4, 5, 7, 8). Abs 3 Bericht. Abs 4: Erwerb wirksam, schuldrechtliches Geschäft insoweit unwirksam. Abs 5: keine Rechte; Tochter und Treuhänder ohne Stimm- und Bezugsrecht.
   * Anschluss: Das Ergebnis speist `zuVeraeussern65a` (getrennt nach zulässig und unzulässig, mit dem Anteil aus `anteilEigen66`), `erwerbWaereZulaessig` in `pfandnahmeErlaubt65b`, `verstoss` in `unwirksam66`, `nachVorschriftenZulaessig` in `erwerbErlaubt66` und den Fall ‚zulässig‘ in § 52.
   * `GmbHG/Teilung79` rechnet schon sinngemäß: Abs 1 Z 2 (unentgeltlich), Z 3, Z 5, Abs 2 Satz 2 und 3, Abs 4 Satz 1; nicht Abs 3, Abs 4 Satz 2, Abs 5.
7. **§§ 33, 35.** Drei Monate und Aufsichtsrat stimmen, neun Monate Nr. 5. Einpersonen-Gesellschaft stimmt.
8. **Fragen.** Alltagssprache und ‚Sie‘ passen; Nr. 22 bis 24. Naheliegend fehlt: ‚Sie haben Ihre Einlage nicht gezahlt: Können Sie die Aktie verlieren?‘
9. und 14. **Verhältnis zu anderen Modulen.** `AktG/Grundzuege` wird angeschlossen, kein Widerspruch gesehen. Paket 1: `gericht46` (§ 46 Abs 2) ist ähnlich gebaut wie die Ablehnung nach § 31 in `PruefungAnmeldung`, mit anderer Eingabeform; beim Zusammenführen angleichen. § 63 und `GmbHG` § 80 sind gleichartige Regeln für verschiedene Gesetze. GmbHG § 82 wird wiederverwendet. Funktionen ohne Nutzen: Nr. 20.
10. **Rechenproben von Hand.** Eintragungsfolgen: Eintragung 2. März, Ende 2. Juni 2026. Haftung: Grundkapital 7 000 000, Widerspruch 1 400 000 sperrt, 1 399 999 nicht. Nachgründung: Grundkapital 7 000 000, Vergütung 700 000 erfasst; Ja-Kapital 1 750 000 ist genau ein Viertel. Kapitalbindung: Frage 2. Einzahlung: Fristablauf 1. Juni 2026, erste Veröffentlichung bis 1. März (Sonntag), letzte bis 1. Mai. Aktienbuch: Rechtskraft 2. März, Zugang bis 2. April 2026. Eigene Aktien: Grundkapital 1 000 000, Anteil 110 000, Überschuss 10 000. Alle wie im Modul.
11. **Nicht modelliert.** Trägt: `p33/abs3/satz4`, `p46/abs3/satz1`, `p62/abs1/satz2` (kein Modul zum WechselG), `p62/abs3/satz4`. Teilweise: `p66/abs1/satz4` (§ 65 Abs 3 und 4 fehlen mit § 65). Trägt nicht: Nr. 18.
12. und 13. Nr. 8, 10, 14, 16, 19, 20.
15. **Übergang.** Vor den Fassungen antworten die Funktionen `none`. § 262 Abs 34 ist für §§ 51 und 66 richtig angewandt und erklärt. § 262 Abs 32 (§ 61 Abs 5) fehlt (Nr. 2).
16. **Werkzeuge** siehe unten.

## Rechtsprechung

| Rechtssatz | Einordnung |
|---|---|
| RS0125867 (OGH 6Ob162/09f, Entscheidungstext gelesen) | passt (Vorfassung; `offen` begründet) |
| RS0135426, RS0135503 | passt |
| RS0123693, RS0120539 | passt |
| RS0128186, RS0128185, RS0049330 | passt |
| RS0115008 | passt |
| RS0105536 | passt (Volltext 4Ob2078/96h) |
| RS0105535, RS0105532, RS0105540 | passt |
| RS0080295 | **nicht** (Nr. 4) |
| RS0126930 | passt |
| RS0035082, RS0049347, RS0049351, RS0128832 | passt (als nicht gerechnet) |
| RS0132794, RS0132795, RS0132796, RS0132797, RS0134022 | passt |
| RS0134442, RS0134443, RS0133131 | passt; zu RS0133131 siehe Nr. 1 |

**VwGH und VfGH nachgeholt** (nur Rechtssätze nach Norm): VwGH zu §§ 45 und 52 je 0; zu §§ 61 und 62 derselbe eine, VwGH 2005/16/0223 (zur Einschränkung des Mitgliederwechsels bei Namensaktien durch Vinkulierung), ändert kein Ergebnis. VfGH zu §§ 52, 61, 62 je 0; zu § 45 ein Treffer, nicht gelesen, den angeführten Normen nach eine Abgabensache. Entscheidungstexte dieser Gerichte nicht durchsucht.

## Werkzeuge

* `stellen --streng`: 77/77 Absätze, 134/134 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise.
* `zitate_gate`: keine Meldung zu AktG (der Lauf meldet nur den Bestand).
* `kernlogik`: keine harten Verstöße; die zwei Warnungen betreffen andere Module.
* `doppelte-saetze`, `spannung-namen`: keine Treffer zu den neuen Modulen. Spannungen tragen die Art ‚Wortlautfragen‘; jeder Modulkopf hat einen verständlichen Abschnitt **Befunde**.
* Mutation nicht wiederholt; die Zahlen des Paketberichts und ‚alle 17 gleichwertig‘ sind nicht nachgeprüft.

## Satz für Satz

In Ordnung: §§ 35, 40, 43, 44, 47a, 48, 50, 54, 60, 63, 64, 65b. Mit Befund: § 33 (5, 26), § 39 (11, 12), § 41 (27), § 42 (25, Prosa), § 45 (18), § 46 (18), § 47 (20), § 51 (3), § 52 (9), § 53 (4, 6), § 54a (17), § 55 (14), § 56 (8), § 57 (16, 19), § 58 (13), § 59 (14, 18, 19), § 61 (2, 7, 14), § 62 (15, 19), § 65a (1, 10), § 66 (19).

## Eigene Mutanten

keine (laut Auftrag).

## Gegenprobe Offenes Recht

nicht gemacht.

## RIS-Schreibfehler

§ 33 Abs 3 Satz 4: „Eröffungsbilanz“. § 64 Satz 2: Verdacht auf ein fehlendes Komma nach ‚unentgeltlich‘; ungeprüft, das Modul folgt dem RIS-Text.

## Nicht geprüft

Bau und Sätze in Lean; Mutation; die Vorfassungen außer über § 262; die Fassung des § 275 UGB je Zeitraum; Entscheidungstexte außer 6Ob162/09f und 4Ob2078/96h (beide nur an den einschlägigen Stellen).

## Ergebnis

Klasse 1: 5 · Klasse 2: 13 · Klasse 3: 3 · Klasse 4: 6 · zusammen 27.

| Nr. | Befund in einer Zeile |
|---|---|
| 1 | § 65a: ‚einziehen‘ auch für erlaubte Aktien unter zehn Prozent |
| 2 | § 61 Abs 5: Verfall auch für Beschlüsse vor Oktober 2014 |
| 3 | § 51 Abs 1: Eigenzeichnung als Gründer oder über Bezugsrecht ‚nicht geregelt‘ |
| 4 | § 53: RS0080295 sinnentstellend gekürzt, Rumpfjahr mit vollen vier Prozent |
| 5 | § 33: neun Monate am Monatsende zu eng |
| 6 | § 53: Zeit zählt nicht bei gleichen Summen |
| 7 | § 61 Abs 5: Eintragungsstand ohne Zeitpunkt |
| 8 | § 56: guter Glaube als `Bool` |
| 9 | § 52: unzulässiger Aktienerwerb zum Marktpreis unbelegt erlaubt |
| 10 | § 65a: zwei Pflichten hinter einem `Bool` |
| 11 | § 39 Abs 5: Hintermann nur nach Abs 1 Satz 1 |
| 12 | § 39 Abs 1 Satz 2: bloße Addition ohne Haftungsgrund |
| 13 | § 58 Abs 4: `some 0` für den nicht Ausgeschlossenen |
| 14 | §§ 55, 59, 61: Umkehrschlüsse |
| 15 | § 62: Eintragung ‚ja‘ trotz Vinkulierung |
| 16 | § 57: ‚nicht ausgeschlossen‘ als `besteht` |
| 17 | § 54a: Halbjahr fest sechs Monate |
| 18 | Vier Gründe bei ‚nicht modelliert‘ tragen nicht |
| 19 | Vier @key ohne Rechnung |
| 20 | Durchreicher und Konstanten |
| 21 | Fehlende Grenztests |
| 22 | Frage Dividende: falsche Entwarnung |
| 23 | Frage Zustimmung: ‚gleiche Bedingungen‘ fehlt |
| 24 | Frage Grundstück: Bericht, Prüfung, Nahestehende fehlen |
| 25 | Gruendungshaftung39: doppelte Einträge, Modultabelle lückenhaft |
| 26 | Eintragungsfolgen33: Annahme ohne Funktion |
| 27 | § 41: Lesart nicht genannt |

**Urteil: nicht reif.** Die Korrekturen sind einzeln klein, aber Nr. 1 bis 4 geben falsche Antworten (Nr. 1 durch einen Satz festgeschrieben), und § 65 fehlt noch.

## Erledigung

Stand 24. Dezember 2026, Claude Sonnet 5.6. Jeden Befund am Normtext nachgelesen; alle 27 tragen.

| Nr. | Erledigung |
|---|---|
| 1 | `veraeusserungRechtzeitig65a` und `einzuziehen65a` nehmen Grundkapital und Anteile; ist nichts zu veräußern, gibt es weder Frist noch Einziehung. RS0133131 als Satz `behalten_auf_dauer_ag65a`. |
| 2 | `dividendeVerfallen61` nimmt den Tag des Gewinnverwendungsbeschlusses; vor dem 1. Oktober 2014 `none` (§ 262 Abs 32). |
| 3 | Zeichnung durch die Gesellschaft ist auch als Gründer und über ein Bezugsrecht ausgeschlossen. |
| 4 | RS0080295 nach dem Volltext 1Ob586/94 zitiert; die vier Prozent werden im Rumpfjahr zeitanteilig gerechnet. Das überträgt eine Entscheidung zu Prozentsätzen der Satzung auf den gesetzlichen Satz und steht als Lesart unter den Spannungen. |
| 5 | Neun Monate rückwärts von der Errichtung, Grenztest am Monatsende. |
| 6 | Gehen ‚nach den Summen‘ und ‚nach der Zeit‘ auseinander, ist das Ergebnis `offen`; die Rechenproben stehen als Sätze. |
| 7 | Gefragt ist die Eintragung bis zum Ablauf des Geschäftsjahres. |
| 8 | Guter Glaube ist eine `Wertung`. |
| 9 | Unzulässiger Aktienerwerb ohne Rückgewähr nach dem Fremdvergleich: `offen`, mit Spannung. |
| 10 | Zwei Mengen: verbotswidrig erworben (ein Jahr) und zulässig, aber über zehn Prozent (drei Jahre). |
| 11 | `hintermannHaftung39` rechnet alle Fälle des § 39; dazu `hintermannSchuld39`. |
| 12 | `gruenderSchuld39` hängt an Haftungsgrund und Befreiung. |
| 13 | Ohne Ausschluss `none` statt null. |
| 14 | Die drei Umkehrschlüsse ergeben ‚nicht geregelt‘. |
| 15 | `erwerberEintragbar62` verlangt bei vinkulierten Aktien Zustimmung oder Gestattung. |
| 16 | Weiterer Schaden ist `offen`, nicht `besteht`. |
| 17 | `haelfteVorbei54a` rechnet mit dem Ende des Geschäftsjahres. |
| 18 | §§ 45 Abs 2 Satz 2 und Abs 3 Satz 2 an `Satzung` und `PruefungAnmeldung` angeschlossen; § 46 Abs 5 gerechnet; § 179 Abs 3 Satz 2 bis 6 als `versteigerung59`. |
| 19 | §§ 57 Abs 1, 59 Abs 1 Satz 2 und 66 Abs 2 Satz 3 werden gerechnet; § 62 Abs 1 Satz 1 ist als nicht modelliert geführt. |
| 20 | `sorgfaltsmassstab47`, `anmeldungDurchVorstand35`, `neueUrkundeVollstaendig58`, `nebenpflichtAngegeben50`, `pruefpflicht62` gestrichen; `aufforderungRichtig57` und `ausgeuebtVon56` durch `zahlungGeschuldet57` und `klagebefugt56` ersetzt; `giltAlsAktionaer61` und `giltAlsInhaber64` haben eine Bedingung; das feste Feld zur Stimmabgabe ist durch ein gerechnetes ersetzt. `anteilEigen66` bleibt: Es zählt die drei Quellen des § 66 Abs 1 Satz 3 ab dem Geltungsbeginn. |
| 21 | Grenztests ergänzt (Bezugsrecht, Monatsende, alter Beschluss, Vinkulierung, Rumpfjahr, beide Mengen). |
| 22 bis 24 | Die drei Antworten beginnen mit Ja oder Nein und nennen die fehlenden Punkte. Neue Frage zur nicht gezahlten Einlage. |
| 25 | Doppelte Einträge entfernt, Modultabelle ergänzt. |
| 26 | Annahme gestrichen. |
| 27 | Lesart steht bei Annahmen und Spannungen. |

**§ 65:** neues Modul `AktG/ErwerbEigenerAktien65` nach Zusatzfrage 6, angeschlossen an §§ 52, 65a, 65b, 66 und für die
Rücklage an `GmbHG/Teilung79`.

**Offen:** § 65 Abs 3 und die Befugnis zur Einziehung nach Ermächtigung sind nicht gerechnet. Von den 12 Rechtssätzen zu
§ 65 sind nicht alle gelesen. VwGH und VfGH sind zu § 65 nicht abgefragt. Die Lesarten zu § 53 und § 65 (Handel und Z 7,
‚soweit‘) haben keinen Beleg. Beim Nachprüfen waren es 21 Abrufe im RIS statt höchstens 20, davon eine Entscheidung im
Volltext.

**Mutation** (`tools/mutiere.py`, `-j 1`, geänderte und neue Definitionen): 453 Mutanten, 368 gültig, 360 getötet, 8
überlebt. Alle 8 sind gleichwertig: vertauschte Argumente einer symmetrischen Verknüpfung (`geschuetzt56`,
`hintermannHaftung39`, `hintermannSchuld39`, `versteigerung59`, Gleichbehandlung in § 65), `<` gegen `≤` an der
Vier-Prozent-Schwelle, wo beide Zweige denselben Betrag geben, und in § 65 zwei Zweige, die das Ergebnis nicht erreicht
(Gleichbehandlung vor 1996, Überschreitung eines fehlenden Anteils).
