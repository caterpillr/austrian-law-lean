# Review: Oö. Gemeinderechts-Novelle 2026 (LGBl. Nr. 121/2026), PR-Fassung

Geprüft: Diff gegen den Text des LGBl. Nr. 121/2026 (Art I und VI) und die Fassung bis 31. Dezember 2026 aus dem
RIS-Zwischenspeicher; betroffene Altmodule unter `OoeGO/` und `Fragen/`. Ohne `lake` und ohne RIS-Abfrage.

Die neuen Definitionen stimmen in Beträgen, Grenzen („bis einschließlich 5 000 Euro“, Zwölftel, eine Woche, zwei Monate)
und Übergang (Art VI Abs 1 und 3) mit dem Text überein, mit der Ausnahme in Fund 3.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (sachlicher Widerspruch)

1. **Altmodul und veröffentlichte Antworten sind für 2027 falsch.** `OoeGO/Zustaendigkeit.lean` (`vergabe`, `foerderung`,
   `abschreibung`, `mahnklage`) liefert für Stichtage ab 1. Jänner 2027 weiter `some` mit den alten Grenzen, und die Beispiele
   dort behaupten das ausdrücklich für 2027 (etwa `vergabe 300000000 200001 … ⟨2027, 1, 1⟩ = some .vorstand`,
   `mahnklage 200001 ⟨2027, 1, 1⟩ = some .vorstand`; neu ist beides der Bürgermeister).
   * `Fragen/GemeindeOrganeOberoesterreich.lean`, `frage_auftrag`: „Dürfen Sie 2027 allein einen Auftrag über 2 500 Euro
     vergeben …? Nein. Bis 2 000 Euro …“. Nach § 58 Abs 2 Z 7 neu (jedenfalls bis 4 000 Euro) lautet die Antwort Ja; das
     widerspricht `OoeGO.Novelle2027.vergabe`.
   * `site/beitraege/befunde/OoeGO-Organe.md`: „bis 2 000 Euro … bis 1 %, höchstens 100 000 Euro“ ohne Zeitangabe.
   * Befunde im Kopf von `Zustaendigkeit.lean` (2 000 €, 100 000 €, Förderung 500 bis 2 000 €) ebenso ohne Zeitangabe.
   * Der Kopf von `Novelle2027.lean` sagt, die alten Funktionen „gelten nur für Tage bis 31. Dezember 2026“; der Code setzt
     das nur für `Name.ehrungsbeschluss` um.
   Vorschlag: die vier Funktionen ab 2027 `none` (wie `ehrungsbeschluss`), Sätze mit freiem Stichtag (`vergabe_vorstand_gdw`,
   `mahnklage_schwelle`) um `stichtag < 2027` ergänzen, Beispiele auf 2026 legen, Frage auf `Novelle2027.vergabe` umstellen
   (Antwort Ja) oder auf 2026 datieren, Befundtexte „bis Ende 2026“ und neue Werte.

## Klasse 3 (überzogen, Ausnahme fehlt)

2. `Novelle2027Verfahren.reinschriftUebermittelt`: § 54 Abs 9 neu nimmt nicht öffentlich behandelte Angelegenheiten aus
   („eine Übermittlung der Reinschrift an die Fraktionen gemäß Abs. 4 nicht stattfindet“). Die Funktion hat dafür keine
   Eingabe und gäbe bei ausbleibender oder später Übermittlung `some .nein`; „Nicht modelliert“ nennt Abs 9 nur pauschal.
   Vorschlag: Eingabe `oeffentlich` (sonst `none`) oder die Einschränkung in Docstring und „Nicht modelliert“.

## Klasse 4 (kleinere Unschärfen)

3. `verlangteSitzungRechtzeitig`: Für Verlangen vor 2027 richtig auf die alte Funktion, aber die Beispiele in
   `OoeGO/Sitzung.lean` rechnen 2027 noch ab dem „Verlangen“ statt ab dem Einlangen beim Gemeindeamt; Kopf von
   `Sitzung.lean` („heute geltende Fassung“) nennt die Novelle zu §§ 45 und 54 nicht. Ebenso `Bezuege.lean` (§ 34 Abs 6 neu
   auch für die Vertretung nach § 36 Abs 2) und `Geschaeftsgang.lean` (§ 63a Abs 3 neu).
4. `Novelle2027.lean`, „Nicht modelliert“, nennt § 43; Art I ändert § 43 nicht.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2.1 (alte Funktionen für 2027) | `Zustaendigkeit`, `Geschaeftsgang` (schriftliche Antwort) und `Bezuege` (§ 34 Abs 6) antworten ab 2027 `none` bzw. `offen`; Frage und Befundtexte datiert. |
| Klasse 3.2 (§ 54 Abs 9) | Eingabe `oeffentlich` in `reinschriftUebermittelt`. |
| Klasse 4 | Kopf von `Sitzung` nennt die Novelle; § 43 aus ‚Nicht modelliert‘ gestrichen. |
