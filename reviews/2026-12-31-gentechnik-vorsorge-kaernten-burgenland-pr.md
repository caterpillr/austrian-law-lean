# PR-Review: Gentechnik-Vorsorge Kärnten und Burgenland (K-GtVG, Bgld. GtVG), 31. Dezember 2026

Geprüft: `GentechnikVorsorge/Fristen.lean`, `KGtVG/Vorsorge.lean`, `BgldGtVG/Vorsorge.lean`, `Fragen/GentechnikVorsorge.lean` gegen
die RIS-Texte im Zwischenspeicher und die Gesamttexte beider Gesetze. Kein `lake build` und keine Abfrage an das RIS. Die
Gegenbeispiele sind aus den Definitionen von Hand gerechnet, nicht ausgeführt.

## Klasse 1 (falsches Ergebnis)

**1.1 `KGtVG.Vorsorge.Verfahren.spaet`/`ausgang`: 24. Dezember.** `spaet` rechnet nur `Regel.zivilrecht`. Der Doc-Kommentar sagt selbst,
§ 33 Abs 2 AVG „wäre ebenso möglich“; danach ist auch der 24. Dezember frei. Gegenbeispiel: vollständige Anzeige am 24. 9. 2026, keine
Feststellung, keine Kundmachung, Zulassung `ja`. `ende` = `spaet` = 24. 12. 2026, am 25. 12. kommt `erlaubtNachAbs3`. Nach der AVG-Lesart
läuft die Frist bis Montag, 28. 12.; eine Kundmachung an diesem Tag sperrt. Richtig wäre `offen` (etwa `spaet` als späteres Ende aus
beiden Regeln).

**1.2 Letzter Tag der Frist (`vorAblauf`, `Verfahren.ausgang`).** Ist das Ende nicht verschoben und nicht geklemmt, gibt der letzte Tag
selbst `offen`. „Vor Ablauf der Frist“ (§ 5 Abs 3) umfasst den letzten Tag. Bei vollständiger Anzeige am 15. 1. 2026 (Ende Mittwoch,
15. 4.) gilt: eine Kundmachung am 15. 4. ergibt sicher `nichtNachAbs3`, eine Feststellung am 15. 4. erlaubt, und am 15. 4. ohne beides
ist das Ergebnis `nochNicht`. Das Modell gibt dreimal `offen` (Beispiel `beispielVerfahren.ausgang ⟨2026, 4, 15⟩ = .offen`). Der Satz
`kundmachung_schlaegt_feststellung` deckt den letzten Tag deshalb nicht; der Befund „vor Ablauf“ ist weiter als der Satz.

**1.3 COVID-Zweig: `offen`, wo „nein“ feststeht** (`anzeigeRechtzeitig`, `entschaedigungRechtzeitig`).
* `anzeigeRechtzeitig` prüft, ob `[ende, eingang]` die COVID-Zeit berührt. Nutzung 1. 4. 2020, Eingang 1. 1. 2024: `ende` 1. 1. 2020 lag
  vor jeder Hemmung, das Ergebnis ist trotzdem `offen`. Außerdem kann eine Hemmung bei einer zurückgerechneten Frist den spätesten
  Eingangstag höchstens nach vorn schieben. Sie kann also aus `ja` ein `offen` machen, nicht aus `nein`. Beispiel und Kommentar zum
  2. 4. 2020 sind entsprechend zu prüfen.
* `entschaedigungRechtzeitig`: `[kenntnis, ende+7]` berührt die Zeit auch bei einem Ende am 15. bis 21. 3. 2020. Kenntnis 15. 1. 2020,
  Ende 16. 3., geltend am 17. 3.: `offen`, obwohl die Frist vor der Hemmung abgelaufen war. Kenntnis 1. 3. 2020, geltend 2026: ebenfalls
  `offen`, obwohl eine Hemmung von 40 Tagen längst vorbei ist.
* `Verfahren.ausgang`: Vollständige Anzeige am 1. 4. 2020, heute 2026: dauerhaft `offen`, obwohl die Frist auch mit Hemmung vorbei ist.

## Klasse 2 (falsche oder überzogene Aussage)

**2.1 Burgenland § 12 hat eine Frist.** `BgldGtVG/Vorsorge.lean`, „Nicht modelliert“: „§ 12 … Rechenregel ohne Frist“. § 12 Abs 2 lautet
aber: „Für die Ermittlung der Entschädigungshöhe und für die Antragstellung ist § 11 Abs. 2 und 3 sinngemäß anzuwenden.“ Die
Zwei-Monats-Frist gilt also auch für den Antrag auf Entschädigung aus Landesmitteln.

**2.2 `frage_kaernten_ausbringen_nach_frist`.**
* „bis zum 14. April … kundgemacht“ ist zu eng: Auch eine Kundmachung am 15. April liegt vor Ablauf.
* „Ja, wenn … eine Zulassung vorliegt“ lässt „unter Einhaltung der Bestimmungen des § 3 Abs. 1 und 2“ weg.
* Ebenso fehlt ein Verbot durch Verordnung nach § 5a: Das Ausbringen trotz Verbots ist nach § 14 Abs 1 lit e strafbar, auch wenn keine
  Untersagung nach § 5 erging.

**2.3 Kommentare gegen die Beispiele.**
* `BgldGtVG/Vorsorge.lean`, Beispiele: „am 1. März eingebracht rechtzeitig“, bewiesen ist `.offen`.
* `anzeigeRechtzeitig`: „Ein Eingang am rechnerischen Ende ist rechtzeitig, ein Eingang am freien Tag davor ist `offen`“. Fällt das
  rechnerische Ende auf einen freien Tag, ist der Eingang an diesem Tag `offen` (Beispiel 1. 3. 2026); `ja` erst bis zum vorangehenden
  Werktag.
* `entschaedigungRechtzeitig`: „ein Ende in der COVID-19-Zeit oder bis sieben Tage danach“ beschreibt den Code nicht (siehe 1.3: auch
  sieben Tage davor, und jede Frist, die vor dem 30. 4. 2020 begonnen hat).

**2.4 `verdoppelung_nur_mit_erschwerung` und `erhoehung_nur_mit_erschwerung`.** Die Docstrings nennen „erschwerende Umstände oder eine
Wiederholung“, bewiesen sind nur (`nein`, `nein`) und (`ja`, `nein`). Die Wiederholung kommt im Satz nicht vor, und der Name „nur mit
Erschwerung“ widerspricht ihr (`nein`, `ja` erhöht ebenfalls).

**2.5 Befund `KGtVG` „Schweigen nach drei Monaten …“.** Die Überschrift („kein Verbot und kein Recht zugleich“) ist unverständlich. Der
Satz „Wird binnen drei Monaten nichts untersagt, dürfen die GVO ausgebracht werden“ lässt Kundmachung und Zulassung weg.

**2.6 Befundtext für die Webseite (`uebergabe.json`, falls übernommen).** „Fristen rechnen sich nicht gleich“ ist nicht belegt: Beide
Länder nutzen dieselbe Funktion, und der Befund im Burgenland-Modul sagt das Gegenteil. „die Strafe ist in Kärnten für verspätete
Anzeigen eigene Tat“ ist sprachlich zu richten.

## Klasse 3/4 (kleiner)

* „bei Vorliegen erschwerender Umstände **und** im Wiederholungsfall“ wird als „oder“ gerechnet (beide `hoechststrafeCent`). Das ist
  vertretbar, sollte aber als Lesart genannt werden.
* Kopf `Fristen.lean` und Befund Burgenland nennen `Fristfunktion.rueckwaerts`, der Code nutzt `rueckwaertsBehoerde`.
* Kopf `Fristen.lean`: „Sommer 2020“ für März und April. „sind nach den COVID-19-Vorschriften gehemmt“ steht als Tatsache, obwohl die
  Vorschrift nicht gelesen ist.
* `frage_burgenland_antrag_zu_spaet`: „der letzte Tag wäre der 1. März“. Nach dem Modell ist sicher rechtzeitig nur bis Freitag, 27. 2.;
  28. 2. und 1. 3. sind `offen`.
* `versuchStrafbar` (beide Länder) hat keinen Stichtag, obwohl die früheren Fassungen nicht gelesen sind.

## Ohne Befund

* Wortlaut der Zitate (durch Vergleich gelesen).
* Höchstbeträge 30.000, 3.630 und 7.260 Euro (Kärnten) sowie 20.000 und 40.000 Euro (Burgenland).
* Ausnahmen vom Versuch.
* Stichtage der gelesenen Fassungen.
* Stichproben „no effect“: Kärnten §§ 1 und 11 ohne Frist oder Betrag, die modelliert sein müssten (§ 11 Abs 2 ist „unverzüglich“).
  Die Einstufung Burgenland § 12 ist falsch (2.1); das Prüfblatt führt den Paragraphen als nicht gelesen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | Behoben: `Verfahren.spaet` nimmt das spätere Ende aus zivilrechtlicher Regel und § 33 Abs 2 AVG; Beispiele zum 25. und 29. Dezember 2026. |
| 1.2 | Behoben: `vorAblauf` zählt den frühesten letzten Tag als „vor Ablauf“; Beispiele zum 15. April 2026 und zum Klemmfall. |
| 1.3 | Behoben: Die Hemmung 2020 wirkt nur noch bis 47 Tage nach dem Ende (vorwärts) bzw. macht rückwärts nur aus `ja` ein `offen`; Beispiele. |
| 2.1 | Behoben: § 12 Abs 2 im Kopf und Docstring; die Zwei-Monats-Frist gilt auch dafür. |
| 2.2 | Frage neu gefasst (15. April, § 3 Abs 1 und 2, Verbot nach § 5a). |
| 2.3 | Kommentare an die Beispiele angeglichen. |
| 2.4 | Sätze um die Wiederholung ergänzt und umbenannt. |
| 2.5 | Befund neu gefasst. |
| 2.6 | Befundtext der Übergabedatei berichtigt (nicht auf der Webseite). |
| 3/4 | „und“ als Lesart genannt; `rueckwaertsBehoerde`; „Frühjahr 2020“ ohne Behauptung zur ungelesenen Vorschrift; Frage Burgenland nennt den 27. Februar. `versuchStrafbar` bleibt ohne Stichtag: Der Stichtag der gelesenen Fassung steht im Kopf („Geltungsbeginn“). |
