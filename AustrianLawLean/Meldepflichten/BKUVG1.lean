import AustrianLawLean.BKUVG.Meldungen

/-!
# Meldepflichten aus dem Beamten-Kranken- und Unfallversicherungsgesetz für die Übersicht (§§ 11, 15 B-KUVG)

Die Zeilen der Seite „Meldepflichten“: An- und Abmeldung durch den Dienstgeber und Meldung der Leistungsempfänger.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: An- und Abmeldung bei der BVAEB (§ 11 Abs 1 B-KUVG), Meldung der Leistungsempfänger (§ 15 B-KUVG) | `bkuvg_anmeldung_dienstgeber`, `bkuvg_meldung_leistungsempfaenger`

namespace AustrianLawLean.Meldepflichten.BKUVG1

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 11 Abs 1: Anmeldung vor Arbeitsantritt, Abmeldung binnen sieben Tagen. -/
theorem bkuvg_anmeldung_dienstgeber :
    AustrianLawLean.BKUVG.Meldungen.anmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ false = true ∧
    AustrianLawLean.BKUVG.Meldungen.anmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ true = false ∧
    AustrianLawLean.BKUVG.Meldungen.abmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = nein := by decide +kernel

/-- § 15: Leistungsempfänger melden binnen zwei Wochen. -/
theorem bkuvg_meldung_leistungsempfaenger :
    AustrianLawLean.BKUVG.Meldungen.leistungsempfaengerRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = ja ∧
    AustrianLawLean.BKUVG.Meldungen.leistungsempfaengerRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = nein := by decide +kernel

end AustrianLawLean.Meldepflichten.BKUVG1
