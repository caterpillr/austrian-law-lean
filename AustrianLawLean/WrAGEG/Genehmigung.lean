import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Ausländergrunderwerbsgesetz: Genehmigung (§§ 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Wiener Ausländergrunderwerbsgesetz (Gesetz betreffend den Grunderwerb durch Ausländer in Wien, LGBl. Nr. 11/1998), Gesetzesnummer `20000055`, Fassung vom 30. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 1 (`LWI40012922`), § 2 (`LWI40001342`), § 3 (`LWI40012923`), § 4 (`LWI40001344`), § 5 (`LWI40012924`), § 6 (`LWI40001346`).

Zitate (wörtlich, RIS):
* **§ 1 Abs 1:** „Unter Lebenden bedürfen der Erwerb des Eigentums (Miteigentums), eines Baurechtes, des Rechtes der persönlichen Dienstbarkeit an bebauten oder unbebauten Grundstücken jeder Art durch Ausländer oder eine im Grundbuch einzutragende Bestandgabe solcher Grundstücke an Ausländer zu ihrer Gültigkeit der Genehmigung nach diesem Gesetz.“
* **§ 2 Z 1:** „natürliche Personen, welche die österreichische Staatsbürgerschaft nicht besitzen;“
* **§ 4 Abs 1 Satz 2:** „Die Genehmigung ist zu erteilen, wenn am Zustandekommen des Rechtsgeschäftes ein volkswirtschaftliches oder soziales Interesse besteht, oder wenn nachgewiesen wird, dass das Grundstück, auf welches sich das Rechtsgeschäft bezieht, ausschließlich zur besseren Nutzung eines anderen Grundstückes dienen soll und im Vergleich zu diesem nur von geringem Ausmaß ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Befund:** Ein Österreicher braucht in Wien keine Genehmigung nach diesem Gesetz, was er auch erwirbt (`oesterreicher_frei`). Die übrigen Regeln (Grundbuch, Widmung) prüft das Modell nicht.
* **Befund:** Das Gesetz kennt keine Frist für den Antrag. Ohne Genehmigung ist der Erwerb aber nicht gültig (§ 1 Abs 1), und das Grundbuch trägt nicht ein (§ 5 Abs 1).

## Annahmen

* Die Gleichstellung (§ 3 Z 2 und 3) und die Interessen (§ 4 Abs 1) sind Wertungen der Eingabe.

## Nicht modelliert

* @nicht-modelliert p1/abs2: Zuschlag bei Versteigerungen.
* @nicht-modelliert p1/abs3: Verfahren beim Zuschlag.
* @nicht-modelliert p4/abs2: Beschwerde an das Verwaltungsgericht Wien.
* Die Zuschlagsregeln für Versteigerungen (§ 1 Abs 2 und 3), Grundbuch und Löschung (§ 5), Strafen (§ 6, bis 21 000 Euro bei Täuschung und Umgehung), Datenschutz (§ 6b).
* Rechtsprechung: nicht abgefragt.
-/

-- Modultabelle: Wiener Ausländergrunderwerbsgesetz §§ 1 bis 4 | `ergebnis`, `oesterreicher_frei`, `gemeinsam_mit_oesterreicher_frei`, `frei_bei_gleichstellung`

set_option autoImplicit false

namespace AustrianLawLean.WrAGEG.Genehmigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Erwerber nach § 2. -/
inductive Erwerber where
  | mensch (oesterreicher : Bool)
  /-- Juristische Person oder rechtsfähige Personengesellschaft: Sitz im Inland, Ausländer überwiegend beteiligt. -/
  | gesellschaft (sitzImInland ueberwiegendAuslaender : Bool)
  /-- Verein mit Sitz im Inland: überwiegend ausländische Mitglieder, überwiegend ausländisches Leitungsorgan. -/
  | verein (mitgliederUeberwiegend leitungUeberwiegend : Bool)
  deriving DecidableEq, Repr

/-- § 2 Z 1 bis 4.
    @key p2 -/
def istAuslaender : Erwerber → Bool
  | .mensch oe => !oe
  | .gesellschaft inland ueberwiegend => !inland || ueberwiegend
  | .verein m l => m || l

/-- Art des Erwerbs nach § 1 Abs 1. `bestandOhneGrundbuch` ist eine Miete oder Pacht, die nicht ins Grundbuch kommt. -/
inductive Art where
  | eigentum
  | baurecht
  | persoenlicheDienstbarkeit
  | bestandGrundbuch
  | bestandOhneGrundbuch
  deriving DecidableEq, Repr

/-- § 1 Abs 1: erfasst ist auch die Bestandgabe nur, wenn sie ins Grundbuch einzutragen ist.
    @key p1/abs1 -/
def artErfasst : Art → Bool
  | .bestandOhneGrundbuch => false
  | _ => true

/-- Ausnahmen nach § 3. -/
structure Ausnahmen where
  /-- Z 1: Ehegatten oder eingetragene Partner erwerben gemeinsam und einer ist Österreicher (auch Eigentümerpartnerschaft). -/
  gemeinsamMitOesterreicher : Bool
  /-- Z 2: berechtigt aus Arbeitnehmerfreizügigkeit, Niederlassungs-, Dienstleistungs- oder Kapitalverkehrsfreiheit im EWR oder aus der Richtlinie 2004/38/EG. -/
  ewrFreiheit : Wertung
  /-- Z 3: andere staatsvertragliche Verpflichtung. -/
  staatsvertrag : Wertung
  /-- Z 4: fremder Staat mit Gegenseitigkeit oder internationale Organisation, für Vertretungszwecke. -/
  vertretung : Bool

/-- § 3: eine der Ausnahmen.
    @key p3 -/
def ausgenommen (a : Ausnahmen) : Wertung :=
  Wertung.oder (Wertung.ofBool (a.gemeinsamMitOesterreicher || a.vertretung)) (Wertung.oder a.ewrFreiheit a.staatsvertrag)

/-- § 1 Abs 1 mit §§ 2, 3: Ist die Genehmigung nötig? `unterLebenden` ist `false` beim Erwerb von Todes wegen, den § 1 nicht nennt.
    @key p1/abs1, p3 -/
def genehmigungNoetig (unterLebenden : Bool) (e : Erwerber) (art : Art) (a : Ausnahmen) : Wertung :=
  Wertung.und (Wertung.ofBool (unterLebenden && istAuslaender e && artErfasst art)) (Wertung.nicht (ausgenommen a))

/-- Die Gründe des § 4 Abs 1. -/
structure Interessen where
  volkswirtschaftlichOderSozial : Wertung := .offen
  bessereNutzungKlein : Wertung := .offen
  andereInteressenDagegen : Wertung := .offen

inductive Ergebnis where
  | frei
  | genehmigen
  | versagen
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 1: erteilen bei volkswirtschaftlichem oder sozialem Interesse oder bei bloß besserer Nutzung eines anderen Grundstücks;
    „andernfalls oder wenn andere öffentliche Interessen entgegenstehen“ versagen.
    @key p4/abs1 -/
def ergebnis (noetig : Wertung) (i : Interessen) : Ergebnis :=
  match noetig with
  | .nein => .frei
  | .offen => .offen
  | .ja => match Wertung.und (Wertung.oder i.volkswirtschaftlichOderSozial i.bessereNutzungKlein) (Wertung.nicht i.andereInteressenDagegen) with
    | .ja => .genehmigen
    | .nein => .versagen
    | .offen => .offen

/-- **Satz:** Ein Österreicher braucht keine Genehmigung.
    @key p2 -/
theorem oesterreicher_frei (u : Bool) (art : Art) (a : Ausnahmen) : genehmigungNoetig u (.mensch true) art a = .nein := by
  unfold genehmigungNoetig istAuslaender Wertung.ofBool Wertung.und
  cases u <;> rfl

/-- **Satz:** Gemeinsam mit einem österreichischen Ehegatten oder Partner ist der Erwerb frei.
    @key p3 -/
theorem gemeinsam_mit_oesterreicher_frei (u : Bool) (e : Erwerber) (art : Art) (a : Ausnahmen) (h : a.gemeinsamMitOesterreicher = true) :
    genehmigungNoetig u e art a = .nein := by
  unfold genehmigungNoetig ausgenommen
  rw [h]
  cases u <;> cases istAuslaender e <;> cases artErfasst art <;> rfl

/-- **Satz:** Steht die Gleichstellung fest, ist der Erwerb frei.
    @key p3 -/
theorem frei_bei_gleichstellung (u : Bool) (e : Erwerber) (art : Art) (a : Ausnahmen) (h : a.ewrFreiheit = .ja ∨ a.staatsvertrag = .ja) :
    genehmigungNoetig u e art a = .nein := by
  unfold genehmigungNoetig ausgenommen
  rcases h with h | h <;> rw [h]
  · cases u <;> cases istAuslaender e <;> cases artErfasst art <;> cases a.gemeinsamMitOesterreicher <;> cases a.vertretung <;> rfl
  · cases u <;> cases istAuslaender e <;> cases artErfasst art <;> cases a.gemeinsamMitOesterreicher <;> cases a.vertretung <;> cases a.ewrFreiheit <;> rfl

/-! ## Beispiele -/

def keine : Ausnahmen := ⟨false, .nein, .nein, false⟩

/-- **Beispiel:** Alle Zweige: Fremder kauft, Bestand ohne Grundbuch, Erbschaft, Gesellschaft mit Sitz im Ausland, offene Gleichstellung, Verein. -/
example : genehmigungNoetig true (.mensch false) .eigentum keine = .ja
    ∧ genehmigungNoetig true (.mensch false) .baurecht keine = .ja
    ∧ genehmigungNoetig true (.mensch false) .persoenlicheDienstbarkeit keine = .ja
    ∧ genehmigungNoetig true (.mensch false) .bestandGrundbuch keine = .ja
    ∧ genehmigungNoetig true (.mensch false) .bestandOhneGrundbuch keine = .nein
    ∧ genehmigungNoetig false (.mensch false) .eigentum keine = .nein
    ∧ genehmigungNoetig true (.gesellschaft false false) .eigentum keine = .ja
    ∧ genehmigungNoetig true (.gesellschaft true false) .eigentum keine = .nein
    ∧ genehmigungNoetig true (.gesellschaft true true) .eigentum keine = .ja
    ∧ genehmigungNoetig true (.verein false false) .eigentum keine = .nein
    ∧ genehmigungNoetig true (.verein true false) .eigentum keine = .ja
    ∧ genehmigungNoetig true (.verein false true) .eigentum keine = .ja
    ∧ genehmigungNoetig true (.mensch false) .eigentum ⟨false, .offen, .nein, false⟩ = .offen
    ∧ genehmigungNoetig true (.mensch false) .eigentum ⟨false, .nein, .offen, false⟩ = .offen
    ∧ genehmigungNoetig true (.mensch false) .eigentum ⟨false, .nein, .nein, true⟩ = .nein := by
  decide

/-- **Beispiel:** Die Ergebnisse des § 4 Abs 1. -/
example : ergebnis .nein {} = .frei ∧ ergebnis .offen {} = .offen ∧ ergebnis .ja {} = .offen
    ∧ ergebnis .ja ⟨.ja, .nein, .nein⟩ = .genehmigen ∧ ergebnis .ja ⟨.nein, .ja, .nein⟩ = .genehmigen
    ∧ ergebnis .ja ⟨.nein, .nein, .nein⟩ = .versagen ∧ ergebnis .ja ⟨.ja, .ja, .ja⟩ = .versagen
    ∧ ergebnis .ja ⟨.ja, .nein, .offen⟩ = .offen := by
  decide

end AustrianLawLean.WrAGEG.Genehmigung
