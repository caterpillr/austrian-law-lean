# Review (PR-Stand): WohnInsG (§§ 1–3) und LBewG (§§ 1, 2, 9, 10, Art. 4)

Unabhängige Gegenprüfung; eigene Antworten aus dem Gesetzestext vor dem Lesen der Modelle, das frühere Review erst danach gelesen.
Kein Lean-Bau (die Codevorschläge sind ungebaut). Keine Rechtsauskunft.

Kurz: `WI` = `AustrianLawLean/WohnInsG/Kern.lean`, `LB` = `AustrianLawLean/LBewG/Kern.lean`, `F` = `AustrianLawLean/Fragen/WohnenBoden2.lean`.

## Klasse 1 (falsches Rechtsergebnis)

1. **`WI`, `pfandrecht`: Ausgleichsverfahren nach dem 30. Juni 2010 ergibt `entsteht`.** Die Ausgleichsordnung ist seit 1. Juli 2010
   aufgehoben (Vermerk in § 1); ein solches Verfahren kann nicht mehr eröffnet werden.
   `{ musterWohnung with verfahren := some .ausgleich }` (Eröffnung 1. März 2027) liefert dennoch ein Pfandrecht, und
   `erloeschen .ausgleich` kommt ohne Erklärung aus. Wer sein heutiges Sanierungsverfahren für den „Ausgleich“ hält, bekommt zwei
   scheinbar sichere Antworten. Unmögliche Eingaben sind abzufangen (Fix zu 2).

## Klasse 2 (Prosa gegen Modell, fehlende Bedingung)

2. **`WI`, `Verfahren`: Das Sanierungsverfahren fehlt.** § 275 Abs 1 IO ersetzt Begriffe nur in der IO, Abs 2 in anderen Gesetzen nur
   die Zitate „Konkursordnung“ und „KO“. „Konkurs oder das Ausgleichsverfahren“ in § 1 WohnInsG blieb stehen; ob ein
   Sanierungsverfahren darunter fällt, sagt der Text nicht. Der Punkt unter `## Nicht modelliert` („ein Ausgleich … ist für Eröffnungen
   ab 2027 nicht geprüft; das Modell gibt dafür `entsteht`“) ist unter der Überschrift „Sanierungsverfahren“ unverständlich und falsch
   begrenzt (nicht erst ab 2027).
   **Fix:** `Verfahren` um `sanierung` erweitern, `Pfandrecht` um `offen` und `verfahrenUnmoeglich`; in `pfandrecht` nach den
   Tatsachenprüfungen (fehlende Tatsache bleibt `keinPfandrecht`):
   `konkurs` → `entsteht g`; `ausgleich` → ab 1. 7. 2010 `verfahrenUnmoeglich`, davor `entsteht g`; `sanierung` → ab 1. 7. 2010
   `offen`, davor `verfahrenUnmoeglich`. In `erloeschen`: `| .sanierung => if erklaert then .ja else .offen`. Sätze an der Grenze
   30. 6. / 1. 7. 2010 und zum Sanierungsverfahren; Kopf (`## Lesarten`, `## Befunde`, `## Nicht modelliert`) und den Beweis von
   `wi_entsteht_nur_wenn` nachziehen.
3. **`F`, `frage_ausgleich_ohne_erklaerung`** fragt im Präsens nach einem Verfahren, das es nicht mehr gibt. **Fix:** „Der Ausgleich
   wurde vor dem 1. Juli 2010 eröffnet …“; in der Antwort: „Ein neues Ausgleichsverfahren gibt es seit 1. Juli 2010 nicht mehr. Für
   das Sanierungsverfahren sagt § 2 nichts; das ist offen.“
4. **`WI`, Docstring `wi_entsteht_nur_wenn`** behauptet das Gegenteil des Satzes: „… Zahlung und die Übergabe vor der Eröffnung …
   vorliegen“. Der Satz beweist `uebergabeVorEroeffnung = false`. **Fix:** „… nur, wenn Zusage, Errichtung und Zahlung vorliegen, ein
   Verfahren eröffnet ist und der Mietgegenstand **nicht** schon vor der Eröffnung übergeben war. (Eigentum oder Baurecht und
   Inkrafttreten stehen nicht im Schluss.)“
5. **`LB`, `## Rechtsprechung`, Ra 2020/11/0196:** Die Umschreibung („Auch wenn das Landesgesetz …“) lässt weg, dass es um das Salzburger
   GVG 2001, „im vorliegenden Fall“ und ein Verfahren mit Entscheidung des Verwaltungsgerichts ging; so liest sie sich wie ein Satz für
   jedes Landesrecht und widerspricht der Lesart „Landesrecht: offen“. Es fehlt außerdem die Gegenseite VwGH 31. 3. 2006, 2006/02/0060
   (ECLI:AT:VWGH:2006:2006020060.X04): Der UVS hatte das LBG nach dem Vorarlberger GVG, das nicht darauf verweist, „jedenfalls nicht“
   anzuwenden.
   **Fix:** »Auch wenn das Slbg GVG 2001 … so ergibt sich dies im vorliegenden Fall bereits aus § 1 LiegenschaftsbewertungsG 1992.«
   wörtlich aus dem Rechtssatz zitieren, 2006/02/0060 daneben stellen (Lesart `offen` bleibt, weil ein Landesgesetz verweisen kann);
   Docstring des Feldes `gerichtsverfahren`: „auch Verfahren der Verwaltungsgerichte“.
6. **`F`, `frage_verwaltung_bundesrecht`:** „Gilt die Vorschrift dagegen nach Landesrecht … offen“ ohne die Einschränkung auf
   Behördenverfahren. **Fix:** „Vor einem Gericht, auch einem Verwaltungsgericht, gilt das Gesetz (§ 1 Abs 1). Vor der Behörde sagt
   § 1 Abs 2 zum Landesrecht nichts; das ist offen.“ Dazu ein Satz
   `geltungsbereich { musterVerwaltung with bundesrecht := false, gerichtsverfahren := true, verwaltungsverfahren := false } = .ja`
   (bisher wird der Gerichtszweig nur mit `bundesrecht := true` geprüft).
7. **`F`, `frage_gutachten_angaben`:** „Welche Angaben muss das Gutachten enthalten?“ nennt nur § 9. **Fix:** anfügen „Je nach Verfahren
   kommen die besonderen Angaben nach § 10 dazu (etwa beim Ertragswert die Begründung des Zinssatzes).“

## Klasse 3 (Überzeichnung, nicht bewiesen)

8. `LB`, Docstring `lb_verkehrswert_beispiel` („Ein Preisband ist nicht der Maßstab“) und erster Befund: Kein Satz sagt etwas über
   Preis oder Preisband. **Fix:** den Satz im Docstring streichen; den Befund in `## Rechtsprechung` belassen.
9. `WI`, erster Befund: Für die fehlende schriftliche Zusage gibt es kein Beispiel; `schriftlichZugesichert := false` kommt nicht vor.
   **Fix:** `theorem wi_ohne_zusage : pfandrecht { musterWohnung with schriftlichZugesichert := false } = .keinPfandrecht := by decide`
   und im Befund nennen.

## Klasse 4 (kleine Unschärfen)

10. `WI`, `## Rechtsprechung`: „in der Justiz in der Justiz“ (doppelt).
11. `LB`, `## Rechtsprechung`: „Rechtsprechungssatz“ heißt im Projekt ein Lean-Satz; bei Ro 2023/16/0009 und Ra 2021/13/0117 steht
    keiner. **Fix:** „Rechtssatz“.
12. Aus dem früheren Review noch offen und weiterhin zutreffend: `WI`, `erloeschen` sagt nicht, wer antragsberechtigt ist
    (Masseverwalter bzw. Ausgleichsverwalter oder Gläubigerausschuss bzw. -beirat, nicht der Wohnungsinteressent); Feld-Docstrings in
    `MethodenAngaben` lassen „Wertbestimmungsmerkmale“, „Bauschäden“, „Nachteil des Belasteten“ und „Kapitalisierungsfaktor“ weg.
    **Fix:** je eine Ergänzung im Docstring.

## Geprüft ohne Fund

- Wortlautzitate „…“ beider Köpfe gegen den Gesetzestext; die Rechtssatz-Zitate zu Ro 2023/16/0009, Ra 2022/11/0186,
  Ra 2021/13/0117 und LVwG-301-19/2018-R14.
- `inKraft` (31. 12. 1982 / 1. 1. 1983), § 3 (Baurecht; weder noch), § 2 im Konkurs (Antrag, Sicherstellung, Erklärung),
  `massgeblich` (30. 6. / 1. 7. 1992), § 1 Abs 2 bei Bundesrecht, `fehlend` gegen § 9 und § 10.
- Als „ohne Wirkung“ eingestuft: Art. 11 § 9 WohnInsG, §§ 7 und 8 LBG: kein modelliertes Ergebnis hängt daran.

## Erledigung

Geprüft gegen den Arbeitsstand am 29. 12. 2026, ohne Lean-Build und ohne RIS-Zugriff.

| Fund | Stand | Wo / Grund |
|---|---|---|
| 1 | behoben | `pfandrecht`: `verfahrenUnmoeglich`, `wi_ausgleich_grenze_2010` |
| 2 | behoben | `Verfahren.sanierung`, `Pfandrecht.offen`, `erloeschen`, Kopf |
| 3 | teilweise | Frage auf „vor dem 1. Juli 2010“ umgestellt; der Satz zum Sanierungsverfahren fehlt in der Antwort |
| 4 | behoben | Docstring `wi_entsteht_nur_wenn` |
| 5 | behoben | Kopf `LBewG/Kern.lean` (Ra 2020/11/0196 wörtlich, 2006/02/0060), Docstring `gerichtsverfahren` |
| 6 | behoben | `frage_verwaltung_bundesrecht` mit Gerichtszweig |
| 7 | behoben | `frage_gutachten_angaben` |
| 8 | behoben | Docstring `lb_verkehrswert_beispiel`, erster Befund |
| 9 | teilweise | `wi_ohne_zusage` vorhanden, im Befund nicht genannt |
| 10 | behoben | Doppelung entfernt |
| 11 | behoben | „Rechtssatz“ |
| 12 | behoben | Docstrings `erloeschen` und `MethodenAngaben` |
