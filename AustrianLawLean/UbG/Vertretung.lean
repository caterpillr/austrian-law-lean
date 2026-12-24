import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UbG.Geltung

/-!
# Vertretung und Vertrauensperson (§§ 13, 15, 16, 16a UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 13 (`NOR40245851`),
§ 15 (`NOR40245853`), § 16 (`NOR40245854`), § 16a (`NOR40245885`).

Zitate:
* **§ 13 UbG:**
  * § 13 Abs 1 Satz 1: „Der Patient wird nach Maßgabe der folgenden Bestimmungen von dem für die Namhaftmachung von Patientenanwälten nach der Lage der psychiatrischen Abteilung örtlich zuständigen Verein im Sinn des § 1 ErwSchVG (im Folgenden Verein) vertreten.“
  * § 13 Abs 1 Satz 2: „Dieser hat dem ärztlichen Leiter der Krankenanstalt und dem Vorsteher des zuständigen Bezirksgerichts schriftlich in ausreichender Zahl Patientenanwälte namhaft zu machen, die zuvor von ihm ausgebildet und für die besonderen Verhältnisse in Unterbringungssachen geschult wurden.“
  * § 13 Abs 1 Satz 3: „Ihnen kommt die Ausübung der Vertretungsbefugnisse des Vereins zu.“
  * § 13 Abs 2 Satz 1: „Der Vorsteher des Bezirksgerichts hat den Namen und die Büroadresse jedes Patientenanwalts in der Ediktsdatei kundzumachen.“
  * § 13 Abs 2 Satz 2: „Wenn der Verein die Namhaftmachung eines Patientenanwalts widerruft, hat der Vorsteher des Bezirksgerichts die Kundmachung zu berichtigen.“
  * § 13 Abs 3: „Zustellungen, Mitteilungen und Verständigungen an den Verein sind an die jeweils als Büroadresse bekanntgegebene Abgabestelle zu bewirken.“
* **§ 15 UbG:**
  * § 15 Abs 1: „Der Patientenanwalt hat den Patienten über beabsichtigte Vertretungshandlungen und sonstige wichtige Angelegenheiten oder Maßnahmen zu unterrichten und den Wünschen des Patienten zu entsprechen, soweit dessen Wohl hierdurch nicht erheblich gefährdet ist und dies dem Patientenanwalt zumutbar ist.“
  * § 15 Abs 2: „Ein Patientenanwalt hat in die psychiatrische Abteilung aufgenommenen Patienten sowie deren Vertretern, Angehörigen und Vertrauenspersonen auf ihr jeweiliges Ersuchen die nötigen allgemeinen Auskünfte über die Unterbringung oder den Aufenthalt in einer psychiatrischen Abteilung zu erteilen.“
* **§ 16 UbG:**
  * § 16 Abs 1: „Der Patient kann auch selbst einen Vertreter wählen, und zwar durch Erteilung einer Vollmacht; dieser gewählte Vertreter hat das Gericht von der Bevollmächtigung und der Beendigung des Vollmachtsverhältnisses zu verständigen.“
  * § 16 Abs 2: „Die Vertretungsbefugnis des Vereins bleibt trotz Bevollmächtigung eines gewählten Vertreters im Sinn des Abs. 1 aufrecht.“
  * § 16 Abs 3: „Von der Begründung oder der Beendigung des Vollmachtsverhältnisses eines Patienten hat das Gericht den Verein und den Abteilungsleiter zu verständigen.“
* **§ 16a UbG:**
  * § 16a Abs 1 Satz 1: „Der Patient hat das Recht, dem Abteilungsleiter jederzeit eine Vertrauensperson namhaft zu machen.“
  * § 16a Abs 1 Satz 2: „Diese hat die Aufgabe, den Patienten in seiner Meinungsbildung zu unterstützen; Vertretungsbefugnisse kommen ihr nicht zu.“
  * § 16a Abs 2: „Der Abteilungsleiter hat dafür zu sorgen, dass der Patient über sein Recht auf Namhaftmachung einer Vertrauensperson möglichst frühzeitig und nachweislich informiert wird“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (OGH) zu §§ 13, 15, 16, 16a: 0 Treffer. Die Volltextsuche nach „§ 16a UbG“ ergab 2 Entscheidungen;
davon ist 7 Ob 136/17a (vor der Novelle) gelesen, ohne Aussage zu § 16a. Nicht abgefragt: VwGH, VfGH, LVwG.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Welche Anknüpfung gilt.** Für die §§ 13 bis 16 nennt § 42 Abs 5 sowohl den Beginn (Z 2) als auch das Verfahren (Z 3); gelesen wird, dass jede
  für sich genügt. § 16a steht nur in Z 3 (`vertrauensperson`, `information`), siehe `UbG.Geltung`.

## Befunde

* **Wer namhaft gemacht ist, vertritt** (`ubgVertretung_namhaft_gemacht_vertritt`): Die Ausbildung und Schulung ist eine Pflicht des Vereins
  beim Namhaftmachen, keine Voraussetzung dafür, dass die namhaft gemachte Person vertreten darf.
* **Die Vertrauensperson unterstützt, vertritt aber nie** (`ubgVertretung_vertrauensperson_nicht`).

**Annahmen:**

* **„Wohl … erheblich gefährdet“** und **Zumutbarkeit** (§ 15 Abs 1) sind Wertungen; beide Grenzen wirken je für sich.
* **§ 16a Abs 1 Satz 2:** Die Vertrauensperson ist keine „Vertreterin“ im Sinn des § 2 Abs 3 Z 12 (dort: Patientenanwalt, gewählter und
  gesetzlicher Vertreter).
* **Informationsrecht und Recht auf Auskunft** bestehen nur auf Ersuchen (§ 15 Abs 2).
* **Minderjährige:** Die §§ 40 ff ändern diese Paragraphen nicht (§ 40b regelt nur ihre Verfahrensfähigkeit vor Gericht).

## Nicht modelliert

* @nicht-modelliert p13/abs1/satz1: Vertretung durch den Verein, `UbG.Aufnahme.vereinsVertretung`.
* @nicht-modelliert p16/abs2: Die Vollmacht für einen gewählten Vertreter lässt die Befugnis des Vereins unberührt; die Befugnis rechnet
  `UbG.Aufnahme.vereinsVertretung`, ohne diesen Umstand zu fragen.
* @nicht-modelliert p13/abs3: Zustelladresse des Vereins ist die bekanntgegebene Büroadresse; eine reine Anordnung des Zustellorts.
* Vertretung durch gesetzliche Vertreter (§ 14) und die alte Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 15, 16, 16a UbG (Patientenanwalt, gewählter Vertreter, Vertrauensperson) | `ubgVertretung_namhaft_gemacht_vertritt`, `ubgVertretung_vertrauensperson_nicht`, `ubgVertretung_wunsch_grenzen`, `ubgVertretung_beispiele`

namespace AustrianLawLean.UbG.Vertretung

open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Pflichten des Vereins beim Namhaftmachen (§ 13 Abs 1 Satz 2 und 3). -/
structure Namhaftmachung where
  /-- Namhaft gemacht werden dürfen nur Ausgebildete und Geschulte. -/
  zulaessig : Bool
  /-- Ihnen kommt die Ausübung der Vertretungsbefugnisse zu. -/
  uebtVertretungAus : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Satz 2 und 3 UbG: Der Verein darf nur Ausgebildete und Geschulte namhaft machen (Satz 2); den namhaft Gemachten kommt die
    Ausübung der Befugnisse zu (Satz 3).

    @key 10002936/p13/abs1/satz2
    @key 10002936/p13/abs1/satz3 -/
def namhaftmachung (l : Lage) (ausgebildet geschult namhaftGemacht : Bool) : Zeitlich Namhaftmachung :=
  anwenden .beides l ⟨ausgebildet && geschult, namhaftGemacht⟩

/-- Was der Vorsteher des Bezirksgerichts in der Ediktsdatei tut. -/
inductive Kundmachung where
  /-- Name und Büroadresse kundmachen. -/
  | kundmachen
  /-- Die Kundmachung berichtigen. -/
  | berichtigen
  deriving DecidableEq, Repr

/-- § 13 Abs 2 UbG.

    @key 10002936/p13/abs2/satz1
    @key 10002936/p13/abs2/satz2 -/
def kundmachung (l : Lage) (widerrufen : Bool) : Zeitlich Kundmachung :=
  anwenden .beides l (if widerrufen = true then .berichtigen else .kundmachen)

/-- § 15 Abs 1: Was zu Wünschen der Patientin oder des Patienten gilt. -/
inductive Wunsch where
  /-- Dem Wunsch ist zu entsprechen. -/
  | entsprechen
  /-- Nach § 15 Abs 1 keine Pflicht dazu. -/
  | keinePflicht
  /-- Offen, weil eine Wertung offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 1 UbG: Dem Wunsch ist zu entsprechen, soweit das Wohl nicht erheblich gefährdet ist und es zumutbar ist.

    @key 10002936/p15/abs1 -/
def wunsch (l : Lage) (wohlErheblichGefaehrdet zumutbar : Wertung) : Zeitlich Wunsch :=
  anwenden .beides l (match Wertung.und (Wertung.nicht wohlErheblichGefaehrdet) zumutbar with
    | .ja => .entsprechen
    | .nein => .keinePflicht
    | .offen => .offen)

/-- § 15 Abs 1: Worüber der Patientenanwalt unterrichten muss. -/
def unterrichten (l : Lage) (beabsichtigteVertretungshandlung wichtigeAngelegenheit : Bool) : Zeitlich Bool :=
  anwenden .beides l (beabsichtigteVertretungshandlung || wichtigeAngelegenheit)

/-- Wer um Auskunft ersuchen kann (§ 15 Abs 2). -/
inductive Ersuchender where
  /-- Eine in die Abteilung aufgenommene Person. -/
  | patient
  /-- Deren Vertreter. -/
  | vertreter
  /-- Angehörige. -/
  | angehoeriger
  /-- Vertrauensperson. -/
  | vertrauensperson
  /-- Andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 15 Abs 2 UbG: Die nötigen allgemeinen Auskünfte auf Ersuchen.

    @key 10002936/p15/abs2 -/
def auskunft (l : Lage) (wer : Ersuchender) (ersucht : Bool) : Zeitlich Bool :=
  anwenden .beides l (ersucht && decide (wer ≠ .sonstige))

/-- Wen wer bei Beginn oder Ende einer Vollmacht verständigen muss. -/
structure Verstaendigung where
  /-- Der gewählte Vertreter verständigt das Gericht. -/
  vertreterAnGericht : Bool
  /-- Das Gericht verständigt den Verein und den Abteilungsleiter. -/
  gerichtAnVereinUndAbteilungsleiter : Bool
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 3 UbG: Verständigungen bei Begründung oder Beendigung der Vollmacht.

    @key 10002936/p16/abs1
    @key 10002936/p16/abs3 -/
def vollmachtVerstaendigung (l : Lage) (begruendetOderBeendet : Bool) : Zeitlich Verstaendigung :=
  anwenden .beides l ⟨begruendetOderBeendet, begruendetOderBeendet⟩

/-- § 16a Abs 1: Die Rolle einer namhaft gemachten Person. -/
structure Rolle where
  /-- Sie unterstützt in der Meinungsbildung. -/
  unterstuetzt : Bool
  /-- Sie hat Vertretungsbefugnisse. -/
  vertritt : Bool
  deriving DecidableEq, Repr

/-- § 16a Abs 1 UbG: Das Recht, jederzeit dem Abteilungsleiter eine Vertrauensperson namhaft zu machen; sie unterstützt, vertritt aber nicht.

    @key 10002936/p16a/abs1/satz1
    @key 10002936/p16a/abs1/satz2 -/
def vertrauensperson (l : Lage) (namhaftGemacht : Bool) : Zeitlich Rolle :=
  anwenden .verfahren l ⟨namhaftGemacht, false⟩

/-- § 16a Abs 2: Ob die Information pflichtgemäß war. -/
inductive Information where
  /-- Möglichst frühzeitig und nachweislich informiert. -/
  | erfuellt
  /-- Nicht erfüllt. -/
  | nichtErfuellt
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 16a Abs 2 UbG.

    @key 10002936/p16a/abs2 -/
def information (l : Lage) (informiert nachweislich : Bool) (moeglichstFruehzeitig : Wertung) : Zeitlich Information :=
  anwenden .verfahren l (match Wertung.und (Wertung.ofBool (informiert && nachweislich)) moeglichstFruehzeitig with
    | .ja => .erfuellt
    | .nein => .nichtErfuellt
    | .offen => .offen)

/-- § 13 Abs 1 Satz 3: Die Ausübung hängt allein an der Namhaftmachung, nicht an Ausbildung oder Schulung. -/
theorem ubgVertretung_namhaft_gemacht_vertritt (a g n : Bool) :
    namhaftmachung Geltung.neu a g n = .geprueft ⟨a && g, n⟩ := by
  cases a <;> cases g <;> cases n <;> decide

/-- § 16a Abs 1 Satz 2: Die Vertrauensperson vertritt nie. -/
theorem ubgVertretung_vertrauensperson_nicht (b : Bool) : vertrauensperson Geltung.neu b = .geprueft ⟨b, false⟩ := rfl

/-- § 15 Abs 1: Jede der beiden Grenzen wirkt für sich. -/
theorem ubgVertretung_wunsch_grenzen :
    wunsch Geltung.neu .nein .ja = .geprueft .entsprechen ∧ wunsch Geltung.neu .ja .ja = .geprueft .keinePflicht ∧
    wunsch Geltung.neu .nein .nein = .geprueft .keinePflicht ∧ wunsch Geltung.neu .offen .ja = .geprueft .offen ∧
    wunsch Geltung.neu .ja .offen = .geprueft .keinePflicht := by
  decide

/-- §§ 13, 15, 16a: Beispiele, auch für die offene Übergangslage. -/
theorem ubgVertretung_beispiele :
    namhaftmachung Geltung.neu true true true = .geprueft ⟨true, true⟩ ∧
    namhaftmachung Geltung.neu true false true = .geprueft ⟨false, true⟩ ∧
    namhaftmachung Geltung.neu true true false = .geprueft ⟨true, false⟩ ∧
    kundmachung Geltung.neu true = .geprueft .berichtigen ∧ kundmachung Geltung.neu false = .geprueft .kundmachen ∧
    unterrichten Geltung.neu false true = .geprueft true ∧ unterrichten Geltung.neu true false = .geprueft true ∧
    unterrichten Geltung.neu false false = .geprueft false ∧
    auskunft Geltung.neu .angehoeriger true = .geprueft true ∧ auskunft Geltung.neu .sonstige true = .geprueft false ∧
    auskunft Geltung.neu .patient false = .geprueft false ∧ vollmachtVerstaendigung Geltung.neu true = .geprueft ⟨true, true⟩ ∧
    information Geltung.neu true true .ja = .geprueft .erfuellt ∧ information Geltung.neu true false .ja = .geprueft .nichtErfuellt ∧
    wunsch ⟨some ⟨2023, 6, 20⟩, some ⟨2023, 7, 3⟩⟩ .nein .ja = .geprueft .entsprechen ∧
    wunsch ⟨some ⟨2023, 6, 20⟩, none⟩ .nein .ja = .uebergangOffen := by
  decide

end AustrianLawLean.UbG.Vertretung
