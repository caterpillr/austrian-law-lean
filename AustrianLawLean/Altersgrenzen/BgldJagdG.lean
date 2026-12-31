import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BgldJagdG.Jagdpruefung

/-!
# Übersicht „Altersgrenzen“: Jagdprüfung im Burgenland (§ 63 Abs 1 Bgld. JagdG 2017)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Jagdprüfung im Burgenland ab 16 (§ 63 Bgld. JagdG 2017) | `bgld_jagdpruefung_ab_sechzehn`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BgldJagdG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | bgldJagdpruefung
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .bgldJagdpruefung => 16

def beginn : Zeile → Beginn
  | .bgldJagdpruefung => .geburtstag

def thema : Zeile → Thema
  | .bgldJagdpruefung => .freizeit

/-- § 63 Abs 1 Z 1: Unter dem Alter der Zeile gibt es keine Zulassung. -/
theorem bgld_jagdpruefung_ab_sechzehn (b : BgldJagdG.Jagdkarte.Bewerber) (n : BgldJagdG.Jagdpruefung.Nachweise)
    (h : b.lebensjahre < alter .bgldJagdpruefung) : BgldJagdG.Jagdpruefung.zulassung b n = .nein :=
  BgldJagdG.Jagdpruefung.zulassung_unter_sechzehn_nein b n h

end AustrianLawLean.Altersgrenzen.BgldJagdG
