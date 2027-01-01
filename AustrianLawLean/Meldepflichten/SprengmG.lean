import AustrianLawLean.SprengmG.Fristen

/-!
# Meldepflichten nach dem Sprengmittelgesetz 2010 für die Übersicht (§§ 6, 7, 8)

Die Zeilen der Seite „Meldepflichten“: Sprengmittel im Nachlass, herrenlose Sprengmittel und Verlust oder Diebstahl.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Sprengmittel im Nachlass, Fund, Verlust (§§ 6, 7, 8 SprengmG) | `sprengm_uebersicht_nachlass`, `sprengm_uebersicht_fund`, `sprengm_uebersicht_verlust`

namespace AustrianLawLean.Meldepflichten.SprengmG

open AustrianLawLean.SprengmG.Fristen

/-- § 6 Abs 1: Wer Sprengmittel aus einem Nachlass in Obhut hat und nicht unverzüglich anzeigt, verletzt die Pflicht; ohne
    Obhut besteht keine. -/
theorem sprengm_uebersicht_nachlass :
    nachlassAnzeige .ja .ja .nein = .verletzt ∧ nachlassAnzeige .ja .ja .ja = .erfuellt ∧
    nachlassAnzeige .ja .nein .nein = .keinePflicht := by decide

/-- § 8 Abs 1: Wer herrenlose Sprengmittel wahrnimmt, verständigt unverzüglich. -/
theorem sprengm_uebersicht_fund :
    fundVerstaendigung .ja .ja .nein = .verletzt ∧ fundVerstaendigung .ja .ja .ja = .erfuellt ∧
    fundVerstaendigung .ja .nein .nein = .keinePflicht := by decide

/-- § 7: Der Besitzer meldet Verlust oder Diebstahl unverzüglich. -/
theorem sprengm_uebersicht_verlust :
    verlustMeldung .ja .ja .nein = .verletzt ∧ verlustMeldung .ja .ja .ja = .erfuellt ∧
    verlustMeldung .nein .ja .nein = .keinePflicht := by decide

end AustrianLawLean.Meldepflichten.SprengmG
