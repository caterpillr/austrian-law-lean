# Review: WHLKG 2015, Vertiefung (vor dem PR)

Keine Rechtsauskunft. Verfahren: `.agents/skills/semantische-pruefung/SKILL.md`, Vergleich mit den lokalen RIS-Kopien; ohne Netz und ohne Bau.
Blindschritt nur eingeschränkt: Die erste Suche nach den Fragesätzen zeigte auch die Sätze. Die Ja/Nein/offen-Antworten der neuen Fragen
stimmen mit dem Text überein (Vorbehalt: K3.1). Tabellenzellen der §§ 16, 17, 18, 18a sind, soweit nicht unten genannt, richtig übertragen.

## Klasse 2: Widerspruch zum Text

### K2.1 § 18a Abs 2 Z 5 Fußnoten (4) und (6): ein Zeichen vor „1.200 U/min“ ging beim Textauszug verloren

`AustrianLawLean/WHLKG/Mittelgross.lean:287` und `:312` (`drehzahl = 1200`), dazu Doc-Kommentar `:461`.
Im HTML steht an beiden Stellen vor „1.200 U/min“ ein Bild (`hauptdokument.img1is.png`, `img2is.png`; in LGBl. 3/2019 `image001.png`),
das die `.txt`-Fassung weglässt: „1.300 mg/Nm³ bei Dieselmotoren mit [Bild] 1.200 U/min … höchstens 20 MW“, „225 mg/Nm³ bei
Dieselmotoren … höchstens 20 MW mit [Bild] 1.200 U/min“. Daneben steht als Text „mit > 1.200 U/min“; das Bild ist also offenbar „≤“
(so auch die RL (EU) 2015/2193, aus dem Gedächtnis; Bild selbst nicht gesehen, vor der Korrektur ansehen).
Folge: `muster 8000 ⟨2020,1,1⟩ .dieselmotor .andereFluessig` mit `drehzahl := 750` ergibt 190 statt 225; dieselbe Anlage mit Gasöl im
isolierten Netz am 1. 6. 2024 ergibt 190 statt 1 300. Das Modell ist dort strenger als das Gesetz.
Vorschlag: `a.drehzahl ≤ 1200` an beiden Stellen (in `z5Isoliert` weiter nur bis 20 MW), Sätze mit 750, 1200 und 1201 U/min,
Docstring „bis 1 200 U/min“, Hinweis auf das Bild im Modulkopf.

## Klasse 3: überzogene oder unvollständige Aussagen

### K3.1 § 14b Abs 1a erfasst auch Anlagen über 290 kW

`AustrianLawLean/WHLKG/Effizienz.lean:152` (`.besteht`), Lesarten `:41-46`, `AustrianLawLean/Fragen/WienHeizung.lean:148`.
Abs 1a nennt „mehr als 70 kW“ ohne Obergrenze und „bis zum 31. Dezember 2029“ auch für die Gebäudeautomatisierung. Für über 290 kW
stehen also Abs 1 (ohne Frist) und Abs 1a (bis 2029) nebeneinander. Das Modell entscheidet für Abs 1, ohne die Lesart zu nennen; die
Antwort sagt „gibt es … keine solche Frist“. Vorschlag: Lesart mit Gegenlesart ergänzen (Vorrang der engeren Regel Abs 1, auch wegen
der früheren Frist 31. 12. 2025) und den Satz der Antwort entsprechend einschränken.

## Klasse 4: kleinere Unschärfen

- K4.1 `Mittelgross.lean:450`: „Ein neuerer Motor hat 250 bis 5 MW“: die Anlage ist eine bestehende von 2015, nur ohne Baubeginn vor
  dem 18. 5. 2006. „neuere Anlage“ heißt sonst im Modul „nach dem 19. 12. 2018“. Ebenso „Mit 6 MW gilt für Gasöl 1 850“: nur mit
  `bauVor2006` (ohne: 190). Vorschlag: beides so sagen.
- K4.2 `Mittelgross.lean:402-406`: „setzt … seit 2025 einen Stand“ ist unverständlich; die rechte Seite des `iff` hat einen zweiten
  Disjunkt, der nie zutrifft. Vorschlag: `grenze s a q = .nochNicht ↔ Datum.lt s ⟨2025,1,1⟩ = true`.
- K4.3 `Mittelgross.lean:486`: `misch_darueber` ist nicht „die Gegenrichtung“, sondern der Fall „über allen Einzelwerten“. Wortlaut
  ändern.
- K4.4 `Mittelgross.lean:10` sagt „vor dem 26. Jänner 2019 … `nichtErfasst`“; `befreit` (`:376`) liefert dort `.offen` und prüft auch
  die Leistung nicht (500 kW mit wenigen Stunden ergibt `.ja`). Im Kopf bzw. Docstring auf `grenze` einschränken.
- K4.5 `Strafen.lean:100,122`: `Vorschrift` hat § 14a Abs 1 und 3, aber nicht Abs 2 (Einbau beim Austausch), die Pflicht, nach der die
  Thermostat-Frage fragt und die Z 3 ebenfalls nicht nennt. Vorschlag: `p14aAbs2` mit `false` ergänzen.

## Erledigung

- K2.1: behoben (`≤ 1200` an beiden Stellen, Satz `drehzahl_grenze` mit 750, 1200, 1201 U/min, Hinweis im Kopf). Das Zeichen ist mit dem
  deutschen Text der RL (EU) 2015/2193, Anhang II, Fußnoten 30 und 32 belegt. Weitere Bilder im geltenden Text: keine.
- K3.1: Lesart und Gegenlesart in `Effizienz.lean`, Antwort eingeschränkt.
- K4.1, K4.3: Wortlaut berichtigt. K4.2: Docstring berichtigt, Satz unverändert. K4.4: Kopf auf `grenze` eingeschränkt.
- K4.5: `p14aAbs2` mit `false` ergänzt.
