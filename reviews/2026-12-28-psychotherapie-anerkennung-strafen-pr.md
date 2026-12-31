# Zweite Gegenprüfung PThG 2024: Anerkennung, Dienstleistung, Berufssitz, Strafen (ohne Build)

Ergebnis: 0 × Klasse 1, 2 × Klasse 2, 3 × Klasse 3, 3 × Klasse 4. Erst aus dem Gesetzestext gelöst, dann mit dem Modell verglichen.
Übereinstimmung bei den Grenztagen (§ 28 Abs 3 und 5, § 34 Abs 2 und 4, § 36 Abs 2, Inkrafttreten §§ 17 und 55), bei den Höchstmaßen,
§ 55 Abs 5, den Berufssitzzahlen samt Altbestand, den Antritten nach § 31 und den Fragen. Die Verweise in § 55 Abs 4 Z 2
(Meldepflicht steht in § 17 Abs 4) und § 59 Abs 2 (Grenze steht in § 37 Abs 2) sind am Wortlaut bestätigt. Bei § 34 Abs 7 Z 1 stimmt
das Belegte: Abs 5 enthält nur die Monatsfrist für die Eignungsprüfung, die Entscheidungsfristen stehen in Abs 4.
Prüfblatt: §§ 5, 51 und 66 („keine Wirkung“) nachgelesen, bestätigt.

## Klasse 2

1. `PsychThG/Berufssitz.lean`, `ortsZahlZulaessig` (`berufssitze + arbeitsorte == 0` → `.nein`).
   § 24 Abs 2: Wurde mit dem Antrag die Nichtausübung gemeldet, „so kann bis zur Meldung des Zeitpunktes der Aufnahme der
   Berufsausübung auf die Bekanntgabe eines Berufssitzes bzw. Arbeitsorts … verzichtet werden“. Für diese Eingetragenen ist das
   sichere „nein“ falsch; `PsychThG.Eintragung` führt den Verzicht bereits (`offen`).
   Fix: Eingabe `nichtausuebungGemeldet`; dann bei null Orten `.offen`, im Kopf § 24 Abs 2 nennen; Beispiel dazu.
2. `PsychThG/Anerkennung.lean`, `taetigkeitImLehrgang` und `lehrgangZulaessig`.
   § 29 Abs 4: „dürfen nur Tätigkeiten … ausüben, die in unmittelbarem Zusammenhang …“, § 29 Abs 2: „bedarf der schriftlichen
   Zustimmung“. Beides sind notwendige Bedingungen. `taetigkeitImLehrgang .ja = .ja` (eine Identität) und
   `lehrgangZulaessig true true = true` geben ein sicheres Ja (Abs 1 und 5 sind nicht geprüft).
   Fix: `Wertung.und unmittelbarerZusammenhang .offen`; `lehrgangZulaessig` in `zustimmungErfuellt` umbenennen.

## Klasse 3

3. `PsychThG/Dienstleistung.lean`, `meldungDeckt`: Bei wesentlicher Änderung sicher `.nein`. § 34 Abs 3 Z 2 verlangt nur, die
   Meldung „unverzüglich zu erstatten“; dass die Tätigkeit bis dahin unzulässig ist, sagt er nicht.
   Fix: `.offen`, oder die strenge Lesart im Kopf nennen.
4. `PsychThG/Anerkennung.lean`, Kopf „Zeitlicher Geltungsbereich“, `entscheidungRechtzeitig`: Nach § 63 Abs 1 sind am 1. Jänner 2025
   anhängige Verfahren nach altem Recht weiterzuführen. Die Funktion stellt auf das Einlangen der vollständigen Unterlagen ab und
   antwortet so auch für einen 2024 gestellten, 2025 vervollständigten Antrag nach neuem Recht.
   Fix: im Kopf nennen („Antrag ab 2025 vorausgesetzt“) oder den Antragstag als Eingabe führen.
5. `site/fehler/pthg-34-abs-7-z-1-verweis-abs-5.md`: `art: Verweis auf das falsche Ziel` behauptet einen Fehler, der Text sagt selbst,
   ein Redaktionsversehen sei nicht belegt. Fix: `art` etwa „Verweis erfasst die Entscheidungsfristen nicht“. Der Satz „Schweigt die
   Behörde dagegen schon vor der Entscheidung, sind die Fristen des Abs 4 verstrichen“ ist schief; gemeint: „Sind die Fristen des
   Abs 4 ohne Entscheidung verstrichen …“. Die Seite sagt auch, der Wortlaut decke den Beginn bei nicht ermöglichter Eignungsprüfung,
   das Modell gibt `offen`: den Grund dazuschreiben.

## Klasse 4

6. `site/fehler/pthg-55-abs-4-z-2-verweis-17-abs-5.md`, Kopf: `modul` nennt noch `PsychThG/Berechtigung.lean`, gerechnet wird in
   `PsychThG/Strafen.lean`. Fix: Feld nachziehen.
7. `PsychThG/Anerkennung.lean`, `einzustellen`: Ein Antragstag nach dem Prüftag wird gelesen. Aussetzung 15.1.2027, Prüftag 1.3.2027,
   `some 1.2.2029` ergibt `.ja`, lange vor Ablauf der zwei Jahre. Fix: Antrag nach `tag` wie `none` behandeln.
8. `PsychThG/Eintragung.lean`, „Nicht modelliert“: Nach der Änderung fehlt dem zweiten Satz das Prädikat („Die Liste der Daten (§ 23),
   die Ruhens- und Entziehungsregeln … : Wer gestrichen ist …“). Fix: „… sind hier nicht modelliert“.

Keine Rechtsauskunft.

## Erledigung

| Nr | Klasse | Was geschah |
|---|---|---|
| 1 | 2 | Behoben: `Praxis.nichtausuebungGemeldet`; ohne jeden Ort dann `offen`, Beispiel ergänzt. |
| 2 | 2 | Behoben: `taetigkeitImLehrgang` höchstens `offen`; `lehrgangZulaessig` (Anerkennung) heißt `zustimmungErfuellt`. |
| 3 | 3 | Behoben: wesentliche Änderung `offen`. |
| 4 | 3 | Im Kopf genannt (§ 63 Abs 1 und 2, Antrag ab 2025 vorausgesetzt). |
| 5 | 3 | Art, Satz und Begründung auf der Fehlerseite geändert. |
| 6 | 4 | `modul` nachgezogen. |
| 7 | 4 | Behoben: ein Antrag nach dem Prüftag zählt am Prüftag nicht. |
| 8 | 4 | Satz ergänzt. |
