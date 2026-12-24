# Review PR #1323: FinStrG Paket 11 (§§ 195 bis 219), zweite Lesung, 24. Dezember 2026

Geprüft: `git diff main...pr-1323`. Nur gelesen, nichts geändert, nicht gebaut. Pfade ohne Angabe liegen unter `AustrianLawLean/FinStrG/`. Abkürzungen: GZ = `GerichtZustaendigkeit.lean`, GE = `GerichtErmittlung.lean`, GS = `GerichtSicherung.lean`, GU = `GerichtUrteil.lean`, Fragen = `AustrianLawLean/Fragen/FinanzstrafrechtGericht.lean`.

**Ergebnis: 4 K1, 9 K2, 2 K3, 9 K4. Vor dem Mergen sollten mindestens K1 und K2 behoben werden.**

## K1: falsches Rechtsergebnis

### K1.1 Befugnisse nach § 99 Abs 1 galten vor dem 30. Dezember 2014 nicht (GZ:162-163, GZ:9, GZ:69)
`befugt tag _ .p99Abs1bis4 = .ja` für jeden Tag. § 196 Abs 4 lautete bis 29. Dezember 2014 (NOR40088728, NOR40123263, NOR40144957): „stehen der Finanzstrafbehörde die in den §§ 99 **Abs. 2 bis 4** und 120 Abs. 3 eingeräumten Befugnisse zu und, wenn es sich bei der Finanzstrafbehörde um ein Zollamt handelt, die den Zollämtern … eingeräumten Befugnisse.“ „Abs. 1 bis 4“ steht erst in NOR40166774 (ab 30. Dezember 2014).
Auch die Liste „Früher“ im Modulkopf ist falsch: NOR40088728 und NOR40144957 fehlen, NOR40166774 beginnt nicht mit 1. Jänner 2014.
**Vorschlag:** Abs 1 vor `zuschlag2014` als `offen` (Abs 2 bis 4 `ja`), Grenztage 29./30. Dezember 2014, Fassungsliste berichtigen.

### K1.2 Ein Grund nach § 229 StPO wird zur Pflicht (GU:157-158, GU:166)
`ausschliessen t .ja .nein false = .ja`, Doc: „Ist die Öffentlichkeit … auszuschließen?“ § 229 Abs 1 StPO: „Die Öffentlichkeit einer Hauptverhandlung **darf** von Amts wegen oder auf Antrag … ausgeschlossen werden“; Abs 2: „insoweit dies bei Überwiegen der schutzwürdigen Interessen (Abs. 1) geboten ist.“ Nur § 213 Abs 1 FinStrG ordnet an („ist auch auszuschließen“).
**Vorschlag:** Pflicht (§ 213) und Ermächtigung (§ 229) trennen, oder `stpoGrund` als „das Gericht hält den Ausschluss nach Abwägung für geboten“ definieren und so benennen.

### K1.3 „Nicht verfallsbedroht“ heißt nicht „keine Verwertung“ (GS:79-80, GS:85)
`verwertbar false _ = .nein`, Doc: „Darf das Gericht den Gegenstand schon vor dem Urteil verwerten lassen?“ § 207 regelt nur verfallsbedrohte Gegenstände. Für andere gilt über § 195 Abs 1 die StPO, § 115e Abs 1: „Unterliegen sichergestellte (§ 110 Abs. 1 Z 3) oder beschlagnahmte (§ 115 Abs. 1 Z 3) Gegenstände oder Vermögenswerte einem raschen Verderben, einer erheblichen Wertminderung oder Wertschwankung oder lassen sie sich nur mit unverhältnismäßigen Kosten aufbewahren, so kann das Gericht diese auf Antrag der Staatsanwaltschaft … veräußern.“ Gerade eine zur Sicherung der Geldstrafe (§ 207a) beschlagnahmte, nicht verfallsbedrohte Sache kann also verwertet werden.
**Vorschlag:** für `verfallsbedroht = false` § 115e StPO rechnen (mit Antrag der Staatsanwaltschaft) oder `offen`; Befund und „Nicht modelliert“ nennen § 115e.

### K1.4 Ermittlungen des Finanzamts als Beginn des Strafverfahrens (Fragen:17-19)
Die Frage sagt „das Finanzamt ermittelte schon seit Februar“, die Antwort: „also schon bei den ersten Ermittlungen der Finanzstrafbehörde: hier das Landesgericht am alten Wohnort“. Das Finanzamt ist Abgabenbehörde, nicht Finanzstrafbehörde. § 1 Abs 2 StPO: „Das Strafverfahren beginnt, sobald **Kriminalpolizei oder Staatsanwaltschaft** zur Aufklärung eines Anfangsverdachts (Abs. 3) ermitteln“. Wer im Februar nur eine Abgabenprüfung hatte, bekommt das falsche Gericht.
**Vorschlag:** Frage auf „die Finanzstrafbehörde ermittelt seit Februar wegen des Verdachts einer Straftat, für die das Gericht zuständig ist“ umstellen und sagen, dass eine Prüfung durch das Finanzamt nicht zählt. GZ:276 entsprechend ergänzen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 Selbstanzeige als „anderer Weg“ für jemanden im laufenden Verfahren (Fragen:43-45)
Gefragt ist, wie man ein **gerichtliches** Finanzstrafverfahren beendet. § 29 Abs 3 lit a: Straffreiheit tritt nicht ein, „wenn zum Zeitpunkt der Selbstanzeige Verfolgungshandlungen (§ 14 Abs. 3) gegen den Anzeiger … gesetzt waren“ (lit b: Tat entdeckt). Für die fragende Person ist der Weg verschlossen; der Nachsatz „sie muss rechtzeitig sein“ sagt das nicht.
**Vorschlag:** Satz streichen oder: „Eine Selbstanzeige kommt für diese Tat nicht mehr in Betracht, wenn bereits gegen Sie ermittelt wird.“

### K2.2 „Andere Tat“: die Polizei schreitet angeblich nie ein (GZ:137-138)
`polizeiSchreitetEin n .andereTat true` ist `.nein`, wenn `n = .nein`. § 196 Abs 2 spricht nur vom „aufzuklärende[n] Finanzvergehen“; für eine Tat, die kein Finanzvergehen ist, gilt die allgemeine Zuständigkeit der Kriminalpolizei.
**Vorschlag:** `.andereTat` → `offen` oder `Option` (nicht von § 196 erfasst), mit Grenztest.

### K2.3 „An jedem Tag gesperrt“ ohne Bericht (GE:86, GE:97-98, GE:35)
§ 201: „frühestens sechs Monate ab dem ersten an die Staatsanwaltschaft erstatteten Bericht (§ 100 Abs. 2 StPO)“. Der Text regelt den Beginn einer Frist. Ermittelt die Staatsanwaltschaft ohne Bericht (keiner ausständig, etwa weil sie selbst ermittelt), sagt er nichts; das `nein` ist ein Umkehrschluss. Außerdem sagt der Text nicht, dass es der Bericht **der Finanzstrafbehörde** sein muss (GE:35, GE:97).
**Vorschlag:** `.z2, none` → `offen`, oder die Lesart samt Gegenlesart unter „Auslegung“ führen; Befund und PR-Text anpassen.

### K2.4 Diversion vor 2016 ist nicht offen (GE:149-151, GE:51, GE:161)
`diversionOffen ⟨2015,12,31⟩ false _ = .offen`. § 196a weist alle gerichtlichen Finanzvergehen dem Schöffengericht zu, und § 198 Abs 2 Z 1 StPO in der Fassung 2015 ließ die Diversion nur bei Zuständigkeit von Bezirksgericht oder Einzelrichter zu. Die vom Modul selbst zitierten ErläutRV 896 sagen „weiterhin ausgeschlossen“.
**Vorschlag:** 2008 bis 2015 für Erwachsene `.nein` (mit StPO-Stelle); Jugendliche `offen`.

### K2.5 Begründung und Zustellung: `false`, wo das Gesetz nichts verneint (GU:116, GU:119, GU:123)
§ 210 Abs 4 und 5 ordnen nur an („hat … auch darzulegen“, „ist … auch zuzustellen“). `einspruchZuBegruenden true false = false` widerspricht zudem § 86 Abs 1 StPO: „Ein Beschluss hat Spruch, Begründung und Rechtsmittelbelehrung zu enthalten.“ `einspruchZuzustellen true false = false` schließt eine Zustellung aus anderen Gründen aus.
**Vorschlag:** die `false`-Fälle als `offen` bzw. „§ 210 verlangt nichts Besonderes“, Docstring entsprechend.

### K2.6 § 259 statt § 214 als sicher dargestellt, Widerspruch zu `nebenVerurteilung` (GU:196-201, GU:215-218, Fragen:84-86)
§ 214 Abs 2: „Ein Freispruch wegen Unzuständigkeit ist zu fällen, wenngleich ein Schuldspruch auch aus anderen Gründen nicht gefällt werden kann.“ Die Ausnahme stammt aus der Rechtsprechung; der Kopf nennt die Gegenlesart (GU:55), die Frage sagt aber ohne Vorbehalt „muss der Freispruch anders lauten“. Zudem liefert `urteil` bei `behoerdeKannAhnden = .nein` ein formelles `.freispruch`, während `nebenVerurteilung false true = false` bei derselben Tat gerade keinen Freispruch neben einer Verurteilung zulässt (12 Os 38/76: „ohne förmlichen Freispruch“).
**Vorschlag:** Fall „dieselbe Tat, anderer Schuldspruch“ berücksichtigen (oder `offen`); in der Frage „nach der Rechtsprechung“ und die Gegenlesart.

### K2.7 § 215 Abs 1 lit a enger als das Gesetz (GU:238-239, GU:266)
Gesetz: „welche **vom Angeklagten verschiedene Personen** durch einen Verfall ihr Eigentum verliere“. Modell: nur Personen, die „am Vergehen nicht beteiligt“ waren. Das stützt sich allein auf alte Rechtsprechung (RS0088002, RS0086809); ein nicht angeklagter Beteiligter fiele heraus, ohne dass der Text das sagt.
**Vorschlag:** Eingabe nach dem Wortlaut; die Einschränkung als Lesart mit Rechtssatz ausweisen.

### K2.8 Sonstige Berufe: `nein` aus einer Ermächtigung (GZ:311-315, GZ:339)
§ 199 Abs 1: „Der Beschuldigte **kann** zur Unterstützung seines Verteidigers einen Steuerberater beiziehen.“ `beiziehbar _ .sonstiger _ = .nein` verneint jede Beiziehung, etwa eine Vertrauensperson bei der Vernehmung (§ 164 Abs 2 StPO); für Wirtschaftsprüfer sagt das Modell aus demselben Schweigen `offen`.
**Vorschlag:** `.nein` nur „nicht nach § 199“ benennen, oder `offen`.

### K2.9 Frage zum Konto: „zulässig, wenn erforderlich“ (Fragen:68-70)
Die Antwort „Ja, das ist zulässig, wenn es zur Sicherung erforderlich ist“ nennt weder den nötigen Verdacht noch dass die Sachen voraussichtlich der Sicherung dienen müssen (§ 115 Abs 1 StPO: „wenn die sichergestellten Gegenstände voraussichtlich … dazu dienen werden“). Aus einer notwendigen wird eine hinreichende Voraussetzung.
**Vorschlag:** „… wenn gegen Sie ein Verdacht besteht und die Beschlagnahme zur Sicherung erforderlich ist.“

## K3: fehlende Prüfung

### K3.1 Nichtigkeitsbeschwerde zum Nachteil (GZ:430-431, GZ:435)
§ 281 Abs 3 StPO verlangt neben dem Vorbehalt, „daß erkennbar ist, daß die Formverletzung einen die Anklage beeinträchtigenden Einfluß auf die Entscheidung zu üben vermochte“ (Satz 2, mit Ausnahme § 282 Abs 2), und schließt Z 2 bis 4 zum Vorteil aus, wenn unzweifelhaft kein nachteiliger Einfluss möglich war (Satz 1). `legitimiert` prüft nur den Vorbehalt und ist sonst `true`.
**Vorschlag:** beide Bedingungen als Eingaben oder die Grenze im Docstring („nur die Vorbehaltsfrage“).

### K3.2 Rang ohne Reihenfolge und ohne Zeitgrenze (GS:171; GZ:162, GE:189-193)
§ 207a Abs 3: „**Folgt** eine Beschlagnahme auf eine Sicherstellungsmaßnahme der Finanzstrafbehörde …“. `rangtag (some ⟨2026,12,1⟩) ⟨2026,11,3⟩` liefert den späteren Tag. Daneben antworten mehrere Funktionen auch für beliebig alte Tage (`befugt` für 1990 `.ja`, `antragsberechtigt … .fortfuehrung` ohne Grenze, `einstellung` für 2000 `gerichtEntscheidet`), obwohl der Kopf frühere Tage „nicht geprüft“ nennt und `sicherungZulaessig` dafür `none` gibt.
**Vorschlag:** `Datum.lt beschlagnahme s` abfangen; Untergrenze einheitlich (`none`/`offen` vor 2008).

## K4: Text und Belege

1. **GU:30, GU:55, Bericht des Autors „§ 259 statt § 214 … (OGH 15 Os 112/91, 12 Os 38/76)“:** 15 Os 112/91 (Volltext) spricht bei absoluter Verjährung nach § 259 Z 3 frei, während das Gericht zuständig war; über § 214 ist dort nicht entschieden. 12 Os 38/76 (Volltext) ist ein Übergangsfall vor 1976 und trägt „§ 214 hat zu unterbleiben“, nicht einen förmlichen Freispruch nach § 259 in jedem Fall. Näher liegt RS0086770 (11 Os 60/91), das fehlt.
2. **GZ/GU:34, 13 Os 72/00:** Die Bedingung, dass das Gericht die Tat „nur aus rechtlichen Gründen“ nicht für (gerichtlich) strafbar hält, fehlt.
3. **GU:32, 11 Os 142/06a:** Die Bedingung „und Fehlen anderer die gerichtliche Zuständigkeit begründender Umstände“ fehlt.
4. **GZ:33, 9 Os 70/81, 13 Os 41/85:** betreffen Verfahren wegen in Tateinheit zusammentreffender Taten; das Modul verallgemeinert auf die Stellung nach § 200 überhaupt.
5. **GZ:40, 13 Os 121/98:** Ausgeschlossen ist der Vorsitzende nur, wenn er bestimmte Entscheidungen nach § 72 Abs 1 lit c getroffen hat (Analogie zum Untersuchungsrichter nach altem § 68 Abs 2 StPO), nicht schon, wer „in der Sache tätig war“.
6. **GS:20-21 (11 Os 17/75, 87/16/0149):** ergingen zu Fassungen des § 206 vor der Novelle 1975 bzw. älterem Recht; das steht nicht dabei.
7. **GE:42:** „so auch der Ausschussbericht, der für den anderen Fall nur von der Verständigung spricht“ überzieht AB 16 BlgNR XXVIII. GP: Der Bericht spricht anschließend davon, dass die Finanzstrafbehörden berechtigt sind, Anträge auf Verfolgung zu stellen, und dass ihnen „auch in diesen Fällen“ kein Pauschalkostenbeitrag auferlegt wird. **GE:44:** § 46a JGG zählt die §§ 7 und 8 nicht auf; die Gegenlesart trägt für die Diversion wenig. **GS:180:** „ist strittig“ ohne Beleg; „nicht entschieden“ schreiben.
8. **Modulköpfe GZ, GE, GS, GU (Rechtsprechung):** Es fehlt der Vermerk, dass Entscheidungen des Bundesfinanzgerichts (Findok) nicht abgefragt wurden; er steht nur im Bericht und im PR-Text.
9. **Fragen:60-61:** § 206 Abs 2 lit d verlangt, dass die drohende Beschlagnahme „**aktenkundig** ist“; die Antwort sagt nur „oder ihm das droht“. Der Einspruch nach § 106 StPO steht nur „im Ermittlungsverfahren“ zu; nach der Anklage entscheidet das Gericht (Beschwerde nach §§ 87, 88).

## Wortvergleich je Funktion

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `quellen` | § 195 Abs 1, 3 | stimmt |
| `vonSonderregelnErfasst` | § 195 Abs 2, § 200 Abs 4 | stimmt |
| `polizeiSchreitetEin` | § 196 Abs 2 | K2.2 |
| `befugt` | § 196 Abs 1, 4 | K1.1, K3.2 |
| `zweiRichter` | § 196a, § 32 Abs 1a Z 6, 1b StPO | heute stimmt; ohne Datum |
| `nachFinStrG` | § 265 Abs 2b, 2f | stimmt |
| `zuletzt`, `sprengel` | §§ 197 Abs 1, 198 Abs 1 | stimmt |
| `staatsanwaltschaft` | § 197 Abs 1 bis 3 | stimmt (Stichtag als Auslegung ausgewiesen) |
| `gericht` | § 198 | stimmt; Doc siehe K1.4 |
| `beiziehbar` | § 199 Abs 1 | K2.8 |
| `steuerberaterDarf` | § 199 Abs 2 | stimmt |
| `haftungsbeteiligt` | § 199 Abs 3, § 64 StPO | stimmt |
| `privatbeteiligt` | § 200 Abs 1 | stimmt |
| `umfang` | § 200 Abs 2, 3 | stimmt |
| `legitimiert` | § 200 Abs 2 lit a, § 281 Abs 3 StPO | K3.1 |
| `verfolgungAufgegeben` | § 200 Abs 3, § 72 Abs 2, 3 StPO | stimmt |
| `wegGenuegt` | § 200a | stimmt |
| `berichtOhneAnfangsverdacht` | § 200b | stimmt |
| `antragNichtGesperrt` | § 201 | K2.3; Grenztag `offen` vertretbar |
| `einstellung` | § 202 Abs 1 | stimmt (vor 2008 siehe K3.2) |
| `diversionOffen` | §§ 203, 24 | K2.4 |
| `anzuhoeren` | § 202a | stimmt |
| `antragsberechtigt` | § 205 Satz 1, 2 | stimmt (vor 2008 siehe K3.2) |
| `antragBis` | § 195 Abs 2, § 197c StPO | als Auslegung ausgewiesen |
| `pauschalkostenbeitrag` | § 205 Satz 3 | stimmt |
| `freizugeben` | § 206 | stimmt |
| `verwertbar` | § 207 Abs 1, 3 | K1.3 |
| `verfallErfasst` | § 206 Abs 1, § 207 Abs 2 | stimmt |
| `sicherungZulaessig` | § 207a Abs 1 | stimmt |
| `betragDeckt` | § 207a Abs 2 Satz 3 | vertretbar (`offen` zwischen den Lesarten) |
| `nachErlag` | § 207a Abs 2 Satz 1, 2 | stimmt |
| `rangtag` | § 207a Abs 3 | K3.2 |
| `mussAussagen` | § 208 | stimmt; Docstring K4.7 |
| `wiederaufnahmeNoetig`, `gebunden` | §§ 210, 212, 214, 220 | stimmt |
| `einspruchZuBegruenden`, `einspruchZuzustellen` | § 210 Abs 4, 5 | K2.5 |
| `vorgehen` | § 212 Abs 1, 6 | stimmt |
| `gruendeMitzuteilen` | § 211 | stimmt |
| `beschwerdeBis` | § 212 Abs 3 | stimmt |
| `ausschliessen` | § 213 Abs 1, § 229 StPO | K1.2 |
| `gruendeNichtOeffentlich` | § 213 Abs 2 | stimmt |
| `urteil`, `nebenVerurteilung` | § 214 | K2.6 |
| `danachBehoerde` | § 54 Abs 5, 6 | stimmt |
| `aussprueche` | § 215 | K2.7, sonst stimmt |
| `einzufordern`, `restNachAnrechnung` | § 215 | stimmt |
| `anmeldungBis`, `ausfuehrungBis`, `gegenausfuehrungBis` | § 219 | stimmt |

## Antworten auf die Fragen

1. §§ 195, 196, 196a: Quellen und Vorrang richtig. Befugnisse: K1.1. Polizei: K2.2. Zwei Richter: entspricht dem heutigen StPO-Modul.
2. §§ 197, 198: Reihenfolge, „zuletzt hatte“, mehrere Wohnsitze und Ersatzanknüpfungen richtig. Stichtag der Staatsanwaltschaft: Die ErläutRV 110 sagen „zweckmäßigerweise“ die erste Befassung; das ist als Auslegung ausgewiesen. Gericht: Beginn des Strafverfahrens; Fehler nur in der Frage (K1.4). Mehrere Beschuldigte werden nicht behandelt (§§ 26, 37 StPO stehen unter „Nicht modelliert“).
3. §§ 199, 200: Steuerberater richtig bis auf K2.8. Privatbeteiligung kraft Gesetzes und Umfang richtig; K3.1.
4. §§ 200a bis 202: Zustellung und § 200b richtig. „Vor dem ersten Bericht immer gesperrt“ ist ein Umkehrschluss (K2.3). § 202 und die Folge für die Behörde richtig.
5. §§ 202a, 203: heute richtig, vor 2016 K2.4. § 205 nennt keine Frist; die 14 Tage sind als Auslegung ausgewiesen, Beginn mit der Verständigung; Pauschalkostenbeitrag richtig.
6. §§ 206 bis 207a: Freigabe und Ausnahmen richtig, Verwertung K1.3, Betrag und Aufhebung auf Antrag richtig, Rang K3.2. Wertersatz: Zitat aus AB 432 stimmt.
7. § 208: richtig; „strittig“ ohne Beleg (K4.7).
8. §§ 209 bis 212: Bindung, Wiederaufnahme, Rücktritt, Fristen richtig; K2.5.
9. § 213: Änderung zum 1. September 2025 und Verkündung richtig (§ 229 Abs 4 StPO: Urteil stets öffentlich); K1.2.
10. § 214: K2.6, K4.1. Die zwei genannten Entscheidungen tragen den Satz nicht in der behaupteten Breite. Folge für die Behörde (§ 54) richtig; § 215 K2.7.
11. § 219: drei Tage, vier Wochen, Gegenausführung richtig gegen §§ 284, 285, 294 StPO; vor 2011 14 Tage nur bei der Gegenausführung bestätigt.
12. Neun Fragen: verständlich und respektvoll, keine Ratschläge zum Umgehen. Beanstandet: Umzug (K1.4), Diversion (K2.1), Konto (K2.9), Auto (K4.9), Freispruch (K2.6).
13. „Nicht enthalten“: §§ 217, 218, § 195 Abs 4 und die Durchführung der Verwertung tragen. Keine Funktion, die nur ihre Eingabe zurückgibt und Gewicht hätte. Alle geprüften Verweise in §§ 195 bis 219 zeigen auf geltende Bestimmungen; kein Fund.
14. `Geltung`: `eusta2021` = 29. Mai 2021 mit beiden Grenztagen; § 265 Abs 2b, 2f entsprechen `nachFinStrG`. Sonst nur Überschriften.
15. Umkehrschlüsse: K1.3, K2.2, K2.3, K2.5, K2.8, dazu K2.9 in umgekehrter Richtung.
16. Freie Tage: Die Fristen laufen über `StPO.Fristberechnung84`; Beispiele zum 24. Dezember stimmen (im Gerichtsverfahren Werktag). Postlauf und Tage vor dem 1. Jänner 2000 sind nicht gesondert geprüft.

**A. Übergangsrecht:** K1.1 und K3.2; § 265 Abs 2f richtig.
**B.** siehe K2 und K3.
**C. Entscheidungen:** gelesene Rechtssätze und Volltexte mit Geschäftszahl wie angegeben; Abweichungen in K4.1 bis K4.6. Stichproben „keine Treffer“ (§ 219 Justiz, VwGH und Entscheidungstexte; § 198 Justiz) bestätigt.
**D.** Keine lokalen Pfade oder Privatnamen. Keine veröffentlichten Ergebnisse geändert, daher kein Eintrag in CORRECTIONS.md nötig; `Geltung` bekommt nur einen neuen Konstruktor.
**E.** `stellen.py --streng`: nichts zu prüfen (keine Stellen-Tags in den neuen Modulen). `hinweise.py`: 0 Fehler, 1 Hinweis (GE:98, Name klingt verneinend). `zitate.py --offline`: OK, vier Dokumente ohne Zwischenspeicher nicht geprüft. `zitate_gate.py`: keine Meldung zu den geänderten Dateien. `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße. Doppelte Sätze: keine.

## Nicht geprüft
* Build, Mutation, Gate, Linkprüfung (nicht erlaubt bzw. keine `.lake`); die `decide`-Beweise sind nur gelesen.
* Entscheidungen des Bundesfinanzgerichts (Findok).
* § 206 in der Fassung vor 1975; Kommentarliteratur.
* Ab wann § 32 Abs 1a StPO (zwei Berufsrichter) in der heutigen Form gilt; der Kopf GZ:69 sagt für die übrigen Regeln „seit 2008“.

## Erledigung

Alle Befunde sind am Normtext nachgeprüft. Alle tragen und sind eingearbeitet; Abweichungen vom Vorschlag stehen dabei.

| Befund | Erledigung |
|---|---|
| K1.1 | `befugt` trennt § 99 Abs 1 (`offen` bis 29. Dezember 2014, `ja` ab 30. Dezember 2014) von Abs 2 bis 4. Grenztage und Fassungsliste berichtigt. |
| K1.2 | Statt `ausschliessen` jetzt `oeffentlichkeit` mit vier Ergebnissen: auszuschließen (§ 213), darf ausgeschlossen werden (§ 229 StPO), öffentlich, offen. Die Frage sagt „darf, muss aber nicht“. |
| K1.3 | `verwertbar` unterscheidet verfallsbedrohte Sachen (§ 207) und Sachen zur Sicherung (§ 115e StPO, nur auf Antrag der Staatsanwaltschaft). Neuer Befund im Modulkopf. |
| K1.4 | Frage und Antwort umgestellt: Es zählt der Beginn des Strafverfahrens; eine Prüfung durch das Finanzamt zählt nicht. Docstring von `gericht` ergänzt. |
| K2.1 | Antwort sagt jetzt, dass die Selbstanzeige für diese Tat nicht mehr hilft, wenn schon ermittelt wird. |
| K2.2 | Andere Taten: `offen`. |
| K2.3 | Ohne Bericht: `offen`, beide Lesarten unter „Auslegung“. Der Satz `ohne_bericht_kein_antrag` ist entfernt; der Befund nennt nur noch den Beginn der Frist. |
| K2.4 | Erwachsene 2008 bis 2015: `nein` nach § 198 Abs 2 Z 1 StPO in den damaligen Fassungen (`NOR40092943`, `NOR40153722`, beide gelesen). Jugendliche: `offen`. |
| K2.5 | Beide Funktionen geben eine Wertung; wo § 210 nichts anordnet, `offen`, mit Hinweis auf § 86 StPO. |
| K2.6 | Neue Eingabe `andereVerurteilung` und neues Ergebnis `keinFoermlicherFreispruch`. Der Satz `kein_freispruch_259_neben_verurteilung` schließt den Widerspruch aus. Wortlaut des § 214 Abs 2 und Rechtsprechung stehen nebeneinander; 11 Os 60/91 (RS0086770) und 12 Os 38/76 sind im Volltext gelesen. Die Frage sagt „nach der Rechtsprechung“ und nennt den Wortlaut. |
| K2.7 | Eingabe nach dem Wortlaut (`eigentumAnderer`); die Einschränkung steht als zweite Lesart mit den Entscheidungen. |
| K2.8 | Andere Berufe: `offen`. |
| K2.9 | Antwort nennt den Verdacht und die Sicherung der voraussichtlichen Geldstrafe. |
| K3.1 | `legitimiert` hat für Z 2 bis 4 den Einfluss der Formverletzung als Eingabe, für beide Richtungen nach § 281 Abs 3 StPO. |
| K3.2 | `rangtag` zählt die Sicherstellung nur, wenn die Beschlagnahme auf sie folgt; sonst gilt der Tag der Beschlagnahme. Vor dem 1. Jänner 2008 geben die Funktionen mit einem Tag einheitlich `none` (`Geltung.nurSeit2008`, mit Grenztag). |
| K4.1 | 11 Os 60/91 aufgenommen; 12 Os 38/76 mit dem, was es trägt. 15 Os 112/91 nur noch zur Verjährung, mit dem Vermerk, dass der Rechtssatz zu § 214 nichts sagt. Den Volltext liefert das RIS hier nicht; insoweit stützt sich die Änderung auf den Review. |
| K4.2, K4.3 | Die fehlenden Bedingungen sind ergänzt. |
| K4.4 bis K4.6 | Texte auf das eingeschränkt, was die Entscheidungen tragen; bei § 206 steht „zur Fassung vor 1976“. |
| K4.7 | Aussage zum Ausschussbericht und zu § 46a JGG berichtigt; „nicht entschieden“ statt „strittig“. |
| K4.8 | Vermerk zur Findok in allen vier Modulköpfen. |
| K4.9 | Antwort nennt „nach dem Akt“ und trennt Ermittlungsverfahren (§ 106 StPO) und Zeit nach der Anklage (§§ 87, 88 StPO). |

Nicht geändert: `zweiRichter` bleibt ohne Datum. Seit wann § 32 Abs 1a StPO in der heutigen Form gilt, ist auch hier nicht geprüft.

## Gate

Volles Gate am 24. Dezember 2026 auf `01bb1a32c`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
