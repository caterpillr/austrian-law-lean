import AustrianLawLean.VBG.Universitaetsprofessoren

/-!
# Vertragsassistentinnen und -assistenten: Entgelt und Abfertigung (§§ 49q, 49r VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 49q (`NOR40274545`), § 49r (`NOR40047715`). Die Beträge des § 49q gelten in dieser Fassung seit 1. Juli 2026; für frühere Tage geben die
Betragsfunktionen keine Antwort.

Personenkreis: wie `VBG.Universitaetsassistenten`.

Zitate:
* **§ 49q Abs 1 Z 1 VBG:** „für Assistenten, die nicht von Z 2 oder 3 erfasst sind, a) 68 807,5 €, b) 82 256,6 €, wenn der Assistent Lehrveranstaltungen gemäß § 49n Abs. 3 im Ausmaß von durchschnittlich vier Semesterstunden abhält;“
* **§ 49q Abs 4 Satz 2 VBG:** „Wird der Assistent während eines Kalenderjahres teils im Klinischen, teils im nichtklinischen Bereich als Arzt verwendet, gebührt das Entgelt gemäß Abs. 1 Z 2 und 3 anteilig nach der Dauer der Verwendung im jeweiligen Bereich.“
* **§ 49q Abs 5 VBG:** „Hält der Assistent nur in einem Semester, nicht aber im Durchschnitt eines Studienjahres, Lehrveranstaltungen im Ausmaß von wenigstens vier Semesterstunden ab, gebührt das Bruttoentgelt gemäß lit. b des Abs. 1 Z 1 bis 3 anteilig für dieses Semester.“
* **§ 49r Abs 1 Satz 1 VBG:** „Bei Beendigung des Dienstverhältnisses durch Zeitablauf gebührt dem Assistenten abweichend von § 84 Abs. 2 Z 1 eine Abfertigung im Ausmaß von 40% des für ein volles Jahr gebührenden Bruttoentgelts, sofern er zu diesem Zeitpunkt wenigstens eine ununterbrochene vierjährige tatsächliche Verwendung in dieser Funktion aufweist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §49q“ und „§49r“ am 2. Jänner 2027: je ein Rechtssatz.
* **OGH RS0127096 (8 ObA 16/11b), zu § 49q Abs 1 Z 1:** Für lit a oder b zählt nur der Teil des Studienjahres, in dem nach der Dauer des
  Dienstverhältnisses eine Verwendung überhaupt in Betracht kommt (Eingabe: der Durchschnitt dieses Teils).
* **OGH RS0125131 (9 ObA 103/08z):** Bei Assistenten gilt über § 84 Abs 1 die alte Abfertigung, nicht § 35.

## Spannungen

* **§ 49q Abs 7, Wortlaut:** Der Absatz spricht vom Vorrückungsstichtag und von § 15a; die heutige Einstufung der Vertragsbediensteten rechnet mit
  dem Besoldungsdienstalter (§ 19).

## Befunde

* Nach Zeitablauf gibt es 40 % des Jahresbruttoentgelts erst ab vier Jahren Verwendung (`vbg_ass_abfertigung_erst_ab_vier_jahren`).

## Annahmen und Lesarten

* § 49q Abs 1 lit b setzt vier Semesterstunden voraus. Bei Teilbeschäftigten (Soll zwei, § 49n Abs 3) nennt der Text keine Anpassung:
  offen zwischen zwei und vier.
* § 49q Abs 5: ein Semester als halbes Jahr, also Mittel aus lit a und lit b.
* § 49q Abs 4 Satz 1: „anteilig“ mit beliebiger Einheit (Tage oder Monate).
* § 49r Abs 4 wie § 49k Abs 5.

## Nicht modelliert

Die Leistungsprämien und die Überstellung nach § 49q Abs 7.

@nicht-modelliert p49q/abs6/satz4: Leistungsprämien nach Ermessen („können“)
@nicht-modelliert p49q/abs7/satz1: Überstellung mit neu zu ermittelndem Vorrückungsstichtag; den Stichtag kennt die heutige Einstufung nach Besoldungsdienstalter nicht, das Entgelt nach der Überstellung rechnet das Modell nicht
@nicht-modelliert p49q/abs7/satz2: sinngemäße Anwendung des § 15a bei der Überstellung, nicht gerechnet

## Mutation

`tools/mutiere.py`: 96 Mutanten, 87 gültig, 86 getötet. Der Überlebende ist ein Musterwert über der Schwelle (49 statt 48 Monate).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49q, 49r VBG (Entgelt und Abfertigung der Vertragsassistenten), OGH RS0127096, RS0125131 | `vbg_ass_abfertigung_erst_ab_vier_jahren`

namespace AustrianLawLean.VBG.AssistentenEntgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.Universitaetslehrer
open AustrianLawLean.VBG.Universitaetsprofessoren (Abfertigungsfolge rueckzahlungProzent)

/-! ## Jahresentgelt (§ 49q) -/

/-- Beginn der geltenden Beträge. -/
def stand2026 : Datum := ⟨2026, 7, 1⟩

/-- Z 1 bis 3: welche Zeile gilt. -/
inductive Bereich where
  | uebrige
  | aerztlichNichtklinisch
  | klinisch
  deriving DecidableEq, Repr

/-- § 49q Abs 1 Z 1 bis 3: Z 2 nur ärztlich im nichtklinischen Bereich, Z 3 ärztlich oder zahnärztlich im Klinischen Bereich einer Medizinischen
    Universität, sonst Z 1.
    @key p49q/abs1/z1/satz1 @key p49q/abs1/z2/satz1 @key p49q/abs1/z3/satz1 -/
def bereich (aerztlich zahnaerztlich klinischerBereich : Bool) : Bereich :=
  if klinischerBereich && (aerztlich || zahnaerztlich) then .klinisch
  else if aerztlich && !klinischerBereich then .aerztlichNichtklinisch
  else .uebrige

/-- § 49q Abs 1 und 1a: Jahresbruttoentgelt bei Vollbeschäftigung in Cent: (lit a, lit b). `kaAzgVoll`: Vereinbarung nach § 3 Abs 4 und § 4 KA-AZG, die die
    Grenzen voll ausschöpft (nur für Z 3). `none`: vor 1. Juli 2026.
    @key p49q/abs1/satz1 @key p49q/abs1/z1/lita @key p49q/abs1/z1/litb @key p49q/abs1/z2/lita @key p49q/abs1/z2/litb @key p49q/abs1/z3/lita
    @key p49q/abs1/z3/litb @key p49q/abs1a/satz1 @key p49q/abs1a/z1 @key p49q/abs1a/z2 -/
def betraege (tag : Datum) (b : Bereich) (kaAzgVoll : Bool) : Option (Nat × Nat) :=
  if Datum.lt tag stand2026 then none
  else some (match b with
    | .uebrige => (6880750, 8225660)
    | .aerztlichNichtklinisch => (7553210, 8897980)
    | .klinisch => if kaAzgVoll then (8465780, 9810430) else (8225660, 9570420))

/-- § 49q Abs 1 lit b: Der Jahresbetrag für Vollbeschäftigung, von dem bei Teilbeschäftigung der Anteil gebührt (Abs 2). lit b ab durchschnittlich vier Semesterstunden (in Hundertsteln, im maßgeblichen Teil des
    Studienjahres, RS0127096). `none` für Teilbeschäftigte mit zwei bis unter vier (offen) und vor 1. Juli 2026. -/
def jahresentgelt (tag : Datum) (b : Bereich) (kaAzgVoll teilbeschaeftigt : Bool) (lehreHundertstel : Nat) : Option Nat :=
  (betraege tag b kaAzgVoll).bind fun (a, lb) =>
    if 400 ≤ lehreHundertstel then some lb
    else if teilbeschaeftigt && 200 ≤ lehreHundertstel then none
    else some a

/-- § 49q Abs 2: Bei Teilbeschäftigung der entsprechende Anteil (§ 21).
    @key p49q/abs2 -/
def entgeltTeilbeschaeftigt (jahresCent teil voll : Nat) : Nat := AustrianLawLean.VBG.Universitaetsprofessoren.entgeltTeilbeschaeftigt jahresCent teil voll

/-- § 49q Abs 3: 14 gleiche Teile (abgerundet, aufgerundet).
    @key p49q/abs3 -/
def vierzehntel (jahresCent : Nat) : Nat × Nat := AustrianLawLean.VBG.Universitaetsprofessoren.vierzehntel jahresCent

/-- § 49q Abs 4 Satz 1: Anteilig gekürzt bei Verwendung nur während eines Teils des Jahres (Cent, abgerundet).
    @key p49q/abs4/satz1 -/
def anteilig (jahresCent teil ganz : Nat) : Nat := jahresCent * teil / ganz

/-- § 49q Abs 4 Satz 2: Teils klinisch, teils nichtklinisch als Arzt: Z 2 und 3 nach der Dauer anteilig.
    @key p49q/abs4/satz2 -/
def mischentgelt (nichtklinischCent klinischCent monateNichtklinisch monateKlinisch : Nat) : Option Nat :=
  if monateNichtklinisch + monateKlinisch = 0 then none
  else some ((nichtklinischCent * monateNichtklinisch + klinischCent * monateKlinisch) / (monateNichtklinisch + monateKlinisch))

/-- § 49q Abs 5: Lehre von wenigstens vier Semesterstunden nur in einem Semester: lit b anteilig für dieses Semester (halbes Jahr).
    @key p49q/abs5 -/
def entgeltEinSemester (tag : Datum) (b : Bereich) (kaAzgVoll : Bool) : Option Nat :=
  (betraege tag b kaAzgVoll).map fun (a, lb) => (a + lb) / 2

/-- § 49q Abs 6 Satz 1 bis 3: Mit dem Entgelt abgegolten? Nicht Journal- und Bereitschaftsdienste und Leistungen darin, nicht gesondert abgegoltene
    Tätigkeiten nach § 27 UG. Anders als § 49j nennt § 49q den § 26 Abs 1 UG nicht.
    @key p49q/abs6/satz1 @key p49q/abs6/satz2 @key p49q/abs6/satz3 -/
def abgegolten : Leistung → Bool
  | .mehrleistung | .ug26Abgegolten => true
  | .journaldienst | .imJournaldienst | .ug27Abgegolten => false

example : bereich true false true = .klinisch ∧ bereich false true true = .klinisch ∧ bereich false false true = .uebrige ∧
    bereich true false false = .aerztlichNichtklinisch ∧ bereich false true false = .uebrige ∧
    betraege ⟨2027, 1, 1⟩ .uebrige false = some (6880750, 8225660) ∧ betraege ⟨2027, 1, 1⟩ .aerztlichNichtklinisch true = some (7553210, 8897980) ∧
    betraege ⟨2027, 1, 1⟩ .klinisch false = some (8225660, 9570420) ∧ betraege ⟨2027, 1, 1⟩ .klinisch true = some (8465780, 9810430) ∧
    betraege ⟨2026, 7, 1⟩ .uebrige false = some (6880750, 8225660) ∧ betraege ⟨2026, 6, 30⟩ .uebrige false = none ∧
    jahresentgelt ⟨2027, 1, 1⟩ .uebrige false false 400 = some 8225660 ∧ jahresentgelt ⟨2027, 1, 1⟩ .uebrige false false 399 = some 6880750 ∧
    jahresentgelt ⟨2027, 1, 1⟩ .uebrige false true 200 = none ∧ jahresentgelt ⟨2027, 1, 1⟩ .uebrige false true 199 = some 6880750 ∧
    jahresentgelt ⟨2027, 1, 1⟩ .uebrige false true 400 = some 8225660 ∧ jahresentgelt ⟨2026, 1, 1⟩ .uebrige false false 400 = none := by
  decide

example : entgeltTeilbeschaeftigt 6880750 20 40 = 3440375 ∧ vierzehntel 6880750 = (491482, 491483) ∧ anteilig 6880750 6 12 = 3440375 ∧
    mischentgelt 7553210 8225660 6 6 = some 7889435 ∧ mischentgelt 7553210 8225660 12 0 = some 7553210 ∧
    mischentgelt 7553210 8225660 3 9 = some 8057547 ∧ mischentgelt 1 2 0 0 = none ∧
    entgeltEinSemester ⟨2027, 1, 1⟩ .uebrige false = some 7553205 ∧ entgeltEinSemester ⟨2026, 1, 1⟩ .uebrige false = none ∧
    abgegolten .mehrleistung = true ∧ abgegolten .ug26Abgegolten = true ∧ abgegolten .journaldienst = false ∧
    abgegolten .imJournaldienst = false ∧ abgegolten .ug27Abgegolten = false := by decide

example : jahresentgelt ⟨2027, 1, 1⟩ .klinisch true false 0 = some 8465780 ∧ jahresentgelt ⟨2027, 1, 1⟩ .klinisch false false 0 = some 8225660 ∧
    entgeltEinSemester ⟨2027, 1, 1⟩ .klinisch true = some 9138105 ∧ entgeltEinSemester ⟨2027, 1, 1⟩ .klinisch false = some 8898040 := by
  decide

/-! ## Abfertigung (§ 49r) -/

/-- Ende des Assistentendienstverhältnisses. -/
structure AssistentEnde where
  zeitablauf : Bool
  vertretung : Bool
  verwendungMonate : Nat
  /-- Freistellung nach § 49d, Beschäftigungsverbot, Karenz nach MSchG oder VKG. -/
  einzurechnendeMonate : Nat
  zweitesDienstverhaeltnisHalb : Bool
  unmittelbarUebernommen : Bool

/-- § 49r Abs 1 und 2: 40 % des für ein volles Jahr gebührenden Bruttoentgelts nach Zeitablauf ab vier Jahren; keine bei Doppelverhältnis oder Übernahme.
    @key p49r/abs1/satz1 @key p49r/abs1/satz2 @key p49r/abs2 -/
def abfertigungZeitablauf (e : AssistentEnde) : Abfertigungsfolge :=
  if e.zweitesDienstverhaeltnisHalb || e.unmittelbarUebernommen then .keine
  else if !e.zeitablauf || e.vertretung then .offen
  else if e.verwendungMonate + e.einzurechnendeMonate < 48 then .keine else .prozent 40

def assistentEndeMuster : AssistentEnde :=
  { zeitablauf := true, vertretung := false, verwendungMonate := 48, einzurechnendeMonate := 0, zweitesDienstverhaeltnisHalb := false,
    unmittelbarUebernommen := false }

/-- Befund: Nach Zeitablauf gibt es erst ab vier Jahren Verwendung eine Abfertigung, dann 40 %. -/
theorem vbg_ass_abfertigung_erst_ab_vier_jahren :
    abfertigungZeitablauf { assistentEndeMuster with verwendungMonate := 47 } = .keine ∧
    abfertigungZeitablauf assistentEndeMuster = .prozent 40 := by decide

example : abfertigungZeitablauf { assistentEndeMuster with verwendungMonate := 40, einzurechnendeMonate := 8 } = .prozent 40 ∧
    abfertigungZeitablauf { assistentEndeMuster with zeitablauf := false } = .offen ∧
    abfertigungZeitablauf { assistentEndeMuster with vertretung := true } = .offen ∧
    abfertigungZeitablauf { assistentEndeMuster with zweitesDienstverhaeltnisHalb := true } = .keine ∧
    abfertigungZeitablauf { assistentEndeMuster with unmittelbarUebernommen := true } = .keine := by decide

/-- § 49r Abs 3: Vereinbarung einer Abfertigung bei einvernehmlicher Lösung: nicht bei Ausschlüssen des Abs 2, sonst nur unter den Voraussetzungen des
    § 84 Abs 3 und nach mindestens vier Jahren Dienstverhältnis.
    @key p49r/abs3 -/
def einvernehmlicheVereinbarungZulaessig (ausschlussNachAbs2 voraussetzungenNach84Abs3 : Bool) (dienstMonate : Nat) : Bool :=
  !ausschlussNachAbs2 && voraussetzungenNach84Abs3 && decide (48 ≤ dienstMonate)

/-- § 49r Abs 4: Rückzahlung bei neuerlicher Aufnahme: 50, 40, 30, 20 % innerhalb von 12, 24, 36, 48 Monaten (wie § 49k Abs 5).
    @key p49r/abs4/satz1 @key p49r/abs4/z1 @key p49r/abs4/z2 @key p49r/abs4/z3 @key p49r/abs4/z4 @key p49r/abs4/s1 -/
def rueckzahlung (abfertigungNachAbs1Erhalten : Bool) (ende aufnahme : Datum) : Nat :=
  rueckzahlungProzent abfertigungNachAbs1Erhalten ende aufnahme

example : einvernehmlicheVereinbarungZulaessig false true 48 = true ∧ einvernehmlicheVereinbarungZulaessig false true 47 = false ∧
    einvernehmlicheVereinbarungZulaessig true true 48 = false ∧ einvernehmlicheVereinbarungZulaessig false false 48 = false ∧
    rueckzahlung true ⟨2027, 1, 15⟩ ⟨2027, 6, 1⟩ = 50 ∧ rueckzahlung false ⟨2027, 1, 15⟩ ⟨2027, 6, 1⟩ = 0 := by decide +kernel

end AustrianLawLean.VBG.AssistentenEntgelt
