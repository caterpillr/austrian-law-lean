# Review Landesabgaben: Landesumlage, Oö. Bezirksumlage, steirische Bauabgabe (Nachtrag)

**Urteil: nach kleinem Fix.** Befunde: Klasse 1: 0; Klasse 2: 2; Klasse 3: 3; Klasse 4: 5.

Geprüft: `LandesAbg/Sonderabgaben.lean`, `LandesAbg/SonderabgabenAllaussagen.lean`, `LandesAbg/Umlagen.lean`, `LandesAbg/UmlagenAllaussagen.lean` (geänderte Teile), `Fragen/Sonderabgaben.lean`, `Fragen/Landesumlagen.lean`. Die Gesetzestexte wurden zuerst ohne den Code gelesen und die Randfälle selbst beantwortet. Die Grenzjahre des FAG 2024, die Ausnahme der Statutarstädte, das zweitvorhergegangene Jahr, die Geltung ab Verwaltungsjahr 2022, die Einheitssätze an den Grenztagen (auch die Rückwirkung von LGBl. Nr. 23/2025 laut § 2 der Verordnung, `LST40034249`), die Gewichtung der Geschoße und die Befreiung nur nach entrichteter Abgabe stimmen. Die geprüften Rechtssatz-Zitate (2005/17/0005, 99/17/0142) sind wörtlich und richtig zugeordnet.

## Befunde

1. **Klasse 2**, § 15 Abs 2 Stmk. BauG, `LandesAbg/Sonderabgaben.lean`, `bauabgabeVorschreibung` (`.zuOderUmbau`): Die Verdoppelungsgrenze des § 4 Z 64 gehört nur zum Begriff Zubau, wird aber auch auf den Umbau angewandt. Ein Umbau (Umgestaltung ohne Vergrößerung der äußeren Abmessungen, § 4 Z 58), etwa Zwischendecken in einer Halle von 100 m² auf 250 m² Geschoßfläche, ist nach Abs 2 mit der neu gewonnenen Fläche abzurechnen. `bauabgabeVorschreibung ⟨2026,3,2⟩ (.zuOderUmbau ⟨⟨100,0⟩,⟨0,0⟩⟩ ⟨⟨100,150⟩,⟨0,0⟩⟩) 0` ergibt `.offen`; nach dem Text sind es 978 Euro. Richtig: Zubau und Umbau unterscheiden (eigene Konstruktoren oder ein Merkmal „äußere Abmessungen vergrößert“) und die Grenze nur beim Zubau prüfen.
2. **Klasse 2**, § 3 Abs 4 Oö. Bezirksumlagegesetz 1960, `LandesAbg/Umlagen.lean`, `hebesatzImRahmen`: Die Verordnung ist nur ein `Bool`; den Hebesatz, den die Landesregierung festsetzt, kennt das Modell nicht. `hebesatzImRahmen 9000 true .ja .ja` ergibt `.ja`, auch wenn die Verordnung 26 v. H. festsetzt. Der Gesetzestext ermächtigt die Landesregierung, „durch Verordnung einen dem unbedingt notwendigen Bedarf entsprechenden höheren Hebesatz festzusetzen“: Gedeckt ist über 25 v. H. höchstens der festgesetzte Satz. Richtig: `verordnungssatz : Option Nat` statt `verordnung : Bool`, ein Hebesatz über 25 v. H. und über dem festgesetzten Satz ergibt `.nein`; Beispiel an beiden Seiten.
3. **Klasse 3**, § 15 Abs 1 Stmk. BauG, `bauEinheitssatzAm` und `bauabgabeVorschreibung`: Der Parameter `bewilligung` heißt überall „Tag der Baubewilligung“. Nach VwGH 26. 6. 2018, Ra 2018/16/0068 (ECLI:AT:VWGH:2018:RA2018160068.L01, dort mit Hinweis auf 97/17/0499), ist der Abgabentatbestand mit der **Zustellung** der Baubewilligung erfüllt. Ein Bescheid mit Datum 20. 12. 2024, zugestellt am 7. 1. 2025, fällt unter 13,04 statt 11,40 Euro. Richtig: Parameter und Text auf den Tag der Zustellung stellen und den Rechtssatz im Kopf anführen; ebenso in den beiden Fragen.
4. **Klasse 3**, `LandesAbg/SonderabgabenAllaussagen.lean`, Dateikopf und `-- Modultabelle:`: Der Kopf nennt die Verringerung für Betriebsobjekte, die Anrechnung, den Zu- und Umbau und den Entfall nach Abs 8 weiterhin als nicht modelliert, obwohl dieselbe Datei jetzt Sätze dazu enthält. Die Modultabellenzeile sagt ‚bewilligte Fläche und Anrechnung nicht modelliert‘. Der Abschnitt `## Rechtsprechung` sagt, bei der Wiedererrichtung entfalle die Vorschreibung, ohne die Bedingung des VwGH (entrichtete Abgabe), und `## Befunde` erwähnt die neuen Sätze nicht. Richtig: Kopf und Tabellenzeile nachziehen, `site/module.md` neu erzeugen.
5. **Klasse 3**, `Altbestand.nurVorgeschrieben`: Der Doc-Kommentar sagt, die Rechtssätze entschieden den Fall nicht. 2005/17/0005, 97/17/0499 und 2002/17/0005 sagen aber, Abs 8 Z 1 komme *nur* bei entrichteter Abgabe zum Tragen; auch die Überschrift unter `## Spannungen` und die Frage `frage_bau_wiedererrichtung` sagen das so. Offen lässt sich die Lage allenfalls damit begründen, dass 2004/17/0034.X02 den Entfall ‚jedenfalls‘ nur für den Fall verneint, dass weder entrichtet noch auch nur vorgeschrieben wurde. Richtig: entweder wie `.keinBeitrag` rechnen oder `.offen` als Lesart mit diesen beiden Rechtssatzgruppen begründen.
6. **Klasse 4**, Parameter `guthaben` (`bauabgabeVorschreibung`): (a) § 15 Abs 1 Satz 3 rechnet die „vorgeschriebene Bauabgabe“ an; der Doc-Kommentar verlangt „vorgeschriebene und entrichtete“, ohne das als Lesart auszuweisen. (b) Ein Aufschließungsbeitrag für den Altbestand, der schon den Entfall oder die Beschränkung auf die Mehrfläche trägt, würde als Guthaben nach § 119 Abs 8 ein zweites Mal wirken. Richtig: beide Punkte als Lesart in die Annahmen.
7. **Klasse 4**, § 15 Abs 7: Die 25 % werden auch bei Zu- und Umbau und bei der Wiedererrichtung angewandt, der Wortlaut sagt „Bei der Errichtung von Betriebsobjekten“. Richtig: als Lesart in Annahme (6a) nennen.
8. **Klasse 4**, `LandesAbg/UmlagenAllaussagen.lean`, `## Was bewiesen ist`, erster Punkt: Die fette Überschrift „Jeder gelesene Satz liegt für jedes Jahr im Rahmen“ sagt mehr als `satz_im_rahmen_jedes_jahr` (nie `some false`). Richtig: ‚liegt in keinem Jahr über dem Höchstsatz‘.
9. **Klasse 4**, `site/module.md` entspricht nicht den geänderten `-- Modultabelle:`-Zeilen; `python3 tools/module_erzeugen.py --pruefen` endet mit Fehler, das Gate ist damit rot. Richtig: neu erzeugen (nach Befund 4).
10. **Klasse 4**, `stand/`: Für die zitierten Dokumente `LST40028985` (Verordnung LGBl. Nr. 23/2022), `LST40011034` (§ 119 Stmk. BauG) und `LOO40022454` (Art II LGBl. Nr. 71/2021) fehlt ein Eintrag. Daneben steht die Suche zum Oö. Bezirksumlagegesetz im Kopf von `LandesAbg/Sonderabgaben.lean` und gehört nach `LandesAbg/Umlagen.lean`.

## Werkzeuge

* `lake build` der Module `SonderabgabenAllaussagen`, `Fragen.Sonderabgaben`, `Fragen.Landesumlagen`: erfolgreich.
* `tools/module_erzeugen.py --pruefen`: Fehler (Befund 9).
* `tools/stand_daten.py pruefen`: in Ordnung.
* RIS-Stichproben: Fassung des § 15 Stmk. BauG zum 31. 12. 2021 (`LST40025377`, gleich bis auf den Einheitssatz 10 Euro), § 4 zum 1. 1. 2022 (Zubau gleich), §§ 2, 4 und 5 Oö. Bezirksumlagegesetz (ohne Wirkung auf die Funktionen), Suche ‚Bezirksumlage‘ beim VwGH (ein Treffer, 2005/11/0175).

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 (K2) Verdoppelungsgrenze beim Umbau | behoben: `Vorhaben.zubau` mit der Grenze des § 4 Z 64, `Vorhaben.umbau` ohne; Beispiel zu beiden |
| 2 (K2) Verordnung nur als Bool | behoben: `hebesatzImRahmen` nimmt den Satz der Verordnung (`Option Nat`); darüber steht „nein“ fest |
| 3 (K3) Zustellung statt Tag der Bewilligung | behoben: Docstrings, Kopf (Ra 2018/16/0068) und Fragen |
| 4 (K3) Kopf von `SonderabgabenAllaussagen` veraltet | behoben: Rechtsprechung, Befunde, Nicht modelliert, Modultabelle |
| 5 (K3) `Altbestand.nurVorgeschrieben` | bleibt `offen`, Docstring begründet es mit 2005/17/0005 gegen 2004/17/0034 (X02) |
| 6 (K4) Guthaben | als Lesart in Annahme 6a ausgewiesen, auch gegen doppeltes Anrechnen |
| 7 (K4) Abs 7 beim Zu- und Umbau | als Lesart in Annahme 6a ausgewiesen |
| 8 (K4) „jedes Jahr im Rahmen“ | Satz im Kopf berichtigt |
| 9 (K4) `site/module.md` | beim Einpflegen neu erzeugt |
| 10 (K4) `stand/` und Suchvermerk | Einträge beim Einpflegen ergänzt; der Vermerk zur Bezirksumlage steht jetzt im Kopf von `Umlagen` |
