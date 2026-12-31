# Review: INVUEG/Uebergabe.lean und Fragen/Auslieferung.lean (zweites, unabhängiges Review)

Zuerst nur Gesetzestext (§§ 1, 2, 7), Fragen und Signaturen, dann das Modell. Eigene Antworten: Island/Norwegen, Abwesenheit, Haft:
eine der Z 1 bis 3 genügt, keine ist „unzulässig“; VK keine Sonderregel; 6. 8. 2002 ARHG, 7. 8. 2002 §§ 1 und 2; VK kein Stichtag.
Abweichung nur dort, wo § 7 Abs 2 auf § 2 Abs 3 durchschlägt (Fund 1). Modul und Fragen bauen mit `--wfail`; keine RIS-Abfrage.

## Funde

| # | Kl. | Stelle | Fund | Korrektur |
|---|-----|--------|------|-----------|
| 1 | 2 | `frage_island_abwesenheit_ohne_voraussetzung`, `frage_norwegen_vorladung`, `uebergabeAbwesenheit`, Befund 1 | Kein Tatdatum: Bei einer Tat vor dem 7. 8. 2002 gelten §§ 1, 2 nicht, die Antwort „Nein“ aus § 2 Abs 3 trifft dann nicht zu. | In beide Fragen „wegen einer Tat aus 2010“ setzen; Docstring und Befund 1: „setzt voraus, dass `anwendung` `invuegGilt` liefert (§ 7 Abs 2)“. |
| 2 | 2 | `frage_island_tat_6_8_2002` | Frühere Funde 5 und 9 sind nur im Modul erledigt: „Gilt das Übergabegesetz? Nein“ (nur §§ 1 und 2 fallen weg), Vereinbarungen fehlen. | Frage: „Österreich soll einen Haftbefehl aus Island wegen einer am 6. August 2002 begangenen Tat vollstrecken. Gelten dafür die §§ 1 und 2 des Übergabegesetzes?“ Antwort: „Nein. Anzuwenden sind das ARHG und die zwischenstaatlichen Vereinbarungen, die am 31. Oktober 2019 in Geltung standen (§ 7 Abs 2).“ In `frage_vk_tat_vor_stichtag` statt „gilt das INVÜG“: „§ 7 Abs 2 greift nicht“. |
| 3 | 4 | Befund 1 (früher 4) | Noch „Freiheitsstrafe“ allein. | „… Vollstreckung einer in Abwesenheit verhängten Freiheitsstrafe oder zur Vollziehung einer in Abwesenheit angeordneten freiheitsentziehenden vorbeugenden Maßnahme nur zulässig …“ |
| 4 | 3 | Dateikopf, Lesart zum Stichtag (früher 7) | Gegenlesart fehlt, „so der Wortlaut“ widerspricht „unsicher“. | Den Satz ersetzen: „Lesart, unsicher: Schon eine Tat vor dem Stichtag nimmt den ganzen Haftbefehl aus. Gegenlesart: Die Ausnahme trifft nur die Vollstreckung wegen der früheren Taten, für die späteren gelten §§ 1 und 2. Den Unterschied zeigt `norwegen_eine_tat_vor_stichtag`.“ |
| 5 | 4 | Dateikopf, „(Satzanfang)“ (früher 10) | Zitiert ist der Teil nach dem Strichpunkt. | „(zweiter Halbsatz)“. |
| 6 | 4 | „Geltungsbeginn“ (früher 11) | „das Modell übernimmt den Tag“, keine Definition nutzt ihn. | „Laut RIS ist das der 1. 11. 2025; nicht gegen das BGBl. geprüft, keine Definition verwendet den Tag.“ |
| 7 | 4 | „Nicht modelliert“ (früher 12) | § 6 Abs 2 und 3 sind keine EU-JZG-Verweise. | „§ 1, § 2 Abs 1, §§ 3 bis 5, § 6 Abs 1: …“ und eigener Punkt: „§ 6 Abs 2 (Verweise auf Bundesrecht in geltender Fassung) und Abs 3 (Auslieferungsbestimmungen anderer Bundesgesetze gelten auch für die Übergabe).“ |
| 8 | 3 | `island_vor_stichtag` (früher 13) | Docstring „jede Tat“, bewiesen nur die Einerliste. | Ersetzen durch den Satz unten (im Lean geprüft). |
| 9 | 3 | Sätze zu `uebergabeAbwesenheit` | Z 2 und Z 3 allein und der Ausgang `nichtBetroffen` kommen in keinem Satz vor. | Drei `decide`-Beispiele: `.island true ⟨nein, ja, nein⟩` und `.norwegen true ⟨nein, nein, ja⟩` gleich `.stehtNichtEntgegen`; `.island false ⟨nein, nein, nein⟩ = .nichtBetroffen` (geprüft). |
| 10 | 4 | Titel beider Dateien, Docstring `Staat` (Rest von früher 3) | „an und von“: § 4 (Übergabe nach Österreich) ist nicht modelliert. | Titel: „Übergabe aus Österreich an …“; `Staat`: „Ausstellungsstaat des Haftbefehls, den Österreich vollstreckt.“ |
| 11 | 4 | „Rechtsprechung“ | „Index des Gesetzes im RIS“ ist eine eigene Titelsuche; `bin/ris_gate.py` liegt nicht im Repository. | „Eine Titelsuche (Vwgh, Lvwg, Vfgh, 30. 12. 2026) ergab keinen Rechtssatz.“ Werkzeugnamen streichen. |

Satz zu Fund 8:

```lean
theorem island_vor_stichtag (l : List Datum) (d : Datum) (hd : d ∈ l) (h : Datum.lt d stichtag = true) :
    anwendung .island l = .arhgGilt := by
  have h1 : l.isEmpty = false := by cases l <;> simp_all
  have h2 : l.any (fun d => Datum.lt d stichtag) = true := List.any_eq_true.mpr ⟨d, hd, h⟩
  simp [anwendung, h1, h2]
```

Außerhalb der Dateien: `AustrianLawLean.lean` importiert das Modul noch nicht, `site/module.md` und `stand/` haben keinen Eintrag
(vor dem Push `tools/integrieren.py --eintraege` und `tools/module_erzeugen.py`).

Urteil: Kernlogik und Stichtag stimmen, kein Fund der Klasse 1; Funde 1 und 2 vor dem Push beheben.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Fragen ohne Tatzeit, Stichtag-Frage (Klasse 2) | Tatjahr in den Fragen, Antwort nennt §§ 1 und 2; Voraussetzung `invuegGilt` in Doc-Kommentar und Befund genannt |
| Frühere Punkte 4, 7, 10 bis 13 | im Modulkopf berichtigt, Gegenlesart genannt, `island_vor_stichtag` für beliebige Listen |
| Fehlende Beispiele, Titel, Werkzeugnamen | ergänzt bzw. gestrichen |
