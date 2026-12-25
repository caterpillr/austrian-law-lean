# Review: FHG, Studienumfang, Abschluss, Antritte

Datum: 25. Dezember 2026. Gegenstand: `AustrianLawLean/FHG/Studium.lean`, `FHG/Abschluss.lean`, `FHG/Antritte.lean`, die Änderungen an
`FHG/Pruefungen.lean` und `Fragen/Fachhochschule.lean`. Vorgehen: zuerst eigene Antworten aus den Gesetzestexten (geltende und frühere
Fassungen) zu den Fragen und Signaturen, dann Vergleich mit dem Code. Kein Lean-Build.

## Ergebnis

Klasse 1 (verdrehte Ungleichungen, Rundung): kein Fund. Die Grenztage (1. Jänner 2021, 1. Oktober 2021, 1. Juli 2024, 2. Juli 2026,
fünfter Jahrestag samt 29. Februar, Semester- und Lehrveranstaltungsbeginn) stimmen mit der eigenen Rechnung überein. Die Antworten der neuen
Fragen stimmen, mit der Einschränkung bei der Kopie-Frage (B4).

## Klasse 2: Prosa widerspricht dem Code

**B1.** `FHG/Antritte.lean`, Kopf „Geltungsbeginn“ (Zeile 43 f.): „Die Zählung (`weitererAntritt`) und die Aufzählung der Termine gelten im
Modell ab dem 1. März 2012 …, davor `offen`.“ `termineGenuegen` hat keinen Stichtag und gibt für jedes Jahr dieselbe Antwort.

**B2.** `FHG/Studium.lean` (Zeile 29) und `FHG/Abschluss.lean` (Zeile 32), „Geltungsbeginn“: Das Modell rechne ab 1. Jänner 2021, davor
`none`. Das gilt nur für `ectsZulaessig`, `jahresEctsZulaessig` und `sperre`. `bachelorEinrichtbar`, `curriculumPraktikum`,
`einstellungsfrist`, `masterAbschluss`, `bachelorAbschluss`, `zulassungGesamtpruefung`, `beurteilungZulaessig` und `gesamtnote` haben kein
Datum. Gegenbeispiel: § 3 Abs 2 Z 2a in der Fassung am 31. Dezember 2020 (`NOR40196351`) ließ einen Bachelor auch in Verbindung mit einem
Diplomstudiengang desselben Erhalters zu; `bachelorEinrichtbar false` sagt ohne Datum `nein`. Vorschlag: den Satz auf die drei Funktionen
beschränken und bei den übrigen „Stand der geltenden Fassung“ schreiben, oder Stichtage ergänzen.

## Klasse 3: überzogene Aussagen, nicht mitbewiesene Teile

**B3.** `FHG/Antritte.lean`, `standardsRechtzeitig`: kein Stichtag. Für ein Semester vor dem 1. Oktober 2021 gibt die Funktion `false`
(„nicht rechtzeitig“), obwohl es § 13a noch nicht gab; der Kopf nennt nur für den Abbruch `offen`. `modalitaetenRechtzeitig` hat ebenso keinen
Stichtag, obwohl § 13 Abs 4 am 1. Jänner 2021 geändert wurde (§ 26 Abs 11) und die frühere Fassung nicht gelesen ist.

**B4.** `FHG/Antritte.lean`, `kopieErlaubt`, und `Fragen/Fachhochschule.lean`, `frage_kopie`.
(a) § 13 Abs 6 Satz 3 nimmt geschlossene Fragen nur vom **Recht** auf Vervielfältigung aus. Er verbietet die Kopie nicht; die Fachhochschule
kann sie zulassen. „Darf … angefertigt werden? Geschlossene Fragen nie“ und die Antwort „Nein“ auf „Darf ich … ein Foto machen?“ sagen mehr.
Vorschlag: „Ein Recht darauf haben Sie nicht“, Name etwa `kopierecht`.
(b) `.sonstige` ergibt `.ja` ohne die Voraussetzung des Satzes 1 (Einsicht binnen sechs Monaten verlangt). Der Docstring nennt sie nicht; nur
die Prosa der Frage nennt sie, der Satz beweist sie nicht. Als Annahme nennen oder `einsichtRechtzeitig` aus `FHG.Pruefungen` einbeziehen.

**B5.** `FHG/Antritte.lean`, `abweichende_methode_monoton`: Docstring „Werden die beiden Wertungen entschieden …“, bewiesen ist Monotonie nur
im letzten Argument (`unbeeintraechtigt`), nicht in `unmoeglich`.

## Klasse 4: kleinere Unschärfen

* **B6.** `FHG/Abschluss.lean`, `sperre`: Dass nur eine **positiv beurteilte** Arbeit ein Antragsrecht gibt, steht in Satz 2 nicht
  ausdrücklich (er knüpft an die „Ablieferung der Master- oder Diplomarbeit“; die positive Beurteilung steht in Satz 1 bei der
  Veröffentlichung). Vertretbar, aber als Lesart zu kennzeichnen.
* **B7.** `sperre`: `bis` vor `ablieferung` ergibt `stattgeben` (unmögliche Eingabe nicht abgefangen).
* **B8.** § 17 Abs 1 Satz 3 (im negativen Fall der Ersatzbeurteilung gelten die Regeln für immanente Lehrveranstaltungen) ist weder modelliert
  noch unter „Nicht modelliert“ genannt. Er bestimmt, welche Wiederholung folgt (§ 18 Abs 2 statt Abs 1).
* **B9.** `FHG/Abschluss.lean`, „Rechtsprechung“: Die Klammer „(VwGH/Justiz zu `FHG §19` 0, sonst 0)“ ist unverständlich. „Zu § 17 wurde keine
  eigene Abfrage geführt“ widerspricht dem Prüfblatt des Pakets, das `FHG §17` bei VwGH und Justiz mit 0 Treffern führt.
* **B10.** `FHG/Antritte.lean`, „Rechtsprechung“: eine Abfrage zu `FHG §18` ist nicht genannt (auch nicht im Prüfblatt). Im Review nachgeholt:
  `FHG §18`, Justiz, 0 Treffer in den Rechtssätzen.
* **B11.** `FHG/Abschluss.lean`, „Nicht modelliert“: die Prüfungsteile des § 16 als „Gegenstandslisten“. Nach AGENTS.md sind Prüfungsordnungen
  kein Katalog; besser „noch nicht modelliert“.
* **B12.** `FHG/Studium.lean`: Vor dem 2. Juli 2026 ist eine Abweichung von 60 Punkten `offen`, weil § 54 Abs 2 UG nicht gelesen ist. Das ist
  offengelegt, ließe sich aber durch Lesen der Bestimmung klären.

## Integration (vor dem Zusammenführen nötig)

* `python3 tools/module_erzeugen.py --pruefen` schlägt fehl: Die drei neuen Module fehlen in `AustrianLawLean.lean` und `site/module.md`.
* `stand/FHG-10009895.json`: keine Einträge für §§ 13a, 19 und 20; bei §§ 3, 13, 17, 18 und 21 fehlen die neuen Dateien unter `dateien`.

## Geprüft ohne Fund

* Zitate der drei Köpfe gegen die Gesetzestexte; `tools/hinweise.py --nur-fehler` ohne Fehler.
* `FHStG §20` bei VwGH wiederholt: beide Rechtssätze (J01, J02) lauten wie zitiert; J02 meint tatsächlich § 126 StPO.
* Drei als ohne Wirkung geführte Bestimmungen neu gelesen (§§ 9, 16, 3 samt übriger Ziffern bzw. Grundsätze): § 9 erstreckt die §§ 13 bis 21
  nicht auf Hochschullehrgänge, § 16 ändert kein Ergebnis der modellierten Funktionen (siehe aber B11).
* `ectsZulaessig` (Reduktion beim Master 1 bis 120), `jahresEctsZulaessig` (Fassungswechsel), `gesamtnote`, `zulassungGesamtpruefung`,
  `verbraucht`, `weitererAntritt`, `immanent`, `neuaufnahme`.

## Erledigung

| Fund | Was geschah |
|---|---|
| B1 | Kopf von `FHG/Antritte.lean` berichtigt: nur `weitererAntritt` rechnet ab 1. März 2012; die Funktionen ohne Stichtag sind genannt. |
| B2 | `bachelorEinrichtbar`, `masterAbschluss` und `bachelorAbschluss` haben einen Stichtag (davor `offen`); die Köpfe nennen, welche Funktionen keinen haben und warum. |
| B3 | `standardsRechtzeitig` und `modalitaetenRechtzeitig` geben `Option Bool` (`none` vor dem 1. Oktober 2021 bzw. 1. Jänner 2021). |
| B4 | Umbenannt in `kopierRecht`, mit Eingabe `einsichtRechtzeitigVerlangt`; `nein` heißt „kein Anspruch“, die Frage fragt nach dem Recht. |
| B5 | `abweichende_methode_monoton` beweist Monotonie in beiden Wertungen. |
| B6 | Die Bindung an die positive Beurteilung ist als Lesart gekennzeichnet; ohne sie antwortet `sperre` mit `offen` statt `keinAntragsrecht`. |
| B7 | `sperre` gibt `none`, wenn `bis` vor der Ablieferung liegt. |
| B8 | § 17 Abs 1 Satz 3 steht unter „Nicht modelliert“ mit Verweis auf `FHG.Antritte.immanent`. |
| B9, B10 | Abschnitte „Rechtsprechung“ berichtigt und um die fehlenden Abfragen ergänzt. |
| B11 | „Gegenstandslisten“ ersetzt: § 16 ist noch nicht modelliert. |
| B12 | Belassen: ohne § 54 Abs 2 UG bleibt die Antwort vor dem 2. Juli 2026 `offen`. |
| Integration | Module, Tabellenzeilen und Stand im Integrationsschritt ergänzt. |
