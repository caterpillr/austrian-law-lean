# Review NO, Paket 3 (§§ 58 bis 87d), Stand no-3 (021f82cab)

Urteil: **nicht reif**. Mehrere Stellen rechnen oder sagen falsches Recht, darunter zwei der drei neuen Bürgerfragen. Die Einzelfixes sind klein, zusammen ist es mehr als ein kleiner Fix.

Zahl: Klasse 1: 14, Klasse 2: 10, Klasse 3: 4, Klasse 4: 6.

## Befunde

### Klasse 1: falsches Recht
1. § 69b, `frage_notar_video` (Fragen/Rechtsberufe): „seit Juli 2022“ ist falsch. Richtig: § 69b gilt seit 1. 1. 2019 (§ 189 Abs 10), die damalige Einschränkung entfiel mit 1. 1. 2021 (§ 189 Abs 14); ab Juli 2022 rechnet nur das Modell.
2. §§ 83 Abs 5, 84 Abs 1a, `frage_notar_zugang`: „Die Antwort der anderen Person steht nur dann im Protokoll, wenn sie das will und unterschreibt“ gilt nicht bei Erklärungen mit Fristaufforderung. Richtig: dort hält der Notar nach Fristablauf fest, ob und mit welchem Inhalt eine Antwort eingelangt ist (§ 83 Abs 5 Satz 3, § 84 Abs 1a). Auch der Doc-Text zu `antwortAufnehmen83` braucht diese Ausnahme.
3. § 62 Abs 1, `frage_notar_deutsch`: „Wenn Sie es ausdrücklich verlangen“ lässt das Verlangen einer Partei genügen. Richtig: die Parteien müssen es verlangen.
4. §§ 60 Abs 3, 57 Abs 3 (`p60/abs3`), NO/NotariatsaktZeugen.lean:186 ff: `.familie` setzt `verhaeltnisNachParagraph33 := false` und löscht damit auch ein Verhältnis zum Notar oder zu einem anderen Beteiligten (Test Zeile 195 behauptet das). Richtig: unschädlich ist nur die Nähe zur vertretenen Partei; die übrigen Ausschlussgründe bleiben getrennte Eingaben.
5. § 58 Abs 1 und 2, `zeugenRechtzeitig58`, NO/NotariatsaktZeugen.lean:80: notwendige, aber wirksam vom Vorlesen ausgeschlossene Zeugen ergeben `.ausgeschlossen` (Test Zeile 112). Richtig: die Ausnahme des Abs 2 muss in dieselbe Rechnung.
6. § 69a Abs 2 (`p69a/abs2/satz1`), `stand69a`, NO/NotariatsaktVollmacht.lean:200: `stichtag < d` ergibt immer `.schwebend`, auch wenn die Frist am Stichtag schon abgelaufen ist und die Vollmacht erst später einlangt. Richtig: dann `.nichtErlangt`.
7. § 69a Abs 2 (`p69a/abs2/satz2`), `fristEnde69a`, Zeile 175: ein vereinbarter Tag über sechs Monate oder fehlende Anführung ergibt `none` und damit immer `.offen`, auch bei Vorlage ein Jahr später oder innerhalb von 30 Tagen (Test um Zeile 282). Richtig: was unter beiden Lesarten feststeht (innerhalb 30 Tagen: öffentliche Urkunde; nach vereinbartem Tag bzw. sechs Monaten: nicht erlangt), ist auszugeben.
8. § 69b Abs 4 (`p69b/abs4`), `reihenfolgeEingehalten69b`, NO/NotariatsaktOnline.lean:180: `.elektronischDannAusdruck` mit `!anwesendeHaendisch` ist auch dann `true`, wenn die verbundenen Parteien nicht zuerst unterschrieben haben (Test Zeile 241). Richtig: unterschreibt niemand händisch, gilt Abs 4 Satz 1 (verbundene zuerst).
9. § 68 Abs 1 lit g Satz 3 (`p68/abs1/litg/satz3`), `zeichnungGehoerig68`, NO/NotariatsaktMaengel.lean:142: eine Unterschrift beim elektronischen Akt ist stets `false`, obwohl derselbe Satz den Fall des § 69b Abs 4a ausnimmt. Richtig: Eingabe für diesen Fall.
10. § 82 Abs 2 Satz 3, `zusatzZeugen82`, NO/Beglaubigungen.lean:368: beim nicht schreibkundigen Zeugen wird ein „zuzuziehender“ weiterer Zeuge (Zahl 1) erfunden; bestätigt wird durch den bereits mitwirkenden zweiten Zeugen. Die 0 für Schreibkundige ist zudem eine Zahl, die der Text nicht nennt. Richtig: nur für die nicht schreibkundige Partei eine Zahl, sonst den Ablauf beschreiben.
11. § 87d, `amtsbestaetigungFaellig87d`, NO/FreiwilligeFeilbietung.lean:301: die beigeheftete Abschrift ist Bedingung der Fälligkeit (Test um Zeile 356). Richtig: das Beiheften gehört zur Ausstellung der Bestätigung, nicht zu ihrer Voraussetzung.
12. § 75 Abs 2 bis 4 (`p75/abs2`), `anmerkung75`, NO/NotariellesTestament.lean:214: vor dem 1. 8. 2026 wird bei übergebener schriftlicher Anordnung nur „auf der Anordnung“ ausgegeben. Richtig: nach `NOR40015725` kommt die Anmerkung auf der Schrift zu der auf dem Protokoll hinzu, soweit dieses besteht („so ist der Widerruf auf dem ursprünglich aufgenommenen Protokolle, und wenn … auf dieser selbst … anzumerken“).
13. § 71 (`p71`), `folge71`, NO/NotariellesTestament.lean:142: bei nicht mündlicher Anordnung `belehren = .nein` und `vorstellungAnfuehren = .nein`. § 71 sagt dazu nichts; die allgemeine Belehrungspflicht des Notars bleibt (vgl. OGH RS0026322, 7 Ob 568/86). Richtig: nicht geregelt statt nein.
14. § 61 und § 59 ff vor dem 19. 7. 2024, `erfordernisse`/`vertrauenspersonTauglich60`: für frühere Stichtage werden „hochgradig hörbehindert“ sowie die Nähe durch eingetragene Partnerschaft und Pflegeelternschaft mitgerechnet, die `NOR40015708`, `NOR40114714`, `NOR40114715` nicht kennen; der Modulkopf nennt nur die Zahl der Vertrauenspersonen als Unterschied. Richtig: alte Fassung nach altem Wortlaut rechnen oder `none`.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp
15. §§ 66, 68 (`urkundenkraft66`, NotariatsaktMaengel.lean:235): nimmt fertige Wertungen als Eingabe und ist nicht mit `fehlend68`, `zeichnungGehoerig68`, `notarfertigung68`, den §§ 58 bis 65 oder §§ 54, 55 verbunden; nur `videoAngaben69b` ruft sie auf. Richtig: eine Rechnung, die aus den Mängeln den Verlust der Urkundenkraft ableitet.
16. § 69b (`videoNotariatsakt69b`): die elektronische Signatur aller Unterfertigenden (§ 68 Abs 1 lit g Satz 4) ist keine Voraussetzung. Richtig: als Voraussetzung mit der Ausnahme des Abs 4a.
17. § 189 Abs 22 NO, `gueltigkeitUnberuehrt189` (NotariellesTestament.lean:178): § 189 steht weder in `stand/` noch wird er zitiert, obwohl eine Funktion ihn rechnet; das Merkmal „nach diesen Bestimmungen … errichtet“ fehlt. Richtig: § 189 erfassen und zitieren, Merkmal ergänzen.
18. § 83 Abs 5, `antwortRechtzeitig83` `.fixerTag` (Bekanntmachung.lean:163): endet die fix bestimmte Frist an Sonn- oder Feiertag, ist das Ergebnis `.offen`, obwohl § 903 Satz 3 ABGB den „bestimmten letzten Tag“ verschiebt. Richtig: Verschiebung rechnen (vorbehaltlich abweichender Vereinbarung), oder begründen, warum § 903 nicht gilt.
19. §§ 83 bis 86a, `frage_notar_zugang`: gefragt ist, wie man beweist, dass die Erklärung „wirklich bekommen“ wurde; § 86a macht nur die ordnungsgemäße Bekanntmachung nachgewiesen, auch beim Ersatzweg des § 85. Die Antwort sagt nicht, dass das nicht in jedem Fall Zugang im Sinn des § 862a ABGB ist. Richtig: diesen Satz ergänzen.
20. § 82 Abs 3 Satz 2, `unterschriftenort82`: das gesonderte Blatt fehlt als Fall, der Schlüssel bei `vermerkblatt82` wird nicht gerechnet. Richtig: Parameter ergänzen oder `@nicht-modelliert`.
21. § 86 (`p86/abs1/satz2`, `abs2`), `schriftlichesVerlangen86`: gibt nur `v != muendlich` zurück; Ersatz des Protokollansuchens, Beiheften und Anführen in der Beurkundung fehlen. Richtig: diese Folgen ausgeben.
22. § 62a `gegenueberstellung62a`: die Bedingung „von allen Parteien als verbindlich anerkannten Text“ fehlt als Merkmal. § 69 Abs 2 Satz 3 `anschluss69`: das „kann“ (Hinweis auf die Speicherung) erscheint als einzige Möglichkeit. Richtig: Merkmal ergänzen bzw. beide Wege ausgeben.
23. §§ 59 bis 61 `erfordernisse`: mehrere Lagen liefern doppelte Einträge `.vertrauensperson` (liest sich als zwei Personen, vor 2024 als 1+2); eine blinde, gehörlose Person „mit Lesen“ ergibt „selbst lesen“ (Test um Zeile 204); § 60 Abs 4 wird nur auf nicht lesende Gehörlose angewandt, eine nicht benannte Lesart. Richtig: Einträge zusammenführen, unmögliche Kombination ausschließen, Lesart nennen.
24. § 67 Abs 2 `dritterZeugeEntfaellt67`: rechnet ab 1989 mit der Zeugenfähigkeit des ABGB in der Fassung ab 2017. Richtig: ab 1. 1. 2017, davor `none`.

### Klasse 3: schwacher Satz oder Test
25. `no_vollmacht_beispiele` gibt es in NO/NotariatsaktVollmacht.lean:247 und NO/Wirkungskreis.lean:370 (`doppelte-saetze.py`). Richtig: umbenennen.
26. Die Tests zu Nr. 4, 5, 7, 8 und 11 schreiben das falsche Ergebnis fest; mit dem Fix mitziehen.
27. § 65 Abs 3 `dolmetscherFuerZeugen65`: „entbehrlich“ wird als `.ausgeschlossen` ausgegeben (liest sich als Verbot). Richtig: eigener Wert oder „Pflicht: nein“.
28. `folge835`, `sprachregelnAnwendbar72`, `regelung76` reichen Eingaben durch oder zählen eine Liste auf; `folgeFehlendeUnterschrift87.wirksamkeitBeruehrt` ist konstant, `notarAbschluss69b` liefert stets eine einelementige Liste. Richtig: streichen oder mit Rechnung versehen.

### Klasse 4: Prosa und Zuordnung
29. `@key` an Stellen ohne Rechnung: `p62/abs1/satz2`, `p63/abs2/satz2` (Anführung), `p82/abs5`, `p69/abs1/satz2`, `p69/abs3/satz2`, `p77/abs2`, `p78/abs3/satz1` und `satz4`, `p82/abs4/satz4`, `p69b/abs4a/satz7`, `p87c/abs1/satz3`. Richtig: rechnen oder `@nicht-modelliert`.
30. NO/FreiwilligeFeilbietung.lean:67: §§ 85 und 86 EO seien „Versteigerung beweglicher Sachen“; § 85 EO ist die allgemeine Versteigerungsregel (Abs 9 nennt unbewegliche Sachen).
31. NO/FreiwilligeFeilbietung: „Nicht abgefragt: VwGH“; es gibt VwGH Ra 2020/11/0196 (25. 2. 2022) zu §§ 87a ff (Feilbietung im Grundverkehrsrecht). Ändert kein Ergebnis, gehört aber in den Kopf.
32. NO/NotariatsaktMaengel.lean:129: Doc nennt `nameBeigesetztVon`, das es nicht gibt. `geschaeftsregisterNoetig77` antwortet ab 2022, der Kopf sagt § 77 werde ab 2008 gelesen.
33. Veraltet: „Nicht modelliert“ in NO/Beurkundung (§§ 58 bis 61, § 80 sind jetzt da) und in ABGB/TestamentForm.lean:339 („§§ 67 und 70 bis 75 … nicht modelliert“).
34. § 69b Abs 2: die Verordnung dazu (NEIV, BGBl II 2019/1) wird „nicht gelesen“ genannt. Sie ist im RIS abrufbar und regelt Schulung, Raum, Tonaufzeichnung, Bildschirmkopien, Kopfbewegung, Seriennummer und zwingenden Abbruch (§§ 2 bis 4). Richtig: im Kopf nennen, dass `identitaetSicher` diese Anforderungen mitmeint.

## WORTVERGLEICH

| Funktion | Stelle | Ergebnis |
|---|---|---|
| zeugenRechtzeitig58 | § 58 Abs 1 | Abweichung (Nr. 5) |
| ausschlussVomVorlesen58 | § 58 Abs 2 | stimmt |
| vertrauenspersonenSprachbehindert, erfordernisseLage | §§ 59 bis 61 | stimmt für geltende Fassung; alt Nr. 14 |
| erfordernisse | §§ 59 bis 61 | Abweichung (Nr. 14, 23) |
| vertrauenspersonTauglich60 | § 60 Abs 3 | Abweichung (Nr. 4) |
| Qualifikation.genuegt, fremdspracheZulaessig62, uebersetzungEntbehrlich62 | § 62 | stimmt |
| gegenueberstellung62a | § 62a | Abweichung (Nr. 22) |
| dolmetscherEntbehrlich63, -Noetig63, -Tauglich63, fernuebersetzung63 | § 63 | stimmt |
| schritte64 | § 64 | stimmt |
| dolmetscherFuerZeugen65, verstaendlichmachung65 | § 65 | Ergebnistyp Nr. 27; sonst stimmt |
| fehlend68, unterschriftenVollstaendig68, identitaetszeugeOrt68, notarfertigung68, angabenVollstaendig682 | § 68 | stimmt |
| zeichnungGehoerig68 | § 68 Abs 1 lit g | Abweichung (Nr. 9) |
| urkundenkraft66, formgueltig66 | §§ 66, 68, 69b | Inhalt stimmt, unverbunden (Nr. 15) |
| formGenuegt69, vorlage69, prokura69 | § 69 | stimmt |
| anschluss69 | § 69 Abs 2 | Abweichung (Nr. 22) |
| errichtungMoeglich69a, hoechstfrist69a, rechtzeitig69a, herausgabe69a, belehrungErfuellt69a | § 69a | stimmt |
| fristEnde69a, stand69a | § 69a Abs 2 | Abweichung (Nr. 6, 7) |
| unterbleibt69b, unterbrechung69b, videoAngaben69b, notarAbschluss69b | § 69b | stimmt |
| videoNotariatsakt69b | § 69b Abs 1 bis 3 | Abweichung (Nr. 16) |
| reihenfolgeEingehalten69b | § 69b Abs 4 | Abweichung (Nr. 8) |
| abgbVerweise70, abgbVerweise67, elektronischeErrichtung67, formNotariell70, erfordernisse72, sprachregelnAnwendbar72, handzeichenHindernis73, siegelUmschlag73, formWiderruf75 | §§ 67, 70, 72, 73, 75 | stimmt |
| dritterZeugeEntfaellt67 | § 67 Abs 2 | Nr. 24 |
| folge71 | § 71 | Abweichung (Nr. 13) |
| gueltigkeitUnberuehrt189 | § 189 Abs 22 | Nr. 17 |
| anmerkung75 | § 75 Abs 2 bis 4 | Abweichung (Nr. 12) |
| regelung76, beweiskraft76 | § 76 | stimmt |
| berufen77, auslassungenKenntlich77, klauselAngaben77, geschaeftsregisterNoetig77 | § 77 | stimmt (Stand Nr. 32) |
| uebersetzungBeurkunden78, landessprachen78, verbindung78 | § 78 | stimmt |
| vermerkVollstaendig80, identitaetsvermerk80, haftungIdentitaet80, lebenszeugnisErteilen81, zeugnisVollstaendig81 | §§ 80, 81 | stimmt |
| inBeurkundungsregister82, vermerkblatt82, anerkennungErsetzt82 | § 82 | stimmt |
| zusatzZeugen82 | § 82 Abs 2 Satz 3 | Abweichung (Nr. 10) |
| unterschriftenort82 | § 82 Abs 2, 3 | Nr. 20 |
| berufen83, elektronisch83, muendlichGehoerig83, folge835, schriftlicherWeg83 | § 83 | stimmt |
| antwortAufnehmen83 | § 83 | Doc ohne Ausnahme (Nr. 2) |
| antwortRechtzeitig83 | § 83 Abs 5 | Nr. 18 |
| beurkundungAn84, beurkundungVollstaendig84, antwortInBeurkundung84, angaben841a, haftungIdentitaet84 | § 84 | stimmt |
| ersatzweg85, vorgangAngefuehrt85, bekanntmachungNachweis86a | §§ 85, 86a | stimmt |
| schriftlichesVerlangen86 | § 86 | Nr. 21 |
| protokollVollstaendig87, formProtokoll87, zuUnterschreiben87, folgeFehlendeUnterschrift87, haftungIdentitaet87, teilBeurkundung87 | § 87 | stimmt |
| auftragVollstaendig87a, fehlend87a, rangordnungGenuegt87a, darfErstellen87a, verbesserungsanleitung87a, kosten87a | § 87a | stimmt |
| ediktsdauerGenuegt87b, ediktVollstaendig87b, zuVerstaendigen87b | § 87b | stimmt |
| durchfuehrende87c, protokollGehoerig87c, unterworfen87c, unterfertigtVorher87c, machthaberZulaessig87c, regelquelle87c, meistbotRichtigErlegt87c, rueckzug87c | § 87c | stimmt |
| amtsbestaetigungFaellig87d | § 87d | Abweichung (Nr. 11) |
| amtsbestaetigungReicht87d | § 87d Satz 3, 4 | stimmt |

## Antworten zu den Fragen

1. §§ 58 bis 61: Zeugen durchgehend bei jeder Lage; Verzicht auf Anwesenheit beim Vorlesen bei Behinderung und ohne Dolmetscher richtig ausgeschlossen. Mängel: Nr. 4, 5, 14, 23. Stichtag 19. 7. 2024 stimmt (§ 189 Abs 18, Inkrafttretensdatum im RIS).
2. §§ 62 bis 65: Befugnis, kumulative Voraussetzungen ohne Dolmetscher, Fernübersetzung ab 1. 8. 2024 stimmen. Mängel: Nr. 3, 22, 27.
3. §§ 66, 68, 69b: Ausnahmen § 68 Abs 2 letzter Satz eingehalten. `formgueltig66` ist belegt: VwGH 92/16/0102 (17. 2. 1994), eigene Begründung des Gerichts: »bei Verstoß gegen diese Normen liegt somit kein formgültiger Vertrag vor, wenn das Gesetz (z.B. § 76 Abs. 2 GmbHG) einen Notariatsakt fordert«; OGH 2 Ob 13/18b (30. 10. 2018): »so ist der Notariatsakt ebenso wie im Fall des § 66 NO ungültig«. Eine Umdeutung in eine Privaturkunde rechnet das Modul nicht; die beiden Entscheidungen äußern sich in den gelesenen Stellen nicht dazu. Keine gemeinsame Rechnung mit §§ 54, 55 (Nr. 15).
4. § 69/69a: Abs 1a und 3 stimmen. Verschiebung an freien Tagen wird als offen geführt, was zu „einlangt“ vertretbar ist. Mängel: Nr. 6, 7. Ohne Zustimmung aller gilt im Modell richtig die 30-Tage-Frist; die `none`-Fälle betreffen nur zu lange Vereinbarung und fehlende Anführung.
5. § 69b: letztwillige Anordnungen richtig ausgeschlossen. Mängel: Nr. 8, 16, 34.
6. §§ 67, 70 bis 75: Inkrafttreten 1. 8. 2026 und Übergangssatz stimmen mit § 189 Abs 22; der Kundmachungstext von BGBl I 62/2026 selbst wurde nicht gelesen. § 189 gehört in `stand/` und als Zitat (Nr. 17). Zeugenzahl und Fähigkeit: kein Widerspruch zu ABGB/TestamentForm gefunden. § 75 betrifft den Widerruf mit der Kraft einer notariellen Anordnung; kein Widerspruch zu § 719 ABGB gefunden. Mängel: Nr. 12, 13, 24.
7. §§ 76 bis 82: § 77-Ausnahmen stimmen. §§ 80, 81 erst ab 1. 8. 2024 und davor `none` ist ehrlich; ein Anschluss an die frühere Fassung wäre möglich, ist aber nicht nötig. Anerkennung (§ 82 Abs 4) stimmt. Mängel: Nr. 10, 20.
8. §§ 83 bis 86a: mündlicher und schriftlicher Weg stimmen. § 86a betrifft nur die Bekanntmachung (Nr. 19). Mängel: Nr. 2, 18, 21.
9. §§ 87 bis 87d: Inhalt, zehn Monate gegen die Jahresfrist ab Bewilligung (§ 55 GBG), drei Wochen Ediktsdatei, Vollmacht höchstens ein Monat, Rückzug, Kosten stimmen; die EO-Nummern §§ 85, 86 passen zum heutigen Text (Nr. 30 betrifft die Beschreibung). Mängel: Nr. 11, 31. Verhältnis zur gerichtlichen freiwilligen Versteigerung: nicht geprüft.
10. Rechenprobe: je Modul ein Beispiel von Hand nachgerechnet (Ausschluss vom Vorlesen; 119 gegen 120 ECTS-Punkte; fehlende Beilagenangabe vor und ab 1. 8. 2024; Gattungsvollmacht bei nötiger Einzelvollmacht; Video bei letztwilliger Anordnung; elektronisches Testament ab 2017; Zweck zu § 76; schriftlicher Weg § 83; Unterschrift des Vorsitzenden; Vollständigkeit des Auftrags § 87a): alle wie erwartet. Fragen: kurz, verständlich, mit praktischem Weg; Mängel Nr. 1, 2, 3, 19. Keine der drei Antworten lässt einen ungültigen Vertrag als gültig erscheinen; Nr. 3 kann bei mehreren Parteien zur falschen Erwartung führen, Nr. 19 zur Annahme eines bewiesenen Zugangs.
11. Nicht modellierte Stellen: Die Begründungen tragen (Aufzählungseinleitungen, Ermächtigungen, Datenschutz- und Speicherpflichten, zerteilte Satzfragmente). `p69b/abs2/s1/satz3` und `satz4` sowie `p69b/abs4a/satz5` und `p82/abs4/satz3` sind Pflichten ohne Frist oder Rechtsfolge. Umgekehrt stehen `@key` an nicht gerechneten Stellen (Nr. 29).
12. Ergebnistypen: Nr. 7, 10, 13, 18, 21, 27, 28. Keine weiteren toten Parameter gefunden.
13. ALL `@key`: siehe Nr. 29.
14. Rechtsprechung: siehe unten.
15. Widersprüche: nur veraltete Vermerke (Nr. 33). NO/VollstreckbarerNotariatsakt und NotaktsG wurden nur per Suche nach §§ 66, 68 gestreift.
16. Werkzeuge siehe unten. Grenztests: die unter Nr. 26 genannten Tests sichern falsche Ergebnisse; für Nr. 6 und 9 fehlt ein Grenztest. Jeder Modulkopf hat „Befunde“; NO/VersammlungProtokoll nur einen Punkt. Spannungen stehen unter „Wortlautfragen“.

## Rechtsprechung

Am RIS gelesen:

| Entscheidung | Gegenstand | Ergebnis |
|---|---|---|
| VwGH 92/16/0102 (17. 2. 1994), Volltext | §§ 52, 66, 68 | trägt `formgueltig66` |
| OGH 2 Ob 13/18b (30. 10. 2018), Volltext | § 68 Abs 1 lit e, f | trägt `formgueltig66` |
| VwGH Ra 2020/11/0196 (25. 2. 2022), Rechtssätze | §§ 87a ff | ändert kein Ergebnis (Nr. 31) |
| VfGH zu § 68, BVwG zu § 69 | Trefferliste | nichts |
| VwGH zu §§ 69, 69a, 70, 76, 83 | Trefferliste | 0 Treffer |

Die in den Modulköpfen geführten OGH-Rechtssätze (RS0015396, RS0026320, RS0026322, RS0026327, RS0026429, RS0029325, RS0029463, RS0037978, RS0040441, RS0040488, RS0042134, RS0058683, RS0060383, RS0063933, RS0070805, RS0071148, RS0071153, RS0112048, RS0122781, RS0123747, RS0127130, RS0127131, RS0129332, RS0130032, RS0131957, RS0132336, RS0132337, RS0134006, RS0134012, RS0134852) wurden gegen die vom Paket gesammelten Texte gehalten, nicht neu abgerufen; dabei kein Fehlurteil gefunden. `hinweise.py` prüfte 10 Zitate.

## Werkzeuge
* stellen (`--streng`): 103/103 Absätze, 272/272 Sätze zugeordnet, 0 Fehler, 0 Warnungen.
* hinweise: 0 Fehler, 0 Hinweise.
* zitate_gate: keine Meldung zu NO gesehen (nur die Schlusszeilen der Ausgabe gelesen; Gesamtbestand 1526 Fehlzitate).
* kernlogik: 0 harte Verstöße, 2 Warnungen außerhalb des Pakets.
* doppelte-saetze: 1 Treffer (Nr. 25). spannung-namen: keine Ausgabe.
* mutiere: nicht gelaufen (Vorgabe).

## Satz für Satz
| Paragraph | Ergebnis (Befund Nr.) |
|---|---|
| § 58 | 5 |
| §§ 59 bis 61 | 4, 14, 23 |
| § 62, 62a | 3, 22, 29 |
| §§ 63, 64 | in Ordnung (`p63/abs2/satz2`: 29) |
| § 65 | 27 |
| §§ 66, 68 | 9, 15 |
| § 67 | 24 |
| § 69 | 22, 29 |
| § 69a | 6, 7 |
| § 69b | 1, 8, 16, 29, 34 |
| §§ 70, 72, 73 | in Ordnung |
| § 71 | 13 |
| § 75 | 12 |
| §§ 76, 80, 81 | in Ordnung |
| §§ 77, 78 | 29, 32 |
| § 82 | 10, 20, 29 |
| §§ 83 bis 86a | 2, 18, 19, 21 |
| § 87 | in Ordnung |
| §§ 87a, 87b | in Ordnung (30, 31) |
| § 87c | 29 |
| § 87d | 11 |

## Eigene Mutanten
Keine (Vorgabe).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
* Kein Bau, kein Gate, keine Mutation.
* Kundmachungstexte BGBl I 62/2026 und 93/2024 nicht gesondert gelesen (nur § 189 und RIS-Daten).
* Verhältnis der §§ 87a ff zu §§ 352 ff EO und zur gerichtlichen freiwilligen Versteigerung.
* §§ 884, 886 ABGB zur Umdeutung; Volltexte zu VwGH 2004/06/0158, 99/10/0123 und OGH 6 Ob 162/23a.

## Erledigung

Alle 34 Befunde wurden am Normtext geprüft; alle tragen und sind umgesetzt.

| Nr. | Erledigung |
|---|---|
| 1 | Die Frage zum Video nennt keinen Beginn mehr. |
| 2 | Die Frage zum Zugang und `antwortAufnehmen83` nennen die Ausnahme des § 83 Abs 5 Satz 3. |
| 3 | Die Frage sagt ‚alle Parteien‘; `fremdspracheZulaessig62` verlangt auch die Anführung im Akt. |
| 4 | Die Ausschlussgründe sind getrennte Eingaben; unschädlich ist nur die Nähe zur vertretenen Partei. |
| 5 | `zeugenRechtzeitig58` rechnet § 58 Abs 1 und 2 in einem. |
| 6 | `fristEnde69a` gibt das sichere und das späteste Ende; offen nur, wo die Lesarten verschieden ausgehen. Die Fälle stehen in `no_schwebe_tabelle`. |
| 7 | `stand69a` behandelt eine Vorlage nach dem Stichtag wie keine. |
| 8 | Unterschreibt niemand mit der Hand, gilt Abs 4 Satz 1; die Zeichnungsart ist `Zeichnung`. |
| 9 | `zeichnungGehoerig68` kennt den Fall des § 69b Abs 4a. |
| 10 | `unterfertigung82` beschreibt den Ablauf statt Zeugen zu zählen. |
| 11 | Das Beiheften gehört zur Ausstellung (`amtsbestaetigungGehoerig87d`), nicht zur Fälligkeit. |
| 12 | Vor dem 1. August 2026 kommt die Anmerkung auf der Schrift zu der auf dem Protokoll hinzu. |
| 13 | `folge71` sagt ‚nicht geregelt‘ statt ‚nein‘; RS0026322 ist für die allgemeine Belehrungspflicht genannt. |
| 14 | Vor dem 19. Juli 2024 werden hochgradige Hörbehinderung, eingetragene Partnerschaft und Pflegeelternschaft nicht mitgerechnet (`none`). |
| 15 | `urkundenkraftAkt66` leitet die Verstöße aus den Angaben zum Akt ab. |
| 16 | `videoNotariatsakt69b` verlangt die zulässige Zeichnung aller Unterfertigenden. |
| 17 | § 189 steht in `stand/` und ist zitiert; das Merkmal ‚nach diesen Bestimmungen errichtet‘ ist ergänzt. |
| 18 | `antwortRechtzeitig83` rechnet § 903 Satz 3 ABGB vorbehaltlich gegenteiliger Vereinbarung. |
| 19 | Die Frage und der Kopf sagen, dass der Nachweis nicht in jedem Fall Zugang beweist. |
| 20 | Das gesonderte Vermerkblatt ist ein eigener Unterschriftenort. |
| 21 | `schriftlichesVerlangen86` gibt die drei Folgen aus. |
| 22 | Das Merkmal ‚als verbindlich anerkannter Text‘ ist ergänzt; `anschluss69` gibt beide Wege aus. |
| 23 | Vertrauenspersonen werden zusammengeführt, ‚blind und lesend‘ gibt es nicht, die Lesarten sind im Kopf genannt. |
| 24 | `dritterZeugeEntfaellt67` rechnet ab 1. Jänner 2017. |
| 25 | Umbenannt in `no_vollmachtform_beispiele`. |
| 26 | Die Tests sind mit den Befunden berichtigt. |
| 27 | `dolmetscherFuerZeugen65` hat die Werte nötig, entbehrlich und nicht geregelt. |
| 28 | `folge835` rechnet die offenen Aufgaben, `folgeFehlendeUnterschrift87` wurde zu `gruendeAnzufuehren87`, `notarAbschluss69b` liefert einen Wert; `sprachregelnAnwendbar72` und `regelung76` sind gestrichen. |
| 29 | Jede Stelle ist einzeln gerechnet oder als nicht modelliert geführt. |
| 30 | §§ 85 und 86 EO richtig beschrieben. |
| 31 | VwGH Ra 2020/11/0196 steht im Kopf. |
| 32 | Doc und Angabe zum Beginn berichtigt. |
| 33 | Veraltete Vermerke in `NO/Beurkundung` und `ABGB/TestamentForm` berichtigt. |
| 34 | Die NEIV ist gelesen; der Kopf sagt, was `identitaetSicher` mitmeint, und vergleicht den Abbruch mit § 69b. |

BGBl I 62/2026, Art. 20: Die NO-Änderungen stimmen mit dem gerechneten Stichtag 1. August 2026 überein.

**Offen (Lesarten, im Kopf genannt):** § 61 Abs 2 bei Blindheit; § 60 Abs 4 nur bei beigezogener Vertrauensperson; §§ 54 bis 65 als Förmlichkeiten im Sinn des § 66; Unterschriftenort beim gesonderten Vermerkblatt. Keine Zeile in `CORRECTIONS.md`: Die Module mit geänderten Ergebnissen sind neu; an `NO/Beurkundung` und `ABGB/TestamentForm` wurde nur Text geändert.

**Mutation** (`-j 1`, geänderte und neue Definitionen): 416 gültige Mutanten, nach Ergänzung der Tests 14 Überlebende, keiner ändert ein Ergebnis:

* Vertauschte Argumente einer symmetrischen Verknüpfung: 4 (`zeugenRechtzeitig58`, `verletzt54bis65`, `videoNotariatsakt69b`, `folge71`).
* `≤` statt `<` in `fristEnde69a`: 2.
* `lageBlind` auf eine Lage mit denselben Erfordernissen: 2; `zusammenfuehren` mit Startwert 1 statt 0: 1.
* Ersatzwert für `none` in `verletzt54bis65`, das in `urkundenkraftAkt66` erst ab 1. August 2024 gelesen wird: 2.
* Verstoß gegen § 68 Abs 2 in `urkundenkraftAkt66`: 3; er nimmt die Kraft in keinem Fall.

Nicht gelaufen: Gate und Vollbau.

## Gate

Volles Gate am 24. Dezember 2026 auf `727dcf5d0`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
