# Review vor dem PR: Landesumlage, Oö. Bezirksumlage, steirische Bauabgabe

**Urteil: nach kleinem Fix.** Befunde: Klasse 1: 0; Klasse 2: 1; Klasse 3: 2; Klasse 4: 7.

Geprüft: die geänderten Teile von `LandesAbg/Sonderabgaben.lean`, `LandesAbg/SonderabgabenAllaussagen.lean`, `LandesAbg/Umlagen.lean`, `LandesAbg/UmlagenAllaussagen.lean`, `Fragen/Sonderabgaben.lean`, `Fragen/Landesumlagen.lean` und der Befund zur Steiermark in `site/befunde.md`. Zuerst wurden Gesetzestexte, Signaturen und Fragen ohne Antworten gelesen und die Fragen und Grenztage selbst beantwortet; das frühere Review `reviews/2026-12-24-landesabgaben-umlagen-nachtrag.md` erst danach.

Ohne Abweichung: die Fragen (Tirol 2024 bis 2028 nie über 7,66 %; Oberösterreich 400 Mio. Euro über dem Rahmen; Bezirksumlage ohne Verordnung höchstens 10 Mio. Euro; Statutarstadt frei; Wiedererrichtung ohne Beitrag abgabepflichtig; keine Erstattung, sondern Anrechnung) und die Grenztage (FAG 31. 12. 2023 bis 1. 1. 2029; Verwaltungsjahr 2021/2022; Hebesatz 25,00/25,01; Bewilligung 31. 12. 2021, 1. 1. 2022, 31. 12. 2024, 1. 1. 2025; Zubau auf das Doppelte und 1 m² mehr). Die Rechenwerte der Beispiele stimmen. Die wörtlichen Zitate aus 2005/17/0005 und 99/17/0142 stimmen.

## Befunde

1. **Klasse 2**, `site/befunde.md` (‚Wiederaufbau in der Steiermark‘), `Sonderabgaben.lean` `## Befunde` und `## Spannungen`, gegen `bauabgabeVorschreibung`, Fall `.nurVorgeschrieben`. Die Prosa sagt „Befreit ist nur, wer schon einmal gezahlt hat … sonst ist wie beim Neubau zu zahlen“ bzw. „nur befreit, wenn für das alte Gebäude schon gezahlt wurde“. Das Modell gibt bei vorgeschriebenem, nicht entrichtetem Beitrag `.offen` (2004/17/0034.X02). Gegenbeispiel: `.wiedererrichtung alt alt .nurVorgeschrieben` ergibt nicht den Neubaubetrag. Vorschlag: in der Prosa die offene Lage nennen (‚nie vorgeschrieben: wie Neubau; vorgeschrieben, nicht gezahlt: offen‘).
2. **Klasse 3**, `Sonderabgaben.lean`, Doc-Kommentar von `bauabgabeVorschreibung` (`guthaben`) und Annahme 6a: Angerechnet werden soll nur die „vorgeschriebene und entrichtete“ Bauabgabe. § 15 Abs 1 Satz 3 sagt „vorgeschriebene“. VwGH 2007/17/0096 (ECLI:AT:VWGH:2007:2007170096.X02) wendet den Satz auf alle Fälle an, in denen aus Anlass einer nicht ausgenützten früheren Bewilligung »eine Abgabenvorschreibung erfolgte«; er steht nicht im Kopf. Ro 2023/13/0022.J02 nennt die Entrichtung nur in Klammern, im Zusammenhang mit der Nichterstattung. Wer eine vorgeschriebene, noch offene Abgabe nach dieser Anleitung weglässt, erhält eine zu hohe Vorschreibung, obwohl die alte Schuld bleibt. Annahme 6a weist die Lesart aus, der Doc-Kommentar nicht. Vorschlag: Guthaben auf die vorgeschriebene Abgabe beziehen oder 2007/17/0096.X02 als Gegenlesart an beiden Stellen nennen.
3. **Klasse 3**, `wiedererrichtung_ohne_beitrag_wie_neubau` (`SonderabgabenAllaussagen.lean`): Der Satz entfaltet nur den Zweig `.keinBeitrag => mitAnrechnung es guthaben neu` (Beweis `cases …; rfl`). Er ist nicht als ausgewiesen gekennzeichnet und steht als Schlüsselsatz in `## Befunde`, in der Modultabelle, unter `## Spannungen` und in `site/befunde.md`. Er zeigt die Lesart, belegt sie aber nicht. Vorschlag: im Docstring als ausgewiesen kennzeichnen und als Beleg `vorschreibung_beispiele` nennen.
4. **Klasse 4**, `UmlagenAllaussagen.lean`, `## Was bewiesen ist`: Die fette Überschrift lautet weiterhin „Jeder gelesene Satz liegt für jedes Jahr im Rahmen“, obwohl außerhalb von 2024 bis 2028 `none` herauskommt; erst der Folgetext schränkt ein. Befund 8 des früheren Reviews ist damit nur halb erledigt. Vorschlag: ‚liegt in keinem Jahr über dem Höchstsatz‘.
5. **Klasse 4**, `hebesatzImRahmen`: Der Satz der Verordnung wirkt als Obergrenze. `hebesatzImRahmen 2501 (some 2564) .ja .ja = .ja`, obwohl § 3 Abs 4 die Landesregierung den Hebesatz „festzusetzen“ ermächtigt und 25,01 v. H. weder der festgesetzte noch ein nach Abs 2 erlaubter Satz ist. Vorschlag: als Lesart nennen oder nur Gleichheit zulassen.
6. **Klasse 4**, `bauabgabeVorschreibung`, unmögliche Eingaben: `vorschreibung_beispiele` rechnet einen Umbau, bei dem die Erdgeschoßfläche von 100 auf 301 m² wächst; nach § 4 Z 58 vergrößert ein Umbau die äußeren Abmessungen nicht. Ein `.zubau` mit kleinerem Bestand nachher ergibt still `.betrag 0`. Vorschlag: Beispiel mit Obergeschoß- oder Dachfläche; Schrumpfung beim Zubau `.offen`.
7. **Klasse 4**, `frage_tirol_rahmen`: „weil § 7 FAG 2024 mit Ablauf des 31. 12. 2028 außer Kraft tritt“ verschweigt die vorläufige Weiteranwendung nach § 33 Abs 2 FAG 2024, die `Umlagen` unter „Nicht modelliert“ nennt. Vorschlag: einen Halbsatz ergänzen.
8. **Klasse 4**, Kopf von `Sonderabgaben.lean`: Aus 2007/17/0084.X01 fehlt, dass »bewilligte Bruttogeschoßfläche« zu verstehen ist. Die Eingaben heißen nur ‚Bruttogeschoßflächen‘; wer bei teilweiser Ausnützung die gebaute Fläche eingibt, rechnet zu niedrig. Vorschlag: im Doc-Kommentar von `Flaeche` ‚bewilligte‘ ergänzen.
9. **Klasse 4**, Kopf von `Sonderabgaben.lean`, 2004/17/0034.X01: „Abbruch und Neubau sind kein Zubau“ ist weiter als der Rechtssatz. Er verneint den Zubau, weil das neue Gebäude keine bauliche Verbindung mit dem verbliebenen Altbestand hat. Vorschlag: diese Bedingung mitnennen.
10. **Klasse 4**, `bauEinheitssatzAm`: Für jeden Tag ab 1. 1. 2025 kommt 13,04 Euro heraus, auch für 2030, obwohl § 15 Abs 4 eine jährliche Anpassung vorsieht. Vorschlag: als Stand der Suche ausweisen (‚keine spätere Verordnung gefunden‘) oder nach dem gelesenen Stand `none`.

## Werkzeuge und Stichproben

* RIS-Abfrage `judikatur "BauG Stmk 1995 §15"` (VwGH) wiederholt: 45 Rechtssätze wie im Prüfblatt; alle im Kopf angeführten Rechtssätze darin gegengelesen.
* Als ‚ohne Wirkung‘ nachgelesen: § 15 Abs 5 und Abs 6 Stmk. BauG, § 3 Abs 5 Oö. Bezirksumlagegesetz. Für die Funktionen bestätigt. §§ 2 und 4 Oö. Bezirksumlagegesetz und §§ 119r bis 119u Stmk. BauG liegen nicht im Zwischenspeicher und wurden hier nicht gelesen.
* `tools/module_erzeugen.py --pruefen`: in Ordnung. Kein Lean-Bau in diesem Review.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 (K2) Prosa gegen `.nurVorgeschrieben` | behoben: Befunde, Spannungen und `site/befunde.md` nennen die offene Lage |
| 2 (K3) Guthaben nur „entrichtet“ | behoben: Doc-Kommentar und Annahme 6a folgen dem Wortlaut („vorgeschrieben“, 2007/17/0084 X01), Ro 2023/13/0022 J02 genannt |
| 3 (K3) ausgewiesener Satz als Schlüsselsatz | behoben: als ausgewiesen gekennzeichnet, aus der Modultabelle genommen |
| 4 (K4) Überschrift „jedes Jahr im Rahmen“ | behoben |
| 5 (K4) Satz der Verordnung als Obergrenze | als Lesart im Doc-Kommentar von `hebesatzImRahmen` |
| 6 (K4) unmögliche Eingaben | Umbau-Beispiel ohne Vergrößerung des Erdgeschoßes; schrumpfender Zubau ist jetzt `offen`, mit Beispiel |
| 7 (K4) Weiteranwendung nach § 33 Abs 2 FAG 2024 | Halbsatz in `frage_tirol_rahmen` |
| 8 (K4) „bewilligte“ Bruttogeschoßfläche | im Doc-Kommentar von `bauabgabeVorschreibung` |
| 9 (K4) 2004/17/0034 X01 | Bedingung ergänzt |
| 10 (K4) spätere Tage beim Einheitssatz | im Doc-Kommentar von `bauEinheitssatzAm` ausgewiesen |

## Nachtrag aus der Schlussprüfung

| Befund | Was geschah |
|---|---|
| (K2) Verjährter Anspruch: War für den Altbestand ein Anspruch entstanden, aber nie vorgeschrieben und verjährt, rechnete `.keinBeitrag` die volle Abgabe. 2002/17/0005 (X01) gibt dazu VfGH B 1528/01 wieder, wonach Einmaligkeitsregeln auch verjährte Beiträge erfassen (Ausnahme: neuer Abgabentatbestand). | behoben: eigener Fall `Altbestand.verjaehrt`, Ergebnis `offen`; Kopf, Spannung, Frage, Beispiel und `site/befunde.md` nachgezogen |
| (K4) Geänderte veröffentlichte Antworten zur Landesumlage und zum Hebesatz fehlten in der Korrekturenliste | zwei Zeilen in `CORRECTIONS.md` |
