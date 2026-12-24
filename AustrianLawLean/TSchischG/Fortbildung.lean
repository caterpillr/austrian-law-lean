import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Schischulgesetz 1995: Fortbildungspflicht (§ 40)

KOPF-PLATZHALTER

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TSchischG.Fortbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Wer ist verpflichtet (§ 40 Abs 2 und 6) -/

/-- § 40 Abs 2 und 6: die Personengruppen. -/
inductive Gruppe where
  /-- Schischulinhaber (Abs 2 Satz 2). -/
  | inhaber
  /-- Landesschilehrer, Diplomschilehrer, Schiführer, Snowboardlehrer, Diplomsnowboardlehrer, Snowboardführer, Langlauflehrer und
      Diplomlanglauflehrer (Abs 2 Satz 3). -/
  | gepruefteLehrkraft
  /-- Schilehrer-, Snowboardlehrer- und Langlauflehreranwärter (Abs 6). -/
  | anwaerter
  deriving DecidableEq, Repr

/-- § 40 Abs 2 und 6: die Art der Veranstaltung, an der teilzunehmen ist. -/
inductive Veranstaltung where
  /-- Die Fortbildungsveranstaltung des Tiroler Schilehrerverbandes für Schischulinhaber (Abs 2 Satz 2). -/
  | verbandFuerInhaber
  /-- Eine Fortbildungsveranstaltung des Tiroler Schilehrerverbandes (Abs 2 Satz 3). -/
  | verband
  /-- Eine schischulinterne Fortbildung (Abs 6). -/
  | schischulintern
  deriving DecidableEq, Repr

/-- Die geschuldete Fortbildung: die Art und der Abstand in Jahren. -/
structure Pflicht where
  /-- Die Art der Veranstaltung. -/
  art : Veranstaltung
  /-- „alle drei Jahre“ bzw. „alle fünf Jahre“. -/
  jahre : Nat
  deriving DecidableEq, Repr

/-- § 40 Abs 2 und 6: die Pflicht einer Person. `none`, wenn § 40 keine Pflicht anordnet: die geprüften Lehrkräfte und Anwärter sind nur
    verpflichtet, wenn sie eine Tätigkeit als Lehrkraft ausüben; beim Schischulinhaber ist das Feld unerheblich. -/
def pflicht (g : Gruppe) (lehrkraftTaetig : Bool) : Option Pflicht :=
  match g with
  | .inhaber => some ⟨.verbandFuerInhaber, 3⟩
  | .gepruefteLehrkraft => if lehrkraftTaetig then some ⟨.verband, 5⟩ else none
  | .anwaerter => if lehrkraftTaetig then some ⟨.schischulintern, 5⟩ else none

/-- Der Schischulinhaber ist verpflichtet, auch ohne selbst als Lehrkraft tätig zu sein. -/
theorem inhaber_stets (t : Bool) : pflicht .inhaber t = some ⟨.verbandFuerInhaber, 3⟩ := rfl

/-- Ohne Tätigkeit als Lehrkraft besteht außer beim Inhaber keine Pflicht. -/
theorem ohne_taetigkeit_keine_pflicht (g : Gruppe) (h : g ≠ .inhaber) : pflicht g false = none := by
  cases g <;> first | rfl | exact absurd rfl h

/-- § 40 Abs 2 Satz 1: zur Teilnahme an der Fortbildungsveranstaltung des Verbandes sind die Inhaber und die geprüften Lehrkräfte berechtigt,
    auch ohne Tätigkeit; die Anwärter nennt der Satz nicht (`none` = der Satz regelt es nicht). -/
def berechtigt : Gruppe → Option Bool
  | .inhaber | .gepruefteLehrkraft => some true
  | .anwaerter => none

example : pflicht .gepruefteLehrkraft true = some ⟨.verband, 5⟩ := by decide
example : pflicht .anwaerter false = none := ohne_taetigkeit_keine_pflicht _ (by decide)
example : pflicht .inhaber false = some ⟨.verbandFuerInhaber, 3⟩ := inhaber_stets false
example : berechtigt .anwaerter = none := by decide

/-! ## Der Abstand (§ 40 Abs 2 und 6) -/

/-- „alle `n` Jahre“: ist die Pflicht am Tag `stichtag` erfüllt, wenn zuletzt am Tag `letzte` teilgenommen wurde? Bis zum `n`-ten Jahrestag ja.
    Später im `n`-ten Kalenderjahr ist offen, ob „alle `n` Jahre“ rollierend ab der letzten Teilnahme oder nach Kalenderjahren zu zählen ist
    (**Lesart**: beide werden gerechnet). Nach dem `n`-ten Kalenderjahr nein. -/
def eingehalten (n : Nat) (letzte stichtag : Datum) : Wertung :=
  if Datum.le stichtag (letzte.plusJahre n) then .ja
  else if stichtag.jahr ≤ letzte.jahr + n then .offen
  else .nein

/- Schischulinhaber, letzte Teilnahme am 20. November 2023: bis 20. November 2026 sicher, bis Ende 2026 offen, ab 2027 nein. -/
example : eingehalten 3 ⟨2023, 11, 20⟩ ⟨2026, 11, 20⟩ = .ja := by decide +kernel
example : eingehalten 3 ⟨2023, 11, 20⟩ ⟨2026, 11, 21⟩ = .offen := by decide +kernel
example : eingehalten 3 ⟨2023, 11, 20⟩ ⟨2026, 12, 31⟩ = .offen := by decide +kernel
example : eingehalten 3 ⟨2023, 11, 20⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel
/- Geprüfte Lehrkraft: fünf Jahre. -/
example : eingehalten 5 ⟨2021, 12, 1⟩ ⟨2026, 12, 24⟩ = .offen := by decide +kernel
example : eingehalten 5 ⟨2022, 1, 10⟩ ⟨2026, 12, 24⟩ = .ja := by decide +kernel
/- Teilnahme am 29. Februar: der Jahrestag wird auf den 28. Februar geklemmt. -/
example : eingehalten 3 ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = .ja := by decide +kernel
example : eingehalten 3 ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

/-- Am Tag der letzten Teilnahme selbst ist nichts versäumt, wenn das Datum des `n`-ten Jahrestags nicht davor liegt. -/
theorem eingehalten_ja_gdw (n : Nat) (letzte stichtag : Datum) :
    eingehalten n letzte stichtag = .ja ↔ Datum.le stichtag (letzte.plusJahre n) = true := by
  unfold eingehalten
  split
  · simp [*]
  · split <;> simp [*]

example : eingehalten 5 ⟨2025, 3, 3⟩ ⟨2030, 3, 3⟩ = .ja := (eingehalten_ja_gdw _ _ _).2 (by decide +kernel)

/-! ## Verhinderung (§ 40 Abs 3) -/

/-- § 40 Abs 3: ist eine verpflichtete Person aus gesundheitlichen, beruflichen oder sonstigen triftigen Gründen an der betreffenden
    Fortbildungsveranstaltung verhindert, hat sie an der nächsten teilzunehmen. Ist ein solcher Grund nicht gegeben, ordnet Abs 3 nichts an
    (`none`); ob die Pflicht dann verletzt ist, sagt Abs 2 (**kein Umkehrschluss**). -/
def naechsteVeranstaltungGeschuldet (verpflichtet : Bool) (triftigVerhindert : Wertung) : Option Wertung :=
  if verpflichtet then
    match triftigVerhindert with
    | .ja => some .ja
    | .offen => some .offen
    | .nein => none
  else none

example : naechsteVeranstaltungGeschuldet true .ja = some .ja := by decide
example : naechsteVeranstaltungGeschuldet true .offen = some .offen := by decide
example : naechsteVeranstaltungGeschuldet true .nein = none := by decide
example : naechsteVeranstaltungGeschuldet false .ja = none := by decide

/-! ## Anerkennung (§ 40 Abs 4) und Bestätigung (§ 40 Abs 5) -/

/-- § 40 Abs 4: eine im Gebiet eines anderen Landes oder Staates durchgeführte Veranstaltung. -/
structure Auswaertige where
  /-- Die Person hat an ihr teilgenommen. -/
  teilgenommen : Bool
  /-- Ein Antrag liegt vor. -/
  antrag : Bool
  /-- Die Person gehört zu den in Abs 3 genannten (Inhaber oder geprüfte Lehrkraft, die als Lehrkraft tätig ist). -/
  imKreisDesAbs3 : Bool
  /-- Die Gleichwertigkeit mit den Veranstaltungen nach Abs 1 (ganz oder teilweise). -/
  gleichwertig : Wertung := .offen
  deriving Repr

/-- § 40 Abs 4: ob die Bezirksverwaltungsbehörde die Veranstaltung anzuerkennen hat (mit schriftlichem Bescheid, ganz oder teilweise nach
    Maßgabe der Gleichwertigkeit). -/
def Auswaertige.anzuerkennen (a : Auswaertige) : Wertung :=
  Wertung.und (Wertung.ofBool (a.teilgenommen && a.antrag && a.imKreisDesAbs3)) a.gleichwertig

/-- Ohne Antrag wird nicht anerkannt. -/
theorem ohne_antrag_keine_anerkennung (a : Auswaertige) (h : a.antrag = false) : a.anzuerkennen = .nein := by
  unfold Auswaertige.anzuerkennen
  rw [h]; simp only [Bool.and_false, Bool.false_and]
  cases a.gleichwertig <;> rfl

example : ({ teilgenommen := true, antrag := true, imKreisDesAbs3 := true, gleichwertig := .ja } : Auswaertige).anzuerkennen = .ja := by decide
example : ({ teilgenommen := true, antrag := true, imKreisDesAbs3 := true } : Auswaertige).anzuerkennen = .offen := by decide
example : ({ teilgenommen := true, antrag := false, imKreisDesAbs3 := true, gleichwertig := .ja } : Auswaertige).anzuerkennen = .nein :=
  ohne_antrag_keine_anerkennung _ rfl

/-- § 40 Abs 5 und 6: wer die Teilnahme im Ausweis bestätigt. -/
inductive Bestaetiger where
  /-- Der Tiroler Schilehrerverband (Abs 5). -/
  | verband
  /-- Der Schischulinhaber (Abs 6, schischulinterne Fortbildung). -/
  | schischulinhaber
  deriving DecidableEq, Repr

/-- § 40 Abs 5 und 6 letzter Satz. -/
def bestaetigtVon : Veranstaltung → Bestaetiger
  | .verbandFuerInhaber | .verband => .verband
  | .schischulintern => .schischulinhaber

example : bestaetigtVon .schischulintern = .schischulinhaber := by decide
example : bestaetigtVon .verband = .verband := by decide

end AustrianLawLean.TSchischG.Fortbildung
