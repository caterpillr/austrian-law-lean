import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnJG.Verwertung

/-!
# Fristen der Jagdpacht in Kärnten für die Übersicht (§§ 16, 22, 23, 32, 33, 35 K-JG)

Fünf Zeilen der Fristen-Seite: Einwendungen gegen die freihändige Verpachtung und Beschwerde gegen die Abrechnung (je zwei
Wochen), Vorlage des Pachtvertrags (8 Tage), Erlag der Kaution bei der Gemeindejagd (2 Wochen) und halbjährige Kündigung zum
Jahresende. Fällt das Ende auf einen freien Tag, führt die Seite die Verschiebung als nicht sicher.

## Geltungsbeginn

§§ 23, 32, 33 und 35 K-JG in der Fassung seit 18. März 2025 (§ 33 `LKT40020191`, § 35 `LKT40020192`), § 16 seit 1. März 2018,
§ 22 seit 6. Mai 2000. Die Zeile nennt die Dauer dieser Fassung; den Tag prüfen die Funktionen in `KtnJG.Pacht` und `KtnJG.Verwertung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Jagdpacht (§§ 16, 22, 23, 32, 33, 35 K-JG) | `ktnjg_fristen_zwei_wochen`, `ktnjg_fristen_vertrag_kaution_kuendigung`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.KtnJG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einwendungen der Eigentümer (§ 33 Abs 5). -/
  | jagdEinwendungen
  /-- Beschwerde gegen die Abrechnung (§ 35 Abs 3). -/
  | jagdAbrechnung
  /-- Pachtvertrag vorlegen (§ 16 Abs 3), nicht bei Gemeindejagden. -/
  | jagdPachtvertrag
  /-- Kaution bei der Gemeindejagd erlegen (§ 32 Abs 1). -/
  | jagdKaution
  /-- Halbjährige Kündigung zum Ende des Pachtjahres (§§ 22, 23). -/
  | jagdKuendigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .jagdEinwendungen | .jagdAbrechnung | .jagdKaution => .wochen 2
  | .jagdPachtvertrag => .tage 8
  | .jagdKuendigung => .monate 6

def beginn : Zeile → Beginn
  | .jagdEinwendungen | .jagdAbrechnung => .kundmachungGemeindeamt
  | .jagdPachtvertrag => .vertragsabschluss
  | .jagdKaution => .erteilungGenehmigung
  | .jagdKuendigung => .rueckwaertsPachtende

def frei : Zeile → Frei
  | .jagdEinwendungen | .jagdAbrechnung | .jagdPachtvertrag | .jagdKaution | .jagdKuendigung => .offen

/-- Ab der Kundmachung am Montag, 1. März 2027: Der 15. März ist rechtzeitig, der 16. März nicht. -/
theorem ktnjg_fristen_zwei_wochen :
    dauer .jagdEinwendungen = .wochen 2 ∧ dauer .jagdAbrechnung = .wochen 2 ∧
    AustrianLawLean.KtnJG.Verwertung.einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.KtnJG.Verwertung.einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    AustrianLawLean.KtnJG.Verwertung.beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.KtnJG.Verwertung.beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

/-- Vertrag am 1. März 2027: Vorlage bis 9. März. Genehmigung am 2. März: Kaution bis 16. März. Kündigung zum Jahresende 2027:
Zugang bis 30. Juni. -/
theorem ktnjg_fristen_vertrag_kaution_kuendigung :
    dauer .jagdPachtvertrag = .tage 8 ∧ dauer .jagdKaution = .wochen 2 ∧ dauer .jagdKuendigung = .monate 6 ∧
    AustrianLawLean.KtnJG.Pacht.vorlageRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .ja ∧
    AustrianLawLean.KtnJG.Pacht.vorlageRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = some .nein ∧
    AustrianLawLean.KtnJG.Verwertung.kautionsEnde ⟨2027, 3, 2⟩ ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ = some ⟨2027, 3, 16⟩ ∧
    AustrianLawLean.KtnJG.Pacht.kuendigungRechtzeitig 2027 ⟨2027, 6, 30⟩ = .ja ∧
    AustrianLawLean.KtnJG.Pacht.kuendigungRechtzeitig 2027 ⟨2027, 7, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnJG
