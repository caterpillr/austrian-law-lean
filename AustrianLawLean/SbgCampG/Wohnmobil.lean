import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Campingplatzgesetz: Wohnmobil-Campingplätze (§§ 2 Z 2a, 12a Abs 1 bis 3, 5 und 7 S.CampG)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 28. Dezember 2026, CC BY 4.0. Salzburger Campingplatzgesetz (Gesetzesnummer `20000849`): § 2 (`LSB40031099`), § 12a (`LSB40031107`), beide ab 1. August 2026; § 12a gab es vorher nicht.

Zitate:
* **§ 2 Z 2a S.CampG:** „und der maximal zwölf Stellplätze umfasst“
* **§ 12a Abs 1 S.CampG:** „Die §§ 3, 4, 5 Abs 1, 2 und Abs 3 Z 1 und 2, (§) 6, 7, 7a, 7c und 8 sind auf Wohnmobil-Campingplätze nicht anzuwenden.“
* **§ 12a Abs 3 S.CampG:** „Die Stellplätze sind eindeutig durch Bodenmarkierungen festzulegen.“
* **§ 12a Abs 7 S.CampG:** „Die Behörde hat den Betrieb eines Wohnmobil-Campingplatzes zu untersagen, wenn“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 2 Z 2a und § 12a gelten seit 1. August 2026 (LGBl Nr 64/2026, § 16 Abs 10). Die Funktionen nehmen einen Stichtag und geben davor `none`.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026. § 12a gilt seit 1. August 2026; eine Entscheidung dazu wurde nicht gefunden (Suche wie in `SbgCampG.Uebergang`).

## Befunde

* **Ein Wohnmobil-Campingplatz braucht keine Bewilligung, keine Widmung Campingplatz und keine Kfz-Abstellplätze (`keine_bewilligung`), er bleibt aber an § 5 Abs 3 Z 3 und 4 gebunden.**
* **Höchstens zwölf Stellplätze (`stellplatz_grenze`).**
* **§ 9 (Platzordnung, Erreichbarkeit) gilt auch auf Wohnmobil-Campingplätzen:** § 12a Abs 1 wendet die Bestimmungen für Campingplätze an und nimmt § 9 nicht aus.

## Nicht modelliert

* § 2 Z 2a: die Gebiete (Schutzgebiete nach §§ 12, 19, 22a, 22b NSchG, freie Landschaft in Landschaftsschutzgebieten, Ausnahme für touristisch gewerbliche Betriebsstätten) sind Eingabe `imGeschuetztenBereich`.
* § 12a Abs 1 Satz 2 (Maßgaben zu §§ 10 und 11 zu mitangewendeten Rechtsvorschriften) und letzter Satz (Naturschutzgesetz), § 12a Abs 4 und 6 stehen in `SbgCampG.Verfahren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Z 2a, 12a Abs 1 bis 3, 5 und 7 S.CampG | `keine_bewilligung`, `stellplatz_grenze`, `untersagungsgruende`

namespace AustrianLawLean.SbgCampG.Wohnmobil

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 16 Abs 10: seit 1. August 2026. -/
def seit2026 : Datum := ⟨2026, 8, 1⟩

/-- Die Merkmale eines Platzes nach § 2 Z 2a. -/
structure Platz where
  befestigteFlaechen : Bool
  imGeschuetztenBereich : Bool
  nurWohnmobileMitFestenTanks : Bool
  stellplaetze : Nat

/-- § 2 Z 2a: Ist es ein Wohnmobil-Campingplatz? `merkmaleZ2` steht für die übrigen Merkmale des § 2 Z 2. Die Flächen müssen bereits befestigt sein; das Feld `nurWohnmobileMitFestenTanks` umfasst auch Kassettentoiletten, wie der Text sie zulässt. `none` vor dem 1. August 2026. -/
def istWohnmobilPlatz (stichtag : Datum) (p : Platz) (merkmaleZ2 : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (if p.befestigteFlaechen && !p.imGeschuetztenBereich && p.nurWohnmobileMitFestenTanks && decide (p.stellplaetze ≤ 12)
    then merkmaleZ2 else .nein)

/-- **Satz (Grenze):** Zwölf Stellplätze gehen, dreizehn nicht; ein Schutzgebiet oder fehlende Tanks schließen den Begriff aus. -/
theorem stellplatz_grenze :
    istWohnmobilPlatz ⟨2026, 9, 1⟩ ⟨true, false, true, 12⟩ .ja = some .ja ∧ istWohnmobilPlatz ⟨2026, 9, 1⟩ ⟨true, false, true, 13⟩ .ja = some .nein ∧
      istWohnmobilPlatz ⟨2026, 9, 1⟩ ⟨false, false, true, 5⟩ .ja = some .nein ∧ istWohnmobilPlatz ⟨2026, 9, 1⟩ ⟨true, true, true, 5⟩ .ja = some .nein ∧
      istWohnmobilPlatz ⟨2026, 9, 1⟩ ⟨true, false, false, 5⟩ .ja = some .nein ∧ istWohnmobilPlatz ⟨2026, 9, 1⟩ ⟨true, false, true, 5⟩ .offen = some .offen ∧ istWohnmobilPlatz ⟨2026, 7, 31⟩ ⟨true, false, true, 5⟩ .ja = none := by
  decide

/-! ## Welche Bestimmungen gelten (§ 12a Abs 1) -/

/-- Die Bestimmungen, nach denen § 12a Abs 1 gefragt werden kann. -/
inductive Bestimmung where
  | par3
  | par4
  | par5Abs1
  | par5Abs2
  | par5Abs3Z1
  | par5Abs3Z2
  | par5Abs3Z3
  | par5Abs3Z4
  | par6
  | par7
  | par7a
  | par7b
  | par7c
  | par8
  | par8a
  | par9
  | par10
  | par11
  | par12
  deriving DecidableEq, Repr

/-- § 12a Abs 1 Satz 1 und 3: Ist die Bestimmung auf Wohnmobil-Campingplätze anzuwenden? Ausgenommen sind nur die ausdrücklich genannten; alle anderen für Campingplätze geltenden Bestimmungen gelten. `none` vor dem 1. August 2026. -/
def anzuwenden (stichtag : Datum) (b : Bestimmung) : Option Bool :=
  if Datum.lt stichtag seit2026 then none
  else some (match b with
    | .par3 | .par4 | .par5Abs1 | .par5Abs2 | .par5Abs3Z1 | .par5Abs3Z2 | .par6 | .par7 | .par7a | .par7c | .par8 => false
    | _ => true)

/-- **Satz:** Keine Bewilligung, keine Widmungspflicht, keine Kfz-Abstellplatzpflicht; die Gefährdungs- und Belästigungsverbote, § 8a und § 9 gelten. -/
theorem keine_bewilligung :
    let t : Datum := ⟨2026, 9, 1⟩
    anzuwenden t .par3 = some false ∧ anzuwenden t .par5Abs1 = some false ∧ anzuwenden t .par5Abs2 = some false ∧
      anzuwenden t .par5Abs3Z3 = some true ∧ anzuwenden t .par5Abs3Z4 = some true ∧ anzuwenden t .par8a = some true ∧
      anzuwenden t .par9 = some true ∧ anzuwenden t .par7b = some true ∧ anzuwenden t .par12 = some true ∧
      anzuwenden ⟨2026, 7, 31⟩ .par3 = none := by
  decide

/-! ## Ausstattung, Anzeige und Untersagung (§ 12a Abs 2, 3, 5, 7) -/

/-- § 12a Abs 2 und 3: Ver- und Entsorgungsstation für Trink- und Abwasser, Einrichtung zur Fäkalentsorgung, Einrichtungen zur Abfallentsorgung und Bodenmarkierungen. -/
def ausstattungGenuegt (stichtag : Datum) (versorgungsstation faekalentsorgung abfall bodenmarkierungen : Bool) : Option Bool :=
  if Datum.lt stichtag seit2026 then none else some (versorgungsstation && faekalentsorgung && abfall && bodenmarkierungen)

theorem ausstattung_faelle_wohnmobil :
    let t : Datum := ⟨2026, 9, 1⟩
    ausstattungGenuegt t true true true true = some true ∧ ausstattungGenuegt t false true true true = some false ∧
      ausstattungGenuegt t true false true true = some false ∧ ausstattungGenuegt t true true false true = some false ∧
      ausstattungGenuegt t true true true false = some false ∧ ausstattungGenuegt ⟨2026, 7, 31⟩ true true true true = none := by
  decide

/-- Die Unterlagen der Anzeige nach § 12a Abs 5. -/
inductive Unterlage where
  | lageplan
  | betriebsbeschreibungPlaene
  | gestaltungskonzept
  | eigentumsnachweis
  | eigentuemerZustimmung
  deriving DecidableEq, Repr

/-- § 12a Abs 5: Unterlagen. -/
def unterlagen (stichtag : Datum) (eigentuemer : Bool) : Option (List Unterlage) :=
  if Datum.lt stichtag seit2026 then none
  else some [.lageplan, .betriebsbeschreibungPlaene, .gestaltungskonzept, if eigentuemer then .eigentumsnachweis else .eigentuemerZustimmung]

theorem unterlagen_fremdgrund_wohnmobil :
    unterlagen ⟨2026, 9, 1⟩ false = some [.lageplan, .betriebsbeschreibungPlaene, .gestaltungskonzept, .eigentuemerZustimmung] ∧
      unterlagen ⟨2026, 9, 1⟩ true = some [.lageplan, .betriebsbeschreibungPlaene, .gestaltungskonzept, .eigentumsnachweis] ∧
      unterlagen ⟨2026, 7, 31⟩ true = none := by
  decide

/-- § 12a Abs 7: Ist zu untersagen? Ein Grund genügt: ungeeignete Fläche, keine Gewähr gegen Gefährdung, mögliche unzumutbare Beeinträchtigung, fehlende Einrichtungen. -/
def zuUntersagen (stichtag : Datum) (ungeeignet keineGewaehr beeintraechtigungMoeglich : Wertung) (einrichtungenFehlen : Bool) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (Wertung.oder ungeeignet (Wertung.oder keineGewaehr (Wertung.oder beeintraechtigungMoeglich (if einrichtungenFehlen then .ja else .nein))))

/-- **Satz:** Jeder Grund allein genügt; ohne Grund wird nicht untersagt. -/
theorem untersagungsgruende :
    let t : Datum := ⟨2026, 9, 1⟩
    zuUntersagen t .ja .nein .nein false = some .ja ∧ zuUntersagen t .nein .ja .nein false = some .ja ∧
      zuUntersagen t .nein .nein .ja false = some .ja ∧ zuUntersagen t .nein .nein .nein true = some .ja ∧
      zuUntersagen t .nein .nein .nein false = some .nein ∧ zuUntersagen t .offen .nein .nein false = some .offen ∧
      zuUntersagen ⟨2026, 7, 31⟩ .ja .nein .nein false = none := by
  decide

end AustrianLawLean.SbgCampG.Wohnmobil
