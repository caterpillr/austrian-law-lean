# Semantische Gegenprüfung: Nacharbeit Gemeinderatswahl Salzburg, Burgenland, Steiermark

**Geprüft:** `AustrianLawLean/GemeindeWahl/Gemeinsam.lean`, `AustrianLawLean/{Bgld,Sbg,Stmk}GWO/{Wahlrecht,Wahlvorschlag}.lean`, `AustrianLawLean/Fragen/Gemeindewahl.lean`.

**Methode:** Prüfung durch einen Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`, gegen die Gesamtfassungen (18. 12. 2026) von Bgld, Sbg und Stmk; Daten der Fristen nachgerechnet; kein Netzzugriff, keine Judikaturabfrage. `lake build AustrianLawLean.Fragen.Gemeindewahl --wfail` ist grün (`Gemeinsam` und die sechs Module eingeschlossen).

**Ergebnis:** Grenzwerte, Stufen, Fristdaten und die Verurteilungsregel stimmen mit dem Wortlaut. Funde: eine verdrehte Überschrift, eine fehlende Voraussetzung beim Wohnsitz, eine fest entschiedene Lesart bei der burgenländischen Frist und kleinere Punkte.

## Befunde nach Klasse

### F1. Steiermark: Befundtitel sagt das Gegenteil des Satzes (Klasse 1)

- `StmkGWO/Wahlvorschlag.lean`, Z. 37: „Stufen steigen nie (`unterstuetzung_monoton`)“.
- Der Satz beweist `a ≤ b → unterstuetzungMinimum a ≤ unterstuetzungMinimum b`: Die Stufen **sinken** nie, sie steigen (5, 10, 15, 20).
- Vorschlag: „Die Stufen sinken nie“.

### F2. Burgenland: „niedergelassen“ fehlt beim Wohnsitz nach § 17 Abs 2 (Klasse 2)

- `BgldGWO/Wahlrecht.lean`, `Wohnsitzangaben.absichtMittelpunkt` (Z. 101), `wohnsitzBegruendet` (Z. 116), `wohnsitz_mittelpunkt` (Z. 187).
- Wortlaut: „an dem sich die Person in der … Absicht **niedergelassen hat**, diesen zu einem Mittelpunkt …“. Im Modell gibt es dafür weder Feld noch Annahme.
- Gegenbeispiel: Eine gemeldete Person mit Absicht und zwei Lebensbereichen, die sich dort nie niedergelassen hat, bekommt `.ja`.
- Vorschlag: eigenes Feld `niedergelassen` (oder ausdrückliche Annahme, dass `absichtMittelpunkt` die Niederlassung einschließt, mit angepasstem Feldkommentar).

### F3. Burgenland: Verschiebung der rückwärts gerechneten 58-Tage-Frist fest entschieden, in der Frage nicht genannt (Klasse 3)

- `BgldGWO/Wahlvorschlag.lean`, Befund Z. 34, Annahme (3) Z. 42, `fristEnde` Z. 75; `Fragen/Gemeindewahl.lean`, `burgenland_einbringung_nach_karfreitag` (Z. 90 bis 94).
- § 106 Abs 1 spricht allgemein vom „Ende der Frist“. Ob das auch eine vom Wahltag zurückgerechnete Frist nach hinten verlegt (und damit den Vorlauf der Behörde verkürzt), ist eine Lesart, wie Annahme (3) selbst sagt. AGENTS.md („Fristen: Rahmen, Beginn, Richtung“) verlangt für Rückwärtsfristen ohne ausdrückliche Anordnung beide Enden und dazwischen `offen`.
- Die Frage antwortet ohne Vorbehalt „Ja“ für den 29. März; nach der Gegenlesart (Ende am 26. März) wäre es „Nein“. Der Befund stellt die Verschiebung als Tatsache dar.
- Vorschlag: zwischen 26. und 30. März `offen`, Antwort „Offen“. Wird die Lesart behalten: in Antwort und Befund ausdrücklich „nach der Lesart (3)“.

### F4. Zwei Anführungen sind nicht wörtlich (Klasse 4)

- `GemeindeWahl/Gemeinsam.lean`, Z. 24: „Sechs Monate übersteigend“; im Text steht „sechs Monate übersteigenden“.
- `StmkGWO/Wahlrecht.lean`, Z. 45: „Spätestens am Wahltag“; im Text steht „spätestens“.

### F5. Fragen nennen tragende Annahmen nicht (Klasse 4)

- `burgenland_sohn_am_tag_nach_wahl`: gemeldet, kein Urlaubs- oder vorübergehender Aufenthalt, nicht ausgeschlossen (sonst wäre die Antwort nicht „Offen“).
- `salzburg_zehn_unterschriften_reichen_nicht`: die 1 001 Einwohner müssen die der letzten Volkszählung vor dem Stichtag sein.
- `salzburg_einbringung_fristtag`: der Satz setzt den Stichtag 1. 1. 2027 ein, die Frage nennt ihn nicht.
- `steiermark_zehn_unterstuetzende_reichen`: die zehn müssen am Stichtag als wahlberechtigt in der Wählerevidenz eingetragen gewesen sein (§ 42 Abs 2).

### F6. Sätze und Docstrings (Klasse 4)

- `BgldGWO.Wahlvorschlag.fristEnde_nie_frueher` (Z. 122) spricht über `verschiebe`, nicht über `fristEnde`, und zeigt nicht, dass das Ende ein Werktag ist; der Befund führt ihn für „rückt auf den nächsten Werktag“ an.
- `SbgGWO.Wahlvorschlag.einbringung_grenzen` (Z. 142): „Der letzte Tag, der noch rechtzeitig ist, ist der Tag vor dem Fristtag“. Auch am Fristtag kann rechtzeitig eingebracht werden; gemeint ist „sicher rechtzeitig“.
- `GemeindeWahl.Verurteilung.schliesstAus`, Zweig `.teilweise`: Bei mehr als 18 Monaten Gesamtdauer liegt entweder der unbedingte Teil über sechs Monaten oder der bedingte über einem Jahr. Wendet man Z 1 und 2 auf die Teile an, stünde „ja“ fest; das Modell sagt `offen` und führt die Teile nicht als Eingaben.

## Hinweis zum Gate (keine semantische Klasse)

`python3 tools/module_erzeugen.py --pruefen` schlägt fehl: `AustrianLawLean.lean` importiert die neuen Module nicht (der Gesamtbau prüft sie also nicht). Die Module tragen keine Zeile `-- Modultabelle:`, und in `stand/` wurden die Dokumentnummern `LBG40024267`, `LSB40027475`, `LST40031842` nicht gefunden.

## Ohne Fund geprüft

Staffeln §§ 5 SGWO, 3 GWO Stmk, 31 Abs 3 GWO Bgld, 42 Abs 2 GWO Stmk; 1-%-Regel § 37 Abs 2 SGWO; Fristen 55, 58 und 37 Tage, Stichtag 84 Tage; §§ 88 SGWO und 95 GWO Stmk (keine Verlegung); § 18 Abs 1 GWO Bgld; Z 1 bis 3 und Ausnahmen des Ausschlusses von der Wählbarkeit; Antworten beginnen mit Ja, Nein oder Offen.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Befundtitel in `StmkGWO/Wahlvorschlag.lean` berichtigt: die Stufen sinken nie. |
| F2 | `Wohnsitzangaben.niedergelassen` ergänzt; `wohnsitz_mittelpunkt` zeigt, dass ohne Niederlassung kein Wohnsitz nach § 17 Abs 2 entsteht. |
| F3 | Verschiebung bleibt: § 106 Abs 1 erfasst nach seinem Wortlaut jede Frist des Gesetzes. Als Lesart ausgewiesen (Annahme 3), der Unterschied steht in `frist_karfreitag`, die Antwort der Frage nennt ihn jetzt. |
| F4 | Die beiden Wendungen stehen in ‚…‘. |
| F5 | Die vier Fragen nennen ihre tragenden Annahmen. |
| F6 | `fristEnde_nie_frueher` spricht über `fristEnde`, `frist_werktag_unverschoben` zeigt den Werktag, Docstring in Salzburg berichtigt. Teilbedingte Strafen über 18 Monaten bleiben `offen`: Ob Z 1 und 2 auf die Teile angewandt werden, sagt der Text nicht. |
| Gate-Hinweis | Importe, Modultabelle und `stand/` kommen mit dem Integrationscommit. |

## Nachtrag: Wortlaut und Rechtsprechung (22. Dezember 2026)

Ein weiterer KI-Agent prüfte die ergänzten Zitate zu §§ 106, 88 und 95 und die neuen Abschnitte „Rechtsprechung“ gegen die
gespeicherten RIS-Seiten. Kein Fund der Klasse 1; kein gelesener Rechtssatz widerspricht einer Definition oder Lesart.

| Klasse | Fund | Erledigung |
|---|---|---|
| 2 | `BgldGWO/Wahlvorschlag.lean`: „dort nicht entschieden“ klang nach der ganzen Suche | auf die vier gelesenen Rechtssätze beschränkt |
| 3 | `BgldGWO/Wahlrecht.lean`: „zu früheren Jahren ergangen“ deutete eine alte Fassung an | ersetzt durch die Jahre der Rechtssätze |
| 3 | `BgldGWO/Wahlrecht.lean`: Zitat zu § 17 Abs 2 ohne Satz 2 | Satz 2 ergänzt |
| 4 | `BgldGWO/Wahlrecht.lean`: wörtliche Stelle nicht in der Zeile der ECLI | umgestellt |
