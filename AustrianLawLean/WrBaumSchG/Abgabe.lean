import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WrBaumSchG.Bewilligung

/-!
# Wiener Baumschutzgesetz: Ausgleichsabgabe (§ 9 Abs 1 und 3 bis 5, § 14)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). § 9 `LWI40016883` (bis 31. 12. 2026) und
`LWI40018471` (ab 1. 1. 2027); frühere Fassung `LWI40005409` (abgefragt mit Stand 1. 6. 2023).

Zitate:
* **§ 9 Abs 1:** „Wird eine Bewilligung zur Entfernung von Bäumen erteilt, ohne daß die Verpflichtung zur Ersatzpflanzung oder
  Umpflanzung voll erfüllt werden kann und ist dies mit Bescheid (§ 6 Abs. 5) festgestellt, so hat der Träger der Bewilligung nach
  Maßgabe der folgenden Absätze eine Ausgleichsabgabe zu entrichten.“
* **§ 9 Abs 4:** „Die Ausgleichsabgabe wird nach Rechtskraft des Bescheides gemäß § 5 Abs. 3 und § 6 Abs. 5 mit gesondertem
  Abgabenbescheid bemessen.“
* **§ 9 Abs 5 Satz 1 bis 4:** „Erlischt die Bewilligung nach diesem Gesetz durch ausdrücklichen Verzicht, so steht ein Anspruch auf
  zinsenfreie Erstattung des entrichteten Abgabebetrages zu. Der Anspruch auf Erstattung geht unter, wenn er nicht spätestens bis
  zum Ablauf des Kalenderjahres geltend gemacht wird, das auf den Verzicht folgt. Anspruchsberechtigt ist, wer die Abgabe
  entrichtet hat. Andere Personen, die die Erstattung beantragen, müssen den Übergang des Anspruches auf sich nachweisen.“
* **§ 9 Abs 3c** (`LWI40016883`): „Die Kundmachung einer Valorisierung nach Abs. 3b kann bis zu vier Monate nach dem in Abs. 3b
  vorgesehenen Inkrafttretenszeitpunkt erfolgen. Die Kundmachung tritt in diesem Fall rückwirkend mit dem in Abs. 3b vorgesehenen
  Inkrafttretenszeitpunkt in Kraft.“
* **§ 9 Abs 3 früher** (`LWI40005409`): „Der Einheitssatz beträgt 1 090 Euro.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS).

## Geltungsbeginn

§ 9 in der Fassung LGBl. Nr. 19/2024 gilt rückwirkend ab 15. 1. 2024 (§ 19 Abs 4). `satzAm` gibt davor den Betrag der
Vorfassung (ab 2014 belegt), davor `none`; ab dem 1. 1. 2028 ebenfalls `none`, weil nach § 9 Abs 3a und 3b eine weitere
Valorisierung in Kraft treten kann, die noch nicht kundgemacht ist. Vom 15. 1. 2024 bis Ende 2027 stimmt `satzAm` mit
`Bewilligung.einheitssatz` überein (`satzAm_wie_einheitssatz`); `einheitssatz` gibt auch für spätere Jahre 5.230 Euro, ohne
eine mögliche spätere Valorisierung zu kennen.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BaumschutzG Wr"` bei `Vwgh`, `Vfgh` und `Justiz` (siehe `WrBaumSchG.Ersatz`).

* VwGH 12. 9. 2005, 2005/10/0059, ECLI:AT:VWGH:2005:2005100059.X03: eine Ausgleichsabgabe darf nur vorgeschrieben werden, wenn
  die Ersatzpflanzung nicht oder nicht ausreichend möglich ist und dies bescheidmäßig festgestellt wurde.
* VwGH 26. 1. 1996, 95/17/0602, ECLI:AT:VWGH:1996:1995170602.X01: Die Abgabenbehörde ist an die Feststellung gebunden, um welche
  Zahl die Ersatzpflanzungen zurückbleiben.
* VwGH 12. 12. 1986, 84/17/0106, ECLI:AT:VWGH:1986:1984170106.X03 und X04: Im Fall des § 14 Abs 1 geht kein Feststellungsbescheid
  voraus; der Abgabenanspruch entsteht mit der Rechtskraft des Bewilligungsbescheides, ohne einen solchen mit der tatsächlichen
  Schlägerung.
* VwGH 28. 1. 1977, 0561/76, ECLI:AT:VWGH:1977:1976000561.X03: Eine neue Abgabe trifft nur Vorgänge, die nach dem Inkrafttreten
  verwirklicht werden.

## Befunde

* **Der Betrag hängt am Tag, an dem der Anspruch entsteht (`satz_wechsel`):** 1.090 Euro bis 14. 1. 2024, 5.000 Euro bis Ende
  2026, 5.230 Euro im Jahr 2027 (*Lesart:* der bei Entstehung geltende Satz).
* **Ohne Feststellung keine Abgabe nach § 9 Abs 1 (`ohne_feststellung_keine_abgabe`, ausgewiesen)**, im Fall des § 14 aber sehr wohl.
* **Verzicht ist nicht Zeitablauf (`erstattung`):** Abs 5 gibt die Erstattung beim Erlöschen „durch ausdrücklichen
  Verzicht“; erlischt die Bewilligung nach zwei Jahren ohne Entfernung (§ 5 Abs 6), regelt Abs 5 nichts.
* **Die Kundmachung darf verspätet sein (`kundmachung_grenze`):** bis zum 1. Mai ist sie rückwirkend; der 1. Mai ist ein Feiertag,
  ob bis zum nächsten Werktag noch genügt, lässt das Modell offen.

**Annahmen und Lesarten:**
* *Lesart (Entstehung und Satz):* Anzuwenden ist der Satz, der am Tag der Entstehung des Abgabenanspruchs gilt. Das Gesetz sagt das
  nicht; die Rechtsprechung (0561/76) sagt nur, dass eine neue Abgabe spätere Vorgänge trifft.
* *Lesart (Abs 3c):* „bis zu vier Monate nach“ dem 1. Jänner endet am 1. Mai (§ 902 ABGB). Was bei noch späterer Kundmachung
  gilt, steht nicht im Gesetz.

## Nicht modelliert

* § 9 Abs 2 (Zweckbindung der Erträgnisse, Zuschüsse an Private), Abs 3a und 3b in `Bewilligung`; die Verjährung der Abgabe und
  Zahlungserleichterungen (Abgabenverfahrensrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 Wiener Baumschutzgesetz | `satz_wechsel`, `festsetzung_faelle`, `kundmachung_grenze`

namespace AustrianLawLean.WrBaumSchG.Abgabe

open Grundlagen.Wertung Grundlagen

/-- § 9 Abs 3 (mit den Vorfassungen): Einheitssatz in Cent am Stichtag (*Lesart*: der bei Entstehung des Anspruchs geltende). `none` vor 2014 und ab 2028. -/
def satzAm (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2024, 1, 15⟩ then some 109000
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then some 500000
  else if Datum.lt stichtag ⟨2028, 1, 1⟩ then some 523000
  else none

/-- Befund: Die vier Grenzen des Satzes, beidseitig. -/
theorem satz_wechsel :
    satzAm ⟨2013, 12, 31⟩ = none ∧ satzAm ⟨2014, 1, 1⟩ = some 109000 ∧ satzAm ⟨2024, 1, 14⟩ = some 109000 ∧
    satzAm ⟨2024, 1, 15⟩ = some 500000 ∧ satzAm ⟨2026, 12, 31⟩ = some 500000 ∧ satzAm ⟨2027, 1, 1⟩ = some 523000 ∧
    satzAm ⟨2027, 12, 31⟩ = some 523000 ∧ satzAm ⟨2028, 1, 1⟩ = none := by
  decide

/-- Befund: Von der Neufassung bis Ende 2027 gibt `satzAm` genau den Satz von `Bewilligung.einheitssatz`. -/
theorem satzAm_wie_einheitssatz (d : Datum) (h1 : Datum.lt d ⟨2024, 1, 15⟩ = false) (h2 : Datum.lt d ⟨2028, 1, 1⟩ = true)
    (h0 : Datum.lt d ⟨2014, 1, 1⟩ = false) : satzAm d = Bewilligung.einheitssatz d := by
  unfold satzAm Bewilligung.einheitssatz
  simp only [h0, h1, h2]
  cases Datum.lt d ⟨2027, 1, 1⟩ <;> rfl

/-! ## Entstehung und Festsetzung -/

/-- § 9 Abs 4 mit VwGH 84/17/0106: Tag, an dem der Abgabenanspruch entsteht: die Rechtskraft des Bewilligungsbescheides; ergeht
    keiner (Fall des § 14), die tatsächliche Schlägerung. `none`: noch nicht entstanden. -/
def entstehung (bewilligungRechtskraft schlaegerung : Option Datum) (ohneBescheid : Bool) : Option Datum :=
  if ohneBescheid then schlaegerung else bewilligungRechtskraft

/-- Befund: Mit Bescheid zählt dessen Rechtskraft, nicht das Fällen; ohne Bescheid das Fällen. -/
theorem entstehung_faelle :
    entstehung (some ⟨2027, 2, 1⟩) (some ⟨2026, 11, 1⟩) false = some ⟨2027, 2, 1⟩ ∧
    entstehung none (some ⟨2026, 11, 1⟩) true = some ⟨2026, 11, 1⟩ ∧
    entstehung none none false = none := by
  decide

/-- Auf welchem Weg die Abgabe vorgeschrieben wird. -/
inductive Grundlage where
  /-- § 9 Abs 1: Bewilligung; `fehlend` ist die nach § 6 Abs 5 festgestellte Zahl, `none` ohne Feststellungsbescheid. -/
  | bewilligung (fehlend : Option Nat)
  /-- § 14 Abs 1: Entfernen ohne Bewilligung; `fehlend` beurteilt die Abgabenbehörde selbst. -/
  | paragraph14 (fehlend : Nat)
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 3, § 14: Die Zahl der fehlenden Bäume, für die eine Abgabe anfällt; `none`: keine Grundlage (ohne
    Feststellungsbescheid darf die Behörde im Bewilligungsfall keine Abgabe vorschreiben, VwGH 2005/10/0059). -/
def fehlzahl : Grundlage → Option Nat
  | .bewilligung f => f
  | .paragraph14 n => some n

/-- Die Abgabe in Cent zum Satz des Entstehungstags (*Lesart*); `none`: keine Grundlage oder kein belegter Satz. -/
def festsetzung (g : Grundlage) (entstanden : Datum) : Option Nat :=
  match fehlzahl g, satzAm entstanden with
  | some n, some s => some (s * n)
  | _, _ => none

/-- Ausgewiesen (entfaltet die Definition): Fehlt der Feststellungsbescheid, gibt es im Bewilligungsfall an keinem Tag eine Abgabe. -/
theorem ohne_feststellung_keine_abgabe (d : Datum) : festsetzung (.bewilligung none) d = none := by
  unfold festsetzung fehlzahl
  cases satzAm d <;> rfl

/-- Befund: Zwei fehlende Bäume kosten je nach Tag 2.180, 10.000 oder 10.460 Euro, ob festgestellt oder nach § 14 beurteilt. -/
theorem festsetzung_faelle :
    festsetzung (.bewilligung (some 2)) ⟨2020, 6, 1⟩ = some 218000 ∧
    festsetzung (.bewilligung (some 2)) ⟨2026, 6, 1⟩ = some 1000000 ∧
    festsetzung (.paragraph14 2) ⟨2027, 6, 1⟩ = some 1046000 ∧
    festsetzung (.paragraph14 2) ⟨2028, 6, 1⟩ = none ∧
    festsetzung (.bewilligung (some 0)) ⟨2026, 6, 1⟩ = some 0 := by
  decide

/-! ## § 9 Abs 5: Erstattung -/

/-- Wie die Bewilligung erloschen ist. -/
inductive Erloeschen where
  /-- Durch ausdrücklichen Verzicht. -/
  | verzicht
  /-- Durch Zeitablauf ohne Entfernung (§ 5 Abs 6). -/
  | zeitablauf
  deriving DecidableEq, Repr

/-- Wer die Erstattung beantragt. -/
inductive Antragsteller where
  /-- Wer die Abgabe entrichtet hat. -/
  | zahler
  /-- Eine andere Person; die Wertung sagt, ob sie den Übergang des Anspruchs nachgewiesen hat. -/
  | andere (uebergangNachgewiesen : Wertung)
  deriving DecidableEq, Repr

/-- Ausgang eines Erstattungsantrags. -/
inductive Erstattung where
  /-- Anspruch auf zinsenfreie Erstattung. -/
  | zinsenfrei
  /-- Nicht spätestens bis zum Ablauf des Folgejahres geltend gemacht: untergegangen. -/
  | untergegangen
  /-- Der Antragsteller ist nicht anspruchsberechtigt. -/
  | nichtBerechtigt
  /-- Übergang des Anspruchs nicht geklärt, oder das Jahresende fällt auf ein Wochenende und der Antrag kommt bis zum
      nächsten Werktag. -/
  | offen
  /-- Kein ausdrücklicher Verzicht: § 9 Abs 5 regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 9 Abs 5: `verzichtAm` ist der Tag des Verzichts, `geltend` der Tag der Geltendmachung (nicht vor dem Verzicht).
    Fällt der 31. Dezember des Folgejahres auf einen freien Tag, ist der Antrag bis zum nächsten Werktag `offen` (*Lesart*:
    ob § 108 Abs 3 BAO die Frist verschiebt, wurde nicht im RIS gelesen). -/
def erstattung (e : Erloeschen) (wer : Antragsteller) (verzichtAm geltend : Datum) : Erstattung :=
  match e with
  | .zeitablauf => .nichtGeregelt
  | .verzicht =>
    let ende := Grundlagen.Fristende.Regel.avg33.ende Grundlagen.Fristende.argKalender
      (Datum.toTag ⟨verzichtAm.jahr + 1, 12, 31⟩)
    if Bewilligung.erstattungRechtzeitig verzichtAm geltend then
      match wer with
      | .zahler => .zinsenfrei
      | .andere .ja => .zinsenfrei
      | .andere .nein => .nichtBerechtigt
      | .andere .offen => .offen
    else if ende.spaet < Datum.toTag geltend then .untergegangen
    else if wer = .andere .nein then .nichtBerechtigt
    else .offen

/-- Ausgewiesen (entfaltet die Definition): Für den Zeitablauf trifft § 9 Abs 5 keine Anordnung. -/
theorem erloschen_ohne_verzicht (wer : Antragsteller) (v g : Datum) : erstattung .zeitablauf wer v g = .nichtGeregelt := rfl

/-- Befund: Der Verzicht 2026 und die Frist bis 31. 12. 2027, dazu jeder Antragsteller. -/
theorem erstattung_faelle :
    erstattung .verzicht .zahler ⟨2026, 3, 1⟩ ⟨2027, 12, 31⟩ = .zinsenfrei ∧
    erstattung .verzicht .zahler ⟨2026, 3, 1⟩ ⟨2028, 1, 1⟩ = .untergegangen ∧
    erstattung .verzicht (.andere .ja) ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ = .zinsenfrei ∧
    erstattung .verzicht (.andere .nein) ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ = .nichtBerechtigt ∧
    erstattung .verzicht (.andere .offen) ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ = .offen := by
  decide

/-- Befund: Verzicht 2027: Der 31. 12. 2028 ist ein Sonntag, der 1. 1. ein Feiertag; der 2. 1. 2029 ist `offen`, der 3. 1.
    zu spät. -/
theorem erstattung_wochenende :
    erstattung .verzicht .zahler ⟨2027, 3, 1⟩ ⟨2028, 12, 31⟩ = .zinsenfrei ∧
    erstattung .verzicht .zahler ⟨2027, 3, 1⟩ ⟨2029, 1, 2⟩ = .offen ∧
    erstattung .verzicht .zahler ⟨2027, 3, 1⟩ ⟨2029, 1, 3⟩ = .untergegangen ∧
    erstattung .verzicht (.andere .nein) ⟨2027, 3, 1⟩ ⟨2029, 1, 2⟩ = .nichtBerechtigt := by
  decide +kernel

/-! ## § 9 Abs 3c: Verspätete Kundmachung -/

/-- Wirkung der Kundmachung einer Valorisierung. -/
inductive Kundmachung where
  /-- Rechtzeitig vor dem 1. Jänner oder verspätet, aber rückwirkend mit dem 1. Jänner. -/
  | wirktAbErstemJaenner
  /-- Nach dem 1. Mai, aber noch bis zum nächsten Werktag: ob das Fristende verschoben wird, ist offen. -/
  | offen
  /-- Später: das Gesetz sagt nichts. -/
  | nichtGeregelt
  /-- Anpassung vor dem 1. 1. 2026: Nach Abs 3a ist der erste Stichtag der 30. 6. 2025, die erste mögliche Anpassung also
      der 1. 1. 2026. -/
  | nichtBelegt
  deriving DecidableEq, Repr

/-- § 9 Abs 3b und 3c: Kundmachung am Tag `am` für die Anpassung zum 1. 1. des Jahres `jahr` (ab 2026). -/
def kundmachungWirkung (jahr : Nat) (am : Datum) : Kundmachung :=
  if jahr < 2026 then .nichtBelegt else
  let ende := Grundlagen.Fristende.Regel.avg33.ende Grundlagen.Fristende.argKalender (Datum.toTag ⟨jahr, 5, 1⟩)
  if Datum.le am ⟨jahr, 5, 1⟩ then .wirktAbErstemJaenner
  else if Datum.toTag am ≤ ende.spaet then .offen
  else .nichtGeregelt

/-- Befund: Die Grenze der vier Monate. -/
theorem kundmachung_grenze :
    kundmachungWirkung 2027 ⟨2026, 12, 1⟩ = .wirktAbErstemJaenner ∧
    kundmachungWirkung 2027 ⟨2027, 5, 1⟩ = .wirktAbErstemJaenner ∧
    kundmachungWirkung 2027 ⟨2027, 5, 3⟩ = .offen ∧
    kundmachungWirkung 2027 ⟨2027, 5, 4⟩ = .nichtGeregelt ∧
    kundmachungWirkung 2025 ⟨2025, 3, 1⟩ = .nichtBelegt ∧
    kundmachungWirkung 2026 ⟨2026, 3, 1⟩ = .wirktAbErstemJaenner := by
  decide +kernel

end AustrianLawLean.WrBaumSchG.Abgabe
