# Review: Gartenhaus-Grenzen in neun Bauordnungen

Gemini nicht verfügbar (Kontingent); Review durch Claude-Subagent

Geprüft: `AustrianLawLean/Bauordnung/GartenhausGrenzen.lean`, `AustrianLawLean/Fragen/BauenGrenzen.lean`, gegen die
Definitionen und Köpfe der neun Querschnitte und `Bauordnung.lean`. Kein neuer Gesetzestext, daher kein RIS-Abruf.
Gelesen nach `.agents/skills/semantische-pruefung/SKILL.md` (Achse 2 und die Grenzwerte der Achse 1 gegen die Querschnitte).

## Ergebnis (Kurz)

Die Grenzwerte aller neun `grenze_*` stimmen mit den Querschnitts-Definitionen überein (Einheit dm², `≤` inklusiv,
jeweils gegen `qm n = 100 * n`). Paragraphenangaben stimmen mit den Köpfen überein. Kein Fund der Klasse 1.

## Klasse 1 (Fehler im Modell)

Keine.

Einzelabgleich: Wien `f ≤ qm 12` (gartenhausFrei, Höhe 250 ≤ 250); NÖ `f ≤ qm 10`, Höhe 250 ≤ 300; OÖ frei `≤ 15`,
Anzeige `≤ 35`; Salzburg `≤ 12`, Seite 300 ≤ 400, Höhe 250 ≤ 250; Steiermark Mitteilung `≤ 40`, sonst vereinfacht;
Tirol `≤ 15`, Höhe 250 ≤ 280, `dreiSeiten = true`; Vorarlberg Anzeige `≤ 25`, Höhe 250 ≤ 350; Kärnten Mitteilung
`≤ 25`; Burgenland Mitteilung `≤ 20`, darüber `none`. Die Paragraphen in den Docstrings (Wien § 62a Abs 1 Z 5,
NÖ § 17 Z 8, Oö. § 26 Z 11 / § 25 Abs 1 Z 9 und 9b, Sbg § 2 Abs 2 Z 1, Stmk § 21 Abs 1 Z 2, Tirol § 28 Abs 3 lit f,
Vbg §§ 18 bis 20, Ktn § 7 Abs 1 lit a, Bgld § 16 Abs 3) stehen so in den Querschnittsköpfen.

## Klasse 2 (Aussage zu weit)

1. `GartenhausGrenzen.lean`, `frei_obergrenzen` (Docstring und Befund „Die Grenzen sind scharf“): Der Docstring sagt, frei sei das
   Häuschen „genau in den fünf Ländern“, der Befund, die größte freie Grundfläche sei 15 m² und NÖ „das strengste der
   fünf Länder mit freiem Gartenhaus“. Der Satz beweist nur fünf Äquivalenzen für die fünf Länder; dass Steiermark, Vorarlberg,
   Kärnten und Burgenland nie `frei` liefern, steht in keinem Satz dieses Moduls (folgt aus `grenze_*`, ist aber nicht
   ausgesprochen; `ueber_40_qm_immer_bewilligung` deckt es nur für f > 40 m²). Vorschlag: Satz um die vier Länder erweitern
   (`… ≠ some .frei` für jede Grundfläche) oder die Prosa auf „in diesen fünf Ländern“ und „größte Obergrenze unter den fünf“ kürzen.
2. `Fragen/BauenGrenzen.lean`, `frage_elf_quadratmeter`: Die Antwort nennt Ja für Wien, Salzburg, Oberösterreich und Tirol, der
   Lean-Satz beweist nur Wien (frei) und Niederösterreich (Baubewilligung); die drei anderen stützt allein der Verweis auf
   `streifen_10_bis_12`. Ferner fragt die Frage „in welchen Ländern ja, in welchem nicht“, die Antwort sagt nichts zu
   Steiermark, Vorarlberg, Kärnten, Burgenland (dort Mitteilung bzw. Anzeige, also ebenfalls nicht frei); die Leserin könnte
   daraus schließen, nur NÖ sei nicht frei. Vorschlag: Satz auf alle neun Länder ausdehnen oder `streifen_10_bis_12` mit
   `qm 11` anwenden, und die vier Länder mit Mitteilung/Anzeige/Nein ergänzen.
3. `Fragen/BauenGrenzen.lean`, `frage_oberoesterreich_15`: Antwort „(Tirol ebenso)“ ist durch den Satz nicht gedeckt (nur Oberösterreich bewiesen);
   zudem mehrdeutig, weil „dort anzeigepflichtig“ für Tirol nicht gilt (Tirol: Baubewilligung bei 15 m² + 1 dm²). Klammer streichen oder
   präzisieren.
4. `GartenhausGrenzen.lean`, `hoehe_seite_ohne_einfluss`: Der Docstring spricht von „jedem Gartenhaus mit derselben Grundfläche,
   höchstens 2,50 m Höhe und höchstens 3 m längster Seite“; der Satz verlangt zusätzlich `dreiSeiten = true`
   (im Typ fest). Die Voraussetzung „dreiseitig zugänglich“ fehlt im Docstring (Tirol hängt daran). Außerdem fehlt der Satz
   in `## Befunde` (kein Fehler, aber der Kopf nennt ihn nirgends).

`ueber_40_qm_immer_bewilligung` und `streifen_10_bis_12` sind in Docstring und Befund wortgetreu zum Satz (Hausgarten, 2,50 m, 3 m, freistehend
genannt). Der Befund zu `ueber_40_qm_immer_bewilligung` ist ehrlich zu Burgenland (`none`).

## Klasse 3 (fehlendes Beispiel)

1. `GartenhausGrenzen.lean`: Kein Beispiel (`example`) für die scharfen Grenzen von Wien (1200/1201), Salzburg, Tirol, NÖ (1000/1001),
   Vorarlberg, Kärnten, Burgenland (2000 mitteilung, 2001 `none` ist da) und für Oberösterreich 1500/1501; das gesammelte Beispiel
   deckt nur 1100 (Wien, NÖ), Steiermark 4000/4001, Oberösterreich 3500/3501, Burgenland 2001. Die Docstrings versprechen „genau an den
   Grenzen und einen Quadratdezimeter darüber“; das gilt nur für Steiermark und OÖ-Anzeige. Die Randfälle stehen zwar in den
   `gartenhaus_randfaelle` der Querschnitte, aber nicht in diesem Modul. Vorschlag: eine weitere `example`-Liste mit je Land
   Grenze und Grenze + 1 dm².
2. `ueber_40_qm_immer_bewilligung`: Kein Beispiel pro Ausgang (vereinfacht in der Steiermark, `none` im Burgenland, Bewilligung
   anderswo); nur Wien 41 m² als Anwendung. Ein `example` für Steiermark mit 4100 (`bewilligungVereinfacht`) und eines mit Burgenland
   (`none`) würde den Nicht-Leerheits-Nachweis für beide Alternativen der Folgerung erbringen.
3. `streifen_10_bis_12`: Randpunkte 1001 und 1200 nicht ausdrücklich (nur 1100); Vorschlag `decide`-Beispiel mit f = 1001 und f = 1200 sowie 1000 und 1201 als Gegenprobe.

## Klasse 4 (Prosa)

1. Dateikopf Annahme (1) nennt Hausgarten, 2,50 m, 3 m, dreiseitig, nicht aber „Abstandsflächen eingehalten“ (steht nur im Befund) und
   „Freistellung nicht schon genutzt“ (Salzburg, NÖ); beides ist in `Lage.hausgarten` festgelegt (`erleichterungSchonGenutzt := false`).
   In `Fragen/BauenGrenzen.lean` steht es im Kopf, im Modulkopf nicht. Vorschlag: in Annahme (1) ergänzen.
2. Befund „Streifen“: „verallgemeinert `Bauordnung.gartenhaus_wien_12_noe_10`“; dieser Satz nutzt Höhe 240 cm (nicht 250) und ist deshalb eine
   Verallgemeinerung bei anderer Höhe. Kosmetisch: „(dort 2,40 m Höhe)“ ergänzen.
3. Befund zu Niederösterreich: „das vereinfachte Verfahren … tritt hier nur bei Schutzzone, vorderem Bauwich u. Ä. ein“ stimmt, gilt aber nur bis
   10 m²; für f > 10 m² ist es nie anwendbar (Docstring sagt das richtig, Befund könnte es „bis 10 m²“ nennen).
4. Docstring `grenze_burgenland`: „(nicht modelliert, ausgewiesen)“; „Ausweis“ im Kopf bezeichnet Sätze, die nur Definitionen entfalten.
   Für Burgenland ist `none` ein ehrlicher Ausgang des Modells, kein Gesetzesinhalt; der Befund sagt es, der Docstring könnte „(das Modell weiß es nicht)“ ergänzen.
5. Dateikopf nennt das Modul als Beleg für die „scharfen Grenzen“; da die Grenzen im Modell der Querschnitte gelten, ist „scharf“ nur im
   Sinn der Modelle zu lesen (steht in „Nicht modelliert“, könnte im Befund kurz wiederholt werden).

## Fragen: Ja/Nein am Anfang

* `frage_elf_quadratmeter`: Beginnt mit „Ja in Wien …, Nein in Niederösterreich“ (siehe Klasse 2, Punkt 2).
* `frage_fuenfundvierzig_quadratmeter`: „Nein (im Modell)“, richtig (Steiermark vereinfacht, Burgenland `none`).
* `frage_oberoesterreich_15`: „Ja“, richtig (15 m² frei, 15 m² + 1 dm² Anzeige; beides im Satz).

Keine Namen von Personen in den geprüften Dateien.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Klasse 2.1 `frei_obergrenzen` | Neuer Satz `nie_frei_in_vier_laendern` (Steiermark, Vorarlberg, Kärnten, Burgenland nie frei), Befund auf „im Modell der Querschnitte“ gestellt |
| Klasse 2.2 `frage_elf_quadratmeter` | Satz auf alle neun Länder erweitert, Antwort nennt die vier übrigen Länder |
| Klasse 2.3 `frage_oberoesterreich_15` | Klammer zu Tirol gestrichen, „in Oberösterreich anzeigepflichtig“ |
| Klasse 2.4 `hoehe_seite_ohne_einfluss` | Docstring nennt „dreiseitig zugänglich“, Satz steht in `## Befunde` |
| Klasse 3 (Beispiele) | Beispiele an jeder Grenze (Grenze und +1 dm²) für alle Länder; Steiermark und Burgenland über 40 m² |
| Klasse 4 | Annahmen im Kopf ergänzt (Abstände, Freistellung), 2,40 m bei `gartenhaus_wien_12_noe_10`, NÖ „nur bis 10 m²“, Burgenland „das Modell weiß es nicht“, „scharf“ nur im Modell |
