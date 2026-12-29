import AustrianLawLean.TiermehlG.Verfuetterung
import AustrianLawLean.TiermehlG.Strafen

/-!
# Fragen: Verfüttern tierischer Proteine (Tiermehl-Gesetz)

Beispielfragen an die Module `TiermehlG.Verfuetterung`, `TiermehlG.Strafen` und `TiermehlG.Geltung`. Die Antworten gelten im Modell,
Fassung des RIS vom 29. Dezember 2026 mit den Anpassungsverordnungen 2002 und 2004 (siehe `TiermehlG.Geltung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TiermehlG

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.TiermehlG.Verfuetterung AustrianLawLean.TiermehlG.Strafen
open AustrianLawLean.TiermehlG.Geltung

/-- **Frage:** Durfte ich Fischmehl an Schweine verfüttern, wenn die Bedingungen der Entscheidung 2001/9/EG eingehalten waren (Fassung vom 11. Juli 2001 bis 31. März 2002)?
    **Antwort:** Ja (§ 3 Abs 2 Z 1 Tiermehl-Gesetz in dieser Fassung). Seit 1. Mai 2004 hängt die Antwort an den Ausnahmen des EU-Rechts, die nicht modelliert sind. Schweine sind keine Wiederkäuer; das Modell nimmt die
    Bedingungen als festgestellt an. Sind sie nicht erfüllt, gilt das Verbot (Nein). Das Verbot selbst gilt nur für Nutztiere zur Nahrungsmittelproduktion. -/
theorem frage_schwein_fischmehl :
    ergebnis .grundfassung (fischmehlSchwein .ja) = .ausgenommen ∧
    ergebnis .grundfassung (fischmehlSchwein .nein) = .verboten ∧
    ergebnis .anpassung2004 (fischmehlSchwein .offen) = .offen := by
  exact ⟨rfl, rfl, rfl⟩

/-- **Frage:** Durfte ich Fischmehl an Rinder verfüttern, auch wenn alle Bedingungen erfüllt waren (Fassung vom 11. Juli 2001 bis 31. März 2002)?
    **Antwort:** Nein. § 3 Abs 2 Z 1 nennt nur „andere Tiere als Wiederkäuer“; für Rinder ist die Ausnahme nicht da. -/
theorem frage_rind_fischmehl : ergebnis .grundfassung (fischmehlRind .ja) = .verboten := by
  rfl

/-- **Frage:** Drohte für das Verfüttern von Tiermehl entgegen § 3 im Februar 2002 eine Geldstrafe bis zu 4 360 Euro?
    **Antwort:** Ja (§ 8 Z 1, Verwaltungsübertretung, Bezirksverwaltungsbehörde), sofern die Tat nicht gerichtlich strafbar ist. Für Taten
    vor dem 1. Jänner 2002 antwortet das Modell nicht: Die frühere Fassung des § 8 ist nicht gelesen. -/
theorem frage_strafe_verfuettern :
    strafeAm ⟨2002, 2, 1⟩ .verfuettern = some 436000 ∧ strafeAm ⟨2001, 12, 31⟩ .verfuettern = none := by
  decide

/-- **Frage:** Ist es seit dem 1. Mai 2004 verboten, Milch an Rinder zu verfüttern?
    **Antwort:** Offen. Satz 2 des neuen § 3 Abs 1 erfasst tierische Proteine für Wiederkäuer dem Wortlaut nach, aber § 3 Abs 2 nimmt aus, was
    das EU-Recht ausnimmt, und das ist nicht modelliert. Bis 30. April 2004 war Milch nach § 3 Abs 2 Z 4 ausgenommen. -/
theorem frage_milch_2004 :
    ergebnis .anpassung2002 { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .milch, bedingungen := .offen } = .ausgenommen ∧ ergebnis .anpassung2004 { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .milch, bedingungen := .offen } = .offen := by
  constructor <;> rfl

end AustrianLawLean.Fragen.TiermehlG
