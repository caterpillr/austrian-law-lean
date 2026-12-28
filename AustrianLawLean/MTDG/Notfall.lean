import AustrianLawLean.MTDG.Ausuebung
import AustrianLawLean.MTDG.Kompetenzen

/-!
# Notfallkompetenz und Zusammenarbeit (§§ 26, 32 Abs 3, 33 Abs 2 MTD-Gesetz 2024)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Bundesgesetz über die gehobenen medizinisch-therapeutisch-diagnostischen
Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024, Gesetzesnummer `20012653`. Dokumentnummern: § 26 (`NOR40264031`),
§ 32 (`NOR40264037`), § 33 (`NOR40264038`), § 57 (`NOR40264062`).

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 26 Abs 1 Z 2 MTD-Gesetz 2024:** „die eigenverantwortliche Durchführung lebensrettender Sofortmaßnahmen, solange und soweit eine Ärztin / ein Arzt nicht zur Verfügung steht; die unverzügliche Verständigung einer Ärztin / eines Arztes ist zu veranlassen.“
* **§ 26 Abs 2 MTD-Gesetz 2024:** „Lebensrettende Sofortmaßnahmen gemäß Abs. 1 Z 2 umfassen insbesondere“, „Herzdruckmassagen und Beatmung,“ „Durchführung der Defibrillation mit halbautomatischen Geräten oder Geräten im halbautomatischen Modus sowie“ „Verabreichung von Sauerstoff.“
* **§ 32 Abs 3 MTD-Gesetz 2024:** „Angehörige der MTD-Berufe müssen die Grenzen ihres eigenverantwortlichen Handelns erkennen.“
  „Sie sind im Rahmen der Berufsausübung verpflichtet, ärztliche Hilfe beizuziehen, insbesondere wenn“ „es der Gesundheitszustand der
  Patientin / des Patienten erfordert bzw. gefahrdrohende Zustände für die Patientin / den Patienten auftreten, die eine ärztliche
  Diagnose und Behandlung erforderlich machen, und“ „Risikofaktoren erkennbar werden oder Komplikationen auftreten, die eine ärztliche
  Abklärung erforderlich machen.“
* **§ 33 Abs 2 MTD-Gesetz 2024:** „haben im Rahmen der Sekundärprävention die behandelnde Ärztin / den behandelnden Arzt über relevante Änderungen des Zustandsbilds der Patientin/ des Patienten zu informieren oder die Patientin / den Patienten an die behandelnde Ärztin / den behandelnden Arzt weiterzuverweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die §§ 26, 32 und 33 gelten seit 1. September 2024 (§ 60 Abs 1). Funktionen mit einem Tag geben für frühere Tage `none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (Norm ‚MTD-Gesetz §2‘, Suchworte ‚MTD-Gesetz‘ und ‚MTD-Gesetz Anordnung‘; Justiz, VwGH, VfGH): zu den
Notfallregeln wurde kein Rechtssatz gefunden.

## Befunde

* **Eine Verletzung der Pflicht, Ärztinnen oder Ärzte beizuziehen, ist strafbar, die Notfall- und Informationsregeln sind es nach § 57 Abs 1 Z 4
  nicht:** § 57 Abs 1 Z 4 nennt § 32, aber weder § 26 noch § 33.
* **Steht eine Ärztin oder ein Arzt zur Verfügung, gibt § 26 Abs 1 Z 2 nichts:** Die lebensrettenden Sofortmaßnahmen gelten
  „solange und soweit“ keine Ärztin und kein Arzt zur Verfügung steht. Die Maßnahmen nach Z 1 (Erkennen und Einschätzen von
  Notfällen) stehen nicht unter diesem Vorbehalt und sind nicht modelliert.

## Annahmen

* *Lesart* zu § 32 Abs 3: ‚Insbesondere wenn‘ leitet Beispiele ein, das ‚und‘ reiht die beiden Fälle aneinander. Jede Ziffer löst die
  Pflicht für sich aus. Gegenlesart: Nur beide Ziffern zusammen bilden das Beispiel; dann wäre eine Ziffer allein offen. Trifft keine
  Ziffer zu, ist die Pflicht wegen ‚insbesondere‘ nicht ausgeschlossen (`.offen`).
* Die Liste der Sofortmaßnahmen ist mit ‚insbesondere‘ nicht abschließend; Ungenanntes ist `.offen`.

## Nicht modelliert

* @nicht-modelliert 20012653/p26/abs1/satz1-2: Einleitung: die Angehörigen verfügen über die Notfallkompetenz.
* @nicht-modelliert 20012653/p26/abs1/z1: Erkennen und Einschätzen von Notfällen und Setzen entsprechender Maßnahmen, ohne Voraussetzung.
* @nicht-modelliert 20012653/p32/abs1: Gewissenhaftigkeit ohne Schwelle.
* @nicht-modelliert 20012653/p32/abs2: Fortbildung ohne Schwelle; Stunden in `MTDG/Pflichten.lean`.
* @nicht-modelliert 20012653/p33/abs1: Zusammenarbeit ‚erforderlichenfalls‘, ohne Voraussetzung.
* § 26 Abs 1 Z 1 (Erkennen und Einschätzen von Notfällen und Setzen entsprechender Maßnahmen), § 32 Abs 1 und 2 (Gewissenhaftigkeit, Fortbildung: ohne Schwelle; die
  Fortbildungsstunden in `MTDG/Pflichten.lean`), § 33 Abs 1 (Zusammenarbeit ‚erforderlichenfalls‘).
* Pflichten aus anderen Gesetzen (etwa die allgemeine Hilfeleistungspflicht, § 95 StGB).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 26, 32 Abs 3, 33 Abs 2 MTD-Gesetz 2024 | Grenzbeispiele zum 1. September 2024; Sofortmaßnahmen mit und ohne verfügbare Ärztin oder Arzt

namespace AustrianLawLean.MTDG.Notfall

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)
open AustrianLawLean.MTDG.Kompetenzen (inkrafttreten)

/-- Maßnahmen, die in Notfällen in Betracht kommen. -/
inductive Massnahme where
  | herzdruckmassage
  | beatmung
  /-- Defibrillation; `halbautomatisch`: mit halbautomatischem Gerät oder im halbautomatischen Modus. -/
  | defibrillation (halbautomatisch : Bool)
  | sauerstoff
  /-- Eine andere Maßnahme. -/
  | andere
  deriving DecidableEq, Repr

/-- § 26 Abs 2: ausdrücklich genannt? -/
def genannteSofortmassnahme : Massnahme → Bool
  | .herzdruckmassage => true
  | .beatmung => true
  | .defibrillation h => h
  | .sauerstoff => true
  | .andere => false

/-- § 26 Abs 1 Z 2: darf die Maßnahme nach der Notfallkompetenz eigenverantwortlich (ohne Anordnung) durchgeführt werden?
`notfall`: liegt ein Notfall vor? Ohne Notfall gibt die Notfallkompetenz nichts. `lebensrettend`: ist eine nicht genannte Maßnahme im
Fall eine lebensrettende Sofortmaßnahme? Die genannten sind es im Notfall (§ 26 Abs 2, *Lesart*).
`arztVerfuegbar`: steht eine Ärztin oder ein Arzt zur Verfügung? Dann gibt Z 2 nichts („solange und soweit“); andere
Befugnisse, etwa aus einer Anordnung, sind damit nicht geprüft. `none` vor dem 1. September 2024.
@key 20012653/p26/abs1/z2
@key 20012653/p26/abs2 -/
def sofortmassnahmeErlaubt (stichtag : Datum) (notfall : Bool) (m : Massnahme) (arztVerfuegbar : Bool)
    (lebensrettend : Wertung := .offen) :
    Option Wertung :=
  abStichtag inkrafttreten stichtag
    (if !notfall || arztVerfuegbar then .nein else if genannteSofortmassnahme m then .ja else lebensrettend)

/-- § 26 Abs 1 Z 2 letzter Halbsatz: Wer eine Sofortmaßnahme durchführt, hat die unverzügliche Verständigung einer Ärztin oder eines
Arztes zu veranlassen. `none` vor dem 1. September 2024. -/
def verstaendigungZuVeranlassen (stichtag : Datum) (sofortmassnahmeDurchgefuehrt : Bool) : Option Wertung :=
  abStichtag inkrafttreten stichtag (if sofortmassnahmeDurchgefuehrt then .ja else .offen)

/-- Ausgewiesen: Steht eine Ärztin oder ein Arzt zur Verfügung, gibt § 26 Abs 1 Z 2 nichts, gleich welche Maßnahme. -/
theorem arzt_verfuegbar_nichts_aus_26_z2 (tag : Datum) (n : Bool) (m : Massnahme) (l : Wertung)
    (h : Datum.lt tag inkrafttreten = false) : sofortmassnahmeErlaubt tag n m true l = some .nein := by
  simp [sofortmassnahmeErlaubt, abStichtag, h]

/-- Ohne Notfall gibt die Notfallkompetenz nichts, auch keine genannte Maßnahme. -/
theorem ohne_notfall_nichts_aus_26_z2 (tag : Datum) (m : Massnahme) (a : Bool) (l : Wertung)
    (h : Datum.lt tag inkrafttreten = false) : sofortmassnahmeErlaubt tag false m a l = some .nein := by
  simp [sofortmassnahmeErlaubt, abStichtag, h]

/-- Ausgewiesen: Im Notfall ist eine genannte Maßnahme ohne verfügbaren Arzt erlaubt, unabhängig von der Wertung. -/
theorem genannt_ohne_arzt_ja (tag : Datum) (m : Massnahme) (l : Wertung) (h : Datum.lt tag inkrafttreten = false)
    (hm : genannteSofortmassnahme m = true) : sofortmassnahmeErlaubt tag true m false l = some .ja := by
  simp [sofortmassnahmeErlaubt, abStichtag, h, hm]

example : sofortmassnahmeErlaubt ⟨2026, 12, 28⟩ true (.defibrillation true) false = some .ja ∧
    sofortmassnahmeErlaubt ⟨2026, 12, 28⟩ true (.defibrillation false) false = some .offen ∧
    sofortmassnahmeErlaubt ⟨2026, 12, 28⟩ true .sauerstoff true = some .nein ∧
    sofortmassnahmeErlaubt ⟨2026, 12, 28⟩ true .andere false .nein = some .nein ∧
    sofortmassnahmeErlaubt ⟨2024, 8, 31⟩ true .sauerstoff false = none ∧
    sofortmassnahmeErlaubt ⟨2024, 9, 1⟩ true .sauerstoff false = some .ja ∧
    sofortmassnahmeErlaubt ⟨2026, 12, 28⟩ false .sauerstoff false = some .nein ∧
    verstaendigungZuVeranlassen ⟨2026, 12, 28⟩ true = some .ja ∧
    verstaendigungZuVeranlassen ⟨2026, 12, 28⟩ false = some .offen := by decide +kernel

example : genannteSofortmassnahme .herzdruckmassage = true ∧ genannteSofortmassnahme .beatmung = true := by decide

/-! ## § 32 Abs 3: ärztliche Hilfe beiziehen -/

/-- § 32 Abs 3: Muss ärztliche Hilfe beigezogen werden? `gefahr`: der Gesundheitszustand erfordert es oder es treten gefahrdrohende
Zustände auf, die eine ärztliche Diagnose und Behandlung erforderlich machen (Z 1); `risiko`: Risikofaktoren werden erkennbar oder
Komplikationen treten auf, die eine ärztliche Abklärung erforderlich machen (Z 2). Jede Ziffer genügt (*Lesart*, die Ziffern sind
Beispiele nach ‚insbesondere‘; nach der Gegenlesart, die beide verlangt, wäre eine allein offen). Ohne beide bleibt es `.offen`.
`none` vor dem 1. September 2024.
@key 20012653/p32/abs3 -/
def arztBeizuziehen (stichtag : Datum) (gefahr risiko : Bool) : Option Wertung :=
  abStichtag inkrafttreten stichtag (if gefahr || risiko then .ja else .offen)

/-- Jede Ziffer für sich löst die Pflicht aus; trifft keine zu, ist sie nicht ausgeschlossen. -/
theorem eine_ziffer_genuegt :
    arztBeizuziehen ⟨2026, 12, 28⟩ true false = some .ja ∧ arztBeizuziehen ⟨2026, 12, 28⟩ false true = some .ja ∧
    arztBeizuziehen ⟨2026, 12, 28⟩ false false = some .offen := by decide +kernel

example : arztBeizuziehen ⟨2026, 12, 28⟩ true true = some .ja ∧ arztBeizuziehen ⟨2024, 8, 31⟩ true true = none ∧
    arztBeizuziehen ⟨2024, 9, 1⟩ true false = some .ja := by decide +kernel

/-! ## § 33 Abs 2: Sekundärprävention -/

/-- § 33 Abs 2: Bei relevanten Änderungen des Zustandsbilds im Rahmen der Sekundärprävention genügt die Information **oder** die
Weiterverweisung an die behandelnde Ärztin oder den Arzt. `none`: der Absatz gilt nicht (keine Sekundärprävention, keine relevante
Änderung).
@key 20012653/p33/abs2 -/
def informationspflichtErfuellt (sekundaerpraevention relevanteAenderung informiert verwiesen : Bool) : Option Bool :=
  if sekundaerpraevention && relevanteAenderung then some (informiert || verwiesen) else none

example : informationspflichtErfuellt true true false true = some true ∧ informationspflichtErfuellt true true false false = some false ∧
    informationspflichtErfuellt true true true false = some true ∧ informationspflichtErfuellt false true false false = none ∧
    informationspflichtErfuellt true false true true = none := by decide

/-- Ausgewiesen: Von den drei Regeln ist nach § 57 Abs 1 Z 4 nur die Verletzung des § 32 strafbar; § 26 und § 33 nennt Z 4 nicht. -/
theorem nur_32_strafbar :
    Ausuebung.nachZ4Strafbar 32 3 = true ∧ Ausuebung.nachZ4Strafbar 26 1 = false ∧ Ausuebung.nachZ4Strafbar 33 2 = false := by
  decide

end AustrianLawLean.MTDG.Notfall
