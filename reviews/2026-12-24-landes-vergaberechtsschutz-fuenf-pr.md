# Review: Vergaberechtsschutz der Länder (Kärnten, Salzburg, Vorarlberg, Burgenland, Steiermark), Nachprüfungs- und Entscheidungsfristen

Stand 24. Dezember 2026. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst blind aus den Fragen, Signaturen und Gesetzestexten
beantwortet, dann mit den Modulen verglichen. Rechtsprechung im RIS stichprobenweise nachgefragt. Kein neuer Build.

Die blinden Antworten zu den Fragen 2, 5 und 6 und die Grenztage (12. März, 17. März, 13. April, Monatsende, Geltungsbeginn) stimmen mit dem Modell
überein. Abweichungen:

Klassen: 1 = falsches Ergebnis, 2 = irreführende Aussage, 3 = fehlender Punkt.

## Klasse 1

### 1.1 Entscheidungsfrist: Verschiebung auf den Werktag still angenommen
`LandesVergabe.Nachpruefung.innerhalbMonate` und `innerhalbTage`; alle fünf `entscheidungInnerhalb`.

Beide rücken das Ende nach § 33 Abs 2 AVG auf den nächsten Werktag. Es ist eine Höchstfrist der Behörde („spätestens“). Für solche Fristen verlangt
AGENTS.md eine offene Lesart, wo weder Text noch Rechtssatz die Verschiebung anordnen (beide Enden rechnen, dazwischen `offen`;
`Fristende.rechtzeitigMitOderOhneVerschiebung`). Beispiel: Einlangen 2. März 2026, zwei Monate enden rechnerisch am Samstag, 2. Mai. Das Modell
sagt für den 4. Mai `some true` (Beispiel im Modul der Steiermark), ebenso in Vorarlberg im Unterschwellenbereich bei Einlangen am 31. Jänner für den
2. März. Kein Länder-Modul nennt die Verschiebung der Entscheidungsfrist als Lesart.

### 1.2 Kärnten: Hemmung ohne Tag des Einlangens
`KtnVergRSG.Nachpruefung.fristendeMitHemmung`, `gehemmteTageMax`, `hemmung_grenze`.

Die Eingabe ist nur eine Zahl von Tagen, die den Einlangenstag mitzählt.
* Antrag an die Ombudsstelle am Tag der Zustellung (2. März), Empfehlung am 16. März: Der 2. März zählt ohnehin nicht zur Frist, es ruhen 14
  Fristtage, Ende 26. März. Nach dem Docstring sind 15 Tage einzugeben, Ergebnis 27. März, also ein Tag zu spät. Genau diesen Fall schreibt
  `hemmung_grenze` fest.
* Antrag an die Ombudsstelle erst nach Fristablauf (13. März): Er ist nach § 3 Abs 6 unzulässig und hemmt nichts. Das Modell verlängert die
  abgelaufene Frist trotzdem.
* § 3 Abs 7 (nach Zuschlag oder Widerruf, beschleunigtes Verfahren, Verhandlungsverfahren ohne Bekanntmachung aus dringlichen Gründen) schließt das
  Vorverfahren aus. Das ist weder Eingabe noch unter „Nicht modelliert“ genannt.

LVwG Kärnten KLVwG-S1-962/14/2022 vom 6. Juli 2022 verneint die Hemmung bei einem unzulässigen Antrag an die Ombudsstelle.

### 1.3 Frage zu Kärnten: „Nein“ ohne die Ausnahme beim Ausscheiden
`Fragen.LandesVergaberechtsschutz.frage_ktn_zehn_tage_nein`.

Die Frage betrifft gerade das Ausscheiden. Nach § 14 Abs 2 K-VergRG 2018 darf der Bieter, wenn zwischen der Verständigung über das Ausscheiden und
der Zuschlags- oder Widerrufsentscheidung weniger als die Frist des § 15 liegt, das Ausscheiden gemeinsam mit dieser innerhalb deren Frist
anfechten. Zuschlagsentscheidung am 9. März elektronisch: Der Antrag am 13. März ist rechtzeitig. Die Antwort braucht die Annahme („keine
Zuschlags- oder Widerrufsentscheidung innerhalb der Frist“) oder einen Ausgang dafür. Gleichartig: § 3 Abs 2 Bgld. VergRSG, § 5 Abs 3 StVergRG 2018,
§ 12 Abs 2 S.VKG 2018; nur das Salzburger Modul nennt die Regel unter „Nicht modelliert“.

## Klasse 2

### 2.1 Falsche Stelle im AVG
Kopf von `LandesVergabe.Nachpruefung` und von `VbgVergNG.Nachpruefung`: „§ 32 Abs 2 AVG“ für die Regel, dass der Tag des Ereignisses nicht
mitzählt. Das ist § 32 Abs 1 (nach Tagen bestimmte Fristen). Abs 2 betrifft Wochen, Monate und Jahre.

### 2.2 Kärnten: „kein Treffer“ beim LVwG stimmt nicht
`KtnVergRSG.Nachpruefung`, `## Rechtsprechung`: Die Abfrage `LVergRG Krnt 2018 §15` (Lvwg) liefert sieben Entscheidungstexte, darunter
KLVwG-S1-962/14/2022. Diese Entscheidung behandelt § 15 Abs 1, 3 und 4: Der Rest der Frist läuft nach dem Vorverfahren weiter; ein unzulässiger
Antrag hemmt nicht; der rückwärts bestimmte letzte Tag bei der Ausschreibung wird nicht gehemmt. Die Treffer lesen und den Satz ersetzen.

### 2.3 Verweise auf Nichtvorhandenes und falsche Zuordnungen
* `StmkVergRSG.Nachpruefung`, `## Lesarten`: `kenntnisEnden` gibt es nicht; gemeint ist `kenntnisFristende`.
* `VbgVergNG.Nachpruefung`, Zeile „Modultabelle“: „§ 7 Abs 1 lit a bis c“, obwohl lit c unter „Nicht modelliert“ steht und keine Deklaration sie
  abbildet.
* Ebenda, „Nicht modelliert“: „Gebühren (§ 24)“. Die Gebühren stehen in § 23, § 24 ist der Gebührenersatz.
* `innerhalbMonate`, Docstring: nennt „S § 18“. Salzburg hat sechs Wochen und verwendet `innerhalbTage`.
* `KtnVergRSG.Nachpruefung`, `## Befunde`: „Vor Kärntens Gesamtfassung kein Ergebnis“; gemeint ist der Geltungsbeginn am 18. Dezember 2018.
* `SbgVergKG.Nachpruefung`, `## Befunde`: nennt zum Vergleich mit Kärnten `sechs_wochen_grenze`; der Satz zeigt nur Salzburg.

## Klasse 3

### 3.1 Ausschreibung in den Länder-Modulen
Die Modultabellen von Salzburg („§ 13 Abs 1 bis 3“), Burgenland („§ 4 Abs 1 bis 3“) und Steiermark („§ 6 Abs 1 und 2“) nennen die
Ausschreibungsregel, die Module haben dafür aber keine Deklaration. `LandesVergabe.Nachpruefung.ausschreibungsFristFuer` verwendet kein
Länder-Modul; es gibt dort also auch keinen Geltungsbeginn. In Kärnten fehlt § 15 Abs 3 in Tabelle und Modul ganz, obwohl er ein Ergebnis ändert.

### 3.2 Rechtzeitigkeit bei falscher oder fehlender Angabe der Kontrollbehörde
§ 16 Abs 4 K-VergRG 2018 (ebenso § 5 Abs 3 Bgld. VergRSG, § 5 Abs 7 StVergRG 2018): Der Antrag bei der in der Ausschreibung falsch genannten oder,
ohne Angabe, bei einer nicht offenkundig unzuständigen Stelle ist rechtzeitig. Das ändert das Ergebnis der Fristprüfung und steht nicht unter
„Nicht modelliert“.

## Zu den übrigen Fragen (keine Funde)

* Vorarlberg, Veröffentlichung: „Offen“ ist als ausgewiesene Lesart vertretbar. Näher liegt der 12. März (§ 32 Abs 1 AVG über § 24a).
* Vorarlberg, Ausschreibung: „jedenfalls“ spricht für eine Mindestgewähr neben § 7 Abs 1; die offene Antwort legt nichts fest.
* Kärnten, mehr als 15 ruhende Tage: `none` ist als nicht modelliert ausgewiesen.

## Erledigung

| Befund | Erledigung |
|---|---|
| Entscheidungsfristen still verschoben | Behoben: `innerhalbMonate` und `innerhalbTage` liefern eine `Wertung`; zwischen rechnerischem und verschobenem Ende `offen`. |
| Kärnten: Tag des Einlangens, verlängerte abgelaufene Frist, Ausschlüsse des § 3 Abs 7 | Behoben: `fristEnde` rechnet aus Einlangen und Ende des Vorverfahrens den Rest der Frist; Zulässigkeit nach § 3 Abs 6 und 7 ist Eingabe; verspätetes Einlangen hemmt nicht (`hemmung_lvwg`). |
| `frage_ktn_zehn_tage_nein` übergeht § 14 Abs 2 und § 16 Abs 4 | Behoben: Die Frage betrifft die Zuschlagsentscheidung bei richtig genannter Behörde; beide Regeln stehen unter „Nicht modelliert“ (ebenso in den anderen Ländern). |
| § 32 Abs 2 statt Abs 1 AVG | Behoben. |
| LVwG-Treffer in Kärnten | Behoben: KLVwG-S1-962/14/2022 in der Rechtsprechung. Die Aussage zur Interessenvertretung steht dort im Parteivorbringen, nicht in der rechtlichen Beurteilung, und wird nicht als Entscheidung geführt. |
| `kenntnisEnden`, lit c, Gebühren, Docstrings, Befunde | Behoben. |
| Ausschreibungsregel ohne Deklaration je Land | Behoben: `ausschreibungsTage` in Kärnten, Salzburg, Burgenland und der Steiermark, mit Übergang. |
| Zweite Prüfung der Sätze: Sätze, die nur eine Definition entfalten; fehlende Beispiele | Behoben: `stmk_sechs_wochen_nur_dringlich` und `ausschreibung_ohne_schwelle` neu formuliert, Beispiele an den Grenzen ergänzt, Modellgrenzen aus den Befunden genommen. |
| Prüfblatt | Berichtigt. |

## Nachprüfung der Korrekturen

Die Korrekturen wurden danach noch einmal gegen Gesetzestext und Rechtsprechung gelesen (KI-Agent). Gefunden und behoben:

| Befund | Erledigung |
|---|---|
| **Klasse 1**, `KtnVergRSG.Nachpruefung.fristEnde`: Der Rest nach dem Vorverfahren wurde immer bis zum verschobenen Fristende gezählt. Zustellung 5. März 2026, Vorverfahren 9. bis 23. März: Ergebnis 31. März als feststehend, obwohl von zehn Tagen drei verbraucht sind (30. März). VwGH Ra 2023/04/0014 (L01) spricht für das rechnerische Ende, das LVwG Kärnten entscheidet nur den Antrag am verschobenen letzten Tag. | Beide Rechnungen, Spanne bei Abweichung (`rest_freier_tag_offen`); als Lesart im Kopf. |
| **Klasse 1**, dieselbe Funktion: Ein Antrag bei der Ombudsstelle vor dem Fristbeginn verkürzte die Frist. | Kein Ergebnis (`none`), mit Beispiel. |
| Klasse 2, Beispiel in `VbgVergNG` zu § 21 Abs 2: Der Kommentar nannte den 3. April offen, der Satz sagt `nein`. | Kommentar berichtigt: Der Monat endet am 2. April, einem Werktag. |
| Klasse 3: Fragen ohne Angabe, dass das Verfahren 2026 eingeleitet wurde; Modultabelle Kärnten ohne § 15 Abs 3. | Ergänzt. |
