import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VBG.Besoldungsdienstalter

/-!
# Fristen für Vertragsbedienstete des Bundes bei der Anrechnung von Vordienstzeiten (§ 26 VBG)

Die Zeilen der Fristen-Seite `site/beitraege/fristen/VBG-3.md`, gebunden an `VBG.Besoldungsdienstalter.vordienstzeitAnrechenbar` und
`fristGewahrtNachHinweis`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Vordienstzeiten beim Bund (§ 26 VBG) | `vbg_vordienst_mitteilung_drei_monate`, `vbg_vordienst_nachweis_ein_jahr`, `vbg_vordienst_klage_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.VBG3

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Vordienstzeiten mitteilen (§ 26 Abs 6 Satz 1). -/
  | vbgVordienstMitteilen
  /-- Vordienstzeit nachweisen (§ 26 Abs 6 Satz 2). -/
  | vbgVordienstNachweis
  /-- Nichtanrechnung bekämpfen (§ 26 Abs 6a). -/
  | vbgVordienstKlage
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vbgVordienstMitteilen => .monate 3
  | .vbgVordienstNachweis => .jahre 1
  | .vbgVordienstKlage => .monate 6

def beginn : Zeile → Beginn
  | .vbgVordienstMitteilen | .vbgVordienstNachweis => .belehrungVordienst
  | .vbgVordienstKlage => .zustellungMitteilung

def frei : Zeile → Frei
  | .vbgVordienstMitteilen | .vbgVordienstNachweis | .vbgVordienstKlage => .ohneHeiligabend

/-- Drei Monate ab der Belehrung: am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem vbg_vordienst_mitteilung_drei_monate :
    dauer .vbgVordienstMitteilen = .monate 3 ∧
    VBG.Besoldungsdienstalter.vordienstzeitAnrechenbar (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    VBG.Besoldungsdienstalter.vordienstzeitAnrechenbar (some ⟨2027, 3, 1⟩) ⟨2027, 6, 2⟩ ⟨2027, 6, 2⟩ = .nein := by decide +kernel

/-- Ein Jahr ab der Belehrung für den Nachweis. -/
theorem vbg_vordienst_nachweis_ein_jahr :
    dauer .vbgVordienstNachweis = .jahre 1 ∧
    VBG.Besoldungsdienstalter.vordienstzeitAnrechenbar (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    VBG.Besoldungsdienstalter.vordienstzeitAnrechenbar (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

/-- Sechs Monate ab der Mitteilung für die Klage, mit Hinweis. -/
theorem vbg_vordienst_klage_sechs_monate :
    dauer .vbgVordienstKlage = .monate 6 ∧
    VBG.Besoldungsdienstalter.fristGewahrtNachHinweis true ⟨2027, 3, 1⟩ none ⟨2027, 9, 1⟩ = .ja ∧
    VBG.Besoldungsdienstalter.fristGewahrtNachHinweis true ⟨2027, 3, 1⟩ none ⟨2027, 9, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.VBG3
