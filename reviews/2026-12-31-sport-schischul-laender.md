# Review: Schi- und Sportrecht der Länder (Kärnten, Wien, Steiermark)

## Prüfung

Zuerst wurden die drei Gesetzestexte und die Fragen gelesen und eigene Antworten und Grenzfälle notiert, dann die sieben Module, das Prüfblatt und die Abgleichstabelle.
Eigene Antworten weichen nur beim Mindestalter am Geburtstag (Nr. 7), bei 13 Tagen Tätigkeit (Nr. 8) und bei der Schiführerfrage (Nr. 3) ab.
Zum Lebensalter wurden zusätzlich `Grundlagen/Lebensalter.lean` und `Grundlagen/Wertung.lean` gelesen. Es wurde nichts gebaut.
Die wörtlichen Zitate in „…“ aus den drei Gesetzen stimmen (bis auf Großschreibung am Satzanfang).

## Ergebnis

| Nr. | Datei | Zeile / Deklaration | Klasse | Urteil und Grund |
|---|---|---|---|---|
| 1 | StmkLSportG/Foerderung.lean | 74-75 `ausschluss` | 1 | CONFIRMED: § 3 Abs 4 gilt nur für „Veranstaltungen“. Das Modell wendet ihn auf jedes Vorhaben an; eine Vereins- oder Anlagenförderung mit `inSteiermark`/`landesinteresse` = nein wird `nein`. Es fehlt die Eingabe „ist Veranstaltung“. |
| 2 | StmkLSportG/Foerderung.lean; KtnSSchV/Befugnis.lean | `zulaessigAm`, `unterrichtErlaubtAm`, Köpfe | 1 | CONFIRMED: `und offen nein = nein`. Vor dem Stichtag kommt bei Ausschluss bzw. falschem Gelände `nein` heraus, obwohl das alte Recht nicht modelliert ist. Kopf („gibt davor `offen` aus“) trifft nur die Ja-Fälle. |
| 3 | Fragen/SchilehrerSport.lean; WrUnterweisung/Lehrberechtigung.lean | `frage_wien_fuehrer_kein_unterricht`; Befund 2 | 1 | CONFIRMED: Zur Schiführerausbildung wird nur zugelassen, wer das Diplomschilehrer-Zeugnis (oder ein gleichwertiges) vorlegt (§ 13 Z 2), und dieses berechtigt zum Unterricht (§ 10 Abs 2 Z 1). „Nur die Schiführerausbildung gemacht“ gibt es so nicht; das „Nein“ führt irre. |
| 4 | WrUnterweisung/Lehrberechtigung.lean | `zulassungDiplom`, `zulassungLandes`, `zulassungFuehrer` | 1 | CONFIRMED: § 19 Abs 7 (Zulassung zu den Ausbildungskursen nur bei erwartbarem Erfolg, Zulassungsprüfung) fehlt als Eingabe und in „Nicht modelliert“; `musterAntrag` ergibt `ja`. Falls nur die Prüfungszulassung gemeint ist (§ 19 Abs 1), muss das so heißen. |
| 5 | KtnSSchV/Ausbildung.lean | Kopf „Nicht modelliert“ Z. 53-54 | 2 | CONFIRMED: § 7 Abs 1, § 7d Abs 1, § 15 Abs 1, § 16 Abs 1 und 3 (auch § 12 Abs 1 und die Prüfungsabsätze nach § 16d) sind Zulassungs- bzw. Bestehensregeln, nicht „Lehrstoff (Katalog)“. Nicht modelliert und falsch begründet. |
| 6 | KtnSSchV/Befugnis.lean | Annahmen Z. 32-33 | 2 | CONFIRMED: „Der Snowboard-Landeslehrer hat nach dem Text keine eigene Befugnisregel“ ist falsch: § 22 Abs 3 nennt den Landessnowboardlehrer ausdrücklich (auch Diplomlehrer; Abs 2 und 4 die Snowboard-Anwärter und -führer). |
| 7 | KtnSSchV/Ausbildung.lean; WrUnterweisung/Lehrberechtigung.lean; Fragen | `lebensjahrVollendet`; `frage_kaernten_anwaerter_ja` | 1 | CONFIRMED (gegen die Konvention des Repositories): `Grundlagen/Lebensalter.lean` rechnet Mindestalter mit `vollendetAmAnfang` (am Geburtstag erreicht, VwGH 95/08/0240). Hier `offen`, „Regel des Grundlagenmoduls“ stimmt nicht, und die Antwort sagt, das Jahr sei erst am Tag danach vollendet. 84/03/0354 betrifft Strafmündigkeit/Rechtsverlust. Für das Ende der Helmpflicht ist `offen` vertretbar. |
| 8 | KtnSSchV/Ausbildung.lean | 139 `taetigkeitZweiWochen`, `taetigkeit_zu_kurz_nein` | 1 | PLAUSIBLE: „zweiwöchig“ sagt nicht 14 Diensttage; zwei Wochen mit 10 bis 12 Arbeitstagen ergeben hart `nein`, obwohl der Kopf die Zählung als ungeklärt bezeichnet. Dazwischen wäre `offen`, oder die Eingabe wäre die Dauer in Kalendertagen. |
| 9 | KtnSSchV/Ausbildung.lean | 255-256 `example` | 2 | CONFIRMED: Docstring „ohne Anwärterprüfung … `nein`, auch bei offenem Rest“, bewiesen wird `anwaerterPruefung := offen` → `offen`. |
| 10 | KtnSSchV/Ausbildung.lean | 131 `alpinkurs` | 2 | CONFIRMED: „offen, siehe Kopf“, der Kopf sagt dazu nichts. Außerdem steht in § 16 Abs 2 lit b der ganze praktische Teil (auch Rennsport), nicht nur das Geländefahren. |
| 11 | Abgleichstabelle (Arbeitsunterlage) | Zeile § 1 Abs 3 lit c bis g | 2 | CONFIRMED: „Satz über offen“ angeführt, es gibt keinen Satz über `allgemein`. |
| 12 | WrUnterweisung/Lehrberechtigung.lean | Befund 1, `example` § 2 Z 5 | 2 | CONFIRMED: Vereinsausnahme ohne die Bedingung „nicht auf Gewinn gerichteter Vereinszweck“ mit körperlicher Ertüchtigung der Mitglieder. |
| 13 | WrUnterweisung/Lehrberechtigung.lean | `berechtigung`, „Nicht modelliert“ | 2 | CONFIRMED: § 10 Abs 3 (Grundkurs berechtigt nur in seinem Umfang) und „eingeschränkte Sparten“ (Z 1, 2, 8) fehlen und werden nicht genannt; ebenso die Anwerbung in § 1 Abs 2. |
| 14 | StmkLSportG/Helmpflicht.lean | Kopf „Geltungsbeginn“ Z. 16-17 | 2 | CONFIRMED: „Die Helmpflicht gilt davor nach dem Landessportgesetz 1988“ folgt nicht aus § 15, der nur das Außerkrafttreten anordnet. |
| 15 | Fragen/SchilehrerSport.lean | `frage_stmk_helm_fuenfzehn` | 3 | CONFIRMED: Die Frage nennt keinen Fahrtag, der Satz rechnet den 2. Juni; am 1. Juni wäre die eigene Antwort „offen“. |
| 16 | WrUnterweisung/Helmpflicht.lean; Fragen | `helmPflichtErziehungsberechtigte` | 3 | CONFIRMED: § 3 verpflichtet auch die Aufsichtspersonen; Funktion, Docstring und Antwort auf „wer muss dafür sorgen“ nennen nur die Erziehungsberechtigten. |
| 17 | KtnSSchV/Befugnis.lean | 54 `Gelaende`, Befund 3 | 3 | CONFIRMED: alpine Abfahrten und Touren (§ 22 Abs 4) stehen im Befund, fehlen aber im Typ; `piste` neben `geoeffnetePiste` ist nicht erklärt; die Diplomstufe (Abs 3) fehlt im Docstring von `Stufe`. |
| 18 | KtnSSchV/Ausbildung.lean | 222-223 Docstring; Zulassung | 3 | CONFIRMED: Docstring von `taetigkeit_zu_kurz_nein` spricht von der Anwärterprüfung. Für Snowboard-Anwärter und Alpinausbildung gibt es keine Zulassungsfunktion und keinen Hinweis darauf. |

Prüfblatt Abschnitt 1, gewählte „no effect“-Zeilen: Wien § 19 hält nicht (Nr. 4). Kärnten § 7/7d/12/15/16 hält nicht (Nr. 5). Kärnten § 21 hält nicht: „Zeugnis erst nach allen vier bzw. drei Lehrgängen“ ist eine Regel mit Rechtsfolge. Stmk § 1, § 2 und § 13 halten.

Prüfblatt Abschnitt 4: Nicht aus dem Text bzw. der Repo-Konvention folgen „1. 6. 2025 offen“ (Nr. 7), „13 Tage nein“ (Nr. 8) und „8. 7. 2015 offen“ (nur ohne Ausschlussgrund, Nr. 2). Die übrigen Werte passen (Zeugnis 1./2. Juni, Monatsende, Wiener Helm, § 19 Abs 3, zwei bisherige bzw. vier Fächer).

## Nicht geprüft

* Rechtsprechung (RIS gesperrt), Dokumentnummern, Fassungs- und Geltungsdaten (7. 12. 2023 für § 22, 26. März 2011 für Wien).
* Kein Lean-Bau, keine Mutationen, keine Webseite, keine Stand-Einträge.
* Ob § 16c Abs 1 (Verweis auf § 16 Abs 2 lit b) oder § 12 Abs 1 Kärnten ein Redaktionsfehler ist.

## Erledigung

| Nr | Befund | Erledigung |
| --- | --- | --- |
| 1 | Stmk `ausschluss`: § 3 Abs 4 auf jedes Vorhaben angewandt | behoben: Feld `veranstaltung`, Abs 4 nur bei Veranstaltung; Beispiel ohne Veranstaltung |
| 2 | `zulaessigAm`/`unterrichtErlaubtAm` vor dem Stichtag `nein` statt `offen` | behoben: `if … then Regel else offen` |
| 3 | Wiener Schiführerfrage: § 13 Z 2 verlangt das Diplom | Frage und Antwort neu gefasst; Befund zu § 13 Z 2 ergänzt |
| 4 | § 19 Abs 7 (Zulassungsprüfung) fehlt in den Zulassungen | behoben: Feld `zulassungsPruefung` in `Antrag`; Musterantrag ja, Beispiel offen |
| 5 | K-SSchV §§ 7, 7d, 12, 15, 16, 16e als Katalog | behoben im Prüfblatt: Zulassung nach dem Lehrgang als Nicht modelliert, Zeile geändert |
| 6 | „Snowboard-Landeslehrer ohne Befugnisregel“ | behoben: § 22 Abs 3 nennt Landessnowboardlehrer gemeinsam |
| 7 | Mindestalter am Geburtstag `offen` gegen die Konvention | behoben: Zulassungsalter `lebensjahrErreicht` (Zivilregel, ab Geburtstag); Pflichtende bleibt `offen` |
| 8 | 13 Diensttage hart `nein` | behoben: bis 9 nein, 10 bis 13 offen, 14 ja; Satz geändert |
| 9–11 | Docstrings falsch, „siehe Kopf“ ohne Eintrag, „Satz über offen“ | behoben: Docstrings angepasst; Verweis § 16c offen im Docstring; Abgleich ohne den Satz |
| 12 | § 2 Z 5 ohne Bedingungen | behoben: Befund führt die Bedingungen als Eingabe |
| 13 | § 10 Abs 3, eingeschränkte Sparten, Anwerbung ungenannt | behoben: in Nicht modelliert genannt |
| 14 | Stmk-Kopf zu Helmpflicht 1988 | behoben: Aussage als ungeprüft gekennzeichnet |
| 15 | Stmk-Frage ohne Fahrtag | behoben: Frage nennt den 2. Juni 2025 |
| 16 | Aufsichtspersonen fehlen | Stmk Helmpflicht: Befund nennt die Sorgepflicht; nicht als Tatbestand gerechnet (Nicht modelliert) |
| 17 | Gelände und Stufen unvollständig | in Nicht modelliert genannt (Snowboard-Anwärter, Begriffe Piste) |
| 18 | Snowboard-Anwärter und Alpin-Zulassung fehlen | in Nicht modelliert; Snowboard-Landeslehrer ist als Zulassung gerechnet |
| Prüfblatt | „no effect“ bei Wien § 19, Kärnten §§ 7, 7d, 12, 15, 16, 21; Grenztabelle Nr 2, 7, 8 | behoben: Zeilen geändert, Grenztabelle angepasst |
