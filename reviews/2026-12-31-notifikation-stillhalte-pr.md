# Review: Stillhaltefristen Bgld. und Stmk. Notifikationsgesetz (Gegenprüfung vor dem PR, nur gelesen)

Keine Rechtsauskunft. Nicht gebaut, keine Abfragen an das RIS; Grundlage sind die Gesetzestexte im Zwischenspeicher
(`LBG40018752`, `LST40020996`, `LST40020997`) und die Gesamtfassungen beider Gesetze.
B = `AustrianLawLean/BgldNotifG/Stillhaltefrist.lean`, S = `AustrianLawLean/StmkNotifG/Stillhaltefrist.lean`,
F = `AustrianLawLean/Fragen/Notifikation.lean`.

Eigene Rechnung (vor dem Lesen des Modells): Die Dauern 3/4/4/6/12/18 (Bgld) und 3/4/6/12/18/4 (Stmk) stimmen. Die Grenztage
14./15./16. 4. 2027, 15./16./18./19. 5. 2027 (Pfingstmontag 17. 5.) und 14./15. 7. 2027 passen. Die Antworten der Fragen 1, 2
und 5 ebenso. Die Kopf-Zitate stimmen mit dem Wortlaut überein. §§ 9 und 10 Stmk enthalten keine Übergangsregel.

## Klasse 1 (falsches Ergebnis)

1. **B und S `vorzeitigesEnde` / `endenBereich`: Die verbleibende Dreimonatsfrist wird nicht verschoben.** Greift die Untergrenze
   `eingang.plusMonate 3`, ist das Ergebnis `(v, v)`, also ohne die Verschiebungs-Lesart. Diese Frist ist aber die Grundfrist,
   die das Modell sonst verschiebt. Beispiel: Eingang 15. 2. 2027, `.kommissionAbsicht`, Verzicht 1. 3. 2027, Tag 16. 5. 2027.
   Das Modell gibt `ja`. Ohne jede Absicht der Kommission (`beispielSamstagPfingsten`) gibt es am selben Tag `offen`.
   Vorschlag: Liegt `v` vor dem Dreimonatsende, das Paar `(d3, fristendeAvg33 d3)` liefern; dazu ein Beispiel.
2. **B und S: Nach einem vorzeitigen Ende entfällt eine gleichzeitig laufende Stellungnahme-Frist.** `Ausloeser` trägt nur einen
   Grund. § 4 Abs 3 Bgld beendet nur „Die Fristen nach Abs. 2 Z 4 und 5“, § 5 Abs 3 Stmk nur Z 2 lit b und c. Die Fristen nach
   einer ausführlichen Stellungnahme (6 bzw. 4 Monate) laufen weiter. Beispiel: `beispielVorzeitig` mit Stellungnahme zum
   Warenverkehr: Modell am 2. 6. 2027 `ja`, nach dem Text `nein` bis 15. 7. 2027. B nennt das unter „Offen“ und lässt die Funktion
   trotzdem `ja` antworten; **S nennt es gar nicht**. Vorschlag: die Stellungnahme als eigenes Pflichtfeld führen und das Maximum
   nehmen. Mindestens: in beiden Köpfen und in den Docstrings von `erlassenZulaessig` / `beschlussZulaessig` als Annahme
   „keine Stellungnahme neben Z 4/5“ nennen.
3. **B und S, `ausnahme = .offen` mit `andereFrist`: `offen`, obwohl `nein` feststeht.** Liegt `tag` vor `andereFrist`, ist das
   Ergebnis bei `.ja` und bei `.nein` jeweils `nein`, bei `.offen` aber `offen` (`if p = .ja then .ja else .offen`).
   Vorschlag: im Zweig `.offen` zuerst `andereFrist` prüfen (`tag < a` gibt `nein`); ein Beispiel dazu (bisher hat
   `andereFrist` in keinem Modul ein Beispiel mit `some`).

## Klasse 2 (falsche oder zu weite Aussage)

4. **B und S `## Befunde`, „Keine Ausnahme heißt nicht ‚erlaubt‘“:** „Wer die Ausnahme nach Abs 4 nicht kennt, bekommt `offen`
   statt `ja`“ (B) und „`ausnahme := .offen` gibt `offen`, nicht `ja`“ (S) sind falsch: Nach Fristablauf gibt `.offen` `ja`.
   Richtig: „vor und am Ende der Frist“.
5. **B und S `## Befunde`, „Nein nur vor …, ja nur nach …“:** Die genannten Sätze (`…_ja_nur_nach_spaetem_ende`,
   `…_nein_nur_vor_fruehestem_ende`) handeln nur vom Helfer `erlassVorEnde` / `beschlussVorEnde`. Der Zusatz in B, ein Erlass
   nach dem spätesten Ende sei „immer“ zulässig, gilt für `erlassenZulaessig` nicht: Bei einem Eingang vor `geltungsbeginn`
   kommt `offen`. Und `ausnahme = .ja` gibt `ja` auch vor dem Ende. Die Prosa auf den Helfer beschränken.
6. **F `frage_bgld_vorzeitig`:** Die Frage nennt weder den Eingang (15. 1. 2027) noch den Verlängerungsgrund. Bei einem Eingang
   am 1. 5. 2027 wäre die Antwort `nein`. Sie sagt auch nicht, dass keine ausführliche Stellungnahme vorliegt (sonst `nein` bis
   15. 7. 2027, Fund 2). Beides in die Frage schreiben.
7. **F `frage_stmk_warenstellungnahme`:** „eine ausführliche Stellungnahme … ist eingegangen“ ohne „innerhalb der
   Dreimonatsfrist“. Nur dann verlängert sich die Frist (§ 5 Abs 1 Z 2 lit a); sonst wäre die Antwort am 14. 7. `ja`.
8. **S Kopf und Modultabelle, „§ 5 Abs 1 bis 5 modelliert“:** § 5 Abs 2 steht selbst unter „Nicht modelliert“.
   Richtig: Abs 1, 3, 4 (nur als Eingabe) und 5. Das auch in `site/module.md` über die Kopfzeile nachziehen.
9. **S Lesart „Freiwillige Vereinbarung“, „den Verlängerungsgrund `vereinbarung` und keinen anderen“:** Die Art des Entwurfs ist
   kein Feld. `Lage` lässt für eine Vereinbarung auch `.kommissionAbsicht` zu; Abs 5 wird nicht erzwungen (B sagt das zu Abs 6
   richtig: „Eingabe, nicht erzwungen“). Ebenso formulieren.

## Klasse 3/4 (klein)

10. S, Docstring `Ausloeser.kommissionAbsicht`: Es fehlt die zweite Alternative der lit b (Gegenstand eines schon vorgelegten
    Vorschlags). B, derselbe Konstruktor: lit a gilt nur für technische Spezifikationen und sonstige Vorschriften.
11. S nennt die Annahme „Entwurf ist notifikationspflichtig“ nicht (§ 3 Abs 6 Stmk nimmt Fälle aus); B nennt sie.
    Die Ausnahmen der Anwendung ändern Ergebnisse, „keine Frist“ allein trägt nicht.
12. S: „§ 2 Z 4 lit b“ übernimmt den Wortlaut des § 5, § 2 Z 4 lit b ist aber die „elektronisch erbrachte Dienstleistung“;
    die freiwillige Vereinbarung steht in § 2 Z 6 (Schlussteil, lit b), ebenso § 5 Abs 4 Z 3 („lit. c“). Im Kopf vermerken
    (mutmaßlicher Verweisfehler, AGENTS.md 8a).
13. S, Docstring `Lage.andereFrist`: Satz verstümmelt („keine Vorschrift die Eingabe ersetzt sie“).
14. B, Abschnitt Geltungsbeginn: § 9 Abs 3 nennt „§ 4 Abs. 3 Z 1 und 3“, der Kopf nur Z 1.

## Drei „ohne Wirkung“-Einträge des Prüfblatts nachgelesen

* Stmk § 7 (sonstige Notifikationspflichten) und Bgld § 8 (Kundmachung, Wortlaut): keine Frist, ohne Befund.
* Bgld § 1: Abs 2 und 3 nehmen Angelegenheiten vom Gesetz aus und ändern damit das Ergebnis. B führt das unter „Offen“ als
  Voraussetzung der Eingabe; die Einstufung „no effect“ im Prüfblatt ist dafür zu knapp (vgl. Fund 11).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: Die Grundfrist samt Lesart zur Verschiebung bleibt neben dem vorzeitigen Ende bestehen (`endenBereich`), Beispiele `beispielFruehVerzichtet`. |
| 2 | Behoben: Pflichtfeld `stellungnahme`; das spätere Ende zählt, Beispiele in beiden Modulen. |
| 3 | Behoben: Bei offener Ausnahme gilt `nein`, solange eine andere Frist läuft; Beispiele. |
| 4, 5 | Befunde neu gefasst: Ausnahme nur bis zum Fristende offen; die Sätze sprechen nur vom Vergleich mit den Enden. |
| 6, 7 | Fragen ergänzt (Eingang, Verlängerungsgrund, keine Stellungnahme; Stellungnahme innerhalb von drei Monaten). |
| 8 | Kopf und Modultabelle: § 5 Abs 1, 3, 4 (Eingabe) und 5. |
| 9 | Als Eingabe, nicht erzwungen, ausgewiesen. |
| 10, 11, 12, 13, 14 | Docstrings und Köpfe berichtigt; der Verweis auf § 2 Z 4 lit b ist im Kopf vermerkt (keine eigene Fehlerseite, Fassungsgeschichte nicht geprüft). |
