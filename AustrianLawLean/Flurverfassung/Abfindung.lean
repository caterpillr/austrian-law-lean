import AustrianLawLean.Grundlagen.Wertung

/-!
# Flurverfassung: Abfindungsanspruch, Geldausgleich und Verhältnis von Fläche und Wert (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Drei Rechnungen, die das Burgenländische (§ 21 Abs 1 bis 3), das Kärntner (§ 25 Abs 7 bis 9) und das Oberösterreichische
Flurverfassungs-Landesgesetz (§ 19 Abs 8 und 9) gleich anordnen. Der Wortlaut steht in den Modulen der Länder
(`AustrianLawLean/BgldFLG/Abfindung.lean`, `AustrianLawLean/KtnFLG/Abfindung.lean`, `AustrianLawLean/OoeFLG/Abfindung.lean`);
dort stehen auch die Fassungsdaten. Die Geltung für einen Stichtag prüfen erst die Module der Länder.

Geldbeträge in ganzen Cent, Flächen in ganzen Quadratmetern.

## Geltungsbeginn

Dieser Baustein hat keinen eigenen Geltungsbeginn; er rechnet nur, was die Module der Länder mit ihrem Stichtag aufrufen.

## Lesarten

* **Richtung des Geldausgleiches (Lesart):** `ausgleich` ist Anspruch minus Wert der Grundabfindung. Ein positiver Betrag
  steht der Partei zu, ein negativer ist von ihr zu leisten. Der Wortlaut sagt nur, der Unterschied sei in Geld auszugleichen.
* **Genau fünf Prozent (Wortlaut):** „nicht mehr als“ schließt die Grenze ein.
* **Verhältnis (Lesart):** „Abweichungen … bis einschließlich 20 v. H. dieses Verhältnisses“ wird als Abweichung des Quotienten
  aus Fläche und Wert der Grundabfindungen vom Quotienten der einbezogenen Grundstücke gelesen, in beide Richtungen. Die
  Berücksichtigung der Grundaufbringung für gemeinsame Anlagen ist in den Eingaben schon vorgenommen.
* **Vermeidbare Abweichungen (Lesart):** Die Gesetze lassen nur „unvermeidliche“ Abweichungen bis zur Grenze zu. Das Modell
  liest daraus, dass eine vermeidbare Abweichung dem Gebot, dem Verhältnis „möglichst zu entsprechen“, nicht genügt.

## Befunde

* **Geldausgleich ist kein Freibrief (`unterschied_grenze`):** Für jeden Anspruch von 20 mal k Cent ist ein Unterschied von k
  Cent nach oben und unten zulässig, ein Unterschied von k plus 1 Cent nicht.
* **Fünftel (`verhaeltnis_grenze_oben`, `verhaeltnis_ueber_grenze`):** Ein um ein Fünftel größeres Verhältnis von Fläche zu Wert
  ist noch zulässig, wenn es unvermeidbar ist; ein um 21 Prozent größeres nie.

## Nicht modelliert

* Die Bewertung der Grundstücke und Abfindungen, die Nachbewertung und der Wertabschlag für ungünstige Form.
* Die weiteren Anforderungen an die Grundabfindungen (Betriebserfolg, Form, Erschließung): Sie sind Wertungen.
-/

namespace AustrianLawLean.Flurverfassung.Abfindung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Unterschied zweier Beträge ohne Vorzeichen. -/
def abstand (a b : Nat) : Nat := if a ≤ b then b - a else a - b

/-- Der Unterschied zwischen dem (nach Zu- und Abschlägen bemessenen) Abfindungsanspruch und dem Wert der Grundabfindung beträgt
höchstens fünf Prozent des Anspruches (`20 · Unterschied ≤ Anspruch`). -/
def unterschiedZulaessig (anspruch wert : Nat) : Bool :=
  decide (20 * abstand anspruch wert ≤ anspruch)

/-- Der Geldausgleich in Cent: Anspruch minus Wert der Grundabfindung (positiv: an die Partei). -/
def ausgleich (anspruch wert : Nat) : Int := (anspruch : Int) - (wert : Int)

/-- Grenzfall für alle Ansprüche von `20 · k`: `k` Cent Unterschied sind nach beiden Seiten zulässig, `k + 1` Cent nicht. -/
theorem unterschied_grenze (k : Nat) :
    unterschiedZulaessig (20 * k) (20 * k + k) = true ∧ unterschiedZulaessig (20 * k) (20 * k - k) = true ∧
      unterschiedZulaessig (20 * k) (20 * k + k + 1) = false ∧
      (0 < k → unterschiedZulaessig (20 * k) (20 * k - k - 1) = false) := by
  have a1 : abstand (20 * k) (20 * k + k) = k := by unfold abstand; split <;> omega
  have a2 : abstand (20 * k) (20 * k - k) = k := by unfold abstand; split <;> omega
  have a3 : abstand (20 * k) (20 * k + k + 1) = k + 1 := by unfold abstand; split <;> omega
  have a4 : 0 < k → abstand (20 * k) (20 * k - k - 1) = k + 1 := by intro _; unfold abstand; split <;> omega
  refine ⟨?_, ?_, ?_, fun h => ?_⟩
  · simp [unterschiedZulaessig, a1]
  · simp [unterschiedZulaessig, a2]
  · simp only [unterschiedZulaessig, a3, decide_eq_false_iff_not]; omega
  · simp only [unterschiedZulaessig, a4 h, decide_eq_false_iff_not]; omega

example : unterschiedZulaessig 1000000 1050000 = true ∧ unterschiedZulaessig 1000000 1050001 = false ∧
    unterschiedZulaessig 1000000 950000 = true ∧ unterschiedZulaessig 1000000 949999 = false ∧
    ausgleich 1000000 1050000 = -50000 ∧ ausgleich 1000000 950000 = 50000 := by decide

/-- Der Abfindungsanspruch für die Bemessung (Bgld § 21 Abs 1, Ktn § 25 Abs 7): Anspruch, vergrößert um Zuschläge (Grundzuteilungen;
nur in Kärnten auch die Teilung agrargemeinschaftlicher Grundstücke, § 25 Abs 7 lit c) und verkleinert um Abzüge (Geldabfindungen), ferner um den Wert des
Grundanteiles für gemeinsame Anlagen, außer dieser wird durch einen Mehrwertzuschlag in Rechnung gestellt. -/
def bemessungsAnspruch (anspruch zuschlag abzug grundanteil : Nat) (mehrwertzuschlag : Bool) : Nat :=
  anspruch + zuschlag - abzug - (if mehrwertzuschlag then 0 else grundanteil)

/-- Der Mehrwertzuschlag macht den Abzug des Grundanteils entbehrlich: der bemessene Anspruch ist nie kleiner als ohne ihn. -/
theorem mehrwertzuschlag_nie_kleiner (a z b g : Nat) :
    bemessungsAnspruch a z b g false ≤ bemessungsAnspruch a z b g true := by
  simp only [bemessungsAnspruch, Bool.false_eq_true, ↓reduceIte, Nat.sub_zero]
  exact Nat.sub_le _ _

example : bemessungsAnspruch 1000000 0 200000 50000 false = 750000 ∧
    bemessungsAnspruch 1000000 0 200000 50000 true = 800000 := by decide

/-- Verhältnis von Fläche zu Wert: `alt` die einbezogenen Grundstücke, `neu` die Grundabfindungen. `none` bei einer Null in Wert
oder alter Fläche (kein Verhältnis). Gleiches Verhältnis: `ja`; Abweichung bis einschließlich 20 Prozent: die Wertung, ob sie
unvermeidlich ist; darüber: `nein`. -/
def verhaeltnis (flaecheAlt wertAlt flaecheNeu wertNeu : Nat) (unvermeidlich : Wertung) : Option Wertung :=
  if flaecheAlt = 0 ∨ wertAlt = 0 ∨ wertNeu = 0 then none
  else
    let d := abstand (flaecheNeu * wertAlt) (flaecheAlt * wertNeu)
    some (if d = 0 then .ja else if 5 * d ≤ flaecheAlt * wertNeu then unvermeidlich else .nein)

/-- Unverändertes Verhältnis ist immer zulässig, gleich wie die Unvermeidlichkeit ausfällt (für alle positiven Werte). -/
theorem verhaeltnis_gleich (f w : Nat) (u : Wertung) (hf : 0 < f) (hw : 0 < w) :
    verhaeltnis f w f w u = some .ja := by
  simp [verhaeltnis, abstand, Nat.ne_of_gt hf, Nat.ne_of_gt hw]

/-- Genau an der Grenze (Verhältnis um ein Fünftel größer, `6 f` je `5 w`): die Wertung zur Unvermeidlichkeit. -/
theorem verhaeltnis_grenze_oben (f w : Nat) (u : Wertung) (hf : 0 < f) (hw : 0 < w) :
    verhaeltnis (5 * f) w (6 * f) w u = some u := by
  have h : ¬ (5 * f = 0 ∨ w = 0 ∨ w = 0) := by omega
  have h1 : 0 < f * w := Nat.mul_pos hf hw
  have e1 : 6 * f * w = 6 * (f * w) := Nat.mul_assoc _ _ _
  have e2 : 5 * f * w = 5 * (f * w) := Nat.mul_assoc _ _ _
  have hd : abstand (6 * f * w) (5 * f * w) = f * w := by
    rw [e1, e2]; unfold abstand; split <;> omega
  simp only [verhaeltnis, ite_eq_right h, hd]
  rw [ite_eq_right (by omega), ite_eq_left (by omega)]

/-- Über der Grenze (21 Prozent): immer `nein`, auch wenn die Abweichung unvermeidlich wäre. -/
theorem verhaeltnis_ueber_grenze (f w : Nat) (u : Wertung) (hf : 0 < f) (hw : 0 < w) :
    verhaeltnis (100 * f) w (121 * f) w u = some .nein := by
  have h : ¬ (100 * f = 0 ∨ w = 0 ∨ w = 0) := by omega
  have h1 : 0 < f * w := Nat.mul_pos hf hw
  have e1 : 121 * f * w = 121 * (f * w) := Nat.mul_assoc _ _ _
  have e2 : 100 * f * w = 100 * (f * w) := Nat.mul_assoc _ _ _
  have hd : abstand (121 * f * w) (100 * f * w) = 21 * (f * w) := by
    rw [e1, e2]; unfold abstand; split <;> omega
  simp only [verhaeltnis, ite_eq_right h, hd]
  rw [ite_eq_right (by omega), ite_eq_right (by omega)]

example : verhaeltnis 1000 100 1200 100 .ja = some .ja ∧ verhaeltnis 1000 100 800 100 .offen = some .offen ∧
    verhaeltnis 1000 100 799 100 .ja = some .nein ∧ verhaeltnis 1000 100 1201 100 .ja = some .nein ∧
    verhaeltnis 1000 100 1100 100 .nein = some .nein ∧ verhaeltnis 1000 0 1100 100 .ja = none := by decide

/-- Ergebnis zur Geldabfindung statt Grundabfindung: `unzulaessig` (eine nötige Zustimmung fehlt), `ermessen` (die Agrarbehörde
kann) oder `pflicht` (die Geldabfindung ist vorzunehmen). -/
inductive Geldabfindung where
  | unzulaessig
  | ermessen
  | pflicht
  deriving Repr, DecidableEq

/-- Geldabfindung nach der Zustimmung der Partei und der Inhaber von Dienstbarkeits-, Ausgedings-, Vorkaufs- und
Wiederkaufsrechten (`true`, wenn es keine solchen Rechte gibt). `istPflicht`: Das Gesetz sagt „ist … abzugelten“ statt „kann“. -/
def geldabfindung (istPflicht parteiStimmtZu rechtsinhaberStimmenZu : Bool) : Geldabfindung :=
  if parteiStimmtZu && rechtsinhaberStimmenZu then (if istPflicht then .pflicht else .ermessen) else .unzulaessig

/-- Ohne die Zustimmung der Partei nie, gleich ob Ermessen oder Pflicht (für alle übrigen Eingaben). -/
theorem keine_geldabfindung_ohne_partei (p r : Bool) : geldabfindung p false r = .unzulaessig := by
  simp [geldabfindung]

example : geldabfindung false true true = .ermessen ∧ geldabfindung true true true = .pflicht ∧
    geldabfindung true true false = .unzulaessig := by decide

end AustrianLawLean.Flurverfassung.Abfindung
