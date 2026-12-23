# Review: StRegG § 7 und § 8 Abs 4 (register-straf-schiff), 23. 12. 2026

Geprüft: `AustrianLawLean/StRegG/Mitteilungen.lean`, `AustrianLawLean/Fragen/Register.lean` gegen den RIS-Text (nur gelesen, nicht gebaut).

## Befunde

1. **Klasse 1.** Modulkopf, `## Nicht modelliert`: „§ 7 Satz 2 und § 2 Abs 2 bis 4 (Mitteilungen über den Vollzug und das Ende der Strafe,
   Zuständigkeit der Gerichte)“. § 7 hat nur einen Satz. § 2 Abs 2 betrifft als getilgt geltende Altverurteilungen, Abs 3 ist aufgehoben,
   einen Abs 4 gibt es nicht. Vorschlag: Die Mitteilungen der Gerichte stehen in § 4 Abs 1 und 2; so benennen, § 2 Abs 2 eigens (Altverurteilungen).
2. **Klasse 1.** `ausschliessend_beendet` und Befund „Eine bereits mitgeteilte ausschließende Entscheidung beendet die Pflicht“: Der Satz
   beweist nur das eine Beispiel `[.d, .l, .m]`. Der Docstring („gleich an welcher Stelle der Liste“) und der Befund behaupten eine Allaussage.
   Vorschlag: `(x ∈ l) → ausschliessend x = true → benachrichtigungPflicht b n l = false` beweisen (über `List.any_eq_true`).
3. **Klasse 2.** `vermerkPflicht`: Der Vermerk besteht nur „bis zur rechtskräftigen Entscheidung über den Antrag“; dafür gibt es keine Eingabe.
   Wird nach sieben Monaten rechtskräftig entschieden, ist `innerhalbSechsMonaten = false` und das Ergebnis weiter `.ja`. Der Docstring sagt zudem
   „ergangen“, nicht „rechtskräftig“. Vorschlag: Tatsache `rechtskraeftigEntschieden` (dann `.nein`) ergänzen, mindestens die Annahme
   „Verfahren noch anhängig“ in Docstring und in `frage_vermerk_ausland_verzoegert` nennen („bis zur rechtskräftigen Entscheidung“ ist nicht bewiesen).
4. **Klasse 2.** `vermerkPflicht`: § 8 Abs 4 setzt einen Antrag „gemäß Abs. 1“ voraus, und Abs 1 Satz 2 nimmt Einträge nach § 2 Abs 1 Z 9 aus.
   Z 9 sind gerade ausländische Verurteilungen (EU, Vereinigtes Königreich), für die das Modell bei `auslaendisch = true` `.ja` liefern kann.
   `## Nicht modelliert` erwähnt die Ausnahme, Definition und Frage nennen die Annahme nicht. Vorschlag: Eingabe oder ausdrückliche Annahme an beiden Stellen.
5. **Klasse 2.** `benachrichtigungPflicht` / `bereitsMitgeteilt`: Jede mitgeteilte Entscheidung a, e, f, i, j, l schließt aus, ohne Bezug zur
   Verurteilung. Hat die Person mehrere (oder eine bedingte Nachsicht und eine bedingte Entlassung), ist offen, ob etwa die endgültige Nachsicht
   zu einer anderen Verurteilung die Pflicht beendet; naheliegend ist die Lesart „zur betreffenden bedingten Verurteilung“ (vgl. „für die in
   Betracht kommende Entscheidung“). Vorschlag: Annahme nennen: Die Liste enthält nur Entscheidungen zur betreffenden Verurteilung.
   Ebenso offen und ungenannt: ob gleichstehende ausländische Entscheidungen (§ 2 Abs 1 Z 6) als „in Z 4 vorgesehene“ zählen.
6. **Klasse 2.** `bewaehrungshelfer_schliesst_nicht_aus`: Der Befund sagt „die übrigen Buchstaben tun das nicht“, bewiesen ist nur b.
   Vorschlag: Satz `ausschliessend x = false → benachrichtigungPflicht true true [x] = true`.
7. **Klasse 2.** Befund „Feststehende Ausschlüsse schlagen offen“: Er sagt „ergibt die Vermerkpflicht `nein`“, zitiert aber
   `vermerk_feststehend_nicht_offen`, das nur `≠ .offen` beweist (auch `.ja` wäre damit verträglich). Die Aussage folgt aus `vermerk_inland_nein` und
   `vermerk_innerhalb_nein`. Vorschlag: diese beiden zitieren oder den Satz auf `= .nein` verschärfen.
8. **Klasse 3.** § 8 Abs 4 Satz 2 („Der Antragsteller ist entsprechend in Kenntnis zu setzen.“) fehlt im Zitat und steht weder im Modell noch unter
   `## Nicht modelliert`. Das Zitat setzt nach „vermerken“ einen Punkt, der im RIS-Text fehlt (Zitat-Gate prüfen).
9. **Klasse 3.** Modulkopf „Wörtlich geprüft gegen den RIS-Text: offen (siehe PR-Text …)“: Arbeitsnotiz; nach `tools/zitate.py` ersetzen.
10. **Klasse 3.** `Entscheidung.h`: Der Docstring lässt die dritte Alternative von lit h weg (die Gefährlichkeit besteht nicht mehr).

## Geprüft ohne Befund

- Zitate § 7 Satz 1, § 8 Abs 4 (bis auf den Punkt) und § 2 Abs 1 Z 4 a, e, f, i, j, l stimmen mit dem RIS-Text; ebenso die »…«-Teile des Rechtssatzes 2011/01/0186.
- `ausschliessend` enthält genau a, e, f, i, j, l; `benachrichtigungPflicht` bildet die drei Voraussetzungen sonst richtig ab.
- `vermerkPflicht`: Tatsachen vor Wertung, Ergebnistyp `Wertung`, `.offen` wird nicht auf `Bool` gepresst.
- `ohne_bedingung`, `ohne_neue_verurteilung`, `mehr_mitteilung_nie_mehr_pflicht`, `vermerk_inland_nein`, `vermerk_innerhalb_nein`: Name und Aussage passen.
- Fragen: alle vier Antworten beginnen mit Ja oder Nein und stimmen mit dem Modell überein (Vorbehalte in 3 und 4).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 | Nicht modelliert: § 4 Abs 1 und 2 und § 2 Abs 2 genannt; § 7 hat nur einen Satz, Verweis korrigiert. |
| 2 | `ausschliessend_beendet_allgemein` beweist die Allaussage (Element der Liste, gleich welche Stelle). |
| 3 | Eingabe `anhaengig` ergänzt; `vermerk_nicht_anhaengig_nein`; Docstring und Frage nennen die Annahme. |
| 4 | Annahme „kein Eintrag nach § 2 Abs 1 Z 9“ in Docstring, Nicht modelliert und Frage. |
| 5 | Annahmen zu § 7 (Liste nur zur betreffenden Verurteilung; ausländische Entscheidungen nach Z 6 offen) in Nicht modelliert. |
| 6 | `nicht_ausschliessend_erlaubt_nicht` für alle Buchstaben mit `ausschliessend x = false`; lit b weiter als Beispiel. |
| 7 | `vermerk_feststehend_nein` beweist `= .nein`; Befund zitiert die Einzelsätze. |
| 8 | Satz 2 des Absatzes im Kopf zitiert und als nicht modelliert genannt; Punkt aus dem Zitat entfernt. |
| 9 | Arbeitsnotiz im Kopf durch Hinweis auf die ausstehende `zitate.py`-Prüfung ersetzt. |
| 10 | lit h: dritte Alternative im Docstring ergänzt. |
