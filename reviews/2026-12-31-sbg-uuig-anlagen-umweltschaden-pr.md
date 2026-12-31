# Zweites Review: Salzburger UUIG, §§ 1–15 und 35–45 (31. 12. 2026)

Unabhängige Gegenprüfung in zwei Schritten (erst Normtext und Fragen mit Signaturen, dann Modell; das erste Review
`reviews/2026-12-31-sbg-uuig-anlagen-umweltschaden.md` erst danach gelesen). Gegenstand: `SbgUIG/{Anlagen,Umweltschaden,Strafen}.lean`,
`Fragen/SalzburgAnlagenUmweltschaden.lean`, Prüfblatt. Quellen: zwischengespeicherte RIS-Texte (Gesamtfassung und Einzeldokumente) und die
gespeicherten Seiten; keine neue RIS-Abfrage. Die Ergebnisse der Funde 1, 2 und 4 wurden mit `#eval` nachgerechnet. Nicht geprüft: die
Novellentexte im Landesgesetzblatt (LGBl. Nr. 33/2021 nur über die Fassungen davor und danach), der Wortlaut der EG-PRTR-Verordnung und der
Industrieemissionsrichtlinie, der Wortlaut des COVID-19-VwBG (nur nach der Wiedergabe in `Grundlagen/GrundverkehrFrist.lean`), Rechtsprechung
über die gespeicherten Abfragen hinaus. Klassen: 1 falsches Ergebnis, 2 irreführend oder Bedingung fehlt, 3 gering oder Prosa.

## Klasse 1

1. **„Beruflich“ fehlt weiterhin bei lit a und beim Boden** (`Umweltschaden.tatbestand35`, `tatbestand35Woertlich`). § 35 Abs 1 Z 1 lit a
   verlangt eine „im Anhang 2 angeführte berufliche Tätigkeit“, Z 2 eine „in den Z 11 bis 13 des Anhangs 2 angeführte berufliche Tätigkeit“,
   und § 36 Z 2 verlangt dafür eine wirtschaftliche Tätigkeit, Geschäftstätigkeit oder ein Unternehmen. Die Erledigung von Fund 1 des ersten
   Reviews hat `beruflich` nur in lit b eingebaut. `tatbestand35 .natur ⟨.ja, .nein, .nein, .nein⟩ = .ja`, ebenso
   `tatbestand35 .boden ⟨.ja, .ja, .nein, .nein⟩ = .ja`, und `sachlich` sagt `.anzuwenden`. `anhang2` ist als „Tätigkeit des Anhangs 2“
   beschrieben, ohne das Merkmal. Vorschlag: `t.beruflich` in beide Zweige (auch in der wörtlichen Lesart) oder die zwei Felder ausdrücklich
   als „berufliche Tätigkeit des Anhangs 2“ führen.
2. **Stellungnahmefrist im Frühjahr 2020: sicheres „nein“** (`Anlagen.verfahrensfrist`, `stellungnahmeRechtzeitig`). Nach § 1 Abs 1
   COVID-19-VwBG beginnen unterbrochene Fristen in anhängigen Verfahren am 1. Mai 2020 **neu zu laufen**, hier also 1. Mai plus 42 Tage
   (12. Juni 2020). `verfahrensfrist` reicht an `spaeter` nur den Tag des Neubeginns (`⟨2020, 5, 1⟩`) statt des neu berechneten Endes weiter;
   das späteste Ende ist damit nur das um die nicht eingerechneten Tage verlängerte. `stellungnahmeRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 6, 1⟩`
   ergibt `.nein`, richtig wäre `.offen`. Die übrigen Module geben `covidNeubeginn.plusTage tage` weiter, `zweiWochen` rechnet richtig mit dem
   15. Mai. Vorschlag: `Datum.plusTage ⟨2020, 5, 1⟩ (ende.toTag - beginn.toTag)` und ein Beispiel dazu.

## Klasse 2

3. **Falsche Aussage zur Vorfassung des § 15** (Kopf `SbgUIG/Strafen.lean`). „Dieselben Strafrahmen und Tatbestände (in Z 7 fehlt nur der
   Verweis ‚gemäß § 12 Abs 9‘)“. `LSB40016181` sagt in Z 7 „**Störfälle** und Unfälle mit erheblichen Umweltauswirkungen“, die geltende Fassung
   „**Vorfälle** und Unfälle … gemäß § 12 Abs 9“. Der Tatbestand hat sich also auch im Wort geändert; `strafe15 … .bericht` antwortet für Tattage
   von 2014 bis 2021 nach der alten Fassung. Vorschlag: den Unterschied so nennen.
4. **Eingaben vor dem auslösenden Ereignis ergeben ein sicheres „ja“** (`mitteilungRechtzeitig`, `erklaerungRechtzeitig`). § 10 Abs 1
   („nach der Veröffentlichung“) und § 43 Abs 4 Z 2 („ab der erstmaligen Veröffentlichung“): `mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩`
   und `erklaerungRechtzeitig (some ⟨2024, 3, 1⟩) none ⟨2024, 2, 1⟩` ergeben `.ja`. Fund 14 des ersten Reviews wurde nur bei
   `stellungnahmeRechtzeitig` und `zukunftstechnikDauerZulaessig` erledigt. Vorschlag: `.offen`.

## Klasse 3

5. **§ 45 ohne § 52 Abs 4** (`strafe45`). Die §§ 35 bis 47, also auch die Pflichten und die Strafbestimmung, sind auf Schäden aus Emissionen
   vor dem 1. Juli 2010 nicht anzuwenden. `strafe45` prüft nur den Tattag und nennt auch für einen solchen Altschaden einen Rahmen. Als Annahme
   nennen (Schaden fällt unter den Abschnitt, `abschnitt4`).
6. **§ 3 Abs 1 zu weit markiert** (`aenderung`, `@key …/p3/abs1`). Modelliert ist nur die wesentliche Änderung; Errichtung, Betrieb und
   Sanierungskonzept nach § 10 Abs 4 fehlen und stehen nicht unter „Nicht modelliert“.
7. **§ 41 Abs 5 Z 2** (`nachfolgerHaftet`). „Deren Rechtsnachfolger“: Ob der Vorgänger selbst nach Z 1 haften müsste (Zustimmung oder
   Duldung), ist weder Eingabe noch genannte Lesart.
8. **Docstring `lesarten_ohne_zustimmung`**: „gehen nur auseinander, wenn er zugestimmt hat“. Bewiesen ist nur die Gleichheit bei `.nein`;
   bei offener Zustimmung gehen sie auch auseinander (`.offen`, `.ja`, `.nein`).
9. **`frage_information`**: „nennt dafür einen Absatz, der eine andere Pflicht regelt“. Zitiert ist eine andere **Ziffer** (§ 38 Abs 1 Z 2
   statt Z 1).

## Die drei Verweise in §§ 15 und 45

Am Wortlaut bestätigt. § 37 Abs 1 Z 1 ist die Vermeidung, Z 2 die Information; § 38 Abs 1 Z 1 ist die Information, Z 2 die Vorkehrungen.
§ 45 Abs 1 Z 1 verweist für den eingetretenen Schaden auf § 38 Abs 1 Z 2 (der Verweis auf § 37 Abs 1 Z 2 für die Gefahr stimmt), Z 2 für die
Vermeidung auf § 37 Abs 1 Z 2. Für § 45 ist nach dem Prüfblatt nur eine Fassung seit 2010 vorhanden. § 15 Abs 1 Z 4: In der Fassung 2014
(`LSB40016177`) stand die Anpassungspflicht des Inhabers im dritten Satz des § 10 Abs 2, seit 2021 in Abs 2b; Abs 2 verpflichtet nur noch die
Behörde. Die Abgrenzung mit dem 7. April 2021 und `offen` ist vertretbar.

## Ohne Befund

Schwellen und Grenzfälle des § 1 Abs 1; `aenderung`, `genehmigung`; Rückwärtsfrist des § 3 Abs 2; Strafrahmen, Wiederholungsfall und
Gerichtsvorbehalt in §§ 15 und 45; `ausschluss` (Z 7 nur Natur), zeitlicher Teil; § 39 Abs 3; § 41 Abs 1 bis 3; § 42 Abs 2 und 5.
Prüfblatt: „no effect“ bei §§ 9, 14, 32–34 und 48–50 nachgelesen, bestätigt. Das Prüfblatt führt § 10 Abs 7 und § 12 Abs 4 bis 7 noch als
modelliert, die Module nicht mehr.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `tatbestand35` verlangt in lit a, lit b und beim Boden die berufliche Tätigkeit. |
| 2 | `verfahrensfrist` rechnet den Neubeginn ab 1. Mai 2020 mit der vollen Dauer; Beispiel dazu. |
| 3 | Kopf von `Strafen.lean` nennt auch ‚Störfälle‘/‚Vorfälle‘. |
| 4 | Eingang vor dem Auslöser: `offen` (`mitteilungRechtzeitig`, `zweiWochen`). |
| 5 | Annahme im Docstring von `strafe45`. |
| 6 | Docstring von `aenderung` nennt, was fehlt. |
| 7 | Lesart im Docstring von `nachfolgerHaftet`. |
| 8 | Docstring des Satzes berichtigt. |
| 9 | Frage berichtigt. |
