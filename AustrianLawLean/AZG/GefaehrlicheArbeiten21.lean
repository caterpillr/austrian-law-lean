import AustrianLawLean.Grundlagen.Wertung

/-!
# Gefährliche Arbeiten, heiße Öfen und Ausnahmeverordnungen (§§ 21, 22, 23 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 21 (`NOR12095940`), § 22
(`NOR12095941`), § 23 (`NOR40188874`). Gerechnet wird die geltende Fassung.

Zitate:
* **§ 21 AZG:**
  * § 21 Satz 1: „Für Arbeitnehmer, die bei Arbeiten beschäftigt werden, die mit einer besonderen Gefährdung der Gesundheit verbunden sind, kann durch Verordnung eine kürzere als die nach § 3 zulässige Dauer der Arbeitszeit oder die Einhaltung längerer Ruhepausen oder Ruhezeiten als in den §§ 11 und 12 vorgesehen, angeordnet werden.“
  * § 21 Satz 2: „Insoweit Ruhepausen über das im § 11 Abs. 1 vorgesehene Ausmaß hinausgehen, gelten sie als Arbeitszeit.“
* **§ 22 AZG:**
  * § 22 Abs 1 Satz 1: „Bei Reparaturarbeiten (Zustellungen), die in Eisen- oder Stahlhüttenbetrieben in heißen Siemens-Martin-Öfen, heißen Schmelz-, Glüh-, Aufheiz- oder Brennöfen sowie in heißen Konvertern oder in Kokereien in heißen Kokereiöfen vorgenommen werden, darf die Wochenarbeitszeit vierzig Stunden nicht überschreiten.“
  * § 22 Abs 1 Satz 2: „Wird die Arbeitszeit an einzelnen Werktagen regelmäßig verkürzt, so darf sie an den übrigen Tagen der Woche acht Stunden nicht überschreiten.“
  * § 22 Abs 2 Satz 1: „Nimmt die Beschäftigung mit den im Abs. 1 genannten Arbeiten nicht eine volle Woche in Anspruch, so sind Arbeitszeiten in den im Abs. 1 angeführten heißen Öfen oder heißen Konvertern mit einem Zuschlag von 7,5 v. H. zu bewerten.“
  * § 22 Abs 2 Satz 2: „Eine Arbeitsstunde ist daher mit 64½ Minuten in Anschlag zu bringen, jedoch darf die nach § 3 zulässige Dauer der Wochenarbeitszeit nicht überschritten werden.“
  * § 22 Abs 3: „Als heiße Öfen oder heiße Konverter im Sinne der Abs. 1 und 2 gelten solche, bei denen die Innentemperatur mehr als 30° C beträgt.“
  * § 22 Abs 4: „Die Bestimmungen der Abs. 1 und 2 gelten auch für Reparaturarbeiten (Zustellungen) in Hochöfen, soweit mit Kohlenstoffsteinen gearbeitet wird.“
  * § 22 Abs 5: „Bei Einführung einer Wochenarbeitszeit von zweiundvierzig Stunden tritt an Stelle des im Abs. 2 genannten Zuschlages von 7,5 v. H. ein solcher von 5 v. H. Eine Arbeitsstunde ist daher dann mit 63 Minuten in Anschlag zu bringen.“
* **§ 23 AZG:**
  * § 23: „Wenn es das öffentliche Interesse infolge besonders schwerwiegender Umstände erfordert, können durch Verordnung für einzelne Arten oder Gruppen von Betrieben Ausnahmen von den Bestimmungen der §§ 3, 4, 9, 11, 12, 12a Abs. 4 bis 6, 13b bis 15e, 16, 18, 18a, 18b Abs. 1 und 3 bis 6, 18c Abs. 1, 18d, 18e sowie 18g bis 18i zugelassen oder abweichende Regelungen hinsichtlich der Dauer der Ruhepausen getroffen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: Justiz unter den Normen ‚AZG §21‘, ‚AZG §22‘ und ‚AZG §23‘ (je 0 Treffer). Andere Zitierweisen, VwGH
und VfGH wurden nicht abgefragt.

**Verordnungen:** Im Bundesrecht (RIS, Fassung 27. Dezember 2026) fand die Suche nach ‚§ 21 des Arbeitszeitgesetzes‘ die Druckluft- und
Taucherarbeiten-Verordnung (BGBl. Nr. 501/1973, § 0: ‚hinsichtlich des § 26 auch auf Grund des § 21 des Arbeitszeitgesetzes‘); ihre
Bestimmungen sind hier nicht gerechnet. Die Suchen ‚§ 21 Arbeitszeitgesetz‘, ‚§ 23 des Arbeitszeitgesetzes‘ und
‚Arbeitszeitverordnung‘ ergaben keine weiteren Treffer; damit ist nicht gesagt, dass es keine Verordnung gibt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 22 Abs 5 spricht von der ‚Einführung einer Wochenarbeitszeit von zweiundvierzig Stunden‘, § 22 Abs 1 und § 3 nennen vierzig Stunden.
  Ob Abs 5 noch einen Anwendungsfall hat, wird nicht entschieden; `AZG.GefaehrlicheArbeiten21.bewertet` nimmt ihn als Eingabe.
* § 22 Abs 4 lässt die Abs 1 und 2 für Reparaturarbeiten in Hochöfen mit Kohlenstoffsteinen gelten, ohne ‚heiß‘ zu sagen; Abs 3
  erklärt nur, was heiße Öfen und Konverter sind. Ob das Erfordernis über 30 °C mitgeht, ist offen;
  `AZG.GefaehrlicheArbeiten21.erfasst` antwortet unter 30 °C beim Hochofen `offen`.

**Befunde:**

* Kein voller Wochendienst im heißen Ofen: eine Stunde zählt wie 64½ Minuten (`azg_hitze_zuschlag`).

**Annahmen:**

* Zeiten in Minuten; der Zuschlag in Tausendstelminuten, ohne Rundung.
* ‚Das im § 11 Abs. 1 vorgesehene Ausmaß‘ der Ruhepause ist eine halbe Stunde.

## Nicht modelliert

* @nicht-modelliert p21/t1/satz1: Verordnungsermächtigung (Ermessen); Inhalt der Verordnungen ist nicht gerechnet.
* @nicht-modelliert p23/t1: Verordnungsermächtigung bei öffentlichem Interesse (Ermessen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21 bis 23 AZG | `azg_hitze_zuschlag`, `azg_hitze_grenzen`, `azg_gefahr_pause`

set_option autoImplicit false

namespace AustrianLawLean.AZG.GefaehrlicheArbeiten21

open Grundlagen.Wertung (Wertung)

/-- § 21 Satz 2: Von einer verordneten längeren Ruhepause gilt der Teil über der halben Stunde des § 11 Abs 1 als Arbeitszeit (Minuten).
    @key p21/t1/satz2 -/
def pauseAlsArbeitszeit (verordneteMinuten : Nat) : Nat := verordneteMinuten - 30

/-- Ofen im Sinn des § 22 Abs 1 und 4. -/
inductive Ofen where
  /-- Siemens-Martin-, Schmelz-, Glüh-, Aufheiz- oder Brennofen oder Konverter in einem Eisen- oder Stahlhüttenbetrieb. -/
  | huettenofen
  /-- Kokereiofen in einer Kokerei. -/
  | kokereiofen
  /-- Hochofen (Abs 4: nur soweit mit Kohlenstoffsteinen gearbeitet wird). -/
  | hochofen (kohlenstoffsteine : Bool)
  | anderer
  deriving DecidableEq, Repr

/-- § 22 Abs 3: heiß, wenn innen mehr als 30 °C (`zehntelGrad` in Zehntelgrad).
    @key p22/abs3 -/
def heiss (zehntelGrad : Nat) : Bool := decide (300 < zehntelGrad)

/-- § 22 Abs 1, 3, 4: Fällt eine Reparaturarbeit (Zustellung) in diesem Ofen unter § 22? Beim Hochofen mit Kohlenstoffsteinen ohne mehr
    als 30 °C ist das offen (Wortlautfrage im Dateikopf).
    @key p22/abs4 -/
def erfasst (o : Ofen) (zehntelGrad : Nat) (reparatur : Bool) : Wertung :=
  if !reparatur then .nein
  else match o with
    | .huettenofen | .kokereiofen => .ofBool (heiss zehntelGrad)
    | .hochofen k => if !k then .nein else if heiss zehntelGrad then .ja else .offen
    | .anderer => .nein

/-- § 22 Abs 1: Nimmt die Beschäftigung eine volle Woche in Anspruch, darf die Wochenarbeitszeit 40 Stunden nicht überschreiten; wird an
    einzelnen Werktagen regelmäßig verkürzt, dürfen die übrigen Tage acht Stunden nicht überschreiten (Minuten).
    @key p22/abs1/satz1
    @key p22/abs1/satz2 -/
def volleWocheOk (wocheMinuten : Nat) (tageRegelmaessigVerkuerzt : Bool) (uebrigeTage : List Nat) : Bool :=
  decide (wocheMinuten ≤ 40 * 60) && (!tageRegelmaessigVerkuerzt || uebrigeTage.all (fun m => decide (m ≤ 8 * 60)))

/-- § 22 Abs 2 und 5: Angerechnete Zeit in Tausendstelminuten, wenn die Arbeit nicht die volle Woche dauert: 7,5 v. H. Zuschlag (64½ Minuten
    je Stunde), bei 42-Stunden-Woche 5 v. H. (63 Minuten).
    @key p22/abs2/satz1
    @key p22/abs5 -/
def bewertet (minutenImOfen : Nat) (wochenarbeitszeit42 : Bool) : Nat :=
  minutenImOfen * (if wochenarbeitszeit42 then 1050 else 1075)

/-- § 22 Abs 2 Satz 2: Die nach § 3 zulässige Wochenarbeitszeit (40, bei Abs 5 42 Stunden) darf mit dem Zuschlag nicht überschritten werden.
    `sonstigeMinuten`: Arbeit außerhalb der heißen Öfen.
    @key p22/abs2/satz2 -/
def nichtVolleWocheOk (minutenImOfen sonstigeMinuten : Nat) (wochenarbeitszeit42 : Bool) : Bool :=
  decide (bewertet minutenImOfen wochenarbeitszeit42 + sonstigeMinuten * 1000 ≤ (if wochenarbeitszeit42 then 42 else 40) * 60 * 1000)

/-- Zuschlag: 60 Minuten zählen wie 64½ (63 bei 42-Stunden-Woche). -/
theorem azg_hitze_zuschlag :
    bewertet 60 false = 64500 ∧ bewertet 60 true = 63000 ∧ bewertet 1 false = 1075 ∧ bewertet 0 false = 0 := by decide

/-- Grenzen: 30 °C sind nicht heiß; 40 Stunden; mit Zuschlag nicht über 40 Stunden. -/
theorem azg_hitze_grenzen :
    heiss 300 = false ∧ heiss 301 = true ∧
    erfasst .huettenofen 301 true = .ja ∧ erfasst .kokereiofen 301 true = .ja ∧ erfasst (.hochofen true) 301 true = .ja ∧
    erfasst (.hochofen false) 301 true = .nein ∧ erfasst .anderer 301 true = .nein ∧ erfasst .huettenofen 301 false = .nein ∧
    erfasst .huettenofen 300 true = .nein ∧ erfasst .kokereiofen 300 true = .nein ∧ erfasst (.hochofen true) 300 true = .offen ∧
    erfasst (.hochofen true) 250 false = .nein ∧ erfasst (.hochofen false) 250 true = .nein ∧
    volleWocheOk 2400 false [] = true ∧ volleWocheOk 2401 false [] = false ∧ volleWocheOk 2400 true [480] = true ∧
    volleWocheOk 2400 true [481] = false ∧ volleWocheOk 2400 false [481] = true ∧
    nichtVolleWocheOk 1600 680 false = true ∧ nichtVolleWocheOk 1600 681 false = false ∧
    nichtVolleWocheOk 1000 1320 false = true ∧ nichtVolleWocheOk 1000 1325 false = true ∧ nichtVolleWocheOk 1000 1326 false = false ∧
    nichtVolleWocheOk 2400 0 true = true ∧ nichtVolleWocheOk 2401 0 true = false := by decide +kernel

/-- Ruhepause über einer halben Stunde ist Arbeitszeit. -/
theorem azg_gefahr_pause : pauseAlsArbeitszeit 45 = 15 ∧ pauseAlsArbeitszeit 30 = 0 ∧ pauseAlsArbeitszeit 20 = 0 := by decide

end AustrianLawLean.AZG.GefaehrlicheArbeiten21
