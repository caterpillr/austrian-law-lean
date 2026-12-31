import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Grundverkehrsgesetz 2023: Baugrundstücke, Ausländer, Erwerb von Todes wegen (§§ 14, 24, 28, 38)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Grundverkehrsgesetz 2023 (S.GVG 2023), Gesetzesnummer `20001397`, Fassung vom 30. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 11 (`LSB40026422`), § 14 (`LSB40029598`), § 24 (`LSB40029602`), § 28 (`LSB40029604`), § 38, § 48 (`LSB40029618`). Die Land- und Forstwirtschaft steht in `SbgGVG.Genehmigung`.

Zitate (wörtlich, RIS):
* **§ 14 Abs 1 (Einleitung):** „Unter Lebenden abgeschlossene Rechtsgeschäfte sind der/dem Grundverkehrsbeauftragten (§ 45) anzuzeigen, wenn sie die Einräumung, Begründung oder Übertragung eines der folgenden Rechte an Baugrundstücken zum Gegenstand haben:“
* **§ 24 Abs 1 (Einleitung):** „Unter Lebenden abgeschlossene Rechtsgeschäfte, bei welchen der Rechtserwerber ein nicht-gleichgestellter Ausländer (§ 22) ist, bedürfen, sofern nicht ein bloß anzeigepflichtiges Rechtsgeschäft gemäß § 28 vorliegt, zu ihrer vollen Wirksamkeit einer Zustimmung“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Befund:** Die Anzeige für Bauland gibt es nur in Zweitwohnung-Beschränkungsgemeinden und -gebieten (§ 11 Abs 1). Außerhalb dieser Gebiete braucht der Vertrag bei einem erfassten Recht eine Selbsterklärung, in diesen Gebieten nur bei einer Ausnahme nach Z 1, 2, 6 oder 7 (§ 14 Abs 4, `selbsterklaerung_oder_anzeige`).

## Nicht modelliert

* @nicht-modelliert p11/abs2: Ziel des Abschnitts.
* @nicht-modelliert p11/abs3: zuständige Behörde.
* @nicht-modelliert p14/abs3: Berechnung der Dauer befristeter Mietverträge.
* @nicht-modelliert p28/abs2: Frist für die Aufnahme der Nutzung.
* @nicht-modelliert p28/abs3: Bestätigung der Anzeige.
* @nicht-modelliert p28/abs4: Verweis auf § 27 Abs 4.
* @nicht-modelliert p38/abs2: Zweitwohnsitzregeln beim Erwerb von Todes wegen.
* @nicht-modelliert p38/abs4: Bedingungen der Zustimmung.
* @nicht-modelliert p38/abs5: Schenkungen auf den Todesfall.
* @nicht-modelliert p38/abs6: Zuständige Behörden.
* Welche Grundstücke Baugrundstücke sind (§ 12), die Voraussetzungen der Erklärungen (§§ 16 bis 19, 25, 26), die Kreise und Vermutungen der Ausnahmen im Einzelnen (hier eine Wertung).
* Rechtsprechung: nicht abgefragt.
-/

-- Modultabelle: §§ 14, 24, 28, 38 S.GVG 2023 (Baugrund, Ausländer, Todesfall) | `anzeigepflicht14`, `auslaender24`, `erbschaft38`, `selbsterklaerung_oder_anzeige`

set_option autoImplicit false

namespace AustrianLawLean.SbgGVG.Bauland

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Rechte des § 14 Abs 1 und § 24 Abs 1, soweit sie hier vorkommen. -/
inductive Recht where
  | eigentum
  | fruchtgenuss
  | baurecht
  /-- Miete oder Pacht, die aufgrund Befristung oder Kündigungsverzicht mehr als zehn Jahre dauert (§ 14 Abs 1 Z 5). -/
  | bestandLang
  /-- Miete oder Pacht bis zehn Jahre. -/
  | bestandKurz
  deriving DecidableEq, Repr

/-- § 14 Abs 1: Rechte an Baugrundstücken, die angezeigt werden (Z 1 bis 5).
    @key p14/abs1 -/
def rechtAnzeige : Recht → Bool
  | .bestandKurz => false
  | _ => true

/-- § 14 Abs 1 und 2: Anzeige beim Grundverkehrsbeauftragten in einer Zweitwohnung-Beschränkungsgemeinde oder einem -gebiet.
    `ausnahme` fasst die Ausnahmen des § 14 Abs 2 zusammen.
    @key p11/abs1, p14/abs1-2 -/
def anzeigepflicht14 (baugrundstueck beschraenkung : Wertung) (recht : Recht) (ausnahme : Wertung) : Wertung :=
  Wertung.und (Wertung.und baugrundstueck (Wertung.und beschraenkung (Wertung.ofBool (rechtAnzeige recht)))) (Wertung.nicht ausnahme)

/-- § 14 Abs 4: Selbsterklärung im Vertrag bei einem Baugrundstück, wenn es nicht in einem Beschränkungsgebiet liegt
    (Z 1) oder dort eine Ausnahme nach § 14 Abs 2 Z 1, 2, 6 oder 7 vorliegt (Z 2, dann in der Selbsterklärung zu nennen).
    `ausnahmeSelbst` steht nur für diese vier Ziffern: Bei Z 3 bis 5 verlangt die Norm keine Selbsterklärung.
    @key p14/abs4 -/
def selbsterklaerung (baugrundstueck beschraenkung ausnahmeSelbst : Wertung) (recht : Recht) : Wertung :=
  Wertung.und (Wertung.und baugrundstueck (Wertung.ofBool (rechtAnzeige recht))) (Wertung.oder (Wertung.nicht beschraenkung) ausnahmeSelbst)

inductive Folge24 where
  | frei
  | zustimmung
  /-- § 28: nur Anzeige, weil der Hauptwohnsitz für Beruf oder Ruhestand begründet wird. -/
  | anzeige
  | offen
  deriving DecidableEq, Repr

/-- §§ 24 und 28: Folge für einen nicht gleichgestellten Ausländer bei Geschäften unter Lebenden. `ausnahme` fasst § 24 Abs 2 zusammen.
    @key p24/abs1-2, p28/abs1 -/
def auslaender24 (auslaender ausnahme hauptwohnsitzBeruf : Wertung) : Folge24 :=
  match Wertung.und auslaender (Wertung.nicht ausnahme) with
  | .nein => .frei
  | .offen => .offen
  | .ja => match hauptwohnsitzBeruf with
    | .ja => .anzeige
    | .nein => .zustimmung
    | .offen => .offen

/-- § 38 Abs 1 und 3: Zustimmung beim Erwerb von Todes wegen. `naechsterKreis`: Die Person gehört zu den in Abs 3 genannten.
    @key p38/abs1, p38/abs3 -/
def erbschaft38 (naechsterKreis landForstOderAuslaender : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht naechsterKreis) landForstOderAuslaender

/-- **Satz:** Ohne Ausnahme und bei einer Ausnahme nach Z 1, 2, 6 oder 7 braucht es bei einem erfassten Recht entweder die
    Anzeige oder die Selbsterklärung.
    @key p14/abs4 -/
theorem selbsterklaerung_oder_anzeige (b a : Wertung) (r : Recht) (hr : rechtAnzeige r = true) (hb : b ≠ .offen) (ha : a ≠ .offen) :
    Wertung.oder (anzeigepflicht14 .ja b r a) (selbsterklaerung .ja b a r) = .ja := by
  cases b <;> cases a <;> simp_all [anzeigepflicht14, selbsterklaerung] <;> rfl

/-- **Satz:** Bei einer Ausnahme nur nach Z 3 bis 5 im Beschränkungsgebiet braucht es weder Anzeige noch Selbsterklärung.
    @key p14/abs4 -/
theorem keine_erklaerung_bei_z3bis5 (r : Recht) :
    anzeigepflicht14 .ja .ja r .ja = .nein ∧ selbsterklaerung .ja .ja .nein r = .nein := by
  cases r <;> decide

/-- **Beispiele:** Alle Zweige. -/
example : anzeigepflicht14 .ja .ja .eigentum .nein = .ja ∧ anzeigepflicht14 .ja .nein .eigentum .nein = .nein
    ∧ anzeigepflicht14 .ja .ja .fruchtgenuss .nein = .ja ∧ anzeigepflicht14 .ja .ja .baurecht .nein = .ja
    ∧ anzeigepflicht14 .ja .ja .bestandLang .nein = .ja ∧ anzeigepflicht14 .ja .ja .bestandKurz .nein = .nein
    ∧ anzeigepflicht14 .ja .ja .eigentum .ja = .nein ∧ anzeigepflicht14 .nein .ja .eigentum .nein = .nein
    ∧ anzeigepflicht14 .ja .offen .eigentum .nein = .offen ∧ selbsterklaerung .ja .nein .nein .eigentum = .ja
    ∧ selbsterklaerung .ja .ja .ja .eigentum = .ja ∧ selbsterklaerung .ja .ja .nein .eigentum = .nein
    ∧ selbsterklaerung .nein .nein .nein .eigentum = .nein ∧ selbsterklaerung .ja .nein .nein .bestandKurz = .nein := by
  decide

example : auslaender24 .ja .nein .nein = .zustimmung ∧ auslaender24 .ja .nein .ja = .anzeige ∧ auslaender24 .ja .ja .nein = .frei
    ∧ auslaender24 .nein .nein .nein = .frei ∧ auslaender24 .ja .offen .nein = .offen ∧ auslaender24 .offen .nein .nein = .offen
    ∧ auslaender24 .ja .nein .offen = .offen ∧ erbschaft38 .ja .ja = .nein ∧ erbschaft38 .nein .ja = .ja
    ∧ erbschaft38 .nein .nein = .nein ∧ erbschaft38 .offen .ja = .offen := by
  decide

end AustrianLawLean.SbgGVG.Bauland
