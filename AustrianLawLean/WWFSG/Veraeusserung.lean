import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Veräußerung von Förderungsdarlehen des Landes Wien (§ 70 WWFSG)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 70 (`LWI40001247`, seit 1. Jänner 2014 im RIS).

Zitate:
* **§ 70 Abs 1 WWFSG:** „Das Land kann öffentliche Wohnbaudarlehen (Förderungsdarlehen), die nach den
  Wohnbauförderungsgesetzen 1954, 1968 und 1984 sowie nach dem I. Hauptstück gewährt wurden, veräußern. Die Veräußerung hat zu
  einem angemessenen Entgelt zu erfolgen.“
* **§ 70 Abs 2 Z 1 WWFSG (Auszug):** „bei Eigenheimen, Eigentumswohnungen oder Heimen a) bei Landesdarlehen nach dem
  Wohnbauförderungsgesetz 1954 sowie nach dem Wohnbauförderungsgesetz 1968, die eine Verzinsung von 1 vH aufweisen, in Höhe
  von 75 vH des aushaftenden Darlehensrestes“; lit b „in Höhe von 70 vH“ (WFG 1968, 0,5 vH); lit c „in Höhe von 80 vH“
  (WFG 1984 und I. Hauptstück).
* **§ 70 Abs 2 Z 2 WWFSG (Auszug):** „bei Mietgegenständen, die den Mietzinsbildungsvorschriften unterliegen a) bei
  Landesdarlehen nach dem Wohnbauförderungsgesetz 1968 mit einer Verzinsung von 1 vH in Höhe von 60 vH des aushaftenden
  Darlehensrestes“; lit b „in Höhe von 50 vH“ (WFG 1968, 0,5 vH); lit c „bei Landesdarlehen nach dem Wohnbauförderungsgesetz
  1984 in Höhe von 80 vH des aushaftenden Darlehensrestes. Erfolgt die Veräußerung erst nach 25 Jahren der Darlehenslaufzeit,
  so gelten 75 vH des aushaftenden Darlehensrestes als angemessen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die gelesene Fassung steht seit dem 1. Jänner 2014 im RIS. Der VfGH (B 1424/94; G 229/94) beurteilte § 70 in einer früheren
Fassung als Regel zur begünstigten Rückzahlung (Privatwirtschaftsverwaltung); diese Fassung ist nicht modelliert.
`jedenfallsAngemessen` gibt `none` für Verkäufe vor dem 1. Jänner 2014.

## Rechtsprechung

Abgefragt (RIS, 25. Dezember 2026): Norm `Wohnbauförderungs- und WohnhaussanierungsG Wr 1989 §70` bei Justiz und VwGH ohne
Treffer, beim VfGH ein Rechtssatz (JFR_10058793_94B01424_01, ECLI:AT:VFGH:1994:B1424.1994) zur früheren Fassung.

## Befunde

* **Die Prozentsätze sind hinreichend, nicht notwendig** (`wwfsg_nie_nein`): Das Gesetz sagt, was jedenfalls angemessen ist; ein
  niedrigeres Entgelt ist damit nicht schon unangemessen. Das Modell antwortet daher nie „nein“.
* **Wofür die 75 vH nach 25 Jahren gelten, lässt die Stellung des Satzes offen** (`spaet_mietwohnung_1968_offen`): Er steht
  nach Z 2 lit c und kann nur lit c, alle drei Buchstaben der Z 2 oder den ganzen Abs 2 (auch Z 1) meinen. Wo die Lesarten
  abweichen, antwortet das Modell offen.
* **Für das Wohnbauförderungsgesetz 1954 und das I. Hauptstück nennt Z 2 keinen Satz** (`miete_ohne_satz`).

**Lesarten und Annahmen:** (1) *Lesart:* „erst nach 25 Jahren der Darlehenslaufzeit“ heißt ab dem Tag nach dem 25. Jahrestag
des Beginns; am Jahrestag selbst ist offen. (2) Ob „die eine Verzinsung von 1 vH aufweisen“ in Z 1 lit a auch die Darlehen nach
dem WFG 1954 betrifft, ist offen; das Modell verlangt für 1954 den Zinssatz von 1 vH für ein Ja und antwortet sonst offen.

## Nicht modelliert

* § 70 Abs 3 (Interessensbekundung), die Ermittlung des Darlehensrestes, andere Wege zu einem angemessenen Entgelt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 70 WWFSG (Veräußerung von Förderungsdarlehen) | `wwfsg_nie_nein`, `spaet_mietwohnung_1968_offen`

namespace AustrianLawLean.WWFSG.Veraeusserung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Seit diesem Tag steht die gelesene Fassung im RIS. -/
def inkraftRis : Datum := ⟨2014, 1, 1⟩

/-- Art des Objekts (§ 70 Abs 2 Z 1 und 2). -/
inductive Objekt where
  /-- Z 1: Eigenheim, Eigentumswohnung oder Heim. -/
  | eigentum
  /-- Z 2: Mietgegenstand, der den Mietzinsbildungsvorschriften unterliegt. -/
  | miete
  deriving DecidableEq, Repr

/-- Die Förderung, nach der das Darlehen gewährt wurde (§ 70 Abs 1). -/
inductive Darlehensart where
  | wfg1954
  | wfg1968
  | wfg1984
  | hauptstueckI
  deriving DecidableEq, Repr

/-- § 70 Abs 2: der Satz der Liste in vH; `zins10` ist die Verzinsung in Zehntelprozent. `none`: Die Liste nennt keinen. -/
def listenSatz : Objekt → Darlehensart → Nat → Option Nat
  | .eigentum, .wfg1954, z => if z = 10 then some 75 else none
  | .eigentum, .wfg1968, z => if z = 10 then some 75 else if z = 5 then some 70 else none
  | .eigentum, .wfg1984, _ => some 80
  | .eigentum, .hauptstueckI, _ => some 80
  | .miete, .wfg1968, z => if z = 10 then some 60 else if z = 5 then some 50 else none
  | .miete, .wfg1984, _ => some 80
  | .miete, _, _ => none

/-- Entgelt mindestens `satz` vH des aushaftenden Rests? -/
def erreicht (entgelt rest satz : Nat) : Bool := decide (rest * satz ≤ entgelt * 100)

/-- Lesart des Satzes nach Z 2 lit c, wann er eingreift: nach dem 25. Jahrestag. -/
def nach25 (laufzeitBeginn verkauf : Datum) : Wertung :=
  if Datum.lt (Datum.plusJahre laufzeitBeginn 25) verkauf then .ja
  else if verkauf = Datum.plusJahre laufzeitBeginn 25 then .offen
  else .nein

/-- Jedenfalls angemessen nach einem festen Satz (nie „nein“). -/
def urteil (entgelt rest : Nat) : Option Nat → Wertung
  | some s => if erreicht entgelt rest s then .ja else .offen
  | none => .offen

/-- § 70 Abs 2: Gilt das Entgelt (in Cent, für den Rest `rest`) jedenfalls als angemessen? `zins10` in Zehntelprozent. Nach 25
    Jahren werden drei Lesarten des Satzes über die 75 vH gerechnet (nur Z 2 lit c, ganze Z 2, ganzer Abs 2); stimmen sie
    überein, steht das Ergebnis fest, sonst ist es offen. `none` vor 2014. -/
def jedenfallsAngemessen (verkauf laufzeitBeginn : Datum) (o : Objekt) (a : Darlehensart) (zins10 entgelt rest : Nat) :
    Option Wertung :=
  if Datum.lt verkauf inkraftRis then none
  else
    let satz := listenSatz o a zins10
    let frueh := urteil entgelt rest satz
    let spaet75 := urteil entgelt rest (some 75)
    let nurC : Wertung := if o = .miete && a = .wfg1984 then spaet75 else frueh
    let ganzeZ2 : Wertung := if o = .miete && satz.isSome then spaet75 else frueh
    let ganzerAbs : Wertung := if satz.isSome then spaet75 else frueh
    let spaet : Wertung := if nurC = ganzeZ2 && ganzeZ2 = ganzerAbs then nurC else .offen
    some (match nach25 laufzeitBeginn verkauf with
      | .nein => frueh
      | .ja => spaet
      | .offen => if spaet = frueh then frueh else .offen)

/-- WFG 1968 mit 1 vH, Eigentumswohnung: 75 vH von 100 000 Euro. -/
example : jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .eigentum .wfg1968 10 7500000 10000000 = some .ja ∧
    jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .eigentum .wfg1968 10 7499999 10000000 = some .offen ∧
    jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .eigentum .wfg1968 5 7000000 10000000 = some .ja ∧
    jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .eigentum .wfg1984 0 8000000 10000000 = some .ja ∧
    jedenfallsAngemessen ⟨2013, 12, 31⟩ ⟨1990, 1, 1⟩ .eigentum .wfg1984 0 8000000 10000000 = none := by decide

/-- Mietwohnung nach WFG 1984: nach 25 Jahren reichen 75 vH, davor nicht. -/
example : jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨1990, 1, 1⟩ .miete .wfg1984 0 7500000 10000000 = some .ja ∧
    jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .miete .wfg1984 0 7500000 10000000 = some .offen := by decide

/-- **Satz (offene Lesart):** Mietwohnung nach WFG 1968 (1 vH), nach 25 Jahren: 60 vH sind offen, 75 vH jedenfalls
    angemessen; davor genügen 60 vH. -/
theorem spaet_mietwohnung_1968_offen :
    jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨1990, 1, 1⟩ .miete .wfg1968 10 6000000 10000000 = some .offen ∧
    jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨1990, 1, 1⟩ .miete .wfg1968 10 7500000 10000000 = some .ja ∧
    jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .miete .wfg1968 10 6000000 10000000 = some .ja := by decide

/-- **Satz (kein Satz für 1954 und I. Hauptstück bei Mietwohnungen), ausgewiesen** (entfaltet nur die Definition). -/
theorem miete_ohne_satz (z : Nat) : listenSatz .miete .wfg1954 z = none ∧ listenSatz .miete .hauptstueckI z = none :=
  ⟨rfl, rfl⟩

/-- Hilfssatz: `urteil` ist nie `nein`. -/
theorem urteil_nie_nein (e r : Nat) (s : Option Nat) : urteil e r s ≠ .nein := by
  cases s with
  | none => simp [urteil]
  | some s => simp only [urteil]; split <;> simp

/-- **Satz (nie „nein“):** Die Liste nennt nur, was jedenfalls angemessen ist. -/
theorem wwfsg_nie_nein (v b : Datum) (o : Objekt) (a : Darlehensart) (z e r : Nat) :
    jedenfallsAngemessen v b o a z e r ≠ some .nein := by
  unfold jedenfallsAngemessen
  split
  · simp
  · have h1 : ∀ s, urteil e r s ≠ .nein := urteil_nie_nein e r
    have h3 : ∀ (c : Prop) [Decidable c] (x y : Wertung), x ≠ .nein → y ≠ .nein → (if c then x else y) ≠ .nein := by
      intro c _ x y hx hy; split <;> assumption
    have ho : Wertung.offen ≠ .nein := by decide
    simp only [ne_eq, Option.some.injEq]
    split
    · exact h1 _
    · exact h3 _ _ _ (h3 _ _ _ (h1 _) (h1 _)) ho
    · exact h3 _ _ _ (h1 _) ho

example : jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .miete .wfg1954 10 0 10000000 ≠ some .nein :=
  wwfsg_nie_nein _ _ _ _ _ _ _

end AustrianLawLean.WWFSG.Veraeusserung
