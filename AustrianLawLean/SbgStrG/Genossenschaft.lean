import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landesstraßengesetz 1972: Straßengenossenschaft (§§ 32 bis 34)

Fassung: RIS, Landesrecht Salzburg, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 10000206.
Geltende Dokumente: § 31 `LSB40002901`, § 32 `LSB40002903`, § 34 `LSB40002905`, § 35 `LSB40002906` (seit 1. 10. 2001), § 33 `LSB40004254`
(seit 18. 10. 2002).
Zitate (RIS, Landesrecht Salzburg, Gesetzesnummer 10000206):
* **§ 32 Abs 4:** „Die Straßenrechtsbehörde kann von Amts wegen eine Straßengenossenschaft bilden, wenn a) der Straße eine Verkehrsbedeutung nach § 31 Abs. 1 zukommt und b) die Straße für alle in die Straßengenossenschaft einzubeziehenden Interessenten einen verkehrsmäßigen Vorteil bringt.“
* **§ 32 Abs 5 Satz 1:** „Die Straßenrechtsbehörde hat auf Antrag eines Interessenten eine Straßengenossenschaft zu bilden, wenn der Straße eine Verkehrsbedeutung nach § 31 Abs. 1 zukommt und die einfache Mehrheit der Interessenten, auf die mehr als 50 % der Beitragsanteile (§ 34) entfallen würden, der Bildung der Straßengenossenschaft zustimmt.“
* **§ 33 Abs 3 Satz 1 und 2:** „Steht ein Grundstück im Sinn des § 32 Abs. 3 lit. a im Eigentum mehrerer Personen, gilt die Gesamtheit der Miteigentümer als ein Interessent. Bei Abstimmungen zählen unterschiedliche Stimmabgaben als Ablehnung, wenn in der Satzung nicht anderes geregelt ist.“
* **§ 34 Abs 3:** „Haben sich die Grundlagen, die für die Festsetzung des Beitragsschlüssels maßgebend waren, wesentlich geändert, kann der Beitragsschlüssel durch Beschluss der Vollversammlung neu festgesetzt werden; auf Antrag eines Interessenten hat eine Neufestsetzung zu erfolgen.“
* **§ 35 Abs 1 Satz 1:** „Der Rechtsnachfolger eines Interessenten tritt in sämtliche Rechte und Pflichten ein, die sich aus dessen Mitgliedschaft zur Straßengenossenschaft ergeben.“
* **§ 35 Abs 2:** „Für die im Zeitpunkt der Rechtsnachfolge ausstehenden Beitragsleistungen haften der Interessent und sein Nachfolger zur ungeteilten Hand.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die modellierten Bestimmungen gelten in diesen Fassungen seit 1. 10. 2001 (§ 33 seit 18. 10. 2002); die Funktionen mit Stichtag beginnen
einheitlich am 18. 10. 2002.
§ 47 Abs 5 bis 7 lassen für Weggenossenschaften und Konkurrenzstraßen, die am 1. 10. 2001 bestanden, Übergangsrecht gelten; § 47 Abs 6 wendet
das alte Recht auf damals beschlossene Satzungen an. Für solche Altfälle sagt das Modell nichts.

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Lesarten

* **§ 32 Abs 5 Satz 1:** Gelesen werden zwei Erfordernisse: mehr als die Hälfte der Interessenten (Köpfe) und die Zustimmenden halten mehr als
  50 % der Beitragsanteile. Miteigentümer eines Grundstücks zählen als ein Interessent (§ 33 Abs 3 Satz 1).
* **§ 33 Abs 3:** Was gilt, wenn ein Miteigentümer gar nicht abstimmt, sagt das Gesetz nicht; `stimmen` enthält nur abgegebene Stimmen.
* **§ 32 Abs 3 und 5:** Wer als Interessent in Betracht kommt, ist eine Vorfrage; das Modell nimmt die Zahlen.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze): VwGH und Justiz zu ‚LStG Slbg 1972‘ §§ 32 und 33: 0 Treffer. § 34 wurde nicht abgefragt. Das Modell
folgt dem Wortlaut.

## Nicht modelliert

* § 32 Abs 2: Voraussetzungen der Genehmigung einer Vereinbarung (Verkehrsbedeutung, Grundverträge, Satzung); Prüfung durch die Behörde
* § 32 Abs 3: Kreis der Interessenten
* § 32 Abs 6: mündliche Verhandlung mit zweiwöchigem Anschlag, ohne Rechtsfolge
* § 34 Abs 2: Festsetzung des Schlüssels nach verkehrsmäßigem Vorteil, ohne Gewichtung
* § 34 Abs 4: Einbringung im Verwaltungsweg
* § 35 Abs 1: der Nachfolger tritt ein und hat dies unverzüglich mitzuteilen; ohne Eingaben, nicht gerechnet
* § 35 Abs 2: Gesamtschuld von Vorgänger und Nachfolger für Rückstände; keine eigene Rechnung
* §§ 36 und 37 (nachträgliche Einbeziehung und Ausscheiden): darunter rechenbar der nachträgliche Beitrag nach dem Zeitwert (§ 36 Abs 4) und die
  Erstattung beim Ausscheiden innerhalb von zehn Jahren mit zehn Prozent Abschreibung je begonnenem Jahr (§ 37 Abs 4), offen für ein weiteres Paket
* §§ 38 und 39 (nicht gerechnet).
-/

-- Modultabelle: §§ 32 bis 34 Sbg. Landesstraßengesetz 1972 (Straßengenossenschaft: Bildung, Miteigentümer, Beitragsschlüssel) | `zwangsbildung_braucht_anteile`, `miteigentuemer_uneinig_ist_nein`

namespace AustrianLawLean.SbgStrG.Genossenschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 32: Bildung -/

/-- Ein Antrag auf Bildung: Interessenten nach Köpfen und Beitragsanteile als Bruch. -/
structure Antrag where
  /-- Die Straße hat eine Verkehrsbedeutung nach § 31 Abs 1. -/
  verkehrsbedeutung : Wertung
  /-- Zahl der Interessenten. -/
  interessenten : Nat
  /-- Zahl der zustimmenden Interessenten. -/
  zustimmend : Nat
  /-- Beitragsanteile der Zustimmenden (Zähler). -/
  anteil : Nat
  /-- Summe aller Beitragsanteile (Nenner). -/
  gesamt : Nat

/-- **§ 32 Abs 5 Satz 1**: Hat die Straßenrechtsbehörde auf Antrag eine Genossenschaft zu bilden? `none`, wenn die Zahlen nicht möglich sind.
    `ja`: Sie muss; `nein`: eine Pflicht besteht nicht. -/
def bildungPflicht (a : Antrag) : Option Wertung :=
  if a.interessenten < a.zustimmend || a.gesamt == 0 || a.gesamt < a.anteil
      || (a.zustimmend == a.interessenten && a.anteil < a.gesamt) then none
  else some (Wertung.und a.verkehrsbedeutung
    (Wertung.ofBool (decide (a.interessenten < 2 * a.zustimmend) && decide (a.gesamt < 2 * a.anteil))))

/-- **Mit höchstens der Hälfte der Anteile ist die Behörde nie verpflichtet**, so viele Köpfe auch zustimmen. -/
theorem zwangsbildung_braucht_anteile (a : Antrag) (h : 2 * a.anteil ≤ a.gesamt) : bildungPflicht a ≠ some ja := by
  unfold bildungPflicht
  split
  · simp
  · have hh : decide (a.gesamt < 2 * a.anteil) = false := by simp; omega
    simp only [hh, Bool.and_false]
    cases a.verkehrsbedeutung <;> simp [Wertung.und, Wertung.ofBool]

/-- Drei von fünf Interessenten mit 60 % (Beispiel). -/
def beispiel : Antrag := ⟨ja, 5, 3, 600, 1000⟩

example : bildungPflicht beispiel = some ja ∧ bildungPflicht { beispiel with anteil := 500 } = some nein
    ∧ bildungPflicht { beispiel with anteil := 5004, gesamt := 10000 } = some ja ∧ bildungPflicht { beispiel with zustimmend := 2 } = some nein
    ∧ bildungPflicht ⟨ja, 4, 2, 900, 1000⟩ = some nein ∧ bildungPflicht { beispiel with verkehrsbedeutung := offen } = some offen
    ∧ bildungPflicht { beispiel with zustimmend := 6 } = none ∧ bildungPflicht { beispiel with anteil := 1001 } = none
    ∧ bildungPflicht { beispiel with zustimmend := 5 } = none ∧ bildungPflicht { beispiel with gesamt := 0 } = none := by decide
example : bildungPflicht ⟨ja, 5, 3, 500, 1000⟩ ≠ some ja := zwangsbildung_braucht_anteile _ (by decide)

/-- **§ 32 Abs 4**: Darf die Behörde von Amts wegen bilden? Verkehrsbedeutung **und** Vorteil für alle einzubeziehenden Interessenten. -/
def vonAmtsWegenZulaessig (verkehrsbedeutung vorteilFuerAlle : Wertung) : Wertung := Wertung.und verkehrsbedeutung vorteilFuerAlle

/-! ## § 33 Abs 3: Miteigentümer -/

/-- **§ 33 Abs 3 Satz 1 und 2**: die Stimme eines Grundstücks mit mehreren Miteigentümern, die einheitlich mit `true` (Zustimmung) oder
    `false` stimmen. Sind die Stimmen verschieden und die Satzung schweigt, zählt das als Ablehnung. `none` ohne Stimmen; `satzungRegeltAnders`
    lässt das Modell offen. -/
def grundstuecksStimme (satzungRegeltAnders : Bool) (stimmen : List Bool) : Option Bool :=
  if stimmen.isEmpty then none
  else if stimmen.all id then some true
  else if stimmen.all (! ·) then some false
  else if satzungRegeltAnders then none
  else some false

/-- **Uneinige Miteigentümer lehnen ab**, wenn die Satzung nichts anderes sagt. -/
theorem miteigentuemer_uneinig_ist_nein (l : List Bool) (h1 : l.all id = false) (hne : l ≠ []) :
    grundstuecksStimme false l = some false := by
  have he : l.isEmpty = false := by cases l <;> simp_all
  unfold grundstuecksStimme
  rw [he, h1]
  simp

example : grundstuecksStimme false [true, true] = some true ∧ grundstuecksStimme false [false, false] = some false
    ∧ grundstuecksStimme false [true, false] = some false ∧ grundstuecksStimme true [true, false] = none
    ∧ grundstuecksStimme false [] = none ∧ vonAmtsWegenZulaessig ja nein = nein ∧ vonAmtsWegenZulaessig ja ja = ja := by decide
example : grundstuecksStimme false [false, true, true] = some false := miteigentuemer_uneinig_ist_nein _ (by decide) (by decide)

/-! ## § 34 Abs 3 -/

/-- **§ 34 Abs 3**: Muss oder darf der Beitragsschlüssel neu festgesetzt werden? Bei wesentlicher Änderung der Grundlagen: auf Antrag eines
    Interessenten muss er neu festgesetzt werden, sonst kann die Vollversammlung es beschließen. -/
inductive Neufestsetzung where
  /-- Sie muss erfolgen. -/
  | muss
  /-- Die Vollversammlung kann sie beschließen. -/
  | kann
  /-- § 34 Abs 3 gibt keine Neufestsetzung. -/
  | keine
  /-- Offen, ob die Änderung wesentlich ist. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 34 Abs 3**. -/
def neufestsetzung (wesentlichGeaendert : Wertung) (antrag : Bool) : Neufestsetzung :=
  match wesentlichGeaendert with
  | .ja => if antrag then .muss else .kann
  | .nein => .keine
  | .offen => .offen

example : neufestsetzung ja true = .muss ∧ neufestsetzung ja false = .kann ∧ neufestsetzung nein true = .keine
    ∧ neufestsetzung offen true = .offen := by decide

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2002, 10, 18⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts_sbg_genossenschaft {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 32 Abs 5 Satz 1**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def bildungPflichtAm (stichtag : Datum) (a : Antrag) : Option (Option Wertung) := amStichtag stichtag (bildungPflicht a)

/-- **§ 32 Abs 4**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def vonAmtsWegenZulaessigAm (stichtag : Datum) (verkehrsbedeutung vorteilFuerAlle : Wertung) : Option (Wertung) := amStichtag stichtag (vonAmtsWegenZulaessig verkehrsbedeutung vorteilFuerAlle)

/-- **§ 33 Abs 3**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def grundstuecksStimmeAm (stichtag : Datum) (satzungRegeltAnders : Bool) (stimmen : List Bool) : Option (Option Bool) := amStichtag stichtag (grundstuecksStimme satzungRegeltAnders stimmen)

/-- **§ 34 Abs 3**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def neufestsetzungAm (stichtag : Datum) (wesentlichGeaendert : Wertung) (antrag : Bool) : Option (Neufestsetzung) := amStichtag stichtag (neufestsetzung wesentlichGeaendert antrag)

example : bildungPflichtAm ⟨2002, 10, 17⟩ beispiel = none ∧ bildungPflichtAm ⟨2002, 10, 18⟩ beispiel = some (some Wertung.ja) := by decide
example : vonAmtsWegenZulaessigAm ⟨2002, 10, 17⟩ .ja .ja = none ∧ vonAmtsWegenZulaessigAm ⟨2002, 10, 18⟩ .ja .ja = some (Wertung.ja) := by decide
example : grundstuecksStimmeAm ⟨2002, 10, 17⟩ false [true] = none ∧ grundstuecksStimmeAm ⟨2002, 10, 18⟩ false [true] = some (some true) := by decide
example : neufestsetzungAm ⟨2002, 10, 17⟩ .ja true = none ∧ neufestsetzungAm ⟨2002, 10, 18⟩ .ja true = some (Neufestsetzung.muss) := by decide

end AustrianLawLean.SbgStrG.Genossenschaft
