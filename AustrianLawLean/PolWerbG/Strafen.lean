/-!
# Politische-Werbung-Gesetz: Strafrahmen, Zeitpunkt des Inkrafttretens und Zuschüsse (§§ 6, 8, 11 PolWerbG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 20013159), CC BY 4.0. Dokumentnummern der zitierten
Bestimmungen: § 6 (`NOR40277390`), § 8 (`NOR40277392`), § 11 (`NOR40277395`). Das Gesetz führt die Verordnung (EU) 2024/900
durch; deren Pflichten selbst sind nicht formalisiert (siehe Nicht modelliert). Die Verordnung wird nur über das Gesetz zitiert.

Zitate (Wortlaut der geltenden Fassung, gekürzt mit „[…]“):

* **§ 6 Abs 1 PolWerbG (Anbieter, Schluss):** „[…] begeht eine Verwaltungsübertretung und ist bei fahrlässiger Begehung mit einer
  Geldstrafe bis zu 20 000 Euro, bei vorsätzlicher Begehung mit einer Geldstrafe bis zu 50 000 Euro zu bestrafen.“
* **§ 6 Abs 2 PolWerbG (Sponsor, Schluss):** „[…] begeht eine Verwaltungsübertretung und ist bei fahrlässiger Begehung mit einer
  Geldstrafe bis zu 50 000 Euro, bei vorsätzlicher Begehung mit einer Geldstrafe bis zu 100 000 Euro zu bestrafen.“
* **§ 6 Abs 5 PolWerbG (Anbieter, Z 1 und 2):** „[…] begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu
  100 000 Euro zu bestrafen.“
* **§ 6 Abs 6 PolWerbG (Herausgeber, Schluss):** „[…] begeht eine Verwaltungsübertretung und ist in den Fällen nach Z 1 mit einer
  Geldstrafe bis zu 100 000 Euro, in den Fällen der Z 2 und 3 mit einer Geldstrafe bis zu 500 000 Euro zu bestrafen.“
* **§ 6 Abs 8 PolWerbG:** „Die nach dieser Bestimmung verhängten Geldstrafen fließen dem Bund zu. Insgesamt ist der RTR-GmbH jährlich
  ein Drittel der Summe der verhängten Geldstrafen als finanzieller Beitrag zur Erfüllung der in diesem Bundesgesetz vorgesehenen
  Aufgaben zu überweisen.“
* **§ 8 Abs 1 PolWerbG:** „[…] Der KommAustria sind für die Gewährung von Zuschüssen an Einrichtungen der Selbstkontrolle […]
  vom Bund jährlich per 31. Jänner 25 000 Euro zu überweisen.“
* **§ 8 Abs 4 PolWerbG:** „Die Einrichtungen der Selbstkontrolle berichten der KommAustria jährlich bis 31. März des Folgejahres
  über die Wirksamkeit der Regelungen der Verhaltensrichtlinien […]“
* **§ 11 Abs 1 PolWerbG:** „Die §§ 1 bis 5 und 7 bis 10 Abs. 1 samt Überschriften treten mit 1. Mai 2026 in Kraft. § 6 samt
  Überschrift tritt mit 15. Mai 2026 in Kraft und findet auf Sachverhalte Anwendung, die sich nach dem 31. Mai 2026 ereignen.“

Rechtsprechung: Die Abfrage nach dem Titel „Politische-Werbung-Gesetz“ (Vwgh, Lvwg, Vfgh; 29. Dezember 2026) ergab keine
Rechtssätze. Justiz und Entscheidungstexte sind nicht abgefragt.

## Geltungsbeginn

Das Gesetz gilt in der Fassung vom 29. Dezember 2026 seit 1. Mai 2026 (§ 6 seit 15. Mai 2026, nur für Sachverhalte nach dem
31. Mai 2026). Vor diesen Daten gibt es für die hier gerechneten Bestimmungen keine Fassung; das Modell verlangt deshalb keinen
Stichtag außer dem Ereignisdatum des § 6.

## Befunde

* `vorsatz_nie_niedriger`: Bei jeder Gruppe, die nach Vorsatz und Fahrlässigkeit unterscheidet, ist die Höchststrafe bei
  Vorsatz mindestens so hoch wie bei Fahrlässigkeit. Die Gruppen des § 6 Abs 5 und 6 kennen die Unterscheidung nicht.
* `plattform_fuenffach`: Die Höchststrafe für sehr große Plattformen (§ 6 Abs 6 Z 2 und 3) ist fünfmal so hoch wie für
  den Herausgeber nach Z 1; die Beträge sind Grenzen („bis zu“), keine festen Strafen.
* `rtr_drittel`: Der Beitrag an die RTR-GmbH ist ein Drittel der verhängten Summe (fester Anteil). Die Abrundung auf volle Euro
  ist eine Lesart; der Text sagt dazu nichts. Der Satz `rtr_drittel` beweist nur, dass der Beitrag höchstens ein Drittel ist.
* `zeitpunkt_6_grenzen`: § 6 gilt nur für Sachverhalte, die sich nach dem 31. Mai 2026 ereignen. Ein Ereignis am 31. Mai 2026
  fällt nicht darunter, auch wenn die Vorschrift am 15. Mai in Kraft getreten ist. Ob ein späterer Verstoß (Archiv, Aufbewahrung)
  an einer früher erschienenen Anzeige ein eigenes Ereignis ist, ist nicht geregelt und nicht gerechnet.

## Nicht modelliert

* Die Pflichten der Verordnung (EU) 2024/900 (Art 5 bis 21: Kennzeichnung, Transparenzbekanntmachung, Meldeverfahren,
  Targeting-Verbote): nur die Verweise der Strafnormen. Ob eine Anzeige diese Pflichten verletzt, ist nicht geprüft.
* § 2 (Zuständigkeit KommAustria, RTR-GmbH), § 3 (Behördenkooperation), § 4 (Datenverarbeitung und Speicherdauer: sieben Jahre
  nach der letzten Verarbeitung), § 5 (Berichterstattung), § 7 (Verfahren der Datenschutzbehörde): Organisation oder Datenschutz,
  keine Rechenregel für den Alltag.
* § 6 Abs 7 (Bemessung der Geldstrafe nach Art 25 der Verordnung): Ermessen, nicht gerechnet. Die Höchstbeträge sind Grenzen, nicht
  Regelbeträge.
* § 6 Abs 1 bis 6: Die Frage, ob eine konkrete Handlung einen Tatbestand erfüllt, ist eine Tatfrage (Eingabe) und keine Rechenregel.
  Die Funktionen rechnen nur den Strafrahmen zu einer gegebenen Gruppe und Vorsatzform.
* § 6 Abs 8 Satz 2 wird als Teilbetrag gerechnet; ob die Summe der Geldstrafen eines Jahres schon feststeht, ist eine Tatsache.
* § 8 Abs 1 (jährlicher Zuschuss des Bundes von 25 000 Euro an die KommAustria, für die Einrichtungen der Selbstkontrolle): eine
  feste Zahl ohne Rechenschritt, im Modell nicht als Konstante geführt.
* § 8 Abs 2 und 3 (Verhaltensrichtlinien und Anerkennung der Selbstkontrolle): Wertung und Verwaltung.
-/
-- Modultabelle: §§ 6, 8 und 11 PolWerbG | `vorsatz_nie_niedriger`, `plattform_fuenffach`, `rtr_drittel`, `zeitpunkt_6_grenzen`, `inkraft_grenzen`

namespace AustrianLawLean.PolWerbG.Strafen

/-- Die Gruppen von Täterinnen und Tätern des § 6, nach dem Absatz, in dem ihr Verstoß steht. -/
inductive Taeter where
  /-- § 6 Abs 1: Anbieter politischer Werbedienstleistungen (Verstöße gegen die Verordnung). -/
  | anbieterAbs1
  /-- § 6 Abs 2: Sponsor. -/
  | sponsorAbs2
  /-- § 6 Abs 3: Herausgeber politischer Werbung (Transparenzbekanntmachung, Meldeverfahren). -/
  | herausgeberAbs3
  /-- § 6 Abs 4: Verantwortlicher nach Art 3 Z 14 der Verordnung (kostenlose Informationen). -/
  | verantwortlichAbs4
  /-- § 6 Abs 5: Anbieter, der für eine nicht genannte Person oder mit verbotenen Vertragsbedingungen arbeitet. -/
  | anbieterAbs5
  /-- § 6 Abs 6 Z 1: Herausgeber, der eine unrichtige Anzeige weiter bereitstellt. -/
  | herausgeberAbs6Z1
  /-- § 6 Abs 6 Z 2 und 3: sehr große Online-Plattform oder Suchmaschine (Archiv, Meldeverfahren). -/
  | plattformAbs6Z23
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Euro (§ 6). `vorsaetzlich` wirkt nur dort, wo der Text zwischen Vorsatz und Fahrlässigkeit
unterscheidet (Abs 1, 2, 3, 4); bei Abs 5, 6 Z 1 und Z 2/3 gibt es nur einen Höchstbetrag. -/
def hoechstbetragEuro (t : Taeter) (vorsaetzlich : Bool) : Nat :=
  match t with
  | Taeter.anbieterAbs1 => if vorsaetzlich then 50000 else 20000
  | Taeter.herausgeberAbs3 => if vorsaetzlich then 50000 else 20000
  | Taeter.verantwortlichAbs4 => if vorsaetzlich then 50000 else 20000
  | Taeter.sponsorAbs2 => if vorsaetzlich then 100000 else 50000
  | Taeter.anbieterAbs5 => 100000
  | Taeter.herausgeberAbs6Z1 => 100000
  | Taeter.plattformAbs6Z23 => 500000

/-- Beispiele: Ein Anbieter, der fahrlässig handelt, zahlt bis 20 000 Euro; vorsätzlich bis 50 000 Euro. Ein Sponsor
bei Vorsatz bis 100 000 Euro. Ein Anbieter nach Abs 5 bis 100 000 Euro, auch bei Vorsatz. -/
example : hoechstbetragEuro Taeter.anbieterAbs1 false = 20000 ∧ hoechstbetragEuro Taeter.anbieterAbs1 true = 50000 ∧
    hoechstbetragEuro Taeter.sponsorAbs2 true = 100000 ∧ hoechstbetragEuro Taeter.anbieterAbs5 false = 100000 := by
  decide

/-- Satz: Bei Vorsatz ist der Höchstbetrag nie niedriger als bei Fahrlässigkeit. -/
theorem vorsatz_nie_niedriger (t : Taeter) :
    hoechstbetragEuro t false ≤ hoechstbetragEuro t true := by
  cases t <;> decide

/-- Satz: Die Plattform nach Abs 6 Z 2 und 3 ist fünfmal so hoch wie der Herausgeber nach Z 1 (500 000 gegen 100 000). -/
theorem plattform_fuenffach :
    hoechstbetragEuro Taeter.plattformAbs6Z23 false = 5 * hoechstbetragEuro Taeter.herausgeberAbs6Z1 false := by
  decide

/-- § 6 Abs 8 Satz 2: Die RTR-GmbH erhält jährlich ein Drittel der Summe der verhängten Geldstrafen. Lesart: abgerundet auf
volle Euro. -/
def rtrBeitrag (summeEuro : Nat) : Nat := summeEuro / 3

/-- Satz: Dreimal der Beitrag ist nie mehr als die Summe (der Beitrag ist höchstens ein Drittel). -/
theorem rtr_drittel (s : Nat) : 3 * rtrBeitrag s ≤ s := by
  unfold rtrBeitrag
  omega

/-- Beispiel: Summe von 300 000 Euro ergibt 100 000 Euro für die RTR-GmbH; 301 Euro ergeben 100 Euro. -/
example : rtrBeitrag 300000 = 100000 ∧ rtrBeitrag 301 = 100 := by decide

/-! ## Zeitpunkt (§ 11 Abs 1) -/

/-- Datum als Jahr, Monat und Tag. Ein Ereignis am Tag `(j, m, t)` liegt nach dem 31. Mai 2026 genau dann, wenn es danach
im Kalender liegt. -/
def nachEinundDreissigstenMai2026 (j m t : Nat) : Bool :=
  decide (2026 < j) || (decide (j = 2026) && (decide (5 < m) || (decide (m = 5) && decide (31 < t))))

/-- § 11 Abs 1 Satz 2: § 6 findet nur auf Sachverhalte Anwendung, die sich nach dem 31. Mai 2026 ereignen. -/
def strafeNachZeitpunkt (j m t : Nat) : Bool := nachEinundDreissigstenMai2026 j m t

/-- § 11 Abs 1 Satz 1: Die §§ 1 bis 5 und 7 bis 10 Abs 1 gelten ab dem 1. Mai 2026. -/
def allgemeinInKraft (j m t : Nat) : Bool :=
  decide (2026 < j) || (decide (j = 2026) && (decide (5 < m) || (decide (m = 5) && decide (1 ≤ t))))

/-- Grenzen § 6: Am 31. Mai 2026 noch nicht erfasst, am 1. Juni 2026 erfasst. Auch der 15. Mai fällt noch nicht darunter. -/
theorem zeitpunkt_6_grenzen :
    strafeNachZeitpunkt 2026 5 31 = false ∧ strafeNachZeitpunkt 2026 6 1 = true ∧
    strafeNachZeitpunkt 2026 5 15 = false := by
  decide

/-- Grenzen § 11 Abs 1 Satz 1: 30. April 2026 noch nicht, 1. Mai 2026 schon. -/
theorem inkraft_grenzen :
    allgemeinInKraft 2026 4 30 = false ∧ allgemeinInKraft 2026 5 1 = true := by
  decide

/-! ## Berichte (§ 8 Abs 4) -/

/-- § 8 Abs 4: Bericht bis 31. März des Folgejahres (Monat 3, Tag 31 noch zulässig, 1. April nicht mehr). -/
def berichtFristgerecht (monat tag : Nat) : Bool := decide (monat < 3 ∨ (monat = 3 ∧ tag ≤ 31))

/-- Grenzen: 31. März noch, 1. April nicht. -/
theorem bericht_grenzen : berichtFristgerecht 3 31 = true ∧ berichtFristgerecht 4 1 = false := by
  decide

end AustrianLawLean.PolWerbG.Strafen
