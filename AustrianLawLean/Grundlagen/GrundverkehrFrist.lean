import AustrianLawLean.Grundlagen.Fristende

/-!
# Antragsfristen im Grundverkehr: Verschiebung und Unterbrechung im Frühjahr 2020

Gemeinsamer Baustein der Module `Verfahren` zu den Grundverkehrsgesetzen. Eine Frist, in der bei der Behörde ein Antrag
oder eine Erklärung einzubringen ist, rechnet das Modell mit beiden Regeln für ein Ende am freien Tag (§ 33 Abs 2 AVG,
Art 5 EuFrÜb; `Grundlagen.Fristende.rechtzeitigAvgOderArt5`), weil die Landesgesetze dazu schweigen (**Lesart**).

**Frühjahr 2020:** Das COVID-19-Verwaltungsrechtliche Begleitgesetz hat die Zeit vom 22. März bis 30. April 2020 aus
bestimmten Fristen ausgenommen, nach § 2 Abs 1 Z 1 aus der Zeit für verfahrenseinleitende Anträge (§ 13 Abs 8 AVG). Das
verlängerte Ende rechnet das Modell nicht: Überschneidet sich die Frist mit diesem Zeitraum und wäre die Handlung sonst
verspätet oder zweifelhaft, sagt es `offen` (nie `nein`).

Entscheidungsfristen verlängern sich nach § 2 Abs 1 (Z 2 und Schlusssatz) desselben Gesetzes um sechs Wochen, kürzere um
ihre eigene Dauer: Berührt eine Behördenfrist den
Zeitraum, sagt das Modell nach dem Ende nicht, dass sie abgelaufen ist (`behoerdenfrist`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.GrundverkehrFrist

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5 rechtzeitigMitOderOhneVerschiebung)

/-- Erster Tag des im Frühjahr 2020 ausgenommenen Zeitraums. -/
def covidBeginn : Datum := ⟨2020, 3, 22⟩

/-- Letzter Tag des im Frühjahr 2020 ausgenommenen Zeitraums. -/
def covidEnde : Datum := ⟨2020, 4, 30⟩

/-- Berührt die Frist vom Ereignistag bis zum rechnerischen Ende den Zeitraum vom 22. März bis 30. April 2020? -/
def beruehrt2020 (ereignis ende : Datum) : Bool :=
  Datum.le ereignis covidEnde && Datum.le covidBeginn ende

/-- Ist die Handlung am Tag `tag` in der Frist, die am `ereignis` beginnt und rechnerisch am `ende` abläuft, rechtzeitig? -/
def antragsfrist (ereignis ende tag : Datum) : Wertung :=
  match rechtzeitigAvgOderArt5 ende tag with
  | .ja => .ja
  | x => if beruehrt2020 ereignis ende then .offen else x

/-- Frist, die der Behörde, dem Gericht oder einer Kammer läuft: Ist die Frist am Tag `tag` noch offen (`ja`)? Verschiebung am
    freien Tag offen; berührt die Frist das Frühjahr 2020 (§ 2 Abs 1 Z 2 COVID-19-Verwaltungsrechtliches Begleitgesetz:
    Entscheidungsfristen um sechs Wochen verlängert), ist ein `nein` nicht gesichert (`offen`). -/
def behoerdenfrist (ereignis ende tag : Datum) : Wertung :=
  match rechtzeitigMitOderOhneVerschiebung ende tag with
  | .ja => .ja
  | x => if beruehrt2020 ereignis ende then .offen else x

/-- Der späteste Tag, auf den ein Ende an einem freien Tag rücken kann (höchstens eine Woche nach dem rechnerischen). -/
def spaetestesEnde (rechnerisch : Datum) : Datum :=
  (((List.range 8).map (Datum.plusTage rechnerisch)).filter
    (fun d => rechtzeitigMitOderOhneVerschiebung rechnerisch d != .nein)).getLastD rechnerisch

/-- Berührt die Frist das Frühjahr 2020, sagt auch die Behördenfrist nie `nein`. -/
theorem behoerdenfrist_2020_nie_nein (ereignis ende tag : Datum) (h : beruehrt2020 ereignis ende = true) :
    behoerdenfrist ereignis ende tag ≠ .nein := by
  unfold behoerdenfrist
  cases rechtzeitigMitOderOhneVerschiebung ende tag <;> simp [h]

example : behoerdenfrist ⟨2019, 12, 2⟩ ⟨2020, 6, 2⟩ ⟨2020, 6, 3⟩ = .offen
    ∧ behoerdenfrist ⟨2026, 2, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 3⟩ = .nein
    ∧ spaetestesEnde ⟨2026, 6, 29⟩ = ⟨2026, 6, 29⟩ ∧ spaetestesEnde ⟨2024, 6, 29⟩ = ⟨2024, 7, 1⟩ := by
  decide +kernel

/-- Außerhalb des Frühjahrs 2020 ist `antragsfrist` die Rechnung mit den beiden Verschiebungsregeln. -/
theorem antragsfrist_ohne_2020 (ereignis ende tag : Datum) (h : beruehrt2020 ereignis ende = false) :
    antragsfrist ereignis ende tag = rechtzeitigAvgOderArt5 ende tag := by
  unfold antragsfrist
  cases hw : rechtzeitigAvgOderArt5 ende tag <;> simp [h]

/-- Berührt die Frist das Frühjahr 2020, ist das Ergebnis nie `nein`. -/
theorem antragsfrist_2020_nie_nein (ereignis ende tag : Datum) (h : beruehrt2020 ereignis ende = true) :
    antragsfrist ereignis ende tag ≠ .nein := by
  unfold antragsfrist
  cases rechtzeitigAvgOderArt5 ende tag <;> simp [h]

/-- Frist ab 10. März 2020 bis 10. April 2020: eine Handlung am 15. April ist nicht `nein`, sondern `offen`; dieselbe Lage
    im Jahr 2026 ist verspätet. -/
example : antragsfrist ⟨2020, 3, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 4, 15⟩ = .offen
    ∧ antragsfrist ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ ⟨2026, 4, 15⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Grundlagen.GrundverkehrFrist
