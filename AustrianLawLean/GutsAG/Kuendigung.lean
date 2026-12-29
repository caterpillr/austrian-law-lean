import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gutsangestelltengesetz: Kündigungsfristen, Kündigung nach fünf Jahren, Freizeit (§ 17 Abs 2 bis 4, § 18, § 20 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gutsangestelltengesetz (Gesetzesnummer `10008073`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 17 `NOR40198612` (seit 1. 1. 2018; § 42 Abs 15: anzuwenden auf Beendigungen, die nach dem 31. 12. 2017
ausgesprochen werden; die Vorfassung vom 1. 1. 1994 bis 31. 12. 2017 ist nicht gelesen), § 18 `NOR12092521`
(seit 1. 11. 1923), § 20 `NOR40210103` (seit 23. 12. 2018; die Vorfassung bis 22. 12. 2018 ist nicht gelesen).

Zitate (Wortlaut der Fassung):
* **§ 17 Abs 2 Satz 1 und 2:** „Mangels einer für den Dienstnehmer günstigeren Vereinbarung kann der Dienstgeber das Dienstverhältnis mit
  Ablauf eines jeden Kalendervierteljahres durch vorgängige Kündigung lösen. Die Kündigungsfrist beträgt sechs Wochen und erhöht sich
  nach dem vollendeten zweiten Dienstjahr auf zwei Monate, nach dem vollendeten fünften Dienstjahr auf drei, nach dem vollendeten
  fünfzehnten Dienstjahr auf vier, nach dem vollendeten fünfundzwanzigsten Dienstjahr auf fünf Monate.“
* **§ 17 Abs 4 Satz 1 und 2:** „kann der Dienstnehmer das Dienstverhältnis mit dem letzten Tage eines Kalendermonats unter Einhaltung einer
  einmonatigen Kündigungsfrist lösen. Diese Kündigungsfrist kann durch Vereinbarung bis zu einem halben Jahr ausgedehnt werden“.
* **§ 18:** „Ein für die Lebenszeit einer Person oder für länger als fünf Jahre vereinbartes Dienstverhältnis kann von dem Dienstnehmer
  nach Ablauf von fünf Jahren unter Einhaltung einer Kündigungsfrist von sechs Monaten gekündigt werden.“

Annahmen: Das Dienstverhältnis ist unbefristet (§ 17 Abs 1) und es gibt keine für den Dienstnehmer günstigere Vereinbarung
(§ 17 Abs 2 erster Satz, Abs 4). Die Dauer des Dienstverhältnisses ist in vollen Monaten eingegeben (24 Monate sind das zweite Dienstjahr, 60 das fünfte usw.). Die
Länge der Frist ist gerechnet; ihr Ende (Kalendervierteljahr, Monatsende) ist nicht gerechnet: Das gehört zur Datumsrechnung, die hier
nicht eingegeben wird.

## Rechtsprechung

Abfrage im RIS (29. 12. 2026): OGH-Wortsuche „Gutsangestelltengesetz“ 19 Treffer (zwei Rechtssätze aus 1955 und 1961, Entscheidungen 1947 bis 2020); Normsuche OGH: § 8 ein Treffer (2 Ob 805/50), § 17 ein Treffer (4 Ob 35/50), § 18, § 20, § 22 und § 41 je 0. Diese Norm-Treffer und die Rechtssätze sind nicht gelesen. In den gespeicherten Volltexten der Wortsuche wurde nur nach Stellen zu den modellierten Paragraphen gesucht (einschlägig 8 ObA 31/08d zur Übertrittsvereinbarung und 9 ObA 68/07a zu § 22). Die Lesarten sind eigene Lesarten.
## Geltungsbeginn

§ 17 Abs 1 (die Einleitung, auf die sich Abs 2 bis 5 beziehen) ist in der Fassung vom 1. 1. 2018 gültig für Beendigungen, die nach dem
31. 12. 2017 ausgesprochen werden. `dienstgeberFrist` gibt für eine Kündigung davor `none`.

## Nicht modelliert

* § 17 Abs 2 Satz 1 (Ende zum Kalendervierteljahr) und Abs 4 (Ende zum letzten Tag eines Kalendermonats): Datumsrechnung, siehe oben.
* § 17 Abs 3 (Vereinbarung über das Ende am 15. oder am letzten Tag des Monats; keine kürzere Dienstgeberfrist als das Gesetz vorsieht):
  Der Vergleich zweier Fristen mit verschiedenen Einheiten (Wochen gegen Monate) ist nicht festgelegt.
* § 17 Abs 4 zweiter Satz (Frist des Dienstgebers nicht kürzer als die des Dienstnehmers): der Vergleich ist eine Eingabe
  (`dienstnehmerVereinbarungZulaessig`).
* § 17 Abs 1 erster Satz und Abs 2 erster Satz (befristete Dienstverhältnisse, günstigere Vereinbarung): Annahme, siehe oben.
* § 17 Abs 5 (befristetes Dienstverhältnis zur Deckung eines vorübergehenden Bedarfs, erster Monat, eine Woche): nicht modelliert; die
  Voraussetzung ‚vorübergehender Bedarf‘ ist eine Wertung.
* § 16 Abs 2 (Dienstverhältnis auf Probe, höchstens ein Monat): ein Rechtssatz des VwGH (2000/08/0180) beschreibt den Probedienst, die Regel selbst ist nicht modelliert.
* § 19 (Kündigung nur schriftlich, sonst unwirksam): Formvorschrift, die beim Einzelfall zu prüfen ist.
* § 20 Abs 3 (abweichende Regelungen durch Kollektivvertrag): nicht eingegeben. Ob die Bescheinigung nach Abs 2 ausgestellt wurde, ist eine Eingabe.
* § 21 (Dienstwohnung bis zum Ende der Frist) und § 23 (Tod des Dienstnehmers, Räumungsfristen): Wohnung als Entgelt, nicht gerechnet.
* § 22 (Abfertigung): siehe `GutsAG/Abfertigung.lean`.

## Befunde

* **Die Dauer der Dienstgeberfrist steigt bei vollendeten Dienstjahren, also bei vollen Monaten (`dienstgeberFrist`):** 23 Monate
  sind sechs Wochen, 24 Monate zwei Monate. 59 Monate zwei Monate, 60 drei. Für die Länge gilt ‚vollendet‘: ein halbes Dienstjahr
  verlängert nichts.
* **Die Frist des Dienstnehmers lässt sich auf höchstens sechs Monate ausdehnen (`dienstnehmerVereinbarungZulaessig`):** Ein Monat ist
  die gesetzliche Frist; die Frist des Dienstgebers darf dabei nicht kürzer sein als die vereinbarte.
* **Kündigung nach fünf Jahren nur bei Lebenszeit oder längerer Vereinbarung (`fuenfJahresRecht`):** Ein Vertrag von genau fünf Jahren
  gehört nicht dazu; `none` bedeutet, dass dieser Paragraph hier kein Recht gibt, nicht „nein“ für eine Kündigung nach anderen Regeln.
* **Die Freizeit ist ein Fünftel, aufgerundet auf die Minute (`freizeitMinuten`):** Bei einer Woche von 40 Stunden (2400 Minuten) sind es
  480 Minuten, bei 2401 Minuten 481.
-/

-- Modultabelle: § 17 Abs 2, 4, § 18, § 20 Abs 1 GutsAG | `dienstgeberFrist`, `dienstnehmerVereinbarungZulaessig`, `fuenfJahresRecht`, `freizeitMinuten`

namespace AustrianLawLean.GutsAG.Kuendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Kündigungsfrist, in Wochen oder in Monaten. -/
inductive Frist where
  /-- Eine Anzahl von Wochen. -/
  | wochen (n : Nat)
  /-- Eine Anzahl von Monaten. -/
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Kündigungsfrist des Dienstgebers (§ 17 Abs 2 Satz 2) nach den vollendeten Monaten des Dienstverhältnisses: sechs Wochen,
ab 24 Monaten zwei, ab 60 drei, ab 180 vier, ab 300 fünf Monate. `none` für Kündigungen, die vor dem 1. 1. 2018 ausgesprochen
werden (§ 42 Abs 15). -/
def dienstgeberFrist (stichtag : Datum) (dauerMonate : Nat) : Option Frist :=
  if Datum.le stichtag ⟨2017, 12, 31⟩ = true then none
  else if 300 ≤ dauerMonate then some (.monate 5)
  else if 180 ≤ dauerMonate then some (.monate 4)
  else if 60 ≤ dauerMonate then some (.monate 3)
  else if 24 ≤ dauerMonate then some (.monate 2)
  else some (.wochen 6)

/-- Vereinbarte Kündigungsfrist des Dienstnehmers (§ 17 Abs 4 Satz 2): die gesetzliche Frist von einem Monat kann bis zu einem
halben Jahr ausgedehnt werden, doch darf die vom Dienstgeber einzuhaltende Frist nicht kürzer sein. Über sechs Monate `nein`; sonst
entscheidet `dienstgeberNichtKuerzer` (Eingabe, weil Wochen- und Monatsfristen hier nicht verglichen werden). Eine kürzere Frist ist
für den Dienstnehmer günstiger (§ 17 Abs 4 Satz 1: „günstigeren Vereinbarung“); ihre Länge ist nicht gerechnet. -/
def dienstnehmerVereinbarungZulaessig (monate : Nat) (dienstgeberNichtKuerzer : Wertung) : Wertung :=
  if decide (6 < monate) then .nein else dienstgeberNichtKuerzer

/-- Kündigung des Dienstnehmers nach Ablauf von fünf Jahren (§ 18): nur bei einem Vertrag für die Lebenszeit oder für länger als fünf
Jahre (`lebenszeitOderLaenger`, Pflichtfeld) und erst, wenn mindestens 60 Monate verstrichen sind (`bisherMonate`); dann sechs Monate
Frist. `none` heißt: dieser Paragraph gibt hier kein Recht. -/
def fuenfJahresRecht (lebenszeitOderLaenger : Bool) (bisherMonate : Nat) : Option Frist :=
  if lebenszeitOderLaenger && decide (60 ≤ bisherMonate) then some (.monate 6) else none

/-- Freizeit während der Kündigungsfrist (§ 20 Abs 1 und 2): ein Fünftel der regelmäßigen wöchentlichen Arbeitszeit, in Minuten, auf die
nächste ganze Minute aufgerundet. Nur bei Kündigung durch den Dienstgeber (`kuendigungDurchDienstgeber`) und auf Verlangen (`verlangt`);
nicht bei einem Pensionsanspruch mit Bescheinigung der vorläufigen Krankenversicherung (`pensionMitBescheinigung`, Abs 2). Sonst `none`.
Ein abweichender Kollektivvertrag (Abs 3) ist nicht eingegeben. -/
def freizeitMinuten (kuendigungDurchDienstgeber verlangt pensionMitBescheinigung : Bool) (wochenMinuten : Nat) : Option Nat :=
  if kuendigungDurchDienstgeber = false || verlangt = false || pensionMitBescheinigung = true then none
  else some ((wochenMinuten + 4) / 5)

/-! ## Beispiele an den Grenzen -/

example : dienstgeberFrist ⟨2024, 5, 1⟩ 23 = some (.wochen 6) := by decide
example : dienstgeberFrist ⟨2024, 5, 1⟩ 24 = some (.monate 2) := by decide
example : dienstgeberFrist ⟨2024, 5, 1⟩ 59 = some (.monate 2) := by decide
example : dienstgeberFrist ⟨2024, 5, 1⟩ 60 = some (.monate 3) := by decide
example : dienstgeberFrist ⟨2024, 5, 1⟩ 300 = some (.monate 5) := by decide
/-- Kündigung am 31. 12. 2017 ist nach der Vorfassung zu beurteilen (`none`). -/
example : dienstgeberFrist ⟨2017, 12, 31⟩ 24 = none := by decide

example : dienstnehmerVereinbarungZulaessig 0 .ja = .ja := by decide
example : dienstnehmerVereinbarungZulaessig 1 .ja = .ja := by decide
example : dienstnehmerVereinbarungZulaessig 6 .ja = .ja := by decide
example : dienstnehmerVereinbarungZulaessig 6 .nein = .nein ∧ dienstnehmerVereinbarungZulaessig 6 .offen = .offen := by decide
example : dienstnehmerVereinbarungZulaessig 7 .ja = .nein := by decide

example : fuenfJahresRecht true 59 = none := by decide
example : fuenfJahresRecht true 60 = some (.monate 6) := by decide
example : fuenfJahresRecht false 120 = none := by decide

example : freizeitMinuten true true false 2400 = some 480 := by decide
example : freizeitMinuten true true false 2401 = some 481 := by decide
example : freizeitMinuten false true false 2400 = none ∧ freizeitMinuten true false false 2400 = none ∧
    freizeitMinuten true true true 2400 = none := by decide

/-- Die Freizeit ist mindestens ein Fünftel der Wochenarbeitszeit und höchstens eine Minute mehr. -/
theorem gutsangestellte_freizeit_fuenftel (m f : Nat) (h : freizeitMinuten true true false m = some f) :
    m ≤ 5 * f ∧ 5 * f < m + 5 := by
  have : f = (m + 4) / 5 := by simpa [freizeitMinuten] using h.symm
  omega

/-! ## Grenzen (Mutationsprüfung) -/

example : dienstgeberFrist ⟨2018, 1, 1⟩ 24 = some (.monate 2) := by decide
example : dienstgeberFrist ⟨2024, 5, 1⟩ 179 = some (.monate 3) ∧ dienstgeberFrist ⟨2024, 5, 1⟩ 180 = some (.monate 4) ∧
    dienstgeberFrist ⟨2024, 5, 1⟩ 299 = some (.monate 4) := by decide

end AustrianLawLean.GutsAG.Kuendigung
