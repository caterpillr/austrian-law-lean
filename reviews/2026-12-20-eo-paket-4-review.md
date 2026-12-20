# Review EO Paket 4 (PR #1202, Head 732f5106)

Quelle: https://github.com/haraldschilly/austrian-law-lean/pull/1202#issuecomment-7885825080

## Review EO Paket 4

Danke! Das frühe Gate auf Head 732f5106 ist in allen Spalten grün. Das unabhängige Review hat 18 Befunde gefunden: 4 in Klasse 2, 12 in Klasse 3 und 2 in Klasse 4. In Klasse 1 gibt es keinen. Den vollständigen Bericht mit Datei:Zeile findest du unten.

**Klasse 2**
1. **§ 54b Abs 1 Z 2** (`kapital54b`, `vereinfacht54b`): Die Rechtsprechungssicht stützt sich auf RWZ0000023. Dieser Rechtssatz betrifft eine Fassung ohne den Halbsatz „nur die bereits fälligen Ansprüche maßgebend“. Der geltende Text entscheidet die Frage. Bitte als Rechtssatz zu einer früheren Fassung führen, nicht als offene Spannung.
2. **§ 54c Abs 2** (`rechtzeitig54c`, `alsEinspruch54c`): Einen Einspruch vor der Zustellung behandelt der Code als unmöglich (`none`). Das ist aber ein möglicher Fall, etwa wenn der Verpflichtete über den Drittschuldner früher davon erfährt. Bitte als Lesart oder `offen` rechnen.
3. **§ 55 Abs 3** (`erhebungen55`, `pflicht55`): Der Verweis auf die ZPO-Vorschriften über Bescheinigung und Beweisaufnahme ist weder gerechnet noch begründet.
4. **Querbezüge zwischen den Teil-Agenten fehlen:**
   - `angaben54b` und `z3_54b` nehmen freie Bools statt `Antraege50.ohneBestaetigung54` und `urkunde54`.
   - Für dieselbe Antragsart gibt es zwei Typen: `Antrag19` und `Gegenstand54`.
   - Den Fall „Ausland unter inländischer Behörde“ behandeln `urkunde54` und § 54b Z 4 verschieden.
   - Die Fristen der §§ 54b bis 54d sind nicht mit § 58 verbunden.

**Klasse 3**
- **§ 59a Satz 1** (`video59a`): „sofern“ ohne „nur“ ist keine abschließende Voraussetzung. § 132a ZPO sagt ausdrücklich „Voraussetzung ist“. Bitte als Lesart rechnen oder außerhalb `nichtGeregelt` geben.
- **§ 59a Satz 3** (`bekanntgabeEnde59a`): Die Zählweise `V − 3` ist eine Lesart und sollte Eingabe sein.
- **`beweis55`:** Die Beweislastregel wird als notwendige Bedingung gerechnet, obwohl Abs 3 („jedoch“) eine zweite Quelle eröffnet.
- **`unterschrift59`:** Der Text sagt „nur vom Richter und dem beigezogenen Schriftführer“. Andere Personen sind also ausgeschlossen, auch der nicht beigezogene Schriftführer.
- **Rechtsprechung nur mit einer Sicht:** `nichtig51`, `vollzugAblehnen55a`, `behauptung374_55a`. Die beiden letzten fehlen auch in den Spannungen.
- **`grund54c`:** RS0121801 und RS0121802 (beide 3Ob228/06k) werden verschieden behandelt. Sie betreffen nur die Einstellung.
- **Rechtssätze zu älteren Fassungen** als gleichrangige Sicht: RS0002138 (altes AußStrG, `protokoll60`) und RS0122491 (`verbesserung54a`).
- **§ 54b Abs 2 Z 3:** Der Beginn mit der Zustellung trägt, aber über § 124 ZPO und § 78 EO. Bitte als Verweis rechnen, nicht als Annahme (`vorlagefristEnde54`).
- **Reine Entfaltungen:** `ausschliesslich51_ohne_luecke` (dahinter steckt ein Umkehrschluss zu `ausgeschlossen`), der zweite Teil von `z4_54b_nach_2` und `angabenZ3_54_mit_verwalter`.
- **§ 55a Satz 2** (`erhebung55a`): Die Übertragung aus Satz 1 ist eine Annahme. Bitte als Lesart-Eingabe führen.
- **§ 53 Abs 3** (`protokollabschriftNach53`): Die Lesart `pflichtUndBedingung` macht „nur dann“ hinreichend.
- **`kapital54b`:** Kosten zählen, sobald sie „allein Gegenstand“ sind; das ist die hinreichende Richtung eines „nur dann“. Dazu kommt die Konstante `grenze54b`.
- **§ 54d Abs 2** (`pruefung54d`): Die Bindung an einen rechtzeitigen Einspruch steht nicht im Text.

**Klasse 4**
- **Bewilligungsverfahren54b.lean:230:** „darf nur bei begründeter Besorgnis“ steht nicht im Gesetz. § 55 Abs 1 Satz 6 sagt „kann untersagt werden, wenn“.
- **Beschluesse60.lean:55 und :64:** Die Spannungstitel nennen die Rechtsprechung als Ergebnis.

Bitte alle Befunde als Fix-Commit auf diesem Branch beheben. Den Review-Bericht bitte als `reviews/2026-12-20-eo-paket-4-review.md` mitcommitten. Für geänderte Definitionen bitte einen Mutationsnachlauf machen.

<details><summary>Vollständiger Review-Bericht</summary>

# Review EO Paket 4 (PR #1202, Head 732f5106), §§ 50 bis 62

Gelesen: alle vier Module vollständig (Kopf, Spannungen, Code, Sätze), `reviews/2026-12-20-eo-paket-4.md`, `stand/EO-10001700.json` (Diff). Kein Gate, kein Vollbau, keine RIS-Abfrage, nichts im Worktree geändert.

## Befunde

Klasse 1 (falsches Recht): keine sicher festgestellt. Zu Befund 2 habe ich die Rechtslage nicht geprüft.

**Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)**

1. § 54b Abs 1 Z 2, `p54b/abs1/z2`: `kapital54b` (Bewilligungsverfahren54b.lean:295), `vereinfacht54b` (:348), Satz `vereinfacht54b_unterhalt` (:760), Spannung „Laufende wiederkehrende Leistungen“ (:121). Die Sicht „Rechtsprechung“ stützt sich auf LG für ZRS Wien RWZ0000023, 1997, das der Kopf selbst als zu einer Fassung ohne den Halbsatz „nur die bereits fälligen Ansprüche maßgebend“ ausweist. Der geltende Text entscheidet die Frage ausdrücklich, trotzdem gibt `vereinfachtBeide54b` bei Unterhalt `offen`. Richtig wäre: ein Rechtssatz zu überholter Fassung ist keine Sicht. Er gehört als Hinweis in den Kopf, und das Ergebnis ist der Wortlaut. Beleg für die Fassungslage: die Behauptung stammt aus dem Modul, den Text von NOR12038086 habe ich nicht gelesen (nicht im Zwischenspeicher).
2. § 54c Abs 2, `p54c/abs2`: `rechtzeitig54c` (:473) und `alsEinspruch54c` (:479) geben `none` („unmöglich“) für einen Einspruch vor der Zustellung der Bewilligung an den Verpflichteten (Annahme im Kopf, :236). Dieser Fall ist nicht unmöglich: Bei der Forderungsexekution erfährt der Verpflichtete von der Bewilligung oft schon vor seiner Zustellung. Ein vorzeitig erhobener Einspruch ist ein Fall, kein Eingabefehler. Richtig wäre `ja` (vor Fristbeginn zulässig) oder `offen` als Lesart. Die Rechtslage zum verfrühten Rechtsmittel habe ich nicht belegt.
3. § 55 Abs 3, `p55/abs3`: Der Verweis „nach Maßgabe der Vorschriften der ZPO die erforderlichen Bescheinigungen oder Beweisaufnahmen anordnen“ ist nicht gerechnet (Kopf :253). Es gibt aber keine `@nicht-modelliert`-Begründung. `erhebungen55` (:685) und `pflicht55` (:692) rechnen nur die Befugnis und die Pflicht. Die Hausregel „Verweise rechnen“ verlangt die Rechnung oder eine tragende Begründung.
4. Querbezüge zwischen den zwei Teil-Agenten fehlen als Sätze (der Bericht gibt das selbst zu): § 54b Abs 2 Z 1 `angaben54b` (:370) nimmt `bestaetigungVorgesehen` als freies Bool statt aus `Antraege50.ohneBestaetigung54` (Antraege50.lean:579) zu rechnen. § 54b Abs 1 Z 3 `z3_54b` (:309) nimmt `andereUrkunde` als freies Bool statt aus `urkunde54` (Antraege50.lean:603). Z 1 (`Antrag19`) und § 54 Abs 2 Z 3 (`Gegenstand54`) beschreiben dieselbe Art des Antrags mit zwei Typen. § 54b Abs 1 Z 4 (Ausland mit `vollstreckbarErklaert`) und `urkunde54` (nur `Ort2.auslandSonst` verlangt Vollstreckbarerklärung und Rechtskraftbestätigung) behandeln `auslandUnterInlaendischerBehoerde` verschieden. Auch die Fristen der §§ 54b/54c/54d sind nicht mit `erstreckung58` und dem Ausschluss der Wiedereinsetzung (§ 58 Abs 1, 2) verbunden.

**Klasse 3 (schwacher Satz oder Test, stille Wahl einer Seite)**

5. § 59a Satz 1, `p59a/t1/satz1`: `video59a` (Saeumnis55a.lean:441) macht aus „sofern“ eine abschließende Voraussetzung (`befugnis`: fehlt eine, `ausgeschlossen`). Der ZPO-Vergleich trägt nicht ohne Weiteres: § 132a Abs 1 Satz 2 ZPO sagt „**Voraussetzung ist**, dass …“, § 59a EO nur „sofern“, ohne „nur“. Nach Hausregel wäre das ohne Textgrundlage `nichtGeregelt` oder eine Lesart (Eingabe wie bei `Lesart53`). Der Satz `video59a_wie_132a` zeigt Gleichheit, die der Text nicht belegt. Richtig: Lesart als Parameter, Sichten `offen`, oder `nichtGeregelt` bei fehlender Voraussetzung.
6. § 55 Abs 2 Satz 1, `p55/abs2/satz1`: `beweis55` (:673) liest „sind von dem Antragsteller zu beweisen“ als notwendige Bedingung dafür, dass das Gericht den Umstand zugrunde legen darf (nicht bewiesen: `ausgeschlossen`). Der Text ist eine Beweislastregel ohne „nur“. Abs 3 („Das Gericht kann jedoch … Erhebungen pflegen“) eröffnet eine zweite Quelle. Richtig: `nichtGeregelt` oder die Frage anders stellen (wer trägt die Beweislast: `besteht`).
7. § 59 Abs 4, `p59/abs4`: `unterschrift59` (Saeumnis55a.lean:429) gibt für einen nicht beigezogenen Schriftführer `nichtGeregelt`, für Parteien `ausgeschlossen`. Das Gesetz sagt „**nur** vom Richter und dem der Tagsatzung beigezogenen Schriftführer“. Beide sind gleich zu behandeln (`ausgeschlossen`); Rechtsfrage und Lesart sind in der Frage „ist die Unterschrift erforderlich“ nicht dieselbe wie „darf er“.
8. Rechtsprechungsergebnisse ohne Sicht in Definitionen, die nur über den Docstring als solche erkennbar sind: `nichtig51` (Antraege50.lean:224, § 51, RS0001904/RS0001630: Nichtigkeit `besteht`), `vollzugAblehnen55a` (Saeumnis55a.lean:212, RS0129430, Grundbuchsverfahren), `behauptung374_55a` (:218, RS0126778, § 374). Der Bericht sagt, alle Spannungen seien mit beiden Sichten gerechnet; diese drei haben nur die Rechtsprechungsseite, und die letzten beiden stehen nicht in den Spannungen. Richtig: Sicht-Parameter und Wortlautseite (`nichtGeregelt`) oder Auslagerung als Beispiel.
9. § 54c/§ 54e, `p54c/abs1/satz2`, `p54e/abs1/satz1`: `grund54c` (Bewilligungsverfahren54b.lean:444) behandelt die zwei Rechtssätze derselben Entscheidung (RS0121801, RS0121802, 3Ob228/06k) verschieden. Bei `nichtGedeckt` bleibt der Einspruch zulässig (`ja`) und scheitert erst in `einspruchserfolg54e` (:571). Bei `nachtraeglicheAenderung` ist der Einspruchsgrund schon `nein` (`ausgeschlossen` in `einspruch54c`) und zusätzlich unwirksam in `einspruchserfolg54e`. Die Rechtssätze sprechen nur über die Einstellung, nicht über die Zulässigkeit des Einspruchs. Richtig: `grund54c` für beide gleich, Rechtsprechung nur in `einspruchserfolg54e`.
10. Rechtssätze zu älteren Fassungen werden als aktuelle Sicht gerechnet, obwohl der Kopf es ausweist: RS0002138 (5Ob99/72, altes AußStrG § 19; `protokoll60` Beschluesse60.lean:130, `unterschrift60`), RS0122491 (frühere Gliederung „§ 54a Abs 3 Z 3“; `verbesserung54a` Antraege50.lean:621). Die Analogie zu aufgetragenen Amtshandlungen und die Rangverschiebungsregel hängen an einer Rechtslage, die ich nicht als fortgeltend belegt sehe. Richtig: als „zu früherer Fassung“ kennzeichnen und `offen` führen, nicht `besteht`/`ausgeschlossen`.
11. Fristbeginn als „Annahme“, obwohl die ZPO ihn regelt: § 54b Abs 2 Z 3 Satz 2, `vorlagefristEnde54` (:423). § 124 ZPO (über § 78 Abs 1 EO) sagt: Eine richterliche Frist beginnt mit der Zustellung des anordnenden Beschlusses an die Partei, der sie zugutekommt. Die Fünftagesfrist trägt also (die Annahme im Kopf und bei :214, „wie § 54d Abs 1 Satz 2“, ist durch § 124 ZPO ersetzbar und sollte als Verweis gerechnet werden). Anders § 59a Satz 3, `bekanntgabeEnde59a` (Saeumnis55a.lean:451): „mindestens drei Tage vor“ ist fest `V − 3` gesetzt. Die Zählweise ist Annahme, nicht Eingabe, obwohl die Zählung (3 Tage dazwischen oder `V − 3`) eine Lesart ist; nur die Verschiebung an freien Tagen ist offen.
12. Entfaltungssätze und überstarke Namen: `ausschliesslich51_ohne_luecke` (Antraege50.lean:651) beweist nur, dass die Definition (`| _ => .ausgeschlossen`) nie `nichtGeregelt` ergibt. Der Name „ohne Lücke“ verkauft einen Umkehrschluss als Befund: Wo die Gerichtsstände der EO nichts sagen, wird das Gericht `ausgeschlossen` (`ausschliesslich51` :196). Das ist bei „ausschließliche“ vertretbar, aber nur, wenn `nachEO` das Gericht für denselben Fall rechnet. Dazu `z4_54b_nach_2` (Bewilligungsverfahren54b.lean:734, zweiter Teil „inland → true“ ist Definition) und `angabenZ3_54_mit_verwalter` (Antraege50.lean:810).
13. § 55a Satz 2, `p55a/t1/satz2`: `erhebung55a` (Saeumnis55a.lean:202) knüpft die Kartei-Einsicht an die „Bedeutung“ von Satz 1 (Annahme). Der Wortlaut von Satz 2 ist unbedingt. Gegen den Wortlaut gelesen wäre `besteht` auch bei `bedeutung = nein`. Die Annahme ist offengelegt, aber keine Lesart als Eingabe: bei `nein` gibt die Funktion `nichtGeregelt`, bei `offen` `offen`, obwohl der Text anders lautet.
14. § 53 Abs 3, `p53/abs3`: `protokollabschriftNach53` (Antraege50.lean:341) bietet als zweite Lesart `pflichtUndBedingung` (mit wesentlichen Angaben `besteht`). CONTRIBUTING sagt für „nur dann“: notwendige Bedingung, erfüllt ist noch nicht „ja“. Die zweite Lesart widerspricht der Hausregel, das Ergebnis `offen` (statt `nichtGeregelt`) bei wesentlichen Angaben ist eine Abweichung davon. Entweder als Lesart begründen (nicht als „nur dann“) oder streichen.
15. § 54b Abs 1 Z 2: `kapital54b` (:295) zählt Kosten und Nebengebühren, sobald sie „allein Gegenstand“ sind (Rückstand und Jahresleistung 0). „nur dann zu berücksichtigen, wenn“ nennt nur die notwendige Bedingung; dass sie dann mit zählen, ist Lesart (naheliegend, aber nicht als solche gekennzeichnet). `grenze54b` (:291) ist eine Konstante, die nur ein Satz (`kapital54b_grenze`) prüft; die Hausregel „keine Konstanten-Definitionen“ trifft sie, wenn auch als Schwellenwert nachvollziehbar.
16. § 54d Abs 2, `p54d/abs2`: `pruefung54d` (:504) bindet die Prüfung auf andere Art an den rechtzeitigen Einspruch (Annahme). Der Text sagt es nicht („kann auch auf andere Art prüfen“). Für einen verspäteten Einspruch gibt das Modell `nichtGeregelt`, nicht `offen`. Wirkung gering, aber eine stille Wahl.

**Klasse 4 (Prosa)**

17. Befunde Bewilligungsverfahren54b (:230): „die Vertrauensperson darf nur bei begründeter Besorgnis ausgeschlossen werden“. Der Text (§ 55 Abs 1 Satz 6) sagt „kann untersagt werden, wenn …“ ohne „nur“. Der Code bleibt vorsichtig (`vertrauensperson55` :662, Satz 5 gibt das Recht), die Prosa nicht.
18. Spannungstitel „Kein Antrag einer Partei auf eine bestimmte Weisung“ und „Das Protokoll unterschreiben nur das Vollstreckungsorgan“ (Beschluesse60.lean:55 und :64): die Titel geben die Rechtsprechung als Ergebnis wieder, nicht als Sicht. Wortlaut und Rechtsprechung in Titeln trennen.

## Werkzeuge

* `stellen.py --streng` (4 Module): 44/44 Absätze, 93/93 Sätze zugeordnet; 0 Fehler, 0 Warnungen. Keine `@nicht-modelliert`-Stelle, daher keine Begründung zu prüfen (aber siehe Befund 3).
* `hinweise.py` (4 Module): 0 Fehler, 0 Hinweise; 145 Rechtssatz-Zitate geprüft, 0 nicht prüfbar.
* `mutiere.py`: nicht gelaufen (Worktree nicht gebaut). Gelesen wurden die Endstände im Bericht und in den Modulköpfen: Antraege50 133/121/112 getötet/9 überlebt/12 ungültig; Bewilligungsverfahren54b 161/136/129/7/25; Saeumnis55a 95/83/79/4/12; Beschluesse60 18/16/13/3/2. Die 23 Überlebenden sind im Kopf je als gleichwertig begründet (Kleene-`und`/`oder` kommutativ, `beide5b` symmetrisch, nicht gelesene Merkmale in der Wortlaut-Sicht, `<` statt `≤` mit gleichem Ergebnis). Die Begründungen sind für die genannten Fälle plausibel. Zu `beide5b` und Kleene-`und` habe ich die Definition nicht nachgeprüft. Handmutanten (A 28, B 20) sind nur im Bericht angegeben; ich habe sie nicht nachgespielt.

## Satz für Satz

Jeweils mit `tools/saetze.py` gegen den Code gelesen.

* § 50: in Ordnung.
* § 51: Befund 12 (Satz 1), Befund 8 (`nichtig51`); Satz 2 in Ordnung.
* § 52: in Ordnung (Satz 2 mit Analogie klar gekennzeichnet).
* § 53: Abs 1, Abs 2 in Ordnung; Abs 3 Befund 14.
* § 54: Abs 1 in Ordnung (Lesart `Lesart54` als Lesart); Abs 2 Z 1 bis 3 in Ordnung (Lesart `LesartZ3_54` nachvollziehbar, `betragGenuegt54` hält Abs 4 sauber ohne Umkehrschluss); Abs 3 in Ordnung bis auf Querbezug 4; Abs 4 in Ordnung.
* § 54a: Abs 1 Befund 10 (Sicht Rechtsprechung); Abs 2 in Ordnung.
* § 54b: Abs 1 Z 1, 3, 4, 5 in Ordnung; Z 2 Befunde 1, 15; Abs 2 Z 1 Querbezug 4, Z 2 in Ordnung; Z 3 Satz 1 in Ordnung (Sicht `vorgelegterTitel` begründet, Gerichte 2. Instanz genannt); Z 3 Satz 2 Befund 11.
* § 54c: Abs 1 Befund 9; Abs 2 Befund 2; Abs 3 in Ordnung (Innehalten, Rechtskraft); Satz 3 in Ordnung.
* § 54d: Abs 1 in Ordnung (Fünftagesfrist mit Zustellungsbeginn nach Text); Abs 2 Befund 16.
* § 54e: Abs 1 Z 1, Z 2 in Ordnung; Abs 2 in Ordnung (RS0118934 als Sicht, klar); Wortlaut-Sicht `Kopie = nein` ist hart gewählt, aber als Spannung geführt.
* § 54f: in Ordnung (Sichten RGZ0000098 sauber getrennt, `ausdehnung54f_nie_beide` ist ein echter Satz).
* § 55: Abs 1 Satz 1 bis 6 in Ordnung (Befund 17 nur Prosa); Abs 2 Satz 1 Befund 6; Abs 2 Satz 2 in Ordnung; Abs 3 Befund 3.
* § 55a: Satz 1 in Ordnung; Satz 2 Befund 13; Rechtssatz-Definitionen Befund 8.
* § 56: Abs 1, Abs 2, Abs 3 in Ordnung (Sichten, Ankündigung, Rahmen der Frist). Abs 3 rechnet die Äußerungsfrist ab Zustellung, trägt wie bei Befund 11 über § 124 ZPO.
* § 57: in Ordnung (Abs 1 `praeklusion57`, Abs 2 `verstaendigung57` nach Wortlaut).
* § 58: Abs 1, Abs 2 in Ordnung (Sichten), Abs 3 in Ordnung (offener Fall sauber `offen`).
* § 59: Abs 1 bis 3 in Ordnung; Abs 4 Befund 7.
* § 59a: Satz 1 Befund 5; Satz 2 in Ordnung (`parteien59a` über ZPO); Satz 3 Befund 11.
* § 60: Abs 1 Befund 10; Abs 2 in Ordnung (`vorgabenErfuellt60`, `beleg60` mit `offen` für anderen Gerichtsbediensteten klar); Abs 3 in Ordnung.
* § 61: in Ordnung (`weisung61_gdw_25` ist echte Äquivalenz).
* § 62: in Ordnung.

Zu den ausdrücklichen Fragen:

* **§ 54b Abs 2 Z 3 Satz 2, Beginn der Fünftagesfrist:** Die Annahme „Zustellung der Aufforderung“ trägt, aber nicht als Annahme: Sie folgt aus § 124 ZPO über § 78 Abs 1 EO (Befund 11).
* **§ 54d Abs 2:** Annahme des Zusammenhangs mit dem rechtzeitigen Einspruch ist nicht vom Text getragen (Befund 16), folgenarm.
* **§ 55a Satz 2:** siehe Befund 13.
* **§ 59a „sofern“:** siehe Befund 5. Er trägt nicht allein über den ZPO-Vergleich.
* **Anträge §§ 50 bis 54a (Inhalt, Verbesserung):** inhaltlich sauber; die Folge fehlender Angaben gegenüber § 54b ist nicht verknüpft (Befund 4).
* **Beschlüsse §§ 60 bis 62:** sauber bis auf die Rechtsprechungs-Sicht zu RS0002138 (Befund 10).
* **145 Rechtssätze:** Zitate und Zuordnungen laut Werkzeug in Ordnung. Spannungen als `offen`-Sichten dort, wo es ein Gericht zweiter Instanz ist, durchwegs mit Gericht genannt („Gericht zweiter Instanz, nicht bindend“). Ältere Fassungen sind erkannt, werden aber teils trotzdem als Sicht gerechnet (Befunde 1, 10).
* **Hausregeln „im Übrigen“:** „im Übrigen“ kommt in den vier Modulen nicht vor (grep). NOR der Fassung-Zeilen stimmen mit `stand/EO-10001700.json` (jede Nummer steht beim eigenen Paragraphen; 54d ist `NOR12038088`, ein historischer 54b-Text ist `NOR12038086` als `historisch` bei § 54b geführt, richtig wie bei § 6). Backticks um Parameternamen in Spannungs- und Kopftexten: keine gefunden (Stichprobe über die Bezeichner in allen vier Köpfen). Die `-- Modultabelle`-Sätze kommen je genau einmal in `AustrianLawLean` vor. Schlusssatz „Keine Rechtsauskunft. Siehe README.“ in allen vier Modulen.

## Eigene Mutanten

Keine. Der Worktree ist nicht gebaut, und kein Werkzeug-Endstand war unplausibel. Gezielt zu prüfen wären, wenn die Befunde 5 bis 7 angenommen werden: `befugnis`-Zweig `.nein` in `video59a` (`video59a_gegen_132a`) und `.schriftfuehrer false` in `unterschrift59` (kein Satz bindet ihn).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Mutation nicht nachgespielt, Handmutanten nicht nachgespielt.
* Gesetzes- und Rechtssatztext nicht gegen das RIS abgefragt; der Text von NOR12038086 (alte Fassung § 54b) ist nicht im Zwischenspeicher gelesen, daher ist die Aussage „Halbsatz fehlte noch“ (Befund 1) nur aus dem Modulkopf übernommen.
* Die Rechtslage zu vorzeitig erhobenen Rechtsmitteln (Befund 2) und zur Fortgeltung der Rechtssätze zu § 19 AußStrG alt (Befund 10) habe ich nicht belegt.
* Nicht gelesen: die 243 weiteren Treffer zu § 54 und die Treffer zu §§ 51, 54b, 54c, 54e, 55, 56 jenseits der ersten zehn (Modul gibt es selbst an).
* Kein Gate, kein Vollbau, keine Linkprüfung, keine Webseitenprüfung (`site/module.md`).

</details>


