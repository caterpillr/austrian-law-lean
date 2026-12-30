import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wärme- und Kälteleitungsausbaugesetz: Höchstgrenzen der Förderung (§ 5 Abs 2 und 5, § 6 Abs 2)

Fassung: RIS, Gesetzesnummer 20005917, geltende Fassung am 30. Dezember 2026. § 5 `NOR40164167` und § 6 `NOR40164168`,
jeweils seit 12. 8. 2014. Die Fassung von 2009 bis 11. 8. 2014 ist nicht gelesen.

Zitate:
* **§ 5 Abs 2:** „Die Förderung beträgt höchstens 35 vH in Bezug auf die Gesamtinvestitionen und höchstens 50 vH auf die
  umweltrelevanten Mehrkosten.“
* **§ 5 Abs 5:** „Die Förderungen nach diesem Bundesgesetz sind jährlich mit einer anteiligen Summe von maximal 24 Millionen
  Euro pro Bundesland, in dem diese Förderung zum Tragen kommt, begrenzt.“
* **§ 6 Abs 2 Z 1 (Auszug):** „... höchstens jedoch 200 000 Euro pro Megawatt des für Kunden hergestellten Anschlusswerts ...“
* **§ 6 Abs 2 Z 5:** „die in Z 1 bis Z 3 vorgesehene jeweils leistungsbezogene Höchstgrenze der Förderung gilt nicht für
  Fernkälteprojekte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassungen von § 5 und § 6 gelten seit 12. 8. 2014. `hoechstgrenzenAm` antwortet für ein Beurteilungsdatum davor mit
`none`: die Fassung von 2009 ist nicht gelesen und darf nicht stillschweigend gelten.

## Rechtsprechung

Keine. Suche im RIS nach dem Gesetzestitel und der Abkürzung „WKLG“ in Rechtssätzen (Vwgh, Vfgh, Lvwg, Justiz) und in den
Entscheidungstexten (Vwgh, Vfgh, Lvwg, Justiz): keine Treffer (Stand 30. 12. 2026, `state/topics/energie-bund-1-rest/INDEX.md`).

## Befunde

* **Die Höchstgrenzen sind nicht die Förderhöhe (`eingehalten`).** § 6 Abs 2 sagt „beträgt“: 50 vH der Mehrkosten, bzw.
  35 vH der gesamten Kosten, wenn keine Alternativen bestehen. § 5 Abs 2 und § 6 Abs 2 setzen daneben Obergrenzen. Das
  Modell prüft nur, ob ein beantragter Betrag keine dieser Obergrenzen überschreitet; die genaue Höhe ist nicht berechnet.
* **Beide Prozentgrenzen gelten immer (`hoechstens35Gesamt`, `hoechstens50Mehrkosten`).** Auch wenn § 6 Abs 2 Z 1 mit
  „35 vH der gesamten Investitionskosten“ rechnet, darf die Förderung 50 vH der Mehrkosten nicht überschreiten.
* **Fernkälte ist von der Leistungsgrenze befreit, nicht von den Prozentgrenzen (`fernkaelte`).** Das folgt aus § 6 Abs 2 Z 5.
  Der Schalter darf nur für Fernkälte gesetzt werden; Geothermie-Projekte (§ 6 Abs 2 Z 4) sind nicht als eigener Fall modelliert.
* **Sanierungsgebiet: 50 vH der Gesamtkosten ist eine offene Lesart (`hoechstgrenzenW`).** § 6 Abs 2 Z 1 Satz 2 nennt in
  Sanierungsgebieten „jedenfalls 35 vH“ und, bei einem Beitrag zur Verringerung der Luftschadstoffe, 50 vH der gesamten Kosten;
  § 5 Abs 2 nennt 35 vH der Gesamtkosten als Obergrenze. Ob der Beitrag geleistet wird, ist eine Wertung. Ist die Prozentgrenze
  der Gesamtkosten verletzt, die übrigen Grenzen aber eingehalten, antwortet das Modell `offen`, nicht `nein`.
* **Die Grenze „je Bundesland“ ist eine Summe über alle Anträge (`landGrenzeOk`).** § 5 Abs 5 nennt eine jährliche Summe, nicht
  einen Betrag je Projekt. Die Eingabe ist die Summe aller Förderungen in diesem Land und Jahr.
* **Monoton (`hoechstgrenzen_monoton`):** Ein kleinerer Betrag hält die Grenzen ebenso ein wie ein größerer, der sie einhält.

**Annahmen:** (1) Beträge in Cent, Anschlusswert in Kilowatt (ganze Zahl); 200 000 Euro je Megawatt sind 20 000 Cent je
Kilowatt. (2) Die Mehrkosten nach § 6 Abs 4 und 5 (Alternativkosten, Einsparungen über fünf Jahre) sind Eingabe; das Modell
rechnet sie nicht aus. (3) Das Projekt ist Fernkälte oder nicht; Sanierungsgebiete sind nicht als eigener Fall modelliert.

## Nicht modelliert

* § 6 Abs 2 Z 1 Satz 2 und Z 5 Satz 2 (Sanierungsgebiete nach § 2 Abs 8 IG-L): nur als Schalter `sanierung` (Eingabe) und mit
  der Lesart oben; die Einstufung „besonders belastet“ und der Beitrag zur Luftreinhaltung sind Wertungen außerhalb des Moduls.
* § 6 Abs 3 (kumulierte Förderung je Teil eines Projekts aus Fernwärmeausbau, Infrastruktur und Leitung): `eingehalten` prüft
  einen Betrag mit einer Leistung; die Summe über mehrere Teile wird nicht geprüft.
* § 5 Abs 4 Satz 1 (Kürzung, wenn andere Förderungen die Grenzen überschreiten): Die Kürzung ist eine Rechenregel mit den
  Fremdförderungen als Eingabe; das Modell rechnet sie nicht. Der Ausschluss der Kürzung für Infrastruktur (§ 5 Abs 4 Satz 2)
  steht nicht im Modell.
* § 6 Abs 4 und 5 (Berechnung der Investitionsmehrkosten): Die Alternativkosten und die Einsparungen sind Eingaben.
* § 6 Abs 2 Z 1 (Höhe „50 vH der Mehrkosten“ oder „35 vH der gesamten Kosten“ je nach Alternativen): Das Modell kennt keine
  exakte Höhe, nur die Obergrenzen; ob „keine Alternativen bestehen“, ist eine Wertung.
* § 7 Abs 1 (60 Millionen Euro jährlich aus Bundesmitteln): Budgetrahmen ohne Rechtsanspruch (§ 8 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 2 und 5, 6 Abs 2 Wärme- und Kälteleitungsausbaugesetz | `hoechstgrenzenAm`, `hoechstgrenzen_monoton`, `landGrenzeOk`

namespace AustrianLawLean.WKLAG.Foerderhoehe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 5 Abs 2 erster Teil: höchstens 35 vH der Gesamtinvestitionen (ganzzahlig: 100 · Förderung ≤ 35 · Gesamtkosten,
    Beträge in Cent). -/
def hoechstens35Gesamt (foerderungCent gesamtCent : Nat) : Bool :=
  100 * foerderungCent ≤ 35 * gesamtCent

/-- § 5 Abs 2 zweiter Teil: höchstens 50 vH der umweltrelevanten Mehrkosten (100 · Förderung ≤ 50 · Mehrkosten). -/
def hoechstens50Mehrkosten (foerderungCent mehrkostenCent : Nat) : Bool :=
  100 * foerderungCent ≤ 50 * mehrkostenCent

/-- § 6 Abs 2 Z 1 bis 3: höchstens 200 000 Euro je Megawatt, also 20 000 Cent je Kilowatt. -/
def leistungsGrenze (foerderungCent kW : Nat) : Bool :=
  foerderungCent ≤ 20000 * kW

/-- Die Höchstgrenzen eines Projekts: beide Prozentgrenzen des § 5 Abs 2 und, außer bei Fernkälte (§ 6 Abs 2 Z 5), die
    Leistungsgrenze. -/
def eingehalten (foerderungCent gesamtCent mehrkostenCent kW : Nat) (fernkaelte : Bool) : Bool :=
  hoechstens35Gesamt foerderungCent gesamtCent && hoechstens50Mehrkosten foerderungCent mehrkostenCent &&
    (fernkaelte || leistungsGrenze foerderungCent kW)

/-- Die Höchstgrenzen mit dem Sanierungsschalter. Ohne Sanierungsgebiet gilt `eingehalten` (`ja`/`nein`). In einem
    Sanierungsgebiet ist `ja`, wenn alle Grenzen einschließlich 35 vH der Gesamtkosten halten; `offen`, wenn nur die
    35-vH-Gesamtgrenze verletzt ist (Lesart 50 vH der Gesamtkosten, § 6 Abs 2 Z 1 Satz 2); sonst `nein`. -/
def hoechstgrenzenW (sanierung : Bool) (foerderungCent gesamtCent mehrkostenCent kW : Nat) (fernkaelte : Bool) :
    Wertung :=
  if eingehalten foerderungCent gesamtCent mehrkostenCent kW fernkaelte then .ja
  else if !sanierung then .nein
  else if hoechstens50Mehrkosten foerderungCent mehrkostenCent && (fernkaelte || leistungsGrenze foerderungCent kW)
    then .offen
  else .nein

/-- Die Höchstgrenzen nach der Fassung seit 12. 8. 2014 (`hoechstgrenzenW`). Vor diesem Beurteilungsdatum `none`. -/
def hoechstgrenzenAm (stichtag : Datum) (sanierung : Bool) (foerderungCent gesamtCent mehrkostenCent kW : Nat)
    (fernkaelte : Bool) : Option Wertung :=
  if Datum.le ⟨2014, 8, 12⟩ stichtag then some (hoechstgrenzenW sanierung foerderungCent gesamtCent mehrkostenCent kW fernkaelte)
  else none

/-- § 5 Abs 5: die jährliche Summe der Förderungen je Bundesland, höchstens 24 Millionen Euro (2 400 000 000 Cent). -/
def landGrenzeOk (summeCent : Nat) : Bool :=
  summeCent ≤ 2400000000

theorem hoechstens35_monoton {f f' g : Nat} (h : hoechstens35Gesamt f g = true) (hle : f' ≤ f) :
    hoechstens35Gesamt f' g = true := by
  simp only [hoechstens35Gesamt, decide_eq_true_eq] at h ⊢
  omega

/-- Die Höchstgrenzen bleiben erhalten, wenn die Förderung sinkt (der Betrag hält die Grenzen dann erst recht ein). -/
theorem hoechstgrenzen_monoton (f f' g m kW : Nat) (fk : Bool) (h : eingehalten f g m kW fk = true) (hle : f' ≤ f) :
    eingehalten f' g m kW fk = true := by
  simp only [eingehalten, hoechstens35Gesamt, hoechstens50Mehrkosten, leistungsGrenze, Bool.and_eq_true,
    Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨⟨by omega, by omega⟩, ?_⟩
  rcases h3 with h3 | h3
  · exact Or.inl h3
  · exact Or.inr (by omega)

/-! ## Beispiele (Grenzen auf beiden Seiten) -/

-- 35 vH: 3 500 Euro von 10 000 Euro Gesamtkosten ist genau die Grenze, ein Cent mehr nicht.
example : hoechstens35Gesamt 350000 1000000 = true := by decide
example : hoechstens35Gesamt 350001 1000000 = false := by decide

-- 50 vH der Mehrkosten: 5 000 Euro von 10 000 Euro Mehrkosten ist genau die Grenze.
example : hoechstens50Mehrkosten 500000 1000000 = true := by decide
example : hoechstens50Mehrkosten 500001 1000000 = false := by decide

-- 200 000 Euro je Megawatt: 1 000 kW (ein Megawatt) dürfen 200 000 Euro erhalten, ein Cent mehr nicht.
example : leistungsGrenze 20000000 1000 = true := by decide
example : leistungsGrenze 20000001 1000 = false := by decide

-- Fernkälte: die Leistungsgrenze gilt nicht, die Prozentgrenzen schon.
example : eingehalten 300000000 1000000000 1000000000 0 true = true := by decide
example : eingehalten 300000000 1000000000 1000000000 0 false = false := by decide
example : eingehalten 350001 1000000 1000000 1000 true = false := by decide

-- Vor 12. 8. 2014 keine Aussage (Fassung nicht gelesen), danach die Grenze.
example : hoechstgrenzenAm ⟨2014, 8, 11⟩ false 350000 1000000 1000000 1000 false = none := by decide
example : hoechstgrenzenAm ⟨2014, 8, 12⟩ false 350000 1000000 1000000 1000 false = some .ja := by decide
example : hoechstgrenzenAm ⟨2014, 8, 12⟩ false 350001 1000000 1000000 1000 false = some .nein := by decide

-- Sanierungsgebiet: 40 vH der Gesamtkosten (über 35 vH) sind offen, wenn die Mehrkosten- und Leistungsgrenze halten;
-- 60 vH der Mehrkosten verletzen beide Grenzen fest.
example : hoechstgrenzenW true 400000 1000000 1000000 1000 false = .offen := by decide
example : hoechstgrenzenW false 400000 1000000 1000000 1000 false = .nein := by decide
example : hoechstgrenzenW true 600000 1000000 1000000 1000 false = .nein := by decide

-- § 5 Abs 5: 24 Millionen Euro je Land, genau die Grenze und ein Cent darüber.
example : landGrenzeOk 2400000000 = true := by decide
example : landGrenzeOk 2400000001 = false := by decide

end AustrianLawLean.WKLAG.Foerderhoehe
