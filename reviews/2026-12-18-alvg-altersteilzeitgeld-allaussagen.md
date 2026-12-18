# Review: Allaussagen zu §§ 27, 28 AlVG (Altersteilzeitgeld)

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`.
Geprüft: `AustrianLawLean/AlVG/AltersteilzeitgeldAllaussagen.lean`, `AustrianLawLean/Fragen/Altersteilzeitgeld.lean` gegen `AustrianLawLean/AlVG/Altersteilzeitgeld.lean` und den RIS-Text von § 27 (`NOR40280223`).

Ergebnis: Klasse 1: keine; alle Grenzen (Band 40 bis 60 vH, 60 vH-Grenze der Normalarbeitszeit, mindestens 50 vH, 20 bis 80 vH, mehr als 20 €, überschreitet, 884 Wochen) stimmen mit dem Text. Klasse 2: 4; Klasse 3: 3; Klasse 4: 2.

## Erledigung

| Fund | Erledigung |
|---|---|
| K2-1 `frage_883_wochen` Einzelfall statt „jede Eingabe“ | Satz jetzt mit `∀ w < 884`, Antwort sagt, was bewiesen ist |
| K2-2 `frage_hoeherer_lohnausgleich` / Befund: Aufwand | auf Lohnausgleichs-Aufwand (Abs 5 Satz 1, 2) beschränkt; Dienstgeberbeiträge und SV-Mehraufwand als Eingaben genannt |
| K2-3 `frage_unter_vierzig_vh`: Durchrechnung | Vorbehalt (Abs 3 nicht eingebunden) in Frage und Befund |
| K2-4 Befund „nie an der Lesart“ | Überschrift und Text: Annahme Bezugsgröße „bisherige Arbeitszeit“, Gegenbeispiel 400/385/154 genannt |
| K3-1 Durchrechnung über sechs Monate | als Lesart des Ausgangsmoduls gekennzeichnet; `nein` heißt nur „Abs 3 Satz 1 greift nicht“ |
| K3-2 „alles andere“ / Ausschluss | Annahme im Befund: nur verdrahtete Merkmale; Abs 4 Satz 2, § 28, Abs 3 nicht eingebunden |
| K3-3 Deckel und halbe Cent | Lesart beim Befund genannt (4001 → 2001, knapp über 50 vH) |
| K4-1 ausgewiesene Sätze | `mehrarbeitSchliesstAus_gdw`, `anpassungErforderlich_symmetrisch`, Bezugszeitraum-Satz als ausgewiesen gekennzeichnet, aus den Befunden genommen |
| K4-2 Zitatform „offen“, „je Monat“ | ‚offen‘; „je Monat“ entfernt, Abs 5 Satz 4 als nicht modelliert genannt |
