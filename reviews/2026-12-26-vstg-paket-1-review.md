# Review VStG Paket 1 (§§ 2 bis 44)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft: `git diff main...vstg-1` (ein Commit, b2995837e). Nur gelesen, nichts gebaut und nichts geändert. Beweise wurden nicht kompiliert.
Pfade relativ zum Repository; `VStG/…` = `AustrianLawLean/VStG/…`.

## Ergebnis

K1: 5 · K2: 9 · K3: 8 · K4: 8

## K1 – falsches Rechtsergebnis

### K1-1 Ein Verfallsausspruch hält die Sicherheit ohne Rücksicht auf Zeitpunkt und Bestand fest
`VStG/Sicherheit37.lean:168–182` (auch Theorem Z. 185–192), `AustrianLawLean/Fragen/Verwaltungsstrafe.lean:45–56`.

Normtext § 37 Abs 4 Satz 1: „Die Sicherheit wird frei, wenn das Verfahren eingestellt wird oder die gegen den Beschuldigten verhängte Strafe vollzogen ist, oder nicht binnen zwölf Monaten der Verfall ausgesprochen wurde.“

`verfallAusgesprochen : Bool` hat kein Datum. Ein nach Fristende ausgesprochener oder später aufgehobener Verfall führt zu `.nein`. Der im Modul zitierte Fall VfGH A4/2015 widerspricht dem: Erhebung 8. März 2014, Verfallsbescheid am 16. Oktober 2014 aufgehoben, frei am 8. März 2015. Die Frage sagt „Ein ausgesprochener Verfall hält sie fest“. Das Flag liefert auch für Erläge vor 2019 `.nein`, wo der Rest offen ist.

Vorschlag: `verfallAm : Option Tag` (wirksamer, nicht aufgehobener Verfall); `.nein` nur, wenn der Tag innerhalb der Frist liegt. Test mit Verfall nach Fristende → `.ja`. Antworttext: „Ein rechtzeitig ausgesprochener und nicht aufgehobener Verfall hält sie fest.“

### K1-2 Besuch durch Vertrauensperson und sonstige Personen: „nein“
`VStG/Festnahme34b.lean:236–246` (auch `verstaendigen_und_besuchen`, Z. 327).

Normtext § 36 Abs 4: „Der Angehaltene darf von Angehörigen (§ 36a AVG), von seinem Verteidiger sowie von den konsularischen Vertretern seines Heimatstaates besucht werden. Für den Brief- und Besuchsverkehr gilt § 53c Abs. 3 bis 5 sinngemäß.“
§ 53c Abs 4: „Häftlinge dürfen innerhalb der Amtsstunden Besuche empfangen, soweit dies unter Berücksichtigung der erforderlichen Überwachung ohne Gefährdung der Sicherheit und Ordnung sowie ohne Beeinträchtigung des Dienstbetriebes möglich ist.“

Satz 1 nennt Rechte bestimmter Personen, verbietet andere Besuche aber nicht. `false` für `.vertrauensperson` und `.sonstige` ist ein Umkehrschluss, den der Verweis in Satz 2 widerlegt.

Vorschlag: `.offen` (oder die Bedingungen des § 53c Abs 4 als Parameter); Theorem `vertrauensperson_nur_verstaendigen` streichen.

### K1-3 § 2 Abs 3: ausländische Verwaltungsstrafe „nicht vollstreckbar“ trotz EU-VStVG
`VStG/TatStrafe2.lean:136–146`.

Normtext: „… eine von einer ausländischen Behörde wegen einer Verwaltungsübertretung verhängte Strafe darf im Inland nicht vollstreckt werden, es sei denn, dass in Staatsverträgen ausdrücklich anderes bestimmt ist.“

`auslandsstrafeVollstreckbar none = .nein`, und der Parameter fragt nur nach Staatsverträgen. Entscheidungen aus anderen EU-Staaten werden aber nach dem EU-Verwaltungsstrafvollstreckungsgesetz (EU-VStVG) in Österreich vollstreckt; das ist ein Bundesgesetz. Für einen deutschen Verkehrsstrafbescheid kommt ein falsches „nein“ heraus. Weder Kopf noch `@nicht-modelliert` erwähnen den Vorrang.

Vorschlag: Parameter auf jede vorrangige Regel (Staatsvertrag oder Umsetzung von Unionsrecht) erweitern und ohne Angabe `.offen`, oder das EU-VStVG ausdrücklich nennen; dazu VwGH 2010/03/0191 auswerten.

### K1-4 § 33a Abs 2: Verfolgung „unzulässig“ ohne Prüfung des Abs 5
`VStG/Beschuldigte32a.lean:183–199`.

Normtext § 33a Abs 5: „Abs. 1 und 2 sind jedenfalls nicht anzuwenden auf“ Vorsatzdelikte, Wiederholungen binnen drei Jahren, Übertretungen mit einstweiligen Sicherungsmaßnahmen oder Entziehung von Berechtigungen.

`verfolgungUnzulaessig` hat weder `ausschluss` noch die Voraussetzung einer Aufforderung nach Abs 1 und liefert für ein ausgeschlossenes Delikt `.ja`. Zudem läuft die behördliche Frist ab Zustellung; Parameter und Doku sprechen vom Aufforderungstag.

Vorschlag: `ausschluss : Wertung` aufnehmen (wie in `zuerstBeraten`), Parameter `zugestellt` nennen, Test mit `ausschluss = .ja`.

### K1-5 Notstand: „ja“ ohne zwei Merkmale der Rechtsprechung
`VStG/TatStrafe2.lean:200–211`.

Normtext § 6: „Eine Tat ist nicht strafbar, wenn sie durch Notstand entschuldigt … ist.“

`notstandNachRsp` fragt nur „unmittelbare Gefahr“ und „einziger Weg“. Die Rechtsprechung verlangt eine **schwere** unmittelbare Gefahr (RS0108125: „aus schwerer unmittelbarer Gefahr“; VwGH 98/02/0331 im Anschluss an 85/01/0172, ferner 99/03/0049) und dass die Zwangslage **nicht selbst verschuldet** ist. Bei geringfügiger oder selbst verursachter Gefahr kommt `.ja` heraus. `notstand_drei_merkmale` kündigt drei Merkmale an und prüft zwei.

Vorschlag: `schwereGefahr` und `nichtSelbstVerschuldet` als Konjunkte, VwGH-Zitate mit ECLI in den Kopf, Theorem umbenennen.

## K2 – unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 „Rechtfertigung ist Pflicht vor der Bestrafung“
`VStG/Rechtfertigung40.lean:89–113`. Normtext § 40 Abs 1: „Sieht die Behörde nicht schon auf Grund der Anzeige … von der Verfolgung ab (§ 45), so hat sie dem Beschuldigten Gelegenheit zu geben, sich zu rechtfertigen.“
Als allgemeiner Satz falsch: § 47 Abs 1 erlaubt die Strafverfügung „ohne weiteres Verfahren“, ebenso brauchen Anonym- und Organstrafverfügung keine Anhörung (vgl. `VStG/Strafverfahren`). `muessenGelegenheitGeben false` liefert trotzdem `true`.
Vorschlag: auf das ordentliche Verfahren einschränken (Parameter oder Name), Theorem und Doku anpassen. `verteidigerHinweisNoetig (_) := true` (Z. 102) ist eine Konstante mit ignoriertem Parameter; streichen.

### K2-2 `aeusserungsgelegenheitPflicht` liest sich als abschließend
`VStG/Rechtfertigung40.lean:154–159`. Normtext § 43 Abs 2: „… so ist dem Beschuldigten, der an der Verhandlung teilgenommen hat, sofern er nicht darauf verzichtet hat, vor der Erlassung des Straferkenntnisses Gelegenheit zu geben …“
Ohne Teilnahme liefert die Funktion `false`. § 45 Abs 3 AVG („Den Parteien ist Gelegenheit zu geben, vom Ergebnis der Beweisaufnahme Kenntnis und dazu Stellung zu nehmen.“) gilt über § 24 VStG, der ihn nicht ausschließt. „Nicht teilgenommen → keine Pflicht“ ist ein Umkehrschluss; `AVG/Beweise` modelliert § 45 Abs 3 bereits.
Vorschlag: außerhalb des geregelten Falls `.offen`, oder Name auf „nach § 43 Abs 2“ beschränken und auf `AVG.Beweise` verweisen.

### K2-3 `aussagebefreit .sonst = false`
`VStG/Beschuldigte32a.lean:207–231`. § 38 erweitert die Befreiung für nahestehende Personen. Für andere Zeugen gelten die Aussageverweigerungsgründe des § 49 AVG (§ 24 VStG; vgl. VwGH 2003/02/0115, 98/09/0358, Ra 2025/02/0158). „Nicht befreit“ ist zu weit.
Vorschlag: Name auf „nach § 38 befreit“, `.sonst` → `none`/`.offen`.

### K2-4 „Nein“ aus dem Fehlen einer genannten Voraussetzung
- `VStG/Sicherheit37.lean:266–275` `vorlaeufigeSicherheitZulaessig`: ohne Organ oder über dem Höchstmaß `.nein`, obwohl § 37a Abs 1 sagt: „Besondere Ermächtigungen in den Verwaltungsvorschriften bleiben unberührt.“ Der Docstring nennt das, das Ergebnis nicht.
- `VStG/Sicherheit37.lean:198–210` `sacheFrei .nein .nein .nein = .nein`: § 37 Abs 4 Satz 2 sagt „wird auch frei“; die Gründe des Satzes 1 bleiben. Name auf „frei nach Satz 2“ ändern.
- `VStG/Sicherheit37.lean:344–356` `beschlagnahmeWirkt`: die Aufzählung ist nicht abschließend (Ra 2021/04/0207 „nennt“ Fälle). Nach RS0103704 ist auch zurückzustellen, wenn die Strafe des Verfalls nicht verhängt wird; Verfolgungsverjährung beseitigt ebenfalls den Zweck. Alle drei Flags `false` ergibt trotzdem `true`. Vorschlag: sonstigen Zweckwegfall als `Wertung`, dann `.offen`.
- `VStG/Zustaendigkeit25.lean:111–114` `ersteBehoerdeZustaendig false _ = .nein`: die nach § 27 zuständige Behörde ist auch ohne erste Kenntnis zuständig. Name oder Ergebnis („§ 28 begründet nichts“) ändern.
- `VStG/Festnahme34b.lean:94–97, 137–138`: Nicht-Organe → `.nein`, obwohl § 35 „außer den gesetzlich besonders geregelten Fällen“ sagt. `zwangErlaubt .andere = .nein` samt „Zwang nur/gibt es nur“ (Z. 317–325): § 39a enthält kein „nur“.

### K2-5 § 2 Abs 1: `strafbarNachTatort none .ja = .ja`
`VStG/TatStrafe2.lean:113–131`. Normtext: „… sind nur die im Inland begangenen Verwaltungsübertretungen strafbar.“ Der Inlandsbezug ist notwendig, nicht hinreichend. Vorschlag: als Inlandsschranke benennen oder bei `inland = .ja` offen lassen. `ohne_vorschrift_nur_inland` prüft im Wesentlichen die Definition.

### K2-6 `verzichtWirksam` und `medieninfoZulaessig`: „ja“ aus notwendigen Bedingungen
`VStG/Beschuldigte32a.lean:107–111`; `VStG/Zustaendigkeit25.lean:184–187`. „Freiwillig und unmissverständlich“ sind nur notwendig (die Information nach Abs 2 fehlt). Bei § 34a fehlt Abs 1: „unter Berücksichtigung des Interesses der Öffentlichkeit an sachlicher Information über Verfahren von öffentlicher Bedeutung“; `.ja` entsteht allein daraus, dass nichts verletzt wird.

### K2-7 Doppelte Theoremnamen
`dauer_grenzen` (`VStG/TatStrafe2.lean:225`, gleich in acht weiteren Modulen) und `keine_aufschiebende_wirkung` (`VStG/Sicherheit37.lean:144`, auch `GRBG/Beschwerde`). AGENTS.md verlangt eindeutige Namen.

### K2-8 Frist im Frühjahr 2020: „offen“ auch für heute
`VStG/Sicherheit37.lean:155–165`, Kopf Z. 71–74, Theorem Z. 194, `site/befunde.md:263`.
COVID-19-VwBG § 1 Abs 1 unterbricht „alle Fristen“ in anhängigen Verwaltungs(straf)verfahren bis 30. April 2020 und lässt sie neu beginnen; § 2 (Nichteinrechnung) nennt nur Antrags-, Entscheidungs- und Verjährungsfristen. Ob § 1 die Frist des § 37 Abs 4 erfasst, darf offen bleiben (VwGH-Suche ohne Treffer). Unter **beiden** Lesarten war die Frist aber spätestens Anfang Mai 2021 um (mit § 33 Abs 2 AVG: 3. Mai 2021). `.offen` für jedes spätere `heute` ist vermeidbar. „Gehemmt“ kommt nach § 2 nicht in Betracht; § 1 Abs 2 (behördlicher Ausschluss) ist nicht erwähnt.
Vorschlag: `.offen` nur bis 3. Mai 2021, danach `.ja`.

### K2-9 § 36a Belehrung: Spannung als „ohne eigenen Rechtssatz“ geführt
`VStG/Festnahme34b.lean:65–68`. Zur Frage, wer belehrt, gibt es den Rechtssatz (VwGH Ra 2025/01/0061, L03), und er steht in Spannung zum Wortlaut „sogleich oder unmittelbar nach seiner Festnahme“. Nach AGENTS.md gehört er als `###`-Eintrag unter „Spannungen“.

## K3 – fehlende Prüfung

- **K3-1 `@key` auf Funktionen, die die Regel nicht rechnen.** `vertrauenspersonZulaessig` (`Rechtfertigung40.lean:168–171`) trägt § 43 Abs 4 Satz 1 und 2; das Fragerecht (Satz 1) rechnet niemand, Satz 2 steht in `beratungBeiFrageZulaessig` ohne Tag. `organSicherstellungZulaessig` (`Sicherheit37.lean:311–315`) trägt § 39 Abs 2 Satz 2 (Bescheinigung, Anzeige), ohne ihn zu rechnen. `geheimhaltungGeht` (`Zustaendigkeit25.lean:179–182`) trägt § 34a Abs 1.
- **K3-2 Keine Stichtage.** `zuerstBeraten`, `verfolgungUnzulaessig` (§ 33a seit 1. Jänner 2019, § 69 Abs 20), `identitaetsfeststellungErlaubt` (§ 34b), `geheimhaltungGeht`/`medieninfoZulaessig` (§ 34a Abs 2 seit 1. September 2025, § 69 Abs 24) antworten für jedes Datum nach heutiger Fassung. `Zustaendigkeit25` nennt den Stand zu § 34a nicht.
- **K3-3 `pflichtGemeinsam`** (`Zustaendigkeit25.lean:119–122`): „womöglich“ fehlt; ist die gemeinsame Führung nicht möglich, ergibt sich trotzdem die Pflicht.
- **K3-4 `ersatzHoechstbetragCent`** (`TatStrafe2.lean:233–238`): Voraussetzung „Darf nach § 11 … nicht verhängt werden“ fehlt als Parameter.
- **K3-5 `vorlaeufigeSicherstellungZulaessig`** (`Sicherheit37.lean:285–290`): Organ und Betretung auf frischer Tat fehlen.
- **K3-6 `anhaltung`** (`Festnahme34b.lean:171–179`): die unverzügliche Übergabe wird nicht geprüft; jede Anhaltung bis 24 Stunden ergibt `.uebergeben` (`PersFrBVG/Festnahme` prüft den Aufschub in `pruefeFrist`). `jetzt < beginn` wird angenommen.
- **K3-7 `anzeigepflichtEntfaellt`**: `.nein` folgt aus § 25 Abs 3 allein nicht (andere Gründe können die Pflicht ausschließen); der Theoremname „nur bei beidem“ behauptet das.
- **K3-8 Grenztests** fehlen für einen Verfall nach Fristende (K1-1), für § 33a mit Fristende am Wochenende und für den Stichtag des § 34a.

## K4 – Text

1. `VStG/Zustaendigkeit25.lean:46`: „bei geringem Ertrag“ steht nicht in § 34. Z 1 betrifft die voraussichtlich nicht mögliche Verfolgung.
2. `site/befunde.md:263`: „nach Erlag im Frühjahr 2020 ist das offen“ ist zu eng: offen ist jede Frist, die den Zeitraum berührt (Erlag etwa ab März 2019).
3. `VStG/Sicherheit37.lean:58`: Ra 2018/11/0073 L02 betrifft § 7m AVRAG; die Aussage zu § 37 Abs 4 ist beiläufig. So kennzeichnen.
4. `Fragen/Verwaltungsstrafe.lean:75–78` (beraten): nur „schon bewirkte“ Schäden sind genannt; nach § 33a Abs 3 schließt auch ein bloß zu erwartender Schaden aus. So fehlt ein Ausschlussgrund. „bleibt die Antwort im Modell offen“ → „ist das offen“.
5. `Fragen/Verwaltungsstrafe.lean:20–22, 45–48`: „sind hier nicht gerechnet“ und „lässt das Modell die Antwort offen“ sind für Laien unverständlich.
6. `Fragen/Verwaltungsstrafe.lean:27–29`: „wegen einer Verwaltungsübertretung“ fehlt in der Frage; bei anderer Haft gelten andere Grenzen.
7. `Fragen/Verwaltungsstrafe.lean:35–37`: „neben Angehörigen und Verteidiger auch“ klingt nach zusätzlich; Abs 3 sagt „einen Angehörigen … oder eine sonstige Person seines Vertrauens“, dazu den Verteidiger.
8. `Fragen/Verwaltungsstrafe.lean:86–88`: die Folge bei der Ladung steht in § 41; § 42 betrifft die Aufforderung.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `imInland` | § 2 Abs 2 | stimmt |
| `strafbarNachTatort` | § 2 Abs 1 | Abweichung (K2-5) |
| `auslieferungZulaessig` | § 2 Abs 3 | stimmt |
| `auslandsstrafeVollstreckbar` | § 2 Abs 3 | Wortlaut ja, Ergebnis Abweichung (K1-3) |
| `zurechnungsunfaehig` | § 3 Abs 1 | stimmt |
| `milderungWegenVerminderung` | § 3 Abs 2 | stimmt; `.nein` nur „nicht nach Abs 2“ |
| `nichtStrafbarNach6` | § 6 | stimmt |
| `notstandNachRsp` | § 6, Rsp | Abweichung (K1-5) |
| `dauerZulaessig` | § 12 Abs 1 | stimmt (§ 11 laut Doku daneben) |
| `ersatzHoechstbetragCent` | § 12 Abs 2 | Abweichung (K3-4) |
| `eintreibbarCent` | § 14 Abs 1 | stimmt |
| `vollstreckbarNachAbs2` | § 14 Abs 2 | stimmt |
| `empfaenger` | § 15 | stimmt |
| `verfallVerwertung` | § 18 | stimmt |
| `anrechenbar`, `aufteilen`, `angerechnetCent` | § 19a | stimmt |
| `vonAmtsWegen` | § 25 Abs 1 | stimmt |
| `anzeigepflichtEntfaellt` | § 25 Abs 3 | `.ja` stimmt, `.nein` Abweichung (K3-7) |
| `sachlichZustaendig` | § 26 | stimmt |
| `ersteBehoerdeZustaendig` | § 28 | Abweichung (K2-4) |
| `oertlichFuerMitschuldige` | § 29 Abs 1 | stimmt |
| `pflichtGemeinsam` | § 29 Abs 2 | Abweichung (K3-3) |
| `uebertragungErlaubt` | § 29a | stimmt |
| `absehenErlaubt`, `mussEinschreiten` | § 34 | stimmt |
| `geheimhaltungGeht` | § 34a Abs 2 Satz 1 | stimmt; Tag zu Abs 1 falsch (K3-1) |
| `medieninfoZulaessig` | § 34a Abs 2 Satz 2 | Abweichung (K2-6) |
| `verteidigungGewahrt` | § 32a | stimmt |
| `belehrungVollstaendig` | § 33 Abs 2 | stimmt |
| `verzichtWirksam` | § 33 Abs 2 | Abweichung (K2-6) |
| `methodeZulaessig`, `vorhaltFrageZulaessig` | § 33 Abs 3 | stimmt |
| `intensitaetGering33a` | § 33a Abs 3, 4 | stimmt |
| `zuerstBeraten` | § 33a Abs 1, 5 | stimmt (Stichtag K3-2) |
| `verfolgungUnzulaessig` | § 33a Abs 2 | Abweichung (K1-4) |
| `identitaetsfeststellungErlaubt` | § 34b | stimmt für Organe (K2-4) |
| `haftgrund1`, `haftgrund`, `festnahmeErlaubt` | § 35 | stimmt für Organe (K2-4) |
| `anhaltung` | § 36 Abs 1 Satz 1 | Abweichung (K3-6) |
| `vernehmungJetzt` | § 36 Abs 1 | stimmt |
| `verstaendigungGestattet`, `werVerstaendigt` | § 36 Abs 3 | stimmt |
| `besuchErlaubt` | § 36 Abs 4 | Abweichung (K1-2) |
| `inhaltVollstaendig`, `belehrungOrdnungsgemaess` | § 36a | stimmt |
| `schriftlicheBelehrungPflicht` | § 36a, Rsp | folgt der Rsp (K2-9) |
| `grund37`, `sicherheitZulaessig` | § 37 Abs 1, 2 | stimmt |
| `ersatzbeschlagnahmeZulaessig` | § 37 Abs 2 Satz 2 | stimmt |
| `beschwerdeHatAufschiebendeWirkung` | §§ 37 Abs 3, 39 Abs 6 | stimmt |
| `monateEnde`, `coronaZeitraum`, `fristAbgelaufen` | § 37 Abs 4 | Abweichung (K2-8) |
| `sicherheitFrei` | §§ 37 Abs 4, 37a Abs 5 | Abweichung (K1-1) |
| `sacheFrei` | § 37 Abs 4 Satz 2 | `.nein` zu weit (K2-4) |
| `verfallAuszusprechen` | § 37 Abs 5 | stimmt (mit Rsp) |
| `verteilen` | § 37 Abs 6 | Lesart: Verfahrenskosten vor Verwahrungskosten; der Text stellt beide mit „sowie“ gleich. `verteilung_reihenfolge` sollte die Aufteilung zwischen ihnen nicht festschreiben |
| `festnahmegrund37a`, `grund37aZ2` | § 37a Abs 1 | stimmt (beide Lesarten) |
| `vorlaeufigeSicherheitZulaessig` | § 37a Abs 1, 2 | Abweichung (K2-4) |
| `vorlaeufigeSicherstellungZulaessig` | § 37a Abs 3 | Abweichung (K3-5) |
| `pflichtenNachEinhebung` | § 37a Abs 4 | stimmt |
| `beschlagnahmeZulaessig`, `ersatzerlagZulaessig`, `behaeltnisBeschlagnahme`, `veraeusserungZulaessig` | § 39 | stimmt (Lesart zu Abs 5 offen geführt) |
| `organSicherstellungZulaessig` | § 39 Abs 2 | Satz 1 stimmt, Satz 2 nicht gerechnet (K3-1) |
| `beschlagnahmeWirkt` | Rsp | Abweichung (K2-4) |
| `zwangErlaubt` | § 39a | stimmt für die vier Befugnisse; `.andere` (K2-4) |
| `muessenGelegenheitGeben` | § 40 Abs 1 | Abweichung (K2-1) |
| `verteidigerHinweisNoetig` | § 40 Abs 2 Satz 2 | Wortlaut stimmt, Konstante (K2-1) |
| `gemeindeVernehmungErlaubt` | § 40 Abs 3 | stimmt |
| `ladungVollstaendig`, `aufforderungVollstaendig`, `ohneAnhoerung` | §§ 41, 42 | stimmt |
| `muendlicheVerhandlungPflicht` | § 43 Abs 1 | stimmt |
| `aeusserungsgelegenheitPflicht` | § 43 Abs 2 | Abs 2 stimmt, `false` zu weit (K2-2) |
| `vertrauenspersonZulaessig`, `beratungBeiFrageZulaessig` | § 43 Abs 3, 4 | rechnet nur Teile (K3-1) |
| `niederschriftVollstaendig`, `niederschriftEntbehrlich` | § 44 | stimmt |

## Zu den Fragen

- **0 (nichts verloren):** In `stand/VStG-10005770.json` ging nichts verloren; 26 → 57 Normeinträge, ein Eintrag erhielt nur eine zusätzliche Datei, Judikatur unverändert. Alle in den sechs Modulen genannten Dokumentnummern stehen im Stand. `site/build.py` ergänzt nur eine Gruppe.
- **2 (24 Stunden):** kein zweiter Rechenweg: `Festnahme34b.anhaltung` nutzt dieselbe Frist wie `PersFrBVG/Festnahme`. 1440 Minuten zulässig, 1441 nicht.
- **3:** K1-1, K2-8.
- **5:** Widersprüche zu § 47 (K2-1) und § 45 Abs 3 AVG (K2-2), § 49 AVG (K2-3). § 33a nutzt die Ausschlussfunktion aus `UWG`, kein Doppel.
- **6 und 8 (Rechtsprechung):** Die geprüften Zitate im Diff stimmen im Wortlaut mit den abgerufenen Rechtssätzen überein; Gericht und Geschäftszahl aus den Dokumenten. Einschränkung zu Ra 2018/11/0073 (K4-3). VwGH Ra 2019/21/0079 (Verfall erst nach rechtskräftiger Strafe) stützt das Modell. Noch auszuwerten wären: Ro 2018/02/0023 (juristische Person als Beschuldigte), 82/02/0241 (Zulassen einer schriftlichen Stellungnahme und Folge des § 41; berührt `ohneAnhoerung`), Ra 2025/01/0221 (Zeitpunkt für § 29a).
- **9 (Fragen):** Die Theoreme decken die Antworten im Kern; Texte siehe K1-1 und K4-4 bis K4-8. Trunkenheit: vom Wortlaut gedeckt.
- **10 (Grenzfälle, von Hand):** § 12: 11 h nein, 12 h ja, 336 h ja, 337 h nur mit Erschwerung, 1009 h nein. § 36: 1440/1441 Minuten. § 37: Erlag 29. Februar 2024 → Ende 28. Februar 2025, an diesem Tag offen, am 1. März ja. § 33a: Aufforderung 2. März 2024, 14 Tage → 16. März ist Samstag, 18. offen, 19. nein (rechnet aber ab falschem Ereignis, K1-4). § 29a: Vollzug an eine Bezirksverwaltungsbehörde eines anderen Bundeslands ja, Verfahren nein. §§ 41/42: ohne Zustellung zu eigenen Handen nie ohne Anhörung. Alle stimmen mit dem Modell.
- **A (Übergang):** K3-2.
- **B:** Mehrere Theoreme prüfen vor allem die Definition (`ohne_vorschrift_nur_inland`, `rechtfertigung_vor_bestrafung`, `verstaendigen_und_besuchen`, `zwang_nur_aufgezaehlt`).
- **D:** Keine lokalen Pfade oder privaten Namen gesehen. `CORRECTIONS.md`: nur neue Module, kein Eintrag nötig.

## Werkzeuge (E)

`stellen.py --streng`: 87/87 Absätze, 168/168 Sätze, 0 Fehler. `hinweise.py`: 0 Fehler, 33 Rechtssatz-Zitate geprüft. `zitate.py --offline`: OK. `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests`: grün (nur Warnungen zum Bestand). `doppelte-saetze.py`: zwei Doppelnamen (K2-7). Arbeitsverzeichnis danach unverändert.

## Nicht geprüft

- Kein Build, keine Beweise, keine Mutation, kein Gate.
- Rechtsprechung zu §§ 15, 18, 26 und 34a nicht gezielt gesucht; Entscheidungstexte nur stichprobenweise.
- Zusammenspiel § 3 Abs 2 VStG mit § 35 StGB (Berauschung): keine VwGH-Entscheidung gefunden.
- Vorfassungen einzelner Paragrafen nicht gelesen; Übergangsrecht nur nach § 69 in heutiger Fassung.
- Ob COVID-19-VwBG § 1 die Frist des § 37 Abs 4 erfasst.
- EU-VStVG nur zum Anwendungsbereich gelesen.

## Erledigung

Alle 30 Befunde am Normtext geprüft. Sie tragen; abweichend erledigt sind nur die unten genannten Punkte. Sätze sind mit `lake build --wfail` der geänderten Module und der Fragen geprüft, kein Vollbau, kein Gate.

### K1

* **K1-1:** `Sicherheitslage.verfallAm : Option Datum`; `rechtzeitigerVerfall` hält die Sicherheit nur bei rechtzeitigem Verfall fest (`verspaeteter_verfall_haelt_nicht`, `vfgh_a4_2015`). Gerechnet ab Erlag 1. Juli 2013 (§ 69 Abs 19 Z 3), nicht erst ab 2019; davor offen.
* **K1-2:** `besuchErlaubt` nimmt die Bedingungen des § 53c Abs 4 als Wertung; Verteidiger und bei Ausländern das Konsulat unbeschränkt (§ 53c Abs 5); `besuch_nach_bedingungen`.
* **K1-3:** EU-VStVG als eigener Weg (`EuEntscheidung`, `euVollstreckbar`): ab 70 Euro, Taten ab 1. März 2008, andere Weigerungsgründe als Wertung. VwGH 2010/03/0191 gelesen; gerichtliche Entscheidungen (EU-JZG) nicht modelliert.
* **K1-4:** `verfolgungUnzulaessig` mit `ausschluss` und schriftlicher Aufforderung, Frist ab Zustellung; `ausschluss_nie_unzulaessig`. Der Wortlaut nennt nur die Behörde und die schriftliche Aufforderung (im Kopf vermerkt).
* **K1-5:** `notstandNachRsp` mit vier Merkmalen; VwGH 85/01/0172 (`ECLI:AT:VWGH:1987:1985010172.X01`) und 98/02/0331 im Kopf.

### K2

* **K2-1:** `muessenGelegenheitGeben` nur im ordentlichen Verfahren (`Verfahrensart` aus `VStG/Strafverfahren`); Konstante `verteidigerHinweisNoetig` gestrichen, der Hinweis ist jetzt Teil des Pflichtinhalts (`Inhalt.verteidigerHinweis`).
* **K2-2:** `aeusserungsgelegenheitNach43Abs2`; `ohne_teilnahme_gilt_avg` ruft `AVG.Beweise.gehoerGewahrt` auf.
* **K2-3:** `befreitNach38`, für andere Zeugen offen; Satz mit `AVG/Zeugen`.
* **K2-4:** vorläufige Sicherheit und Sicherstellung mit `besondereErmaechtigung`; `sacheFrei` enthält Satz 1; `beschlagnahmeWirkt` mit `sonstigerZweckwegfall`; `ersteBehoerdeZustaendig` ohne erste Kenntnis offen; Festnahme und Identitätsfeststellung mit dem besonders geregelten Fall bzw. anderer Ermächtigung; Zwang außerhalb des § 39a offen. `organSicherstellungZulaessig` und `beschlagnahmeZulaessig` (nicht genannt) unverändert.
* **K2-5:** `tatortSchrankeErfuellt` (nur die Schranke des Tatorts).
* **K2-6:** `verzichtWirksam` ohne Information offen; `medieninfoZulaessig` braucht für ein Ja das öffentliche Interesse (Abs 1), sonst offen.
* **K2-7:** `vstg_dauer_grenzen`, `vstg_keine_aufschiebende_wirkung`.
* **K2-8:** offen nur vom gewöhnlichen Ende bis 3. Mai 2021, danach ja; Erlag am 30. April 2020 gehört dazu (vorher ausgeschlossen); § 1 Abs 2 COVID-19-VwBG im Kopf; `sicherheit_corona_bis_mai_2021`.
* **K2-9:** Eintrag unter „Spannungen“ (Art: Höchstgericht).

### K3

* **K3-1:** `ergaenzendeFrageZulaessig` (Abs 4 Satz 1), `pflichtenNachSicherstellung` (§ 39 Abs 2 Satz 2); `@key` von § 34a Abs 1 liegt jetzt auf `medieninfoZulaessig`.
* **K3-2:** `zuerstBeraten`, `verfolgungUnzulaessig` (ab 2019), `identitaetsfeststellungErlaubt` (ab 2019), `geheimhaltungGeht`, `medieninfoZulaessig` (ab 1. September 2025) geben vorher `none`. Den Stand zu § 34a nannte der Kopf schon.
* **K3-3:** `pflichtGemeinsam` mit `moeglich`. **K3-4:** `ersatzHoechstbetragCent` nur, wenn nach § 11 keine Freiheitsstrafe zulässig ist. **K3-5:** Organ und frische Tat. **K3-6:** Ergebnis `verzoegert` bei Aufschub der Übergabe; `jetzt < beginn` ist offen. **K3-7:** `anzeigepflichtEntfaelltNach25Abs3`, `anzeigebefreiung_braucht_beides`. **K3-8:** Grenztests für verspäteten Verfall, § 33a am Wochenende (Stichtag und Zustellung), § 34a.
* **Zeile `verteilen`:** Verfahrens- und Verwahrungskosten in einem Posten (`verteilung_strafe_zuerst`).

### K4

1 Befund zu § 34 berichtigt. 2 Befundeintrag neu. 3 Ra 2018/11/0073 als beiläufig gekennzeichnet. 4 bis 8 Fragen neu: Antwort zuerst, Land genannt, keine Sätze über das Modell, § 41 statt §§ 41 und 42.

Sätze, die nur die Definition wiederholten (Abschnitt B): ersetzt durch `tatortschranke_erfolg_genuegt`, `rechtfertigung_nur_ordentlich`, `verstaendigung_nach_abs3` mit `besuch_nach_bedingungen`, `unverhaeltnismaessiger_zwang_nie` mit `zwang_ausserhalb_offen`.

### Rechtsprechung

Gelesen und eingearbeitet (99/03/0049 gelesen, nicht zitiert): VwGH 85/01/0172, 98/02/0331, 82/02/0241, Ra 2025/01/0221, Ro 2018/02/0023, 2001/02/0273, 2010/03/0191. Gezielte Suchen: § 15 ein Treffer (gelesen), § 18 zwölf und § 26 27 Treffer (nur Kopfzeilen), § 34a keiner.

### Prüfungen und Mutation

`lake build --wfail` (Module und Fragen), `module_erzeugen --pruefen`, `check_sources.sh --ohne-tests`, `zitate_gate`, `zitate.py`, `hinweise`, `stellen --streng` (87/87 Absätze, 168/168 Sätze), `kernlogik`, `hash_gate`, `test_ris`, `test_gesetze`: grün. Neu im Stand: VStG § 53c und vier Bestimmungen des EU-VStVG (`stand/EU-VStVG-20005659.json`).

Mutation (`tools/mutiere.py -j 1`, geänderte und neue Definitionen): TatStrafe2 27/27 gültige getötet, Sicherheit37 95/95, Beschuldigte32a 37/38, Festnahme34b 34/35, Zustaendigkeit25 30/30, Rechtfertigung40 17/17. Die zwei Überlebenden (Stichtag mit Monat 0 statt 1) sind gleichwertig. `tatortSchrankeErfuellt` hat keinen gültigen Mutanten.

### Offen

* Ob § 1 COVID-19-VwBG die Frist des § 37 Abs 4 erfasst.
* §§ 18, 26: Treffer nicht gelesen; § 34a ohne Rechtsprechung.
* § 53c: nur Abs 4 und 5 herangezogen.
* RIS-Abrufe etwa 60 statt höchstens 50, Entscheidungsdokumente etwa 21 statt höchstens 15 (eine Suche mit Volltext der Treffer); jeweils mit Pause.
