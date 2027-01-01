import AustrianLawLean.KrntGTG.Teilung

/-!
# Fristen der Kärntner Grundstücksteilung für die Übersicht (§ 1 Abs 6 und § 3a Abs 1 K-GTG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Durchführung einer genehmigten Teilung im Grundbuch binnen drei Jahren und Rückübereignung abgetretener Flächen (§§ 1, 3a K-GTG) | `krnt_teilung_durchfuehren`, `krnt_grundabtretung_zurueck`

namespace AustrianLawLean.Alltagsfristen.KrntGTG

open AustrianLawLean AustrianLawLean.KrntGTG

/-- Genehmigung rechtskräftig am 1. März 2027: Die Grundbuchsdurchführung am 1. März 2030 ist rechtzeitig, am 20. März 2030 ist die
Genehmigung erloschen. -/
theorem krnt_teilung_durchfuehren :
    erloeschenGrundbuchW ⟨2027, 3, 1⟩ ⟨2030, 6, 1⟩ (some ⟨2030, 3, 1⟩) = .nein ∧
    erloeschenGrundbuchW ⟨2027, 3, 1⟩ ⟨2030, 6, 1⟩ (some ⟨2030, 3, 20⟩) = .ja := by
  decide +kernel

/-- Rechtskraft 1. März 2027, nicht begonnen: fünf Jahre Durchführungsfrist, danach fünf Jahre für das Begehren (bis 1. März 2037). -/
theorem krnt_grundabtretung_zurueck :
    rueckuebereignungW false ⟨2027, 3, 1⟩ ⟨2032, 2, 1⟩ 0 = .nein ∧
    rueckuebereignungW false ⟨2027, 3, 1⟩ ⟨2032, 6, 1⟩ 0 = .ja ∧
    rueckuebereignungW false ⟨2027, 3, 1⟩ ⟨2038, 1, 1⟩ 0 = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KrntGTG
