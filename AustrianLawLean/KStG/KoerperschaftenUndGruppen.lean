import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KStG.Koerperschaftsteuer
import AustrianLawLean.MinBestG.Ergaenzungssteuer

/-! # Körperschaftsteuer und Mindestbesteuerung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, AktG § 7 (NOR12040509).

§ 7 (Auszug): „Der Mindestnennbetrag des Grundkapitals ist 70 000 Euro.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* KStG 1988 § 22 (NOR40269396)
* KStG 1988 § 24 (NOR40269397)
* KStG 1988 § 26c (NOR40279878)
* GmbHG § 6 (NOR40258368)
* FlexKapGG § 1 (NOR40258596)
* MinBestG § 3 (NOR40258635)
* MinBestG § 58 (NOR40258690)
* MinBestG § 79a (NOR40263449)
* MinBestG § 84 (NOR40273532)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Befunde

* **Annahme** (`tarifWJ`) — KStG §§ 22 und 26c Z 102. Ein reguläres Wirtschaftsjahr je Berechnung. Für Juli 2027 bis Juni 2028 zählt hier der Beginn 2027. Die Kalenderjahrfunktion mit Eingabe 2028 liefert oberhalb der Schwelle ein anderes Ergebnis.
* **Modellgrenze** (`minimum2026`) — KStG § 24 Abs. 4. Die Quartalsfolge erlaubt einen Rechtsformwechsel im Kalenderjahr 2026. Die Funktion minimumJahr setzt dagegen eine einheitliche Fallgruppe voraus. Den Kalenderbezug muss der Aufrufer sichern.
* **Annahme** (`fusion`) — MinBestG §§ 3 und 58. Der Umsatztest ist unabhängig von der Mindestkörperschaftsteuer. Vorausgesetzt sind vergleichbare Euroabschlüsse und gleich lange Perioden vor der Fusion.

## Nicht modelliert

* Beschränkt Steuerpflichtige nach § 22 Abs. 1a KStG neuer Fassung, Gruppenveranlagung, SE und vollständige Ergänzungssteuer.
-/
-- Modultabelle: Körperschaftsteuer und Mindestbesteuerung | `tarifWJ`, `tarif_nach_beginn`, `minimumJahr`

/- KStG §§ 22, 24 Abs. 4, 26c Z 102 lit. a, BGBl. I 62/2026.
   Tarif nur für unbeschränkt steuerpflichtige inländische GmbH ohne Gruppe.
   Ein Wirtschaftsjahr je Berechnung, Beginn ab 2024. Cent wie steuerJahr.
   Kein Rumpf- oder Doppelwirtschaftsjahr, keine Vorauszahlungen. Übergang
   2023/24 gemäß § 26c Z 85 lit. b ausgenommen. Bemessungsgrundlage ohne
   steuerfreie ausländische Einkünfte (§ 22 Abs. 1 Satz 4 nF). -/
namespace AustrianLawLean.KStG.Koerperschaftsteuer
open AustrianLawLean.Grundlagen

/-- Annahme — KStG §§ 22 und 26c Z 102. Ein reguläres Wirtschaftsjahr je Berechnung. Für Juli 2027
    bis Juni 2028 zählt hier der Beginn 2027. Die Kalenderjahrfunktion mit Eingabe 2028 liefert
    oberhalb der Schwelle ein anderes Ergebnis. -/
def tarifWJ (beginn : Datum) (einkommen : Int) : Option Nat :=
  if beginn.gueltig && decide (2024 ≤ beginn.jahr) then
    steuerJahr beginn.jahr einkommen
  else none

theorem tarif_nach_beginn (d : Datum) (e : Int) (hg : d.gueltig = true) (h : 2024 ≤ d.jahr) :
    tarifWJ d e = steuerJahr d.jahr e := by simp [tarifWJ, hg, h]

/-- Eigenständige Mindeststeuer für ein Kalenderjahr ab 2024, keine Gruppe.
    Unbeschränkte Steuerpflicht einer inländischen GmbH oder eines Kreditinstituts
    bzw. Versicherungsunternehmens in Kapitalgesellschaftsform. -/
inductive Fall where
  | gmbh | kreditOderVersicherung
  deriving DecidableEq, Repr

/-- Fall einheitlich im Kalenderjahr. Je Quartal nur volle Steuerpflicht zählen.
    Wechsel im Kalenderjahr sind außerhalb dieses Teilmodells. -/
def minimumJahr (jahr : Nat) (fall : Fall) (voll : Fin 4 → Bool) : Option Nat :=
  if jahr < 2024 then none else
    let satzQ := match fall with
      | .gmbh => mindeststeuerViertel
      | .kreditOderVersicherung => mindestKredit
    some (((List.finRange 4).filter voll).length * satzQ)

example : tarifWJ ⟨2023,7,1⟩ 200000000 = none ∧
    tarifWJ ⟨2027,7,1⟩ 200000000 = some 46000000 ∧
    tarifWJ ⟨2028,1,1⟩ 200000000 = some 47000000 ∧
    minimumJahr 2026 .gmbh (fun _ => true) = some 50000 ∧
    minimumJahr 2026 .kreditOderVersicherung (fun _ => true) = some 545200 ∧
    minimumJahr 2026 .gmbh (fun i => i.val != 0) = some 37500 ∧
    minimumJahr 2026 .gmbh (fun _ => false) = some 0 := by decide
end AustrianLawLean.KStG.Koerperschaftsteuer

namespace AustrianLawLean.Fusionsgrenze
open AustrianLawLean.MinBestG.Ergaenzungssteuer AustrianLawLean.Grundlagen
/- MinBestG 20012474 §§ 3, 58 Abs. 1 und 4 Z 1 lit. a, 79a, 84 Abs. 2.
   Vier unmittelbar vorangehende Berichtsperioden, vor Fusion jeweils
   gleich lang für alle Gruppen. Nur Euroabschlüsse einschließlich
   ausgenommener Einheiten. Keine Teilung. Prüft nur die Umsatzgrenze. -/
structure Vorjahr where
  monate : Nat
  gruppenCent : List Nat

/-- Annahme — MinBestG §§ 3 und 58. Der Umsatztest ist unabhängig von der Mindestkörperschaftsteuer.
    Vorausgesetzt sind vergleichbare Euroabschlüsse und gleich lange Perioden vor der Fusion. -/
def fusion (beginn : Datum) (gemeinsameKontrolle euroAbschluss : Bool)
    (vor : List Vorjahr) (abFusion : List Geschaeftsjahr) : Option Bool :=
  if !beginn.gueltig || beginn.lt ⟨2023,12,31⟩ || !gemeinsameKontrolle || !euroAbschluss ||
      vor.length + abFusion.length != 4 || abFusion.isEmpty || vor.isEmpty then none else
    let anzahl := (vor.headD ⟨0,[]⟩).gruppenCent.length
    if anzahl < 2 || vor.any (fun x => x.monate == 0 || x.gruppenCent.length != anzahl) ||
        abFusion.any (fun x => x.monate == 0) then none else
      some (unterliegt ((vor.map fun x => ⟨x.gruppenCent.sum,x.monate⟩) ++ abFusion))

private def normal : Vorjahr := ⟨12,[40000000000,35000000000]⟩
private def kurz : Vorjahr := ⟨6,[20000000000,20000000000]⟩
private def probe (v : List Vorjahr) := fusion ⟨2026,1,1⟩ true true v (List.replicate 2 ⟨0,12⟩)
example : probe [normal,kurz] = some true ∧
  probe [normal,{kurz with monate := 12}] = some false ∧
  fusion ⟨2026,1,1⟩ true true [] (List.replicate 4 ⟨0,12⟩) = none ∧
  fusion ⟨2023,12,30⟩ true true [normal,kurz] (List.replicate 2 ⟨0,12⟩) = none := by decide
end AustrianLawLean.Fusionsgrenze

namespace AustrianLawLean.KStG.KoerperschaftenUndGruppen
open AustrianLawLean AustrianLawLean.Grundlagen
/- KStG § 24 Abs. 4 Z 1–2, AktG § 7, FlexKapGG § 1 Abs. 2,
   GmbHG § 6. 2026 ohne Gruppe. Volle Quartale bereits ermittelt.
   Keine Minimumsteuer nach MinBestG. -/
inductive Quartal where
  | nichtVoll | gmbh | flexKapG | ag | kreditOderVersicherung
  deriving DecidableEq, Repr

open KStG.Koerperschaftsteuer in
/-- § 7.
    @key 10002070/p7/t1 -/
def viertel : Quartal → Nat
  | .nichtVoll => 0
  | .gmbh | .flexKapG => mindeststeuerViertel
  | .ag => AktG.Grundzuege.mindestGrundkapital / 4 * 5 / 100
  | .kreditOderVersicherung => mindestKredit

/-- Tatsächliche Rechtsform jeweils zu Quartalsbeginn.

    Modellgrenze — KStG § 24 Abs. 4. Die Quartalsfolge erlaubt einen Rechtsformwechsel im
    Kalenderjahr 2026. Die Funktion minimumJahr setzt dagegen eine einheitliche Fallgruppe
    voraus. Den Kalenderbezug muss der Aufrufer sichern. -/
def minimum2026 (jahr : Nat) (q : Fin 4 → Quartal) : Option Nat :=
  if jahr = 2026 then some (((List.finRange 4).map (fun i => viertel (q i))).sum) else none
example : minimum2026 2026 (fun _ => .ag) = some 350000 ∧ minimum2026 2026 (fun _ => .flexKapG) = some 50000 ∧
  minimum2026 2026 (fun i => if i.val < 2 then .gmbh else .ag) = some 200000 := by decide
end AustrianLawLean.KStG.KoerperschaftenUndGruppen
