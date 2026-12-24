import AustrianLawLean.MSchG.KarenzSchutz

/-!
# Fragen: Kündigungsschutz bei Karenz und Elternteilzeit (§§ 15, 15n MSchG)

Keine Rechtsauskunft. Siehe README. Die Antworten gelten nur für den Schutz aus den genannten Bestimmungen und nach den im
Modul `MSchG/KarenzSchutz` genannten Lesarten.
-/

namespace AustrianLawLean.Fragen.KarenzSchutz

open AustrianLawLean.MSchG.KarenzSchutz

/-- **Frage:** Die Karenz (Kind geboren am 1. 6. 2025, Antritt 1. 8. 2025) endet mit 31. 3. 2027. Die Kündigung geht am
    20. 4. 2027 zu. Reicht der Karenzschutz noch so weit?
    **Antwort:** Ja. Er dauert bis vier Wochen nach dem Ende der Karenz, hier bis 28. 4. 2027 (§ 15 Abs 4). -/
theorem frage_kuendigung_nach_karenz :
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 20⟩ .gesetzlich = some .ja := by
  decide

/-- **Frage:** Die gesetzliche Karenz (Kind geboren am 1. 6. 2025) endet mit 31. 3. 2027; im Anschluss wurde eine unbezahlte
    Karenzierung bis 30. 9. 2027 vereinbart. Verlängert sie
    den Kündigungsschutz aus § 15 Abs 4?
    **Antwort:** Nein (OGH RS0124516). Das Modell leitet aus der vereinbarten Zeit nichts ab; es bleibt beim Ende vier Wochen
    nach der gesetzlichen Karenz, hier am 28. 4. 2027. -/
theorem frage_vereinbarte_karenz :
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 9, 30⟩ ⟨2027, 10, 1⟩ .vereinbartAusserhalb = none ∧
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 28⟩ .gesetzlich = some .ja ∧
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 29⟩ .gesetzlich = some .nein := by
  decide

/-- **Frage:** Elternteilzeit ist bis zum 14. 3. 2031 vereinbart, das Kind wurde am 15. 3. 2024 geboren. Am 1. 6. 2029 wird
    wegen der Teilzeit gekündigt, ein Verfahren über die Teilzeit läuft nicht. Ist die Kündigung schon nach § 15n Abs 1 unzulässig?
    **Antwort:** Nein. Der besondere Schutz endet vier Wochen nach dem Ablauf des vierten Lebensjahres. Die Kündigung kann aber
    nach Abs 2 bei Gericht angefochten werden. -/
theorem frage_teilzeit_im_sechsten_jahr :
    teilzeitSchutz beispielLang ⟨2029, 6, 1⟩ false = some .nein ∧ anfechtbarAbs2 beispielLang .ja = some .ja := by
  decide

/-- **Frage:** Die Elternteilzeit soll am 1. 9. 2027 beginnen und wird am 1. 2. 2027 bekannt gegeben (Kind geboren am
    15. 3. 2025). Ein Verfahren über die Teilzeit läuft nicht. Schützt § 15n schon am 1. 3. 2027?
    **Antwort:** Nein. Der Schutz aus § 15n beginnt frühestens vier Monate vor dem Antritt, hier am 1. 5. 2027. Anderer Schutz
    (etwa nach der Geburt) ist damit nicht verneint. -/
theorem frage_teilzeit_frueh_gemeldet :
    teilzeitSchutz ⟨⟨2025, 3, 15⟩, ⟨2027, 2, 1⟩, ⟨2027, 9, 1⟩, ⟨2028, 8, 31⟩⟩ ⟨2027, 3, 1⟩ false = some .nein ∧
    teilzeitSchutz ⟨⟨2025, 3, 15⟩, ⟨2027, 2, 1⟩, ⟨2027, 9, 1⟩, ⟨2028, 8, 31⟩⟩ ⟨2027, 5, 1⟩ false = some .ja := by
  decide

end AustrianLawLean.Fragen.KarenzSchutz
