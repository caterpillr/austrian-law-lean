import AustrianLawLean.VlbgLRH.Berichte

/-!
# Fragen: Landes-Rechnungshof in Vorarlberg

Beispielfrage an das Modul `VlbgLRH.Berichte` (Fassung am 31. Dezember 2026). Die Frist ist eine Lesart, wie im Kopf des Moduls
beschrieben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VlbgKontrolle

open AustrianLawLean.VlbgLRH.Berichte

/-- **Frage:** Der Landes-Rechnungshof Vorarlberg hat einen Bericht seit dem 31. August 2026 online. Darf er ihn am 1. März 2027 von
seiner Homepage nehmen, sodass Sie ihn dort nicht mehr lesen können?
**Antwort:** Ja. Der Bericht muss mindestens sechs Monate online bleiben (§ 5 Abs 2 des Gesetzes über den Landes-Rechnungshof); der
sechste Monat endet am 28. Februar 2027. Ob der 28. Februar selbst noch zählt, ist offen; am 27. Februar darf er nicht weg. -/
theorem frage_lrh_veroeffentlichung :
    veroeffentlichungMindestens ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
      veroeffentlichungMindestens ⟨2026, 8, 31⟩ ⟨2027, 2, 27⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.VlbgKontrolle
