# Review PR #1308: FinStrG Paket 4 (§§ 53 bis 74b)

Umfang: `git diff origin/main...HEAD`. Die Befunde stammen aus dem Lesen von Code und Text. Lean wurde nicht gebaut.

Zahl der Befunde: **K1: 5, K2: 9, K3: 8, K4: 7.** Nicht mergen, bevor K1 behoben ist.

---

## K1: falsches Rechtsergebnis

### K1-1 Umsatzsteuerbetrug „stets Gericht“ auch vor dem 23. 7. 2019
`FinStrG/Zustaendigkeit.lean:246–265` (`gruppeHatGerichtsfall`, `organMit`), `:451` (`organNachRecht`)

Norm: „Zur Ahndung des grenzüberschreitenden Umsatzsteuerbetrugs (§ 40) ist stets das Gericht zuständig.“ (§ 53 Abs 1a). Diesen Absatz gibt es erst seit 23. 7. 2019 (`NOR40216019`); das Modul sagt das selbst (`:11`).

`organMit` bekommt nur die Grenzen, nicht den Tag. `organNachRecht ⟨2015,1,1⟩` mit `ustBetrug := true` gibt deshalb `some .gericht`.

Vorschlag: `organNachRecht` setzt `ustBetrug` vor dem 23. 7. 2019 außer Kraft oder gibt `none`. Dazu ein Grenztagsatz 22./23. 7. 2019.

### K1-2 Zug nach Abs 3 durch Umsatzsteuerbetrug 2019/2020
Gleiche Stelle.

Norm in der Fassung `NOR40216019` (mit `--datum` 2020 gelesen): § 53 Abs 3 beginnt „Ist das Gericht nach den Abs. 1 oder 2 zur Ahndung von Finanzvergehen zuständig …“. Abs 1a ist dort nicht genannt. Erst die spätere Fassung sagt „Abs. 1, 1a oder 2“.

Modell: `gruppeHatGerichtsfall` zählt `v.ustBetrug` immer. Ein kleines Vergehen, das mit einem Umsatzsteuerbetrug zusammentrifft, kommt bei einer Entscheidung 2020 über Abs 3 vor Gericht.

Vorschlag: den Zug nach Abs 3 aus Abs 1a an die Fassung binden, oder die abweichende Lesart (Redaktionsversehen) kennzeichnen und mit Gegensatz belegen.

### K1-3 Spruchsenat trotz gerichtlicher Zuständigkeit
`FinStrG/Behoerden.lean:133` (`spruchsenatFuer`)

Norm: „Die Durchführung der mündlichen Verhandlung und die Fällung des Erkenntnisses obliegt, **soweit nicht gerichtliche Zuständigkeit gemäß § 53 gegeben ist**, einem Spruchsenat“ (§ 58 Abs 2). § 59 knüpft an „die Voraussetzungen des § 58 Abs. 2“ an.

`spruchsenatFuer ⟨.gericht, false⟩ [⟨.spruchsenatWertbetrag, false⟩]` ergibt `true`. Der Test deckt nur die umgekehrte Richtung ab (`gericht` in `alle`).

Vorschlag: `p.organAllein ≠ .gericht && …`, dazu ein Satz für diesen Fall.

### K1-4 Beschwerdefrist des Rechtsschutzbeauftragten ohne Verschiebung
`FinStrG/Rechtsschutzbeauftragter.lean:103–106` (`beschwerdeBis`)

Norm: „Die Rechtsmittelfrist beträgt einen Monat.“ (§ 150 Abs 2). Für Fristen gelten sinngemäß die Bestimmungen des 3. Abschnitts der BAO (§ 56 Abs 2), also auch § 108 Abs 3 (Ende an Samstag, Sonntag, Feiertag, Karfreitag).

Modell: `plusMonate m 1`, „rechnerisch ohne Verschiebung“. Bei einer Mitteilung am 4. 3. 2026 ergibt das Samstag, 4. 4. 2026. Richtig ist Dienstag, 7. 4. 2026 (Ostermontag am 6. 4.). Das Modell nennt ein zu frühes Fristende. Der Hinweis unter „Nicht modelliert“ heilt das nicht, und AGENTS.md verbietet handgerechnete Fristen.

Vorschlag: `BAO.Fristen.fristEnde k (.monate 1)` wie bei `einwendungenBis` und `dreiTageBis`, dazu ein Beispiel über Ostern. Für den Fall „auskunft“ kommt das Fristende ohnehin als Eingabe.

### K1-5 Video-Vernehmung im Ausland „ja“, obwohl „verfahrensökonomisch“ verneint
`FinStrG/Verfahrensgrundsaetze.lean:170–176` (`videovernehmung`)

Norm: „Eine Vernehmung kann aus verfahrensökonomischen Gründen unter Verwendung einer technischen Einrichtung … erfolgen.“ (§ 56b Abs 1). „Hält sich die einzuvernehmende Person im Ausland auf, ist eine Vernehmung … **nur zulässig, wenn** die zuständige ausländische Behörde Amts- oder Rechtshilfe leistet.“ (Abs 2)

Abs 2 ist eine notwendige, keine hinreichende Bedingung. `videovernehmung t .nein (.ausland true)` gibt trotzdem `.ja`.

Vorschlag: `Wertung.und oekonomisch (Wertung.ofBool hilfe)`. Beim Fall `ausserhalb` (Abs 1a) ist das Weglassen vertretbar; dann als Lesart kennzeichnen.

---

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 Spruchsenatsgrenze nach dem Entscheidungstag ist als Lesart fest verdrahtet
`Zustaendigkeit.lean:99 ff., :137, :451, :484`

- Das Modul nennt die Frage selbst offen (`:137`). `organNachRecht` gibt trotzdem ein bestimmtes Ergebnis, und es gibt keine Gegenlesart und keinen Satz, der den Unterschied zeigt.
- Der Unterschied ist echt: Die Zollgrenze für den Spruchsenat wurde 2019 von 15 000 auf 10 000 Euro **gesenkt**. Der Senat ist Voraussetzung für eine Freiheitsstrafe durch die Behörde (§ 15 Abs 3); für alte Taten ist daher auch § 4 zu bedenken. § 265 Abs 2c enthält für Taten vor 2021 eine eigene Senatsregel.
- OGH 13 Os 47/25y (Volltext, Rz 5 bis 12) und `entscheidungstag_ist_am_guenstigsten` tragen nur die **Gerichts**grenzen.
- Auch „die spätere ist also nie ungünstiger“ und „Deshalb gibt immer der Tag der Entscheidung erster Instanz den Ausschlag“ (`:99`, `:484`) gehen zu weit: Abs 1a, Abs 3 und der Wechsel von „örtliche und sachliche“ zu „sachliche Zuständigkeit“ können nachteilig sein.

Vorschlag: für alte Taten beim Spruchsenat die zweite Lesart als eigene Funktion samt Unterschiedssatz. Die Sätze auf die Wertgrenzen für das Gericht beschränken.

### K2-2 Zusammentreffen nur mit nicht rechtskräftig entschiedenen Vergehen schon ab 2002
`Zustaendigkeit.lean:227` (`zaehlt`)

Die Fassung `NOR40018922` (2005 und 2007 gelesen) enthält den Satz „Zusammentreffen können nur Finanzvergehen, über die noch nicht rechtskräftig entschieden wurde.“ nicht. Er steht erst in `NOR40088714`. `organNachRecht` wendet ihn für alle Tage ab 2002 an.

Vorschlag: an die Fassung binden oder als Lesart mit Beleg kennzeichnen.

### K2-3 `neuerlicheVerfolgung` sagt bei Schweigen „ja“
`Verfahrensgrundsaetze.lean:292`

Norm: „Nach rechtswirksamer Beendigung eines Finanzstrafverfahrens ist die neuerliche Verfolgung **desselben Verdächtigen** wegen derselben Tat unzulässig.“ (§ 57 Abs 8)

Aus `beendet = false` oder `dieselbeTat = false` folgt `.ja`. Das ist ein Umkehrschluss: Verjährung oder andere Hindernisse bleiben unbeachtet. Die Eingabe ‚derselbe Verdächtige‘ fehlt, sie steht nur im Doc-Text.

Vorschlag: Ergebnis „§ 57 Abs 8 steht entgegen“ (`Bool` mit diesem Namen) oder sonst `.offen`; `derselbeVerdaechtige` als Eingabe.

### K2-4 `zuLoeschen` „nein“ vor Ablauf der zehn Jahre
`Datenschutz.lean:172`

Norm: „… ist zehn Jahre nach Absehen von der Einleitung, rechtskräftiger Einstellung des Strafverfahrens oder nach Eintritt der Tilgung zu prüfen, ob die Aufbewahrung … weiterhin erforderlich ist.“ (§ 57d Abs 1, „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist“)

§ 57d Abs 1 sagt für die Zeit davor nicht, dass nicht zu löschen ist. Andere Löschungsgründe bleiben möglich.

Vorschlag: `.offen`, oder die Funktion ausdrücklich „Löschung nach § 57d Abs 1“ nennen.

### K2-5 Verband: Günstigkeitsvergleich offen gelassen, Modell entscheidet nach dem Entscheidungstag
`Zustaendigkeit.lean:530–532` (`verbandBeimGericht`)

OGH 13 Os 40/26w Rz 19 erwähnt für den Fall, dass Abs 4a anwendbar wäre, den Günstigkeitsvergleich nach § 4 Abs 2 und lässt die Anwendung auf alte Taten offen. Das Modell gibt für jede Entscheidung ab 2026 `some true`, ohne das als Lesart zu kennzeichnen.

Vorschlag: als Lesart kennzeichnen oder für Taten vor 2026 `none`.

### K2-6 VwGH 2002/13/0222: Bedingung weggelassen
`Verfahrensgrundsaetze.lean:27 ff.`

Das Zitat stimmt. Die Folge „endgültig einstellen“ steht im Rechtssatz 8 aber unter der Bedingung „wenn das ihr zur Ahndung zugewiesene Delikt zu der vom Freispruch erfassten Tat in einem solchen Verhältnis steht, dass einer der beiden Deliktstypen den Unrechts- und Schuldgehalt … vollständig erschöpft“. Das Modul sagt, jeder andere Freispruch beende auch das Verfahren der Behörde.

Vorschlag: die Bedingung wörtlich aufnehmen und beim Ergebnis zu § 54 Abs 6 auf diese Einschränkung hinweisen.

### K2-7 `dieselbeBehoerde` ist nicht angeschlossen, CORRECTIONS.md behauptet Wirkung
`Zustaendigkeit.lean:501`, `CORRECTIONS.md:17`

`organ` und `organNachRecht` nehmen weiter ein `Bool dieselbe`; die neue Wertung wird nirgends verwendet, `.offen` kann gar nicht durchgereicht werden. Die Zeile sagt „Bei Taten vor 2021 zählt für ‚dieselbe Finanzstrafbehörde‘ auch das alte Recht (`dieselbeBehoerde`)“. Ein Ergebnis von `organ` ändert sich dadurch nicht.

Vorschlag: anschließen oder den Satz als neue Hilfsfunktion beschreiben.

### K2-8 Konstanten und eine Identitätsfunktion als Modell
- `Zustaendigkeit.lean:540` `beweissicherungAnfechtbarWegenUnzustaendigkeit : Bool := false`. § 53 Abs 8 verlangt „wenn sich später die gerichtliche Zuständigkeit herausstellt“; die Bedingung ist keine Eingabe.
- `Behoerden.lean:179` `untersuchungshandlungAnfechtbarWegenUnzustaendigkeit`.
- `Befangenheit.lean:238` `abgesondertesRechtsmittel`.
- `Rechtsschutzbeauftragter.lean:113` `geheimhaltungEntgegenzuhalten`. Norm: „**insofern** kann ihm gegenüber eine gesetzliche Pflicht zur Geheimhaltung nicht geltend gemacht werden“ (§ 74b Abs 3). Die Konstante sagt „nie“ und ist damit auch inhaltlich zu weit.
- `Behoerden.lean:110` `antragRechtzeitig` gibt das hineingesteckte `Bool` zurück. `finstrg_antrag_beispiele` belegt nichts. Vor allem prüft es nicht, dass nach einer Strafverfügung nur der Einspruch zählt und sonst der Verhandlungsbeginn.

Vorschlag: Eingaben Verfahrensart und Zeitpunkt; Konstanten streichen oder mit Bedingung als Parameter.

### K2-9 Ungekennzeichnete Lesart in § 59; mehrdeutiges `none`
- `Behoerden.lean:133`: Ob „dieser Personen“ auch jene umfasst, die keinen Einspruch erhoben haben, ist offen. Das Modell zählt ihren Betrag mit, ohne das zu kennzeichnen. Norm: „… mit Ausnahme jener, die keinen Einspruch gegen die Strafverfügung erhoben haben, ein Spruchsenat berufen, wenn die Voraussetzungen … auch nur hinsichtlich einer dieser Personen zutreffen.“
- `Rechtsschutzbeauftragter.lean:86` `stellvertreter`: `none` heißt vor 2016 „nicht modelliert“ und kann nach dem Text der Funktion auch „keine Zahl vorgesehen“ heißen. Seit 2026: „mit der erforderlichen Anzahl an Stellvertretern“. Vorschlag: eigener Konstruktor.

---

## K3: fehlende Prüfung

1. `Verfahrensgrundsaetze.lean:230` `dolmetscherantragRechtzeitig`: Norm „spätestens eine Woche vor Beginn der Amtshandlung“. Selbst gerechnet (`toTag + 7`), rückwärts laufend; der Umgang mit freien Tagen ist weder begründet noch als offen gekennzeichnet, und es gibt kein Feiertagsbeispiel.
2. `Zustaendigkeit.lean:520–532`: § 53 Abs 4a Satz 2 „Abs. 4 zweiter Satz gilt sinngemäß.“ fehlt. `nurBehoerdlicheFolgen` hat keinen Verbandsfall.
3. `Verfahrensgrundsaetze.lean` `uebersetzungshilfe`: Für Aktenstücke steht ein glattes „ja“. § 57 Abs 4a lit b Satz 3 erlaubt Auszug, mündliche Übersetzung oder Zusammenfassung statt der schriftlichen. Das fehlt und gehört mindestens in den Doc-Text.
4. `Verfahrensgrundsaetze.lean:104` `wertbetragNachRueckkehrCent`: nur eine `Art`. Bei gemischten Gruppen (Zoll und Inlandsabgaben) ist die engere Zollgrenze nicht abbildbar. Als Grenze nennen.
5. Unmögliche Eingaben angenommen: `fristsetzungsantrag` (`:263`, Antragstag vor `verpflichtetSeit`), `rechtzeitigImSenat` (Ablehnung vor Kenntnis).
6. Fehlende Fassungsschranke: `verarbeitungZulaessig` (`Datenschutz.lean:82`), `berichtigung`, `bestellbar` haben keinen Stichtag, obwohl die Regeln erst seit 2018 bzw. 2016 gelten.
7. `organNachRecht`: Zurückverweisung und Rechtsmittelverfahren sind nicht angesprochen. § 4 Abs 2 spricht von der „Entscheidung erster Instanz“; ob das bei einem zweiten Rechtsgang die erste oder die neue ist, sagt das Modul nicht. § 265 Abs 1p vorletzter Satz (vom VfGH G 94/2017 aufgehoben) wird für Entscheidungen 2011 bis 2017 nicht erwähnt.
8. `PLAN.md` und `site/befunde.md` sind im Diff nicht geändert, obwohl ein Paket beide nachzieht (AGENTS.md).

---

## K4: Text

1. `Fragen/FinanzstrafrechtVerfahren.lean:31` (E-Mail): „Schicken Sie einen Brief oder geben Sie den Einspruch persönlich ab.“ VwGH Ra 2023/16/0016 und das Modul selbst nennen FinanzOnline und Telefax als zugelassene Wege. Diese gehören in die Antwort.
2. `Fragen/Finanzstrafrecht.lean`: „Bei Taten vor 2021 muss auch schon damals dasselbe Finanzamt zuständig gewesen sein.“ Es fehlt das Zollamt. Besser: „dieselbe Finanzstrafbehörde“, erklärt als „Finanzamt oder Zollamt“.
3. `Befangenheit.lean:26` (90/13/0211): Bei der verweigerten Vertagung fehlt die Einschränkung „rechtlich vertretbar“.
4. Zitat zu VwGH 95/16/0287: Im Rechtssatz steht „§ 58 Abs 2 lit b“, im Modul fehlt „lit b“.
5. `Spruchsenate.lean:66`: „dafür können sich Richter und Laien mit zwei zu zwei gegenüberstehen“ ist ohne die Regel zur Stimmengleichheit missverständlich. Regel nennen oder den Halbsatz streichen. Der Satz `mitglieder_und_mehrheit` zählt nur Einträge und ist kein Rechtssatz; so ausweisen.
6. `CORRECTIONS.md:17`: siehe K2-7.
7. `Zustaendigkeit.lean:99`, `:484`: Überschriften „nie ungünstiger“ und „immer“ einschränken (siehe K2-1).

---

## Wortvergleich (eigene Tabelle)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `grenzenAm` | §§ 53, 58 Abs 2 je Fassung | Beträge und Stichtage stimmen |
| `gerichtsGrenzeCent`, `einzelnGericht`, `summeUeberGrenze` | § 53 Abs 1, 2 | stimmt („übersteigt“) |
| `zaehlt` | § 53 Abs 1 Satz 2 | Abweichung vor etwa 2008 (K2-2) |
| `gruppeHatGerichtsfall`, `organMit` | § 53 Abs 1a, 3, 5 | heute stimmig; alte Fassungen falsch (K1-1, K1-2) |
| `organ`, `organNachRecht` | §§ 4, 53, 58, 265 | K1-1, K1-2, K2-1 |
| `dieselbeBehoerde` | § 265 Abs 2d, 2e | Wortlaut getragen; nicht angeschlossen (K2-7) |
| `organBeteiligter`, `nurBehoerdlicheFolgen` | § 53 Abs 4 | stimmt |
| `verbandBeimGericht` | § 53 Abs 4a | Satz 2 fehlt, Übergang offen |
| `folgeFuerBehoerde` | § 54 Abs 1, 5, 6 | stimmt am Wortlaut; siehe K2-6 |
| `wertbetragNachRueckkehrCent` | § 54 Abs 5 | stimmt für eine Art |
| Eingebracht, Aufnahme, wörtliche Wiedergabe | §§ 56, 56a | keine Abweichung gefunden |
| `videovernehmung` | § 56b Abs 1 bis 2 | Abweichung (K1-5) |
| `einwendungenBis` | § 56b Abs 3 | stimmt |
| `informationspflicht`, `verbandAbsehenErlaubt` | §§ 57 Abs 3, 56 Abs 5 Z 4 | keine Abweichung gefunden |
| `uebersetzungshilfe`, `dolmetscherantragRechtzeitig` | § 57 Abs 4, 4a | K3-1, K3-3 |
| `fristsetzer`, `fristsetzungsantrag` | § 57 Abs 6 | stimmt; K3-5 |
| `neuerlicheVerfolgung` | § 57 Abs 8 | Abweichung (K2-3) |
| `weiterverarbeitung`, `beschwerdestelle`, `berichtigung`, `protokollBis` | §§ 57a bis 57e | stimmt; Stichtag K3-6 |
| `zuLoeschen` | § 57d Abs 1 | K2-4 |
| `behoerde`, sachlich dieselbe | § 58 Abs 1 | stimmt |
| `antragRechtzeitig` | § 58 Abs 2 lit b | ohne Gehalt (K2-8) |
| `spruchsenatFuer` | § 59 | Abweichung (K1-3, K2-9) |
| `verbinden`, Senat führt zu Ende, `ersterFuehrtWeiter`, `entscheider` | §§ 61, 62, 64 | keine Abweichung gefunden |
| Besetzungen, `imAmt`, Senatsvorsitz, Verteilung, Änderung im Jahr | §§ 65 bis 68, 71a | stimmt; K4-5 |
| `litA`, `litB`, `litCD`, `befangen` | § 72 | stimmt; Grenztag der fünf Jahre als Lesart gekennzeichnet |
| `handeltTrotzdem`, `dreiTageBis`, `rechtzeitigImSenat`, `entscheider`, `senatGibtStatt` | §§ 73, 74 | stimmt; K3-5. § 74 Abs 1 Satz 5 und Abs 4 Satz 2 nicht abgebildet |
| `bestellbar`, `imAmt` | § 74a | stimmt; `offen` nach fünf Jahren begründet |
| `stellvertreter` | § 74a Abs 1 | K2-9 |
| `beschwerdeBis` | §§ 74b, 150 | Abweichung (K1-4) |
| `geheimhaltungEntgegenzuhalten`, Berichtsfrist | § 74b Abs 3, 4 | K2-8; Berichtsfrist stimmt |

---

## Antworten auf die Fragen

1. **§ 53:** Die heutigen Schwellen, Zusammenrechnung, Beteiligte, Abs 5 und die Deckelung stimmen. Fehler bei alten Fassungen: K1-1, K1-2, K2-2. Aufrufer: `organ` (heutige Grenzen) in Faelle/AngekuendigtePruefung (Fall 2026), Fragen und `Behoerden`; die alte Entscheidung läuft über `organNachRecht`. Kein Aufrufer gibt für einen alten Entscheidungstag die heutige Grenze aus. Der Doc-Text von `organ` warnt.
2. **21./22. 7. 2023:** Zu BGBl I 110/2023 enthält § 265 keine Übergangsregel; der Tag stammt aus dem RIS. 13 Os 47/25y trägt „Entscheidung erster Instanz“ („Da die angefochtene Entscheidung am 24. September 2024 gefällt wurde“). RS0086486 betrifft § 31 Abs 5 (Verjährung), nicht diesen Tag. Am Stichtag anhängige Verfahren folgen aus § 4 Abs 2; Zurückverweisung ist nicht behandelt (K3-7).
3. **§ 58 bei alten Taten:** nicht ausdrücklich geregelt; Lesart ohne Gegenlesart (K2-1). Der Verlust des Verlangens im Einspruch steht so im Gesetz, ist aber nicht wirklich modelliert (K2-8).
4. **§ 265 Abs 2d, 2e:** Der Wortlaut trägt die Verknüpfung von altem und neuem Zuständigkeitsstand. Dass Schmuggel und Inlandssteuer heute nicht zusammengerechnet werden, folgt aus § 58 Abs 1 lit a und b mit § 53 Abs 1 („in die sachliche Zuständigkeit derselben Finanzstrafbehörde“). § 53 Abs 1 hat keine lit b; „örtlich und sachlich“ galt nur bis 2020. Issue #42 betrifft die Summenregel bei gemischten Gruppen; das Modell folgt 13 Os 2/18w. Das Beispiel im Issue (Zoll und Umsatzsteuer „bei derselben Behörde“) ist seit 2021 so nicht mehr möglich; das gehört in eine Antwort zum Issue.
5. **§§ 54, 56 bis 57:** K1-5, K2-3, K2-6, K3-1, K3-3, K3-4.
6. **§§ 58 bis 68, 71a:** K1-3, K2-9, K4-5. Sonst keine Abweichung gefunden.
7. **§§ 57a bis 57e:** Fristen zehn, sechzig und drei Jahre stimmen; K2-4, K3-6. Dass § 57a Abs 3 auf `offen` bleibt, ist begründet.
8. **§§ 72 bis 74b:** Befangenheit stimmt. Rechtsschutzbeauftragter: K1-4, K2-8. Das Erfordernis strafrechtlicher Erfahrung in StPO § 47a Abs 2, das § 74a Abs 2 nicht enthält, ist richtig wiedergegeben. § 74a Abs 3 Satz 2 (Befangenheit) ist als nicht modelliert genannt.
9. **Neue Fragen und Antworten:** verständlich, keine Ratschläge zum Umgehen der Verfolgung, keine Pfade oder Werkzeuge. Zu ergänzen: K4-1, K4-2. „Donnerstag, 5. März 2026“ stimmt.
10. **Auslegungen und Befunde aus dem PR-Text:** Entscheidungstag bei den Gerichtsgrenzen getragen, beim Spruchsenat nicht (K2-1). Schmuggel/Inland getragen. Fünfjahresgrenze bei Befangenheit und `offen` beim Rechtsschutzbeauftragten gekennzeichnet. „Antrag im Einspruch“ steht im Gesetz, der Satz dazu belegt es nicht (K2-8).
11. **`@nicht-modelliert`:** In den FinStrG-Modulen und im Diff gibt es keine solchen Marken; die §§ 53 bis 74b sind von den Stellen-Marken nicht erfasst. Nichts zu prüfen.
12. **CORRECTIONS.md:** Beträge und Stichtage der Zeile stimmen; der letzte Satz ist zu weit (K2-7). Ein weiteres geändertes Ergebnis gegenüber `origin/main` habe ich nicht gefunden. Nach Behebung von K1-1 und K1-2 ist zu prüfen, ob die Zeile anzupassen ist.

## Zu A bis E

- **A. Übergangsrecht:** § 265 Abs 2c bis 2g, 9 und 10 gelesen. Vor 2002 kein Ergebnis. Lücken: K1-1, K1-2, K2-2, K2-5, K3-6, K3-7.
- **B. Typen und Umkehrschlüsse:** K2-3, K2-4, K2-8, K3-5. Das Doppelsätze-Skript meldet nichts.
- **C. Judikatur:** Geprüft wurden OGH 13 Os 47/25y, 13 Os 40/26w, RS0086486, RS0134213, RS0135543, RS0135544, RS0111319, RS0086892, RS0131253, RS0086786, RS0120367, RS0129114, RS0132042 sowie die zitierten VwGH-Rechtssätze. „nicht eigene Finanzstrafbehörde“ zu Ra 2017/16/0101 steht nicht in einem Rechtssatz, aber im Entscheidungstext (Rz 32). Beanstandet: K2-6, K4-3, K4-4. Die „nicht gefunden“-Vermerke habe ich mit eigenen Volltextsuchen (VwGH, Justiz) stichprobenweise nachgesucht; nichts Gegenteiliges.
- **D. Texte:** K4-1, K4-2, K4-6. Aufrufer nachgezogen.
- **E. Werkzeuge:** `stellen.py --streng` 0 Fehler, 0 Warnungen; `hinweise.py` 0 Fehler (212 Hinweise); `zitate.py --offline` OK; `zitate_gate.py`, `check_sources.sh --ohne-tests` OK; `kernlogik.py` 0 harte Verstöße (2 ältere Warnungen); Doppelsätze-Skript ohne Meldung.

## Nicht geprüft

- Kein `lake build`, keine Mutation, kein Gate. Beispiele und Sätze sind nicht maschinell nachgerechnet.
- `zitate.py --offline`: 16 Dokumente ohne zwischengespeicherten Text wurden übersprungen.
- BFG-Rechtsprechung (Findok), Materialien. VfGH nicht eigens durchsucht.
- RS0086282 nicht neu gelesen.

---

## Erledigung

Jeder Befund ist am Text im RIS geprüft. Allen wird gefolgt; bei K2-4, K3-1 und K3-8 anders als vorgeschlagen.

* **K1-1, K1-2:** `Grenzen` enthält jetzt, ob Abs 1a gilt (seit 23. 7. 2019) und ob Abs 3 ihn nennt (seit 1. 1. 2021, `NOR40224325`). Grenztage 22./23. 7. 2019 und 31. 12. 2020/1. 1. 2021 in `ustbetrug_grenztage`; die Gegenlesart (Versehen in Abs 3) steht im Kopf.
* **K1-3:** `spruchsenatFuer` nimmt aus, wer selbst vor das Gericht gehört; Fall in `spruchsenat_fuer_alle`.
* **K1-4:** `beschwerdeBis` rechnet mit `BAO.Fristen.fristEnde`; Beispiel über Ostern 2026 (4. 3. → 7. 4.). Dabei fiel auch das alte Beispiel 31. 1. → 28. 2. 2026 (ein Samstag): richtig ist der 2. 3.
* **K1-5:** Im Ausland gelten beide Bedingungen. Für Abs 1a ist das Weglassen als Lesart gekennzeichnet.
* **K2-1:** Gegenlesart `organMitSenatsgrenzeNachTatzeit`, Unterschied in `senatsgrenze_lesarten`. Kopf und Satz zum Entscheidungstag sind auf die Gerichtsgrenzen beschränkt.
* **K2-2:** Vor 2008 keine Aussage, wenn ein Vergehen der Gruppe rechtskräftig entschieden ist (`rechtskraeftig_grenztag_2008`).
* **K2-3:** Jetzt `verfolgungsverbotNach57Abs8` mit der Eingabe ‚derselbe Verdächtige‘; `nein` heißt nur, dass Abs 8 nicht entgegensteht.
* **K2-4:** Umbenannt in `loeschpflichtNach57d`, der Text nennt andere Löschungsgründe als ungeprüft. `offen` wäre hier weniger genau: § 57d Abs 1 selbst verlangt vor der Prüfung keine Löschung.
* **K2-5:** Für Taten vor 2026 `offen`.
* **K2-6:** Bedingung wörtlich aufgenommen; `freispruch` hat sie als Eingabe, sonst `offen`.
* **K2-7:** `organNachRecht` nimmt die Wertung aus `dieselbeBehoerde`; ein offenes Ergebnis gibt `none`, wenn es darauf ankommt (`alte_taten_verschiedene_finanzaemter`). `CORRECTIONS.md` angepasst.
* **K2-8:** Konstanten gestrichen (§§ 64 Abs 1, 74 Abs 4, nur noch im Text) oder mit ihrer Bedingung als Eingabe (§§ 53 Abs 8, 74b Abs 3). `antragRechtzeitig` unterscheidet Verfahrensart und Zeitpunkt.
* **K2-9:** Engere Lesart zu § 59 `spruchsenatFuerNurMitEinspruch`, Unterschied in `spruchsenat_lesarten_59`; eigener Typ für die Zahl der Stellvertreter.
* **K3-1:** Bleibt rückwärts gerechnet, jetzt begründet, als nicht entschieden bezeichnet und mit Feiertagsbeispiel (Ostermontag). § 108 Abs 3 BAO verschiebt nur nach hinten.
* **K3-2:** `nurBehoerdlicheFolgenVerband`. **K3-3, K3-4:** im Text der Funktionen. **K3-5:** Antrag vor der Säumnis `nein`, Ablehnung vor Kenntnis `offen`. **K3-6:** Stichtage 2018 und 2016 eingebaut.
* **K3-7:** Zweiter Rechtsgang und § 265 Abs 1p (VfGH G 94/2017) stehen unter „Nicht modelliert“.
* **K3-8:** `site/befunde.md` hat einen Eintrag; `PLAN.md` bleibt in PRs unverändert.
* **K4-1 bis K4-7:** Texte berichtigt.

## Gate

Volles Gate am 23. Dezember 2026 auf `9d21fc7a`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
