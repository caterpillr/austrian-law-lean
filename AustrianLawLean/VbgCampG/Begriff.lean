import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Campingplatzgesetz (VbgCampG): „Campingplatz“, „Dauerstandplatz“ und „Nachbarn“ (§ 1 Abs 2 lit a, lit c, lit g; § 1 Abs 4)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 23. Dezember 2026, CC BY 4.0. Campingplatzgesetz (Gesetzesnummer `20000745`, LGBl.Nr. 34/1981, zuletzt geändert durch LGBl.Nr. 34/2026). Durch LGBl.Nr. 34/2026 (in Kraft seit 11. 7. 2026) sind § 1 Abs 2 lit a und lit c unverändert geblieben, lit g (Nachbarn) ist neu und § 1 Abs 4 wurde gekürzt (Änderungsanordnungen und Gesamttext; siehe ‚Nicht modelliert‘). Dokumentnummer des § 1 (Fassung heute, gültig seit 11. 7. 2026): `LVB40045786`.

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 1 Abs 2 lit a:** „Campingplätze: Grundflächen mit einer Größe von über 400 m², die für das Aufstellen von Zelten oder Wohnwagen sowie das allenfalls damit verbundene Abstellen von Kraftfahrzeugen länger als zwei Wochen bereitgestellt und allenfalls für das Aufstellen von Mobilheimen und die Errichtung von Bungalows genutzt werden; Grundflächen, die für Zeltlager von Jugendorganisationen und Zeltlager von Einrichtungen, deren Aufgabenbereich eine ideelle Jugendbetreuung umfasst, bereitgestellt werden, gelten nicht als Campingplätze;“
* **§ 1 Abs 2 lit c:** „Dauerstandplätze: Standplätze, die den einzelnen Benützern für das Aufstellen von Zelten oder Wohnwagen länger als acht Wochen bereitgestellt werden oder allenfalls für die Aufstellung eines Mobilheimes oder eines Bungalows genutzt werden können;“
* **§ 1 Abs 2 lit g:** „Nachbarn: die Eigentümer von Grundstücken und die Inhaber von Wohnungen, die in einem Umkreis von 50 m rund um den Campingplatz gelegen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 92/06/0113 vom 25. April 1996 (Vorarlberg, Rechtssatz): »§ 13 Vlbg CampingplatzG 1981 handelt nur vom faktischen Betrieb eines Campingplatzes und nicht auch vom rechtlichen Bestand der Errichtungsbewilligung, der ausschließlich vom § 5 Vlbg CampingplatzG 1981 über die Gültigkeit der Errichtungsbewilligung erfaßt ist. Eine Errichtungsbewilligung geht - analog zum Baukonsens - grundsätzlich erst unter, wenn der Campingplatz zur Gänze beseitigt wurde (…).« Die Entscheidung betrifft die Fassung von 1981. Ob die dort genannten Stellen heute dieselben sind, ist nicht geprüft; das Modell stützt sich nicht darauf. Für die Begriffe dieses Moduls keine Entscheidung gefunden.

Abgefragt am 23. Dezember 2026 im RIS: LVwG mit den Suchworten ‚Campingplatzgesetz‘, ‚Campingplatz‘, ‚Mobilheim‘, ‚Mobilheimplatz‘: keine Entscheidung eines LVwG Vorarlberg zum Campingplatzgesetz gefunden.

## Befunde

* **Ein Campingplatz beginnt erst über 400 m² (`vbg_flaeche_grenze`):** Eine Fläche von genau 400 m² ist kein Campingplatz im Sinn des Gesetzes, 401 m² schon. Im Unterschied zu Tirol gibt es eine Größenschwelle; Tirol kennt keine.
* **Zwei Wochen Bereitstellung sind die zweite Schwelle (`tage_grenze`):** Eine Fläche, die 14 Tage bereitgestellt wird, ist kein Campingplatz; 15 Tage schon. Fläche und Dauer müssen beide überschritten sein (`campingplatz_beispiel`).
* **Jugendzeltlager fallen heraus (`jugendlager_ausgenommen`):** Ein Zeltlager einer Jugendorganisation ist auch über 400 m² und länger als zwei Wochen kein Campingplatz.
* **Der Dauerstandplatz beginnt nach acht Wochen (`dauerstandplatz_grenze`):** 56 Tage sind noch kein Dauerstandplatz, 57 Tage sind einer. Der Begriff ist für § 2 Abs 6 wichtig (siehe `VbgCampG.Bewilligung`).
* **Nachbarn sind im Umkreis von 50 m (`nachbar_grenze`):** Lesart des Umkreises als ‚höchstens 50 m‘ (siehe Annahmen). Lit g ist seit LGBl.Nr. 34/2026 im Gesetz.

**Annahmen (Lesarten):** (1) „länger als zwei Wochen bereitgestellt“ wird in Tagen gerechnet: mehr als 14 Tage. (2) „Umkreis von 50 m“ heißt: Entfernung höchstens 50 m (Lesart ‚innerhalb‘). (3) „Zeltlager von Jugendorganisationen“ wird als Eingabe (Tatsache) übergeben; das Modell prüft nicht, wer den Zeltlager veranstaltet.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_monoton`), sind ausgewiesen: Sie sagen nichts über den Wortlaut hinaus.

## Geltungsbeginn

Die Schwellen für den Campingplatz (lit a, über 400 m², länger als zwei Wochen) gelten seit der Stammfassung (11. September 1981). Die zweite Alternative des Dauerstandplatzes (Mobilheim oder Bungalow) gibt es seit 1. Jänner 2018 (LGBl.Nr. 78/2017); der Nachbarbegriff stand seit 1. Jänner 2018 in § 3 Abs 2 lit b und steht seit 11. Juli 2026 (LGBl.Nr. 34/2026) in § 1 Abs 2 lit g. `dauerstandplatz` und `nachbar` geben vor 2018 `none`. Der Stichtag ist der Tag, an dem die Eigenschaft beurteilt wird.

## Nicht modelliert

Die Ausnahme des § 1 Abs 3 (Plätze für Einsätze und Übungen, auch des Bundesheeres und beauftragter Rettungsorganisationen) ist nicht gerechnet. Die übrigen Änderungen durch LGBl.Nr. 34/2026 (§ 2 Abs 2 lit b, § 3, § 8 mit neuem Abs 5, § 9 Abs 1, § 10 Abs 2, § 11, § 15 Abs 2) sind nicht gerechnet. Die Ausnahme des § 1 Abs 4 für gewerberechtliche Plätze und das Zusammenspiel mit § 2 Abs 2 lit c sind nicht gerechnet. Der Wortlaut dieses Moduls stimmt mit dem Gesamttext vom 23. Dezember 2026 überein. Die Begriffe „Mobilheim“ (lit e), „Bungalow“ (lit f) und „Wohnwagen“ (lit d) sind hier nicht definiert; die Grenzen für Mobilheime stehen in `VbgCampG.Bewilligung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 2 lit a, lit c, lit g VbgCampG | `vbg_flaeche_grenze`, `tage_grenze`, `jugendlager_ausgenommen`, `dauerstandplatz_grenze`, `nachbar_grenze`, `campingplatz_beispiel`

namespace AustrianLawLean.VbgCampG.Begriff

/-! ## Campingplatz (§ 1 Abs 2 lit a) -/

/-- § 1 Abs 2 lit a: Campingplatz ist eine Grundfläche von über 400 m², die länger als zwei Wochen (also mehr als 14 Tage) für Zelte oder Wohnwagen bereitgestellt wird; Zeltlager von Jugendorganisationen und von Einrichtungen mit ideeller Jugendbetreuung gelten nicht als Campingplätze; `jugendzeltlager` ist die Tatsache, dass einer dieser Fälle vorliegt. Der Zweck (Zelte oder Wohnwagen) ist nicht geprüft. Eingaben: Fläche in m², Tage der Bereitstellung, Tatsache des Jugendzeltlagers. -/
def campingplatz (flaecheM2 bereitgestelltTage : Nat) (jugendzeltlager : Bool) : Bool :=
  decide (400 < flaecheM2) && decide (14 < bereitgestelltTage) && !jugendzeltlager

theorem vbg_flaeche_grenze :
    campingplatz 400 30 false = false ∧ campingplatz 401 30 false = true := by
  decide

theorem tage_grenze :
    campingplatz 500 14 false = false ∧ campingplatz 500 15 false = true := by
  decide

theorem jugendlager_ausgenommen :
    campingplatz 500 30 true = false ∧ campingplatz 500 30 false = true := by
  decide

/-- Beispiel: 500 m² für drei Wochen bereitgestellt sind ein Campingplatz; derselbe Platz als Jugendzeltlager nicht. Ein Platz von 400 m² bleibt auch bei drei Wochen keiner. -/
theorem campingplatz_beispiel :
    campingplatz 500 21 false = true ∧ campingplatz 500 21 true = false ∧
      campingplatz 400 21 false = false := by
  decide

/-! ## Dauerstandplatz (§ 1 Abs 2 lit c) -/

/-- § 1 Abs 2 lit c: ein Dauerstandplatz ist ein Standplatz, der einem Benützer länger als acht Wochen (mehr als 56 Tage) für Zelte oder Wohnwagen bereitgestellt wird, oder einer, der für ein Mobilheim oder einen Bungalow genutzt werden kann. Die zweite Alternative ist eine Eingabe (Tatsache). Vor 2018 `none`. -/
def dauerstandplatz (stichtag : AustrianLawLean.Grundlagen.Datum) (bereitgestelltTage : Nat)
    (fuerMobilheimOderBungalow : Bool) : Option Bool :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2018, 1, 1⟩ then none
  else some (decide (56 < bereitgestelltTage) || fuerMobilheimOderBungalow)

theorem dauerstandplatz_grenze :
    dauerstandplatz ⟨2026, 12, 23⟩ 56 false = some false ∧ dauerstandplatz ⟨2026, 12, 23⟩ 57 false = some true ∧
      dauerstandplatz ⟨2018, 1, 1⟩ 0 true = some true ∧ dauerstandplatz ⟨2017, 12, 31⟩ 57 false = none := by
  decide

/-! ## Nachbarn (§ 1 Abs 2 lit g; 2018 bis Juli 2026 § 3 Abs 2 lit b) -/

/-- Nachbar ist, wer Eigentümer eines Grundstücks oder Inhaber einer Wohnung (`eigentuemerOderWohnungsinhaber`) in einem Umkreis von höchstens 50 m um den Campingplatz ist (Lesart: „innerhalb“). Entfernung in Metern. Vor 2018 `none`. -/
def nachbar (stichtag : AustrianLawLean.Grundlagen.Datum) (entfernungM : Nat)
    (eigentuemerOderWohnungsinhaber : Bool) : Option Bool :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2018, 1, 1⟩ then none
  else some (decide (entfernungM ≤ 50) && eigentuemerOderWohnungsinhaber)

theorem nachbar_grenze :
    nachbar ⟨2026, 12, 23⟩ 50 true = some true ∧ nachbar ⟨2026, 12, 23⟩ 51 true = some false ∧
      nachbar ⟨2026, 12, 23⟩ 0 false = some false ∧ nachbar ⟨2017, 12, 31⟩ 10 true = none ∧
      nachbar ⟨2018, 1, 1⟩ 10 true = some true := by
  decide

/-- Ist bei größerer Entfernung jemand Nachbar, ist es derselbe (Eigentümer oder Wohnungsinhaber) auch bei kleinerer. -/
theorem nachbar_monoton (d : AustrianLawLean.Grundlagen.Datum) (a b : Nat) (e : Bool) (h : a ≤ b)
    (hb : nachbar d b e = some true) : nachbar d a e = some true := by
  unfold nachbar at *
  split at hb
  · cases hb
  · rename_i h1
    rw [ite_eq_right h1]
    simp at *
    exact ⟨by omega, hb.2⟩

end AustrianLawLean.VbgCampG.Begriff
