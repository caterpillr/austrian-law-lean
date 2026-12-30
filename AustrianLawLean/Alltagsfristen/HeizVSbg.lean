import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgHeizV.Ueberpruefungen

/-!
# Fristen der Salzburger Heizungsanlagen-Verordnung für die Übersicht (§§ 25, 26, 29 Abs 3 HeizV 2010)

Die Zeilen der Fristen-Seite aus `SbgHeizV.Ueberpruefungen`: längstens acht Wochen ab der Feststellung; unter den
Voraussetzungen des § 29 Abs 3 für Anlagen unter 100 kW länger. Ob das Ende an einem freien Tag rückt, bleibt offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Sanierung und erste Überprüfung einer Heizung (§§ 25, 29 Abs 3 Salzburger HeizV 2010) | `heizvsbg_frist_sanierung`, `heizvsbg_frist_erstpruefung`

namespace AustrianLawLean.Alltagsfristen.HeizVSbg

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgHeizV.Ueberpruefungen

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Sanierung nach Feststellung einer Grenzwertüberschreitung (§ 29 Abs 3 erster Satz). -/
  | sanierungHeizung
  /-- Erste Überprüfung nach der Inbetriebnahme (§ 25 Abs 1, § 26 Abs 1 Z 1). -/
  | erstpruefungHeizung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .sanierungHeizung => .wochen 8
  | .erstpruefungHeizung => .wochen 4

def beginn : Zeile → Beginn
  | .sanierungHeizung => .eintrittEreignis
  | .erstpruefungHeizung => .inbetriebnahmeAnlage

def frei : Zeile → Frei
  | .sanierungHeizung => .offen
  | .erstpruefungHeizung => .offen

/-- Ohne Verlängerung enden die acht Wochen ab 1. Oktober 2026 am 26. November; der 27. ist zu spät. -/
theorem heizvsbg_frist_sanierung :
    dauer .sanierungHeizung = .wochen 8 ∧
    sanierungRechtzeitig { musterMangel with nichtDurchWartung := false } ⟨2026, 10, 1⟩ ⟨2026, 11, 26⟩ = ja ∧
    sanierungRechtzeitig { musterMangel with nichtDurchWartung := false } ⟨2026, 10, 1⟩ ⟨2026, 11, 27⟩ = nein := by
  decide +kernel

/-- Inbetriebnahme am 4. Mai 2026: bis 1. Juni, der 2. Juni ist zu spät. -/
theorem heizvsbg_frist_erstpruefung :
    dauer .erstpruefungHeizung = .wochen 4 ∧
    erstmaligRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ = ja ∧ erstmaligRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 2⟩ = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.HeizVSbg
