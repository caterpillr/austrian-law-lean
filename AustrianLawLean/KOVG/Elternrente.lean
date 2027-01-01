import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.KOVG.Witwenrente

/-!
# Elternrente (§§ 44 bis 46 KOVG 1957)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 44 (`NOR12094332`, seit 12. 7. 1957), § 45 (`NOR12094333`, seit 1. 7. 1972), § 46
(`NOR40065052`, seit 1. 1. 2005). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 45 Abs 2 Satz 1 KOVG:** „Die Elternrente wird als Elternteilrente und als Elternpaarrente geleistet; sie gebührt nur,
  wenn die Eltern bedürftig (§ 46 Abs. 2) und nicht arbeitsfähig sind.“
* **§ 45 Abs 2 Satz 2 KOVG:** „Die Prüfung der Arbeitsfähigkeit hat zu entfallen, wenn der Vater das 60., die Mutter das
  55. Lebensjahr vollendet hat.“
* **§ 46 Abs 5 KOVG:** „Die nach Abs. 2 bemessene Elternrente gebührt für einen Elternteil mindestens im Betrag von 5,09 €
  und für ein Elternpaar mindestens im Betrag von 10,17 € monatlich.“

## Geltungsbeginn

Gerechnet werden die Beträge für 2026 und 2027 (`none` für andere Jahre). Die Werte
2027 stammen aus der Verordnung BGBl. II Nr. 409/2026 (kundgemacht am
30. Dezember 2026, in Kraft seit 1. Jänner 2027); in den am 1. Jänner 2027 abgerufenen konsolidierten Paragraphen des RIS
(Stichprobe §§ 11, 18, 35, 46 KOVG, § 11 OFG) fehlen sie noch, die Dokumentnummern bleiben.
Die Mindestbeträge des § 46 Abs 5 nennt die Verordnung nicht; sie bleiben 5,09 € und 10,17 €. Die Regeln der §§ 44 und 45 gelten in ihren genannten
Fassungen, § 46 seit 1. 1. 2005 (§ 115 Abs 9); für frühere Ansprüche ist nichts gerechnet.

## Rechtsprechung

* Die Abfrage `KOVG §45` (VwGH, 26. 12. 2026) gibt 16 Rechtssätze, darunter VwGH 1038/74, 20. 12. 1974: »Die
  Versorgungsleistungen nach dem KOVG sind nur subsidiärer Art«.

## Befunde

* **Der Vater muss seine Arbeitsunfähigkeit ab 60, die Mutter ab 55 nicht mehr nachweisen
  (`arbeitsfaehigkeit_entfaellt`).**
* **Die Elternrente nach § 46 Abs 1 wird ab der Einkommensgrenze nicht gezahlt, knapp darunter in Höhe des Mindestbetrags
  (`kovg_mindestbetrag_grenze`); ohne jedes Einkommen tritt der Richtsatz nach dem ASVG an ihre Stelle (`ohne_einkommen`).**

**Annahmen:** (1) Die Beträge sind die der Anmerkungen des RIS für 2026 und der Verordnung BGBl. II Nr. 409/2026 für 2027; für
andere Jahre `none`. (2) ‚insoweit zu zahlen,
als das Einkommen den Betrag nicht erreicht‘ wird als `min(Rente, Grenze minus Einkommen)` gelesen; die Erhöhung nach Abs 3
als Differenz zum Schwellenbetrag. (3) Der Mindestbetrag setzt voraus, dass die Grenze noch nicht erreicht ist (gestützt
auf § 52 Abs 2 Satz 4). Gerundet wird nach § 67 (der Mindestbetrag 5,09 € wird so zu 5,10 €). Beträge nur bei der
Erstfestsetzung (§ 113j Abs 1 Z 1 bis 3), sonst `none`. (4) Der Richtsatz nach § 293 ASVG ist Eingabe. (5) Bedürftigkeit nach § 46 Abs 2 heißt: Das
Einkommen liegt unter der Grenze.

## Nicht modelliert

* § 46 Abs 1 Satz 3 und Abs 2 Satz 3 erhalten die Erhöhung auch bei Tod ohne Dienstbeschädigungsfolge; das Feld `erhoeht`
  setzt der Aufrufer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44 bis 46 KOVG | `arbeitsfaehigkeit_entfaellt`, `kovg_mindestbetrag_grenze`, `ohne_einkommen`

namespace AustrianLawLean.KOVG.Elternrente

open AustrianLawLean.Grundlagen
open AustrianLawLean.KOVG.Leistungsbetrag (zeitpunkt)
open AustrianLawLean.KOVG.Witwenrente (runden10)

/-- § 44 KOVG: die Elternstellung. -/
inductive Eltern where
  | ehelich
  | unehelicheMutter
  /-- Adoptiv-, Pflege- oder Stiefeltern; `vorDemEreignis`: Adoption, Übernahme in unentgeltliche Pflege oder Schließung der
  das Stiefverhältnis begründenden Ehe erfolgte vor dem schädigenden Ereignis. -/
  | angenommen (vorDemEreignis : Bool)
  | unehelicherVater
  deriving DecidableEq, Repr

/-- § 44 KOVG: Gehört die Person zum Kreis der Eltern?
@key 10008166/p44 -/
def istElternteil : Eltern → Bool
  | .ehelich => true
  | .unehelicheMutter => true
  | .angenommen v => v
  | .unehelicherVater => false

/-- § 44: Adoptiveltern nur, wenn die Adoption vor dem Ereignis war; den unehelichen Vater nennt die Vorschrift nicht. -/
theorem elternkreis :
    istElternteil .ehelich = true ∧ istElternteil .unehelicheMutter = true ∧ istElternteil (.angenommen true) = true ∧
    istElternteil (.angenommen false) = false ∧ istElternteil .unehelicherVater = false := by decide

/-- § 45 Abs 1 und § 34 KOVG: Zählt der Tod für die Elternrente? `folge`: Folge einer Dienstbeschädigung (auch § 34 Satz 2);
`schwerMitVollrente`: Schwerbeschädigter, der bis zum Tod Anspruch auf die Rente für Erwerbsunfähige oder auf eine
Pflegezulage hatte.
@key 10008166/p45/abs1 -/
def todZaehlt (folge schwerMitVollrente : Bool) : Bool := folge || schwerMitVollrente

/-- § 45 Abs 2 Satz 2 KOVG: Ist die Prüfung der Arbeitsfähigkeit entbehrlich?
@key 10008166/p45/abs2 -/
def pruefungEntfaellt (geburt stichtag : Datum) (vater : Bool) : Bool :=
  Datum.vollendetAmAnfang geburt stichtag (if vater then 60 else 55)

/-- § 45 Abs 2 Satz 2: beide Seiten der Grenzen. -/
theorem arbeitsfaehigkeit_entfaellt :
    pruefungEntfaellt ⟨1966, 5, 15⟩ ⟨2026, 5, 14⟩ true = false ∧ pruefungEntfaellt ⟨1966, 5, 15⟩ ⟨2026, 5, 15⟩ true = true ∧
    pruefungEntfaellt ⟨1971, 5, 15⟩ ⟨2026, 5, 14⟩ false = false ∧ pruefungEntfaellt ⟨1971, 5, 15⟩ ⟨2026, 5, 15⟩ false = true ∧
    pruefungEntfaellt ⟨1971, 5, 15⟩ ⟨2026, 5, 15⟩ true = false := by decide

/-- § 46 KOVG: die Beträge eines Jahres in Cent (`paar`: Elternpaarrente; `erhoeht`: zwei oder mehr Kinder oder das einzige Kind durch
eine Dienstbeschädigung verloren). -/
structure Betraege where
  rente : Nat
  grenze : Nat
  schwelle : Nat
  mindest : Nat
  deriving DecidableEq, Repr

/-- § 46 Abs 1 bis 3 und 5 KOVG mit den Anmerkungen 1 bis 10. 2027 nach BGBl. II Nr. 409/2026, Art. I § 2 Z 10 bis 12
(die Mindestbeträge nennt sie nicht). `none` für andere Jahre als 2026 und 2027.
@key 10008166/p46/abs1 -/
def betraege (stichtag : Datum) (paar erhoeht : Bool) : Option Betraege :=
  if stichtag.jahr = 2026 then some (match paar, erhoeht with
    | false, false => ⟨22570, 103170, 37200, 509⟩
    | false, true => ⟨27080, 105920, 37200, 509⟩
    | true, false => ⟨41410, 123100, 52020, 1017⟩
    | true, true => ⟨49660, 128470, 52020, 1017⟩)
  else if stichtag.jahr = 2027 then some (match paar, erhoeht with
    | false, false => ⟨23340, 106680, 38460, 509⟩
    | false, true => ⟨28000, 109520, 38460, 509⟩
    | true, false => ⟨42820, 127290, 53790, 1017⟩
    | true, true => ⟨51350, 132840, 53790, 1017⟩)
  else none

/-- § 46 Abs 2 und 5: die bemessene Elternrente nach Abs 1 in Cent. -/
def grundbetrag (b : Betraege) (einkommen : Nat) : Nat :=
  if einkommen < b.grenze then max b.mindest (min b.rente (b.grenze - einkommen)) else 0

/-- § 46 Abs 3: die Erhöhung in Cent. -/
def zuschlag (b : Betraege) (einkommen : Nat) : Nat := b.schwelle - einkommen

/-- § 45 Abs 2 und § 46: die monatliche Elternrente in Cent bei der Erstfestsetzung. `arbeitsunfaehig`: nicht arbeitsfähig oder
die Prüfung entfällt (`pruefungEntfaellt`). Ohne jedes Einkommen (`einkommen = 0`) tritt der Richtsatz an die Stelle von
Abs 1 und 3 (Abs 4). `some 0`: nicht bedürftig oder arbeitsfähig. `none` für andere Jahre als 2026 und 2027 und außer bei der
Erstfestsetzung. Fällt später eine Voraussetzung weg, wird bis zum Monatsende gezahlt (§ 52 Abs 3,
`KOVG.Leistungsbeginn.gezahltNachWegfall`).
@key 10008166/p46/abs2
@key 10008166/p46/abs3
@key 10008166/p46/abs4
@key 10008166/p46/abs5 -/
def renteCent (stichtag : Datum) (erstfestsetzung paar erhoeht arbeitsunfaehig : Bool) (richtsatz einkommen : Nat) :
    Option Nat :=
  if !erstfestsetzung && Datum.le zeitpunkt stichtag then none
  else (betraege stichtag paar erhoeht).map fun b =>
    if !arbeitsunfaehig then 0
    else if einkommen = 0 then runden10 richtsatz
    else runden10 (grundbetrag b einkommen + zuschlag b einkommen)

/-- § 46 Abs 1 bis 3: Teil- und Paarrente, mit und ohne Erhöhung. -/
theorem beispiele_2026 :
    renteCent ⟨2026, 1, 1⟩ true false false true 130000 50000 = some 22570 ∧
    renteCent ⟨2026, 1, 1⟩ true false true true 130000 50000 = some 27080 ∧
    renteCent ⟨2026, 1, 1⟩ true true false true 130000 50000 = some 43430 ∧
    renteCent ⟨2026, 1, 1⟩ true false false true 130000 20000 = some 39770 ∧
    renteCent ⟨2026, 1, 1⟩ true false false false 130000 20000 = some 0 ∧
    renteCent ⟨2026, 1, 1⟩ false false false true 130000 20000 = none ∧
    renteCent ⟨2028, 1, 1⟩ true false false true 130000 20000 = none := by decide

/-- § 46 nach der Verordnung BGBl. II Nr. 409/2026: alle vier Spalten der Beträge 2027; am 31. Dezember 2026 gelten noch
die alten. -/
theorem kovg_elternrente_betraege_2027 :
    betraege ⟨2026, 12, 31⟩ false false = some ⟨22570, 103170, 37200, 509⟩ ∧
    betraege ⟨2027, 1, 1⟩ false false = some ⟨23340, 106680, 38460, 509⟩ ∧
    betraege ⟨2027, 1, 1⟩ false true = some ⟨28000, 109520, 38460, 509⟩ ∧
    betraege ⟨2027, 1, 1⟩ true false = some ⟨42820, 127290, 53790, 1017⟩ ∧
    betraege ⟨2027, 12, 31⟩ true true = some ⟨51350, 132840, 53790, 1017⟩ ∧
    betraege ⟨2028, 1, 1⟩ false false = none := by decide

/-- § 46 Abs 2 und § 67 im Jahr 2027: knapp unter der Grenze von 1 066,80 € der gerundete Mindestbetrag, ab der Grenze
nichts. -/
theorem kovg_mindestbetrag_grenze_2027 :
    renteCent ⟨2027, 1, 1⟩ true false false true 130000 106679 = some 510 ∧
    renteCent ⟨2027, 1, 1⟩ true false false true 130000 106680 = some 0 := by decide

/-- § 46 Abs 2, 5 und § 67: knapp unter der Grenze (1 031,70 €) der gerundete Mindestbetrag 5,10 €, ab der Grenze nichts. -/
theorem kovg_mindestbetrag_grenze :
    renteCent ⟨2026, 1, 1⟩ true false false true 130000 103169 = some 510 ∧
    renteCent ⟨2026, 1, 1⟩ true false false true 130000 102500 = some 670 ∧
    renteCent ⟨2026, 1, 1⟩ true false false true 130000 103170 = some 0 := by decide

/-- § 46 Abs 4 und § 67: ohne jedes Einkommen der gerundete Richtsatz, unabhängig von den Beträgen. -/
theorem ohne_einkommen (paar erhoeht : Bool) (r : Nat) :
    renteCent ⟨2026, 1, 1⟩ true paar erhoeht true r 0 = some (runden10 r) := by
  cases paar <;> cases erhoeht <;> rfl

/-- Zu `ohne_einkommen`. -/
example : renteCent ⟨2026, 1, 1⟩ true false false true 130000 0 = some 130000 := ohne_einkommen _ _ _

/-- § 46: die übrigen Spalten der Beträge 2026. -/
theorem kovg_elternrente_betraege_2026 :
    betraege ⟨2026, 1, 1⟩ false true = some ⟨27080, 105920, 37200, 509⟩ ∧
    betraege ⟨2026, 1, 1⟩ true false = some ⟨41410, 123100, 52020, 1017⟩ ∧
    betraege ⟨2026, 1, 1⟩ true true = some ⟨49660, 128470, 52020, 1017⟩ := by decide

end AustrianLawLean.KOVG.Elternrente
