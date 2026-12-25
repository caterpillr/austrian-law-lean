import AustrianLawLean.BgldRDG.Kosten
import AustrianLawLean.BgldRDG.Strafen

/-!
# Fragen zum Burgenländischen Rettungsgesetz 2024

Keine Rechtsauskunft. Siehe README.

Die Fassung ist die vom 25. Dezember 2026; für Einsätze
und Taten vor dem 1. Juli 2024 gilt das Gesetz nicht (§ 21 Abs 1). Wo das Gesetz schweigt, steht „Offen“, nie „Nein“.
-/

namespace AustrianLawLean.Fragen.Rettungsdienst4

open AustrianLawLean.BgldRDG

/-- **Frage:** Sie sind im Burgenland selbst gestürzt und brauchten einen Rettungseinsatz. Müssen Sie im Burgenland die Kosten selbst tragen?
    **Antwort:** Ja, wenn kein anderes Gesetz und keine Vereinbarung die Kosten regelt. Im Burgenland trägt dann die Person die Kosten, zu deren Gunsten der Einsatz erfolgt ist. -/
example : Kosten.ergebnisAm ⟨2025, 3, 1⟩ (Kosten.Lage.mk false .ja) = .kostenpflichtig := rfl

/-- **Frage:** Im Burgenland ist unklar, ob ein Rettungseinsatz überhaupt zu Ihren Gunsten erfolgt ist. Müssen Sie im Burgenland die Kosten zahlen?
    **Antwort:** Offen. Im Burgenland trifft die Pflicht nur die Person, zu deren Gunsten der Einsatz erfolgt ist, und das steht hier nicht fest. -/
example : Kosten.ergebnisAm ⟨2025, 3, 1⟩ (Kosten.Lage.mk false .offen) = .offen := rfl

/-- **Frage:** Sie behindern im Burgenland einen Rettungseinsatz. Kann die Behörde Sie dafür mit 3 000 Euro bestrafen?
    **Antwort:** Nein. Im Burgenland beträgt die Geldstrafe dafür höchstens 2 200 Euro. Ist die Tat auch gerichtlich strafbar, zählt nur das Strafrecht. -/
example : (Strafen.mkTat .einsatzBehindert .ja .nein ⟨2025, 3, 1⟩).ergebnis = .verwaltungsuebertretung 2200 := rfl

end AustrianLawLean.Fragen.Rettungsdienst4
