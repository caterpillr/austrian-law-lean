import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgHeizV.Ueberpruefungen

/-!
# Sanierungsfrist der Salzburger Heizungsanlagen-Verordnung für die Übersicht (§ 29 Abs 3 HeizV 2010)

Die Zeile der Fristen-Seite aus `SbgHeizV.Ueberpruefungen`: längstens acht Wochen ab der Feststellung; unter den
Voraussetzungen des § 29 Abs 3 für Anlagen unter 100 kW länger. Ob das Ende an einem freien Tag rückt, bleibt offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Sanierung nach einer Grenzwertüberschreitung (§ 29 Abs 3 Salzburger HeizV 2010) | `heizvsbg_frist_sanierung`

namespace AustrianLawLean.Alltagsfristen.HeizVSbg

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgHeizV.Ueberpruefungen

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Sanierung nach Feststellung einer Grenzwertüberschreitung (§ 29 Abs 3 erster Satz). -/
  | sanierungHeizung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .sanierungHeizung => .wochen 8

def beginn : Zeile → Beginn
  | .sanierungHeizung => .eintrittEreignis

def frei : Zeile → Frei
  | .sanierungHeizung => .offen

/-- Ohne Verlängerung enden die acht Wochen ab 1. Oktober 2026 am 26. November; der 27. ist zu spät. -/
theorem heizvsbg_frist_sanierung :
    dauer .sanierungHeizung = .wochen 8 ∧
    sanierungRechtzeitig { musterMangel with nichtDurchWartung := false } ⟨2026, 10, 1⟩ ⟨2026, 11, 26⟩ = ja ∧
    sanierungRechtzeitig { musterMangel with nichtDurchWartung := false } ⟨2026, 10, 1⟩ ⟨2026, 11, 27⟩ = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.HeizVSbg
