import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinnützigkeit: wirtschaftliche Geschäftsbetriebe, Vereinsfest, Krankenanstalt (§§ 45 bis 47 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 45 (`NOR40185993`), § 45a (`NOR40258389`, seit 1. Jänner 2024; bis
31. Dezember 2023 `NOR40018887` mit 40 000 Euro), § 46 (`NOR12043818`), § 47 (`NOR12043819`), Gesetzesnummer `10003940`. § 45 Abs 1a gilt für
Veranstaltungen ab 1. Jänner 2016 (§ 323 Abs 48).

Zitate:
* **§ 45 Abs 1 Satz 1:** „Unterhält eine Körperschaft, die die Voraussetzungen einer Begünstigung auf abgabenrechtlichem Gebiet im übrigen
  erfüllt, einen wirtschaftlichen Geschäftsbetrieb (§ 31), so ist sie nur hinsichtlich dieses Betriebes abgabepflichtig, wenn er sich als Mittel
  zur Erreichung der gemeinnützigen, mildtätigen oder kirchlichen Zwecke darstellt.“
* **§ 45 Abs 1 Satz 2:** „Diese Voraussetzung ist gegeben, wenn durch den wirtschaftlichen Geschäftsbetrieb eine Abweichung von den im Gesetz,
  in der Satzung, im Stiftungsbrief oder in der sonstigen Rechtsgrundlage der Körperschaft festgelegten Zwecken nicht eintritt und die durch den
  wirtschaftlichen Geschäftsbetrieb erzielten Überschüsse der Körperschaft zur Förderung ihrer gemeinnützigen, mildtätigen oder kirchlichen
  Zwecke dienen.“
* **§ 45 Abs 1a Satz 2:** „Dies ist dann der Fall, wenn die Organisation und Durchführung der geselligen Veranstaltung im Wesentlichen durch die
  Mitglieder der Körperschaft (Körperschaften) oder deren Angehörige erfolgt.“
* **§ 45 Abs 1a Satz 3:** „Eine Mitarbeit fremder Dritter ist allerdings nur dann unschädlich, wenn diese ebenfalls unentgeltlich erfolgt.“
* **§ 45 Abs 1a Satz 4:** „Auftritte von Musik- oder anderen Künstlergruppen sind dann unschädlich, wenn diese für Unterhaltungsdarbietungen
  höchstens 1 000 Euro pro Stunde erhalten.“
* **§ 45 Abs 1a Satz 5:** „Wird die Verpflegung (Abgabe von Speisen und Getränken) einem Unternehmer zur Gänze oder zum Teil übertragen, stellt
  dies keinen Bestandteil der geselligen Veranstaltung dar.“
* **§ 45 Abs 1a Satz 6:** „Solche Veranstaltungen dürfen insgesamt eine Dauer von 72 Stunden im Jahr nicht überschreiten.“
* **§ 45 Abs 2 lit b:** „Die genannten Zwecke dürfen nicht anders als durch den wirtschaftlichen Geschäftsbetrieb erreichbar sein.“
* **§ 45a Satz 1 (Anfang):** „Übersteigen Umsätze gemäß § 1 Abs. 1 Z 1 und 2 des Umsatzsteuergesetzes 1994, die von einer Körperschaft im
  Rahmen von land- und forstwirtschaftlichen Betrieben, Gewerbebetrieben und wirtschaftlichen Geschäftsbetrieben gemäß § 45 Abs. 3 ausgeführt
  werden, im Veranlagungszeitraum insgesamt nicht den Betrag von 100 000 Euro,“
* **§ 46 Satz 2:** „Die Anstalt ist gleich einem unentbehrlichen Hilfsbetrieb gemäß § 45 Abs. 2 abgabefrei, wenn es sich um eine im Sinn des
  jeweils geltenden Krankenanstaltengesetzes gemeinnützig betriebene Krankenanstalt handelt.“
* **§ 47:** „Die Betätigung einer Körperschaft für Zwecke der Verwaltung ihres Vermögens (§ 32) steht der Gewährung von Begünstigungen auf
  abgabenrechtlichem Gebiet (§ 34) nicht entgegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §45"`, `"BAO §45a"` und `"BAO §47"` abgefragt, je die ersten zehn gelesen.

* **VwGH Ra 2019/15/0046** (`ECLI:AT:VWGH:2021:RA2019150046.L03`): »Entbehrliche Hilfsbetriebe im Sinn des § 45 Abs. 1 BAO sind solche, die in
  ihrer Gesamtheit auf die Förderung der begünstigten Ziele der Körperschaft eingestellt sind, wobei der ideelle Vereinszweck auch anders als
  durch diese betriebliche Tätigkeit erreicht werden kann.«
* **VwGH Ra 2023/15/0030** (`ECLI:AT:VWGH:2026:RA2023150030.L07`): »Ein Betrieb, der nur als Geldbeschaffungsquelle für die Erfüllung des
  begünstigten Zweckes dient, kann hingegen nicht als unentbehrlicher Hilfsbetrieb angesehen werden«.
* **VwGH Ra 2024/13/0132** (`ECLI:AT:VWGH:2026:RA2024130132.L08`): »Das Erfordernis in § 45 Abs. 2 lit. b BAO, wonach ein unentbehrlicher
  Hilfsbetrieb dann vorliegt, wenn der Zweck der Körperschaft nur durch den Geschäftsbetrieb erreichbar sein darf, ist nicht so zu verstehen,
  dass es überhaupt keine andere Möglichkeit zur Erfüllung des Zweckes einer gemeinnützigen Körperschaft geben darf«.
* **VwGH Ro 2025/15/0029** (`ECLI:AT:VWGH:2026:RO2025150029.J02`): »Erfüllt ein Betrieb gewerblicher Art "Krankenanstalt" die Voraussetzungen
  der §§ 34 ff BAO und kommt der Krankenanstalt die krankenanstaltenrechtliche Gemeinnützigkeit zu, gilt der Krankenanstaltenbetrieb nach § 46
  BAO als unentbehrlicher Hilfsbetrieb gemäß § 45 Abs. 2 BAO, auch wenn die Krankenanstalt mit Gewinnabsicht betrieben wird.«
* **VwGH 2001/14/0037** (`ECLI:AT:VWGH:2005:2001140037.X04`): »Eine allfällige fiktive Ausnahmebewilligung im Sinne des § 45a BAO bedarf keines
  Ausspruches in Bescheidform.«

VfGH zu §§ 45, 45a, 47 nicht abgefragt. VwGH zu § 45a: Ra 2023/15/0030, 2001/14/0037, 98/14/0006 und 90/15/0068 (Trefferliste).

## Spannungen

### Unentbehrlicher Hilfsbetrieb: nicht ‚nur‘ im strengen Sinn
**Art:** Einschränkung

**Wortlaut:** § 45 Abs 2 lit b BAO: „Die genannten Zwecke dürfen nicht anders als durch den wirtschaftlichen Geschäftsbetrieb erreichbar sein.“

**Rechtsprechung:** VwGH Ra 2024/13/0132 (2026), `ECLI:AT:VWGH:2026:RA2024130132.L08`: »Das Erfordernis in § 45 Abs. 2 lit. b BAO, wonach ein
unentbehrlicher Hilfsbetrieb dann vorliegt, wenn der Zweck der Körperschaft nur durch den Geschäftsbetrieb erreichbar sein darf, ist nicht so zu
verstehen, dass es überhaupt keine andere Möglichkeit zur Erfüllung des Zweckes einer gemeinnützigen Körperschaft geben darf«.

**Modell:** ‚nur so erreichbar‘ ist eine Wertung, in die die Rechtsprechung eingeht (`unentbehrlich`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 45 Abs 1a Satz 4 sagt nur, wann ein Auftritt unschädlich ist. Über 1 000 Euro je Stunde lässt das Modell offen, ob Satz 3 greift.
* § 45 Abs 1 Satz 2 sagt, wann die Voraussetzung gegeben ist. Ob sie sonst fehlt, lässt das Modell offen.
* § 45a gilt in der verglichenen Fassung für Umsätze ab 2002 (§ 323 Abs 9 Satz 1); für frühere Jahre rechnet das Modell die Grenze nicht.

## Befunde

* **Befund:** Gesellige Feste eines Vereins dürfen zusammen höchstens 72 Stunden im Jahr dauern; bei Untergliederungen ohne eigene
  Rechtspersönlichkeit zählt jede für sich (`bao_72_stunden`).
* **Befund:** Die Umsatzgrenze der automatischen Ausnahmegenehmigung liegt seit 2024 bei 100 000 Euro, davor bei 40 000 Euro
  (`bao_umsatzgrenze`).
* **Befund:** Hat ein Unternehmer die Verpflegung übernommen, schadet bezahlte Hilfe dabei dem Fest nicht (`bao_verpflegung_unternehmer`).
* **Befund:** Ein Betrieb, der weder unentbehrlich ist noch als Mittel zum Zweck dient, nimmt die Begünstigung nicht, wenn eine
  Ausnahmegenehmigung erteilt ist oder als erteilt gilt (`bao_kleine_kantine`).

**Annahmen:** Die Gesamtrichtung, die Erreichbarkeit nur durch den Betrieb, der Wettbewerb und die Eigenorganisation sind Wertungen.
Ein Veranlagungszeitraum ist ein Kalenderjahr.

## Nicht modelliert

* Die Zurechnung des Vermögens und der Einkünfte (§ 45 Abs 1 Satz 3), die Körperschaftsteuer (§ 5 Z 6 und § 23 KStG), die Befreiungen nach dem
  UStG und die Verwaltungspraxis der Vereinsrichtlinien.

## Stellen

@nicht-modelliert p45/abs1/satz3: Zurechnung zum Betriebsvermögen und Behandlung der Einkünfte: Verweis auf die Gewinnermittlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45 bis 47 BAO, VwGH Ra 2019/15/0046, Ra 2023/15/0030, Ra 2024/13/0132, Ro 2025/15/0029 | `bao_hilfsbetriebe`, `bao_72_stunden`, `bao_umsatzgrenze`, `bao_kleine_kantine`

namespace AustrianLawLean.BAO.Geschaeftsbetrieb45

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Hilfsbetriebe (§ 45 Abs 1 bis 3) -/

/-- § 45 Abs 1 Satz 2: Mittel zum Zweck, wenn weder von den Zwecken abgewichen wird noch die Überschüsse anderswohin gehen. Der Satz
    sagt nur, wann es so ist; ein fehlendes Merkmal entscheidet hier nichts.
    @key p45/abs1/satz1, p45/abs1/satz2 -/
def mittelZumZweck (keineAbweichung ueberschuesseFoerdern : Wertung) : Wertung :=
  match keineAbweichung, ueberschuesseFoerdern with
  | .ja, .ja => .ja
  | _, _ => .offen

/-- § 45 Abs 2 lit a bis c: die drei Voraussetzungen des unentbehrlichen Hilfsbetriebs, zusammen.
    @key p45/abs2/satz1, p45/abs2/satz2, p45/abs2/lita, p45/abs2/litb, p45/abs2/litc -/
def unentbehrlich (gesamtrichtung nurSoErreichbar keinGroessererWettbewerb : Wertung) : Wertung :=
  Wertung.und gesamtrichtung (Wertung.und nurSoErreichbar keinGroessererWettbewerb)

/-- Die Einordnung eines wirtschaftlichen Geschäftsbetriebs: bleibt die Begünstigung der Körperschaft, und ist der Betrieb
    abgabepflichtig? -/
structure Einordnung where
  /-- Die Begünstigung im Übrigen bleibt. -/
  beguenstigungBleibt : Wertung
  /-- Der Betrieb ist abgabepflichtig. -/
  betriebAbgabepflichtig : Wertung
  deriving DecidableEq, Repr

/-- § 45 Abs 1 bis 3: `unentb` das Ergebnis aus Abs 2, `mittel` aus Abs 1. Trifft keines zu, gilt § 44: Die Begünstigung bleibt
    dann nur mit `genehmigung` (Ausnahmegenehmigung nach § 44 Abs 2 erteilt oder nach § 45a als erteilt geltend).
    @key p45/abs3 -/
def einordnung (mittel unentb genehmigung : Wertung) : Einordnung :=
  match unentb, mittel with
  | .ja, _ => ⟨.ja, .nein⟩
  | .nein, .ja => ⟨.ja, .ja⟩
  | .nein, .nein => ⟨genehmigung, .ja⟩
  | .nein, .offen => ⟨Wertung.oder genehmigung .offen, .ja⟩
  | .offen, .ja => ⟨.ja, .offen⟩
  | .offen, _ => ⟨Wertung.oder genehmigung .offen, .offen⟩

theorem bao_hilfsbetriebe :
    einordnung .ja .ja .nein = ⟨.ja, .nein⟩ ∧ einordnung .nein .ja .nein = ⟨.ja, .nein⟩ ∧ einordnung .ja .nein .nein = ⟨.ja, .ja⟩ ∧
    einordnung .nein .nein .nein = ⟨.nein, .ja⟩ ∧ einordnung .nein .nein .ja = ⟨.ja, .ja⟩ ∧
    einordnung .nein .nein .offen = ⟨.offen, .ja⟩ ∧ einordnung .offen .nein .nein = ⟨.offen, .ja⟩ ∧
    einordnung .offen .nein .ja = ⟨.ja, .ja⟩ ∧ einordnung .ja .offen .nein = ⟨.ja, .offen⟩ ∧
    einordnung .nein .offen .nein = ⟨.offen, .offen⟩ ∧ einordnung .nein .offen .ja = ⟨.ja, .offen⟩ ∧
    einordnung .offen .offen .nein = ⟨.offen, .offen⟩ ∧
    mittelZumZweck .ja .ja = .ja ∧ mittelZumZweck .ja .nein = .offen ∧ mittelZumZweck .nein .ja = .offen ∧
    unentbehrlich .ja .ja .ja = .ja ∧ unentbehrlich .nein .ja .ja = .nein ∧ unentbehrlich .ja .nein .ja = .nein ∧
    unentbehrlich .ja .ja .nein = .nein ∧ unentbehrlich .ja .offen .ja = .offen := by decide

/-! ## Gesellige Veranstaltungen (§ 45 Abs 1a) -/

/-- Die Merkmale einer geselligen Veranstaltung. -/
structure Veranstaltung where
  /-- Tag der Veranstaltung. -/
  tag : Datum
  /-- Organisation und Durchführung im Wesentlichen durch Mitglieder oder Angehörige. -/
  eigeneOrganisation : Wertung
  /-- Die tragenden Körperschaften erfüllen die Voraussetzungen einer Begünstigung im Übrigen (Satz 1). -/
  uebrigeVoraussetzungen : Wertung
  /-- Fremde Dritte arbeiten gegen Entgelt mit, außerhalb der Verpflegung (Auftritte von Künstlergruppen ausgenommen). -/
  entgeltlicheMithilfe : Bool
  /-- Fremde Dritte arbeiten gegen Entgelt bei der Verpflegung mit. -/
  entgeltlicheVerpflegungshilfe : Bool
  /-- Höchste Gage je Künstlergruppe und Stunde in Cent. -/
  gageJeStunde : Nat
  /-- Die Verpflegung ist ganz oder teilweise einem Unternehmer übertragen. -/
  verpflegungUebertragen : Bool
  /-- Stunden aller solchen Veranstaltungen dieser Untergliederung im Jahr, in Minuten. -/
  minutenImJahr : Nat
  deriving DecidableEq, Repr

/-- § 45 Abs 1a Satz 6: höchstens 72 Stunden im Jahr.
    @key p45/abs1a/satz6 -/
def dauerImRahmen (minutenImJahr : Nat) : Bool := decide (minutenImJahr ≤ 72 * 60)

/-- § 45 Abs 1a Satz 7 und 8: Jede Untergliederung ohne Rechtspersönlichkeit, mindestens die Katastralgemeinde, hat ihre eigene
    Stundengrenze; die kleinste zählt für sich.
    @key p45/abs1a/satz7, p45/abs1a/satz8 -/
def alleUntergliederungenImRahmen (minutenJeGliederung : List Nat) : Bool := minutenJeGliederung.all dauerImRahmen

/-- § 45 Abs 1a Satz 3 und 4: Schädliche Mitarbeit Dritter. Künstler bis 1 000 Euro je Stunde sind unschädlich; darüber lässt der
    Text offen, ob ihr Auftritt Mitarbeit ist.
    @key p45/abs1a/satz3, p45/abs1a/satz4 -/
def mithilfeUnschaedlich (entgeltlicheMithilfe : Bool) (gageJeStundeCent : Nat) : Wertung :=
  if entgeltlicheMithilfe then .nein
  else if gageJeStundeCent ≤ 100000 then .ja else .offen

/-- § 45 Abs 1a Satz 1, 2 und 5 mit 3, 4 und 6: Ist die Veranstaltung ein Geschäftsbetrieb im Sinn des Abs 1? Eine einem
    Unternehmer übertragene Verpflegung gehört nicht zur Veranstaltung, bezahlte Hilfe dabei zählt dann nicht. Vor 2016 gab es
    Abs 1a nicht.
    @key p45/abs1a/satz1, p45/abs1a/satz2, p45/abs1a/satz5 -/
def geschaeftsbetriebVeranstaltung (v : Veranstaltung) : Wertung :=
  if Datum.lt v.tag ⟨2016, 1, 1⟩ then .offen
  else if !dauerImRahmen v.minutenImJahr then .nein
  else Wertung.und v.uebrigeVoraussetzungen (Wertung.und v.eigeneOrganisation
    (mithilfeUnschaedlich (v.entgeltlicheMithilfe || (v.entgeltlicheVerpflegungshilfe && !v.verpflegungUebertragen)) v.gageJeStunde))

/-- Beispiel: ein Fest mit 20 Stunden, Band um 800 Euro je Stunde, Verpflegung vom Wirt. -/
def musterFest : Veranstaltung := ⟨⟨2026, 6, 20⟩, .ja, .ja, false, false, 80000, true, 20 * 60⟩

theorem bao_72_stunden :
    dauerImRahmen (72 * 60) = true ∧ dauerImRahmen (72 * 60 + 1) = false ∧
    alleUntergliederungenImRahmen [72 * 60, 72 * 60] = true ∧ alleUntergliederungenImRahmen [10, 72 * 60 + 1] = false ∧
    geschaeftsbetriebVeranstaltung musterFest = .ja ∧
    geschaeftsbetriebVeranstaltung { musterFest with minutenImJahr := 72 * 60 + 1 } = .nein ∧
    geschaeftsbetriebVeranstaltung { musterFest with tag := ⟨2015, 12, 31⟩ } = .offen ∧
    geschaeftsbetriebVeranstaltung { musterFest with tag := ⟨2016, 1, 1⟩ } = .ja ∧
    geschaeftsbetriebVeranstaltung { musterFest with entgeltlicheMithilfe := true } = .nein ∧
    geschaeftsbetriebVeranstaltung { musterFest with gageJeStunde := 100001 } = .offen ∧
    geschaeftsbetriebVeranstaltung { musterFest with gageJeStunde := 100000 } = .ja ∧
    geschaeftsbetriebVeranstaltung { musterFest with eigeneOrganisation := .nein } = .nein ∧
    geschaeftsbetriebVeranstaltung { musterFest with uebrigeVoraussetzungen := .nein } = .nein ∧
    geschaeftsbetriebVeranstaltung { musterFest with uebrigeVoraussetzungen := .offen } = .offen := by decide

theorem bao_verpflegung_unternehmer (v : Veranstaltung) :
    geschaeftsbetriebVeranstaltung { v with verpflegungUebertragen := true, entgeltlicheVerpflegungshilfe := true } =
      geschaeftsbetriebVeranstaltung { v with verpflegungUebertragen := true, entgeltlicheVerpflegungshilfe := false } := by
  simp [geschaeftsbetriebVeranstaltung]

theorem bao_verpflegung_selbst :
    geschaeftsbetriebVeranstaltung { musterFest with verpflegungUebertragen := false, entgeltlicheVerpflegungshilfe := true } = .nein ∧
    geschaeftsbetriebVeranstaltung { musterFest with verpflegungUebertragen := false } = .ja ∧
    geschaeftsbetriebVeranstaltung { musterFest with entgeltlicheVerpflegungshilfe := true } = .ja := by decide

/-! ## Automatische Ausnahmegenehmigung (§ 45a) -/

/-- Die Umsatzgrenze des § 45a in Cent für den Veranlagungszeitraum: 40 000 Euro bis 2023, 100 000 Euro ab 2024. `none`: vor
    2002 (§ 323 Abs 9 Satz 1).
    @key p45a/t1/satz1 -/
def umsatzGrenze (jahr : Nat) : Option Nat :=
  if jahr < 2002 then none else some (if jahr < 2024 then 4000000 else 10000000)

/-- § 45a: Gilt die Bewilligung als erteilt (Abgabepflicht der Betriebe bleibt, Begünstigung unberührt)? `umsatzCent`: Umsätze nach
    § 1 Abs 1 Z 1 und 2 UStG im Jahr aus land- und forstwirtschaftlichen Betrieben, Gewerbebetrieben und wirtschaftlichen
    Geschäftsbetrieben gemäß § 45 Abs 3 zusammen (Hilfsbetriebe zählen nicht); `ueberschuesseFoerdern`: Satz 2. Über der Grenze gilt
    die Bewilligung nicht schon als erteilt (dann bleibt der Antrag nach § 44 Abs 2). `none`: vor 2002.
    @key p45a/t1/satz2 -/
def bewilligungGilt (jahr umsatzCent : Nat) (ueberschuesseFoerdern : Wertung) : Option Wertung :=
  (umsatzGrenze jahr).map fun g => if g < umsatzCent then .nein else ueberschuesseFoerdern

theorem bao_umsatzgrenze :
    bewilligungGilt 2026 10000000 .ja = some .ja ∧ bewilligungGilt 2026 10000001 .ja = some .nein ∧
    bewilligungGilt 2023 4000000 .ja = some .ja ∧ bewilligungGilt 2023 4000001 .ja = some .nein ∧
    bewilligungGilt 2024 4000001 .ja = some .ja ∧ bewilligungGilt 2026 5000 .offen = some .offen ∧
    bewilligungGilt 2002 4000000 .ja = some .ja ∧ bewilligungGilt 2001 1 .ja = none := by decide

/-- § 45 Abs 3 mit §§ 44 und 45a: Die Einordnung samt der Bewilligung, die als erteilt gilt. `genehmigt`: eine Ausnahmegenehmigung
    nach § 44 Abs 2 ist erteilt. -/
def einordnungMit45a (mittel unentb : Wertung) (jahr umsatzCent : Nat) (ueberschuesseFoerdern genehmigt : Wertung) : Einordnung :=
  einordnung mittel unentb (Wertung.oder genehmigt ((bewilligungGilt jahr umsatzCent ueberschuesseFoerdern).getD .offen))

/-- Beispiel: die kleine Kantine eines Vereins mit 30 000 Euro Umsatz, ohne Antrag. -/
theorem bao_kleine_kantine :
    einordnungMit45a .nein .nein 2026 3000000 .ja .nein = ⟨.ja, .ja⟩ ∧
    einordnungMit45a .nein .nein 2026 10000001 .ja .nein = ⟨.nein, .ja⟩ ∧
    einordnungMit45a .nein .nein 2026 10000001 .ja .ja = ⟨.ja, .ja⟩ ∧
    einordnungMit45a .nein .nein 2001 3000000 .ja .nein = ⟨.offen, .ja⟩ := by decide

/-! ## Krankenanstalt und Vermögensverwaltung (§§ 46, 47) -/

/-- § 46 Satz 1 und 2: Die Krankenanstalt ist wirtschaftlicher Geschäftsbetrieb nach § 45 Abs 1, auch mit Gewinnabsicht; gemeinnützig
    nach dem Krankenanstaltenrecht betrieben, ist sie wie ein unentbehrlicher Hilfsbetrieb frei.
    @key p46/t1/satz1, p46/t1/satz2 -/
def krankenanstalt (_gewinnabsicht gemeinnuetzigNachKrankenanstaltenrecht : Bool) : Einordnung :=
  if gemeinnuetzigNachKrankenanstaltenrecht then ⟨.ja, .nein⟩ else ⟨.ja, .ja⟩

theorem bao_krankenanstalt_gewinnabsicht (g : Bool) : krankenanstalt true g = krankenanstalt false g ∧
    krankenanstalt true true = ⟨.ja, .nein⟩ ∧ krankenanstalt true false = ⟨.ja, .ja⟩ := by cases g <;> decide

/-- § 47: Die Verwaltung des eigenen Vermögens nimmt die Begünstigung nicht.
    @key p47 -/
def beguenstigungTrotzVermoegensverwaltung (_verwaltetVermoegen voraussetzungenSonst : Bool) : Bool := voraussetzungenSonst

theorem bao_vermoegensverwaltung (v : Bool) :
    beguenstigungTrotzVermoegensverwaltung true v = beguenstigungTrotzVermoegensverwaltung false v ∧
    beguenstigungTrotzVermoegensverwaltung true true = true ∧ beguenstigungTrotzVermoegensverwaltung true false = false := by
  cases v <;> decide

end AustrianLawLean.BAO.Geschaeftsbetrieb45
