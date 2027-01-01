import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BSVG.Verfahren

/-!
# Fristen aus dem BSVG für die Übersicht (§ 182 Z 6)

Zeile der Fristen-Seite zum Bescheid nach einer Aufrechnung von Kostenbeteiligungen auf die Pension. Dauer und Fristende
stammen aus `BSVG.Verfahren`, das dort das Jahresende nach § 33 Abs 2 AVG verschiebt; ob das für diese Frist gilt, ist eine
Lesart, die Zeile nennt die freien Tage daher als offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bescheid nach Aufrechnung (§ 182 Z 6 BSVG) | `bsvg10_fristen_aufrechnung`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BSVG10

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bescheid über die Aufrechnung verlangen (§ 182 Z 6). -/
  | bsvgAufrechnungBescheidVerlangen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bsvgAufrechnungBescheidVerlangen => .jahre 1

def beginn : Zeile → Beginn
  | .bsvgAufrechnungBescheidVerlangen => .verstaendigungEntscheidung

def frei : Zeile → Frei
  | .bsvgAufrechnungBescheidVerlangen => .offen

open AustrianLawLean.BSVG in
/-- Die Frist am letzten Tag und danach, in der gerechneten Lesart mit Verschiebung vom Samstag auf den Montag. -/
theorem bsvg10_fristen_aufrechnung :
    Verfahren.bescheidAntragBis ⟨2027, 6, 10⟩ = ⟨2028, 6, 12⟩ ∧
    Verfahren.bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 10⟩)
      (some ⟨2028, 6, 12⟩) = false ∧
    Verfahren.bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 10⟩)
      (some ⟨2028, 6, 13⟩) = true := by decide +kernel

end AustrianLawLean.Alltagsfristen.BSVG10
