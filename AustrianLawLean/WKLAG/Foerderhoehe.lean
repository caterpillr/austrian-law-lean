import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wärme- und Kälteleitungsausbaugesetz: Höchstgrenzen der Förderung (§ 5 Abs 2 und 5, § 6 Abs 2)

Fassung: RIS, Gesetzesnummer `20005917`, geltende Fassung am 30. Dezember 2026. § 5 `NOR40164167` und § 6 `NOR40164168`,
jeweils seit 12. 8. 2014. Die Fassung von 2009 bis 11. 8. 2014 ist nicht gelesen.

Zitate:
* **§ 5 Abs 2:** „Die Förderung beträgt höchstens 35 vH in Bezug auf die Gesamtinvestitionen und höchstens 50 vH auf die
  umweltrelevanten Mehrkosten.“
* **§ 5 Abs 5:** „Die Förderungen nach diesem Bundesgesetz sind jährlich mit einer anteiligen Summe von maximal 24 Millionen
  Euro pro Bundesland, in dem diese Förderung zum Tragen kommt, begrenzt.“
* **§ 6 Abs 2 Z 1 (Auszug):** „... höchstens jedoch 200 000 Euro pro Megawatt des für Kunden hergestellten Anschlusswerts ...“
* **§ 6 Abs 2 Z 1 Satz 2 (Auszug):** „... in Sanierungsgebieten gemäß § 2 Abs. 8 Immissionsschutzgesetz-Luft beträgt die Förderung
  jedenfalls 35 vH ...“; Satz 3: „Bestehende oder künftige Alternativen haben bei Fernwärmeausbauprojekten oder
  Fernkälteausbauprojekten in Sanierungsgebieten außer Betracht zu bleiben“.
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
* **Außerhalb von Sanierungsgebieten prüft das Modell beide Prozentgrenzen des § 5 Abs 2 (`eingehalten`).** Auch wenn § 6
  Abs 2 Z 1 mit „35 vH der gesamten Investitionskosten“ rechnet, darf dort die Förderung 50 vH der Mehrkosten nicht
  überschreiten.
* **Das IG-L 2027 kennt keine Sanierungsgebiete mehr (seit 29. Dezember 2026).** § 6 Abs 2 verweist auf § 2 Abs 8 des alten IG-L; § 2 Abs 8 des neuen Gesetzes regelt anderes. Ob die Verweisung nach § 50 Abs 2 IG-L 2027 auf eine neue Bestimmung zu beziehen ist oder ins Leere geht, ist offen; der Schalter bleibt Eingabe, und `hoechstgrenzenAm` gibt ab diesem Tag `offen`, wenn das Ergebnis vom Schalter abhängt.
* **Fernkälte ist von der Leistungsgrenze befreit, nicht von den Prozentgrenzen (`fernkaelte`).** Das folgt aus § 6 Abs 2 Z 5.
  Der Schalter darf nur für Fernkälte gesetzt werden; Geothermie-Projekte (§ 6 Abs 2 Z 4) sind nicht als eigener Fall modelliert.
* **Im Sanierungsgebiet schließt die Mehrkostengrenze nicht aus (`hoechstgrenzenW`, `wklag_sanierung_bis35_nie_nein`).** § 6
  Abs 2 Z 1 Satz 2 spricht dort „jedenfalls 35 vH“ der gesamten Kosten zu, und Alternativen bleiben außer Betracht; § 5 Abs 2
  nennt daneben 50 vH der Mehrkosten. Bis 35 vH der Gesamtkosten antwortet das Modell `ja`, wenn auch die Mehrkostengrenze
  hält, sonst `offen`. Über 35 bis 50 vH ist es `offen` (50 vH bei einem Beitrag zur Luftreinhaltung, eine Wertung; § 5 Abs 2
  nennt 35 vH), über 50 vH `nein`. Die Leistungsgrenze gilt auch dort (nicht für Fernkälte).
* **Die Grenze „je Bundesland“ ist eine Summe über alle Anträge (`landGrenzeOk`).** § 5 Abs 5 nennt eine jährliche Summe, nicht
  einen Betrag je Projekt. Die Eingabe ist die Summe aller Förderungen in diesem Land und Jahr.
* **Monoton (`hoechstgrenzen_monoton`):** Ein kleinerer Betrag hält die Grenzen ebenso ein wie ein größerer, der sie einhält.

**Annahmen:** (1) Beträge in Cent, Anschlusswert in Kilowatt (ganze Zahl); 200 000 Euro je Megawatt sind 20 000 Cent je
Kilowatt. (2) Die Mehrkosten nach § 6 Abs 4 und 5 (Alternativkosten, Einsparungen über fünf Jahre) sind Eingabe; das Modell
rechnet sie nicht aus. (3) Das Projekt ist Fernkälte oder nicht. Ob es im Sanierungsgebiet
liegt, ist Eingabe; der Schalter gilt nur für Ausbauprojekte nach § 6 Abs 2 Z 1 (Fernwärme, Fernkälte), nicht für
Infrastruktur, Abwärme oder Geothermie.

## Nicht modelliert

* § 6 Abs 2 Z 1 Satz 2 und Z 5 Satz 2 (Sanierungsgebiete nach § 2 Abs 8 IG-L): nur als Schalter `sanierung` (Eingabe) und wie
  oben; die Einstufung „besonders belastet“ und der Beitrag zur Luftreinhaltung sind Wertungen außerhalb des Moduls.
* § 6 Abs 3 (kumulierte Förderung je Teil eines Projekts aus Fernwärmeausbau, Infrastruktur und Leitung): `eingehalten` prüft
  einen Betrag mit einer Leistung; die Summe über mehrere Teile wird nicht geprüft.
* § 5 Abs 4 Satz 2 und 3 (Kürzung wegen anderer Förderungen): `gekuerzteFoerderung` rechnet mit den Fremdförderungen und der Grenze als
  Eingaben; welche Grenze überschritten ist, bestimmt das Modul nicht.
* § 6 Abs 4 und 5 (Berechnung der Investitionsmehrkosten): Die Alternativkosten und die Einsparungen sind Eingaben.
* § 6 Abs 2 Z 1 (Höhe „50 vH der Mehrkosten“ oder „35 vH der gesamten Kosten“ je nach Alternativen): Das Modell kennt keine
  exakte Höhe, nur die Obergrenzen; ob „keine Alternativen bestehen“, ist eine Wertung.
* § 7 Abs 1 (60 Millionen Euro jährlich aus Bundesmitteln): Budgetrahmen ohne Rechtsanspruch (§ 8 Abs 1).

@nicht-modelliert p5/abs1: Form (einmaliger Zuschuss nach Abschluss, Akontierung bei Sicherheiten) ist Auszahlungsweise ohne Betragsregel
@nicht-modelliert p5/abs2/satz2: Verweis auf das Gemeinschaftsrecht, dessen Höchstausmaß das Modell nicht kennt
@nicht-modelliert p5/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): förderfähige Kosten, samt den Bedingungen für immaterielle Werte
@nicht-modelliert p6/abs1: Gegenstände der Förderung; welche Projektart vorliegt, ist Eingabe (Schalter `fernkaelte`, `sanierung`)
@nicht-modelliert p6/abs2/z5/satz2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Alternativen bei Fernkälte im Sanierungsgebiet außer Betracht
@nicht-modelliert p6/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): getrennte Förderung je Teil eines Projekts
@nicht-modelliert p6/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Ermittlung der Mehrkosten; die Mehrkosten sind Eingabe
@nicht-modelliert p6/abs5: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Abzug der Einsparungen und Erlöse über fünf Jahre
@nicht-modelliert p6/abs6: nicht gerechnet, offen (siehe Bericht der Nacharbeit): förderfähige Investitionskosten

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
    Leistungsgrenze.
    @key p5/abs2/satz1 @key p6/abs2/z2 @key p6/abs2/z3 @key p6/abs2/z4 @key p6/abs2/z5/satz1 -/
def eingehalten (foerderungCent gesamtCent mehrkostenCent kW : Nat) (fernkaelte : Bool) : Bool :=
  hoechstens35Gesamt foerderungCent gesamtCent && hoechstens50Mehrkosten foerderungCent mehrkostenCent &&
    (fernkaelte || leistungsGrenze foerderungCent kW)

/-- Die Höchstgrenzen mit dem Sanierungsschalter. `sanierung` nur für Fernwärme- oder Fernkälteausbauprojekte nach § 6 Abs 2
    Z 1 in einem Sanierungsgebiet, nicht für Infrastruktur, Abwärme oder Geothermie. Ohne Schalter gilt `eingehalten`
    (`ja`/`nein`). Mit Schalter: `nein` bei verletzter Leistungsgrenze (außer Fernkälte) oder über 50 vH der Gesamtkosten;
    `ja` bis 35 vH der Gesamtkosten, wenn auch 50 vH der Mehrkosten halten; sonst `offen`.
    @key p5/abs4/satz1 @key p6/abs2/satz1 @key p6/abs2/z1 -/
def hoechstgrenzenW (sanierung : Bool) (foerderungCent gesamtCent mehrkostenCent kW : Nat) (fernkaelte : Bool) :
    Wertung :=
  if !sanierung then
    if eingehalten foerderungCent gesamtCent mehrkostenCent kW fernkaelte then .ja else .nein
  else if !(fernkaelte || leistungsGrenze foerderungCent kW) then .nein
  else if hoechstens35Gesamt foerderungCent gesamtCent && hoechstens50Mehrkosten foerderungCent mehrkostenCent then .ja
  else if 100 * foerderungCent ≤ 50 * gesamtCent then .offen
  else .nein

/-- § 6 Abs 2 Z 1 Satz 2: Im Sanierungsgebiet ist ein Betrag bis 35 vH der Gesamtkosten, der die Leistungsgrenze hält (oder
    Fernkälte), nie ausgeschlossen, auch wenn er 50 vH der Mehrkosten überschreitet. -/
theorem wklag_sanierung_bis35_nie_nein (f g m kW : Nat) (fk : Bool) (h35 : hoechstens35Gesamt f g = true)
    (hl : (fk || leistungsGrenze f kW) = true) : hoechstgrenzenW true f g m kW fk ≠ .nein := by
  have h50 : 100 * f ≤ 50 * g := by
    simp only [hoechstens35Gesamt, decide_eq_true_eq] at h35
    omega
  unfold hoechstgrenzenW
  cases h : hoechstens50Mehrkosten f m <;> simp [h35, hl, h50]

/-- Die Höchstgrenzen nach der Fassung seit 12. 8. 2014 (`hoechstgrenzenW`). Vor diesem Beurteilungsdatum `none`. Ab 29. Dezember 2026 (IG-L 2027, keine Sanierungsgebiete mehr) ist das Ergebnis `offen`, wenn es auf den Sanierungsschalter ankommt. -/
def hoechstgrenzenAm (stichtag : Datum) (sanierung : Bool) (foerderungCent gesamtCent mehrkostenCent kW : Nat)
    (fernkaelte : Bool) : Option Wertung :=
  if Datum.le ⟨2014, 8, 12⟩ stichtag then
    let mit := hoechstgrenzenW sanierung foerderungCent gesamtCent mehrkostenCent kW fernkaelte
    let ohne := hoechstgrenzenW false foerderungCent gesamtCent mehrkostenCent kW fernkaelte
    some (if Datum.le ⟨2026, 12, 29⟩ stichtag && mit != ohne then .offen else mit)
  else none

/-- § 5 Abs 4 Satz 2 und 3: Überschreiten andere Förderungen zusammen mit dieser die Grenze, wird die Förderung nach diesem
    Gesetz um so viel reduziert, dass die Grenze eingehalten ist (nicht unter 0); bei Infrastrukturanlagen und -projekten wird nicht
    reduziert. Ergebnis ist die Förderung nach diesem Gesetz in Cent. Vor dem 12. 8. 2014 `none`.
    @key p5/abs4/satz2 @key p5/abs4/satz3 -/
def gekuerzteFoerderung (stichtag : Datum) (infrastruktur : Bool) (andereCent bundCent grenzeCent : Nat) : Option Nat :=
  if Datum.le ⟨2014, 8, 12⟩ stichtag then
    some (if infrastruktur then bundCent else min bundCent (grenzeCent - andereCent))
  else none

/-- Die Kürzung: genau bis zur Grenze, nie unter 0, nicht für Infrastruktur. -/
theorem wklag_kuerzung_beispiele :
    gekuerzteFoerderung ⟨2026, 1, 1⟩ false 300 500 700 = some 400 ∧
    gekuerzteFoerderung ⟨2026, 1, 1⟩ false 800 500 700 = some 0 ∧
    gekuerzteFoerderung ⟨2026, 1, 1⟩ false 100 500 700 = some 500 ∧
    gekuerzteFoerderung ⟨2026, 1, 1⟩ true 800 500 700 = some 500 ∧
    gekuerzteFoerderung ⟨2014, 8, 11⟩ false 300 500 700 = none := by decide

example : gekuerzteFoerderung ⟨2014, 8, 12⟩ false 300 500 700 = some 400 := by decide

/-- § 5 Abs 5: die jährliche Summe der Förderungen je Bundesland, höchstens 24 Millionen Euro (2 400 000 000 Cent).
    @key p5/abs5 -/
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

-- Sanierungsgebiet: 35 vH der Gesamtkosten, aber 87,5 vH der Mehrkosten: offen, nie nein. 40 vH: offen; genau 50 vH: offen;
-- ein Cent über 50 vH: nein. Verletzte Leistungsgrenze: nein, außer bei Fernkälte.
example : hoechstgrenzenW true 3500000 10000000 4000000 1000 false = .offen := by decide
example : hoechstgrenzenW true 5000000 10000000 4000000 1000 false = .offen := by decide
example : hoechstgrenzenW true 5000001 10000000 40000000 1000 false = .nein := by decide
example : hoechstgrenzenW true 350000 1000000 1000000 1000 false = .ja := by decide
example : hoechstgrenzenW true 20000001 100000000 100000000 1000 false = .nein := by decide
example : hoechstgrenzenW true 20000001 100000000 100000000 1000 true = .ja := by decide
example : hoechstgrenzenW true 400000 1000000 1000000 1000 false = .offen := by decide
example : hoechstgrenzenW false 400000 1000000 1000000 1000 false = .nein := by decide
example : hoechstgrenzenW true 600000 1000000 1000000 1000 false = .nein := by decide

-- Seit 29. 12. 2026: hängt es am Sanierungsschalter, ist es offen; sonst gilt die Antwort.
example : hoechstgrenzenAm ⟨2026, 12, 28⟩ true 20000001 100000000 100000000 1000 true = some .ja := by decide
example : hoechstgrenzenAm ⟨2026, 12, 28⟩ true 350000 1000000 400000 1000 false = some .offen := by decide
example : hoechstgrenzenAm ⟨2026, 12, 28⟩ true 350000 1000000 1000000 1000 false = some .ja := by decide
example : hoechstgrenzenAm ⟨2026, 12, 29⟩ true 350000 1000000 1000000 1000 false = some .ja := by decide
example : hoechstgrenzenAm ⟨2026, 12, 29⟩ true 400000 1000000 1000000 1000 false = some .offen := by decide
example : hoechstgrenzenAm ⟨2026, 12, 29⟩ true 600000 1000000 1000000 1000 false = some .nein := by decide

-- § 5 Abs 5: 24 Millionen Euro je Land, genau die Grenze und ein Cent darüber.
example : landGrenzeOk 2400000000 = true := by decide
example : landGrenzeOk 2400000001 = false := by decide

end AustrianLawLean.WKLAG.Foerderhoehe
