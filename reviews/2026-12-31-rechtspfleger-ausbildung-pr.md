# Review: RPflG §§ 17, 23 bis 45 (Zulassung, Prüfung, Exekutionssachen)

Stand 31. 12. 2026. Geprüft: `RPflG/{Zulassung,Pruefung,Exekution}.lean`, `Fragen/RechtspflegerAusbildung.lean` gegen den RIS-Text.
`gazette.py find` ohne Treffer. Lean wurde nicht gebaut.

## Funde

### 1. Klasse 1: `offen`, wo § 17 den Richter festlegt
- Ort: `RPflG/Exekution.lean`, `zustaendigZivilprozess` und der Zweig `.gemeinsam g` mit `!g.erfasst` in `zustaendig`.
- Gegenbeispiel: `zustaendigZivilprozess (tagNr 2027 1 4) (some (.mahnverfahren true)) musterOhneVorbehalt` ergibt `.offen`.
  Ebenso `.aufhebungBestaetigung false` (nicht von einem Rechtspfleger erteilt).
- Beleg: § 17 Abs 1: „umfaßt ausschließlich die Geschäfte nach § 16 Abs. 1.“ § 16 Abs 1 Z 1 lit a reicht nur, „bis die Anordnung einer
  Tagsatzung erforderlich wird“; Z 3 nur für die von einem Rechtspfleger erteilte Bestätigung.
- Widerspruch im Modul: `none` ergibt `.richter`, und der Befund sagt „Was § 17 nicht nennt, ordnet das Modell dem Richter zu“.
  `beispiel_exekution` hält `.offen` sogar fest; der Docstring von `beispiel_zivilprozess` sagt „alles andere ... der Richter“.
- Vorschlag: In beiden Funktionen ergibt ein nicht erfasstes gemeinsames Geschäft `.richter` (`Verlassenschaft.zustaendigGemeinsam` nicht
  durchreichen); Beispiele anpassen.

### 2. Klasse 2: Bezugsgröße der 70/30-Prozent ohne Textstütze
- Ort: `RPflG/Zulassung.lean`, Docstring `verteilungInOrdnung`: „der übrigen Ausbildungszeit, also ohne die ersten drei Monate (Abs 2) und
  die Monate im Gerichtsvollzieherdienst (Abs 4)“.
- Beleg: § 27 Abs 3 „Während der übrigen Ausbildungszeit“ knüpft an Abs 2 an. Abs 4 folgt erst danach und verlangt nur „mindestens während
  der halben Wochendienstzeit“, „außer für vorbereitende Erledigungen“. Die GV-Monate fallen also nicht ohne Weiteres aus der Basis.
- Vorschlag: Nur Abs 2 sicher ausnehmen; ob die Monate nach Abs 4 (und die Richterstation nach § 25a Abs 2) zur Basis zählen, als offen
  bzw. als Lesart mit Gegenlesart nennen.

### 3. Klasse 4: Sätze, die nur Definitionen entfalten, als Befund oder Schlüsselsatz
- Ort: `Zulassung.lean`, `weiteresGebiet_kuerzer` (Befunde) und `nichtBeruecksichtigt_hoechstens` (Befunde und Modultabelle).
- Beleg: AGENTS.md 3.2 („stehen nicht als Schlüsselsatz in der Modultabelle oder im Befund“). `nichtBeruecksichtigt_hoechstens` belegt mit
  `≤` auch nicht „bis zu 30 zählen mit“ (`fun _ => 0` erfüllte den Satz). `weiteresGebiet_kuerzer` belegt nicht „ohne Grundlehrgang“.
- Vorschlag: Auf `beispiel_freibetrag_je_jahr` bzw. `beispiel_dauer` mit Fundstelle umstellen, oder
  `n ≤ 30 → nichtBeruecksichtigteTage n = 0` beweisen.

### 4. Klasse 4: Lesart „dreimonatig = mindestens drei“ ohne unterscheidendes Beispiel
- Ort: `Zulassung.lean`, `richterUndVorsteherInOrdnung`; `beispiel_stationen` hat keinen Fall mit 4 Monaten beim Richter.
- Vorschlag: Beispiel `... .erstausbildung 4 0 = some true` mit Hinweis auf die Gegenlesart „genau drei“ ergänzen.

### 5. Klasse 4: `@key 10002703/p46/abs2` deckt mehr als modelliert
- Ort: `Zulassung.lean`, `dauerMonate`. § 46 Abs 2 Satz 1 (§ 16 Abs 1 Z 1 lit a gilt nicht für Altbestellte; Erweiterung auf Antrag) ist
  nirgends abgebildet, der Tag markiert aber den ganzen Absatz.
- Vorschlag: Auf `p46/abs2/z2` einschränken, Z 1, 3, 4 an ihren Definitionen taggen, Satz 1 als `@nicht-modelliert` führen.

## Ohne Befund
§§ 23, 24 (Stichtag, drei Gründe), § 25 Abs 2 (Jahr nach Ablauf), §§ 26, 28 (30 Tage, 30 Monate, Teilzeit), § 31 Abs 2, § 32 Abs 3,
§ 34, §§ 35 bis 40, § 41 (alle Stimmkombinationsarten), § 42, § 43, § 46 Abs 2 Z 1 bis 4. Geltungsbeginn nach § 45 Abs 5, 17, 18.
Die geprüften Zitate (§§ 24, 28, 32, 37, 41, 17), RS0072259 und VwGH Ro 2023/12/0058 (J03) stimmen wörtlich. Die Antworten der Fragen
beginnen mit Ja/Nein und sind sachlich richtig.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: Geschäfte außerhalb der Bedingung des § 16 Abs 1 gehen an den Richter; Beispiele angepasst. |
| 2 | Behoben: Doc-Kommentar lässt die Basis bei Abs 4 offen. |
| 3 | `nichtBeruecksichtigt_hoechstens` steht nicht mehr in Modultabelle und Befund als Schlüsselsatz. |
| 4 | Beispiel mit vier Monaten und Gegenlesart ergänzt. |
| 5 | Schlüssel auf § 46 Abs 2 Z 1 bis 4 aufgeteilt, Satz 1 bis 3 ausgewiesen. |
