import AustrianLawLean.MTDG.Anerkennung

/-!
# Vorübergehende Erbringung von Dienstleistungen in einem MTD-Beruf (§ 50 MTD-Gesetz 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Bundesgesetz über die gehobenen medizinisch-therapeutisch-diagnostischen
Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024, Gesetzesnummer `20012653`. Dokumentnummer: § 50 (`NOR40264055`).

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 50 Abs 2 MTD-Gesetz 2024:** „Vor der erstmaligen Erbringung einer vorübergehenden Dienstleistung des entsprechenden MTD-Berufs in Österreich, die einen vorübergehenden Aufenthalt im Bundesgebiet erfordert, hat die Dienstleistungserbringerin / der Dienstleistungserbringer der Landeshauptfrau / dem Landeshauptmann jenes Bundeslandes, in dem die Dienstleistung erbracht werden soll, unter Beifügung folgender Urkunden schriftlich Meldung zu erstatten:“
* **§ 50 Abs 3 MTD-Gesetz 2024:** „Die Meldung gemäß Abs. 2 ist einmal jährlich zu erneuern, wenn die Dienstleistungserbringerin / der Dienstleistungserbringer beabsichtigt, während des betreffenden Jahres vorübergehend Dienstleistungen des entsprechenden MTD-Berufs zu erbringen.“
* **§ 50 Abs 5 MTD-Gesetz 2024:** „Die Entscheidung betreffend die Nachprüfung gemäß Abs. 4 hat spätestens innerhalb von zwei Monaten nach vollständiger Vorlage der erforderlichen Unterlagen zu erfolgen.“
* **§ 50 Abs 6 MTD-Gesetz 2024:** „innerhalb eines Monats ab Zustellung der Entscheidung im Rahmen einer Eignungsprüfung (§ 46) die fehlenden Kenntnisse und Fertigkeiten nachzuweisen.“
* **§ 50 Abs 7 MTD-Gesetz 2024:** „Die Erbringung der vorübergehenden Dienstleistung darf nach positiver Entscheidung der Landeshauptfrau / des Landeshauptmannes oder nach Ablauf der in Abs. 5 und 6 angeführten Fristen aufgenommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. September 2024 (§ 60 Abs 1). Die Funktionen mit einem Tag geben für frühere Meldungen `none`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026: `ris.py judikatur "MTDG 2024 §50"` bei Vwgh und Justiz, je 0 Treffer.

## Befunde

* **Schweigen der Behörde erlaubt den Beginn erst nach der Entscheidungsfrist (`schweigen_nach_zwei_monaten`):** Ohne Entscheidung darf
  nach Ablauf der Zweimonatsfrist begonnen werden. Zwischen dem rechnerischen Ende und dem nach § 33 Abs 2 AVG verschobenen Ende ist es offen.
* **Vor Ablauf eines Monats nicht (`vor_einem_monat_nie`):** Ohne positive Entscheidung beginnt die Dienstleistung nicht, solange die
  Informationsfrist läuft.
* **Ein negativer Bescheid wirkt unabhängig vom Zeitablauf (`negativ_bleibt_negativ`):** Besteht ein wesentlicher Unterschied, ist auch
  nach zwei Monaten nicht erlaubt, solange die Eignungsprüfung nicht bestanden ist.

## Annahmen

Die Fristen des Abs 5 (ein Monat für die Information, zwei Monate für die Entscheidung) und des Abs 6 (ein Monat ab Zustellung) laufen ab
dem genannten Tag (§ 32 Abs 2 AVG). ‚Nach Ablauf der in Abs. 5 und 6 angeführten Fristen‘ liest das Modell so: Bis zum Ende der
Monatsfrist `nein`, nach dem Ende der Zweimonatsfrist `ja`, dazwischen offen (die Informationsfrist allein ist keine Entscheidung).
Die Verschiebung eines Ablaufs auf einen Werktag ist bei bloßem Zeitablauf strittig: zwischen rechnerischem und verschobenem Ende ist das
Ergebnis offen.

## Nicht modelliert

* @nicht-modelliert 20012653/p50/abs4: Nachprüfung der Qualifikation: Maßstab der Behörde, in die Eingabe `Entscheidung` gefasst.
* @nicht-modelliert 20012653/p50/abs8: Berufspflichten und Bezeichnung während der Dienstleistung (§ 57 Abs 1 Z 4 betrifft § 50 Abs 2 und 3).
* @nicht-modelliert 20012653/p50/abs9: Meldung der Landeshauptfrau an die Gesundheit Österreich GmbH binnen zwei Wochen: Amtsinterna.
* § 51 (Europäischer Berufsausweis für Physiotherapie).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 50 MTD-Gesetz 2024 | `schweigen_nach_zwei_monaten`, `vor_einem_monat_nie`, `negativ_bleibt_negativ`

namespace AustrianLawLean.MTDG.Dienstleistung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-- § 50 Abs 1: berechtigt sind Staatsangehörige eines EWR-Staates oder der Schweiz mit Qualifikationsnachweis nach § 44 Abs 1 bis 3, die
in einem anderen solchen Staat rechtmäßig niedergelassen sind.
@key 20012653/p50/abs1 -/
def dienstleistungsBefugt (staatsangehoerigEwrCh qualifikation44 rechtmaessigNiedergelassen : Bool) : Bool :=
  staatsangehoerigEwrCh && qualifikation44 && rechtmaessigNiedergelassen

example : dienstleistungsBefugt true true true = true ∧ dienstleistungsBefugt true true false = false ∧
    dienstleistungsBefugt true false true = false ∧ dienstleistungsBefugt false true true = false := by decide

/-- § 50 Abs 2: die vier Urkunden der Meldung. -/
structure Meldung where
  staatsangehoerigkeit : Bool
  rechtmaessigkeitsBescheinigung : Bool
  qualifikationsnachweis : Bool
  deutschErklaerung : Bool

/-- § 50 Abs 2: Meldepflicht nur, wenn die Leistung einen vorübergehenden Aufenthalt im Bundesgebiet erfordert, und nur beim erstmaligen
Erbringen (die Erneuerung regelt Abs 3).
@key 20012653/p50/abs2/satz1 -/
def meldepflichtig (erfordertAufenthalt erstmalig : Bool) : Bool := erfordertAufenthalt && erstmalig

/-- § 50 Abs 2 Z 1 bis 4: vollständige Meldung.
@key 20012653/p50/abs2 -/
def meldungVollstaendig (m : Meldung) : Bool :=
  m.staatsangehoerigkeit && m.rechtmaessigkeitsBescheinigung && m.qualifikationsnachweis && m.deutschErklaerung

example : meldepflichtig true true = true ∧ meldepflichtig false true = false ∧ meldungVollstaendig ⟨true, true, true, true⟩ = true ∧
    meldungVollstaendig ⟨true, true, true, false⟩ = false := by decide

/-- § 50 Abs 3 Satz 1: Erneuerung einmal jährlich, wenn in dem Jahr Leistungen beabsichtigt sind.
@key 20012653/p50/abs3 -/
def erneuerungNoetig (leistungImJahrBeabsichtigt meldungFuerDasJahr : Bool) : Bool :=
  leistungImJahrBeabsichtigt && !meldungFuerDasJahr

example : erneuerungNoetig true false = true ∧ erneuerungNoetig true true = false ∧ erneuerungNoetig false false = false := by decide

/-- Was die Behörde auf die Meldung entschieden hat. -/
inductive Entscheidung where
  | keine
  /-- Positive Entscheidung (auch: Eignungsprüfung nach Abs 6 bestanden). -/
  | positiv
  /-- Wesentlicher Unterschied (Abs 6), Nachweis in der Eignungsprüfung steht aus oder ist gescheitert. -/
  | unterschied
  deriving DecidableEq, Repr

/-- Ist eine Frist von `monate` Monaten ab `vollstaendig` abgelaufen? `ja` nach dem verschobenen Ende, `nein` bis zum rechnerischen Ende,
dazwischen offen. -/
def abgelaufen (vollstaendig tag : Datum) (monate : Nat) : Wertung :=
  if Datum.le tag (vollstaendig.plusMonate monate) then .nein
  else Wertung.nicht ((Anerkennung.behoerdenfristEnde vollstaendig monate).rechtzeitig tag.toTag)

/-- § 50 Abs 7 mit Abs 5 und 6: Darf die Dienstleistung am Tag `tag` aufgenommen werden? `vollstaendig` ist der Tag der vollständigen
Meldung. `none` vor dem 1. September 2024.
@key 20012653/p50/abs5
@key 20012653/p50/abs6
@key 20012653/p50/abs7 -/
def darfAufgenommenWerden (vollstaendig tag : Datum) (e : Entscheidung) : Option Wertung :=
  abStichtag ⟨2024, 9, 1⟩ vollstaendig <|
    match e with
    | .positiv => .ja
    | .unterschied => .nein
    | .keine =>
      match abgelaufen vollstaendig tag 2, abgelaufen vollstaendig tag 1 with
      | .ja, _ => .ja
      | _, .nein => .nein
      | _, _ => .offen

/-- Ohne Entscheidung darf nach dem Ende der Zweimonatsfrist begonnen werden. -/
theorem schweigen_nach_zwei_monaten (v t : Datum) (hv : Datum.lt v ⟨2024, 9, 1⟩ = false) (h : abgelaufen v t 2 = .ja) :
    darfAufgenommenWerden v t .keine = some .ja := by
  simp [darfAufgenommenWerden, abStichtag, hv, h]

/-- Solange die Zweimonats- und die Einmonatsfrist rechnerisch laufen, darf nicht begonnen werden. -/
theorem vor_einem_monat_nie (v t : Datum) (hv : Datum.lt v ⟨2024, 9, 1⟩ = false) (h1 : abgelaufen v t 1 = .nein)
    (h2 : abgelaufen v t 2 ≠ .ja) : darfAufgenommenWerden v t .keine = some .nein := by
  cases hz : abgelaufen v t 2
  · exact absurd hz h2
  · simp [darfAufgenommenWerden, abStichtag, hv, h1, hz]
  · simp [darfAufgenommenWerden, abStichtag, hv, h1, hz]

/-- Ein wesentlicher Unterschied sperrt, auch lange nach Fristablauf. -/
theorem negativ_bleibt_negativ (v t : Datum) (hv : Datum.lt v ⟨2024, 9, 1⟩ = false) :
    darfAufgenommenWerden v t .unterschied = some .nein := by
  simp [darfAufgenommenWerden, abStichtag, hv]

/-- Beispiel: vollständige Meldung am Montag, 2. März 2026. Die Zweimonatsfrist endet rechnerisch am Samstag, 2. Mai, nach § 33 Abs 2 AVG
am Montag, 4. Mai. -/
theorem beispiel_fristen :
    darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ .keine = some .nein ∧
    darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ .keine = some .offen ∧
    darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2026, 5, 3⟩ .keine = some .offen ∧
    darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ .keine = some .offen ∧
    darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ .keine = some .ja ∧
    darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ .positiv = some .ja ∧
    darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .unterschied = some .nein ∧
    darfAufgenommenWerden ⟨2024, 8, 1⟩ ⟨2025, 1, 1⟩ .keine = none := by decide +kernel

/-- § 50 Abs 6 Satz 1: Die Monatsfrist für die Eignungsprüfung läuft ab Zustellung der Entscheidung; `ja`: sie ist noch nicht abgelaufen. -/
def pruefungsfristOffen (zustellung tag : Datum) : Option Wertung :=
  abStichtag ⟨2024, 9, 1⟩ zustellung ((Anerkennung.behoerdenfristEnde zustellung 1).rechtzeitig tag.toTag)

/-- § 50 Abs 6 Satz 2: Wird der Nachweis nicht erbracht, ist die Dienstleistung mit Bescheid zu untersagen.
@key 20012653/p50/abs6/satz2 -/
def zuUntersagen (wesentlicherUnterschied nachweisErbracht : Bool) : Bool := wesentlicherUnterschied && !nachweisErbracht

example : pruefungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧ pruefungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein ∧
    zuUntersagen true false = true ∧ zuUntersagen true true = false ∧ zuUntersagen false false = false := by decide +kernel

end AustrianLawLean.MTDG.Dienstleistung
