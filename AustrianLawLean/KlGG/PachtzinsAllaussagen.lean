import AustrianLawLean.KlGG.Pachtzins

/-!
# Kleingartengesetz: Allaussagen zu den Rückforderungsfristen (§ 11 Abs 5 und 6, § 5 Abs 4)

**Keine Rechtsauskunft. Siehe README.**

`AustrianLawLean.KlGG.Pachtzins` zeigt die Fristen der Rückforderung (Ablöse ein Jahr, überhöhter Pachtzins drei Jahre) nur an
einzelnen Daten (`rueckforderung_fristen_vergleich`, dort ausdrücklich ‚nicht allgemein bewiesen‘). Dieses Modul beweist den Vergleich für **jede**
Leistung ab dem Jahr 2000, **jeden** Stichtag, **jede** Regel zum Fristende und **jeden** Kalender (auch bei offener Notifikation des Karfreitags).

* Ist die Ablöse noch rückforderbar (`ja`), dann auch der Pachtzins ab demselben Leistungsdatum (`abloese_ja_pachtzins_ja`).
* Ist der Pachtzins verfristet (`nein`), dann auch die Ablöse (`pachtzins_nein_abloese_nein`).
* Die Umkehrung gilt nicht (`pachtzins_ja_nicht_abloese_ja`, `rueckforderung_fristen_vergleich` im Grundmodul): Die Fristen sind verschieden lang.

Voraussetzungen: ein gültiges Datum und `2000 ≤ jahr` sind Voraussetzungen des Hilfssatzes `Grundlagen.Datum.plusMonate_mono_monate`, keine
Rechtsfrage. Der Beweis hängt daran, dass beide Fristen dieselbe Beginnregel haben (Leistung plus Jahre); eine andere Lesart des Fristbeginns
trägt den Satz nicht automatisch. Die Sätze sind Aussagen über die Fristen (Ende ab demselben Datum), nicht über einen gemeinsamen Anspruch:
Ablöse (§ 11 Abs 5) und Pachtzins (§ 5 Abs 4, § 11 Abs 6) sind verschiedene Ansprüche. Ohne Hemmung (§ 5 Abs 4 Satz 2, § 11 Abs 6 Satz 2, nicht
modelliert): Ein `nein` beim Pachtzins heißt im Modell ‚nach Fristablauf ohne Hemmung‘. Offene Ausgänge (`offen`) behaupten die Hauptsätze nicht;
`abloese_offen_pachtzins_nicht_nein` und `pachtzins_offen_abloese_nicht_ja` halten fest, was aus ihnen folgt. Rechtsprechung: keine eigene (siehe Grundmodul).

Die Fassung des Gesetzes und die Lesart des Fristbeginns (Leistung plus Jahre mit Klemmregel, Lesart § 902 ABGB) übernimmt das
Grundmodul unverändert; hier entsteht keine neue Lesart.

## Nicht modelliert

* Hemmung und andere Rechtsfolgen der Rückforderung (siehe Grundmodul); keine neuen Gesetzesstellen.
-/

-- Modultabelle: § 11 Abs 5 Satz 2, § 5 Abs 4 Satz 1, § 11 Abs 6 Satz 1 KlGG, Allaussagen über beide Rückforderungsfristen | `abloese_ja_pachtzins_ja`, `pachtzins_nein_abloese_nein`

namespace AustrianLawLean.KlGG.Pachtzins

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Hilfssatz (ausgewiesen: Entfaltung von `Ende.rechtzeitig`): `ja` heißt, der Tag liegt nicht nach dem frühesten möglichen Ende. -/
theorem rechtzeitig_ja_le_frueh (e : Fristende.Ende) (tag : Nat) (h : e.rechtzeitig tag = .ja) : tag ≤ e.frueh := by
  cases e with
  | am t =>
    by_cases hh : tag ≤ t
    · exact hh
    · simp [Fristende.Ende.rechtzeitig, Wertung.ofBool, hh] at h
  | offen f s =>
    by_cases h1 : tag ≤ f
    · exact h1
    · by_cases h2 : s < tag <;> simp [Fristende.Ende.rechtzeitig, h1, h2] at h

/-- Das Fristende der Drei-Jahres-Frist liegt weder beim frühesten noch beim spätesten möglichen Ende vor dem der Ein-Jahres-Frist
    (für jede Leistung ab 2000, jede Regel, jeden Kalender). -/
theorem ende_jahre_mono (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung : Datum)
    (hg : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr) :
    (r.ende k (Datum.plusJahre leistung 1).toTag).frueh ≤ (r.ende k (Datum.plusJahre leistung 3).toTag).frueh ∧
    (r.ende k (Datum.plusJahre leistung 1).toTag).spaet ≤ (r.ende k (Datum.plusJahre leistung 3).toTag).spaet :=
  Fristende.ende_mono r k _ _
    (Datum.plusMonate_mono_monate leistung (12 * 1) (12 * 3) hg h2000 (by omega))

/-- **Ablöse rückforderbar, dann auch der Pachtzins** (§ 11 Abs 5 Satz 2 gegen § 5 Abs 4 Satz 1 KlGG; Lesart des Fristbeginns wie im Grundmodul):
    Für jede gültige Leistung ab 2000, jeden Stichtag, jede Regel und jeden Kalender gilt: Ist die Rückforderung der Ablöse am Stichtag
    in der Frist (`ja`), dann ist es die des überhöhten Pachtzinses auch, wenn beide Fristen ab demselben Leistungsdatum gerechnet werden (Aussage über die Fristen, nicht über einen gemeinsamen Anspruch). -/
theorem abloese_ja_pachtzins_ja (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hg : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : abloeseRueckforderbar r k leistung stichtag = .ja) :
    pachtzinsRueckforderbar r k leistung stichtag = .ja := by
  have h1 := rechtzeitig_ja_le_frueh _ _ (show (r.ende k (Datum.plusJahre leistung 1).toTag).rechtzeitig stichtag.toTag = .ja from h)
  have h2 := (ende_jahre_mono r k leistung hg h2000).1
  exact Fristende.rechtzeitig_ja_wenn_le_frueh (r.ende k (Datum.plusJahre leistung 3).toTag) stichtag.toTag (Nat.le_trans h1 h2)

/-- **Pachtzins verfristet, dann auch die Ablöse** (Gegenstück zu `abloese_ja_pachtzins_ja`, ebenfalls für jede Leistung ab 2000, jeden Stichtag, jede Regel
    und jeden Kalender): Ist die Rückforderung des überhöhten Pachtzinses verfristet (`nein`), dann die der Ablöse auch. Im Modell ohne Hemmung (§ 5 Abs 4 Satz 2, § 11 Abs 6 Satz 2 sind nicht modelliert): Bei anhängigem Verfahren ist das `nein` des Pachtzinses nicht ‚verfristet‘. -/
theorem pachtzins_nein_abloese_nein (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hg : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : pachtzinsRueckforderbar r k leistung stichtag = .nein) :
    abloeseRueckforderbar r k leistung stichtag = .nein := by
  have h1 := Fristende.spaet_lt_of_rechtzeitig_nein _ _ (show (r.ende k (Datum.plusJahre leistung 3).toTag).rechtzeitig stichtag.toTag = .nein from h)
  have h2 := (ende_jahre_mono r k leistung hg h2000).2
  exact Fristende.rechtzeitig_nein_wenn_spaet_lt (r.ende k (Datum.plusJahre leistung 1).toTag) stichtag.toTag
    (Fristende.ende_frueh_le_spaet r k _) (Nat.lt_of_le_of_lt h2 h1)

/-- Offener Ausgang: Ist die Ablöse `offen`, ist der Pachtzins nicht `nein` (ohne Hemmung, ab demselben Leistungsdatum). -/
theorem abloese_offen_pachtzins_nicht_nein (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hg : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : abloeseRueckforderbar r k leistung stichtag = .offen) :
    pachtzinsRueckforderbar r k leistung stichtag ≠ .nein := by
  intro h3
  have := pachtzins_nein_abloese_nein r k leistung stichtag hg h2000 h3
  rw [h] at this
  exact Wertung.noConfusion this

/-- Offener Ausgang: Ist der Pachtzins `offen`, ist die Ablöse nicht `ja` (ab demselben Leistungsdatum). -/
theorem pachtzins_offen_abloese_nicht_ja (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hg : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : pachtzinsRueckforderbar r k leistung stichtag = .offen) :
    abloeseRueckforderbar r k leistung stichtag ≠ .ja := by
  intro h1
  have := abloese_ja_pachtzins_ja r k leistung stichtag hg h2000 h1
  rw [h] at this
  exact Wertung.noConfusion this

/-- Beispiel zu `abloese_ja_pachtzins_ja` und `pachtzins_nein_abloese_nein`: Leistung am 10. Mai 2027, Stichtag 10. Mai 2028 (Ablöse `ja`, damit Pachtzins `ja`); Stichtag 11. Mai 2030 (Pachtzins `nein`, damit Ablöse `nein`). -/
example :
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = .nein :=
  ⟨abloese_ja_pachtzins_ja _ _ _ _ (by decide) (by decide) (by decide),
   pachtzins_nein_abloese_nein _ _ _ _ (by decide) (by decide) (by decide)⟩

/-- **Die Umkehrung gilt nicht** (Gegenbeispiel): Leistung am 10. Mai 2027, Stichtag 10. Mai 2029: Pachtzins `ja`, Ablöse `nein`. -/
theorem pachtzins_ja_nicht_abloese_ja :
    ∃ l s : Datum, l.gueltig = true ∧ 2000 ≤ l.jahr ∧
      pachtzinsRueckforderbar .zivilrecht beispielKalender l s = .ja ∧
      abloeseRueckforderbar .zivilrecht beispielKalender l s ≠ .ja :=
  ⟨⟨2027, 5, 10⟩, ⟨2029, 5, 10⟩, by decide, by decide, by decide, by decide⟩

end AustrianLawLean.KlGG.Pachtzins
