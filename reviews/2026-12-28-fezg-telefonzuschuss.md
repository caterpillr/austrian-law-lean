# Review: Fernsprechentgeltzuschuss (FeZG, FeZGV), 28. Dezember 2026

Geprüft: `AustrianLawLean/FeZG/Zuschuss.lean`, `FeZGV/Hoehe.lean`, `Fragen/FeZG.lean` gegen RIS-Text (`NOR40254978`,
`NOR40125547`, `NOR40254983`, `NOR40125552`, `NOR40125549`) und die VwGH-Rechtssätze zu § 3 Abs 2. Keine Rechtsauskunft.

## Befunde

### Klasse 1 (falsches Ergebnis)

1. **Einkommensgrenze gilt nur bei Lehrlingen.** `Grund.erfuellt`, `anspruch`, `Grund.leistungsbezug`, `Grund.gehoerlos`.
   Der Halbsatz „sofern das Haushalts-Nettoeinkommen … **dieser Personen** … um nicht mehr als 12% übersteigt“ ist der
   Schlussteil des § 3 Abs 2 nach der Aufzählung und gilt für Z 1 bis 9. Belege: In `NOR40125547` (bis 2023, ohne Z 9)
   steht er schon nach Z 8. VwGH Ra 2024/15/0054 (L01 bis L03) wendet die Richtsatzgrenze allgemein auf § 3 Abs 2 an.
   Das Modell gibt jedem Leistungsbezieher und jeder gehörlosen Person mit beliebig hohem Einkommen `.anspruch`
   (Beispiel „Z 1 (Bezug) bei vollständig erfüllten Voraussetzungen“ ohne jede Einkommensangabe).
   Behebung: Einkommen und Richtsatz als Pflichteingaben für alle Gruppen des Abs 2, nicht für Heime (Abs 3);
   Zitat im Kopf nicht „§ 3 Abs 2 Z 9“, sondern „§ 3 Abs 2 Schlussteil“; Sätze, Beispiele und Fragen nachziehen.
2. **Heime brauchen „Volljährigkeit“.** `pruefeAbs1` / `Grund.heim`: Ein Heim mit `volljaehrig := false` erhält `.kein`.
   Abs 3 verweist zwar auf Abs 1, dessen Z 4 passt aber auf eine Institution nicht ohne Weiteres. Das Modell
   entscheidet die Frage still (Aufrufer müsste eine Volljährigkeit eines Heims behaupten). Mindestens als Lesart
   ausweisen oder dort `.offen`. (Klasse 1 nur in dieser Lesart, sonst Klasse 2.)

### Klasse 2 (Lesart oder Formulierung zu weit, fehlende Voraussetzung)

3. Kopf von `Zuschuss.lean`: `NOR40125547` habe „für § 3 Abs 1 und Abs 2 Z 1 bis 9 denselben Wortlaut“. Falsch:
   Die alte Fassung hat keine Z 9 (Lehrlinge), sie endet mit Z 8.
4. `Grund.lehrling` hat keine Eingabe dafür, dass die Person Lehrling gemäß § 1 BAG ist. Die Voraussetzung gilt
   still als erfüllt (anders als `leistungsbezug` und `gehoerlos`).
5. `Lage.doppelbezug`: Der Doc-Kommentar nennt nur den eigenen Bezug des Antragstellers. „pro Haushalt nur eine
   Zuschussleistung“ erfasst auch den Bezug durch ein anderes Haushaltsmitglied; Eingabe so beschreiben oder trennen.
6. „über Antrag“ (Abs 2 und 3) ist weder Eingabe noch ausgewiesene Annahme.
7. Kopf, ‚Glaubhaftmachung‘: Für Heime verlangt Abs 3, dass Abs 1 „gegeben“ ist, nicht bloß glaubhaft gemacht;
   die Lesart der beiden Wertungen wird dennoch auf alle Gruppen angewandt.
8. `frage_lehrling_grenze`: Die Antwort „Ja“ verschweigt, dass Abs 1 erfüllt sein muss. „Ein Cent mehr genügt“ gilt
   erst nach den Abzügen des § 2 Abs 3 (bei Überschreitung können sie noch geltend gemacht werden).
9. `FeZGV.wohnaufwandPauschaleCent`: Nach § 2 Abs 3 Z 1 FeZG ist der Pauschalbetrag nur anzurechnen, wenn kein
   Rechtsverhältnis nach MRG, WGG oder vergleichbaren Gesetzen besteht. Der Doc-Kommentar nennt das nicht.

### Klasse 3 (Verbesserung)

10. Kopf verweist auf ‚Nicht modelliert‘, den Abschnitt gibt es nicht; ebenso fehlen `## Rechtsprechung` und
    `## Befunde`. Nicht genannt bleiben etwa § 2 Abs 2 und 3, §§ 4, 7 bis 9 (Erlöschen, Entziehung, Rückforderung).
11. `offene_wertung_bleibt_offen` deckt nur `nichtVorgeschoben = offen` bei `nichtGeschaeftlich = ja`; der Name und
    Docstring klingen allgemein. Allgemeiner formulieren oder enger benennen.
12. `frage_hoehe`: „ausgezahlt wird nichts“ (§ 10 Abs 1) ist durch den Satz nicht belegt, er prüft nur zwei Zahlen.
13. `Grund.heim` fasst „Zugänglichkeit“ und „technische Ausgestaltung“ in eine Wertung.
14. § 2 FeZGV nennt noch die Gebühren Info Service GmbH, das FeZG seit 2024 die ORF-Beitrags Service GmbH; ein
    Hinweis bei `abgeltungProErledigungCent` wäre nützlich.

## Ohne Befund geprüft

* Grenze 112 %: `100·e ≤ 112·r` ist richtig (genau 112 % erfüllt, 112,01 % nicht).
* Doppelbezug oder Minderjährigkeit mit offenen Wertungen: `.kein` (für natürliche Personen richtig).
* § 5: 60 Monate zulässig, 61 nicht. § 10 Abs 2: 454 205 · 120 Euro = 54 504 600; ab 454 206 über dem Deckel.
* Gehörlos mit offener Nutzbarkeit: `.offen`. Vor 1. 1. 2024: `.nichtGeregelt`. Beträge 10, 140 und 13,08 Euro.

## Nicht geprüft

* Kein Lean-Build und kein Gate (nur gelesen). Frühere Fassungen der FeZGV und Einführung des Pauschalbetrags.
* Rechtssätze zu § 2, Volltexte der Entscheidungen, Materialien; Fassungen des § 3 vor dem 31. 12. 2010.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | Nicht als Fehler übernommen, aber der Fassungsunterschied ist jetzt belegt: NOR40254978 (ab 1. 1. 2024) hat den 12-%-Halbsatz nur in Z 9 (Lehrlinge); NOR40125547 (2010 bis 2023) hatte ihn nach Z 8 (Gehörlose). Kopf, Befunde und Nicht-modelliert nennen das; Satz `anspruch_ohne_einkommensgrenze`. |
| 2 | Lesart ausgewiesen; für Heime entfällt Z 4 (`pruefeAbsHeim`, Beispiel mit `volljaehrig := false` → `anspruch`). |
| 3 | Kopf korrigiert: 2010 bis 2023 ohne Z 9, mit Z 8 und dem 12-%-Halbsatz. |
| 4 | `Grund.lehrling` hat die Tatsache `istLehrling`. |
| 5 | Docstring und Lesart: `doppelbezug` meint den Haushalt. |
| 6 | Antrag als Annahme im Kopf. |
| 7 | Heim-Abs 3 („gegeben“) als Lesart ausgewiesen. |
| 8 | Frage Lehrling nennt Abs 1 und die Abzüge des § 2 Abs 3. |
| 9 | Pauschale: Docstring nennt die Bedingung „kein Mietrechtsverhältnis“. |
| 10 | Abschnitte Befunde, Nicht modelliert, Rechtsprechung im Kopf ergänzt. |
| 11 | `offene_wertung_bleibt_offen` gilt nun ausdrücklich für Z 1 bis 7 (Bezug). |
| 12 | `frage_hoehe` prüft nur die Beträge; „nichts ausgezahlt“ ist durch § 10 Abs 1 FeZG belegt, nicht durch den Satz. |
| 13 | Heim: Zugänglichkeit und technische Ausgestaltung sind zwei Wertungen. |
| 14 | Docstring der Abgeltung nennt den Namenswechsel (ORF-Beitrags Service GmbH). |
