# Review vor dem PR: Kärntner Wildschadensfondsgesetz, Steiermärkisches Berufsjägerprüfungsgesetz, Fragen

Gegenstand: `AustrianLawLean/KrntWSFG/Fonds.lean` (W), `AustrianLawLean/StmkBJPG/Zulassung.lean` (B),
`AustrianLawLean/Fragen/BerufsjaegerWildschaden.lean` (F). Vorgehen nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus den
Normtexten, Fragen und Signaturen, dann Vergleich mit dem Modell. Gelesen wurden auch die Berufsjägerprüfungs-Verordnung (Gesetzesnummer 20000927), das
Prüfblatt und das frühere Review `2026-12-31-jagd-besondere-rest-ktn-stmk.md`. Kein Lean-Build.

## Klasse 1 (verdrehte Ungleichung oder Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zu Rechtstext oder Verordnung)

### 1. W `unterstuetzung`: § 4 Abs 3 kommt erst nach dem Objektausschluss des Abs 1
§ 4 Abs 3: „Abweichend von Abs. 1 und 2 dürfen die Richtlinien vorsehen …“. Die Beschränkung auf Boden, Tiere und Fische steht in Abs 1, von dem die
Richtlinien also abweichen dürfen. Das Modell prüft `objekt = .anderesVermoegen` vor `ursache = .andereGeschonteArt`.
Gegenbeispiel: `unterstuetzung { beispielFall with ursache := .andereGeschonteArt, objekt := .anderesVermoegen }` ergibt `keineUnterstuetzung`, richtig ist
`offen`. Die Erledigung zu Fund 8 des früheren Reviews („steht vor den Ausschlüssen“) stimmt für diesen Ausschluss nicht.
Fix: die beiden Zeilen tauschen (`andereGeschonteArt` vor `objekt`), Beispiel mit `.offen` ergänzen, Docstring zur Reihenfolge nachziehen.

### 2. W `unterstuetzung`: Drittleistung über dem Schaden ergibt `offen`
§ 4 Abs 2 Z 6: jede Entschädigung von dritter Seite „ist vom ermittelten Schadensbetrag abzuziehen“. Übersteigt sie den Schaden, bleibt nichts abzudecken.
Das Modell gibt bei Gleichheit `hoechstens 0`, bei einem Cent mehr `offen`: Wer mehr bekommen hat, steht nach dem Modell besser da als wer genau den
Schaden bekommen hat. Ob der Überschuss zurückzuzahlen ist, ist eine andere Frage als die nach der Unterstützung.
Fix: letzter Zweig `else .hoechstens (f.schadenCent - f.drittleistungCent)` ohne die Fallunterscheidung; Beispiel mit 200 000 Cent auf `.hoechstens 0`;
den Punkt „Überschuss der Drittleistungen“ im Dateikopf anpassen.

### 3. W `fristgerecht`: ein verspäteter Antrag ist nie verspätet
Jeder Eingang nach dem rechnerischen Ende ergibt `offen`, auch Jahre später. Offen ist höchstens die Verschiebung auf den nächsten Werktag; danach steht
die Verspätung fest (AGENTS.md 3.2: feststehend schlägt offen; Fristende über die Bausteine mit Kalender).
Gegenbeispiel: `fristgerecht ⟨2026, 6, 1⟩ ⟨2029, 6, 1⟩ (some 7)` ergibt `offen`. Der 8. Juni 2026 ist ein Montag, der 9. Juni ist sicher zu spät.
Fix: `some n => Fristende.rechtzeitigMitOderOhneVerschiebung (kenntnis.plusTage n) eingang` (Modul `Grundlagen.Fristende`, Namensraum dort prüfen);
das Beispiel mit dem 9. Juni wird `nein`, ein Grenzfall mit Fristende am Samstag bleibt `offen`. Kopf und Docstring nachziehen.

### 4. F `frage_stmk_zulassung`, `frage_stmk_gebuehr`; B „Nicht modelliert“: die Verordnung fehlt
Die Berufsjägerprüfungs-Verordnung steht im RIS und gilt.
* § 1 Abs 1: schriftliches Gesuch „jeweils bis 1. Juni des Jahres, in dem die Prüfung abgelegt werden soll“, mit Beilagen (unter anderem
  Strafregisterauszug, Staatsbürgerschaftsnachweis, Erste-Hilfe-Kurs). § 4 Abs 2: Wiederholung nur einmal, frühestens nach einem Jahr.
  Die Frage nach der Zulassung am 31. Dezember 2026 wird mit „Dürfen Sie zur Prüfung? Ja.“ beantwortet; die Gesuchsfrist für 2026 ist da längst vorbei.
  Fix: fragen, ob die Voraussetzungen des § 2 des Gesetzes erfüllt sind, und in der Antwort Gesuch, Beilagen und Wiederholungsgrenze als nicht
  modelliert nennen.
* § 6 Abs 1: „Die Prüfungstaxe beträgt 15 €.“ Die Antwort sagt, die Verordnung sei nicht gelesen. Fix: Betrag mit Fundstelle nennen, ebenso im Kopf von B.
* B sagt, die Frist zwischen Einreichung und Prüfung stehe nicht im Gesetz, ohne die Gesuchsfrist der Verordnung zu nennen. Fix: unter
  „Nicht modelliert“ die Verordnung mit §§ 1 und 4 führen. Sie ist nicht „überwiegend Prüfungsstoff“; die PR-Beschreibung darf das nicht sagen.

### 5. W `Fall`, `unterstuetzung`: § 3 („unmittelbar“, „natürliche oder juristische Personen“) fehlt
§ 3 richtet die Unterstützung an Personen, die „unmittelbar Schäden erlitten haben“. `Fall` hat dafür kein Feld, der Kopf nennt § 3 weder unter den
Annahmen noch unter „Nicht modelliert“. Ein bloß mittelbarer Schaden erhält `hoechstens`. Das Prüfblatt führt § 3 als modelliert („Geschädigte als
Eingabe“); eine solche Eingabe gibt es nicht.
Fix: Feld `unmittelbar : Wertung.Wertung` (`nein` führt zu `keineUnterstuetzung`, `offen` zu `offen`), § 3 im Kopf und in `stand/` führen; Beispiele und
`frage_ktn_*` um das Argument ergänzen. Für `andereGeschonteArt` bleibt es bei `offen`.

## Klasse 3 (überzogen oder unvollständig)

### 6. W: § 4 Abs 2 Z 3 fehlt
Die Feststellung von Ursache, Art, Ausmaß und Begleitumständen „unter Mitwirkung des Geschädigten“ ist einer der Grundsätze, denen entsprochen werden
muss. `feststellbar` bildet nur den zweiten Teil der Z 2 ab. Fix: als Eingabe führen oder unter „Nicht modelliert“ nennen.

### 7. F `frage_ktn_wolf_meldung`: „gibt es höchstens“ liest sich wie ein Anspruch
§ 4 Abs 4: kein Rechtsanspruch. Außerdem setzt der Satz Finanzierung und fehlenden Vorsatz still voraus. Fix: „… kann der Fonds höchstens … leisten;
ein Rechtsanspruch besteht nicht (§ 4 Abs 4).“

### 8. W `beschluss`: unmögliche Eingaben liefern einen Beschluss
`beschluss true 2 10 0 false = .ja` (drei Anwesende, zehn Stimmen); auch `vorsitzJa = true` bei `ja = 0` wird angenommen. AGENTS.md 3.2 verlangt, solche
Eingaben abzufangen. Fix: eigener Ausgang für `weitereAnwesend + 1 < ja + nein`, oder die Annahme im Docstring ausdrücklich nennen.

### 9. Prüfblatt, „ohne Wirkung“: drei Stellen nachgeprüft
* K-WSFG § 7: nicht ganz richtig. Abs 3 setzt eine Mindestfrist von einem Monat für Vorschläge mit Rechtsfolge (Bestellung ohne Vorschlag,
  Vollständigkeit des Kuratoriums); Abs 1 begrenzt die Zahl der Stimmberechtigten (Bezug zu Fund 8).
* K-WSFG § 13: Abs 5 (Ausgaben ohne Voranschlag je Monat höchstens ein Zwölftel) ist eine Rechenregel und steht in keiner der beiden Listen unter
  „Nicht modelliert“; Abs 6 enthält die Frist 30. April.
* Stmk. BJPG § 3: Abs 1 („mindestens einmal jährlich“) ist im Kopf zitiert, aber weder modelliert noch unter „Nicht modelliert“; Abs 2 ist
  Organisation, einverstanden.
Fix: diese Stellen unter „Nicht modelliert“ nennen. Ebenso § 8 Abs 1 erster Satz K-WSFG (mindestens zwei Sitzungen jährlich, wer verlangen darf).

## Klasse 4 (Kleinigkeiten)

10. B Kopf „§ 2 Schlussteil“ und erster Befund „(Schlussteil)“: Der RIS-Text hat dort keinen Schlussteil und keine solche Markierung. Die Häufung folgt
    aus „folgende Voraussetzungen erfüllen“ und dem „und“ nach Z 3. Fix: den Aufzählungspunkt und das Klammerwort streichen.
11. W Befunde: „Anspruch“ ist ein eigenes Wort, also ‚Anspruch‘ (Hausstil).
12. W Kopf: „Die Abschnitte § 1 und § 4“ sollte „Die Paragraphen“ heißen. `stand/` führt BJPG §§ 1, 3, 6 und K-WSFG §§ 13, 19 mit diesen Dateien,
    obwohl keine Deklaration sie abbildet; die Beschreibung des Beitrags sollte das nicht als formalisiert aufzählen.
13. Beide Module haben keine Zeile `-- Modultabelle:`. In B sind beide Sätze ausgewiesen; ein nicht-trivialer Satz fehlt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, 2, 3 | Behoben in `unterstuetzung` und `fristgerecht`, mit Beispielen. |
| 4 | Frage auf § 2 eingeschränkt; Verordnung unter „Nicht modelliert“ mit Gesuchsfrist, Wiederholung und Taxe; Antwort zur Gebühr ergänzt. |
| 5 | Behoben: Eingabe `unmittelbar` (§ 3). |
| 6, 9 | Unter „Nicht modelliert“ genannt. |
| 7 | Antwort nennt § 4 Abs 4. |
| 8 | Behoben: `eingabeWiderspruechlich`. |
| 10, 11, 12, 13 | Behoben. |
