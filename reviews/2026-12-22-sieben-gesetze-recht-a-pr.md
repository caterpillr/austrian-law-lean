# Semantische Prüfung, Teil A: GebAG, K-SVFG, Volksanwaltschaftsgesetz (22. 12. 2026)

Unabhängiges Review der neuen Module `GebAG/`, `KSVFG/`, `VolksAG/` samt Fragen und Fall `Faelle/Zeugenladung.lean`. Gebaut wurde nicht.
Keine Rechtsauskunft.

## Gelesen

* **GebAG:** die Blindtexte; aus der Gesamtfassung (Zwischenspeicher) §§ 10 bis 17, §§ 65, 69, 69a, Art XLI Z 16 (BGBl. Nr. 343/1989),
  Art 39 (BGBl. I Nr. 111/2010), Art 96 Z 19 (BGBl. I Nr. 98/2001) und die übrigen dort angehängten Übergangsartikel; § 2 beider
  Zuschlagsverordnungen. Zwischengespeicherte Rechtssätze VwGH Ro 2024/16/0023, Ra 2019/16/0081 (L01, L02), 2007/17/0124, 2010/17/0097.
* **K-SVFG:** die Blindtexte; § 26 und § 30 Abs 1 bis 11 (Übergang, Inkrafttreten), § 2 der Verordnung BGBl. II Nr. 446/2012. Im RIS
  zusätzlich die BVwG-Entscheidungstexte (Suchworte), teilweise gelesen (W126 2008976-1, W266 2284175-1, Auszüge W173 2294017-1).
* **Volksanwaltschaftsgesetz:** die Blindtexte; § 23 Abs 1 bis 8 (Inkrafttreten). Rechtssätze VwGH zu § 1 und § 12 und VfGH zu § 1 im RIS.

## Klasse 1 (verdrehte Ungleichungen, falsche Rundung)

Keine gefunden. Die Beträge (GebAG-Stufen, 551,10 / 6 613,20 / 35 821,50 / 3 306,60 Euro, 1 896 Euro), die Grenzen der §§ 14, 15 GebAG,
die Fristenden der Beispiele und die Personenzahlen 30 / 34 stimmen nach Nachrechnen. 1 896 Euro entspricht der im RIS geltenden
Verordnung (§ 18 Abs 1 nennt 1 722 Euro); eine Kundmachungssuche nach einer jüngeren Verordnung wurde nicht gemacht.

## Klasse 2 (sachlicher Widerspruch)

### A1. `GebAG/Zeuge.lean`, `zeit`, `KeineZeit.schadenNichtBescheinigt`: ohne bescheinigte Höhe „keine Entschädigung“

§ 18 Abs 1: Die Pauschale der Z 1 gebührt, Z 2 nur „anstatt“ ihrer. Abs 2 verlangt für Z 1 nur die Bescheinigung des Grundes, erst für
Z 2 auch die der Höhe. VwGH Ra 2019/16/0081 (`…L02`): Wo der Entgang feststeht, seine Höhe aber nicht errechnet werden kann, sind die
pauschalen Sätze vorgesehen. Das Modell gibt bei `nachteilBescheinigt = true`, `wahl = .konkret`, `konkreterSchaden = none`
`.keine` aus (`zeit_beispiele`, `frage_konkreter_schaden`).
**Vorschlag:** in diesem Zweig `.pauschale p` (oder ein eigener Ausgang „konkret nicht bescheinigt, Pauschale p“); Beispiel und Frage anpassen.

### A2. `GebAG/Zeuge.lean`, `auslandBetrag`: ein `Bool` für zwei verschiedene Bescheinigungen

§ 16 verlangt die Bescheinigung, dass die Mehrauslagen den **Lebensverhältnissen** entsprechen; § 15 Abs 2 die Bescheinigung, dass die
**Kosten** den Pauschbetrag übersteigen. `bescheinigt` steht für beides. Folgen: `bewiesen=true, bescheinigt=false, kosten=5000`
(Nacht) gibt 18 Euro, obwohl bewiesene Kosten erst recht bescheinigt sind (§ 15 Abs 2: 50 Euro); `bewiesen=false, bescheinigt=true,
kosten=20000` gibt 54 Euro, obwohl nur die Lebensverhältnisse bescheinigt sein müssen. `ausland_grenzen_beispiel` hält beides fest.
**Vorschlag:** zweites Feld `kostenBescheinigt` (im Ersatzzweig `bewiesen || kostenBescheinigt`), Beispiele ändern.

## Klasse 3 (überzogen, fehlende Fälle, offene Lesarten)

### B1. `KSVFG/Anspruch.lean`: Übergangsrecht § 30 Abs 8 fehlt, alte Jahre werden nach neuem Recht gerechnet

§ 30 Abs 8 K-SVFG: § 17 in der Fassung BGBl. I Nr. 15/2015 gilt für Kalenderjahre ab 2014. Für frühere Zeiträume gilt nur Abs 8 (unter
Bedingungen); nicht zurückgezahlte und erlassene Zeiträume zählen zu den fünf Jahren. `maengel` / `anspruch` / `entfaelltAbs8` haben
keine Jahresschranke, und über § 19 Abs 2 sind Jahre ab 2001 erreichbar (`rueckwirkung_abs2_grenzen`). Vor 2014 galt laut BVwG
W126 2008976-1 unter anderem das Sechzigfache als Obergrenze und Abs 5 ohne Z 3. Die Anrechnung nach § 30 Abs 8 kommt in der Praxis vor
(W266 2284175-1: der Fonds rechnete die Jahre 2009 bis 2013 an). Weder Kopf noch `## Nicht modelliert` nennen das.
**Vorschlag:** `maengel` nur für `kalenderjahr ≥ 2014` beantworten (sonst `none` / eigener Ausgang) oder die Schranke ausdrücklich
als Annahme führen; am Feld `frueherNichtErreicht` § 30 Abs 8 Satz 2 und 3 nennen.

### B2. `KSVFG/Anspruch.lean`, `Jahr.frueherNichtErreicht`, `entfaelltAbs8`: 2020 bis 2022 und die fünf Jahre

§ 17 Abs 8 Satz 2: „**Zusätzlich** entfällt diese Anspruchsvoraussetzung für die Kalenderjahre 2020, 2021 und 2022.“ Die drei Jahre
kommen also zu den fünf hinzu. Das Feld heißt „Zahl der früheren Kalenderjahre, in denen die Mindesteinkünfte nicht erreicht wurden“;
wer 2020 bis 2022 mitzählt, erhält 2023 fälschlich `false`. Der Verweis in `## Nicht modelliert` auf § 21 Abs 5 trägt das nicht.
**Vorschlag:** Feld-Docstring „ohne 2020 bis 2022“ (Lesart aus „Zusätzlich“) oder die Frage als offen ausweisen.

### B3. `KSVFG/Anspruch.lean`, `anrechenbar` / `untergrenzeErreicht`; `Fragen/Kuenstler.lean`, `frage_nebentaetigkeit_halbjahr`

Die Frage antwortet „Offen“ (Deckel vom Jahres- oder vom anteiligen Betrag), der Satz darunter beweist `= true`. Die offene Lesart ist im
Code entschieden, obwohl `deckel_andere_lesart` den Unterschied zeigt (AGENTS 3.2, offene Lesarten).
**Vorschlag:** dreiwertiges Ergebnis (`ja` bei beiden Lesarten, `nein` bei keiner, sonst `offen`); Fragensatz auf `.offen`. Sonst
mindestens die Antwort als „Im Modell ja, nach der Gegenlesart nein“ fassen.

### B4. `KSVFG/Anspruch.lean` und `Zuschuss.lean`, `## Rechtsprechung`: „0 Treffer“ führt in die Irre

Eine Suche in den Entscheidungstexten des BVwG (Suchworte „Künstler-Sozialversicherungsfonds Beitragszuschuss“) liefert 16 Treffer, unter
den ersten zehn W266 2300667-1, W173 2294017-1 und W266 2284175-1 mit den Normangaben `K-SVFG §17`, `§19`, `§23`; die Suche
„… Rückzahlung“ zeigt auch W126 2008976-1 und W173 2176021-1. W126 zitiert außerdem VwGH 2. 5. 2012, 2011/08/0333 (Unterricht ist
keine künstlerische Tätigkeit nach § 2 Abs 1) und VwGH 22. 12. 2004, 2002/08/0267. Die Abfragen des Moduls beim BVwG liefen laut Text
nur mit „KSVFG“ und dem vollen Titel als Norm, ohne Volltext. **Vorschlag:** Abschnitt neu fassen (Schreibweise `K-SVFG`, Volltext),
die Treffer als vorhanden nennen; „stützt sich daher nur auf den Gesetzestext“ anpassen. W126 stützt für die alte Fassung die Lesart
des Verweises als Monatsbetrag.

### B5. `KSVFG/Anspruch.lean`: § 19 Abs 3 (Erlöschen) fehlt und ist nicht ausgewiesen

Die Modultabelle nennt §§ 17 und 19. Abs 3 (Erlöschen dem Grunde nach bei Wegfall der Pflichtversicherung oder Ende der Tätigkeit, sonst
nur für die betroffenen Zeiträume) ist weder modelliert noch unter `## Nicht modelliert`; `festgestellt` bleibt nach dem Erlöschen
„wahr“. **Vorschlag:** am Feld `festgestellt` „und nicht nach § 19 Abs 3 Z 1 erloschen“, sonst als nicht modelliert nennen.

### B6. `VolksAG/Kommissionen.lean`, `abberufung`: Rechtssatz entscheidet, was das Modell offen lässt

VwGH Ro 2018/03/0009 (`…J22`): Kommissionsmitglieder haben ein Recht, **nur** bei Vorliegen der Voraussetzungen des § 12 Abs 4
abberufen zu werden. Wortlaut und Absatznummer des § 12 Abs 4 sind unverändert; 2021 kam § 12 Abs 1 Satz 4 (Zurechnung zur Gesetzgebung)
dazu, der die Rechtsnatur betrifft. Die Hauptfunktion gibt ohne Grund `offen`. **Vorschlag:** Hauptantwort `nein` ohne Grund
(Rechtssatz zu unverändertem Absatz) und die Wortlaut-Lesart daneben, oder begründen, warum die Novelle den materiellen Satz berührt.

## Klasse 4 (kleinere Unschärfen)

* `GebAG/Zeuge.lean`, `stufeAm`: Für die Grenze 1. 1. 2002 gilt nach Art 96 Z 19 BGBl. I Nr. 98/2001 die **Beendigung** der Tätigkeit
  nach dem 31. 12. 2001, nicht ihr Beginn (der Beginn ist die Regel der Verordnungen 2007 und 2023). Eine am 31. 12. 2001 begonnene und
  2002 beendete Tätigkeit gibt `none`. Docstring ergänzen oder Lesart nennen.
* `GebAG/Zeuge.lean`, `## Nicht modelliert`: § 16 letzter Halbsatz (weitere unbedingt notwendige Auslagen) und § 9 Abs 2 Satz 1 zweiter
  Halbsatz (Anteil bei gemeinsamer Benützung; `tatsaechlich` ist der Anteil des Zeugen) fehlen. Die Annahmen sind (1) bis (4), (8), (5)
  bis (7) nummeriert.
* `GebAG/Frist.lean`, `frist_vier_wochen`: entfaltet nur `fristTage`, im Docstring nicht so ausgewiesen.
* `KSVFG/Zuschuss.lean`, `## Nicht modelliert`: § 23 Abs 7 (Verjährung, fünf Jahre) und Abs 8 fehlen.
* `KSVFG/Anspruch.lean`: § 26 Abs 1 (Fiktion der Künstlereigenschaft für bestimmte bildende Künstler) nicht genannt.
* `VolksAG/Kommissionen.lean`: `angenommen` verlangt die Beschlussfähigkeit nach § 16 Abs 1 (`beirat_beschlussfaehig`) nicht; die beiden
  Voraussetzungen sind nirgends verbunden. Kurz im Docstring sagen.
* `VolksAG/Kommissionen.lean`, `vorschlaege_gleich_weitere_mitglieder`: vergleicht im Kern zwei gezählte Konstanten; als ausgewiesen
  kennzeichnen.

## Ohne Befund geprüft

§§ 2 bis 4, 9, 12, 14, 15, 17, 19, 20 Abs 3 GebAG samt Fristenden (Samstag, Sonntag, Feiertag, 24. 12., Karfreitag: beide Regeln
gerechnet, Differenz `offen`); die zitierten Rechtssätze zum GebAG stehen so in den zwischengespeicherten Texten. §§ 17 Abs 1, 5, 6, 9,
18, 19 Abs 1 und 2 K-SVFG in der geltenden Fassung. §§ 1, 6, 12, 15, 16 VAG; die zitierten Stellen aus `…J15`, `…J22`, `…J28`, `…L02`
und VfGH E7/2020 stehen so im RIS. Ob Entscheidungen die offene Fristverschiebung nach § 19 Abs 1 GebAG oder § 6 VAG beantworten, wurde
nicht eigens gesucht.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| A1 | Behoben: Ohne bescheinigten Betrag bleibt es bei der Pauschale (`GebAG.Zeuge.zeit`), der Grund `schadenNichtBescheinigt` ist entfallen; Frage und Beispiele angepasst. |
| A2 | Behoben: `auslandBetrag` hat mit `kostenBescheinigt` ein eigenes Feld für den Nachweis der Kosten. |
| B1, B5 | § 30 Abs 8 und § 19 Abs 3 K-SVFG stehen unter „Nicht modelliert“, mit der Annahme „ab 2014“. |
| B2 | Docstring: frühere Jahre ohne 2020 bis 2022. |
| B3 | Der Satz der Frage beweist jetzt beide Lesarten. |
| B4 | Abschnitt „Rechtsprechung“ neu gefasst. |
| B6 | `abberufung` folgt dem VwGH (ohne Grund `nein`); die Lesart allein aus dem Wortlaut heißt `abberufungNurWortlaut`. |
| Klasse 4 | Nicht geändert (Stufengrenze 2002 nach Tätigkeitsende, ergänzende Einträge unter „Nicht modelliert“, `angenommen` ohne Verbindung zur Beschlussfähigkeit): bekannte Unschärfen ohne Einfluss auf ein geprüftes Ergebnis. |
