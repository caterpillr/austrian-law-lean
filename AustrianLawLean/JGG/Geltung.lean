import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zeitliche Fassungen und maßgebendes Alter im JGG 1988 (§§ 1, 46a, 63 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 1 (`NOR40221713`), § 46a (`NOR40254238`), § 63 (`NOR40281180`).

Zitate:
* § 1 Abs 1 Z 2 JGG 1988: „Jugendlicher: wer das vierzehnte, aber noch nicht das achtzehnte Lebensjahr vollendet hat;“
* § 1 Abs 1 Z 3 JGG 1988: „Jugendstraftat: eine mit gerichtlicher Strafe bedrohte Handlung, die von einem Jugendlichen begangen wird;“
* § 1 Abs 2 JGG 1988: „Ist zweifelhaft, ob ein Beschuldigter zur Zeit der Tat oder im Zeitpunkt der Verfahrenshandlung das achtzehnte Lebensjahr vollendet hat, so sind die für Jugendliche geltenden Verfahrensbestimmungen anzuwenden.“
* § 46a Abs 2 JGG 1988: „Die §§ 31, 32 Abs. 1 bis 4, 35 Abs. 1 zweiter Satz und 1b, 35a, 36, 37 Abs. 2 und 3, 40, 42, 43 Abs. 1, 45, 46, § 48 Z 1 und 4, 49 sowie 50 gelten in allen Fällen, in denen die Tat vor Vollendung des einundzwanzigsten Lebensjahres begangen wurde beziehungsweise der Beschuldigte im Zeitpunkt der Verfahrenshandlung das einundzwanzigste Lebensjahr noch nicht vollendet hat, entsprechend.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0103987**: »Die Strafmündigkeit beginnt mit dem Ende jenes Tages, an dem das 14. Lebensjahr vollendet wird, also mit Ablauf des 14. Geburtstages.«
* **OGH RS0086923**: Die §§ 32 Abs 4 und 38 JGG setzen voraus, dass der Beschuldigte zur Zeit der Verfahrenshandlung Jugendlicher ist; die §§ 4 bis 13 JGG knüpfen an die Jugendstraftat an.

## Spannungen

* `alterJGG` zählt ein Lebensjahr erst mit Ablauf des Geburtstags. RS0103987 sagt das für das 14. Lebensjahr. Die Übertragung auf 16, 18 und 21 ist eine Analogie des Modells und im RIS-Text nicht ausgesprochen.
* § 46a Abs 2 verbindet Tatzeit und Verfahrenszeit mit »beziehungsweise«. Wer die Tat vor dem 21. Geburtstag begangen hat, aber bei der Verfahrenshandlung älter ist, fällt je nach Lesart darunter oder nicht: `verfahrensbestimmungFuerJunge` antwortet `.offen`.

## Nicht modelliert

* § 63 als Ganzes: Hier stehen nur die Stichtage, die Paket 1 braucht (§§ 5 bis 39). Die Übergangsbestimmungen der §§ 64 bis 66 und der Artikel gehören zu einem anderen Paket.
* § 46a im Übrigen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 46a, 63 JGG 1988, OGH RS0103987, RS0086923 | `jggFassung_vor_stammfassung`, `jggAlter_grenze_18`

namespace AustrianLawLean.JGG.Geltung

open Grundlagen Grundlagen.Wertung

/-- Stichtage der Fassungen, nach denen Paket 1 unterscheidet (§ 63 JGG). -/
inductive Fassung where
  | stammfassung
  | bgbl19_2001
  | bgbl93_2007
  | bgbl52_2009
  | bgbl154_2015
  | bgbl105_2019
  | bgbl20_2020
  | bgbl223_2022
  | massnahmen2023
  | bgbl34_2024
  | bgbl50_2025
  | bgbl91_2026
  deriving DecidableEq, Repr

/-- Tag, ab dem die jeweilige Fassung gilt: 1. Jänner 1989 (§ 62), 1. Juli 2001 (Altersgrenze 18), 1. Jänner 2008, 1. Juni 2009, 1. Jänner 2016, 1. Jänner 2020 (§ 19 Abs 4), 1. Juni 2020, 1. Jänner 2023, 1. September 2023 (BGBl I 98/2023 und 223/2022), 18. April 2024, 1. September 2025 (§ 17c Abs 1), 30. Oktober 2026. -/
def ab : Fassung → Datum
  | .stammfassung => ⟨1989, 1, 1⟩
  | .bgbl19_2001 => ⟨2001, 7, 1⟩
  | .bgbl93_2007 => ⟨2008, 1, 1⟩
  | .bgbl52_2009 => ⟨2009, 6, 1⟩
  | .bgbl154_2015 => ⟨2016, 1, 1⟩
  | .bgbl105_2019 => ⟨2020, 1, 1⟩
  | .bgbl20_2020 => ⟨2020, 6, 1⟩
  | .bgbl223_2022 => ⟨2023, 1, 1⟩
  | .massnahmen2023 => ⟨2023, 9, 1⟩
  | .bgbl34_2024 => ⟨2024, 4, 18⟩
  | .bgbl50_2025 => ⟨2025, 9, 1⟩
  | .bgbl91_2026 => ⟨2026, 10, 30⟩

/-- Ist die Fassung am Tag schon in Kraft? -/
def gilt (f : Fassung) (tag : Datum) : Bool := Datum.le (ab f) tag

/-- **Satz:** Vor der Stammfassung gilt keine der Fassungen; an ihrem Tag gilt die Stammfassung, aber noch nicht die Novelle 2023. -/
theorem jggFassung_vor_stammfassung :
    gilt .stammfassung ⟨1988, 12, 31⟩ = false ∧ gilt .stammfassung ⟨1989, 1, 1⟩ = true ∧ gilt .massnahmen2023 ⟨1989, 1, 1⟩ = false ∧
    gilt .massnahmen2023 ⟨2023, 8, 31⟩ = false ∧ gilt .massnahmen2023 ⟨2023, 9, 1⟩ = true := by
  decide

/-- Vollendete Lebensjahre am Tag, gezählt jeweils erst mit Ablauf des Geburtstags (RS0103987). -/
def alterJGG (geburt tag : Datum) : Nat := Datum.lebensalter geburt (Datum.vortag tag)

/-- Jugendlicher: das 14., aber noch nicht das 18. Lebensjahr vollendet (§ 1 Abs 1 Z 2 JGG). -/
def istJugendlich (alter : Nat) : Bool := decide (14 ≤ alter ∧ alter < 18)

/-- Junger Erwachsener: das 18., aber noch nicht das 21. Lebensjahr vollendet (§ 1 Abs 1 Z 5 JGG). -/
def istJungerErwachsener (alter : Nat) : Bool := decide (18 ≤ alter ∧ alter < 21)

/-- **Satz (§ 1):** Der 18. Geburtstag selbst zählt noch zum Jugendalter, der Tag danach nicht; ebenso beim 21. Geburtstag. -/
theorem jggAlter_grenze_18 :
    istJugendlich (alterJGG ⟨2000, 5, 10⟩ ⟨2018, 5, 10⟩) = true ∧
    istJugendlich (alterJGG ⟨2000, 5, 10⟩ ⟨2018, 5, 11⟩) = false ∧
    istJungerErwachsener (alterJGG ⟨2000, 5, 10⟩ ⟨2021, 5, 10⟩) = true ∧
    istJungerErwachsener (alterJGG ⟨2000, 5, 10⟩ ⟨2021, 5, 11⟩) = false ∧
    istJugendlich (alterJGG ⟨2000, 5, 10⟩ ⟨2014, 5, 10⟩) = false ∧
    istJugendlich (alterJGG ⟨2000, 5, 10⟩ ⟨2014, 5, 11⟩) = true := by
  decide

/-- § 1 Abs 2 JGG: Gelten die Verfahrensbestimmungen für Jugendliche? Bei zweifelhaftem Alter (`none`) ja; sonst nach dem Alter bei der Verfahrenshandlung (RS0086923). Wer noch nicht 14 ist, ist unmündig (nicht Jugendlicher). -/
def jugendlicherBeschuldigter (alterBeiHandlung : Option Nat) : Bool :=
  match alterBeiHandlung with
  | none => true
  | some a => istJugendlich a

/-- **Satz (§ 1 Abs 2):** Zweifel genügt; 17 ja, 18 nein. -/
theorem jggZweifel_faelle :
    jugendlicherBeschuldigter none = true ∧ jugendlicherBeschuldigter (some 17) = true ∧
    jugendlicherBeschuldigter (some 18) = false ∧ jugendlicherBeschuldigter (some 13) = false := by
  decide

/-- § 46a Abs 2 JGG (Fassung seit 1. September 2023): Gelten die dort genannten Bestimmungen (darunter §§ 31, 32 Abs 1 bis 4, 35a, 36, 37 Abs 2 und 3) für eine Person, die bei der Tat noch nicht 21 war? `alterBeiTat` in vollendeten Jahren. Bei der Verfahrenshandlung noch nicht 21: ja; bei der Handlung 21 oder älter: nach dem Wort »beziehungsweise« offen. Tat ab 21: nein. -/
def verfahrensbestimmungFuerJunge (alterBeiTat alterBeiHandlung : Nat) : Wertung :=
  if 21 ≤ alterBeiTat then .nein
  else if alterBeiHandlung < 21 then .ja
  else .offen

/-- **Satz (§ 46a Abs 2):** Grenzen an beiden Seiten. -/
theorem jggJunge_faelle :
    verfahrensbestimmungFuerJunge 20 20 = .ja ∧ verfahrensbestimmungFuerJunge 20 21 = .offen ∧
    verfahrensbestimmungFuerJunge 21 20 = .nein ∧ verfahrensbestimmungFuerJunge 21 30 = .nein := by
  decide

/-! ## Weitere Randfälle -/

/-- **Satz (§ 63):** Jede Fassung gilt ab ihrem Stichtag und am Tag davor noch nicht. -/
theorem jggStichtage :
    (gilt .stammfassung ⟨1989, 1, 1⟩ && !gilt .stammfassung ⟨1988, 12, 31⟩ &&
     gilt .bgbl19_2001 ⟨2001, 7, 1⟩ && !gilt .bgbl19_2001 ⟨2001, 6, 30⟩ &&
     gilt .bgbl93_2007 ⟨2008, 1, 1⟩ && !gilt .bgbl93_2007 ⟨2007, 12, 31⟩ &&
     gilt .bgbl52_2009 ⟨2009, 6, 1⟩ && !gilt .bgbl52_2009 ⟨2009, 5, 31⟩ &&
     gilt .bgbl154_2015 ⟨2016, 1, 1⟩ && !gilt .bgbl154_2015 ⟨2015, 12, 31⟩ &&
     gilt .bgbl105_2019 ⟨2020, 1, 1⟩ && !gilt .bgbl105_2019 ⟨2019, 12, 31⟩ &&
     gilt .bgbl20_2020 ⟨2020, 6, 1⟩ && !gilt .bgbl20_2020 ⟨2020, 5, 31⟩ &&
     gilt .bgbl223_2022 ⟨2023, 1, 1⟩ && !gilt .bgbl223_2022 ⟨2022, 12, 31⟩ &&
     gilt .massnahmen2023 ⟨2023, 9, 1⟩ && !gilt .massnahmen2023 ⟨2023, 8, 31⟩ &&
     gilt .bgbl34_2024 ⟨2024, 4, 18⟩ && !gilt .bgbl34_2024 ⟨2024, 4, 17⟩ &&
     gilt .bgbl50_2025 ⟨2025, 9, 1⟩ && !gilt .bgbl50_2025 ⟨2025, 8, 31⟩ &&
     gilt .bgbl91_2026 ⟨2026, 10, 30⟩ && !gilt .bgbl91_2026 ⟨2026, 10, 29⟩) = true := by
  decide

/-- **Satz (§ 1 Abs 1 Z 5):** 17 ist nicht, 18 bis 20 sind, 21 ist kein junger Erwachsener. -/
theorem jggJungerErwachsener_grenzen :
    istJungerErwachsener 17 = false ∧ istJungerErwachsener 18 = true ∧ istJungerErwachsener 20 = true ∧ istJungerErwachsener 21 = false := by
  decide

end AustrianLawLean.JGG.Geltung
