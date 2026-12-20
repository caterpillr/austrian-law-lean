/-!
# Berufsbezeichnung „Hebamme“ und Titelstrafe (§ 1 Abs 1 und 3, § 54a Abs 1 Z 3 HebG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über den Hebammenberuf
(Hebammengesetz – HebG), BGBl. Nr. 310/1994, zuletzt geändert durch BGBl. I Nr. 50/2025.
Dokumentnummern: § 1 `NOR40243905`, § 54a `NOR40243911`.

Zitate:
* **§ 1 Abs 1 HebG:** „Die Berufsbezeichnung Hebamme darf nur von Personen geführt werden, die auf
  Grund dieses Bundesgesetzes zur Ausübung des Hebammenberufes berechtigt sind; sie gilt für alle
  Geschlechter. […]“
* **§ 1 Abs 3 HebG:** „Die Führung einer Berufs- oder Ausbildungsbezeichnung gemäß Abs. 1 und 2 oder
  die Führung anderer verwechselbarer Berufs- und Ausbildungsbezeichnungen durch hiezu nicht
  berechtigte Personen ist verboten.“
* **§ 54a Abs 1 HebG:** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu
  3 600 Euro zu bestrafen, wer […] 3. eine Tätigkeit unter der in diesem Bundesgesetz festgelegten
  Berufsbezeichnung (§ 1 Abs. 1 und 2 oder § 12 Abs. 2b Z 1) ausübt oder eine solche
  Berufsbezeichnung führt, ohne hiezu berechtigt zu sein, […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Berechtigung selbst
(§§ 9 bis 10 HebG, Qualifikationsnachweis, Ausbildung) ist nicht modelliert und geht als Tatsache
(`berechtigt`) in das Modell ein.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 mit der Normbezeichnung des RIS (`HebG 1994`, wie bei den Treffern zu § 10):
`ris.py judikatur "HebG 1994 §1"` und `"HebG 1994 §54a"` bei Vwgh und bei Justiz, jeweils 0 Treffer; die Volltextsuche
`--suchworte "Hebammengesetz Berufsbezeichnung"` bei Vwgh ebenfalls 0 Treffer (am 13. Dezember 2026 schon `"HebG §1"`, 0 Treffer). Keine Entscheidung, die über den Wortlaut von § 1 Abs 1 HebG hinausginge, ist damit
belegt. Der Wortlaut trägt die Modellierung allein.

## Befunde

* **Modellgrenze (kein Befund über das Gesetz):** Das Modell hat kein Feld für eine Tätigkeit. § 54a Abs 1
  Z 3 nennt zwei Alternativen („eine Tätigkeit … ausübt oder eine solche Berufsbezeichnung führt“); modelliert
  ist nur das Führen der Bezeichnung ohne Berechtigung. Dass die Strafnorm auch das bloße Führen erfasst, steht im
  Wortlaut („oder“); das Modell beweist darüber nichts.
* **Randfälle des Strafrahmens (`strafrahmen_grenze`, ausgewiesen: Auswertung der Konstante):** 3 600 Euro liegen im Rahmen, 3 601 nicht.
  Die Sätze `verboten_genau_ohne_berechtigung` und `fuehrung_ohne_berechtigung_uebertretung` entfalten nur
  die Definitionen (ausgewiesen) und sind kein Befund.

## Nicht modelliert

* Ausbildungsbezeichnungen (§ 1 Abs 2 HebG) und Anerkennung aus dem EWR (§ 12 HebG).
* Der partielle Berufszugang mit eigener Bezeichnung (§ 12 Abs 2b Z 1 HebG).
* Die verwechselbaren Bezeichnungen des § 1 Abs 3 HebG: nur die Hauptbezeichnung „Hebamme“ ist erfasst.
* Die Tätigkeit unter der Berufsbezeichnung (§ 54a Abs 1 Z 3 erste Alternative: „eine Tätigkeit unter der … Berufsbezeichnung … ausübt“) und die Tatbestände der Z 1, 2, 4 und 5 (Anordnungen nach § 4 bis § 6 HebG).
* Versuch (Abs 2) und Zuweisung der Geldstrafe (Abs 3): nicht modelliert. Eine Mindeststrafe nennt § 54a nicht; das Modell nimmt keine an.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 1 Abs 1 und 3, § 54a Abs 1 Z 3 HebG | `uebertretungTitel`

namespace AustrianLawLean.HebG.Berechtigung

/-- Sachverhalt. Alle Felder sind Tatsachen ohne Voreinstellung.

* `berechtigt`: nach dem HebG zur Ausübung des Hebammenberufs berechtigt (§ 1 Abs 1 HebG verweist
  auf die Berechtigung nach diesem Bundesgesetz; die Voraussetzungen sind nicht modelliert).
* `fuehrtBezeichnung`: führt die Berufsbezeichnung „Hebamme“ (§ 1 Abs 1 HebG). -/
structure Person where
  berechtigt : Bool
  fuehrtBezeichnung : Bool

/-- § 1 Abs 3 HebG („ist verboten“) für die Hauptbezeichnung: führen, ohne berechtigt zu sein. -/
def fuehrungVerboten (p : Person) : Bool :=
  p.fuehrtBezeichnung && !p.berechtigt

/-- § 54a Abs 1 Z 3 HebG: Geldstrafe bis zu 3 600 Euro. -/
def hoechststrafeEuro : Nat := 3600

/-- Der Betrag liegt im Strafrahmen (höchstens `hoechststrafeEuro`; keine Mindeststrafe im Wortlaut). Die Funktion sagt nichts darüber, ob ein Verstoß vorliegt: sie prüft nur den Rahmen einer Geldstrafe, falls eine verhängt wird. -/
def imStrafrahmen (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechststrafeEuro)

/-- Obergrenze beidseitig: 3 600 ja, 3 601 nein. Reine Auswertung der Konstante `hoechststrafeEuro`, ausgewiesen (kein Befund über das Gesetz). -/
theorem strafrahmen_grenze : imStrafrahmen 3600 = true ∧ imStrafrahmen 3601 = false := by
  decide

/-- Verwaltungsübertretung nach § 54a Abs 1 Z 3 HebG, soweit nur die Titelführung betroffen ist. -/
def uebertretungTitel (p : Person) : Bool :=
  fuehrungVerboten p

/-- Verboten genau dann, wenn die Bezeichnung geführt und die Berechtigung fehlt (§ 1 Abs 1 und 3).
Ausrollen der Definition `fuehrungVerboten`, ausgewiesen. -/
theorem verboten_genau_ohne_berechtigung (p : Person) :
    fuehrungVerboten p = true ↔ p.fuehrtBezeichnung = true ∧ p.berechtigt = false := by
  cases p with
  | mk b f => cases b <;> cases f <;> decide

/-- Ohne Tätigkeit: das bloße Führen der Bezeichnung ohne Berechtigung ist eine Übertretung
(§ 54a Abs 1 Z 3 HebG). Ausgewiesen: Auswertung der Definition an einem Fall. -/
theorem fuehrung_ohne_berechtigung_uebertretung :
    uebertretungTitel { berechtigt := false, fuehrtBezeichnung := true } = true := by
  decide

/-- Beispiel: berechtigte Person führt die Bezeichnung, keine Übertretung durch Titelführung (Tätigkeit, Z 1, 2, 4, 5 und Verschulden nicht modelliert). -/
example : uebertretungTitel { berechtigt := true, fuehrtBezeichnung := true } = false := by
  decide

/-- Beispiel: nicht berechtigte Person führt die Bezeichnung nicht, keine Übertretung durch Titelführung. -/
example : uebertretungTitel { berechtigt := false, fuehrtBezeichnung := false } = false := by
  decide

end AustrianLawLean.HebG.Berechtigung
