import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UG.Studierende

/-!
# Studienformen an der Universität: Erweiterungsstudium, gemeinsame Studien, Ausland (§§ 54a bis 54f UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`).
§ 54a (`NOR40261556`), § 54b (`NOR40261557`), § 54d (`NOR40232341`), § 54e (`NOR40232342`), § 54f
(`NOR40232344`).

Zitate:
* **§ 54a Abs 1 Sätze 1 bis 3 UG:** „Die Zulassung zu einem und die Meldung der Fortsetzung eines
  Erweiterungsstudiums setzt die Zulassung zu einem oder den bereits erfolgten Abschluss eines ordentlichen
  Studiums, dessen Erweiterung es dient, voraus. Erlischt die Zulassung zu dem ordentlichen Studium, dessen
  Erweiterung es dient, aufgrund des § 68 Abs. 1 Z 1, 2, 3, 4, 5, 7 oder 8, Abs. 2 oder 2a erlischt auch die
  Zulassung zum Erweiterungsstudium. Der Abschluss des Erweiterungsstudiums setzt den Abschluss des
  ordentlichen Studiums, dessen Erweiterung es dient, voraus.“
* **§ 54a Abs 2 UG:** „Der Arbeitsaufwand für ein Erweiterungsstudium hat mindestens 30
  ECTS-Anrechnungspunkte zu betragen. […] Mit dem Abschluss eines Erweiterungsstudiums wird kein Recht auf
  Verleihung eines akademischen Grades erworben.“
* **§ 54a Abs 3 UG:** „Die Einrichtung von Erweiterungsstudien zur Erweiterung eines Doktoratsstudiums sowie
  eines kombinierten Master- und Doktoratsstudiums ist nicht zulässig.“
* **§ 54b Abs 2 UG:** „… setzt die Zulassung zu einem oder den bereits erfolgten Abschluss eines mindestens
  sechssemestrigen Lehramtsstudiums voraus.“
* **§ 54d Abs 3 und § 54e Abs 9 UG (Auszug):** „… dass Studierenden der Abschluss des Studiums innerhalb einer
  angemessenen Frist, die jedenfalls die Studiendauer zuzüglich zweier Semester zu umfassen hat, möglich ist.“
* **§ 54e Abs 4 Satz 1 UG:** „Die Zulassung zu einem gemeinsam eingerichteten Studium darf nur an einer der
  beteiligten Bildungseinrichtungen nach Wahl der oder des Studierenden erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** Die Fassungen der §§ 54a und 54b gelten nach § 143 Abs 94 und 95 UG seit 1. Mai bzw. 1. Oktober
2024; für frühere Tage antwortet das Modell zum Erweiterungsstudium offen. Wer vor dem Studienjahr 2024/25 ein
Erweiterungsstudium nach § 54c begonnen hat, fällt unter § 143 Abs 101 (nicht modelliert).

## Rechtsprechung

Keine eigene. Zu §§ 54a bis 54f nennt die Abfrage »UG §54a« (ebenso §§ 54b, 54d, 54e, 54f) bei der Justiz
0 Treffer (Stand 31. Dezember 2026); die Suche beim Bundesverwaltungsgericht zum Wort Erweiterungsstudium
(13 Treffer) wurde nur nach Fundstellen gesichtet.

## Spannungen

### § 54a Abs 1 Satz 2 lässt § 68 Abs 1 Z 2a aus
**Art:** Ergänzung

**Wortlaut:** Die Liste nennt „§ 68 Abs. 1 Z 1, 2, 3, 4, 5, 7 oder 8, Abs. 2 oder 2a“, nicht Z 2a
(Mindeststudienleistung). Satz 1 verlangt aber für jede Fortsetzungsmeldung die Zulassung zum Hauptstudium oder
dessen Abschluss.

**Rechtsprechung:** keine gefunden.

**Modell:** Ob das Erweiterungsstudium mit dem Erlöschen nach Z 2a ebenfalls sofort erlischt, ist offen
(`erweiterungErlischt`); eine neue Fortsetzungsmeldung scheidet ohne Hauptzulassung aus
(`erweiterungFortsetzung`).

## Befunde

* **Ohne Hauptstudium keine Erweiterung (`erweiterung_ohne_hauptstudium`).**
* **Die Liste der Erlöschensgründe ist nicht vollständig (`erweiterung_z2a_offen`).**

## Annahmen

1. Der Tag ist der Tag der Zulassung, Fortsetzungsmeldung oder des Erlöschens.
2. Die Auslauffrist wird in Semestern ab dem Beschluss gezählt; das Gesetz nennt keinen Beginn.

## Nicht modelliert

* @nicht-modelliert 20002128/p54a/abs1/satz4: Verweis auf das Curriculum ohne eigenen Inhalt.
* @nicht-modelliert 20002128/p54a/abs2/satz2: Ausstellen eines Zeugnisses, ohne Tatbestand.
* @nicht-modelliert 20002128/p54b/abs1/satz1: Zweckbestimmung ohne Rechtsfolge.
* @nicht-modelliert 20002128/p54b/abs1/satz2: Orientierung des Arbeitsaufwands an einem Unterrichtsfach, ohne feste Zahl.
* @nicht-modelliert 20002128/p54b/abs3/satz2: „Keine Masterarbeit“ ist eine feststehende Aussage ohne Tatbestandsmerkmal.
* @nicht-modelliert 20002128/p54b/abs4: Keine eigenen Curricula, wenn im Curriculum des Unterrichtsfachs gekennzeichnet: Organisationsregel ohne Rechtsfolge für Studierende.
* @nicht-modelliert 20002128/p54d/abs1/satz1: Vereinbarungspflicht der Einrichtungen, ohne Rechtsfolge für Studierende.
* @nicht-modelliert 20002128/p54d/abs2: Pflicht des Senats, ein Curriculum zu erlassen.
* @nicht-modelliert 20002128/p54e/abs1: Vereinbarungspflicht der Einrichtungen.
* @nicht-modelliert 20002128/p54e/abs2: Aufbau des Curriculums (Zuordnung der Fächer).
* @nicht-modelliert 20002128/p54e/abs3/satz1: Organisationsvorgabe für Verordnungen und Vereinbarungen.
* @nicht-modelliert 20002128/p54e/abs3/satz2: Festlegung der anwendbaren Satzungsbestimmungen.
* @nicht-modelliert 20002128/p54e/abs4/satz3: Angehörigkeit zu allen beteiligten Einrichtungen, ohne eigene Rechtsfolge hier.
* @nicht-modelliert 20002128/p54e/abs5: Zuständigkeiten der zulassenden Einrichtung für Bescheinigungen und Grad.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54a, 54b, 54d, 54e, 54f UG | `erweiterung_ohne_hauptstudium`, `erweiterung_z2a_offen`, `auslauffrist_grenze`

namespace AustrianLawLean.UG.Studienformen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UG.Studierende (Studientyp)

/-! ## Erweiterungsstudium (§§ 54a, 54b) -/

/-- Seit wann § 54a in der heutigen Fassung gilt (§ 143 Abs 95). -/
def fassung54a : Datum := ⟨2024, 5, 1⟩

/-- Seit wann § 54b in der heutigen Fassung gilt (§ 143 Abs 94). -/
def fassung54b : Datum := ⟨2024, 10, 1⟩

/-- Die Gründe, aus denen die Zulassung zum Hauptstudium erlöschen kann (§ 68 Abs 1 Z 1 bis 8, Abs 2 und 2a). -/
inductive Hauptgrund where
  | abmeldung
  | keineFortsetzung
  | mindestleistung
  | letzteWiederholung
  | z4
  | befristet
  | abschluss
  | praktikum
  | ausschluss
  | abs2
  | abs2a
  deriving DecidableEq, Repr

/-- § 54a Abs 1 Satz 2: Erlischt mit dem Hauptstudium auch das Erweiterungsstudium? `nein` wird nie behauptet:
    Der Abschluss (§ 68 Abs 1 Z 6) steht nicht in der Liste, die Mindeststudienleistung (Z 2a) auch nicht.
    * @key 20002128/p54a/abs1/satz2 -/
def erweiterungErlischt (tag : Datum) : Hauptgrund → Wertung
  | .mindestleistung | .abschluss => .offen
  | _ => if Datum.le fassung54a tag then .ja else .offen

/-- § 54a Abs 1 Satz 1: Zulassung zum oder Fortsetzung des Erweiterungsstudiums. Fehlen Zulassung und
    Abschluss des Hauptstudiums, ist sie ausgeschlossen; sonst sagt dieser Satz nicht, dass sie gelingt.
    * @key 20002128/p54a/abs1/satz1 -/
def erweiterungFortsetzung (tag : Datum) (hauptZugelassen hauptAbgeschlossen : Bool) : Wertung :=
  if Datum.le fassung54a tag && !(hauptZugelassen || hauptAbgeschlossen) then .nein else .offen

/-- § 54a Abs 1 Satz 3: Abschluss des Erweiterungsstudiums ohne Abschluss des Hauptstudiums ist ausgeschlossen.
    * @key 20002128/p54a/abs1/satz3 -/
def erweiterungAbschluss (tag : Datum) (hauptAbgeschlossen : Bool) : Wertung :=
  if Datum.le fassung54a tag && !hauptAbgeschlossen then .nein else .offen

/-- § 54a Abs 2 Satz 1: Reicht der Arbeitsaufwand? Mindestens 30 ECTS-Anrechnungspunkte.
    * @key 20002128/p54a/abs2/satz1 -/
def erweiterungEctsReicht (ects : Nat) : Bool := decide (30 ≤ ects)

/-- § 54a Abs 2 Satz 3: Gibt der Abschluss ein Recht auf Verleihung eines akademischen Grades? Für das
    Erweiterungsstudium nein; für andere Studienarten sagt diese Stelle nichts.
    * @key 20002128/p54a/abs2/satz3 -/
def gradAusErweiterung : Studientyp → Wertung
  | .erweiterung => .nein
  | _ => .offen

/-- § 54a Abs 3: Darf ein Erweiterungsstudium zu einem solchen Studium eingerichtet werden? Zu Doktorat und
    kombiniertem Studium nicht; sonst sagt diese Stelle kein Ja.
    * @key 20002128/p54a/abs3 -/
def erweiterungEinrichtbar : Studientyp → Wertung
  | .doktorat | .kombiniert => .nein
  | _ => .offen

/-- § 54b Abs 2: Erweiterung eines Bachelorstudiums für das Lehramt. Ohne Zulassung zu einem Lehramtsstudium
    mit mindestens sechs Semestern (oder dessen Abschluss) ausgeschlossen.
    * @key 20002128/p54b/abs2 -/
def lehramtErweiterungBachelor (tag : Datum) (zugelassenOderAbgeschlossen : Bool) (semester : Nat) : Wertung :=
  if Datum.le fassung54b tag && !(zugelassenOderAbgeschlossen && decide (6 ≤ semester)) then .nein else .offen

/-- § 54b Abs 3 Satz 1: Erweiterung eines Masterstudiums für das Lehramt. Neben dem Erweiterungsstudium zum
    Bachelor braucht es die Zulassung zu oder den Abschluss eines Lehramts-Masters oder den Abschluss eines
    Lehramts-Diploms an einer Universität.
    * @key 20002128/p54b/abs3/satz1 -/
def lehramtErweiterungMaster (tag : Datum) (erweiterungBachelorAbsolviert masterZugelassenOderAbgeschlossen
    diplomAbgeschlossenUniversitaet : Bool) : Wertung :=
  if Datum.le fassung54b tag &&
      !(erweiterungBachelorAbsolviert && (masterZugelassenOderAbgeschlossen || diplomAbgeschlossenUniversitaet))
  then .nein else .offen

/-! ## Gemeinsame Studien (§§ 54d, 54e) -/

/-- § 54d Abs 1 Satz 2: Greift die Ermächtigung, vom UG abzuweichen? Nicht bei Programmen, die nur von
    Universitäten und Pädagogischen Hochschulen durchgeführt werden.
    * @key 20002128/p54d/abs1/satz2 -/
def abweichungsermaechtigung (nurUniversitaetenUndPh bedarf : Bool) : Bool := !nurUniversitaetenUndPh && bedarf

/-- § 54d Abs 3 und § 54e Abs 9: Ein Auslaufen mit weniger Zeit als der Studiendauer zuzüglich zweier Semester
    ist zu kurz; ob eine längere Frist angemessen ist, bleibt offen.
    * @key 20002128/p54d/abs3
    * @key 20002128/p54e/abs9 -/
def auslauffristAusreichend (gewaehrteSemester studiendauerSemester : Nat) : Wertung :=
  if gewaehrteSemester < studiendauerSemester + 2 then .nein else .offen

/-- § 54e Abs 4 Satz 1: Darf man an mehreren beteiligten Einrichtungen zugelassen werden? Nein.
    * @key 20002128/p54e/abs4/satz1 -/
def mehrfachzulassungZulaessig (anzahlEinrichtungen : Nat) : Wertung :=
  if 2 ≤ anzahlEinrichtungen then .nein else .offen

/-- Wer die zulassende Einrichtung bestimmt. -/
inductive Wahl where
  | studierende
  | einrichtungBestimmt
  deriving DecidableEq, Repr

/-- § 54e Abs 4 Satz 2: Die Wahl haben die Studierenden, wenn nicht Verordnungen oder Vereinbarungen eine
    Einrichtung bestimmen.
    * @key 20002128/p54e/abs4/satz2 -/
def zulassendeEinrichtung (festgelegt : Bool) : Wahl := if festgelegt then .einrichtungBestimmt else .studierende

/-- § 54e Abs 6: Sind Fachhochschulen oder Privatuniversitäten beteiligt, gelten die Studienbestimmungen des
    II. Teils und die Beschwerde an das Bundesverwaltungsgericht ist zulässig.
    * @key 20002128/p54e/abs6/satz1
    * @key 20002128/p54e/abs6/satz2
    * @key 20002128/p54e/abs6/satz3 -/
def ugStudienrechtBeiBeteiligung (fachhochschuleOderPrivatuni : Bool) : Wertung :=
  if fachhochschuleOderPrivatuni then .ja else .offen

/-- § 54e Abs 7: Gelten die Bestimmungen des Hochschulgesetzes 2005? Bei Lehramt für die Primarstufe oder die
    Berufsbildung, gemeinsam mit einer Pädagogischen Hochschule.
    * @key 20002128/p54e/abs7 -/
def hochschulgesetzAnwendbar (lehramtPrimarOderBerufsbildung mitPh : Bool) : Wertung :=
  if lehramtPrimarOderBerufsbildung && mitPh then .ja else .offen

/-- § 54e Abs 8: Greift die Ermächtigung der Rektorate zu Platzzahl und Zulassungskriterien?
    * @key 20002128/p54e/abs8 -/
def platzbeschraenkungMoeglich (mitPh platzgruende gleichlautendeVerordnungen : Bool) : Bool :=
  mitPh && platzgruende && gleichlautendeVerordnungen

/-! ## Studien im Ausland (§ 54f) -/

/-- § 54f: Darf die Universität ein Studium ganz oder teilweise im Ausland durchführen? Nur wenn Lehre und
    Forschung nicht leiden und die Leistungsvereinbarung es festlegt.
    * @key 20002128/p54f/t1 -/
def auslandsstudiumZulaessig (inLeistungsvereinbarung : Bool) (beeintraechtigt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool inLeistungsvereinbarung) (Wertung.nicht beeintraechtigt)

/-! ## Sätze und Beispiele -/

/-- Ohne Zulassung und Abschluss des Hauptstudiums gibt es keine Fortsetzung des Erweiterungsstudiums. -/
theorem erweiterung_ohne_hauptstudium : erweiterungFortsetzung ⟨2027, 3, 1⟩ false false = .nein := by decide

/-- Der Verlust wegen der Mindeststudienleistung steht nicht in der Liste, andere Gründe schon. -/
theorem erweiterung_z2a_offen :
    erweiterungErlischt ⟨2027, 3, 1⟩ .mindestleistung = .offen ∧
      erweiterungErlischt ⟨2027, 3, 1⟩ .letzteWiederholung = .ja ∧
      erweiterungErlischt ⟨2027, 3, 1⟩ .abmeldung = .ja ∧
      erweiterungErlischt ⟨2027, 3, 1⟩ .ausschluss = .ja ∧
      erweiterungErlischt ⟨2027, 3, 1⟩ .abschluss = .offen := by decide

example : erweiterungErlischt ⟨2024, 5, 1⟩ .abs2 = .ja ∧ erweiterungErlischt ⟨2024, 4, 30⟩ .abs2 = .offen := by
  decide

/-- Eine Auslauffrist ist erst ab Studiendauer plus zwei Semestern nicht zu kurz. -/
theorem auslauffrist_grenze :
    auslauffristAusreichend 7 6 = .nein ∧ auslauffristAusreichend 8 6 = .offen := by decide

example : erweiterungFortsetzung ⟨2027, 3, 1⟩ true false = .offen ∧
    erweiterungFortsetzung ⟨2027, 3, 1⟩ false true = .offen ∧
    erweiterungFortsetzung ⟨2024, 5, 1⟩ false false = .nein ∧
    erweiterungFortsetzung ⟨2024, 4, 30⟩ false false = .offen := by decide

example : erweiterungAbschluss ⟨2027, 3, 1⟩ false = .nein ∧ erweiterungAbschluss ⟨2027, 3, 1⟩ true = .offen ∧
    erweiterungAbschluss ⟨2024, 5, 1⟩ false = .nein ∧ erweiterungAbschluss ⟨2024, 4, 30⟩ false = .offen := by decide

example : erweiterungEctsReicht 30 = true ∧ erweiterungEctsReicht 29 = false := by decide

example : gradAusErweiterung .erweiterung = .nein ∧ gradAusErweiterung .bachelor = .offen := by decide

example : erweiterungEinrichtbar .doktorat = .nein ∧ erweiterungEinrichtbar .kombiniert = .nein ∧
    erweiterungEinrichtbar .bachelor = .offen := by decide

example : lehramtErweiterungBachelor ⟨2027, 3, 1⟩ true 6 = .offen ∧
    lehramtErweiterungBachelor ⟨2027, 3, 1⟩ true 5 = .nein ∧
    lehramtErweiterungBachelor ⟨2027, 3, 1⟩ false 8 = .nein ∧
    lehramtErweiterungBachelor ⟨2024, 10, 1⟩ false 8 = .nein ∧
    lehramtErweiterungBachelor ⟨2024, 9, 30⟩ false 8 = .offen := by decide

example : lehramtErweiterungMaster ⟨2027, 3, 1⟩ false true false = .nein ∧
    lehramtErweiterungMaster ⟨2027, 3, 1⟩ true false false = .nein ∧
    lehramtErweiterungMaster ⟨2027, 3, 1⟩ true true false = .offen ∧
    lehramtErweiterungMaster ⟨2027, 3, 1⟩ true false true = .offen ∧
    lehramtErweiterungMaster ⟨2024, 10, 1⟩ false true false = .nein ∧
    lehramtErweiterungMaster ⟨2024, 9, 30⟩ false true false = .offen := by decide

example : abweichungsermaechtigung false true = true ∧ abweichungsermaechtigung true true = false ∧
    abweichungsermaechtigung false false = false := by decide

example : mehrfachzulassungZulaessig 2 = .nein ∧ mehrfachzulassungZulaessig 1 = .offen := by decide

example : zulassendeEinrichtung true = .einrichtungBestimmt ∧ zulassendeEinrichtung false = .studierende := by
  decide

example : ugStudienrechtBeiBeteiligung true = .ja ∧ ugStudienrechtBeiBeteiligung false = .offen := by decide

example : hochschulgesetzAnwendbar true true = .ja ∧ hochschulgesetzAnwendbar true false = .offen ∧
    hochschulgesetzAnwendbar false true = .offen := by decide

example : platzbeschraenkungMoeglich true true true = true ∧ platzbeschraenkungMoeglich false true true = false ∧
    platzbeschraenkungMoeglich true false true = false ∧ platzbeschraenkungMoeglich true true false = false := by
  decide

example : auslandsstudiumZulaessig true .nein = .ja ∧ auslandsstudiumZulaessig false .nein = .nein ∧
    auslandsstudiumZulaessig true .ja = .nein ∧ auslandsstudiumZulaessig true .offen = .offen := by decide

end AustrianLawLean.UG.Studienformen
