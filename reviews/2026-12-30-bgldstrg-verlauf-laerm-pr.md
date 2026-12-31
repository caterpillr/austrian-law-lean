# Zweite Prüfung: Burgenländisches Straßengesetz 2005, §§ 6 und 37a bis 37d (30. 12. 2026)

Frischer Agent nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Blindantworten aus Gesetzestext, Fragen und Signaturen,
dann Modell, dann das frühere Review `2026-12-30-bgldstrg-verlauf-laerm.md`. Kein RIS-Zugriff. F1 bis F3 unten mit `#eval`
gegen den gebauten Stand nachgerechnet.

## Blindantworten

Fragen: Ja, Nein, Ja, Nein, wie im Modell. Schwellen „über“ drei und sechs Millionen; Karten 31. 5. 2007 und 2012; Pläne 31. 5. 2008
(Samstag) und 2013; Feststellung 30. 11. 2008 (Sonntag); Abschnitt seit 10. 2. 2007, § 6 Abs 3a seit 22. 12. 2018; § 37a Abs 1 erste
Frist offen (1. 11. 2005 oder 10. 3. 2007). Keine Abweichung. Nochmals gelesen ohne Rechenwirkung: §§ 37e, 40 Abs 2, 43 (keine
Funde); bei § 42 Abs 9 siehe F3.

## Funde

Pfade relativ zu `AustrianLawLean/BgldStrG/`.

| Nr | Klasse | Stelle | Fund | Vorschlag |
|---|---|---|---|---|
| F1 | 1 | `Verlauf.lean:139–142`, `aeusserungsrecht`; `Umgebungslaerm.lean:176–178`, `stellungnahmerecht` | Frühjahr 2020: Der Kopf (Zeile 34) lässt §§ 1 und 6 COVID-19-VwBG offen, gerechnet wird nur die Nichteinrechnung, ohne Neubeginn und ohne freien Tag am verlängerten Ende (`.am`). Auflage 10. 2. bis 23. 3. 2020: `aeusserungsrecht` ist schon am 3. 5. und Montag, 4. 5. 2020 `nein`; das verlängerte Ende liegt um Samstag, 2. 5. Bei Neubeginn am 1. 5. (§ 1 Abs 1, 42 Tage) liefe die Frist bis Mitte Juni; auch der 15. 5. ist `nein`. | Spätestes Ende mit freiem Tag (wie `endeAvgOderArt5`) und Neubeginn (wie `antragsfristAnhaengig`) rechnen; bis dahin `offen`; Beispiele. |
| F2 | 1 | `Verlauf.lean:154–162`, `weiterleitung` | Folge von F1: Die acht Tage werden ab dem 23. 3. verlängert, nicht ab dem verlängerten Ende der Auflage. `weiterleitung k true ⟨2020,3,23⟩ ⟨2020,5,9⟩` ergibt `nein`. Endet die Auflage erst am 4. 5., sind die acht Tage bis 12. 5. offen (bei Neubeginn noch später). | Acht Tage auch ab dem spätesten verlängerten Ende der Auflage rechnen (dafür `beginn` als Eingabe). |
| F3 | 2 | `Verlauf.lean:98`, `anhoerungDarfEntfallen`; Befund Zeile 41 | § 7 Abs 2a Satz 2 ist ein zweiter Entfallsgrund: „Ein nochmaliges Anhörungsverfahren gemäß § 6 Abs. 2 kann in diesen Fällen entfallen“ (nach Umweltprüfung; § 42 Abs 9: Baubeginn nach dem 1. 3. 2007). `anhoerungDarfEntfallen auflageBeginn .nein .nein .nein` ergibt trotzdem `some .nein` auf die Frage „Darf das Anhörungsverfahren entfallen?“. § 7 Abs 2a steht nur in `Baulast.lean` als nicht modelliert; hier fehlt jeder Hinweis. | Docstring und Name auf Abs 3a beschränken („nein heißt: nicht nach Abs 3a“), § 7 Abs 2a im Kopf und im Befund nennen, oder als Eingabe führen (dann `offen`/`ja`). |
| F4 | 3 | `Verlauf.lean:154–162`, `weiterleitung` | Ende Samstag, 1. 3. 2025, Tag 3. 3.: `ja`, obwohl die Auflage nach der Lesart der Verschiebung an diesem Tag noch läuft; für Tage vor dem Ende sagt die Funktion `offen`. | Bis zum gerückten Ende `offen`, oder im Docstring nennen. |
| F5 | 3 | `aeusserungsrecht`, `stellungnahmerecht` | `ende` wird nicht gegen die sechs Wochen geprüft: Bei zu kurzer Auflage (3. bis 23. 3. 2025) ergibt der 10. 4. `nein`, obwohl offen ist, ob die „Auflagefrist“ damit abgelaufen ist. | Im Docstring als Annahme: `ende` ist das Ende einer ordnungsgemäßen Auflage. |
| F6 | 3 | `Umgebungslaerm.lean:31` | „Für frühere Tage gibt das Modell `none`, mit einer Ausnahme“ stimmt nicht: `feststellungDrei`, `karteRechtzeitig` und `planRechtzeitig` geben für Tage vor dem 10. 2. 2007 `ja`. Die frühere Erledigung (F9) deckt nur die Doc-Kommentare. | Satz auf die Funktionen mit `Option` beschränken. |

Die übrigen Erledigungen des früheren Reviews halten.

## Erledigung

| Nr | Was getan wurde |
|---|---|
| F1 | `aeusserungsrecht` und `stellungnahmerecht` bleiben bis zum spätesten verlängerten Ende `offen` (`spaetestes2020`: Nichteinrechnung oder Neubeginn am 1. Mai 2020, mit freiem Tag). Beispiel mit der Auflage 10. 2. bis 23. 3. 2020. |
| F2 | `weiterleitung` nimmt den Auflagebeginn als Eingabe und rechnet die acht Tage auch ab dem spätesten Ende der Auflage. |
| F3 | Docstring, Befund und „Nicht modelliert“ beschränken die Aussage auf Abs 3a und nennen § 7 Abs 2a Satz 2. |
| F4 | Bis zum gerückten Ende der Auflage `offen`. |
| F5 | Docstring: `ende` ist das Ende einer ordnungsgemäßen Auflage. |
| F6 | Satz im Modulkopf auf die Funktionen mit `Option` beschränkt. |
