import AustrianLawLean.TirFischG.Revier

/-!
# Tiroler Fischereigesetz 2020: Gültigkeit der Tiroler Fischerkarte (§ 15)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 28. Dezember 2026, § 15 (`LTI40050112`); Gesetzesnummer `20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 15 Abs 1:** „Sie ist unabhängig vom Zeitpunkt ihrer Ausstellung nur mit Gültigkeit für das jeweilige Kalenderjahr
  auszustellen.“
* **§ 15 Abs 2:** Die Karte des abgelaufenen Jahres „erlangt für das folgende Kalenderjahr mit dem Zeitpunkt der Einzahlung des
  Mitgliedsbeitrages an den Tiroler Fischereiverband ihre Gültigkeit, wenn dieser bis spätestens 30. April dieses Jahres
  einlangt. Sie ist nur zusammen mit dem Nachweis der Einzahlung gültig“.

## Geltungsbeginn

1. Jänner 2021 (§ 66 Abs 1). § 15 lautete bis 31. Dezember 2023 anders, aber nur bei der elektronischen Form der Karte (Abs 4,
abgerufen zum 1. Juni 2023). Die Übergangsfrist des § 65 Abs 7 (Karte binnen sechs Monaten)
ist nicht modelliert.

## Rechtsprechung

Zu § 15 ist in den Rechtssätzen keine Entscheidung gefunden (RIS-Abfragen am 28. Dezember 2026: VwGH, LVwG, Justiz zu
‚FischereiG Tir 2020‘ und ‚Tiroler Fischereigesetz 2020‘).

## Befunde

* **Vor der Einzahlung ist die verlängerte Karte nicht gültig (`vor_einzahlung_nicht`):** Am 1. Jänner gilt die alte Karte nicht
  weiter; vor der Einzahlung besteht keine gültige verlängerte Karte. Langt der
  Beitrag nicht rechtzeitig ein, gilt die Karte auch nicht ab der Einzahlung.
* **Fällt der 30. April auf ein Wochenende, ist die Folge am nächsten Werktag offen (`april_wochenende`).**

## Annahmen und Lesarten

* **Einzahlung und Einlangen** sind zwei Eingaben: Ab der Einzahlung gilt die Karte, das Einlangen beim Verband zählt nur für
  die Frist. Die Eingabe meint den Beitrag für
  das folgende Jahr, auch wenn er schon im laufenden Jahr eingeht.
* Ob § 33 Abs 2 AVG den 30. April verschiebt, ist offen: Die Frist steht im Gesetz, sie ist kein Verfahrensschritt gegenüber der
  Behörde.
* Die Verlängerung setzt eine Karte für das abgelaufene Jahr voraus; wie mit mehr als einem versäumten Jahr zu verfahren ist,
  sagt Abs 2 nicht. `verlaengertGueltig` gibt dann `nein`, weil Abs 2 nur die unmittelbar vorangehende Karte nennt.

## Nicht modelliert

* § 15 Abs 3 Satz 1 (Nachweis der Eignung und Mitgliedschaft, siehe `Versagung`), Abs 4 (Verordnung zu Inhalt und Form);
  die Mitteilung des Verbands bis 15. Mai.
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 § 15 Abs 1 und 2 (Gültigkeit der Fischerkarte) | `vor_einzahlung_nicht`, `april_wochenende`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eine Fischerkarte mit dem Jahr, für das sie gültig war, und dem Tag, an dem der Mitgliedsbeitrag für das
folgende Jahr eingezahlt wurde und beim Verband einlangte. -/
structure Verlaengerung where
  /-- Kalenderjahr, für das die Karte gültig war. -/
  kartenjahr : Nat
  /-- Zeitpunkt der Einzahlung: ab ihm gilt die Karte. -/
  einzahlung : Datum
  /-- Einlangen beim Verband: nur für die Frist des 30. April. -/
  einlangen : Datum
  nachweisMitgefuehrt : Bool

/-- § 15 Abs 2: Die Karte gilt am `tag` des Folgejahres, wenn der Beitrag bis 30. April eingelangt ist, der `tag` nicht vor der
Einzahlung liegt und der Nachweis mitgeführt wird. Der Grenzfall nach dem 30. April folgt `fristGewahrt`. -/
def verlaengertGueltig (v : Verlaengerung) (tag : Datum) : Option Wertung :=
  if vorInkrafttreten tag then none
  else some <|
    if tag.jahr = v.kartenjahr + 1 && v.nachweisMitgefuehrt &&
        Datum.le v.einzahlung tag then
      fristGewahrt ⟨v.kartenjahr + 1, 4, 30⟩ v.einlangen
    else nein

def musterVerlaengerung : Verlaengerung :=
  { kartenjahr := 2025, einzahlung := ⟨2026, 4, 30⟩, einlangen := ⟨2026, 4, 30⟩, nachweisMitgefuehrt := true }

example : verlaengertGueltig musterVerlaengerung ⟨2026, 4, 30⟩ = some ja := by decide +kernel
example : verlaengertGueltig musterVerlaengerung ⟨2026, 12, 31⟩ = some ja := by decide +kernel
example : verlaengertGueltig musterVerlaengerung ⟨2027, 1, 1⟩ = some nein := by decide +kernel
example : verlaengertGueltig { musterVerlaengerung with einlangen := ⟨2026, 5, 4⟩ } ⟨2026, 6, 1⟩ = some nein := by
  decide +kernel
/-- Eine frühe Einzahlung schadet nicht: das Gesetz nennt nur den letzten Tag. -/
example : verlaengertGueltig { musterVerlaengerung with einzahlung := ⟨2025, 12, 15⟩, einlangen := ⟨2025, 12, 17⟩ } ⟨2026, 2, 1⟩ = some ja := by
  decide +kernel
example : verlaengertGueltig { musterVerlaengerung with nachweisMitgefuehrt := false } ⟨2026, 6, 1⟩ = some nein := by
  decide +kernel
example : verlaengertGueltig { musterVerlaengerung with kartenjahr := 2024 } ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : verlaengertGueltig musterVerlaengerung ⟨2020, 6, 1⟩ = none := by decide +kernel

/-- Eingezahlt am 2., eingelangt am 5. Jänner: Die Karte gilt schon am 3. -/
example : verlaengertGueltig { musterVerlaengerung with einzahlung := ⟨2026, 1, 2⟩, einlangen := ⟨2026, 1, 5⟩ } ⟨2026, 1, 3⟩ =
    some ja := by decide +kernel

/-- § 15 Abs 2: Vor der Einzahlung besteht keine gültige verlängerte Karte. -/
theorem vor_einzahlung_nicht (v : Verlaengerung) (tag : Datum) (h : Datum.le v.einzahlung tag = false)
    (ht : vorInkrafttreten tag = false) : verlaengertGueltig v tag = some nein := by
  simp [verlaengertGueltig, ht, h]

example : verlaengertGueltig musterVerlaengerung ⟨2026, 1, 1⟩ = some nein :=
  vor_einzahlung_nicht musterVerlaengerung _ (by decide +kernel) (by decide +kernel)

/-- § 15 Abs 2: Der 30. April 2028 ist ein Sonntag; Einlangen am 2. Mai (Dienstag nach dem Staatsfeiertag) ist offen, am 3. Mai
verspätet. -/
theorem april_wochenende :
    verlaengertGueltig { kartenjahr := 2027, einzahlung := ⟨2028, 4, 28⟩, einlangen := ⟨2028, 5, 2⟩, nachweisMitgefuehrt := true } ⟨2028, 6, 1⟩ = some offen ∧
    verlaengertGueltig { kartenjahr := 2027, einzahlung := ⟨2028, 4, 28⟩, einlangen := ⟨2028, 5, 3⟩, nachweisMitgefuehrt := true } ⟨2028, 6, 1⟩ = some nein := by
  decide +kernel

end AustrianLawLean.TirFischG
