import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Sportveranstaltungen auf der Straße (§ 64 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 64 (`NOR40256460`) in Kraft ab 23. Dezember 2023.

* **Bewilligung:** Wer auf der Straße einen Lauf, ein Radrennen oder eine andere Sportveranstaltung durchführt, braucht eine Bewilligung der Behörde. Auch Rennen, Trainings und Tests mit Kraftfahrzeugen brauchen sie.
* **Voraussetzung:** Der Verkehr darf nicht wesentlich beeinträchtigt sein, und Lärm, Geruch oder Schadstoffe dürfen Mensch und Umwelt nicht schaden.
* **Straße sperren** kann die Behörde, wenn es die Sicherheit verlangt und der Verkehr es zulässt. Nur dann kann sie Ausnahmen von den Fahrregeln zulassen.
* **Motorsport auf gesperrter Straße** wird nur mit Haftpflichtversicherung bewilligt.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §64“ und „StVO §64 Abs1“; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **OGH 2 Ob 41/94** (Dokumentnummer `JJR_19970130_OGH0002_0020OB00041_9400000_001`), zu einem Mountainbike-Marathon ohne Bewilligung: Wer das Rennen wissentlich ohne Bewilligung über stark befahrene Straßen führt und die Gefahrenstelle nicht absichert, handelt grob fahrlässig. Ein »vereinbarter Haftungsausschluss ist daher unwirksam«.
* **OGH 10 Os 150/86** (Dokumentnummer `JJR_19861215_OGH0002_0100OS00150_8600000_003`): Auch ohne ausdrückliche Ausnahme müssen Teilnehmer eines bewilligten Radrennens nicht alle Vorschriften der StVO beachten.
* **OGH RS0075419** (`ECLI:AT:OGH0002:1986:RS0075419`): Maßstab ist der gewissenhafte und einsichtige Radrennfahrer.
* **VwGH 90/03/0193** (Dokumentnummer `JWR_1990030193_19910918X02`): § 64 betreffe nur die Verkehrssicherheit, nicht den Umweltschutz. Das ist seit 1. Oktober 1994 überholt; seither ist auch die Umwelt zu prüfen.

## Befunde

* **Ohne Bewilligung kein Volkslauf** (`stvo_sport_bewilligung`): Auch ein Lauf auf der Straße braucht sie, nicht nur ein Rennen mit Kraftfahrzeugen.
* **Rallye auf gesperrter Straße** (`stvo_sport_bewilligung`): Ohne Haftpflichtversicherung darf sie nicht bewilligt werden.
* **Ausnahmen von den Fahrregeln** (`stvo_sport_sperre`) kann die Behörde nur auf einer gesperrten Straße zulassen.

## Auslegung

* **Motorsport:** Ein Rennen oder Wettbewerb ist auch eine Sportveranstaltung nach Abs 1; das Modell prüft daher beide Absätze, und über Landesgrenzen bewilligt nach Abs 4 die Landesregierung am Start. Ob Trainings, Tests und Vorführungen mit Kraftfahrzeugen auch unter Abs 1 fallen, bleibt `offen`, ebenso daher, ob für sie Abs 4 gilt oder die allgemeine Zuständigkeit (§§ 94a, 94b).
* **Teilnehmer ohne Ausnahme:** Welche Fahrregeln beim bewilligten Radrennen dennoch gelten, sagt der OGH nur für den Einzelfall. Das Modell rechnet es nicht.

## Zeitlicher Bereich

* Abs 3a gilt seit 23. Dezember 2023. Die Prüfung von Lärm, Geruch und Schadstoffen gilt seit 1. Oktober 1994. Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Unerlaubte Rennen ohne Veranstalter: Strafen und Entzug des Führerscheins.
* @nicht-modelliert p64/abs2/satz2: Mögliche Auflage einer Haftpflichtversicherung für Veranstalter und Teilnehmer; Ermessen der Behörde.
* Einvernehmen der Landesregierungen nach Abs 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 64 StVO | `stvo_sport_bewilligung`, `stvo_sport_sperre`, `stvo_sport_zustaendig`

namespace AustrianLawLean.StVO.Sportveranstaltung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Veranstaltung auf der Straße. -/
inductive Art where
  /-- Lauf, Radrennen, Triathlon und Ähnliches. -/
  | sportOhneKfz
  /-- Rennen oder Wettbewerb mit Kraftfahrzeugen. -/
  | motorsportRennen
  /-- Training, Test oder Vorführung mit Kraftfahrzeugen im Rahmen einer kraftfahrsportlichen Veranstaltung. -/
  | motorsportTraining
  /-- Kein Sport, etwa ein Flohmarkt oder ein Umzug. -/
  | keinSport
  deriving DecidableEq, Repr

/-- § 64 Abs 1 Satz 1, Abs 3a Satz 1: Braucht die Veranstaltung eine Bewilligung nach § 64? Jede sportliche und jede kraftfahrsportliche.
    * @key p64/abs1/satz1
    * @key p64/abs3a/satz1 -/
def bewilligungNoetig : Art → Bool
  | .sportOhneKfz | .motorsportRennen | .motorsportTraining => true
  | .keinSport => false

/-- § 64 Abs 1 Satz 2, Abs 3a Satz 2: Darf die Behörde bewilligen? `verkehrWesentlichBeeintraechtigt`: Sicherheit, Leichtigkeit und Flüssigkeit; `umweltschaedlich`: schädliche Einwirkungen durch Lärm, Geruch oder Schadstoffe zu erwarten.
    `gesperrt`: Die Straße ist für den gesamten übrigen Verkehr gesperrt; dann braucht der Motorsport eine Haftpflichtversicherung. `none`: § 64 gilt nicht.
    * @key p64/abs1/satz2
    * @key p64/abs3a/satz2 -/
def bewilligungMoeglich (a : Art) (verkehrWesentlichBeeintraechtigt umweltschaedlich : Wertung) (gesperrt haftpflicht : Bool) : Option Wertung :=
  let abs1 := nicht (oder verkehrWesentlichBeeintraechtigt umweltschaedlich)
  let abs3a := ofBool (!gesperrt || haftpflicht)
  match a with
  | .sportOhneKfz => some abs1
  | .motorsportRennen => some (und abs1 abs3a)
  | .motorsportTraining => some (und (oder abs1 Wertung.offen) abs3a)
  | .keinSport => none

/-- § 64 Abs 2 Satz 1: Muss die Bewilligung Bedingungen oder Auflagen enthalten? Wenn der Schutz von Mensch und Umwelt oder der Verkehr es erfordert.
    * @key p64/abs2/satz1 -/
def auflagenNoetig (schutzErfordert verkehrErfordert : Wertung) : Wertung := oder schutzErfordert verkehrErfordert

/-- Befund: Auch der Volkslauf braucht eine Bewilligung. Die Rallye auf gesperrter Straße bekommt sie nur mit Haftpflichtversicherung. -/
theorem stvo_sport_bewilligung :
    bewilligungNoetig .sportOhneKfz = true ∧ bewilligungNoetig .motorsportRennen = true ∧ bewilligungNoetig .motorsportTraining = true ∧ bewilligungNoetig .keinSport = false ∧
    bewilligungMoeglich .sportOhneKfz nein nein true false = some ja ∧ bewilligungMoeglich .sportOhneKfz ja nein true true = some nein ∧ bewilligungMoeglich .sportOhneKfz nein ja true true = some nein ∧
    bewilligungMoeglich .motorsportRennen nein nein true false = some nein ∧ bewilligungMoeglich .motorsportRennen nein nein true true = some ja ∧ bewilligungMoeglich .motorsportRennen nein nein false false = some ja ∧ bewilligungMoeglich .motorsportRennen nein ja true true = some nein ∧
    bewilligungMoeglich .motorsportTraining nein nein true true = some ja ∧ bewilligungMoeglich .motorsportTraining ja nein true true = some Wertung.offen ∧ bewilligungMoeglich .motorsportTraining nein nein true false = some nein ∧
    bewilligungMoeglich .keinSport nein nein true true = none ∧
    auflagenNoetig ja nein = ja ∧ auflagenNoetig nein ja = ja ∧ auflagenNoetig nein nein = nein := by
  decide

/-- § 64 Abs 3 Satz 1: Kann die Behörde die Straße sperren? Wenn es die Verkehrssicherheit erfordert und die Verkehrslage es zulässt.
    * @key p64/abs3/satz1 -/
def sperreMoeglich (sicherheitErfordert verkehrslageLaesstZu : Wertung) : Wertung := und sicherheitErfordert verkehrslageLaesstZu

/-- § 64 Abs 3 Satz 2: Kann die Behörde Ausnahmen von den Fahrregeln zulassen? Nur auf der gesperrten Straße und wenn die Verkehrssicherheit nicht dagegen spricht.
    * @key p64/abs3/satz2 -/
def ausnahmeMoeglich (gesperrt : Bool) (bedenken : Wertung) : Wertung := und (ofBool gesperrt) (nicht bedenken)

/-- Befund: Ohne Sperre keine Ausnahme von den Fahrregeln. -/
theorem stvo_sport_sperre :
    sperreMoeglich ja ja = ja ∧ sperreMoeglich nein ja = nein ∧ sperreMoeglich ja nein = nein ∧ ausnahmeMoeglich true nein = ja ∧ ausnahmeMoeglich false nein = nein ∧ ausnahmeMoeglich true ja = nein := by
  decide

/-- Wer bewilligt. -/
inductive Zustaendig where
  | behoerde
  /-- Landesregierung des Landes, in dem die Veranstaltung beginnt. -/
  | landesregierungAmStart
  /-- Hängt davon ab, ob die Veranstaltung auch unter Abs 1 fällt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 64 Abs 4: Wer bewilligt? Geht die Veranstaltung durch zwei oder mehr Bundesländer, die Landesregierung am Start. Das gilt für die Bewilligung nach Abs 1, also auch für das Rennen mit Kraftfahrzeugen; bei Trainings und Tests ist es `offen`. `none`: § 64 gilt nicht.
    * @key p64/abs4 -/
def zustaendig (a : Art) (bundeslaender : Nat) : Option Zustaendig :=
  match a with
  | .keinSport => none
  | .sportOhneKfz | .motorsportRennen => some (if 2 ≤ bundeslaender then .landesregierungAmStart else .behoerde)
  | .motorsportTraining => some (if 2 ≤ bundeslaender then .offen else .behoerde)

/-- Befund: Ein Radrennen durch zwei Bundesländer bewilligt die Landesregierung am Start, ebenso die Rallye. -/
theorem stvo_sport_zustaendig :
    zustaendig .sportOhneKfz 1 = some .behoerde ∧ zustaendig .sportOhneKfz 2 = some .landesregierungAmStart ∧ zustaendig .motorsportRennen 2 = some .landesregierungAmStart ∧ zustaendig .motorsportTraining 1 = some .behoerde ∧ zustaendig .motorsportTraining 2 = some .offen ∧ zustaendig .motorsportRennen 1 = some .behoerde ∧
    zustaendig .keinSport 2 = none := by
  decide

end AustrianLawLean.StVO.Sportveranstaltung
