import AustrianLawLean.SPG.Behoerden

/-!
# Der Identitätsausweis (§ 35a SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 35a (`NOR40202110`) in Kraft ab 25. Mai 2018.

* **Wer:** Österreichische Staatsbürger mit Hauptwohnsitz in Österreich bekommen ihn auf Antrag.
* **Wo:** bei der Sicherheitsbehörde am Hauptwohnsitz, in 15 Städten bei der Landespolizeidirektion, sonst bei der Bezirkshauptmannschaft oder dem Magistrat.
* **Zurückgeben** muss man ihn, wenn er unleserlich ist, das Foto nicht mehr passt oder sich Name oder Geschlecht geändert haben.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 35a SPG.

* **VwGH Ra 2018/01/0057** (`ECLI:AT:VWGH:2018:RA2018010057.L02`): Eine »Adelsbezeichnung (vorliegend "Baron von") ist nicht Bestandteil des Namens österreichischer Staatsbürger« und kommt daher nicht in den Ausweis.

## Befunde

* **Umziehen schadet nicht** (`spg_identitaetsausweis_zurueck`): Der Ausweis nennt den Hauptwohnsitz bei der Ausstellung. Eine neue Adresse ist kein Grund, ihn zurückzugeben.
* **Falsche Daten** (`spg_identitaetsausweis_abnehmen`): Ist ein Identitätsdatum offenkundig falsch, darf die Polizei den Ausweis abnehmen, auch wenn man ihn sonst nicht zurückgeben müsste.

## Auslegung

* **Wien:** Dort ist die Landespolizeidirektion Sicherheitsbehörde erster Instanz und damit auch für diesen Ausweis zuständig.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 35a gilt so seit 25. Mai 2018.

## Nicht modelliert

* @nicht-modelliert p35a/abs1/satz2: Verordnung über die Gestaltung des Ausweises.
* @nicht-modelliert p35a/abs5: Verarbeitung und Löschung der Daten aus dem Verfahren.
* Personalausweis und Reisepass nach dem Passgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 35a SPG, VwGH Ra 2018/01/0057 | `spg_identitaetsausweis_antrag`, `spg_identitaetsausweis_zurueck`, `spg_identitaetsausweis_abnehmen`, `spg_identitaetsausweis_ersatz`

namespace AustrianLawLean.SPG.Identitaetsausweis

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Behoerden (Ort Behoerde)

/-- Wer den Ausweis beantragt. -/
structure Antrag where
  staatsbuerger : Bool
  /-- Hauptwohnsitz in Österreich, falls es einen gibt. -/
  hauptwohnsitz : Option Ort
  deriving DecidableEq, Repr

/-- § 35a Abs 1 Satz 1: Welche Behörde muss den Ausweis ausstellen? `none`: Es besteht kein Anspruch.
    * @key p35a/abs1/satz1 -/
def Antrag.zustaendig (a : Antrag) : Option Behoerde := if a.staatsbuerger then a.hauptwohnsitz.map Ort.ersteInstanz else none

/-- Zustand eines ausgestellten Ausweises. -/
structure Zustand where
  /-- Eintragungen, Unterschriften oder Stempel der Behörde sind unkenntlich. -/
  unkenntlich : Bool
  bildFehlt : Bool
  /-- Das Foto lässt den Inhaber nicht mehr einwandfrei erkennen. -/
  bildPasstNicht : Wertung
  /-- Name oder Geschlecht haben sich geändert. -/
  nameOderGeschlechtGeaendert : Bool
  /-- Name, Geschlecht, Geburtsdatum oder Geburtsort sind offenkundig falsch wiedergegeben. -/
  datumOffenkundigFalsch : Wertung
  /-- Der Hauptwohnsitz ist seit der Ausstellung ein anderer. Nach Abs 2 spielt das keine Rolle. -/
  umgezogen : Bool
  deriving DecidableEq, Repr

/-- § 35a Abs 2: Muss man den Ausweis sofort bei der Behörde abgeben?
    * @key p35a/abs2/satz1
    * @key p35a/abs2/z1
    * @key p35a/abs2/z2
    * @key p35a/abs2/z3 -/
def Zustand.mussAbgeben (z : Zustand) : Wertung := oder (ofBool (z.unkenntlich || z.bildFehlt || z.nameOderGeschlechtGeaendert)) z.bildPasstNicht

/-- § 35a Abs 3: Darf die Polizei den vorgewiesenen Ausweis abnehmen? Sie muss ihn sofort der Behörde vorlegen.
    * @key p35a/abs3 -/
def Zustand.darfAbnehmen (z : Zustand) : Wertung := oder z.mussAbgeben z.datumOffenkundigFalsch

/-- § 35a Abs 4: Darf eine andere als die zuständige Behörde einen neuen Ausweis ausstellen? `abgenommen`: Die Polizei hat ihn nach Abs 3 abgenommen. Sonst bleibt es bei der Behörde des Hauptwohnsitzes.
    * @key p35a/abs4 -/
def andereBehoerdeDarf (abgenommen : Bool) (dringendNoetig datenStehenFest : Wertung) (zustaendigeStimmtZu : Bool) : Wertung :=
  und (ofBool (abgenommen && zustaendigeStimmtZu)) (und dringendNoetig datenStehenFest)

/-- Den Ausweis gibt es für Staatsbürger mit Hauptwohnsitz in Österreich, je nach Ort bei der Landespolizeidirektion oder der Bezirksverwaltungsbehörde. -/
theorem spg_identitaetsausweis_antrag :
    Antrag.zustaendig ⟨true, some (.stadt .graz)⟩ = some .landespolizeidirektion ∧ Antrag.zustaendig ⟨true, some (.andererOrt .tirol)⟩ = some .bezirksverwaltungsbehoerde ∧
    Antrag.zustaendig ⟨false, some (.stadt .graz)⟩ = none ∧ Antrag.zustaendig ⟨true, none⟩ = none := by
  decide

/-- Befund: Zurückgeben muss man den Ausweis, wenn er unleserlich ist, das Foto fehlt oder nicht passt oder Name oder Geschlecht anders sind. Ein Umzug allein genügt nicht. -/
theorem spg_identitaetsausweis_zurueck :
    let z : Zustand := ⟨false, false, nein, false, nein, true⟩
    z.mussAbgeben = nein ∧ { z with unkenntlich := true }.mussAbgeben = ja ∧ { z with bildFehlt := true }.mussAbgeben = ja ∧ { z with bildPasstNicht := ja }.mussAbgeben = ja ∧
    { z with bildPasstNicht := offen }.mussAbgeben = offen ∧ { z with nameOderGeschlechtGeaendert := true }.mussAbgeben = ja := by
  decide

/-- Befund: Abnehmen darf ihn die Polizei auch bei einem offenkundig falschen Datum. -/
theorem spg_identitaetsausweis_abnehmen :
    let z : Zustand := ⟨false, false, nein, false, nein, false⟩
    z.darfAbnehmen = nein ∧ { z with datumOffenkundigFalsch := ja }.darfAbnehmen = ja ∧ { z with datumOffenkundigFalsch := ja }.mussAbgeben = nein ∧
    { z with unkenntlich := true }.darfAbnehmen = ja := by
  decide

/-- Eine andere Behörde hilft nur nach einer Abnahme durch die Polizei, mit Zustimmung der zuständigen, wenn es dringend ist und die Daten feststehen. -/
theorem spg_identitaetsausweis_ersatz :
    andereBehoerdeDarf true ja ja true = ja ∧ andereBehoerdeDarf true ja ja false = nein ∧ andereBehoerdeDarf true nein ja true = nein ∧ andereBehoerdeDarf true ja nein true = nein ∧
    andereBehoerdeDarf false ja ja true = nein := by
  decide

end AustrianLawLean.SPG.Identitaetsausweis
