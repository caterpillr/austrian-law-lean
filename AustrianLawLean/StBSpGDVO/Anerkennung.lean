import AustrianLawLean.StBSpGDVO.Ausbildung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkische Bergsportgesetz-Durchführungsverordnung: Anerkennung von Ausbildungen und Prüfungen (§§ 34 bis 41)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark (Gesetzesnummer 20001769, Zitat „StBSpG-DVO“), Gesamtfassung abgerufen am 29. Dezember 2026,
in Kraft seit 13. November 2023 (§ 45). Dokumente: § 34 (`LST40031430`), § 35 (`LST40031431`), § 36 (`LST40031432`), § 37
(`LST40031433`), § 38 (`LST40031434`), § 39 (`LST40031435`), § 40 (`LST40031436`), § 41 (`LST40031437`).

Zitate (wörtlich):
* **§ 34 Abs 3**: „ersetzt die Teilnahme am Ausbildungslehrgang für Berg- und Schiführerinnen/Berg- und Schiführer, sofern alle Kursteile der Winter- und Sommerausbildung absolviert wurden.“
* **§ 35 Abs 4**: „sofern alle Prüfungen der Winter- und Sommerausbildung absolviert wurden und die Prüfung vor einer staatlichen Institution abgelegt wurde.“
* **§ 36 Abs 3**: „Andere Ausbildungen können bei zusätzlichem Nachweis einer Führungstätigkeit im Canyoning im Ausmaß von zumindest 9 Monaten anerkannt werden, wenn zusätzlich im Rahmen eines zweitägigen Ausbildungskurses mit immanentem Prüfungscharakter“
* **§ 37 Abs 1**: „soferne die Prüfung vor einer staatlich anerkannten Institution abgelegt wurde.“
* **§ 39 Abs 1**: „wenn die Ausbildung auf Grundlage des ab 1. Oktober 2018 gültigen Lehrplans absolviert wurde.“
* **§ 40 Abs 2**: „bei Absolvierung sämtlicher Sommer- und Winterausbildungsmodule des VAVÖ“

RIS-Judikatur: Abfragen nach „StBSpG-DVO“ (LVwG) und „StBSpG“ (VwGH) am 30. Dezember 2026, je null Rechtssätze.

## Geltungsbeginn

§ 45: Inkrafttreten am 13. November 2023. Die Funktionen mit `Am` geben für einen Stichtag (Tag der Entscheidung über die Anerkennung) davor
keine Aussage. Übergangsbestimmungen enthält die Verordnung nicht; wann die Vorbildung selbst erworben wurde, ist außer bei § 39 Abs 1
(Lehrplan ab 1. Oktober 2018) ohne Belang.

## Annahmen und Lesarten

1. **„ersetzt“** bedeutet, dass die genannte Teilnahme oder Prüfung nicht mehr nötig ist. Die weiteren Zulassungsvoraussetzungen bleiben.
2. **§ 34 Abs 2 Satz 1** gilt auch für die Schiführerausbildung der Diplomschilehrer (Anwendung). **§ 34 Abs 2 Satz 2** (Freeride-Kurs) und **§ 35 Abs 3** (Freeride-Nachweis): Ohne den Nachweis, dass die Ausbildung den Freeridekurs beinhaltet
   hat, ersetzt die Ausbildung den Freeridekurs nicht. Bei § 35 Abs 3 lässt der Satzbau offen, ob die Bedingung nur den Teil „Freeriden“ oder die
   ganze Aufzählung trifft: dort sind die anderen Teile ohne den Nachweis `offen`.
3. **§ 36 Abs 3** ist eine Kann-Anerkennung („können … anerkannt werden“): sind die Voraussetzungen erfüllt, `offen`; fehlt eine, `nein`.
4. **§ 41 Abs 2** verweist auf die in ‚§ 27f‘ festgelegten Ausbildungsziele (als §§ 27 und folgende gelesen); der Nachweis durch die
   Ergänzungsprüfung ist Eingabe.
5. **Ersetzt das Ganze, so auch die Teile** (§ 34 Abs 1 und 3, § 35 Abs 1 und 4): einzelne Kurse und Prüfungsteile (Anwendung).
6. **Instruktoren:** §§ 38 Abs 2 und 39 Abs 1 (Lehrauftritt) nennen Instruktoren und Trainer nach der Verordnung über die Bundessportakademien,
   §§ 39 Abs 2 und 3 Instruktoren nach der Verordnung über die Lehrpläne für Leibeserzieher und Sportlehrer: zwei verschiedene Abschlüsse.
7. **Nicht geregelt** (`none`): eine Vorbildung, die für die Leistung nirgends genannt ist.

## Nicht modelliert

* Ob eine konkrete Ausbildung „entsprechend der Regelung der Internationalen Vereinigung der Bergführerverbände“ ist, welche Ausbildungen „nach den
  Vorschriften anderer Bundesländer“ abgeschlossen sind: Tatsachen.
* § 38 Abs 2: Lehrinhalte des dreitägigen Moduls. § 40 Abs 2: der genannte „Ausbildungskurs für Wanderführerinnen/Wanderführer“ ist als der
  Bergwanderführerkurs gelesen. § 41 Abs 2 letzter Satz (Bekanntgabe des Termins auf der Homepage).
-/
-- Modultabelle: §§ 34 bis 41 StBSpG-DVO (Anerkennung) | `stmk_freeride_ohne_nachweis_nicht_ersetzt`, `stmk_andere_canyoningausbildung_nie_ja`

namespace AustrianLawLean.StBSpGDVO.Anerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StBSpGDVO.Ausbildung

/-! ## Berg- und Schiführer -/

/-- Die Vorbildungen der §§ 34 und 35. -/
inductive Vorbildung where
  /-- Lehrgang bzw. Abschlussprüfung nach dem Bundessportakademiengesetz (§ 34 Abs 1, § 35 Abs 1). -/
  | bspaBergfuehrer
  /-- Schiführerausbildung nach dem Steiermärkischen Schischulgesetz 1997 (§ 34 Abs 2 Satz 1). -/
  | stmkSchifuehrer
  /-- Schiführerausbildung für Diplomschilehrer nach dem Steiermärkischen Schischulgesetz 1997 (§ 34 Abs 2 Satz 2, § 35 Abs 3). -/
  | stmkDiplomschilehrer
  /-- Diplomschilehrerausbildung nach dem Schischulgesetz (§ 35 Abs 2). -/
  | diplomschilehrer
  /-- Ausbildung oder Prüfung nach der Regelung der Internationalen Vereinigung der Bergführerverbände (§ 34 Abs 3, § 35 Abs 4). -/
  | ivbv
  deriving DecidableEq, Repr

/-- Die Leistungen, die ersetzt werden können. -/
inductive Teil where
  | schisportlicherAufnahmeteil | kursSchitouren | kursSchitechnik1 | kursSchitechnik2 | kursFreeriden | ganzeAusbildung
  | pruefungSchitouren | pruefungSchitechnik1 | pruefungSchitechnik2 | pruefungFreeriden | ganzePruefung
  deriving DecidableEq, Repr

/-- Tatsachen, die die §§ 34 und 35 verlangen. -/
structure Nachweise34 where
  /-- Die Schiführerausbildung hat den Freeridekurs beinhaltet (§ 34 Abs 2 Satz 2, § 35 Abs 3). -/
  freerideEnthalten : Bool
  /-- Alle Kursteile der Winter- und Sommerausbildung (§ 34 Abs 3). -/
  alleWinterSommer : Bool
  /-- Die Prüfung wurde vor einer staatlichen Institution abgelegt (§ 35 Abs 4). -/
  staatlicheInstitution : Bool
  /-- Die Abschlussprüfung nach dem Bundessportakademiengesetz wurde positiv abgelegt (§ 35 Abs 1). -/
  abschlusspruefungBestanden : Bool
  /-- Alle Prüfungen der Winter- und Sommerausbildung wurden absolviert (§ 35 Abs 4). -/
  allePruefungen : Bool

/-- §§ 34 und 35: ersetzt die Vorbildung die Leistung? `none`: nicht geregelt. -/
def ersetztBergfuehrer (n : Nachweise34) : Vorbildung → Teil → Option Wertung
  | .bspaBergfuehrer, t => match t with
    | .schisportlicherAufnahmeteil => none
    | .ganzeAusbildung | .kursSchitouren | .kursSchitechnik1 | .kursSchitechnik2 | .kursFreeriden => some .ja
    | .ganzePruefung | .pruefungSchitouren | .pruefungSchitechnik1 | .pruefungSchitechnik2 | .pruefungFreeriden =>
      some (if n.abschlusspruefungBestanden then .ja else .nein)
  | .stmkSchifuehrer, t => match t with
    | .schisportlicherAufnahmeteil | .kursSchitouren | .kursSchitechnik1 | .kursSchitechnik2 => some .ja
    | _ => none
  | .stmkDiplomschilehrer, t => match t with
    | .schisportlicherAufnahmeteil | .kursSchitouren | .kursSchitechnik1 | .kursSchitechnik2 => some .ja
    | .kursFreeriden => some (if n.freerideEnthalten then .ja else .nein)
    | .pruefungFreeriden => some (if n.freerideEnthalten then .ja else .nein)
    | .pruefungSchitouren | .pruefungSchitechnik1 | .pruefungSchitechnik2 =>
      some (if n.freerideEnthalten then .ja else .offen)
    | _ => none
  | .diplomschilehrer, t => match t with
    | .schisportlicherAufnahmeteil | .pruefungSchitechnik1 | .pruefungSchitechnik2 => some .ja
    | _ => none
  | .ivbv, t => match t with
    | .schisportlicherAufnahmeteil => none
    | .ganzeAusbildung | .kursSchitouren | .kursSchitechnik1 | .kursSchitechnik2 | .kursFreeriden =>
      some (if n.alleWinterSommer then .ja else .nein)
    | .ganzePruefung | .pruefungSchitouren | .pruefungSchitechnik1 | .pruefungSchitechnik2 | .pruefungFreeriden =>
      some (if n.allePruefungen && n.staatlicheInstitution then .ja else .nein)

/-- § 34 und § 35 mit Stichtag: vor dem 13. November 2023 keine Aussage. -/
def ersetztBergfuehrerAm (stichtag : Datum) (n : Nachweise34) (v : Vorbildung) (t : Teil) : Option Wertung :=
  if Datum.lt stichtag fassungAb then none else ersetztBergfuehrer n v t

/-- **Satz (Freeride):** Ohne den Nachweis, dass die Schiführerausbildung den Freeridekurs beinhaltet hat, ersetzt sie weder den Kurs noch die
Prüfung Freeriden. -/
theorem stmk_freeride_ohne_nachweis_nicht_ersetzt (n : Nachweise34) (h : n.freerideEnthalten = false) :
    ersetztBergfuehrer n .stmkDiplomschilehrer .kursFreeriden = some .nein ∧
    ersetztBergfuehrer n .stmkDiplomschilehrer .pruefungFreeriden = some .nein := by
  simp [ersetztBergfuehrer, h]

/-! ## Canyoningführer -/

/-- § 36: die Wege, die die Ausbildung ersetzen. -/
inductive CanyoningVorbildung where
  | ivbvLehrgang
  | anderesBundesland
  /-- Andere Ausbildung mit Führungstätigkeit und zweitägigem Ausbildungskurs (§ 36 Abs 3). -/
  | andere (fuehrungMonate : Nat) (zweitaegigerKursMitNachweis : Bool)

/-- § 36: ersetzt die Vorbildung die Teilnahme am Ausbildungslehrgang? Bei anderen Ausbildungen nur eine Kann-Anerkennung. -/
def canyoningAusbildungErsetzt : CanyoningVorbildung → Wertung
  | .ivbvLehrgang => .ja
  | .anderesBundesland => .ja
  | .andere m k => if 9 ≤ m && k then .offen else .nein

/-- **Satz (§ 36 Abs 3):** Eine andere Ausbildung wird nie von Rechts wegen anerkannt. -/
theorem stmk_andere_canyoningausbildung_nie_ja (m : Nat) (k : Bool) : canyoningAusbildungErsetzt (.andere m k) ≠ .ja := by
  simp only [canyoningAusbildungErsetzt]
  by_cases h : (9 ≤ m && k) = true <;> simp [h]

/-- § 37: die Wege, die die Prüfung ersetzen. -/
inductive CanyoningPruefungsweg where
  | ivbvPruefung (staatlichAnerkannt : Bool)
  | anderesBundesland
  /-- Die nach § 36 Abs 3 erfolgreich nachgewiesenen Ausbildungsziele. -/
  | ausbildungszieleNach36 (nachgewiesen : Bool)

/-- § 37. -/
def canyoningPruefungErsetzt : CanyoningPruefungsweg → Wertung
  | .ivbvPruefung s => if s then .ja else .nein
  | .anderesBundesland => .ja
  | .ausbildungszieleNach36 n => if n then .ja else .nein

/-! ## Sportkletterlehrer -/

/-- Die Wege der §§ 38 und 39. -/
inductive SkVorbildung where
  /-- Lehrgang Berg- und Schiführer nach dem Bundessportakademiengesetz (§ 38 Abs 1; Abschlussprüfung § 39 Abs 1). -/
  | bspaBergfuehrer (lehrplanAb2018 : Bool)
  /-- Instruktor bzw. Trainer für Sportklettern nach der Verordnung über die Bundessportakademien (§ 38 Abs 2). -/
  | instruktorBspa
  /-- Instruktor für Sportklettern nach der Verordnung über die Lehrpläne für Leibeserzieher und Sportlehrer (§ 39 Abs 2). -/
  | instruktorLeibeserzieher
  /-- Sportkletterlehrerausbildung bzw. -prüfung nach der Regelung der Internationalen Vereinigung der Bergführerverbände (§ 38 Abs 3, § 39 Abs 4). -/
  | ivbvSportklettern (staatlichAnerkannt : Bool)
  /-- Prüfung zum Berg- und Schiführer nach der Regelung der Internationalen Vereinigung der Bergführerverbände (§ 39 Abs 3). -/
  | ivbvBergfuehrer
  | anderesBundesland

/-- Die Folge der Anerkennung: ganz, mit Zusatz oder gar nicht geregelt. -/
inductive Ersatz where
  | ganz
  /-- Ersetzt außer vier Gegenstände (Berufskunde, Natur- und Umweltkunde, Ethik und Konfliktmanagement, Rettungstechniken und Erste Hilfe).
  Bei der Ausbildung (§ 38 Abs 2) sind diese in einem dreitägigen Modul zu lernen; bei der Prüfung (§ 39 Abs 2) kommt die eintägige
  Ergänzungsprüfung zum Kletterniveau dazu. -/
  | ohneVierGegenstaende (ergaenzungspruefungKlettern : Bool)
  /-- Ersetzt, wenn eine eintägige Ergänzungsprüfung bestanden wird (Klettertechnik des § 21, gegebenenfalls Lehrauftritt). -/
  | mitErgaenzungspruefung (lehrauftritt : Bool)
  | nichtErsetzt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 38: was die Ausbildung ersetzt. -/
def skAusbildung : SkVorbildung → Ersatz
  | .bspaBergfuehrer _ => .ganz
  | .instruktorBspa => .ohneVierGegenstaende false
  | .instruktorLeibeserzieher => .nichtGeregelt
  | .ivbvSportklettern _ => .ganz
  | .ivbvBergfuehrer => .nichtGeregelt
  | .anderesBundesland => .ganz

/-- § 39: was die Prüfung ersetzt. `instruktorBspaPruefung` lässt den Lehrauftritt bei Abs 1 entfallen, `instruktorLeibPruefung` bei Abs 3. -/
def skPruefung (v : SkVorbildung) (instruktorBspaPruefung instruktorLeibPruefung : Bool) : Ersatz :=
  match v with
  | .bspaBergfuehrer ab2018 => if ab2018 then .ganz else .mitErgaenzungspruefung (!instruktorBspaPruefung)
  | .instruktorBspa => .nichtGeregelt
  | .instruktorLeibeserzieher => .ohneVierGegenstaende true
  | .ivbvBergfuehrer => .mitErgaenzungspruefung (!instruktorLeibPruefung)
  | .ivbvSportklettern s => if s then .ganz else .nichtErsetzt
  | .anderesBundesland => .ganz

/-- **Satz (Ausbildung und Prüfung an der Bundessportakademie):** Die Berg- und Schiführerausbildung ersetzt den Sportkletterlehrgang immer, die
Abschlussprüfung die Sportkletterlehrerprüfung ohne Zusatz genau dann, wenn der Lehrplan ab 1. Oktober 2018 zugrunde lag. -/
theorem stmk_bspa_ausbildung_ganz_pruefung_je_lehrplan (p i j : Bool) :
    skAusbildung (.bspaBergfuehrer p) = .ganz ∧ (skPruefung (.bspaBergfuehrer p) i j = .ganz ↔ p = true) := by
  cases p <;> cases i <;> cases j <;> decide

/-! ## Bergwanderführer -/

/-- Die Wege der §§ 40 und 41. -/
inductive WanderVorbildung where
  | anderesBundesland
  /-- Wanderführerausbildung bzw. -prüfung des Verbandes alpiner Vereine Österreichs. -/
  | vavoe (alleSommerUndWinterModule : Bool) (ergaenzungspruefungSommerUndWinter : Bool)

/-- § 40: ersetzt die Ausbildung die Teilnahme am Ausbildungskurs? -/
def wanderAusbildungErsetzt : WanderVorbildung → Bool
  | .anderesBundesland => true
  | .vavoe alle _ => alle

/-- § 41: ersetzt die Prüfung die Bergwanderführerprüfung? -/
def wanderPruefungErsetzt : WanderVorbildung → Bool
  | .anderesBundesland => true
  | .vavoe _ erg => erg

/-! ## Beispiele -/

/-- Alle Nachweise erbracht. -/
def alleNachweise : Nachweise34 := ⟨true, true, true, true, true⟩

example : ersetztBergfuehrer alleNachweise .bspaBergfuehrer .ganzePruefung = some .ja := by decide
example : ersetztBergfuehrer alleNachweise .stmkSchifuehrer .kursSchitouren = some .ja := by decide
example : ersetztBergfuehrer alleNachweise .stmkSchifuehrer .kursFreeriden = none := by decide
example : ersetztBergfuehrer ⟨false, true, true, true, true⟩ .stmkDiplomschilehrer .pruefungSchitouren = some .offen := by decide
example : ersetztBergfuehrer alleNachweise .stmkDiplomschilehrer .pruefungSchitouren = some .ja := by decide
example : ersetztBergfuehrer alleNachweise .diplomschilehrer .pruefungSchitechnik2 = some .ja := by decide
example : ersetztBergfuehrer alleNachweise .diplomschilehrer .pruefungFreeriden = none := by decide
example : ersetztBergfuehrer ⟨true, false, true, true, true⟩ .ivbv .ganzeAusbildung = some .nein := by decide
example : ersetztBergfuehrer ⟨true, true, false, true, true⟩ .ivbv .ganzePruefung = some .nein := by decide
example : ersetztBergfuehrer ⟨true, true, true, false, true⟩ .bspaBergfuehrer .ganzePruefung = some .nein := by decide
example : ersetztBergfuehrerAm ⟨2023, 11, 12⟩ alleNachweise .bspaBergfuehrer .ganzePruefung = none := by decide
example : ersetztBergfuehrerAm ⟨2023, 11, 13⟩ alleNachweise .bspaBergfuehrer .ganzePruefung = some .ja := by decide
example : canyoningAusbildungErsetzt (.andere 9 true) = .offen ∧ canyoningAusbildungErsetzt (.andere 8 true) = .nein := by decide
example : canyoningAusbildungErsetzt (.andere 9 false) = .nein := by decide
example : canyoningPruefungErsetzt (.ivbvPruefung false) = .nein ∧ canyoningPruefungErsetzt .anderesBundesland = .ja := by decide
example : skPruefung (.bspaBergfuehrer false) false false = .mitErgaenzungspruefung true := by decide
example : skPruefung (.bspaBergfuehrer false) true false = .mitErgaenzungspruefung false := by decide
example : skPruefung (.bspaBergfuehrer false) false true = .mitErgaenzungspruefung true := by decide
example : skPruefung .ivbvBergfuehrer true false = .mitErgaenzungspruefung true := by decide
example : skPruefung .ivbvBergfuehrer false true = .mitErgaenzungspruefung false := by decide
example : skPruefung (.ivbvSportklettern false) false false = .nichtErsetzt := by decide
example : skPruefung .instruktorLeibeserzieher false false = .ohneVierGegenstaende true := by decide
example : skPruefung .instruktorBspa false false = .nichtGeregelt := by decide
example : skAusbildung .instruktorBspa = .ohneVierGegenstaende false := by decide
example : skAusbildung .instruktorLeibeserzieher = .nichtGeregelt := by decide
example : ersetztBergfuehrer ⟨false, false, false, false, false⟩ .stmkDiplomschilehrer .kursSchitouren = some .ja := by decide
example : ersetztBergfuehrer alleNachweise .bspaBergfuehrer .kursFreeriden = some .ja := by decide
example : ersetztBergfuehrer alleNachweise .bspaBergfuehrer .schisportlicherAufnahmeteil = none := by decide
example : ersetztBergfuehrer ⟨true, false, true, true, true⟩ .ivbv .kursSchitouren = some .nein := by decide
example : wanderAusbildungErsetzt (.vavoe false true) = false ∧ wanderAusbildungErsetzt (.vavoe true false) = true := by decide
example : wanderPruefungErsetzt (.vavoe true false) = false ∧ wanderPruefungErsetzt (.vavoe false true) = true := by decide

end AustrianLawLean.StBSpGDVO.Anerkennung
