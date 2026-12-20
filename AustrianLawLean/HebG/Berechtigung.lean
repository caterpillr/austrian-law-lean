/-!
# Berufsbezeichnung „Hebamme“ und Titelstrafe (§ 1 Abs 1 und 3, § 54a Abs 1 Z 3 HebG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über den Hebammenberuf
(Hebammengesetz – HebG), BGBl. Nr. 310/1994, zuletzt geändert durch BGBl. I Nr. 50/2025.
Dokumentnummern: § 1 `NOR40243905`, § 54a `NOR40243911`.

Zitate (am 20. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 1 Abs 1 HebG:** „Die Berufsbezeichnung Hebamme darf nur von Personen geführt werden, die auf
  Grund dieses Bundesgesetzes zur Ausübung des Hebammenberufes berechtigt sind; sie gilt für alle
  Geschlechter. […]“ (Die Auslassung ist Satz 2: Für Berufsangehörige mit partiellem Berufszugang gilt die
  Bezeichnung nach § 12 Abs 2b Z 1.)
* **§ 1 Abs 3 HebG:** „Die Führung einer Berufs- oder Ausbildungsbezeichnung gemäß Abs. 1 und 2 oder
  die Führung anderer verwechselbarer Berufs- und Ausbildungsbezeichnungen durch hiezu nicht
  berechtigte Personen ist verboten.“
* **§ 54a Abs 1 HebG:** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu
  3 600 Euro zu bestrafen, wer […] 3. eine Tätigkeit unter der in diesem Bundesgesetz festgelegten
  Berufsbezeichnung (§ 1 Abs. 1 und 2 oder § 12 Abs. 2b Z 1) ausübt oder eine solche Berufsbezeichnung
  führt, ohne hiezu berechtigt zu sein, […]“ (Die Auslassungen sind Z 1, 2, 4 und 5.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Berechtigung selbst
(§§ 9 bis 10 HebG, Qualifikationsnachweis, Ausbildung) ist nicht modelliert und geht als Tatsache
in das Modell ein.

## Strafrahmen gelesen

§ 54a kennt nur einen Rahmen: bis 3 600 Euro, ohne Mindeststrafe, ohne höheren Rahmen für Wiederholung oder
Gefahr (Abs 1 bis 3 vollständig gelesen: Abs 2 stellt den Versuch unter Strafe, Abs 3 weist die Geldstrafen dem Hebammengremium
zu). Der Rahmen im Modell ist daher der volle Rahmen der Norm.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 mit der Normbezeichnung des RIS (`HebG 1994`, wie bei den Treffern zu § 10):
`ris.py judikatur "HebG 1994 §1"` und `"HebG 1994 §54a"` bei Vwgh und bei Justiz, jeweils 0 Treffer; die Volltextsuche
`--suchworte "Hebammengesetz Berufsbezeichnung"` bei Vwgh ebenfalls 0 Treffer (am 13. Dezember 2026 schon `"HebG §1"`, 0 Treffer).
Keine Entscheidung, die über den Wortlaut von § 1 Abs 1 HebG hinausginge, ist damit belegt. Der Wortlaut trägt die
Modellierung allein.

## Befunde

* **Das Ergebnis ist kein „straflos“:** Das Modell prüft nur die Titelführung nach § 54a Abs 1 Z 3. Es liefert deshalb
  entweder „Übertretung“ oder „von Z 3 nicht erfasst“ (Ausgang „nichtErfasst“), nie „keine Übertretung“: Die Tätigkeit unter der Bezeichnung
  (Z 3 erste Alternative), die Z 1, 2, 4 und 5 und das Verschulden sind nicht geprüft.
* **Modellgrenze (kein Befund über das Gesetz):** Das Modell hat kein Feld für eine Tätigkeit. § 54a Abs 1
  Z 3 nennt zwei Alternativen („eine Tätigkeit … ausübt oder eine solche Berufsbezeichnung führt“); modelliert
  ist nur das Führen der Bezeichnung ohne Berechtigung. Dass die Strafnorm auch das bloße Führen erfasst, steht im
  Wortlaut („oder“); das Modell beweist darüber nichts.
* **Randfälle des Strafrahmens (`strafrahmen_grenze_hebg`, ausgewiesen: Auswertung der Konstante):** 3 600 Euro liegen im Rahmen, 3 601 nicht.
  `titelbefund_hebg_gdw` und `ohne_berechtigung_uebertretung_hebg` entfalten nur die Definition
  (ausgewiesen) und sind kein Befund.

## Nicht modelliert

* Frühere Fassungen und ein Bezugstag: Das Modell rechnet nur die am 13. Dezember 2026 geltende Fassung; Inkrafttreten und
  Übergang des HebG (BGBl. Nr. 310/1994) sind für die Titelführung nicht gelesen und nicht Gegenstand.
* Ausbildungsbezeichnungen (§ 1 Abs 2 HebG) und Anerkennung aus dem EWR (§ 12 HebG).
* Der partielle Berufszugang mit eigener Bezeichnung (§ 12 Abs 2b Z 1 HebG).
* Die verwechselbaren Bezeichnungen des § 1 Abs 3 HebG: nur die Hauptbezeichnung „Hebamme“ ist erfasst.
* Die Tätigkeit unter der Berufsbezeichnung (§ 54a Abs 1 Z 3 erste Alternative: „eine Tätigkeit unter der … Berufsbezeichnung … ausübt“) und die Tatbestände der Z 1, 2, 4 und 5 (Anordnungen nach § 4 bis § 6 HebG).
* Versuch (Abs 2) und Zuweisung der Geldstrafe (Abs 3): nicht modelliert. Eine Mindeststrafe nennt § 54a nicht; das Modell nimmt keine an.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 1 Abs 1 und 3, § 54a Abs 1 Z 3 HebG | keine Schlüsselsätze (Wortlaut; die Sätze entfalten die Definition und sind ausgewiesen)

namespace AustrianLawLean.HebG.Berechtigung

/-- Sachverhalt. Beide Angaben sind Tatsachen ohne Voreinstellung.

* Berechtigt: nach dem HebG zur Ausübung des Hebammenberufs berechtigt (§ 1 Abs 1 HebG verweist
  auf die Berechtigung nach diesem Bundesgesetz; die Voraussetzungen sind nicht modelliert).
* Führt die Bezeichnung: führt die Berufsbezeichnung „Hebamme“ (§ 1 Abs 1 HebG). -/
structure Person where
  berechtigt : Bool
  fuehrtBezeichnung : Bool

/-- Ergebnis der Prüfung der Titelführung. „Nicht erfasst“ heißt nur: § 54a Abs 1 Z 3 HebG ist durch das bloße Führen der
Bezeichnung nicht erfüllt. Es heißt nicht „straflos“ und nicht „erlaubt“ (Tätigkeit, die übrigen Ziffern und das Verschulden sind nicht geprüft). -/
inductive Titelbefund where
  /-- Das Führen der Bezeichnung ohne Berechtigung (§ 1 Abs 1 und 3, § 54a Abs 1 Z 3): Tatbestand erfüllt. -/
  | uebertretung
  /-- Die Titelführung erfüllt § 54a Abs 1 Z 3 nicht; weitere Tatbestände sind nicht geprüft. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1 Abs 3 HebG („ist verboten“) mit § 54a Abs 1 Z 3 für die Hauptbezeichnung: Führen ohne Berechtigung ist eine
Verwaltungsübertretung. Das Verbot und die Strafnorm decken sich für den Titel, deshalb nur ein Ergebnis. -/
def hebammenTitelbefund (p : Person) : Titelbefund :=
  if p.fuehrtBezeichnung && !p.berechtigt then .uebertretung else .nichtErfasst

/-- § 54a Abs 1 HebG: Geldstrafe bis zu 3 600 Euro (Obergrenze, kein höherer Rahmen im Text). -/
def hoechststrafeHebG : Nat := 3600

/-- Der Betrag liegt im Strafrahmen (höchstens die Obergrenze; keine Mindeststrafe im Wortlaut). Die Funktion sagt nichts darüber, ob ein Verstoß vorliegt: sie prüft nur den Rahmen einer Geldstrafe, falls eine verhängt wird. -/
def imStrafrahmenHebG (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechststrafeHebG)

/-- Obergrenze beidseitig: 3 600 ja, 3 601 nein. Reine Auswertung der Konstante, ausgewiesen (kein Befund über das Gesetz). -/
theorem strafrahmen_grenze_hebg : imStrafrahmenHebG 3600 = true ∧ imStrafrahmenHebG 3601 = false := by
  decide

/-- Übertretung genau dann, wenn die Bezeichnung geführt und die Berechtigung fehlt (§ 1 Abs 1 und 3, § 54a Abs 1 Z 3).
Ausrollen der Definition, ausgewiesen. -/
theorem titelbefund_hebg_gdw (p : Person) :
    hebammenTitelbefund p = .uebertretung ↔ p.fuehrtBezeichnung = true ∧ p.berechtigt = false := by
  cases p with
  | mk b f => cases b <;> cases f <;> decide

/-- Ohne Tätigkeit: das bloße Führen der Bezeichnung ohne Berechtigung ist eine Übertretung
(§ 54a Abs 1 Z 3 HebG). Ausgewiesen: Auswertung der Definition an einem Fall. -/
theorem ohne_berechtigung_uebertretung_hebg :
    hebammenTitelbefund { berechtigt := false, fuehrtBezeichnung := true } = .uebertretung := by
  decide

/-- Beispiel: berechtigte Person führt die Bezeichnung: von Z 3 nicht erfasst (kein Urteil über Tätigkeit, Z 1, 2, 4, 5 und Verschulden). -/
example : hebammenTitelbefund { berechtigt := true, fuehrtBezeichnung := true } = .nichtErfasst := by
  decide

/-- Beispiel: nicht berechtigte Person führt die Bezeichnung nicht: von Z 3 nicht erfasst. -/
example : hebammenTitelbefund { berechtigt := false, fuehrtBezeichnung := false } = .nichtErfasst := by
  decide

end AustrianLawLean.HebG.Berechtigung
