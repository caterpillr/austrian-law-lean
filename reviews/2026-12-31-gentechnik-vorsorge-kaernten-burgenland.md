# Review: Gentechnik-Vorsorge Kärnten und Burgenland

Keine Rechtsauskunft. Geprüft gegen die RIS-Texte im Zwischenspeicher; `lake build AustrianLawLean.KGtVG.Vorsorge` ist grün. Gegenbeispiele sind von Hand aus dem Code abgeleitet, nicht ausgeführt.

## Befunde

1. **Klasse 1.** `GentechnikVorsorge/Fristen.lean`, `anzeigeRechtzeitig` (Docstring). Text (Bgld. § 4 Abs 2): „Der Antrag gemäß Abs. 1 ist spätestens drei Monate vor der beabsichtigten Nutzung schriftlich einzubringen.“
   Der Docstring sagt: „der vorangehende Werktag gilt sicher, der Montag danach ist `offen`, nicht „nein“ (Lesart)“. Der Code gibt am Montag `.nein` (eigenes Beispiel: 2. März 2026 bei Ende 1. März). Die Behauptung ist falsch; der Kopf und `frage_burgenland_antrag_zu_spaet` sagen das Gegenteil.
2. **Klasse 1.** `KGtVG/Vorsorge.lean`, `Verfahren.ende`/`ausgang`. Text (§ 5 Abs 3): „Wird die beabsichtigte Nutzung nicht binnen drei Monaten nach Einlangen der vollständigen Anzeige untersagt …“
   `ende` ist bloß `plusMonate`, ohne Verschiebung nach § 33 Abs 2 AVG (auch keine `Regel` als Eingabe, obwohl der Kopf von `Fristen` das für vorwärts gerechnete Enden sagt). Anzeige 10. 1. 2027, Ende Samstag 10. 4.: eine Kundmachung am Montag, 12. 4., wird ignoriert, Ergebnis `erlaubtNachAbs3`. Ob die Frist verschoben wird, ist mindestens `offen`.
3. **Klasse 1.** `Verfahren.ausgang`. Text: „… oder stellt die Landesregierung vor Ablauf der Frist fest …, dürfen GVO … ausgebracht werden.“
   `feststellung` wird nie mit `heute` verglichen: `{beispielVerfahren with feststellung := some ⟨2026,3,1⟩}.ausgang ⟨2026,2,1⟩` ergibt `erlaubtNachAbs3`, einen Monat vor der Feststellung.
4. **Klasse 1.** `anzeigeRechtzeitig` und `entschaedigungRechtzeitig`, Zweig `geklemmt`. Text (§ 12 Abs 3): „… nicht innerhalb von zwei Monaten, nachdem er von dem Schaden Kenntnis erhalten hat …“
   Bei geklemmtem Ende wird alles außer `.ja` zu `.offen`, auch eindeutig Verspätetes: Nutzung 31. 5. 2026, Anzeige 30. 5. 2026; Kenntnis 31. 12. 2025, Geltendmachung 2030. Feststehend schlägt offen ist verletzt. Der Kopf verspricht `offen` nur „für die Tage, an denen die andere Lesart anders ausginge“.
5. **Klasse 1.** `Verfahren.ausgang`, Frühjahr 2020. § 5 Abs 3 ist eine Entscheidungsfrist („nicht binnen drei Monaten … untersagt“). Die COVID-Lesart des Bausteins wird hier nicht angewandt: vollständige Anzeige 1. 2. 2020, `ausgang ⟨2020,5,5⟩` = `erlaubtNachAbs3`. Nach `Grundlagen/GrundverkehrFrist.lean` (§ 2 Abs 1 COVID-19-VwBG, nicht selbst im RIS gelesen) zählt die Zeit 22. 3. bis 30. 4. 2020 nicht, Entscheidungsfristen verlängern sich zusätzlich um sechs Wochen. Mindestens `offen`.
6. **Klasse 2.** `anzeigeRechtzeitig` rechnet mit `Fristfunktion.rueckwaerts`. Anzeige und Antrag gehen an die Landesregierung („schriftlich bei der Landesregierung einzubringen“, K § 4 Abs 1); dafür gibt es `rueckwaertsBehoerde` (beide Lesarten zu § 33 Abs 2 AVG). Folge: Ende Samstag 28. 2. 2026, Eingang an diesem Tag ergibt `.ja` statt `.offen`. Der Kopf sagt zudem „Samstag … offen dazwischen“, beim Samstag gibt es aber kein `offen`.
7. **Klasse 2.** `vorAblauf`. Text: „… wenn vor Ablauf der Frist auf der Amtstafel … kundgemacht wird …“
   Kundmachung oder Feststellung am letzten Fristtag liegt vor Ablauf; das Modell gibt `.offen` (Begründung „Zählweise nicht geregelt“). Am letzten Tag ohne Feststellung steht auch `nochNicht` fest, das Beispiel 15. 4. 2026 zeigt `offen`. Für das Monatsende (31. 1. auf 30. 4.) hat § 32 Abs 2 AVG eine Regel; das „Die Gesetze sagen nicht“ sollte sie nennen.
8. **Klasse 2.** `ausgang`, Reihenfolge. `zulassung = .offen` und `kundm`/`fest = .offen` werden vor `untersagung = .ja` und vor `kundm = .ja` (bei `zulassung`) ausgewertet: feststehende Ausschlüsse ergeben `offen` statt `nichtNachAbs3`. Außerdem ergibt `feststellung` vor Ablauf zusammen mit `untersagung := .ja` `erlaubtNachAbs3`; diese widersprüchliche Lage ist weder abgefangen noch als Lesart genannt.
9. **Klasse 2.** `beruehrtCovid`. Jede noch so späte Eingabe wird `offen`, sobald die Frist 2020 berührt (Kenntnis 1. 3. 2020, Geltendmachung 2029). Umgekehrt prüft `entschaedigungRechtzeitig` nur bis zum unverschobenen Ende: Kenntnis 21. 1. 2020, Ende Samstag 21. 3., verschoben auf 23. 3. (in der Hemmungszeit), am 24. 3. trotzdem `.nein`.
10. **Klasse 2.** Voraussetzungen fehlen oder sind nicht ausgewiesen. § 5 Abs 3: „unter Einhaltung der Bestimmungen des § 3 Abs. 1 und 2“ ist keine Eingabe, obwohl „Nicht modelliert“ sagt „nur als Eingabe in den Tatbestand“; § 5a fehlt im Ergebnis. K § 14 Abs 1 und 2, Bgld. § 14 Abs 1: „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der … Gerichte fallenden strafbaren Handlung bildet“ fehlt in `hoechststrafeCent`, Fragen und Annahmen. K § 12 Abs 1 und Bgld. § 11 Abs 1 (Anspruchsvoraussetzungen, Zustimmung) sowie K § 14 Abs 4 und 5 stehen nicht unter „Nicht modelliert“. Bei `hinderung` lässt der Docstring „ohne sein Verschulden“ weg.
11. **Klasse 2.** `Fragen/GentechnikVorsorge.lean`. `frage_kaernten_ausbringen_nach_frist` sagt „vor dem 15. April … kundgemacht“; „vor Ablauf der Frist“ schließt den 15. April ein. `frage_kaernten_anzeige_zu_spaet` behauptet „das ist eine Verwaltungsübertretung“; der Satz beweist nur die Verspätung. Lit b lautet „die beabsichtigte Nutzung … nicht drei Monate vorher anzeigt“ (wer die Nutzung verschiebt, ist damit nicht erfasst) und steht unter dem Gerichtsvorbehalt.
12. **Klasse 3.** `Fristen.lean`, Kopf: Der Satz „ob die Verschiebung nach § 33 Abs 2 AVG oder § 903 ABGB gilt, lesen die Landesmodule nicht“ ist unverständlich. `KGtVG` Befund „Schweigen … ist kein Verbot und kein Recht zugleich“ ebenso.
13. **Klasse 3.** `BgldGtVG` „Nicht modelliert“ nennt „§ 14 Abs 3 bis 5“; § 14 hat nur vier Absätze. `verdoppelung_nur_mit_erschwerung` und `erhoehung_nur_mit_erschwerung` zeigen „nur“ bloß an zwei Werten, ohne den Fall `wiederholt = .ja`.

## Schritt 1: eigene Antworten

* Drei Monate rückwärts: gleicher Tag drei Monate davor, fehlt er, der Monatsletzte (Lesart). Am Wochenende offen, ob der vorangehende Werktag gilt; der folgende Montag ist zu spät. Zwei Monate ab Kenntnis oder Kennenmüssen; am Wochenende nach § 33 Abs 2 AVG verschoben (bei materieller Frist fraglich); unverschuldetes Hindernis wahrt den Anspruch.
* § 5 Abs 3: vor Ablauf ohne Feststellung noch nicht; nach Feststellung oder Ablauf ja (bei Zulassung und § 3); Untersagung oder Kundmachung vor Ablauf, auch am letzten Tag: nein; Frist ab vollständiger Anzeige, Wochenende verschiebt.
* Strafen: K Abs 1 lit a bis e 30 000 Euro, Versuch außer lit b; Abs 2 3 630 bzw. 7 260 Euro, kein Versuch. Bgld. Z 1 bis 5 20 000 bzw. 40 000 Euro, Versuch außer Z 4. Diese Werte stimmen mit dem Modell überein. Die zitierten Wortlaute in den Docstrings stimmen ebenfalls.

## Offene Punkte

* Ob die Anzeige- und Geltendmachungsfrist verfahrens- oder materiellrechtlich ist (§ 33 Abs 2 AVG), ist nicht entschieden; Rechtsprechung wurde in diesem Review nicht gesucht.
* COVID-19-VwBG (Befunde 5 und 9) und § 32 Abs 2 AVG vor der Korrektur im RIS nachlesen.
* Frühere Fassungen und die Fassungsdaten von Bgld. § 4 Abs 2 wurden nicht nachgeprüft.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Docstring `anzeigeRechtzeitig`, Montag) | Docstring neu gefasst; Montag nach einem freien Ende ist `nein`, das Beispiel prüft das |
| 2 (Verfahren ohne Verschiebung) | `Verfahren.spaet` über `spaetesEnde` mit `Regel.zivilrecht` als Lesart; Kundmachung am spätesten Tag `offen` (Beispiel 2027) |
| 3 (Feststellung vor Einlangen und vor heute) | Feststellung oder Kundmachung vor dem Einlangen `offen`, nach dem heutigen Tag `nein` (Beispiel) |
| 4 (Klemmung zu weit) | Klemmung `offen` nur bis zum überlaufenden Tag `alt`; 30. Mai ist `nein` (Beispiel) |
| 5 (COVID bei § 5 Abs 3) | `beruehrtCovid` bei `nachFrist = ja` im Verfahren; Entschädigung mit sieben Tagen Puffer |
| 6 (Behörde, Samstag) | `rueckwaertsBehoerde` für die Anzeige; Samstag und Sonntag sind freie Tage |
| 7 (letzter Fristtag) | Befund bleibt als Lesart; § 32 Abs 2 AVG als offener Punkt in PR.md |
| 8 (Reihenfolge, Widerspruch) | Untersagung vor Feststellung; Widerspruch Feststellung vor Einlangen `offen` |
| 9 (COVID bei Entschädigung) | Puffer von sieben Tagen nach dem Ende; späte Eingaben ohne Berührung bleiben `nein` |
| 10 (Voraussetzungen) | Unter „Nicht modelliert“ ergänzt: § 3 als Eingabe, § 12 Abs 1, § 14 Abs 1 Satz 1, § 14 Abs 4 und 5 |
| 11 (Fragen) | „bis zum 14. April“, „kommt … in Betracht“ |
| 12 (unverständlicher Satz) | Umformuliert |
| 13 (§ 14 Abs 3 bis 5) | Auf Abs 3 und 4 korrigiert |
