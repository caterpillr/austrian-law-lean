# Semantische Prüfung: Ortslage in § 10 Abs 2 Oö. NSchG 2001 nach den Materialien

Geprüft: die Änderung an `AustrianLawLean/Naturschutz/Tabelle.lean` und die neue Datei
`AustrianLawLean/Fragen/OoeUferschutz.lean` gegen die geltende Fassung (§§ 3, 5, 6, 9, 10, Übergangsrecht), die Fassung des § 10 ab
1. 8. 2019, Ausschussbericht Beilage 1103/2019 und Regierungsvorlage Beilage 1031/2019 sowie die gespeicherten RIS-Suchseiten.
Beide Lean-Dateien übersetzen. Kein neuer RIS-Abruf.
Klassen: 1 verdrehte Ungleichung oder falsches Ergebnis, 2 sachlicher Widerspruch, 3 überzogen oder nicht mitbewiesen, 4 Unschärfe.

## Ergebnis zur Kernfrage

Die Materialien tragen die Lesart „eines der beiden Merkmale genügt“; eine Gegenstelle wurde nicht gefunden.

* **§ 10 Abs 2:** Ausschussbericht zu Art. I Z 18, S. 14, wörtlich und mit richtiger Seite zitiert.
* **§§ 5 und 6:** zu Art. I Z 10 und 14, S. 8 f., wörtlich und mit richtigen Seiten zitiert. Das Zitat endet vor der Klammer zum
  Seeuferschutzbereich; das ändert den Sinn nicht.
* Die Stelle auf S. 13 (Gebäude „generell“, im Grünland und im Bauland, § 10 Abs 2 Z 1) widerspricht nicht: Derselbe Absatz nennt die
  Freistellung in geschlossenen Ortschaften, S. 14 auch die im Plangebiet.
* **Reichweite:** Die Trennung Fließgewässer und See stimmt (§ 9 Abs 2 ohne Ortslage, Verordnung nach § 9 Abs 4). Frei wird in der
  Ortslage nur die besondere Bewilligung nach § 10 Abs 2. § 10 Abs 1 bleibt, verweist aber auf § 5, dessen Einleitungssatz dieselbe
  Ausnahme hat; § 6 Abs 1 hat daneben den Fall der Sternchensignatur. Die Diff behauptet nichts Weitergehendes. Versiegelung ist
  Z 2 und setzt Grünland voraus; das Modell führt das als Eingabe.
* **Inkrafttreten und Übergang:** 1. 8. 2019 und Art. IV Abs 2 (anhängige Feststellungsverfahren nach altem Recht) stimmen. Der
  Einleitungssatz lautet in der Fassung 2019 wie heute.
* **Lean:** `ooeFliessAusnahmeStrikt` (beide Merkmale nötig) ist die richtige Übersetzung der strengen Lesart. Die Richtungen von
  `ooe_versiegelung_lesarten_verschieden_gdw` und `ooe_versiegelung_materialien_nie_strenger` und die Grenze 5 m² stimmen.

## Klasse 1

Nichts gefunden.

## Klasse 2

1. **Die Angabe zur Rechtsprechungssuche ist falsch** (`Tabelle.lean`, Abschnitt `## Rechtsprechung`, „Weitere Suche“). Behauptet:
   VwGH und LVwG mit „Fließgewässeruferschutzbereich“ ohne Treffer. Die drei gespeicherten Suchen (VwGH nur Rechtssätze, VwGH mit
   Text, LVwG) haben tatsächlich nach **„Flißgewässeruferschutzbereich“** gesucht (Tippfehler, sichtbar im Suchfeld und in der
   Adresse). Null Treffer besagen daher nichts. Richtig geschrieben war nur eine VwGH-Suche mit drei Wörtern zugleich
   („Bebauungsplan Fließgewässeruferschutzbereich geschlossene Ortschaft“, nur Rechtssätze).
   Folge: „ein Gericht hat sie nach dieser Suche nicht entschieden“ und der Satz in `frage_ortschaft_ohne_plan` („nach der Suche des
   Modells nicht entschieden“) sind derzeit nicht belegt. Abhilfe: die drei Suchen richtig geschrieben wiederholen und Treffer lesen;
   bis dahin den Satz streichen und „nicht gesucht“ sagen.
2. **Alter Satz widerspricht den neuen Materialien** (`Tabelle.lean`, „Normgeschichte“): „ob die Neufassung … sachlich etwas ändern
   wollte, ist nicht belegt (dazu jetzt die Materialien …)“. Die Materialien belegen es: „so wie schon bisher“ (S. 8 f.) und „bereits
   ex lege“ (S. 14). Abhilfe: etwa „Nach dem Ausschussbericht sollte die Freistellung im Fließgewässeruferschutzbereich bleiben wie
   bisher“. „Das stützt die Lesart ‚weder noch‘“ kann bleiben.
3. **Die neue Fragendatei fehlt in `AustrianLawLean.lean`.** `tools/module_erzeugen.py --pruefen` meldet „fehlt: import
   AustrianLawLean.Fragen.OoeUferschutz“; das Gate ist so rot und der allgemeine Build prüft die Fragen nicht. Abhilfe:
   `python3 tools/module_erzeugen.py`.

## Klasse 3

1. **`frage_freie_landschaft`: „Ja“ ohne den Vorbehalt der Verordnung.** § 10 Abs 4 Z 3 erlaubt, die Bewilligungspflicht nach Abs 2 für
   bestimmte Vorhaben in einzelnen Bereichen aufzuheben. Gerade für die Donau nennt der Ausschussbericht (S. 15) eine bestehende
   Donauuferschutz-Ausnahmeverordnung, die als Verordnung nach § 10 Abs 4 weitergilt (Art. IV Abs 10). Ihr Inhalt wurde nicht gelesen.
   Das Modell kennt sie nicht; „Dieselben Annahmen wie oben“ nennt sie nicht. Gegenbeispiel: eine Fläche, für die eine solche
   Verordnung die Versiegelung freistellt. Abhilfe: in der Antwort „wenn keine Verordnung nach § 10 Abs 4 das Vorhaben freistellt
   (für die Donau gibt es eine, hier nicht gelesen)“; unter `## Nicht modelliert` steht bisher nur „Ausnahmen für geschlossene
   Ortschaften“, das um § 10 Abs 4 (einzelne örtliche Bereiche) ergänzen.
2. **VwGH-Auswahl** (`Tabelle.lean`, „Weitere Suche“): „die neuesten mit Oö.-Bezug gesichtet“ sagt zu viel. Nach dem Suchprotokoll ist
   nur die erste Seite (100 von 105) gespeichert; die zehn geöffneten Volltexte sind die neuesten unter 48 nach Datum lesbaren Zeilen,
   mit und ohne Oö.-Bezug. Für die übrigen Zeilen ist die Reihenfolge nicht geprüft. Abhilfe: „zehn neuere Entscheidungen aus der
   ersten Trefferseite gesichtet“. Dass keine davon die Ortslage nach der geltenden Fassung prüft, passt zu den Texten (Stichwortsuche).

## Klasse 4

1. `frage_ortschaft_ohne_plan` fragt nach „befestigtem Boden“. Das Gesetz sagt „Versiegelung“ und unterscheidet in § 5 Z 18
   „Befestigung“ und „Versiegelung“. Besser „12 m² versiegelten Boden“.
2. Derselbe Docstring: „andere Verfahren (etwa nach Bau- oder Wasserrecht)“. Auch andere naturschutzrechtliche Pflichten sind nicht
   geprüft (Schutzgebietsverordnungen nach §§ 11, 24, 25; Anzeige nach § 6).
3. Ob die geschärfte Lesart eine Zeile in `CORRECTIONS.md` braucht (AGENTS.md, „geschärfte Lesarten“), ist zu entscheiden; das Ergebnis
   des Modells ändert sich nicht.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| Klasse 2, 1 (Suche mit Tippfehler) | Suchen mit richtiger Schreibung wiederholt, Treffer und Ergebnis in `AustrianLawLean/Naturschutz/Tabelle.lean`, „Weitere Suche“, neu gefasst. |
| Klasse 2, 2 (Normgeschichte) | Satz durch den Befund der Materialien ersetzt. |
| Klasse 2, 3 (Import fehlt) | `AustrianLawLean.lean` neu erzeugt. |
| Klasse 3, 1 (Verordnung nach § 10 Abs 4) | Vorbehalt in der Antwort von `frage_ortschaft_ohne_plan` (gilt für beide Fragen) und unter „Nicht modelliert“. |
| Klasse 3, 2 (VwGH-Auswahl) | Mit der Neufassung der Suchangabe entfallen. |
| Klasse 4, 1 und 2 | „versiegelten Boden“; andere naturschutzrechtliche Pflichten genannt. |
| Klasse 4, 3 (`CORRECTIONS.md`) | Keine Zeile: Das Ergebnis des Modells ändert sich nicht. |

Zusätzlich (Lauf der Zitatprüfung): Die Geltungsangabe zur Fassung `LOO40002248` in der „Normgeschichte“ war falsch („vom 1. 1. 2010“); berichtigt auf 1. 1. 2002 bis 31. 5. 2014. Die beiden Zitate aus Entscheidungen des LVwG Oberösterreich, die `tools/zitate.py` nicht findet, stehen wörtlich in den Volltexten im RIS.
