import AustrianLawLean.WeinG.Meldungen
import AustrianLawLean.WeinG.Lese

/-!
# Meldepflichten aus dem Weingesetz 2009 für die Übersicht (§§ 12 Abs 3 und 4, 29 Abs 1 bis 3 WeinG 2009)

Die Zeilen der Seite „Meldepflichten“ zum Weinbau: Ernte- und Erzeugungsmeldung, Bestandsmeldung, Meldung der Lager, Absichtsmeldung am Lesetag und Verständigung vor der Lese mit Traubenvollerntern.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Ernte- und Bestandsmeldung im Weinbau (§ 29 WeinG 2009) und Meldungen vor der Lese von Prädikatswein (§ 12) | `weinG_erntemeldung`, `weinG_bestandsmeldung`, `weinG_lagermeldung`, `weinG_absichtsmeldung`, `weinG_vollernter`

namespace AustrianLawLean.Meldepflichten.WeinG

/-- § 29 Abs 1 Satz 2 WeinG 2009: über 3 000 Liter bis 15. Dezember; am 16. Dezember 2026 ist es zu spät. -/
theorem weinG_erntemeldung :
    AustrianLawLean.WeinG.Meldungen.erzeugungsmeldungMitFrist 3001 = true ∧
    AustrianLawLean.WeinG.Meldungen.erzeugungsmeldungMitFrist 3000 = false ∧
    AustrianLawLean.WeinG.Meldungen.ausgangMitFrist 3001 ⟨2026, 12, 1⟩ (AustrianLawLean.WeinG.Meldungen.ernteFrist 2026) ⟨2026, 12, 16⟩ = .verspaetet := by decide

/-- § 29 Abs 2 Satz 2 WeinG 2009: Bestandsmeldung bis 15. August (2027 ein Sonntag und Feiertag). -/
theorem weinG_bestandsmeldung :
    AustrianLawLean.WeinG.Meldungen.ausgangMitFrist 3001 ⟨2027, 1, 1⟩ (AustrianLawLean.WeinG.Meldungen.bestandFrist 2027) ⟨2027, 8, 13⟩ = .rechtzeitig ∧
    AustrianLawLean.WeinG.Meldungen.ausgangMitFrist 3001 ⟨2027, 1, 1⟩ (AustrianLawLean.WeinG.Meldungen.bestandFrist 2027) ⟨2027, 8, 17⟩ = .verspaetet := by decide

/-- § 29 Abs 3 WeinG 2009: Auch wer nichts gewonnen, aber mehr als 3 000 Liter lagert oder zugebucht hat, meldet bis
    15. August; die Geldstrafe nach § 61 Abs 1 Z 4 erfasst Abs 3 nicht. -/
theorem weinG_lagermeldung :
    AustrianLawLean.WeinG.Meldungen.ausgangAbs3 0 3001 0 ⟨2027, 1, 1⟩ (AustrianLawLean.WeinG.Meldungen.bestandFrist 2027) ⟨2027, 8, 13⟩ = .rechtzeitig ∧
    AustrianLawLean.WeinG.Meldungen.ausgangAbs3 0 0 3001 ⟨2027, 1, 1⟩ (AustrianLawLean.WeinG.Meldungen.bestandFrist 2027) ⟨2027, 8, 17⟩ = .verspaetet ∧
    AustrianLawLean.WeinG.Meldungen.strafeZ4 .abs3 .verspaetet .nein = .nichtNachZ4 := by decide

/-- § 12 Abs 3 WeinG 2009: Absichtsmeldung am Lesetag bis 9 Uhr, nur für geplanten Prädikatswein. -/
theorem weinG_absichtsmeldung :
    AustrianLawLean.WeinG.Lese.absichtsmeldung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 540 none = .rechtzeitig ∧
    AustrianLawLean.WeinG.Lese.absichtsmeldung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 541 none = .nichtFristgerecht ∧
    AustrianLawLean.WeinG.Lese.absichtsmeldung false ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 541 none = .keinePflicht := by decide +kernel

/-- § 12 Abs 4 WeinG 2009: Lese mit Traubenvollerntern vor 9 Uhr: Verständigung am Vortag bis 19 Uhr. -/
theorem weinG_vollernter :
    AustrianLawLean.WeinG.Lese.vollernterMeldung true ⟨2026, 9, 2⟩ ⟨2026, 9, 1⟩ true 500 1140 = .rechtzeitig ∧
    AustrianLawLean.WeinG.Lese.vollernterMeldung true ⟨2026, 9, 2⟩ ⟨2026, 9, 1⟩ true 500 1141 = .nichtFristgerecht ∧
    AustrianLawLean.WeinG.Lese.vollernterMeldung true ⟨2026, 9, 2⟩ ⟨2026, 9, 1⟩ true 540 1141 = .keinePflicht := by decide +kernel

end AustrianLawLean.Meldepflichten.WeinG
