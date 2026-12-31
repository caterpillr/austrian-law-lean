import AustrianLawLean.Grundlagen.Datum

/-!
# Inkrafttreten, befristete Sätze und Übergang (§ 46 FreiwG)

Freiwilligengesetz (FreiwG), BGBl. I Nr. 17/2012, Gesetzesnummer 20007753. Fassung: RIS, geltende Fassung am
30. Dezember 2026, CC BY 4.0. § 46 (`NOR40282482`, mit Abs 19 aus BGBl. I Nr. 126/2026: §§ 7, 7a, 8, 11, 21, 27, 27a und 39 in dieser
Fassung seit 1. Jänner 2027).

Zitate:
* **§ 46 Abs 1 FreiwG:** „Dieses Bundesgesetz tritt mit 1. Juni 2012 in Kraft.“
* **§ 46 Abs 4 FreiwG:** „Die am 31. Dezember 2015 gemäß § 12b Abs. 4 und 5 ZDG 1986 in der Fassung des
  Bundesgesetzes BGBl. I Nr. 163/2013 anerkannten Träger gelten bis zum 31. Dezember 2018 als Träger nach
  Abschnitt 4.“
* **§ 46 Abs 15 FreiwG:** „§ 27 Z 2 und § 27a Abs. 1 letzter Satz in der Fassung BGBl. I Nr. 105/2023 treten
  rückwirkend mit 1. Jänner 2023 in Kraft.“
* **§ 46 Abs 18 FreiwG:** „§ 4 Abs. 4 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026,
  tritt mit 1. Oktober 2026 in Kraft.“

## Geltungsbeginn

§ 46 Abs 1: in Kraft seit 1. 6. 2012; die Funktionen nehmen den Stichtag, für den gefragt wird.

## Lesarten

* **„Mit dem der Kundmachung folgenden Tag“ (Abs 10 und 11):** BGBl. I Nr. 23/2020 wurde am 4. April 2020
  kundgemacht; die Fassung des § 27 mit Z 2 steht im RIS ab 5. April 2020 (`NOR40222456`). Diesen Tag nimmt das
  Modell.
* **Beginn der Gleichstellung (Abs 4):** Abs 4 nennt nur das Ende; das Modell lässt sie mit dem Inkrafttreten des
  Abschnitts 4 am 1. 1. 2016 (Abs 3) beginnen (**Lesart**).
* **Rückwirkung (Abs 15):** Das Modell beantwortet, was heute für einen Tag gilt, nicht, was an diesem Tag schon
  kundgemacht war.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FreiwG §46"` bei Justiz, VwGH und BVwG (je 0 Treffer). Keine Rechtsprechung gefunden.

## Befunde

* **Die Notstandsregeln haben seit dem 5. April 2020 keine Lücke (`notstandsregel_lueckenlos`).** § 27 Z 2 und
  § 27a Abs 1 letzter Satz waren bis 31. 12. 2022 befristet; die Novelle 2023 hat sie rückwirkend ab
  1. 1. 2023 in Kraft gesetzt.
* **Die Träger aus dem Zivildienstgesetz galten bis Ende 2018 (`altTraeger_grenzen`).**

## Nicht modelliert

* Die übrigen Inkrafttretensregeln (§ 46 Abs 2 Halbsatz zum „Rettungswesen“, Abs 5 bis 9, 12 bis 14 und 16) als
  eigene Funktionen; die Fassungsstände der übrigen Module stehen dort im Kopf.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 46 FreiwG | `notstandsregel_lueckenlos`, `altTraeger_grenzen`

namespace AustrianLawLean.FreiwG.Geltung

open Grundlagen

/-- § 46 Abs 1: Das Gesetz ist am Tag `t` in Kraft (seit 1. 6. 2012). -/
def gesetzGilt (stichtag : Datum) : Bool := Datum.le ⟨2012, 6, 1⟩ stichtag

/-- § 46 Abs 4: Gilt ein am 31. 12. 2015 nach dem ZDG anerkannter Träger am Tag `t` als Träger nach Abschnitt 4?
    Sie endet mit dem 31. 12. 2018; der Beginn am 1. 1. 2016 ist Lesart (siehe Dateikopf). -/
def altTraegerGilt (am31Dezember2015Anerkannt : Bool) (stichtag : Datum) : Bool :=
  am31Dezember2015Anerkannt && Datum.le ⟨2016, 1, 1⟩ stichtag && Datum.le stichtag ⟨2018, 12, 31⟩

/-- § 46 Abs 10, 11 und 15: Gelten § 27 Z 2 (Fortsetzung im Inland) und § 27a Abs 1 letzter Satz für den Tag `t`?
    Ursprünglich vom 5. 4. 2020 bis 31. 12. 2022, seit der Novelle 2023 rückwirkend ab 1. 1. 2023 weiter. -/
def notstandsregelGilt (stichtag : Datum) : Bool :=
  (Datum.le ⟨2020, 4, 5⟩ stichtag && Datum.le stichtag ⟨2022, 12, 31⟩) || Datum.le ⟨2023, 1, 1⟩ stichtag

/-- § 46 Abs 17: § 13a gilt seit 1. 10. 2023. -/
def freifahrtGilt (stichtag : Datum) : Bool := Datum.le ⟨2023, 10, 1⟩ stichtag

/-- § 46 Abs 6 bis 9: Die auf die COVID-Zeit befristeten Worte und Absätze der §§ 5, 6, 7 und 12 (ab 5. 4. 2020)
    galten bis 31. 8. 2021. -/
def covidRegelnGelten (stichtag : Datum) : Bool := Datum.le ⟨2020, 4, 5⟩ stichtag && Datum.le stichtag ⟨2021, 8, 31⟩

/-- **Satz (keine Lücke):** Ab dem 5. April 2020 gilt die Notstandsregel an jedem gültigen Tag. -/
theorem notstandsregel_lueckenlos (t : Datum) (g : t.gueltig = true) (h : Datum.le ⟨2020, 4, 5⟩ t = true) :
    notstandsregelGilt t = true := by
  unfold notstandsregelGilt
  by_cases h2 : Datum.le ⟨2023, 1, 1⟩ t = true
  · simp [h2]
  · have h3 : Datum.le t ⟨2022, 12, 31⟩ = true := by
      have h31 := Datum.tag_le_31 t g
      obtain ⟨j, m, d⟩ := t
      simp [Datum.gueltig] at g
      simp [Datum.le] at h2 h31 ⊢
      omega
    simp [h, h3]

/-- Die Grenzen der Träger aus dem Zivildienstgesetz. -/
theorem altTraeger_grenzen :
    altTraegerGilt true ⟨2015, 12, 31⟩ = false ∧ altTraegerGilt true ⟨2016, 1, 1⟩ = true ∧
    altTraegerGilt true ⟨2018, 12, 31⟩ = true ∧ altTraegerGilt true ⟨2019, 1, 1⟩ = false ∧
    altTraegerGilt false ⟨2017, 1, 1⟩ = false := by decide

example : gesetzGilt ⟨2012, 5, 31⟩ = false ∧ gesetzGilt ⟨2012, 6, 1⟩ = true ∧
    notstandsregelGilt ⟨2020, 4, 4⟩ = false ∧ notstandsregelGilt ⟨2020, 4, 5⟩ = true ∧
    notstandsregelGilt ⟨2022, 12, 31⟩ = true ∧ notstandsregelGilt ⟨2023, 1, 1⟩ = true ∧
    freifahrtGilt ⟨2023, 9, 30⟩ = false ∧ freifahrtGilt ⟨2023, 10, 1⟩ = true ∧
    covidRegelnGelten ⟨2020, 4, 4⟩ = false ∧ covidRegelnGelten ⟨2020, 4, 5⟩ = true ∧
    covidRegelnGelten ⟨2021, 8, 31⟩ = true ∧ covidRegelnGelten ⟨2021, 9, 1⟩ = false := by decide

end AustrianLawLean.FreiwG.Geltung
