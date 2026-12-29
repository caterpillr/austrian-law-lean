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

/-- **Frage:** Durften Sie in Österreich Fischmehl an Schweine verfüttern, wenn Sie die Vorgaben der EU-Entscheidung 2001/9/EG eingehalten
haben (11. Juli 2001 bis 31. März 2002)?
    **Antwort:** Ja. Fischmehl an Tiere, die keine Wiederkäuer sind, war damals unter diesen Vorgaben erlaubt (§ 3 Abs 2 Z 1 Tiermehl-Gesetz).
Ohne die Vorgaben galt das Verbot. -/
theorem frage_schwein_fischmehl :
    ergebnisAm ⟨2002, 2, 1⟩ (fischmehlSchwein .ja) = some .ausgenommen ∧
    ergebnisAm ⟨2002, 2, 1⟩ (fischmehlSchwein .nein) = some .verboten := by
  exact ⟨rfl, rfl⟩

/-- **Frage:** Durften Sie in Österreich Fischmehl an Rinder verfüttern, wenn alle Vorgaben erfüllt waren (11. Juli 2001 bis 31. März 2002)?
    **Antwort:** Nein. Die Ausnahme für Fischmehl galt nur für andere Tiere als Wiederkäuer, und Rinder sind Wiederkäuer (§ 3 Abs 2 Z 1
Tiermehl-Gesetz). -/
theorem frage_rind_fischmehl : ergebnisAm ⟨2002, 2, 1⟩ (fischmehlRind .ja) = some .verboten := by
  rfl

/-- **Frage:** Drohte Ihnen in Österreich für das Verfüttern von Tiermehl entgegen dem Verbot im Februar 2002 eine Geldstrafe bis zu 4 360 Euro?
    **Antwort:** Ja, bis zu 4 360 Euro, wenn die Tat nicht gerichtlich strafbar war (§ 8 Z 1 Tiermehl-Gesetz). Zuständig war die
Bezirksverwaltungsbehörde. -/
theorem frage_strafe_verfuettern :
    strafeAm ⟨2002, 2, 1⟩ .verfuettern .nein .ja = .verwaltungsuebertretung 436000 := by
  decide

/-- **Frage:** Ist es in Österreich seit dem 1. Mai 2004 verboten, Milch an Rinder zu verfüttern?
    **Antwort:** Das ist nicht geklärt. Das Tiermehl-Gesetz verbietet tierische Proteine für Wiederkäuer, macht aber eine Ausnahme, soweit
das EU-Recht eine vorsieht. Ob es für Milch eine gibt, sagt nur das EU-Recht. Bis 30. April 2004 war Milch ausdrücklich erlaubt. -/
theorem frage_milch_2004 :
    ergebnisAm ⟨2004, 4, 1⟩ { nutztierNahrung := true, wiederkaeuer := true, vtp2001 := true, vtp2002 := true, vtp2004 := true, ausnahme := .milch, bedingungen := .offen, euAusnahme := .offen } = some .ausgenommen ∧
    ergebnisAm ⟨2026, 12, 29⟩ { nutztierNahrung := true, wiederkaeuer := true, vtp2001 := true, vtp2002 := true, vtp2004 := true, ausnahme := .milch, bedingungen := .offen, euAusnahme := .offen } = some .offen := by
  constructor <;> rfl

/-- **Frage:** Konnte Ihnen in Österreich wegen Verfütterung eine Strafe drohen, wenn die Verordnung, die sie verbot, erst danach
kundgemacht wurde?
    **Antwort:** Nein, wenn die Tat nach der früheren Fassung erlaubt war: Strafbar ist nur, was schon vor der Tat mit Strafe bedroht war (§ 1
Abs 1 VStG). Am Tag der Kundmachung selbst ist das nicht geklärt. -/
theorem frage_strafe_rueckwirkung :
    strafeAm ⟨2004, 6, 1⟩ .verfuettern .nein .nein = .keineStrafeVorKundmachung ∧
    strafeAm ⟨2004, 7, 21⟩ .verfuettern .nein .nein = .offen := by
  decide

end AustrianLawLean.Fragen.TiermehlG
