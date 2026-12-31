import AustrianLawLean.MMHmG.Anerkennung
import AustrianLawLean.MusThG.Anerkennung
import AustrianLawLean.SanG.Anerkennung
import AustrianLawLean.SanG.Pflichten

/-!
# Übersicht „Meldepflichten“: Anzeigepflicht der Sanitäter und Änderungen im Anerkennungsverfahren

Zeilen der Seite `site/beitraege/meldepflichten/SanG.md`, gebunden an `SanG.Pflichten` und die Anerkennungsmodule.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Sanitäter (§§ 5a, 18 SanG, § 10 MMHmG, § 14a MusThG) | `sang_anzeige_kind_zeile`, `anerkennung_aenderung_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.SanG

/-- § 5a Abs 1 Z 2: bei begründetem Verdacht an einem Kind ohne Ausnahme besteht die Pflicht; ohne Fall der Z 1 bis 3 nicht. -/
theorem sang_anzeige_kind_zeile :
    AustrianLawLean.SanG.Pflichten.anzeigepflicht ⟨2027, 1, 1⟩ AustrianLawLean.SanG.Pflichten.beispielKind = some .pflicht ∧
    AustrianLawLean.SanG.Pflichten.anzeigepflicht ⟨2027, 1, 1⟩
      { AustrianLawLean.SanG.Pflichten.beispielKind with kinderJugendliche := false } = some .keinePflicht := by decide

/-- Eine Änderung von Wohnsitz oder Zustellungsbevollmächtigtem ist in allen drei Verfahren zu melden. -/
theorem anerkennung_aenderung_zeile :
    AustrianLawLean.SanG.Anerkennung.aenderungMelden ⟨2027, 1, 1⟩ true = some true ∧
    AustrianLawLean.MMHmG.Anerkennung.aenderungMelden ⟨2027, 1, 1⟩ true = some true ∧
    AustrianLawLean.MusThG.Anerkennung.aenderungMelden ⟨2027, 1, 1⟩ true = some true ∧
    AustrianLawLean.SanG.Anerkennung.aenderungMelden ⟨2027, 1, 1⟩ false = some false := by decide

end AustrianLawLean.Meldepflichten.SanG
