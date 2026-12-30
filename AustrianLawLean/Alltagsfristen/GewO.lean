import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GewO.Erloeschen80
import AustrianLawLean.GewO.Genehmigungspflicht74

/-!
# Fristen aus der Gewerbeordnung für die Übersicht (§§ 80 Abs 1 und 376 Z 73 GewO)

Zeilen der Fristen-Seite zur Betriebsanlage: Anzeige einer langen Betriebsunterbrechung und Überprüfung alter Ladestationen, PV-Anlagen und Speicher. Das Ende der zweiten Frist ist wegen eines
Verweisfehlers offen (`Genehmigungspflicht74.bestandsgeraet_frist_je_lesart`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Betriebsunterbrechung und alte Geräte (§§ 80, 376 Z 73 GewO) | `gewo_unterbrechung_ein_monat`, `gewo_altgeraete_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GewO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Betriebsunterbrechung von voraussichtlich mehr als einem Jahr (§ 80 Abs 1 Satz 3). -/
  | unterbrechungAnzeigen
  /-- Überprüfung von Bestandsgeräten (§ 376 Z 73). -/
  | altgeraetePruefen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .unterbrechungAnzeigen => .monate 1
  | .altgeraetePruefen => .monate 6

def beginn : Zeile → Beginn
  | .unterbrechungAnzeigen => .eintrittEreignis
  | .altgeraetePruefen => .wirksamkeitBestimmung

def frei : Zeile → Frei
  | .unterbrechungAnzeigen => .offen
  | .altgeraetePruefen => .offen

/-- Ein Monat nach Eintritt: am letzten Tag rechtzeitig, deutlich danach nicht. -/
theorem gewo_unterbrechung_ein_monat :
    dauer .unterbrechungAnzeigen = .monate 1 ∧
    AustrianLawLean.GewO.Erloeschen80.unterbrechungsanzeigeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 12⟩ ⟨2027, 2, 12⟩ = some .ja ∧
    AustrianLawLean.GewO.Erloeschen80.unterbrechungsanzeigeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 12⟩ ⟨2027, 3, 12⟩ = some .nein := by decide +kernel

/-- Sechs Monate, je Lesart bis 19. November 2026 oder bis 29. April 2027. -/
theorem gewo_altgeraete_frist :
    dauer .altgeraetePruefen = .monate 6 ∧
    AustrianLawLean.GewO.Genehmigungspflicht74.fristEnde376 AustrianLawLean.GewO.Genehmigungspflicht74.kundmachung382Abs122 = ⟨2026, 11, 19⟩ ∧
    AustrianLawLean.GewO.Genehmigungspflicht74.fristEnde376 AustrianLawLean.GewO.Genehmigungspflicht74.kundmachung382Abs123 = ⟨2027, 4, 29⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.GewO
