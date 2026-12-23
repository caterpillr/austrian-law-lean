# Semantische Prüfung vor dem PR: ForstG-Folgefragen (Großkahlhieb, § 1a Abs 2 und 3, Hochlage, Zehnjahresfrist)

Geprüft: `ForstG/Waldboden.lean`, `ForstG/Wald.lean`, `ForstG/Wiederbewaldung.lean`, `ForstG/WiederbewaldungAllaussagen.lean`,
`Fragen/WaldFlaechen.lean`, `Fragen/WasserWald.lean` (nur die geänderten Stellen) gegen § 1a (`NOR40256546`), § 4 (`NOR40054054`),
§ 82 (`NOR12132213`), § 85 (`NOR40029341`). Zusätzlich gelesen: § 86 (`NOR12132217`), § 174, § 179, Schutzwaldverordnung § 1
(`NOR12132565`); `ris.py judikatur "ForstG 1975 §82" --gericht Vwgh --text` (drei Rechtssätze und `--entscheidungstexte`, der Volltext
2003/10/0223) und `ris.py judikatur "ForstG 1975 §1a" --gericht Vwgh --anzahl 100 --text` (60 Rechtssätze). `lake build` wurde nicht
ausgeführt.

Klassen: 1 verdrehte Ungleichung oder Richtung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder fehlender Teil, 4 kleinere Unschärfe.
Klasse 1 wurde nicht gefunden.

## Klasse 2

### F1. Die Untergrenze von einem halben Hektar beantwortet eine Frage, die kein Gericht entschieden hat

`AustrianLawLean/ForstG/Wiederbewaldung.lean`, `istGrosskahlhieb` (Zeile 183), `kahlhieb`, `untergrenze_unterschied`, Abschnitt
„Spannungen“; `Fragen/WaldFlaechen.lean`, `frage_sehr_schmaler_streifen` (Zeile 30).

Behauptung: Ein Streifen mit höchstens 5 000 m² ist auch bei mehr als 600 m Länge kein Großkahlhieb; `kahlhieb true 1 700 700 false =
.keinGrosskahlhieb`, Antwort „Nein“ auf die Frage nach dem Verbot.

Befund nach dem Volltext von VwGH 2003/10/0223: Der Satz steht dort nur als Begründung dafür, dass § 174 Abs 1 lit a Z 29 die Z 30
konsumiert („Ein … Großkahlhieb … liegt **nämlich** …“). Die als Großkahlhieb beurteilten Flächen waren durchwegs solche über 2 ha
(2,5 bis 6 ha, mit angrenzenden Kahlflächen). Ein schmaler Streifen war nicht Gegenstand. Der Satz setzt offenbar voraus, dass jeder
Großkahlhieb ohnehin über der Bewilligungsschwelle liegt, und gibt diese Schwelle ungenau wieder („übersteigen“, § 85 Abs 1 lit a und b
sagen „ab“ bzw. „ein halbes Hektar oder mehr“). Der Wortlaut von § 82 Abs 2 lit a sagt für denselben Streifen „Großkahlhieb“, also
verboten. Das Modell antwortet dort mit der für den Fragenden günstigen Seite „nicht verboten“. AGENTS.md („Offene Lesarten nicht im
Code entscheiden“; „Er wird nicht weiter angewandt, als sein Wortlaut reicht“) verlangt im Abweichungsbereich `offen`.
Gegenbeispiel: 8 m mal 625 m (genau 5 000 m²). Wortlaut: Großkahlhieb. Modell: keiner, obwohl das Ergebnis dort allein am ungenauen
Wort „übersteigen“ hängt.

Vorschlag:
* `istGrosskahlhieb` durch eine dreiwertige Sicht ersetzen (oder ergänzen), etwa `grosskahlhiebW b l f : Wertung :=
  if !istGrosskahlhiebWortlaut b l f then .nein else if 5000 < f then .ja else .offen`.
* `Kahlhieb` um `offen` ergänzen; `kahlhieb` gibt ihn im Hochwald ohne Ausnahmebewilligung für `.offen` aus.
* `frage_sehr_schmaler_streifen`: Ergebnis `.offen`, Antwort: nach dem Wortlaut ja, ein Rechtssatz nennt eine Mindestfläche, hatte aber
  keinen solchen Streifen zu beurteilen.
* Spannung („Modell:“), Modellannahmen, Befund „Kein Großkahlhieb bis zu einem halben Hektar“, die Sätze und Befunde in
  `WiederbewaldungAllaussagen.lean` (sie können wieder im Wortlaut-Modell stehen oder `= .ja` mit der Flächenbedingung sagen), die Zeile
  in `CORRECTIONS.md` und die Modultabellen nachziehen.

Die frühere Prüfung (`2026-12-22-forstg-folgefragen.md`, F6) hat die harte Grenze für formal zulässig gehalten. Der Volltext, den sie
nicht gelesen hatte, spricht dagegen.

## Klasse 3

### F2. § 85 Abs 1 lit a als „bewilligungspflichtig“ ohne die Ausnahmen

`Wiederbewaldung.lean`, `bewilligungspflichtigNachLitA` (Zeile 187), `grosskahlhieb_bewilligungspflichtig` (Zeile 190),
`untergrenze_unterschied`, Spannung („als zusammenhängende Fläche aber nach lit a bewilligungspflichtig“).

* § 86 Abs 1 lit b: Fällungen infolge höherer Gewalt (Aufarbeitung von Schadholz) sind freie Fällungen, auch ab einem halben Hektar
  (dann nur Meldung, § 86 Abs 2). VwGH 2003/10/0223 prüft genau diesen Einwand.
* Schutzwaldverordnung § 1 Abs 1: Im Schutzwald gilt für § 85 Abs 1 lit a und b eine Fläche von 0,20 ha. `bewilligungspflichtigNachLitA
  4999 = false` ist dort falsch.

Vorschlag: In `bewilligungspflichtigNachLitA` nur die Schwelle behaupten (Name etwa `erreichtSchwelleLitA`, Satz etwa
`grosskahlhieb_ueber_schwelle_lit_a`) und im Docstring „außerhalb des Schutzwalds (dort 0,2 ha, BGBl. Nr. 398/1977) und ohne freie
Fällung nach § 86 Abs 1“ ergänzen; die Spannung entsprechend. Beides auch unter „Nicht modelliert“ nennen.

## Klasse 4

### F3. Docstring verspricht „Ja nach Abs 3“, der Satz enthält es nicht

`ForstG/Waldboden.lean`, `istWald_ausgaenge` (Zeilen 136 und 137). Das erste Glied ergibt `.offen`; das einzige `.ja` kommt aus
`abs1 = .wald`. Vorschlag: Glied `istWald .keinWaldMindestmassOderBewuchs .nein (nachAbs3 true .ja .ja) = .ja` ergänzen.

### F4. Kopf „Entscheidungstexte nicht durchsucht“ überholt

`Wiederbewaldung.lean`, Abschnitt „Rechtsprechung“. Vorschlag: Volltext 2003/10/0223 als gelesen vermerken: Der Satz begründet die
Konsumtion; beurteilt waren Flächen über 2 ha, kein schmaler Streifen.

### F5. `frage_hochlage_foerderung`: Annahme zur Förderung fehlt

`Fragen/WaldFlaechen.lean` (Zeile 25). § 4 Abs 3 verlangt Förderungsmittel nach dem X. Abschnitt; „gefördert“ kann auch eine andere
Förderung meinen. Vorschlag: „mit Förderungsmitteln nach dem X. Abschnitt des ForstG“.

## Ohne Fund geprüft

* Wortlaut § 82 Abs 2 (50 m, 600 m, 2 ha, beide Seiten), § 4 Abs 3 (500 und 501 m, Baumgrenze als ausgewiesene Lesart, darüber `none`),
  § 1a Abs 2 und 3, Verhältnis zu Abs 4 und 5 (als Lesart ausgewiesen, lit a `offen`).
* Die Zitate aus VwGH 2009/10/0075, 2009/10/0052 und Ra 2015/10/0016 stehen wörtlich in den Rechtssätzen; die ECLI passen. Die
  Erforderlichkeit wird nur auf den Holzlagerplatz angewandt.
* `offen` bei nicht nur vorübergehend beseitigtem Bewuchs: Die Höchstgerichtsjudikatur hält die Waldeigenschaft fest (2009/10/0075;
  ebenso 2005/10/0037, 2006/10/0005), aber Rodungsbewilligung und Zeitablauf sind nicht modelliert; `offen` ist gedeckt. `nein` nach Abs 2
  entsteht nur ohne früheren Wald oder ohne Verminderung.
* Zehnjahresfrist: Hauptlesart und Gegenlesart sind benannt, `fristlesarten_unterschied` zeigt den einen Tag.
* Übergangsrecht: § 179 Abs 5a (§ 1a und § 4 Abs 1 idF BGBl. I Nr. 59/2002 seit 1. Juni 2002) ändert an den geänderten Aussagen nichts;
  § 82 gilt seit 1976 unverändert.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| F1 | Behoben: `istGrosskahlhieb` bleibt der Wortlaut, neu `grosskahlhiebStand` und `verbotenLitB` (dreiwertig), `Kahlhieb.offen`; Frage, Spannung, Befund und `CORRECTIONS.md` nachgezogen. Entscheidungstext nachgelesen. |
| F2 | Behoben: `erreichtSchwelleLitA` beansprucht nur die Schwelle; § 86 Abs 1 lit b und die Schutzwaldverordnung § 1 Abs 1 (beide im RIS nachgelesen) stehen im Docstring. |
| F3 | Behoben: Konjunkt in `istWald_ausgaenge`. |
| F4 | Behoben: Kopf nennt den gelesenen Volltext. |
| F5 | Behoben: Annahme in `frage_hochlage_foerderung`. |
