# Review: Wohnbauförderung Oberösterreich und Burgenland, förderbare Personen und Voraussetzungen

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Stand: 28. Dezember 2026. Geprüft: `OoeWBFG/FoerderbarePerson.lean`, `OoeWBFG/Voraussetzungen.lean`,
`BgldWFG/Foerderungswerber.lean`, `BgldWFG/Uebernahme.lean`, `Fragen/WohnbaufoerderungFoerderbar.lean`, erst gegen den
Normtext, dann gegen den Code. Kein Lean-Build.

**Ergebnis:** K1: 3, K2: 4, K3: 7, K4: 2. Vor dem Merge die K1 und K2 beheben.

## Befunde

### K1: falsches Rechtsergebnis

**K1-1. Schaffung von Wohnraum und Sanierung durch natürliche Personen ergeben `nein`** (`BgldWFG/Foerderungswerber.lean`:
`genannt`, `werberZulaessig`)
- § 13 Abs 1 Z 1 lit b: „zur Sanierung von Wohnhäusern und Wohnungen und die Schaffung von Wohnraum“.
- `genannt .natuerlichePerson` kennt nur `.sanierungOderSchaffungWohnraum`. Die Konstruktoren `.schaffungWohnraum` und
  `.sanierungWohnhaeuserUndWohnungen` ergeben `nein`. Das Beispiel
  `werberZulaessig .natuerlichePerson .schaffungWohnraum .oesterreich … = some .nein` schreibt das fest.
- Ebenso ergibt eine Gemeinde mit `.errichtungOderSanierungWohnheime` `nein`, obwohl Z 3 lit b und c Errichtung und
  Sanierung von Wohnheimen nennen. Eine gemeinnützige juristische Person mit `.errichtungWohnheimeUndDienstnehmerwohnungen`
  erhält für die Errichtung von Wohnheimen ebenfalls `nein`.
- Ursache: Die Konstruktoren von `Massnahme` überschneiden sich. Vorschlag: je Art der Arbeit und Gegenstand genau ein
  Konstruktor, Beispiele anpassen.

**K1-2. Übernahme im Todesfall ohne Zustimmung des Landes** (`BgldWFG/Uebernahme.lean`: `imTodesfall`)
- § 7 Abs 6 wendet Abs 1 sinngemäß an, und Abs 1 sagt „ist mit Zustimmung des Landes möglich“.
- `imTodesfall` gibt nur `abs1 u` zurück. `imTodesfall { muster with zustimmungDesLandes := false } … = some true`.
- Vorschlag: `Ausgang` wie bei `ausgang` liefern (`.ohneZustimmung`).

**K1-3. Alte, noch nicht voll zugezählte Darlehen** (`BgldWFG/Uebernahme.lean`: `uebernahme`, `genuegt`, Kopf
„Geltungsbeginn“)
- § 24 Abs 5: „noch nicht zur Gänze zugezählte Darlehen sind nach den bisherigen Bestimmungen weiter zu bearbeiten.“
  § 24 Abs 1 Satz 2 sagt für Zusicherungen nach dem Gesetz 2005 dasselbe bis zur gänzlichen Zuzählung.
- Der Kopf behauptet, § 24 sage nicht ausdrücklich, ob § 7 für alte Darlehen gilt. Für diese Darlehen ordnet § 24 das
  bisherige Recht an. Das Modell antwortet trotzdem nach §§ 7 und 8 (`some .moeglich`).
- Vorschlag: Eingabe „altes, noch nicht voll zugezähltes Darlehen“, dann `none`. Kopf berichtigen.

### K2: falsche oder zu weit gehende Aussage

**K2-1. „Das hat kein Gericht entschieden“** (`Fragen/WohnbaufoerderungFoerderbar.lean`: `frage_ooe_daueraufenthalt`)
- Das LG Linz (32 R 119/19d) berichtet, dass das Erstgericht die Wohnbeihilfe als Kernleistung eingestuft und der Klage
  stattgegeben hat. Das Berufungsgericht hat anders entschieden und die Frage offengelassen.
- Außerdem sagt der EuGH in der Begründung von C-94/20, die Wohnbeihilfe scheine eine Leistung nach Art 34 Abs 3 der
  Charta zu sein; das Urteil überlässt die Beurteilung dem vorlegenden Gericht.
- Vorschlag: „Das Erstgericht hat das bejaht, das Berufungsgericht hat es offengelassen.“ Auch in `## Spannungen` nennen.

**K2-2. `wohnbeihilfe`: „`offen`: alle liegen vor“** (`BgldWFG/Foerderungswerber.lean`)
- Geprüft werden nur § 18 Abs 1 und der Status. § 14 Abs 1 nennt die Wohnbeihilfe ausdrücklich, und Abs 2 (Einkommen)
  sowie Abs 3 oder 4 (Ansuchen um eine Förderung, § 11 Abs 1 Z 3) fehlen.
- Ohne zwei Jahre Hauptwohnsitz und über der Einkommensgrenze kommt `offen`.
- Vorschlag: `maengel` einbeziehen, oder Doc-Text auf „die Voraussetzungen des § 18 Abs 1“ beschränken und das Fehlende
  unter „Nicht modelliert“ nennen.

**K2-3. „Art und Höhe (§§ 8 bis 10a, 14 bis 16a außer § 16 Abs 1) … nur ‚kann‘“** (`OoeWBFG/Voraussetzungen.lean`,
„Nicht modelliert“)
- § 9 Abs 2 Satz 2 ist ein Verbot: Bei Mietwohnungen „dürfen jedoch das Darlehensausmaß nicht geringer und die
  Darlehensbedingungen … nicht ungünstiger sein“.
- § 9 Abs 5 und § 15 Abs 4 verlangen ein Pfandrecht („sind … sicherzustellen“). § 9 Abs 4 und § 15 Abs 3 erlauben eine
  Änderung der Pläne nur unter Voraussetzungen.
- Vorschlag: modellieren oder mit richtigem Grund ausweisen.

**K2-4. „Abs 3 und 4 gelten im Modell nur für natürliche Personen“** (`BgldWFG/Foerderungswerber.lean`, „Lesarten“)
- `Ansuchen` und `maengel` kennen keinen Werber. Eine Gemeinde oder Bauvereinigung erhält `wederAbs3NochAbs4` und
  `keinDringenderWohnbedarf`.
- Vorschlag: `Werber` als Eingabe, oder den Satz streichen und `maengel` als Prüfung natürlicher Personen bezeichnen.

### K3: Lücke oder nicht ausgewiesene Lesart

**K3-1. Ausnahmen fehlen.** § 4 Abs 1 Z 7 (Ausnahmen auch bei „sonstige Fördervoraussetzungen“), § 16 Abs 5 (soziale
Härtefälle) und § 12 (Sonderförderaktionen) können von den geprüften Voraussetzungen abweichen. Die neuen Burgenland-Module
nennen keine davon. Die Mängel und die Fragen-Antworten gelten nur vorbehaltlich dieser Ausnahmen.

**K3-2. § 6 Abs 10 Oö nur für „sonstige“** (`abs9`). Der Wortlaut verlangt den Nachweis „von allen im gemeinsamen Haushalt
lebenden Personen“, ohne Einschränkung. Ein Unionsbürger ohne Nachweis ist `gleichbehandelt` und bei `foerderbar` `ja`. Die
Lesart steht nirgends. Der Doc-Satz zu `gleichbehandelt_ohne_nachweise` („ohne jeden weiteren Nachweis“) ist so zu weit.

**K3-3. Daueraufenthalt-EU und 54 Monate** (`pruefeMitDaueraufenthalt`). Ist auch Z 2 nicht erfüllt, kommt `nicht`, obwohl
der Kopf die Unionsrechtsfrage zu Z 2 als nicht entschieden führt. Die Begründung aus C-94/20 (Gleichbehandlung bei
Kernleistungen) kann dort ebenso greifen. Vorschlag: `offen`, das Beispiel mit `laufenderBezug := false` anpassen.

**K3-4. § 18 Oö fehlt.** „Eine Förderung darf natürlichen oder juristischen Personen nur gewährt werden für: …“ ist eine
abschließende Liste. Sie ist weder modelliert noch unter „Nicht modelliert“ genannt.

**K3-5. Interessensgemeinschaft** (`werberZulaessig`). Z 2 verlangt ein Gesamtschuldverhältnis und Wohnungen „in ihrem
Eigentum“. Beides ist weder Eingabe noch Annahme, das Ergebnis ist `ja`.

**K3-6. Hälfteeigentum ohne eigenen Anteil** (`haelfte`). `anteilPromille := 0`, `partnerAnteilPromille := 500` erfüllt
§ 14 Abs 5. „Gemeinsames Hälfteeigentum“ setzt nach einer naheliegenden Lesart Miteigentum beider voraus. Vorschlag: als
Lesart nennen oder `offen`.

**K3-7. Treuhanderklärung** (`genuegtNach8`). § 8 Abs 2 lässt sie als Zwischensicherung zu. Das Modell hat keine Eingabe
dafür und sagt ohne Grundbuchseintragung `nein`.

### K4: Text und Einbau

**K4-1. Ausfallsbürge** (`haftungNachScheidung`). § 7 Abs 4 sagt „zumindest Ausfallsbürgin oder Ausfallsbürge“. Ergebnis
und Doc-Text sollten „mindestens“ tragen.

**K4-2. Einbau offen.** `tools/module_erzeugen.py --pruefen` scheitert (die neuen Module fehlen in `site/module.md`).

## Ohne Befund

- Die Gesetzeszitate der Modulköpfe stehen im Normtext.
- § 6 Abs 9 bis 14 Oö sind am 1. Jänner 2020 wortgleich mit der geltenden Fassung; § 2 Z 12 und 13 lauteten vor dem
  8. September 2021 anders.
- Grenztage stimmen mit dem Wortlaut bzw. den ausgewiesenen Lesarten: fünf Jahre am Antragstag, 31. 12. 1958 und
  1. 1. 1959, 60. Geburtstag, zwei und fünf Jahre am Jahrestag, die Stichtage.
- § 13 Abs 2 bis 4, § 17 und § 2 Z 12 Oö: kein Befund.
- Die Sprüche von C-94/20 und LG Linz sind richtig wiedergegeben.
- Prüfblatt, als „no effect“ geführte Stellen nachgelesen: Oö §§ 31, 31a sind reine Kann-Regeln (zu Recht). Oö §§ 9
  und 15 sowie § 18 und Bgld §§ 12 und 16 haben Wirkung (K2-3, K3-1, K3-4).
- Rechtsprechung: Suche „Wohnbeihilfe UND Kernleistung“ in den Entscheidungstexten wiederholt. Justiz 1 Treffer (LG Linz),
  LVwG 2 Treffer aus Tirol und Vorarlberg (nach Normenangabe nicht einschlägig), VwGH und VfGH 0.

## Erledigung

| Befund | Erledigung |
|---|---|
| Klasse 1, 1 | `Massnahme` je Bauwerk getrennt, Übertragungszweck als Eingabe; `genannt` und Beispiele neu. |
| Klasse 1, 2 | `imTodesfall` verlangt die Zustimmung des Landes und liefert `Ausgang`. |
| Klasse 1, 3 | §§ 7 und 8 antworten für alte, nicht zur Gänze zugezählte Darlehen `none` (§ 24 Abs 5); Kopf berichtigt. |
| Klasse 2, 1 | Frage und Spannung nennen Erstgericht und Berufungsgericht. |
| Klasse 2, 2 | Docstring von `wohnbeihilfe` nennt, was nicht geprüft wird. |
| Klasse 2, 3 | „Nicht modelliert“ in `OoeWBFG.Voraussetzungen` nennt die Bedingungen der §§ 9 und 15. |
| Klasse 2, 4 | Kopf von `BgldWFG.Foerderungswerber` berichtigt. |
| Klasse 3, 1 | Ausnahmen (§§ 4 Abs 1 Z 7, 12, 16 Abs 5) genannt. |
| Klasse 3, 2 | § 6 Abs 10 gilt für alle Gruppen; Lesart im Kopf; Satz angepasst. |
| Klasse 3, 3 | `pruefeMitDaueraufenthalt` sagt auch bei fehlenden Zeiten der Z 2 `offen`. |
| Klasse 3, 4 | § 18 Oö. WBFG unter „Nicht modelliert“. |
| Klasse 3, 5 | Eingabe `gesamtschuldUndEigentum`. |
| Klasse 3, 6 | Anteil null der Person: offen. |
| Klasse 3, 7 | Eingabe `treuhanderklaerung`, Ergebnis `offen`. |
| Klasse 4, 1 | „zumindest“ Ausfallsbürge im Docstring. |
| Klasse 4, 2 | Mit dem Integrations-Commit (Modultabelle erzeugt). |
