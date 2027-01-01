# Review: NÖ Gemeinde-Bezügegesetz, Nacharbeit (Optionsfälle, § 27, § 19, Hinterbliebene)

Keine Rechtsauskunft. Gegenprüfung durch einen zweiten Agenten (Claude) in zwei Schritten: zuerst nur Gesetzestext,
Rechtssätze, Fragen und Signaturen, dann das Modell. Geprüft: `AustrianLawLean/NOeGBezG/Amtsbezug.lean`,
`AustrianLawLean/NOeGBezG/Pension.lean`, `AustrianLawLean/NOeGBezG/Option.lean`, `AustrianLawLean/Fragen/NOeGBezG.lean`,
Befundeintrag in `site/beitraege/befunde/APneu.md`. Die Befunde der früheren Prüfung
(`reviews/2027-01-01-bezuege-noe-gemeinde.md`: 2015 als Beginn, Optionsfälle als „kein Anspruch“, Geltungsbereich, § 27,
Frage zur Stufe) sind als behoben bestätigt.

## Befunde und Erledigung

| # | Klasse | Befund | Erledigung |
|---|---|---|---|
| 1 | 1 | Vor 1998 mit unter zehn Jahren Ausgeschiedene: `beginn` und `hinterbliebeneNachTod` ließen offen, obwohl § 22 Abs 1 verneint | `beginn` gibt `keiner`, Hinterbliebene bei Tod ab 1. Juli 1998 `nein`; Beispiel |
| 2 | 1 | `hinterbliebeneNachTod` prüfte § 19 nicht | Tag des Ausscheidens ist Eingabe; Lesart im Kopf; beide Seiten der Grenze |
| 3 | 2 | Befundtext zum Übergang auf das Gesetz 1997 als Oder-Liste falsch | Modulkopf und Befundeintrag mit den Bedingungen des § 25 Abs 1 |
| 4 | 2 | Frage zum neuen Recht ohne Bedingung „am 30. Juni 1998 im Amt“ | Frage und Antwort ergänzt |
| 5 | 2 | § 24 Abs 3 letzter Satz im Code entschieden | als Lesart benannt, `optionsTausendstelProzentGerundet` als Gegenlesart, Beispiel bei 66 Monaten |
| 6 | 2 | § 27 Abs 2 verweist auf eine nicht gelesene Ausnahme | in Annahmen und Docstring genannt |
| 7 | 2 | `beitragLeistung` nicht für Sonderzahlungen | auf die monatliche Leistung beschränkt, Sonderzahlungen unter „Nicht modelliert“ |
| 8 | 3 | `pensionsProzent` gilt nicht für Optierende | Docstring ergänzt |
| 9 | 3 | Abfindungsfrage wendet den heutigen Wortlaut an | Antwort sagt es |
| 10 | 3 | nur ganze Prozent beim Amtsbezug | als Grenze im Kopf genannt |
| 11 | 4 | Name `optionsPromille` bei Tausendstel-Prozent | `optionsTausendstelProzent` |
| 12 bis 15 | 4 | Befundsätze weiter als die Sätze, Docstrings, Statutarstädte | Texte berichtigt |

## Offen

* Geltungsbeginn der Fassung: nicht festgestellt.
* Ausnahme nach § 27 Abs 2 (21. Übergangsbestimmungen zur GBDO-Novelle 2001): nicht gelesen.
* Entscheidungstexte des VwGH nicht gelesen, nur die Rechtssätze.
