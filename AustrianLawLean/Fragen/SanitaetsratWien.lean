import AustrianLawLean.WrLSRG.Landessanitaetsrat

/-!
# Fragen: Landessanitätsrat (Wien)

Beispielfragen an `WrLSRG/Landessanitaetsrat.lean` (Wiener Landessanitätsratsgesetz). Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SanitaetsratWien

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Wien: Landessanitätsrat -/

/-- **Frage:** Ein ordentliches Mitglied des Wiener Landessanitätsrats war schon drei Funktionsperioden hintereinander dabei. Kann es gleich weiter bestellt werden?
    **Antwort:** Nein, ohne Unterbrechung nicht. Nach einer Pause von mindestens einer Funktionsperiode ist eine neue Bestellung für bis zu drei
    Funktionsperioden zulässig (§ 2 Abs 3 Wiener Landessanitätsratsgesetz). -/
theorem frage_wien_wiederbestellung :
    WrLSRG.Landessanitaetsrat.wiederbestellbar 3 0 = false ∧
    WrLSRG.Landessanitaetsrat.wiederbestellbar 3 1 = true := by
  constructor <;> rfl

/-- **Frage:** Wie viele Mitglieder müssen bei einer Sitzung des Wiener Landessanitätsrats anwesend sein, damit er beschließen kann?
    **Antwort:** Der Vorsitzende oder sein Stellvertreter muss dabei sein, dazu mindestens acht weitere ordentliche Mitglieder. Ohne den Vorsitz
    geht es nicht (§ 6 Abs 1 Wiener Landessanitätsratsgesetz). -/
theorem frage_wien_beschlussfaehig :
    WrLSRG.Landessanitaetsrat.beschlussfaehig true 8 = true ∧
    WrLSRG.Landessanitaetsrat.beschlussfaehig true 7 = false ∧
    WrLSRG.Landessanitaetsrat.beschlussfaehig false 20 = false := by
  exact ⟨rfl, rfl, rfl⟩

/-- **Frage:** Darf sich ein Mitglied des Wiener Landessanitätsrats bei einer Abstimmung der Stimme enthalten?
    **Antwort:** Nein, Stimmenthaltungen sind unzulässig. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden (§ 6 Abs 2 Wiener
    Landessanitätsratsgesetz). -/
theorem frage_wien_gleichstand :
    WrLSRG.Landessanitaetsrat.beschluss 4 4 true = .angenommen ∧
    WrLSRG.Landessanitaetsrat.beschluss 4 4 false = .abgelehnt := by
  constructor <;> rfl

end AustrianLawLean.Fragen.SanitaetsratWien
