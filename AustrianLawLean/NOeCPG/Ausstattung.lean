/-!
# NÖ Campingplatzgesetz 1999: Sanitäranlagen je angefangene Standplätze (§ 6 Abs 2 und 4 NÖ CPG)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 14. Dezember 2026, CC BY 4.0. NÖ Campingplatzgesetz 1999 (Gesetzesnummer `20000657`), § 6 (Dokumentnummer `LNO40005916`, ab 1. Jänner 2015).

Zitat:
* **§ 6 Abs 2 NÖ CPG (Aufzählung im RIS):** „Auf einem Campingplatz muß für je angefangene - 8 Standplätze - ein Waschbecken - ein Klosett - 20 Standplätze eine Dusche - 30 Standplätze - ein Geschirrspülbecken - ein Wäschespülbecken oder eine Waschmaschine vorgesehen sein.“ Die Gliederung mit Gedankenstrichen gibt das RIS so wieder; die Mengen 8, 20 und 30 stehen je vor ihrer Einrichtung.

* **§ 6 Abs 4 NÖ CPG:** „Kein Standplatz darf mehr als 200 m von Anlagen nach Abs. 2 und einer Trinkwasserzapfstelle entfernt sein.“

Der Wortlaut ist in der Gliederung des RIS als Aufzählung mit drei Mengenangaben gefasst (8, 20, 30 Standplätze). Das Modell liest „je angefangene“ als Aufrunden auf die nächste volle Gruppe (Lesart, die Gruppe mit den Angaben 8, 20 und 30 Standplätze gilt je für jede angefangene Gruppe).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu § 6 Abs 2 NÖ CPG gefunden (siehe `NOeCPG.Errichtung`, Abschnitt Rechtsprechung, zur Suche).

## Befunde

* **Die Grenzen sind scharf (`achter_grenzen`, `zwanzig_grenzen`, `dreissig_grenzen`):** Bei 8 Standplätzen genügt ein Waschbecken und ein Klosett, bei 9 braucht es das zweite; bei 20 genügt eine Dusche, bei 21 die zweite; bei 30 genügt ein Geschirrspülbecken, bei 31 das zweite.
* **Aufrunden ist genau richtig (`achter_genuegt`, `achter_knapp`, `zwanzig_genuegt`, `dreissig_genuegt`):** Die Anzahl deckt jede Zahl von Standplätzen für alle drei Gruppen, und für Waschbecken und Klosette (achter-Gruppe) ist ein Gerät weniger für mehr als null Standplätze zu wenig (`achter_knapp`, für `n ≥ 1`).
* **Mehr Standplätze verlangen nie weniger Waschbecken und Klosette (`achter_monoton`):** Die Anzahl ist in der Standplatzzahl monoton (für die achter-Gruppe bewiesen).

**Annahmen (Lesarten):** (1) „je angefangene“ = Aufrunden (`(n + 7) / 8` usw.). (2) Die Gruppen von 8, 20 und 30 gelten für die genannten Einrichtungen, die Warm- und Kaltwasserpflicht (§ 6 Abs 2 letzter Satz), die Trennung nach Geschlechtern (§ 6 Abs 3) und den behindertengerechten Klosett-Anteil sind nicht modelliert. (3) Der Abstand von 200 m (§ 6 Abs 4) ist eine Zahl in Metern; die Messart ist nicht modelliert.

## Nicht modelliert

Die Hälfte für Männer und Frauen (§ 6 Abs 3), das Pißstand-Ersatzrecht, die Behindertengerechtigkeit eines Klosetts, die Abwasserentsorgung (§ 6 Abs 5) und die Trinkwassermenge (§ 6 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeCPG.Ausstattung

/-! ## Anzahl je angefangene Gruppe -/

/-- § 6 Abs 2 (Lesart: je angefangene 8 Standplätze): Anzahl der Waschbecken bzw. Klosette. -/
def achterGruppe (standplaetze : Nat) : Nat :=
  (standplaetze + 7) / 8

/-- § 6 Abs 2: eine Dusche je angefangene 20 Standplätze. -/
def zwanzigerGruppe (standplaetze : Nat) : Nat :=
  (standplaetze + 19) / 20

/-- § 6 Abs 2: ein Geschirrspülbecken bzw. Wäschespülbecken oder eine Waschmaschine je angefangene 30 Standplätze. -/
def dreissigerGruppe (standplaetze : Nat) : Nat :=
  (standplaetze + 29) / 30

/-! ## Grenzen -/

theorem achter_grenzen : achterGruppe 8 = 1 ∧ achterGruppe 9 = 2 := by
  decide

theorem zwanzig_grenzen : zwanzigerGruppe 20 = 1 ∧ zwanzigerGruppe 21 = 2 := by
  decide

theorem dreissig_grenzen : dreissigerGruppe 30 = 1 ∧ dreissigerGruppe 31 = 2 := by
  decide

/-! ## Allgemeine Aussagen (für alle Standplatzzahlen) -/

/-- Die Anzahl deckt alle Standplätze ab: acht je Einrichtung und Gruppe reichen für `n` Standplätze. -/
theorem achter_genuegt (n : Nat) : n ≤ 8 * achterGruppe n := by
  unfold achterGruppe
  omega

/-- Die Anzahl ist knapp: ein Waschbecken weniger deckte nicht mehr alle Standplätze (für `n ≥ 1`). -/
theorem achter_knapp (n : Nat) (h : 0 < n) : 8 * (achterGruppe n - 1) < n := by
  unfold achterGruppe
  omega

/-- Mehr Standplätze verlangen nie weniger Waschbecken und Klosette. -/
theorem achter_monoton (a b : Nat) (h : a ≤ b) : achterGruppe a ≤ achterGruppe b := by
  unfold achterGruppe
  omega

/-- Die Dusch-Anzahl deckt alle Standplätze ab (zwanzig je Dusche). -/
theorem zwanzig_genuegt (n : Nat) : n ≤ 20 * zwanzigerGruppe n := by
  unfold zwanzigerGruppe
  omega

/-- Die Geschirr- und Wäsche-Anzahl deckt alle Standplätze ab (dreißig je Gerät). -/
theorem dreissig_genuegt (n : Nat) : n ≤ 30 * dreissigerGruppe n := by
  unfold dreissigerGruppe
  omega

/-- Gruppe ohne Standplatz verlangt nichts, mit einem Standplatz genau eine Einrichtung. -/
theorem gruppen_null_eins :
    achterGruppe 0 = 0 ∧ achterGruppe 1 = 1 ∧ zwanzigerGruppe 0 = 0 ∧ zwanzigerGruppe 1 = 1 ∧
      dreissigerGruppe 0 = 0 ∧ dreissigerGruppe 1 = 1 := by
  decide

/-- Beispiel: Ein Campingplatz mit 45 Standplätzen braucht sechs Waschbecken und Klosette, drei Duschen und zwei Geschirrspülbecken. -/
theorem beispiel_45 :
    achterGruppe 45 = 6 ∧ zwanzigerGruppe 45 = 3 ∧ dreissigerGruppe 45 = 2 := by
  decide

/-- Beispiel: Bei 12 Standplätzen genügen zwei Waschbecken und Klosette, eine Dusche und ein Geschirrspülbecken. -/
theorem beispiel_12 :
    achterGruppe 12 = 2 ∧ zwanzigerGruppe 12 = 1 ∧ dreissigerGruppe 12 = 1 := by
  decide

/-! ## Abstand zu Sanitäranlagen (§ 6 Abs 4) -/

/-- § 6 Abs 4: Kein Standplatz darf mehr als 200 m von den Anlagen nach Abs 2 und einer Trinkwasserzapfstelle entfernt sein (Lesart: Entfernung in Metern). -/
def wasserWegGenuegt (meter : Nat) : Bool :=
  decide (meter ≤ 200)

theorem wasser_weg_grenze :
    wasserWegGenuegt 200 = true ∧ wasserWegGenuegt 201 = false := by
  decide

end AustrianLawLean.NOeCPG.Ausstattung
