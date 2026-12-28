import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Krankenanstaltengesetz 2000: Krankenhaushygiene, Kinder- und Opferschutzgruppen, Blutdepot, Ethikkommission (§§ 28, 30, 30a, 51b SKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000045): § 28 (`LSB40023161`, seit 1. Dezember 2019), § 30 (`LSB40028706`, seit 15. November 2024), § 30a (`LSB40023163`, seit
1. Dezember 2019), § 51b (`LSB40007045`, seit 1. Jänner 2006). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 30a Abs 1 Satz 2:** „Für Krankenanstalten mit nicht mehr als 25 Betten in diesen Abteilungen oder Organisationseinheiten können Kinder- oder Opferschutzgruppen auch gemeinsam mit anderen Krankenanstalten eingerichtet werden.“
* **§ 51b Abs 1 Satz 3:** „Von der Einrichtung eines Blutdepots kann abgesehen werden, wenn die ausreichende Versorgung der Krankenanstalt durch ein außerhalb der Krankenanstalt eingerichtetes Blutdepot sicher gestellt ist.“
* **§ 30 Abs 9:** „Für Krankenanstalten, die ganz oder teilweise der Forschung und Lehre einer Medizinischen Universität bzw Universität, an der eine Medizinische Fakultät eingerichtet ist, dienen, sind Ethikkommissionen nach Abs 1 nicht zu errichten, wenn an der Medizinischen Universität bzw Universität, an der eine Medizinische Fakultät eingerichtet ist, nach universitätsrechtlichen Vorschriften gleichwertige Kommissionen eingerichtet sind, die die Aufgaben der Ethikkommission wahrnehmen.“

## Geltungsbeginn

§§ 28 und 30a ab 1. Dezember 2019, § 30 ab 15. November 2024, § 51b ab 1. Jänner 2006. Die Funktionen mit Stichtag geben davor `none`.

## Rechtsprechung

Nicht abgefragt: Zu diesen Bestimmungen wurde keine Rechtsprechung gesucht.

## Annahmen und Lesarten

* § 51b gilt nach § 80 Abs 1 nicht ausdrücklich für private Krankenanstalten, nennt aber Sanatorien: privat `offen` oder `nein`.
* § 51b Abs 1: Ob der Satz über das externe Depot auch für Schwerpunkt- und Zentralkrankenanstalten gilt, bleibt `offen`.

## Nicht modelliert

* Besetzung und Aufgaben der Gruppen (§ 30a Abs 3 und 4), der Ethikkommission (§ 30 Abs 1 bis 8) und des Hygieneteams.
* Technischer Sicherheitsbeauftragter (§ 29), Qualitätssicherung.
-/

-- Modultabelle: §§ 28, 30, 30a, 51b SKAG (Hygiene, Ethikkommission, Schutzgruppen, Blutdepot) | `blutdepot_faelle`

namespace AustrianLawLean.SKAG.Dienste

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeKAG.Bewilligung (fassungAb)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Art der Anstalt, soweit § 28 sie unterscheidet. -/
inductive Art where
  | zentralkrankenanstalt
  | sonstigeBettenfuehrend
  | zahnambulatorium
  deriving DecidableEq, Repr

/-- Wer zur Wahrung der Hygiene zu bestellen ist (§ 28 Abs 1). -/
inductive Hygieneperson where
  /-- Facharzt für Hygiene und Mikrobiologie (Krankenhaushygieniker). -/
  | facharzt
  /-- Sonst fachlich geeigneter Arzt bzw. Zahnarzt mit der Ausbildung des Abs 2 (Hygienebeauftragter). -/
  | beauftragter
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2: Darf diese Person bestellt werden? Eine Zentralkrankenanstalt braucht einen Facharzt; der Hygienebeauftragte braucht
    Grundausbildung und Fortbildung oder eine gleichwertige Qualifikation (Abs 2). Vorausgesetzt ist, dass die Person als Arzt bzw.
    Zahnarzt berufsberechtigt und fachlich geeignet ist; das prüft die Funktion nicht. -/
def bestellbarGeltend (art : Art) (p : Hygieneperson) (ausbildungOderGleichwertig : Bool) : Bool :=
  match p with
  | .facharzt => true
  | .beauftragter => art != .zentralkrankenanstalt && ausbildungOderGleichwertig

/-- § 28 Abs 1 letzter Satz und Abs 3: Hauptberuflich sind in der Zentralkrankenanstalt der Krankenhaushygieniker und die Hygienefachkraft
    tätig. Außerhalb davon „richtet sich“ das Ausmaß „im Einzelfall nach der Größe und dem Leistungsangebot“ (`offen`). -/
def hauptberuflichGeltend (art : Art) : Wertung := if art == .zentralkrankenanstalt then .ja else .offen

theorem hygiene_faelle :
    bestellbarGeltend .zentralkrankenanstalt .facharzt false = true
    ∧ bestellbarGeltend .zentralkrankenanstalt .beauftragter true = false
    ∧ bestellbarGeltend .sonstigeBettenfuehrend .beauftragter true = true
    ∧ bestellbarGeltend .sonstigeBettenfuehrend .beauftragter false = false
    ∧ hauptberuflichGeltend .zentralkrankenanstalt = .ja ∧ hauptberuflichGeltend .sonstigeBettenfuehrend = .offen := by decide

/-- § 30a Abs 1 Z 1: Kinderschutzgruppen in Anstalten mit bettenführenden Abteilungen oder sonstigen Organisationseinheiten für Kinder- und
    Jugendheilkunde oder Kinderchirurgie. Kinder- und Jugendpsychiatrie nennt die Ziffer nicht. Nach Abs 2 kann eine Gewaltschutzgruppe an die Stelle beider
    Gruppen treten. -/
def kinderschutzgruppePflichtGeltend (einheitKinderheilkunde einheitKinderchirurgie gewaltschutzgruppe : Bool) : Bool :=
  (einheitKinderheilkunde || einheitKinderchirurgie) && !gewaltschutzgruppe

/-- § 30a Abs 1 Z 2 und Abs 2: Opferschutzgruppen in Anstalten mit bettenführenden Einheiten für Frauenheilkunde und Geburtshilfe oder
    Unfallchirurgie bzw. Orthopädie und Traumatologie, unabhängig vom Träger. Davon kann abgesehen werden, wenn die Kinderschutzgruppe die
    Aufgaben übernehmen kann; an die Stelle beider kann eine Gewaltschutzgruppe treten. -/
def opferschutzgruppePflichtGeltend (frauenOderUnfallEinheit kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool) : Bool :=
  frauenOderUnfallEinheit && !kinderschutzgruppeKannUebernehmen && !gewaltschutzgruppe

/-- § 30a Abs 1 Satz 2: Gemeinsam mit anderen Anstalten, wenn diese Einheiten nicht mehr als 25 Betten haben. -/
def gemeinsameGruppeZulaessigGeltend (bettenDieserEinheiten : Nat) : Bool := decide (bettenDieserEinheiten ≤ 25)

theorem schutzgruppen_faelle :
    kinderschutzgruppePflichtGeltend true false false = true ∧ kinderschutzgruppePflichtGeltend false true false = true
    ∧ kinderschutzgruppePflichtGeltend false false false = false ∧ kinderschutzgruppePflichtGeltend true true true = false
    ∧ opferschutzgruppePflichtGeltend true false false = true ∧ opferschutzgruppePflichtGeltend false false false = false
    ∧ opferschutzgruppePflichtGeltend true true false = false ∧ opferschutzgruppePflichtGeltend true false true = false
    ∧ gemeinsameGruppeZulaessigGeltend 25 = true ∧ gemeinsameGruppeZulaessigGeltend 26 = false := by decide

/-- § 51b Abs 1: Schwerpunkt- und Zentralkrankenanstalten brauchen immer ein Blutdepot, andere, wenn Art und Leistungsangebot einen Bedarf
    ergeben; abgesehen werden kann, wenn die Versorgung durch ein externes Depot sichergestellt ist. Der letzte Satz folgt im Wortlaut auf
    beide Fälle; ob er auch für Schwerpunkt- und Zentralkrankenanstalten gilt, ist dort eine Lesart (`offen`). Für private
    Krankenanstalten führt § 80 Abs 1 den § 51b nicht an, sein Abs 1 nennt aber Sanatorien: dort höchstens `offen`. -/
def eigenesBlutdepotNoetigGeltend (oeffentlich schwerpunktOderZentral : Bool) (bedarf externGesichert : Wertung) : Wertung :=
  und (if oeffentlich then .ja else .offen) <|
  if schwerpunktOderZentral then
    match externGesichert with
    | .nein => .ja
    | _ => .offen
  else und bedarf (nicht externGesichert)

theorem blutdepot_faelle :
    eigenesBlutdepotNoetigGeltend true true .nein .nein = .ja
    ∧ eigenesBlutdepotNoetigGeltend true true .ja .ja = .offen
    ∧ eigenesBlutdepotNoetigGeltend true false .ja .nein = .ja
    ∧ eigenesBlutdepotNoetigGeltend true false .ja .ja = .nein
    ∧ eigenesBlutdepotNoetigGeltend true false .nein .offen = .nein
    ∧ eigenesBlutdepotNoetigGeltend true false .ja .offen = .offen
    ∧ eigenesBlutdepotNoetigGeltend false false .ja .nein = .offen
    ∧ eigenesBlutdepotNoetigGeltend false false .nein .nein = .nein := by decide

/-- § 30 Abs 1 und 9: Die Ethikkommission wird für die Krankenanstalten im Land eingerichtet und von der Landesregierung bestellt, nicht
    je Anstalt. Sie ist nicht zuständig, wenn die Anstalt ganz oder teilweise der Forschung und Lehre einer Medizinischen Universität
    (oder Universität mit Medizinischer Fakultät) dient und dort eine gleichwertige Kommission die Aufgaben wahrnimmt. Ein Vertrag allein
    wie in Oberösterreich genügt nicht. -/
def landeskommissionZustaendigGeltend (dientUniversitaet gleichwertigeKommissionNimmtWahr : Bool) : Bool :=
  !(dientUniversitaet && gleichwertigeKommissionNimmtWahr)

theorem ethik_faelle :
    landeskommissionZustaendigGeltend true true = false ∧ landeskommissionZustaendigGeltend false true = true
    ∧ landeskommissionZustaendigGeltend true false = true := by decide

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `bestellbarGeltend` ab dem 1. 12. 2019. -/
def bestellbar (stichtag : Datum) (art : Art) (p : Hygieneperson) (ausbildungOderGleichwertig : Bool) : Option Bool :=
  fassungAb ⟨2019, 12, 1⟩ stichtag (bestellbarGeltend art p ausbildungOderGleichwertig)

/-- `hauptberuflichGeltend` ab dem 1. 12. 2019. -/
def hauptberuflich (stichtag : Datum) (art : Art) : Option Wertung :=
  fassungAb ⟨2019, 12, 1⟩ stichtag (hauptberuflichGeltend art)

/-- `kinderschutzgruppePflichtGeltend` ab dem 1. 12. 2019. -/
def kinderschutzgruppePflicht (stichtag : Datum) (einheitKinderheilkunde einheitKinderchirurgie gewaltschutzgruppe : Bool) : Option Bool :=
  fassungAb ⟨2019, 12, 1⟩ stichtag (kinderschutzgruppePflichtGeltend einheitKinderheilkunde einheitKinderchirurgie gewaltschutzgruppe)

/-- `opferschutzgruppePflichtGeltend` ab dem 1. 12. 2019. -/
def opferschutzgruppePflicht (stichtag : Datum) (frauenOderUnfallEinheit kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool) : Option Bool :=
  fassungAb ⟨2019, 12, 1⟩ stichtag (opferschutzgruppePflichtGeltend frauenOderUnfallEinheit kinderschutzgruppeKannUebernehmen gewaltschutzgruppe)

/-- `gemeinsameGruppeZulaessigGeltend` ab dem 1. 12. 2019. -/
def gemeinsameGruppeZulaessig (stichtag : Datum) (bettenDieserEinheiten : Nat) : Option Bool :=
  fassungAb ⟨2019, 12, 1⟩ stichtag (gemeinsameGruppeZulaessigGeltend bettenDieserEinheiten)

/-- `eigenesBlutdepotNoetigGeltend` ab dem 1. 1. 2006. -/
def eigenesBlutdepotNoetig (stichtag : Datum) (oeffentlich schwerpunktOderZentral : Bool) (bedarf externGesichert : Wertung) : Option Wertung :=
  fassungAb ⟨2006, 1, 1⟩ stichtag (eigenesBlutdepotNoetigGeltend oeffentlich schwerpunktOderZentral bedarf externGesichert)

/-- `landeskommissionZustaendigGeltend` ab dem 15. 11. 2024. -/
def landeskommissionZustaendig (stichtag : Datum) (dientUniversitaet gleichwertigeKommissionNimmtWahr : Bool) : Option Bool :=
  fassungAb ⟨2024, 11, 15⟩ stichtag (landeskommissionZustaendigGeltend dientUniversitaet gleichwertigeKommissionNimmtWahr)

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (art : Art) (p : Hygieneperson) (ausbildungOderGleichwertig : Bool), bestellbar ⟨2019, 11, 30⟩ art p ausbildungOderGleichwertig = none
      ∧ bestellbar ⟨2019, 12, 1⟩ art p ausbildungOderGleichwertig = some (bestellbarGeltend art p ausbildungOderGleichwertig)) ∧
    (∀ (art : Art), hauptberuflich ⟨2019, 11, 30⟩ art = none
      ∧ hauptberuflich ⟨2019, 12, 1⟩ art = some (hauptberuflichGeltend art)) ∧
    (∀ (einheitKinderheilkunde einheitKinderchirurgie gewaltschutzgruppe : Bool), kinderschutzgruppePflicht ⟨2019, 11, 30⟩ einheitKinderheilkunde einheitKinderchirurgie gewaltschutzgruppe = none
      ∧ kinderschutzgruppePflicht ⟨2019, 12, 1⟩ einheitKinderheilkunde einheitKinderchirurgie gewaltschutzgruppe = some (kinderschutzgruppePflichtGeltend einheitKinderheilkunde einheitKinderchirurgie gewaltschutzgruppe)) ∧
    (∀ (frauenOderUnfallEinheit kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool), opferschutzgruppePflicht ⟨2019, 11, 30⟩ frauenOderUnfallEinheit kinderschutzgruppeKannUebernehmen gewaltschutzgruppe = none
      ∧ opferschutzgruppePflicht ⟨2019, 12, 1⟩ frauenOderUnfallEinheit kinderschutzgruppeKannUebernehmen gewaltschutzgruppe = some (opferschutzgruppePflichtGeltend frauenOderUnfallEinheit kinderschutzgruppeKannUebernehmen gewaltschutzgruppe)) ∧
    (∀ (bettenDieserEinheiten : Nat), gemeinsameGruppeZulaessig ⟨2019, 11, 30⟩ bettenDieserEinheiten = none
      ∧ gemeinsameGruppeZulaessig ⟨2019, 12, 1⟩ bettenDieserEinheiten = some (gemeinsameGruppeZulaessigGeltend bettenDieserEinheiten)) ∧
    (∀ (oeffentlich schwerpunktOderZentral : Bool) (bedarf externGesichert : Wertung), eigenesBlutdepotNoetig ⟨2005, 12, 31⟩ oeffentlich schwerpunktOderZentral bedarf externGesichert = none
      ∧ eigenesBlutdepotNoetig ⟨2006, 1, 1⟩ oeffentlich schwerpunktOderZentral bedarf externGesichert = some (eigenesBlutdepotNoetigGeltend oeffentlich schwerpunktOderZentral bedarf externGesichert)) ∧
    (∀ (dientUniversitaet gleichwertigeKommissionNimmtWahr : Bool), landeskommissionZustaendig ⟨2024, 11, 14⟩ dientUniversitaet gleichwertigeKommissionNimmtWahr = none
      ∧ landeskommissionZustaendig ⟨2024, 11, 15⟩ dientUniversitaet gleichwertigeKommissionNimmtWahr = some (landeskommissionZustaendigGeltend dientUniversitaet gleichwertigeKommissionNimmtWahr)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.SKAG.Dienste
