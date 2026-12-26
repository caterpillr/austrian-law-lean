# Review: Gemeindevorstand, Misstrauen und Abberufung in NÖ, OÖ, Salzburg und Steiermark, 26. 12. 2026

Unabhängiges semantisches Review nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/{NOeGO,OoeGO,SbgGO,StmkGO}/Vorstand.lean` und die Fragen dieser vier Länder in `AustrianLawLean/Fragen/Gemeindevorstand.lean`. Zuerst wurden nur die Gesetzestexte und Signaturen gelesen und die Fragen selbst beantwortet, danach die Module. Vier Werte (F1, F2, F4) wurden mit `#eval` nachgerechnet. Geändert wurde nichts außer dieser Datei.

## Eigene Antworten vor dem Vergleich

| Frage | Antwort aus dem Text | Modell |
|---|---|---|
| NÖ 1.500 Einw., 13 Gemeinderäte, 5 Mitglieder | rechnerisch ja, aber nach § 19 hat so eine Gemeinde 19 Gemeinderäte | ja (siehe F3) |
| NÖ 12 von 19 | nein, 13 nötig | gleich |
| OÖ 20 von 30, direkt gewählt | noch nicht abberufen | `offen` (siehe F6) |
| OÖ 13. 9. nach Beschluss 3. 8. 2026 | nein (41 Tage) | gleich |
| Sbg 400 zu 600 | nein, Gemeindevertretung aufgelöst | gleich |
| Sbg 13, ohne Anspruch | ja, sechs | gleich |
| Stmk 8 von 12 bei 15 | je nach Bezugsgröße; der Wortlaut legt die Anwesenden nahe (§ 57) | `offen`, als Lesart ausgewiesen |
| Stmk 5.000 Einwohner | ja, fünf | gleich |

Nachgerechnet und ohne Abweichung: NÖ Staffel und 28 Tage (2. 3. bis 30. 3.); OÖ 56 Tage, 42 bis 84 Tage (20. 9. und 26. 10. zulässig, 1. 11. nicht), Einspruch 3 Tage und 1 %; Sbg Staffel, zwei Monate, sechs Wochen; Stmk 3.000/10.000, vier Wochen, Hälfte der Mandate.

## Funde

### Klasse 1: falsches Rechtsergebnis

**F1. `StmkGO.Vorstand.misstrauen` gibt `offen`, wo der Gemeinderat gar nicht beschlussfähig ist.** § 56 Abs 1 und 2 StGO verlangt zwei Drittel der Mitglieder, in einer neuerlichen Sitzung wenigstens die Hälfte. Die Funktion prüft das nicht. `misstrauen ⟨2026,6,1⟩ 2 3 15 true` (3 von 15 anwesend) und `… 5 7 15 true` (7 von 15) ergeben `some .offen`. Richtig ist `nein`: Unter der Hälfte kann in keiner Lesart und in keiner Sitzung beschlossen werden. Feststehendes schlägt Offenes.
Vorschlag: `2 * anwesend < mitglieder` ergibt `.nein`. Für die Spanne von der Hälfte bis unter zwei Drittel eine Eingabe „neuerliche Sitzung“ (§ 56 Abs 2) oder eine ausgewiesene Annahme. § 56 im Kopf nennen und je einen Grenzfall (7 und 8 von 15) beweisen.

**F2. `OoeGO.Vorstand.vizebuergermeisterZulaessig` erlaubt drei Vizebürgermeister bei 9 oder 13 Gemeinderäten.** Der Vorstand hat dort nach § 24 Abs 1a insgesamt 3 Mitglieder, und nach Abs 1 gehört der Bürgermeister dazu. Für drei Vizebürgermeister bleibt dann kein Platz. `vizebuergermeisterZulaessig ⟨2026,9,1⟩ 3 9 = some true`. Abs 2 lässt die Zahl nur „im Rahmen der Bestimmungen des Abs. 1“ zu. Nur wenn der Bürgermeister bloß beratendes Mitglied ist und nicht mitzählt (Abs 1 Satz 2), gehen drei.
Vorschlag: Eingabe „Bürgermeister wird in die Gesamtzahl eingerechnet“ und `vize ≤ vorstandsgroesse − 1` (sonst `≤ Gesamtzahl`), mit Grenzfall 2 und 3 bei 9 Gemeinderäten.

### Klasse 2: zu sichere Aussage, falsche Lesart, Prosa sagt mehr als der Satz

**F3. NÖ: Befund, Beispielsatz und Frage beruhen auf Gemeinderatsgrößen, die es nach § 19 nicht gibt.** § 19: bis 500 Einwohner 13 Gemeinderäte, 501 bis 1.000: 15, 1.001 bis 2.000: 19, und so fort bis 45. Neun Gemeinderäte gibt es nie, und eine Gemeinde mit 1.500 Einwohnern hat 19. Mit den gesetzlichen Größen liegt die Mindestzahl in **keiner** Stufe über dem Drittel (4 ≤ 13/3, 4 ≤ 5, 5 ≤ 19/3, …, 9 ≤ 41/3).
Betroffen: Befund „Die Mindestzahl schlägt das Drittel“, `noe_mindestzahl_ueber_drittel_beispiel` (9 Gemeinderäte, 1.001 Einwohner) und `Fragen.Gemeindevorstand.frage_noe_fuenf_bei_dreizehn`. § 19 ist im Modul und im Prüfblatt nicht erwähnt.
Vorschlag: Befund streichen oder ausdrücklich sagen, dass der Fall bei den Größen des § 19 nicht vorkommt (das ließe sich als Satz über die Staffel beweisen). Frage durch eine mögliche ersetzen (z. B. 1.500 Einwohner, 19 Gemeinderäte: sechs zulässig, sieben nicht).

**F4. NÖ: `noe_vorstand_ohne_buergermeister_beispiel` beweist den Befund nicht.** Der Satz sagt nur `vorstandZulaessig … 4 800 13 = some true`. Er bliebe wahr, egal ob der Bürgermeister zum Vorstand gehört. Außerdem hat eine Gemeinde mit 800 Einwohnern 15 Gemeinderäte.
Vorschlag: Befund nicht an diesen Satz hängen (er ist eine Aussage über den Wortlaut des § 24 Abs 1), Satz umbenennen.

**F5. Sbg: Stimmengleichheit ist nicht offen, wie der Kopf es begründet (`SbgGO.Vorstand.folge`).** § 50 Abs 3 Satz 4: „Findet der Misstrauensausspruch durch die Bürgerabstimmung nicht die erforderliche Mehrheit, gilt die Gemeindevertretung … als aufgelöst.“ Bei 500 zu 500 findet der Ausspruch keine Mehrheit. Der Kopf sagt dagegen, § 50 Abs 3 sage dann nicht, ob der Ausspruch bestätigt ist. Er holt die Schwelle aus der Nein-Formel des § 12 Abs 3, die die Vollziehung eines Beschlusses regelt. Das OÖ-Modul behandelt den Gleichstand als nicht bestätigt.
Vorschlag: `else .vertretungAufgeloest` (auch bei Gleichstand), Konstruktor `offen` entfällt. Will der Autor die Gegenlesart (§ 12 Abs 3: nur eine Nein-Mehrheit schadet) offen halten, muss der Kopf beide Lesarten nennen und darf nicht behaupten, § 50 Abs 3 sage nichts.

**F6. OÖ: „offen“ für eine noch nicht abgehaltene Volksabstimmung (`abberufen`, `frage_ooe_ohne_volksabstimmung`).** Ohne Bestätigung ist der direkt gewählte Bürgermeister nicht abberufen (§ 31 Abs 1 Satz 2: „bedarf zusätzlich der Bestätigung“). Dass noch nicht abgestimmt wurde, ist eine Tatsache und keine offene Wertung. Die Frage „Ist er damit abberufen?“ hat die Antwort „Nein, noch nicht“. Außerdem kommen die genannten 20 von 30 Stimmen im Satz nicht vor.
Vorschlag: Stand der Abstimmung als eigener Ausgang („noch ausstehend“) oder Antwort „Noch nicht; erst die Volksabstimmung entscheidet“. Den Satz mit `beschlussGefasst … 20 30 = some .ja` verbinden.

**F7. Sbg: `antragUndAnwesenheit` verschweigt die Bezugsgröße der Anwesenheit.** § 31 Abs 1 Satz 2 lässt nicht nachbesetzbare Mandate und mehr als drei Monate fernbleibende Mitglieder „bei der Berechnung der erforderlichen Zahl der anwesenden Mitglieder außer Betracht“. § 31 Abs 2 Z 3 nennt gerade den Misstrauensausspruch. Ein Parameter `mitglieder` dient für Antrag, Anwesenheit und (in `beschlussGefasst`) Mehrheit. Beispiel: 21 Sitze, 3 Mitglieder seit vier Monaten abwesend, 13 anwesend: Die Zwei-Drittel-Anwesenheit (12 von 18) ist erfüllt, `antragUndAnwesenheit … 6 13 21` sagt `nein`.
Vorschlag: eigene Eingabe für die Anwesenheitsbasis oder die Regel im Docstring und unter „Lesarten“ nennen.

**F8. Stmk: Befundtitel „Auflösung braucht mehr als ein Misstrauensvotum“ (`stmk_aufloesung_streng`).** Der Satz vergleicht nichts mit dem Misstrauen. Ob das Misstrauen weniger braucht, lässt das Modell selbst offen (8 oder 9 von 12 bei 15 Mitgliedern).
Vorschlag: „Die Auflösung braucht zwei Drittel aller Mitglieder“ oder „… steht erst bei zwei Dritteln aller Mitglieder fest“.

### Klasse 3: kleiner Mangel

**F9. NÖ und OÖ prüfen die geheime Abstimmung nicht, Stmk schon.** NÖ § 112 Abs 3 (Stimmzettel und geheim) und OÖ § 31 Abs 3 (geheim) stehen in `misstrauen` bzw. `beschlussGefasst` weder als Eingabe noch als Annahme; Sbg § 50 sagt dazu nichts. Ebenso fehlen als Voraussetzung: Schriftform und Unterschrift des Antrags, Unzulässigkeit als Dringlichkeitsantrag (NÖ § 112 Abs 1 und 2, OÖ § 31 Abs 2), Begründung (OÖ), „nächste Sitzung“ (OÖ § 31 Abs 3).
Vorschlag: unter „Nicht modelliert“ oder als Annahme nennen.

**F10. Fehlendes unter „Nicht modelliert“.** NÖ § 115 (Neuwahl und Ergänzungswahl binnen zwei Wochen; Salzburg und Steiermark rechnen die entsprechende Frist). OÖ § 31 Abs 4 letzter Satz (Kundmachung der Volksabstimmung spätestens vier Wochen nach dem Beschluss) und der Einspruchsgrund (nur Unrichtigkeit der Ermittlung, § 31a Abs 5).

**F11. OÖ `sitzungRechtzeitig`: Was binnen acht Wochen geschehen muss, ist nicht festgelegt.** Der Parameter `anberaumt` und das Beispiel („ist … anzuberaumen“) lassen offen, ob der Sitzungstag oder der Tag der Anberaumung gemeint ist. Vorschlag: als Sitzungstag benennen und die Lesart im Kopf nennen.

### Klasse 4: Prosa

**F12. NÖ-Kopf, „Geltungsbeginn“: Die Aussage zu § 126 ist falsch.** Die geltende Fassung des § 126 enthält eine Übergangsregel zu § 111 Abs 2 und 3 (Fassung LGBl. Nr. 55/2017, erstmals mit der Funktionsperiode nach der nächsten allgemeinen Gemeinderatswahl). Für die Stichtage ab 2026 ändert sich nichts. Vorschlag: „§ 126 regelt nur den Übergang zur Novelle 55/2017, die inzwischen gilt.“ Ebenso im Prüfblatt.

**F13. „Davor geben die Funktionen `none`“ stimmt nicht für alle.** Ohne Stichtag und daher ohne Grenze: `OoeGO.Vorstand.vorstandsgroesse`, `abberufen`; `SbgGO.Vorstand.grundzahl`, `vorstehung`, `vizebuergermeister` (auch die Frage `frage_sbg_vorstehung_sechs`); NÖ `mindestzahl`. Vorschlag: Stichtag ergänzen oder den Satz einschränken.

**F14. Kleinigkeiten.** `SbgGO.Vorstand.Folge.offen`: „oder unmögliche Zahlen“ gibt es nicht (entfällt mit F5). NÖ nennt nicht, dass die Einwohnerzahl nach § 19 Abs 2 zu ermitteln ist (§ 24 Abs 1 verweist darauf).

## Prüfblatt

* Nachgelesen: NÖ § 19 (im Prüfblatt nicht genannt, führt zu F3), Stmk § 56 (nicht genannt, führt zu F1), Sbg § 31 Abs 1 (nur Abs 2 genannt, führt zu F7). Außerdem OÖ §§ 30 und 32, Sbg §§ 76 und 77, NÖ §§ 94, 115 und 126: ohne weitere Wirkung auf die gerechneten Ergebnisse, bis auf F10 und F12.
* „Sbg: kein Übergang zu diesen §§“: § 77 letzter Satz erstreckt das Gesetz auf frühere Maßnahmen mit andauernden Rechtsfolgen. Allgemeine Regel, für die Stichtage des Modells ohne Wirkung.
* Judikaturabfrage wiederholt: `Stmk GdO 1967 §36` bei OGH, VfGH und VwGH je 0 Treffer in den Rechtssätzen. Stimmt mit dem Prüfblatt überein (Entscheidungstexte nicht durchsucht).

## Erledigung (26. 12. 2026)

| Fund | Entscheidung |
|---|---|
| F1 | Übernommen: Beschlussfähigkeit nach § 56 samt neuerlicher Sitzung. `misstrauen` beginnt erst mit der gelesenen Fassung des § 56 (1. Juli 2022). |
| F2 | Übernommen: Eingabe, ob der Bürgermeister in die Gesamtzahl eingerechnet wird. |
| F3 | Übernommen: § 19 mit Ratsgrößen; neuer Satz `noe_mindestzahl_nie_ueber_drittel`; Befund und Frage ersetzt. |
| F4 | Übernommen: Befund und Beispielsatz zum Bürgermeister gestrichen. |
| F5 | Teilweise: Stimmengleichheit bleibt `offen`, der Kopf nennt jetzt beide Lesarten. |
| F6 | Übernommen: Die ausstehende Volksabstimmung ist `none` und ergibt „nein“. |
| F7 | Übernommen: eigene Eingabe für die Anwesenheitsbasis, als Lesart genannt. |
| F8 | Übernommen. |
| F9 | Übernommen: geheime Abstimmung ist Eingabe in NÖ und OÖ, die übrigen Formvoraussetzungen stehen als Annahmen. |
| F10 bis F14 | Übernommen. |
