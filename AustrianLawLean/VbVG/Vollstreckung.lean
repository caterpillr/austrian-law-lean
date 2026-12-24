import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.VbVG.Geltung

/-!
# Vollstreckung der Verbandsgeldbuße (§ 27 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 27
(`NOR40180948`).

Die Stammfassung ist gelesen (historisch `NOR40071358`): Sätze 1 und 2 und Abs 2 und 3 gleich, Satz 3 fehlte.

Zitate:
* **§ 27 VbVG:**
  * § 27 Abs 1 Satz 1 VbVG: „Nach Eintritt der Rechtskraft der Entscheidung hat das Gericht den Verband schriftlich aufzufordern, die Verbandsgeldbuße binnen 14 Tagen zu zahlen, widrigenfalls sie zwangsweise eingetrieben würde.“
  * § 27 Abs 1 Satz 2 VbVG: „Kommt der Verband dieser Aufforderung nicht nach, so ist die gerichtliche Einbringung nach dem Gerichtlichen Einbringungsgesetz zu veranlassen.“
  * § 27 Abs 1 Satz 3 VbVG: „§ 409 Abs. 2 zweiter Satz StPO ist sinngemäß anzuwenden.“
  * § 27 Abs 2 VbVG: „Ist absehbar, dass der Verband die Folgen der Tat gutmachen werde und dass dadurch die Voraussetzungen einer nachträglichen Milderung der Geldbuße erfüllt sein werden, so kann der Vorsitzende auf Antrag die Zahlung der Geldbuße zur Gänze oder zum Teil für höchstens sechs Monate aufschieben.“
  * § 27 Abs 3 VbVG: „Träfe die unverzügliche Zahlung der Verbandsgeldbuße den Verband unbillig hart, so kann der Vorsitzende auf Antrag mit Beschluss angemessenen Aufschub durch Raten gewähren, wobei die letzte Rate spätestens nach zwei Jahren zu zahlen ist und alle noch offenen Teilbeträge fällig werden, wenn der Verband mit zwei Raten im Verzug ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Rechtssätze zu § 27 VbVG: 0 Treffer.
* **OLG Linz 7Bs6/25v** (31. Jänner 2025): Raten nach Abs 3 über etwa 19 Monate; nachträgliche Milderung nach § 31a StGB.

## Spannungen

* **Beginn der zwei Jahre (Abs 3).** Der Satz sagt nicht, ab wann. `vbvgLetzteRateSpaetestens` nimmt den Tag an, den die Eingabe
  nennt (etwa Rechtskraft oder Bewilligung).
* **Sechs Monate (Abs 2).** Abs 2 und Abs 3 sind verschiedene Aufschübe; ob sie sich anrechnen, sagt der Wortlaut nicht.

**Annahmen:** Die Zahlungsfrist wird nach § 84 StPO ab Zustellung der Aufforderung gerechnet. Die Voraussetzungen der Milderung nach
§ 31a StGB und das „unbillig hart“ sind Wertungen.

## Nicht modelliert

Das Gerichtliche Einbringungsgesetz; § 409a StPO (hier gilt § 27 als eigene Regel); die nachträgliche Milderung selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 VbVG (Zahlung, Aufschub, Raten) | `vbvgTerminsverlust_zwei`

namespace AustrianLawLean.VbVG.Vollstreckung

open Grundlagen Grundlagen.Wertung Geltung

/-- § 27 Abs 1 Satz 1: letzter Tag der Zahlungsfrist, 14 Tage ab Zustellung der Aufforderung.
    @key 20004425/p27/abs1/satz1 -/
def vbvgZahlungsfristEnde (k : Fristende.Fristkalender) (zustellung : Nat) : Nat := StPO.Fristberechnung84.fristende k zustellung 14

/-- § 27 Abs 1 Satz 2: Ist die gerichtliche Einbringung zu veranlassen? Nach Ablauf der Frist ohne Zahlung.
    @key 20004425/p27/abs1/satz2 -/
def vbvgEinbringung (k : Fristende.Fristkalender) (zustellung heute : Nat) (bezahlt : Bool) : Bool :=
  !bezahlt && decide (vbvgZahlungsfristEnde k zustellung < heute)

/-- § 27 Abs 1 Satz 3 (seit 1. August 2016): Ist die Auskunft über Konten nach § 409 Abs 2 zweiter Satz StPO sinngemäß zulässig?
    `vermoegenAnzunehmen`: auf Grund bestimmter Tatsachen ist anzunehmen, dass Vermögen zur Vollstreckung aufgefunden werden kann
    (Wertung). Vor dem 1. August 2016 `none`.
    @key 20004425/p27/abs1/satz3 -/
def vbvgKontenauskunft (tag : Datum) (vermoegenAnzunehmen : Wertung) : Option Wertung :=
  if gilt .bgbl26_2016 tag then some vermoegenAnzunehmen else none

/-- § 27 Abs 2: Kann die oder der Vorsitzende die Zahlung (ganz oder zum Teil) aufschieben? Nur auf Antrag, höchstens sechs Monate,
    wenn die Gutmachung absehbar ist und dadurch die Voraussetzungen der nachträglichen Milderung erfüllt sein werden (Ermessen).
    @key 20004425/p27/abs2 -/
def vbvgAufschub (antrag : Bool) (gutmachungAbsehbar milderungAbsehbar : Wertung) (monate : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (antrag && decide (monate ≤ 6))) (Wertung.und gutmachungAbsehbar milderungAbsehbar)

/-- § 27 Abs 3: Kann Aufschub durch Raten gewährt werden? Auf Antrag, wenn die unverzügliche Zahlung unbillig hart träfe und die
    letzte Rate spätestens nach zwei Jahren (`monate` höchstens 24, Beginn siehe Spannungen) fällig ist.
    @key 20004425/p27/abs3 -/
def vbvgRaten (antrag : Bool) (unbilligHart : Wertung) (letzteRateNachMonaten : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (antrag && decide (letzteRateNachMonaten ≤ 24))) unbilligHart

/-- § 27 Abs 3: späteste Fälligkeit der letzten Rate, zwei Jahre ab dem angenommenen Beginn. -/
def vbvgLetzteRateSpaetestens (beginn : Datum) : Datum := Datum.plusJahre beginn 2

/-- § 27 Abs 3: Werden alle offenen Teilbeträge fällig? Ja, wenn der Verband mit zwei Raten im Verzug ist. -/
def vbvgTerminsverlust (ratenImVerzug : Nat) : Bool := decide (2 ≤ ratenImVerzug)

/-- **Satz (Abs 1):** Zustellung am 1. Dezember 2026: Frist bis 15.; am 15. noch keine Einbringung, am 16. schon, nach Zahlung nie. -/
theorem vbvgZahlung_faelle :
    let z := AVG.Fristen.tagNr 2026 12 1
    vbvgZahlungsfristEnde Fristende.kalender2026 z = AVG.Fristen.tagNr 2026 12 15 ∧
    vbvgEinbringung Fristende.kalender2026 z (z + 14) false = false ∧ vbvgEinbringung Fristende.kalender2026 z (z + 15) false = true ∧
    vbvgEinbringung Fristende.kalender2026 z (z + 100) true = false := by
  decide

/-- **Satz (Abs 1 Satz 3, Abs 2, 3):** Stichtag, die Grenzen sechs Monate und 24 Monate, der Antrag. -/
theorem vbvgAufschub_grenzen :
    vbvgKontenauskunft ⟨2016, 7, 31⟩ .ja = none ∧ vbvgKontenauskunft ⟨2016, 8, 1⟩ .ja = some .ja ∧
    vbvgAufschub true .ja .ja 6 = .ja ∧ vbvgAufschub true .ja .ja 7 = .nein ∧ vbvgAufschub false .ja .ja 3 = .nein ∧
    vbvgAufschub true .offen .ja 3 = .offen ∧ vbvgRaten true .ja 24 = .ja ∧ vbvgRaten true .ja 25 = .nein ∧
    vbvgRaten false .ja 12 = .nein ∧ vbvgRaten true .nein 12 = .nein := by
  decide

/-- **Satz (Abs 3):** Zwei Jahre ab dem angenommenen Beginn. -/
theorem vbvgLetzteRate_zweiJahre : vbvgLetzteRateSpaetestens ⟨2024, 3, 1⟩ = ⟨2026, 3, 1⟩ := by
  decide

/-- **Satz (Abs 3):** Der Terminsverlust tritt bei zwei Raten ein, nicht bei einer. -/
theorem vbvgTerminsverlust_zwei :
    vbvgTerminsverlust 1 = false ∧ vbvgTerminsverlust 2 = true ∧ vbvgTerminsverlust 3 = true := by
  decide

end AustrianLawLean.VbVG.Vollstreckung
