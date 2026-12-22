import AustrianLawLean.StGB.Korruption

/-!
# Korruption (§§ 304 bis 309 StGB): Aussagen für alle Eingaben

Fassung: wie `StGB.Korruption`: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung), CC BY 4.0, Strafgesetzbuch (Gesetzesnummer `10002296`): § 304 (`NOR40254284`), § 305 (`NOR40254285`), § 306 (`NOR40254286`), § 307 (`NOR40254287`), § 307a (`NOR40254288`), § 307b (`NOR40254289`), § 308 (`NOR40254290`), § 309 (`NOR40140770`).
Dieses Modul ändert keine Definition von `StGB.Korruption`. Dort prüfen die Sätze `staffel_grenzen_pflichtwidrig`, `staffel_grenzen_pflichtgemaess`,
`staffel_grenzen_intervention` und `gesamtwert_hebt` einzelne Beträge; hier stehen die Aussagen über **jeden** Wert des Vorteils und über beliebig viele Vorteile.

Die Wertgrenzen der Strafrahmen (‚über 3 000, über 50 000 und über 300 000 Euro‘ (in § 304 Abs 2 „3.000 Euro übersteigenden Wert des Vorteils“), § 304 Abs 2, § 305 Abs 3, § 306 Abs 2,
§ 307 Abs 2, § 307a Abs 2, § 307b Abs 2; in § 308 Abs 3 und § 309 Abs 3 nur die ersten beiden Grenzen) stehen im Wortlaut im Kopf von `StGB.Korruption` (dort mit der Fassung geprüft); die Sätze hier legen nichts Neues aus, sie zeigen, was die
dort modellierte Staffel für jeden Wert tut:

* der Rahmen wechselt **genau** an den Grenzen, an keiner anderen Stelle: bei den Staffeln mit drei Stufen an 3.000, 50.000 und 300.000 Euro, bei der Staffel der Verbotenen Intervention (keine Stufe über 300.000 Euro) nur an den ersten beiden (`StGB.KorruptionAllaussagen.rahmen_wechsel_pflichtwidrig`, `rahmen_wechsel_pflichtgemaess`,
  `rahmen_wechsel_intervention`);
* ein höherer Wert macht den Rahmen nie milder, weder nach oben noch nach unten (`StGB.KorruptionAllaussagen.rahmen_monoton_pflichtwidrig`, `rahmen_monoton_pflichtgemaess`,
  `rahmen_monoton_intervention`);
* bei jedem Wert ist die Drohung für die pflichtwidrige Amtsführung (§ 304, § 307) nicht milder als für die pflichtgemäße (§ 305, § 307a) und diese nicht milder als für die
  Verbotene Intervention (§ 308) (`StGB.KorruptionAllaussagen.pflichtwidrig_nicht_milder`, `pflichtgemaess_nicht_milder_als_intervention`) — das ist eine Aussage über das Modell der
  Staffeln (Konsistenz), keine Aussage des Gesetzes;
* der Gesamtwert mehrerer Vorteile aus einem Anlass ist die Summe (die Aufzählung zweier Blöcke hintereinander summiert ebenso, `gesamtwert_append`); ein weiterer Vorteil senkt den Rahmen der Staffel für pflichtwidrige Amtsführung (§ 304, § 307) nie
  (`StGB.KorruptionAllaussagen.gesamtwert_append`, `gesamtwert_cons`, `rahmen_mit_weiterem_vorteil`);
* die Verknüpfung `alle` ist `nein`, sobald eine Wertung `nein` ist (Feststehend schlägt offen), und `ja` nur, wenn alle `ja` sind
  (`StGB.KorruptionAllaussagen.alle_nein_gdw`, `alle_ja_gdw`);
* daraus für § 304: Steht eine der Voraussetzungen Eigenschaft, Vorteil, Pflichtwidrigkeit oder Zusammenhang als `nein` fest, ist das Ergebnis `keinTatbestand`, gleich wie die übrigen Wertungen ausgehen
  (`StGB.KorruptionAllaussagen.beurteile304_nein_schlaegt_offen`); ist es strafbar, trägt es genau den Rahmen des Werts
  (`StGB.KorruptionAllaussagen.beurteile304_strafbar_rahmen`) und bei steigendem Wert nie einen milderen
  (`StGB.KorruptionAllaussagen.beurteile304_wert_monoton`).

**Zeitlicher Geltungsbereich:** Die Aussagen gelten für Taten unter der geltenden Fassung. Ältere Fassungen (vor dem
Korruptionsstrafrechtsänderungsgesetz) sind nicht modelliert; für frühere Taten richtet sich das anwendbare Recht nach §§ 1 und 61 StGB.

**Lesarten und Annahmen:** (1) Die Aussagen gelten für das Modell `StGB.Korruption`, nicht für das ganze Gesetz: Vorteile, die nicht in Geld bewertbar sind, die Berechnung des Werts
(`## Nicht modelliert` dort) und die Zusammenrechnung über verschiedene Anlässe sind nicht erfasst. (2) Die Zusammenrechnung mehrerer Vorteile aus einem Anlass ist die Rechtsprechung
RS0096174 (in `StGB.Korruption` gelesen); hier wird nur bewiesen, dass `gesamtwert` die Summe ist. (3) Der Satz, dass die Drohung bei pflichtwidriger Amtsführung nie milder ist als bei
pflichtgemäßer, folgt aus den Zahlen der drei Staffeln im Modell (Abs 2 beziehungsweise Abs 3 der Paragraphen); er sagt nichts über Konkurrenzen oder die Strafzumessung im Einzelfall.

## Rechtsprechung

Keine eigene: Die Sätze legen keine Rechtsprechung aus. Die Rechtssätze zu den Korruptionstatbeständen stehen in `StGB.Korruption`.

## Befunde

* **Der Rahmen wechselt nur an 3.000, 50.000 und 300.000 Euro (`StGB.KorruptionAllaussagen.rahmen_wechsel_pflichtwidrig`).** Für jeden Wert in Cent ändert sich der Rahmen beim Übergang zum nächsten Cent genau dann, wenn der Wert eine der Grenzen ist (Annahme: die Staffel des Modells, bei der jede Stufe anders ist als die vorige).
* **Ein höherer Wert macht die Drohung nie milder (`StGB.KorruptionAllaussagen.rahmen_monoton_pflichtwidrig`).** Für alle Werte `a ≤ b` ist die Untergrenze und die Obergrenze bei `b` nicht kleiner als bei `a`.
* **Pflichtwidrig nie milder als pflichtgemäß (`StGB.KorruptionAllaussagen.pflichtwidrig_nicht_milder`).** Bei jedem Wert, im Modell der Staffeln.

## Mutationstest

Nicht mit `tools/mutiere.py` gelaufen. Nur einzelne Docstrings nennen die Stelle in `StGB.Korruption`, an der eine Änderung den Satz bricht.

## Nicht modelliert

* Keine Stelle des Gesetzes ist neu modelliert: Die Aussagen betreffen die Rahmen, den Gesamtwert und die Verknüpfung `alle` aus `StGB.Korruption`. Für §§ 305 bis 309 gibt es hier keinen Satz über `beurteile305` bis `beurteile309`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 304 bis 309 StGB (Allaussagen zu den Strafrahmenstaffeln, Gesamtwert und Verknüpfung) | `rahmen_monoton_pflichtwidrig`, `rahmen_wechsel_pflichtwidrig`, `pflichtwidrig_nicht_milder`, `gesamtwert_append`, `alle_nein_gdw`, `beurteile304_nein_schlaegt_offen`

namespace AustrianLawLean.StGB.KorruptionAllaussagen

open AustrianLawLean.StGB.Korruption
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Die Staffeln für jeden Wert -/

/-- `nichtMilder r s`: Der Rahmen `r` ist nicht milder als `s`, das heißt Untergrenze und Obergrenze von `r` sind nicht kleiner als die von `s`. -/
def nichtMilder (r s : Rahmen) : Prop := s.vonMonate ≤ r.vonMonate ∧ s.bisMonate ≤ r.bisMonate

/-- Bis einschließlich 3.000 Euro gilt für jeden Wert der Grundrahmen (Grenze streng: ‚übersteigt‘). Ausgewiesen als Entfaltung von `rahmenNachWert`. -/
theorem rahmen_bis3000 (s : Staffel) (w : Nat) (h : w ≤ grenze3000) : rahmenNachWert s w = s.basis := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 at *
  repeat' split
  all_goals first | rfl | (exfalso; omega)

-- Anwendung auf konkrete Werte:
example : rahmenNachWert staffelPflichtwidrig 200000 = staffelPflichtwidrig.basis := rahmen_bis3000 _ _ (by decide)

/-- Über 3.000 und bis einschließlich 50.000 Euro gilt für jeden Wert die zweite Stufe (ausgewiesen als Entfaltung von `rahmenNachWert`). -/
theorem rahmen_stufe2 (s : Staffel) (w : Nat) (h1 : grenze3000 < w) (h2 : w ≤ grenze50000) : rahmenNachWert s w = s.ueber3000 := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 at *
  repeat' split
  all_goals first | rfl | (exfalso; omega)

-- Anwendung auf konkrete Werte:
example : rahmenNachWert staffelPflichtwidrig 400000 = staffelPflichtwidrig.ueber3000 := rahmen_stufe2 _ _ (by decide) (by decide)

/-- Über 50.000 und bis einschließlich 300.000 Euro gilt für jeden Wert die dritte Stufe (ausgewiesen als Entfaltung von `rahmenNachWert`). -/
theorem rahmen_stufe3 (s : Staffel) (w : Nat) (h1 : grenze50000 < w) (h2 : w ≤ grenze300000) : rahmenNachWert s w = s.ueber50000 := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 at *
  repeat' split
  all_goals first | rfl | (exfalso; omega)

-- Anwendung auf konkrete Werte:
example : rahmenNachWert staffelPflichtwidrig 6000000 = staffelPflichtwidrig.ueber50000 := rahmen_stufe3 _ _ (by decide) (by decide)

/-- Über 300.000 Euro gilt für jeden Wert die vierte Stufe, wo es sie gibt, sonst bleibt es bei der dritten (ausgewiesen als Entfaltung von `rahmenNachWert`). -/
theorem rahmen_stufe4 (s : Staffel) (w : Nat) (h : grenze300000 < w) : rahmenNachWert s w = s.ueber300000.getD s.ueber50000 := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 at *
  repeat' split
  all_goals first | rfl | (exfalso; omega)

-- Anwendung auf konkrete Werte:
example : rahmenNachWert staffelPflichtwidrig 40000000 = staffelPflichtwidrig.ueber300000.getD staffelPflichtwidrig.ueber50000 := rahmen_stufe4 _ _ (by decide)

/-- Eine Staffel ist geordnet, wenn jede Stufe nicht milder ist als die vorige (Modellannahme; für die drei Staffeln des Moduls `StGB.Korruption` entschieden). -/
def geordnet (s : Staffel) : Prop :=
  nichtMilder s.ueber3000 s.basis ∧ nichtMilder s.ueber50000 s.ueber3000 ∧
  nichtMilder (s.ueber300000.getD s.ueber50000) s.ueber50000

/-- Die drei Staffeln des Moduls `StGB.Korruption` sind geordnet (jede Stufe nicht milder als die vorige). -/
theorem staffeln_geordnet :
    geordnet staffelPflichtwidrig ∧ geordnet staffelPflichtgemaess ∧ geordnet staffelIntervention := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [geordnet, nichtMilder, staffelPflichtwidrig, staffelPflichtgemaess, staffelIntervention]

-- Anwendung auf konkrete Werte:
example : geordnet staffelIntervention := staffeln_geordnet.2.2

/-- **Satz (Monotonie für jede geordnete Staffel):** Bei geordneter Staffel ist der Rahmen bei einem höheren Wert nicht milder. Bricht, wenn eine Grenze in
    `rahmenNachWert` (`StGB.Korruption`) in die falsche Richtung verschoben oder eine Stufe vertauscht wird. -/
theorem rahmen_monoton (s : Staffel) (hs : geordnet s) (a b : Nat) (hab : a ≤ b) :
    nichtMilder (rahmenNachWert s b) (rahmenNachWert s a) := by
  obtain ⟨h1, h2, h3⟩ := hs
  have e1 : ∀ r : Rahmen, nichtMilder r r := fun r => ⟨Nat.le_refl _, Nat.le_refl _⟩
  have tr : ∀ r s t : Rahmen, nichtMilder r s → nichtMilder s t → nichtMilder r t :=
    fun r s t ⟨a1, a2⟩ ⟨b1, b2⟩ => ⟨Nat.le_trans b1 a1, Nat.le_trans b2 a2⟩
  unfold rahmenNachWert
  repeat' split
  all_goals first
    | omega
    | exact e1 _
    | exact h1
    | exact h2
    | exact h3
    | exact tr _ _ _ h2 h1
    | exact tr _ _ _ h3 h2
    | exact tr _ _ _ h3 (tr _ _ _ h2 h1)
    | skip
  all_goals (unfold grenze3000 grenze50000 grenze300000 at *; omega)

-- Anwendung auf konkrete Werte:
example : nichtMilder (rahmenNachWert staffelPflichtwidrig 400000) (rahmenNachWert staffelPflichtwidrig 200000) :=
  rahmen_monoton _ staffeln_geordnet.1 200000 400000 (by decide)

/-- **Satz:** Bei der Staffel für pflichtwidrige Amtsführung (§ 304 Abs 2, § 307 Abs 2) ist der Rahmen bei einem höheren Wert (in Cent) nicht milder. Beispiel: das `example` unter dem Satz. -/
theorem rahmen_monoton_pflichtwidrig (a b : Nat) (h : a ≤ b) :
    nichtMilder (rahmenNachWert staffelPflichtwidrig b) (rahmenNachWert staffelPflichtwidrig a) :=
  rahmen_monoton _ staffeln_geordnet.1 a b h

/-- **Satz:** dasselbe für die Staffel bei pflichtgemäßer Amtsführung und Beeinflussung (§ 305 Abs 3, § 306 Abs 2, § 307a Abs 2, § 307b Abs 2). -/
theorem rahmen_monoton_pflichtgemaess (a b : Nat) (h : a ≤ b) :
    nichtMilder (rahmenNachWert staffelPflichtgemaess b) (rahmenNachWert staffelPflichtgemaess a) :=
  rahmen_monoton _ staffeln_geordnet.2.1 a b h

-- Anwendung auf konkrete Werte:
example : nichtMilder (rahmenNachWert staffelPflichtgemaess 400000) (rahmenNachWert staffelPflichtgemaess 200000) :=
  rahmen_monoton_pflichtgemaess 200000 400000 (by decide)

/-- **Satz:** dasselbe für die Staffel der Verbotenen Intervention und der Unternehmensbestechung (§ 308 Abs 3, § 309 Abs 3). -/
theorem rahmen_monoton_intervention (a b : Nat) (h : a ≤ b) :
    nichtMilder (rahmenNachWert staffelIntervention b) (rahmenNachWert staffelIntervention a) :=
  rahmen_monoton _ staffeln_geordnet.2.2 a b h

-- Anwendung auf konkrete Werte:
example : nichtMilder (rahmenNachWert staffelIntervention 400000) (rahmenNachWert staffelIntervention 200000) :=
  rahmen_monoton_intervention 200000 400000 (by decide)

/-- Beispiel zu `rahmen_monoton_pflichtwidrig`: 2.000 Euro (0 bis 36 Monate) gegen 60.000 Euro (12 bis 120 Monate). -/
example : nichtMilder (rahmenNachWert staffelPflichtwidrig 6000000) (rahmenNachWert staffelPflichtwidrig 200000) :=
  rahmen_monoton_pflichtwidrig 200000 6000000 (by decide)

/-- **Satz (genau an den Grenzen):** Bei der Staffel für pflichtwidrige Amtsführung ändert sich der Rahmen beim Schritt von `w` auf `w + 1` Cent genau dann,
    wenn `w` eine der drei Grenzen ist. Bricht, wenn `StGB.Korruption.rahmenNachWert` eine Grenze verschiebt oder zwei Stufen gleich besetzt. -/
theorem rahmen_wechsel_pflichtwidrig (w : Nat) :
    rahmenNachWert staffelPflichtwidrig (w + 1) ≠ rahmenNachWert staffelPflichtwidrig w ↔
      (w = grenze3000 ∨ w = grenze50000 ∨ w = grenze300000) := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 staffelPflichtwidrig
  repeat' split
  all_goals simp_all <;> omega

-- Anwendung auf konkrete Werte:
example : rahmenNachWert staffelPflichtwidrig (grenze3000 + 1) ≠ rahmenNachWert staffelPflichtwidrig grenze3000 :=
  (rahmen_wechsel_pflichtwidrig grenze3000).2 (Or.inl rfl)

/-- **Satz (genau an den Grenzen):** dasselbe für die Staffel bei pflichtgemäßer Amtsführung. -/
theorem rahmen_wechsel_pflichtgemaess (w : Nat) :
    rahmenNachWert staffelPflichtgemaess (w + 1) ≠ rahmenNachWert staffelPflichtgemaess w ↔
      (w = grenze3000 ∨ w = grenze50000 ∨ w = grenze300000) := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 staffelPflichtgemaess
  repeat' split
  all_goals simp_all <;> omega

-- Anwendung auf konkrete Werte:
example : rahmenNachWert staffelPflichtgemaess (grenze50000 + 1) ≠ rahmenNachWert staffelPflichtgemaess grenze50000 :=
  (rahmen_wechsel_pflichtgemaess grenze50000).2 (Or.inr (Or.inl rfl))

/-- **Satz (genau an den Grenzen):** Die Staffel der Verbotenen Intervention hat keine Stufe über 300.000 Euro: Der Rahmen wechselt nur bei 3.000 und 50.000 Euro. -/
theorem rahmen_wechsel_intervention (w : Nat) :
    rahmenNachWert staffelIntervention (w + 1) ≠ rahmenNachWert staffelIntervention w ↔
      (w = grenze3000 ∨ w = grenze50000) := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 staffelIntervention
  repeat' split
  all_goals simp_all <;> omega

-- Anwendung auf konkrete Werte:
example : rahmenNachWert staffelIntervention (grenze3000 + 1) ≠ rahmenNachWert staffelIntervention grenze3000 :=
  (rahmen_wechsel_intervention grenze3000).2 (Or.inl rfl)

/-- Beispiel zu den Wechselsätzen (Werte in Cent): von 300.000 auf 300.001 Cent wechselt der Rahmen (pflichtwidrig), von 300.001 auf 300.002 nicht; bei der Intervention nicht bei 300.000 Euro. -/
example :
    rahmenNachWert staffelPflichtwidrig 300001 ≠ rahmenNachWert staffelPflichtwidrig 300000 ∧
    rahmenNachWert staffelPflichtwidrig 300002 = rahmenNachWert staffelPflichtwidrig 300001 ∧
    rahmenNachWert staffelIntervention 30000001 = rahmenNachWert staffelIntervention 30000000 := by
  decide

/-- **Satz (Konsistenz der Staffeln, kein Gesetzessatz):** Bei jedem Wert ist die Drohung für pflichtwidrige Amtsführung nicht milder als für pflichtgemäße. Bricht, wenn eine
    Zahl einer der beiden Staffeln in `StGB.Korruption` so geändert wird, dass eine pflichtgemäße Stufe die pflichtwidrige übertrifft. -/
theorem pflichtwidrig_nicht_milder (w : Nat) :
    nichtMilder (rahmenNachWert staffelPflichtwidrig w) (rahmenNachWert staffelPflichtgemaess w) := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 staffelPflichtwidrig staffelPflichtgemaess nichtMilder
  repeat' split
  all_goals simp

-- Anwendung auf konkrete Werte:
example : nichtMilder (rahmenNachWert staffelPflichtwidrig 400000) (rahmenNachWert staffelPflichtgemaess 400000) := pflichtwidrig_nicht_milder 400000

/-- **Satz (Konsistenz der Staffeln, kein Gesetzessatz):** Bei jedem Wert ist die Drohung bei pflichtgemäßer Amtsführung nicht milder als bei Verbotener Intervention. -/
theorem pflichtgemaess_nicht_milder_als_intervention (w : Nat) :
    nichtMilder (rahmenNachWert staffelPflichtgemaess w) (rahmenNachWert staffelIntervention w) := by
  unfold rahmenNachWert grenze3000 grenze50000 grenze300000 staffelPflichtgemaess staffelIntervention nichtMilder
  repeat' split
  all_goals simp

-- Anwendung auf konkrete Werte:
example : nichtMilder (rahmenNachWert staffelPflichtgemaess 400000) (rahmenNachWert staffelIntervention 400000) :=
  pflichtgemaess_nicht_milder_als_intervention 400000

/-- Beispiel zu `pflichtwidrig_nicht_milder`: Bei 300.001 Euro Wert (Cent: 30000100) sind es 12 bis 180 Monate gegen 12 bis 120 Monate. -/
example : rahmenNachWert staffelPflichtwidrig 30000100 = ⟨12, 180⟩ ∧ rahmenNachWert staffelPflichtgemaess 30000100 = ⟨12, 120⟩ := by decide

/-- Beispiele zu `pflichtgemaess_nicht_milder_als_intervention` und `rahmen_wechsel_pflichtgemaess` (Werte in Cent): über 300.000 Euro 12 bis 120 Monate gegen 6 bis 60 Monate bei der Intervention; der Wechsel bei 3.000 Euro. -/
example :
    rahmenNachWert staffelPflichtgemaess 30000001 = ⟨12, 120⟩ ∧ rahmenNachWert staffelIntervention 30000001 = ⟨6, 60⟩ ∧
    rahmenNachWert staffelPflichtgemaess 300001 ≠ rahmenNachWert staffelPflichtgemaess 300000 := by decide

/-! ## Der Gesamtwert -/

/-- Hilfssatz: die Faltung mit einem Anfangswert ist Anfangswert plus Faltung ab null. -/
theorem foldl_add_anfang (xs : List Nat) (a : Nat) : xs.foldl (· + ·) a = a + xs.foldl (· + ·) 0 := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih => simp only [List.foldl_cons, Nat.zero_add]; rw [ih (a + x), ih x]; omega

/-- **Satz:** Der Gesamtwert eines weiteren Vorteils ist seine Summe mit dem Gesamtwert der übrigen (RS0096174: einheitlicher Anlass). -/
theorem gesamtwert_cons (v : Nat) (vs : List Nat) : gesamtwert (v :: vs) = v + gesamtwert vs := by
  unfold gesamtwert
  simp only [List.foldl_cons, Nat.zero_add]
  exact foldl_add_anfang vs v

-- Anwendung auf konkrete Werte:
example : gesamtwert [200000, 200000] = 200000 + gesamtwert [200000] := gesamtwert_cons 200000 [200000]

/-- **Satz:** Der Gesamtwert zweier Aufzählungen ist die Summe ihrer Gesamtwerte (damit ist auch die Reihenfolge zweier Blöcke gleichgültig). -/
theorem gesamtwert_append (xs ys : List Nat) : gesamtwert (xs ++ ys) = gesamtwert xs + gesamtwert ys := by
  induction xs with
  | nil => simp [gesamtwert]
  | cons x xs ih => rw [List.cons_append, gesamtwert_cons, gesamtwert_cons, ih]; omega

-- Anwendung auf konkrete Werte:
example : gesamtwert ([1, 2] ++ [3]) = gesamtwert [1, 2] + gesamtwert [3] := gesamtwert_append [1, 2] [3]

/-- **Satz:** Ein weiterer Vorteil aus demselben Anlass macht den Rahmen der pflichtwidrigen Staffel nie milder (für jeden Vorteil und jede Liste bisheriger Vorteile).
    Der Beweis nutzt `gesamtwert_cons`; nähme `gesamtwert` das Minimum statt der Summe, wäre die Aussage falsch. -/
theorem rahmen_mit_weiterem_vorteil (v : Nat) (vs : List Nat) :
    nichtMilder (rahmenNachWert staffelPflichtwidrig (gesamtwert (v :: vs))) (rahmenNachWert staffelPflichtwidrig (gesamtwert vs)) := by
  apply rahmen_monoton_pflichtwidrig
  rw [gesamtwert_cons]; omega

-- Anwendung auf konkrete Werte:
example : nichtMilder (rahmenNachWert staffelPflichtwidrig (gesamtwert [200000, 200000])) (rahmenNachWert staffelPflichtwidrig (gesamtwert [200000])) :=
  rahmen_mit_weiterem_vorteil 200000 [200000]

/-- Beispiel: Zwei Vorteile zu je 2.000 Euro (200.000 Cent) liegen einzeln unter 3.000 Euro, zusammen darüber; die Summe ist 4.000 Euro und die Reihenfolge gleichgültig. -/
example :
    gesamtwert [200000, 200000] = 400000 ∧ gesamtwert ([200000] ++ [100000]) = gesamtwert [100000] + gesamtwert [200000] ∧
    rahmenNachWert staffelPflichtwidrig (gesamtwert [200000, 200000]) = ⟨6, 60⟩ := by decide

/-! ## Die Verknüpfung `alle` (Feststehend schlägt offen) -/

/-- Hilfssatz: Die Faltung mit `und` ist genau dann `nein`, wenn der Anfangswert `nein` ist oder eine Wertung der Liste `nein` ist. -/
theorem foldl_und_nein (ws : List Wertung) (a : Wertung) : ws.foldl und a = nein ↔ (a = nein ∨ nein ∈ ws) := by
  induction ws generalizing a with
  | nil => simp
  | cons w ws ih =>
    rw [List.foldl_cons, ih]
    cases a <;> cases w <;> simp [und]

/-- Hilfssatz: Die Faltung mit `und` ist genau dann `ja`, wenn der Anfangswert `ja` ist und alle Wertungen der Liste `ja` sind. -/
theorem foldl_und_ja (ws : List Wertung) (a : Wertung) : ws.foldl und a = ja ↔ (a = ja ∧ ∀ w ∈ ws, w = ja) := by
  induction ws generalizing a with
  | nil => simp
  | cons w ws ih =>
    rw [List.foldl_cons, ih]
    cases a <;> cases w <;> simp [und]

/-- **Satz (Feststehend schlägt offen):** `alle ws` ist genau dann `nein`, wenn eine der Wertungen `nein` ist, gleich wie die übrigen ausgehen. -/
theorem alle_nein_gdw (ws : List Wertung) : alle ws = nein ↔ nein ∈ ws := by
  unfold alle
  rw [foldl_und_nein]; simp

-- Anwendung auf konkrete Werte:
example : alle [.offen, .nein] = .nein := (alle_nein_gdw _).2 (by decide)

/-- **Satz:** `alle ws` ist genau dann `ja`, wenn alle Wertungen `ja` sind. -/
theorem alle_ja_gdw (ws : List Wertung) : alle ws = ja ↔ ∀ w ∈ ws, w = ja := by
  unfold alle
  rw [foldl_und_ja]; simp

-- Anwendung auf konkrete Werte:
example : alle [.ja, .ja] = .ja := (alle_ja_gdw _).2 (by decide)

/-- Beispiel: ein `nein` mitten unter offenen Wertungen entscheidet; eine einzige offene verhindert `ja`. -/
example : alle [offen, nein, offen] = nein ∧ alle [ja, offen, ja] ≠ ja ∧ alle [ja, ja, ja] = ja := by decide

/-! ## § 304: das Ergebnis für jeden Sachverhalt -/

/-- Hilfssatz: Ein `nein` in der Wertungsliste macht das Ergebnis `keinTatbestand`. -/
theorem ergebnis_nein (ws : List Wertung) (h : nein ∈ ws) (r : Rahmen) : ergebnis (alle ws) r = .keinTatbestand := by
  rw [(alle_nein_gdw ws).mpr h]; rfl

-- Anwendung auf konkrete Werte:
example : ergebnis (alle [.offen, .nein]) ⟨0, 1⟩ = .keinTatbestand := ergebnis_nein _ (by decide) _

/-- **Satz (Feststehend schlägt offen, § 304):** Steht eine der Voraussetzungen Eigenschaft des Täters, Vorteil, Pflichtwidrigkeit oder Zusammenhang als `nein` fest, ist das
    Ergebnis `keinTatbestand`, auch wenn alle anderen Wertungen offen sind. Bricht, wenn in `beurteile304` die Verknüpfung `alle` durch eine ersetzt wird, bei der `offen` vorgeht. -/
theorem beurteile304_nein_schlaegt_offen (b : Bestechlichkeit)
    (h : b.eigenschaft = nein ∨ b.vorteil = nein ∨ b.pflichtwidrig = nein ∨ b.zusammenhang = nein) : beurteile304 b = .keinTatbestand := by
  unfold beurteile304
  apply ergebnis_nein
  rcases h with h | h | h | h <;> simp [h]

-- Anwendung auf konkrete Werte:
example : beurteile304 { taeter := .amtstraeger, handlung := .fordern, vorteil := .nein, stellungErlangt := false, nurUnionsAmtstraeger := false, wertCent := 0 } = .keinTatbestand :=
  beurteile304_nein_schlaegt_offen _ (Or.inr (Or.inl rfl))

/-- **Satz:** Ist die Tat nach § 304 strafbar, dann mit genau dem Rahmen, den die Staffel für den Wert des Vorteils (in Cent) vorsieht. -/
theorem beurteile304_strafbar_rahmen (b : Bestechlichkeit) (r : Rahmen) (h : beurteile304 b = .strafbar r) :
    r = rahmenNachWert staffelPflichtwidrig b.wertCent := by
  unfold beurteile304 ergebnis at h
  split at h <;> simp_all

-- Anwendung auf konkrete Werte:
example : rahmenNachWert staffelPflichtwidrig 400000 = rahmenNachWert staffelPflichtwidrig ({ taeter := .amtstraeger, eigenschaft := .ja, handlung := .fordern, vorteil := .ja, pflichtwidrig := .ja, zusammenhang := .ja, stellungErlangt := false, nurUnionsAmtstraeger := false, wertCent := 400000 } : Bestechlichkeit).wertCent :=
  beurteile304_strafbar_rahmen { taeter := .amtstraeger, eigenschaft := .ja, handlung := .fordern, vorteil := .ja, pflichtwidrig := .ja, zusammenhang := .ja, stellungErlangt := false, nurUnionsAmtstraeger := false, wertCent := 400000 } _ (by decide)

/-- **Satz:** Zwei Sachverhalte nach § 304, beide strafbar (sie müssen sich nicht nur im Wert unterscheiden; der Satz braucht nur beide Ergebnisse): bei höherem Wert ist der Rahmen nicht milder. -/
theorem beurteile304_wert_monoton (b b' : Bestechlichkeit) (r r' : Rahmen)
    (hb : beurteile304 b = .strafbar r) (hb' : beurteile304 b' = .strafbar r') (hw : b.wertCent ≤ b'.wertCent) :
    nichtMilder r' r := by
  rw [beurteile304_strafbar_rahmen b r hb, beurteile304_strafbar_rahmen b' r' hb']
  exact rahmen_monoton_pflichtwidrig _ _ hw

-- Anwendung auf konkrete Werte:
example : nichtMilder (rahmenNachWert staffelPflichtwidrig 400000) (rahmenNachWert staffelPflichtwidrig 400000) :=
  beurteile304_wert_monoton { taeter := .amtstraeger, eigenschaft := .ja, handlung := .fordern, vorteil := .ja, pflichtwidrig := .ja, zusammenhang := .ja, stellungErlangt := false, nurUnionsAmtstraeger := false, wertCent := 400000 } { taeter := .amtstraeger, eigenschaft := .ja, handlung := .fordern, vorteil := .ja, pflichtwidrig := .ja, zusammenhang := .ja, stellungErlangt := false, nurUnionsAmtstraeger := false, wertCent := 400000 } _ _ (by decide) (by decide) (by decide)

/-- Beispiel zu den Sätzen über § 304: `muster304` (1.000 Euro) ist strafbar mit 0 bis 36 Monaten; mit `vorteil := .nein` ist es kein Tatbestand, auch wenn der Zusammenhang offen ist. -/
example :
    beurteile304 muster304 = .strafbar ⟨0, 36⟩ ∧
    beurteile304 { muster304 with vorteil := .nein, zusammenhang := .offen } = .keinTatbestand ∧
    beurteile304 { muster304 with wertCent := 400000 } = .strafbar ⟨6, 60⟩ := by decide

end AustrianLawLean.StGB.KorruptionAllaussagen
