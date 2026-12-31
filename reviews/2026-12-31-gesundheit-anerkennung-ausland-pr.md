# Review vor dem PR: Anerkennung und Nostrifikation (MusThG, SanG, MMHmG)

Von einem Agenten erstellt (31. 12. 2026). Keine Rechtsauskunft. Zuerst Normtext, Fragen und Signaturen, dann die Rümpfe, danach die beiden früheren Reviews samt „Erledigung“. Nichts gebaut, keine RIS-Abfragen; Gegenbeispiele von Hand gerechnet.

## Klasse 1 (falsches Ergebnis)

1. **`MusThG.Anerkennung.anerkennbar`** (§ 14 Abs 1, 1d; erst nach den Reviews eingefügt): `anerkennbar ⟨2027, 1, 4⟩ false .e = some false`.
   Ein Drittlanddiplom mit Berechtigung im EWR und drei bescheinigten Jahren ist nach Abs 1d dem Nachweis nach Abs 1 **gleichgestellt**,
   aber nicht von einer EWR-Behörde ausgestellt; die Funktion schließt es aus. Behebung: Eingabe `drittlandGleichgestellt : Wertung`,
   mit der Ausstellung durch eine EWR-Behörde per „oder“ verbunden.
2. **`MMHmG.Nostrifikation.unterlagenVollstaendig` und `ergebnis`** (§§ 12, 42 Abs 5 Satz 2; die Korrektur zu Review B, Fund 1):
   Nach dem Text ist bei unmöglicher Vorlage der Urkunde „der Nachweis der gleichwertigen Qualifikation“ durch die Prüfung zu erbringen.
   Das Modell ersetzt nur Z 5 und verlangt Z 3 (Nachweis der Gleichwertigkeit) weiter:
   `unterlagenVollstaendig ⟨2027, 1, 4⟩ .ja ⟨true, true, false, true, false⟩ .nein true true = some .nein`; `ergebnis … .nein .nein`
   bleibt trotz bestandener Prüfung `mitBedingungen`. Behebung: Die bestandene Ersatzprüfung ersetzt auch Z 3 (bei Asyl `ja`, sonst
   `offen`); ob sie Z 4 ersetzt und `ergebnis` zu `gegeben` macht, mindestens `offen` mit genannter Lesart.

## Klasse 2 (falsche Behauptung)

3. **Kommentar in `MusThG/Anerkennung.lean`:** „Die Unterscheidung des Niveaus ist eine Besonderheit der Musiktherapie“ ist falsch:
   `PsychG/Anerkennung.lean` (§ 12a Abs 2, gleicher Satz) und `MTDG/Anerkennung.lean` (§ 44 Abs 4) stellen ebenfalls auf das Niveau ab.
   Behebung: „anders als SanG und MMHmG“.
4. **Befund im PR-Text:** „wählt der Antragsteller bei Sanitätern und Masseuren immer“ gilt nur für die Anerkennung von Nachweisen aus
   EWR und Schweiz (SanG § 18 Abs 5, MMHmG § 10 Abs 5). Bei der Nostrifikation bestimmt die Behörde Ergänzungsprüfung oder Praktikum
   (§ 20 Abs 8 SanG, §§ 12, 42 Abs 8 MMHmG). Behebung: „Bei der Anerkennung von Nachweisen aus EWR und Schweiz …“, ohne „immer“.
   Für die Musiktherapie stimmt der Befund mit dem Schlussteil von § 14 Abs 1a (Wahl „sofern“ c, d oder e; b nicht geregelt).
5. **`SanG.Anerkennung.gesundheitsnachweis_drei_monate`, Docstring** (Review A, Fund 3, nur halb behoben): „mehr als drei Monate alt …
   wahrt die Grenze nicht“, der Satz zeigt für den 5. 4. (mehr als drei Monate) aber `offen`. Behebung: ersten Satz streichen oder
   „… wahrt sie nicht, außer die offene Verschiebung wegen eines freien Tages greift“.

## Klasse 3
6. **`MusThG.Anerkennung.drittlanddiplom`** (§ 14 Abs 1d Z 2): verlangt ist die **Bescheinigung** des Staates; Parameter
   `monateRechtmaessig` und Docstring nennen nur die Ausübung (bei SanG/MMHmG behoben, hier nicht). Behebung: `monateBescheinigt`.
7. **`GesundheitsAnerkennung.gleichwertigkeit`** (§ 20 Abs 6 SanG, §§ 12, 42 Abs 6 MMHmG): Geprüft werden „Gesamtumfang und
   Ausbildungsinhalte“, die Berufserfahrung zählt, soweit sie „fehlende Inhalte abdeckt“. Deckt sie alle Inhalte, fehlt aber
   Gesamtumfang, liefert das Modell `gegeben` (`erfahrung_ersetzt_fehlende_inhalte`, „gleich wie die Ausbildung beurteilt wird“).
   Behebung: Umfang als eigene Eingabe (bei Fehlen `offen`) oder die Lesart im Kopf und am Satz nennen.
8. **`SanG.Anerkennung.ausgang`, `MMHmG.Anerkennung.ausgang`:** Der Nachweis aus EWR oder Schweiz (§ 18 Abs 1, §§ 10, 39, 40 Abs 1), auch
   als gleichgestelltes Drittlanddiplom, ist weder Eingabe noch genannte Annahme. Behebung: Annahme in den Docstring oder Eingabe.
9. **`MusThG.Anerkennung.lehrgangAusuebungZulaessig`:** `@key p14b/abs1` und `abs5` decken mehr ab als gerechnet: Z 2 (Zusatzausbildung),
   Z 3 (Bewertung) und „in Österreich“ (Z 1, Abs 5) fehlen (bei MMHmG wurde „in Österreich“ ergänzt). Behebung: Eingaben ergänzen oder
   den Schlüssel auf Z 1 einschränken und Z 2, 3 als nicht modelliert führen.

## Klasse 4
10. `wahlrecht_nur_ab_niveau_c`, `nichtReglementiert_ohne_ausbildung`, `aufsicht_nur_qualifiziert`, `lehraufgaben_nur_als_heilmasseur`,
    `hauptwohnsitz_bestimmt_zustaendigkeit` (`rfl`), `lehraufgaben_ohne_berechtigung`, `ohne_wohnsitz_und_bewerbung_nicht`,
    `reisepass_ohne_asyl` entfalten nur die Definition, stehen in der Modultabelle und sind nicht als ausgewiesen gekennzeichnet.
11. `frage_musiktherapie_wahl`: „Master oder gleichwertig“ für Niveau e steht in keiner der drei Normen; besser nur „Niveau e nach Art 11“.
12. `lehrgangAufzeichnungenGenuegen` verlangt das Abzeichnen schon während des Lehrgangs; § 14b Abs 4 nennt dafür keinen Zeitpunkt.
13. `berechtigtNachBedingungen`/`berechtigtNachAusgleich`: setzen voraus, dass Bedingungen vorgeschrieben wurden (§ 21 Abs 3, §§ 13, 43
    Abs 3); der Docstring sollte das nennen, sonst liest sich `nein` auch für die Nostrifikation ohne Bedingungen.
14. § 18 Abs 6 SanG steht als nicht modelliert („Gestalt und Bewertung“), die fast gleiche Regel § 10 Abs 6 MMHmG ist modelliert.

## Ohne Fund

Zitate der Modulköpfe gegen den Text (gelesen, nicht maschinell); Grenzen 36 Monate, 12 Monate, zwei Wiederholungen, „länger als sechs
Monate“, zwei Jahre, 1 und 4 Monate, 3 Tage; Beginntage nach § 39 MusThG, § 64 SanG, § 89 MMHmG (soweit dort genannt). Übergangsrecht:
§§ 36, 37, 37a MusThG, § 64 Abs 9 SanG (Fristen der Berufsberechtigung), §§ 84, 86 MMHmG ändern kein Ergebnis. Die übrigen
Korrekturen aus den Reviews A und B sind, soweit oben nicht genannt, umgesetzt.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `MusThG.Anerkennung.anerkennbar` hat die Eingabe `drittlandGleichgestellt` (Abs 1d). |
| 2 | Die bestandene Ersatzprüfung ersetzt auch Z 3; für Z 4 sonst `offen`; `ergebnis` gibt dann statt `mitBedingungen` `offen` (Lesart im Docstring). |
| 3 | Kommentar berichtigt. |
| 4 | Beschreibung und Befund auf die Anerkennung aus EWR und Schweiz eingeschränkt, ohne „immer“. |
| 5 | Docstring von `gesundheitsnachweis_drei_monate` berichtigt. |
| 6 | `drittlanddiplom` zählt die bescheinigten Monate. |
| 7 | Lesart zum Gesamtumfang bei `gleichwertigkeit` genannt. |
| 8 | Annahme in beiden `ausgang` genannt. |
| 9 | Eingabe `inOesterreich`, Schlüssel auf § 14b Abs 1 Z 1 eingeschränkt, Z 2 bis 4 als nicht modelliert geführt. |
| 10, 11, 13 | Ein Satz als ausgewiesen gekennzeichnet; Wortlaut der Frage und die Docstrings zur Berechtigung berichtigt. Die übrigen Sätze entfalten Definitionen und werden nicht als Befunde angeführt. |
| 12, 14 | Nicht geändert. |
