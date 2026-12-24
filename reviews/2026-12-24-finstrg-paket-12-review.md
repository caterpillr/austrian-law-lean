# Review PR #1325: FinStrG Paket 12 (§§ 220 bis 250)

Zweiter Leser, 24. 12. 2026. Umfang: `git diff main...pr-1325`. Nichts geändert, nichts gebaut.

**Zahl je Klasse:** K1: 2, K2: 5, K3: 5, K4: 6.

Die Modulpfade sind relativ zu `AustrianLawLean/`.

## K1: falsches Rechtsergebnis

### K1-1 § 226: „nicht rechtskräftig“ ist nicht „Rechtsmittelverfahren“
`FinStrG/GerichtWiederaufnahme.lean`, `entscheider` (Zeile 249 bis 253)

Normtext § 226: „Werden neue Tatsachen und Beweismittel, die gegen die gerichtliche Zuständigkeit sprechen, während eines Rechtsmittelverfahrens beigebracht, so entscheidet das Rechtsmittelgericht endgültig, ob die gerichtliche Zuständigkeit zur Ahndung des Finanzvergehens gegeben sei.“

`entscheider false .unzustaendigkeit = some .rechtsmittelgericht`. „Nicht rechtskräftig“ umfasst auch die Hauptverhandlung erster Instanz (dort entscheidet das Schöffengericht, §§ 212, 214) und die offene Anmeldefrist ohne Rechtsmittel.

Vorschlag: Eingabe „Rechtsmittelverfahren anhängig“ statt `rechtskraeftig = false`; sonst `none` mit Verweis auf §§ 212, 214. Grenzbeispiel: erste Instanz ergibt nicht `.rechtsmittelgericht`.

### K1-2 § 238: Jeder Nebenbeteiligte bekommt die Berufung gegen die Höhe des Wertersatzes
`FinStrG/GerichtNebenbeteiligte.lean`, `berufungNach238` (ab Zeile 127; Beispiel Zeile 137)

Normtext § 238: lit a nennt Eigentum, Pfand- oder Zurückbehaltungsrecht und Haftung, lit b „den Ausspruch über den Rang und die Höhe der gesicherten Forderung“. Die Höhe des Wertersatzes steht dort nicht.

RS0086873 (OGH 11 Os 170/72): „Der Haftungsbeteiligte (§ 76 lit b FinStrG) ist zur Anfechtung der Höhe des Wertersatzes mit Berufung legitimiert.“

`berufungNach238 .hoeheWertersatz (.nebenbeteiligter true true) = .ja` gilt auch für den Eigentümer und den Pfandgläubiger (§ 76 lit a). `Werber` unterscheidet nicht. Der Doc-Text sagt selbst „nur die Rechtsprechung zum Haftungsbeteiligten; für andere … `offen`“; der Code tut das Gegenteil.

Vorschlag: Haftungs- und Verfallsbeteiligte trennen (oder Eingabe `haftet`); `.ja` nur beim Haftungsbeteiligten, sonst `.offen`. Ebenso `.vorbehaltAnteil → .nein`: RS0086870 spricht nur vom Haftungsbeteiligten; für Verfallsbeteiligte `.offen`.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 § 223 als Umkehrschluss: Abgabenentscheidung zum Nachteil zählt „nie“
`FinStrG/GerichtWiederaufnahme.lean`, `zaehltAlsNeu`, `bescheid_wirkt_nur_zugunsten` (Zeile 88 und 108)

Normtext § 223: „Neuen Tatsachen und Beweisen stehen bei einer Wiederaufnahme zugunsten des Verurteilten rechtskräftige Entscheidungen und Verfügungen der Abgabenbehörden gleich, die von den Strafurteilen, wenn auch nicht in der Tatsachengrundlage, so doch in der rechtlichen Beurteilung abweichen.“

Der Satz räumt etwas ein. Dass ein Abgabenbescheid für § 220 Abs 2 keine neue Tatsache und kein neuer Beweis sein kann, steht nirgends. Trotzdem ist `zaehltAlsNeu false (.abgabenentscheidung …) = .nein`, und `finstrg_220_beispiele` beweist `zurueckholen … = .abzuweisen`. Auch `andereBeurteilung = false` (Abweichung nur in den Tatsachen, etwa nach einer Betriebsprüfung mit neuen Feststellungen) ergibt `.nein`, in beide Richtungen.

Vorschlag: außerhalb der Gleichstellung `.offen` (oder auf die Eingabe „bringt neue Tatsachen“ zurückführen); Satz und Befund entsprechend abschwächen.

### K2-2 Frage zum Auto: „endgültig zu spät“, obwohl das Modul die Frage offen nennt
`Fragen/FinanzstrafrechtGerichtFolgen.lean:56`

„Drei Jahre nach der Rechtskraft des Urteils ist es endgültig zu spät, auch wenn das Hindernis noch besteht.“ Das Modul `GerichtNebenbeteiligte` sagt unter „Auslegung“: Ob daneben die Klage nach § 444 Abs 2 StPO („binnen dreißig Jahren nach der Entscheidung gegen den Bund im Zivilrechtsweg“, über § 236) offen bleibt, ist nicht entschieden. Die Person in der Frage würde daraus lesen, dass es gar keinen Weg mehr gibt.

Vorschlag: „Für diesen Antrag ist es dann zu spät. Ob daneben noch eine Klage gegen den Bund möglich ist, ist nicht geklärt; lassen Sie das prüfen.“ OGH 1 Ob 55/66 (RS0075122) spricht dagegen und kann genannt werden.

### K2-3 „Für 2023 fehlt eine Regel“ ist nicht belegt
`FinStrG/GerichtKostenVollzug.lean:38`, Satz `beitrag_ohne_regel_2023`, PR-Text, Bericht

Belegt ist: VfGH G 90/2022 hebt § 393a Abs 2 StPO mit Ablauf des 31. 12. 2022 auf („Frühere gesetzliche Bestimmungen treten nicht wieder in Kraft“), und die Materialien sagen, der Verweis gehe „ins Leere“. Das Modul selbst führt aber als Lesart 2 den vollen Beitrag nach § 393a Abs 1 StPO (Freispruch) und gibt `.offen`. Dann „fehlt“ keine Regel, sie ist strittig.

Vorschlag: „Für 2023 ist nicht geklärt, ob es einen Beitrag gibt“; Satzname etwa `beitrag_2023_offen`. Dazu Art 140 Abs 7 B-VG nennen: Er trägt, dass für frühere Freisprüche der Teilbetrag bleibt, und spricht gegen die Gegenlesart „Tag der Entscheidung über den Beitrag“.

### K2-4 RS zu § 51 alt verkürzt und als Recht von heute übertragen
`FinStrG/Artikel2.lean:18`

Modul: „Der Begünstigte muss »tatsächlich« ein Finanzvergehen begangen haben.“
RS0086887 (9 Os 49/62): „… ist in objektiver Hinsicht erforderlich, daß der Begünstigte tatsächlich ein **gerichtlich strafbares** Finanzvergehen begangen hat. … Dolus eventualis genügt.“

Die weggelassenen Wörter drehen den Bezug um: § 248 verlangt heute gerade ein Vergehen, „das von der Finanzstrafbehörde zu ahnden ist“. Vorschlag: RS vollständig wiedergeben und die Übertragung als **Analogie** kennzeichnen.

### K2-5 § 229 Abs 4: je Personengruppe nur ein Weg
`FinStrG/GerichtKostenVollzug.lean`, `gegenVerteilung` (Zeile 227)

„Gegen den Verteilungsbeschluß steht dem Betroffenen die Beschwerde an das Oberlandesgericht offen“; „Personen, die am Verfahren nicht beteiligt waren, steht es frei, ihr besseres Recht im Zivilrechtsweg geltend zu machen.“

Der Text gibt zwei Rechte. Er sagt weder, dass Nichtbeteiligte keine Beschwerde haben, noch dass Beteiligte nicht klagen können. Die Funktion liefert genau einen `Weg` und schließt damit den anderen aus. Vorschlag: je Weg eine Wertung, der ungenannte Fall `.offen`; die Antwort zur Werkstatt nachziehen.

## K3: fehlende Prüfung

1. **Verjährung bei § 220.** `zurueckholen` gibt `.zuBewilligen` ohne Verjährung. Nach § 195 Abs 1 FinStrG gilt die StPO, soweit nichts Besonderes bestimmt ist; §§ 355, 352 Abs 1 StPO lassen die Wiederaufnahme nach Freispruch nur zu, „wenn die Strafbarkeit der Tat noch nicht durch Verjährung erloschen ist“. Ob § 220 das verdrängt, ist Auslegung. Vorschlag: Eingabe `verjaehrt : Wertung` oder ausgewiesene Annahme samt Gegenlesart; „§ 220 erwähnt sie nicht“ (Zeile 56) reicht nicht.
2. **Wiedereinsetzung fehlt** (Frage zum Abwesenheitsurteil, `Fragen/…:66`, und Befund „auch wenn er nichts weiß“). § 364 Abs 1 StPO gilt für Rechtsmittel **und Rechtsbehelfe**, Abs 2 Z 2 nennt den Einspruch gegen ein Abwesenheitsurteil: 14 Tage ab Aufhören des Hindernisses. Wer vom Urteil nichts wusste, braucht genau diesen Weg; die Antwort nennt ihn nicht. (Ich habe keine Entscheidung gesucht, wie weit er bei Flüchtigen trägt; das so sagen.)
3. **`anmeldungNebenbeteiligter` ohne Voraussetzung.** § 444 Abs 1 StPO (über § 236) erlaubt die Verhandlung ohne den Beteiligten nur, „wenn dieser ordnungsgemäß zur Hauptverhandlung geladen wurde“. Weder Parameter noch Annahme. Ebenso in der Werkstatt-Antwort („auch wenn Sie nicht dabei waren“).
4. **Fristen und Grenztests.** Die 14 Tage nach § 229 Abs 4 werden nirgends gerechnet (nur Doc-Text). Die Beschwerde nach § 221 Abs 3 mit § 212 Abs 3 ist weder gerechnet noch unter „Nicht modelliert“ (§§ 212 Abs 2 bis 5 sind ein Verweis; `GerichtUrteil.beschwerdeBis` ist vorhanden). Für Einspruch, Anmeldung und Beschwerde fehlt ein Beispiel mit Fristende an einem freien Tag (nur die Dreijahresfrist hat eines).
5. **§ 241 im selbständigen Verfahren.** RS0067843 (13 Os 18/87, Volltext gelesen): Im selbständigen Verfahren entfällt ein Kostenausspruch, daran ändern auch Sondervorschriften wie § 241 FinStrG nichts. Die Stelle steht unter „Rechtsprechung“, `kostenHoechstens` kennt aber keine Verfahrensart und liefert dort einen Betrag.

## K4: Text

1. `Fragen/…:31`: Die Antwort auf eine Ja/Nein-Frage beginnt mit „Einen Beitrag, ja“ (CONTRIBUTING: Ja, Nein oder Offen).
2. `GerichtKostenVollzug.lean:31`: RS0087366 (8 Ob 544/92) betrifft die Einforderung beim **Haftungsbeteiligten**; das Modul sagt „des Wertersatzes“ allgemein.
3. `GerichtKostenVollzug.lean:30` und Doc zu `wertersatz_hoechstens_erloes`: RS0086367 spricht vom „effektiven Wert der verfallenen Gegenstände“, nicht vom Erlös. Der Satz folgt aus § 229 Abs 3, nicht aus dem RS.
4. `FinStrG/GerichtUrteil.lean` (Zeile 75, nicht geändert): „Nicht modelliert: … die Wiederaufnahme selbst (§§ 220 ff)“ ist überholt.
5. Fehlerseite, `kurz:`: „Schmuggelware“ ist enger als § 245 (jeder Verfall).
6. Fragen: (a) Steuerbescheid: „nicht über 150 000 Euro … nicht mehr das Gericht zuständig“ gilt nur ohne Zusammenrechnung mit anderen Vergehen (§ 53); das als Annahme nennen. (b) Freund: „Erlaubt ist, ihm einen Anwalt oder Steuerberater zu vermitteln“ und die Zeugensätze sind durch nichts im Modell gedeckt; streichen oder belegen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `zaehltAlsNeu`, `bescheid_wirkt_nur_zugunsten` | §§ 220 Abs 2, 223 | Abweichung (K2-1). Nebenbei: `.hoechstgericht` = `.ja`, BFG = `.offen`; nach Erfolg beim VwGH entscheidet aber wieder das BFG, und § 223 nennt nur Abgabenbehörden |
| `Antragsteller.berechtigt` | § 220 Abs 5 | stimmt |
| `vergehenZaehlt` | § 220 Abs 2 Satz 2 | stimmt (gleicher Tag `offen`) |
| `zurueckholen` | § 220 Abs 1, 2 | stimmt am Text; Verjährung fehlt (K3-1) |
| `folge` | §§ 221, 222 | stimmt |
| `entscheider` | §§ 221, 226 | Abweichung (K1-1); Senat/Vorsitzender wie 13 Os 93/10s |
| `neuesUrteil` | § 224 | stimmt; der vierte Fall folgt aus § 214 |
| `verrechnung` | § 227 | stimmt |
| `beitragsregel` | §§ 228a, 265 Abs 6 | stimmt; Wortlaut des Befunds K2-3 |
| `nochZuZahlen` | § 265 Abs 6 | stimmt |
| `einforderung`, `nachVerwertung` | § 229 Abs 1, 3, 4 | stimmt |
| `gegenVerteilung` | § 229 Abs 4 | Abweichung (K2-5) |
| `aushaftend`, `nochZuVerbuessen` | § 230 Abs 1 | stimmt (Rundung als Lesart) |
| `fluechtig` | § 231 | stimmt |
| `verteidigerBestellen` | § 232 | stimmt |
| `beschlagnahmePflicht` | § 233 Abs 1 | stimmt |
| `zugestelltAm` | § 235 | stimmt |
| `inAbwesenheit`, `einspruchBis` | § 427 Abs 1, 3 StPO | stimmt |
| `zuBeteiligen` | § 237 | stimmt |
| `Streitpunkt.genannt`, `berufungNach238` | §§ 238, 239 | Abweichung (K1-2) |
| `anmeldungNebenbeteiligter` | § 294 StPO, 9 Os 169/75 | Voraussetzung fehlt (K3-3) |
| `entschaedigung240` | § 240 Abs 1 | stimmt |
| `kostenHoechstens` | § 241 | Wortlaut stimmt; K3-5 |
| `ergaenzungsurteil`, `innerhalbDreierJahre` | § 242 Abs 1 | stimmt |
| `wertersatzBeiErfolg`, `verurteilteBeizuziehen`, `anfechtung242` | § 242 Abs 2 bis 5 | stimmt |
| `selbstaendigerVerfall`, `besetzung` | § 243, § 445 StPO | stimmt (alte Fassung lit a, b gelesen) |
| `entschaedigung245` | § 245 | stimmt |
| `beurteile248`, `beurteile250` | §§ 248, 250 | stimmt |

## Die Fragen im Einzelnen

1. **§§ 220 bis 222:** Neue Tatsachen, spätere Taten und Antragsberechtigte stimmen. Der Stand des Verfahrens (Abs 4) ist zu Recht keine Eingabe. Verjährung: K3-1. „Neu bemessen oder aufgehoben“: aufgehoben folgt aus § 221 Abs 2, das Neubemessen aus der Wiederaufnahme samt neuem Urteil (§ 224), nicht aus § 222 selbst; als Aussage vertretbar.
2. **§§ 223 bis 226:** Bundesfinanzgericht `offen` ist richtig: § 223 nennt nur Abgabenbehörden; § 62 und die Übergangsregeln 2014 in § 265 regeln Finanzstrafrechtsmittel, nicht § 223. Eine Regel zu Anrechnung oder Rückzahlung enthalten §§ 223 bis 226 nicht. § 226: K1-1.
3. **§§ 227 bis 228a:** § 228a gilt nach § 265 Abs 6 rückwirkend für ab 1. 1. 2024 rechtskräftige Entscheidungen; die StPO hat dieselbe Regel (§ 516 Abs 12, so auch die Materialien). § 516a betrifft die Umsetzung von EU-Richtlinien. 2023: K2-3.
4. **§§ 229, 230:** Verwertung, Rang, Verhältnis und 14 Tage stimmen; K2-5, K3-4.
5. **§§ 231 bis 235:** Stimmt am Text. Dass die Frist ab Zustellung an den Verteidiger läuft, deckt 13 Os 102/23h (Volltext). Rechtliches Gehör: § 427 Abs 3 StPO verlangt ein unabweisbares Hindernis; zu Art 6 EMRK habe ich nur eine VfGH-Suche zu § 235 gemacht (0 Treffer). Offen ist die Wiedereinsetzung (K3-2). § 234 hat keine geltende Fassung; „aufgehoben“ passt (12 Os 16/81 nennt den ersatzlosen Wegfall).
6. **§§ 236 bis 241:** Der Unterschied beim Fristbeginn steht so da: § 219 Abs 1 gibt nur der Finanzstrafbehörde den Beginn mit Zustellung; für den Nebenbeteiligten trägt ihn 9 Os 169/75. §§ 284 Abs 1, 466 Abs 2 StPO knüpfen für den nicht anwesenden Angeklagten in ihren Fällen an die Verständigung an; der Rechtssatz zu 9 Os 169/75 lässt die Frist des abwesenden, unvertretenen Nebenbeteiligten dennoch mit der Verkündung beginnen. K1-2, K3-3.
7. **§§ 242 bis 245:** Sechs Wochen und drei Jahre stimmen; § 84 StPO bei der Dreijahresfrist `offen` ist vertretbar. § 444 Abs 2 StPO lässt sich aus dem Gelesenen nicht entscheiden; die Antwort darf es dann auch nicht (K2-2). StEG: Das vorhandene Modul muss nicht angeschlossen werden. §§ 240, 245 verweisen nur auf §§ 9 und 12 StEG, nicht auf die Verjährung; § 9 ist ein „soll“ mit Kostenfolge. „Nicht modelliert“ trägt.
8. **§ 245 Abs 1:** Der Fehler besteht seit 12. 1. 2013 (alte Fassung mit drei Absätzen gelesen; BGBl. I Nr. 14/2013 laut § 265). Eine Gegenlesart, nach der „Abs. 3“ Personen nennt, gibt es nicht. Seite kurz und verständlich, K4-5.
9. **§§ 248, 250:** Tatbestand, Rahmen, Verweise auf § 299 Abs 2 bis 4 und § 297 Abs 2 StGB sowie Absicht und Wissentlichkeit stimmen. §§ 246, 247, 249 haben keine geltende Fassung. K2-4.
10. **Acht Fragen:** Respektvoll, kein Rat zum Umgehen der Verfolgung. Mängel: K2-2, K3-2, K3-3, K4-1, K4-6.
11. **„Nicht enthalten“/„Nicht modelliert“:** Begründungen tragen bis auf die Lücken in K3-4. Die geprüften Verweise (§§ 109, 115 Abs 1 Z 3, 381 Abs 1 Z 3 bis 5, 444, 445, 446 StPO; §§ 297, 299 StGB; StEG §§ 9, 12) zeigen ins geltende Recht. Funde: nur § 245 Abs 1.
12. **Umkehrschlüsse:** Befunde K1-1, K2-1, K2-5. Sonst je Funktion nichts gefunden.
13. **Fristen:** § 242 (beide Fristen), Einspruch, Anmeldung und Beschwerde laufen über die Bausteine; vor 2008 `none`; Daten vor 2000 führen bei § 242 nur zu `.nein` (rechnerisch unschädlich, nicht durch Bauen geprüft). Lücken: K3-4.
14. **Verträglichkeit mit Paket 11:** `wiederaufnahmeNoetig`, `beschwerdeBis`, `einzufordern`, `anmeldungBis` werden passend verwendet; § 210 Abs 7 und § 214 Abs 4 passen. Überholter Satz: K4-4.

**A. Übergangsrecht:** § 265 Abs 6 (§ 228a), Inkrafttreten 2008 und BGBl. I Nr. 14/2013 gelesen. Vor 2008 gibt das Modell nichts aus, außer beim Beitrag (seit 1986).

**C. Entscheidungen:** Gericht und Geschäftszahl stimmen mit den Dokumenten überein; die Wortzitate, die ich verglichen habe, stimmen. Abweichungen in der Einordnung: K1-2, K2-4, K4-2, K4-3, K3-5. VwGH Ro 2024/13/0027 und die vier Materialienstellen (874, 1960, 2007 BlgNR XXIV. GP, AB 16 BlgNR XXVIII. GP) stimmen. Stichproben zu „nichts gefunden“ (§ 245, § 444 Abs 2 mit § 242, § 235 beim VfGH) ergaben nichts; die Justizsuche nach Norm ist bei neueren Texten lückenhaft.

**D.** Antworten ohne Werkzeuge, Dateinamen, Pfade oder Namen. Kein veröffentlichtes Ergebnis ändert sich, CORRECTIONS.md ist nicht betroffen.

**E. Werkzeuge:** `stellen.py --streng`: keine Module mit Stellen-Tags. `hinweise.py`: 0/0 (30 Rechtssatz-Zitate dort nicht prüfbar). `zitate.py --offline`: OK. `zitate_gate.py`: ein Fehlzitat in `RATG/Tarif.lean`, vom Zweig nicht geändert. `check_sources.sh --ohne-tests`, `kernlogik.py`: OK. Doppelte Satznamen: keine Meldung.

## Nicht geprüft

* Build, `--wfail`, Mutation, Gate, Linkprüfung; die Lean-Beweise sind nur gelesen.
* Entscheidungen des Bundesfinanzgerichts.
* Volltexte, die das RIS nicht führt: 10 Os 18/81, 9 Os 47/76, 11 Os 101/72, 12 Os 157/72, 9 Os 25/70, 13 Os 128/75, 10 Os 49/83, 13 Os 80/72, 12 Os 26/67, 12 Os 141/71, 11 Os 155/64, 11 Os 9/62, 9 Os 119/68, 11 Os 170/72, 9 Os 143/76, 9 Os 140/75, 9 Os 169/75, 9 Os 120/70, 12 Os 156/74, 1 Ob 55/66, 10 Os 6/78, 9 Os 49/62, 11 Os 89/74 (dort nur Rechtssatz). Bei den vorhandenen Volltexten habe ich die einschlägigen Stellen gelesen, nicht jeden Text ganz; OLG Linz 8 Bs 184/12h nur als Rechtssatz.
* Die Antwort zu den Raten (§ 409a StPO) und die Höchstbeträge nach § 393a StPO nur gegen die vorhandenen StPO-Module, nicht neu gegen das RIS.
* `stand/`-Einträge und `site/module.md` nur überflogen.

## Erledigung

Alle Befunde sind am Normtext oder am Rechtssatz im RIS nachgeprüft. Alle tragen und sind eingearbeitet; Abweichungen vom Vorschlag stehen dabei.

| Befund | Erledigung |
|---|---|
| K1-1 | `entscheider` unterscheidet erste Instanz, Rechtsmittelverfahren und Rechtskraft. In erster Instanz gibt die Funktion nichts aus und verweist auf §§ 212 und 214 (Satz `finstrg_226_nicht_in_erster_instanz`). |
| K1-2 | `Rolle` trennt Verfallsbeteiligte (§ 76 lit a) und Haftungsbeteiligte (lit b). Höhe des Wertersatzes und Vorbehalt eines Anteils sind nur für Haftungsbeteiligte entschieden, sonst `offen`. |
| K2-1 | Außerhalb der Gleichstellung des § 223 `offen`, mit beiden Lesarten. Nur zugunsten des Verurteilten bleibt eine nicht rechtskräftige Entscheidung `nein`; das trägt OGH 10 Os 18/81. Der Satz heißt jetzt `bescheid_zum_nachteil_offen`. |
| K2-2 | Antwort und Modul sagen dasselbe: für diesen Antrag zu spät, die Klage gegen den Bund ist nicht geklärt. OGH 1 Ob 55/66 steht nur mit dem Rechtssatz und dem Vermerk, dass er zu § 444 Abs 2 StPO nichts sagt. Die Antwort nennt die Entscheidung nicht. |
| K2-3 | „nicht geklärt“ im Modul, im Bericht und in der PR-Beschreibung; Satz `beitrag_2023_offen`. Art 140 Abs 7 B-VG steht bei der Gegenlesart. |
| K2-4 | Rechtssatz vollständig, Übertragung auf § 248 als Analogie bezeichnet. |
| K2-5 | `gegenVerteilung` gibt je Weg eine Wertung; nicht genannte Fälle `offen`. Antwort zur Werkstatt angepasst. |
| K3-1 | Neue Eingabe `verjaehrt`. Ist die Tat verjährt oder das offen, wird nicht bewilligt, sondern `offen` ausgegeben; beide Lesarten zu §§ 352 und 355 StPO stehen unter „Auslegung“. |
| K3-2 | Wiedereinsetzung nach § 364 StPO in Antwort und Befund, mit Frist und Beispiel. Wie weit sie bei Flüchtigen reicht, bleibt offen; dazu ist keine Entscheidung gefunden. Abs 2 Z 2 betrifft nur das Bezirksgericht; hier gilt Z 3. Dass § 364 auch für den Einspruch gilt, trägt OGH 9 Os 158/78 und 13 Os 80/82. |
| K3-3 | Neue Eingabe `geladen`. War er nicht ordnungsgemäß geladen, nennt das Modell keinen Tag. Antwort ergänzt. |
| K3-4 | Beschwerdefristen nach § 221 Abs 3 und § 229 Abs 4 gerechnet; Beispiele mit Fristende an einem freien Tag für Einspruch, Anmeldung, Beschwerde und Wiedereinsetzung. |
| K3-5 | `kostenHoechstens` hat das selbständige Verfahren als Eingabe und gibt dort 0 aus. |
| K4-1 bis K4-5 | Wie vorgeschlagen geändert. |
| K4-6 | (a) Zusammenrechnung nach § 53 steht in der Antwort. (b) Beide Sätze gestrichen. |

Nicht geändert: `.hoechstgericht` bleibt `ja`. OGH 11 Os 84/81 nennt den Erfolg vor VfGH oder VwGH ausdrücklich als Grundlage für die Wiederaufnahme nach §§ 222 und 223.

## Gate

Volles Gate am 24. Dezember 2026 auf `fdac78c57`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
