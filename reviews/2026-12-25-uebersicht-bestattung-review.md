# Review: Übersichtsseite ‚Todesfall: Bestattung und Friedhof‘ (Commit a24a67689)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

**Urteil: nicht reif.** K1: 3 · K2: 17 · K3: 6 · K4: 5. Die Fristen, Zahlen und Reihenfolgen stimmen überwiegend. Falsch sind Paragraphenangaben in zwei Modulen und eine Burgenland-Zelle. Dazu fehlen bei Urne, Fristbeginn und ‚wer entscheidet‘ wesentliche Einschränkungen.

Geprüft an den geltenden Fassungen (RIS, 25. 12. 2026) der neun Landesgesetze und der einschlägigen Verordnungen. Nichts gebaut, keine Mutation, kein Gate, keine Änderung im Worktree.

## 1. Jede Zeile beider Tabellen

✓ = am Gesetz bestätigt; die Zahl in Klammern verweist auf den Befund.

### Fristen und wer entscheidet

| Land | Frühestens | Spätestens | Wer entscheidet | RIS-Link | Lean-Link |
|---|---|---|---|---|---|
| Bgld | ✓ 24 h nach Totenbeschau | ✓ | ✓ (§ 20) | zeigt nur § 19, wer: § 20 (20) | Frist und Reihenfolge ✓ |
| Ktn | ✓ 36 h | ✓ keine feste Frist, keine weitere Zahl gefunden | Reihenfolge ✓, Alter fehlt (13) | § 13; die 36 h stehen in § 14 (20) | ✓, Alter nicht modelliert |
| NÖ | ✓ keine Mindestzeit (Gesetz und VO durchsucht) | ✓ 4 / 10 Tage nach Todesbescheinigung | ✓ | § 11 (20) | ✓ |
| OÖ | ✓ 48 h | ✓ 96 h / 10 Tage; Beginn fehlt (5) | verkürzt (6) | § 15; wer: § 17 (20) | ✓ |
| Sbg | ✓ 48 h in der Regel | ✓; Beginn fehlt (5) | ✓ | § 15; Frist: § 19 (20) | ✓ |
| Stmk | ✓ | ✓ 14 Tage; Beginn fehlt (5) | ✓, Alter fehlt (13) | § 17; Frist: § 23 (20) | ✓ |
| Tirol | ✓ | 7 Tage / 3 Monate; Beginn fehlt (5, 28) | ohne Ersatzregel (14) | § 32; frühestens: § 30 (20) | ‚frühestens‘ und ‚nicht geregelt‘ ohne Modell (23) |
| Vbg | ✓ keine Mindestzeit | ✓ 72 h / 10 Tage; Beginn fehlt (5) | ✓ mit Altersvorrang | § 3; Frist: § 22 (20) | ✓ |
| Wien | ✓ keine Mindestzeit | ✓ 5 Tage nach Todesbescheinigung | ✓ nur die Art; Ort fehlt (14) | § 19; Art: § 28 (20) | ✓ |

### Urne und Grab

| Land | Urne daheim | Urne anderswo | Mindestruhezeit | RIS-Link | Lean-Link |
|---|---|---|---|---|---|
| Bgld | **falsch** (3) | ungenau (12) | ✓ 10 | § 23; Ruhezeit: § 27 (20) | Außen ✓, sagt selbst nichts zum Verwahren |
| Ktn | vertretbare Lesart; Teilasche fehlt (10a) | ✓ | ✓ keine Zahl; 10 Jahre Vergabe | § 17; § 26 nicht verlinkt (20) | Ort ✓; Ruhezeit ohne Beleg (23) |
| NÖ | ✓ (§ 17 Abs 2); Teilasche fehlt (10a) | ✓ | ✓ 10 | § 17; Ruhezeit: § 19 (20) | ✓ |
| OÖ | ✓ | ✓ | ✓ keine Zahl | § 21 (20) | Ruhezeit ohne Beleg (23) |
| Sbg | ✓ Bewilligung | Verstreuverbot fehlt (9) | zu eng (8) | § 21; Ruhezeit: § 29 (20) | ✓ Urne; Ruhezeit wie die Seite zu eng |
| Stmk | verkürzt (7) | ✓ | ✓ keine Zahl | § 24; § 36 (20) | Urne ✓; Ruhezeit ohne Beleg (23) |
| Tirol | ✓, aber 14 Tage fehlen (4) | ✓ (4) | ✓ 10 (auch VO 1953 § 2) | § 33 verlinkt Dokument zu § 41a (20) | falsche Absätze (1) |
| Vbg | ✓ ‚ausnahmsweise‘ | ✓ | ✓ keine Zahl | § 25; § 31 (20) | Urne ✓; Ruhezeit ohne Beleg (23) |
| Wien | ✓, gekürzt (10) | wesentliche Einschränkung (10) | ✓ keine | § 25; § 30 (20) | Ruhezeit ohne Beleg (23) |

Zu den Sonderfragen:

- **1a:** Keine Mindestzeit (NÖ, Vbg, Wien), keine feste Frist (Ktn, Wien), keine Zahl zur Ruhezeit (Ktn, OÖ, Stmk, Vbg, Wien): am ganzen Gesetz und den Verordnungen bestätigt. ‚Im Landesgesetz nicht geregelt‘ (Tirol, wer) stimmt, braucht aber die Ersatzregel (14).
- **1b:** Kärnten Urne daheim ist vertretbar (§§ 17 und 23a), sollte aber als Lesart erkennbar sein. Burgenland ist falsch (3). OÖ ‚wer die Bestattung besorgt‘ ist zu kurz (6). Die drei Monate in Tirol gelten für das Hinausschieben um mehr als drei Monate bei Leichen; die kürzere Lesart ist die sichere, aber nicht als Lesart erkennbar (28).
- **1c:** Siehe 14.

## Befunde

### K1: falsch

1. **`TirGSDG/Bestattung.lean`, Stand-Notiz: falsche Absätze.** § 32 Abs 1 enthält die 7 Tage und den Satz „Aschenurnen sind in der Regel innerhalb von 14 Tagen beizusetzen.“ Abs 2 betrifft Infektionsleichen, Abs 3 Beisetzungszeitraum, Hinausschieben und Verwahrung, Abs 4 den Friedhof. Das Modul nennt Abs 2 (Urnen), Abs 5 und Abs 6. ‚§ 30 Abs 2‘ ist § 30 Abs 1. ‚§ 41a Abs 1 Z 3‘ ist lit c. Die Stand-Notiz zu Abs 2 (keine Bestattung vor der Beschau) stimmt nicht. *Vorschlag:* alle Fundstellen neu am Wortlaut setzen.
2. **NÖ ‚§ 12 Abs 3‘ gibt es nicht** (Frage `frage_lebensgefaehrtin_noe`, `NOeBestG/Bestimmung.lean`, Paketbericht). § 12 hat nur Abs 1 und 2; die Regel steht in Abs 2. *Vorschlag:* ‚§ 12 Abs 2‘.
3. **Tabelle 2, Burgenland: ‚Verwahren daheim nicht eigens geregelt‘.** § 23 Abs 1: „Bis zur Beisetzung ist die Urne in einem geeigneten Raum eines Bestattungsunternehmens aufzubewahren.“ Nach Abs 2 wird die Urne nur der Friedhofsverwaltung oder einem Bestattungsunternehmen ausgefolgt. Daheim aufbewahren ist also nicht vorgesehen, und Verstöße sind strafbar (§ 41). *Vorschlag:* ‚Nein. Bis zur Beisetzung bleibt die Urne beim Bestatter. Beisetzen außerhalb des Friedhofs ist möglich (nächste Spalte).‘ Modul und Test nachziehen.

## 2. Gefährliche Aussagen (K2)

4. **Tirol, Urne.** Es fehlt, dass Urnen in der Regel binnen 14 Tagen beizusetzen sind (§ 32 Abs 1) und bis dahin im Krematorium oder beim Bestatter bleiben (§ 32 Abs 3). Den Zeitraum legt der Totenbeschauer fest. Verstöße sind strafbar (§ 50 Abs 1 lit c). Wer nur ‚Bewilligung‘ liest, versäumt die Frist. *Vorschlag:* in die Zelle ‚sonst binnen 14 Tagen beisetzen‘.
5. **‚Spätestens‘ ohne Beginn** (Stmk, Tirol, Vbg, OÖ, Sbg). Stmk § 23 und Tirol: ab dem Tod. Vbg § 22: 72 Stunden ab Tod, Auffindung oder Enterdigung. OÖ und Sbg nennen den Beginn nur indirekt über ‚Frühestens‘. *Vorschlag:* ‚… nach dem Tod‘ in jede Zelle.
6. **OÖ ‚wer die Bestattung besorgt‘.** § 17 Abs 2 gibt das Recht nur dem, der auf Grund der Pflicht nach § 15 Abs 2 und 4 bestattet, also den nächsten Angehörigen in der Reihenfolge des § 10 Abs 5. Ein Freund, der alles organisiert, hat es nicht. *Vorschlag:* ‚der nächste Angehörige, der bestattet (Ehegatte, Partner oder Lebensgefährte, dann Kinder …)‘.
7. **Stmk Urne daheim.** § 24 Abs 3 verlangt, dass „mit Sicherheit erwartet werden kann“, dass die Urne nicht missbraucht wird, und dass nichts gegen Anstand und gute Sitten verstößt. Die Seite schwächt den Maßstab ab und lässt den Anstand weg. *Vorschlag:* ‚wenn sicher kein Missbrauch zu erwarten ist und der Anstand gewahrt bleibt‘.
8. **Sbg Ruhezeit zu eng.** Die Leichen- und Bestattungsverordnung § 2 Abs 5 sagt: „Die Mindestruhefrist für Erdgräber beträgt zehn Jahre.“ Das ist nicht auf Gemeindefriedhöfe beschränkt. *Vorschlag:* ‚10 Jahre bei Erdgräbern‘.
9. **Sbg Verstreuen und Ausfolgung fehlen.** Außerhalb eines Friedhofs darf Asche nicht verstreut werden (§ 21a Abs 2). Die Urne bekommen Angehörige nur mit Bewilligung oder ins Ausland (§ 21 Abs 2). Bei anderen Ländern nennt die Seite das Verbot, hier liest man Erlaubnis. *Vorschlag:* ‚Verstreuen außerhalb verboten‘.
10. **Wien Urne.** (i) Eine Privatbegräbnisstätte setzt nicht öffentlichen Grund voraus, dessen Eigentümer ein naher Angehöriger ist (§ 25 Abs 1); das fehlt. (ii) Wer die Urnenverwahrung beendet, auch vor einem Umzug, muss das einen Monat vorher melden (§ 25a Abs 6). Die Seite sagt nur, die Bewilligung ende. (iii) ‚ausnahmsweise‘, Schriftform der Zustimmung und Anstand fehlen. *Vorschlag:* (i) und (ii) ergänzen.

    **10a. Teilasche fehlt.** Eine kleine Menge zum Gedenken ist in Ktn (§ 23a Abs 2a), NÖ (§ 16 Abs 8), OÖ (§ 20 Abs 5, § 21a Abs 5), Vbg (§ 25 Abs 4), Tirol (§ 47 Abs 4) und Wien (§ 30 Abs 6) möglich. ‚Nur in einer bewilligten Familienanlage‘ (Ktn) ist ohne diesen Satz zu streng. *Vorschlag:* ein Satz unter Tabelle 2.
11. **Vbg ‚wer die Asche bekommt‘.** § 25 Abs 7 lit a verlangt, dass diese Person Angehörige im Sinn des § 3 Abs 6 ist. Sonst rechnet etwa eine Freundin mit einem Anspruch. *Vorschlag:* ‚welcher Angehörige die Asche bekommt‘.
12. **Bgld Beisetzen außerhalb.** Das Gesetz spricht von privatrechtlichen oder öffentlich-rechtlichen Interessen, nicht nur von Rechten. Es fehlt die Verständigung des Bürgermeisters der Beisetzungsgemeinde (§ 24 Abs 5). *Vorschlag:* beides ergänzen.
13. **Altersvorrang** nennt die Seite nur für Vbg. Er gilt auch in Ktn (§ 14 Abs 3, auch Geschwister) und Stmk (§ 17 Abs 1, volljährige Kinder). Zwei Kinder halten sich sonst für gleichberechtigt. *Vorschlag:* ergänzen und in beiden Modulen abbilden.
14. **Ohne Landesregel fehlt die Antwort** (Tirol wer; Ort in NÖ, Bgld, Wien). OGH, RS0009719: »Für Art und Ort der Bestattung eines Leichnams ist vor allem der Wille des Verstorbenen maßgebend«; sonst zählt der Wille der nächsten Angehörigen, vor allem des überlebenden Ehegatten. *Vorschlag:* ‚Ohne Landesregel entscheidet zuerst der (auch mutmaßliche) Wille der verstorbenen Person, sonst die nächsten Angehörigen, vor allem Ehegattin oder Ehegatte. Wer Vorrang hat, richtet sich nach der tatsächlichen Nähe (OGH).‘
15. **Kosten.** § 549 ABGB macht die Begräbniskosten zu einer Last der Verlassenschaft. ‚Wird aus dem Nachlass bezahlt‘ verschweigt, dass das nur reicht, soweit Vermögen da ist. Wer bestellt, haftet dem Bestatter womöglich selbst. *Vorschlag:* ‚… soweit der Nachlass reicht. Wer den Auftrag gibt, muss sonst oft selbst zahlen.‘
16. **Arbeit frei: nur Angestellte.** Arbeiter haben das Recht nach § 1154b Abs 5 ABGB: „Der Dienstnehmer behält ferner den Anspruch auf das Entgelt, wenn er durch andere wichtige, seine Person betreffende Gründe ohne sein Verschulden während einer verhältnismäßig kurzen Zeit an der Dienstleistung verhindert wird.“ *Vorschlag:* ‚Das gilt für Angestellte und Arbeiter‘, beide Paragraphen verlinken, Modul `ABGB/DienstvertragVerhinderung.lean`.
17. **Fehlgeburt: ‚muss bestattet werden‘** klingt, als müssten die Eltern selbst handeln. OÖ § 15 Abs 6 und 7 (Übergabe durch Arzt oder Krankenanstalt, Sammelbestattung), Stmk § 16 Abs 2 (Pflicht auch durch Sammelbestattung erfüllbar), Wien § 30 Abs 4 (Sammeleinäscherung; Fehlgeburt: unter 500 g ohne Lebenszeichen, § 1 Abs 4). Auch NÖ (§§ 4, 11) und Vbg (§§ 1, 22) führen zur Bestattungspflicht, was ‚als Leiche behandeln‘ nicht sagt. *Vorschlag:* ‚Sie müssen sich meist nicht selbst darum kümmern: Oft übernimmt das Krankenhaus eine gemeinsame Bestattung. Wenn Sie selbst bestatten möchten, sagen Sie es dort bald.‘ Den Satz je Land am Wortlaut zuordnen.
18. **‚Urnen brauchen … in Kärnten, Oberösterreich und Tirol keine Bewilligung‘** lässt Stmk (§ 25 Abs 4 Z 2) und NÖ (§ 18 Abs 3, keine Anzeige) weg und legt nahe, dort brauche man eine. *Vorschlag:* ergänzen.
19. **‚Zuerst gilt immer der Wille‘.** Ausnahmen: nicht durchführbar oder zumutbar (Vbg § 3 Abs 2, OÖ), Zwangseinäscherung bei Seuchen (Wien § 30 Abs 2), Kostendeckung (NÖ § 12 Abs 2). *Vorschlag:* ‚Zuerst gilt der Wille der verstorbenen Person, soweit er erfüllbar und erlaubt ist.‘

## 3. Text unter den Tabellen

- Streit: Sbg (4 Tage, Bürgermeister), Stmk (Erdbestattung), Bgld (Gemeinde), Vbg ✓; Lücken: 13.
- Tod melden: Adressaten aller neun ✓. ‚Spital oder Heim übernimmt das meist‘ ist vertretbar.
- § 28 PStG: Frist und Reihenfolge ✓; als Aufgabe für Angehörige irreführend (27).
- § 101 GewO ✓. § 5 OTPG ✓. § 8 Abs 3 AngG ✓ (16). § 549 ABGB (15). Wien Feiertag (§ 19 Abs 6) und Seuchen ✓.
- Ausland, alle neun: Behörde und Art der Bewilligung ✓; Urnen (18); Vbg § 20 Abs 8: bei Abkommen gilt das Landesrecht nicht (29).
- Fehlgeburt und Totgeburt, alle neun: Kern ✓ für Wien, OÖ, Stmk, Ktn (§ 14 Abs 1), Bgld (§ 19 Abs 3), NÖ, Vbg; Tirol und Sbg ohne eigene Bestattungsregel gefunden ✓ (17).

## 4. Fehlendes (nach Nutzen)

1. ‚Lassen Sie alles, wie es ist, bis die Totenbeschau da war; bei Verdacht Polizei rufen‘ (etwa Tirol § 30 Abs 3, NÖ § 3 Abs 2).
2. Wer entscheidet ohne Landesregel (14).
3. Tirol: 14 Tage für die Urne (4).
4. Teilasche zum Gedenken (10a).
5. Arbeiter (16) und ‚soweit der Nachlass reicht‘ (15).
6. Fehlgeburt: Sie müssen meist nicht selbst handeln (17).

Zu viel: Seuchen; der Feiertags-Satz mit ‚nicht geklärt‘ (kurz halten); die Reihenfolge des § 28 PStG.

## 5. Ton und Verständlichkeit

30. Sie-Form im Fließtext passt, die Fragen stehen in Ich-Form (26). ‚Kärnten nennt die Geschwister …‘ und ‚sagt … nichts eigenes‘ sind schwer verständlich. Amtsdeutsch: ‚einvernehmliche‘, ‚unterfertigt‘, ‚unverrottbare‘. Fünf Spalten mit langen Zellen sind am Handy mühsam (nicht im Browser geprüft). Die Absätze ‚Den Tod melden‘ und ‚Ins Ausland‘ mit je neun Links gehören in eine gemeinsame kleine Tabelle: Land | Tod melden | Ausland. *Vorschlag:* so umbauen; die Urnen-Details als Liste je Land.

## 6. Module und Seitentest

Wortvergleich:

| Modul | Ergebnis |
|---|---|
| `TirGSDG/Bestattung` | Absätze falsch (1); keine Funktion zu ‚frühestens nach der Totenbeschau‘; die 3 Monate als Lesart |
| `NOeBestG/Bestimmung` | Reihenfolge über `Grab.reihenfolge`, Urne: Ja außer bei Anstandsverstoß ✓; Fundstelle (2) |
| `SbgLBG/Bestimmung` | Gruppen, Bürgermeister, sonst ‚nicht geregelt‘; Urne ja wird nein, sonst offen: kein Ja aus notwendiger Bedingung ✓ |
| `KtnBStG/Bestimmung` | kein Altersvorrang (13); `ortStehtNichtEntgegen` als Bool, ohne Teilasche |
| `VbgBestG/Bestimmung` | lit a braucht Anordnung und Teil auf Friedhof ✓; Angehörigeneigenschaft und Zustimmung stecken im Parameter `anordnung` ✓ (die Seite lässt sie weg, 11); sonst offen ✓ |
| `StmkLBG/Urne` | ‚sicher kein Missbrauch‘ und Anstand als ‚und‘ ✓ (die Seite gibt es verkürzt wieder); § 17 Abs 1 sinngemäß und Auflagen nicht abgebildet |
| `BgldLBG/Aussen` | Gewässer ✓; Verwahrungspflicht des § 23 Abs 1 fehlt (3) |

21. **K3, Seitentest.** Die Prüfsummen merken jede Änderung an der Seite, solange sie nicht neu gesetzt werden. Die inhaltliche Bindung an das Modul ist aber lückenhaft. Nach `--summen` fielen etwa diese drei Änderungen nicht auf: (i) Tirol ‚Verstreuen verboten‘ wird ‚Verstreuen erlaubt‘ (die Urnenspalten sind an nichts gebunden); (ii) Burgenland ‚8 Tage‘ wird ‚18 Tage‘ (Teilstring-Vergleich); (iii) ein RIS-Link zeigt auf ein fremdes Dokument. Die Reihenfolge wird nur am Anfang verglichen. *Vorschlag:* Zellen exakt vergleichen, volle URL und Spaltenköpfe im Soll führen.
22. **K3, `Bestattung/Uebersicht.lean`.** Teils rufen die Sätze die Fachfunktion auf (OÖ, Wien, Stmk, Bgld, Vbg). Der Salzburg-Fristsatz und die Ruhejahre Sbg und Bgld stellen nur Literale neben die Fachfunktion und binden `hoechstTage` bzw. `ruhejahre` nicht. Die `none`-Einträge sind unbelegt. *Vorschlag:* die Tabellenwerte selbst in die Sätze setzen.
23. **K3, Zellen ohne Beleg.** ‚Keine Zahl‘ (Ktn, OÖ, Stmk, Vbg, Wien) und Tirol ‚frühestens‘ bzw. ‚nicht geregelt‘ tragen die verlinkten Module nicht. *Vorschlag:* als Negativbefund im Modulkopf dokumentieren.
24. **K3, Modulköpfe.** Die neuen Module haben keine Abschnitte zu Rechtsprechung oder Nicht-Modelliertem (Tirol nur Lesarten), obwohl es Rechtsprechung gibt (Befund 14, Punkt 7).
25. **K3, Tiroler Stand-Datei:** `indizes` ist leer; das RIS-Dokument führt ‚9400 Gemeindesanitätsdienst, Sprengelärzte‘.
20. **K3, RIS-Links.** Fast jede Zeile nennt zwei oder drei Paragraphen, verlinkt aber nur ein Dokument. Die Zelle ist damit oft nicht am Ziel nachlesbar (siehe Tabellen in Punkt 1). *Vorschlag:* je Paragraph ein Link.

## 7. Rechtsprechung

- OGH RS0009719 (1Ob257/72 bis 9Ob38/23p): Wille vor Angehörigen, »vor allem des überlebenden Ehegatten«; »Die Erbeneigenschaft ist zur Klärung der Frage, wem das Recht der Totenfürsorge zukommt, ohne Bedeutung.«
- OGH RS0014951: »Die Verfügung über die Beisetzung des Verstorbenen steht in erster Linie dem überlebenden Gatten zu.«
- OGH 9Ob38/23p: Vorrang nach dem »wirklich bestandenen Näheverhältnis«, keine starre Reihenfolge.
- VwGH Ra 2021/11/0167 (Wien), 2008/11/0025 (Stmk, alte Rechtslage); LVwG Tirol 2025/11/1233 (§ 41a); LVwG NÖ AV-819/001-2018 (§ 17 Abs 2). Nur als vorhanden festgestellt.

## 8. Fragen

Die Ergebnisse der vier Fragen stimmen, die Theoreme tragen sie. FRAGEN_GRUPPE ist gesetzt. Beim Abgleich der Fragenüberschriften der vier vorhandenen Dateien fiel keine Doppelung und kein Widerspruch auf.

26. **K4:** Ich-Form statt Sie-Form; Paragraphenketten (‚§§ 17 und 20‘, ‚§ 12 Abs 3 mit § 11 Abs 3‘, falsch nach Befund 2). Bei Kärnten fehlt die Teilasche (10a). *Vorschlag:* ‚Sie leben in …‘, Fundstellen auf eine je Antwort.

## 9. Navigation und Werkzeuge

UEBERSICHT_SEITEN-Eintrag vorhanden, verlinkte Module vorhanden.

- `tools/stellen.py --streng`: 25261/25261, 0 Fehler, 0 Warnungen
- `tools/hinweise.py --nur-fehler`: 0
- `verify/kernlogik.py`: bestanden (0 harte Verstöße, 7 Warnungen)
- `verify/zitate_gate.py`: bestanden
- `verify/test_uebersicht_bestattung.py`: OK, 18 Zeilen
- Prüfung auf doppelte Sätze: ohne Ausgabe

## Übrige K4

27. ‚Den Tod beim Standesamt anzeigen‘ als Schritt für Angehörige: meist tun es andere. *Vorschlag:* ‚Die Anzeige beim Standesamt macht meist das Spital oder der Totenbeschauer.‘
28. Tirol ‚höchstens 3 Monate‘ als Lesart nicht erkennbar.
29. Vbg Ausland: Vorrang von Abkommen (§ 20 Abs 8) nicht erwähnt.
30. Ton, Handy, Linkabsätze (Punkt 5).

## Alle Befunde

| Nr | Klasse | Befund |
|---|---|---|
| 1 | K1 | Tirol-Modul: falsche Absätze und lit |
| 2 | K1 | NÖ § 12 Abs 3 gibt es nicht |
| 3 | K1 | Bgld Urne daheim falsch |
| 4 | K2 | Tirol: 14 Tage und Verwahrort fehlen |
| 5 | K2 | ‚Spätestens‘ ohne Beginn |
| 6 | K2 | OÖ ‚wer besorgt‘ zu weit |
| 7 | K2 | Stmk Urne: Maßstab verkürzt |
| 8 | K2 | Sbg Ruhezeit zu eng |
| 9 | K2 | Sbg Verstreuverbot fehlt |
| 10 | K2 | Wien Urne: Eigentümer und Meldepflicht |
| 10a | K2 | Teilasche fehlt |
| 11 | K2 | Vbg: nur Angehörige |
| 12 | K2 | Bgld außerhalb: Interessen und Verständigung |
| 13 | K2 | Altersvorrang Ktn und Stmk |
| 14 | K2 | Ersatzregel nach OGH fehlt |
| 15 | K2 | Kosten nur soweit Nachlass |
| 16 | K2 | Arbeiter fehlen |
| 17 | K2 | Fehlgeburt: ‚muss‘ ohne Entlastung |
| 18 | K2 | Urnenüberführung: Liste unvollständig |
| 19 | K2 | ‚immer der Wille‘ ohne Ausnahmen |
| 20 | K3 | RIS-Link nur auf einen von mehreren Paragraphen |
| 21 | K3 | Seitentest bindet Inhalte lückenhaft |
| 22 | K3 | Übersichtssätze teils nur Literale |
| 23 | K3 | Zellen ohne Modellbeleg |
| 24 | K3 | Modulköpfe ohne Rechtsprechung und Nicht-Modelliertes |
| 25 | K3 | Tiroler Stand ohne Index |
| 26 | K4 | Fragen: Ich-Form, Ketten |
| 27 | K4 | Standesamt als Aufgabe irreführend |
| 28 | K4 | Tirol 3 Monate als Lesart markieren |
| 29 | K4 | Vbg Abkommen |
| 30 | K4 | Ton, Handy, Linkabsätze |

Zählung: **K1: 3, K2: 17, K3: 6, K4: 5.** (10a zählt als eigener Befund.)

**Urteil: nicht reif.**


## Erledigung

Stand 25. 12. 2026. Alle Befunde am Gesetzestext nachgeprüft; alle halten.

| Nr | Erledigung |
|---|---|
| 1 | Alle Fundstellen in `TirGSDG/Bestattung` und `NOeBestG/Bestimmung` neu am Wortlaut gesetzt, ebenso in den übrigen neuen Modulen. |
| 2 | ‚§ 12 Abs 2‘ in Modul, Frage und Paketbericht. |
| 3 | Zelle ‚Nein. Bis zur Beisetzung bleibt die Urne beim Bestatter.‘; `aufbewahrungStehtNichtEntgegen`. |
| 4 | 14 Tage in Zelle und Liste; `urneFristW`, `verwahrungStehtNichtEntgegen`. |
| 5 | Jede ‚Spätestens‘-Zelle nennt den Fristbeginn. |
| 6 | OÖ: Reihenfolge nach § 10 Abs 5, ‚nur wer selbst bestattet‘; `festlegungsberechtigt`. |
| 7 | Steiermark: ‚sicher kein Missbrauch‘ und Anstand in der Zelle. |
| 8 | Salzburg: ‚10 Jahre bei Erdgräbern‘; `ruhejahreErdgrab`. |
| 9 | Verstreuverbot in der Zelle, Ausfolgung in der Liste; zwei Funktionen. |
| 10 | Eigentum eines nahen Angehörigen, Meldung ein Monat vorher, ‚ausnahmsweise‘, Schriftform und Anstand ergänzt; das Modul `WrLBG/Urne` hatte die Punkte schon. |
| 10a | Satz für sechs Länder, je am Wortlaut; Modelle für Kärnten, Tirol, Vorarlberg. |
| 11 | ‚welcher Angehörige‘; `Antrag` mit Angehörigeneigenschaft und Zustimmung als eigenen Feldern. |
| 12 | ‚private oder öffentliche Interessen‘ und Verständigung des Bürgermeisters; `verstaendigt`. |
| 13 | Altersvorrang für Kärnten, Steiermark, Vorarlberg auf der Seite; `aeltestes`, `aeltestesKind`. |
| 14 | Absatz auf der Seite und Rechtsprechung im Übersichtsmodul (RS0009719, 9 Ob 38/23p, Volltext gelesen). Für die Urne keine Entscheidung gefunden, so gesagt; `oghEntscheidend`. |
| 15 | ‚soweit er reicht‘; Haftung des Bestellers mit § 1170 ABGB, Ersatz mit §§ 549, 1042 ABGB. |
| 16 | ‚Angestellte und Arbeiter‘ mit beiden Paragraphen und Modulen. |
| 17 | Zuerst die Entlastung (nur so weit, wie die Gesetze die gemeinsame Bestattung erlauben), dann je Länder-Gruppe. |
| 18 | Steiermark und Niederösterreich ergänzt. |
| 19 | ‚soweit er erfüllbar und erlaubt ist‘, mit Kostendeckung in Niederösterreich; `willeGiltW`. |
| 20 | Ein Link je genanntem Paragraphen. |
| 21 | Seitentest vergleicht Zellen, Spaltenköpfe und volle URL exakt, zählt alle Zeilen; die drei genannten Änderungen sind jetzt rot. |
| 22 | Sätze setzen die Werte der Fachfunktionen in die Tabelle. |
| 23 | ‚keine Zahl‘ und ‚nicht geregelt‘ als Negativbefund in den Modulköpfen. |
| 24 | Köpfe mit Befund, Rechtsprechung und Nicht-Modelliertem. |
| 25 | Index ‚9400 Gemeindesanitätsdienst, Sprengelärzte‘. |
| 26 | Fragen in Sie-Form, eine Fundstelle je Antwort. |
| 27 | ‚Die Anzeige macht meist das Spital oder der Totenbeschauer‘. |
| 28 | ‚nach unserer Lesart‘ in Zelle und Modul. |
| 29 | Vorrang der Abkommen in der Tabelle. |
| 30 | ‚Tod melden‘ und ‚Ausland‘ als eine Tabelle, Urnen-Details als Liste, Seuchen gestrichen, Feiertage in einem Satz, Alltagswörter. |

Neu als erster Schritt: ‚Lassen Sie alles, wie es ist‘ (Fehlendes Nr. 1).

**Korrekturen:** Keine Zeile in `CORRECTIONS.md`: An älteren Modulen (`StmkLBG/Angehoerige`, `OoeLBG/Grab`) kamen nur neue
Definitionen und Sätze dazu; kein veröffentlichtes Ergebnis ändert sich.

**Geänderte Signatur:** `VbgBestG.Bestimmung.Antrag` hat sechs statt vier Felder (Modul noch nicht veröffentlicht).

**Offen:**

* Eine Entscheidung zur Totenfürsorge über eine Urne wurde nicht gefunden.
* `OoeLBG.Grab.teilascheZulaessig` (älteres Modul, unverändert): Die Mutation ‚anderer Geltungsbeginn‘ überlebt.

**Mutation** (`tools/mutiere.py -j 1`, geänderte und neue Definitionen): Der erste Lauf fand Lücken bei
`urneAussenW` (Tirol), `ruhejahreErdgrab`, `fehlgeburtRegel` und `urneUeberfuehrungOhneBewilligung`; vier Sätze ergänzt, im
zweiten Lauf dort alle gültigen Mutanten getötet. Außer dem oben genannten älteren Überlebenden bleibt keiner.

**Geprüft:** betroffene Module mit `--wfail`, `check_sources.sh --ohne-tests`, Zitate-, Hinweis-, Stellen-, Kernlogik- und
Hash-Prüfung, `test_ris.py`, `test_gesetze.py`, Seitentest (27 Zeilen). Kein Gate, kein Vollbau.

**Zusätzlich:** Entscheidungsbaum ‚Darf die Urne nach Hause?‘ vor der zweiten Tabelle (`Bestattung/Diagramm`, 8 Knoten),
eingetragen in `tools/DotExport.lean`. Mutation des Moduls: alle gültigen Mutanten getötet.
