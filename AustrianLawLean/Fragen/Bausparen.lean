import AustrianLawLean.BSpG.Begriffe
import AustrianLawLean.BSpG.Zinsen
import AustrianLawLean.BSpG.Sicherstellung

/-!
# Fragen: Bausparen

Beispielfragen an die Module `BSpG.Begriffe`, `BSpG.Zinsen` und `BSpG.Sicherstellung`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bausparen

/-! ## Bausparen -/

open BSpG.Begriffe in
/-- **Frage:** Ich möchte mit dem Bauspardarlehen eine berufliche Weiterbildung bezahlen. Nennt das Bausparkassengesetz das als
    Zweck?
    **Antwort:** Ja, Ausgaben für die berufliche Weiterbildung sind „Maßnahmen der Bildung“ (§ 1 Abs 4 BSpG); eine weitere
    Bedingung hat das Modell dafür nicht. -/
theorem frage_weiterbildung : erfasst ⟨.bildung, .offen⟩ = .ja := by decide

open BSpG.Begriffe in
/-- **Frage:** Ich will mit dem Darlehen eine Urlaubsreise bezahlen. Ist das ein Zweck nach § 1 Abs 3 bis 5 BSpG?
    **Antwort:** Nein, die Urlaubsreise kommt in § 1 Abs 3 bis 5 nicht vor; das Modell wertet das als „nicht erfasst“. Ob eine
    Bausparkasse in ihren Bedingungen anderes vorsieht, ist nicht geprüft. -/
theorem frage_urlaub : erfasst ⟨.sonstiges, .ja⟩ = .nein := by decide

open BSpG.Zinsen in
/-- **Frage:** Mein Bausparvertrag sagt, die Bausparkasse darf den Einlagenzinssatz nach unten anpassen, wenn der Maßstab im
    Vertrag fällt, aber bei steigendem Maßstab muss sie ihn nicht erhöhen. Hält diese Klausel § 7 Abs 3 BSpG ein?
    **Antwort:** Nein, ohne verpflichtende Erhöhung ist die Klausel für einen Verbraucher nach § 7 Abs 3 BSpG nicht verbindlich,
    gleichgültig ob der Maßstab sonst unbedenklich ist. -/
theorem frage_nur_senken : abs3 (muster true .ja .ja false true) = .nein := by decide

open BSpG.Zinsen in
/-- **Frage:** Die Klausel koppelt den Zinssatz an einen Maßstab im Vertrag und sieht Erhöhung und Herabsetzung vor. Ob der
    Maßstab von der Bausparkasse unabhängig ist, ist noch nicht entschieden. Wirkt die Klausel dann?
    **Antwort:** Offen, das Modell entscheidet die Wertung nicht; die übrigen Voraussetzungen sind erfüllt. -/
theorem frage_massstab_unabhaengig : abs3 (muster true .ja .offen true true) = .offen := by decide

open BSpG.Sicherstellung in
/-- **Frage:** Eine Wohnung hat den Verkehrswert 300 000 Euro. Darf die Bausparkasse ein Pfandrecht für ein Darlehen von
    240 000 Euro einverleiben, und für 240 000,01 Euro?
    **Antwort:** Ja für 240 000 Euro (genau 80 vH des Verkehrswertes), Nein für 240 000,01 Euro (§ 10 Abs 1 BSpG). -/
theorem frage_beleihung :
    beleihungErlaubt 24000000 30000000 = true ∧ beleihungErlaubt 24000001 30000000 = false := by decide

end AustrianLawLean.Fragen.Bausparen
