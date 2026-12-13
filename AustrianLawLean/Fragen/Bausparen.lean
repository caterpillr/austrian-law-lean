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
/-- **Frage:** Als Verbraucher habe ich einen Bausparvertrag. Die Bausparkasse muss den Einlagenzinssatz nach dem im Vertrag
    angeführten Maßstab senken, wenn der Maßstab fällt, muss ihn aber bei steigendem Maßstab nicht erhöhen. Ist die Klausel nach
    § 7 Abs 3 BSpG für mich verbindlich?
    **Antwort:** Nein, ohne verpflichtend vorgesehene Erhöhung ist die Klausel für einen Verbraucher nach § 7 Abs 3 BSpG nicht
    verbindlich, auch wenn der Maßstab sachlich gerechtfertigt und von der Bausparkasse unabhängig ist (das zeigt dieser Fall;
    für jede Klausel ohne verpflichtende Erhöhung gilt es nach `ohne_erhoehung_nein`). -/
theorem frage_nur_senken : abs3 (muster true .ja .ja false true) = .nein := by decide

open BSpG.Zinsen in
/-- **Frage:** Die Klausel in meinem Bausparvertrag koppelt den Einlagenzinssatz an einen Maßstab im Vertrag, der sachlich
    gerechtfertigt ist, und sieht bei dessen Änderung eine verpflichtende Erhöhung und Herabsetzung vor. Ob die Änderungen des
    Maßstabes vom Willen der Bausparkasse unabhängig sind, ist nicht entschieden. Ist die Klausel für mich als Verbraucher nach
    § 7 Abs 3 BSpG verbindlich?
    **Antwort:** Offen, das Modell entscheidet die Wertung der Unabhängigkeit nicht; die übrigen Voraussetzungen sind erfüllt. -/
theorem frage_massstab_unabhaengig : abs3 (muster true .ja .offen true true) = .offen := by decide

open BSpG.Sicherstellung in
/-- **Frage:** Eine Wohnung hat den Verkehrswert 300 000 Euro. Darf die Bausparkasse ein Pfandrecht für ein Darlehen von
    240 000 Euro einverleiben, und für 240 000,01 Euro?
    **Antwort:** Ja für 240 000 Euro (genau 80 vH des Verkehrswertes), Nein für 240 000,01 Euro (§ 10 Abs 1 BSpG). -/
theorem frage_beleihung :
    beleihungErlaubt 24000000 30000000 = true ∧ beleihungErlaubt 24000001 30000000 = false := by decide

end AustrianLawLean.Fragen.Bausparen
