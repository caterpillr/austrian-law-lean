# Review: Gemeinde-Vertragsbedienstete Steiermark und Salzburg, Urlaub und Ende des Dienstverhältnisses (26. 12. 2026)

Geprüft: `StmkGVBG/{Verbrauch,Aufloesung}.lean`, `SbgGVBG/{Verbrauch,Aufloesung}.lean`, die geänderten Köpfe der Nachbarmodule und
`Fragen/GemeindedienstUrlaubAufloesung.lean`, gegen die zwischengespeicherten RIS-Texte. Antworten und Grenztage wurden vor dem Lesen
der Definitionen aus dem Gesetzestext bestimmt (einzelne Grenzbeispiele waren mit den Signaturen schon sichtbar). Ergänzend gelesen:
Stmk §§ 30b, 34, 41, 43, Sbg §§ 8, 129, 130. Wortlaut-Zitate (`tools/zitate.py`) der vier Module: OK. Keine Rechtsauskunft.

## Ergebnis

Keine verdrehte Ungleichung und keine falsche Rundungsrichtung. Die neun Antworten der Fragen stimmen mit dem Text überein. Zahlen,
Schwellen und die Ausschlüsse (§ 26g GVBG, § 45, § 114 Abs 3 und 5, § 116 Abs 2 Z 7, §§ 118, 119 Gem-VBG) stimmen. Offen sind die
folgenden Punkte.

## Klasse 2: Widerspruch zu Text oder Prosa

1. **`StmkGVBG.Aufloesung.sonderurlaubKind`, zwingende Erfordernisse.** § 30 Abs 4: „darf nur gewährt werden, wenn keine zwingenden
   dienstlichen Erfordernisse entgegenstehen“. Bei `.ja` gibt die Funktion `none`, also „weiß nicht“. Die Lesart im Kopf sagt, das
   Modell gebe `offen`; einen solchen Ausgang gibt es nicht, `none` steht auch für „vor 2015“. Dazu wird der zweite Halbsatz desselben
   Absatzes (angemessene Dauer) auf Abs 2 hart angewandt, der erste nicht.
   Vorschlag: `.ja` gibt `some 0`, nur `.offen` gibt `none`. Wer den Vorrang von Abs 2 offenlassen will, sagt im Kopf und im
   Doc-Kommentar „`none`“ und begründet, warum der zweite Halbsatz trotzdem gilt.
2. **`SbgGVBG.Verbrauch.bekanntgabeRechtzeitig`, Wochenende.** Die Frist ist zurückgerechnet. Der Kopf verschiebt „nicht“; nach den
   Kernlogik-Regeln (AGENTS.md) ist das eine offene Lesart, weder still verschoben noch still unverschoben. Beispiel: Urlaubstag
   17. 4. 2027, rechnerisch letzter Tag Sonntag, 17. 1. 2027; Bekanntgabe am Montag, 18. 1., ergibt sicher `.nein`.
   Vorschlag: zwischen beiden Lesarten `.offen` (`Fristfunktion.rueckwaerts` zum Vergleich, sie rückt nur nach vorne), oder die Lesart
   samt Gegenlesart im Doc-Kommentar nennen und mit einem Satz zeigen.
3. **Veralteter und verstümmelter Kopf in `StmkGVBG/Dienstverhaeltnis.lean`.** „Befunde“ und „Nicht modelliert“ sagen, die fehlende
   neue Probezeit (§ 8 Abs 4 Satz 6) sei nicht modelliert; `StmkGVBG.Aufloesung.neueProbezeit` modelliert sie. Der geänderte Absatz zu
   § 36 („die Zurechnung früherer Dienstzeiten nach § 24 Abs 10 und § 36 Abs 3 (Freizeit …) steht in …; die Zurechnung ist nicht
   modelliert“) ist kein richtiger Satz mehr; daneben steht „Ausnahme-Eingabe Eingabe“. Vorschlag: beide Stellen nachziehen.

## Klasse 3: Sichere Antwort oder Lücke, wo der Text offen lässt

4. **Monatsende, `brauchtGemeinderat` und `dienstmonat`.** Beginn 31. 3. 2027, Ende 30. 6. 2027 gibt `some true` („mehr als drei
   Monate“); nach § 902 Abs 2 ABGB ist auch „genau drei Monate“ vertretbar (ebenso 30. 11. 2027 bis 29. 2. 2028). Bei Dienstbeginn
   31. 3. zählt der 30. 4. schon als zweiter Monat (30 Stunden von 200: `some true`). `bekanntgabeRechtzeitig` antwortet im selben Fall
   `offen`. Vorschlag: auch hier offen bzw. `none` bei Klemmung, oder die Lesart mit Gegenlesart und Beispielsatz ausweisen.
5. **`bekanntgabeRechtzeitig`, letzter Tag.** 15. 1. für den 15. 4. ist sicher `.ja`. Nach der üblichen Rückrechnung müssen die drei
   Monate vor Beginn des Urlaubstags abgelaufen sein (Ende mit dem 14. 4.), letzter Tag wäre dann der 14. 1. „Spätestens drei Monate im
   Vorhinein“ entscheidet das nicht ausdrücklich. Vorschlag: den 15. 1. als `.offen` oder die Zählweise als Lesart nennen.
6. **`SbgGVBG.Verbrauch`, § 42 Abs 1 Satz 2** (Hälfte ungeteilt): im Kopf zitiert, aber weder modelliert noch unter „Nicht
   modelliert“; die Steiermark hat dafür `ungeteilt`. Vorschlag: ergänzen oder ausweisen.
7. **`anordnungZulaessig`, je Anordnung.** Die 80 Stunden werden je Anordnung geprüft; eine zweite Anordnung über 80 Stunden ergibt
   wieder `.ja`. Ob die Grenze je Jahr oder insgesamt gilt, ist offen. Die Lesart steht im Kopf, aber ohne Beispielsatz. Vorschlag:
   Eingabe `bereitsAngeordnet` mit `.offen`, sobald die Summe die Grenze übersteigt. (Die Lesart „Frist muss abgelaufen sein“ ist
   ausgewiesen; `.offen` statt `.nein` wäre vorsichtiger.)

## Klasse 4: Kleinere Unschärfen

8. `StmkGVBG.Verbrauch.Verhinderung.pflegeNotwendig`: § 26g Abs 7 verlangt die Pflege eines Angehörigen „gemäß § 30b Abs. 2 und 4“.
   Der Personenkreis steht weder im Feld noch als Annahme. Vorschlag: im Doc-Kommentar nennen.
9. `SbgGVBG.Verbrauch.bezugsverlust`: § 27 Abs 3 erfasst nur Abs 1 und 1a, nicht die amtsärztliche Untersuchung (Abs 2); in der
   Steiermark (§ 14 Abs 3) ist sie erfasst. Vorschlag: im Doc-Kommentar zu `pflichtVerletzt` sagen.
10. `StmkGVBG.Verbrauch.Verhinderung.pflichtenErfuellt`: Im Ausland verlangt § 26g Abs 5 eine Bescheinigung der Krankenanstalt. Sie
    gehört als Annahme zum Feld („Nicht modelliert“ nennt nur den Inhalt der Bestätigung).

## Prüfblatt

Als „ohne Einfluss“ geführte Stellen nachgelesen: Stmk § 34 (Zeitablauf), § 41 (Übergang 1962, Abs 5 betrifft nur damals laufende
Kündigungen), Sbg §§ 129 und 130 (auch § 130 Abs 32: keine Übergangsregel zu § 114 Abs 5): bestätigt. Abfrage wiederholt:
Entscheidungstexte Justiz ‚Gemeinde-Vertragsbedienstetengesetz Kündigung Salzburg‘, 3 Treffer (9ObA9/17i, 9ObA88/14b, 9ObA53/08x),
wie angegeben. 9ObA46/20k stützt, was der Kopf sagt.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `sonderurlaubKind`: bei feststehenden zwingenden Erfordernissen 0, bei offen `none`; Docstring, Lesart und Satz angepasst. |
| 2, 5 | `bekanntgabeRechtzeitig`: am rechnerisch letzten Tag offen; fällt er auf einen freien Tag, bis zum nächsten Werktag offen; Randtage im Satz. |
| 3 | Kopf von `StmkGVBG/Dienstverhaeltnis.lean` berichtigt. |
| 4 | `dienstmonat` und `brauchtGemeinderat` geben am geklemmten Monatsende `none`. |
| 6 | § 42 Abs 1 Satz 2 unter „Nicht modelliert“. |
| 7 | `anordnungZulaessig` hat die Eingabe `frueherAngeordnet`; liegt erst die Summe über der Grenze, offen. Die Lesart zum Fristablauf bleibt (im Kopf genannt). |
| 8 bis 10 | Docstrings ergänzt. |
