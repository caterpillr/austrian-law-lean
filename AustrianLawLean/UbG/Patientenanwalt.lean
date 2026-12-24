import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UbG.Voraussetzungen

/-!
# Bestellte Patientenanwälte (§ 43 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 43 (`NOR40245883`).

Zitate:
* **§ 43 UbG:** Abs 1: „Solange einem Gericht nicht in ausreichender Anzahl von einem geeigneten Verein namhaft gemachte Patientenanwälte zur Verfügung stehen, hat der Vorsteher dieses Gerichtes eine oder mehrere andere geeignete und bereite Personen zu Patientenanwälten allgemein zu bestellen. § 6 ErwSchVG gilt sinngemäß.“ Abs 2: „Ist dies nicht möglich, so hat das Gericht für einen ohne Verlangen untergebrachten Patienten, der keinen gewillkürten Vertreter hat, einen Patientenanwalt zu bestellen; dieser kann ein Angehöriger des Patienten, ein Gerichtsbediensteter oder eine sonstige geeignete Person sein. Gleiches gilt, wenn ein auf Verlangen untergebrachter Patient der Bestellung eines Patientenanwalts zur Wahrnehmung der in den §§ 33 bis 39 verankerten Rechte zustimmt. § 6 ErwSchVG gilt sinngemäß.“ Abs 3: „Der nach Abs. 1 bestellte Patientenanwalt hat Anspruch auf Ersatz der Reise- und Aufenthaltskosten, der notwendigen Barauslagen und auf Abgeltung des Zeitaufwandes in der in § 18 Abs. 1 GebAG 1975, BGBl. Nr. 136, angeführten Höhe. Über den Gebührenanspruch entscheidet jeweils der Vorsteher des Bezirksgerichts. Die Beträge sind am Ende jedes Kalendervierteljahres auszuzahlen.“ Abs 4: „Der nach Abs. 2 bestellte Patientenanwalt hat Anspruch auf Ersatz der Reise- und Aufenthaltskosten entsprechend den für Zeugen geltenden Bestimmungen des GebAG 1975 sowie der notwendigen Barauslagen. Über seinen Gebührenanspruch hat das Gericht zu entscheiden. Die §§ 39 bis 42 GebAG 1975 sind sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm und im Volltext „§ 43 UbG“ (0 Treffer); VwGH, VfGH, LVwG ohne Treffer.

## Befunde

* **Ein Zeitaufwand wird nur dem allgemein bestellten Patientenanwalt abgegolten** (`ubgPatientenanwalt_zeitaufwand_nur_abs1`).
* **Die Bestellung durch das Gericht setzt voraus, dass auch der Vorsteher niemanden bestellen kann** (`ubgPatientenanwalt_gericht_nur_subsidiaer`).

**Annahmen:** Die Auszahlung am Ende des Kalendervierteljahres ist als letzter Tag des Vierteljahres gerechnet; ein freier Tag verschiebt das Datum nicht (Zahlungstermin, keine Frist des Verfahrens).

## Nicht modelliert

* § 6 ErwSchVG (sinngemäß); die Höhe der Gebühren nach GebAG 1975; §§ 39 bis 42 GebAG; die Eignung und Bereitschaft der Personen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 43 UbG (Bestellung der Patientenanwälte und ihre Gebühren) | `ubgPatientenanwalt_vorsteher`, `ubgPatientenanwalt_gericht_nur_subsidiaer`, `ubgPatientenanwalt_gericht_beispiele`, `ubgPatientenanwalt_zeitaufwand_nur_abs1`, `ubgPatientenanwalt_quartal`

namespace AustrianLawLean.UbG.Patientenanwalt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Voraussetzungen (Aufnahmeart)

/-- § 43 Abs 1: Hat der Gerichtsvorsteher andere Personen allgemein zu bestellen? `vereinReicht`: ob der Verein in ausreichender Anzahl namhaft macht.

    @key 10002936/p43/abs1/satz1 -/
def vorsteherMussBestellen (vereinReicht : Wertung) : Wertung := vereinReicht.nicht

/-- § 43 Abs 2: Hat das Gericht für den Patienten im Einzelfall einen Patientenanwalt zu bestellen? Nur wenn weder Verein noch Vorsteher reichen; ohne Verlangen: wenn kein gewillkürter
    Vertreter besteht; auf Verlangen: mit Zustimmung des Patienten zur Wahrnehmung der Rechte nach §§ 33 bis 39.

    @key 10002936/p43/abs2/satz1
    @key 10002936/p43/abs2/satz2 -/
def gerichtMussBestellen (vereinReicht vorsteherMoeglich : Wertung) (art : Aufnahmeart) (gewillkuerterVertreter stimmtZu : Bool) : Wertung :=
  Wertung.und (Wertung.und vereinReicht.nicht vorsteherMoeglich.nicht)
    (Wertung.ofBool (match art with
      | .ohneVerlangen => !gewillkuerterVertreter
      | .aufVerlangen => stimmtZu))

/-- Wie der Patientenanwalt bestellt wurde. -/
inductive Bestellung where
  /-- § 43 Abs 1: allgemein durch den Vorsteher. -/
  | allgemein
  /-- § 43 Abs 2: im Einzelfall durch das Gericht. -/
  | einzelfall
  deriving DecidableEq, Repr

/-- Die Ansprüche. -/
inductive Anspruch where
  /-- Reise- und Aufenthaltskosten. -/
  | reiseAufenthalt
  /-- Notwendige Barauslagen. -/
  | barauslagen
  /-- Abgeltung des Zeitaufwandes nach § 18 Abs 1 GebAG. -/
  | zeitaufwand
  deriving DecidableEq, Repr

/-- § 43 Abs 3 Satz 1 und Abs 4 Satz 1: die Ansprüche.

    @key 10002936/p43/abs3/satz1
    @key 10002936/p43/abs4/satz1 -/
def ansprueche : Bestellung → List Anspruch
  | .allgemein => [.reiseAufenthalt, .barauslagen, .zeitaufwand]
  | .einzelfall => [.reiseAufenthalt, .barauslagen]

/-- Wer über den Gebührenanspruch entscheidet. -/
inductive Entscheider where
  /-- Der Vorsteher des Bezirksgerichts. -/
  | vorsteher
  /-- Das Gericht. -/
  | gericht
  deriving DecidableEq, Repr

/-- § 43 Abs 3 Satz 2 und Abs 4 Satz 2.

    @key 10002936/p43/abs3/satz2
    @key 10002936/p43/abs4/satz2 -/
def entscheider : Bestellung → Entscheider
  | .allgemein => .vorsteher
  | .einzelfall => .gericht

/-- § 43 Abs 3 Satz 3: Ende des Kalendervierteljahres, in dem der Tag liegt.

    @key 10002936/p43/abs3/satz3 -/
def auszahlungsTag (d : Datum) : Datum :=
  if d.monat ≤ 3 then ⟨d.jahr, 3, 31⟩ else if d.monat ≤ 6 then ⟨d.jahr, 6, 30⟩
  else if d.monat ≤ 9 then ⟨d.jahr, 9, 30⟩ else ⟨d.jahr, 12, 31⟩

/-! ## Sätze und Beispiele -/

/-- § 43 Abs 1. -/
theorem ubgPatientenanwalt_vorsteher :
    vorsteherMussBestellen .nein = .ja ∧ vorsteherMussBestellen .ja = .nein ∧ vorsteherMussBestellen .offen = .offen := by
  decide

/-- § 43 Abs 2: Reicht der Verein oder kann der Vorsteher bestellen, bestellt das Gericht nicht im Einzelfall. -/
theorem ubgPatientenanwalt_gericht_nur_subsidiaer (a : Aufnahmeart) (v g s : Bool) (w : Wertung) :
    gerichtMussBestellen .ja w a g s = .nein ∧ gerichtMussBestellen (.ofBool v) .ja a g s = .nein := by
  cases a <;> cases v <;> cases g <;> cases s <;> cases w <;> exact ⟨rfl, rfl⟩

/-- § 43 Abs 2: die beiden Gruppen. -/
theorem ubgPatientenanwalt_gericht_beispiele :
    gerichtMussBestellen .nein .nein .ohneVerlangen false false = .ja ∧ gerichtMussBestellen .nein .nein .ohneVerlangen true true = .nein ∧
    gerichtMussBestellen .nein .nein .aufVerlangen false true = .ja ∧ gerichtMussBestellen .nein .nein .aufVerlangen false false = .nein ∧
    gerichtMussBestellen .nein .offen .ohneVerlangen false false = .offen := by
  decide

/-- § 43 Abs 3 und 4: Zeitaufwand nur bei allgemeiner Bestellung; Zuständigkeit je Art. -/
theorem ubgPatientenanwalt_zeitaufwand_nur_abs1 :
    ansprueche .allgemein = [.reiseAufenthalt, .barauslagen, .zeitaufwand] ∧ ansprueche .einzelfall = [.reiseAufenthalt, .barauslagen] ∧ entscheider .allgemein = .vorsteher ∧ entscheider .einzelfall = .gericht := by
  decide

/-- § 43 Abs 3 Satz 3: die vier Vierteljahre, mit Grenzmonaten. -/
theorem ubgPatientenanwalt_quartal :
    auszahlungsTag ⟨2027, 1, 1⟩ = ⟨2027, 3, 31⟩ ∧ auszahlungsTag ⟨2027, 3, 31⟩ = ⟨2027, 3, 31⟩ ∧ auszahlungsTag ⟨2027, 4, 1⟩ = ⟨2027, 6, 30⟩ ∧
    auszahlungsTag ⟨2027, 7, 1⟩ = ⟨2027, 9, 30⟩ ∧ auszahlungsTag ⟨2027, 10, 1⟩ = ⟨2027, 12, 31⟩ ∧ auszahlungsTag ⟨2027, 12, 31⟩ = ⟨2027, 12, 31⟩ ∧
    auszahlungsTag ⟨2027, 6, 30⟩ = ⟨2027, 6, 30⟩ ∧ auszahlungsTag ⟨2027, 9, 30⟩ = ⟨2027, 9, 30⟩ := by
  decide

/- @nicht-modelliert 10002936/p43/abs1/satz2: Verweisung auf § 6 ErwSchVG
   @nicht-modelliert 10002936/p43/abs2/satz3: Verweisung auf § 6 ErwSchVG
   @nicht-modelliert 10002936/p43/abs4/satz3: Verweisung auf §§ 39 bis 42 GebAG -/

end AustrianLawLean.UbG.Patientenanwalt
