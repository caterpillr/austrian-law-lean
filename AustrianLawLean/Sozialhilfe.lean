import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.SHGG.Bezugsberechtigung
import AustrianLawLean.SHGG.Hoechstsaetze
import AustrianLawLean.SHGG.Anrechnung
import AustrianLawLean.SOHAG.Richtsaetze
import AustrianLawLean.SOHAG.Anrechnung
import AustrianLawLean.WMG.Mindeststandards
import AustrianLawLean.WMG.Anrechnung
import AustrianLawLean.WMG.Mietbeihilfe
import AustrianLawLean.WWBG.Wohnbeihilfe

/-!
# Sozialhilfe nach Bundesland (Wien und Oberösterreich im Vergleich)

Die Sozialhilfe ist Landessache; der Bund gibt nur die Grundsätze vor (Sozialhilfe-Grundsatzgesetz, Modul
`SHGG`). Von den neun Ländern sind zwei ausgeführt: **Wien** (Wiener Mindestsicherungsgesetz, Modul `WMG`, dazu
die Wohnbeihilfe nach dem Wiener Wohnbeihilfegesetz, Modul `WWBG`) und **Oberösterreich** (Oö.
Sozialhilfe-Ausführungsgesetz, Modul `SOHAG`). Für die übrigen sieben Länder antworten die Funktionen mit
`none`.

**Ehrlichkeit:** `none` heißt „das Modell weiß es nicht“, nicht „gibt es nicht“. `some` gilt nur im Rahmen der
Dateiköpfe der Module.

## Befunde über die beiden Länder

* **Gleiches Schonvermögen (`schonvermoegen_wien_ooe_gleich`):** Beide Länder lassen verwertbares Vermögen bis
  zum Sechsfachen des Basiswerts (Wien: Mindeststandard nach Z 1; Oberösterreich: Netto-Ausgleichszulagen-
  Richtsatz) frei, so wie es § 7 Abs 8 Z 3 SHG-G vorgibt.
* **Kinder in Wien teurer (`oberoesterreich_kinder_nie_mehr_als_wien`):** Für minderjährige Personen setzt Wien
  27 % je Kind an; Oberösterreich staffelt von 25 % (ein Kind) bis 12 % (fünf und mehr). Die Summe für alle
  Kinder ist in Oberösterreich nie höher als in Wien (bei gleichem Basiswert; beide Länder rechnen sonst mit
  eigenen Zuschlägen).
* **Subsidiär Schutzberechtigte (`beide_schliessen_subsidiaer_schutz_aus`):** Das Grundsatzgesetz ließe
  Kernleistungen auf Grundversorgungsniveau zu; Wien (§ 5 Abs 3 Z 2 WMG) und Oberösterreich (§ 5 Abs 5 Z 5 Oö.
  SOHAG) schließen die Gruppe ganz aus.
* **Erwerbsfreibetrag nur in Oberösterreich modelliert (`erwerbsfreibetrag`):** Das Grundsatzgesetz verlangt
  einen Freibetrag bis 35 %; Oberösterreich begrenzt ihn auf 20 % des Basiswerts. Im Wiener Mindestsicherungsgesetz
  steht dazu in § 11 nur die Ausnahme der Sonderzahlungen aus Erwerbstätigkeit; ob und wo Wien einen Prozent-
  Freibetrag regelt, weiß das Modell nicht (`none`).
* **Wohnbeihilfe und Sozialhilfe (`wohnbeihilfe_neben_mindestsicherung`):** Nach § 2 Abs 5 SHG-G muss der
  gleichzeitige Bezug von Wohnbeihilfe und der monatlichen Leistung ausgeschlossen sein; Wien tut das in § 3
  Abs 5 WWBG. Für Oberösterreich (Wohnbeihilfe nach dem Oö. Wohnbauförderungsgesetz 1993) ist das nicht
  modelliert.

## Nicht modelliert

Burgenland, Kärnten, Niederösterreich, Salzburg, Steiermark, Tirol und Vorarlberg. Alles, was die
Moduldateien als nicht modelliert nennen (Haushaltsgemeinschaft, Wohnkosten, Sanktionen, Verfahren). Die
Basiswerte der Länder (Wien: WMG-VO 2026; Oberösterreich: Netto-Ausgleichszulagen-Richtsatz) sind
Parameter; ob sie gleich sind, wird hier nicht behauptet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Sozialhilfe

open Grundlagen

/-- Schonvermögen in Cent bei Basiswert `basis`: Wien § 12 Abs 3 Z 5 WMG mit der WMG-VO (Sechsfaches des
    Mindeststandards nach Z 1, je Person), Oberösterreich § 16 Abs 1 Z 3 Oö. SOHAG (600 % des
    Netto-Ausgleichszulagen-Richtsatzes); `none` in den anderen Ländern. -/
def schonvermoegen (land : Bundesland) (basis : Nat) : Option Nat :=
  match land with
  | .wien => some (WMG.Anrechnung.vermoegensfreibetrag basis)
  | .oberoesterreich => some (SOHAG.Anrechnung.schonvermoegen basis)
  | _ => none

/-- Erwerbsfreibetrag in Cent im Monat `monat` nach der Aufnahme: Oberösterreich § 15 Abs 4 Oö. SOHAG; Wien
    und die übrigen Länder `none` (nicht modelliert). -/
def erwerbsfreibetrag (land : Bundesland) (basis netto monat : Nat) : Option Nat :=
  match land with
  | .oberoesterreich => some (SOHAG.Anrechnung.erwerbsfreibetrag basis netto monat)
  | _ => none

/-- Summe der Richtsätze (Mindeststandards) für `k` minderjährige Personen in Promille des Basiswerts:
    Wien § 8 Abs 2 Z 7 WMG (27 % je Person), Oberösterreich § 7 Abs 2 Z 3 Oö. SOHAG (gestaffelt). -/
def kinderPromille (land : Bundesland) (k : Nat) : Option Nat :=
  match land with
  | .wien => some (WMG.Mindeststandards.Konstellation.minderjaehrig.promille * k)
  | .oberoesterreich => some (SOHAG.Richtsaetze.promilleKinder k)
  | _ => none

/-- Schließt das Landesgesetz subsidiär Schutzberechtigte von der Sozialhilfe ganz aus? Wien § 5 Abs 3 Z 2
    WMG, Oberösterreich § 5 Abs 5 Z 5 Oö. SOHAG; sonst `none`. -/
def schliesstSubsidiaerSchutzAus (land : Bundesland) : Option Bool :=
  match land with
  | .wien => some true
  | .oberoesterreich => some true
  | _ => none

/-- Besteht neben der monatlichen Leistung zugleich Anspruch auf Wohnbeihilfe? Wien: nein (§ 3 Abs 5 WWBG),
    sonst `none`. -/
def wohnbeihilfeNebenLeistung (land : Bundesland) : Option Bool :=
  match land with
  | .wien => some false
  | _ => none

/-- Beispiele: Beide Länder kennen das Schonvermögen, alle anderen antworten `none`; der
    Erwerbsfreibetrag ist nur in Oberösterreich modelliert. -/
example :
    schonvermoegen .wien 122989 = some 737934 ∧
    schonvermoegen .oberoesterreich 100000 = some 600000 ∧
    schonvermoegen .tirol 100000 = none ∧
    erwerbsfreibetrag .oberoesterreich 100000 80000 1 = some 20000 ∧
    erwerbsfreibetrag .wien 100000 80000 1 = none ∧
    kinderPromille .wien 2 = some 540 ∧ kinderPromille .oberoesterreich 2 = some 400 ∧
    kinderPromille .salzburg 2 = none := by
  decide

/-- Befund: Wien und Oberösterreich lassen bei gleichem Basiswert gleich viel Vermögen frei. -/
theorem schonvermoegen_wien_ooe_gleich (basis : Nat) :
    schonvermoegen .wien basis = schonvermoegen .oberoesterreich basis := by
  simp only [schonvermoegen, WMG.Anrechnung.vermoegensfreibetrag, SOHAG.Anrechnung.schonvermoegen,
    Option.some.injEq]
  omega

/-- Befund: Die Summe der Kinderrichtsätze ist in Oberösterreich nie höher als in Wien. -/
theorem oberoesterreich_kinder_nie_mehr_als_wien (k : Nat) :
    ∃ o w, kinderPromille .oberoesterreich k = some o ∧ kinderPromille .wien k = some w ∧ o ≤ w := by
  refine ⟨_, _, rfl, rfl, ?_⟩
  show SOHAG.Richtsaetze.promilleKinder k ≤ 270 * k
  unfold SOHAG.Richtsaetze.promilleKinder SOHAG.Richtsaetze.promilleJeKind
  repeat' split
  all_goals omega

/-- Befund: Beide Länder schließen subsidiär Schutzberechtigte aus, obwohl das Grundsatzgesetz
    Kernleistungen zuließe. -/
theorem beide_schliessen_subsidiaer_schutz_aus :
    schliesstSubsidiaerSchutzAus .wien = some true ∧
    schliesstSubsidiaerSchutzAus .oberoesterreich = some true ∧
    SHGG.Bezugsberechtigung.pruefen { status := .subsidiaerSchutzberechtigter }
      = .nurKernleistungen := by
  decide

/-- Befund: Für Oberösterreich ist der Erwerbsfreibetrag nie höher als das, was das Grundsatzgesetz
    höchstens verlangt (35 %). -/
theorem oberoesterreich_freibetrag_unter_grundsatz (basis netto monat : Nat) :
    ∃ f, erwerbsfreibetrag .oberoesterreich basis netto monat = some f ∧
      f ≤ SHGG.Anrechnung.erwerbsfreibetrag netto monat :=
  ⟨_, rfl, SOHAG.Anrechnung.freibetrag_nie_ueber_grundsatz basis netto monat⟩

/-- Befund: In Wien gibt es neben der Mindestsicherung keine Wohnbeihilfe. -/
theorem wohnbeihilfe_neben_mindestsicherung :
    wohnbeihilfeNebenLeistung .wien = some false ∧ wohnbeihilfeNebenLeistung .kaernten = none := by
  decide

end AustrianLawLean.Sozialhilfe
