# Zweitreview: Campingplätze Tirol, Vorarlberg, Salzburg (Verfahren, Betrieb, Strafen, Übergang)

*Inoffiziell, keine Rechtsauskunft.*

Vorgehen: zuerst Gesetzestext (RIS-Zwischenspeicher, Stand 25. 12. 2026) und Fragen mit eigenen Antworten und Randtagen, dann Modell. Keine RIS-Abfragen, kein Lake-Lauf; Befunde durch Lesen belegt. Eigene Antworten auf die Fragen und die Randtage (Tir 2./3. 7. und 4./6. 7. 2026, 26./27. 9. 2021; Sbg 5./6. 10. und 1./2. 12. 2026; Vbg 56/57 Tage, 10./11. 7. 2026) stimmen bis auf die Funde. Die Zitate aus VwGH Ra 2024/06/0105 und LVwG-2024/18/1327-2 sind wortgleich.

## Klasse 1 (Rundungsrichtung)

1. **`SbgCampG/Verfahren.lean`, `betriebsrechtErloschen` (§ 12 Abs 1 lit c, Abs 3, `LSB40014887`).** `monate` zählt volle Monate, verlangt wird `36 < monate`. Drei Jahre und zehn Tage ohne Betrieb sind „mehr als drei Jahre“, ergeben aber `monate = 36` und `.nein`; erst ab 37 vollen Monaten kommt `.ja` (verlängert ebenso bei 60/61). Vorschlag: angebrochene Monate als voll zählen (wie `TirCampG.Verfahren.anzeigepflichtig`) oder Tage bzw. Daten eingeben; Docstring, Annahme 2 und Grenzsätze anpassen.

## Klasse 2 (Widerspruch zu Text oder Rechtsprechung)

2. **`VbgCampG/Verfahren.lean`, `bauteilZulaessig`, `anbau_eingang`; `Fragen.…frage_vbg_anbau` (§ 9 Abs 1, `LVB40045790`, `LVB40041566`).** `.anbau` und `.unterbauImVorzelt` sind ab 11. 7. 2026 ohne jede Bedingung `true`; „sofern sie keine Fundamente haben … und demontierbar sind“ prüft das Modell nur beim Schutzdach. Ob der Nachsatz auch lit a und b trifft, ist nach dem Satzbau nicht eindeutig. Der im Modul zitierte VwGH-Rechtssatz sagt zu Anbauten aber, betonierte Platten- oder Streifenfundamente seien nach den Erläuterungen von vornherein nicht erlaubt (zur Fassung davor). Ein Anbau auf Betonfundament bekommt heute `some true`, die Frage antwortet ohne Vorbehalt „Ja“. Vorschlag: Fundament und Demontierbarkeit auch bei Anbau und Unterbau als Eingabe; wo nur lit a/b betroffen sind und eine Bedingung fehlt, mindestens `offen`, die Lesart nennen, Frage ergänzen.
3. **`SbgCampG/Strafen.lean`, `ergebnis`, Fälle `.mobilheimGrenzeErhoeht`, `.wohnmobilPlatzUnerlaubt` (§ 15 alt, `LSB40026101`, `LSB40014890`).** Vor dem 1. 8. 2026 gibt das Modell `nichtStrafbar`. Die 30-%-Grenze galt aber seit 1. 10. 2022, und Z 6 alt (§ 10 Abs 1: „den Vorgaben dieses Gesetz … entsprochen wird“, 10 000 €) war der Auffangtatbestand; ein Wohnmobilplatz war vorher ein gewöhnlicher Campingplatz (bei erfüllten Schwellen ohne Bewilligung Z 1, 25 000 €). Nur der besondere Tatbestand fehlte. Vorschlag: `offen` bzw. `none` („kein eigener Tatbestand“), `pruefung_entfallen` anpassen.
4. **`SbgCampG/Strafen.lean`, Befund „Das Dauervermieten von Stellplätzen wird erst seit Oktober 2022 bestraft“ (§ 8a Abs 1, `LSB40026106`; § 15 Z 6, `LSB40031105`).** Falsch: Bestandrechte zu touristischen Zwecken, also auch Dauermiete, sind gerade erlaubt. Bestraft wird das Einräumen **anderer** Rechte als Bestandrechte oder zu nichttouristischen Zwecken. Vorschlag: Befund so formulieren.

## Klasse 3 (überzogen oder fehlender Fall)

5. **`VbgCampG/Strafen.lean`, `dauerdelikt`, `dauerdelikt_liste` (§ 19 Abs 4, `LVB40041571`).** Für lit d, e, h kommt `some false`. Abs 4 zählt Dauerdelikte auf; dass das „Betreiben“ (lit d) nach allgemeinem Verwaltungsstrafrecht keines sei, sagt er nicht (Umkehrschluss, AGENTS.md 3.2). Vorschlag: `none`/`offen` für d, e, h; Befund „nicht in Abs 4 genannt“.
6. **`TirCampG/Verfahren.lean`, `Erledigung`, `ausfuehrung` (§ 4a Abs 3, `LTI40050084`; § 4 Abs 5, `LTI40051520`).** Die Behörde kann die elektronische Anzeige zurückweisen, wenn verlangte physische Ausfertigungen ausbleiben. Diesen Ausgang gibt es nicht; wer `.keine` übergibt, erhält nach vier Monaten `erlaubt`. Das Prüfblatt führt § 4a als ohne Wirkung. Vorschlag: Konstruktor `zurueckweisung` (Ergebnis `verboten` oder, weil Abs 5 sie nicht nennt, `offen`) oder ausdrücklich unter „Nicht modelliert“ und in der Annahme zu `.keine`.

## Klasse 4

7. **`SbgCampG/Begriff.lean`, „Nicht modelliert“:** führt die Übergangsregel des § 16 Abs 12 noch als fehlend, sie steht jetzt in `vorlaeufigZulaessig`. Streichen.
8. **Zahl der Bestrafungen** (`SbgCampG.Verfahren.Gruende`, § 11 Abs 3 Z 4; `VbgCampG.Verfahren.Inhaber.bestrafungen`, § 7 Abs 1 lit b): kein Hinweis, dass getilgte Verwaltungsstrafen nicht zählen (§ 55 VStG). In den Feld-Docstrings ergänzen.
9. **`TirCampG/Strafen.lean`, Rechtsprechung:** bei LVwG-2025/15/3075-1 fehlt, dass die ordentliche Revision zugelassen wurde (Frage beim VwGH nicht geklärt). Ergänzen.
10. **`VbgCampG/Verfahren.lean`, `massnahme` (§ 12 Abs 1, `LVB40033094`):** `mangelhaft = true` mit `auftragEntsprochen = some true` ergibt `.keine`; ein noch bestehender Mangel verlangt einen (neuen) Auftrag. `.auftragErteilen` oder Eingabe im Docstring ausschließen.
11. **`SbgCampG/Verfahren.lean`, `vorlaeufigZulaessig`:** bei verspätetem Ansuchen kommt auch für Tage vor dem 1. 12. 2026 `.nein`, ohne Ansuchen für dieselben Tage `offen`. Vereinheitlichen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: Annahme 2 und Doc-Kommentar zählen angefangene Monate; jeder Tag über drei Jahre ist der 37. Monat. Frage ergänzt. |
| 2 | Behoben: Anbau und Unterbau haben die Eingabe zu Fundament und Demontierbarkeit; fehlt sie, `offen` (Annahme 4, `anbau_fundament_offen`). Frage ergänzt. |
| 3 | Behoben: Beide Verstöße vor August 2026 `offen` (Mobilheimgrenze ab Oktober 2022, davor nicht strafbar, weil es die Grenze nicht gab). |
| 4 | Behoben: Befund neu formuliert. |
| 5 | Behoben: lit d, e und h ergeben `none`. |
| 6 | Behoben: Ausgang `zurueckweisung`, Ergebnis `offen` (`zurueckweisung_offen`). |
| 7 | Behoben. |
| 8 | Behoben in den Doc-Kommentaren der Felder. |
| 9 | Ergänzt in `TirCampG/Strafen.lean` wie schon im Kopf von `TirCampG/Begriff.lean` („ordentliche Revision zugelassen“). |
| 10 | Behoben: Ein fortbestehender Mangel nach befolgtem Auftrag verlangt einen neuen Auftrag. |
| 11 | Behoben: Bei verspätetem Ansuchen sind Tage bis 1. Dezember 2026 `offen`, danach `nein`. |
