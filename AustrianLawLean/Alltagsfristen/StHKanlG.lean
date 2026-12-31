import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkHKanlG.Ueberpruefung

/-!
# Fristen bei Heizungen in der Steiermark für die Übersicht (§ 20 Abs 1 und § 23 Abs 1 StHKanlG 2021)

Die Zeilen der Fristen-Seite: die Erstüberprüfung binnen vier Wochen nach der Erstinbetriebnahme und die Obergrenze der Frist, die
im Prüfprotokoll für die Mängelbehebung gesetzt wird. Deren Ende wird nicht gerechnet. Fällt der letzte Tag der vier Wochen auf
einen freien Tag, ist offen, ob die Frist weiterrückt.

## Geltungsbeginn

§ 23 StHKanlG 2021 (`LST40023406`) gilt in dieser Fassung seit 21. März 2019; modelliert sind § 20 und § 23 ab 8. Oktober 2021.
Für frühere Tage sagen die Zeilen nichts.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Steiermark, Erstüberprüfung und Mängelfrist bei Heizungen (§§ 20, 23 StHKanlG) | `stmk_maengelfrist_acht_wochen`, `stmk_erstpruefung_vier_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StHKanlG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erstüberprüfung (§ 20 Abs 1). -/
  | heizungErstpruefung
  /-- Mängel beheben (§ 23 Abs 1). -/
  | heizungMaengel
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .heizungErstpruefung => .wochen 4
  | .heizungMaengel => .wochen 8

def beginn : Zeile → Beginn
  | .heizungErstpruefung => .inbetriebnahmeAnlage
  | .heizungMaengel => .behebungsfristBeginn

def frei : Zeile → Frei
  | .heizungErstpruefung => .offen
  | .heizungMaengel => .nichtErfasst

/-- Höchstens acht Wochen; bei Gefahr im Verzug oder überschrittenen Grenzwerten einer mittelgroßen Anlage nennt das Gesetz
keine Zahl. -/
theorem stmk_maengelfrist_acht_wochen :
    dauer .heizungMaengel = .wochen 8 ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.mangelfristHoechstWochen false false = some 8 ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.mangelfristHoechstWochen true false = none ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.mangelfristHoechstWochen false true = none := by
  decide

/-- Vier Wochen ab Erstinbetriebnahme am 1. März 2027: rechtzeitig bis 29. März (Ostermontag), am 30. offen, ab dem 31. zu spät. -/
theorem stmk_erstpruefung_vier_wochen :
    dauer .heizungErstpruefung = .wochen 4 ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
    AustrianLawLean.StmkHKanlG.Ueberpruefung.erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StHKanlG
