/-!
# Bezeichnung „Psychologin“ oder „Psychologe“ und Strafe (§ 4 Abs 1 bis 4, § 5 Psychologengesetz 2013)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über die Führung der Bezeichnung
„Psychologin“ oder „Psychologe“ und über die Ausübung der Gesundheitspsychologie und der Klinischen
Psychologie (Psychologengesetz 2013 – PlG 2013), BGBl. I Nr. 182/2013, zuletzt geändert durch BGBl. I
Nr. 49/2024, in Kraft seit 1. Jänner 2025. Dokumentnummern: § 4 `NOR40155190`, § 5 `NOR40155191`.

Zitate:
* **§ 4 Abs 1 Psychologengesetz 2013:** „Zur Führung der Bezeichnung „Psychologin“ oder „Psychologe“
  ist berechtigt, wer an einer anerkannten inländischen postsekundären Bildungseinrichtung […] das
  Studium der Psychologie mit einem Gesamtausmaß von mindestens 300 ECTS Anrechnungspunkten
  erfolgreich absolviert hat.“
* **§ 4 Abs 2 und 3 (Auszug):** Berechtigt sind außerdem, wer in Österreich die Studienrichtung
  Psychologie mit dem akademischen Grad Magister oder Doktorat abgeschlossen hat, und wer einen in
  Österreich nostrifizierten Abschluss eines Studiums der Psychologie nach Abs 1 nachweist.
* **§ 4 Abs 4 Psychologengesetz 2013:** „Jede Bezeichnung, die geeignet ist, die Führung der
  Bezeichnung gemäß Abs. 1 bis 3 vorzutäuschen, ist untersagt.“
* **§ 5 Psychologengesetz 2013 (Strafbestimmung):** „Wer die in diesem Bundesgesetz geschützte
  Bezeichnung entgegen den Bestimmungen des § 4 Abs. 1 bis 3 unbefugt führt oder der Bestimmung des
  § 4 Abs. 4 zuwiderhandelt, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der
  Gerichte fallenden strafbaren Handlung erfüllt, eine Verwaltungsübertretung und ist mit Geldstrafe
  bis zu 15 000 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Ausbildung selbst
(Gesundheitspsychologie und Klinische Psychologie, §§ 8 ff) ist nicht modelliert.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "PlG 2013 §4"` bei Vwgh und bei Justiz, jeweils
0 Treffer. Keine Entscheidung ist damit belegt. Der Wortlaut trägt die Modellierung allein.

## Befunde

* **Schwelle 300 ECTS, scharf (`grenze_300_ects`):** Nach § 4 Abs 1 berechtigt das erfolgreich
  absolvierte Studium der Psychologie nur bei mindestens 300 ECTS-Anrechnungspunkten. Bei 299 Punkten
  reicht es nicht, bei 300 ist die Zahl erfüllt. Der Satz beweist das an beiden Nachbarwerten; der
  erfolgreiche Abschluss und die anerkannte Einrichtung sind Annahmen des Aufrufers.
* **Der Titel ist ein Nachweis, kein Tätigkeitsrecht (Lesart):** Die Norm regelt die Führung der
  Bezeichnung, nicht die Ausübung. Das Modell führt deshalb nur den Titel; eine Tätigkeit wird nicht
  geprüft. Ob die Gesundheitspsychologie oder die Klinische Psychologie ausgeübt werden darf, richtet
  sich nach §§ 6 ff (nicht modelliert).
* **Täuschung ist unabhängig von der Berechtigung verboten (`taeuschend_immer_verboten`):** Nach § 4
  Abs 4 ist jede Bezeichnung untersagt, die den Titel vortäuscht, auch bei einer berechtigten Person.

## Nicht modelliert

* Die anderen Ausbildungswege (Abs 2: Magister oder Doktorat der Studienrichtung Psychologie; Abs 3:
  Nostrifizierung) sind nur als Tatsache `anderer` eingetragen; ihre Voraussetzungen werden nicht geprüft.
  Der Aufrufer stellt sie fest.
* Die Bezeichnungen der Gesundheitspsychologie und der Klinischen Psychologie (§ 20 und § 29, mit den
  Berufslisten der §§ 17 bis 19 und 26 bis 28): Das Modell kennt nur die Bezeichnung nach § 4 Abs 1 bis 3.
* Die Subsidiarität des § 5 („sofern die Tat nicht den Tatbestand einer … strafbaren Handlung erfüllt“)
  ist nicht modelliert; die Obergrenze gilt nur für die Verwaltungsübertretung.
* Mindeststrafe: der Wortlaut sieht keine vor; das Modell nimmt keine an.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PsychG.Berechtigung

/-- Berechtigung nach § 4 Abs 1 bis 3. `ects` ist das Gesamtausmaß eines erfolgreich absolvierten
Studiums der Psychologie in ECTS-Anrechnungspunkten (Abs 1; der Aufrufer stellt den erfolgreichen
Abschluss und die anerkannte Einrichtung fest). `anderer` fasst die Wege nach Abs 2 (Magister- oder
Doktoratsstudium in Österreich) und Abs 3 (nostrifizierter Abschluss) als Tatsache zusammen, ohne deren
Voraussetzungen zu prüfen (nicht modelliert). -/
def berechtigt (ects : Nat) (anderer : Bool) : Bool :=
  decide (300 ≤ ects) || anderer

/-- § 5: Geldstrafe bis zu 15 000 Euro (Obergrenze; keine Mindeststrafe im Wortlaut). -/
def hoechststrafeEuro : Nat := 15000

/-- Geldstrafe höchstens `hoechststrafeEuro`. -/
def strafeZulaessig (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechststrafeEuro)

/-- Obergrenze beidseitig: 15 000 ja, 15 001 nein. -/
theorem strafe_grenze : strafeZulaessig 15000 = true ∧ strafeZulaessig 15001 = false := by
  decide

/-- Sachverhalt. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Fall where
  ects : Nat
  anderer : Bool
  fuehrtPsychologin : Bool
  taeuschend : Bool

/-- Verstoß nach § 5 in Verbindung mit § 4 Abs 1 bis 3 (unbefugtes Führen) oder § 4 Abs 4. -/
def verstoss (f : Fall) : Bool :=
  (f.fuehrtPsychologin && !berechtigt f.ects f.anderer) || f.taeuschend

/-- § 4 Abs 1: 299 ECTS berechtigen nicht, 300 ECTS berechtigen (beide Nachbarwerte; Annahme: erfolgreich
absolviert, keine Abs 2 oder 3 Tatsache). -/
theorem grenze_300_ects :
    berechtigt 299 false = false ∧ berechtigt 300 false = true := by
  decide

/-- Täuschung ist verboten, auch wenn die Person berechtigt ist (§ 4 Abs 4; Ausrollen der Definition, ausgewiesen). -/
theorem taeuschend_immer_verboten (f : Fall) (h : f.taeuschend = true) :
    verstoss f = true := by
  unfold verstoss
  simp [h]

/-- Beispiel: 300 ECTS, führt den Titel, kein Verstoß. -/
example : verstoss { ects := 300, anderer := false, fuehrtPsychologin := true, taeuschend := false } = false := by
  decide

/-- Beispiel: 299 ECTS, führt den Titel, Verstoß. -/
example : verstoss { ects := 299, anderer := false, fuehrtPsychologin := true, taeuschend := false } = true := by
  decide

/-- Beispiel: 299 ECTS, aber Magister nach Abs 2 (Tatsache), führt den Titel, kein Verstoß. -/
example : verstoss { ects := 299, anderer := true, fuehrtPsychologin := true, taeuschend := false } = false := by
  decide

/-- Beispiel: nicht berechtigt, führt den Titel nicht, kein Verstoß. -/
example : verstoss { ects := 0, anderer := false, fuehrtPsychologin := false, taeuschend := false } = false := by
  decide

end AustrianLawLean.PsychG.Berechtigung
