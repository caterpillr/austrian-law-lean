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

* **Berufe ohne Gesundheits- oder Sicherheitsbezug.** Die Überprüfung nach § 15 Abs 1 betrifft nur Tätigkeiten, die die
  öffentliche Gesundheit oder die Sicherheit berühren, § 15 Abs 2 und 5 unterscheiden nicht. Vor Bescheid oder Fristablauf ist
  die Antwort für die übrigen Berufe deshalb `offen`.
* **Europäischer Berufsausweis.** Am Tag mit derselben Zahl im achtzehnten Folgemonat ist `offen`, ob er noch gilt.
* **Eignungsprüfung.** Nach § 15 Abs 4 entscheidet die Behörde auf Grund der Ergebnisse: Es zählt der positive Bescheid, nicht schon
  die bestandene Prüfung.
* **„vor der Ausübung“ (§ 14 Abs 3).** Am selben Tag ist die Reihenfolge nicht bestimmbar: `offen`.
* **Nur Information über die Meldung anderswo (§ 14 Abs 3).** § 15 Abs 2 nennt für die Frist nur die Anzeige nach § 14 Abs 1;
  ob sie auch hier läuft, ist `offen`.
* **Frist ohne Bescheid.** Ob die Frist des § 15 Abs 2 abgelaufen ist, kommt aus `OoeBQAG.pruefungEntschieden`.
* **Vorübergehend und gelegentlich.** Das Modell setzt voraus, dass die Tätigkeit nur vorübergehend und gelegentlich ausgeübt wird.
* **Jährliche Erneuerung (§ 14 Abs 2).** `anzeige` ist die erste, `letzteAnzeige` die letzte Erneuerung (oder die erste). Ein Jahr
  nach der Anzeige, die am Tag gelten soll, ist ohne Erneuerung das Ergebnis höchstens `offen`: § 14 verlangt die Erneuerung, nennt
  aber keine Folge für das Erbringen, und ‚einmal jährlich‘ kann Kalenderjahr oder Zwölfmonatszeitraum meinen. Beim Europäischen
  Berufsausweis (18 Monate) gilt dieselbe vorsichtige Lesart.
* **Frühjahr 2020.** Die Frist der Überprüfung rechnet `pruefungEntschieden` samt der Hemmung von 22. März bis 30. April 2020;
  die übrigen Zeiträume hier (Berufsausweis, ein Jahr Berufsausübung, Tageszahlen) sind keine Verfahrensfristen.

## Rechtsprechung

Abgefragt am 29. und 31. Dezember 2026 auf der Website des RIS (Gesetzesname und Abkürzung; VwGH, VfGH, OGH, LVwG): keine
Entscheidung, die eine der hier gerechneten Regeln auslegt. Kein Treffer nennt das Gesetz. Nach einzelnen Paragraphen ist nur teilweise gesucht. Deshalb steht
hier kein Rechtssatz; die Lesarten sind Annahmen des Modells, keine Rechtsprechung.

## Befunde

* **Schweigen der Behörde erlaubt die Dienstleistung (`ooebqag_schweigen_erlaubt`).**
* **Die Vorwarnung nennt in § 26 Abs 1 nur Berufe der Pflege und Erziehung Minderjähriger**, nicht auch Gesundheitsberufe wie
  Kärnten (`KBQAG.vorwarnpflichtig`).
* **Eine Strafbestimmung wie § 20 K-BQAG hat das Gesetz nicht.**

## Nicht modelliert

* § 14 Abs 4: Verlängerung und Erweiterung des Europäischen Berufsausweises, Ausweise anderer Bundesländer; § 14 Abs 1 (vorzulegende Unterlagen), § 15 Abs 4 letzter Satz (Monatsfrist des Bescheids nach der
  Prüfung), § 16 Abs 2 (Informationen), § 23 (Berufspraktika), § 26 Abs 4 und 5 (unverzüglich, Rechtsschutz).

Stellen ohne Modell:

@nicht-modelliert 20000917/p13@LOO40017917/abs1: Vorübergehender und gelegentlicher Charakter, von der Behörde im Einzelfall zu beurteilen: vorausgesetzt (siehe Lesarten).
@nicht-modelliert 20000917/p13@LOO40017917/abs3, 20000917/p13@LOO40017917/abs4: Anwendbare Vorschriften und keine Pflichtmitgliedschaft in einer Berufsorganisation: Verweisung bzw. noch nicht modelliert.
@nicht-modelliert 20000917/p16@LOO40017920/abs2: Inhalt der Informationen an die Dienstleistungsempfänger: noch nicht modelliert.
@nicht-modelliert 20000917/p26@LOO40017930/abs4, 20000917/p26@LOO40017930/abs5: Unverzügliche Unterrichtung und Rechtsschutz gegen die Warnung: noch nicht modelliert.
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
    ihn in den zehn Jahren davor mindestens ein Jahr im Niederlassungsmitgliedstaat rechtmäßig ausgeübt hat (Z 2). Kärnten lässt
    dagegen bei nicht geregeltem Beruf das Jahr in einem oder mehreren Mitgliedstaaten genügen.

    @key 20000917/p13@LOO40017917/abs2 -/
def dienstleistungsberechtigt (stichtag : Datum) (dortGeregelt dortBerechtigt : Wertung) (monateImNiederlassungsstaat : Nat) :
    Option Wertung :=
  if Datum.le inkraftDienstleistung stichtag then
    some (dortBerechtigt.und (dortGeregelt.oder (Wertung.ofBool (decide (12 ≤ monateImNiederlassungsstaat)))))
  else none

/-- Wie die Behörde über die Dienstleistung entschieden hat (§ 15 Abs 2 bis 4). -/
inductive Stand where
  /-- Kein Bescheid nach Abs 2. -/
  | keinBescheid
  /-- Zulässig ohne Überprüfung (Bescheid mit Tag der Zustellung). -/
  | ohneUeberpruefung (zugestellt : Datum)
  /-- Überprüft, zulässig ohne Eignungsprüfung (Bescheid mit Tag der Zustellung). -/
  | ohneEignungspruefung (zugestellt : Datum)
  /-- Eignungsprüfung aufgetragen; `positiv`: die Behörde hat danach (Abs 4) die Zulässigkeit bejaht. -/
  | eignungspruefung (zugestellt : Datum) (positiv : Wertung)
  deriving DecidableEq

/-- § 14 Abs 2: Ist am Tag `tag` die erste Anzeige oder die letzte Erneuerung weniger als ein Jahr alt? Die Erneuerung wird
    „einmal jährlich“ verlangt; welche Folge ein Versäumnis hat, sagt § 14 nicht. -/
def anzeigeAktuell (anzeige letzteAnzeige tag : Datum) : Bool :=
  Datum.lt tag (anzeige.plusJahre 1) || (Datum.le letzteAnzeige tag && Datum.lt tag (letzteAnzeige.plusJahre 1))

/-- § 14 Abs 1 und § 15: darf die Dienstleistung am Tag `tag` erbracht werden? `angezeigtOderErsetzt`: schriftliche Anzeige erfolgt oder ersetzt (§ 14 Abs 3
    Information über die Meldung in einem anderen Bundesland, Abs 4 Europäischer Berufsausweis). Eine Eignungsprüfung, die erst nach
    Fristablauf aufgetragen wurde, hindert nicht mehr.
    `nurMeldungAnderswo`: die Anzeige ist nur durch die Information nach § 14 Abs 3 ersetzt; § 15 Abs 2 knüpft die Frist an die
    Anzeige nach § 14 Abs 1, vor einem Bescheid ist dann `offen`. `anzeige` (die erste), `vollstaendig` (Tag der vollständigen Vorlage), `schwierigkeiten` bestimmen die Frist des § 15 Abs 2.
    `letzteAnzeige` ist die erste Anzeige oder ihre letzte jährliche Erneuerung (§ 14 Abs 2). Ist sie ein Jahr oder länger vor
    `tag` und die erste auch, wird aus `ja` ein `offen` (`anzeigeAktuell`).
    Vorausgesetzt ist die Berechtigung nach § 13 Abs 2 (`dienstleistungsberechtigt`): `ja` heißt, dass nach diesem Verfahren nichts
    entgegensteht.

    @key 20000917/p14@LOO40021596/abs1, 20000917/p14@LOO40021596/abs2, 20000917/p15@LOO40017919/abs1, 20000917/p15@LOO40017919/abs2, 20000917/p15@LOO40017919/abs4, 20000917/p15@LOO40017919/abs5 -/
def dienstleistungNachAnzeige (anzeige letzteAnzeige vollstaendig tag : Datum) (angezeigtOderErsetzt nurMeldungAnderswo : Bool)
    (beruehrtGesundheitOderSicherheit schwierigkeiten : Wertung) (stand : Stand) : Option Wertung :=
  if ¬ Datum.le inkraftMeldung tag ∨ Datum.lt letzteAnzeige anzeige then none
  else if ¬ angezeigtOderErsetzt ∨ Datum.lt tag anzeige then some .nein
  else
    -- Ein Bescheid, der erst nach dem Tag `tag` zugestellt wird, zählt an diesem Tag noch nicht.
    let stand : Stand :=
      match stand with
      | .eignungspruefung zugestellt p => if Datum.lt tag zugestellt then .keinBescheid else .eignungspruefung zugestellt p
      | .ohneUeberpruefung zugestellt => if Datum.lt tag zugestellt then .keinBescheid else .ohneUeberpruefung zugestellt
      | .ohneEignungspruefung zugestellt => if Datum.lt tag zugestellt then .keinBescheid else .ohneEignungspruefung zugestellt
      | .keinBescheid => .keinBescheid
    let geprueft : Option Wertung :=
      match stand with
      | .keinBescheid =>
        if nurMeldungAnderswo then some .offen
        else zulaessigNachFristablauf anzeige vollstaendig tag schwierigkeiten none
      | .ohneUeberpruefung _ | .ohneEignungspruefung _ => some .ja
      | .eignungspruefung zugestellt p =>
        (pruefungEntschieden anzeige vollstaendig zugestellt schwierigkeiten).map fun rechtzeitig =>
          match rechtzeitig with
          | .nein => .ja
          | .ja => p
          | .offen => if p = .ja then .ja else .offen
    let nachBeruf : Option Wertung :=
      match beruehrtGesundheitOderSicherheit with
      | .ja => geprueft
      | .nein | .offen => geprueft.map fun g => if g = .ja then .ja else .offen
    if anzeigeAktuell anzeige letzteAnzeige tag then nachBeruf
    else nachBeruf.map fun g => if g = .ja then .offen else g

/-- Welche Berufsbezeichnung die dienstleistende Person führen muss. -/
inductive Bezeichnung where
  | herkunft
  /-- Ob die Überprüfung erfolgreich war, steht noch nicht fest. -/
  | offen
  /-- Die landesrechtlich vorgesehene Berufsbezeichnung ist zu führen. -/
  | landesbezeichnung
  deriving DecidableEq

/-- § 16 Abs 1: die Bezeichnung des Niederlassungsstaats; bei Tätigkeiten, die Gesundheit oder Sicherheit berühren, nach
    erfolgreicher Überprüfung die landesrechtliche. Eine Entscheidung ohne Überprüfung ist keine erfolgreiche Überprüfung (Lesart). Bei partiellem Berufszugang gilt nach § 22
    Abs 5 die Bezeichnung des Herkunftsstaats.

    @key 20000917/p16@LOO40017920/abs1 -/
def berufsbezeichnung (stichtag : Datum) (beruehrtGesundheitOderSicherheit : Bool) (stand : Stand)
    (teilqualifikation : Bool) : Option Bezeichnung :=
  if Datum.le inkraftDienstleistung stichtag then
    some (if teilqualifikation then .herkunft
      else match beruehrtGesundheitOderSicherheit, stand with
      | true, .ohneEignungspruefung z => if Datum.lt stichtag z then .herkunft else .landesbezeichnung
      | true, .eignungspruefung z .ja => if Datum.lt stichtag z then .herkunft else .landesbezeichnung
      | true, .eignungspruefung z .offen => if Datum.lt stichtag z then .herkunft else .offen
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
    (ha : Datum.lt tag anzeige = false) (hj : Datum.lt tag (anzeige.plusJahre 1) = true)
    (hf : pruefungEntschieden anzeige vollstaendig tag schw = some .nein) :
    dienstleistungNachAnzeige anzeige anzeige vollstaendig tag true false .ja schw .keinBescheid = some .ja := by
  have hl : Datum.lt anzeige anzeige = false := by simp [Datum.lt]
  simp [dienstleistungNachAnzeige, anzeigeAktuell, ha, zulaessigNachFristablauf, h, hf, hj, hl, Wertung.nicht]

/-- Anzeige und Unterlagen am 1. März 2026; ein Bescheid zählt erst ab seiner Zustellung. -/
theorem ooebqag_schweigen_grenze :
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true false .ja .nein .keinBescheid = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true false .ja .nein .keinBescheid = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ false false .ja .nein .keinBescheid = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true false .ja .nein (.eignungspruefung ⟨2026, 3, 2⟩ .nein) = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true false .nein .nein .keinBescheid = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ true false .ja .nein (.eignungspruefung ⟨2026, 6, 1⟩ .nein) = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true false .ja .nein (.ohneUeberpruefung ⟨2026, 3, 2⟩) = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true false .ja .nein (.ohneUeberpruefung ⟨2026, 3, 3⟩) = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true false .ja .nein (.ohneEignungspruefung ⟨2026, 3, 3⟩) = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ true false .ja .nein (.ohneEignungspruefung ⟨2026, 3, 3⟩) = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ true false .nein .nein .keinBescheid = some .nein := by
  decide +kernel

/-- **Jährliche Erneuerung (§ 14 Abs 2):** Anzeige am 1. März 2026. Am 28. Februar 2027 noch `ja`, am 1. März 2027 `offen`; nach
    Erneuerung wieder `ja`. -/
theorem ooebqag_erneuerung_grenze :
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ true false .ja .nein .keinBescheid = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ true false .ja .nein .keinBescheid = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ true false .ja .nein .keinBescheid = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ true false .ja .nein .keinBescheid = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2027, 4, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 15⟩ true false .ja .nein .keinBescheid = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true false .ja .nein .keinBescheid = none := by
  decide +kernel

/-- Berechtigung: ohne Berechtigung im Niederlassungsstaat nie; bei nicht reglementiertem Beruf zusätzlich ein Jahr. -/
theorem ooebqag_berechtigung_beispiele :
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .ja .ja 0 = some .ja ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .nein .ja 12 = some .ja ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .nein .ja 11 = some .nein ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .nein .nein 120 = some .nein := by decide +kernel

/-- Bezeichnung, Information und Dreitagefrist an Beispielen. -/
theorem bezeichnung_und_meldung :
    berufsbezeichnung ⟨2026, 3, 1⟩ true (.ohneEignungspruefung ⟨2026, 3, 1⟩) false = some .landesbezeichnung ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ true (.ohneEignungspruefung ⟨2026, 3, 2⟩) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ false (.ohneEignungspruefung ⟨2026, 3, 1⟩) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ true (.ohneEignungspruefung ⟨2026, 3, 1⟩) true = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ true (.ohneUeberpruefung ⟨2026, 3, 1⟩) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ true (.eignungspruefung ⟨2026, 3, 1⟩ .ja) false = some .landesbezeichnung ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ true (.eignungspruefung ⟨2026, 3, 2⟩ .ja) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ true (.eignungspruefung ⟨2026, 3, 1⟩ .offen) false = some .offen ∧
    information ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = some .ja ∧ information ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    information ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    dreiTageOffen ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ = some .ja ∧ dreiTageOffen ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ = some .nein ∧
    ausweisGiltAlsAnzeige ⟨2026, 1, 15⟩ ⟨2027, 7, 16⟩ = some .nein := by decide +kernel

/-- Nur die Information über die Meldung in einem anderen Bundesland: vor einem Bescheid offen. -/
example : dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true true .ja .nein .keinBescheid = some .offen := by
  decide +kernel

/-- Beispiel zu `ooebqag_schweigen_erlaubt`. -/
example : dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true false .ja .nein .keinBescheid = some .ja :=
  ooebqag_schweigen_erlaubt _ _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Ist offen, ob der Beruf Gesundheit oder Sicherheit berührt, bleibt ein sicheres Ja bestehen. -/
example : dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ true false .offen .nein
    (.ohneUeberpruefung ⟨2026, 3, 9⟩) = some .ja := by decide +kernel

/-- § 16 Abs 1: erfasst ab dem ersten Tag; vor der Zustellung die Herkunftsbezeichnung, danach bei offenem Ergebnis offen. -/
example : berufsbezeichnung inkraftDienstleistung true .keinBescheid false = some .herkunft ∧
    berufsbezeichnung ⟨2017, 7, 20⟩ true .keinBescheid false = none ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ true (.eignungspruefung ⟨2026, 4, 1⟩ .offen) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 5, 1⟩ true (.eignungspruefung ⟨2026, 4, 1⟩ .offen) false = some .offen := by decide +kernel

/-- Ein Bescheid wirkt erst ab seiner Zustellung; kam er vielleicht zu spät, bleibt nur ein bestandenes Ergebnis sicher. -/
example :
    dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ true false .ja .nein
      (.eignungspruefung ⟨2026, 3, 20⟩ .nein) =
      dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ true false .ja .nein .keinBescheid ∧
    dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ true false .ja .nein
      (.eignungspruefung ⟨2026, 3, 20⟩ .nein) = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ true false .ja .offen
      (.eignungspruefung ⟨2026, 4, 20⟩ .nein) = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ true false .ja .offen
      (.eignungspruefung ⟨2026, 4, 20⟩ .ja) = some .ja := by decide +kernel

/-- Am Tag der Zustellung zählt der Bescheid schon. -/
example : dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ true false .ja .nein
    (.eignungspruefung ⟨2026, 3, 20⟩ .ja) = some .ja := by decide +kernel

end AustrianLawLean.OoeBQAG
