# Unabhängiges Review vor dem PR: StBSpG-DVO, Berg- und Schiführerausbildung (Steiermark)

Dateien: `AustrianLawLean/StBSpGDVO/*.lean`, `AustrianLawLean/Fragen/StBSpGDVO.lean`. Vorgehen: zuerst Verordnungstext und
Fragen, eigene Antworten, dann das Modell. Keine Abfrage an das RIS, kein Lake-Bau (die Ergebnisse unten folgen aus den
Definitionen, sie sind nicht mit `#eval` nachgerechnet). `python3 tools/zitate.py` über die Module meldet OK. §§ 3, 11, 18, 25, 32
wurden in der zwischengespeicherten Gesamtfassung gelesen. Das StBSpG selbst wurde nicht gelesen.

## Klasse 1 (falsches Ergebnis)

### 1.1 Eignungstest kennt den ersetzten schisportlichen Teil nicht
`Eignungstest.lean`, `eignungstestAm`.

§ 34 Abs 2 Satz 1 und § 35 Abs 2 und 3 ersetzen „den schisportlichen Teil der Aufnahmeprüfung“ (Schiführerausbildung,
Diplomschilehrer-Abschlussprüfung). `eignungstestAm` verlangt dennoch immer den Aufstieg mit Tourenschi (§ 8 Abs 2 Z 1):
Mit `aufstiegHm = 0` ergibt sich `some .nein`, auch bei einer Person, der `Anerkennung.ersetztBergfuehrer` für
`.schisportlicherAufnahmeteil` `some .ja` gibt. Die beiden Funktionen widersprechen sich, und weder Kopf noch Docstring nennen
die Ausnahme. Welche Teile des Wintertests „schisportlich“ sind (jedenfalls naheliegend Z 1 und 2), sagt der Text nicht.

Behebung: Eingabe für die Anerkennung; ist der Teil ersetzt, darf der fehlende Aufstieg nicht `nein` ergeben (Aufstieg
entfällt, oder `offen`, soweit die Zuordnung unklar ist).

## Klasse 2 (Aussage zu weit oder Bedingung fehlt)

### 2.1 Prüfung ersetzt ohne „positiv abgelegte Abschlussprüfung“
`Anerkennung.lean`, `Vorbildung.bspaBergfuehrer`, `ersetztBergfuehrer`.

Der Konstruktor steht für „Lehrgang bzw. Abschlussprüfung“, und eine Eingabe zur Prüfung gibt es nicht. § 34 Abs 1 lässt die
erfolgreiche Teilnahme am Lehrgang nur die Teilnahme am Ausbildungslehrgang ersetzen; die Prüfung ersetzt nach § 35 Abs 1 erst
die „positiv abgelegte Abschlussprüfung“. Wer `.bspaBergfuehrer` wegen der Teilnahme wählt, erhält für `.ganzePruefung`
`some .ja`. Ebenso deckt bei `.ivbv` das eine Feld `alleWinterSommer` Kursteile (§ 34 Abs 3) und Prüfungen (§ 35 Abs 4).
Behebung: eigene Eingabe für die abgelegte Prüfung (wie `skAusbildung`/`skPruefung` getrennt sind), oder im Docstring klar
sagen, dass die Wahl der Vorbildung bei Prüfungsteilen die bestandene Prüfung voraussetzt.

### 2.2 Praxis mit 8 und 7 Tagen: die naheliegende Gegenlesart fehlt
`Lehrgang.lean`, `bergfuehrerPraxis`, Lesart 3; `Fragen/StBSpGDVO.lean`, `frage_stmk_praxis_ungleich`.

§ 6 Abs 2 verlangt eine „mindestens 14-tägige Praxis (zur Hälfte im Sommer und im Winter)“. 8 Sommer- und 7 Wintertage
enthalten 7 und 7, also eine Praxis, die beides erfüllt; das Mehr schadet bei einem Mindestmaß nach dieser Lesart nicht.
Dasselbe gilt für jedes Paar mit mindestens je 7 Tagen. Antwort und Kopf nennen nur, die Verordnung sage nichts zu ungleichen
Teilen. `offen` ist als vorsichtige Lesart vertretbar, die Gegenlesart sollte aber im Kopf und in der Antwort stehen (oder das
Ergebnis `ja` sein).

## Klasse 3 (ungenau)

* 3.1 `frage_ausbildung_90`: Die 33 Tage werden als feststehend ausgegeben. Nur § 6 Abs 1 Z 1 sagt „mindestens“, Z 2 bis 5
  sagen „im Ausmaß von“; die Lesart steht nur im Kopf von `Lehrgang.lean` (Nr. 6). In der Antwort „nach der Lesart des Modells“
  ergänzen.
* 3.2 `Pruefung.lean`, `zulassungCanyoning`: Die Anwendung von § 36 (Anerkennung ersetzt den Kurs) steht nur in Lesart 3; der
  Docstring sagt nur „Kurs“, ein Feld oder Hinweis, dass `kurs` die anerkannte Ausbildung einschließt, fehlt. Mit
  `kurs = false` trotz anerkannter Ausbildung kommt `.nein`.
* 3.3 `Pruefung.lean`, `folgeSportkletternAm` mit `theorie = []` und `praktischNegativ = false` ergibt `some .bestanden`, ohne
  dass irgendeine Beurteilung vorliegt; `Ausbildung.folgeAm` gibt für die leere Liste `none`.
* 3.4 `Pruefung.lean`, `zulassungSportklettern`: `anerkannt38` sagt nicht, dass bei § 38 Abs 2 das dreitägige Modul dazugehört.

## Klasse 4 (Kosmetik)

* `Ausbildung.lean`, Kopf: Der Punkt zu § 6 Abs 1 steht unter „Zitate (wörtlich)“, ist aber eine Umschreibung.
* `Ausbildung.lean` und `Nachweise.lean`: „keine Abfrage nach Normen“; die übrigen Köpfe berichten Abfragen vom 30. Dezember
  2026 mit null Rechtssätzen. Angleichen.
* `Lehrgang.lean`, Kopf: Lesarten in der Reihenfolge 1, 2, 3, 6, 4, 5.
* `Pruefung.lean`, `kundmachungRechtzeitig`: Für einen Termin kurz nach dem 13. November 2023 wird eine Frist geprüft, die vor
  dem Inkrafttreten ablief (Ergebnis `nein`).

## Geprüft und übereinstimmend

Zwei Gegenstände „nicht genügend“ (ganze Prüfung), dritte Wiederholung (nein), 5 Mio. Euro (nein), 39 Einheiten (nein),
16. Mai für den 15. Juni 2024 (verspätet), praktische Teilprüfung Sportklettern (ganze Prüfung), 14 Felstouren (nein), alter
Lehrplan (Ergänzungsprüfung; Lehrauftritt entfällt bei Instruktor bzw. Trainer), VAVÖ ohne Wintermodule (nein). Kurssummen
60 und 33, Fachmindestmaße des § 4 Abs 1, Grenzen der §§ 8, 15, 22, 29 und 36 Abs 3, §§ 37 bis 39.

Stichprobe „ohne Rechtsfolge“ aus dem Prüfblatt: §§ 11, 25, 32 (Ablauf der Prüfung, Prüfungsstoff, Protokoll, Einsicht):
zu Recht nicht modelliert.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | `eignungstestAm` hat die Eingabe `schisportlichErsetzt`; ein fehlender Aufstieg gibt dann `offen` statt `nein`. Lesart 6 im Kopf. |
| 2.1 | `Nachweise34` hat `abschlusspruefungBestanden` (§ 35 Abs 1) und `allePruefungen` (§ 35 Abs 4), mit Beispiel. |
| 2.2 | Gegenlesart im Kopf von `Lehrgang.lean` und in der Antwort; Ergebnis bleibt `offen`. |
| 3.1 | Lesart in der Antwort genannt. |
| 3.2, 3.4 | Docstrings ergänzt. |
| 3.3 | `folgeSportkletternAm` ohne jede Beurteilung gibt `none`. |
| 4 | Zitatüberschrift berichtigt, Lesarten neu geordnet, Kundmachungsfrist vor Inkrafttreten gibt `none`. Die abweichenden Judikaturvermerke bleiben: dort wurde keine Abfrage nach Normen gemacht. |
