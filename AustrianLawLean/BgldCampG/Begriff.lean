import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz (BgldCampG): „Campingplatz“ in der Fassung bis 31. Dezember 2026 und ab 1. Jänner 2027 (§ 1)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026, CC BY 4.0, und künftige Fassung vom 1. Jänner 2027 (LGBl. Nr. 91/2026, XXIII. GP, RV 0950, AB 1023). Camping- und Mobilheimplatzgesetz (Gesetzesnummer `10000156`, LGBl. Nr. 44/1982, zuletzt geändert durch LGBl. Nr. 83/2020). Dokumentnummern: § 1 Fassung bis 31. 12. 2026 `LBG40019958`, § 1 Fassung ab 1. 1. 2027 `LBG40029880`.

Zitate (wörtlich):
* **§ 1, Fassung vom 23. Dezember 2026:** „Unter einem Campingplatz im Sinne dieses Gesetzes ist eine Fläche zu verstehen, die im Rahmen des Fremdenverkehrs zum Zwecke des Aufstellens von Zelten oder Wohnwagen für wenigstens zehn Personen einschließlich des damit verbundenen Abstellens von Kraftfahrzeugen für einen Zeitraum von mehr als einer Woche entgeltlich oder unentgeltlich bereitgestellt wird.“
* **§ 1 Abs 1, Fassung vom 1. Jänner 2027:** „… für wenigstens zehn Personen oder sechs Standplätze für einen Zeitraum von mehr als einer Woche pro Jahr entgeltlich oder unentgeltlich bereitgestellt wird.“ (Der Satzanfang nennt außerdem Kraftfahrzeuge oder Wohnmobile im Sinne des § 2 Z 28a KFG 1967; hier nicht gerechnet.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 92/06/0180 vom 9. Juni 1994 (Burgenland, Rechtssatz): zur Adressatin eines Auftrags für Mobilheimplätze. Betrifft nicht den Begriff ‚Campingplatz‘; hier nicht modelliert.

## Befunde

* **Die Grenze von zehn Personen gilt bis Ende 2026 (`alt_grenze_personen`), in dieser Form seit 17. Juli 2018 (`alt_stichtag`):** Ein Platz für neun Personen ist kein Campingplatz im Sinn des § 1, für zehn schon (bei mehr als sieben Tagen).
* **Die Wochengrenze ist strikt (`alt_grenze_tage`):** Sieben Tage sind kein Zeitraum von „mehr als einer Woche“, acht Tage schon.
* **Ab 1. Jänner 2027 zählen sechs Standplätze (`neu_sechs_standplaetze`):** Ein Platz mit sechs Standplätzen und ohne zehn Personen erfüllt ab dem 1. 1. 2027 die Merkmale des Campingplatzes, bis 31. 12. 2026 nicht (`fassung_unterschied`).
* **Mikrocampingplatz: die Abgrenzung ist offen (`mikrocamping_ueberschneidung`):** Ein Mikrocampingplatz (§ 1 Abs 4) ist ebenfalls eine Fläche für Zelte und Wohnwagen für mehr als eine Woche pro Jahr, mit höchstens fünf Standplätzen oder zehn Personen und nur für ständig wechselnde Gäste mit höchstens einer Woche Verweildauer. Der Text sagt nicht, ob er dem Abs 1 vorgeht. Bei zehn Personen oder höchstens fünf Standplätzen und solchem Betrieb gibt das Modell deshalb `offen`; ist der Betrieb sicher ein anderer, `ja`.
* **Die neue Fassung macht den Begriff nicht enger (`neu_weiter_als_alt`):** Was nach der Fassung bis 2026 ein Campingplatz war, wird nach der Fassung ab 2027 nie sicher verneint. Das gilt, wenn Tage je Aufenthalt und Tage pro Jahr gleich gezählt werden (Annahme).
* **Zeltlager sind ausgenommen (`zeltlager_ausgenommen`):** Zeltlager von Jugendorganisationen, der öffentlichen Jugendbetreuung und öffentlicher Freiluftveranstaltungen gelten nicht als Campingplätze (§ 18 Abs 1, in beiden Fassungen).
* **‚Pro Jahr‘ steht nur in der neuen Fassung:** Der Text bis 2026 nennt keine Jahresgrenze für den Zeitraum. Ob dort ein Zeitraum je Aufenthalt oder je Jahr zählt, ist im alten Text offen; das Modell nimmt die Dauer als Eingabe in Tagen.

**Annahmen (Lesarten):** (1) „mehr als einer Woche“ wird als mehr als 7 Tage gerechnet. (2) „wenigstens zehn Personen“ ist eine Zahl an Personen, die der Platz für Zelte oder Wohnwagen aufnimmt, nicht die tatsächliche Belegung. (3) „Standplätze“ sind in der Fassung ab 2027 nicht definiert; das Modell nimmt ihre Zahl als Eingabe. (4) Fremdenverkehr und Zweck (Zelte oder Wohnwagen) sind nicht geprüft und gelten als gegeben; damit scheidet der Wohnmobilstellplatz (§ 1 Abs 3, nur Wohnmobile) als Überschneidung aus.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_monoton`), sind ausgewiesen: Sie sagen nichts über den Wortlaut hinaus.

## Geltungsbeginn

Die heutige Fassung des § 1 gilt seit 17. Juli 2018 (LGBl. Nr. 38/2018, § 32 Abs 2); bis dahin verlangte der Text das „vorübergehende“ Aufstellen (bis zu vier Monaten). Vor diesem Tag gibt `campingplatzBis2026` `none`, ebenso ab 1. Jänner 2027. Die Fassung ab 2027 (LGBl. Nr. 91/2026) gibt vor dem 1. Jänner 2027 `offen`. Der Stichtag ist der Tag, an dem die Fläche beurteilt wird; Übergangsregeln (§ 31, in der Fassung 2027 auch dessen Abs 4) sind nicht gerechnet.

## Nicht modelliert

Der Wohnmobilstellplatz (§ 1 Abs 3) und der Mikrocampingplatz (§ 1 Abs 4) als eigene Begriffe sowie die Verweise auf das KFG 1967 in der Fassung BGBl. I Nr. 79/2026. Die Übergangsregeln (§ 31) für bereits bestehende Plätze; nach § 31 Abs 1 gelten rechtmäßig bestehende Campingplätze als bewilligt. Aus der Fassung ab 2027 ebenso nicht: § 1 Abs 2 (auf einem Campingplatz Zelte, Wohnwagen, Wohnmobile oder Mobilheime des Inhabers für wechselnde Gäste, höchstens vier Wochen, höchstens 35 % der Standplatzfläche) und § 20 Abs 4 (Mobilheime des Inhabers auf Mobilheimplätzen). Die Verfahren (Bewilligung nach § 5, Anzeige nach §§ 3 und 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 BgldCampG in der Fassung bis 2026 und ab 2027 | `alt_grenze_personen`, `alt_grenze_tage`, `alt_stichtag`, `neu_sechs_standplaetze`, `mikrocamping_ueberschneidung`, `fassung_unterschied`, `neu_weiter_als_alt`, `zeltlager_ausgenommen`

namespace AustrianLawLean.BgldCampG.Begriff

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Fassung bis 31. Dezember 2026 (§ 1) -/

/-- § 1, Fassung 17. Juli 2018 bis 31. Dezember 2026: Campingplatz ist eine Fläche, die für wenigstens zehn Personen zum Aufstellen von Zelten oder Wohnwagen bereitgestellt wird, für einen Zeitraum von mehr als einer Woche (mehr als 7 Tage). `zeltlager`: ein Zeltlager nach § 18 Abs 1. Außerhalb dieses Zeitraums `none`. -/
def campingplatzBis2026 (stichtag : Datum) (personen tage : Nat) (zeltlager : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 7, 17⟩ then none
  else if Datum.le ⟨2027, 1, 1⟩ stichtag then none
  else some (decide (10 ≤ personen) && decide (7 < tage) && !zeltlager)

theorem alt_grenze_personen :
    campingplatzBis2026 ⟨2026, 12, 23⟩ 9 8 false = some false ∧
      campingplatzBis2026 ⟨2026, 12, 23⟩ 10 8 false = some true := by
  decide

theorem alt_grenze_tage :
    campingplatzBis2026 ⟨2026, 12, 23⟩ 10 7 false = some false ∧
      campingplatzBis2026 ⟨2026, 12, 23⟩ 10 8 false = some true := by
  decide

theorem alt_stichtag :
    campingplatzBis2026 ⟨2018, 7, 16⟩ 20 14 false = none ∧
      campingplatzBis2026 ⟨2018, 7, 17⟩ 20 14 false = some true ∧
      campingplatzBis2026 ⟨2026, 12, 31⟩ 20 14 false = some true ∧
      campingplatzBis2026 ⟨2027, 1, 1⟩ 20 14 false = none := by
  decide

/-! ## Fassung ab 1. Jänner 2027 (§ 1 Abs 1 und 4) -/

/-- § 1 Abs 1, Fassung ab 2027: Campingplatz ist eine Fläche für wenigstens zehn Personen oder sechs Standplätze, für einen Zeitraum von mehr als einer Woche pro Jahr (mehr als 7 Tage). `zeltlager`: ein Zeltlager nach § 18 Abs 1. `nurKurzeAufenthalte`: die Fläche wird nur ständig wechselnden Gästen für höchstens eine Woche Verweildauer bereitgestellt (`none` = unbekannt); dann kommt bei höchstens zehn Personen oder höchstens fünf Standplätzen auch der Mikrocampingplatz (§ 1 Abs 4) in Betracht, und das Gesetz sagt nicht, was vorgeht: `offen`. Vor 2027 `offen`. -/
def campingplatzAb2027 (stichtag : Datum) (personen standplaetze tage : Nat) (zeltlager : Bool)
    (nurKurzeAufenthalte : Option Bool) : Wertung :=
  if Datum.lt stichtag ⟨2027, 1, 1⟩ then .offen
  else if zeltlager || !decide (7 < tage) || !(decide (10 ≤ personen) || decide (6 ≤ standplaetze)) then .nein
  else if (decide (personen ≤ 10) || decide (standplaetze ≤ 5)) && nurKurzeAufenthalte != some false then .offen
  else .ja

theorem neu_sechs_standplaetze :
    campingplatzAb2027 ⟨2027, 1, 1⟩ 0 5 8 false (some false) = .nein ∧
      campingplatzAb2027 ⟨2027, 1, 1⟩ 0 6 8 false (some false) = .ja ∧
      campingplatzAb2027 ⟨2026, 12, 31⟩ 0 6 8 false (some false) = .offen := by
  decide

/-- Zehn Personen oder höchstens fünf Standplätze mit kurzen Aufenthalten: die Abgrenzung zum Mikrocampingplatz ist offen. Elf Personen auf sechs Standplätzen fallen nicht darunter. -/
theorem mikrocamping_ueberschneidung :
    campingplatzAb2027 ⟨2027, 6, 1⟩ 10 5 30 false (some true) = .offen ∧
      campingplatzAb2027 ⟨2027, 6, 1⟩ 10 5 30 false none = .offen ∧
      campingplatzAb2027 ⟨2027, 6, 1⟩ 10 5 30 false (some false) = .ja ∧
      campingplatzAb2027 ⟨2027, 6, 1⟩ 11 6 30 false (some true) = .ja ∧
      campingplatzAb2027 ⟨2027, 6, 1⟩ 10 6 30 false (some true) = .offen ∧
      campingplatzAb2027 ⟨2027, 6, 1⟩ 11 5 30 false (some true) = .offen := by
  decide

/-- § 18 Abs 1: Ein Zeltlager ist kein Campingplatz. -/
theorem zeltlager_ausgenommen :
    campingplatzBis2026 ⟨2026, 12, 23⟩ 20 14 true = some false ∧
      campingplatzAb2027 ⟨2027, 1, 1⟩ 20 10 14 true (some false) = .nein := by
  decide

/-- Der Unterschied der beiden Fassungen an einem Beispiel: sechs Standplätze, acht Tage, keine zehn Personen. -/
theorem fassung_unterschied :
    campingplatzBis2026 ⟨2026, 12, 31⟩ 0 8 false = some false ∧
      campingplatzAb2027 ⟨2027, 1, 1⟩ 0 6 8 false (some false) = .ja := by
  decide

/-- Die neue Fassung verneint nie, was die alte bejaht hat. -/
theorem neu_weiter_als_alt (d e : Datum) (p s t : Nat) (z : Bool) (kurz : Option Bool)
    (he : Datum.lt e ⟨2027, 1, 1⟩ = false) (h : campingplatzBis2026 d p t z = some true) :
    campingplatzAb2027 e p s t z kurz ≠ .nein := by
  unfold campingplatzBis2026 at h
  split at h
  · cases h
  · split at h
    · cases h
    · simp at h
      unfold campingplatzAb2027
      rw [he]
      simp [h.1.1, h.1.2, h.2]
      split <;> simp

/-- Ein `nein` ohne Kenntnis der Aufenthalte bleibt bei jeder Kenntnis ein `nein`. -/
theorem mikrocamping_verfeinerung (d : Datum) (p s t : Nat) (z : Bool) (kurz : Option Bool)
    (h : campingplatzAb2027 d p s t z none = .nein) : campingplatzAb2027 d p s t z kurz = .nein := by
  unfold campingplatzAb2027 at *
  split at h
  · cases h
  · rename_i h1
    rw [ite_eq_right h1]
    split at h
    · rename_i h2
      rw [ite_eq_left h2]
    · split at h <;> cases h

end AustrianLawLean.BgldCampG.Begriff
