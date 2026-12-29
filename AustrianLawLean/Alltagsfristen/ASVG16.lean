import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.Entscheidungsfristen368
import AustrianLawLean.ASVG.Verwaltungsverfahren410

/-!
# Fristen aus dem ASVG für die Übersicht (§§ 367a, 414 ASVG)

Die Zeilen der Fristen-Seite zum Widerspruch gegen den Bescheid über die Kontoerstgutschrift und zum Senatsantrag beim Bundesverwaltungsgericht.
Dauer und Stichtage kommen aus `ASVG.Entscheidungsfristen368` und `ASVG.Verwaltungsverfahren410`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Widerspruch zur Kontoerstgutschrift binnen drei Monaten, Senatsantrag binnen vier Wochen (§§ 367a, 414 ASVG) | `asvg_widerspruch_und_senat_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.ASVG16

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Widerspruch gegen den Bescheid über die Kontoerstgutschrift (§ 367a Abs 1). -/
  | widerspruchKontoerstgutschrift
  /-- Antrag auf Entscheidung durch einen Senat (§ 414 Abs 2). -/
  | senatsantrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .widerspruchKontoerstgutschrift => .monate 3
  | .senatsantrag => .wochen 4

def beginn : Zeile → Beginn
  | .widerspruchKontoerstgutschrift => .zustellung
  | .senatsantrag => .zustellung

def frei : Zeile → Frei
  | .widerspruchKontoerstgutschrift => .auchHeiligabend
  | .senatsantrag => .auchHeiligabend

/-- Zustellung am 24. September 2027: Die drei Monate enden rechnerisch am 24. Dezember, also am 27.; der Senatsantrag vier Wochen nach der
    Zustellung der Beschwerde, am Tag danach nicht mehr. -/
theorem asvg_widerspruch_und_senat_uebersicht :
    dauer .widerspruchKontoerstgutschrift = .monate 3 ∧ dauer .senatsantrag = .wochen 4 ∧
    AustrianLawLean.ASVG.Entscheidungsfristen368.widerspruchGueltig ⟨true, true, true, true⟩ ⟨2027, 9, 24⟩ ⟨2027, 12, 27⟩ = some true ∧
    AustrianLawLean.ASVG.Entscheidungsfristen368.widerspruchGueltig ⟨true, true, true, true⟩ ⟨2027, 9, 24⟩ ⟨2027, 12, 28⟩ = some false ∧
    AustrianLawLean.ASVG.Verwaltungsverfahren410.senatsantragRechtzeitig false (some ⟨2027, 3, 1⟩) ⟨2027, 3, 30⟩ = ja ∧
    AustrianLawLean.ASVG.Verwaltungsverfahren410.senatsantragRechtzeitig false (some ⟨2027, 3, 1⟩) ⟨2027, 3, 31⟩ = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG16
