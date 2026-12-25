import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Wertung

/-!
# Umwandlungsgesetz: welche Fassung gilt (§ 6 UmwG)

Das Umwandlungsgesetz wurde seit 1996 fünfmal geändert. Welche Fassung für eine Umwandlung gilt, hängt je nach Änderung an einem anderen Tag: am Tag der Einladung zur Versammlung, des Beschlusses oder der Anmeldung zum Firmenbuch.

Fassung: RIS, Umwandlungsgesetz (Gesetzesnummer `10003417`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 6 (`NOR40254321`).

* **Seit 2006** gibt es Umwandlungsvertrag, Zinsen auf die Barabfindung und den Treuhänder: für Beschlüsse ab 20. Mai 2006.
* **Seit 2007** kann man nicht mehr auf eine Kapitalgesellschaft mit Sitz in Österreich oder einem anderen Staat der EU oder des EWR umwandeln: für Anmeldungen nach dem 1. Dezember 2007.
* **Seit 2009** gelten die Verweise auf das neue Aktienrecht: für Versammlungen, zu denen nach dem 31. Juli 2009 eingeladen wurde.

Zum Vergleich mit früher dient § 5 (`NOR12038594`, in Geltung bis 19. Mai 2006, und `NOR40078505`, bis 31. Dezember 2006).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu § 6 UmwG (Justiz und VwGH): kein Rechtssatz zu den heutigen Übergangsregeln. Zum Übergang im Jahr 1996 siehe OGH RS0116189 in `AktG.UebergangNovellen`.

## Befunde

* **§ 6 Abs 2 nennt eine Änderung, die es nicht gab** (`umwg_p5abs5_unveraendert`): Er setzt auch § 5 Abs 5 in der Fassung von 2006 in Kraft. Diesen Absatz hat die Novelle nicht geändert. Folgen hat das keine. Siehe `site/fehler/umwg-6-abs-2-verweis-5-abs-5.md`.
* **Eine Umwandlung kann nach zwei Fassungen laufen** (`umwg_gemischt`): 2009 entschied für den Ablauf die Einladung, für die Beilagen zur Anmeldung der Beschluss.

## Auslegung

* **20. Mai 2006:** Die Änderung trat ‚mit‘ diesem Tag in Kraft und gilt für Beschlüsse ‚nach diesem Zeitpunkt‘. Das Modell liest den Beginn des Tages als Zeitpunkt. Ein Beschluss vom 20. Mai folgt also schon dem neuen Recht.
* **1. August 2023:** Für diese Änderung gibt es keine Übergangsregel. Hat das Verfahren vorher begonnen und ist es nachher eingetragen worden, sagt das Modell `offen`. In der Sache änderte sich nur der Verweis auf das neue EU-Umgründungsgesetz.

## Zeitlicher Bereich

`neueFassung` gilt für Umwandlungen seit 1. Juli 1996; davor galt das Umwandlungsgesetz 1954.

## Nicht modelliert

* @nicht-modelliert p6/abs1/satz1: Für §§ 1, 2 und 5 Abs 1 änderte sich 2007 der Name der Gesellschaftsformen, etwa von der offenen Handelsgesellschaft zur offenen Gesellschaft. Eine Übergangsregel gibt es nur für § 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 UmwG (welche Fassung für eine Umwandlung gilt: Änderungen 2006, 2007, 2009 und 2023 nach dem Tag der Einberufung, des Beschlusses oder der Anmeldung) | `umwg_grenzen`, `umwg_gemischt`, `umwg_2023`, `umwg_p5abs5_unveraendert`

namespace AustrianLawLean.UmwG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-- Die Änderungen des Umwandlungsgesetzes mit eigener Regel in § 6. -/
inductive Aenderung where
  /-- § 4, BGBl. I Nr. 120/2005: Firma nach dem UGB (Abs 1). -/
  | firma2007
  /-- §§ 2, 3 und 5, BGBl. I Nr. 75/2006: Barabfindung, Vertrag, Treuhänder, Personengesellschaft (Abs 2). -/
  | abfindung2006
  /-- § 2, BGBl. I Nr. 72/2007: keine Umwandlung auf Kapitalgesellschaften mit Sitz in Österreich, der EU oder dem EWR (Abs 3). -/
  | euGesellschaften2007
  /-- § 2 Abs 3, BGBl. I Nr. 71/2009: Verweise auf das Aktiengesetz (Abs 4). -/
  | aktienrecht2009
  /-- § 3 Abs 1, BGBl. I Nr. 71/2009: Beilagen der Anmeldung (Abs 4). -/
  | beilagen2009
  /-- § 2 Abs 1, BGBl. I Nr. 78/2023: Verweis auf das EU-Umgründungsgesetz (Abs 5). -/
  | euUmgruendung2023
  deriving DecidableEq, Repr

/-- Die Tage einer Umwandlung. -/
structure Tage where
  einberufung : KalenderTag
  beschluss : KalenderTag
  anmeldung : KalenderTag
  eintragung : KalenderTag
  deriving DecidableEq, Repr

/-- Stimmt die Reihenfolge: Einberufung, Beschluss, Anmeldung, Eintragung? -/
def Tage.geordnet (t : Tage) : Bool :=
  Datum.le t.einberufung.val t.beschluss.val && Datum.le t.beschluss.val t.anmeldung.val && Datum.le t.anmeldung.val t.eintragung.val

/-- **§ 6:** Gilt für diese Umwandlung schon die geänderte Fassung? `none` bei falscher Reihenfolge der Tage und bei Beschlüssen vor dem 1. Juli 1996.
    * @key p6/abs1/satz2
    * @key p6/abs2/satz1
    * @key p6/abs2/satz2
    * @key p6/abs3
    * @key p6/abs4/satz1
    * @key p6/abs4/satz2
    * @key p6/abs4/satz3
    * @key p6/abs4/satz4
    * @key p6/abs4/satz5
    * @key p6/abs5 -/
def neueFassung (a : Aenderung) (t : Tage) : Option Wertung :=
  let nach := fun (letzterAlterTag tag : Datum) => Wertung.ofBool (Datum.lt letzterAlterTag tag)
  if !t.geordnet || Datum.lt t.beschluss.val ⟨1996, 7, 1⟩ then none
  else some (match a with
    | .firma2007 => nach ⟨2006, 12, 31⟩ t.anmeldung.val
    | .abfindung2006 => nach ⟨2006, 5, 19⟩ t.beschluss.val
    | .euGesellschaften2007 => nach ⟨2007, 12, 1⟩ t.anmeldung.val
    | .aktienrecht2009 => nach ⟨2009, 7, 31⟩ t.einberufung.val
    | .beilagen2009 => nach ⟨2009, 7, 31⟩ t.beschluss.val
    | .euUmgruendung2023 =>
      if Datum.lt t.eintragung.val ⟨2023, 8, 1⟩ then .nein
      else if Datum.lt t.einberufung.val ⟨2023, 8, 1⟩ then .offen else .ja)

/-- Beide Seiten jeder Grenze. -/
theorem umwg_grenzen :
    neueFassung .firma2007 ⟨kt 2006 11 2, kt 2006 12 1, kt 2006 12 31, kt 2007 1 15⟩ = some .nein ∧
    neueFassung .firma2007 ⟨kt 2006 11 2, kt 2006 12 1, kt 2007 1 1, kt 2007 1 15⟩ = some .ja ∧
    neueFassung .abfindung2006 ⟨kt 2006 5 2, kt 2006 5 19, kt 2006 6 1, kt 2006 6 20⟩ = some .nein ∧
    neueFassung .abfindung2006 ⟨kt 2006 5 2, kt 2006 5 20, kt 2006 6 1, kt 2006 6 20⟩ = some .ja ∧
    neueFassung .euGesellschaften2007 ⟨kt 2007 10 1, kt 2007 11 5, kt 2007 12 1, kt 2007 12 20⟩ = some .nein ∧
    neueFassung .euGesellschaften2007 ⟨kt 2007 10 1, kt 2007 11 5, kt 2007 12 2, kt 2007 12 20⟩ = some .ja ∧
    neueFassung .aktienrecht2009 ⟨kt 2009 8 1, kt 2009 9 1, kt 2009 9 1, kt 2009 9 20⟩ = some .ja ∧
    neueFassung .beilagen2009 ⟨kt 2009 7 1, kt 2009 7 31, kt 2009 9 1, kt 2009 9 20⟩ = some .nein ∧
    neueFassung .firma2007 ⟨kt 1996 5 2, kt 1996 6 30, kt 1996 7 1, kt 1996 7 15⟩ = none ∧
    neueFassung .firma2007 ⟨kt 1996 5 2, kt 1996 7 1, kt 1996 7 1, kt 1996 7 15⟩ = some .nein ∧
    neueFassung .firma2007 ⟨kt 2007 5 2, kt 2007 5 2, kt 2007 5 2, kt 2007 5 2⟩ = some .ja ∧
    neueFassung .firma2007 ⟨kt 2007 5 3, kt 2007 5 2, kt 2007 6 1, kt 2007 6 15⟩ = none ∧
    neueFassung .firma2007 ⟨kt 2007 5 2, kt 2007 6 2, kt 2007 6 1, kt 2007 6 15⟩ = none ∧
    neueFassung .firma2007 ⟨kt 2007 5 2, kt 2007 5 2, kt 2007 6 16, kt 2007 6 15⟩ = none := by
  decide

/-- Eingeladen im Juli 2009, beschlossen am 1. August 2009: Für den Ablauf gilt noch das alte Recht, für die Beilagen schon das neue. -/
theorem umwg_gemischt :
    neueFassung .aktienrecht2009 ⟨kt 2009 7 31, kt 2009 8 1, kt 2009 9 1, kt 2009 9 20⟩ = some .nein ∧
    neueFassung .beilagen2009 ⟨kt 2009 7 31, kt 2009 8 1, kt 2009 9 1, kt 2009 9 20⟩ = some .ja := by
  decide

/-- Für 2023 fehlt eine Übergangsregel: Wer mitten im Verfahren war, bekommt keine sichere Antwort. -/
theorem umwg_2023 :
    neueFassung .euUmgruendung2023 ⟨kt 2023 5 2, kt 2023 6 1, kt 2023 6 15, kt 2023 7 31⟩ = some .nein ∧
    neueFassung .euUmgruendung2023 ⟨kt 2023 5 2, kt 2023 6 1, kt 2023 6 15, kt 2023 8 1⟩ = some .offen ∧
    neueFassung .euUmgruendung2023 ⟨kt 2023 7 31, kt 2023 8 16, kt 2023 9 15, kt 2023 10 2⟩ = some .offen ∧
    neueFassung .euUmgruendung2023 ⟨kt 2023 8 1, kt 2023 8 16, kt 2023 9 15, kt 2023 10 2⟩ = some .ja := by
  decide

/-- Absätze des § 5. -/
inductive Absatz5 where
  | abs1 | abs2 | abs3 | abs4 | abs5
  deriving DecidableEq, Repr

/-- Welche Absätze des § 5 am 20. Mai 2006 einen neuen Text bekamen (Vergleich der Fassungen im RIS). -/
def geaendert2006 : Absatz5 → Bool
  | .abs1 | .abs2 => true
  | .abs3 | .abs4 | .abs5 => false

/-- Welche Absätze des § 5 der § 6 Abs 2 als geändert nennt. -/
def genanntInP6Abs2 : Absatz5 → Bool
  | .abs1 | .abs2 | .abs5 => true
  | .abs3 | .abs4 => false

/-- **Fehler im Gesetz:** § 6 Abs 2 nennt genau einen Absatz zu viel, den § 5 Abs 5. -/
theorem umwg_p5abs5_unveraendert (a : Absatz5) : (genanntInP6Abs2 a = true ∧ geaendert2006 a = false) ↔ a = .abs5 := by
  cases a <;> decide

end AustrianLawLean.UmwG.Uebergang
