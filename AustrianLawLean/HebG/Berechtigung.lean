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

Abgefragt am 13. Dezember 2026: `ris.py judikatur "HebG §1"` bei Vwgh und bei Justiz, jeweils
0 Treffer. Keine Entscheidung, die über den Wortlaut von § 1 Abs 1 HebG hinausginge, ist damit
belegt. Der Wortlaut trägt die Modellierung allein.

## Befunde

* **Titelschutz ohne Tätigkeit (`fuehrung_ohne_taetigkeit`):** Nach § 54a Abs 1 Z 3 ist schon das
  bloße Führen der Berufsbezeichnung ohne Berechtigung strafbar, auch ohne eine Tätigkeit. Das Modell
  trennt deshalb die beiden Tatbestände nicht: `fuehrungVerboten` hängt nur an `fuehrtBezeichnung`
  und `berechtigt`.
* **Berechtigung ist die einzige Trennlinie (`verboten_genau_ohne_berechtigung`):** Verboten ist das
  Führen genau dann, wenn die Person die Bezeichnung führt und nicht berechtigt ist. Ob die Person
  berechtigt ist, ist eine Tatfrage (Parameter), keine Wertung.

## Nicht modelliert

* Ausbildungsbezeichnungen (§ 1 Abs 2 HebG) und Anerkennung aus dem EWR (§ 12 HebG).
* Der partielle Berufszugang mit eigener Bezeichnung (§ 12 Abs 2b Z 1 HebG).
* Die verwechselbaren Bezeichnungen des § 1 Abs 3 HebG: nur die Hauptbezeichnung „Hebamme“ ist erfasst.
* Die Tätigkeit selbst (§ 54a Abs 1 Z 1, 2, 4 und 5 HebG; Anordnungen nach § 4 bis § 6 HebG).
* Mindeststrafe, Versuch (Abs 2) und Zuweisung der Geldstrafe (Abs 3): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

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

/-- Geldstrafe höchstens `hoechststrafeEuro`; keine Mindeststrafe im Wortlaut. -/
def strafeZulaessig (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechststrafeEuro)

/-- Obergrenze beidseitig: 3 600 ja, 3 601 nein. -/
theorem strafe_grenze : strafeZulaessig 3600 = true ∧ strafeZulaessig 3601 = false := by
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
theorem fuehrung_ohne_taetigkeit :
    uebertretungTitel { berechtigt := false, fuehrtBezeichnung := true } = true := by
  decide

/-- Beispiel: berechtigte Person führt die Bezeichnung, keine Übertretung. -/
example : uebertretungTitel { berechtigt := true, fuehrtBezeichnung := true } = false := by
  decide

/-- Beispiel: nicht berechtigte Person führt die Bezeichnung nicht, keine Übertretung. -/
example : uebertretungTitel { berechtigt := false, fuehrtBezeichnung := false } = false := by
  decide

end AustrianLawLean.HebG.Berechtigung
