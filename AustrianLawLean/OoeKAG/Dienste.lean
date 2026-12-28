import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Krankenanstaltengesetz 1997: Krankenhaushygiene, Kinder- und Opferschutzgruppen, Blutdepot, Ethikkommission (§§ 16, 18, 18a, 18b Oö. KAG 1997)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 10000568): § 16 (`LOO40020822`, seit 24. Dezember 2019), § 18 (`LOO40019189`, seit 28. September 2018), § 18a (`LOO40020823`, seit
24. Dezember 2019), § 18b (`LOO40017433`, seit 30. Dezember 2016). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 16 Abs 2 Satz 2:** „In Krankenanstalten mit über 300 Betten ist die Tätigkeit der Hygienefachkraft hauptberuflich auszuüben.“
* **§ 18a Abs 1 Satz 2:** „Für Krankenanstalten mit Abteilungen oder sonstigen Organisationseinheiten für Kinder- und Jugendheilkunde mit nicht mehr als 25 Betten können Kinderschutzgruppen auch gemeinsam mit anderen Krankenanstalten eingerichtet werden.“
* **§ 18 Abs 10:** „Für Krankenanstalten sind Ethikkommissionen nach Abs. 1 nicht einzurichten, wenn vertraglich sichergestellt ist, dass die an einer Universität nach universitätsrechtlichen Vorschriften eingerichteten, gleichwertigen Kommissionen die Aufgaben der Ethikkommission wahrnehmen.“
* **§ 18b Abs 2:** „Von der Errichtung eines Blutdepots in einer Krankenanstalt kann abgesehen werden, wenn ein solches Blutdepot außerhalb der Krankenanstalt eingerichtet ist, das die Anforderungen des Abs. 1 erfüllt und aus medizinischer Sicht eine ausreichende Versorgung der betreffenden Krankenanstalt gewährleistet.“

## Geltungsbeginn

§§ 16 und 18a ab 24. Dezember 2019, § 18 ab 28. September 2018, § 18b ab 30. Dezember 2016. Die Funktionen mit Stichtag geben davor `none`.

## Rechtsprechung

Nicht abgefragt: Zu diesen Bestimmungen wurde keine Rechtsprechung gesucht.

## Annahmen und Lesarten

* § 16 Abs 1: Das Verbot für den ärztlichen Leiter nennt den Hygienebeauftragten; für einen Facharzt für Hygiene als Krankenhaushygieniker bleibt es `offen`.
* Ob eine Anstalt „in Betracht“ für ein Blutdepot kommt und ob ein externes Depot genügt, sind Wertungen.

## Nicht modelliert

* Besetzung und Aufgaben der Gruppen (§ 18a Abs 2 bis 4, 6, 7, 7a), der Ethikkommission (§ 18 Abs 2 bis 9) und des Hygieneteams.
* Qualitätssicherung, Technischer Sicherheitsbeauftragter (§ 17), Arzneimittelkommission.
-/

-- Modultabelle: §§ 16, 18, 18a, 18b Oö. KAG 1997 (Hygiene, Ethikkommission, Schutzgruppen, Blutdepot) | `hygiene_grenze`

namespace AustrianLawLean.OoeKAG.Dienste

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeKAG.Bewilligung (fassungAb)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Art der Anstalt, soweit die §§ 16 und 18a sie unterscheiden. -/
inductive Art where
  | bettenfuehrend
  | selbststaendigesAmbulatorium
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 6: Darf der ärztliche Leiter selbst Krankenhaushygieniker oder Hygienebeauftragter sein? In bettenführenden
    Anstalten darf er nicht Hygienebeauftragter sein; in selbständigen Ambulatorien darf er die Funktion bei fachlicher Eignung ausüben.
    Das Verbot in Abs 1 nennt den Hygienebeauftragten; ob ein ärztlicher Leiter, der Facharzt für Hygiene ist, als
    Krankenhaushygieniker bestellt werden darf, sagt der Wortlaut nicht eindeutig (`offen`). -/
def aerztlicherLeiterDarfHygieneFuehrenGeltend (art : Art) (facharztHygiene fachlichGeeignet : Bool) : Wertung :=
  match art with
  | .selbststaendigesAmbulatorium => ofBool (facharztHygiene || fachlichGeeignet)
  | .bettenfuehrend => if facharztHygiene then .offen else .nein

theorem leiter_hygiene_faelle :
    aerztlicherLeiterDarfHygieneFuehrenGeltend .bettenfuehrend false true = .nein
    ∧ aerztlicherLeiterDarfHygieneFuehrenGeltend .bettenfuehrend true true = .offen
    ∧ aerztlicherLeiterDarfHygieneFuehrenGeltend .selbststaendigesAmbulatorium false true = .ja
    ∧ aerztlicherLeiterDarfHygieneFuehrenGeltend .selbststaendigesAmbulatorium false false = .nein := by decide

/-- § 16 Abs 2 und 3: Was eine bettenführende Anstalt an Hygienepersonal braucht. -/
structure Hygienepflicht where
  fachkraftNoetig : Bool
  fachkraftHauptberuflich : Bool
  teamNoetig : Bool
  deriving DecidableEq, Repr

/-- Fachkraft und Team in jeder bettenführenden Anstalt; hauptberuflich bei über 300 Betten. Für Ambulatorien nennt Abs 2 und 3 nichts. -/
def hygienepflichtGeltend (art : Art) (betten : Nat) : Option Hygienepflicht :=
  match art with
  | .bettenfuehrend => some ⟨true, decide (300 < betten), true⟩
  | .selbststaendigesAmbulatorium => none

theorem hygiene_grenze :
    hygienepflichtGeltend .bettenfuehrend 300 = some ⟨true, false, true⟩
    ∧ hygienepflichtGeltend .bettenfuehrend 301 = some ⟨true, true, true⟩
    ∧ hygienepflichtGeltend .selbststaendigesAmbulatorium 301 = none := by decide

/-- § 18a Abs 1: Kinderschutzgruppen müssen Sonderkrankenanstalten für Kinder- und Jugendheilkunde und allgemeine Krankenanstalten
    mit einer Abteilung oder sonstigen Organisationseinheit für Kinder- und Jugendheilkunde einrichten. Kinderchirurgie und
    Kinder- und Jugendpsychiatrie nennt der Satz nicht. Nach Abs 8 kann eine Gewaltschutzgruppe an die Stelle beider Gruppen treten. -/
def kinderschutzgruppePflichtGeltend (sonderanstaltKinder allgemeineAnstalt einheitKinderheilkunde gewaltschutzgruppe : Bool) : Bool :=
  (sonderanstaltKinder || (allgemeineAnstalt && einheitKinderheilkunde)) && !gewaltschutzgruppe

/-- § 18a Abs 1 Satz 2: Gemeinsam mit anderen Anstalten darf die Gruppe eingerichtet werden, wenn die Abteilungen für Kinder- und
    Jugendheilkunde nicht mehr als 25 Betten haben. -/
def gemeinsameKinderschutzgruppeZulaessigGeltend (bettenKinderheilkunde : Nat) : Bool := decide (bettenKinderheilkunde ≤ 25)

theorem gemeinsam_grenze :
    gemeinsameKinderschutzgruppeZulaessigGeltend 25 = true ∧ gemeinsameKinderschutzgruppeZulaessigGeltend 26 = false := by decide

/-- § 18a Abs 5 und 8: Öffentliche Anstalten müssen eine Opferschutzgruppe für volljährige Betroffene häuslicher Gewalt einrichten. Davon
    kann abgesehen werden, wenn die Kinderschutzgruppe auch diese Aufgaben unter Beachtung der Besetzung des Abs 7 erfüllen kann;
    an ihre Stelle kann eine Gewaltschutzgruppe treten. `ja`: es muss eine eigene Gruppe für diese Aufgaben geben. -/
def opferschutzgruppePflichtGeltend (oeffentlich : Bool) (kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool) : Bool :=
  oeffentlich && !kinderschutzgruppeKannUebernehmen && !gewaltschutzgruppe

theorem schutzgruppen_faelle :
    kinderschutzgruppePflichtGeltend true false false false = true
    ∧ kinderschutzgruppePflichtGeltend false true true false = true
    ∧ kinderschutzgruppePflichtGeltend false true false false = false
    ∧ kinderschutzgruppePflichtGeltend false false true false = false
    ∧ kinderschutzgruppePflichtGeltend true true true true = false
    ∧ opferschutzgruppePflichtGeltend true false false = true
    ∧ opferschutzgruppePflichtGeltend false false false = false
    ∧ opferschutzgruppePflichtGeltend true true false = false
    ∧ opferschutzgruppePflichtGeltend true false true = false := by decide

/-- § 18b Abs 1 und 2: Eine bettenführende Anstalt, die nach Art und Leistungsangebot in Betracht kommt, braucht ein Blutdepot; davon kann
    abgesehen werden, wenn ein externes Depot die Anforderungen erfüllt und die Versorgung aus medizinischer Sicht ausreicht.
    `ja`: ein eigenes Depot ist nötig. -/
def eigenesBlutdepotNoetigGeltend (art : Art) (inBetracht : Wertung) (externesDepotAusreichend : Wertung) : Wertung :=
  und (ofBool (art == .bettenfuehrend)) (und inBetracht (nicht externesDepotAusreichend))

theorem blutdepot_faelle :
    eigenesBlutdepotNoetigGeltend .bettenfuehrend .ja .nein = .ja
    ∧ eigenesBlutdepotNoetigGeltend .bettenfuehrend .ja .ja = .nein
    ∧ eigenesBlutdepotNoetigGeltend .selbststaendigesAmbulatorium .ja .nein = .nein
    ∧ eigenesBlutdepotNoetigGeltend .bettenfuehrend .nein .offen = .nein
    ∧ eigenesBlutdepotNoetigGeltend .bettenfuehrend .ja .offen = .offen := by decide

/-- § 18 Abs 10 (und Abs 1a: eine Kommission kann für mehrere Anstalten tätig sein): Eine Ethikkommission ist nicht einzurichten, wenn vertraglich sichergestellt ist, dass eine an einer Universität
    eingerichtete, gleichwertige Kommission ihre Aufgaben wahrnimmt. -/
def ethikkommissionEinzurichtenGeltend (vertragMitUniversitaetskommission : Bool) : Bool := !vertragMitUniversitaetskommission

theorem ethik_faelle : ethikkommissionEinzurichtenGeltend true = false ∧ ethikkommissionEinzurichtenGeltend false = true := by decide

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `aerztlicherLeiterDarfHygieneFuehrenGeltend` ab dem 24. 12. 2019. -/
def aerztlicherLeiterDarfHygieneFuehren (stichtag : Datum) (art : Art) (facharztHygiene fachlichGeeignet : Bool) : Option Wertung :=
  fassungAb ⟨2019, 12, 24⟩ stichtag (aerztlicherLeiterDarfHygieneFuehrenGeltend art facharztHygiene fachlichGeeignet)

/-- `hygienepflichtGeltend` ab dem 24. 12. 2019. -/
def hygienepflicht (stichtag : Datum) (art : Art) (betten : Nat) : Option (Option Hygienepflicht) :=
  fassungAb ⟨2019, 12, 24⟩ stichtag (hygienepflichtGeltend art betten)

/-- `kinderschutzgruppePflichtGeltend` ab dem 24. 12. 2019. -/
def kinderschutzgruppePflicht (stichtag : Datum) (sonderanstaltKinder allgemeineAnstalt einheitKinderheilkunde gewaltschutzgruppe : Bool) : Option Bool :=
  fassungAb ⟨2019, 12, 24⟩ stichtag (kinderschutzgruppePflichtGeltend sonderanstaltKinder allgemeineAnstalt einheitKinderheilkunde gewaltschutzgruppe)

/-- `gemeinsameKinderschutzgruppeZulaessigGeltend` ab dem 24. 12. 2019. -/
def gemeinsameKinderschutzgruppeZulaessig (stichtag : Datum) (bettenKinderheilkunde : Nat) : Option Bool :=
  fassungAb ⟨2019, 12, 24⟩ stichtag (gemeinsameKinderschutzgruppeZulaessigGeltend bettenKinderheilkunde)

/-- `opferschutzgruppePflichtGeltend` ab dem 24. 12. 2019. -/
def opferschutzgruppePflicht (stichtag : Datum) (oeffentlich : Bool) (kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool) : Option Bool :=
  fassungAb ⟨2019, 12, 24⟩ stichtag (opferschutzgruppePflichtGeltend oeffentlich kinderschutzgruppeKannUebernehmen gewaltschutzgruppe)

/-- `eigenesBlutdepotNoetigGeltend` ab dem 30. 12. 2016. -/
def eigenesBlutdepotNoetig (stichtag : Datum) (art : Art) (inBetracht externesDepotAusreichend : Wertung) : Option Wertung :=
  fassungAb ⟨2016, 12, 30⟩ stichtag (eigenesBlutdepotNoetigGeltend art inBetracht externesDepotAusreichend)

/-- `ethikkommissionEinzurichtenGeltend` ab dem 28. 9. 2018. -/
def ethikkommissionEinzurichten (stichtag : Datum) (vertragMitUniversitaetskommission : Bool) : Option Bool :=
  fassungAb ⟨2018, 9, 28⟩ stichtag (ethikkommissionEinzurichtenGeltend vertragMitUniversitaetskommission)

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (art : Art) (facharztHygiene fachlichGeeignet : Bool), aerztlicherLeiterDarfHygieneFuehren ⟨2019, 12, 23⟩ art facharztHygiene fachlichGeeignet = none
      ∧ aerztlicherLeiterDarfHygieneFuehren ⟨2019, 12, 24⟩ art facharztHygiene fachlichGeeignet = some (aerztlicherLeiterDarfHygieneFuehrenGeltend art facharztHygiene fachlichGeeignet)) ∧
    (∀ (art : Art) (betten : Nat), hygienepflicht ⟨2019, 12, 23⟩ art betten = none
      ∧ hygienepflicht ⟨2019, 12, 24⟩ art betten = some (hygienepflichtGeltend art betten)) ∧
    (∀ (sonderanstaltKinder allgemeineAnstalt einheitKinderheilkunde gewaltschutzgruppe : Bool), kinderschutzgruppePflicht ⟨2019, 12, 23⟩ sonderanstaltKinder allgemeineAnstalt einheitKinderheilkunde gewaltschutzgruppe = none
      ∧ kinderschutzgruppePflicht ⟨2019, 12, 24⟩ sonderanstaltKinder allgemeineAnstalt einheitKinderheilkunde gewaltschutzgruppe = some (kinderschutzgruppePflichtGeltend sonderanstaltKinder allgemeineAnstalt einheitKinderheilkunde gewaltschutzgruppe)) ∧
    (∀ (bettenKinderheilkunde : Nat), gemeinsameKinderschutzgruppeZulaessig ⟨2019, 12, 23⟩ bettenKinderheilkunde = none
      ∧ gemeinsameKinderschutzgruppeZulaessig ⟨2019, 12, 24⟩ bettenKinderheilkunde = some (gemeinsameKinderschutzgruppeZulaessigGeltend bettenKinderheilkunde)) ∧
    (∀ (oeffentlich : Bool) (kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool), opferschutzgruppePflicht ⟨2019, 12, 23⟩ oeffentlich kinderschutzgruppeKannUebernehmen gewaltschutzgruppe = none
      ∧ opferschutzgruppePflicht ⟨2019, 12, 24⟩ oeffentlich kinderschutzgruppeKannUebernehmen gewaltschutzgruppe = some (opferschutzgruppePflichtGeltend oeffentlich kinderschutzgruppeKannUebernehmen gewaltschutzgruppe)) ∧
    (∀ (art : Art) (inBetracht externesDepotAusreichend : Wertung), eigenesBlutdepotNoetig ⟨2016, 12, 29⟩ art inBetracht externesDepotAusreichend = none
      ∧ eigenesBlutdepotNoetig ⟨2016, 12, 30⟩ art inBetracht externesDepotAusreichend = some (eigenesBlutdepotNoetigGeltend art inBetracht externesDepotAusreichend)) ∧
    (∀ (vertragMitUniversitaetskommission : Bool), ethikkommissionEinzurichten ⟨2018, 9, 27⟩ vertragMitUniversitaetskommission = none
      ∧ ethikkommissionEinzurichten ⟨2018, 9, 28⟩ vertragMitUniversitaetskommission = some (ethikkommissionEinzurichtenGeltend vertragMitUniversitaetskommission)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.OoeKAG.Dienste
