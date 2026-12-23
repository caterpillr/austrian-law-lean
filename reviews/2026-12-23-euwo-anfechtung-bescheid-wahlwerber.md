# Semantische Gegenprüfung: §§ 79, 80 EuWO mit §§ 67, 68 VfGG (23. 12. 2026)

Umfang: die neuen Abschnitte in `AustrianLawLean/EuWO/Wahlvorschlag.lean` (Kopf, Einspruchsweg und Fristbefund, Wahlwerber) und die drei neuen Fragen in `AustrianLawLean/Fragen/Europawahl.lean`. Verglichen mit `NOR12015733` (§ 79), `NOR40116112` (§ 80), `NOR40166685` (§ 67 VfGG), `NOR40166299` (§ 68 VfGG), § 84 EuWO laut Modulkopf und den gespeicherten RIS-Ausgaben der Rechtsprechung. Keine neuen RIS-Abrufe, kein Build.

## Ergebnis

Klasse 1 (verdrehte Ungleichung oder Rundung): keine. Klasse 2 (direkter Widerspruch zum Text): keine. Die neuen Wortlaut- und »…«-Zitate stehen so in den Quellen. Die Grenzen sind richtig: Einspruch bis zum dritten Tag, Anfechtung bis zum siebten Tag nach Verlautbarung oder Zustellung. Die Wochentage der Beispiele stimmen (27. 6. 2029 Mittwoch, 30. 6. Samstag, 16. 7. und 23. 7. Montag).

## Klasse 3: Aussagen weiter als die Quellen, fehlende Ausnahmen

### 1. Ausnahme aus WI-1/87 fehlt
`befund`, `ohne_einspruch_nie`, `frage_ohne_einspruch`, Befund „Zwei Wege, zwei Fristbeginne“.

Derselbe Rechtssatz WI-1/87, auf den die Analogie gestützt ist, macht eine Ausnahme: Wer nicht selbst Einspruch erhoben hat, ist nicht zur Anfechtung berechtigt, »es sei denn, daß das zunächst unangefochten gelassene (ursprüngliche) Wahlergebnis infolge eines von anderer Seite angestrengten (administrativen) Rechtsmittelverfahrens - durch Behebung ziffernmäßiger Ermittlungen der Wahlbehörden niederer Stufe - verändert wird«.

Das Modell kennt nur den eigenen Einspruch. Es gibt `instanzenzugNichtErschoepft` auch dann, wenn der Einspruch einer anderen Partei das Ergebnis geändert hat. „An keinem Tag rechtzeitig“, „nie zulässig“ und die Antwort „Nein“ sind damit zu weit.

Vorschlag: eine Eingabe „Ergebnis durch fremdes Rechtsmittel verändert“ mit offenem oder eigenem Ausgang, oder die Annahme in Satz, Befund und Frage nennen.

### 2. Erfolgreicher Einspruch (§ 79 Abs 3)
`befund` (Zweig `.sonstige`), `zwei_wege`, `frage_anfechtung_nach_einspruch`.

Nach § 79 Abs 3 werden bei unrichtiger Ermittlung die Verlautbarungen widerrufen und das richtige Ergebnis verlautbart. § 80 knüpft an den „Tag der Verlautbarung“. `zwei_wege` gilt für jeden wirksamen Einspruch, auch für den erfolgreichen, und erklärt jede sonstige Rüge für verspätet. WI-1/87 lässt ausdrücklich offen, wie weit nachträgliche Maßnahmen der Wahlbehörde den Fristbeginn berühren (dort zu § 12 Abs 4 NRWO 1971). Der Satz „Der Bescheid setzt deren Frist nicht neu in Gang“ trägt nur für den abweisenden Bescheid (§ 79 Abs 4).

Vorschlag: `zustellung` und die Sätze auf die Abweisung beschränken, oder die neue Verlautbarung als offen führen. „Nicht modelliert“ nennt Abs 3 zwar, die Sätze und die Frage nennen die Einschränkung aber nicht. WI13/2016 (»weil mit dessen Zustellung die Frist zur Anfechtung beim VfGH nicht neu in Gang gesetzt wurde«, abweisender Abspruch) stützt den abweisenden Fall unmittelbarer und kann dort zitiert werden.

### 3. Fristbeginn mit Zustellung ist in WI2/2014 ein obiter dictum
Spannungen, Befund, `zwei_wege_wi2_2014`, `frage_anfechtung_nach_einspruch`.

Der Satz steht in einer Klammer, und entschieden wurde über sonstige Rechtswidrigkeiten. Der Abschnitt `## Rechtsprechung` deutet das an. Die Spannung („der VfGH lässt sie … mit der Zustellung beginnen“) und das „Ja“ der Frage sagen nicht, dass zur Europawahl kein Fall einer Bescheid-Anfechtung entschieden wurde. Ein halber Satz an beiden Stellen genügt.

### 4. `beginn_wie_vfgg` gleicht nichts mit dem VfGG-Modell ab
Der Satz verwendet `VfGG.WahlanfechtungVerfahrenVfGH.fristbeginn` nicht. Er schreibt dessen Fallunterscheidung als `match` neu hin, und wegen `Ruege.grund` reduziert sie fest auf `z`. Damit ist er `ziffern_rechtzeitig_gdw` in anderer Form und bricht nicht, wenn sich `fristbeginn` ändert. Der Docstring („folgt `…fristbeginn`“, `nachWahlordnung`) behauptet mehr. `Ruege.grund` wird sonst nirgends gelesen.

Vorschlag: `fristbeginn` wirklich aufrufen (Typ `Tag` anpassen) oder Satz und Behauptung streichen.

### 5. Zwei einschlägige Fundstellen zum Wahlwerber und zur Legitimation fehlen
* WI2/2014, Entscheidungstext Punkt 1.2: Der Legitimation nach § 80 EuWO könne »insoweit keine andere normative Bedeutung beigemessen werden« als jener in §68 Abs2 VfGG (so der Text, gemeint ist offenbar § 67 Abs 2). Die Stelle betrifft die Wählergruppe, ist aber für die Frage, ob § 80 den § 67 Abs 2 VfGG verdrängt, die nächstliegende Aussage zur Europawahl. Sie sollte genannt werden; `offen` bleibt vertretbar.
* WI4/2013 (Bundesratswahl): »Durch die Zurückweisung des Wahlvorschlages wurde den beiden Wahlwerbern ihre Wählbarkeit aberkannt«, ohne einen Grund in der Person zu nennen. Das steht in Spannung zu `vorschlagAusSonstigenGruenden => .nein`. Die spätere Linie (WI9/2020, WI1/2025) trägt das `nein` als Analogie; WI4/2013 sollte als abweichend erwähnt werden.

## Klasse 4: kleinere Unschärfen

6. `zwei_wege_wi2_2014` heißt Rechtsprechungssatz von WI2/2014, enthält aber auch Ergebnisse, die nur aus der Analogie zu WI-1/87 folgen (sonstige Rüge verspätet, vor Zustellung unzulässig). Das sollte im Docstring stehen, ebenso die ECLI.
7. `wahlwerber_nie_festgestellt` und `einspruch_grenzen` entfalten nur Definitionen (`wahlwerber_nie_festgestellt`: `und x .offen` ist nie `ja`). Sie sind als solche zu kennzeichnen. In der Modultabelle stehen sie nicht.
8. `Einspruchsweg`: Eine Zustellung vor dem Einspruch ist unmöglich, wird aber still verarbeitet. Dass ein Einspruch vor der Verlautbarung unwirksam ist (`ermittlungVerlautbart ≤ e`), ist eine nicht benannte Lesart.
9. Kopf: Die Zeile „Fassung“ nennt nur die EuWO mit Stand 11. 12. 2026, nicht die VfGG-Dokumente. `NOR40166299` gilt ab 17. 12. 2014, WI2/2014 (22. 8. 2014) und WI-1/87 ergingen also zu früheren Fassungen des § 68. Deren Wortlaut liegt hier nicht vor. Die Fassung sollte vermerkt werden. Bei §§ 79, 80 EuWO und § 67 VfGG ist aus den Texten keine einschlägige Übergangsbestimmung erkennbar.
10. Fragen: `frage_anfechtung_nach_einspruch` setzt auch voraus, dass der Bescheid abweist (Fund 2). `frage_ohne_einspruch` setzt voraus, dass auch niemand sonst ein Rechtsmittel erhoben hat, das das Ergebnis geändert hat (Fund 1). `frage_wahlwerber` stimmt mit ihrer Annahme.

## Ohne Fund

* `instanzenzugNichtErschoepft` vor der Zustellung und ohne eigenen wirksamen Einspruch ist, abgesehen von Fund 1, vertretbar und als Analogie gekennzeichnet (WI12/2015 und WI13/2016 weisen in dieselbe Richtung).
* `waehlbarkeitAberkannt`: `ja` bei Streichung wegen fehlender Wählbarkeit oder Zustimmung und `offen` bei Überzähligen sind als Analogie bzw. unentschieden gekennzeichnet. `wahlwerberLegitimation` mit höchstens `offen` ist vertretbar.
* § 84 Abs 1: Das Ende am Samstag wird nicht verschoben, richtig.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: Feld `durchFremdesRechtsmittelVeraendert`, neuer Ausgang `Fristbefund.offen` mit Beispiel in `einspruch_grenzen`; Wortlaut der Ausnahme im Kopf, `ohne_einspruch_nie`, Befund und `frage_ohne_einspruch` eingeschränkt. |
| 2 | Behoben durch ausgewiesene Annahme: `zustellung` ist der abweisende Bescheid (§ 79 Abs 4), keine neue Verlautbarung (§ 79 Abs 3); in `befund`, `zwei_wege`, „Nicht modelliert“ und `frage_anfechtung_nach_einspruch`. |
| 3 | Behoben: Befund, Spannung und Frage sagen, dass WI2/2014 selbst andere Rügen betraf. |
| 4 | Behoben: `beginn_wie_vfgg` und `Ruege.grund` gestrichen, samt dem Import des Verfahrensmoduls. |
| 5 | WI4/2013 mit Wortlaut und Abweichung im Kopf; das Modell folgt WI1/2025. Punkt 1.2 von WI2/2014 nicht zusätzlich zitiert: Er betrifft die Befugnis der Wählergruppe, die `legitimation` unverändert abbildet. |
| 6 | Behoben: ECLI und Hinweis auf die Analogie in `zwei_wege_wi2_2014`. |
| 7 | Behoben: `einspruch_grenzen` und `wahlwerber_nie_festgestellt` als ausgewiesen gekennzeichnet. |
| 8 | Behoben: `bescheid` verwirft eine Zustellung vor dem Einspruch; die Lesart zum Einspruch vor der Verlautbarung steht an `einspruchWirksam`. |
| 9 | Behoben: Zeile „Fassung“ nennt das VfGG; Hinweis auf frühere Fassungen des § 68 im Kopf. |
| 10 | Behoben: Annahmen in beiden Fragen ergänzt. |
