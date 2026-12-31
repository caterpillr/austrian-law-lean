# Review PR #1575: Entscheidungsbäume „Brauche ich eine Baubewilligung?“

Stand 30. Dezember 2026. Nur gelesen, nichts gebaut, kein Gate, keine Mutation. Inoffiziell, keine Rechtsauskunft.

**Befunde: K1: 5 · K2: 4 · K3: 3 · K4: 3**

**Vor dem Merge beheben:** alle K1 und K2. K3 und K4 nach Möglichkeit.

## K1 (falsche Entwarnung oder falsches Ergebnis)

### K1-1 Salzburg, Solaranlage: Flachdach wird „frei“
`AustrianLawLean/Bauordnung/DiagrammSalzburg.lean:82`, `site/dot/bau-sbg-pv.dot` (pv2)

Frage: „Flach in Dach oder Wand, oder höchstens 30 cm parallel dazu (Dach: nicht über den First)?“ → „Frei“.

§ 2 Abs 4 Z 1 BauPolG: „b) auf **geneigten** Dächern in einem Abstand bis höchstens 30 cm […] angebracht werden […]; c) auf Flachdächern zumindest **1 m zurückversetzt** vom aufgehenden Mauerwerk angebracht werden und ihre Höhe lotrecht zum Flachdach 1 m nicht übersteigt“.

Module, die flach und parallel am Rand eines Flachdachs liegen, bekommen „frei“. Der Seitentext nennt die Bedingung für Flachdächer als zusätzlich frei und rettet das Bild nicht.

Vorschlag: „In die Dach- oder Wandfläche eingefügt, oder auf einem **geneigten** Dach höchstens 30 cm Abstand (nicht über den First)?“, sonst eigene Frage zum Flachdach (1 m zurück, höchstens 1 m hoch) oder „Offen“.

### K1-2 Salzburg, Gartenhaus: nach der Person statt nach dem Wohnbau gefragt
`DiagrammSalzburg.lean:64` (gh6)

„Haben **Sie** diese Freistellung noch nicht genutzt?“ → „Frei“.

§ 2 Abs 2 Z 1 lit b: „von dieser Bestimmung für den betreffenden **Wohnbau** noch nicht Gebrauch gemacht worden ist“ (lit c: bei Hausgärten im Zubehör-Wohnungseigentum je Wohneinheit).

Neue Eigentümer, Mieter oder Miteigentümer antworten „ja“, obwohl Voreigentümer oder Nachbarn im selben Haus die Ausnahme schon genutzt haben.

Vorschlag: „Wurde diese Ausnahme für dieses Wohnhaus (im Wohnungseigentum mit Hausgarten: für Ihre Wohnung) noch von niemandem genutzt?“

### K1-3 Oberösterreich, Gartenhaus: „ebenerdig, eingeschossig“ wird nie gefragt
`DiagrammOberoesterreich.lean:58` ff., `bau-ooe-gh.dot`

§ 26 Z 11: „nicht Wohnzwecken dienende **ebenerdige, eingeschossige** und freistehende Gebäude bzw. Schutzdächer, jeweils mit einer bebauten Fläche bis zu 15 m²“. § 25 Abs 1 Z 9: „nicht Wohnzwecken dienenden **eingeschossigen** Gebäuden mit einer bebauten Fläche bis zu 35 m²“.

Ein Häuschen mit Obergeschoß oder Keller bis 15 m² wird „frei“, bis 35 m² „Anzeige“. Nach § 24 Abs 1 Z 1 ist es bewilligungspflichtig. Die Höhe fragt das Bild auch nicht. Das Modell führt die Eigenschaft nicht als Eingabe.

Vorschlag: Frage „Nur ein Geschoß zu ebener Erde (kein Keller, kein Obergeschoß)?“, nein oder weiß nicht → Bewilligung.

### K1-4 Steiermark, Gartenhaus: Begriff „Nebengebäude“ nur halb gefragt
`DiagrammSteiermark.lean:58` ff., `bau-stmk-gh.dot`

§ 4 Z 47: „Nebengebäude: **eingeschoßige, ebenerdige**, unbewohnbare Bauten von untergeordneter Bedeutung mit einer **Geschoßhöhe bis 3,0 m**, einer Firsthöhe bis 5,0 m und bis zu einer bebauten Fläche von 40 m²“.

Gefragt werden nur First und Fläche. Ein zweigeschossiger oder unterkellerter Bau, oder ein Raum mit 3,5 m Geschoßhöhe, landet bei „Mitteilung, dann beginnen“. Der Kopf des Querschnittmoduls sagt selbst, dass dann die Baubewilligung nötig ist.

Vorschlag: eine Frage „ein Geschoß zu ebener Erde, Raum höchstens 3 m hoch?“.

### K1-5 Tirol, Stützmauer mit Zaun darauf wird „frei“
`DiagrammTirol.lean:99` (zn5, zn6), `bau-tirol-zn.dot`

Weg: hält Erde zurück → „Stützmauer höchstens 1 m hoch?“ ja → nicht zur Verkehrsfläche → „Frei“. Nach einem Zaun wird nicht gefragt (nur im Ast über 1 m).

§ 28 Abs 3 lit c: frei „Einfriedungen bis zu einer Höhe von **insgesamt** 1,50 m und von Stützmauern bis zu einer Höhe von 1 m außer gegenüber Verkehrsflächen“. Abs 2 lit b: Anzeige für „Stützmauern und Einfriedungen bis zu einer Höhe von insgesamt 2 m“.

Eine 1 m hohe Mauer mit 1,50 m oder höherem Zaun wird „frei“, obwohl der Zaun selbst oder die Gesamthöhe die Grenze übersteigen kann. Steiermark, Oberösterreich und Kärnten fragen den Zaun ab.

Vorschlag: Frage „Ohne Zaun oder Geländer darauf?“; sonst über die Gesamthöhe (bis 2 m Anzeige, darüber oder unklar „Offen“).

## K2

### K2-1 Niederösterreich, Gartenhütte: „Ihre erste“
`DiagrammNiederoesterreich.lean:64` (gh7)

§ 17 Z 8: „jeweils **einer** Gartenhütte […] mit einer überbauten Fläche von jeweils nicht mehr als 10 m² […] **pro Wohnung** mit zugeordneter Gartenfläche“. Wer eine Wohnung mit alter Hütte übernimmt, liest „meine erste“ und bekommt „frei“.

Vorschlag: „Steht zu dieser Wohnung noch keine Gartenhütte?“

### K2-2 Becken: „Wasser“ statt Fassungsvermögen
Wien `DiagrammWien.lean:80` (60 m³), NÖ `DiagrammNiederoesterreich.lean:80` (50 m³), Kärnten `DiagrammKaernten.lean:73` (80 m³), Steiermark `DiagrammSteiermark.lean:86` ff. (100 m³)

Normtext: „Ausmaß von 60 m3 **Rauminhalt**“ (Wien Z 22), „**Fassungsvermögen** von nicht mehr als 50 m3“ (NÖ), „80 m3 **Rauminhalt**“ (Kärnten), „100 m³ **Rauminhalt**“ (Steiermark). Wer die Füllmenge rechnet, bekommt bei einem größeren Becken „frei“ oder „Mitteilung“.

Vorschlag: „Fassungsvermögen (Rauminhalt bis zum Rand) höchstens … m³?“

### K2-3 Burgenland, Gartenhaus und Carport: „Grundfläche“ statt Brutto-Grundfläche
`DiagrammBurgenland.lean:57` (gh2, ebenso cp2)

§ 16 Abs 3 Z 3: „bis zu einer **Brutto**-Grundfläche bis 20 m²“. Ein zweigeschossiger Bau mit 15 m² Standfläche wird als „Mitteilung“ geführt.

Vorschlag: „Grundfläche aller Geschoße zusammen höchstens 20 m²?“

### K2-4 Burgenland, Zaun: Sockel wird nicht gefragt
`DiagrammBurgenland.lean:121` (zn2)

§ 16 Abs 3 Z 4: „**Sockel bis 1 m** sowie Einfriedungen bis 2 m Höhe“. Ein 2 m hoher Aufbau mit 1,80 m Sockelmauer bekommt „Mitteilung“.

Vorschlag: „Gemauerter Sockel höchstens 1 m?“, nein → „Offen“.

## K3 (fehlende Prüfung)

1. **Kärnten, Becken** (`bau-ktn-pool.dot`): § 7 Abs 1 lit a Z 6 gilt nur, „wenn sich diese **nicht innerhalb von Gebäuden** befinden“. „Im Freien?“ fragen.
2. **Weitere Merkmale:** Salzburg § 2 Abs 2 Z 1 „**eingeschoßige** Nebenanlagen“ (Gartenhaus, wegen 2,5 m praktisch nur Keller); Salzburg Z 24 Zaun an der Straße nur „innerhalb des Bauplatzes“; Steiermark § 21 Abs 1 Z 2 lit b begrenzt auch die **Abstellflächen** auf zusammen 40 m² (Carport).
3. **Übersichtsseiten** (Pflichten für Private, die fehlen; höchstens fünf):
   - Burgenland: Mitteilung eines geringfügigen Vorhabens spätestens 14 Tage vor Baubeginn (§ 16 Abs 1).
   - Kärnten: Mitteilung vor der Ausführung (§ 7 Abs 4).
   - Kärnten: Beginn binnen einer Woche melden (§ 31).
   - Niederösterreich: Baubeginn vorher anzeigen; Anzeige wird nach 4 Wochen ohne Baubeginn unwirksam (§ 26).
   - Steiermark: meldepflichtiges Vorhaben vorher der Gemeinde schriftlich mitteilen (§ 21 Abs 3).

## K4 (Text)

1. `site/bauen-salzburg-diagramm.md:5` und `site/bauen-tirol-diagramm.md:5` versprechen Bilder zu „Pool … Solaranlage, Carport“; Salzburg hat keine zu Pool und Carport, Tirol keine zu Pool und Solaranlage.
2. `site/bauen-salzburg-diagramm.md:26`: „Das Bild fragt diese beiden Fälle nicht“ steht hinter dem Satz über Schutzgebiet und Erhaltungsgebot (die das Bild sehr wohl fragt). Gemeint sind Flachdach und Wand. Umstellen; mit K1-1 überarbeiten.
3. Kästen: Burgenland `pv-offen` (`DiagrammBurgenland.lean:80`) sagt nicht „zuerst genehmigen, dann bauen“; die Burgenland-Mitteilungskästen lassen „samt Unterlagen“ (§ 16 Abs 1) weg; NÖ `bau-noe-cp` (bew) und `bau-noe-zn` (bew2) lassen „Baubeginn vorher melden“ weg.

## Wortvergleich (Bilder gegen Normtext)

| Land | Gartenhaus | Becken | Solar | Carport | Zaun/Mauer |
|---|---|---|---|---|---|
| Wien (§§ 60, 62a; §§ 5, 6, 6a WElWG) | stimmt | K2-2 | stimmt (MA-37-Lesart auf der Seite) | stimmt | stimmt |
| NÖ (§§ 14, 15, 17) | K2-1 | K2-2 | stimmt | stimmt, K4-3 | stimmt, K4-3 |
| OÖ (§§ 24 bis 26) | **K1-3** | stimmt | stimmt | stimmt | stimmt |
| Salzburg (§ 2) | **K1-2**, K3-2 | kein Bild | **K1-1** | kein Bild | stimmt, K3-2 |
| Steiermark (§§ 4, 19 bis 21) | **K1-4** | K2-2 | stimmt | stimmt, K3-2 | stimmt |
| Tirol (§ 28) | stimmt | kein Bild | kein Bild | stimmt | **K1-5** |
| Vorarlberg (§§ 18 bis 20) | stimmt | stimmt | stimmt | stimmt | stimmt |
| Kärnten (§§ 6, 7) | stimmt | K3-1, K2-2 | stimmt | stimmt | stimmt |
| Burgenland (§§ 1, 16) | K2-3 | stimmt | stimmt, K4-3 | K2-3 | K2-4 |

`Bauordnung.start`: Wien, NÖ (§§ 5 Abs 3, 23, 26), OÖ (§ 25a), Salzburg (§ 12) stimmen mit dem gelesenen Text; die übrigen Länder nicht erneut vollständig gelesen.

## Stichprobe der Nacharbeit (acht Punkte)

Im Code vorhanden: J1-1 (Wien Solar, Anzeige und Genehmigung), J1-2 (Kärnten Rechtskraft), J1-3 (Vorarlberg Rechtskraft), J1-4 (Nutzungsfrage), J1-6 (überdachte Fläche), J1-7 (Steiermark Summen), J1-9 (Carport Wände), J1-12 (Salzburg Erhaltungsgebot). J1-8 (Stützmauern) ist umgesetzt, in Tirol aber lückenhaft (K1-5).

## Werkzeuge

- `vorpruefung.py`: 0 Hinweise. `hinweise.py` (geänderte Module): 0.
- `stellen.py --streng`: die geänderten Module haben keine Stellen-Tags (auch `Baubeginn.start` hat kein `@key`).
- `stellen.py` gesamt: 20 Fehler, alle in Modulen außerhalb des PR (GrEStG, StGB, ZDG).
- `zitate.py --offline`: OK, 19 Dokumente ohne Text im Zwischenspeicher. `kernlogik.py`: 0 harte Verstöße.

## Nicht geprüft

- Fassungen ab 2027 und Übergangsrecht (Angabe des Autors nicht nachgeprüft).
- Landes-Elektrizitätsgesetze außer Wien; Folgen eines Schwarzbaus (die Seiten nennen sie unter „Nicht im Baum“).
- Judikatur: keine gesucht; die Bilder und Seiten zitieren keine.
- Beweise der `_weg`-Sätze nur stichprobenweise; SVG nicht angesehen (nur die `.dot`-Quellen).
- Seitentexte: „Was Sie wissen sollten“ nicht Satz für Satz gegen jeden zitierten Paragraphen (etwa Steiermark § 33, Vorarlberg § 34, Wien §§ 70a, 70b).
