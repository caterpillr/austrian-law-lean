import AustrianLawLean.AVG.Fristen

/-!
# Abfallwirtschaftsgesetz 2002 und Pfandverordnung: Einwegpfand auf Getränkeverpackungen (§ 14c AWG 2002, §§ 4 und 5 Pfandverordnung für Einweggetränkeverpackungen)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Abfallwirtschaftsgesetz 2002 (AWG 2002, Gesetzesnummer 20002086) § 14c (`NOR40263185`); Pfandverordnung für Einweggetränkeverpackungen (BGBl. II Nr. 283/2023,
Gesetzesnummer 20012363) § 4 (`NOR40255776`) und § 5 (`NOR40255777`). Alle drei Bestimmungen lauten in der Fassung vom 1. Jänner 2031 (Abfrage mit `--datum 2031-01-01`) gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 14c Abs 1 Satz 1 AWG:** „Zur Erreichung der Sammel- und Recyclingziele sind Primärverpflichtete gemäß § 13g verpflichtet ab 1. Jänner 2025 für Einweggetränkeverpackungen aus Kunststoff oder Metall mit einem Füllvolumen ab 0,1 l und maximal 3 l ein Pfand einzuheben.“
* **§ 4 Abs 1 PfandV:** „Wer gewerbsmäßig Getränke in Einweggetränkeverpackungen aus Kunststoff oder Metall mit einem Füllvolumen von 0,1 bis 3,0 Liter in Verkehr setzt, hat ab 1. Jänner 2025 vom jeweiligen Abnehmer ein Pfand in der Höhe von € 0,25 je Verpackung im Namen und auf Rechnung der zentralen Stelle einzuheben.“
* **§ 4 Abs 2 PfandV:** „Abweichend zu Abs. 1 dürfen Getränke in Einweggetränkeverpackungen aus Kunststoff oder Metall bis zum Ablauf des 31. Dezember 2025 ohne Einhebung eines Pfandes abgegeben werden, wenn sie vor dem 1. April 2025 abgefüllt werden.“
* **§ 4 Abs 3 PfandV:** „Von der Pfandpflicht gemäß Abs. 1 sind sämtliche Getränkearten erfasst, mit Ausnahme der Getränkearten von Milch- und Milchprodukten gemäß dem Österreichischen Lebensmittelbuch, Kapitel „Milch und Milchprodukte“ […].“
* **§ 5 Abs 1 PfandV:** „Jeder Letztvertreiber von bepfandeten Einweggetränkeverpackungen gemäß § 4 hat diese, wenn sie restentleert wurden, vom Letztverbraucher gegen Auszahlung des Pfandbetrages in der Höhe von € 0,25 je Verpackung zu den geschäftsüblichen Öffnungszeiten zurückzunehmen.“
* **§ 5 Abs 4 Satz 2 PfandV:** „Betreiber von Gastgewerbebetrieben, aus denen in der Regel keine Einweggetränkeverpackungen mitgenommen werden, müssen abweichend zu § 4 und zu Abs. 1 für Einweggetränkeverpackungen, die vor Ort bleiben, kein Pfand vom Konsumenten einheben und ausbezahlen, und es besteht auch keine Rücknahmeverpflichtung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "AWG 2002 §14c" --gericht Vwgh --text`: keine Entscheidung gefunden (die Pfandpflicht gilt seit 1. Jänner 2025).

## Befunde

* **25 Cent je Verpackung, in beiden Richtungen (`pfand_linear`, `rueckgabe_gleich_einhebung`).** Wer 12 bepfandete Dosen zurückgibt, bekommt 300 Cent; die Auszahlung je Verpackung ist dieselbe wie die Einhebung (§ 4 Abs 1 und § 5 Abs 1).
* **Die Pfandpflicht hängt an vier Eigenschaften der Verpackung (`pfandstatus`):** Einweg, Kunststoff oder Metall, Füllvolumen von 0,1 bis 3,0 Liter einschließlich beider Grenzen und keine Milch oder Milchprodukte. Eine Glasflasche, ein Getränkekarton oder eine 3,1-Liter-Flasche sind nicht bepfandet (`pfand_grenzen`).
* **Der Pfand beginnt am 1. Jänner 2025; vor dem 1. April 2025 abgefüllte Ware durfte bis Ende 2025 ohne Pfand abgegeben werden (`uebergang_2025`).** Ab 2026 gibt es diese Ausnahme nicht mehr (`ab_2026_ohne_uebergang`).

**Annahmen:** (1) Verpackungen aus Kunststoff oder Metall sind die Packstoffe Kunststoff und Metall; Verbundverpackungen (Getränkekarton) und Glas sind keine solchen (Eingabe `Packstoff`). (2) Das Füllvolumen wird in Millilitern angegeben; 0,1 l sind 100 ml, 3 l sind 3 000 ml. (3) Milch und Milchprodukte sind nach dem Lebensmittelbuch einzuordnen; das ist Eingabe.
(4) Die Ausnahme des § 5 Abs 4 für Gastgewerbebetriebe wird als Eingabe vorOrtImGastgewerbe abgebildet (das Gesetz verlangt, dass aus dem Betrieb „in der Regel keine Einweggetränkeverpackungen mitgenommen werden“; die Einstufung des Betriebs ist Eingabe).
(5) Das Pfand gehört nach dem Wortlaut der zentralen Stelle („im Namen und auf Rechnung der zentralen Stelle“); der Betrag ist hier ein Betrag in Cent, keine Steuer.

## Nicht modelliert

* Der Ausgleichsbeitrag bei Verkauf aus Automaten und bei Versand (§ 5 Abs 5 bis 7 PfandV), die gemeinsame Rückgabestelle (Abs 3), die Beschränkung der Rücknahme auf Packstoff und Füllvolumen und Menge (Abs 2), Lieferdienste (Abs 6), freiwillige Rücknahme (Abs 8 und 9),
  die zentrale Stelle, Registrierung, Produzentenbeiträge und Pfandschlupf (§ 14c Abs 2 bis 4 AWG, §§ 7 ff. PfandV), Kennzeichnung (§ 6 PfandV), Sammelziele (§ 1 PfandV). Die Strafe steht in `AWG.Strafen` (Tatbestand `pfandVerordnung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AWG.Pfand

open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-- Der Packstoff einer Getränkeverpackung (Eingabe). -/
inductive Packstoff where
  /-- Kunststoff (etwa PET-Flasche). -/
  | kunststoff
  /-- Metall (etwa Getränkedose). -/
  | metall
  /-- Glas. -/
  | glas
  /-- Verbundstoff (Getränkekarton) oder anderer Stoff. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Eine Getränkeverpackung mit den Eigenschaften, an die § 14c AWG und § 4 PfandV anknüpfen. -/
structure Verpackung where
  /-- Einwegverpackung (nicht Mehrweg). -/
  einweg : Bool
  /-- Der Packstoff. -/
  stoff : Packstoff
  /-- Füllvolumen in Millilitern. -/
  fuellvolumenMl : Nat
  /-- Milch oder Milchprodukt im Sinn des Österreichischen Lebensmittelbuchs (§ 4 Abs 3 PfandV). -/
  milchprodukt : Bool
  deriving DecidableEq, Repr

/-- Der Grund, aus dem keine Pfandpflicht besteht. -/
inductive Grund where
  /-- Keine Einwegverpackung. -/
  | keineEinwegverpackung
  /-- Packstoff weder Kunststoff noch Metall. -/
  | packstoffNichtErfasst
  /-- Füllvolumen unter 0,1 l oder über 3 l. -/
  | fuellvolumenAusserhalb
  /-- Milch oder Milchprodukt (§ 4 Abs 3 PfandV). -/
  | milchprodukt
  /-- Abgabe vor dem 1. Jänner 2025 (die Pflicht beginnt an diesem Tag). -/
  | vorBeginnDerPflicht
  /-- Übergang 2025: vor dem 1. April 2025 abgefüllt und bis 31. Dezember 2025 abgegeben (§ 4 Abs 2 PfandV). -/
  | uebergang2025
  /-- Verpackung, die im Gastgewerbebetrieb vor Ort bleibt (§ 5 Abs 4 Satz 2 PfandV). -/
  | vorOrtImGastgewerbe
  deriving DecidableEq, Repr

/-- Der Pfandstatus einer abgegebenen Verpackung. -/
inductive Pfandstatus where
  /-- Es sind `cent` Cent Pfand je Verpackung einzuheben (und bei Rückgabe auszuzahlen). -/
  | pfand (cent : Nat)
  /-- Es besteht keine Pfandpflicht aus dem angegebenen Grund. -/
  | keinPfand (grund : Grund)
  deriving DecidableEq, Repr

/-- § 4 Abs 1 und § 5 Abs 1 PfandV: das Pfand je Verpackung in Cent (€ 0,25). -/
def pfandJeVerpackungCent : Nat := 25

/-- § 14c Abs 1 AWG, § 4 PfandV und § 5 Abs 4: Der Pfandstatus einer Verpackung, die am Tag `abgabe` abgegeben wird. `abgefuellt` ist der Abfülltag (für den Übergang nach § 4 Abs 2); vorOrtImGastgewerbe ist die Eingabe zu § 5 Abs 4 Satz 2. -/
def pfandstatus (v : Verpackung) (abgabe abgefuellt : Tag) (vorOrtImGastgewerbe : Bool) : Pfandstatus :=
  if !v.einweg then .keinPfand .keineEinwegverpackung
  else if !(v.stoff == .kunststoff || v.stoff == .metall) then .keinPfand .packstoffNichtErfasst
  else if !(decide (100 ≤ v.fuellvolumenMl) && decide (v.fuellvolumenMl ≤ 3000)) then .keinPfand .fuellvolumenAusserhalb
  else if v.milchprodukt then .keinPfand .milchprodukt
  else if decide (abgabe < tagNr 2025 1 1) then .keinPfand .vorBeginnDerPflicht
  else if decide (abgabe ≤ tagNr 2025 12 31) && decide (abgefuellt < tagNr 2025 4 1) then .keinPfand .uebergang2025
  else if vorOrtImGastgewerbe then .keinPfand .vorOrtImGastgewerbe
  else .pfand pfandJeVerpackungCent

/-- Das Pfand für `anzahl` Verpackungen in Cent (§ 4 Abs 1 PfandV). -/
def pfandCent (anzahl : Nat) : Nat := pfandJeVerpackungCent * anzahl

/-- Die Auszahlung bei Rückgabe von `anzahl` restentleerten bepfandeten Verpackungen in Cent (§ 5 Abs 1 PfandV). -/
def auszahlungCent (anzahl : Nat) : Nat := pfandJeVerpackungCent * anzahl

/-- (Definitionssatz, ausgewiesen: Distributivgesetz.) Das Pfand ist linear in der Zahl der Verpackungen: zwei Käufe kosten so viel Pfand wie ein Kauf mit der Summe. -/
theorem pfand_linear (a b : Nat) : pfandCent (a + b) = pfandCent a + pfandCent b := by
  unfold pfandCent
  exact Nat.mul_add _ _ _

/-- (Definitionssatz, ausgewiesen: beide Beträge sind in § 4 Abs 1 und § 5 Abs 1 PfandV mit € 0,25 je Verpackung festgelegt, `pfandCent` und `auszahlungCent` definieren dasselbe.) Die Auszahlung bei der Rückgabe ist gleich dem eingehobenen Pfand für dieselbe Zahl von Verpackungen: Wer alle zurückbringt, bekommt sein Pfand zurück. -/
theorem rueckgabe_gleich_einhebung (n : Nat) : auszahlungCent n = pfandCent n := rfl

/-- Beispiele für den Pfandstatus am 11. Jänner 2027: PET-Flasche 1,5 Liter: 25 Cent; Dose 0,33 Liter: 25 Cent; Glasflasche: kein Pfand (Packstoff); Getränkekarton: kein Pfand; Mehrweg: kein Pfand (nicht Einweg);
    Milchflasche aus Kunststoff: kein Pfand (Milch). Genau 0,1 Liter und genau 3,0 Liter: Pfand; 99 ml und 3 001 ml: kein Pfand. -/
theorem pfand_grenzen :
    pfandstatus ⟨true, .kunststoff, 1500, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .pfand 25 ∧
    pfandstatus ⟨true, .metall, 330, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .pfand 25 ∧
    pfandstatus ⟨true, .glas, 500, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .keinPfand .packstoffNichtErfasst ∧
    pfandstatus ⟨true, .sonstiger, 1000, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .keinPfand .packstoffNichtErfasst ∧
    pfandstatus ⟨false, .kunststoff, 1000, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .keinPfand .keineEinwegverpackung ∧
    pfandstatus ⟨true, .kunststoff, 1000, true⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .keinPfand .milchprodukt ∧
    pfandstatus ⟨true, .metall, 100, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .pfand 25 ∧
    pfandstatus ⟨true, .metall, 3000, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .pfand 25 ∧
    pfandstatus ⟨true, .metall, 99, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .keinPfand .fuellvolumenAusserhalb ∧
    pfandstatus ⟨true, .metall, 3001, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .keinPfand .fuellvolumenAusserhalb ∧
    pfandstatus ⟨true, .metall, 330, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) true = .keinPfand .vorOrtImGastgewerbe := by
  decide

/-- Übergang 2025: Eine Dose, die am 15. März 2025 abgefüllt und am 10. Juli 2025 abgegeben wird, ist pfandfrei; dieselbe Dose, am 1. April 2025 abgefüllt, ist bepfandet; vor dem 1. Jänner 2025 abgegeben: nicht bepfandet. -/
theorem uebergang_2025 :
    pfandstatus ⟨true, .metall, 330, false⟩ (tagNr 2025 7 10) (tagNr 2025 3 15) false = .keinPfand .uebergang2025 ∧
    pfandstatus ⟨true, .metall, 330, false⟩ (tagNr 2025 7 10) (tagNr 2025 4 1) false = .pfand 25 ∧
    pfandstatus ⟨true, .metall, 330, false⟩ (tagNr 2024 12 31) (tagNr 2024 12 1) false = .keinPfand .vorBeginnDerPflicht := by
  decide

/-- Ab 2026 gibt es die Übergangsausnahme nicht mehr: Auch eine im Februar 2025 abgefüllte Dose, die im Jänner 2026 abgegeben wird, ist bepfandet. -/
theorem ab_2026_ohne_uebergang :
    pfandstatus ⟨true, .metall, 330, false⟩ (tagNr 2026 1 5) (tagNr 2025 2 1) false = .pfand 25 := by
  decide

/-- Beispiel: 12 Dosen: 300 Cent Pfand und 300 Cent Auszahlung. -/
theorem zwoelf_dosen : pfandCent 12 = 300 ∧ auszahlungCent 12 = 300 := by
  decide

end AustrianLawLean.AWG.Pfand
