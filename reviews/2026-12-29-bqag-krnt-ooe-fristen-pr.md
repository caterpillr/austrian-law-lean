# Review: Fristen K-BQAG und Oö. BQAG, zweite, unabhängige Prüfung (29. 12. 2026)

Geprüft: `KBQAG/Fristen.lean`, `OoeBQAG/Fristen.lean`, `Fragen/BerufsanerkennungKrntOoe.lean` gegen die RIS-Texte (geltende
Fassungen, K-BQAG §§ 12, 12a, 16, 16a zusätzlich frühere Fassungen). Eigene Antworten zuerst, Modell danach, die erste Review zuletzt.
Nicht gebaut; die vorgeschlagenen Änderungen sind nicht übersetzt.

**Ergebnis:** kein Befund der Klasse 1. Die Fristlängen, Fristbeginne und Grenztage der Fragen und Beispiele stimmen (15. 5., 23. 3.,
10. 4., 10. 3., 24. 4./25. 4., 8. 5. 2026). Sechs Befunde der Klasse 2, vier der Klasse 3, ein Sammelbefund der Klasse 4.

## Klasse 2

1. **`pruefungEntschieden` (beide Länder), Zweig `| _`: ohne Werktagsverschiebung.** Mit `.ja`/`.offen` wird nur gegen
   `b.plusMonate 1` verglichen. Beispiel: `b` = 10. 4. 2026, Monatsende Sonntag, 10. 5. Am Montag, 11. 5., liefert `.nein` `ja`,
   `.offen` aber `offen`, obwohl die Antwort in jedem Fall `ja` ist; eine längere Frist macht die Antwort also schwächer. Die erste
   Review hat das als „bewusst konservativ“ im Docstring erledigt; dort steht das nicht.
   Behebung: `| _ => rechtzeitigEntschieden b tag 1 true` (genau diese Regel). Beispiel dazu:
   `pruefungEntschieden ⟨2026,4,10⟩ ⟨2026,4,10⟩ ⟨2026,5,11⟩ .offen = some .ja`, möglichst auch der Satz
   „`… .nein = some .ja` → `… s = some .ja` für jedes `s`“.
2. **Eingabe `schwierigkeiten`: Voraussetzung Mitteilung fehlt.** Die längere Frist setzt voraus, dass die Schwierigkeiten
   „innerhalb dieser Monatsfrist mit einer Begründung mitzuteilen“ waren und mitgeteilt wurden (K § 17 Abs 1 lit a: „verlängerten
   Frist“). Der Kopf in `OoeBQAG` und die Docstrings beschreiben die Eingabe als Tatsache des Vorliegens; die Frage
   `frage_ooe_pruefung` sagt dagegen „mitgeteilt“. Behebung: Eingabe überall als „innerhalb des Monats mit Begründung mitgeteilt“
   definieren (`nein` = keine solche Mitteilung). Der Docstring in `KBQAG` („Sind wegen besonderer Schwierigkeiten die Überprüfung
   innerhalb eines Monats und die Mitteilung nicht möglich“) gibt den Wortlaut falsch wieder und enthält die Markierung
   „[Schlussteil zu allen Punkten davor]“, die nicht im Gesetz steht.
3. **K § 16 Abs 5 fehlt ganz.** „Diese Entscheidung ist innerhalb eines Monats nach der Entscheidung gemäß § 3 Abs. 1 Z 2 lit. a zu
   erlassen“: eine Behördenfrist, weder gerechnet noch unter „Nicht modelliert“ (dort „§ 16 Abs 1, 2 und 4“). Behebung: aufnehmen;
   dabei vermerken, dass der Verweis ins Leere geht (gemeint wohl Abs 3 Z 2 lit a, vgl. Oö. § 15 Abs 4).
4. **Falsche Aussagen „keine Frist“.** K nennt „§ 4a bis § 4e … keine Frist, die hier gerechnet wird, oder eine Eingabe“; § 4a
   Abs 4 hat zwei Wochen, § 4b Abs 3 eine Woche (Empfangsbestätigung). Oö. nennt „§§ 17 bis 19 … keine Frist“; § 17 Abs 4 hat zwei
   Wochen, § 18 Abs 3 eine Woche. Die erste Review (Befund 11) gilt als erledigt, die Zeilen stehen unverändert. Ebenso steht in
   `OoeBQAG` die IMI-Warnung weiter bei „§ 14 und § 13“, und die Begründung zu § 15 Abs 4 ist unverständlich und falsch: Die
   Monatsfrist läuft ab der Entscheidung nach Abs 2 Z 2 lit a, ein Tag der Eignungsprüfung ist dafür nicht nötig.
   Behebung: die vier Fristen als „nicht gerechnet“ nennen; § 15 Abs 4: „ein Monat nach der Entscheidung nach Abs 2 Z 2 lit a, nicht
   gerechnet“.
5. **Kopf beider Module: Frühjahr 2020.** „Ein Ende in diesem Zeitraum oder davor ist bis zum verlängerten Ende `offen`“ ist falsch:
   `beruehrt2020` verlangt, dass das Ende nicht vor dem 22. März liegt. Behebung: „Eine Frist, die den Zeitraum vom 22. März bis
   30. April 2020 berührt, ist bis zum verlängerten Ende `offen`.“
6. **Umfang des Ausweises für Dienstleistungen.** § 16a Abs 1 / § 21 Abs 1 gelten nur für Niedergelassene, die außerhalb des Landes
   leisten wollen, und nicht für Tätigkeiten nach § 16 Abs 1 / § 15 Abs 1 (dort gilt § 12a / § 20 sinngemäß); außerdem braucht es
   den Durchführungsrechtsakt (§ 4a Abs 1 / § 17 Abs 1). `OoeBQAG.ausweisDienstleistung` und der Oö.-Kopf nennen nichts davon, K den
   Ausschluss nur halb, die Frage `frage_krnt_ausweis_dienstleistung` gar nicht. K nennt § 16a Abs 7 auch nicht unter „Nicht
   modelliert“. Behebung: je ein Satz in beiden Docstrings und in der Frage („für Ihren Beruf gibt es den Europäischen Berufsausweis,
   und er berührt nicht Gesundheit oder Sicherheit“); K: Abs 7 aufnehmen.

## Klasse 3

7. **K „Geltungsbeginn“.** „Die Fristen haben in allen Fassungen … denselben Wortlaut gehabt“ und „Die Fassung vom 1. März 2009 ist
   nicht gelesen“: § 16 Abs 3 lautete 2009 anders (Mitteilung mit „Zeitplan“, Entscheidung „innerhalb von zwei Monaten ab Eingang der
   vollständigen Unterlagen“, LKT40005320). Behebung: Satz auf §§ 12, 12a, 16a beschränken; bei § 16: „andere Fassung bis 17. Jänner
   2016, nicht gerechnet“ (auch Docstring `inkraftPruefung`).
8. **Fiktion bei versäumter Eignungsprüfung.** `ausweisNiederlassungFiktiv` sagt bei rechtzeitiger Entscheidung `nein`, obwohl der
   Ausweis nach § 12a Abs 5 / § 20 Abs 5 auch bei nicht rechtzeitiger Eignungsprüfung als ausgestellt gilt. Der Docstring schränkt auf
   „weil die Frist ohne Entscheidung abgelaufen ist“ ein; besser dort ausdrücklich: „`nein` heißt nicht, dass er nicht aus dem zweiten
   Grund als ausgestellt gilt“. Die Begründung „keine Frist der Behörde im Verfahren“ (K) trägt nicht: § 7 Abs 6 verpflichtet die
   Behörde. In `OoeBQAG` fehlt der Hinweis bei Abs 5.
9. **Oö. § 20 Abs 1 verweist auf § 17 Abs 4 Z 1**, das in Oö. die Dienstleistung ist (Niederlassung: Z 2; § 21 Abs 7 zitiert Z 1
   richtig als Dienstleistung). Ein Kandidat für die Fehlerseite (AGENTS 8a), wie auch Befund 3. Der Klammerzusatz im Kopf
   „(Dienstleistung, § 17 Abs 2)“ führt irre: Z 1 ist die Dienstleistung in einem anderen Mitgliedstaat nach § 15 Abs 1.
10. **Mindestumfang (AGENTS).** Beide Module haben nur Beispiele und zwei entfaltende Sätze, keinen nicht-trivialen Satz (siehe den
    Vorschlag in Befund 1). Keine Zeile auf der Übersicht „Fristen“ (etwa vier Monate Anerkennung, ein Monat Bestätigung).

## Klasse 4

11. K-Kopf zählt § 12a Abs 1 nicht als modelliert (Modultabelle ebenso), `dokumentenpruefung` hat in K kein Beispiel. Die
    Überschrift „Ausstellung ist Zugang oder Eingang“ und der Punkt „§ 12 Abs 1 … ist modelliert, die Bestätigung selbst nicht“ sind
    unverständlich. Docstring von `ooe_zweite_verlaengerung_ohne_grund` sagt „nach dem Stichtag“, der Satz gilt immer. Die Module
    begründen das `offen` an Karfreitag und 24. Dezember nicht (§ 33 Abs 2 AVG nennt beide; offen ist es wegen Art 5 EuFrÜb, so in
    `Berufsanerkennung`).

## Ohne Befund

- Zitate in Köpfen und Docstrings gegen die Gesetzestexte: wörtlich (bis auf die Markierung in Befund 2).
- Sätze gegen Docstrings: die Aussagen der Fragen und Beispiele entsprechen den Sätzen.
- Frühere Fassungen K § 12 (2009), § 12a und § 16a (2016): gleiche Fristen.
- Als „ohne Wirkung“ geführt, stichprobenweise geprüft: § 903 ABGB (Behördenfristen), VStG (keine Strafe gerechnet), K §§ 23 bis 27
  und Oö. §§ 27 bis 31 (keine Frist gefunden).
- Judikatur: Abfrage VwGH-Rechtssätze „Berufsqualifikation Europäischer Berufsausweis“: 0 Treffer.

## Erledigung

Geprüft gegen den Arbeitsstand am 29. 12. 2026, ohne Lean-Build und ohne RIS-Zugriff.

| Fund | Stand | Wo / Grund |
|---|---|---|
| 1 | behoben | `pruefungEntschieden` rechnet bei `ja`/`offen` mit `rechtzeitigEntschieden`; `krnt_`/`ooe_pruefung_schwierigkeiten_nie_strenger` |
| 2 | behoben | Eingabe als „mitgeteilt“ definiert (Docstring K, Kopf Oö), Markierung entfernt |
| 3 | behoben | § 16 Abs 5 mit dem Verweis ins Leere unter „Nicht modelliert“ (K) |
| 4 | behoben | vier Fristen als nicht gerechnet genannt, § 15 Abs 4 neu begründet, IMI-Warnung bei § 26 |
| 5 | behoben | Köpfe: Frist, die den Zeitraum berührt, ist `offen` |
| 6 | teilweise | Docstrings beider `ausweisDienstleistung` und K Abs 7 ergänzt; `frage_krnt_ausweis_dienstleistung` nennt den Ausschluss der Tätigkeiten nach § 16 Abs 1 nicht |
| 7 | behoben | K „Geltungsbeginn“ und Docstring `inkraftPruefung` |
| 8 | behoben | Docstrings `ausweisNiederlassungFiktiv`; § 7 Abs 6 als nicht gerechnete Frist genannt |
| 9 | teilweise | Verweis in Oö „Nicht modelliert“ festgehalten; keine Seite in `site/fehler/` |
| 10 | teilweise | nicht-triviale Sätze vorhanden; keine Zeile auf der Übersicht „Fristen“ |
| 11 | behoben | Kopf, Überschrift „Zugang oder Eingang“, Docstring `ooe_zweite_verlaengerung_ohne_grund`, Karfreitag begründet |
