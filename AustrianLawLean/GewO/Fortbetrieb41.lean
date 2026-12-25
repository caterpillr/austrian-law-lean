import AustrianLawLean.GewO.Voraussetzungen8

/-!
# Gewerbeordnung: Wer einen Betrieb fortführen darf (§ 41 GewO 1994)

Stirbt der Inhaber oder geht der Betrieb in Insolvenz, darf er unter Umständen auf Grund der alten Gewerbeberechtigung weiterlaufen (‚Fortbetriebsrecht‘): die Verlassenschaft, der Ehegatte oder
eingetragene Partner, Kinder bis 24, die Insolvenzmasse oder ein Zwangsverwalter. Beginn und Ende des Fortbetriebs regeln die §§ 42 ff (Paket 2).

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 41 (`NOR40119998`) seit 1. August 2010. Vor diesem Tag gibt das Modul keine Antwort.

Zitate:
* **§ 41 GewO** (`NOR40119998`):
  * § 41 Abs 1 Satz 1: „Das Recht, einen Gewerbebetrieb auf Grund der Gewerbeberechtigung einer anderen Person fortzuführen (Fortbetriebsrecht), steht zu:“
  * § 41 Abs 1 Z 1: „der Verlassenschaft nach dem Gewerbeinhaber;“
  * § 41 Abs 1 Z 2: „dem überlebenden Ehegatten oder eingetragenen Partner, in dessen rechtlichen Besitz der Gewerbebetrieb des Gewerbeinhabers auf Grund einer Rechtsnachfolge von Todes wegen oder einer Schenkung auf den Todesfall ganz oder teilweise übergeht;“
  * § 41 Abs 1 Z 3: „unter den Voraussetzungen der Z 2 auch den Kindern und Wahlkindern sowie den Kindern der Wahlkinder des Gewerbeinhabers bis zur Vollendung des 24. Lebensjahres;“
  * § 41 Abs 1 Z 4: „der Insolvenzmasse;“
  * § 41 Abs 1 Z 5: „dem vom Gericht bestellten Zwangsverwalter oder Zwangspächter.“
  * § 41 Abs 2: „Ein bereits auf Grund eines Fortbetriebsrechtes fortgeführter Gewerbebetrieb darf nur in den Fällen des Abs. 1 Z 1, 3, 4 oder 5 neuerlich fortgeführt werden.“
  * § 41 Abs 3: „Die Bestimmungen des Abs. 1 und 2 gelten auch für Gewerbebetriebe, die vorübergehend stillgelegt sind.“
  * § 41 Abs 4 Satz 1: „Wenn das Fortbetriebsrecht einer natürlichen Person zusteht, die das Vorliegen der für die Ausübung des betreffenden Gewerbes vorgeschriebenen persönlichen Voraussetzungen nicht nachweist oder der die etwa erforderliche Nachsicht (§ 26) nicht erteilt wurde, ist von dem oder den Fortbetriebsberechtigten, falls sie nicht eigenberechtigt sind, von ihrem gesetzlichen Vertreter, ohne unnötigen Aufschub ein Geschäftsführer (§ 39) zu bestellen.“
  * § 41 Abs 4 Satz 2: „Können der oder die Fortbetriebsberechtigten den für die Ausübung des betreffenden Gewerbes allenfalls vorgeschriebenen Befähigungsnachweis nicht erbringen, so kann die Behörde (§ 346 Abs. 1) auf deren Antrag die Bestellung eines Geschäftsführers nachsehen, wenn mit der Ausübung des Gewerbes ohne Geschäftsführer keine Gefahren für das Leben oder die Gesundheit von Menschen verbunden sind.“
  * § 41 Abs 5 Satz 1: „Steht das Fortbetriebsrecht der Verlassenschaft oder der Insolvenzmasse zu, tritt der Vertreter der Verlassenschaft oder der Insolvenzverwalter mit dem Einlangen der Anzeige des Fortbetriebes in die Funktion des Geschäftsführers ein.“
  * § 41 Abs 5 Satz 2: „Er gilt nicht als Geschäftsführer, wenn mit der Ausübung des Gewerbes ohne Geschäftsführer Gefahren für das Leben oder die Gesundheit von Menschen verbunden sind.“
  * § 41 Abs 5 Satz 3: „In diesem Fall hat der Fortbetriebsberechtigte einen Geschäftsführer zu bestellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage (25. Dezember 2026, `--gericht Vwgh`): ‚GewO 1994 §41‘ 19 Treffer, 10 gezeigt.

* **VwGH Ra 2020/04/0075** (`ECLI:AT:VWGH:2023:RA2020040075.L01`), zu § 41 Abs 5: Der Insolvenzverwalter wird mit dem Einlangen der Anzeige von Gesetzes wegen Geschäftsführer, wenn keine Gefahren bestehen.

## Befunde

* **Ehegatten und eingetragene Partner sowie Kinder führen fort, andere Verwandte nicht (`nur_die_genannten`).** Kinder bis zum 24. Geburtstag.
* **Wer schon auf Grund eines Fortbetriebsrechts weiterführt, gibt ihn nicht an den überlebenden Ehegatten weiter (`nicht_zweimal_an_den_ehegatten`).**
* **Die Behörde kann vom Geschäftsführer nur absehen, wenn keine Gefahr für Leben oder Gesundheit besteht (`nachsicht_nur_ungefaehrlich`).**

## Annahmen

* Das Alter rechnet mit dem Ende des 24. Lebensjahres am Tag vor dem 24. Geburtstag (Vollendung am Anfang des Geburtstags).
* Die Übergabe des Betriebs an Ehegatten und Kinder durch Rechtsnachfolge von Todes wegen oder Schenkung auf den Todesfall ist Eingabe.

## Nicht modelliert

* Die persönlichen Voraussetzungen selbst (Eingabe). Entstehen und Enden des Fortbetriebs (§§ 42 ff) stehen in `GewO.FortbetriebDauer42`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 GewO, VwGH Ra 2020/04/0075 | `nur_die_genannten`, `nicht_zweimal_an_den_ehegatten`, `nachsicht_nur_ungefaehrlich`

namespace AustrianLawLean.GewO.Fortbetrieb41

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Voraussetzungen8 (Erwerb8)

/-- Beginn der gelesenen Fassung des § 41. -/
def fassung41 : Datum := ⟨2010, 8, 1⟩

/-- Wer fortführen will. -/
inductive Berechtigter where
  | verlassenschaft
  | ehegatteOderPartner
  /-- Kind, Wahlkind oder Kind eines Wahlkindes. -/
  | kindWahlkindEnkelDesWahlkindes (geburt : Datum)
  | insolvenzmasse
  | zwangsverwalterOderPaechter
  | anderer
  deriving Repr

/-- Die Eingaben zum Fortbetrieb. -/
structure Lage41 where
  /-- Wie der Betrieb übergeht (für Ehegatten und Kinder). -/
  erwerb : Erwerb8
  /-- Er geht ganz oder teilweise in den rechtlichen Besitz über. -/
  inRechtlichenBesitz : Bool
  /-- Der Betrieb wird bereits auf Grund eines Fortbetriebsrechts geführt. -/
  bereitsFortgefuehrt : Bool
  /-- Der Betrieb ist vorübergehend stillgelegt (Abs 3: ohne Unterschied). -/
  stillgelegt : Bool
  deriving Repr

/-- Ob das Fortbetriebsrecht zusteht. -/
inductive Recht41 where
  | steht
  | stehtNicht
  deriving DecidableEq, Repr

private def aus (b : Bool) : Recht41 := if b then .steht else .stehtNicht

/-- Ob der Betrieb von Todes wegen oder durch Schenkung auf den Todesfall ganz oder teilweise übergeht. -/
def uebergegangen (l : Lage41) : Bool := l.inRechtlichenBesitz && decide (l.erwerb ≠ .anders)

/-- **§ 41 Abs 1 bis 3:** Die fünf Fälle; bei bereits fortgeführtem Betrieb nur Z 1, 3, 4 und 5; die Stilllegung ändert nichts. Bei Kindern zählt die Vollendung des 24. Lebensjahres am Tag der Prüfung.
    * @key 10007517/p41/abs1/satz1
    * @key 10007517/p41/abs1/z1
    * @key 10007517/p41/abs1/z2
    * @key 10007517/p41/abs1/z3
    * @key 10007517/p41/abs1/z4
    * @key 10007517/p41/abs1/z5
    * @key 10007517/p41/abs2
    * @key 10007517/p41/abs3 -/
def fortbetriebsrecht (tag : Datum) (l : Lage41) (b : Berechtigter) : Option Recht41 :=
  seit fassung41 tag (match b with
    | .verlassenschaft => .steht
    | .ehegatteOderPartner => aus (uebergegangen l && !l.bereitsFortgefuehrt)
    | .kindWahlkindEnkelDesWahlkindes g => aus (uebergegangen l && !Datum.vollendetAmAnfang g tag 24)
    | .insolvenzmasse => .steht
    | .zwangsverwalterOderPaechter => .steht
    | .anderer => .stehtNicht)

/-! ## § 41 Abs 4 und 5: Geschäftsführer -/

/-- Ob ein Geschäftsführer zu bestellen ist. -/
inductive Bestellung41 where
  /-- Die Berechtigten oder ihr gesetzlicher Vertreter müssen ohne unnötigen Aufschub bestellen. -/
  | zuBestellen (durchVertreter : Bool)
  | ausDiesemSatzNicht
  deriving DecidableEq, Repr

/-- **§ 41 Abs 4 Satz 1:** Fehlen einer natürlichen Person die persönlichen Voraussetzungen oder die nötige Nachsicht, ist ein Geschäftsführer zu bestellen, bei Nicht-Eigenberechtigten durch den Vertreter.
    * @key 10007517/p41/abs4/satz1 -/
def geschaeftsfuehrerNoetig (tag : Datum) (natuerlichePerson voraussetzungenNachgewiesen nachsichtNoetigUndNichtErteilt eigenberechtigt : Bool) : Option Bestellung41 :=
  seit fassung41 tag (
    if natuerlichePerson && (!voraussetzungenNachgewiesen || nachsichtNoetigUndNichtErteilt) then .zuBestellen (!eigenberechtigt)
    else .ausDiesemSatzNicht)

/-- **§ 41 Abs 4 Satz 2:** Wer den Befähigungsnachweis nicht erbringen kann, dem kann die Behörde auf Antrag die Bestellung nachsehen, wenn keine Gefahren für Leben oder Gesundheit damit verbunden sind.
    * @key 10007517/p41/abs4/satz2 -/
def nachsehbar (tag : Datum) (befaehigungNichtErbringbar antrag : Bool) (keineGefahrFuerLebenUndGesundheit : Wertung) : Option Wertung :=
  seit fassung41 tag (Wertung.und (.ofBool (befaehigungNichtErbringbar && antrag)) keineGefahrFuerLebenUndGesundheit)

/-- Wer als Geschäftsführer auftritt. -/
inductive Vertreter41 where
  /-- Der Vertreter der Verlassenschaft oder der Insolvenzverwalter tritt in die Funktion ein. -/
  | trittEin
  /-- Er gilt nicht als Geschäftsführer; der Fortbetriebsberechtigte hat einen zu bestellen. -/
  | berechtigterBestellt
  | nichtVorEinlangen
  /-- Abs 5 gilt nur, wenn das Recht der Verlassenschaft oder der Insolvenzmasse zusteht. -/
  | ausDiesemSatzNicht
  | offen
  deriving DecidableEq, Repr

/-- **§ 41 Abs 5:** Steht das Recht der Verlassenschaft oder der Insolvenzmasse zu, tritt mit dem Einlangen der Anzeige der Vertreter ein, außer bei Gefahr; dann bestellt der Fortbetriebsberechtigte.
    * @key 10007517/p41/abs5/satz1
    * @key 10007517/p41/abs5/satz2
    * @key 10007517/p41/abs5/satz3 -/
def vertreterAlsGeschaeftsfuehrer (tag : Datum) (berechtigter : Berechtigter) (anzeigeEingelangt : Bool) (gefahrOhneGeschaeftsfuehrer : Wertung) : Option Vertreter41 :=
  seit fassung41 tag (match berechtigter with
    | .verlassenschaft | .insolvenzmasse => (match gefahrOhneGeschaeftsfuehrer with
      | .ja => .berechtigterBestellt
      | g => if !anzeigeEingelangt then .nichtVorEinlangen
        else if g = .nein then .trittEin else .offen)
    | _ => .ausDiesemSatzNicht)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

private def erbe : Lage41 := ⟨.vonTodesWegen, true, false, false⟩

/-- **§ 41 Abs 1:** Verlassenschaft, Ehegatte, Kinder, Masse, Zwangsverwalter; andere nicht. Das 24. Lebensjahr endet am Tag vor dem 24. Geburtstag. -/
theorem nur_die_genannten :
    fortbetriebsrecht heute erbe .verlassenschaft = some .steht ∧ fortbetriebsrecht heute erbe .ehegatteOderPartner = some .steht ∧
    fortbetriebsrecht heute erbe (.kindWahlkindEnkelDesWahlkindes ⟨2003, 1, 1⟩) = some .steht ∧
    fortbetriebsrecht heute erbe (.kindWahlkindEnkelDesWahlkindes ⟨2002, 12, 26⟩) = some .steht ∧
    fortbetriebsrecht heute erbe (.kindWahlkindEnkelDesWahlkindes ⟨2002, 12, 25⟩) = some .stehtNicht ∧
    fortbetriebsrecht heute erbe .anderer = some .stehtNicht ∧ fortbetriebsrecht heute erbe .insolvenzmasse = some .steht ∧
    fortbetriebsrecht heute erbe .zwangsverwalterOderPaechter = some .steht ∧
    fortbetriebsrecht heute { erbe with erwerb := .anders } .ehegatteOderPartner = some .stehtNicht ∧
    fortbetriebsrecht heute { erbe with erwerb := .schenkungAufDenTodesfall } .ehegatteOderPartner = some .steht ∧
    fortbetriebsrecht heute { erbe with inRechtlichenBesitz := false } .ehegatteOderPartner = some .stehtNicht ∧
    fortbetriebsrecht ⟨2010, 7, 31⟩ erbe .verlassenschaft = none := by decide

/-- **§ 41 Abs 2 und 3:** Kein zweites Mal an den Ehegatten; die Kinder dürfen; die Stilllegung ändert nichts. -/
theorem nicht_zweimal_an_den_ehegatten :
    fortbetriebsrecht heute { erbe with bereitsFortgefuehrt := true } .ehegatteOderPartner = some .stehtNicht ∧
    fortbetriebsrecht heute { erbe with bereitsFortgefuehrt := true } .verlassenschaft = some .steht ∧
    fortbetriebsrecht heute { erbe with bereitsFortgefuehrt := true } (.kindWahlkindEnkelDesWahlkindes ⟨2010, 1, 1⟩) = some .steht ∧
    fortbetriebsrecht heute { erbe with stillgelegt := true } .ehegatteOderPartner = some .steht := by decide

/-- **§ 41 Abs 3:** Die vorübergehende Stilllegung ändert am Ergebnis nichts, für jeden Fall und jeden Berechtigten. -/
theorem stilllegung_ohne_einfluss (tag : Datum) (l : Lage41) (b : Berechtigter) :
    fortbetriebsrecht tag { l with stillgelegt := true } b = fortbetriebsrecht tag { l with stillgelegt := false } b := rfl

/-- **§ 41 Abs 5:** Ehegatte, Kinder, Zwangsverwalter und andere lösen die Regel nicht aus. -/
theorem vertreter_nur_verlassenschaft_oder_masse :
    vertreterAlsGeschaeftsfuehrer heute .ehegatteOderPartner true .nein = some .ausDiesemSatzNicht ∧
    vertreterAlsGeschaeftsfuehrer heute .zwangsverwalterOderPaechter true .ja = some .ausDiesemSatzNicht ∧
    vertreterAlsGeschaeftsfuehrer heute .anderer false .offen = some .ausDiesemSatzNicht ∧
    vertreterAlsGeschaeftsfuehrer heute .insolvenzmasse true .nein = some .trittEin := by decide

/-- **§ 41 Abs 4 und 5.** -/
theorem nachsicht_nur_ungefaehrlich :
    geschaeftsfuehrerNoetig heute true false false true = some (.zuBestellen false) ∧
    geschaeftsfuehrerNoetig heute true false false false = some (.zuBestellen true) ∧
    geschaeftsfuehrerNoetig heute true true true true = some (.zuBestellen false) ∧
    geschaeftsfuehrerNoetig heute true true false true = some .ausDiesemSatzNicht ∧
    geschaeftsfuehrerNoetig heute false false false true = some .ausDiesemSatzNicht ∧
    nachsehbar heute true true .ja = some .ja ∧ nachsehbar heute true true .nein = some .nein ∧
    nachsehbar heute true true .offen = some .offen ∧ nachsehbar heute true false .ja = some .nein ∧ nachsehbar heute false true .ja = some .nein ∧
    vertreterAlsGeschaeftsfuehrer heute .verlassenschaft true .nein = some .trittEin ∧ vertreterAlsGeschaeftsfuehrer heute .verlassenschaft true .ja = some .berechtigterBestellt ∧
    vertreterAlsGeschaeftsfuehrer heute .insolvenzmasse false .nein = some .nichtVorEinlangen ∧ vertreterAlsGeschaeftsfuehrer heute .insolvenzmasse true .offen = some .offen := by decide

/-- Jede Funktion antwortet erst ab dem Beginn der gelesenen Fassung: beide Grenztage. -/
theorem stichtage_fortbetrieb41 :
    (((fortbetriebsrecht ⟨2010, 7, 31⟩ erbe .verlassenschaft).isNone && (fortbetriebsrecht ⟨2010, 8, 1⟩ erbe .verlassenschaft).isSome) &&
    ((geschaeftsfuehrerNoetig ⟨2010, 7, 31⟩ true true false true).isNone && (geschaeftsfuehrerNoetig ⟨2010, 8, 1⟩ true true false true).isSome) &&
    ((nachsehbar ⟨2010, 7, 31⟩ true true .ja).isNone && (nachsehbar ⟨2010, 8, 1⟩ true true .ja).isSome) &&
    ((vertreterAlsGeschaeftsfuehrer ⟨2010, 7, 31⟩ .verlassenschaft true .nein).isNone && (vertreterAlsGeschaeftsfuehrer ⟨2010, 8, 1⟩ .verlassenschaft true .nein).isSome)) = true := by decide

end AustrianLawLean.GewO.Fortbetrieb41
