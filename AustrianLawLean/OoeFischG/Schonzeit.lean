/-!
# Oö. Fischereigesetz 2020: Schonzeiten, Brittelmaße, Strafen (§§ 30, 48)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (CC BY 4.0). Oö. Fischereigesetz 2020, Gesetzesnummer
20001078: § 30 (`LOO40025092`), § 48 (`LOO40025096`).

Zitate:
* **§ 30 Abs 1:** „Die Landesregierung hat nach Anhörung des Oö. Landesfischereiverbands zur Sicherung eines
  artenreichen und gesunden Fischbestands durch Verordnung Schonzeiten und Brittelmaße für alle heimischen
  Wassertiere für sämtliche oder bestimmte Fischwässer festzulegen.“
* **§ 30 Abs 2:** „Wassertiere dürfen während der für sie festgesetzten Schonzeit nicht gezielt befischt
  und/oder gehältert bzw. entnommen werden. Wassertiere, die während der Schonzeit oder ohne das Brittelmaß
  erreicht zu haben, gefangen wurden, sind sofort und unter größtmöglicher Schonung in das Fischwasser
  zurückzusetzen.“
* **§ 30 Abs 3 Satz 1 (Auszug):** „Die Landesregierung kann über Antrag Ausnahmen vom Verbot des Abs. 2
  bewilligen, wenn dies 1. zum Schutz der wildlebenden Tiere und Pflanzen und zur Erhaltung der natürlichen
  Lebensräume, […]“
* **§ 48 Abs 1 (Auszug):** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu 2.200 Euro zu
  bestrafen, wer […] 8. entgegen der Verpflichtung nach § 13 Abs. 2 den Fischfang ausübt, ohne die
  erforderlichen Fischerlegitimationen bei sich zu führen, oder diese den Organen des öffentlichen
  Sicherheitsdienstes sowie den Fischereischutzorganen auf deren Verlangen nicht zur Einsicht aushändigt oder
  vorweist, […] 12. entgegen dem Verbot nach § 16 Abs. 3 in einem Kalenderjahr mehr als zwei Gastfischerkarten
  löst, […]“
* **§ 48 Abs 2 (Auszug):** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu 10.000 Euro zu
  bestrafen, wer 1. als Fischereiberechtigte bzw. Fischereiberechtigter ihre bzw. seine Pflichten nach § 3 Abs.
  3 (Hegepflicht, Pflicht zum Erhalt der Lebensgrundlage der Wassertiere und zur Maßnahmensetzung bei deren
  Beeinträchtigung) verletzt, […] 5. den Fischfang ausübt, ohne durch den Besitz von gültigen
  Fischerlegitimationen (§ 13) hiezu berechtigt zu sein, 6. den Geboten und/oder Verboten des § 29 Abs. 1 bis 4
  und 6, des § 30 Abs. 2 sowie einer auf Grund vom § 29 Abs. 5 erlassenen Verordnung zuwiderhandelt.“
* **§ 48 Abs 3 (Auszug):** „Die Strafe des Verfalls von Gegenständen, auf die sich die strafbare Handlung gemäß
  Abs. 1 und 2 bezieht, […] kann ausgesprochen werden, wenn diese Gegenstände, Geräte und Behälter mit einer im
  Abs. 1 Z 19 und 20 sowie im Abs. 2 Z 5 und 6 näher bezeichneten Verwaltungsübertretung im Zusammenhang
  stehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Oö. Fischereigesetz 2020 §13" --gericht Vwgh`: 0 Treffer (für `§ 30` und `§ 48`
nicht gesondert abgefragt, die Abfrage des Werkzeugs findet für diese Landesnorm nichts). Keine Rechtsprechung
zitiert.

## Befunde

* **Zurücksetzen statt Aneignen (`entnahme_erlaubt_genau_dann`):** Ohne Ausnahmebewilligung darf ein Tier genau
  dann entnommen werden, wenn es nicht in der Schonzeit gefangen wurde und das Brittelmaß erreicht; sonst ist es
  sofort und schonend zurückzusetzen (§ 30 Abs 2). Das ist im Ergebnis dieselbe Bedingung wie in Niederösterreich
  (§ 12 Abs 2 zweiter Punkt NÖ Fischereigesetz), siehe `Fischerei.untermassig_gleich`; Oberösterreich sagt
  zusätzlich, was mit dem Tier zu geschehen hat.
* **Abgestufte Strafen (`ohne_legitimation_strenger_als_vergessen`):** Wer die Legitimation nur nicht bei sich
  hat, riskiert bis zu 2 200 Euro; wer ohne gültige Legitimation fischt, bis zu 10 000 Euro und den Verfall der
  Geräte (§ 48 Abs 1 Z 8, Abs 2 Z 5, Abs 3).
* **Kein Verfall beim Vergessen (`verfall_nur_bei_schwerem`):** Der Verfall von Geräten ist nur bei den
  Übertretungen nach Abs 1 Z 19 und 20 und Abs 2 Z 5 und 6 möglich, also nicht beim bloßen Nichtmitführen.

## Nicht modelliert

* Die Verordnung der Landesregierung (Schonzeiten und Brittelmaße), die Gründe der Ausnahmebewilligung
  (§ 30 Abs 3 Z 1 bis 5), Anzeige der Entnahme zu Forschungszwecken (Abs 5), das Verbot für Arten des Anhangs IV
  der FFH-Richtlinie (Abs 4 und 7), Mitführpflicht der Bewilligung (Abs 6).
* Die übrigen Strafbestimmungen des § 48 (nur die für Legitimation, Gastkarten, Schonzeit und Verfall
  genannten sind modelliert), die Strafzumessung im Rahmen und die Abgrenzung zu gerichtlichen Strafen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeFischG.Schonzeit

/-- Ein gefangenes Wassertier. `inSchonzeit`: Fang in der festgesetzten Schonzeit; `laengeMm`,
    `brittelmassMm`: Länge und Brittelmaß (Verordnung nach § 30 Abs 1) in Millimeter; `ausnahme`: eine
    Ausnahmebewilligung der Landesregierung nach § 30 Abs 3 liegt vor. -/
structure Fang where
  inSchonzeit : Bool
  laengeMm : Nat
  brittelmassMm : Nat
  ausnahme : Bool
  deriving DecidableEq, Repr

/-- Was mit dem gefangenen Tier zu geschehen hat. -/
inductive Folge where
  /-- Die Entnahme ist nach § 30 Abs 2 nicht verboten. -/
  | entnahmeErlaubt
  /-- Sofort und schonend zurücksetzen: Fang in der Schonzeit. -/
  | zuruecksetzenSchonzeit
  /-- Sofort und schonend zurücksetzen: Brittelmaß nicht erreicht. -/
  | zuruecksetzenBrittelmass
  deriving DecidableEq, Repr

/-- § 30 Abs 2 (mit Abs 3): In der Schonzeit oder ohne Brittelmaß gefangene Tiere sind zurückzusetzen,
    außer eine Ausnahme nach Abs 3 liegt vor. -/
def folge (f : Fang) : Folge :=
  if f.ausnahme then .entnahmeErlaubt
  else if f.inSchonzeit then .zuruecksetzenSchonzeit
  else if f.laengeMm < f.brittelmassMm then .zuruecksetzenBrittelmass
  else .entnahmeErlaubt

/-- Verwaltungsübertretungen des § 48, die in diesem Paket vorkommen. -/
inductive Verstoss where
  /-- Abs 1 Z 8: Fischfang, ohne die Fischerlegitimationen bei sich zu führen oder vorzuweisen. -/
  | legitimationNichtMitgefuehrt
  /-- Abs 1 Z 12: mehr als zwei Gastfischerkarten im Kalenderjahr gelöst. -/
  | mehrAlsZweiGastkarten
  /-- Abs 2 Z 1: Verletzung der Hegepflicht durch die Fischereiberechtigten (§ 3 Abs 3). -/
  | hegepflicht
  /-- Abs 2 Z 5: Fischfang ohne gültige Fischerlegitimationen. -/
  | ohneLegitimation
  /-- Abs 2 Z 6: Verstoß gegen § 30 Abs 2 (Schonzeit, Brittelmaß). -/
  | schonzeitVerbot
  deriving DecidableEq, Repr

/-- § 48 Abs 1 und 2: Höchststrafe in Cent: 2 200 Euro (Abs 1) bzw. 10 000 Euro (Abs 2). -/
def hoechst (v : Verstoss) : Nat :=
  match v with
  | .legitimationNichtMitgefuehrt | .mehrAlsZweiGastkarten => 220000
  | .hegepflicht | .ohneLegitimation | .schonzeitVerbot => 1000000

/-- § 48 Abs 3: Der Verfall von Gegenständen kann ausgesprochen werden bei den Übertretungen nach Abs 1 Z 19
    und 20 (nicht modelliert) sowie Abs 2 Z 5 und 6. -/
def verfallMoeglich (v : Verstoss) : Bool :=
  match v with
  | .ohneLegitimation | .schonzeitVerbot => true
  | _ => false

/-- Beispiele: Alle Ausgänge von `folge`. -/
example :
    folge ⟨false, 600, 500, false⟩ = .entnahmeErlaubt ∧
    folge ⟨true, 600, 500, false⟩ = .zuruecksetzenSchonzeit ∧
    folge ⟨false, 450, 500, false⟩ = .zuruecksetzenBrittelmass ∧
    folge ⟨true, 450, 500, true⟩ = .entnahmeErlaubt := by
  decide

/-- Befund: Ohne Ausnahmebewilligung darf ein Tier genau dann entnommen werden, wenn der Fang nicht in der
    Schonzeit lag und das Brittelmaß erreicht ist; sonst ist es zurückzusetzen. -/
theorem entnahme_erlaubt_genau_dann (f : Fang) (h : f.ausnahme = false) :
    folge f = .entnahmeErlaubt ↔ f.inSchonzeit = false ∧ f.brittelmassMm ≤ f.laengeMm := by
  cases hs : f.inSchonzeit <;> by_cases hl : f.laengeMm < f.brittelmassMm <;>
    simp [folge, h, hs, hl] <;> omega

/-- Befund: Fischen ohne Legitimation ist schwerer bedroht als das bloße Nichtmitführen. -/
theorem ohne_legitimation_strenger_als_vergessen :
    hoechst .legitimationNichtMitgefuehrt < hoechst .ohneLegitimation := by decide

/-- Befund: Den Verfall gibt es nur bei Fischfang ohne Legitimation und bei Verstoß gegen das Schonzeitverbot,
    nicht beim Nichtmitführen, bei Gastkarten oder bei der Hegepflicht. -/
theorem verfall_nur_bei_schwerem (v : Verstoss) :
    verfallMoeglich v = true → v = .ohneLegitimation ∨ v = .schonzeitVerbot := by
  cases v <;> simp [verfallMoeglich]

/-- Nicht-Leerheit zu `verfall_nur_bei_schwerem`: Beide Ausgänge kommen vor. -/
example : verfallMoeglich .ohneLegitimation = true ∧ verfallMoeglich .legitimationNichtMitgefuehrt = false := by
  decide

end AustrianLawLean.OoeFischG.Schonzeit
