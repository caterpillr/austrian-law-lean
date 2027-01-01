import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MarkSchG.Durchsetzung

/-!
# Urheberrecht: Urteilsveröffentlichung, einstweilige Verfügung, Verjährung (§§ 85, 87c, 90 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 85 (`NOR12024492`), § 87c (`NOR40078177`),
§ 90 (`NOR12024498`).

Zitate:
* **§ 85 Abs 2 Satz 3 UrhG:** „Dieser Antrag ist spätestens vier Wochen nach Rechtskraft des Urteils zu stellen.“
* **§ 87c Abs 3 UrhG:** „Zur Sicherung von Unterlassungs- und Beseitigungsansprüchen können einstweilige Verfügungen erlassen werden, auch wenn die im § 381 der
  Exekutionsordnung bezeichneten Voraussetzungen nicht zutreffen.“
* **§ 90 Abs 1 UrhG:** „Die Verjährung der Ansprüche auf angemessenes Entgelt, angemessene Vergütung, Herausgabe des Gewinnes und Auskunft richtet sich nach den
  Vorschriften für Entschädigungsklagen.“
* **§ 90 Abs 2 UrhG:** „Die Ansprüche der einzelnen Anspruchsberechtigten oder Gruppen von Anspruchsberechtigten gegen die Verwertungsgesellschaft verjähren ohne
  Rücksicht auf die Kenntnis des Anspruchsberechtigten von den die Zahlungspflicht der Verwertungsgesellschaft begründenden Tatsachen in drei Jahren ab diesem
  Zeitpunkt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 85 seit 1. Juli 1982, § 87c seit 22. Juni 2006, § 90 seit 1. Jänner 1990. Gerechnet ist die heutige Fassung. Die Verjährungsfristen kommen aus § 1489 ABGB
(`ABGB.VerjaehrungSchadenersatz`), die Verlängerung auf dreißig Jahre bei Straftaten aus `MarkSchG.Durchsetzung.fristNach1489`; im Urheberrecht hat diese
Verlängerung nur die gewerbsmäßige Tat (§ 91 Abs 2a, bis zwei Jahre Freiheitsstrafe), nicht die einfache (bis sechs Monate).

## Rechtsprechung

Abfragen `ris.py judikatur "UrhG §85" --gericht Justiz` (24 Rechtssätze, alle geholt), `§87c` (4), `§90` (2).
* **RS0077300 (OGH 4Ob112/92 u. a.):** Auch wenn dem Begehren stattgegeben wird, ist das berechtigte Interesse an der Veröffentlichung in jedem Fall eigens zu
  prüfen.
* **RS0132190 (OGH 4Ob107/18s, 4Ob196/18d):** »An der bloßen Information der Öffentlichkeit über die Widerrechtlichkeit der Veröffentlichung eines Bildnisses
  besteht kein berechtigtes Interesse.« Das ist Eingabe.
* **RS0107002 (OGH):** »Für Vergütungsansprüche nach dem Urheberrechtsgesetz beginnt die Verjährungsfrist in dem Zeitpunkt zu laufen, in dem dem Berechtigten
  bekannt ist, dass und von wem er eine Vergütung zu fordern hat.«
* **RS0005170 (OGH):** Einstweilige Verfügungen zur Sicherung von Unterlassungsansprüchen nach dem UWG auch ohne die Voraussetzungen des § 381 EO.

## Spannungen

**Wortlaut**
* § 90 Abs 1 nennt Entgelt, Vergütung, Gewinn und Auskunft, nicht Schadenersatz (der ohnehin eine Entschädigungsklage ist), Unterlassung oder Beseitigung. Für
  Unterlassung sagt das Gesetz nichts. Für die Beseitigung hat § 82 Abs 6 eine eigene Regel.
* § 90 Abs 1 nennt Entgelt; ob die dreißig Jahre bei einer Straftat auch für Entgelt, Gewinn und Auskunft gelten, ist offen.

### § 90 Abs 1 mit § 1489 ABGB: andauernde Nutzung
**Art:** Analogie.
**Wortlaut:** § 90 Abs 1 verweist auf die Vorschriften für Entschädigungsklagen.
**Rechtsprechung:** RS0034536 zu § 1489 ABGB: Bei fortgesetzter Schädigung beginnt für jede weitere Schädigung eine neue Verjährung, sobald sie dem Geschädigten bekannt
wird; RS0034365 zählt dazu das Aufrechterhalten eines rechtswidrigen Zustands und wiederholte Handlungen. Eine Entscheidung dazu zum UrhG ist nicht gefunden.
**Modell:** `klageWegenNutzungen` wendet das an (Lesart): Ältere Nutzungen können verjährt sein, jüngere nicht.

**Annahmen:** Ob die Klage gehörig fortgesetzt ist, ob gehemmt oder unterbrochen wurde, wann Kenntnis vorlag und ob jemand gewerbsmäßig handelte, sind Eingaben. Fristende
nach § 902 Abs 2 mit § 903 ABGB und Art 5 EuFrÜb; die vier Wochen des § 85 nach §§ 125, 126 ZPO.

## Nicht modelliert

* Die COVID-Hemmung von Klagefristen 2020 (2. COVID-19-Justiz-Begleitgesetz): wer sich darauf beruft, setzt die Eingabe zur Hemmung; dann wird aus `nein` ein `offen`.
* Die Verjährung des Unterlassungs- und Beseitigungsanspruchs: § 90 Abs 1 nennt sie nicht; das Modell sagt dazu nichts.
* @nicht-modelliert 10001848/p85/abs1/satz2: Art der Veröffentlichung wird im Urteil bestimmt.
* @nicht-modelliert 10001848/p85/abs2/satz1: Umfang der Veröffentlichung (Urteilsspruch), Inhalt des Urteils.
* @nicht-modelliert 10001848/p85/abs2/satz2: Abweichender Inhalt auf Antrag, Ermessen; die Frist dafür rechnet `inhaltsantragRechtzeitig`.
* @nicht-modelliert 10001848/p85/abs2/satz4: Bei einem Antrag nach Schluss der Verhandlung entscheidet das Erstgericht mit Beschluss; Zuständigkeit und Form.
* @nicht-modelliert 10001848/p85/abs4: Pflicht des Medienunternehmers ohne rechenbare Dauer („ohne unnötigen Aufschub“).
* Wer eine Verfügung beantragt, Bescheinigung des Anspruchs (§ 389 EO) und Sicherheitsleistung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85, 87c, 90 UrhG, OGH RS0077300, RS0132190, RS0107002 | `urteilsveroeffentlichung_beispiele`, `verfuegung_beispiele`, `verjaehrung_beispiele`, `andauernde_nutzung`, `verwertungsgesellschaft_frist`

namespace AustrianLawLean.UrhG.Durchsetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool ja nein offen)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)
open AustrianLawLean.ABGB.VerjaehrungSchadenersatz (Fall klageRechtzeitig)

/-- Worauf geklagt wird. -/
inductive Klageart where
  | unterlassung
  | beseitigung
  /-- Feststellung eines Ausschließungsrechts oder der Urheberschaft (§ 19). -/
  | feststellung
  | andere
  deriving DecidableEq, Repr

/-- Ist die Klageart eine des § 85 Abs 1? -/
def Klageart.erfasst : Klageart → Bool
  | .andere => false
  | _ => true

/-- § 85 Abs 1 Satz 1: Befugnis, das Urteil auf Kosten des Gegners zu veröffentlichen: Klageart, Obsiegen, Antrag und berechtigtes Interesse.
    @key 10001848/p85/abs1/satz1 -/
def urteilsveroeffentlichung (k : Klageart) (obsiegt antrag : Bool) (berechtigtesInteresse : Wertung) : Anspruchsfolge :=
  folgtWenn (und (ofBool (k.erfasst && obsiegt && antrag)) berechtigtesInteresse)

/-- § 85 Abs 2 Satz 3: Der Antrag auf abweichenden oder ergänzenden Inhalt ist binnen vier Wochen nach Rechtskraft zu stellen. Dieselbe Frist wie im Markenschutz
    (§ 149 Abs 2 PatG).
    @key 10001848/p85/abs2/satz3 -/
def inhaltsantragRechtzeitig (rechtskraft antrag : Datum) : Wertung :=
  AustrianLawLean.MarkSchG.Ansprueche.inhaltsantragRechtzeitig rechtskraft antrag

/-- § 85 Abs 3: Auf Antrag setzt das Erstgericht die Kosten der Veröffentlichung fest und trägt den Ersatz dem Gegner auf. Das setzt die zugesprochene Befugnis voraus
    (`befugnis`: Ergebnis von `urteilsveroeffentlichung`).
    @key 10001848/p85/abs3 -/
def kostenersatzFestsetzen (befugnis : Anspruchsfolge) (antrag : Bool) : Anspruchsfolge :=
  match befugnis with
  | .besteht => folgtWenn (ofBool antrag)
  | a => a

/-- Der gesicherte Anspruch nach § 87c (dieselben wie im Markenschutz; Auskunft und Rechnungslegung nennt § 87c nicht). -/
abbrev Gesichert := AustrianLawLean.MarkSchG.Durchsetzung.Gesichert

/-- § 87c Abs 1 bis 3: Einstweilige Verfügung bei bescheinigtem Anspruch (`anspruchBescheinigt`, § 389 EO): Unterlassung und Beseitigung ohne die Voraussetzungen des
    § 381 EO; Geld nur bei gewerbsmäßiger Verletzung und wahrscheinlich gefährdeter Erfüllung (sonst sagt Abs 2 nichts, § 379 EO bleibt).
    @key 10001848/p87c/abs1
    @key 10001848/p87c/abs2
    @key 10001848/p87c/abs3 -/
def verfuegung (a : Gesichert) (anspruchBescheinigt gewerbsmaessig gefaehrdungWahrscheinlich : Wertung) : Anspruchsfolge :=
  match anspruchBescheinigt, AustrianLawLean.MarkSchG.Durchsetzung.gefahrenvoraussetzungNach56 a gewerbsmaessig gefaehrdungWahrscheinlich with
  | .nein, _ => .nichtAusDieser
  | .ja, x => x
  | .offen, .besteht => .offen
  | .offen, x => x

/-- § 87c Abs 4: Ohne Anhörung des Gegners, auf Antrag, bei wahrscheinlich nicht wiedergutzumachendem Schaden oder Gefahr der Beweisvernichtung.
    `verfuegung`: Ergebnis der Prüfung der Verfügung selbst.
    @key 10001848/p87c/abs4 -/
def ohneAnhoerung (verfuegung : Anspruchsfolge) (antrag : Bool) (unersetzlicherSchadenWahrscheinlich beweisvernichtungGefahr : Wertung) : Anspruchsfolge :=
  match verfuegung with
  | .besteht => AustrianLawLean.MarkSchG.Durchsetzung.ohneAnhoerung antrag unersetzlicherSchadenWahrscheinlich beweisvernichtungGefahr
  | a => a

/-- Welcher Anspruch verjährt. -/
inductive Anspruch90 where
  | entgelt
  | verguetung
  | gewinn
  | auskunft
  | schadenersatz
  deriving DecidableEq, Repr

/-- § 90 Abs 1: Verjährungsart nach den Vorschriften für Entschädigungsklagen; Vergütung wie Entgelt, Auskunft wie Rechnungslegung. -/
def Anspruch90.alsGeld : Anspruch90 → AustrianLawLean.MarkSchG.Durchsetzung.Geldanspruch
  | .entgelt | .verguetung => .entgelt
  | .gewinn => .gewinn
  | .auskunft => .rechnungslegung
  | .schadenersatz => .schadenersatz

/-- § 90 Abs 1 mit § 1489 ABGB: Ist die Klage am Tag `klage` rechtzeitig? `f.vorsatzstraftat` darf nur bei gewerbsmäßiger Tat (§ 91 Abs 2a) `true` sein.
    `hemmungOderAnerkenntnis`: dann wird aus einem `nein` ein `offen`.
    @key 10001848/p90/abs1 -/
def klageNach90Rechtzeitig (f : Fall) (a : Anspruch90) (t : AustrianLawLean.MarkSchG.Durchsetzung.Taeterschaft) (hemmungOderAnerkenntnis : Bool) (klage : Datum) :
    Wertung :=
  AustrianLawLean.MarkSchG.Durchsetzung.fristNach1489 f a.alsGeld t hemmungOderAnerkenntnis klage

/-- Wie lange die Nutzung nach der ersten andauerte. -/
inductive Nutzungsende where
  /-- Die letzte Nutzung war an diesem Tag (bei einer einmaligen: der Tag der ersten). -/
  | beendet (tag : Datum)
  /-- Die Nutzung dauert am Tag der Klage noch an. -/
  | dauertAn
  deriving DecidableEq, Repr

/-- Welche Nutzungen noch rechtzeitig eingeklagt werden. -/
inductive Verjaehrungslage where
  | alleRechtzeitig
  | alleVerjaehrt
  /-- Die älteren Nutzungen sind verjährt, die jüngeren nicht. -/
  | nurJuengere
  | offen
  deriving DecidableEq, Repr

/-- § 90 Abs 1 mit § 1489 ABGB und RS0034536: Lage bei mehreren oder andauernden Nutzungen. `f` beschreibt die erste Nutzung und die Kenntnis davon; spätere Nutzungen
    werden am Tag ihrer Vornahme bekannt (Lesart). Ist schon die erste rechtzeitig, sind es alle; ist sie verjährt, entscheidet die letzte. -/
def klageWegenNutzungen (f : Fall) (a : Anspruch90) (t : AustrianLawLean.MarkSchG.Durchsetzung.Taeterschaft) (hemmungOderAnerkenntnis : Bool)
    (ende : Nutzungsende) (klage : Datum) : Verjaehrungslage :=
  let letzte : Datum := match ende with | .beendet e => e | .dauertAn => klage
  if letzte.lt f.handlung then .offen else
  match klageNach90Rechtzeitig f a t hemmungOderAnerkenntnis klage with
  | .ja => .alleRechtzeitig
  | .offen => .offen
  | .nein =>
    let spaet : Fall := { f with handlung := letzte, schadenseintritt := letzte, schaden := { tatsaechlich := some letzte },
                                 schaediger := { tatsaechlich := some letzte }, ursache := { tatsaechlich := some letzte } }
    match klageNach90Rechtzeitig spaet a t hemmungOderAnerkenntnis klage with
    | .ja => .nurJuengere
    | .nein => .alleVerjaehrt
    | .offen => .offen

/-- § 90 Abs 2: Ansprüche gegen die Verwertungsgesellschaft verjähren ohne Rücksicht auf die Kenntnis in drei Jahren ab den Tatsachen, die die Zahlungspflicht begründen.
    Ohne Hemmung oder Unterbrechung; mit behaupteter wird ein `nein` zu `offen`.
    @key 10001848/p90/abs2 -/
def klageGegenVerwertungsgesellschaft (tatsachen klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  let e := AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht.ende (argKalender .offen) (tatsachen.plusJahre 3).toTag
  AustrianLawLean.Grundlagen.MaterielleFrist.neinWirdOffen (e.rechtzeitig klage.toTag) hemmungBehauptet

/-! ## Sätze -/

theorem urteilsveroeffentlichung_beispiele :
    urteilsveroeffentlichung .unterlassung true true ja = .besteht ∧ urteilsveroeffentlichung .beseitigung true true ja = .besteht ∧
    urteilsveroeffentlichung .feststellung true true ja = .besteht ∧ urteilsveroeffentlichung .andere true true ja = .nichtAusDieser ∧
    urteilsveroeffentlichung .unterlassung false true ja = .nichtAusDieser ∧ urteilsveroeffentlichung .unterlassung true false ja = .nichtAusDieser ∧
    urteilsveroeffentlichung .unterlassung true true nein = .nichtAusDieser ∧ urteilsveroeffentlichung .unterlassung true true offen = .offen ∧
    kostenersatzFestsetzen .besteht true = .besteht ∧
    kostenersatzFestsetzen .nichtAusDieser true = .nichtAusDieser ∧ kostenersatzFestsetzen .besteht false = .nichtAusDieser ∧
    kostenersatzFestsetzen .offen true = .offen := by decide

/-- Rechtskraft am 1. März 2027 (Montag): Antrag bis 29. März (Ostermontag, daher noch 30. März). -/
theorem inhaltsantrag_frist :
    inhaltsantragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = ja ∧ inhaltsantragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = ja ∧
    inhaltsantragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = nein := by decide +kernel

theorem verfuegung_beispiele :
    verfuegung .unterlassung ja nein nein = .besteht ∧ verfuegung .beseitigung ja nein nein = .besteht ∧ verfuegung .entgelt ja ja ja = .besteht ∧
    verfuegung .entgelt ja nein ja = .nichtAusDieser ∧ verfuegung .schadenersatz ja ja nein = .nichtAusDieser ∧ verfuegung .gewinn ja ja offen = .offen ∧
    verfuegung .unterlassung nein nein nein = .nichtAusDieser ∧ verfuegung .unterlassung offen nein nein = .offen ∧
    verfuegung .entgelt offen nein ja = .nichtAusDieser ∧
    ohneAnhoerung .besteht true ja nein = .besteht ∧ ohneAnhoerung .besteht true nein ja = .besteht ∧ ohneAnhoerung .besteht false ja ja = .nichtAusDieser ∧
    ohneAnhoerung .besteht true nein nein = .nichtAusDieser ∧ ohneAnhoerung .nichtAusDieser true ja ja = .nichtAusDieser := by decide

/-- Foto am 5. März 2026 unbefugt verwendet, an diesem Tag bekannt: Geld bis 5. März 2029. -/
def fotofall : Fall :=
  { handlung := ⟨2026, 3, 5⟩, schadenseintritt := ⟨2026, 3, 5⟩, schaden := { tatsaechlich := some ⟨2026, 3, 5⟩ },
    schaediger := { tatsaechlich := some ⟨2026, 3, 5⟩ }, ursache := { tatsaechlich := some ⟨2026, 3, 5⟩ }, geburt := .volljaehrig, hindernis := .keines }

theorem verjaehrung_beispiele :
    klageNach90Rechtzeitig fotofall .entgelt .selbst false ⟨2029, 3, 5⟩ = ja ∧ klageNach90Rechtzeitig fotofall .entgelt .selbst false ⟨2029, 3, 6⟩ = nein ∧
    klageNach90Rechtzeitig fotofall .gewinn .selbst false ⟨2029, 3, 6⟩ = nein ∧ klageNach90Rechtzeitig fotofall .auskunft .selbst false ⟨2029, 3, 6⟩ = nein ∧
    klageNach90Rechtzeitig fotofall .verguetung .selbst false ⟨2029, 3, 6⟩ = nein ∧ klageNach90Rechtzeitig fotofall .schadenersatz .selbst true ⟨2029, 3, 6⟩ = offen ∧
    klageNach90Rechtzeitig { fotofall with vorsatzstraftat := true } .schadenersatz .selbst false ⟨2029, 3, 6⟩ = ja ∧
    klageNach90Rechtzeitig { fotofall with vorsatzstraftat := true } .entgelt .selbst false ⟨2029, 3, 6⟩ = offen := by
  decide +kernel

/-- Foto seit 5. März 2026 online, Klage am 5. März 2030. -/
theorem andauernde_nutzung :
    klageWegenNutzungen fotofall .entgelt .selbst false .dauertAn ⟨2030, 3, 5⟩ = .nurJuengere ∧
    klageWegenNutzungen fotofall .entgelt .selbst false (.beendet ⟨2026, 3, 5⟩) ⟨2030, 3, 5⟩ = .alleVerjaehrt ∧
    klageWegenNutzungen fotofall .entgelt .selbst false (.beendet ⟨2027, 3, 5⟩) ⟨2030, 3, 5⟩ = .nurJuengere ∧
    klageWegenNutzungen fotofall .entgelt .selbst false (.beendet ⟨2027, 3, 4⟩) ⟨2030, 3, 5⟩ = .alleVerjaehrt ∧
    klageWegenNutzungen fotofall .entgelt .selbst false .dauertAn ⟨2029, 3, 5⟩ = .alleRechtzeitig ∧
    klageWegenNutzungen fotofall .entgelt .selbst true .dauertAn ⟨2030, 3, 5⟩ = .offen ∧
    klageWegenNutzungen fotofall .entgelt .selbst false (.beendet ⟨2026, 3, 4⟩) ⟨2029, 3, 5⟩ = .offen := by
  decide +kernel

theorem verwertungsgesellschaft_frist :
    klageGegenVerwertungsgesellschaft ⟨2026, 3, 5⟩ ⟨2029, 3, 5⟩ false = ja ∧ klageGegenVerwertungsgesellschaft ⟨2026, 3, 5⟩ ⟨2029, 3, 6⟩ false = nein ∧
    klageGegenVerwertungsgesellschaft ⟨2026, 3, 5⟩ ⟨2029, 3, 6⟩ true = offen ∧ klageGegenVerwertungsgesellschaft ⟨2026, 3, 5⟩ ⟨2029, 3, 5⟩ true = ja ∧
    klageGegenVerwertungsgesellschaft ⟨2022, 4, 18⟩ ⟨2025, 4, 22⟩ false = offen := by
  decide +kernel

end AustrianLawLean.UrhG.Durchsetzung
