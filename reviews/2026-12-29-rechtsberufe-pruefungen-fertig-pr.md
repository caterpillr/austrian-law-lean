# Review vor dem PR: RAPG, NPG, ABAG (Berufsprüfungen der Rechtsberufe), 29. 12. 2026

Zweite, unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden Grenztage und Antworten
auf die Fragen nur aus dem Gesetzestext gerechnet (Prüfblatt, Tabelle 4; von den Fragen-Dateien vorher nur die Fragesätze gesehen),
dann die Module gelesen. Geprüft: `RAPG/Pruefung.lean`, `NotPG/Pruefung.lean`, `ABAG/Anrechnung.lean`,
`Faelle/Berufspruefung.lean`, beide Fragen-Dateien. Nichts gebaut, keine RIS- oder Webabfrage.
Klasse 1 = falsches Rechtsergebnis, 2 = irreführend oder fehlende Bedingung, 3 = klein, 4 = Wortlaut.

## Ergebnis

Klasse 1: keine. Klasse 2: zwei. Klasse 3: drei. Klasse 4: zwei.
Die Antworten aller acht Fragen stimmen mit den eigenen überein.

## Klasse 2

### 2.1 Vier-Wochen-Frist des NPG ohne den Fall der Neuterminisierung

`NotPG/Pruefung.lean`, `muendlichInVierWochen`. § 18 Abs 1 NPG verlangt die mündliche Prüfung binnen vier Wochen. Bei einer
Verhinderung zwischen schriftlich und mündlich ist sie nach § 10 Abs 3 neu zu terminisieren und „bis längstens zwei Jahre nach dem
letzten schriftlichen Prüfungstermin“ zu absolvieren. Die Funktion hat dafür keine Eingabe. Beispiel: Antrag 1. 9. 2026,
schriftlich 1. 3. 2027, Verhinderung mit Grund, mündlich 1. 6. 2027: `muendlichInVierWochen` ergibt `.nein`, obwohl
`muendlichNachVerhinderung` für denselben Fall `some .ja` gibt. Vorschlag: eine Eingabe für die Verhinderung (bei ihr nicht dieses
Ergebnis) oder die Annahme „ohne Verhinderung nach § 10 Abs 3“ in Docstring, Kopf und Befund.

### 2.2 Übergang für ältere Studien (Art XVII § 6, BGBl. I Nr. 111/2007) fehlt

`RAPG/Pruefung.lean`, `gerichtMindestMonate`, `voraussetzungen`, Abschnitt „Geltungsbeginn“. § 2 Abs 1 und § 7 RAPG in dieser
Fassung sind „erst auf rechtswissenschaftliche Studien anzuwenden, die nach dem 31. August 2009 begonnen werden“. Für ältere
Studien gibt das Modell trotzdem 5 oder 7 Monate. Was die frühere Fassung dort verlangt, ist nicht gelesen. Vorschlag: im Kopf
und im Docstring als Annahme nennen (Studium nach dem 31. 8. 2009 begonnen).

## Klasse 3

### 3.1 Sechs Monate Sperre: am Jahrestag schon `true`

`RAPG/Pruefung.lean`, `antrittNachSperre` (gilt über `NotPG` mit). Termin 15. 3. 2027, Antritt 15. 9. 2027 ergibt `some true`.
Bei den gleich gebauten Fristen der §§ 18 und 25 ist der rechnerische letzte Tag `offen`. Der Kopf sagt „der Tag nach sechs
Kalendermonaten genügt“, was sich auch als 16. 9. lesen lässt. Vorschlag: den Satz auf den Code abstellen („ab dem Tag, der dem
Termin sechs Monate später entspricht“) und als Lesart mit Gegenlesart führen, oder den Tag `offen` lassen.

### 3.2 Zählung der Antritte im ABAG übernimmt Regeln ohne Grundlage

`ABAG/Anrechnung.lean`, `weitererAntritt`, `weitererAntrittNachAnrechnung`. Beide benutzen `RAPG.Pruefung.Antritt`.
(a) Für die Ergänzungsprüfung nach § 7 (ausländische Ausbildung) gibt es weder § 10 Abs 3 noch § 16 Abs 2 RAPG; ein Antritt
`.nichtAbgeschlossen` bleibt dort dennoch ungezählt. (b) Nach § 14 Abs 2 gelten diese Regeln sinngemäß, § 10 Abs 3 aber erst für
Anträge nach dem 31. 7. 2026: `weitererAntrittNachAnrechnung [.beurteilt, .nichtAbgeschlossen] = true` ohne Antragstag, während
RAPG und NPG für alte Anträge `none` geben. Vorschlag: im Docstring nennen oder den Antragstag als Eingabe.

### 3.3 Fall: Weg zur Rechtsanwaltschaft ohne die übrigen Zeiten

`Faelle/Berufspruefung.lean`, `weg_ohne_anrechnung`. „dann braucht Person A sieben Monate bei Gericht“: sie braucht nach § 2
Abs 1 RAPG auch zwei Jahre bei einem Rechtsanwalt und insgesamt drei Jahre; Zeiten als Notariatskandidat sind nicht die Zeit beim
Rechtsanwalt. Umgekehrt fehlt beim Anrechnungsweg, dass nach § 11 Abs 1 ABAG das Ausmaß der Verwendung nicht verlangt wird; das
ist der eigentliche Unterschied der beiden Wege.

## Klasse 4

* `RAPG/Pruefung.lean`, Geltungsbeginn zu § 18: die Fassung vom 1. 8. 2026 tritt nach § 29 Abs 4 ohne Antragsregel in Kraft; für
  Anträge bis 31. 3. 2020 mit Prüfung danach sind zwei Wochen eine Lesart (praktisch ohne Bedeutung).
* `NotPG/Pruefung.lean`, „Nicht modelliert“: § 13 Abs 2 ABAG (Lehrbefugte legen statt der Teilprüfungen eine einheitliche Prüfung
  ab) als Ausnahme von §§ 2 und 25 nennen.

## Nicht geprüft

Rechtsprechung: kein RIS-Zugriff. Die im Modulkopf genannten Trefferzahlen zu „RAPG“ und die Wiedergabe von RS0071781, RS0071970
und RS0120473 wurden hier nicht nachgeprüft (das erste Review hat die drei Rechtssätze als richtig wiedergegeben vermerkt).
Ohne Befund: Stichtage 30. 6./1. 7. 2025, 31. 12. 2016, 31. 3./1. 4. 2020, 31. 7./1. 8. 2026, 30. 9./1. 10. 2012; §§ 9, 19
rückwärts; § 24 NPG; § 8 Abs 3 ABAG (Schwelle, Rundung, Monatserster).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 2.1 | `muendlichInVierWochen` hat die Eingabe `neuTerminisiert`; dann `offen`. Befund und Befundliste angepasst. |
| 2.2 | `voraussetzungen` hat die Eingabe `studiumBisAugust2009` (dann `none`); Geltungsbeginn in RAPG und NPG nennt Art XVII § 6; Frage und Fall nennen die Annahme. |
| 3.1 | `antrittNachSperre` gibt am Tag sechs Monate nach dem Termin `offen`; Lesart im Kopf. |
| 3.2 | `ABAG.Anrechnung.weitererAntritt` gibt bei nicht beurteilten Antritten `none`; `weitererAntrittNachAnrechnung` verlangt den Antragstag. |
| 3.3 | Docstring des Falls nennt die übrigen Zeiten nach § 2 Abs 1 RAPG und § 11 Abs 1 ABAG. |
| 4 (§ 18) | Als Lesart im Kopf des RAPG-Moduls. |
| 4 (§ 13 Abs 2 ABAG) | Unter „Nicht modelliert“ im NPG-Modul. |
| Rechtsprechung | Trefferzahlen zu „RAPG“ entfernt (keine gespeicherte Liste); die zu „NPG“ und „ABAG“ sind durch die gespeicherte Abfrage belegt. |
