import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.GehG.Grundsaetze

/-!
# Fristen aus dem Gehaltsgesetz für die Übersicht (§§ 12 Abs 6, 13b)

Die Zeilen der Fristen-Seite für Beamtinnen und Beamte des Bundes: Vordienstzeiten mitteilen und belegen (`GehG.Gehaltsschema`) und Ansprüche
auf Leistungen geltend machen (`GehG.Grundsaetze.nichtVerjaehrt`). Bei der Verjährung bleibt nach einem freien Tag bis zum nächsten Werktag offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Vordienstzeiten (§ 12 Abs 6 GehG) und Verjährung (§ 13b GehG) | `gehg_uebersicht_vordienst`, `gehg_uebersicht_verjaehrung`

namespace AustrianLawLean.Alltagsfristen.GEHG1

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.GehG.Gehaltsschema (mitteilungRechtzeitig nachweisRechtzeitig)
open AustrianLawLean.GehG.Grundsaetze (nichtVerjaehrt)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Vordienstzeiten mitteilen (§ 12 Abs 6 Satz 1). -/
  | beamteVordienstMitteilen
  /-- Nachweis über die Vordienstzeit (§ 12 Abs 6 Satz 2). -/
  | beamteVordienstNachweis
  /-- Ansprüche auf Leistungen geltend machen (§ 13b Abs 1). -/
  | beamteAnsprueche
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamteVordienstMitteilen => .monate 3
  | .beamteVordienstNachweis => .jahre 1
  | .beamteAnsprueche => .jahre 3

def beginn : Zeile → Beginn
  | .beamteVordienstMitteilen => .belehrungVordienst
  | .beamteVordienstNachweis => .belehrungVordienst
  | .beamteAnsprueche => .leistungOderAufwand

def frei : Zeile → Frei
  | .beamteVordienstMitteilen => .auchHeiligabend
  | .beamteVordienstNachweis => .auchHeiligabend
  | .beamteAnsprueche => .offen

/-- Belehrung am 30. November 2026: Die drei Monate enden am 28. Februar 2027, einem Sonntag, also am 1. März; der Nachweis ist bis zum 30.
    November 2027 zu erbringen. -/
theorem gehg_uebersicht_vordienst :
    dauer .beamteVordienstMitteilen = .monate 3 ∧ dauer .beamteVordienstNachweis = .jahre 1 ∧
    mitteilungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = true ∧ mitteilungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = false ∧
    nachweisRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 11, 30⟩ = true ∧ nachweisRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 12, 1⟩ = false := by decide +kernel

/-- Leistung am 2. Jänner 2024: Am 2. Jänner 2027 (Samstag) ist der Anspruch noch nicht verjährt, der 4. Jänner bleibt offen, der 5. ist zu spät. -/
theorem gehg_uebersicht_verjaehrung :
    dauer .beamteAnsprueche = .jahre 3 ∧ nichtVerjaehrt ⟨2024, 1, 2⟩ ⟨2027, 1, 2⟩ .nein = .ja ∧
    nichtVerjaehrt ⟨2024, 1, 2⟩ ⟨2027, 1, 4⟩ .nein = .offen ∧ nichtVerjaehrt ⟨2024, 1, 2⟩ ⟨2027, 1, 5⟩ .nein = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.GEHG1
