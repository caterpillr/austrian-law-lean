import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wie weit darf die Polizei gehen? (§§ 28 bis 29 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 28 (`NOR40010885`), § 28a (`NOR40010886`) und § 29 (`NOR40010887`) in Kraft ab 1. Oktober 2000.

* **Ohne Eingriff in Rechte** darf die Polizei für ihre Aufgaben alle rechtlich zulässigen Mittel einsetzen, etwa Streife gehen oder jemanden ansprechen.
* **Mit Eingriff** braucht sie eine Befugnis im Gesetz, der Eingriff muss nötig sein, und er muss verhältnismäßig sein.
* **Das mildeste Mittel:** Führen mehrere Wege zum Ziel, muss sie den nehmen, der voraussichtlich am wenigsten belastet.
* **Aufhören:** Ist das Ziel erreicht oder so nicht erreichbar, muss sie den Zwang beenden.
* **Menschen vor Sachen:** Leben und Gesundheit gehen anderen Gütern vor.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 28, 28a und 29 SPG; die neuesten und die meistzitierten Rechtssätze gelesen.

* **VwGH 97/01/0448** (Dokumentnummer `JWR_1997010448_19980729X04`), zur früheren, wortgleichen Regel in § 28 Abs 2: Ohne Befugnis bleibt es bei »nicht eingreifenden Mitteln«.
* **VwGH 97/01/0793** (Dokumentnummer `JWR_1997010793_19981216X03`), zu Fingerabdrücken und Fotos: Der Eingriff setzt voraus, »dass andere Mittel nicht ausreichen oder ihr Einsatz unverhältnismäßig wäre und dass die Verhältnismäßigkeit zum Anlass und zum angestrebten Erfolg gewahrt bleibt«.
* **VwGH Ra 2023/01/0304** (`ECLI:AT:VWGH:2024:RA2023010304.L07`): Beurteilt wird das »aus dem Blickwinkel der einschreitenden Exekutivbeamten«, nicht im Nachhinein.
* **VwGH Ra 2023/01/0304** (`ECLI:AT:VWGH:2024:RA2023010304.L08`), zum Ausziehen bei der Durchsuchung: »mit abnehmendem Gefährdungspotenzial« wird eine solche Maßnahme unverhältnismäßig.
* **VfGH B835/07** (Dokumentnummer `JFR_09928795_07B00835_01`): Auch eine fremdenpolizeiliche Überprüfung in einer Wohnung um 1.20 Uhr ist an der Verhältnismäßigkeit zu messen. Die Annahme, es gebe »keine Vorschriften« dagegen, war falsch.
* **VfGH G76/12** (Dokumentnummer `JFR_20130312_13G00076_01`): §§ 28a, 29 und 51 schreiben »die Verhältnismäßigkeit als einen allgemeinen und stets zu beachtenden Grundsatz« fest.

## Befunde

* **Nicht jede Befugnis reicht** (`spg_eingriff`): Auch wenn das Gesetz eine Maßnahme erlaubt, ist sie verboten, wenn sie unnötig oder unverhältnismäßig ist.
* **Auf das Ziel kommt es an** (`spg_mildestes_mittel`): Ein milderes Mittel, das nicht zum Ziel führt, muss die Polizei nicht wählen.
* **Zwang endet mit dem Ziel** (`spg_zwang_beenden`): Er endet auch, wenn sich zeigt, dass er nichts bringt.

## Auslegung

* **Verhältnismäßigkeit:** Ob der Erfolg in einem vertretbaren Verhältnis zum Schaden steht, lässt sich nicht ausrechnen. Es bleibt Eingabe; das Modell verlangt nur, dass kein Punkt des § 29 Abs 2 fehlt.
* **Bedacht nehmen:** § 29 Abs 2 Z 2 und 4 verlangen, dass die Polizei die Lage des Betroffenen berücksichtigt. Das Modell fragt, ob sie es getan hat.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p28a/abs1: siehe `SPG.Gefahrenabwehr`; Gefahrenerforschung.
* Der Einsatz von Waffen (Waffengebrauchsgesetz 1969, siehe `WaffGG.Waffengebrauch`) und die Regeln für unmittelbaren Zwang in § 50 SPG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28 bis 29 SPG, VwGH 97/01/0448, 97/01/0793, Ra 2023/01/0304 | `spg_eingriff`, `spg_verhaeltnismaessig`, `spg_mildestes_mittel`, `spg_mildestes_ist_mild`, `spg_zwang_beenden`, `spg_vorrang`

namespace AustrianLawLean.SPG.Verhaeltnismaessigkeit

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Punkte, die nach § 29 zusammen erfüllt sein müssen. -/
structure Abwaegung where
  /-- Unter mehreren zielführenden Befugnissen die, die am wenigsten beeinträchtigt; siehe `mildestes`. -/
  mildestesMittel : Wertung
  /-- Berücksichtigt, ob die Maßnahme einen Unbeteiligten trifft oder den, von dem die Gefahr ausgeht. -/
  beteiligungBeruecksichtigt : Wertung
  /-- Der angestrebte Erfolg steht in einem vertretbaren Verhältnis zu den voraussichtlichen Schäden und Gefährdungen. -/
  erfolgVertretbar : Wertung
  /-- Rechte und schutzwürdige Interessen werden geschont. -/
  geschont : Wertung
  deriving DecidableEq, Repr

/-- § 29 Abs 1 und 2: Ist der Eingriff verhältnismäßig?
    * @key p29/abs1
    * @key p29/abs2/satz1
    * @key p29/abs2/z2
    * @key p29/abs2/z3
    * @key p29/abs2/z4 -/
def Abwaegung.verhaeltnismaessig (a : Abwaegung) : Wertung :=
  und a.mildestesMittel (und a.beteiligungBeruecksichtigt (und a.erfolgVertretbar a.geschont))

structure Massnahme where
  /-- Sie dient einer Aufgabe nach dem SPG. -/
  aufgabe : Wertung
  /-- Sie greift in Rechte eines Menschen ein. -/
  eingriff : Wertung
  /-- Das SPG sieht die Befugnis vor, und ihre Voraussetzungen liegen vor. -/
  befugnis : Wertung
  /-- Andere Mittel reichen aus. -/
  andereReichen : Wertung
  /-- Andere Mittel einzusetzen stünde außer Verhältnis zum sonst gebotenen Eingriff. -/
  andereUnverhaeltnismaessig : Wertung
  verhaeltnismaessig : Wertung
  /-- Das Mittel ist sonst rechtlich zulässig. -/
  sonstZulaessig : Wertung
  deriving DecidableEq, Repr

/-- § 28a Abs 2 und 3, § 29 Abs 1: Darf die Polizei das tun?
    * @key p28a/abs2
    * @key p28a/abs3 -/
def Massnahme.erlaubt (m : Massnahme) : Wertung :=
  let mitEingriff := und m.befugnis (und (oder (nicht m.andereReichen) m.andereUnverhaeltnismaessig) m.verhaeltnismaessig)
  und m.aufgabe (und m.sonstZulaessig (oder (nicht m.eingriff) mitEingriff))

/-- Ein Mittel zur Wahl. -/
structure Mittel where
  zielfuehrend : Bool
  /-- Wie stark es den Betroffenen voraussichtlich beeinträchtigt; nur der Vergleich zählt. -/
  belastung : Nat
  deriving DecidableEq, Repr

/-- § 29 Abs 2 Z 1: Welches Mittel muss die Polizei wählen? Unter den zielführenden das mit der geringsten Belastung; `none`, wenn keines zum Ziel führt.
    * @key p29/abs2/z1 -/
def mildestes : List Mittel → Option Mittel
  | [] => none
  | m :: rest => match mildestes rest with
    | none => if m.zielfuehrend then some m else none
    | some b => if m.zielfuehrend && decide (m.belastung ≤ b.belastung) then some m else some b

/-- § 29 Abs 2 Z 5: Muss die Polizei den Zwang beenden?
    * @key p29/abs2/z5 -/
def mussZwangBeenden (zielErreicht soNichtErreichbar : Wertung) : Wertung := oder zielErreicht soNichtErreichbar

inductive Gut where
  /-- Leben und Gesundheit von Menschen. -/
  | mensch
  /-- Etwa Eigentum. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 28: Was schützt die Polizei zuerst, wenn beides zugleich bedroht ist und nur eines geht?
    * @key p28/t1 -/
def zuerst (a b : Gut) : Gut := if a == .mensch || b == .mensch then .mensch else .anderes

/-- Befund: Ohne Eingriff braucht es keine Befugnis. Mit Eingriff braucht es Befugnis, Notwendigkeit und Verhältnismäßigkeit. -/
theorem spg_eingriff :
    let m : Massnahme := ⟨ja, ja, ja, nein, nein, ja, ja⟩
    m.erlaubt = ja ∧ { m with befugnis := nein }.erlaubt = nein ∧ { m with befugnis := nein, eingriff := nein }.erlaubt = ja ∧ { m with andereReichen := ja }.erlaubt = nein ∧
    { m with andereReichen := ja, andereUnverhaeltnismaessig := ja }.erlaubt = ja ∧ { m with verhaeltnismaessig := nein }.erlaubt = nein ∧
    { m with verhaeltnismaessig := offen }.erlaubt = offen ∧ { m with aufgabe := nein }.erlaubt = nein ∧
    { m with eingriff := nein, sonstZulaessig := nein }.erlaubt = nein := by
  decide

/-- Jeder Punkt des § 29 Abs 2 zählt. -/
theorem spg_verhaeltnismaessig :
    let a : Abwaegung := ⟨ja, ja, ja, ja⟩
    a.verhaeltnismaessig = ja ∧ { a with mildestesMittel := nein }.verhaeltnismaessig = nein ∧ { a with beteiligungBeruecksichtigt := nein }.verhaeltnismaessig = nein ∧
    { a with erfolgVertretbar := nein }.verhaeltnismaessig = nein ∧ { a with geschont := nein }.verhaeltnismaessig = nein ∧ { a with erfolgVertretbar := offen }.verhaeltnismaessig = offen := by
  decide

/-- Befund: Bitten hilft hier nicht, Festhalten und Festnehmen schon: die Polizei muss sich mit dem Festhalten begnügen. -/
theorem spg_mildestes_mittel :
    mildestes [⟨false, 1⟩, ⟨true, 5⟩, ⟨true, 9⟩] = some ⟨true, 5⟩ ∧ mildestes [⟨true, 9⟩, ⟨true, 5⟩] = some ⟨true, 5⟩ ∧ mildestes [⟨true, 1⟩, ⟨true, 5⟩] = some ⟨true, 1⟩ ∧
    mildestes [⟨false, 1⟩] = none ∧ mildestes [] = none := by
  decide

/-- Das gewählte Mittel belastet nie stärker als irgendein anderes zielführendes Mittel aus der Liste. -/
theorem spg_mildestes_ist_mild (l : List Mittel) (b : Mittel) (h : mildestes l = some b) : ∀ m ∈ l, m.zielfuehrend = true → b.belastung ≤ m.belastung := by
  induction l generalizing b with
  | nil => simp
  | cons a rest ih =>
    intro m hm hz
    simp only [mildestes] at h
    cases hr : mildestes rest with
    | none =>
      have leer : ∀ l : List Mittel, mildestes l = none → ∀ x ∈ l, x.zielfuehrend = false := by
        intro l; induction l with
        | nil => simp
        | cons c t iht =>
          intro hc x hx
          simp only [mildestes] at hc
          cases ht : mildestes t with
          | none =>
            rw [ht] at hc
            rcases List.mem_cons.mp hx with rfl | hx
            · cases hq : x.zielfuehrend <;> simp_all
            · exact iht ht x hx
          | some d => rw [ht] at hc; simp only at hc; split at hc <;> simp at hc
      rw [hr] at h
      rcases List.mem_cons.mp hm with rfl | hm
      · simp [hz] at h; subst h; exact Nat.le_refl _
      · simp [leer rest hr m hm] at hz
    | some d =>
      rw [hr] at h; simp only at h
      have hd := ih d hr
      split at h
      · rename_i hc
        simp at hc h; subst h
        rcases List.mem_cons.mp hm with rfl | hm
        · exact Nat.le_refl _
        · exact Nat.le_trans hc.2 (hd m hm hz)
      · rename_i hc
        simp at h; subst h
        rcases List.mem_cons.mp hm with rfl | hm
        · simp [hz] at hc; omega
        · exact hd m hm hz

/-- Befund: Zwang endet, wenn das Ziel erreicht ist oder so nicht erreicht werden kann. -/
theorem spg_zwang_beenden : mussZwangBeenden ja nein = ja ∧ mussZwangBeenden nein ja = ja ∧ mussZwangBeenden nein nein = nein := by decide

/-- Menschen gehen vor Sachen. -/
theorem spg_vorrang : zuerst .anderes .mensch = .mensch ∧ zuerst .mensch .anderes = .mensch ∧ zuerst .anderes .anderes = .anderes := by decide

end AustrianLawLean.SPG.Verhaeltnismaessigkeit
