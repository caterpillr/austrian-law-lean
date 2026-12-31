import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# G-VBG 2012 Tirol: Grundausbildung und Dienstprüfung (§ 36)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung zum
31. Dezember 2026, gelesen am 30. Dezember 2026. Fassung: § 36 (`LTI40047855`, seit 1. August 2022).

**§ 36 Abs 2 G-VBG:** „Die Landesregierung hat den Vertragsbediensteten über Antrag der Gemeinde bzw. des
Gemeindeverbandes einem Ausbildungslehrgang zuzuweisen, wenn a) der Vertragsbedienstete in einem unbefristeten oder in
einem länger als auf drei Jahre befristeten Dienstverhältnis steht und b) die Absolvierung der Grundausbildung für die
Erfüllung der dienstlichen Aufgaben erforderlich ist.“

**§ 36 Abs 4:** „dabei ist eine mehr als zweimalige Wiederholung der Dienstprüfung oder einzelner Prüfungsteile nicht
zulässig.“

**§ 36 Abs 6:** „Die Landesregierung hat die Termine der Dienstprüfung mindestens zwei Monate vor dem ersten Prüfungstag im
Bote für Tirol kundzumachen.“ „Zur Dienstprüfung sind nur Vertragsbedienstete zuzulassen, die den Ausbildungslehrgang
absolviert haben. Dieser gilt auch dann als absolviert, wenn nicht mehr als ein Viertel des vorgesehenen Stundenausmaßes
versäumt wurde.“

**§ 36 Abs 7:** „Die Termine für die Teilprüfungen sind so festzulegen, dass die Dienstprüfung innerhalb von längstens sechs
Monaten abgelegt werden kann.“

**§ 36 Abs 8 lit b Z 7:** in der Verordnung die Bedingungen für eine Wiederholung, „wobei eine Gesamtprüfung sowie eine
Hausarbeit innerhalb von längstens zwölf Monaten und eine Teilprüfung innerhalb von längstens sechs Monaten wiederholbar
sein müssen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 30. Dezember 2026 in den Rechtssätzen (Norm ‚G-VBG § 36‘ bei VwGH und Justiz, ‚GVBG Tir 2012 § 36‘ beim LVwG) gesucht:
keine Treffer. Die Entscheidungstexte sind nicht durchsucht.

## Lesarten

* **Länger als drei Jahre:** nach Kalendertagen: Ein Dienstverhältnis vom 1. Jänner 2027 bis 31. Dezember 2029 dauert genau
  drei Jahre und ist nicht länger.
* **Kundmachungsfrist:** rückwärts gerechnete Frist; keine Verschiebung an Wochenenden. Ein Kundmachungstag mit höherer
  Tageszahl als der Prüfungstag, zu dem die zwei Monate nur durch Kürzen auf den Monatsletzten reichen, ist `offen`.
* **Sechs Monate (Abs 7):** gerechnet ab der ersten Teilprüfung; der Wortlaut nennt keinen Beginn.
* **Wiederholungsgrenze:** drei Antritte sind die erste Prüfung und zwei Wiederholungen.

## Geltungsbeginn

Die Funktionen rechnen die Fassung ab 1. August 2022 (`LTI40047855`). Davor durfte die vorläufige Zulassung zur
Dienstprüfung erfolgen, musste aber nicht (`LTI40043223`); frühere Tage geben `none`.

## Befunde

* **Wer höchstens ein Viertel der vorgesehenen Stunden versäumt, hat den Lehrgang absolviert (`hoechstens_viertel_absolviert`; die Grenze: `ein_viertel_genuegt`).**
* **Eine vierte Antrittsmöglichkeit gibt es nicht (`vierter_antritt_unzulaessig`).**

## Nicht modelliert

* Die Gemeinde-Grundausbildungsverordnung (LGBl. Nr. 79/2018) ist nur für die Wartefrist vor einer Wiederholung gelesen, siehe `TirGVBG.Wartefrist`; Lehrgänge, Prüfungsstoff und Senate sind nicht modelliert.
* @nicht-modelliert 20000488/p36/abs1: Einrichtung der Lehrgänge durch Verordnung.
* @nicht-modelliert 20000488/p36/abs2/s1/satz2: Antrag beim Bürgermeister im Dienstweg.
* @nicht-modelliert 20000488/p36/abs3: Vorläufige Zulassung mit der Zuweisung (keine Wahl).
* @nicht-modelliert 20000488/p36/abs4/satz1-3: Abschluss durch die Dienstprüfung und ihr Ziel.
* @nicht-modelliert 20000488/p36/abs5: Prüfungskommissionen.
* @nicht-modelliert 20000488/p36/abs6/satz4: Zuständigkeit für die Zulassung.
* @nicht-modelliert 20000488/p36/abs7/satz1-4: Form der Prüfung und Zusammensetzung der Senate.
* @nicht-modelliert 20000488/p36/abs8/satz1: Verordnungsauftrag.
* @nicht-modelliert 20000488/p36/abs8/lita: Katalog des Inhalts der Verordnung (Lehrgänge).
* @nicht-modelliert 20000488/p36/abs8/litb/satz1: Katalog des Inhalts der Verordnung (Prüfungen).
* @nicht-modelliert 20000488/p36/abs8/litb/z1: Katalog der Regelungsgegenstände.
* @nicht-modelliert 20000488/p36/abs8/litb/z2: Katalog der Regelungsgegenstände.
* @nicht-modelliert 20000488/p36/abs8/litb/z3: Katalog der Regelungsgegenstände.
* @nicht-modelliert 20000488/p36/abs8/litb/z4: Katalog der Regelungsgegenstände.
* @nicht-modelliert 20000488/p36/abs8/litb/z5: Katalog der Regelungsgegenstände.
* @nicht-modelliert 20000488/p36/abs8/litb/z6: Katalog der Regelungsgegenstände.
* @nicht-modelliert 20000488/p36/abs9: Ausnahmen durch die Grundausbildungsverordnung.
* @nicht-modelliert 20000488/p36/abs10: Anrechnung ohne Rechtsanspruch.
-/

-- Modultabelle: § 36 G-VBG 2012 (Tirol): Grundausbildung und Dienstprüfung | `ein_viertel_genuegt`, `vierter_antritt_unzulaessig`, `befristung_monoton`

namespace AustrianLawLean.TirGVBG.Grundausbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab 1. August 2022 rechnet das Modell. -/
def giltAbTag : Datum := ⟨2022, 8, 1⟩

/-- Ab diesem Tag rechnet das Modell. -/
def giltAb (tag : Datum) : Bool := Datum.le giltAbTag tag

/-- § 36 Abs 2 lit a: unbefristet (`letzter = none`) oder länger als drei Jahre befristet. -/
def dienstverhaeltnisGeeignet (beginn : Datum) (letzter : Option Datum) : Bool :=
  match letzter with
  | none => true
  | some l => Datum.lt (Datum.vortag (beginn.plusJahre 3)) l

/-- § 36 Abs 2: Hat die Landesregierung am Tag `tag` zuzuweisen? Wer schon eine Grundausbildung hat und nun eine Verwendung
    mit anderem Lehrgang bekommt, ist „unter diesen Voraussetzungen“ erneut zuzuweisen; das ändert hier nichts.
    @key 20000488/p36/abs2/satz1
    @key 20000488/p36/abs2/lita
    @key 20000488/p36/abs2/litb
    @key 20000488/p36/abs2/s1/satz1 -/
def zuweisung (tag : Datum) (antragDienstgeber : Bool) (beginn : Datum) (letzter : Option Datum) (erforderlich : Wertung) :
    Option Wertung :=
  if !giltAb tag then none
  else some (und (ofBool antragDienstgeber) (und (ofBool (dienstverhaeltnisGeeignet beginn letzter)) erforderlich))

/-- § 36 Abs 6 Sätze 2 und 3: Gilt der Lehrgang als absolviert, wenn von `stunden` vorgesehenen `versaeumt` versäumt
    wurden? Kein vorgesehenes Stundenausmaß oder mehr versäumt als vorgesehen: `none`. `.ja` nur für den Fall „nicht mehr als
    ein Viertel“; bei mehr Versäumtem gibt das Gesetz keine Fiktion. `.nein` bezieht sich nur auf diese Fiktion des § 36 Abs 6
    (die tatsächliche Absolvierung ist eine Frage der Verordnung).
    @key 20000488/p36/abs6/satz2
    @key 20000488/p36/abs6/satz3 -/
def alsAbsolviert (tag : Datum) (stunden versaeumt : Nat) : Option Wertung :=
  if !giltAb tag || stunden == 0 || decide (stunden < versaeumt) then none
  else some (ofBool (decide (4 * versaeumt ≤ stunden)))

/-- § 36 Abs 4: Ist ein weiterer Antritt zulässig, wenn die Prüfung (oder ein Prüfungsteil) schon `bisher`-mal abgelegt
    wurde? Nur die Grenze ‚nicht mehr als zweimalige Wiederholung‘.
    @key 20000488/p36/abs4/satz4 -/
def antrittImRahmen (tag : Datum) (bisher : Nat) : Option Bool :=
  if !giltAb tag then none else some (decide (bisher < 3))

/-- § 36 Abs 6 Satz 1: Wurde der Termin am Tag `kundmachung` rechtzeitig vor dem ersten Prüfungstag `pruefung` kundgemacht?
    @key 20000488/p36/abs6/satz1 -/
def kundmachungRechtzeitig (kundmachung pruefung : Datum) : Option Wertung :=
  if !giltAb kundmachung then none
  else
    some (if Datum.le kundmachung (DatumZurueck.monateZurueck pruefung 2) then .ja
      else if kundmachung.plusMonate 2 == pruefung then .offen
      else .nein)

/-- § 36 Abs 7 letzter Satz: Lassen die Termine der Teilprüfungen die Dienstprüfung innerhalb von längstens sechs Monaten
    ablegen? `ersteBis`: Tag der ersten, `letzte`: Tag der letzten Teilprüfung. Ob bis zum gleichbezeichneten Tag oder bis
    zum Vortag zu rechnen ist, ist offen.
    @key 20000488/p36/abs7/satz5 -/
def teiltermineImRahmen (erste letzte : Datum) : Option Wertung :=
  if !giltAb erste || Datum.lt letzte erste then none
  else
    let gleich := erste.plusMonate 6
    some (if Datum.lt letzte gleich then .ja else if Datum.lt gleich letzte then .nein else .offen)

/-- Art der Prüfung für die Wiederholungsfrist der Verordnung. -/
inductive Art where
  | gesamtpruefung
  | hausarbeit
  | teilpruefung
  deriving DecidableEq, Repr

/-- § 36 Abs 8 lit b Z 7: Hält eine Verordnungsregel die Grenze ein, nach der eine am `nichtBestanden` nicht bestandene
    Prüfung frühestens am `fruehestens` wiederholt werden kann? Gesamtprüfung und Hausarbeit müssen innerhalb von längstens
    zwölf, eine Teilprüfung innerhalb von längstens sechs Monaten wiederholbar sein. Am gleichbezeichneten Tag selbst: `.offen`.
    @key 20000488/p36/abs8/litb/z7 -/
def wiederholbarRechtzeitig (a : Art) (nichtBestanden fruehestens : Datum) : Option Wertung :=
  if !giltAb nichtBestanden then none
  else
    let gleich := match a with
      | .gesamtpruefung => nichtBestanden.plusJahre 1
      | .hausarbeit => nichtBestanden.plusJahre 1
      | .teilpruefung => nichtBestanden.plusMonate 6
    some (if Datum.lt fruehestens gleich then .ja else if Datum.lt gleich fruehestens then .nein else .offen)

/-! ## Sätze -/

/-- Genau ein Viertel versäumt gilt noch als absolviert, eine Stunde mehr nicht. -/
theorem ein_viertel_genuegt (t : Datum) (h : giltAb t = true) (v : Nat) (hv : 0 < v) :
    alsAbsolviert t (4 * v) v = some .ja ∧ alsAbsolviert t (4 * v) (v + 1) = some .nein := by
  have h0 : (4 * v == 0) = false := by simp; omega
  have h1 : decide (4 * v < v) = false := by simp; omega
  have h2 : decide (4 * v < v + 1) = false := by simp; omega
  have h4 : decide (4 * (v + 1) ≤ 4 * v) = false := by simp
  simp [alsAbsolviert, h, h0, h1, h2, h4, ofBool]

example : alsAbsolviert ⟨2027, 1, 1⟩ 200 50 = some .ja ∧ alsAbsolviert ⟨2027, 1, 1⟩ 200 51 = some .nein ∧
    alsAbsolviert ⟨2027, 1, 1⟩ 0 0 = none ∧ alsAbsolviert ⟨2027, 1, 1⟩ 100 101 = none ∧
    alsAbsolviert ⟨2022, 7, 31⟩ 100 0 = none := by decide +kernel

/-- Wer höchstens ein Viertel versäumt, hat den Lehrgang absolviert. -/
theorem hoechstens_viertel_absolviert (t : Datum) (h : giltAb t = true) (s v : Nat) (hs : 0 < s) (hv : 4 * v ≤ s) :
    alsAbsolviert t s v = some .ja := by
  have h0 : (s == 0) = false := by simp; omega
  have h1 : decide (s < v) = false := by simp; omega
  simp [alsAbsolviert, h, h0, h1, hv, ofBool]

example : alsAbsolviert ⟨2027, 1, 1⟩ 200 10 = some .ja := hoechstens_viertel_absolviert _ (by decide) _ _ (by omega) (by omega)

/-- Nach drei Antritten ist kein weiterer mehr zulässig. -/
theorem vierter_antritt_unzulaessig (t : Datum) (h : giltAb t = true) (n : Nat) (hn : 3 ≤ n) :
    antrittImRahmen t n = some false := by
  have : decide (n < 3) = false := by simp; omega
  simp [antrittImRahmen, h, this]

example : antrittImRahmen ⟨2027, 1, 1⟩ 2 = some true ∧ antrittImRahmen ⟨2027, 1, 1⟩ 3 = some false := by decide

/-- Eine längere Befristung schadet nie. -/
theorem befristung_monoton (beginn l l' : Datum) (hl : dienstverhaeltnisGeeignet beginn (some l) = true)
    (h : Datum.le l l' = true) : dienstverhaeltnisGeeignet beginn (some l') = true := by
  simp only [dienstverhaeltnisGeeignet, Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    beq_iff_eq] at *
  omega

example : dienstverhaeltnisGeeignet ⟨2027, 1, 1⟩ (some ⟨2029, 12, 31⟩) = false ∧
    dienstverhaeltnisGeeignet ⟨2027, 1, 1⟩ (some ⟨2030, 1, 1⟩) = true ∧
    dienstverhaeltnisGeeignet ⟨2027, 1, 1⟩ none = true := by decide +kernel

example : zuweisung ⟨2027, 2, 1⟩ true ⟨2027, 1, 1⟩ none .ja = some .ja ∧
    zuweisung ⟨2027, 2, 1⟩ false ⟨2027, 1, 1⟩ none .ja = some .nein ∧
    zuweisung ⟨2027, 2, 1⟩ true ⟨2027, 1, 1⟩ (some ⟨2029, 12, 31⟩) .ja = some .nein ∧
    zuweisung ⟨2027, 2, 1⟩ true ⟨2027, 1, 1⟩ none .offen = some .offen ∧
    zuweisung ⟨2022, 1, 1⟩ true ⟨2022, 1, 1⟩ none .ja = none := by decide +kernel

/-- Kundmachung am 1. März für eine Prüfung am 1. Mai genügt, am 2. März nicht; der 31. Juli zum 30. September ist offen,
    der 30. Juli genügt. -/
example : kundmachungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = some .ja ∧
    kundmachungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 5, 1⟩ = some .nein ∧
    kundmachungRechtzeitig ⟨2027, 7, 31⟩ ⟨2027, 9, 30⟩ = some .offen ∧
    kundmachungRechtzeitig ⟨2027, 7, 30⟩ ⟨2027, 9, 30⟩ = some .ja := by decide +kernel

example : teiltermineImRahmen ⟨2027, 1, 15⟩ ⟨2027, 7, 14⟩ = some .ja ∧ teiltermineImRahmen ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = some .offen ∧
    teiltermineImRahmen ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = some .nein ∧ teiltermineImRahmen ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = none := by
  decide +kernel

example : wiederholbarRechtzeitig .gesamtpruefung ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = some .ja ∧
    wiederholbarRechtzeitig .hausarbeit ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some .offen ∧
    wiederholbarRechtzeitig .teilpruefung ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = some .nein ∧
    wiederholbarRechtzeitig .teilpruefung ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = some .ja ∧
    wiederholbarRechtzeitig .teilpruefung ⟨2022, 1, 1⟩ ⟨2022, 2, 1⟩ = none := by decide +kernel

end AustrianLawLean.TirGVBG.Grundausbildung
