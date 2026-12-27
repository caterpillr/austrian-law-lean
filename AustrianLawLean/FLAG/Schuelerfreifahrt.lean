import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen

/-!
# Schülerfreifahrt (§§ 30f bis 30i FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 30f (`NOR40269650`), § 30g (`NOR40124758`), § 30h (`NOR40217815`), § 30i (`NOR12095404`). Der Eigenanteil gilt in dieser Höhe ab dem Schuljahr 2026/27 (§ 55 Abs 69 Z 3).

* **Eigenanteil:** 29,60 Euro je Schuljahr. Den übrigen Fahrpreis zahlt der Bund dem Verkehrsunternehmen, soweit es darüber einen Vertrag gibt.
* **Volljährige** brauchen dafür Familienbeihilfe. Minderjährige aus Österreich, dem EWR oder der Schweiz brauchen sie nach dem Text nicht.
* **Andere Staatsangehörige** brauchen in jedem Alter eine Bestätigung des Finanzamts, dass Familienbeihilfe bezogen wird.
* **Falsche Angaben?** Dann ist der Fahrpreis zu ersetzen. Bei Minderjährigen haftet der Erziehungsberechtigte.

Die Schulfahrtbeihilfe (Geld statt Freifahrt) rechnen `FLAG.Schulfahrtbeihilfe` und `FLAG.SchulfahrtKosten`, die Fahrten der Lehrlinge `FLAG.Lehrlingsfahrten`.

## Rechtsprechung

Gesucht in der Judikatur des VwGH (Norm `FamLAG 1967 §30f`: 6 Treffer, `§30h`: 2) und des VfGH (`FamilienlastenausgleichsG §30f`: 0).

* **VwGH 82/14/0050, 4. 5. 1982** (`ECLI:AT:VWGH:1982:1982140050.X01`): Im Formular stand der Familienwohnsitz statt der Zweitunterkunft am Schulort. Die Behörde darf den Fahrpreis zurückverlangen, wenn das Formular »objektiv unrichtig« ausgefüllt ist und »für den Vater des Minderjährigen Anspruch auf Schulfahrtbeihilfe besteht«. Das gilt für die Rechtslage von damals. Ob unwahre Angaben ohne Verschulden auch sonst genügen, sagt die Entscheidung nicht.
* **VwGH 2003/15/0134, 26. 1. 2006** (`ECLI:AT:VWGH:2006:2003150134.X02`): Für die Zeit vor dem 1. September 2002 schließt eine Zweitunterkunft am Schulort die Freifahrt vom Familienwohnsitz nicht aus. Der Grund war, dass es damals keine Beihilfe für Heimfahrten gab. Seit 1. September 2002 gibt es sie wieder; dafür sagt die Entscheidung nichts. Das Modell gibt deshalb `offen`.

## Zweifel

* **Kein Anspruch im strengen Sinn:** § 30f ermächtigt zu Verträgen und sagt, für wen der Bund zahlen darf. `voraussetzungen` prüft nur das. Ob auf der Strecke ein Vertrag besteht, ist die Eingabe `vertrag`.
* **Strafe bei der Freifahrt (§ 30h Abs 4):** Ob „vorsätzlich oder grob fahrlässig“ auch für den Schülerfreifahrausweis gilt oder nur für die Beihilfe, lässt der Satzbau offen. Bei leichter Fahrlässigkeit sagt das Modell deshalb `offen`.

* **Unwahre Angaben ohne Verschulden (§ 30h Abs 2):** Der Text verlangt für den Ersatz kein Verschulden, anders als für die Strafe. Das Modell folgt dem Text.

## Nicht modelliert

* @nicht-modelliert 10008220/p30f/abs1/satz2: Berechnung des Fahrpreisersatzes zwischen Bund und Verkehrsunternehmen.
* @nicht-modelliert 10008220/p30f/abs1/satz3: Umsatzsteuer beim Fahrpreisersatz.
* @nicht-modelliert 10008220/p30f/abs3/litb/satz1: Kostenersatz an Gemeinden und Schulerhalter.
* @nicht-modelliert 10008220/p30f/abs3/litb/satz2: Grenze dieses Kostenersatzes.
* @nicht-modelliert 10008220/p30f/abs5: Inhalt der Verträge mit den Verkehrsunternehmen.
* @nicht-modelliert 10008220/p30f/abs6/satz1: Pauschale an die Verkehrsverbünde.
* @nicht-modelliert 10008220/p30f/abs6/satz2: Höhe dieser Pauschale.
* @nicht-modelliert 10008220/p30f/abs6/satz3: Berechnung dieser Pauschale.
* @nicht-modelliert 10008220/p30f/abs6/satz5: Ermäßigung bei dieser Pauschale.
* @nicht-modelliert 10008220/p30f/abs7: Beauftragung des Finanzamts.
* @nicht-modelliert 10008220/p30g/abs1/satz2: Vordrucke für die Schulbestätigung.
* @nicht-modelliert 10008220/p30g/abs2: Kosten der Vordrucke.
* @nicht-modelliert 10008220/p30g/abs3: Verwaltungskosten des Fonds.
* @nicht-modelliert 10008220/p30h/abs2/satz4: Beschwerde an das Bundesfinanzgericht.
* @nicht-modelliert 10008220/p30h/abs2/satz5: Verweis auf die Bundesabgabenordnung.
* @nicht-modelliert 10008220/p30h/abs3: Weisung der Oberbehörde, wegen Unbilligkeit abzusehen.
* @nicht-modelliert 10008220/p30h/abs4/satz2: Auch der Versuch ist strafbar; nur hier genannt.
* @nicht-modelliert 10008220/p30i/abs1: Die Schulfahrtbeihilfe ist nicht pfändbar, siehe `EO.Forderungen289`.
* @nicht-modelliert 10008220/p30i/abs2: Befreiung von Stempelgebühren.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 30f bis 30i FLAG 1967: Schülerfreifahrt, Eigenanteil 29,60 Euro, Ersatz und Strafe bei falschen Angaben | `freifahrt_familienbeihilfe`, `freifahrt_ersatz`

namespace AustrianLawLean.FLAG.Schuelerfreifahrt

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Wer frei fährt (§§ 30f, 30g) -/

/-- Von wo aus zur Schule gefahren wird, bei Lehrlingen zum Betrieb. -/
inductive Strecke where
  /-- Von der Wohnung im Inland, von der aus regelmäßig gefahren wird. -/
  | wohnungInland
  /-- Vom Familienwohnsitz, obwohl es am Schulort oder beim Betrieb eine Zweitunterkunft gibt. -/
  | familienwohnsitzTrotzZweitunterkunft
  | wohnungAusland
  deriving DecidableEq, Repr

/-- § 30f Abs 2 und 4: Betrifft die Fahrt den Schulweg im Sinn des Gesetzes? -/
def Strecke.schulweg : Strecke → Wertung
  | .wohnungInland => ja
  | .familienwohnsitzTrotzZweitunterkunft => offen
  | .wohnungAusland => nein

/-- Angaben zur Freifahrt. -/
structure Lage where
  strecke : Strecke
  /-- Staatsbürgerschaft Österreichs, eines EWR-Staats oder der Schweiz. -/
  oesterreichEwrSchweiz : Bool
  familienbeihilfe : Bool
  /-- Schule nach § 30a Abs 1 lit a bis c mit Schulbestätigung (§ 30e Abs 3); ein bloßes Praktikum genügt nicht. -/
  schuleBestaetigt : Bool
  /-- Alter am Beginn des Schuljahres. -/
  alterSchuljahrBeginn : Nat
  /-- Seit Beginn des Schuljahres hatte die Person schon Geburtstag. -/
  seitherGeburtstag : Bool
  andereFahrtGratis : Bool
  eigenanteilBezahlt : Bool
  /-- Antrag des Erziehungsberechtigten. -/
  antrag : Bool
  /-- Im Gebiet gilt eine Pauschale mit dem Verkehrsverbund (§ 30f Abs 6). -/
  verbundPauschale : Bool
  deriving DecidableEq, Repr

/-- Ist die Person jetzt volljährig? Gerechnet aus dem Alter, damit beide Angaben zusammenpassen. -/
def Lage.volljaehrig (l : Lage) : Bool := decide (18 ≤ l.alterSchuljahrBeginn + if l.seitherGeburtstag then 1 else 0)

/-- § 30f Abs 2 und 4: Ist Familienbeihilfe nötig?
    * @key 10008220/p30f/abs2/satz1
    * @key 10008220/p30f/abs2/satz2
    * @key 10008220/p30f/abs4/satz3 -/
def beihilfeNoetig (volljaehrig oesterreichEwrSchweiz : Bool) : Bool := volljaehrig || !oesterreichEwrSchweiz

/-- § 30f Abs 2 Satz 3, Abs 6 Satz 4: Ist ein Antrag nötig?
    * @key 10008220/p30f/abs2/satz3
    * @key 10008220/p30f/abs6/satz4 -/
def antragNoetig (volljaehrig verbundPauschale : Bool) : Bool := !volljaehrig && !verbundPauschale

/-- § 30g Abs 1: Darf die Schule die Bestätigung für die Freifahrt ausstellen?
    * @key 10008220/p30g/abs1/satz1
    * @key 10008220/p30g/abs1/satz3 -/
def bestaetigungMoeglich (alterSchuljahrBeginn : Nat) : Bool := decide (alterSchuljahrBeginn < 24)

/-- §§ 30f, 30g: Sind die Voraussetzungen der Freifahrt erfüllt? `vertrag`: Für diese Strecke gibt es einen Vertrag des Bundes, auch mit einem eigenen Schulbus, wenn kein öffentliches Verkehrsmittel passt.
    * @key 10008220/p30f/abs1/satz1
    * @key 10008220/p30f/abs3/satz1
    * @key 10008220/p30f/abs3/lita
    * @key 10008220/p30f/abs4/satz1
    * @key 10008220/p30f/abs4/satz2 -/
def voraussetzungen (l : Lage) (vertrag : Wertung) : Wertung :=
  und (ofBool (l.schuleBestaetigt && bestaetigungMoeglich l.alterSchuljahrBeginn && l.eigenanteilBezahlt && !l.andereFahrtGratis &&
      (l.familienbeihilfe || !beihilfeNoetig l.volljaehrig l.oesterreichEwrSchweiz) && (l.antrag || !antragNoetig l.volljaehrig l.verbundPauschale)))
    (und l.strecke.schulweg vertrag)

/-- Eigenanteil in Cent je Schuljahr, ab dem Schuljahr 2026/27. -/
def eigenanteilCent : Nat := 2960

/-! ### Rückzahlung und Ersatz (§ 30h) -/

/-- Wie es zur Freifahrt ohne Anspruch kam. -/
inductive Anlass where
  /-- Unwahre Angaben. Ein Verschulden verlangt § 30h Abs 2 nicht; zu VwGH 82/14/0050 siehe „Rechtsprechung“. -/
  | unwahreAngaben
  /-- Weiter gefahren, obwohl die Voraussetzungen weggefallen sind. -/
  | weiterGefahren
  /-- Das Amt oder das Unternehmen hat sich geirrt, die Angaben waren richtig. -/
  | fremderIrrtum
  deriving DecidableEq, Repr

/-- § 30h Abs 2 Satz 1: Muss der Schüler den Fahrpreis ersetzen?
    * @key 10008220/p30h/abs2/satz1 -/
def Anlass.ersatzpflicht : Anlass → Bool
  | .unwahreAngaben | .weiterGefahren => true
  | .fremderIrrtum => false

/-- § 30h Abs 2 Satz 2: Haftet auch der Erziehungsberechtigte?
    * @key 10008220/p30h/abs2/satz2 -/
def erziehungsberechtigterHaftet (a : Anlass) (minderjaehrig : Bool) : Bool := a.ersatzpflicht && minderjaehrig

/-- § 30h Abs 2 Satz 3: Darf das Finanzamt auf den Ersatz ganz oder teilweise verzichten? Es muss nicht.
    * @key 10008220/p30h/abs2/satz3 -/
def verzichtMoeglich (ersatzCent : Nat) : Bool := decide (ersatzCent ≤ 10000)

/-- § 30h Abs 1: Zurückzuzahlende Schulfahrtbeihilfe in Cent. Auf ein Verschulden kommt es nicht an.
    * @key 10008220/p30h/abs1 -/
def rueckzahlungCent (bezogen zustehend : Nat) : Nat := bezogen - zustehend

/-! ### Strafe (§ 30h Abs 4) -/

/-- Wie vorwerfbar es war. -/
inductive Verschulden where
  | keines | leichtFahrlaessig | grobFahrlaessig | vorsatz
  deriving DecidableEq, Repr

/-- Was zu Unrecht erlangt wurde. -/
inductive Vorteil where
  | beihilfe
  | freifahrt (anlass : Anlass)
  deriving DecidableEq, Repr

/-- § 30h Abs 4: Ist es eine Verwaltungsübertretung? `strengerStrafbar`: Eine andere Vorschrift droht eine strengere Strafe an.
    * @key 10008220/p30h/abs4/satz1 -/
def strafbar (w : Vorteil) (v : Verschulden) (strengerStrafbar : Wertung) : Wertung :=
  und (nicht strengerStrafbar) <| match w, v with
    | .freifahrt .fremderIrrtum, _ | _, .keines => nein
    | _, .grobFahrlaessig | _, .vorsatz => ja
    | .beihilfe, .leichtFahrlaessig => nein
    | .freifahrt _, .leichtFahrlaessig => offen

/-- Höchste Geldstrafe in Euro. -/
def hoechststrafeEuro : Nat := 360

/-- § 30h Abs 4 Satz 3: Ist die Verfolgung verjährt, wenn die Behörde erst an diesem Tag damit beginnt? Die Frist dauert zwei Jahre. `tatEnde`: Tag, an dem das strafbare Verhalten aufhörte (§ 31 VStG). Am letzten Tag ist die Verfolgung noch rechtzeitig.
    * @key 10008220/p30h/abs4/satz3 -/
def verfolgungVerjaehrt (k : AVG.Fristen.Kalender) (tatEnde ersteVerfolgung : Datum) : Bool :=
  decide (AVG.Fristen.fristEndeMonate k tatEnde 24 < ersteVerfolgung.toTag)

/-! ### Sätze -/

/-- Eine 15-jährige Schülerin aus Österreich mit Antrag und bezahltem Eigenanteil. -/
def muster : Lage := ⟨.wohnungInland, true, false, true, 15, false, false, true, true, false⟩

/-- Befund: Minderjährige aus Österreich, dem EWR und der Schweiz fahren auch ohne Familienbeihilfe frei. Volljährige und andere Staatsangehörige brauchen sie. -/
theorem freifahrt_familienbeihilfe :
    voraussetzungen muster ja = ja ∧ voraussetzungen { muster with alterSchuljahrBeginn := 18 } ja = nein ∧
    voraussetzungen { muster with alterSchuljahrBeginn := 18, familienbeihilfe := true } ja = ja ∧ voraussetzungen { muster with alterSchuljahrBeginn := 17 } ja = ja ∧
    voraussetzungen { muster with alterSchuljahrBeginn := 17, seitherGeburtstag := true } ja = nein ∧ voraussetzungen { muster with alterSchuljahrBeginn := 16, seitherGeburtstag := true } ja = ja ∧
    voraussetzungen { muster with oesterreichEwrSchweiz := false } ja = nein ∧
    voraussetzungen { muster with oesterreichEwrSchweiz := false, familienbeihilfe := true } ja = ja := by
  decide

/-- Ohne Eigenanteil, ohne Schulbestätigung oder bei einer anderen Gratisfahrt gibt es keine Freifahrt. Ohne Vertrag für die Strecke auch nicht. -/
theorem freifahrt_voraussetzungen :
    voraussetzungen { muster with eigenanteilBezahlt := false } ja = nein ∧ voraussetzungen { muster with schuleBestaetigt := false } ja = nein ∧
    voraussetzungen { muster with andereFahrtGratis := true } ja = nein ∧ voraussetzungen muster nein = nein ∧ voraussetzungen muster offen = offen ∧
    voraussetzungen { muster with strecke := .wohnungAusland } ja = nein := by
  decide

/-- Den Antrag stellen die Eltern nur bei Minderjährigen und nur, wo es keine Pauschale mit dem Verkehrsverbund gibt. -/
theorem freifahrt_antrag :
    voraussetzungen { muster with antrag := false } ja = nein ∧ voraussetzungen { muster with antrag := false, verbundPauschale := true } ja = ja ∧
    voraussetzungen { muster with alterSchuljahrBeginn := 18, familienbeihilfe := true, antrag := false } ja = ja := by
  decide

/-- Wer am Beginn des Schuljahres schon 24 ist, bekommt keine Bestätigung mehr. -/
theorem freifahrt_alter :
    voraussetzungen { muster with familienbeihilfe := true, alterSchuljahrBeginn := 23, seitherGeburtstag := true } ja = ja ∧
    voraussetzungen { muster with familienbeihilfe := true, alterSchuljahrBeginn := 24 } ja = nein := by
  decide

/-- Befund: Ob man mit Zweitunterkunft am Schulort vom Familienwohnsitz aus frei fährt, ist seit 2002 nicht entschieden. -/
theorem freifahrt_zweitunterkunft_offen : voraussetzungen { muster with strecke := .familienwohnsitzTrotzZweitunterkunft } ja = offen := by
  decide

/-- Den Fahrpreis ersetzt, wer falsche Angaben macht oder nach dem Wegfall weiterfährt. Eltern haften nur bei Minderjährigen. -/
theorem freifahrt_ersatz :
    [Anlass.unwahreAngaben, .weiterGefahren, .fremderIrrtum].map (·.ersatzpflicht) = [true, true, false] ∧ erziehungsberechtigterHaftet .unwahreAngaben true = true ∧
    erziehungsberechtigterHaftet .unwahreAngaben false = false ∧ erziehungsberechtigterHaftet .fremderIrrtum true = false ∧
    verzichtMoeglich 10000 = true ∧ verzichtMoeglich 10001 = false := by
  decide

/-- Zu viel bezogene Schulfahrtbeihilfe ist zurückzuzahlen. -/
theorem schulfahrt_rueckzahlung : rueckzahlungCent 30000 24000 = 6000 ∧ rueckzahlungCent 24000 30000 = 0 := by decide

/-- Befund: Bei der Beihilfe ist leichte Fahrlässigkeit nicht strafbar, bei der Freifahrt ist das offen. -/
theorem freifahrt_strafe :
    strafbar .beihilfe .leichtFahrlaessig nein = nein ∧ strafbar .beihilfe .grobFahrlaessig nein = ja ∧ strafbar .beihilfe .vorsatz nein = ja ∧
    strafbar .beihilfe .vorsatz ja = nein ∧ strafbar .beihilfe .keines nein = nein ∧ strafbar (.freifahrt .unwahreAngaben) .leichtFahrlaessig nein = offen ∧
    strafbar (.freifahrt .weiterGefahren) .vorsatz nein = ja ∧ strafbar (.freifahrt .unwahreAngaben) .keines nein = nein ∧
    strafbar (.freifahrt .fremderIrrtum) .vorsatz nein = nein ∧ hoechststrafeEuro = 360 ∧ eigenanteilCent = 2960 := by
  decide

/-- Nach zwei Jahren ist die Verfolgung verjährt. Am letzten Tag geht sie noch. Fällt er auf einen Samstag, zählt der Montag. -/
theorem freifahrt_strafe_verjaehrt :
    verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 5⟩ ⟨2026, 3, 5⟩ = false ∧ verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 5⟩ ⟨2026, 3, 6⟩ = true ∧
    verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 7⟩ ⟨2026, 3, 9⟩ = false ∧ verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 7⟩ ⟨2026, 3, 10⟩ = true := by
  decide +kernel

end AustrianLawLean.FLAG.Schuelerfreifahrt
