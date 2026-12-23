import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GrEStG.Anteile
import AustrianLawLean.GrEStG.Uebergang

/-!
# Grunderwerbsteuer: Wann die Steuerschuld entsteht und wer schuldet (§§ 8, 9 GrEStG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 8 (`NOR40162267`), seit
31. 5. 2014, und § 9 (`NOR40273543`), seit 1. 1. 2026; zum Vergleich § 9 bis 31. 12. 2025 (`NOR40269932`). Die Stichtage älterer Novellen stehen in `GrEStG/Uebergang`.

Zitate:
* **§ 8 Abs 1 GrEStG:** „Die Steuerschuld entsteht, sobald ein nach diesem Bundesgesetz steuerpflichtiger Erwerbsvorgang verwirklicht ist.“
* **§ 8 Abs 2 GrEStG:** „Ist die Wirksamkeit des Erwerbsvorganges vom Eintritt einer Bedingung oder von der Genehmigung einer Behörde abhängig, so entsteht die Steuerschuld mit dem Eintritt der Bedingung oder mit der Genehmigung.“
* **§ 8 Abs 3 GrEStG:** „Für Erwerbe aufgrund einer Schenkung auf den Todesfall entsteht die Steuerschuld mit dem Tod des Geschenkgebers.“
* **§ 8 Abs 4 GrEStG:** „Bei Erwerben durch Erbanfall entsteht die Steuerschuld mit der Rechtskraft des Beschlusses über die Einantwortung und bei Erwerben durch Vermächtnis mit Bestätigung des Verlassenschaftsgerichts gemäß § 182 Abs. 3 Außerstreitgesetz, BGBl. I Nr. 111/2003, in der jeweils geltenden Fassung.“
* **§ 9 GrEStG:** „Steuerschuldner sind 1. beim Erwerb kraft Gesetzes der bisherige Eigentümer und Erwerber, bei Erwerben von Todes wegen und bei Schenkungen auf den Todesfall der Erwerber, 2. beim Enteignungsverfahren und beim Zuschlag im Zwangsversteigerungsverfahren der Erwerber, 2a. bei Erwerben gemäß § 1 Abs. 1 Z 4 jene Person, die das Kaufanbot annimmt und jene Person, die das Kaufanbot unmittelbar an diese Person übertragen hat,“ und „4. bei allen übrigen Erwerbsvorgängen die am Erwerbsvorgang beteiligten Personen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §8“ (41 Treffer, alle geholt) und „§9“ (18, alle geholt), VfGH zu beiden (je 0 Treffer);
OGH-Rechtssätze aus der Vorbereitung (§ 8: 0 Treffer unter der Norm; § 17: RS0060965, RS0038509, zu § 9).
* **Vier Stadien (ECLI:AT:VWGH:1992:1990160224.X01, zu GrEStG 1955 und 1987):** »Bei der Enstehung der Grunderwerbsteuer sind vier Stadien zu unterscheiden: Verwirklichung des Erwerbsvorganges, Entstehen der Steuerschuld, Steuerfestsetzung und Fälligkeit der Steuer.«
* **Verpflichtungsgeschäft (ECLI:AT:VWGH:1997:1997160047.X01):** »Der Grunderwerbsteuer unterliegt das Verpflichtungsgeschäft.«
* **Auflösende Bedingung (ECLI:AT:VWGH:2003:2000160094.X01):** »Demgegenüber hindert eine einem Rechtsgeschäft beigefügte auflösende Bedingung die Entstehung der Grunderwerbsteuerschuld nicht.«
  Ein vereinbartes Rücktrittsrecht ist auflösend (ECLI:AT:VWGH:1989:1989160090.X02).
* **Grundverkehr (ECLI:AT:VWGH:2003:2002160107.X01):** »Nach herrschender Meinung und ständiger Rechtsprechung ist ein Vertrag, der einer grundverkehrsbehördlichen Genehmigung bedarf, aufschiebend bedingt«.
* **Begünstigungen (ECLI:AT:VWGH:2003:2003160472.X01):** »Für die Zuerkennung einer abgabenrechtlichen Begünstigung sind die Verhältnisse im Zeitpunkt der Entstehung der Steuerschuld maßgeblich.«
* **Scheidungsvergleich (ECLI:AT:VWGH:2014:2010160296.X02, zu § 7 Z 1 alt):** Ist die Übergabe mit der Rechtskraft der Scheidung bedingt, entsteht die Schuld erst mit ihr.
* **Verschmelzung (ECLI:AT:VWGH:1998:1997160301.X03):** Die Schuld entsteht mit dem Vertrag, nicht mit dem Stichtag (Umgründungen: `UmgrStG/Grunderwerbsteuer`).
* **Gesamtschuld (ECLI:AT:VWGH:2004:2002160192.X01):** »Steuerschuldner für die Grunderwerbsteuer sind nach § 9 Z. 4 GrEStG die am Erwerbsvorgang beteiligten Personen. Daher findet die Bestimmung des § 6 Abs. 2 BAO Anwendung«.
  Ebenso OGH RS0038509: die Abgabenbehörde kann einen Gesamtschuldner nach Ermessen heranziehen; die Auswahl ist nicht Teil dieses Moduls.

## Spannungen

**Wortlautfragen:**
* Abs 2 nennt Bedingung und Genehmigung mit ‚oder‘. Ist beides nötig, ist der Vorgang erst wirksam, wenn beides vorliegt: gerechnet wird der spätere Tag (Lesart).
* Nach VwGH 91/16/0125 (ECLI:AT:VWGH:1992:1991160125.X05) sind bei der Genehmigung die Verhältnisse (Steuersatz, Besteuerungsgrundlage) am Tag des Vertragsabschlusses
  maßgeblich, obwohl die Schuld erst mit der Genehmigung entsteht; für Begünstigungen nennen die Rechtssätze den Tag der Entstehung. Dieses Modul rechnet nur den Tag
  der Entstehung; die Bewertung liegt bei `GrEStG/Steuer`.

## Befunde

* **Eine Funktion für den Tag (`entstehung`):** Erklärung, Selbstberechnung, Fälligkeit und Rückabwicklung hängen am selben Tag
  (`GrEStG/Erklaerung`, `GrEStG/Selbstberechnung`, `GrEStG/Rueckabwicklung`).
* **Ein Rücktrittsrecht schiebt nichts auf (`aufloesende_bedingung_hindert_nicht`).**
* **Vor der Bestätigung des Verlassenschaftsgerichts keine Schuld (`vermaechtnis_ohne_bestaetigung`).**
* **Gesellschaften (`schuldner_bei_anteilen`):** § 9 Z 3 steht in `GrEStG/Anteile` und wird hier nicht zweitgebaut; erfüllt der Vorgang Z 1 und Z 2, schuldet
  bis 31. 12. 2025 die Gesellschaft, seit 1. 1. 2026 die vereinigende Person.

**Annahmen:** Die Ereignistage sind gültige Kalendertage. Wann ein Erwerbsvorgang verwirklicht ist, ist Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026, die bei der Review-Behebung geänderten Definitionen (`entstehung`, `schuldner`): 49 gültige Mutanten, 48 getötet; der Überlebende (`lt` gegen `le` beim späteren Tag) ist gleichwertig.

## Nicht modelliert

* § 8: die Verwirklichung selbst (§ 1), die Rechtskraft des Einantwortungsbeschlusses und die Bestätigung des Verlassenschaftsgerichts (AußStrG).
* § 9 Z 3: in `GrEStG/Anteile` (Schuldner bei Anteilsvereinigung und Gesellschafterwechsel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9 GrEStG (Entstehung der Steuerschuld, Bedingung, Genehmigung, Todesfall, Erbanfall, Vermächtnis, Steuerschuldner), VwGH 90/16/0224, 2000/16/0094 | `aufloesende_bedingung_hindert_nicht`, `vermaechtnis_ohne_bestaetigung`, `bedingung_und_genehmigung_der_spaetere_tag`, `schuldner_bei_anteilen`

namespace AustrianLawLean.GrEStG.Steuerschuld

open AustrianLawLean.Grundlagen

/-- Art der Bedingung. -/
inductive Bedingungsart where
  | aufschiebend
  | aufloesend
  deriving DecidableEq, Repr

/-- Ein Erwerbsvorgang, soweit § 8 nach ihm unterscheidet. Ein Ereignistag `none` heißt: noch nicht eingetreten. -/
inductive Vorgang where
  /-- Ohne Bedingung, Genehmigung oder Sonderfall (§ 8 Abs 1). -/
  | unbedingt (verwirklicht : Datum)
  /-- Vertraglich bedingt (§ 8 Abs 2; auflösende Bedingungen hindern nicht). -/
  | bedingt (art : Bedingungsart) (verwirklicht : Datum) (eintritt : Option Datum)
  /-- Von der Genehmigung einer Behörde abhängig (§ 8 Abs 2). -/
  | genehmigungspflichtig (genehmigung : Option Datum)
  /-- Aufschiebend bedingt und zugleich genehmigungspflichtig. -/
  | bedingtUndGenehmigt (eintritt genehmigung : Option Datum)
  /-- Schenkung auf den Todesfall (§ 8 Abs 3). -/
  | schenkungAufDenTodesfall (todDesGeschenkgebers : Option Datum)
  /-- Erwerb durch Erbanfall (§ 8 Abs 4). -/
  | erbanfall (rechtskraftDerEinantwortung : Option Datum)
  /-- Erwerb durch Vermächtnis (§ 8 Abs 4). -/
  | vermaechtnis (bestaetigungDesVerlassenschaftsgerichts : Option Datum)
  deriving DecidableEq, Repr

/-- Wann entsteht die Steuerschuld? -/
inductive Entstehung where
  /-- Entstanden am Tag `d`. -/
  | am (d : Datum)
  /-- Der maßgebliche Umstand ist noch nicht eingetreten. -/
  | nochNicht
  /-- Der Wortlaut entscheidet nicht (oder die Regel galt am Ereignistag noch nicht und die Vorfassung ist nicht gelesen). -/
  | offen
  deriving DecidableEq, Repr

private def beiEintritt : Option Datum → Entstehung
  | some d => .am d
  | none => .nochNicht

/-- § 8: der Tag der Entstehung, für alle Folgefristen die einzige Stelle. Sind Bedingung und Genehmigung nötig, wird der Vorgang erst mit dem späteren
    der beiden Tage wirksam (Lesart: der Wortlaut „mit dem Eintritt der Bedingung oder mit der Genehmigung“ nennt jeden für sich). Abs 3 gilt seit dem 1. 8. 2008 (§ 18 Abs 2f) und Abs 4 seit dem
    1. 6. 2014 (§ 18 Abs 2m); liegt das Ereignis davor, bleibt das Ergebnis offen.
    @key 10004531/p8/abs1, 10004531/p8/abs2, 10004531/p8/abs3, 10004531/p8/abs4 -/
def entstehung : Vorgang → Entstehung
  | .unbedingt v => .am v
  | .bedingt .aufloesend v _ => .am v
  | .bedingt .aufschiebend _ e => beiEintritt e
  | .genehmigungspflichtig g => beiEintritt g
  | .bedingtUndGenehmigt e g =>
    match e, g with
    | some e, some g => .am (if Datum.lt e g then g else e)
    | _, _ => .nochNicht
  | .schenkungAufDenTodesfall t =>
    match t with
    | some t => if Datum.lt t ⟨2008, 8, 1⟩ then .offen else .am t
    | none => .nochNicht
  | .erbanfall e =>
    match e with
    | some e => if Datum.lt e ⟨2014, 6, 1⟩ then .offen else .am e
    | none => .nochNicht
  | .vermaechtnis b =>
    match b with
    | some b => if Datum.lt b ⟨2014, 6, 1⟩ then .offen else .am b
    | none => .nochNicht

/-- Befund (VwGH 2000/16/0094): Eine auflösende Bedingung hindert die Entstehung nicht, gleich ob und wann sie eintritt. -/
theorem aufloesende_bedingung_hindert_nicht (v : Datum) (e : Option Datum) :
    entstehung (.bedingt .aufloesend v e) = .am v := rfl

/-- Befund (§ 8 Abs 4): Ohne Bestätigung des Verlassenschaftsgerichts keine Steuerschuld beim Vermächtnis; ohne rechtskräftige Einantwortung
    keine beim Erbanfall. -/
theorem vermaechtnis_ohne_bestaetigung :
    entstehung (.vermaechtnis none) = .nochNicht ∧ entstehung (.erbanfall none) = .nochNicht := by
  decide

/-- Befund (Lesart zu § 8 Abs 2): Sind beide nötig, zählt der spätere Tag, gleich ob zuerst die Bedingung eintritt oder die Genehmigung erteilt wird. -/
theorem bedingung_und_genehmigung_der_spaetere_tag :
    entstehung (.bedingtUndGenehmigt (some ⟨2026, 9, 1⟩) (some ⟨2026, 10, 1⟩)) = .am ⟨2026, 10, 1⟩ ∧
    entstehung (.bedingtUndGenehmigt (some ⟨2026, 10, 1⟩) (some ⟨2026, 9, 1⟩)) = .am ⟨2026, 10, 1⟩ := by
  decide

/-- Nicht-Leerheit mit Grenztagen: Kauf mit Genehmigung; Schenkung auf den Todesfall am 31. 7. und am 1. 8. 2008; Einantwortung am 31. 5. und am
    1. 6. 2014. -/
theorem grestg_entstehung_beispiele :
    entstehung (.genehmigungspflichtig (some ⟨2026, 11, 5⟩)) = .am ⟨2026, 11, 5⟩ ∧
    entstehung (.genehmigungspflichtig none) = .nochNicht ∧
    entstehung (.bedingt .aufschiebend ⟨2026, 3, 1⟩ (some ⟨2026, 9, 1⟩)) = .am ⟨2026, 9, 1⟩ ∧
    entstehung (.bedingtUndGenehmigt (some ⟨2026, 9, 1⟩) (some ⟨2026, 9, 1⟩)) = .am ⟨2026, 9, 1⟩ ∧
    entstehung (.bedingtUndGenehmigt (some ⟨2026, 9, 1⟩) none) = .nochNicht ∧
    entstehung (.schenkungAufDenTodesfall (some ⟨2008, 7, 31⟩)) = .offen ∧
    entstehung (.schenkungAufDenTodesfall (some ⟨2008, 8, 1⟩)) = .am ⟨2008, 8, 1⟩ ∧
    entstehung (.erbanfall (some ⟨2014, 5, 31⟩)) = .offen ∧
    entstehung (.erbanfall (some ⟨2014, 6, 1⟩)) = .am ⟨2014, 6, 1⟩ := by
  decide

/-- Grenztage beim Vermächtnis (31. Mai und 1. Juni 2014) und die Schenkung auf den Todesfall ohne Tod. -/
theorem entstehung_vermaechtnis_grenze :
    entstehung (.vermaechtnis (some ⟨2014, 5, 31⟩)) = .offen ∧ entstehung (.vermaechtnis (some ⟨2014, 6, 1⟩)) = .am ⟨2014, 6, 1⟩ ∧
    entstehung (.vermaechtnis (some ⟨2015, 1, 1⟩)) = .am ⟨2015, 1, 1⟩ ∧ entstehung (.schenkungAufDenTodesfall none) = .nochNicht := by
  decide

/-! ## Steuerschuldner (§ 9) -/

/-- Art des Erwerbs, soweit § 9 nach ihr unterscheidet. -/
inductive Erwerbsweg where
  | kraftGesetzes
  | vonTodesWegen
  | schenkungAufDenTodesfall
  | enteignung
  | zuschlagInDerZwangsversteigerung
  /-- Erwerb nach § 1 Abs 1 Z 4 (Kaufanbot). -/
  | kaufanbot
  /-- Erwerb nach § 1 Abs 3 (Gesellschafterwechsel, Anteilsvereinigung), mit dem Schuldner nach `Anteile.schuldner`. -/
  | anteile (z1 z2 : Bool)
  | sonstiger
  deriving DecidableEq, Repr

/-- Steuerschuldner als Rolle. -/
inductive Schuldner where
  | bisherigerEigentuemer
  | erwerber
  | annehmende
  | unmittelbareUebertraegerin
  | vereinigende
  | gesellschaft
  | beteiligte
  deriving DecidableEq, Repr

/-- Die Schuldner; `none`: die Regel galt am Tag der Entstehung noch nicht (§ 9 Z 2a erst für Steuerschulden nach dem 31. 12. 2023, § 18
    Abs 2u; § 9 Z 3 erst ab 1. 7. 2025) oder kein Vorgang nach § 1 Abs 3. Mehrere Schuldner sind Gesamtschuldner (§ 6 BAO, hier nicht gerechnet).
    @key 10004531/p9 -/
def schuldner (w : Erwerbsweg) (entstanden : Datum) : Option (List Schuldner) :=
  match w with
  | .kraftGesetzes => some [.bisherigerEigentuemer, .erwerber]
  | .vonTodesWegen => some [.erwerber]
  | .schenkungAufDenTodesfall => some [.erwerber]
  | .enteignung => some [.erwerber]
  | .zuschlagInDerZwangsversteigerung => some [.erwerber]
  | .kaufanbot => if Datum.lt entstanden ⟨2024, 1, 1⟩ then none else some [.annehmende, .unmittelbareUebertraegerin]
  | .anteile z1 z2 =>
    match Anteile.schuldner z1 z2 entstanden with
    | some .erwerberDerVereinigung => some [.vereinigende]
    | some .gesellschaft => some [.gesellschaft]
    | some .keinVorgang | none => none
  | .sonstiger => some [.beteiligte]

/-- Befund (§ 9 Z 3): Bei Anteilsvorgängen gilt der Schuldner aus `GrEStG/Anteile`, mit den Grenztagen 31. 12. 2025 / 1. 1. 2026. -/
theorem schuldner_bei_anteilen :
    schuldner (.anteile true false) ⟨2026, 1, 1⟩ = some [.gesellschaft] ∧ schuldner (.anteile false true) ⟨2026, 1, 1⟩ = some [.vereinigende] ∧
    schuldner (.anteile true true) ⟨2026, 1, 1⟩ = some [.vereinigende] ∧ schuldner (.anteile true true) ⟨2025, 12, 31⟩ = some [.gesellschaft] ∧
    schuldner (.anteile false false) ⟨2026, 1, 1⟩ = none ∧ schuldner (.anteile true true) ⟨2025, 6, 30⟩ = none := by
  decide

/-- Nicht-Leerheit (§ 9 Z 1, 2, 2a, 4): Kauf, Enteignung, Zuschlag, Schenkung auf den Todesfall, Kaufanbot am Grenztag. -/
theorem grestg_schuldner_beispiele :
    schuldner .sonstiger ⟨2026, 11, 5⟩ = some [.beteiligte] ∧
    schuldner .kraftGesetzes ⟨2026, 11, 5⟩ = some [.bisherigerEigentuemer, .erwerber] ∧
    schuldner .enteignung ⟨2026, 11, 5⟩ = some [.erwerber] ∧
    schuldner .zuschlagInDerZwangsversteigerung ⟨2026, 11, 5⟩ = some [.erwerber] ∧
    schuldner .vonTodesWegen ⟨2026, 11, 5⟩ = some [.erwerber] ∧
    schuldner .schenkungAufDenTodesfall ⟨2026, 11, 5⟩ = some [.erwerber] ∧
    schuldner .kaufanbot ⟨2023, 12, 31⟩ = none ∧
    schuldner .kaufanbot ⟨2024, 1, 1⟩ = some [.annehmende, .unmittelbareUebertraegerin] := by
  decide

end AustrianLawLean.GrEStG.Steuerschuld
