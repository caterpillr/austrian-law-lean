import AustrianLawLean.WeinG.Meldungen

/-!
# Meldepflichten aus dem Weingesetz 2009 für die Übersicht (§ 29 Abs 1 bis 3 WeinG 2009)

Die Zeilen der Seite „Meldepflichten“ zum Weinbau: Ernte- und Erzeugungsmeldung, Bestandsmeldung und Meldung der Lager.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Ernte- und Bestandsmeldung im Weinbau (§ 29 WeinG 2009) | `weinG_erntemeldung`, `weinG_bestandsmeldung`, `weinG_lagermeldung`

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

end AustrianLawLean.Meldepflichten.WeinG
