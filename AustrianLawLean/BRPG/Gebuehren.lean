import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Berufsreifeprüfung: Abgeltung und Prüfungsgebühr (§ 11 BRPG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Berufsreifeprüfungsgesetz (BRPG), BGBl. I Nr. 68/1997
(Gesetzesnummer `10010064`): § 11 (`NOR40197025`, seit 1. Jänner 2019).

Zitate:
* **§ 11 Abs 1 BRPG:** „Dem Vorsitzenden, den Prüfern und dem Schriftführer der an öffentlichen Schulen eingerichteten
  Prüfungskommissionen sowie dem von der Bildungsdirektion gemäß § 8a Abs. 1 bestellten Vorsitzenden und Prüfern, sofern
  sie aus dem öffentlichen Schulwesen kommen, gebührt eine Abgeltung gemäß dem Prüfungstaxengesetz –
  Schulen/Pädagogische Hochschulen, BGBl. Nr. 314/1976, nach Maßgabe der für Externistenreifeprüfungen vorgesehenen
  Abgeltung. Dabei gilt die in Form einer Projektarbeit (§ 3 Abs. 3 Z 2) abgelegte Teilprüfung im Rahmen der Prüfung
  über den Fachbereich als schriftliche Klausurarbeit im Sinne der zitierten Bestimmung.“
* **§ 11 Abs 2 BRPG:** „Bei Ablegung der (Teil)Prüfung an einer öffentlichen Schule hat der Prüfungskandidat vor Antritt
  zur Prüfung eine Prüfungsgebühr in der Höhe der gemäß Abs. 1 vorgesehenen Prüfungstaxen zu entrichten. Bei Ablegung
  von Teilprüfungen im Rahmen von anerkannten Lehrgängen bzw. im Rahmen der Lehrabschlussprüfung über vierjährige
  Lehrberufe hat der Berufsreifeprüfungsabsolvent vor Antritt zur Prüfung eine Prüfungsgebühr in der Höhe der für die
  Vorsitzführung gemäß Abs. 1 vorgesehenen Prüfungstaxe zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 11 ist seit 1. September 2008 (`NOR40100910`) in diesem Aufbau (Abs 1 und 2 wie heute); geändert haben sich der Name
des Prüfungstaxengesetzes (21. Mai 2011, `NOR40128631`) und die Behörde (Landesschulrat, seit 1. Jänner 2019
Bildungsdirektion). `gebuehr` und `abgeltung` nehmen den Tag der Prüfung als `stichtag`; für Tage vor dem 1. September
2008 gibt das Modell nichts an.

## Rechtsprechung

Abfrage am 26. Dezember 2026 (`BRPG 1997 §11`, VwGH, VfGH, LVwG): 0 Rechtssätze. Entscheidungstexte: nur die in `BRPG.Widerspruch` genannten Suchen; die Treffer sind, soweit nicht dort genannt, nicht gelesen.

## Annahmen

1. **Die Höhe der Prüfungstaxen** steht im Prüfungstaxengesetz und ist hier eine Eingabe (`Taxen`, in Cent).
2. **‚In der Höhe der gemäß Abs. 1 vorgesehenen Prüfungstaxen‘** ist die Summe der Taxen für Vorsitz, Prüfer und
   Schriftführung der Kommission.

## Befunde

* **Im Lehrgang und in der Lehrabschlussprüfung zahlt man nur die Taxe des Vorsitzes** (`lehrgang_nur_vorsitz`).
* **Für die Kommissionen nach § 8a** nennt Abs 1 nur Vorsitz und Prüfer, und nur aus dem öffentlichen Schulwesen, keinen
  Schriftführer (`abgeltung_8a_nur_oeffentlich`).
* **Private höhere Schulen mit Öffentlichkeitsrecht** können zuständig sein (§ 4 Abs 1), § 11 Abs 2 nennt für sie aber keine
  Gebühr: `none`.

## Nicht modelliert

* Die Beträge und die Berechnung nach dem Prüfungstaxengesetz, Rückzahlung bei Nichtantritt, Befreiungen.
* Die sinngemäße Anwendung des § 11 Abs 1 auf die Teilprüfung im Rahmen der Lehrabschlussprüfung (§ 4 Abs 3 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 BRPG (Abgeltung der Kommission und Prüfungsgebühr) | `abgeltung_8a_nur_oeffentlich`, `gebuehr_ausgaenge`

namespace AustrianLawLean.BRPG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Wo die (Teil-)Prüfung abgelegt wird. -/
inductive Ort where
  /-- an einer öffentlichen Schule -/
  | oeffentlicheSchule
  /-- im Rahmen eines anerkannten Lehrgangs -/
  | lehrgang
  /-- im Rahmen der Lehrabschlussprüfung über einen vierjährigen Lehrberuf -/
  | lehrabschluss
  /-- an einer privaten Schule mit Öffentlichkeitsrecht -/
  | privatschule
  deriving DecidableEq, Repr

/-- Die Prüfungstaxen nach dem Prüfungstaxengesetz je Funktion, in Cent. -/
structure Taxen where
  vorsitz : Nat
  pruefer : Nat
  schriftfuehrung : Nat

/-- § 11 Abs 2: Prüfungsgebühr in Cent; `none`, wo das Gesetz keine nennt. -/
def gebuehr (stichtag : Datum) (o : Ort) (t : Taxen) : Option Nat :=
  if Datum.lt stichtag ⟨2008, 9, 1⟩ then none
  else match o with
    | .oeffentlicheSchule => some (t.vorsitz + t.pruefer + t.schriftfuehrung)
    | .lehrgang | .lehrabschluss => some t.vorsitz
    | .privatschule => none

/-- Im Lehrgang und in der Lehrabschlussprüfung nur die Vorsitztaxe (ausgewiesen: entfaltet `gebuehr`). -/
theorem lehrgang_nur_vorsitz (s : Datum) (t u : Taxen) (h : t.vorsitz = u.vorsitz) :
    gebuehr s .lehrgang t = gebuehr s .lehrgang u ∧ gebuehr s .lehrabschluss t = gebuehr s .lehrabschluss u := by
  simp [gebuehr, h]

/-- Wer ablegt, zahlt im Lehrgang nie mehr als an der öffentlichen Schule (ausgewiesen: folgt aus `gebuehr`). -/
theorem lehrgang_nie_teurer_als_schule (s : Datum) (t : Taxen) (a b : Nat)
    (ha : gebuehr s .lehrgang t = some a) (hb : gebuehr s .oeffentlicheSchule t = some b) : a ≤ b := by
  unfold gebuehr at ha hb
  split at ha
  · simp at ha
  · next h =>
    simp only [h] at hb
    simp at ha hb
    omega

def musterTaxen : Taxen := ⟨1500, 2000, 700⟩

theorem gebuehr_ausgaenge :
    gebuehr ⟨2026, 12, 26⟩ .oeffentlicheSchule musterTaxen = some 4200 ∧
    gebuehr ⟨2026, 12, 26⟩ .lehrgang musterTaxen = some 1500 ∧
    gebuehr ⟨2026, 12, 26⟩ .lehrabschluss musterTaxen = some 1500 ∧
    gebuehr ⟨2026, 12, 26⟩ .privatschule musterTaxen = none ∧
    gebuehr ⟨2008, 8, 31⟩ .oeffentlicheSchule musterTaxen = none ∧
    gebuehr ⟨2008, 9, 1⟩ .oeffentlicheSchule musterTaxen = some 4200 := by decide

/-! ## Wem eine Abgeltung gebührt (Abs 1) -/

inductive Funktion where
  | vorsitz
  | pruefer
  | schriftfuehrung
  deriving DecidableEq, Repr

/-- In welcher Kommission die Person tätig ist. -/
inductive Kommission where
  /-- an einer öffentlichen Schule eingerichtet -/
  | oeffentlicheSchule
  /-- von der Bildungsdirektion nach § 8a Abs 1 bestellt -/
  | lehrgang8a (ausOeffentlichemSchulwesen : Bool)
  /-- eine andere Kommission -/
  | andere
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Gebührt eine Abgeltung nach dem Prüfungstaxengesetz? `none`, wo Abs 1 nichts sagt. -/
def abgeltung (stichtag : Datum) (k : Kommission) (f : Funktion) : Option Bool :=
  if Datum.lt stichtag ⟨2008, 9, 1⟩ then none
  else match k, f with
    | .oeffentlicheSchule, _ => some true
    | .lehrgang8a oeff, .vorsitz => some oeff
    | .lehrgang8a oeff, .pruefer => some oeff
    | .lehrgang8a _, .schriftfuehrung => none
    | .andere, _ => none

/-- **Bei Lehrgängen nur für Personen aus dem öffentlichen Schulwesen**, und nur für Vorsitz und Prüfer. -/
theorem abgeltung_8a_nur_oeffentlich (s : Datum) (oeff : Bool) (f : Funktion)
    (h : abgeltung s (.lehrgang8a oeff) f = some true) : oeff = true ∧ f ≠ .schriftfuehrung := by
  unfold abgeltung at h
  split at h
  · simp at h
  · cases f <;> simp_all

example : abgeltung ⟨2026, 12, 26⟩ (.lehrgang8a true) .pruefer = some true ∧
    abgeltung ⟨2026, 12, 26⟩ (.lehrgang8a false) .vorsitz = some false ∧
    abgeltung ⟨2026, 12, 26⟩ (.lehrgang8a true) .schriftfuehrung = none ∧
    abgeltung ⟨2026, 12, 26⟩ .oeffentlicheSchule .schriftfuehrung = some true ∧
    abgeltung ⟨2026, 12, 26⟩ .andere .vorsitz = none := by decide

end AustrianLawLean.BRPG.Gebuehren
