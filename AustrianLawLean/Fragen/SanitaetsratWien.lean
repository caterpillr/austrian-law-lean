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

/-- **Frage:** Sie waren schon drei Funktionsperioden hintereinander ordentliches Mitglied des Wiener Landessanitätsrats. Können Sie
    gleich wieder bestellt werden?
    **Antwort:** Nein, ohne Unterbrechung nicht. Nach einer Pause von mindestens einer Funktionsperiode können Sie neu bestellt werden,
    wieder für bis zu drei Funktionsperioden (§ 2 Abs 3 Wiener Landessanitätsratsgesetz). -/
theorem frage_wien_wiederbestellung :
    WrLSRG.Landessanitaetsrat.wiederbestellbar 3 0 = false ∧
    WrLSRG.Landessanitaetsrat.wiederbestellbar 3 1 = true := by
  constructor <;> rfl

/-- **Frage:** Sie sitzen in einer Sitzung des Wiener Landessanitätsrats. Wie viele Mitglieder müssen da sein, damit er beschließen kann?
    **Antwort:** Der Vorsitzende oder sein Stellvertreter muss dabei sein, dazu mindestens acht weitere ordentliche Mitglieder. Ohne
    Vorsitz oder Stellvertretung geht es nicht (§ 6 Abs 1 Wiener Landessanitätsratsgesetz). -/
theorem frage_wien_beschlussfaehig :
    WrLSRG.Landessanitaetsrat.beschlussfaehig true false 8 = .ja ∧
    WrLSRG.Landessanitaetsrat.beschlussfaehig true false 7 = .nein ∧
    WrLSRG.Landessanitaetsrat.beschlussfaehig false false 20 = .nein := by
  exact ⟨rfl, rfl, rfl⟩

/-- **Frage:** Sie stimmen im Wiener Landessanitätsrat mit, und es steht unentschieden. Gibt die Stimme des Vorsitzenden den Ausschlag?
    **Antwort:** Ja. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden, der sonst nicht mitstimmt (§ 6 Abs 2 Wiener
    Landessanitätsratsgesetz). -/
theorem frage_wien_gleichstand :
    WrLSRG.Landessanitaetsrat.beschluss 4 4 true = .angenommen ∧
    WrLSRG.Landessanitaetsrat.beschluss 4 4 false = .abgelehnt := by
  constructor <;> rfl

end AustrianLawLean.Fragen.SanitaetsratWien
