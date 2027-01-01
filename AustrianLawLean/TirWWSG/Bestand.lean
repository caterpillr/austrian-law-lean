import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tirol, Wald- und Weideservitutengesetz: Bestand der Rechte und Teilung (§§ 2, 3)

Tiroler Wald- und Weideservitutengesetz, LGBl Nr 21/1952 (Gesetzesnummer `20000116`), Wortlaut aus dem RIS (abgerufen am 30. und
31. Dezember 2026). Fassungen: § 2 `LTI40020898` (seit 20. Juli 2001), § 3 `LTI40020899` (seit 5. September 2007).

Wortlaut (Auszug):

* § 2 Abs 2: „Eine Verjährung durch Nichtausübung derselben findet nicht statt.“
* § 2 Abs 4: „Sie können nur durch eine Entscheidung der zuständigen Behörde oder durch ein von ihr genehmigtes Rechtsgeschäft nach
  Maßgabe der Bestimmungen dieses Gesetzes aufgehoben werden.“
* § 3 Abs 3 Satz 3: „Einer solchen Genehmigung bedarf es nicht, wenn eine Fläche von höchstens 2.000 m2 von der berechtigten Liegenschaft
  abgetrennt wird und in der Teilungsurkunde bestimmt ist, dass die im ersten Satz genannten Rechte bei der bisher berechtigten Liegenschaft
  verbleiben.“

## Geltungsbeginn

§ 2 ab 20. Juli 2001, § 3 ab 5. September 2007; davor `none`. Ältere Fassungen sind nicht modelliert.

## Rechtsprechung

Gesucht am 31. Dezember 2026 (RIS, nach Norm). § 2: dreizehn Rechtssätze des VwGH, vier des LVwG. Gelesen: VwGH Ro 2022/07/0012
(21. Dezember 2023, ECLI:AT:VWGH:2023:RO2022070012.J02): »Nach § 2 Abs. 2 Tir WWSLG 1952 führt eine Nichtausübung von Weiderechten nicht dazu,
dass diese Rechte erlöschen.« Zu § 3 wurde nicht gesucht.

## Annahmen

* § 3 Abs 3: Die Fläche ist die abgetrennte Fläche der berechtigten Liegenschaft in Quadratmetern.
* § 2 Abs 4: Das Modell sagt nur, ob ein Weg zur Aufhebung vorliegt, nicht, ob die Aufhebung zu erfolgen hat.

## Befunde

* **Kein Verjähren durch Nichtausübung**; aufgehoben wird nur durch Entscheidung oder genehmigtes Rechtsgeschäft
  (`aufhebung_ohne_behoerde_nein`).
* **Kleine Abtrennung ohne Genehmigung:** bis 2 000 m² mit Verbleib der Rechte bei der bisherigen Liegenschaft
  (`kleine_abtrennung_ohne_genehmigung`).

## Nicht modelliert

* § 2 Abs 1 Satz 2 (vor dem 14. Juli 1853 vollendete Ersitzung), Abs 3 Satz 2 und 3 (Eintritt des Verpflichteten, Zwangsversteigerung).
* § 3 Abs 1 und 2 (Teilung belasteter Grundstücke, Verteilung nach Bedarf), Abs 3 Satz 1 und 4 bis 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3 Tiroler Wald- und Weideservitutengesetz: Ersitzung, Verjährung, Aufhebung, Neubegründung, Teilung | `aufhebungsweg`, `teilungGenehmigungNoetig`

namespace AustrianLawLean.TirWWSG.Bestand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def modellBeginnBestand : Datum := ⟨2001, 7, 20⟩
def modellBeginnTeilung : Datum := ⟨2007, 9, 5⟩

/-! ## Bestand (§ 2) -/

/-- § 2 Abs 2: Nichtausübung verjährt nicht.
    @key p2/abs2
    @nicht-modelliert p2/abs3/satz2-3: Eintritt des Verpflichteten, Zwangsversteigerung -/
def verjaehrtDurchNichtausuebungTir (stichtag : Datum) (_jahre : Nat) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then some .nein else none

example : verjaehrtDurchNichtausuebungTir ⟨2026, 1, 1⟩ 40 = some .nein ∧ verjaehrtDurchNichtausuebungTir ⟨2001, 7, 19⟩ 1 = none := by decide

/-- § 2 Abs 1: Keine Ersitzung. Eine schon am 14. Juli 1853 vollendete Ersitzung bleibt unberührt (`offen`: ihre Wirkung regelt das
Gesetz nicht).
    @key p2/abs1/satz1
    @key p2/abs1/satz2 -/
def nutzungsrechtErsitzbarTir (stichtag : Datum) (vollendet1853 : Wertung) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then
    some (if vollendet1853 = .nein then .nein else .offen)
  else none

/-- § 2 Abs 3 Satz 1: Kein Erlöschen durch Vereinigung der Grundstücke in einer Hand.
    @key p2/abs3/satz1 -/
def erlischtDurchVereinigungTir (stichtag : Datum) (_jahreVereint : Nat) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then some .nein else none

example : nutzungsrechtErsitzbarTir ⟨2026, 1, 1⟩ .nein = some .nein ∧ nutzungsrechtErsitzbarTir ⟨2026, 1, 1⟩ .ja = some .offen
    ∧ erlischtDurchVereinigungTir ⟨2026, 1, 1⟩ 20 = some .nein := by decide

/-- § 2 Abs 4: Aufhebung „nur“ durch Entscheidung der zuständigen Behörde oder durch ein von ihr genehmigtes Rechtsgeschäft „nach Maßgabe der
Bestimmungen dieses Gesetzes“. Notwendige Bedingung: `nein`, wenn keiner der beiden Wege vorliegt, sonst `offen`, nie `ja` (die Maßgabe des
Gesetzes ist nicht geprüft).
    @key p2/abs4 -/
def aufhebungsweg (stichtag : Datum) (entscheidung genehmigtesRechtsgeschaeft : Wertung) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then
    some (if entscheidung = .nein ∧ genehmigtesRechtsgeschaeft = .nein then .nein else .offen)
  else none

/-- Ausgewiesen (entfaltet die Definition). -/
theorem aufhebung_ohne_behoerde_nein (s : Datum) (hs : Datum.le modellBeginnBestand s = true) :
    aufhebungsweg s .nein .nein = some .nein := by
  unfold aufhebungsweg
  simp [hs]

example : aufhebungsweg ⟨2026, 1, 1⟩ .nein .nein = some .nein := aufhebung_ohne_behoerde_nein _ (by decide)
example : aufhebungsweg ⟨2026, 1, 1⟩ .ja .nein = some .offen ∧ aufhebungsweg ⟨2026, 1, 1⟩ .nein .ja = some .offen
    ∧ aufhebungsweg ⟨2001, 7, 20⟩ .offen .nein = some .offen ∧ aufhebungsweg ⟨2001, 7, 19⟩ .nein .nein = none := by decide

/-- § 2 Abs 5: Neubegründung „nur dann“ bei eindeutigem Gegenstand und Umfang und Erklärung der Vereinbarkeit samt Genehmigung. Notwendige
Bedingungen: `nein`, wenn eine fehlt, sonst `offen`, nie `ja`.
    @key p2/abs5 -/
def neubegruendungMoeglichTir (stichtag : Datum) (eindeutig vereinbarErklaert genehmigt : Wertung) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then
    if eindeutig = .nein ∨ vereinbarErklaert = .nein ∨ genehmigt = .nein then some .nein
    else some .offen
  else none

example : neubegruendungMoeglichTir ⟨2026, 1, 1⟩ .ja .ja .ja = some .offen ∧ neubegruendungMoeglichTir ⟨2026, 1, 1⟩ .ja .ja .nein = some .nein
    ∧ neubegruendungMoeglichTir ⟨2026, 1, 1⟩ .nein .ja .ja = some .nein ∧ neubegruendungMoeglichTir ⟨2026, 1, 1⟩ .ja .nein .ja = some .nein
    ∧ neubegruendungMoeglichTir ⟨2001, 7, 19⟩ .ja .ja .ja = none ∧ neubegruendungMoeglichTir ⟨2001, 7, 20⟩ .ja .ja .ja = some .offen := by
  decide

/-! ## Teilung (§ 3) -/

/-- § 3 Abs 3 Satz 2 und 3: Braucht die Verfügung in der Teilungsurkunde die Genehmigung der Agrarbehörde? `nein` nur bei einer Abtrennung
von höchstens 2 000 m² mit Verbleib der Rechte bei der bisher berechtigten Liegenschaft.
    @key p3/abs3/satz2
    @key p3/abs3/satz3
    @nicht-modelliert p3/abs1: Fortbestand auf den Teilstücken (Ausnahme nach ABGB §§ 485, 847)
    @nicht-modelliert p3/abs2: Verteilung nach wirtschaftlichem Bedarf
    @nicht-modelliert p3/abs3/satz1: Pflicht zur Verfügung in der Teilungsurkunde
    @nicht-modelliert p3/abs3/satz4-6: Grundbuch, Anhörung, Aufteilung auf Antrag -/
def teilungGenehmigungNoetig (stichtag : Datum) (quadratmeter : Nat) (verbleib : Wertung) : Option Wertung :=
  if Datum.le modellBeginnTeilung stichtag then
    if 2000 < quadratmeter ∨ verbleib = .nein then some .ja else if verbleib = .ja then some .nein else some .offen
  else none

/-- Ausgewiesen (entfaltet die Definition). -/
theorem kleine_abtrennung_ohne_genehmigung (s : Datum) (q : Nat) (h : q ≤ 2000) (hs : Datum.le modellBeginnTeilung s = true) :
    teilungGenehmigungNoetig s q .ja = some .nein := by
  unfold teilungGenehmigungNoetig
  have h' : ¬ 2000 < q := by omega
  simp [hs, h']

example : teilungGenehmigungNoetig ⟨2026, 1, 1⟩ 2000 .ja = some .nein := kleine_abtrennung_ohne_genehmigung _ _ (by decide) (by decide)
example : teilungGenehmigungNoetig ⟨2026, 1, 1⟩ 2001 .ja = some .ja ∧ teilungGenehmigungNoetig ⟨2026, 1, 1⟩ 100 .nein = some .ja
    ∧ teilungGenehmigungNoetig ⟨2026, 1, 1⟩ 100 .offen = some .offen ∧ teilungGenehmigungNoetig ⟨2007, 9, 4⟩ 100 .ja = none := by decide

end AustrianLawLean.TirWWSG.Bestand
