import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. GVG 1994: Freizeitwohnsitze, Antrag, Sicherheitsleistung, Unwirksamkeit, Versteigerung und Strafen (§§ 7 bis 36)

Fassung: RIS, Oö. Grundverkehrsgesetz 1994, Gesetzesnummer 10000413, Fassung vom 25. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 7 (`LOO40003919`), § 10 (`LOO40025107`), § 12 (`LOO40018981`), § 15 (`LOO40018982`), § 16 (`LOO40025108`), § 17
(`LOO40018984`), § 18 (`LOO12005644`), § 20 (`LOO40018985`), § 21 (`LOO40018986`), § 35 (`LOO40014446`), § 36 (`LOO40003944`).

Zitate:
* **§ 7 Abs 2 Z 2:** „durch nahe Angehörige (§ 2 Abs. 7), wobei bei einer Übertragung des Eigentums der Rechtsvorgänger
  zumindest die letzten zehn Jahre Eigentümer des Grundstücks oder Grundstücksteiles gewesen sein muss“
* **§ 7 Abs 2 Z 3:** „deren Gegenstand während der letzten fünf Jahre ausschließlich zu Freizeitwohnsitzzwecken genutzt
  wurde.“
* **§ 10 Abs 1:** „innerhalb von vier Wochen nach Entstehen des Rechtstitels oder nach Rechtskraft eines die
  Genehmigungsbedürftigkeit feststellenden Bescheids nach § 11 bei der Behörde zu beantragen“
* **§ 12 Abs 2:** „bis zu 15% des vereinbarten Entgelts oder, wenn kein Entgelt vereinbart ist, bis zu 72.000 Euro zu
  bemessen.“
* **§ 12 Abs 3:** „der maximal zehn Jahre ab Rechtskraft der Genehmigung betragen darf.“
* **§ 15 Abs 1:** „Die Parteien sind jedoch an den Rechtstitel gebunden.“
* **§ 21 Abs 2:** „Die Behörde hat über einen Antrag unverzüglich, spätestens binnen acht Wochen nach dessen Einlangen zu
  entscheiden.“
* **§ 35 Abs 3:** „Der Versuch ist strafbar.“

## Geltungsbeginn

§ 36 Abs 1 und 3: Das Gesetz gilt seit 1. Dezember 1994 nicht für Rechtstitel, die früher entstanden sind. Die hier
modellierten Regeln folgen der Fassung seit der Novelle LGBl. Nr. 85/2002 (Inkrafttreten am 1. Jänner 2003 nach
Artikel II Abs 1 der Novelle; das RIS führt die Bestimmungen ab diesem Tag); Funktionen mit Datum geben für frühere Ereignisse `none`; Funktionen ohne Datum geben die geltende Fassung wieder. Die Fristen und Beträge der
§§ 10, 12, 20 und 21 stimmen in den gelesenen Fassungen von 2004 bzw. 2010 und heute in den gerechneten Zahlen und
Fristen überein. §§ 15 und 35 wurden mit 30. Mai 2006 geändert (LGBl. Nr. 59/2006): Davor wurde der Rechtstitel erst
unwirksam, wenn nicht binnen zwei Jahren nach Ablauf der Antragsfrist die Genehmigung beantragt wurde
(`LOO40003927`, nicht modelliert), und § 35 Abs 2 hatte eine andere Staffel (`LOO40003943`); die Funktionen dazu geben
für frühere Tage `none`. Die Aufforderung mit Frist des § 17 Abs 1 gab es schon seit 2003 (`LOO40003929`).

## Lesarten

* Antragsfristen: `Grundlagen.GrundverkehrFrist.antragsfrist` (Ende am freien Tag nach § 33 Abs 2 AVG oder Art 5
  EuFrÜb, sonst `offen`).
* Frühjahr 2020 (§§ 1, 2 und 6 COVID-19-VwBG): Berührt eine Frist den Zeitraum, ist das Ergebnis bis zum spätesten
  verlängerten Ende `offen` (Kopf von `Grundlagen.GrundverkehrFrist`).
* Behördenfristen (§§ 20 bis 22) und die Frist zur Leistung der Sicherheit: ob ein Ende am freien Tag verschoben wird, ist
  offen.

## Nicht modelliert

Inzwischen abgebildet, auch wenn unten noch genannt: `OoeGVG.Zwangsversteigerung` (§ 21 Abs 5 und 6).

* § 7 Abs 3 (Genehmigung nach den Verhältnissen im örtlichen Bereich), §§ 8, 9 (Ausländer), § 11, § 16 (Grundbuch),
  § 18 außer Abs 2, §§ 19, 22 bis 34.
* § 12 Abs 4 bis 6 (Verfall, Veräußerung), § 21 Abs 4 bis 6 (geringstes Gebot, Ausfall des neuen Termins), § 35 Abs 3
  (Versuch), Verschulden und Verjährung (§ 31 VStG).
* Rechtsprechung: Die VwGH-Abfragen nach der Norm ergaben für die modellierten Fristen und Strafen keinen Rechtssatz;
  LVwG und OGH nicht abgefragt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 36 Oö. GVG (Freizeitwohnsitze, Fristen, Versteigerung, Strafen) | `nahe_angehoerige_nur_nach_zehn_jahren`, `ooegvg_schweigen_gilt_als_genehmigung`

namespace AustrianLawLean.OoeGVG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist antragsfristAnhaengig behoerdenfrist leistungsfristAnhaengig
  covidNeubeginn)

/-- Geltungsbeginn der modellierten Fassung: Inkrafttreten der Novelle LGBl. Nr. 85/2002. -/
def inKraft : Datum := ⟨2003, 1, 1⟩

/-- Inkrafttreten der Änderung der §§ 15 und 35 durch die Novelle LGBl. Nr. 59/2006. -/
def novelle2006 : Datum := ⟨2006, 5, 30⟩

/-! ## Freizeitwohnsitz im Vorbehaltsgebiet (§ 7) -/

/-- § 7 Abs 2: die Ausnahmen von der Unzulässigkeit. -/
structure Freizeit where
  /-- Z 1: Widmung Zweitwohnungsgebiet. -/
  zweitwohnungsgebiet : Bool
  /-- Z 2: Erwerb durch nahe Angehörige. -/
  naheAngehoerige : Bool
  /-- Z 2: Übertragung des Eigentums (nicht eines anderen Rechts). -/
  eigentum : Bool
  /-- Z 2: vollendete Jahre, die der Rechtsvorgänger Eigentümer war. -/
  vorgaengerEigentumJahre : Nat
  /-- Z 3: in den letzten fünf Jahren ausschließlich als Freizeitwohnsitz genutzt. -/
  fuenfJahreFreizeit : Bool

/-- § 7 Abs 1 und 2: Ist der Erwerb zu Freizeitwohnsitzzwecken an einem Baugrundstück im Vorbehaltsgebiet von der
    Unzulässigkeit ausgenommen? Abs 3 (Genehmigung nach den örtlichen Verhältnissen) ist nicht geprüft. -/
def ausgenommen (f : Freizeit) : Bool :=
  f.zweitwohnungsgebiet
    || (f.naheAngehoerige && (!f.eigentum || decide (10 ≤ f.vorgaengerEigentumJahre)))
    || f.fuenfJahreFreizeit

/-- Beim Eigentum hilft die Angehörigeneigenschaft allein erst nach zehn Jahren Eigentum des Rechtsvorgängers. -/
theorem nahe_angehoerige_nur_nach_zehn_jahren (j : Nat) :
    ausgenommen ⟨false, true, true, j, false⟩ = decide (10 ≤ j) := by
  simp [ausgenommen]

example : ausgenommen ⟨false, true, true, 9, false⟩ = false ∧ ausgenommen ⟨false, true, false, 0, false⟩ = true
    ∧ ausgenommen ⟨false, false, true, 30, false⟩ = false := by decide

/-! ## Antrag (§ 10) -/

/-- § 10 Abs 1: Antrag binnen vier Wochen (28 Tage) nach dem Entstehen des Rechtstitels oder der Rechtskraft des
    Feststellungsbescheids nach § 11; `beginn` ist der maßgebende Tag. -/
def antragRechtzeitig (beginn tag : Datum) : Option Wertung :=
  if Datum.lt beginn inKraft then none
  else some (antragsfrist beginn (Datum.plusTage beginn 28) tag)

/-- Titel am 1. Juli 2026: der 29. Juli ist der 28. Tag, der 30. Juli zu spät. -/
example : antragRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 29⟩ = some .ja
    ∧ antragRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 30⟩ = some .nein
    ∧ antragRechtzeitig ⟨2002, 7, 1⟩ ⟨2002, 7, 2⟩ = none := by decide +kernel

/-! ## Sicherheitsleistung (§ 12) -/

/-- § 12 Abs 2: Höchstbetrag der Sicherheitsleistung (nach Abs 1 nur bei Rechtserwerben gemäß § 8) in Cent (ohne vereinbartes Entgelt: 72 000 Euro). -/
def sicherheitHoechstCent (entgeltCent : Option Nat) : Nat :=
  match entgeltCent with
  | some e => e * 15 / 100
  | none => 7200000

/-- Ohne Entgelt höchstens 72 000 Euro (das Burgenland nennt 72 700 Euro). -/
example : sicherheitHoechstCent none = 7200000 ∧ sicherheitHoechstCent (some 10000000) = 1500000 := by decide

/-- § 12 Abs 2: Die Sicherheit ist innerhalb von drei Monaten nach behördlicher Aufforderung zu leisten. -/
def sicherheitRechtzeitig (aufforderung tag : Datum) : Option Wertung :=
  if Datum.lt aufforderung inKraft then none
  else some (leistungsfristAnhaengig aufforderung (Datum.plusMonate aufforderung 3)
    (Datum.plusMonate covidNeubeginn 3) tag)

example : sicherheitRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ = some .ja
    ∧ sicherheitRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ = some .nein := by decide +kernel

/-- § 12 Abs 3: Ein Haftungszeitraum der Sicherheit für den Verwendungszweck ist zulässig, wenn er höchstens zehn Jahre
    ab Rechtskraft der Genehmigung beträgt. -/
def haftungszeitraumZulaessig (rechtskraft ende : Datum) : Bool :=
  Datum.le ende (Datum.plusJahre rechtskraft 10)

example : haftungszeitraumZulaessig ⟨2026, 3, 1⟩ ⟨2036, 3, 1⟩ = true
    ∧ haftungszeitraumZulaessig ⟨2026, 3, 1⟩ ⟨2036, 3, 2⟩ = false := by decide +kernel

/-! ## Schwebezustand (§§ 15, 17) -/

/-- Stand der Genehmigung. -/
inductive Stand where
  /-- Noch nicht erteilt. -/
  | ausstehend
  /-- Erteilt. -/
  | erteilt
  /-- Versagt. -/
  | versagt
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Die Parteien sind gebunden, solange nicht versagt ist. Das Ende der Bindung durch Fristversäumnis erfasst die Funktion nicht; sie setzt voraus, dass
    keines vorliegt. -/
def gebunden (s : Stand) : Bool := s != .versagt

/-- § 15 Abs 1: Der Rechtstitel darf erst mit Genehmigung ausgeübt werden. -/
def ausuebbar (s : Stand) : Bool := s == .erteilt

theorem ooegvg_schwebezustand : gebunden .ausstehend = true ∧ ausuebbar .ausstehend = false := by decide

/-- § 15 Abs 2: Antrag binnen vier Wochen (28 Tage) nach der Aufforderung der Behörde; `none` vor dem 30. Mai 2006
    (damals zwei Jahre ab Ablauf der Antragsfrist). -/
def nachAufforderung (aufforderung tag : Datum) : Option Wertung :=
  if Datum.lt aufforderung novelle2006 then none
  else some (antragsfristAnhaengig aufforderung (Datum.plusTage aufforderung 28) (Datum.plusTage covidNeubeginn 28) tag)

/-- § 17 Abs 1 (Eintragung ohne Genehmigung): Antrag in der von der Behörde gesetzten Frist, „längstens mit vier
    Wochen“; `none`, wenn die gesetzte Frist länger ist. -/
def nachAufforderungEintragung (aufforderung tag : Datum) (fristTage : Nat) : Option Wertung :=
  if Datum.lt aufforderung inKraft || decide (28 < fristTage) then none
  else some (antragsfristAnhaengig aufforderung (Datum.plusTage aufforderung fristTage)
    (Datum.plusTage covidNeubeginn fristTage) tag)

/-- Bei einer Frist von zwei Wochen ist der 21. Tag zu spät; mehr als vier Wochen darf die Behörde nicht setzen. -/
example : nachAufforderungEintragung ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ 14 = some .nein
    ∧ nachAufforderungEintragung ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ 14 = some .ja
    ∧ nachAufforderungEintragung ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ 29 = none
    ∧ nachAufforderung ⟨2005, 6, 1⟩ ⟨2005, 6, 15⟩ = none := by decide +kernel

/-- § 18 Abs 2: Der Rechtsvorgänger kann die Rückabwicklung verweigern, „sofern er weder wußte noch wissen mußte, daß
    der Rechtsvorgang einer Genehmigung bedurfte oder daß die Voraussetzungen für die Genehmigung nicht vorlagen“. Die
    Parameter sagen, ob er das Erfordernis bzw. das Fehlen der Voraussetzungen kannte oder kennen musste. Nur eines von
    beiden: offen, ob das „oder“ eine Unkenntnis genügen lässt. Vorausgesetzt ist, dass das Eigentum schon übertragen und
    das Geschäft durch Versagung oder Fristablauf unwirksam geworden ist. -/
def rueckabwicklungVerweigerbar (kannteOderMussteKennenErfordernis kannteOderMussteKennenFehlen : Bool) : Wertung :=
  match kannteOderMussteKennenErfordernis, kannteOderMussteKennenFehlen with
  | false, false => .ja
  | true, true => .nein
  | _, _ => .offen

example : rueckabwicklungVerweigerbar false false = .ja ∧ rueckabwicklungVerweigerbar true true = .nein
    ∧ rueckabwicklungVerweigerbar true false = .offen := by decide

/-! ## Versteigerung und Überbot (§§ 20, 21) -/

/-- § 20 Abs 2 und 3: Was innerhalb der Fristen beim Exekutionsgericht vorliegt. -/
inductive Nachweis where
  /-- Rechtskräftig genehmigungsfrei festgestellt oder genehmigt. -/
  | genehmigt
  /-- Erklärung nach § 16 Abs 1 Z 3 vorgelegt. -/
  | erklaerung
  /-- Rechtskräftig versagt. -/
  | versagt
  /-- Versagt, die Versagung ist noch nicht rechtskräftig. -/
  | versagtNichtRechtskraeftig
  /-- Kein Bescheid der Behörde binnen vier Monaten nach dem Antrag. -/
  | keinBescheid
  deriving DecidableEq, Repr

/-- § 20 Abs 2 und 3: Zuschlag wirksam (`some true`) oder auf Antrag neue Versteigerung (`some false`). `eingereicht`: in
    der Frist wurde ein Antrag gestellt oder eine Erklärung vorgelegt. Abs 3 verlangt bei der Versagung, dass sie
    „rechtskräftig“ wird: Solange sie es nicht ist, gibt es keine der beiden Folgen (`none`, noch nicht entschieden). -/
def zuschlagWirksam (eingereicht : Bool) (n : Nachweis) : Option Bool :=
  if !eingereicht then some false
  else match n with
    | .versagt => some false
    | .versagtNichtRechtskraeftig => none
    | _ => some true

theorem ohne_eingabe_neu (n : Nachweis) : zuschlagWirksam false n = some false := rfl

/-- Bleibt die Behörde vier Monate säumig, wird der Zuschlag wirksam. -/
theorem saeumnis_macht_wirksam : zuschlagWirksam true .keinBescheid = some true := by decide

example : zuschlagWirksam true .versagtNichtRechtskraeftig = none ∧ zuschlagWirksam true .versagt = some false := by decide

/-- § 20 Abs 2: die vier Monate. -/
def bescheidInDerFrist (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt einlangen inKraft then none
  else some (behoerdenfrist einlangen (Datum.plusMonate einlangen 4) tag)

example : bescheidInDerFrist ⟨2026, 4, 1⟩ ⟨2026, 8, 3⟩ = some .offen
    ∧ bescheidInDerFrist ⟨2026, 4, 1⟩ ⟨2026, 8, 4⟩ = some .nein := by decide +kernel

/-- § 21 Abs 2: Antrag beim Versteigerungsverfahren binnen vier Wochen nach der Bekanntmachung. -/
def antragNeuerTermin (bekanntmachung tag : Datum) : Option Wertung := antragRechtzeitig bekanntmachung tag

/-- § 21 Abs 2: Entscheidet die Behörde nicht binnen acht Wochen (56 Tage), gilt die Genehmigung als erteilt.
    Vorausgesetzt ist ein Antrag binnen vier Wochen nach der Bekanntmachung (`antragNeuerTermin`). -/
def giltAlsErteilt (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt einlangen inKraft then none
  else some (Wertung.nicht (behoerdenfrist einlangen (Datum.plusTage einlangen 56) tag))

/-- Am 57. Tag ohne Entscheidung gilt die Genehmigung als erteilt. -/
theorem ooegvg_schweigen_gilt_als_genehmigung :
    giltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 10, 28⟩ = some .ja ∧ giltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 10, 27⟩ = some .nein := by
  decide +kernel

/-- Inkrafttreten der Regeln über das Beschwerdeverfahren (LGBl. Nr. 90/2013, Landesverwaltungsgericht). -/
def beschwerdeAb : Datum := ⟨2014, 1, 1⟩

/-- § 21 Abs 2 Satz 3 und 5: Entscheidet das Landesverwaltungsgericht über eine Beschwerde nicht binnen acht Wochen (56
    Tage) nach deren Einlangen, gilt die Genehmigung als erteilt. `none` vor dem 1. Jänner 2014. -/
def giltAlsErteiltBeschwerde (einlangenBeschwerde tag : Datum) : Option Wertung :=
  if Datum.lt einlangenBeschwerde beschwerdeAb then none
  else some (Wertung.nicht (behoerdenfrist einlangenBeschwerde (Datum.plusTage einlangenBeschwerde 56) tag))

/-- Beschwerde am 1. September 2026 eingelangt: am 57. Tag gilt die Genehmigung als erteilt. -/
theorem ooegvg_beschwerde_schweigen :
    giltAlsErteiltBeschwerde ⟨2026, 9, 1⟩ ⟨2026, 10, 28⟩ = some .ja
    ∧ giltAlsErteiltBeschwerde ⟨2026, 9, 1⟩ ⟨2026, 10, 27⟩ = some .nein
    ∧ giltAlsErteiltBeschwerde ⟨2013, 9, 1⟩ ⟨2013, 12, 1⟩ = none := by decide +kernel

/-- § 21 Abs 1: Bieten dürfen Gebietskörperschaften ohne Nachweis, andere nur mit Nachweis: rechtskräftiger
    Genehmigungs- oder Feststellungsbescheid (oder verwaltungsgerichtliche Entscheidung darüber), Erklärung nach § 16
    Abs 1 Z 3 oder Mitteilung nach Abs 2 letzter Satz. -/
def bietberechtigt (gebietskoerperschaft rechtskraeftigerNachweisOderErklaerung : Bool) : Bool :=
  gebietskoerperschaft || rechtskraeftigerNachweisOderErklaerung

example : bietberechtigt true false = true ∧ bietberechtigt false false = false := by decide

/-- § 21 Abs 3: Mindestens sechs Monate zwischen Bekanntmachung und neuem Termin. **Lesart:** Der Termin genau sechs Monate nach der Bekanntmachung genügt. -/
def terminAbstandGenuegt (bekanntmachung termin : Datum) : Bool :=
  Datum.le (Datum.plusMonate bekanntmachung 6) termin

example : terminAbstandGenuegt ⟨2026, 1, 8⟩ ⟨2026, 7, 8⟩ = true ∧ terminAbstandGenuegt ⟨2026, 1, 8⟩ ⟨2026, 7, 7⟩ = false := by
  decide +kernel

/-! ## Strafen (§ 35) -/

/-- § 35 Abs 1 Z 1 bis 6. -/
inductive Uebertretung where
  /-- Z 1: Nutzung entgegen der abgegebenen Erklärung. -/
  | erklaerungswidrigeNutzung
  /-- Z 2: Antrag nicht fristgerecht. -/
  | antragVersaeumt
  /-- Z 3: Ausübung des Rechts vor Genehmigung. -/
  | ausuebung
  /-- Z 4: unrichtige Angaben zur Umgehung. -/
  | unrichtigeAngaben
  /-- Z 5: Gebote, Verbote und Auflagen. -/
  | auflagen
  /-- Z 6: Auskunfts- und Nachweispflichten. -/
  | auskunft
  deriving DecidableEq, Repr

/-- § 35 Abs 2 in der Fassung seit LGBl. Nr. 59/2006: Höchste Geldstrafe in Euro. -/
def hoechststrafeEuro : Uebertretung → Nat
  | .auskunft => 3600
  | _ => 36000

/-- Der Rahmen nach dem Tag der Tat; `none` vor dem 30. Mai 2006 (andere Staffel). -/
def hoechststrafeAm (tat : Datum) (u : Uebertretung) : Option Nat :=
  if Datum.lt tat novelle2006 then none else some (hoechststrafeEuro u)

example : hoechststrafeAm ⟨2026, 1, 5⟩ .auskunft = some 3600 ∧ hoechststrafeAm ⟨2006, 5, 29⟩ .auskunft = none := by
  decide +kernel

/-- Nur die Verletzung der Auskunftspflichten ist auf 3 600 Euro beschränkt. -/
theorem nur_auskunft_niedrig (u : Uebertretung) : hoechststrafeEuro u = 3600 ↔ u = .auskunft := by
  cases u <;> decide

/-- Fristende unter der Woche, Neubeginn 2020, Höchstmaß der behördlichen Frist und Beginn der Beschwerdefiktion. -/
example : nachAufforderung ⟨2026, 6, 10⟩ ⟨2026, 7, 8⟩ = some .ja ∧ nachAufforderung ⟨2026, 6, 10⟩ ⟨2026, 7, 9⟩ = some .nein
    ∧ nachAufforderung ⟨2020, 3, 10⟩ ⟨2020, 5, 29⟩ = some .offen ∧ nachAufforderung ⟨2020, 3, 10⟩ ⟨2020, 6, 1⟩ = some .nein
    ∧ sicherheitRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 8, 31⟩ = some .offen ∧ sicherheitRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 9, 1⟩ = some .nein
    ∧ (nachAufforderungEintragung ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ 28).isSome = true
    ∧ nachAufforderungEintragung ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ 29 = none
    ∧ giltAlsErteiltBeschwerde ⟨2013, 12, 31⟩ ⟨2014, 3, 3⟩ = none
    ∧ (giltAlsErteiltBeschwerde ⟨2014, 1, 1⟩ ⟨2014, 3, 3⟩).isSome = true := by
  decide +kernel

end AustrianLawLean.OoeGVG.Verfahren
