import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.ASVG.Kinderzuschuss262

/-!
# Übersicht „Altersgrenzen“: ASVG, Paket 10

Zeile der Seite `site/beitraege/altersgrenzen/ASVG-10.md`. Sie ist an `ASVG.Kinderzuschuss262.anspruch` gebunden.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.ASVG10

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | pensionsKinderzuschussMitGrund
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .pensionsKinderzuschussMitGrund => 18

def beginn : Zeile → Beginn
  | .pensionsKinderzuschussMitGrund => .umGeburtstag

def thema : Zeile → Thema
  | .pensionsKinderzuschussMitGrund => .geldPension

/-- § 262 Abs 1 Satz 3: Am Tag, an dem das 18. Lebensjahr voll ist, gibt es den Zuschuss ohne Grund nicht mehr, mit Ausbildung nur auf
    Antrag. -/
theorem asvg_pensionszuschuss_wirkt_ab :
    ASVG.Kinderzuschuss262.anspruch .alterspension
      (ASVG.Kindeseigenschaft.ohneGrund (alter .pensionsKinderzuschussMitGrund - 1)) false nein = ja ∧
    ASVG.Kinderzuschuss262.anspruch .alterspension
      (ASVG.Kindeseigenschaft.ohneGrund (alter .pensionsKinderzuschussMitGrund)) true nein = nein ∧
    ASVG.Kinderzuschuss262.anspruch .alterspension
      (ASVG.Kindeseigenschaft.lernend (alter .pensionsKinderzuschussMitGrund)) false nein = nein ∧
    ASVG.Kinderzuschuss262.anspruch .alterspension
      (ASVG.Kindeseigenschaft.lernend (alter .pensionsKinderzuschussMitGrund)) true nein = ja := by decide

end AustrianLawLean.Altersgrenzen.ASVG10
