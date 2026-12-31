import AustrianLawLean.Berufsanerkennung.Anerkennung
import AustrianLawLean.Berufsanerkennung.Voraussetzungen
import AustrianLawLean.OoeBQAG.Fristen

/-!
# Oberösterreich: Dienstleistungsfreiheit, Berufsbezeichnung und Vorwarnung (Oö. BQAG §§ 13 bis 16, 26)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung am 31. Dezember 2026, Gesetzesnummer 20000917, CC BY 4.0: § 13 (`LOO40017917`), § 14
(`LOO40021596`), § 15 (`LOO40017919`), § 16 (`LOO40017920`), § 26 (`LOO40017930`). Die Fristen stehen in `OoeBQAG.Fristen`.

Zitate:
* § 13 Abs 2 Z 1: „die dienstleistende Person zur Ausübung der betreffenden beruflichen Tätigkeit im Niederlassungsstaat berechtigt ist“
* § 14 Abs 3: „hat die dienstleistende Person die Behörde vor der Ausübung der Tätigkeit im Landesgebiet von der Tatsache dieser Meldung zu informieren.“
* § 15 Abs 5: „so ist die Ausübung der betreffenden landesrechtlich geregelten beruflichen Tätigkeit im Rahmen der Dienstleistungsfreiheit zulässig.“
* § 26 Abs 2: „binnen drei Tagen nach Erlassung der Entscheidung zu übermitteln“

## Geltungsbeginn

§§ 13, 15, 16 gelten seit 21. Juli 2017, § 14 in der Fassung seit 30. Oktober 2020, § 26 seit 21. Juli 2017. Vor dem jeweiligen
Tag gibt jede Funktion `none`; die Fassung des § 14 von 2017 ist nicht verglichen.

## Lesarten

* **Berufe ohne Gesundheits- oder Sicherheitsbezug.** Die Überprüfung nach § 15 Abs 1 betrifft nur solche, die die öffentliche
  Gesundheit oder die Sicherheit berühren; für die anderen darf nach der Anzeige ohne Weiteres erbracht werden.
* **Eignungsprüfung.** Nach § 15 Abs 4 entscheidet die Behörde auf Grund der Ergebnisse: Es zählt der positive Bescheid, nicht schon
  die bestandene Prüfung.
* **„vor der Ausübung“ (§ 14 Abs 3).** Am selben Tag ist die Reihenfolge nicht bestimmbar: `offen`.
* **Frist ohne Bescheid.** Ob die Frist des § 15 Abs 2 abgelaufen ist, kommt aus `OoeBQAG.pruefungEntschieden`.

## Rechtsprechung

Siehe die Abfrage im Prüfbericht; es ist kein Rechtssatz zu diesen Paragraphen verwendet.

## Befunde

* **Schweigen der Behörde erlaubt die Dienstleistung (`ooebqag_schweigen_erlaubt`).**
* **Die Vorwarnung nennt in § 26 Abs 1 nur Berufe der Pflege und Erziehung Minderjähriger**, nicht auch Gesundheitsberufe wie
  Kärnten (`KBQAG.vorwarnpflichtig`).
* **Eine Strafbestimmung wie § 20 K-BQAG hat das Gesetz nicht.**

## Nicht modelliert

* § 14 Abs 1 (vorzulegende Unterlagen), Abs 2 (jährliche Erneuerung), § 15 Abs 4 letzter Satz (Monatsfrist des Bescheids nach der
  Prüfung), § 16 Abs 2 (Informationen), § 26 Abs 4 und 5 (unverzüglich, Rechtsschutz).

Stellen ohne Modell:

@nicht-modelliert 20000917/p26@LOO40017930/abs1: Kreis der Berufe (Pflege und Erziehung Minderjähriger): eine Eingabe, keine Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 bis 16, 26 Oö. BQAG | `dienstleistungNachAnzeige`, `ooebqag_schweigen_erlaubt`

namespace AustrianLawLean.OoeBQAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Fassung der §§ 13, 15, 16 und 26 seit dem 21. Juli 2017. -/
def inkraftDienstleistung : Datum := ⟨2017, 7, 21⟩

/-- Fassung des § 14 seit dem 30. Oktober 2020. -/
def inkraftMeldung : Datum := ⟨2020, 10, 30⟩

/-- § 13 Abs 2: zulässig, wenn die Person im Niederlassungsstaat berechtigt ist (Z 1) und, bei dort nicht reglementiertem Beruf,
    ihn in den zehn Jahren davor mindestens ein Jahr rechtmäßig ausgeübt hat (Z 2). Kärnten lässt dagegen bei nicht geregeltem Beruf
    das Jahr genügen.

    @key 20000917/p13@LOO40017917/abs2 -/
def dienstleistungsberechtigt (stichtag : Datum) (dortGeregelt dortBerechtigt : Wertung) (monateInZehnJahren : Nat) :
    Option Wertung :=
  if Datum.le inkraftDienstleistung stichtag then
    some (dortBerechtigt.und (dortGeregelt.oder (Wertung.ofBool (decide (12 ≤ monateInZehnJahren)))))
  else none

/-- Wie die Behörde über die Dienstleistung entschieden hat (§ 15 Abs 2 bis 4). -/
inductive Stand where
  /-- Kein Bescheid nach Abs 2. -/
  | keinBescheid
  /-- Zulässig ohne Überprüfung. -/
  | ohneUeberpruefung
  /-- Überprüft, zulässig ohne Eignungsprüfung. -/
  | ohneEignungspruefung
  /-- Eignungsprüfung aufgetragen; `positiv`: die Behörde hat danach (Abs 4) die Zulässigkeit bejaht. -/
  | eignungspruefung (positiv : Wertung)
  deriving DecidableEq

/-- § 14 Abs 1 und § 15: darf die Dienstleistung am Tag `tag` erbracht werden? `angezeigt`: schriftliche Anzeige erfolgt.
    `anzeige`, `vollstaendig` (Tag der vollständigen Vorlage), `schwierigkeiten` bestimmen die Frist des § 15 Abs 2.
    Vorausgesetzt ist die Berechtigung nach § 13 Abs 2 (`dienstleistungsberechtigt`): `ja` heißt, dass nach diesem Verfahren nichts
    entgegensteht.

    @key 20000917/p14@LOO40021596/abs1, 20000917/p15@LOO40017919/abs1, 20000917/p15@LOO40017919/abs2, 20000917/p15@LOO40017919/abs4, 20000917/p15@LOO40017919/abs5 -/
def dienstleistungNachAnzeige (anzeige vollstaendig tag : Datum) (angezeigt : Bool)
    (beruehrtGesundheitOderSicherheit schwierigkeiten : Wertung) (stand : Stand) : Option Wertung :=
  if ¬ Datum.le inkraftMeldung tag then none
  else if ¬ angezeigt then some .nein
  else
    let geprueft : Option Wertung :=
      match stand with
      | .keinBescheid =>
        zulaessigNachFristablauf anzeige vollstaendig tag schwierigkeiten none
      | .ohneUeberpruefung | .ohneEignungspruefung => some .ja
      | .eignungspruefung p => some p
    match beruehrtGesundheitOderSicherheit with
    | .nein => some .ja
    | .ja => geprueft
    | .offen => geprueft.map fun g => if g = .ja then .ja else .offen

/-- Welche Berufsbezeichnung die dienstleistende Person führen muss. -/
inductive Bezeichnung where
  | herkunft
  /-- Die landesrechtlich vorgesehene Berufsbezeichnung ist zu führen. -/
  | landesbezeichnung
  deriving DecidableEq

/-- § 16 Abs 1: die Bezeichnung des Niederlassungsstaats; bei Tätigkeiten, die Gesundheit oder Sicherheit berühren, nach
    erfolgreicher Überprüfung die landesrechtliche. Eine Entscheidung ohne Überprüfung ist keine erfolgreiche Überprüfung (Lesart).

    @key 20000917/p16@LOO40017920/abs1 -/
def berufsbezeichnung (stichtag : Datum) (beruehrtGesundheitOderSicherheit : Bool) (stand : Stand) : Option Bezeichnung :=
  if Datum.le inkraftDienstleistung stichtag then
    some (match beruehrtGesundheitOderSicherheit, stand with
      | true, .ohneEignungspruefung => .landesbezeichnung
      | true, .eignungspruefung .ja => .landesbezeichnung
      | _, _ => .herkunft)
  else none

/-- § 14 Abs 3: Ist die Behörde „vor der Ausübung“ von der Meldung in einem anderen Bundesland informiert?

    @key 20000917/p14@LOO40021596/abs3 -/
def information (beginn informiert : Datum) : Option Wertung :=
  if Datum.le inkraftMeldung beginn then
    some (if Datum.lt informiert beginn then .ja else if informiert = beginn then .offen else .nein)
  else none

/-- § 14 Abs 4: ein übermittelter Europäischer Berufsausweis gilt 18 Monate als Anzeige.

    @key 20000917/p14@LOO40021596/abs4 -/
def ausweisGiltAlsAnzeige (uebermittelt tag : Datum) : Option Wertung :=
  if Datum.le inkraftMeldung tag then ausweisAlsAnzeige uebermittelt tag else none

/-- § 26 Abs 2, 3 und 6: drei Tage ab der Entscheidung (Abs 2), ab der gerichtlichen Entscheidung über gefälschte Nachweise (Abs 3)
    oder ab Aufhebung oder Ablauf (Abs 6).

    @key 20000917/p26@LOO40017930/abs2, 20000917/p26@LOO40017930/abs3, 20000917/p26@LOO40017930/abs6 -/
def dreiTageOffen (ereignis tag : Datum) : Option Wertung :=
  if Datum.le inkraftDienstleistung ereignis then some (dreiTage ereignis tag) else none

/-! ## Sätze -/

/-- Ist die Anzeige erfolgt und die Frist des § 15 Abs 2 ohne Bescheid abgelaufen, ist die Dienstleistung zulässig. -/
theorem ooebqag_schweigen_erlaubt (anzeige vollstaendig tag : Datum) (schw : Wertung) (h : Datum.le inkraftMeldung tag)
    (hf : pruefungEntschieden anzeige vollstaendig tag schw = some .nein) :
    dienstleistungNachAnzeige anzeige vollstaendig tag true .ja schw .keinBescheid = some .ja := by
  simp [dienstleistungNachAnzeige, zulaessigNachFristablauf, h, hf, Wertung.nicht]

/-- Anzeige und Unterlagen am 1. März 2026. -/
theorem ooebqag_schweigen_grenze :
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true .ja .nein .keinBescheid = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true .ja .nein .keinBescheid = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ false .ja .nein .keinBescheid = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true .ja .nein (.eignungspruefung .nein) = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true .nein .nein .keinBescheid = some .ja := by
  decide +kernel

/-- Berechtigung: ohne Berechtigung im Niederlassungsstaat nie; bei nicht reglementiertem Beruf zusätzlich ein Jahr. -/
theorem ooebqag_berechtigung_beispiele :
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .ja .ja 0 = some .ja ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .nein .ja 12 = some .ja ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .nein .ja 11 = some .nein ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .nein .nein 120 = some .nein := by decide +kernel

/-- Bezeichnung, Information und Dreitagefrist an Beispielen. -/
theorem bezeichnung_und_meldung :
    berufsbezeichnung ⟨2026, 3, 1⟩ true .ohneEignungspruefung = some .landesbezeichnung ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ false .ohneEignungspruefung = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ true .ohneUeberpruefung = some .herkunft ∧
    information ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = some .ja ∧ information ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    information ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    dreiTageOffen ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ = some .ja ∧ dreiTageOffen ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ = some .nein ∧
    ausweisGiltAlsAnzeige ⟨2026, 1, 15⟩ ⟨2027, 7, 16⟩ = some .nein := by decide +kernel

/-- Beispiel zu `ooebqag_schweigen_erlaubt`. -/
example : dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true .ja .nein .keinBescheid = some .ja :=
  ooebqag_schweigen_erlaubt _ _ _ _ (by decide +kernel) (by decide +kernel)

end AustrianLawLean.OoeBQAG
