/-!
# Salzburger Campingplatzgesetz (S.CampG): Stellplatz, Kfz-Abstellplatz und Mobilheime (§ 5 Abs 2 Z 4, § 7b Abs 3, § 7c Abs 1 bis 3 S.CampG)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 14. Dezember 2026, CC BY 4.0. Salzburger Campingplatzgesetz – S.CampG (Gesetzesnummer `20000849`, LGBl Nr 44/2013, zuletzt geändert durch LGBl Nr 64/2026). Dokumentnummern: § 5 (`LSB40014880`, ab 1. Juli 2013), § 7b (`LSB40026104`, ab 1. Oktober 2022), § 7c (`LSB40031101`, ab 1. August 2026).

Zitate:
* **§ 5 Abs 2 Z 4 S.CampG:** „für jeden Stellplatz mindestens einen Kraftfahrzeug-Abstellplatz auf dem Campingplatz.“
* **§ 7b Abs 3 S.CampG:** „Die von Zelten, Wohnmobilen oder Wohnwagen samt ihrem handelsüblichen Zubehör und den zulässigen Anlagen gemäß Abs 2 zweiter Satz überdeckte Fläche darf pro Stellplatz insgesamt nicht mehr als 45 m 2 betragen.“ (RIS-Schreibweise der Fläche)
* **§ 7c Abs 1 S.CampG:** „Mobilheime dürfen auf höchstens 30 % der Gesamtanzahl an Stellplätzen aufgestellt werden.“
* **§ 7c Abs 2 S.CampG (dritter Satz):** „Mobilheime müssen freistehend und eingeschossig sein und dürfen nicht unterkellert werden, außerdem dürfen sie kein Vorzelt haben.“
* **§ 7c Abs 3 S.CampG:** „Die von Mobilheimen samt ihrem handelsüblichen Zubehör überdeckte Fläche darf pro Stellplatz insgesamt nicht mehr als 60 m 2 betragen.“ (RIS-Schreibweise der Fläche)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 14. Dezember 2026 im RIS (VwGH, Suchwort ‚Campingplatz‘): zur Mobilheim-Grenze von 30 Prozent und den Flächen nach § 7b und § 7c keine Entscheidung gefunden. Zur Begriffsbestimmung und zu Wohnmobilen siehe `SbgCampG.Begriff`.

## Befunde

* **Mobilheime nur bis 30 Prozent der Stellplätze (`mobil_grenze`, `mobil_zehn`):** Bei 100 Stellplätzen sind 30 Mobilheime zulässig, 31 nicht; bei zehn Stellplätzen drei, vier nicht. Die Grenze ist eine Anteils-Grenze, keine Zahl (Kreuzmultiplikation `100 · Mobilheime ≤ 30 · Stellplätze`).
* **Zelt-Fläche und Mobilheim-Fläche sind verschieden (`zelt_flaeche_grenze`, `mobil_flaeche_grenze`):** 45 m² je Stellplatz für Zelte, Wohnmobile und Wohnwagen, 60 m² für Mobilheime (mit Zubehör überdeckte Fläche). Die Grenzen liegen je bei dem genannten Wert.
* **Mobilheime haben eigene Bauregeln (`bauart_genuegt`, `bauart_fehlt_eine`):** Freistehend, eingeschossig, nicht unterkellert, ohne Vorzelt (§ 7c Abs 2 dritter Satz). Fehlt eine dieser vier Eigenschaften, ist das Mobilheim unzulässig; eine Eigenschaft wird nicht durch eine andere ersetzt. `bauartGenuegt` heißt nur „dritter Satz erfüllt“, nicht „zulässig“. Die Ortsbeweglichkeit und das Bauverbot des ersten und zweiten Satzes von § 7c Abs 2 sind nicht Teil dieser Prüfung (siehe unten).
* **Ein Kfz-Abstellplatz je Stellplatz (`kfz_grenze`, `kfz_gleich_genuegt`, `kfz_einer_weniger`):** Die Zahl der Kfz-Abstellplätze muss mindestens so groß sein wie die der Stellplätze; für jede Stellplatzzahl genügt die gleiche Zahl, einer weniger nicht.

**Annahmen (Lesarten):** (1) Die 30 Prozent sind auf die Gesamtzahl der Stellplätze bezogen, wie der Wortlaut sagt; die Auskunftspflicht nach § 7c Abs 5 (Überschreitung ab 10 %) steht in `SbgCampG.Uebergang`. (2) Flächen sind in ganzen Quadratmetern; ein Zubehörbauteil, das zur überdeckten Fläche zählt, muss der Anwender selbst addieren. (3) „Eingeschossig“ und „freistehend“ sind Tatsachen (`Mobilheim`-Felder), kein Modell der Bauordnung.

## Nicht modelliert

Die Ortsbeweglichkeit und das Bauverbot für bauliche Anlagen auf dem Stellplatz für Mobilheime (§ 7c Abs 2 erster und zweiter Satz) sind nicht modelliert (§ 7b Abs 2 steht in `SbgCampG.Bewilligung`; § 7b Abs 1, die Ortsbeweglichkeit von Zelten, Wohnmobilen und Wohnwagen, ist nicht modelliert); ein Mobilheim, das nicht ortsbeweglich ist, bekommt im Modell keinen Unzulässig-Befund. Die Übergangsfristen des § 16 Abs 7 und 8 (die Funktionen hier rechnen die heutigen Regeln, für Bestand vom 1. Oktober 2022 gilt `SbgCampG.Uebergang`), das Zubehör nach § 7a Z 3 und das Harmonie-Gebot des § 7c Abs 4 (Landschaftsbild); Verzeichnis und Auskunft (§ 7c Abs 1a und 5) stehen in `SbgCampG.Uebergang`, § 7a in `SbgCampG.Bewilligung`, § 8a in `SbgCampG.Betrieb`; die Wohnmobil-Campingplätze (§ 12a) stehen zum Teil in `SbgCampG.Verfahren`, die Strafen (§ 15) in `SbgCampG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 2 Z 4, 7b Abs 3, 7c S.CampG | `mobil_grenze`, `mobil_zehn`, `zelt_flaeche_grenze`, `mobil_flaeche_grenze`, `bauart_genuegt`, `bauart_fehlt_eine`

namespace AustrianLawLean.SbgCampG.Stellplatz

/-! ## Kfz-Abstellplätze (§ 5 Abs 2 Z 4) -/

/-- § 5 Abs 2 Z 4: für jeden Stellplatz mindestens ein Kfz-Abstellplatz. -/
def kfzGenuegt (stellplaetze kfzAbstellplaetze : Nat) : Bool :=
  decide (stellplaetze ≤ kfzAbstellplaetze)

theorem kfz_grenze :
    kfzGenuegt 30 30 = true ∧ kfzGenuegt 30 29 = false := by
  decide

/-- Für jede Stellplatzzahl genügt dieselbe Zahl an Kfz-Abstellplätzen. -/
theorem kfz_gleich_genuegt (s : Nat) : kfzGenuegt s s = true := by
  simp [kfzGenuegt]

/-- Für jede positive Stellplatzzahl genügt ein Kfz-Abstellplatz weniger nicht. -/
theorem kfz_einer_weniger (s : Nat) (h : 0 < s) : kfzGenuegt s (s - 1) = false := by
  simp only [kfzGenuegt, decide_eq_false_iff_not]
  omega

/-! ## Mobilheime: Anteil (§ 7c Abs 1) -/

/-- § 7c Abs 1: Mobilheime höchstens 30 Prozent der Stellplätze, als Kreuzmultiplikation `100 · Mobilheime ≤ 30 · Stellplätze`. -/
def mobilheimAnteilGenuegt (mobilheime stellplaetze : Nat) : Bool :=
  decide (100 * mobilheime ≤ 30 * stellplaetze)

theorem mobil_grenze :
    mobilheimAnteilGenuegt 30 100 = true ∧ mobilheimAnteilGenuegt 31 100 = false := by
  decide

theorem mobil_zehn :
    mobilheimAnteilGenuegt 3 10 = true ∧ mobilheimAnteilGenuegt 4 10 = false := by
  decide

/-- Beispiel: Bei 25 Stellplätzen sind sieben Mobilheime erlaubt (28 Prozent), acht nicht (32 Prozent). -/
theorem beispiel_25 :
    mobilheimAnteilGenuegt 7 25 = true ∧ mobilheimAnteilGenuegt 8 25 = false := by
  decide

/-! ## Flächen je Stellplatz (§ 7b Abs 3, § 7c Abs 3) -/

/-- § 7b Abs 3: Zelte, Wohnmobile, Wohnwagen samt Zubehör höchstens 45 m² je Stellplatz (ganze Quadratmeter). -/
def zeltFlaecheGenuegt (quadratmeter : Nat) : Bool :=
  decide (quadratmeter ≤ 45)

/-- § 7c Abs 3: Mobilheime samt Zubehör höchstens 60 m² je Stellplatz (ganze Quadratmeter). -/
def mobilheimFlaecheGenuegt (quadratmeter : Nat) : Bool :=
  decide (quadratmeter ≤ 60)

theorem zelt_flaeche_grenze :
    zeltFlaecheGenuegt 45 = true ∧ zeltFlaecheGenuegt 46 = false := by
  decide

theorem mobil_flaeche_grenze :
    mobilheimFlaecheGenuegt 60 = true ∧ mobilheimFlaecheGenuegt 61 = false := by
  decide

/-- Ausgewiesen: 60 m² sind für Mobilheime mehr als 45 m² für Zelte und Wohnwagen; die beiden Grenzen sind nicht vertauschbar. -/
theorem flaechen_verschieden :
    zeltFlaecheGenuegt 50 = false ∧ mobilheimFlaecheGenuegt 50 = true := by
  decide

/-! ## Mobilheim-Bauart (§ 7c Abs 2) -/

/-- Die Bauart eines Mobilheims. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Mobilheim where
  freistehend : Bool
  eingeschossig : Bool
  unterkellert : Bool
  vorzelt : Bool

/-- § 7c Abs 2 dritter Satz: freistehend und eingeschossig, nicht unterkellert, kein Vorzelt. Nur dieser Satz: Ortsbeweglichkeit und Bauverbot (erster und zweiter Satz), Fläche (Abs 3), Anteil (Abs 1) und Landschaftsbild (Abs 4) sind nicht geprüft, `true` heißt also nicht „zulässig“. -/
def bauartGenuegt (m : Mobilheim) : Bool :=
  m.freistehend && m.eingeschossig && !m.unterkellert && !m.vorzelt

theorem bauart_genuegt :
    bauartGenuegt ⟨true, true, false, false⟩ = true := by
  decide

theorem mobilheim_unterkellert_unzulaessig :
    bauartGenuegt ⟨true, true, true, false⟩ = false := by
  decide

theorem mobilheim_vorzelt_unzulaessig :
    bauartGenuegt ⟨true, true, false, true⟩ = false := by
  decide

theorem mobilheim_nicht_freistehend_unzulaessig :
    bauartGenuegt ⟨false, true, false, false⟩ = false := by
  decide

theorem mobilheim_nicht_eingeschossig_unzulaessig :
    bauartGenuegt ⟨true, false, false, false⟩ = false := by
  decide

/-- Fehlt eine der vier Eigenschaften des dritten Satzes, ist er nicht erfüllt, gleich wie die anderen drei aussehen. -/
theorem bauart_fehlt_eine (m : Mobilheim)
    (h : m.freistehend = false ∨ m.eingeschossig = false ∨ m.unterkellert = true ∨ m.vorzelt = true) :
    bauartGenuegt m = false := by
  cases m with
  | mk f e u v =>
    simp only at h
    rcases h with h | h | h | h <;> subst h <;> simp [bauartGenuegt]

/-! ## Die allgemeinen Sätze an Zahlen -/

/-- 80 Stellplätze: 80 Kfz-Abstellplätze genügen, 79 nicht (`kfz_gleich_genuegt`, `kfz_einer_weniger`); ein zweigeschossiges Mobilheim mit Vorzelt erfüllt den dritten Satz nicht (`bauart_fehlt_eine`). -/
example : kfzGenuegt 80 80 = true ∧ kfzGenuegt 80 79 = false ∧
    bauartGenuegt ⟨true, false, false, true⟩ = false :=
  ⟨kfz_gleich_genuegt 80, kfz_einer_weniger 80 (by decide),
    bauart_fehlt_eine ⟨true, false, false, true⟩ (Or.inr (Or.inl rfl))⟩

end AustrianLawLean.SbgCampG.Stellplatz
