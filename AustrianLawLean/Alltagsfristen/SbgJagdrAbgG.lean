import AustrianLawLean.SbgJagdrAbgG.Abgabe

/-!
# Fristen der Salzburger Jagdrechtsabgabe für die Übersicht (§ 4 Abs 1 und 4 Sbg. JagdrAbgG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Salzburg, Zahlung und Abgabenerklärung der Jagdrechtsabgabe bis 15. Juli (§ 4 Sbg. JagdrAbgG) | `sbg_jagdrechtsabgabe_frist`

namespace AustrianLawLean.Alltagsfristen.SbgJagdrAbgG

open AustrianLawLean.SbgJagdrAbgG

/-- 15. Juli 2028 ist ein Samstag: Zahlung und Erklärung sind am Montag, dem 17. Juli, noch rechtzeitig, am 18. Juli nicht. -/
theorem sbg_jagdrechtsabgabe_frist :
    zahlungsfrist 2028 = ⟨2028, 7, 15⟩ ∧
    zahlungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 17⟩ = some .ja ∧
    zahlungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 18⟩ = some .nein ∧
    erklaerungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 17⟩ = some .ja ∧
    erklaerungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 18⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SbgJagdrAbgG
