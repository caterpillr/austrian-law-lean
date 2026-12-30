import AustrianLawLean.SbgHeizV.Errichtung

/-!
# Meldung einer Heizung in Salzburg für die Übersicht (§ 12 Abs 2 HeizV 2010)

Errichtung, Austausch (auch wesentlicher Teile) und Stilllegung sind binnen vier Wochen der Überwachungsstelle zu melden (§ 12 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: neue, ausgetauschte oder stillgelegte Heizung in Salzburg (§ 12 Abs 2 HeizV 2010) | `heizvsbg_meldung_anlage`

namespace AustrianLawLean.Meldepflichten.HeizVSbg

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Errichtung, Austausch und Stilllegung sind binnen vier Wochen der Überwachungsstelle zu melden (§ 12 Abs 2). -/
theorem heizvsbg_meldung_anlage :
    AustrianLawLean.SbgHeizV.Errichtung.meldungRechtzeitig ⟨2027, 9, 6⟩ ⟨2027, 10, 4⟩ = ja ∧ AustrianLawLean.SbgHeizV.Errichtung.meldungRechtzeitig ⟨2027, 9, 6⟩ ⟨2027, 10, 5⟩ = nein := by decide +kernel

end AustrianLawLean.Meldepflichten.HeizVSbg
