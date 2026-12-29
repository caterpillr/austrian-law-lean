# Review: Apostillegesetz und Konsularbeglaubigungsgesetz

Durchsicht vom 29. Dezember 2026 (Gesetzestext und Aussagen der Sätze). Klasse 1: keine Funde.

## Funde und Erledigung

| Fund (Klasse) | Erledigung |
|---|---|
| § 3 Z 4: ‚in ihrem Bundesland‘ fehlt als Eingabe (2) | Pflichtfeld `inEinemBundesland`; `false` gibt bei Z 4 und bei Kammern in Landesvollziehung `offen`, Beispiel dazu. |
| § 5 KBeglG nicht mit `vermerkErgebnis` verbunden (2) | Felder für elektronische Urkunde, Ausstattung und Verordnungsfall; ohne beides ausgeschlossen, bei der elektronischen Kopie `offen` (Lesart im Kopf). |
| Überholte Angaben zur Rechtsprechung (3) | Ergebnis der Abfragen mit Gerichten, Zahlen und Lücken eingetragen. |
| Befund zum Stichtag 1. Juli 2017 falsch formuliert (3) | Neu formuliert. |
| `verweigerung_bei_verdacht` beweist den Zweifel nicht (3) | Satz `verweigerung_bei_zweifel` und Beispiele. |
| Grenzfälle ohne Beispiel: Kammern, Registerauszug, außerhalb des Sprengels, falsche Tatsachen (3) | Beispiele ergänzt. |
| `Aussteller.gericht` und `bundesorgan` missverständlich (3) | Docstrings ergänzt. |
| Fragenkopf nennt die Verordnung; Frage zum Handelsgericht Wien nicht durch den Satz gedeckt (3) | Kopf gekürzt, Frage umgestellt, Befund sagt ‚nennt keinen Zuständigen ausdrücklich‘. |
| § 2 Z 2 KBeglG stillschweigend vorausgesetzt (3) | Annahme im Kopf. |
| `ja` heißt nur ‚nicht ausgeschlossen‘; Beispiel 1. 1. 2013; unbewiesene Gegenrichtung; Ausnahmen des Art 1; elektronische Kopie in der Antwort (4) | Alle übernommen. |
| Sätze ‚vor‘ dem Stichtag nur für einen Tag (3) | Für jedes Datum vor dem Stichtag bewiesen. |
| `hinweis_mangel_nur_bei_pflicht` schwächer als der Docstring (3) | Als Äquivalenz bewiesen. |
| Sätze, die nur eine Definition entfalten (3) | Im Docstring ausgewiesen. |

## Nachtrag aus der Schlussprüfung

| Fund (Klasse) | Erledigung |
|---|---|
| § 3 Z 3 nimmt nur den Präsidenten des Handelsgerichts Wien aus, nicht die Urkunden dieses Gerichts; das Modell gab dafür `offen` (2) | Zuständig ist der Präsident des anderen Gerichtshofs im Sprengel; Satz `zustaendig_handelsgericht_anderer_praesident`, Frage und Befund berichtigt. |
