/-!
# Immobilienertragsteuer: Private Grundstücksveräußerung (EStG 1988 §§ 30, 30a)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Einkommensteuergesetz 1988 (Gesetzesnummer
10004570). § 30 (`NOR40279891`), § 30a (`NOR40174041`).

Zitate:
* **§ 30 Abs 1 EStG:** „Private Grundstücksveräußerungen sind Veräußerungsgeschäfte von
  Grundstücken, soweit sie keinem Betriebsvermögen angehören. Der Begriff des Grundstückes umfasst
  Grund und Boden, Gebäude und Rechte, die den Vorschriften des bürgerlichen Rechts über Grundstücke
  unterliegen (grundstücksgleiche Rechte). Bei unentgeltlich erworbenen Grundstücken ist auf den
  Anschaffungszeitpunkt des Rechtsvorgängers abzustellen.“
* **§ 30 Abs 2 Z 1 EStG:** „Von der Besteuerung ausgenommen sind die Einkünfte: 1. Aus der
  Veräußerung von Eigenheimen oder Eigentumswohnungen samt Grund und Boden (§ 18 Abs. 1 Z 3 lit. b),
  wenn sie dem Veräußerer a) ab der Anschaffung oder Herstellung (Fertigstellung) bis zur
  Veräußerung für mindestens zwei Jahre durchgehend als Hauptwohnsitz gedient haben und der
  Hauptwohnsitz aufgegeben wird oder b) innerhalb der letzten zehn Jahre vor der Veräußerung
  mindestens fünf Jahre durchgehend als Hauptwohnsitz gedient haben und der Hauptwohnsitz aufgegeben
  wird.“
* **§ 30 Abs 3 EStG:** „Als Einkünfte ist der Unterschiedsbetrag zwischen dem Veräußerungserlös und
  den Anschaffungskosten anzusetzen. Die Anschaffungskosten sind um Herstellungsaufwendungen und
  Instandsetzungsaufwendungen zu erhöhen, soweit diese nicht bei der Ermittlung von Einkünften zu
  berücksichtigen waren. Die Anschaffungskosten sind um Absetzungen für Abnutzungen, soweit diese
  bei der Ermittlung von Einkünften abgezogen worden sind, sowie um die in § 28 Abs. 6 genannten
  steuerfreien Beträge zu vermindern.“
* **§ 30 Abs 4 Z 1 und 2 EStG** (Auszug): „Soweit Grundstücke am 31. März 2012 ohne Berücksichtigung
  von Steuerbefreiungen nicht steuerverfangen waren, sind als Einkünfte anzusetzen: 1. Im Falle einer
  Umwidmung des Grundstückes nach dem 31. Dezember 1987 der Unterschiedsbetrag zwischen dem
  Veräußerungserlös und den mit 30% des Veräußerungserlöses anzusetzenden Anschaffungskosten. […]
  2. In allen übrigen Fällen der Unterschiedsbetrag zwischen dem Veräußerungserlös und den mit 80%
  des Veräußerungserlöses anzusetzenden Anschaffungskosten.“
* **§ 30 Abs 5 EStG:** „Auf Antrag können die Einkünfte statt nach Abs. 4 auch nach Abs. 3 ermittelt
  werden.“
* **§ 30a Abs 1 EStG:** „Einkünfte aus der Veräußerung von Grundstücken im Sinne des § 30 unterliegen
  einem besonderen Steuersatz von 30% und sind bei der Berechnung der Einkommensteuer des
  Steuerpflichtigen weder beim Gesamtbetrag der Einkünfte noch beim Einkommen (§ 2 Abs. 2) zu
  berücksichtigen, sofern nicht die Regelbesteuerung (Abs. 2) anzuwenden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um.

## Befunde

* **Hauptwohnsitz macht steuerfrei, gleich wie hoch der Gewinn (`befreiung_unabhaengig_vom_erloes`):**
  Erfüllt der Verkauf eines Eigenheims oder einer Eigentumswohnung eine der beiden Hauptwohnsitzfristen
  und wird der Hauptwohnsitz aufgegeben, ist das Ergebnis `befreit` für jeden Erlös und jede
  Anschaffung.
* **Fünf von zehn Jahren (`fuenf_von_zehn_genuegt`):** Auch wer die Wohnung nicht seit der
  Anschaffung bewohnt hat, ist befreit, wenn sie innerhalb der letzten zehn Jahre fünf Jahre
  durchgehend Hauptwohnsitz war und dieser aufgegeben wird.
* **30 Prozent des Gewinns (`steuer_hoechstens_dreissig_prozent_des_erloeses`):** Ohne Absetzungen
  für Abnutzung, die die Anschaffungskosten übersteigen, ist die Steuer nie höher als 30 Prozent des
  Erlöses (Modell, Neuvermögen).
* **Altvermögen (`altvermoegen_pauschal`, `altvermoegen_umgewidmet`):** Bei Grundstücken, die am
  31. März 2012 nicht mehr steuerverfangen waren, sind es mit dem pauschalen Ansatz der
  Anschaffungskosten (80 Prozent des Erlöses) höchstens 20 Prozent des Erlöses als Einkünfte und
  höchstens 6 Prozent des Erlöses als Steuer; bei Umwidmung nach dem 31. Dezember 1987 (Ansatz
  30 Prozent) höchstens 70 Prozent als Einkünfte und 21 Prozent als Steuer. „Höchstens“ heißt hier:
  auf ganze Cent aufgerundet, weil das Modell den pauschalen Ansatz abrundet (`altvermoegen_rundung`:
  101 Cent Erlös ergeben 21 Cent Einkünfte); Mitteilungskosten mindern die Einkünfte zusätzlich.

**Annahmen:** Zeiten in ganzen Monaten (zwei Jahre = 24, fünf Jahre = 60). Dass ein Gebäude zum
„Eigenheim oder Eigentumswohnung“ im Sinne des § 18 Abs 1 Z 3 lit b zählt, ist ein Parameter, ebenso
ob Hauptwohnsitz „durchgehend“ war. Der Prozentsatz wird ganzzahlig gerechnet (Rest wird
abgerundet).

## Nicht modelliert

Die übrigen Befreiungen (§ 30 Abs 2 Z 2 bis 4, nur als Parameter `sonstigeBefreiung`), Tausch
(Abs 1 Satz 4), Herstellungsaufwendungen als Teilbeträge nach § 28 Abs 3 (Abs 4 Z 2 Satz 2),
Umwidmungszuschlag (Abs 6a), Verluste (Abs 7; im Modell nur das Ergebnis `verlust` ohne
Verrechnung), Ermäßigung bei Doppelbelastung (Abs 8), Regelbesteuerungsoption (§ 30a Abs 2),
betriebliche Grundstücksveräußerungen (§ 30a Abs 3 und 4), Mitteilung und Selbstberechnung durch den
Parteienvertreter (§ 30c), Immobilienertragsteuer als Abzugssteuer, Vorsteuerberichtigung,
Zeitpunkt der Veranlagung, Hauptwohnsitzbegriff nach Rechtsprechung. Die Hauptwohnsitzbefreiung beim Verkauf
einer geerbten Wohnung (Zurechnung der Zeit des Erblassers, altes und neues Recht) steht in `EStG/GeerbteWohnung`;
`hauptwohnsitzBefreit` entspricht dort der Lesart B (`lesart_b_wie_immobilienertragsteuer`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.Immobilienertragsteuer

/-- Wie die Einkünfte zu ermitteln sind. -/
inductive Ermittlung where
  /-- § 30 Abs 3: Veräußerungserlös minus Anschaffungskosten. -/
  | tatsaechlich
  /-- § 30 Abs 4 Z 1: Altvermögen nach Umwidmung (Anschaffungskosten pauschal 30 Prozent des Erlöses). -/
  | altUmgewidmet
  /-- § 30 Abs 4 Z 2: übriges Altvermögen (Anschaffungskosten pauschal 80 Prozent des Erlöses). -/
  | altPauschal
  deriving DecidableEq, Repr

/-- Hauptwohnsitzbefreiung, § 30 Abs 2 Z 1 (Zeiten in Monaten). -/
structure Hauptwohnsitz where
  /-- Eigenheim oder Eigentumswohnung samt Grund und Boden (§ 18 Abs 1 Z 3 lit b). -/
  eigenheimOderWohnung : Bool
  /-- Lit a: Hauptwohnsitz die ganze Zeit seit Anschaffung oder Herstellung. -/
  durchgehendSeitAnschaffung : Bool
  /-- Monate von der Anschaffung bis zur Veräußerung (für lit a). -/
  monateSeitAnschaffung : Nat
  /-- Lit b: längster durchgehender Hauptwohnsitz in Monaten innerhalb der letzten zehn Jahre. -/
  laengsterDurchgehenderInLetzten10Jahren : Nat
  /-- Der Hauptwohnsitz wird aufgegeben. -/
  aufgegeben : Bool
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Z 1: Befreiung für Eigenheim oder Eigentumswohnung bei Hauptwohnsitz von mindestens
    zwei Jahren ab Anschaffung (lit a) oder fünf von den letzten zehn Jahren (lit b), und der
    Hauptwohnsitz wird aufgegeben. -/
def hauptwohnsitzBefreit (h : Hauptwohnsitz) : Bool :=
  h.eigenheimOderWohnung && h.aufgegeben &&
    ((h.durchgehendSeitAnschaffung && 24 ≤ h.monateSeitAnschaffung) ||
     60 ≤ h.laengsterDurchgehenderInLetzten10Jahren)

/-- Eine Grundstücksveräußerung (Beträge in Cent). -/
structure Veraeusserung where
  /-- § 30 Abs 1: Das Grundstück gehört keinem Betriebsvermögen an. -/
  privat : Bool
  /-- Veräußerungserlös. -/
  erloes : Nat
  /-- Anschaffungskosten. -/
  anschaffungskosten : Nat
  /-- Herstellungs- und Instandsetzungsaufwendungen, soweit nicht bei Einkünften berücksichtigt
      (§ 30 Abs 3 Satz 2). -/
  herstellung : Nat := 0
  /-- Absetzungen für Abnutzung und steuerfreie Beträge nach § 28 Abs 6 (§ 30 Abs 3 Satz 3). -/
  absetzungen : Nat := 0
  /-- Kosten der Mitteilung oder Selbstberechnung nach § 30c, die die Einkünfte mindern
      (§ 30 Abs 3 letzter Satz). -/
  mitteilungskosten : Nat := 0
  /-- Hauptwohnsitzbefreiung. -/
  hauptwohnsitz : Hauptwohnsitz
  /-- Eine der übrigen Befreiungen des § 30 Abs 2 Z 2 bis 4 liegt vor (Parameter). -/
  sonstigeBefreiung : Bool := false
  /-- Wie die Einkünfte ermittelt werden (Altvermögen: Abs 4; auf Antrag Abs 3, Abs 5). -/
  ermittlung : Ermittlung := .tatsaechlich

/-- Einkünfte in Cent (§ 30 Abs 3 und 4; negativ: Verlust). -/
def einkuenfte (v : Veraeusserung) : Int :=
  match v.ermittlung with
  | .tatsaechlich =>
      (v.erloes : Int) - ((v.anschaffungskosten : Int) + v.herstellung - v.absetzungen)
        - v.mitteilungskosten
  | .altUmgewidmet => (v.erloes : Int) - ((v.erloes * 30 / 100 : Nat) : Int) - v.mitteilungskosten
  | .altPauschal => (v.erloes : Int) - ((v.erloes * 80 / 100 : Nat) : Int) - v.mitteilungskosten

/-- Steuer (Cent) zum besonderen Steuersatz von 30 Prozent (§ 30a Abs 1) auf positive Einkünfte. -/
def steuerbetrag (e : Int) : Nat := if 0 < e then e.toNat * 30 / 100 else 0

/-- Ergebnis der Beurteilung. -/
inductive Ergebnis where
  /-- Das Grundstück gehört einem Betriebsvermögen an: keine private Grundstücksveräußerung nach § 30 Abs 1
      (betriebliche Veräußerung, § 30a Abs 3, nicht modelliert). -/
  | keinePrivateVeraeusserung
  /-- Von der Besteuerung ausgenommen (§ 30 Abs 2). -/
  | befreit
  /-- Steuerpflichtig: Einkünfte und Steuer in Cent. -/
  | steuerpflichtig (einkuenfte steuer : Nat)
  /-- Verlust (Betrag in Cent): keine Steuer; Verrechnung nach § 30 Abs 7 nicht modelliert. -/
  | verlust (betrag : Nat)
  deriving DecidableEq, Repr

/-- Immobilienertragsteuer: § 30 Abs 1 (privat), Abs 2 (Befreiungen), Abs 3 bis 5 (Einkünfte),
    § 30a Abs 1 (30 Prozent). -/
def beurteile (v : Veraeusserung) : Ergebnis :=
  if !v.privat then .keinePrivateVeraeusserung
  else if hauptwohnsitzBefreit v.hauptwohnsitz || v.sonstigeBefreiung then .befreit
  else
    let e := einkuenfte v
    if e < 0 then .verlust (-e).toNat
    else .steuerpflichtig e.toNat (steuerbetrag e)

/-- Befund (§ 30 Abs 2 Z 1): Bei erfüllter Hauptwohnsitzbefreiung ist das Ergebnis `befreit`,
    gleichgültig wie hoch Erlös und Anschaffungskosten sind. -/
theorem befreiung_unabhaengig_vom_erloes (v : Veraeusserung) (hp : v.privat = true)
    (hb : hauptwohnsitzBefreit v.hauptwohnsitz = true) : beurteile v = .befreit := by
  simp [beurteile, hp, hb]

/-- Befund (§ 30 Abs 2 Z 1 lit b): Fünf Jahre durchgehend innerhalb der letzten zehn Jahre genügen,
    auch wenn der Hauptwohnsitz nicht seit der Anschaffung bestand. -/
theorem fuenf_von_zehn_genuegt (h : Hauptwohnsitz) (he : h.eigenheimOderWohnung = true)
    (ha : h.aufgegeben = true) (hm : 60 ≤ h.laengsterDurchgehenderInLetzten10Jahren) :
    hauptwohnsitzBefreit h = true := by
  simp [hauptwohnsitzBefreit, he, ha, hm]

/-- Befund (§ 30a Abs 1): Im Neuvermögen ist die Steuer nie höher als 30 Prozent des Erlöses,
    solange die Absetzungen nicht größer sind als Anschaffungs- und Herstellungskosten. -/
theorem steuer_hoechstens_dreissig_prozent_des_erloeses (v : Veraeusserung)
    (h : v.ermittlung = .tatsaechlich) (hab : v.absetzungen ≤ v.anschaffungskosten + v.herstellung) :
    steuerbetrag (einkuenfte v) ≤ v.erloes * 30 / 100 := by
  simp only [steuerbetrag, einkuenfte, h]
  split <;> omega

/-- Befund (§ 30 Abs 4 Z 2, § 30a Abs 1): Beim pauschalen Altvermögen sind die Einkünfte höchstens
    20 Prozent des Erlöses und die Steuer höchstens 6 Prozent des Erlöses, jeweils **auf ganze Cent
    aufgerundet**: Das Modell rundet die pauschalen Anschaffungskosten (80 Prozent) ab, dadurch
    können die Einkünfte um einen Bruchteil eines Cents über 20 Prozent liegen (Erlös 101 Cent:
    Einkünfte 21 Cent, siehe `altvermoegen_rundung`). Das Gesetz regelt diese Rundung nicht.
    Mitteilungskosten mindern die Einkünfte zusätzlich. -/
theorem altvermoegen_pauschal (v : Veraeusserung) (h : v.ermittlung = .altPauschal) :
    einkuenfte v ≤ ((v.erloes * 20 + 99) / 100 : Nat) ∧
    steuerbetrag (einkuenfte v) ≤ (v.erloes * 6 + 99) / 100 := by
  simp only [steuerbetrag, einkuenfte, h]
  constructor
  · omega
  · split <;> omega

/-- Befund (§ 30 Abs 4 Z 1, § 30a Abs 1): Beim Altvermögen mit Umwidmung nach dem 31. Dezember 1987
    sind die Einkünfte höchstens 70 Prozent des Erlöses und die Steuer höchstens 21 Prozent des
    Erlöses, jeweils auf ganze Cent aufgerundet (wie bei `altvermoegen_pauschal`). -/
theorem altvermoegen_umgewidmet (v : Veraeusserung) (h : v.ermittlung = .altUmgewidmet) :
    einkuenfte v ≤ ((v.erloes * 70 + 99) / 100 : Nat) ∧
    steuerbetrag (einkuenfte v) ≤ (v.erloes * 21 + 99) / 100 := by
  simp only [steuerbetrag, einkuenfte, h]
  constructor
  · omega
  · split <;> omega

/-- Eine Wohnung: gekauft um 300 000 Euro, verkauft um 380 000 Euro, Mitteilungskosten null. -/
def wohnung (hw : Hauptwohnsitz) : Veraeusserung :=
  { privat := true, erloes := 38000000, anschaffungskosten := 30000000, hauptwohnsitz := hw }

/-- Hauptwohnsitz seit der Anschaffung, 36 Monate, aufgegeben (Fall `befreit`). -/
def hwDreiJahre : Hauptwohnsitz :=
  { eigenheimOderWohnung := true, durchgehendSeitAnschaffung := true, monateSeitAnschaffung := 36,
    laengsterDurchgehenderInLetzten10Jahren := 36, aufgegeben := true }

/-- Hauptwohnsitz nur 12 Monate (Fall `steuerpflichtig`). -/
def hwEinJahr : Hauptwohnsitz :=
  { eigenheimOderWohnung := true, durchgehendSeitAnschaffung := true, monateSeitAnschaffung := 12,
    laengsterDurchgehenderInLetzten10Jahren := 12, aufgegeben := true }

/-- Nicht-Leerheit: Alle vier Ergebnisse werden erreicht. Hauptwohnsitz drei Jahre: befreit. Nur ein
    Jahr: Gewinn 80 000 Euro, Steuer 24 000 Euro. Verkauf um 250 000 Euro statt 300 000 Euro:
    Verlust von 50 000 Euro. Betriebsvermögen: keine private Veräußerung. Altvermögen (pauschal)
    bei 500 000 Euro Erlös: Einkünfte 100 000 Euro, Steuer 30 000 Euro. Fünf von zehn Jahren,
    nicht seit Anschaffung: befreit. Hauptwohnsitz wird nicht aufgegeben: steuerpflichtig. -/
theorem beispiel_ergebnisse :
    beurteile (wohnung hwDreiJahre) = .befreit ∧
    beurteile (wohnung hwEinJahr) = .steuerpflichtig 8000000 2400000 ∧
    beurteile { wohnung hwEinJahr with erloes := 25000000 } = .verlust 5000000 ∧
    beurteile { wohnung hwEinJahr with privat := false } = .keinePrivateVeraeusserung ∧
    beurteile { wohnung hwEinJahr with erloes := 50000000, ermittlung := .altPauschal }
      = .steuerpflichtig 10000000 3000000 ∧
    beurteile { wohnung hwEinJahr with
      hauptwohnsitz := { hwEinJahr with durchgehendSeitAnschaffung := false,
                                        laengsterDurchgehenderInLetzten10Jahren := 72 } } = .befreit ∧
    beurteile { wohnung hwDreiJahre with
      hauptwohnsitz := { hwDreiJahre with aufgegeben := false } }
      = .steuerpflichtig 8000000 2400000 := by
  decide

/-- Rundung: Bei einem Erlös von 101 Cent setzt das Modell 80 Cent pauschale Anschaffungskosten an
    (80,8 abgerundet); die Einkünfte sind 21 Cent, etwas mehr als 20 Prozent (20,2 Cent). Bei
    1 000 000 Euro Erlös sind es genau 200 000 Euro Einkünfte und 60 000 Euro Steuer, bei Umwidmung
    700 000 Euro Einkünfte und 210 000 Euro Steuer. -/
theorem altvermoegen_rundung :
    einkuenfte { wohnung hwEinJahr with erloes := 101, ermittlung := .altPauschal } = 21 ∧
    einkuenfte { wohnung hwEinJahr with erloes := 100000000, ermittlung := .altPauschal }
      = 20000000 ∧
    steuerbetrag (einkuenfte
      { wohnung hwEinJahr with erloes := 100000000, ermittlung := .altPauschal }) = 6000000 ∧
    einkuenfte { wohnung hwEinJahr with erloes := 100000000, ermittlung := .altUmgewidmet }
      = 70000000 ∧
    steuerbetrag (einkuenfte
      { wohnung hwEinJahr with erloes := 100000000, ermittlung := .altUmgewidmet }) = 21000000 := by
  decide

end AustrianLawLean.EStG.Immobilienertragsteuer
