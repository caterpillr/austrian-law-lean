# Zweite Review: Seveso-Betriebe Kärnten und Umgebungslärm Niederösterreich (31. 12. 2026)

Umfang: `KrntSeveso/Pflichten.lean`, `NOeUmgebungslaerm/Verordnung.lean`, `Fragen/UmwelthaftungAnlagen.lean`. Grundlage sind die
zwischengespeicherten RIS-Texte (beide Gesetze, Fassung 1. 1. 2027; K-SBG §§ 4 und 7 auch in der Fassung 2015). Nicht ausgeführt:
`lake`, Gate, RIS-Abfragen. Rechtsprechungssuche nicht nachgeprüft. Inoffiziell, keine Rechtsauskunft.

## Schritt 1 (aus Gesetzestext, Fragen und Signaturen, vor den Rümpfen)

| Frage / Grenzfall | Eigenes Ergebnis |
|---|---|
| F1 Mitteilung bis 1. 3. 2028 | ja (§ 4 Abs 2 Z 2); der 1. 3. 2028 ist ein Mittwoch, am 2. 3. 2028 ist die Frist versäumt |
| F2 obere Klasse, 1. / 2. 3. 2028 | eingehalten / überschritten, außer das Inspektionsprogramm legt anderes fest (§ 12 Abs 4) |
| F3 untere Klasse, zwei Jahre | eingehalten, außer das Programm legt Kürzeres fest oder § 12 Abs 5 greift |
| F4 Lden 61 dB / 60 dB | überschritten / nicht überschritten (§ 8 Abs 2, nur Hauptverkehrsstraßen, ohne besonderen Grenzwert) |
| F5 55 / 55,1 dB bei 60 und 75 dB | ruhig / nicht ruhig |
| F6 05:59 / 06:00 | Nacht / Tag |
| Bestehender Betrieb | Angaben Z 1, 3, 4 bis 31. 12. 2015; Sicherheitsbericht und Notfallplan bis 1. 6. 2016, nach § 17 Satz 3 aber nur, soweit noch nicht übermittelt oder nicht mehr aktuell |
| Sicherheitsbericht, Notfallplan, Information nach § 10 Abs 3 | nur obere Klasse |

## Schritt 2: Funde

**1. Klasse 1. `Pflichten.spielraumTage`, `fristGewahrt`, `hoechstabstand`; Fragen `frage_kaernten_mitteilung`,
`frage_kaernten_inspektion_obere`.** §§ 4 Abs 2 Z 2, 7 Abs 1, 8 Abs 1, 10, 12, 17.
Modell: jede Überschreitung bis 14 Tage ist `offen`, gleich auf welchen Wochentag das Fristende fällt.
Gesetz und jede der im Kopf genannten Lesarten (keine Verschiebung, § 33 Abs 2 AVG, § 903 ABGB, Art 5 EuFrÜb): offen ist höchstens
die Zeit bis zum nächsten Werktag, wenn das Ende auf einen freien Tag fällt. Gegenbeispiele: Ende 1. 3. 2028 (Mittwoch), Eingang
2. 3. oder 15. 3. 2028: verspätet, Modell `offen`; ebenso nach § 17 der 1. 1. 2016 (Ende Donnerstag, 31. 12. 2015). Bei
`ueberpruefungAlleFuenfJahre ⟨2025,1,1⟩` ist das Ende der 1. 1. 2030 (Feiertag): offen ist der 2. 1., nicht der 15. 1.
Die Begründung in F1 (‚am Wochenende oder an einem Feiertag‘) trifft auf den gefragten Tag nicht zu. Der Feiertagskalender, den der
Kopf als nicht modelliert bezeichnet, liegt in `Grundlagen/Fristende` (AGENTS.md: Fristen nie von Hand rechnen). Die Erledigung von
Fund 1 der ersten Review ist damit unvollständig.
Vorschlag: `offen` nur zwischen rechnerischem Ende und `(endeAvgOderArt5 d).spaet` (mit `Ende.aus` und `Ende.rechtzeitig`), danach
`nein`; `spielraumTage` und die beiden `…_nach_spielraum_nein`-Sätze ersetzen; Kopf, F1, F2 und Beispiele anpassen. F2 am 2. 3.
2028 wird `nein` (unter der in der Frage genannten Annahme zum Programm). Für ein `offen`-Beispiel: Beginn 4. 3. 2027, Ende Samstag,
4. 3. 2028; der 6. 3. ist `offen`, der 7. 3. `nein`.

**2. Klasse 2. `inspektionsabstand`.** § 12 Abs 4 Satz 2: „es sei denn, die Behörde hat im Inspektionsprogramm … anderes festgelegt“.
Modell: keine Eingabe für die Ausnahme; `.ja` und nach dem Spielraum `.nein` sind sicher, der Docstring der Funktion nennt die
Ausnahme nicht. Der Kopf folgert aus der fehlenden Eingabe nur, dass im Spielraum `offen` bleibt; ein längeres Programm macht aber
auch `.nein` falsch, ein kürzeres auch `.ja`.
Vorschlag: Eingabe `anderesFestgelegt : Wertung` (nicht `.nein` → `offen`), mindestens die Annahme in Docstring und Kopf.

**3. Klasse 2. `frist` (bestehend), `@key p17`.** § 17 Satz 3: bestehende Betriebe müssen §§ 4 Abs 1, 5, 6 und 8 „nur dann und in dem
Maß nachkommen, als der Behörde die entsprechenden Informationen noch nicht übermittelt worden sind oder nicht mehr aktuell sind“.
Die Bedingung steht weder als Eingabe noch als Annahme im Modul. Wer den Sicherheitsbericht schon aktuell vorgelegt hatte und am
1. 7. 2016 nichts einreicht, erhält über `fristGewahrt (frist .sicherheitsbericht .bestehend b)` ein `nein`.
Vorschlag: Annahme ‚die Unterlage fehlt oder ist nicht aktuell‘ in Kopf und Docstring von `frist` (oder Eingabe).

**4. Klasse 2. Fragen `frage_kaernten_inspektion_obere` und `…_untere`.** § 1 Abs 4 Satz 2.
Nur F1 nennt den Ausschluss der Betriebe nach GewO 1994, AWG 2002 und MinroG; F2 und F3 antworten für jeden ‚Betrieb in Kärnten‘.
Die Erledigung der ersten Review (‚Fragen nennen den Ausschluss‘) gilt nur für F1.
Vorschlag: denselben Halbsatz in F2 und F3.

**5. Klasse 2. `informationAlleFuenfJahre`, `notfallplanAlleDreiJahre`.** §§ 8 Abs 1, 10 Abs 3 und 4: nur Betriebe der oberen Klasse.
Beide Docstrings nennen die Klasse nicht; der Kopf (‚Anwendungsbereich‘) nennt § 6 Abs 1 und § 8 Abs 1, nicht § 10 Abs 3.
Vorschlag: Klasse in beide Docstrings und § 10 Abs 3 in den Kopf.

**6. Klasse 2. Sätze und Docstrings.**
`fristGewahrt_nach_spielraum_nein`: der Docstring behauptet auch ‚innerhalb des Spielraums … `offen`‘; der Satz beweist nur `nein`
danach. `frage_kaernten_mitteilung`: die Antwort sagt ‚danach ist es nein‘, der Satz enthält nur `ja` und `offen` (dritte Konjunktion
ergänzen). `zusatzinspektionSechsMonate`: ‚(Eingabe: der Verstoß ist festgestellt)‘, die Funktion hat keine solche Eingabe
(Annahme daraus machen). `sicherheitsbericht_bestehend_fest` und `besondere_grenzwerte_offen` entfalten nur die Definition und sind
nicht so gekennzeichnet; die beiden `…_nach_spielraum_nein` ebenso.

**7. Klasse 3. `frist .sicherheitskonzept .bestehend`, Kopf ‚Bestehende Betriebe‘.** § 17 Satz 4 mit § 5 Abs 2 Z 2 und § 2 Z 6.
‚Wann dort der Zeitpunkt liegt, sagt der Text nicht‘: § 2 Z 6 nennt den 1. 6. 2015, § 19 Abs 1 das Inkrafttreten (2. 12. 2015). Offen
ist nur, welcher der beiden zählt (Ende 1. 6. 2016 oder 2. 12. 2016); spätestens nach dem zweiten ist die Frist in jeder Lesart
versäumt, das Modell bleibt für immer `offen`. Dieselbe Frage stellt sich für die Ergänzungen zu § 4 Abs 1 Z 2 und 5.
Vorschlag: zwischen beiden Tagen `offen`, davor `ja`, danach `nein`; mindestens den Satz im Kopf berichtigen.

**8. Klasse 4.**
NÖ, ‚Nicht modelliert‘: ‚§ 9 bis § 14 … Keine Rechtsfolge‘ trifft für § 9 Abs 3 nicht zu (bei Überschreitung der Schwellenwerte
müssen die Aktionspläne Maßnahmen enthalten; das ist die Folge von `ueberschreitetVerkehr`). NÖ, erster Befund:
`lden_lueckenlos` sagt nichts über die Schwelle und nichts über Lnight (das belegen nur die `example`). NÖ, `def zeitraum` hat keinen
Docstring; Text und `@key p3/abs2` stehen am Typ `Zeitraum`. K-SBG, ‚Geltungsbeginn‘: ‚die Fristfunktionen‘ antworten davor mit
`none`; das tut nur `fristAm`, `hoechstabstand` und die darauf gebauten Funktionen haben keinen Stichtag.

## Gegenprüfung (drei mit ‚no effect‘ markierte Stellen des Prüfblatts)

* K-SBG § 3: einverstanden (keine Frist, keine Zahl).
* K-SBG § 13: einverstanden für Fristen (‚angemessen‘, ‚vor Beginn der Inbetriebnahme‘, ‚unverzüglich‘); Abs 4 Satz 2 knüpft eine
  Untersagung an verspätete Übermittlung, ändert aber kein Ergebnis des Moduls.
* NÖ §§ 9 bis 10: **nicht einverstanden** für § 9 Abs 3 (Fund 8).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `spielraumTage` und die beiden Spielraum-Sätze entfernt; `fristGewahrt` und `hoechstabstand` rechnen mit `rechtzeitigMitOderOhneVerschiebung`. Fragen und Beispiele angepasst (2. 3. 2028 `nein`; Samstag-Ende 4. 3. 2028: 6. 3. `offen`, 7. 3. `nein`). |
| 2 | Behoben: Eingabe `anderesFestgelegt : Wertung` in `inspektionsabstand`, Satz `inspektion_programm_offen`. |
| 3 | Als Annahme ausgewiesen (Kopf, ‚Bestehende Betriebe‘): § 17 Satz 3. |
| 4 | Behoben: beide Fragen nennen den Ausschluss nach § 1 Abs 4. |
| 5 | Behoben: Docstrings und Kopf nennen die obere Klasse (§ 10 Abs 3). |
| 6 | Behoben: überzogene Sätze entfernt, Frage zur Mitteilung beweist jetzt `nein`, Annahme statt Eingabe beim Verstoß, Entfaltungssätze ausgewiesen. |
| 7 | Behoben: neue Funktion `konzeptBestehendGewahrt` (bis 1. 6. 2016 `ja`, bis 2. 12. 2016 `offen`, danach `nein`); Kopf berichtigt. |
| 8 | Behoben: § 9 Abs 3 unter ‚Nicht modelliert‘, Befund ohne `lden_lueckenlos`, Docstring an `zeitraum`, Geltungsbeginn nennt nur `fristAm`. |
