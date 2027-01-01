import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.StmkEinfG.Elementarholz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermark, Einforstungs-Landesgesetz 1983: Teilung, Übertragung, Verwendung der Nutzungen, Abrechnung, Antrag (§§ 4, 5, 6, 8, 13)

Steiermärkisches Einforstungs-Landesgesetz 1983 (Gesetzesnummer `20000917`), Wortlaut aus dem RIS (abgerufen am 30. und 31. Dezember 2026).

Fassungen: § 4 `LST40013590` (seit 28. August 2008), § 5 `LST40013591` (seit 1. September 2007), § 6 `LST40013592` und § 8 `LST40013594`
(seit 28. August 2008), § 13 `LST40013670` (seit 16. November 2011).

Wortlaut (Auszug):

* § 4 Abs 2 Satz 3: „Von einer agrarbehördlichen Genehmigung kann abgesehen werden, wenn die von der berechtigten Liegenschaft abzutrennende
  Fläche das Ausmaß von 2000 m2 nicht übersteigt, sich nach den übereinstimmenden Erklärungen der Vertragsparteien auf der abzutretenden
  Fläche kein eingeforstetes Hauptgebäude (Wohn- und Wirtschaftsgebäude) befindet und mit der abzutretenden Fläche keine Nutzungsrechte mit
  übertragen werden.“
* § 5 Abs 1: „Vereinbarungen über rechtliche Veränderungen an den Nutzungsrechten, … bedürfen der Bewilligung der Agrarbehörde.“
* § 6 Abs 4 Satz 4: „Der Nachbezug muß, bei sonstigem Verluste, innerhalb von 30 Jahren vom Zeitpunkt der Sperre an gerechnet erfolgt
  sein.“
* § 8 Abs 3: „Vom Verpflichteten ist innerhalb von 14 Tagen nach der Abmaß der angemeldeten Menge den Berechtigten eine schriftliche
  Aufstellung der bezogenen und auf die Berechtigung angerechneten Holz- und Streumengen zukommen zu lassen.“
* § 13 Abs 1 Schlussteil: „im Falle zweier berechtigter Liegenschaften von einem der Eigentümer, im Falle von mehr als zwei berechtigten
  Liegenschaften von mindestens einem Drittel der Eigentümer dieser Liegenschaften.“

## Geltungsbeginn

Stichtage ab den oben genannten Tagen; davor `none`. Ältere Fassungen sind nicht modelliert.

## Rechtsprechung

Zu §§ 4, 6, 8 und 13 wurde nicht nach Rechtsprechung gesucht. Zu § 5: VwGH Ra 2019/07/0065 (19. Mai 2022,
ECLI:AT:VWGH:2022:RA2019070065.L07), gelesen: Ein Verzicht auf Einforstungsrechte ist eine bewilligungspflichtige Vereinbarung; die
Aufzählung in § 5 Abs 1 ist demonstrativ.

## Annahmen

* Fristen der §§ 6 Abs 4 und 8 Abs 3: Ende an freien Tagen (§ 6 Abs 4 siehe unten) und das Frühjahr 2020 wie bei den Anträgen (`GrundverkehrFrist.antragsfrist`;
  Lesart, weil beide Fristen zwischen Privaten laufen).
* § 6 Abs 4: Verlustfrist ohne angeordnete Verschiebung; zwischen rechnerischem Ende und nächstem Werktag `offen`.
* § 13: Die Fassung gilt nach den RIS-Metadaten seit 16. November 2011; § 68 Abs 2 nennt für die Novelle LGBl. Nr. 78/2001 den 16. November 2001.
  Das Modell antwortet erst ab 2011.
* § 13 Abs 1: Bei genau einer berechtigten Liegenschaft ist es ihr Eigentümer (lit b). „Mindestens ein Drittel“ ohne Rundung: dreimal die Zahl
  der Antragsteller ist mindestens die Zahl der Eigentümer.

## Befunde

* **Kleine Abtrennung:** bis 2 000 m² ohne Hauptgebäude und ohne Rechte „kann“ die Behörde auf die Genehmigung verzichten; ein Recht darauf gibt
  der Satz nicht (`abtrennungOhneGenehmigung` ist höchstens `offen`).
* **Verzicht braucht die Bewilligung** (`verzicht_ohne_bewilligung_nein`).
* **30 Jahre Nachbezug** nach einer Sperre, sonst Verlust (`nachbezug_nach_30_verloren`).
* **Ab drei berechtigten Liegenschaften mindestens ein Drittel** der Eigentümer für das Verfahren; darunter nur ein Einzelverfahren, wenn
  die übrigen Rechte nicht beeinträchtigt werden (`antrag_drei`).

## Nicht modelliert

* § 4 Abs 1 (Übertragung auf Trennstücke bei Zweckmäßigkeit: Abwägung), Abs 3 (Teilung des verpflichteten Gutes: Genehmigung und
  Übereinkommen).
* § 5 Abs 2 und 3 (Versagungsgründe und Verfügung durch Bescheid: Wertungen ohne Maßstab).
* § 6 Abs 1 bis 3 und 5, § 8 Abs 1 und 2, § 13 Abs 2 und 4 bis 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6, 8, 13 Steiermärkisches Einforstungs-Landesgesetz 1983: Abtrennung, Bewilligung, Nachbezug nach Sperre, Aufstellung, Antragsrecht | `verzicht_ohne_bewilligung_nein`, `nachbezug_nach_30_verloren`, `antrag_drei`

namespace AustrianLawLean.StmkEinfG.Bezuege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)
open AustrianLawLean.StmkEinfG.Elementarholz (stmkeinfgVerlustfrist)

def modellBeginnAbtrennung : Datum := ⟨2008, 8, 28⟩
def modellBeginnBewilligung : Datum := ⟨2007, 9, 1⟩
def modellBeginnSperre : Datum := ⟨2008, 8, 28⟩
def modellBeginnAntrag : Datum := ⟨2011, 11, 16⟩

/-- § 4 Abs 2 Satz 3: Kann die Behörde auf die Genehmigung verzichten? `nein`, wenn eine Voraussetzung fehlt; sonst `offen` („kann“).
    @key p4@LST40013590/abs2/satz3
    @nicht-modelliert p4@LST40013590/abs1: Übertragung auf Trennstücke nach Abwägung
    @nicht-modelliert p4@LST40013590/abs2/satz1-2: Verfügung in der Teilungsurkunde, Genehmigung, Grundbuch
    @nicht-modelliert p4@LST40013590/abs3: Teilung des verpflichteten Gutes -/
def abtrennungOhneGenehmigung (stichtag : Datum) (quadratmeter : Nat) (keinHauptgebaeude keineRechte : Wertung) : Option Wertung :=
  if Datum.le modellBeginnAbtrennung stichtag then
    if 2000 < quadratmeter ∨ keinHauptgebaeude = .nein ∨ keineRechte = .nein then some .nein else some .offen
  else none

theorem abtrennung_zu_gross (s : Datum) (q : Nat) (a b : Wertung) (h : 2000 < q) (hs : Datum.le modellBeginnAbtrennung s = true) :
    abtrennungOhneGenehmigung s q a b = some .nein := by
  unfold abtrennungOhneGenehmigung
  simp [hs, h]

example : abtrennungOhneGenehmigung ⟨2026, 1, 1⟩ 2001 .ja .ja = some .nein := abtrennung_zu_gross _ _ _ _ (by decide) (by decide)
example : abtrennungOhneGenehmigung ⟨2026, 1, 1⟩ 2000 .ja .ja = some .offen
    ∧ abtrennungOhneGenehmigung ⟨2026, 1, 1⟩ 2000 .nein .ja = some .nein
    ∧ abtrennungOhneGenehmigung ⟨2026, 1, 1⟩ 2000 .ja .nein = some .nein
    ∧ abtrennungOhneGenehmigung ⟨2008, 8, 28⟩ 100 .ja .ja = some .offen
    ∧ abtrennungOhneGenehmigung ⟨2008, 8, 27⟩ 100 .ja .ja = none := by decide

/-- Art der Vereinbarung. § 5 Abs 1 nennt Übertragung und Löschung als Beispiele rechtlicher Veränderungen; den Verzicht zählt der VwGH dazu. -/
inductive Vereinbarungsart where
  | uebertragung
  | loeschung
  | verzicht
  | sonstige
  deriving DecidableEq, Repr

/-- § 5 Abs 1 (mit VwGH Ra 2019/07/0065): Vereinbarungen über rechtliche Veränderungen an den Nutzungsrechten bedürfen der Bewilligung der
Agrarbehörde. `nein`: ohne Bewilligung wirkt die Vereinbarung nicht; `offen`: die Bewilligung allein entscheidet nicht (weitere
Voraussetzungen, bei `sonstige` ohne rechtliche Veränderung auch § 51). `rechtlicheVeraenderung` zählt nur bei `sonstige`.
    @key p5@LST40013591/abs1
    @nicht-modelliert p5@LST40013591/abs2: Versagungsgründe
    @nicht-modelliert p5@LST40013591/abs4: entfallen
    @nicht-modelliert p5@LST40013591/abs3: Verfügung durch Bescheid ohne Zustimmung des Verpflichteten -/
def vereinbarungWirksam (stichtag : Datum) (art : Vereinbarungsart) (rechtlicheVeraenderung bewilligt : Wertung) : Option Wertung :=
  if Datum.le modellBeginnBewilligung stichtag then
    if (art ≠ .sonstige ∨ rechtlicheVeraenderung = .ja) ∧ bewilligt = .nein then some .nein else some .offen
  else none

/-- **Rechtsprechungssatz** (VwGH 19. Mai 2022, Ra 2019/07/0065, ECLI:AT:VWGH:2022:RA2019070065.L07): Ein Verzicht ohne Bewilligung wirkt
nicht, obwohl § 5 Abs 1 ihn nicht nennt. -/
theorem verzicht_ohne_bewilligung_nein (s : Datum) (r : Wertung) (hs : Datum.le modellBeginnBewilligung s = true) :
    vereinbarungWirksam s .verzicht r .nein = some .nein := by
  unfold vereinbarungWirksam
  simp [hs]

example : vereinbarungWirksam ⟨2026, 1, 1⟩ .verzicht .offen .nein = some .nein := verzicht_ohne_bewilligung_nein _ _ (by decide)
example : vereinbarungWirksam ⟨2026, 1, 1⟩ .loeschung .offen .ja = some .offen
    ∧ vereinbarungWirksam ⟨2026, 1, 1⟩ .sonstige .nein .nein = some .offen
    ∧ vereinbarungWirksam ⟨2026, 1, 1⟩ .sonstige .ja .nein = some .nein
    ∧ vereinbarungWirksam ⟨2007, 8, 31⟩ .verzicht .ja .ja = none := by decide

/-- § 6 Abs 4 Satz 4: Ist der Nachbezug der aufgespeicherten Gebühr am Tag `tag` noch rechtzeitig? 30 Jahre ab der Sperre.
    @key p6@LST40013592/abs4/satz4
    @nicht-modelliert p6@LST40013592/abs1: Zweck der Nutzungsrechte
    @nicht-modelliert p6@LST40013592/abs2: Aufhebung entgegenstehender Urkundenbestimmungen
    @nicht-modelliert p6@LST40013592/abs3: keine Entschädigung, Erhaltungspflicht
    @nicht-modelliert p6@LST40013592/abs4/satz1-3: Aufforderung, Sperre und Zweck des Nachbezugs
    @nicht-modelliert p6@LST40013592/abs5: Entschädigung in Holz bei Bedarfsholzbezug -/
def nachbezugNachSperre (sperre tag : Datum) : Option Wertung :=
  if Datum.le modellBeginnSperre sperre then some (stmkeinfgVerlustfrist sperre (Datum.plusJahre sperre 30) tag) else none

/-- Sperre am 2. März 2021: bis 2. März 2051 rechtzeitig, am 3. März nicht mehr. Reicht die Frist über das Frühjahr 2020 (Sperre 2009), ist der
Tag danach offen. -/
theorem nachbezug_nach_30_verloren :
    nachbezugNachSperre ⟨2021, 3, 2⟩ ⟨2051, 3, 2⟩ = some .ja ∧ nachbezugNachSperre ⟨2021, 3, 2⟩ ⟨2051, 3, 3⟩ = some .nein
    ∧ nachbezugNachSperre ⟨2009, 3, 2⟩ ⟨2039, 3, 3⟩ = some .offen := by
  decide +kernel

/-- Der 4. März 2051 ist ein Samstag: am Montag danach ist offen, ob der Nachbezug noch rechtzeitig ist. -/
example : nachbezugNachSperre ⟨2021, 3, 4⟩ ⟨2051, 3, 6⟩ = some .offen := by decide +kernel

example : nachbezugNachSperre ⟨2008, 8, 27⟩ ⟨2009, 1, 1⟩ = none := by decide +kernel

/-- § 8 Abs 3: Aufstellung innerhalb von 14 Tagen nach der Abmaß.
    @key p8@LST40013594/abs3
    @nicht-modelliert p8@LST40013594/abs1: gleichmäßige Behandlung
    @nicht-modelliert p8@LST40013594/abs2: gemeinsame Anweisung -/
def aufstellungRechtzeitig (abmass tag : Datum) : Option Wertung :=
  if Datum.le modellBeginnSperre abmass then some (antragsfrist abmass (Datum.plusTage abmass 14) tag) else none

example : aufstellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧ aufstellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by
  decide +kernel

/-- § 13 Abs 1: Können die Eigentümer berechtigter Liegenschaften den Antrag stellen? `eigentuemer`: Zahl der berechtigten Liegenschaften (eine
Stimme je Liegenschaft), `antragsteller`: Zahl der Stimmen dafür. Der Eigentümer der verpflichteten Liegenschaft kann allein beantragen (lit a).
Unter der Schwelle bleibt das Einzelverfahren nach Abs 3 auf Antrag nur dieser Berechtigten möglich, wenn die Rechte der übrigen nicht
beeinträchtigt werden (`uebrigeUnbeeintraechtigt`): dann `offen`, sonst `nein`. Mehr Antragsteller als Berechtigte: `none`.
    @key p13@LST40013670/abs1
    @key p13@LST40013670/abs3
    @nicht-modelliert p13@LST40013670/abs2: Miteigentum, Agrargemeinschaft
    @nicht-modelliert p13@LST40013670/abs4: Verfahren von Amts wegen
    @nicht-modelliert p13@LST40013670/abs5: Gleichzeitige Verfahren
    @nicht-modelliert p13@LST40013670/abs6: Absehen von der Einleitung -/
def antragMoeglich (stichtag : Datum) (verpflichteter : Bool) (eigentuemer antragsteller : Nat) (uebrigeUnbeeintraechtigt : Wertung) :
    Option Wertung :=
  if Datum.le modellBeginnAntrag stichtag then
    if verpflichteter then some .ja
    else if eigentuemer < antragsteller then none
    else if antragsteller = 0 then some .nein
    else if eigentuemer ≤ 2 ∨ eigentuemer ≤ 3 * antragsteller then some .ja
    else if uebrigeUnbeeintraechtigt = .nein then some .nein else some .offen
  else none

/-- Bei sieben Liegenschaften braucht es drei Stimmen, bei sechs zwei; darunter bleibt nur das Einzelverfahren (`offen`). -/
theorem antrag_drei : antragMoeglich ⟨2026, 1, 1⟩ false 7 2 .nein = some .nein ∧ antragMoeglich ⟨2026, 1, 1⟩ false 7 2 .ja = some .offen ∧
    antragMoeglich ⟨2026, 1, 1⟩ false 7 3 .nein = some .ja ∧ antragMoeglich ⟨2026, 1, 1⟩ false 6 2 .nein = some .ja ∧
    antragMoeglich ⟨2026, 1, 1⟩ false 2 1 .nein = some .ja ∧ antragMoeglich ⟨2026, 1, 1⟩ true 7 0 .nein = some .ja ∧
    antragMoeglich ⟨2026, 1, 1⟩ false 7 0 .ja = some .nein := by
  decide

example : antragMoeglich ⟨2011, 11, 15⟩ false 1 1 .ja = none := by decide

end AustrianLawLean.StmkEinfG.Bezuege
