# Review vor dem Pull Request: Fernsprechentgeltzuschuss (FeZG, FeZGV), 28. Dezember 2026

Geprüft: `AustrianLawLean/FeZG/Zuschuss.lean`, `AustrianLawLean/FeZGV/Hoehe.lean`, `AustrianLawLean/Fragen/FeZG.lean` gegen den
Wortlaut (`NOR40254978`, `NOR40125547`, `NOR40254983`, `NOR40125549`, `NOR40013765`, `NOR40254987`, `NOR40190113`,
`NOR40024890`, Gesamttext beider Vorschriften) und die gespeicherten VwGH-Rechtssätze. Zuerst wurden Wortlaut, Fragen und
Signaturen gelesen, danach das Modell. Kein RIS-Zugriff, kein Lean-Build. Keine Rechtsauskunft.

**Ergebnis: Nicht einreichen, bevor Fund 1 behoben ist.**

## Klasse 1 (falsches Ergebnis)

### 1. Die Einkommensgrenze gilt für Z 1 bis 9, nicht nur für Lehrlinge

Betroffen: `FeZG.Grund.erfuellt`, `anspruch`, `anspruch_ohne_einkommensgrenze`, `offene_wertung_bleibt_offen`, die
Konstruktoren `Grund.leistungsbezug` und `Grund.gehoerlos`, `frage_doppelbezug`, Kopf (Fassungsvergleich, Zitat, Befunde,
Nicht modelliert), Modultabelle, `site/module.md`.

In `NOR40254978` steht „sofern das Haushalts-Nettoeinkommen … dieser Personen … um nicht mehr als 12% übersteigt“ als
**Schlussteil des § 3 Abs 2** nach der Aufzählung. `python3 tools/saetze.py FeZG 3` führt ihn als `p3/abs2/s1`, getrennt von
`p3/abs2/z9`. „dieser Personen“ meint die ‚folgenden Personen‘ des Einleitungssatzes. Mit Z 9 wurde nur eine weitere Ziffer
vor den Schlussteil gesetzt. Auch in `NOR40125547` (bis 2023) war es der Schlussteil für Z 1 bis 8 und nicht ein Halbsatz
der Z 8. Die Aussage ‚2010 bis 2023 nur für Gehörlose, seit 2024 nur für Lehrlinge‘ ist in beiden Teilen falsch.

VwGH Ra 2024/15/0054 (L01 bis L03, 2. 9. 2026) wendet die Richtsatzgrenze auf § 3 Abs 2 allgemein an, in einem Fall ohne
Bezug zu Lehrlingen oder Gehörlosigkeit erkennbar aus dem Rechtssatz (L03: Antragsteller mit Ehefrau und Mutter).

Gegenbeispiel: Eine Pensionistin mit 10 000 Euro Haushalts-Nettoeinkommen erhält im Modell `.anspruch`. Nach dem Gesetz hat
sie keinen Anspruch.

Fund 1 des ersten Reviews (`reviews/2026-12-28-fezg-telefonzuschuss.md`) war richtig; die Ablehnung in dessen ‚Erledigung‘
trägt nicht.

Behebung:
* `einkommenCent` und `richtsatzCent` als Pflichtfelder für jede Gruppe des Abs 2 (etwa in `Lage`), nicht für Heime (Abs 3).
  Die Prüfung `100 · e ≤ 112 · r` in den Zweig für Abs 2 ziehen; `Grund.lehrling` behält nur `istLehrling`.
* `anspruch_ohne_einkommensgrenze` streichen. Stattdessen ein Satz: Bei `112 · r < 100 · e` ist der Ausgang für jede Gruppe
  außer `heim` `.kein`; dazu Grenzbeispiele für Z 1 und Z 8 und ein Heim ohne Einkommensgrenze.
* Zitat als ‚§ 3 Abs 2 Schlussteil‘ führen; Fassungsvergleich, Lesarten, Befunde, ‚Nicht modelliert‘, Modultabelle
  berichtigen; eine Frage für Pensionsbezieher mit hohem Einkommen (Antwort Nein) ergänzen.
* Die ‚Erledigung‘ im ersten Review und den Absatz dazu im PR-Text berichtigen.

## Klasse 2 (ungenau oder zu weit)

### 2. `Lage.doppelbezug` verliert die erste Hälfte des § 3 Abs 1 Z 1

Docstring und Lesart ‚Haushalt‘ beschreiben die Eingabe nur als Bezug durch eine Person des Haushalts. Der Text schließt
auch aus, wer **selbst** „bereits für einen Zugang“ einen Zuschuss bezieht, auch außerhalb dieses Haushalts (etwa an einem
zweiten Wohnsitz). Wer die Eingabe nach dem Docstring füllt, bekommt dann `.anspruch`.
Behebung: ‚der Antragsteller bezieht schon einen Zuschuss (gleich wo) oder im Haushalt wird schon einer bezogen‘.

### 3. `frage_lehrling_grenze` verschweigt die Volljährigkeit

Die Antwort „Ja, wenn …“ nennt nur ‚die übrigen Voraussetzungen des § 3 Abs 1‘. Viele Lehrlinge sind unter 18 und haben
dann nach § 3 Abs 1 Z 4 keinen Anspruch. Behebung: ‚Ja, wenn Sie volljährig sind, …‘ ausdrücklich sagen, mit einem
Beispiel `volljaehrig := false` und `.kein`.

### 4. Falsches Datum der Entscheidung 2002/03/0292

`FeZG/Zuschuss.lean`, ‚Nicht modelliert‘ und ‚Rechtsprechung‘: ‚VwGH 4. 2. 2004‘. Die gespeicherten Rechtssätze X01 bis
X03 tragen den **28. 1. 2004** (auch VwGH 2013/03/0033 verweist auf ‚2002/03/0292 E 28. Jänner 2004‘). Behebung: Datum an
beiden Stellen und im PR-Text ändern.

## Klasse 3 (Kleinigkeiten)

5. Kopf ‚Rechtsprechung‘: ‚L03 zu § 11 NAG‘. L03 ergeht zu § 3 Abs 2 FeZG (und § 48 FGO) und überträgt die Rechtsprechung
   zu § 11 Abs 5 NAG darauf. So formulieren.
6. `offene_wertung_bleibt_offen`: deckt nur `nichtVorgeschoben = offen` bei `nichtGeschaeftlich = ja`; Docstring enger
   fassen. Der Satz entfaltet nur die Definition und sollte als ausgewiesen gekennzeichnet sein.
7. `frage_hoehe`: Die Gutschrift gibt es nur bei einem Betreiber mit Vertrag nach § 11 und bei Vorlage des Bescheids
   (§ 4 Abs 1, § 10 Abs 1). Ein halber Satz dazu in der Antwort.
8. `FeZGV/Hoehe.lean`: § 3 FeZGV ist eine Inkrafttretensbestimmung, keine ‚Übergangsbestimmung‘.
9. `abgeltungProErledigungCent`: ‚gemeint ist dieselbe Stelle‘ folgt nicht aus den gelesenen Texten. Fundstelle der
   Umbenennung nennen oder als Annahme kennzeichnen.

## Ohne Befund geprüft

* Zitate in „…“ (§ 3 Abs 1 Z 1 und 4, Schlussteil des Abs 2, § 5, § 10 Abs 2, § 13; FeZGV § 1, § 1 Abs 1a, § 2 Abs 1) stimmen
  wörtlich; nur die Zuordnung ‚Z 9‘ ist falsch (Fund 1).
* Grenze 112 %, § 5 (60 und 61 Monate), Deckel (454 205 und 454 206 Jahresbeträge), Beträge 10, 140 und 13,08 Euro.
* Ausschluss vor offener Wertung; Heime ohne Z 4 ist als Lesart ausgewiesen.
* Erneut gelesen, im Prüfblatt ‚ohne Wirkung‘ bzw. nicht modelliert: § 1, § 13, § 14 FeZG. Keine Einwände.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | Behoben: Einkommensgrenze für alle Gruppen des Abs 2 (`einkommenInGrenze`, `pruefeAbs2`, `ueber_grenze_kein_anspruch`), Heime ausgenommen; Kopf, Befunde, Beispiele, Fragen (`frage_pension_einkommen`) und erster Bericht berichtigt. |
| 2 | Behoben: `doppelbezug` umfasst den eigenen Bezug, gleich wo, und den Bezug im Haushalt. |
| 3 | Behoben: Die Antwort nennt die Volljährigkeit, mit Beispiel. |
| 4 | Behoben: Datum 28. 1. 2004. |
| 5 | Behoben: L03 überträgt die Rechtsprechung zu § 11 Abs 5 NAG. |
| 6 | Docstring enger gefasst und als Entfaltung der Definition ausgewiesen. |
| 7 | Behoben: Die Antwort nennt Betreibervertrag und Bescheid. |
| 8 | Kein Text im Modell betroffen. |
| 9 | Als Annahme gekennzeichnet. |
