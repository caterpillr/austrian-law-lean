import AustrianLawLean.VBG.Krankenpflege

/-!
# Vertragsbedienstete des Gesundheits- und Krankenpflegedienstes, Entlohnungsschema gk (§§ 63a bis 63e VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 63a (`NOR40265684`), § 63b (`NOR40265685`), § 63c (`NOR40265686`), § 63d (`NOR40274554`), § 63e (`NOR40274555`).

Personenkreis: Vertragsbedienstete des Bundes im Gesundheits- und Krankenpflegedienst (Schema gk). Beamtinnen und Beamte, Landes- und Gemeindebedienstete fallen nicht darunter.
Wer aus dem Schema K in das Schema gk wechseln kann, regeln die Übergangsbestimmungen, die hier nicht modelliert sind.

Zitate:
* **§ 63a Abs 2 VBG:** „Dem Entlohnungsschema der Vertragsbediensteten des Gesundheits- und Krankenpflegedienstes (Entlohnungsschema gk) kann nur angehören, wer“ die Voraussetzungen
  nach dem GuKG oder dem Hebammengesetz erfüllt, „die betreffende Tätigkeit tatsächlich ausübt und“ „nicht nach § 61 Abs. 15 WG 2001 zur Ausübung einer Unteroffiziersfunktion herangezogen ist.“
* **§ 63d Abs 2 VBG:** „Die Verweildauer beträgt in den Entlohnungsstufen 1 bis 3 jeweils zwei Jahre, in den Entlohnungsstufen 4 bis 6 jeweils drei Jahre, in der Entlohnungsstufe 7 vier Jahre und in den Entlohnungsstufen 8 bis 11 jeweils fünf Jahre.“
* **§ 63e VBG:** „Auf Grund der mit der Tätigkeit im Bereich der Gesundheits- und Krankenpflege verbundenen besonderen Erschwernisse und Gefahren erhalten die der Verwendungsgruppen gk3 und gk4 zugeordneten Bediensteten anstelle der in den §§ 19a und 19b GehG vorgesehenen Nebengebühren eine Erschwernis- und Gefahrenzulage von monatlich 175,0 Euro.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: Justiz, Rechtssätze zu §§ 63a bis 63e (2. Jänner 2027); kein Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

* **§ 63e Wortlaut:** Die Zulage knüpft an die „Verwendungsgruppen gk3 und gk4“ an, obwohl gk3 und gk4 Entlohnungsgruppen sind (§ 63b). Gerechnet ist die Zuordnung zu den Entlohnungsgruppen gk3 und gk4.

## Annahmen

* Die Stufe folgt aus den Monaten, die in den Verweildauern seit Beginn in Stufe 1 zurückgelegt sind; die Anrechnung von Vordienstzeiten und Ausbildung ist nicht berücksichtigt. Nach Stufe 12 gibt es keine weitere.
* § 63e nennt keinen Anteil bei Teilzeit: Für nicht Vollbeschäftigte ist die Höhe offen.

## Nicht modelliert

* Die Berufsvoraussetzungen nach GuKG und Hebammengesetz sind Eingaben.
* Welche Nebengebühren der §§ 19a und 19b GehG ohne die Zulage bestünden.

@nicht-modelliert 10008115/p63b/t1/satz1: Die Ernennungserfordernisse nach § 231a Abs 1 Z 1 lit a und d und Anlage 1 BDG werden nicht geprüft; ob sie vorliegen, ist offen

Mutation: Die Überlebenden sind gleichwertig: Vertauschung der Argumente einer Konjunktion in `abschnittEinsGilt` und zwei Änderungen am Restzähler von
`stufeNachMonaten` (jede Verweildauer ist mindestens 24 Monate, ein Rest von 0 oder 1 reicht nie).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63a, 63b, 63c, 63d, 63e VBG (Entlohnungsschema gk) | `vbg_gk_verweildauer_summe`, `vbg_gk_spaltensummen`, `vbg_gk_zulage_nur_gk`

namespace AustrianLawLean.VBG.GesundheitsPflege

open Grundlagen
open Grundlagen.Wertung (Wertung)
open BDG.PostKrankenpflege
open Krankenpflege

/-! ## Anwendungsbereich (§ 63a) -/

/-- § 63a Abs 1 und 2: Kann die Person dem Schema gk angehören? Notwendig sind die Voraussetzungen nach GuKG oder Hebammengesetz, die tatsächliche Ausübung und keine
    Heranziehung zur Unteroffiziersfunktion; sind alle erfüllt, folgt daraus allein noch nichts.
    @key p63a/abs1 @key p63a/abs2/satz1 @key p63a/abs2/z1/satz1 @key p63a/abs2/z1/lita @key p63a/abs2/z1/litb @key p63a/abs2/s1 @key p63a/abs2/z2 @key p63a/abs2/z3 -/
def gkMoeglich (voraussetzungenGukgOderHebG uebtAus unteroffiziersFunktion : Bool) : Wertung :=
  if voraussetzungenGukgOderHebG && uebtAus && !unteroffiziersFunktion then .offen else .nein

example : gkMoeglich true true false = .offen ∧ gkMoeglich false true false = .nein ∧ gkMoeglich true false false = .nein ∧ gkMoeglich true true true = .nein := by decide

/-- § 63a Abs 3: Abschnitt I gilt, soweit der Abschnitt Va nichts anderes bestimmt; nicht anzuwenden sind die ausdrücklich auf I oder II bezogenen Bestimmungen.
    @key p63a/abs3/satz1 @key p63a/abs3/satz2 -/
def abschnittEinsGilt (abschnittBestimmtAnderes beziehtSichAusdruecklichAufIoderII : Bool) : Bool :=
  Krankenpflege.abschnittEinsGilt abschnittBestimmtAnderes beziehtSichAusdruecklichAufIoderII

example : abschnittEinsGilt false false = true ∧ abschnittEinsGilt false true = false := by decide

/-! ## Gruppen und Verwendungsbezeichnungen (§§ 63b, 63c) -/

/-- Die Entlohnungsgruppen gk3 und gk4. -/
inductive GkGruppe where
  | gk3
  | gk4
  deriving DecidableEq, Repr

/-- § 63b Satz 2: Der Verwendungsgruppe K 3 entspricht gk3, der K 4 gk4.
    @key p63b/t1/satz2 -/
def entsprechendeKGruppe : GkGruppe → KGruppeVb
  | .gk3 => .k3
  | .gk4 => .k4

/-- § 63c: Verwendungsbezeichnung; K 3 und K 4 des § 231c Abs 1 BDG, bei Leitung einer Schule für Gesundheits- und Krankenpflege „Direktorin“ oder „Direktor“.
    @key p63c/abs1 @key p63c/abs2 -/
def verwendungsbezeichnung (g : GkGruppe) (bda : Nat) (leitungGukSchule : Bool) : String :=
  Krankenpflege.verwendungsbezeichnung (entsprechendeKGruppe g) bda leitungGukSchule

example : verwendungsbezeichnung .gk3 198 false = "Oberkontrollor" ∧ verwendungsbezeichnung .gk4 341 false = "Fachinspektor" ∧
    verwendungsbezeichnung .gk4 342 true = "Direktorin oder Direktor" := by decide

/-! ## Monatsentgelt und Verweildauer (§ 63d) -/

/-- § 63d Abs 1: Das Monatsentgelt der vollbeschäftigten Vertragsbediensteten des Schemas gk in Cent je Stufe 1 bis 12. Beträge aus dem RIS-Text vom 1. 1. 2027.
    @key p63d/abs1 -/
def monatsentgeltTabelle : GkGruppe → List Nat
  | .gk3 => [469010, 480370, 491710, 503060, 514400, 525760, 537100, 548450, 548450, 559800, 559800, 571150]
  | .gk4 => [368410, 380060, 391710, 403390, 415040, 415040, 415040, 426710, 426710, 438360, 438360, 450030]

/-- § 63d Abs 1: Das Monatsentgelt in Cent in der Stufe `stufe` (ab 1); `none` für Stufe 0 oder über 12. -/
def monatsentgelt (g : GkGruppe) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (monatsentgeltTabelle g)[stufe - 1]?

/-- Befund: Die Spaltensummen stimmen mit einer getrennten Auslesung im RIS überein. -/
theorem vbg_gk_spaltensummen : (monatsentgeltTabelle .gk3).sum = 6309060 ∧ (monatsentgeltTabelle .gk4).sum = 4968860 := by decide

example : monatsentgelt .gk3 0 = none ∧ monatsentgelt .gk3 1 = some 469010 ∧ monatsentgelt .gk4 12 = some 450030 ∧ monatsentgelt .gk4 13 = none := by decide

/-- § 63d Abs 2: Die Verweildauer in der Stufe in Monaten; Stufe 12 (und was nicht vorkommt) hat keine.
    @key p63d/abs2 -/
def verweildauerMonate : Nat → Option Nat
  | 1 | 2 | 3 => some 24
  | 4 | 5 | 6 => some 36
  | 7 => some 48
  | 8 | 9 | 10 | 11 => some 60
  | _ => none

/-- Die Stufe nach `monate` Monaten seit Beginn in Stufe 1, ohne Anrechnungen: Die Verweildauern werden nacheinander abgezogen.
    @key p63d/abs2 -/
def stufeNachMonaten (monate : Nat) : Nat :=
  ([24, 24, 24, 36, 36, 36, 48, 60, 60, 60, 60].foldl
    (fun (st : Nat × Nat) d => if decide (d ≤ st.2) && decide (st.2 ≠ 0) then (st.1 + 1, st.2 - d) else (st.1, 0))
    (1, monate)).1

/-- Befund: Bis zur höchsten Stufe 12 vergehen 39 Jahre (468 Monate); ein Monat weniger reicht nicht. -/
theorem vbg_gk_verweildauer_summe : stufeNachMonaten 468 = 12 ∧ stufeNachMonaten 467 = 11 ∧ stufeNachMonaten 2000 = 12 := by decide

example : stufeNachMonaten 0 = 1 ∧ stufeNachMonaten 23 = 1 ∧ stufeNachMonaten 24 = 2 ∧ stufeNachMonaten 71 = 3 ∧ stufeNachMonaten 72 = 4 ∧
    stufeNachMonaten 179 = 6 ∧ stufeNachMonaten 180 = 7 ∧ stufeNachMonaten 227 = 7 ∧ stufeNachMonaten 228 = 8 ∧ verweildauerMonate 3 = some 24 ∧
    verweildauerMonate 4 = some 36 ∧ verweildauerMonate 7 = some 48 ∧ verweildauerMonate 11 = some 60 ∧ verweildauerMonate 12 = none ∧
    verweildauerMonate 0 = none := by decide

/-! ## Erschwernis- und Gefahrenzulage (§ 63e) -/

/-- § 63e: Monatliche Erschwernis- und Gefahrenzulage in Cent; sie steht anstelle der Nebengebühren der §§ 19a und 19b GehG (nicht gerechnet). `gruppe = none`: nicht in gk3 oder gk4, die Bestimmung gilt nicht (`none`). Nicht vollbeschäftigt: Höhe offen (`none`).
    @key p63e/t1 -/
def zulage (gruppe : Option GkGruppe) (vollbeschaeftigt : Bool) : Option Nat :=
  if gruppe.isSome && vollbeschaeftigt then some 17500 else none

/-- Befund: Wer nicht gk3 oder gk4 zugeordnet ist, erhält die Zulage nicht nach dieser Bestimmung; mit Zuordnung gibt es sie nur bei Vollbeschäftigung. -/
theorem vbg_gk_zulage_nur_gk :
    zulage none true = none ∧
    zulage (some .gk3) true = some 17500 ∧ zulage (some .gk4) false = none := by decide

end AustrianLawLean.VBG.GesundheitsPflege
