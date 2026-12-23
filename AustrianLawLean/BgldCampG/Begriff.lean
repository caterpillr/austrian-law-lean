/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz (BgldCampG): „Campingplatz“ in der Fassung bis 31. Dezember 2026 und ab 1. Jänner 2027 (§ 1)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026, CC BY 4.0, und künftige Fassung vom 1. Jänner 2027 (LGBl. Nr. 91/2026, XXIII. GP, RV 0950, AB 1023). Camping- und Mobilheimplatzgesetz (Gesetzesnummer `10000156`, LGBl. Nr. 44/1982, zuletzt geändert durch LGBl. Nr. 83/2020). Dokumentnummern: § 1 Fassung bis 31. 12. 2026 `LBG40019958`, § 1 Fassung ab 1. 1. 2027 `LBG40029880`.

Zitate (wörtlich):
* **§ 1, Fassung vom 23. Dezember 2026:** „Unter einem Campingplatz im Sinne dieses Gesetzes ist eine Fläche zu verstehen, die im Rahmen des Fremdenverkehrs zum Zwecke des Aufstellens von Zelten oder Wohnwagen für wenigstens zehn Personen einschließlich des damit verbundenen Abstellens von Kraftfahrzeugen für einen Zeitraum von mehr als einer Woche entgeltlich oder unentgeltlich bereitgestellt wird.“
* **§ 1 Abs 1, Fassung vom 1. Jänner 2027:** „… für wenigstens zehn Personen oder sechs Standplätze für einen Zeitraum von mehr als einer Woche pro Jahr entgeltlich oder unentgeltlich bereitgestellt wird.“ (Der Satzanfang nennt außerdem Kraftfahrzeuge oder Wohnmobile im Sinne des § 2 Z 28a KFG 1967; hier nicht gerechnet.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 92/06/0180 vom 9. Juni 1994 (Burgenland, Rechtssatz): zur Adressatin eines Auftrags für Mobilheimplätze. Betrifft nicht den Begriff „Campingplatz“ und die Fassung von 1994; hier nicht modelliert.

## Befunde

* **Die Grenze von zehn Personen bleibt bis Ende 2026 (`alt_grenze_personen`):** Ein Platz für neun Personen ist kein Campingplatz im Sinn des § 1, für zehn schon (bei mehr als sieben Tagen).
* **Die Wochengrenze ist strikt (`alt_grenze_tage`):** Sieben Tage sind kein Zeitraum von „mehr als einer Woche“, acht Tage schon.
* **Ab 1. Jänner 2027 zählen sechs Standplätze (`neu_sechs_standplaetze`):** Ein Platz mit sechs Standplätzen und ohne zehn Personen ist ab dem 1. 1. 2027 ein Campingplatz, bis 31. 12. 2026 nicht (`fassung_unterschied`). Das ist eine Änderung des Begriffs, nicht nur der Form. Das Modell rechnet beide Fassungen nebeneinander; welche Fassung für ein bestimmtes Verfahren gilt, ist nicht modelliert.
* **Die neue Fassung macht den Begriff nicht enger (`neu_weiter_als_alt`):** Jeder Platz, der nach der Fassung bis 2026 ein Campingplatz war, ist es auch nach der Fassung ab 2027. Das gilt, wenn Tage je Aufenthalt und Tage pro Jahr gleich gezählt werden (Annahme).
* **‚Pro Jahr‘ steht nur in der neuen Fassung:** Der Text bis 2026 nennt keine Jahresgrenze für den Zeitraum. Ob dort ein Zeitraum pro Stay oder pro Jahr zählt, ist im alten Text offen; das Modell nimmt die Dauer als Eingabe in Tagen.

**Annahmen (Lesarten):** (1) „mehr als einer Woche“ wird als mehr als 7 Tage gerechnet. (2) „wenigstens zehn Personen“ ist eine Zahl an Personen, die der Platz für Zelte oder Wohnwagen aufnimmt, nicht die tatsächliche Belegung. (3) „Standplätze“ sind in der Fassung ab 2027 nicht definiert; das Modell nimmt ihre Zahl als Eingabe. (4) Fremdenverkehr und Zweck (Zelte oder Wohnwagen) sind nicht geprüft und gelten als gegeben.

## Geltungsbeginn

Das Modell rechnet die Fassung bis 31. Dezember 2026 und die Fassung ab 1. Januar 2027 (LGBl. Nr. 91/2026) nebeneinander. Welche Fassung für ein Verfahren gilt, ist nicht gerechnet (Übergangsregeln § 31 und § 32 Abs 5 nicht gelesen im Detail).

## Nicht modelliert

Die übrigen Begriffe der neuen Fassung (Wohnmobilstellplatz, Abs 3; Mikrocampingplatz, Abs 4) und die Verweise auf das KFG 1967 in der Fassung BGBl. I Nr. 79/2026 sind nicht gerechnet. Die Übergangsregeln (§ 31, Fassung bis 2026; § 32 Abs 5 der Fassung 2027) bestimmen, welche Fassung auf bereits bestehende Plätze anzuwenden ist; sie sind nicht gerechnet. Nach § 31 Abs 1 gelten rechtmäßig bestehende Campingplätze als bewilligt. Zeltlager von Jugendorganisationen und die anderen Ausnahmen nach § 18 Abs 1 gelten nicht als Campingplatz; sie sind nicht gerechnet, so dass das Modell für solche Zeltlager zu weit geht. Die Wirkung der Änderung für bestehende Bewilligungen ist deshalb offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 BgldCampG in der Fassung bis 2026 und ab 2027 | `alt_grenze_personen`, `alt_grenze_tage`, `neu_sechs_standplaetze`, `fassung_unterschied`, `neu_weiter_als_alt`

namespace AustrianLawLean.BgldCampG.Begriff

/-! ## Fassung bis 31. Dezember 2026 (§ 1) -/

/-- § 1, Fassung bis 2026: Campingplatz ist eine Fläche, die für wenigstens zehn Personen zum Aufstellen von Zelten oder Wohnwagen bereitgestellt wird, für einen Zeitraum von mehr als einer Woche (mehr als 7 Tage). Eingaben: Personenzahl, Dauer in Tagen. -/
def campingplatzBis2026 (personen tage : Nat) : Bool :=
  decide (10 ≤ personen) && decide (7 < tage)

theorem alt_grenze_personen :
    campingplatzBis2026 9 8 = false ∧ campingplatzBis2026 10 8 = true := by
  decide

theorem alt_grenze_tage :
    campingplatzBis2026 10 7 = false ∧ campingplatzBis2026 10 8 = true := by
  decide

/-! ## Fassung ab 1. Jänner 2027 (§ 1 Abs 1) -/

/-- § 1 Abs 1, Fassung ab 2027: Campingplatz ist eine Fläche für wenigstens zehn Personen oder sechs Standplätze, für einen Zeitraum von mehr als einer Woche pro Jahr (mehr als 7 Tage). Eingaben: Personenzahl, Standplätze, Tage pro Jahr. -/
def campingplatzAb2027 (personen standplaetze tage : Nat) : Bool :=
  (decide (10 ≤ personen) || decide (6 ≤ standplaetze)) && decide (7 < tage)

theorem neu_sechs_standplaetze :
    campingplatzAb2027 0 5 8 = false ∧ campingplatzAb2027 0 6 8 = true := by
  decide

/-- Der Unterschied der beiden Fassungen an einem Beispiel: sechs Standplätze, acht Tage, keine zehn Personen. -/
theorem fassung_unterschied :
    campingplatzBis2026 0 8 = false ∧ campingplatzAb2027 0 6 8 = true := by
  decide

/-- Die neue Fassung ist nicht enger: Jeder Platz, der nach der alten Fassung Campingplatz ist, ist es auch nach der neuen. -/
theorem neu_weiter_als_alt (p s t : Nat) (h : campingplatzBis2026 p t = true) :
    campingplatzAb2027 p s t = true := by
  unfold campingplatzBis2026 at h
  unfold campingplatzAb2027
  simp at *
  omega

end AustrianLawLean.BgldCampG.Begriff
