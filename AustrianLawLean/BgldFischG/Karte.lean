/-!
# Burgenländisches Fischereigesetz 2022: Fischereikarte, Gastkarte und Kinder (§§ 25 bis 29)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 25. Dezember 2026. Bgld. FischG 2022, Gesetzesnummer 20001350.
Dokumentnummern: § 25 (`LBG40025837`), § 26 (`LBG40024442`), § 27 (`LBG40024443`), § 29 (`LBG40024445`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 25 Abs 2 (Satz 1):** „Zusätzlich ist eine gültige Lizenz der oder des Fischereiausübungsberechtigten des betreffenden
  Fischwassers erforderlich.“
* **§ 25 Abs 5 (Auszug):** „Minderjährige bis zum vollendeten 14. Lebensjahr und Personen ohne gültige Fischereikarte ab dem vollendeten
  14. Lebensjahr dürfen die Fischerei ausüben, wenn sie in Begleitung und unter Aufsicht einer volljährigen Person mit einer gültigen
  Fischereikarte gemäß Abs. 1 sind.“
* **§ 25 Abs 5 (Satz 3):** „Von einer volljährigen Person mit einer Fischereikarte gemäß Abs. 1 dürfen maximal drei unmündige
  Minderjährige oder eine Person ab dem vollendeten 14. Lebensjahr beaufsichtigt werden.“
* **§ 26 Abs 2 (Z 1):** „die Vollendung des 14. Lebensjahres,“
* **§ 27 Abs 1 (Satz 2):** „Diese dürfen von der oder dem Fischereiausübungsberechtigten nur an Personen ausgegeben werden, die eine
  gültige Fischereikarte eines anderen Bundeslandes oder eine gleichwertige Berechtigung eines Mitgliedstaates der Europäischen Union
  haben.“
* **§ 27 Abs 3:** „Die Gültigkeit der Fischereigastkarte beträgt zwei Monate, beginnend mit dem Datum der Ausstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH und Landesverwaltungsgerichte, Norm „FischereiG Bgld 2022 §25“): 0 Treffer.

## Befunde

* **Gastkarte nur mit Karte aus einem anderen Land (`gast_braucht_andere_karte`):** Wer nirgends eine Fischereikarte hat, bekommt im
  Burgenland keine Gastkarte.

## Nicht modelliert

* § 25 Abs 3 und 4 (Vorweisen, Wegfall der Lizenz), § 28 (Verweigerungsgründe), § 30 (Prüfung), die Lizenzbedingungen und die
  Pflichten der Aufsichtsperson nach §§ 32 und 33.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 29 Burgenländisches Fischereigesetz 2022: Fischereikarte ab 14 mit Eignung, Gastkarte nur mit Karte aus einem anderen Land, Fischen unter Aufsicht | `gast_braucht_andere_karte`, `aufsicht_hoechstzahl`

namespace AustrianLawLean.BgldFischG.Karte

/-- § 26 Abs 2 Z 1: Alter für die Jahresfischereikarte. -/
def mindestalter : Nat := 14

/-- § 26 Abs 2: Voraussetzungen der Jahresfischereikarte. `eignung`: Prüfung oder gleichwertige Karte (§ 29 Abs 2); `keinGrund`: kein
    Verweigerungsgrund nach § 28. -/
def jahreskarteMoeglich (alter : Nat) (eignung keinGrund : Bool) : Bool := decide (mindestalter ≤ alter) && eignung && keinGrund

/-- § 27 Abs 1: Eine Gastkarte darf nur an Inhaber einer Karte eines anderen Landes oder einer gleichwertigen EU-Berechtigung gehen. -/
def gastkarteZulaessig (andereKarte : Bool) : Bool := andereKarte

/-- § 27 Abs 3: Gültigkeit in Monaten ab Ausstellung. -/
def gastkarteMonate : Nat := 2

/-- § 25 Abs 5 Satz 3: höchstens drei Unmündige oder eine Person ab 14 je volljähriger Aufsichtsperson. -/
def aufsichtZahlZulaessig (unmuendige abVierzehn : Nat) : Bool :=
  (decide (unmuendige ≤ 3) && abVierzehn == 0) || (unmuendige == 0 && decide (abVierzehn ≤ 1))

/-- § 25 Abs 5: Ohne eigene Karte nur in Begleitung und unter Aufsicht einer volljährigen Person mit gültiger Karte. -/
def ohneKarteUnterAufsicht (aufsichtVolljaehrig aufsichtHatKarte : Bool) : Bool := aufsichtVolljaehrig && aufsichtHatKarte

theorem gast_braucht_andere_karte : gastkarteZulaessig false = false := rfl

theorem aufsicht_hoechstzahl :
    aufsichtZahlZulaessig 3 0 = true ∧ aufsichtZahlZulaessig 4 0 = false ∧ aufsichtZahlZulaessig 0 1 = true ∧
      aufsichtZahlZulaessig 0 2 = false := by decide

theorem karte_ab_vierzehn :
    jahreskarteMoeglich 14 true true = true ∧ jahreskarteMoeglich 13 true true = false ∧ jahreskarteMoeglich 14 false true = false := by
  decide

end AustrianLawLean.BgldFischG.Karte
