import AustrianLawLean.AerzteG.Kammerzugehoerigkeit
import AustrianLawLean.AerzteG.Aerzteliste
import AustrianLawLean.AerzteG.Ausbildungsverfahren
import AustrianLawLean.AerzteG.Verschwiegenheit
import AustrianLawLean.AerzteG.UebergangAusbildung
import AustrianLawLean.AerzteG.UebergangBerechtigungen

/-!
# Meldepflichten nach dem Ärztegesetz 1998 für die Übersicht

Die Zeilen der Seite „Meldepflichten“ zu § 13a Abs 3 (`NOR40260689`), § 29 Abs 1 (`NOR40225251`), § 54 Abs 4 bis 6 (`NOR40217871`), § 68 Abs 3 (`NOR40165465`), § 235 Abs 4 (`NOR40260714`)
und § 254b Abs 1 (`NOR40279721`) Ärztegesetz 1998. Abgerufen am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Meldung der Ausbildung binnen einem Monat (§ 13a Abs 3 ÄrzteG), Änderungen binnen einer Woche (§ 29), Anzeige bei Verdacht (§ 54), Meldung bei der Ärztekammer (§ 68 Abs 3), Umstrukturierung oder Standortverlegung (§ 235 Abs 4), Hausapotheke (§ 254b Abs 1) | `aerzte_meldung_ausbildung`, `aerzteg_zeile_aenderungen`, `aerzteg_zeile_anzeige`, `aerzteg_zeile_kammer`, `aerzteg_zeile_standort`, `aerzteg_zeile_hausapotheke`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.AerzteG

open AustrianLawLean.AerzteG.Ausbildungsverfahren

/-- Beginn am 10. März 2027: Am 9. April ist die Meldung rechtzeitig, am 10. Mai nicht mehr. -/
theorem aerzte_meldung_ausbildung :
    meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ = .nein := by
  decide +kernel

/-- Namensänderung am 10. März 2027: Am 17. März ist die Meldung rechtzeitig, am 18. März nicht mehr. -/
theorem aerzteg_zeile_aenderungen :
    AustrianLawLean.AerzteG.Aerzteliste.meldepflichtig .namensaenderung = true ∧
    AustrianLawLean.AerzteG.Aerzteliste.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 17⟩ = .ja ∧
    AustrianLawLean.AerzteG.Aerzteliste.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 18⟩ = .nein := by
  decide +kernel

/-- Ohne jede Ausnahme besteht beim Verdacht einer Kindesmisshandlung die Anzeigepflicht, ohne Verdacht nicht. -/
theorem aerzteg_zeile_anzeige :
    AustrianLawLean.AerzteG.Verschwiegenheit.anzeige
      (AustrianLawLean.AerzteG.Verschwiegenheit.ohneAusnahme (some .kinderJugendliche)) = .pflicht ∧
    AustrianLawLean.AerzteG.Verschwiegenheit.anzeige
      (AustrianLawLean.AerzteG.Verschwiegenheit.ohneAusnahme none) = .keinVerdacht := by
  decide

/-- Bestätigung am 10. März 2027 erhalten: Am 7. April ist die Meldung bei der Kammer rechtzeitig, am 8. April nicht mehr. -/
theorem aerzteg_zeile_kammer :
    AustrianLawLean.AerzteG.Kammerzugehoerigkeit.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 7⟩ = .ja ∧
    AustrianLawLean.AerzteG.Kammerzugehoerigkeit.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 8⟩ = .nein := by
  decide +kernel

/-- Nach der alten Ausbildung anerkannte Stätte umstrukturiert oder Lehrpraxis verlegt: Bekanntgabe ja, bei anderen
    Änderungen sagt § 235 Abs 4 nichts. -/
theorem aerzteg_zeile_standort :
    AustrianLawLean.AerzteG.UebergangAusbildung.aenderungBekanntzugeben .umstrukturierung = .ja ∧
    AustrianLawLean.AerzteG.UebergangAusbildung.aenderungBekanntzugeben .standortverlegung = .ja ∧
    AustrianLawLean.AerzteG.UebergangAusbildung.aenderungBekanntzugeben .andere = .offen := by
  decide

/-- Hausapotheke am 1. Juli 2026: Am 30. Juni 2027 ist die Meldung rechtzeitig, am 1. Juli nicht mehr. -/
theorem aerzteg_zeile_hausapotheke :
    AustrianLawLean.AerzteG.UebergangBerechtigungen.hausapothekeZuMelden true true = true ∧
    AustrianLawLean.AerzteG.UebergangBerechtigungen.hausapothekenMeldungRechtzeitig ⟨2027, 6, 30⟩ = .ja ∧
    AustrianLawLean.AerzteG.UebergangBerechtigungen.hausapothekenMeldungRechtzeitig ⟨2027, 7, 1⟩ = .nein := by
  decide

end AustrianLawLean.Meldepflichten.AerzteG
