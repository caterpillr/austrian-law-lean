import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.VbVG.Geltung
import AustrianLawLean.StPO.ZahlungsaufschubGeldstrafe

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

## Befunde

* **Befund:** Die Firma bekommt 14 Tage zum Zahlen. Wurden Aufschub oder Raten bewilligt, darf erst später eingetrieben werden
  (`vbvgEinbringung_aufschub_und_raten`).
* **Befund:** Ist die Firma mit zwei Raten im Rückstand, wird alles auf einmal fällig; bei einer Rate sagt das Gesetz nicht, ob schon
  eingetrieben werden darf (`vbvgEinbringung_aufschub_und_raten`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der zwei Jahre (Abs 3).** Der Satz sagt nicht, ab wann. `vbvgLetzteRateSpaetestens` nimmt den Tag an, den die Eingabe
  nennt (etwa Rechtskraft oder Bewilligung).
* **Sechs Monate (Abs 2).** Abs 2 und Abs 3 sind verschiedene Aufschübe; ob sie sich anrechnen, sagt der Wortlaut nicht.
* **Aufschub ohne Raten nach § 409a Abs 1 StPO.** § 27 Abs 2 und 3 regeln den Aufschub bei absehbarer Gutmachung und die Raten bei
  unbilliger Härte. § 409a Abs 1 StPO kennt bei unbilliger Härte auch den Aufschub der ganzen Zahlung. Ob er über § 14 Abs 1 auch für
  Verbände gilt, sagt der Wortlaut nicht; `vbvgAufschubNachP409a` gibt dafür `offen`. Lesart 1: § 27 Abs 3 regelt die Härte
  abschließend. Lesart 2: § 409a Abs 1 gilt daneben.

**Annahmen:** Die Zahlungsfrist wird nach § 84 StPO ab Zustellung der Aufforderung gerechnet. Die Voraussetzungen der Milderung nach
§ 31a StGB und das „unbillig hart“ sind Wertungen. Aufschub und Raten sind bewilligte Entscheidungen (Eingaben); nach dem
Terminsverlust oder dem Ablauf des Aufschubs ist die Einbringung ebenso zu veranlassen wie nach der Zahlungsfrist.

## Nicht modelliert

Das Gerichtliche Einbringungsgesetz; die Höchstdauern des § 409a Abs 2 StPO (`StPO.ZahlungsaufschubGeldstrafe`); die nachträgliche
Milderung selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 VbVG (Zahlung, Aufschub, Raten) | `vbvgTerminsverlust_zwei`

namespace AustrianLawLean.VbVG.Vollstreckung

open Grundlagen Grundlagen.Wertung Geltung StPO.VollstreckungVermoegensanordnung StPO.ZahlungsaufschubGeldstrafe
open ZPO.Prozessfaehigkeit (Ausgang)

/-- § 27 Abs 1 Satz 1: letzter Tag der Zahlungsfrist, 14 Tage ab Zustellung der Aufforderung.
    @key 20004425/p27/abs1/satz1 -/
def vbvgZahlungsfristEnde (k : Fristende.Fristkalender) (zustellung : Nat) : Nat := StPO.Fristberechnung84.fristende k zustellung 14

/-- Wie die Zahlung der Geldbuße bewilligt ist. -/
inductive Zahlungsstand where
  /-- Kein Aufschub und keine Raten: es gilt die Aufforderung nach Abs 1. -/
  | ohneAufschub
  /-- Aufschub nach Abs 2 bis zu diesem Tag; `restOffen`: ein nicht aufgeschobener Teil ist unbezahlt. -/
  | aufgeschoben (bis : Nat) (restOffen : Bool)
  /-- Raten nach Abs 3: Zahl der Raten im Verzug und Tag der letzten Rate. -/
  | raten (imVerzug letzteRate : Nat)
  deriving DecidableEq, Repr

/-- § 27 Abs 3: Werden alle offenen Teilbeträge fällig? Ja, wenn der Verband mit zwei Raten im Verzug ist.
    @key 20004425/p27/abs3 -/
def vbvgTerminsverlust (ratenImVerzug : Nat) : Bool := decide (2 ≤ ratenImVerzug)

/-- § 27 Abs 1 Satz 2 mit Abs 2 und 3: Ist die gerichtliche Einbringung zu veranlassen? Ohne Aufschub nach Ablauf der Zahlungsfrist;
    bei Aufschub erst nach dessen Ende (ein nicht aufgeschobener Teil bleibt nach der Frist fällig); bei Raten nach dem Terminsverlust
    oder nach dem Tag der letzten Rate. Bei genau einer Rate im Verzug ist `offen`, weil das Gesetz nur den Terminsverlust nennt.
    @key 20004425/p27/abs1/satz2 -/
def vbvgEinbringung (k : Fristende.Fristkalender) (zustellung heute : Nat) (bezahlt : Bool) (stand : Zahlungsstand) : Wertung :=
  if bezahlt then .nein
  else match stand with
    | .ohneAufschub => Wertung.ofBool (decide (vbvgZahlungsfristEnde k zustellung < heute))
    | .aufgeschoben bis restOffen =>
      Wertung.ofBool (decide (bis < heute) || (restOffen && decide (vbvgZahlungsfristEnde k zustellung < heute)))
    | .raten imVerzug letzteRate =>
      if vbvgTerminsverlust imVerzug || decide (letzteRate < heute) then .ja
      else if imVerzug = 1 then .offen else .nein

/-- § 27 Abs 1 Satz 3 (seit 1. August 2016) mit § 409 Abs 2 zweiter Satz StPO: Die Auskunft über Konten ist auch dann zulässig, wenn auf
    Grund bestimmter Tatsachen anzunehmen ist, dass Vermögen zur Vollstreckung der Geldbuße aufgefunden werden kann
    (`StPO.VollstreckungVermoegensanordnung.kontenauskunftZulaessig`). `busseOffen`: es ist noch eine Geldbuße zu vollstrecken;
    ohne sie oder ohne die Annahme ist der Satz nicht erfüllt (`nichtGeregelt`). Vor dem 1. August 2016 `none`.
    @key 20004425/p27/abs1/satz3 -/
def vbvgKontenauskunft (tag : Datum) (busseOffen : Bool) (vermoegenAnzunehmen : Wertung) : Option Ausgang :=
  if !gilt .bgbl26_2016 tag then none
  else some (if busseOffen then kontenauskunftZulaessig vermoegenAnzunehmen else .nichtGeregelt)

/-- Aufschub der ganzen Zahlung ohne Raten nach § 409a Abs 1 StPO (über § 14 Abs 1). Ob die Vorschrift neben § 27 für Verbände gilt,
    ist offen (siehe Spannungen); ohne Antrag oder unbillige Härte besteht sie auch dann nicht. -/
def vbvgAufschubNachP409a (antrag : Bool) (unbilligHart : Wertung) : Ausgang :=
  match aufschubZuGewaehren .keine .geldstrafe antrag unbilligHart with
  | .nichtGeregelt => .nichtGeregelt
  | _ => .offen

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

/-- **Satz (Abs 1):** Zustellung am 1. Dezember 2026: Frist bis 15.; am 15. noch keine Einbringung, am 16. schon, nach Zahlung nie. -/
theorem vbvgZahlung_faelle :
    let z := AVG.Fristen.tagNr 2026 12 1
    vbvgZahlungsfristEnde Fristende.kalender2026 z = AVG.Fristen.tagNr 2026 12 15 ∧
    vbvgEinbringung Fristende.kalender2026 z (z + 14) false .ohneAufschub = .nein ∧
    vbvgEinbringung Fristende.kalender2026 z (z + 15) false .ohneAufschub = .ja ∧
    vbvgEinbringung Fristende.kalender2026 z (z + 100) true .ohneAufschub = .nein := by
  decide

/-- **Satz (Abs 1 Satz 2, Abs 2, 3):** Aufschub und Raten verschieben die Einbringung; zwei Raten im Verzug machen alles fällig, eine
    lässt die Frage offen. -/
theorem vbvgEinbringung_aufschub_und_raten :
    let z := AVG.Fristen.tagNr 2026 12 1
    let k := Fristende.kalender2026
    vbvgEinbringung k z (z + 100) false (.aufgeschoben (z + 180) false) = .nein ∧
    vbvgEinbringung k z (z + 180) false (.aufgeschoben (z + 180) false) = .nein ∧
    vbvgEinbringung k z (z + 181) false (.aufgeschoben (z + 180) false) = .ja ∧
    vbvgEinbringung k z (z + 100) false (.aufgeschoben (z + 180) true) = .ja ∧
    vbvgEinbringung k z (z + 14) false (.aufgeschoben (z + 180) true) = .nein ∧
    vbvgEinbringung k z (z + 15) false (.aufgeschoben (z + 180) true) = .ja ∧
    vbvgEinbringung k z (z + 100) false (.raten 0 (z + 700)) = .nein ∧
    vbvgEinbringung k z (z + 100) false (.raten 1 (z + 700)) = .offen ∧
    vbvgEinbringung k z (z + 100) false (.raten 2 (z + 700)) = .ja ∧
    vbvgEinbringung k z (z + 701) false (.raten 0 (z + 700)) = .ja ∧
    vbvgEinbringung k z (z + 700) false (.raten 0 (z + 700)) = .nein ∧
    vbvgEinbringung k z (z + 100) true (.raten 2 (z + 700)) = .nein := by
  decide

/-- **Satz (§ 409a StPO):** Ohne Antrag oder unbillige Härte kein Aufschub ohne Raten, sonst ist er offen. -/
theorem vbvgAufschubNachP409a_faelle :
    vbvgAufschubNachP409a true .ja = .offen ∧ vbvgAufschubNachP409a true .offen = .offen ∧
    vbvgAufschubNachP409a true .nein = .nichtGeregelt ∧ vbvgAufschubNachP409a false .ja = .nichtGeregelt := by
  decide

/-- **Satz (Abs 1 Satz 3, Abs 2, 3):** Stichtag, Voraussetzungen der Kontenauskunft, die Grenzen sechs Monate und 24 Monate, der Antrag. -/
theorem vbvgAufschub_grenzen :
    vbvgKontenauskunft ⟨2016, 7, 31⟩ true .ja = none ∧ vbvgKontenauskunft ⟨2016, 8, 1⟩ true .ja = some .besteht ∧
    vbvgKontenauskunft ⟨2016, 8, 1⟩ false .ja = some .nichtGeregelt ∧ vbvgKontenauskunft ⟨2016, 8, 1⟩ true .offen = some .offen ∧
    vbvgKontenauskunft ⟨2016, 8, 1⟩ true .nein = some .nichtGeregelt ∧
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
