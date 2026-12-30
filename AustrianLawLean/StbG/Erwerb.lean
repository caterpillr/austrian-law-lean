import AustrianLawLean.StbG.Verleihung
import AustrianLawLean.Grundlagen.Datum

/-!
# Staatsbürgerschaft: Erwerb außerhalb der Verleihung nach Aufenthaltsjahren (§§ 7, 10a, 16, 17, 57, 58c StbG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0; bis zum 1. Jänner 2030 keine weitere kundgemachte Fassung, Gesetzesnummer `10005579`. StbG 1985 § 7 (`NOR40154227`),
§ 10a (`NOR40193317`), § 16 (`NOR40278076`), § 17 (`NOR40154206`), § 57 (`NOR40154285`), § 58c (`NOR40243224`).

Zitate:
* **§ 7 Abs 1 StbG:** „Kinder erwerben die Staatsbürgerschaft mit dem Zeitpunkt der Geburt, wenn in diesem Zeitpunkt“ die Mutter Staatsbürgerin ist (Z 1) oder
  der Vater Staatsbürger ist und Vater nach § 144 Abs 1 ABGB (Ehemann, Anerkenntnis, gerichtliche Feststellung) ist (Z 2 bis 4).
* **§ 57 Abs 1 und 2 StbG:** Erwerb durch Anzeige, wer „zumindest in den letzten 15 Jahren von einer österreichischen Behörde fälschlich als Staatsbürger
  behandelt wurde und dies nicht zu vertreten hat“; „Die Anzeige ist binnen sechs Monaten ab Kenntnis der fälschlichen Behandlung gemäß Abs. 1 einzubringen.“
* **§ 58c Abs 5 StbG:** „Die Abs. 3 und 4 gelten nicht, wenn der Fremde die Staatsbürgerschaft nicht mehr besitzt, weil er eine fremde Staatsangehörigkeit erworben
  hat (§ 27), es sei denn, der Fremde wusste zum Zeitpunkt des Erwerbs der fremden Staatsangehörigkeit nicht, dass er im Besitz der Staatsbürgerschaft ist. Die Abs. 3 und 4 gelten weiters nicht, wenn der Fremde die Staatsbürgerschaft nach §§ 32 bis 34 oder 37 verloren hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen

Ob die Verfolgung vorlag und ob eine Behandlung zu vertreten ist, sind Eingaben. Die übrigen Voraussetzungen (§ 10 Abs 1 Z 2 bis 6 und 8, Abs 2) sind nicht Teil dieser Funktionen.

## Nicht modelliert

Geburt im Ausland mit sonstiger Staatenlosigkeit (§ 7 Abs 3), Legitimation (§ 7a), Fundkinder (§ 8), Regeln für Geburten vor dem 1. September 1983, §§ 13, 14 und 59, Anzeige nach § 64a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 10a Abs 3, 16, 17, 57, 58c StbG | `falschbehandlung_frist`, `ausschluss58c_bei_wissen`

set_option autoImplicit false

namespace AustrianLawLean.StbG.Erwerb

open Grundlagen
open Grundlagen.Datum

/-! ## Nicht modellierte Bestimmungen

@nicht-modelliert 10005579/p10a/abs1: Nachweise selbst, in `StbG.Verleihung.nachweiseErfuellt`.
@nicht-modelliert 10005579/p10a/abs2: Ausnahmen, als Parameter `ausnahme` in `StbG.Verleihung`.
@nicht-modelliert 10005579/p10a/abs4: Ersatz des Deutschnachweises, Teil des Nachweises.
@nicht-modelliert 10005579/p10a/abs4a: Ersatz des Prüfungsnachweises, Teil des Nachweises.
@nicht-modelliert 10005579/p10a/abs5: Prüfung durch die Landesregierung, Verfahren.
@nicht-modelliert 10005579/p10a/abs6: Verordnungsermächtigung.
@nicht-modelliert 10005579/p10a/abs7: Vorbereitung und Verfahren.
@nicht-modelliert 10005579/p16/abs2: Sonderfall der Erstreckung, nicht gefragt.
@nicht-modelliert 10005579/p17/abs1a: Sonderfall der Erstreckung auf Kinder.
@nicht-modelliert 10005579/p17/abs2: Sonderfall der Erstreckung auf Kinder.
@nicht-modelliert 10005579/p17/abs4: Sonderfall der Erstreckung.
@nicht-modelliert 10005579/p57/abs1: Voraussetzungen der Anzeige, Wertungen.
@nicht-modelliert 10005579/p57/abs4: Wirkung der Anzeige.
@nicht-modelliert 10005579/p57/abs5: Erstreckung.
@nicht-modelliert 10005579/p58c/abs1: Personenkreis, Tatsachen.
@nicht-modelliert 10005579/p58c/abs1a: Personenkreis, Tatsachen.
@nicht-modelliert 10005579/p58c/abs2: Personenkreis, Tatsachen.
@nicht-modelliert 10005579/p58c/abs3: Anzeige der Nachkommen, Tatsachen.
@nicht-modelliert 10005579/p58c/abs4: Anzeige, Tatsachen.
@nicht-modelliert 10005579/p58c/abs6: Verfahren.
@nicht-modelliert 10005579/p58c/abs7: Verfahren.
@nicht-modelliert 10005579/p58c/abs8: Verfahren.
@nicht-modelliert 10005579/p58c/abs9: Verfahren.
@nicht-modelliert 10005579/p58c/abs10: Verfahren.
@nicht-modelliert 10005579/p7/abs2: Geburt nach dem Tod eines Elternteils, Sonderfall.
@nicht-modelliert 10005579/p7/abs3: Erwerb im Ausland bei sonst eintretender Staatenlosigkeit, nur im Text. -/

/-- § 7 Abs 1: Erwerb mit der Geburt. `mutter` und `vaterStaatsbuerger` meinen den Zeitpunkt der Geburt; `vaterNachAbgb` heißt: Er ist Vater nach § 144
    Abs 1 ABGB (Ehe, Anerkenntnis oder gerichtliche Feststellung).
    @key 10005579/p7/abs1/z1
    @key 10005579/p7/abs1/z2 -/
def abstammung (mutter vaterStaatsbuerger vaterNachAbgb : Bool) : Bool := mutter || (vaterStaatsbuerger && vaterNachAbgb)

/-- § 57 Abs 1 und 3: die nötige Zahl von Jahren fälschlicher Behandlung; wer Grundwehr-, Ausbildungs- oder ordentlichen Zivildienst geleistet hat, braucht
    keine.
    @key 10005579/p57/abs3 -/
def falschbehandlungJahre (dienstGeleistet : Bool) : Nat := if dienstGeleistet then 0 else 15

/-- § 57 Abs 2: letzter Tag der Sechsmonatsfrist ab Kenntnis (ohne Verschiebung am Wochenende, § 33 AVG ist nicht geprüft; wer den Tag nutzt, ist auf der
    sicheren Seite).
    @key 10005579/p57/abs2 -/
def anzeigeBis (kenntnis : Datum) : Datum := plusMonate kenntnis 6

/-- § 58c Abs 5: Sperrt die eigene frühere Staatsbürgerschaft der Nachkommen den Weg nach Abs 3 und 4? `verlustDurch27` heißt: durch Erwerb einer fremden
    Staatsangehörigkeit verloren; `wusste`: beim Erwerb wusste er, dass er sie hatte; `entziehungOderVerzicht`: §§ 32 bis 34 oder 37.
    @key 10005579/p58c/abs5/satz1
    @key 10005579/p58c/abs5/satz2 -/
def gesperrt58c (verlustDurch27 wusste entziehungOderVerzicht : Bool) : Bool := (verlustDurch27 && wusste) || entziehungOderVerzicht

/-- § 10a Abs 3: Bei Minderjährigen im Pflichtschulalter gelten die Nachweise als erbracht.
    `primarschule`: besucht oder im vorigen Semester besucht; `sekundarschule` mit positivem Deutsch.
    @key 10005579/p10a/abs3/z1
    @key 10005579/p10a/abs3/z2 -/
def schuelerNachweise (minderjaehrig primarschule sekundarschule deutschPositiv : Bool) : Bool :=
  minderjaehrig && (primarschule || (sekundarschule && deutschPositiv))

/-- § 16 Abs 1: Erstreckung auf den Ehegatten im gemeinsamen Haushalt: sechs Jahre Aufenthalt, Niederlassung, Flüchtlingseigenschaft oder Lichtbildausweis,
    Lebensgemeinschaft nicht aufgehoben, keine Fremdheit durch Entziehung (§§ 32, 33), Ehe seit fünf Jahren. Die §§ 10 Abs 1 Z 2 bis 8, Abs 2 und 3 sind
    zusätzlich nötig.
    @key 10005579/p16/abs1/satz1 -/
def erstreckungEhegatte (haushalt : Bool) (aufenthaltMonate : Nat) (statusNachAbs1Z2 aufgehoben entzogen : Bool) (eheJahre : Nat) : Bool :=
  haushalt && 72 ≤ aufenthaltMonate && statusNachAbs1Z2 && !aufgehoben && !entzogen && 5 ≤ eheJahre

/-- § 17 Abs 1 und 3: Erstreckung auf Kinder: minderjährig (bei erheblicher Behinderung entfällt das), ledig, nicht durch Entziehung Fremde; dazu § 16 Abs 1
    Z 2 (Status).
    @key 10005579/p17/abs1/satz1
    @key 10005579/p17/abs3/satz1 -/
def erstreckungKind (minderjaehrig erheblichBehindertMitSorge ledig entzogen statusNachAbs1Z2 : Bool) : Bool :=
  (minderjaehrig || erheblichBehindertMitSorge) && ledig && !entzogen && statusNachAbs1Z2

/-- **Befund:** Wer Grundwehrdienst oder ordentlichen Zivildienst geleistet hat, braucht für die Anzeige keine 15 Jahre; die Anzeigefrist ist sechs Monate. -/
theorem falschbehandlung_frist :
    falschbehandlungJahre false = 15 ∧ falschbehandlungJahre true = 0 ∧ anzeigeBis ⟨2027, 1, 15⟩ = ⟨2027, 7, 15⟩ := by decide

/-- **Befund:** Nachkommen, die selbst wissentlich durch Erwerb einer fremden Staatsangehörigkeit verloren haben, scheiden aus; wer nichts wusste, nicht. -/
theorem ausschluss58c_bei_wissen : gesperrt58c true true false = true ∧ gesperrt58c true false false = false := by decide

example : abstammung true false false = true ∧ abstammung false true true = true ∧ abstammung false true false = false ∧
    abstammung false false true = false ∧ gesperrt58c false true false = false ∧ gesperrt58c false false true = true := by decide

example : schuelerNachweise true true false false = true ∧ schuelerNachweise true false true true = true ∧
    schuelerNachweise true false true false = false ∧ schuelerNachweise false true true true = false := by decide

example : erstreckungEhegatte true 72 true false false 5 = true ∧ erstreckungEhegatte false 72 true false false 5 = false ∧
    erstreckungEhegatte true 71 true false false 5 = false ∧ erstreckungEhegatte true 72 false false false 5 = false ∧
    erstreckungEhegatte true 72 true true false 5 = false ∧ erstreckungEhegatte true 72 true false true 5 = false ∧
    erstreckungEhegatte true 72 true false false 4 = false := by decide

example : erstreckungKind true false true false true = true ∧ erstreckungKind false true true false true = true ∧
    erstreckungKind false false true false true = false ∧ erstreckungKind true false false false true = false ∧
    erstreckungKind true false true true true = false ∧ erstreckungKind true false true false false = false := by decide

end AustrianLawLean.StbG.Erwerb
