# Semantisches Review vom 25. Dezember 2026: Tatbestände der Polizeistrafgesetze Wien, Oberösterreich, Steiermark (zweite Durchsicht vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor und vom ersten Review. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand und Prüfumfang

Alle neuen und geänderten Module und Fragen des Pakets, die Zeile in `site/befunde.md`.

* Zuerst Gesetzestexte, Fragentexte und Signaturen gelesen und Antworten samt Grenztagen notiert, dann verglichen.
* Gegenbeispiele zu 2.1, 3.1, 3.2 und 4.1 mit `#eval` nachgerechnet. Kein Gate-Lauf, keine Mutationen.
* VwGH-Abfrage zur Norm „LSicherheitsG Wr 1993“ wiederholt; VfGH E5004/2018 und VwGH Ra 2025/03/0048 an der Quelle verglichen (Zitate stimmen).
* § 3f, § 4b und § 5 StLSG nachgelesen: keine Wirkung auf den Tatbestand, wie im Prüfblatt angegeben.
* Die Behebungen aus dem ersten Review wurden angesehen; sie sind vorhanden (Rest: 3.3, 4.6 und 4.7).

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 7.**

## Klasse 2: Sachliche Widersprüche

**2.1 Befund: stilles Betteln in Wien ist nicht allgemein erlaubt**
`site/befunde.md`, Eintrag ‚Polizeistrafgesetze: Was verboten ist, hängt vom Land und vom Tag ab‘: ‚in Wien und Oberösterreich bleibt stilles Betteln
ohne Kind erlaubt, wenn keine Verordnung es verbietet‘. § 2 Abs 1 lit a WLSG verbietet auch das gewerbsmäßige Betteln und das Betteln als
Beteiligter einer organisierten Gruppe, auch wenn es still ist: `WLSG.Tatbestaende.bettelei` mit `gewerbsmaessig = .ja` gibt `some .ja`. In
Oberösterreich ist dieser Fall im Modell offen (`OoePolStG.Tatbestaende.abs1`). Die Sätze `stille_bettelei_keine` setzen beide Merkmale auf `.nein`.
Vorschlag: ‚… bleibt stilles Betteln erlaubt, wenn es weder gewerbsmäßig noch in einer organisierten Gruppe geschieht, kein Kind unter 14
dabei ist und keine Verordnung es verbietet‘.

## Klasse 3: Unvollständig oder überzogen

**3.1 Steiermark, Park: festes „nein“ für Maulkorb und Leine ohne Beherrschung**
`StLSG/Tierhaltung.lean`, `hundGesichert`, Zweig `.parkanlage`.
§ 3b Abs 3 verlangt Maulkorb **oder** eine Leine, die jederzeitige Beherrschung gewährleistet; Abs 4 verlangt im Park nur, den Hund „an der
Leine zu führen“. Ein Hund mit Maulkorb an einer langen Leine erfüllt nach dem Wortlaut beides. `hundGesichert ⟨2026,1,2⟩ .parkanlage true false false
= some false`, weil ein einziger Parameter „angeleint“ und „beherrschbar“ zusammenfasst.
Vorschlag: eigene Eingabe `angeleint : Bool`; im Park `angeleint && (maulkorbWirksam || leineBeherrschbar)`, und für ‚angeleint ohne Beherrschung
und ohne Maulkorb‘ `some false`. Oder die Lesart ‚im Park beherrschbare Leine‘ im Doc-Kommentar nennen und den abweichenden Fall auf `none` setzen.

**3.2 Gerichtlich strafbare Tat: Subsidiarität fehlt außerhalb von Wien § 2 und § 3 Abs 4**
`StLSG/Tatbestaende.lean`, `ehrenkraenkung` (ebenso `anstandsverletzung`); auch die Funktionen in `OoePolStG`.
§ 22 Abs 1 VStG (`NOR40147707`): Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat nur dann als Verwaltungsübertretung
strafbar, wenn sie nicht den Tatbestand einer gerichtlich strafbaren Handlung bildet. Gerade bei der Ehrenkränkung ist das häufig (§§ 83, 107, 111,
115 StGB). Das Modell gibt ohne jede Eingabe oder Annahme ‚begeht die Verwaltungsübertretung‘; der Kopf von `StLSG.Tatbestaende` nennt das
unter „Nicht modelliert“ nicht. Zum früheren Text des Oö. § 1: VwGH 18. 6. 1984, 84/10/0060 (auch Privatanklagedelikte, § 115 StGB, gehen vor).
Vorschlag: mindestens in den Köpfen `StLSG.Tatbestaende` und `OoePolStG.Tatbestaende` unter „Nicht modelliert“ § 22 Abs 1 VStG nennen; besser
in `ehrenkraenkung` eine Eingabe `gerichtlichStrafbar : Wertung`.

**3.3 Wien, Lärm: speziellere Regeln gehen vor**
`WLSG/Tatbestaende.lean`, `laermerregung`.
VwGH 1. 7. 2010, 2008/09/0149 (ECLI:AT:VWGH:2010:2008090149.X04): Lärm einer Anlage (Kegelbahn) kann spezielleren Regeln unterliegen, die
§ 1 Abs 1 Z 2 vorgehen; er ist dann nicht nach dem WLSG zu ahnden. Das erste Review hat die Entscheidung genannt, im Kopf steht sie nicht. Die
Funktion antwortet „ja“ ohne diesen Vorbehalt.
Vorschlag: in `## Rechtsprechung` und „Nicht modelliert“ aufnehmen (oder Eingabe `spezielleRegelung : Wertung`).

**3.4 Frage zum Hund im Park: Ausnahme nach Abs 6 nur halb**
`Fragen/PolizeistrafTatbestaende.lean`, Frage ‚Darf mein Hund in der Steiermark im Park mit Maulkorb, aber ohne Leine laufen?‘.
‚Ausgenommen sind … Hunde zu speziellen Zwecken (Abs 6)‘. Abs 6 verlangt zusätzlich, dass Maulkorb oder Leine der bestimmungsgemäßen Verwendung
entgegenstehen. Ein Therapiehund beim Spaziergang ist nicht schon wegen seiner Art ausgenommen.
Vorschlag: ‚… Hunde zu speziellen Zwecken, soweit Maulkorb oder Leine ihrer Verwendung entgegenstehen (Abs 6)‘.

## Klasse 4: Kleinere Unschärfen

* **4.1** `StLSG.Tatbestaende.anstandsverletzung`: Der Doc-Kommentar sagt, die Ziffern ‚ersetzen diese Prüfung nicht‘, und im selben Satz, ein
  erfülltes Beispiel sei zu bejahen; die Funktion bejaht bei `unschicklich = .nein`, `beispielErfuellt = .ja`. Vorschlag: ersten Halbsatz streichen.
* **4.2** `StLSG.Tatbestaende.verfolgbar`: Doc-Kommentar ‚`none` auch: Antrag nicht gestellt‘; die Funktion gibt dann `some false`. Satz
  streichen.
* **4.3** `Fragen`, Frage zum Verfall in der Steiermark: Die Antwort beginnt nicht mit Ja, Nein oder Offen. Vorschlag: Frage ‚Muss die Behörde
  … für verfallen erklären?‘, Antwort „Ja, § 4 Abs 5 … („sind“); …“.
* **4.4** `Fragen`, Musik in Oberösterreich: Das „Nein“ betrifft nur § 3; Lärmschutzverordnungen der Gemeinden (§ 4, Strafe nach § 10 Abs 2)
  sind nicht beurteilt. Einen Halbsatz ergänzen. Die Antwort „Ja“ zum mitgeführten Kind in Wien nennt den Vorbehalt des § 2 Abs 3 nicht
  (`WLSG.Tatbestaende.bettelei` rechnet ihn auch nicht; er steht in `WLSG.Strafen`): im Doc-Kommentar der Funktion verweisen.
* **4.5** `OoePolStG.Tatbestaende.abs1Eng`: ‚umherzieht, um so zu betteln‘ ist schon selbst strafbar; `betteltSelbst` ist als „bettelt selbst“
  beschrieben. Doc-Kommentar des Feldes: ‚bettelt selbst oder zieht zu diesem Zweck umher‘.
* **4.6** `StLSG.Tatbestaende.Bettelei`: Die Annahme ‚Sachverhalt einer selbst bettelnden Person‘ steht nur beim Satz
  `stille_bettelei_keine`, nicht an der Struktur (so in der Erledigung des ersten Reviews angegeben). Dort ergänzen.
* **4.7** `Landespolizeistrafrecht.Tatbestaende.verfallen`: `abgeholt = true` verhindert den Verfall auch dann, wenn das Verlangen verspätet
  war (`some ⟨2026,9,1⟩`, Sicherstellung 10. 2. 2026: `some false`), obwohl die Sachen dann schon verfallen waren. Annahme ‚abgeholt heißt
  rechtmäßig innerhalb der Frist ausgefolgt‘ im Doc-Kommentar nennen oder `abgeholt` nur mit rechtzeitigem Verlangen wirken lassen.

## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 | Befund nennt gewerbsmäßiges und organisiertes Betteln als Ausnahme. |
| 3.1 | `hundGesichert` hat die Eingabe `leineOhneBeherrschung`; im Park genügt sie zusammen mit dem Maulkorb. Beispiele ergänzt. |
| 3.2 | § 22 Abs 1 VStG als Annahme unter „Nicht modelliert“ in `StLSG.Tatbestaende` und `OoePolStG.Tatbestaende`. |
| 3.3 | VwGH 2008/09/0149 unter „Rechtsprechung“ in `WLSG.Tatbestaende`, Annahme genannt. |
| 3.4 | Antwort nennt die Einschränkung des Abs 6. |
| 4.1, 4.2 | Doc-Kommentare berichtigt. |
| 4.3 | Frage und Antwort zum Verfall beginnen mit „Ja“. |
| 4.4 | Vorbehalt § 4 Oö. in der Frage zur Musik; § 2 Abs 3 WLSG im Doc-Kommentar von `bettelei`. |
| 4.5, 4.6, 4.7 | Annahmen in den Doc-Kommentaren ergänzt. |
