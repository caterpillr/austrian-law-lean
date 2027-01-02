# Review: TÄKG Mitgliedschaft, Wahlen, Wohlfahrtsfonds, Disziplinarstrafen

Keine Rechtsauskunft. Siehe README.

Gegenstand: `AustrianLawLean/TAeKG/Mitgliedschaft.lean`, `Wahlen.lean`, `Fonds.lean`, `Strafen.lean` und
`AustrianLawLean/Fragen/Tieraerztekammer.lean`. Grundlage: der Gesetzestext in der am 31. Dezember 2026 geltenden Fassung, zu
§ 50 und § 80 auch die früheren Fassungen. Die eigenen Antworten auf die Fragen wurden vor dem Lesen der Module gebildet; sie
stimmen im Ergebnis mit den Modellen überein. Die Rechtsprechung wurde nicht erneut nachgelesen. Gelesen, nicht gebaut.

## Befunde

| Nr | Klasse | Datei, Deklaration | Quelle | Befund | Vorschlag |
|---|---|---|---|---|---|
| 1 | 2 | `TAeKG/Mitgliedschaft.lean`, `ordentlich`, `Person`, `umlagebefreit`; Antwort zu `frage_tk_arbeitssuchend` | § 9 Abs 2 Z 1: „die Berufseinstellung oder – im Falle von Gesellschaftern einer Tierärztegesellschaft – die Beendigung des Gesellschaftsverhältnisses der Tierärztekammer erklärt hat“ (die Mitgliedschaft endet) | `Person` hat keine Eingabe für die Erklärung. Wer arbeitssuchend gemeldet ist, Pflichtmitglied war, noch in der Liste steht und die Berufseinstellung erklärt hat (genannter Tag verstrichen), ist nach `ordentlich` weiter Mitglied, `umlagebefreit` gibt `some true`. Der Doc-Kommentar sagt „solange er in der Liste steht“ und nennt nur die Streichung als Ende; die Antwort zur Frage ebenso. | Eingabe `endeErklaert` (Erklärung wirksam, `letzterTag` verstrichen), die `ordentlich` auf `false` setzt, mit Beispiel; Doc-Kommentar und Antwort um die Erklärung ergänzen. Wenigstens als Annahme nennen. |
| 2 | 3 | `TAeKG/Fonds.lean`, `## Befunde`, dritter Punkt | `nachzahlung_lesarten` | „die Lesarten gehen ab zwei Jahren auseinander“ und „ab zwei Jahren gibt das Modell `none`“ sind Allaussagen; bewiesen ist ein Beispiel mit zwei Jahren (bei zwei Beträgen von 0 ist das Ergebnis `some 0`). | „Bei zwei Jahren zu je 1000 Euro gehen die Lesarten auseinander; das Modell gibt dort `none`.“ |
| 3 | 4 | `TAeKG/Disziplinar.lean`, `## Nicht modelliert` | neue Module desselben Gesetzes | Der Kopf nennt § 63 und die Strafen des § 64 als nicht modelliert; `TAeKG/Strafen.lean` modelliert sie jetzt. | Auf `TAeKG.Strafen` verweisen. |
| 4 | 4 | `TAeKG/Strafen.lean`, Zeile „Fassung“ | `@key 20007942/p61/abs2`, `@key 20007942/p84/abs3` | § 61 (`NOR40233151`) und § 84 (`NOR40141901`) sind modelliert, fehlen aber unter „Fassung“ und im Rechtsstand; eine Änderung würde nicht auffallen. | Beide Dokumentnummern ergänzen und die Stand-Einträge anlegen. |
| 5 | 4 | `TAeKG/Strafen.lean`, `streichungNichtAusgeschlossen`, `## Nicht modelliert` | § 68 Abs 3: „Die Disziplinarstrafe der Streichung aus der Tierärzteliste darf nur einstimmig verhängt werden.“ | Die zweite Schranke der Streichung neben § 64 Abs 9 ist weder gerechnet noch genannt. | Unter „Nicht modelliert“ nennen. |

## Erledigung

| Fund | Was getan wurde |
|---|---|
| Klasse 2 | `Person.endeErklaert` ergänzt, Docstring, Frage und Antwort angepasst. |
| Klasse 3 | Befund auf das Beispiel beschränkt. |
| Klasse 4 | `Disziplinar.lean` verweist auf `Strafen.lean`; §§ 61 und 84 in Fassungszeile und Stand; § 68 Abs 3 ist noch nicht modelliert. |

## Nachtrag der Schlussprüfung

| Klasse | Fund | Was getan wurde |
|---|---|---|
| 1 | `regelalter`, `altersanspruch`: § 50 gilt nach § 86 Abs 7 seit 1. Juni 2021, das BGBl. I Nr. 171/2021 erschien erst am 26. August 2021. Für Berufsausübende rechnete das Modell in der Zwischenzeit ohne Hinweis mit 65 statt 68. | In dieser Zeit `none`, außer beide Fassungen gehen gleich aus; Beispiele an den Grenzen. |
| 3 | `einladungInHoechstfrist`: Satz im Kommentar verstümmelt. | Berichtigt. |
