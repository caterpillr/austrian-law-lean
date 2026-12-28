import AustrianLawLean.TirFischG.Revier

/-!
# Tiroler Fischereigesetz 2020: Fanglizenzen (§§ 29, 30)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 28. Dezember 2026, § 29 (`LTI40045335`), § 30 (`LTI40046285`); Gesetzesnummer
`20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 29 Abs 4:** „Eine unlesbare oder unvollständige Fanglizenz ist ungültig.“
* **§ 30 Abs 1:** Fanglizenzen können nur im Rahmen der höchstzulässigen Anzahl an Fanglizenzeinheiten „schriftlich erteilt
  werden“; „Dabei entspricht eine erteilte Jahreslizenz einer Lizenzeinheit und eine erteilte Tageslizenz zwei
  Lizenzeinheiten.“ Übt der Fischereiausübungsberechtigte den Fischfang selbst aus, „so ist dies bei der höchstzulässigen Anzahl
  an Fanglizenzen wie eine Jahreslizenz zu berücksichtigen“.
* **§ 30 Abs 2:** „Jahreslizenzen dürfen nur Personen erteilt werden, die eine gültige Tiroler Fischerkarte besitzen.“
* **§ 30 Abs 3:** „Tageslizenzen dürfen nur Personen erteilt werden, die eine gültige Tiroler Fischerkarte oder
  Gastfischerkarte besitzen.“
* **§ 30 Abs 4 lit b:** die Anzahl aller erteilten Tageslizenzen „bis zum 31. Jänner des Folgejahres“.
* **§ 30 Abs 5:** Kopien der Lizenzen sind „zumindest zwei Jahre lang aufzubewahren“.

## Geltungsbeginn

1. Jänner 2021 (§ 66 Abs 1). § 30 lautete bis 24. August 2021 anders (Abs 4 lit c ohne ‚ohne unnötigen Aufschub‘, abgerufen zum
1. Juni 2021); nur dieser Zusatz ist neu und hier nicht modelliert.

## Rechtsprechung

Zu §§ 29 und 30 ist in den Rechtssätzen keine Entscheidung gefunden (RIS-Abfragen am 28. Dezember 2026: VwGH, LVwG, Justiz zu
‚FischereiG Tir 2020‘ und ‚Tiroler Fischereigesetz 2020‘).

## Befunde

* **Eine Tageslizenz zählt doppelt (`tageslizenz_zaehlt_doppelt`):** Bei 10 Einheiten passen neben dem eigenen Fischen höchstens
  vier Tageslizenzen; dann passt noch eine Jahreslizenz.
* **Die Gastfischerkarte reicht nur für Tageslizenzen (`gast_nie_jahreslizenz`).**

## Annahmen und Lesarten

* Die Frist von zwei Jahren beginnt mit der Erteilung; den Beginn nennt § 30 Abs 5 nicht.
* Die höchstzulässige Zahl legt eine Verordnung je Revier fest (§ 29 Abs 5); sie ist Eingabe.

* Die Funktionen ohne Datum (etwa `erteilbar`) beschreiben nur das geltende Recht.

## Nicht modelliert

* § 29 Abs 1 Satz 2 (wer erteilt), Abs 5 (Verordnung); § 30 Abs 1 Satz 2 (Formblätter), Abs 6 und 7 (Verband, Verordnung).
* Die Pflicht, die Meldungen ‚ohne unnötigen Aufschub‘ zu erstatten (§ 30 Abs 4 lit a und c).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 29, 30 (Fanglizenzen, Einheiten) | `tageslizenz_zaehlt_doppelt`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

inductive Lizenzart where
  | jahr | tag
  deriving DecidableEq, Repr

inductive Karte where
  | tiroler | gast | keine
  deriving DecidableEq, Repr

/-- § 30 Abs 2 und 3: Welche Karte die Erteilung zulässt. -/
def lizenzAn : Lizenzart → Karte → Bool
  | .jahr, .tiroler => true
  | .tag, .tiroler => true
  | .tag, .gast => true
  | _, _ => false

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem gast_nie_jahreslizenz : lizenzAn .jahr .gast = false ∧ lizenzAn .tag .gast = true := by decide

example : lizenzAn .jahr .keine = false ∧ lizenzAn .tag .keine = false := by decide

/-- § 30 Abs 1 Satz 3 und 4: die verbrauchten Lizenzeinheiten eines Reviers. -/
def einheiten (anzahlA anzahlB : Nat) (selbstAusuebung : Bool) : Nat :=
  anzahlA + 2 * anzahlB + (if selbstAusuebung then 1 else 0)

/-- § 30 Abs 1 Satz 1: Eine weitere Lizenz darf nur im Rahmen der Höchstzahl erteilt werden. -/
def erteilbar (art : Lizenzart) (hoechstzahl anzahlA anzahlB : Nat) (selbst : Bool) : Bool :=
  decide (einheiten anzahlA anzahlB selbst + (match art with | .jahr => 1 | .tag => 2) ≤ hoechstzahl)

theorem tageslizenz_zaehlt_doppelt :
    einheiten 1 4 true = 10 ∧ erteilbar .tag 10 1 4 true = false ∧ erteilbar .jahr 10 1 3 true = true := by decide

example : erteilbar .jahr 10 1 4 true = false := by decide
example : erteilbar .tag 10 0 4 false = true := by decide
example : erteilbar .tag 10 1 4 false = false := by decide

/-- Die Angaben einer Fanglizenz nach § 29 Abs 2 und 3. -/
structure Lizenz where
  art : Lizenzart
  revier : Bool
  name : Bool
  kartennummer : Bool
  /-- das Kalenderjahr bei Jahres-, der Tag bei Tageslizenzen. -/
  zeitraum : Bool
  lesbar : Bool
  schriftlich : Bool

/-- § 29 Abs 2 bis 4, § 30 Abs 1: vollständig, lesbar und schriftlich. -/
def lizenzForm (l : Lizenz) : Bool :=
  l.revier && l.name && l.kartennummer && l.zeitraum && l.lesbar && l.schriftlich

def musterLizenz : Lizenz :=
  { art := .tag, revier := true, name := true, kartennummer := true, zeitraum := true, lesbar := true, schriftlich := true }

example : lizenzForm musterLizenz = true := by decide
example : lizenzForm { musterLizenz with kartennummer := false } = false := by decide
example : lizenzForm { musterLizenz with lesbar := false } = false := by decide
example : lizenzForm { musterLizenz with zeitraum := false } = false := by decide
example : lizenzForm { musterLizenz with revier := false } = false := by decide
example : lizenzForm { musterLizenz with name := false } = false := by decide
example : lizenzForm { musterLizenz with schriftlich := false } = false := by decide

/-- § 29 Abs 2 und 3: Die Jahreslizenz berechtigt im angeführten Kalenderjahr, die Tageslizenz am angeführten Tag. -/
def berechtigtAm (art : Lizenzart) (angefuehrt tag : Datum) : Bool :=
  match art with
  | .jahr => decide (angefuehrt.jahr = tag.jahr)
  | .tag => decide (angefuehrt = tag)

example : berechtigtAm .jahr ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by decide
example : berechtigtAm .jahr ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ = false := by decide
example : berechtigtAm .tag ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = true := by decide
example : berechtigtAm .tag ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = false := by decide

/-- § 30 Abs 4 lit b: Zahl der Tageslizenzen des Jahres `j` bis 31. Jänner des Folgejahres. -/
def tageslizenzMeldung (j : Nat) (eingang : Datum) : Option Wertung :=
  if vorInkrafttreten ⟨j, 12, 31⟩ then none else some (fristGewahrt ⟨j + 1, 1, 31⟩ eingang)

example : tageslizenzMeldung 2026 ⟨2027, 2, 1⟩ = some offen := by decide +kernel
example : tageslizenzMeldung 2026 ⟨2027, 2, 2⟩ = some nein := by decide +kernel
example : tageslizenzMeldung 2025 ⟨2026, 1, 31⟩ = some ja := by decide +kernel
example : tageslizenzMeldung 2019 ⟨2020, 1, 31⟩ = none := by decide +kernel

/-- § 30 Abs 5: Ob eine Kopie am `tag` noch aufzubewahren ist; am Jahrestag offen. -/
def aufbewahrungspflicht (erteilt tag : Datum) : Wertung :=
  if Datum.lt tag (erteilt.plusJahre 2) then ja
  else if tag = erteilt.plusJahre 2 then offen
  else nein

example : aufbewahrungspflicht ⟨2026, 5, 4⟩ ⟨2028, 5, 3⟩ = ja := by decide +kernel
example : aufbewahrungspflicht ⟨2026, 5, 4⟩ ⟨2028, 5, 4⟩ = offen := by decide +kernel
example : aufbewahrungspflicht ⟨2026, 5, 4⟩ ⟨2028, 5, 5⟩ = nein := by decide +kernel

end AustrianLawLean.TirFischG
