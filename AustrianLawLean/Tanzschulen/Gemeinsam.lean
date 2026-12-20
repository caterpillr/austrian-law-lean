import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LandesProstitution.Gemeinsam

/-!
# Gemeinsame Bausteine der Tanzschulgesetze (Strafe, Untersagungsfrist, Fortführung, Berechtigung)

Hilfsmodul für `WrTanzG`, `OoeTanzG` und `StmkTanzG`. Es zitiert keine Norm selbst; die Gesetzestexte stehen in den Dateiköpfen der drei
Module. Hier liegt, was mehrere Länder gleich rechnen:

* **Strafe:** Wien (§ 4 Abs 1 Z 1) und die Steiermark (§ 5 Abs 1 Z 1) nennen „eine drei Monate übersteigende Freiheitsstrafe“ und „mehr als 180 Tagessätze“. Die
  Freiheitsstrafe geht in ganzen Monaten und überzähligen Tagen ein (Tage unter einem Monat, höchstens 27); eine Eingabe mit mehr Tagen ist keine
  mögliche Eingabe und gibt `none` (`strafeUebersteigt`).
* **Untersagungsfrist:** Die Frist ab Einlangen oder Erhalt der vollständigen Anzeige (Wien: ein Monat, Steiermark: vier Monate) endet über
  `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`: bis zum rechnerischen Ende `ja`, nach dem auf den nächsten Werktag verschobenen
  Ende `nein`, dazwischen `offen`. Offen ist, ob § 33 Abs 2 AVG auf die Frist anzuwenden ist.
* **Fortführung durch Nachkommen:** „bis zur Vollendung des 24. Lebensjahres“ rechnet aus Geburtstag und Stichtag über `Grundlagen.Lebensalter`
  (`fortfuehrungAlter`). Die Lesart zum Bezug der Altersgrenze auf alle Gruppen ist eine Eingabe.
* **Praktische Antwort:** ein feststehender Ausschluss schlägt die Berechtigung (`berechtigtW`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Tanzschulen.Gemeinsam

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge zeitfolgeMitErledigung)

/-! ## Strafe -/

/-- Strafe aus einer Verurteilung: Freiheitsstrafe in ganzen Monaten und überzähligen Tagen (Tage unter einem Monat) oder Geldstrafe in Tagessätzen. -/
inductive Strafe where
  | freiheit (monate tage : Nat)
  | geld (tagessaetze : Nat)
  deriving DecidableEq, Repr

/-- „Drei Monate übersteigende Freiheitsstrafe“ (mehr als drei Monate, oder genau drei Monate und mindestens ein Tag) oder „mehr als 180 Tagessätze“.
`none`: eine Freiheitsstrafe mit 28 oder mehr überzähligen Tagen (keine mögliche Eingabe; die Strafe ist vorher in Monate und Tage umzurechnen, Strafen in Wochen oder Jahren
ebenso). -/
def strafeUebersteigt : Strafe → Option Bool
  | .freiheit monate tage =>
    if tage < 28 then some (decide (3 < monate ∨ (monate = 3 ∧ 0 < tage))) else none
  | .geld tagessaetze => some (decide (180 < tagessaetze))

/-- Die Grenzen auf beiden Seiten: drei Monate nicht, drei Monate und ein Tag schon; 180 Tagessätze nicht, 181 schon; 28 überzählige Tage sind keine mögliche Eingabe. -/
theorem tanz_strafe_grenze :
    strafeUebersteigt (.freiheit 3 0) = some false ∧ strafeUebersteigt (.freiheit 3 1) = some true ∧
    strafeUebersteigt (.freiheit 2 27) = some false ∧ strafeUebersteigt (.freiheit 4 0) = some true ∧
    strafeUebersteigt (.freiheit 3 28) = none ∧
    strafeUebersteigt (.geld 180) = some false ∧ strafeUebersteigt (.geld 181) = some true := by decide

/-! ## Lesart einer Voraussetzung -/

/-- Eine Voraussetzung, die der Wortlaut nicht nennt, deren Geltung aber eine Lesart sein kann: Die Lesart (`verlangt`) ist eine Eingabe. `ja`: das Merkmal ist verlangt, dann
zählt die Tatsache; `nein`: nicht verlangt, die Voraussetzung ist erfüllt; `offen`: die Voraussetzung ist erfüllt, wenn das Merkmal vorliegt, sonst offen. -/
def merkmal (verlangt : Wertung) (tatsache : Bool) : Wertung :=
  match verlangt with
  | .ja => Wertung.ofBool tatsache
  | .nein => .ja
  | .offen => if tatsache then .ja else .offen

/-- Liegt das Merkmal nicht vor, ist die Voraussetzung nur bei der Lesart ‚nicht verlangt‘ erfüllt; bei offener Lesart `offen`, bei ‚verlangt‘ `nein`. -/
theorem merkmal_lesarten :
    merkmal .ja false = .nein ∧ merkmal .nein false = .ja ∧ merkmal .offen false = .offen ∧
    merkmal .ja true = .ja ∧ merkmal .nein true = .ja ∧ merkmal .offen true = .ja := by decide

/-! ## Untersagungsfrist -/

/-- Wurde die Erteilung des Unterrichts binnen `monate` Monaten ab Einlangen (Erhalt) der vollständigen Anzeige untersagt? Eingaben: Einlangen, heutiger Tag und der Tag der
Untersagung (`none`: keine). Ohne Untersagung `nein`. `none`: eine Zeitfolge, die es nicht geben kann (Untersagung vor dem Einlangen oder nach dem heutigen Tag,
Einlangen nach dem heutigen Tag). -/
def untersagtBinnenMonaten (monate : Nat) (einlangen heute : Datum) (untersagtAm : Option Datum) : Option Wertung :=
  if zeitfolgeMitErledigung einlangen heute untersagtAm then
    some (match untersagtAm with
      | none => .nein
      | some u => Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einlangen monate) u)
  else none

/-- Ist die Frist von `monate` Monaten ab Einlangen am heutigen Tag abgelaufen? (`ja`: nach dem verschobenen Ende, `nein`: bis zum rechnerischen Ende, dazwischen `offen`.) -/
def fristAbgelaufen (monate : Nat) (einlangen heute : Datum) : Wertung :=
  Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einlangen monate) heute)

/-- Grenzen der Monatsfrist: Einlangen Montag, 1. 3. 2027, rechnerisches Ende Donnerstag, 1. 4.; Untersagung am 1. 4. ist binnen der Frist (`ja`), am 2. 4. nicht
(`nein`); ohne Untersagung ist die Frist am 1. 4. noch nicht, am 2. 4. abgelaufen. Endet die Frist an einem Samstag (Einlangen 13. 2. 2027, Ende 13. 3.), ist
die Untersagung am Montag, 15. 3. `offen` (Verschiebung nach § 33 Abs 2 AVG offen), am 16. 3. `nein`. Eine Untersagung vor dem Einlangen ist keine mögliche Eingabe. -/
theorem untersagungsfrist_grenze :
    untersagtBinnenMonaten 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ (some ⟨2027, 4, 1⟩) = some .ja ∧
    untersagtBinnenMonaten 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ (some ⟨2027, 4, 2⟩) = some .nein ∧
    untersagtBinnenMonaten 1 ⟨2027, 2, 13⟩ ⟨2027, 4, 20⟩ (some ⟨2027, 3, 15⟩) = some .offen ∧
    untersagtBinnenMonaten 1 ⟨2027, 2, 13⟩ ⟨2027, 4, 20⟩ (some ⟨2027, 3, 16⟩) = some .nein ∧
    untersagtBinnenMonaten 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ none = some .nein ∧
    untersagtBinnenMonaten 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ (some ⟨2027, 2, 1⟩) = none ∧
    fristAbgelaufen 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein ∧ fristAbgelaufen 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .ja ∧
    fristAbgelaufen 1 ⟨2027, 2, 13⟩ ⟨2027, 3, 15⟩ = .offen := by decide +kernel

/-- Die Frist von vier Monaten (Steiermark): Einlangen Montag, 1. 3. 2027, rechnerisches Ende Donnerstag, 1. 7.; eine Untersagung am 1. 7. ist binnen der Frist, am 2. 7. und nach fünf Monaten (1. 8.) nicht. -/
theorem vier_monate_grenze :
    untersagtBinnenMonaten 4 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 7, 1⟩) = some .ja ∧
    untersagtBinnenMonaten 4 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 7, 2⟩) = some .nein ∧
    untersagtBinnenMonaten 4 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 8, 1⟩) = some .nein := by decide +kernel

/-! ## Fortführung durch Nachkommen -/

/-- Wer fortführt: Kind, Wahlkind, Enkel oder Kind eines Wahlkindes. -/
inductive Nachkomme where
  | kind | wahlkind | enkel | kindDesWahlkindes
  deriving DecidableEq, Repr

/-- „Bis zur Vollendung des 24. Lebensjahres“: ob das Alter der Fortführung nicht entgegensteht, gerechnet aus Geburtstag und Stichtag über `Grundlagen.Lebensalter`.
Vor dem 24. Geburtstag `ja`, nach seinem Ablauf `nein`; am 24. Geburtstag selbst `offen` (ob das Lebensjahr mit Beginn oder mit Ablauf des Tages vollendet ist, entscheidet das
Gesetz nicht, `Lebensalter.vollendetAmAnfang` und `vollendetNachAblauf`). Die Lesart zum Satzbau (`grenzeFuerAlle`: gilt die Altersgrenze für alle genannten Gruppen oder nur für die
zuletzt genannte, die Kinder der Wahlkinder?) ist eine Eingabe; für die Kinder der Wahlkinder gilt die Grenze jedenfalls. Gilt die Grenze für die Gruppe nicht, steht das Alter nicht
entgegen (`ja`). `none`: Stichtag vor der Geburt oder kein Kalendertag. -/
def fortfuehrungAlter (grenzeFuerAlle : Wertung) (g : Nachkomme) (geburt stichtag : Datum) : Option Wertung :=
  if zeitfolge geburt stichtag then
    let grenzeGilt : Wertung := if g = .kindDesWahlkindes then .ja else grenzeFuerAlle
    let imAlter : Wertung :=
      if !Datum.vollendetAmAnfang geburt stichtag 24 then .ja
      else if !Datum.vollendetNachAblauf geburt stichtag 24 then .offen
      else .nein
    some (Wertung.oder (Wertung.nicht grenzeGilt) imAlter)
  else none

/-- Grenzen (Geburtstag 1. 3. 2003, 24. Geburtstag 1. 3. 2027): am Vortag `ja`, am Geburtstag `offen`, am Tag danach `nein`. Für ein Kind gilt bei der Lesart ‚Grenze nur
für die zuletzt genannte Gruppe‘ keine Grenze (`ja`), bei offener Lesart `offen` am Tag danach; für das Kind eines Wahlkindes gilt sie in jeder Lesart. -/
theorem fortfuehrung_alter_grenze :
    fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 2, 28⟩ = some .ja ∧
    fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    fortfuehrungAlter .nein .kind ⟨2003, 3, 1⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    fortfuehrungAlter .offen .kind ⟨2003, 3, 1⟩ ⟨2027, 3, 2⟩ = some .offen ∧
    fortfuehrungAlter .nein .kindDesWahlkindes ⟨2003, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2003, 2, 28⟩ = none := by decide +kernel

/-! ## Praktische Antwort -/

/-- Praktische Antwort auf „darf ich unterrichten?“: ein Ausschluss („darf nicht erteilt werden“, „jedenfalls ausgeschlossen“) geht der Berechtigung nach der Anzeige vor
(Feststehendes schlägt offen); ein offener Ausschluss lässt `ja` zu `offen` werden. -/
def berechtigtW (ausschluss berechtigt : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht ausschluss) berechtigt

/-- Steht der Ausschluss fest, ist die praktische Antwort `nein`, egal wie die Berechtigung lautet; steht er nicht fest und die Berechtigung `ja`, ist sie `ja`; bei
offenem Ausschluss und `ja` ist sie `offen`. -/
theorem berechtigtW_grenze (b : Wertung) :
    berechtigtW .ja b = .nein ∧ berechtigtW .nein .ja = .ja ∧ berechtigtW .offen .ja = .offen := by
  refine ⟨?_, by decide, by decide⟩
  cases b <;> rfl

end AustrianLawLean.Tanzschulen.Gemeinsam
