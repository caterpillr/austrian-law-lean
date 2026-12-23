# Review: Fischerei, Nacharbeit (Kärnten, Salzburg, Tirol, Vorarlberg, Wien)

Keine Rechtsauskunft. Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`.

Geprüft: `Fischerei/Altersgrenze.lean`, `TirFischG/Versagung.lean`, die Ergänzungen in den fünf `…FischG/Fischkarte.lean` und in
`Fragen/FischereiLaender.lean`, gegen die RIS-Texte Tirol §§ 16, 18, 62, 65, Vorarlberg §§ 12, 14, Kärnten §§ 25, 27, 30,
Salzburg §§ 15, 16, Wien §§ 27, 30 (Pfade ohne Angabe liegen unter `AustrianLawLean/`).

`lake build AustrianLawLean.Fragen.FischereiLaender --wfail` läuft durch.

## Ohne Befund

* **§ 18 Abs 1:** Mindestdauer zwölf Monate bei lit a, c, d, e; Höchstdauer 36 (a, e) bzw. 72 Monate (c, d); Fristbeginn je
  Buchstabe (bei lit a die zuletzt ergangene Entscheidung, als Feldbeschreibung); Ausnahme der Geringfügigkeit nur für a, c, d, e.
* **§ 18 Abs 2 Satz 2:** Neubeginn mit der Rechtskraft der Einziehung entspricht dem Wortlaut; zu einer Einschränkung siehe 3.1.
* **lit b / § 62 Abs 5:** ohne Geringfügigkeitsausnahme, zeitlich und dauernd getrennt.
* **§ 65:** Keine Übergangsregel zu Versagungsgründen (Abs 6 betrifft nur den Eignungsnachweis).
* **Kärnten § 27 lit a, b:** Am 10. Geburtstag ohne Zustimmung `ja` (nach beiden Vollendungsregeln verweigert), mit Zustimmung
  `offen`; am 14. Geburtstag ohne Zustimmung `offen`. Richtig.
* Grenzbeispiele in `laeuft`, `satz3LaesstGueltig` und `unterBisVollendet` stehen beidseitig; keine verdrehte Ungleichung.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (direkte Widersprüche)

### 2.1 „Zu §§ 16 und 18 … keine Entscheidung gefunden“ ist für § 16 falsch

`TirFischG/Versagung.lean:28`, Abschnitt `## Rechtsprechung`. `TirFischG/Fischkarte.lean` nennt im selben Verzeichnis LVwG Tirol
LVwG-2026/50/0987-4 vom 17. 6. 2026 zu § 16. Die Abfrage
`tools/ris.py judikatur "FischereiG Tir 2020 §16" --gericht Lvwg` bestätigt die Entscheidung (Normen: FischereiG Tir 2020 §16;
AVG §13). Der Satz sollte auf § 18 beschränkt werden, mit Hinweis auf die Entscheidung zu § 16.

### 2.2 Alte Aussagen „andere Lesart nicht ausdrückbar“ / „rechnet nur die erste Lesart“ stehen noch

Die neuen Funktionen `begleitAusnahmeW`, `litAVerweigertW` und `litABVerweigernW` geben am Geburtstag `offen`. Dagegen sagen:

* `SbgFischG/Fischkarte.lean` (Kopf, „Lesart“, Zeile 59, und Docstring `fischenSbgAm_geburtstag`, Zeile 150),
* `WrFischG/Fischkarte.lean` (Kopf, Zeile 40, und Docstring `karteVerweigertLitAAm_geburtstag`, Zeile 132),
* `KtnFischG/Fischkarte.lean` (Docstring `kartePruefungLitABAm_geburtstag`, Zeile 165),
* `Fragen/FischereiLaender.lean:134` (`frage_wien_vierzehnter_geburtstag`: „Das Modell rechnet nur die erste Lesart“).

Nur der Kärntner Kopf ist angepasst. Die Köpfe von Salzburg und Wien erwähnen die neuen Funktionen nicht.

## Klasse 3 (überzogene Behauptungen, fehlende Fälle)

### 3.1 Einziehung nach abgelaufener Höchstdauer

`TirFischG/Versagung.lean` (`## Befunde`, `beispiel_einziehung`), `Fragen/FischereiLaender.lean`
(`frage_tirol_nach_einziehung`). Im Beispiel ist die Höchstdauer am 1. 3. 2026 abgelaufen, eingezogen wird 2027. § 18 Abs 2
Satz 1 setzt voraus, dass ein „Versagungsgrund“ erst später eingetreten oder hervorgekommen ist. Ob eine abgelaufene Bestrafung
nach lit a noch ein solcher Grund ist, sagt der Text nicht. Das Modell nimmt die rechtskräftige Einziehung als Tatsache und
rechnet nach Satz 2; das ist vertretbar. „Auch wenn die Bestrafung Jahre zurückliegt“ liest sich aber als Folge des Gesetzes.
Vorschlag: in Befund und Frage sagen, dass die Zulässigkeit der Einziehung nicht geprüft ist.

### 3.2 Vorarlberg: Geburtstag am 1. Jänner ist still entschieden

`VbgFischG/Fischkarte.lean`, `satz3LaesstGueltig` und Kopf (Zeile 58). Das Jahr der Vollendung ist fest
`(geburtstag geb 16).jahr`. Nach der Lesart, die `Grundlagen/Lebensalter.lean` VwGH 95/08/0240 zuschreibt (Vollendung mit
Ablauf des Vortags), vollendet ein am 1. 1. 2012 Geborener das 16. Lebensjahr mit Ablauf des 31. 12. 2027, also im
Kalenderjahr 2027. Der Ausweis liefe ein Jahr früher ab. `satz3LaesstGueltig ⟨2012,1,1⟩ ⟨2027,6,1⟩ ⟨2028,6,1⟩` gibt dennoch
`ja`, und `satz3LaesstGueltig_offen_gdw` kennt nur den Ausstellungstag als offen. Der Kopfsatz „betrifft den Tag, nicht das
Jahr, solange … am Geburtstag vollendet wird“ deckt gerade diesen Fall nicht. Vorschlag: für Geburtstage am 1. 1. im Jahr
`geb.jahr + 16` `offen` geben, oder die Lesart mit Gegenlesart und Beispiel nennen.

### 3.3 Vorarlberg-Frage: allgemeiner als der Satz

`Fragen/FischereiLaender.lean:178`, `frage_vorarlberg_ausweis_mit_fuenfzehn`. Die Frage sagt „als ich 15 war“, der Satz prüft
nur den Ausstellungstag 1. 6. 2027. Außerdem nennt die Antwort nicht, dass sie auf der Lesart „Zeitpunkt der Ausstellung“
beruht. Ein Satz mit Allquantor über die Ausstellungstage vor dem 16. Geburtstag würde genügen.

## Klasse 4 (kleinere Unschärfen)

1. **`KtnFischG.aufsichtAbs2aErfuellt`:** Die offene Lesart übernimmt aus Abs 2 nur die Karte der Aufsichtsperson. Abs 2
   verlangt Karte *und* Erlaubnisschein; wer die Analogie zieht, zieht sie für beides. Daneben rechnet
   `aufsichtAbs2Abs2aErfuellt 12 true false true true = some true`, während die neue Funktion ohne Karte der Aufsicht `offen`
   gibt. Der Kopf weist das aus; die Befunde sollten sagen, welche Antwort gilt.
2. **`TirFischG.litB`, `nachAblauf`:** Die offene Lesart „versagt auch nach Ende des zeitlichen Verlusts“ (auch noch 2040) ist
   schwach, weil sie „zeitlich“ und „dauernd“ gleichsetzt. Das Vorarlberger Modul verwirft mit genau diesem Argument eine
   Lesart. `offen` ist vorsichtig, aber das Gegenargument fehlt im Kopf.
3. **„Letzter Tag offen“** (`Versagung.lean:48`): § 902 Abs 2 ABGB (und § 32 Abs 2 AVG für verfahrensrechtliche Fristen)
   lassen die Frist mit dem entsprechenden Tag enden, was für „noch versagt“ an diesem Tag spricht. Der Kopf nennt nur das
   Schweigen von § 18.
4. **Unmögliche Eingabe:** `laeuft` mit `einziehung` vor `rechtskraft` gibt `ja` vor der Rechtskraft der Bestrafung (etwa
   `einziehung := some ⟨2020,6,1⟩`, Stichtag 1. 7. 2020 bei `musterFall`). Nicht abgefangen.
5. **Keine Sätze zu `litB` und `tirolKarteAm`,** nur Beispiele (etwa: dauernder Verlust versagt ab `wirksam` immer).
6. **Geburtstag nur teilweise offen:** Kärnten § 25 Abs 2 und 2a (7, 10, 14), Salzburg § 16 Abs 3 lit a (12), Wien § 27 Abs 2
   (6, 14) und Vorarlberg § 12 Abs 2 Satz 3 (7) rechnen weiter nur mit ganzen Jahren nach der Konvention. Kein Fehler, aber
   in den Köpfen nicht gesagt.

## Gate (außerhalb der Klassen)

`python3 tools/module_erzeugen.py --pruefen` schlägt fehl: In `AustrianLawLean.lean` fehlen die Importe
`Fischerei.Altersgrenze` und `TirFischG.Versagung`, in `site/module.md` die Zeile zu `TirFischG/Versagung.lean`.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 Aussage zur Rechtsprechung § 16 | Kopf von `TirFischG/Versagung.lean` nennt LVwG-2026/50/0987-4 zu § 16; „keine Entscheidung“ nur zu § 18. |
| 2.2 „nicht ausdrückbar“ | Köpfe und Docstrings in Kärnten, Salzburg und Wien nennen die Funktionen mit offenem Geburtstag; `frage_wien_vierzehnter_geburtstag` beweist `offen`. |
| 3.1 Zulässigkeit der Einziehung | Befund und `frage_tirol_nach_einziehung` sagen, dass sie nicht geprüft ist. |
| 3.2 Geburtstag am 1. Jänner | `VbgFischG.fruehestesVollendungsjahr`: im Jahr dazwischen `offen`, mit Beispielen. |
| 3.3 Frage Vorarlberg | Frage nennt den Ausstellungstag und die Lesart zum Zeitpunkt. |
| Aufsichtsperson | `aufsichtAbs2aErfuellt` führt Karte und Erlaubnisschein gemeinsam. |
| `litB`, Gegenargument; letzter Tag | Beide im Kopf ergänzt (§ 62 Abs 5; § 902 Abs 2 ABGB, § 32 Abs 2 AVG als Gegenlesart). |
| Einziehung vor Rechtskraft | `laeuft` gibt `offen`, mit Beispiel. |
| Nur Beispiele zu `litB`, `tirolKarteAm` | Sätze `litB_dauernd`, `tirolKarteAm_ja_gdw`. |
| Weitere Grenzen nach Konvention | Nicht umgestellt; im Kopf von `Fischerei/Altersgrenze.lean` genannt. |
