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
    **Antwort:** Ja (§ 3 Abs 2 Z 1 Tiermehl-Gesetz in dieser Fassung). Seit 1. Mai 2004 ist die Frage offen (Anpassungsverordnung 2004). Schweine sind keine Wiederkäuer; das Modell nimmt die
    Bedingungen als festgestellt an. Sind sie nicht erfüllt, gilt das Verbot (Nein). Das Verbot selbst gilt nur für Nutztiere zur Nahrungsmittelproduktion. -/
theorem frage_schwein_fischmehl :
    ergebnis .grundfassung (fischmehlSchwein .ja) = .ausgenommen ∧
    ergebnis .grundfassung (fischmehlSchwein .nein) = .verboten ∧
    ergebnis .anpassung2004 (fischmehlSchwein .ja) = .offen := by
  exact ⟨rfl, rfl, rfl⟩

/-- **Frage:** Durfte ich Fischmehl an Rinder verfüttern, auch wenn alle Bedingungen erfüllt waren (Fassung 2001 bis 2002)?
    **Antwort:** Nein. § 3 Abs 2 Z 1 nennt nur „andere Tiere als Wiederkäuer“; für Rinder ist die Ausnahme nicht da. -/
theorem frage_rind_fischmehl : ergebnis .grundfassung (fischmehlRind .ja) = .verboten := by
  rfl

/-- **Frage:** Was kostet es höchstens, Tiermehl an Nutztiere zu verfüttern, wenn die Tat nach dem 1. Jänner 2002 begangen wurde?
    **Antwort:** Bis zu 4 360 Euro (§ 8 Z 1, Verwaltungsübertretung, Bezirksverwaltungsbehörde). Für Taten davor antwortet das Modell
    nicht: die frühere Fassung des § 8 ist nicht gelesen. -/
theorem frage_strafe_verfuettern :
    strafeAm ⟨2002, 1, 1⟩ .verfuettern = some 436000 ∧ strafeAm ⟨2001, 12, 31⟩ .verfuettern = none := by
  decide

/-- **Frage:** Gilt die Ausnahme für Milch an Nutztiere noch seit dem 1. Mai 2004?
    **Antwort:** Offen. Die Anpassungsverordnung 2004 streicht die Ausnahmen des alten § 3 Abs 2; ob Milch danach überhaupt unter die
    neuen Begriffe fällt, entscheidet das Modell nicht. In der Fassung bis 31. März 2002 war Milch ausgenommen (Ausgang „ausgenommen“). -/
theorem frage_milch_2004 :
    ergebnis .anpassung2002 { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .milch, bedingungen := .offen } = .ausgenommen ∧ ergebnis .anpassung2004 { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .milch, bedingungen := .offen } = .offen := by
  constructor <;> rfl

end AustrianLawLean.Fragen.TiermehlG
