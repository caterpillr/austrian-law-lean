import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Berichtigung, Änderung und Aufhebung von Bescheiden (§§ 293 bis 295a BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 293 (`NOR40032042`), § 293a
(`NOR40145128`), § 293b (`NOR40032044`), § 294 (`NOR40145129`), § 295 (`NOR40246328`) – Abs 2a nach § 323
Abs 62 seit 1. September 2019 –, § 295a (`NOR40145152`). Frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 293 BAO:** „in einem Bescheid unterlaufene Schreib- und Rechenfehler oder andere offenbar auf einem
  ähnlichen Versehen beruhende tatsächliche oder ausschließlich auf dem Einsatz einer automationsunterstützten
  Datenverarbeitungsanlage beruhende Unrichtigkeiten berichtigen.“
* **§ 293b BAO:** „insoweit berichtigen, als seine Rechtswidrigkeit auf der Übernahme offensichtlicher
  Unrichtigkeiten aus Abgabenerklärungen beruht.“
* **§ 294 Abs 1 und 2 BAO:** „soweit nicht Widerruf oder Bedingungen vorbehalten sind“ „wenn der Bescheid
  durch wissentlich unwahre Angaben oder durch eine strafbare Handlung herbeigeführt worden ist.“
* **§ 295 Abs 1 und 4 BAO:** „ohne Rücksicht darauf, ob die Rechtskraft eingetreten ist,“ „von Amts wegen
  durch einen neuen Bescheid zu ersetzen“ „Der Antrag ist innerhalb eines Jahres ab Rechtskraft der
  Zurückweisung zu stellen.“
* **§ 295a Abs 1 BAO:** „als ein Ereignis eintritt, das abgabenrechtliche Wirkung für die Vergangenheit auf den
  Bestand oder Umfang eines Abgabenanspruches hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026 (§ 293: 257 Treffer; § 293b: 83; § 294: 73; § 295 Abs 1: 61; § 295a: 52; jeweils
nur die ersten zehn gelesen).
* **VwGH 2013/13/0090** (`ECLI:AT:VWGH:2015:2013130090.X01`): § 293b greift nicht, wenn die Behörde die
  Rechtsansicht geteilt hat.
* **VwGH Ro 2014/15/0015** (`ECLI:AT:VWGH:2015:RO2014150015.J01`): ‚Offensichtlich‘ ist, was ohne weitere
  Ermittlungen erkennbar ist.
* **VwGH Ro 2022/13/0017** (`ECLI:AT:VWGH:2024:RO2022130017.J00`, `ECLI:AT:VWGH:2024:RO2022130017.J01`):
  Begünstigungsbescheide können auch nach §§ 293 bis 293b, 299 und 303 geändert werden.
* **VwGH Ro 2025/15/0005** (`ECLI:AT:VWGH:2025:RO2025150005.J01`): § 295 Abs 1 ist eine Pflicht; bis zur
  Rechtskraft darf gewartet werden.
* **VwGH Ra 2021/13/0155** (`ECLI:AT:VWGH:2023:RA2021130155.L09`): § 295 Abs 4 gilt nicht für nur mittelbar
  abgeleitete Bescheide.
* **VwGH Ra 2020/15/0086** (`ECLI:AT:VWGH:2022:RA2020150086.L02`): Bei einem Nichtbescheid ist die Änderung
  nach § 295 Abs 1 rechtswidrig; der Weg ist der Antrag nach Abs 4.
* **VwGH Ro 2023/15/0016** (`ECLI:AT:VWGH:2024:RO2023150016.J04`) und **VwGH Ra 2022/15/0057**
  (`ECLI:AT:VWGH:2023:RA2022150057.L01`): § 295a erfasst nur Ereignisse nach dem Bescheid.

## Spannungen

Keine belegte Spannung. **Wortlautfragen:**
* § 295 Abs 1 nennt die Verjährung nicht (anders als Abs 2a); ob eine eingetretene Verjährung die Änderung
  hindert, bleibt hier offen.

## Befunde

* **Die Rechtskraft schützt abgeleitete Bescheide nicht (`abgeleiteter_ohne_rechtskraft`).**
* **Ein Rechenfehler kann berichtigt werden, ein Rechtsirrtum nicht (`bao_berichtigung_beispiele`).** Ob es
  geschieht, steht im Ermessen.
* **§ 295a gilt nur für Ereignisse nach dem Bescheid (`rueckwirkung295a_beispiele`; VwGH).**

**Annahmen:** Die Art der Unrichtigkeit, ihre Offensichtlichkeit, die Zuständigkeit und das Vorliegen des
Ereignisses sind Eingaben. Die Jahresfrist des § 295 Abs 4 läuft nach `BAO.Fristen` (§§ 108 ff BAO). Die
Verjährung nach §§ 207 bis 209a ist nicht Teil dieses Moduls.

## Nicht modelliert

@nicht-modelliert 10003940/p294/abs3: andere Abgabenvorschriften bleiben unberührt, Verweis ohne eigene Regel.
@nicht-modelliert 10003940/p295/abs4/satz4: sinngemäße Geltung des § 209a Abs 2, Teil des Verjährungsrechts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 293 bis 295a BAO | `bao_berichtigung_beispiele`, `bao_beguenstigung_beispiele`, `abgeleiteter_ohne_rechtskraft`, `antrag295_4_beispiele`, `rueckwirkung295a_beispiele`, `bao_zustaendig_beispiele`

namespace AustrianLawLean.BAO.Berichtigung293

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Berichtigung (§§ 293 bis 293b) -/

/-- Art der Unrichtigkeit eines Bescheides. -/
inductive Fehlerart where
  | schreibOderRechenfehler
  /-- Ein offenbar auf ähnlichem Versehen beruhender tatsächlicher Fehler. -/
  | aehnlichesVersehen
  /-- Ausschließlich durch den Einsatz der Datenverarbeitung. -/
  | edv
  | rechtsirrtum
  deriving DecidableEq, Repr

/-- § 293 BAO: Ist die Berichtigung möglich (Ermessen, „kann“, auf Antrag oder von Amts wegen)? Für
    Rechtsirrtümer trägt § 293 nicht; das Gesetz sagt dazu nichts anderes.
    * @key 10003940/p293/t1 -/
def berichtigung293Moeglich : Fehlerart → Wertung
  | .schreibOderRechenfehler | .aehnlichesVersehen | .edv => .ja
  | .rechtsirrtum => .nein

/-- § 293a BAO: Berichtigung der Einkunftsart in der Begründung eines Abgabenbescheides auf Antrag, wenn sie
    rechtliche Interessen verletzt, auch wenn § 293 nicht greift.
    * @key 10003940/p293a/t1 -/
def einkunftsartBerichtigen (abgabenbescheid verletztInteressen antrag : Bool) : Bool :=
  abgabenbescheid && verletztInteressen && antrag

/-- § 293b BAO: Berichtigung insoweit, als die Rechtswidrigkeit auf der Übernahme offensichtlicher
    Unrichtigkeiten aus Erklärungen beruht (Ermessen). Teilt die Behörde die Rechtsansicht, liegt keine
    Übernahme vor (VwGH 2013/13/0090).
    * @key 10003940/p293b/t1 -/
def berichtigung293b (ausErklaerungUebernommen offensichtlich behoerdeTeiltRechtsansicht : Bool) : Bool :=
  ausErklaerungUebernommen && offensichtlich && !behoerdeTeiltRechtsansicht

/-- §§ 293 bis 293b: Beispiele.
    * @key 10003940/p293/t1
    * @key 10003940/p293a/t1
    * @key 10003940/p293b/t1 -/
theorem bao_berichtigung_beispiele :
    berichtigung293Moeglich .schreibOderRechenfehler = .ja ∧ berichtigung293Moeglich .edv = .ja ∧
    berichtigung293Moeglich .aehnlichesVersehen = .ja ∧ berichtigung293Moeglich .rechtsirrtum = .nein ∧
    einkunftsartBerichtigen true true true = true ∧ einkunftsartBerichtigen true true false = false ∧
    einkunftsartBerichtigen true false true = false ∧ berichtigung293b true true false = true ∧
    berichtigung293b true true true = false ∧ berichtigung293b true false false = false ∧
    berichtigung293b false true false = false := by decide

/-! ## Begünstigungsbescheide (§ 294) -/

/-- Lage bei Änderung oder Zurücknahme eines begünstigenden Bescheides. -/
structure Beguenstigung where
  widerrufOderBedingungVorbehalten : Bool
  /-- Die maßgeblichen Verhältnisse haben sich geändert (lit a). -/
  verhaeltnisseGeaendert : Bool
  /-- Sie wurden wegen unrichtiger oder irreführender Angaben zu Unrecht angenommen (lit b). -/
  unrichtigeAngaben : Bool

/-- § 294 Abs 1 BAO: Darf die Behörde ändern oder zurücknehmen? Die Vorbehalte öffnen den Weg außerhalb der
    lit a und b (nach den Regeln des Vorbehalts).
    * @key 10003940/p294/abs1/satz1
    * @key 10003940/p294/abs1/lita
    * @key 10003940/p294/abs1/litb -/
def aenderungZulaessig294 (b : Beguenstigung) : Bool :=
  b.widerrufOderBedingungVorbehalten || b.verhaeltnisseGeaendert || b.unrichtigeAngaben

/-- § 294 Abs 2 BAO: Darf rückwirkend ohne Zustimmung geändert werden? Nur bei wissentlich unwahren Angaben oder
    Herbeiführung durch eine strafbare Handlung.
    * @key 10003940/p294/abs2 -/
def rueckwirkendOhneZustimmung (wissentlichUnwahr strafbareHandlung : Bool) : Bool :=
  wissentlichUnwahr || strafbareHandlung

/-- § 294 Abs 1 und 2.
    * @key 10003940/p294/abs1/satz1
    * @key 10003940/p294/abs2 -/
theorem bao_beguenstigung_beispiele :
    aenderungZulaessig294 ⟨false, false, false⟩ = false ∧ aenderungZulaessig294 ⟨true, false, false⟩ = true ∧
    aenderungZulaessig294 ⟨false, true, false⟩ = true ∧ aenderungZulaessig294 ⟨false, false, true⟩ = true ∧
    rueckwirkendOhneZustimmung false false = false ∧ rueckwirkendOhneZustimmung true false = true ∧
    rueckwirkendOhneZustimmung false true = true := by decide

/-! ## Zuständigkeit (§§ 294 Abs 4, 295 Abs 5, 295a Abs 2) -/

/-- Zuständige Behörde. -/
inductive Behoerde where
  | erlassendeOderVorUebergangZustaendige
  | zuletztZustaendige
  deriving DecidableEq, Repr

/-- § 294 Abs 4, § 295 Abs 5 und § 295a Abs 2 BAO: die für den Bescheid zuständige (oder vor dem Übergang durch
    Bescheid- oder Säumnisbeschwerde zuständig gewesene) Behörde, bei Übergang auf eine andere die zuletzt
    zuständig gewordene.
    * @key 10003940/p294/abs4/satz1
    * @key 10003940/p294/abs4/satz2
    * @key 10003940/p295/abs5/satz1
    * @key 10003940/p295/abs5/satz2
    * @key 10003940/p295a/abs2/satz1
    * @key 10003940/p295a/abs2/satz2 -/
def zustaendigeBehoerde (zustaendigkeitUebergegangen : Bool) : Behoerde :=
  if zustaendigkeitUebergegangen then .zuletztZustaendige else .erlassendeOderVorUebergangZustaendige

/-- Die Zuständigkeit folgt dem Übergang.
    * @key 10003940/p295/abs5/satz2 -/
theorem bao_zustaendig_beispiele :
    zustaendigeBehoerde true = .zuletztZustaendige ∧
    zustaendigeBehoerde false = .erlassendeOderVorUebergangZustaendige := by decide

/-! ## Abgeleitete Bescheide (§ 295) -/

/-- Von welchem Bescheid der Bescheid abgeleitet ist oder sonst abhängt. -/
inductive Grundlage where
  | feststellungsbescheid
  | abgabenMessZerlegungsZuteilungsbescheid
  | bescheid48
  /-- Ein anderer Bescheid, dessen Änderung den Spruch geändert hätte (Abs 3). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Was zu geschehen hat. -/
inductive Folge295 where
  | ersetzenOderAufheben
  | aufhebenOderInsoweitAendern
  | aendernOderAufheben
  | offen
  | nichts
  deriving DecidableEq, Repr

/-- § 295 Abs 1 bis 3 BAO: `grundlageGeaendert`: der Grundlagenbescheid wurde nachträglich erlassen, geändert oder
    aufgehoben. Die Rechtskraft des abgeleiteten Bescheides hindert nie; bei Abs 2a auch nicht die Verjährung. Bei
    Abs 1 bis 3 bleibt die Folge einer Verjährung offen.
    * @key 10003940/p295/abs1/satz1
    * @key 10003940/p295/abs2
    * @key 10003940/p295/abs2a
    * @key 10003940/p295/abs3/satz1 -/
def folge295 (g : Grundlage) (grundlageGeaendert verjaehrt _rechtskraeftig : Bool) : Folge295 :=
  if !grundlageGeaendert then .nichts
  else match g with
    | .bescheid48 => .aufhebenOderInsoweitAendern
    | .feststellungsbescheid | .abgabenMessZerlegungsZuteilungsbescheid =>
      if verjaehrt then .offen else .ersetzenOderAufheben
    | .sonstiger => if verjaehrt then .offen else .aendernOderAufheben

/-- § 295 Abs 1 Satz 2 und Abs 3 Satz 2 BAO: Die Behörde darf warten, bis der Grundlagenbescheid rechtskräftig
    ist (Ermessen; bei Abs 2a nicht vorgesehen).
    * @key 10003940/p295/abs1/satz2
    * @key 10003940/p295/abs3/satz2 -/
def wartenErlaubt (g : Grundlage) : Bool := g != .bescheid48

/-- § 295 Abs 1 bis 3: Die Rechtskraft ist unerheblich; die Verjährung nur bei Abs 2a sicher.
    * @key 10003940/p295/abs1/satz1
    * @key 10003940/p295/abs2a -/
theorem abgeleiteter_ohne_rechtskraft :
    (∀ g geaendert verjaehrt, folge295 g geaendert verjaehrt true = folge295 g geaendert verjaehrt false) ∧
    folge295 .feststellungsbescheid true false true = .ersetzenOderAufheben ∧
    folge295 .feststellungsbescheid true true true = .offen ∧
    folge295 .bescheid48 true true true = .aufhebenOderInsoweitAendern ∧
    folge295 .sonstiger true false true = .aendernOderAufheben ∧
    folge295 .abgabenMessZerlegungsZuteilungsbescheid true false false = .ersetzenOderAufheben ∧
    folge295 .feststellungsbescheid false false true = .nichts ∧ wartenErlaubt .bescheid48 = false ∧
    wartenErlaubt .feststellungsbescheid = true :=
  ⟨fun _ _ _ => rfl, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Angaben des Antrags nach § 295 Abs 4. -/
structure Antrag295 where
  bezeichnungDesBescheides : Bool
  bezeichnungDerZurueckweisung : Bool
  angabenZurRechtzeitigkeit : Bool

/-- § 295 Abs 4 Satz 1 bis 3 und 5 BAO: Lage nach Zurückweisung der Beschwerde gegen ein Dokument ohne
    Bescheidqualität: Auf Antrag sind darauf gestützte Bescheide aufzuheben oder insoweit zu ändern, als sie sich
    darauf stützen; Antrag binnen eines Jahres ab Rechtskraft.
    * @key 10003940/p295/abs4/satz1
    * @key 10003940/p295/abs4/strich1
    * @key 10003940/p295/abs4/strich2
    * @key 10003940/p295/abs4/satz2
    * @key 10003940/p295/abs4/satz5
    * @key 10003940/p295/abs4/z1
    * @key 10003940/p295/abs4/z2
    * @key 10003940/p295/abs4/z3 -/
def antrag295_4 (k : Kalender) (zurueckgewiesenWeilKeinBescheid stuetztSich : Bool) (rechtskraft : Datum)
    (antrag : Tag) (inhalt : Antrag295) : Wertung :=
  if !(zurueckgewiesenWeilKeinBescheid && stuetztSich) then .nein
  else if fristEnde k (.jahre 1) rechtskraft < antrag then .nein
  else if inhalt.bezeichnungDesBescheides && inhalt.bezeichnungDerZurueckweisung && inhalt.angabenZurRechtzeitigkeit
    then .ja
  else .offen

/-- § 295 Abs 4 Satz 3 BAO: Die neue Festsetzung ist trotz Verjährung möglich, soweit sie Feststellungen des
    ersetzenden Bescheides übernimmt und binnen eines Jahres ab Aufhebung ergeht.
    * @key 10003940/p295/abs4/satz3 -/
def verjaehrungHindertNicht (k : Kalender) (uebernimmtFeststellungen : Bool) (aufhebung : Datum)
    (festsetzung : Tag) : Bool :=
  uebernimmtFeststellungen && decide (festsetzung ≤ fristEnde k (.jahre 1) aufhebung)

/-- § 295 Abs 4: Rechtskraft am 3. März 2027: Antrag bis 3. März 2028. Ein unvollständiger Antrag bleibt offen
    (Mängelbehebung nach § 85).
    * @key 10003940/p295/abs4/satz2
    * @key 10003940/p295/abs4/satz3 -/
theorem antrag295_4_beispiele :
    antrag295_4 kalender2026 true true ⟨2027, 3, 3⟩ (tagNr 2028 3 3) ⟨true, true, true⟩ = .ja ∧
    antrag295_4 kalender2026 true true ⟨2027, 3, 3⟩ (tagNr 2028 3 4) ⟨true, true, true⟩ = .nein ∧
    antrag295_4 kalender2026 true true ⟨2027, 3, 3⟩ (tagNr 2027 6 1) ⟨true, false, true⟩ = .offen ∧
    antrag295_4 kalender2026 false true ⟨2027, 3, 3⟩ (tagNr 2027 6 1) ⟨true, true, true⟩ = .nein ∧
    antrag295_4 kalender2026 true false ⟨2027, 3, 3⟩ (tagNr 2027 6 1) ⟨true, true, true⟩ = .nein ∧
    verjaehrungHindertNicht kalender2026 true ⟨2027, 3, 3⟩ (tagNr 2028 3 3) = true ∧
    verjaehrungHindertNicht kalender2026 true ⟨2027, 3, 3⟩ (tagNr 2028 3 4) = false ∧
    verjaehrungHindertNicht kalender2026 false ⟨2027, 3, 3⟩ (tagNr 2027 6 1) = false := by decide +kernel

/-! ## Rückwirkende Ereignisse (§ 295a) -/

/-- § 295a Abs 1 BAO: Ist die Änderung möglich (Ermessen, „kann“; auf Antrag oder von Amts wegen, insoweit)?
    Das Ereignis muss Wirkung für die Vergangenheit haben und nach dem Bescheid eintreten (VwGH Ro 2023/15/0016).
    * @key 10003940/p295a/abs1 -/
def aenderung295aMoeglich (rueckwirkendesEreignis : Wertung) (bescheid ereignis : Tag) : Wertung :=
  if ereignis ≤ bescheid then .nein else rueckwirkendesEreignis

/-- § 295a: Ein Ereignis vor oder am Tag des Bescheides genügt nicht.
    * @key 10003940/p295a/abs1 -/
theorem rueckwirkung295a_beispiele :
    aenderung295aMoeglich .ja 100 101 = .ja ∧ aenderung295aMoeglich .ja 100 100 = .nein ∧
    aenderung295aMoeglich .ja 100 99 = .nein ∧ aenderung295aMoeglich .nein 100 101 = .nein ∧
    aenderung295aMoeglich .offen 100 101 = .offen := by decide

end AustrianLawLean.BAO.Berichtigung293
