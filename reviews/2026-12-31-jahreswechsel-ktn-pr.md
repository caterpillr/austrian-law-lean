# Review zum PR: Kärnten zum Jahreswechsel (K-BO, K-AG, K-FV 2027)

Unabhängige Prüfung. Gelesen: LGBl. Kärnten Nr. 73, 87 und 96/2026 (Art III, VII, VIII), K-BO §§ 2, 6, 7, K-AG § 5, K-FG §§ 28 bis 31 und EABG § 63 aus dem Zwischenspeicher. Nichts gebaut, nichts beim RIS abgefragt.

## Rechtslage nach den Texten (vor dem Vergleich mit dem Modell)

* **K-BO, ab 1. Jänner 2027:** § 7 Abs 1 lit a Z 20 nennt nur noch Luftwärmepumpen (bisher: Anlagen für erneuerbare Energie und Stromspeicher). § 2 Abs 4 neu verweist für Energieanlagen auf das EABG. § 2 Abs 2 lit u und § 7 Abs 3 zweiter Satz entfallen, § 13 Abs 2 bekommt einen Satz. LGBl. Nr. 96/2026 hat keine Übergangsregel. EABG § 63 Abs 1: nicht anzuwenden bei vor dem 1. Jänner 2027 eingeleitetem Genehmigungsverfahren; bereits genehmigte, angezeigte oder gemeldete Energieanlagen brauchen keine zusätzliche Genehmigung oder Anzeige **nach Maßgabe dieses Bundesgesetzes**; ab 2027 beantragte Änderungen folgen dem EABG.
* **K-AG, ab 1. Jänner 2027:** § 5 Abs 2 und 3 lassen neben ASV 2015 bzw. MSV 2010 auch die Bestimmungen des Notfallverfahrens genügen. § 17 Abs 2 lit d und § 19 Abs 4 ändern Verweise. Keine Übergangsregel.
* **K-FV 2027, ab 1. Jänner 2027:** Abgabe 47 Euro (Jahreskarte), 9 und 19 Euro (Gastkarten); K-FV 2024 tritt außer Kraft. Keine Übergangsregel.
* **DVO zum K-JG:** §§ 6 und 11 geändert (Schonzeiten, Fallen).

## Ergebnis des Vergleichs

Grenztage (31. 12. 2026 und 1. 1. 2027), Beträge, die Erweiterung des § 5 K-AG und die Wortlautzitate aus den Kundmachungen und aus § 63 im Modulkopf stimmen. In den berührten Modulen wurde keine übersehene Änderung gefunden, die ein Ergebnis ändert.

## Klasse 1 (falsches Ergebnis)

Keine.

## Klasse 2 (überschießende Aussage)

**2.1** `AustrianLawLean/Bauordnung/DiagrammKaernten.lean`, `pv_offen27` (ebenso `site/dot/bau-ktn-pv.dot` und `.svg`), und `site/bauen-kaernten-diagramm.md`, Absatz „Solaranlagen“.
Kasten: ‚Schon 2026 gemeldet? Nach dem Beschleunigungsgesetz (EABG § 63) braucht es keine neue Anzeige.‘ § 63 Abs 1 sagt nur, dass es keiner zusätzlichen Anzeige „nach Maßgabe dieses Bundesgesetzes“ bedarf. Ob die Mitteilung von 2026 bei einem Bau ab 2027 auch nach der Bauordnung trägt, lässt der Kopf von `KBO/Querschnitt.lean` ausdrücklich offen. Wer den Kasten liest, hält die Sache für erledigt. Vorschlag: ‚Schon 2026 gemeldet? Das Beschleunigungsgesetz verlangt dann keine zusätzliche Anzeige. Ob die Meldung auch nach der Bauordnung reicht, ist offen.‘ Kein Satz belegt den Hinweis (`ktn_pv_weg3` beweist nur `none`).

## Klasse 3

**3.1** `AustrianLawLean/Fragen/FischereiVertiefung.lean`, `frage_kaernten_abgabe_2027`: ‚Gastkarten kosten 9 Euro für eine Woche und 19 Euro für vier Wochen.‘ Belegt ist die Fischergastkartenabgabe (§ 31 K-FG, § 2 K-FV 2027), nicht der Preis der Karte. Vorschlag: ‚Die Abgabe für Gastkarten beträgt …‘.

**3.2** `AustrianLawLean/KtnFischG/Eignung.lean`, `abgaben_2027`: Der Doc-Kommentar sagt ‚am Jahr davor noch 43, 8 und 17 Euro‘; der Satz beweist für 2026 nur die 43 Euro. Vorschlag: `gastabgabeCent .eineWoche 2026 = some 800` und `.vierWochen 2026 = some 1700` ergänzen.

**3.3** `AustrianLawLean/Fragen/AufzuegeKaernten.lean`, `frage_notfallverfahren`: Die Frage nennt einen Aufzug, dessen Konformität im Notfallverfahren ‚bewertet wurde‘, der Satz setzt `notfallErfuellt = true`, also dass er den Bestimmungen des Notfallverfahrens **entspricht**. Eine Bewertung kann auch negativ ausgehen. Vorschlag: ‚der den bundesrechtlichen Bestimmungen des Notfallverfahrens entspricht, sonst aber nicht der Aufzüge-Sicherheitsverordnung‘.

**3.4** `AustrianLawLean/KBO/Querschnitt.lean`, Kopf: ‚Mit Z 20 alt entfällt auch die Mitteilung für Stromspeicher.‘ Die Kundmachung belegt nur, dass Z 20 Stromspeicher nicht mehr nennt. Ob ein Speicher unter § 7 Abs 1 lit d (vergleichbare Vorhaben) oder sonst unter lit a bis c fällt, ist nicht geprüft. Vorschlag: ‚Z 20 nennt auch Stromspeicher nicht mehr.‘

## Klasse 4

**4.1** `Fragen/Bauen.lean`, `photovoltaik_kaernten_2027`: ‚2026 reichte die Mitteilung‘; das Modell antwortet vor dem 21. Februar 2026 mit `none`, bewiesen ist nur der 31. Dezember 2026.

**4.2** `DiagrammKaernten.lean`, Kopf: ‚Stand 30. Dezember 2026‘ neben ‚seit 31. Dezember 2026‘. Die Kästen des Bildes Photovoltaik verlinken `KBO.verfahren`, gerechnet wird mit `KBO.verfahrenAm`.

**4.3** `stand/K-BO-1996-10000201.json` (§§ 7, 13) und `stand/K-AG-20000019.json` (§§ 5, 17): anders als bei der K-FV 2024 keine Notiz zur Änderung ab 1. Jänner 2027 durch LGBl. Nr. 96/2026.

## Geprüft ohne Fund

* Art I, II, IV bis VI: nach dem Prüfblatt ohne Module an diesen Stellen (nicht erneut durchsucht).
* Art III Z 1, 4, 5 und Art VII Z 3, 4: betreffen nichts Modelliertes. § 2 Abs 2 lit u (Ausnahme für gewerberechtlich bewilligte Solaranlagen auf Betriebsanlagen) ist nicht nachgebaut.
* `Bauordnung.lean` und `EinfriedungPhotovoltaikMonoton.lean`: Kärnten ist bei Photovoltaik jetzt datiert.
* LGBl. Nr. 73/2026: die Vermerke in `KtnJG` treffen zu; keine Funktion rechnet §§ 6 oder 11 der Verordnung.
* `gastabgabe_staffel`, `pv_ab_2027`, `pv_jahreswechsel`, `notfallverfahren_ab_2027`, `verordnung_genuegt`, die drei Sätze in `Aenderungen.lean`: Aussage und Text passen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Behoben: Kasten `pv_offen27` und Seitentext sagen, dass das EABG keine neue Anzeige verlangt und offen ist, ob die Meldung nach der Bauordnung reicht; DOT und SVG neu erzeugt. |
| 3.1 | Behoben: Abgabe statt Preis der Gastkarte. |
| 3.2 | Behoben: `abgaben_2027` beweist auch die Gastkartenwerte 2026. |
| 3.3 | Behoben: Frage nennt das Entsprechen. |
| 3.4 | Behoben. |
| 4.1 | Behoben: „Ende 2026“. |
| 4.2 | Behoben: Stand 31. Dezember; die PV-Kästen verlinken `KBO.verfahrenAm`. |
| 4.3 | Behoben: Notizen in `stand/` (§§ 7, 13 K-BO; § 5 K-AG). |
