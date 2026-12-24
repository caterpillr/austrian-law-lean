import AustrianLawLean.Grundlagen.Datum

/-!
# Bemessungsgrundlage im Exekutionsverfahren (Art. 1 § 19 GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 19 (`NOR40177051`). Übergang: Art. VI Z 62.

Zitate:
* **Art. 1 § 19 GGG:**
  * Art 1 § 19 Abs 1: „Im Exekutionsverfahren ist Bemessungsgrundlage der Betrag des durchzusetzenden oder zu sichernden Anspruches.“
  * Art 1 § 19 Abs 2 Satz 1: „Für die Bewertung des Anspruches gelten die §§ 14 bis 17 und Tarifpost 7 Anmerkung 1 sinngemäß.“
  * Art 1 § 19 Abs 2 Satz 2: „Ist dem Exekutionsverfahren ein denselben Anspruch betreffender Zivilprozeß vorausgegangen, so bleibt der in diesem Prozeß maßgebende Wert des Streitgegenstandes auch im Exekutionsverfahren für die Bewertung des durchzusetzenden oder zu sichernden Anspruches maßgebend.“
  * Art 1 § 19 Abs 2 Satz 3: „Betrifft jedoch das Exekutionsverfahren nur einen Teil des ursprünglichen Streitgegenstandes, so kommt nur der Wert dieses Teiles in Betracht.“
  * Art 1 § 19 Abs 2 Satz 4: „Wird die Exekution nicht zur Hereinbringung eines Geldanspruches geführt, so hat in diesen Fällen der betreibende Gläubiger den Teilwert im Exekutionsantrag anzuführen; unterläßt er dies, ist der Bemessung der Pauschalgebühr für das Exekutionsverfahren der für den vorangegangenen Zivilprozeß maßgebende Wert des Streitgegenstandes zugrunde zu legen.“
  * Art 1 § 19 Abs 2 Satz 5: „Prozeßkosten oder Nebengebühren sind nur dann zu berücksichtigen, wenn sie allein den Gegenstand des durchzusetzenden oder zu sichernden Anspruches bilden.“
  * Art 1 § 19 Abs 3 Satz 1: „§ 18 Abs. 2 Z 1 gilt sinngemäß.“
  * Art 1 § 19 Abs 3 Satz 2: „Der Rechtsmittelwerber hat das Rechtsmittelinteresse in der Rechtsmittelschrift zu bewerten; unterlässt er dies, ist der Bemessung der Pauschalgebühr für das Rechtsmittelverfahren die Bemessungsgrundlage des erstinstanzlichen Verfahrens zu Grunde zu legen.“
  * Art 1 § 19 Abs 4: „Eine Änderung der Bemessungsgrundlage für die Pauschalgebühren tritt nicht ein, wenn das Exekutionsverfahren auf einen Teil des vollstreckbaren oder zu sichernden Anspruches eingeschränkt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung gelesen; zu § 19 wurde nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 19 Abs 2 Satz 1 verweist auf §§ 14 bis 17, die bei Geld wiederum den Betrag nehmen; Satz 2 lässt den Wert des Vorprozesses vorgehen.

## Befunde

* **Wer die Exekution auf einen Teil einschränkt, zahlt dadurch nicht weniger** (`ggg19_rechtsmittel_und_einschraenkung`).

**Annahmen:** Höhe des Anspruchs, der Nebengebühren, der Wert im Vorprozess und der Teilwert sind Eingaben.

## Nicht modelliert

* § 19 Abs 3 Satz 1 (Verweis auf § 18 Abs 2 Z 1), die Gebühr nach TP 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 GGG | `ggg19_anspruch`, `ggg19_ohne_vorprozess`

namespace AustrianLawLean.GGG.Exekution

open AustrianLawLean.Grundlagen (Datum)

/-- § 19 idF BGBl. I Nr. 156/2015. -/
def lesestand : Datum := ⟨2016, 1, 1⟩

/-- Die Forderung im Exekutionsantrag. -/
structure Exekutionsfall where
  /-- Durchzusetzende oder zu sichernde Hauptforderung ohne Kosten und Nebengebühren, in Cent. -/
  hauptanspruch : Nat
  /-- Prozesskosten und Nebengebühren. -/
  nebenansprueche : Nat
  /-- Wert des Streitgegenstands im vorangegangenen Zivilprozess über denselben Anspruch. -/
  wertImVorprozess : Option Nat
  /-- Nur ein Teil des ursprünglichen Streitgegenstands betroffen: dessen Wert. -/
  teilwert : Option Nat
  /-- Exekution zur Hereinbringung eines Geldanspruchs. -/
  geldexekution : Bool
  /-- Nicht in Geld: der im Antrag angegebene Teilwert. -/
  angegebenerTeilwert : Option Nat
  /-- Nur ein Teil des ursprünglichen Streitgegenstandes. -/
  nurTeil : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und Abs 2 Satz 5: Der durchzusetzende Anspruch; Kosten und Nebengebühren zählen nur, wenn sie allein Gegenstand
    sind.
    @key 10002667/art1p19/abs1
    @key 10002667/art1p19/abs2/satz5 -/
def anspruch (f : Exekutionsfall) : Nat := if f.hauptanspruch = 0 then f.nebenansprueche else f.hauptanspruch

/-- § 19 Abs 1 und 2: Bei vorangegangenem Zivilprozess bleibt dessen Wert maßgebend (Satz 2), bei nur einem Teil der Wert des
    Teils (Satz 3); wird die Exekution nicht wegen Geldes geführt, gibt der Gläubiger den Teilwert an, sonst zählt der Wert des
    Vorprozesses (Satz 4). Ohne Vorprozess bewertet sich der Anspruch nach §§ 14 bis 17 sinngemäß (Satz 1), hier der Anspruch.
    @key 10002667/art1p19/abs2/satz1
    @key 10002667/art1p19/abs2/satz2
    @key 10002667/art1p19/abs2/satz3
    @key 10002667/art1p19/abs2/satz4 -/
def bemessung (f : Exekutionsfall) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand then none
  else match f.wertImVorprozess with
    | none => some (anspruch f)
    | some v =>
      if f.nurTeil then
        if f.geldexekution then f.teilwert
        else match f.angegebenerTeilwert with
          | some t => some t
          | none => some v
      else some v

/-- § 19 Abs 3 Satz 1: Verweis auf § 18 Abs 2 Z 1 (hier nicht gerechnet). Satz 2: Der Rechtsmittelwerber bewertet das
    Rechtsmittelinteresse; unterlässt er dies, zählt die Bemessungsgrundlage erster Instanz.
    @nicht-modelliert 10002667/art1p19/abs3/satz1: sinngemäßer Verweis auf § 18 Abs 2 Z 1 (Herabsetzung), dort zu rechnen
    @key 10002667/art1p19/abs3/satz2 -/
def rechtsmittelBemessung (bewertetesInteresse : Option Nat) (ersteInstanz : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand then none else some (bewertetesInteresse.getD ersteInstanz)

/-- § 19 Abs 4: Die Einschränkung auf einen Teil ändert die Bemessungsgrundlage nicht.
    @key 10002667/art1p19/abs4 -/
def nachEinschraenkung (bisher : Nat) (_eingeschraenktAuf : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand then none else some bisher

/-! ## Sätze -/

private def fall (haupt neben : Nat) (vor teil angegeben : Option Nat) (geld nurTeil : Bool) : Exekutionsfall :=
  ⟨haupt, neben, vor, teil, geld, angegeben, nurTeil⟩

theorem ggg19_anspruch :
    bemessung (fall 100000 5000 none none none true false) ⟨2026, 1, 2⟩ = some 100000 ∧
      bemessung (fall 0 5000 none none none true false) ⟨2026, 1, 2⟩ = some 5000 ∧
      bemessung (fall 100000 0 (some 250000) none none true false) ⟨2026, 1, 2⟩ = some 250000 ∧
      bemessung (fall 100000 0 (some 250000) (some 40000) none true true) ⟨2026, 1, 2⟩ = some 40000 ∧
      bemessung (fall 100000 0 (some 250000) none (some 70000) false true) ⟨2026, 1, 2⟩ = some 70000 ∧
      bemessung (fall 100000 0 (some 250000) none none false true) ⟨2026, 1, 2⟩ = some 250000 ∧
      bemessung (fall 100000 0 (some 250000) none none true true) ⟨2026, 1, 2⟩ = none ∧
      bemessung (fall 100000 0 none none none true false) ⟨2015, 12, 31⟩ = none := by decide

/-- Ohne Vorprozess zählt der Anspruch, auch wenn die Teilmerkmale gesetzt sind. -/
theorem ggg19_ohne_vorprozess (h n : Nat) (t a : Option Nat) (g nt : Bool) (d : Datum) :
    bemessung (fall h n none t a g nt) d = bemessung (fall h n none none none true false) d := by
  unfold bemessung anspruch fall
  rfl

theorem ggg19_rechtsmittel_und_einschraenkung :
    rechtsmittelBemessung (some 300) 900 ⟨2026, 1, 2⟩ = some 300 ∧ rechtsmittelBemessung none 900 ⟨2026, 1, 2⟩ = some 900 ∧
      nachEinschraenkung 900 1 ⟨2026, 1, 2⟩ = some 900 ∧ nachEinschraenkung 900 900 ⟨2015, 12, 31⟩ = none := by decide

theorem ggg19_stichtag :
    bemessung (fall 100 0 none none none true false) ⟨2016, 1, 1⟩ = some 100 ∧
      rechtsmittelBemessung none 900 ⟨2016, 1, 1⟩ = some 900 ∧ nachEinschraenkung 900 1 ⟨2016, 1, 1⟩ = some 900 := by decide

end AustrianLawLean.GGG.Exekution
