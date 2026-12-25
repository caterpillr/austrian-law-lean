import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# K-GVG 2002: Antragsfristen, Anbote, Preisgrenze, Unwirksamkeit, Versteigerung und Strafen (§§ 9 bis 37)

Fassung: RIS, Kärntner Grundverkehrsgesetz 2002 (K-GVG), Gesetzesnummer 20000167, Fassung vom 25. Dezember 2026,
CC BY 4.0. Dokumentnummern: § 9 (`LKT40016620`), § 10 (`LKT40007466`), § 19 (`LKT40004078`), § 17 (`LKT40004076`), § 31 (`LKT40009299`), § 21 (`LKT40009293`),
§ 22 (`LKT40009294`), § 24 (`LKT40009295`), § 25 (`LKT40016624`), § 26 (`LKT40004085`), § 34 (`LKT40009300`),
§ 37 (`LKT40004096`); zum Vergleich frühere Fassungen § 9 (`LKT40004068`), § 25 (`LKT40009296`) und § 34
(`LKT40004093`).

Zitate:
* **§ 9 Abs 2:** „Der Antrag auf Genehmigung (Abs. 1) ist spätestens binnen vier Wochen nach Vertragsabschluss“
* **§ 9 Abs 3:** „spätestens ein Jahr nach der Erteilung der Genehmigung vorgelegt werden.“
* **§ 10 Abs 2 lit l Z 1:** „den Verkehrswert, wenn der Kaufpreis jedoch den Verkehrswert übersteigt, den Kaufpreis,
  jedoch höchstens den um 10 vH erhöhten Verkehrswert“
* **§ 10 Abs 3:** „Entsprechende Anbote sind binnen einem Monat nach Aufnahme der Einladung in die „Kärntner
  Landeszeitung“ zu stellen.“
* **§ 19 Abs 2:** „Ein Rechtsgeschäft wird auch unwirksam, wenn nicht binnen zweier Jahre nach Ablauf der hiefür
  bestimmten Frist (§ 9 Abs 2, § 14 Abs 2) der Antrag um die erforderliche Genehmigung nachträglich eingebracht wird.“
* **§ 17:** „Die Bestimmungen der §§ 19 bis 30 sind nicht anzuwenden, wenn der Zeitpunkt des Abschlusses des einem
  Rechtserwerb zugrunde liegenden Rechtsgeschäfts mehr als fünf Jahre zurückliegt und der Zeitpunkt des Abschlusses des
  Rechtsgeschäftes durch eine öffentliche Beurkundung nachgewiesen ist.“
* **§ 31 Abs 2:** „Entscheidet die Behörde nicht innerhalb von sechs Monaten nach dem Einlangen der vollständigen Anträge
  nach §§ 9 Abs. 1 und 2 oder 14 Abs. 1 und 2, so gelten diese Rechtsgeschäfte als nach diesem Gesetz genehmigt.“
* **§ 25 Abs 5:** „Bei der erneuten Versteigerung ist das geringste Gebot der halbe Schätzwert, soweit nicht Abs. 7
  anzuwenden ist.“
* **§ 34 Abs 3:** „Der Versuch ist strafbar.“

## Geltungsbeginn

§ 37 Abs 1: „Dieses Gesetz tritt an dem seiner Kundmachung folgenden Monatsersten in Kraft.“ Das RIS führt die
Bestimmungen ab dem 1. April 2004; die Funktionen mit Datum geben für frühere Ereignisse `none` (dort gilt das
Grundverkehrsgesetz 1994 oder § 36). § 9 Abs 2 und § 34 nennen in der alten und der geltenden Fassung dieselben Fristen
und Strafrahmen. § 25 Abs 5 lautet erst seit dem 19. März 2022 auf den halben Schätzwert; davor richtete sich das geringste
Gebot nach § 151 Abs 1 EO (`geringstesGebotCent` gibt dafür `none`).

## Lesarten

* Antragsfristen: `Grundlagen.GrundverkehrFrist.antragsfrist` (Ende am freien Tag nach § 33 Abs 2 AVG oder Art 5
  EuFrÜb, sonst `offen`).
* Behördenfristen (§§ 24 bis 26) und die Zweijahresfrist des § 19 Abs 2: ob ein Ende am freien Tag verschoben wird, ist
  offen.
* § 17 ist nur bei der Unwirksamkeit nach § 19 Abs 2 berücksichtigt (`unwirksamDurchVersaeumnis`); auch die übrigen
  Regeln der §§ 19 bis 30 gelten dann nicht.
* § 31 Abs 2 rechnet seit dem 1. Jänner 2014 (Fassung mit dem Landesverwaltungsgericht); für frühere Anträge `none`.
* § 19 Abs 2: Die zwei Jahre rechnen ab dem rechnerischen Ablauf der Vierwochenfrist (nicht ab einem verschobenen Ende).

## Nicht modelliert

* §§ 11, 12 (Kommission, Verwaltungsgericht), §§ 13 bis 16 (Ausländergrundverkehr), §§ 18, 20,
  23, 27 bis 30, 32, 33, 35, 36.
* § 25 Abs 6 und 7 (keine Bewerber oder Bieter im neuen Termin).
* § 31 Abs 2 Satz 2 (sechs Monate für das Landesverwaltungsgericht).
* Verschulden und die Verfolgungsverjährung (§ 31 VStG).
* Rechtsprechung: VwGH-Rechtssätze unter „GVG Krnt 2002“ betreffen §§ 1, 3, 8 und 10 (Genehmigungsmaßstab), keine
  Frist- oder Strafregel dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 37 K-GVG (Fristen, Preisgrenze, Versteigerung, Strafen) | `preisgrenze_hoechstens_zehn_prozent`, `schweigen_gilt_als_genehmigung`

namespace AustrianLawLean.KGVG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist beruehrt2020 spaetestesEnde)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 37 Abs 1: Inkrafttreten. -/
def inKraft : Datum := ⟨2004, 4, 1⟩

/-- Ab diesem Tag gilt § 25 Abs 5 in der Fassung mit dem halben Schätzwert. -/
def halberSchaetzwertAb : Datum := ⟨2022, 3, 19⟩

/-! ## Der Antrag (§ 9) -/

/-- § 9 Abs 2: Antrag binnen vier Wochen (28 Tage) nach Vertragsabschluss, bei zusätzlich nötiger Genehmigung nach dem
    Grundstücksteilungs-, Forst- oder Ausländerrecht nach deren Rechtskraft. `beginn` ist der maßgebende Tag. -/
def antragRechtzeitig (beginn tag : Datum) : Option Wertung :=
  if Datum.lt beginn inKraft then none
  else some (antragsfrist beginn (Datum.plusTage beginn 28) tag)

/-- Vertrag am 1. Juni 2026: der 29. Juni ist der 28. Tag, der 30. Juni verspätet. -/
example : antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja
    ∧ antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein
    ∧ antragRechtzeitig ⟨2004, 3, 1⟩ ⟨2004, 3, 2⟩ = none := by decide +kernel

/-- § 9 Abs 3: Bei vorab erteilter Genehmigung sind die Urkunden spätestens ein Jahr nach der Erteilung vorzulegen. -/
def vorabUrkundenRechtzeitig (erteilung tag : Datum) : Option Wertung :=
  if Datum.lt erteilung inKraft then none
  else some (antragsfrist erteilung (Datum.plusJahre erteilung 1) tag)

example : vorabUrkundenRechtzeitig ⟨2025, 6, 10⟩ ⟨2026, 6, 10⟩ = some .ja
    ∧ vorabUrkundenRechtzeitig ⟨2025, 6, 10⟩ ⟨2026, 6, 11⟩ = some .nein := by decide +kernel

/-! ## Die Anbote der Landwirte (§ 10) -/

/-- § 10 Abs 3: Anbote binnen einem Monat nach Aufnahme der Einladung in die Landeszeitung. -/
def anbotRechtzeitig (einladung tag : Datum) : Option Wertung :=
  if Datum.lt einladung inKraft then none
  else some (antragsfrist einladung (Datum.plusMonate einladung 1) tag)

/-- Einladung am 31. Jänner 2026: der Monat endet am letzten Februartag (28.), ein Samstag; der 28. Februar ist `ja`. -/
example : anbotRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = some .ja
    ∧ anbotRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel

/-- § 10 Abs 2 lit l Z 1: der Preis, den die Eigentümer oder Pächter der aufstockungsbedürftigen Betriebe zahlen können
    müssen, in Cent: der Verkehrswert; ist der Kaufpreis höher, der Kaufpreis, höchstens aber 110 vH des Verkehrswerts.
    **Lesart:** Der „sofern“-Satz beschränkt nur, welche Betriebe bei Angehörigen zählen, nicht den Preis. Ein Pächter zählt nach dem
    „sofern“-Satz nur als Ehegatte oder Nachkomme des Eigentümers; das prüft die Funktion nicht. -/
def anbotPreisCent (verkehrswert kaufpreis : Nat) : Nat :=
  if kaufpreis ≤ verkehrswert then verkehrswert
  else min kaufpreis (verkehrswert * 110 / 100)

/-- Der verlangte Preis liegt nie unter dem Verkehrswert. -/
theorem preis_mindestens_verkehrswert (v k : Nat) : v ≤ anbotPreisCent v k := by
  unfold anbotPreisCent; split <;> omega

/-- Er übersteigt den Verkehrswert nie um mehr als 10 vH (auf Cent abgerundet). -/
theorem preisgrenze_hoechstens_zehn_prozent (v k : Nat) : anbotPreisCent v k ≤ v * 110 / 100 := by
  unfold anbotPreisCent; split <;> omega

/-- Verkehrswert 100 000 Euro: bei Kaufpreis 90 000 gilt der Verkehrswert, bei 105 000 der Kaufpreis, bei 130 000 die
    Grenze von 110 000. -/
example : anbotPreisCent 10000000 9000000 = 10000000 ∧ anbotPreisCent 10000000 10500000 = 10500000
    ∧ anbotPreisCent 10000000 13000000 = 11000000 := by decide

/-! ## Unwirksamkeit (§§ 19, 21) -/

/-- Stand der Genehmigung. -/
inductive Stand where
  /-- Noch nicht erteilt. -/
  | ausstehend
  /-- Erteilt oder als erteilt gilt. -/
  | erteilt
  /-- Versagt. -/
  | versagt
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Die Parteien sind gebunden, solange nicht versagt ist. Das Ende der Bindung durch Fristversäumnis erfasst die Funktion nicht; sie setzt voraus, dass
    keines vorliegt. -/
def gebunden (s : Stand) : Bool := s != .versagt

/-- § 19 Abs 1: Ausübung, Durchführung und Eintragung erst mit der Genehmigung. -/
def durchfuehrbar (s : Stand) : Bool := s == .erteilt

theorem schwebezustand : gebunden .ausstehend = true ∧ durchfuehrbar .ausstehend = false := by decide

/-- § 19 Abs 2: Wird der Antrag nachträglich noch eingebracht (`ja`), bevor zwei Jahre nach Ablauf der Antragsfrist
    (vier Wochen ab `beginn`) vergangen sind? Bei `nein` ist das Geschäft unwirksam. Offen zwischen dem rechnerischen
    und dem verschobenen Ende der vier Wochen und, wenn die Frist das Frühjahr 2020 berührt, nach dem Ende. -/
def nachholungOffen (beginn tag : Datum) : Option Wertung :=
  if Datum.lt beginn inKraft then none
  else
    let ende := Datum.plusTage beginn 28
    let frueh := Datum.plusJahre ende 2
    let spaet := Datum.plusJahre (spaetestesEnde ende) 2
    some (match rechtzeitigMitOderOhneVerschiebung frueh tag with
      | .ja => .ja
      | x =>
        if beruehrt2020 beginn frueh || rechtzeitigMitOderOhneVerschiebung spaet tag != .nein then .offen else x)

/-- Vertrag am 1. Juni 2024: die Frist endet am 29. Juni 2024, die zwei Jahre am 29. Juni 2026 (Montag). Der 29. Juni 2024 ist ein Samstag, deshalb ist
    zwischen dem 30. Juni und dem 1. Juli 2026 offen. -/
theorem nachholfrist_zwei_jahre :
    nachholungOffen ⟨2024, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja
    ∧ nachholungOffen ⟨2024, 6, 1⟩ ⟨2026, 6, 30⟩ = some .offen
    ∧ nachholungOffen ⟨2024, 6, 1⟩ ⟨2026, 7, 2⟩ = some .nein := by decide +kernel

/-- § 17: Die zivilrechtlichen Bestimmungen der §§ 19 bis 30 sind nicht mehr anzuwenden, wenn der Abschluss mehr als
    fünf Jahre zurückliegt und öffentlich beurkundet nachgewiesen ist. -/
def zivilrechtAnwendbar (abschluss tag : Datum) (beurkundet : Bool) : Bool :=
  !(beurkundet && Datum.lt (Datum.plusJahre abschluss 5) tag)

/-- § 19 Abs 2 mit § 17: Ist das Geschäft unwirksam, weil der Antrag bis zum Tag `tag` nicht nachgeholt wurde? Sind seit
    dem beurkundeten Abschluss mehr als fünf Jahre vergangen, sind die §§ 19 bis 30 nicht anzuwenden; ob das ein schon
    vorher unwirksam gewordenes Geschäft wieder wirksam macht, sagt der Text nicht (`offen`). -/
def unwirksamDurchVersaeumnis (vertrag tag : Datum) (beurkundet : Bool) : Option Wertung :=
  (nachholungOffen vertrag tag).map
    (fun w => if zivilrechtAnwendbar vertrag tag beurkundet then Wertung.nicht w else .offen)

/-- Vertrag am 1. Juni 2020: am 3. Juni 2025 ist er durch Versäumnis unwirksam; ist er öffentlich beurkundet (mehr als
    fünf Jahre, § 17), ist das offen. -/
theorem nach_fuenf_jahren_offen :
    unwirksamDurchVersaeumnis ⟨2020, 6, 1⟩ ⟨2025, 6, 3⟩ false = some .ja
    ∧ unwirksamDurchVersaeumnis ⟨2020, 6, 1⟩ ⟨2025, 6, 3⟩ true = some .offen := by decide +kernel

/-- Der Tag, ab dem § 31 Abs 2 in der Fassung mit dem Landesverwaltungsgericht gerechnet wird. -/
def paragraph31Ab : Datum := ⟨2014, 1, 1⟩

/-- § 31 Abs 2: Hat die Behörde binnen sechs Monaten nach dem Einlangen der vollständigen Anträge nicht entschieden, gilt
    das Rechtsgeschäft als genehmigt. Die Funktion setzt voraus, dass keine Entscheidung ergangen ist; Anträge vor
    Vertragsabschluss (§ 9 Abs 3) sind nicht erfasst. -/
def giltAlsGenehmigt (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt einlangen paragraph31Ab then none
  else some (Wertung.nicht (behoerdenfrist einlangen (Datum.plusMonate einlangen 6) tag))

example : giltAlsGenehmigt ⟨2026, 2, 2⟩ ⟨2026, 8, 4⟩ = some .ja ∧ giltAlsGenehmigt ⟨2026, 2, 2⟩ ⟨2026, 8, 3⟩ = some .offen
    ∧ giltAlsGenehmigt ⟨2026, 2, 2⟩ ⟨2026, 8, 2⟩ = some .nein := by decide +kernel

/-- § 21 Abs 1: Aufforderung nach einer Eintragung ohne Genehmigung: Antrag „unverzüglich, längstens aber binnen vier
    Wochen“. Nach der gesetzten oder höchsten Frist ist `nein`; `none` bei einer gesetzten Frist über 28 Tagen. Ob
    innerhalb der Frist „unverzüglich“ eingebracht wurde, ist nicht geprüft. -/
def nachAufforderung (aufforderung tag : Datum) (fristTage : Nat) : Option Wertung :=
  if Datum.lt aufforderung inKraft || decide (28 < fristTage) then none
  else some (antragsfrist aufforderung (Datum.plusTage aufforderung fristTage) tag)

example : nachAufforderung ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ 14 = some .nein
    ∧ nachAufforderung ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ 28 = some .ja
    ∧ nachAufforderung ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ 35 = none := by decide +kernel

/-- § 22 Abs 2: Die Veräußerin oder der Veräußerer kann die Rückabwicklung verweigern, „wenn er weder wusste noch wissen
    musste, dass der Rechtsvorgang einer Genehmigung bedurfte oder dass die Voraussetzungen für die Genehmigung nicht
    vorgelegen sind“. Kannte die Person nur eines von beiden, ist offen, ob das „oder“ eine Unkenntnis genügen lässt. Vorausgesetzt ist, dass das Eigentum schon übertragen und das Geschäft durch Versagung oder
    Fristablauf unwirksam geworden ist. -/
def rueckabwicklungVerweigerbar (kannteErfordernis kannteFehlen : Bool) : Wertung :=
  match kannteErfordernis, kannteFehlen with
  | false, false => .ja
  | true, true => .nein
  | _, _ => .offen

example : rueckabwicklungVerweigerbar false false = .ja ∧ rueckabwicklungVerweigerbar true true = .nein
    ∧ rueckabwicklungVerweigerbar false true = .offen := by decide

/-! ## Zwangsversteigerung (§§ 24 bis 26) -/

/-- Was binnen vier Monaten beim Exekutionsgericht einlangt (§ 24 Abs 2 und 3). -/
inductive Bescheid where
  /-- Keine Genehmigung nötig. -/
  | nichtNoetig
  /-- Genehmigung erteilt. -/
  | erteilt
  /-- Rechtskräftig versagt. -/
  | versagtRechtskraeftig
  /-- Kein Bescheid in der Frist. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 24 Abs 2 und 3: Wird der Zuschlag wirksam, oder ist auf Antrag neu zu versteigern (`false`)? -/
def zuschlagWirksam (antragFristgerecht : Bool) (b : Bescheid) : Bool :=
  antragFristgerecht && b != .versagtRechtskraeftig

theorem schweigen_macht_zuschlag_wirksam : zuschlagWirksam true .keiner = true := by decide

theorem ohne_antrag_neu (b : Bescheid) : zuschlagWirksam false b = false := rfl

/-- § 24 Abs 2: die vier Monate ab Einlangen des Antrags. -/
def bescheidInDerFrist (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt einlangen inKraft then none
  else some (behoerdenfrist einlangen (Datum.plusMonate einlangen 4) tag)

example : bescheidInDerFrist ⟨2026, 2, 2⟩ ⟨2026, 6, 2⟩ = some .ja
    ∧ bescheidInDerFrist ⟨2026, 2, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by decide +kernel

/-- § 25 Abs 2 und 3: Antrag auf Genehmigung oder Negativbestätigung binnen vier Wochen nach der Bekanntmachung. -/
def antragNeuerTermin (bekanntmachung tag : Datum) : Option Wertung := antragRechtzeitig bekanntmachung tag

/-- Seit diesem Tag ist § 25 Abs 2 in der verglichenen Fassung; frühere verlangten einen vollständigen Antrag. -/
def paragraph25Ab : Datum := ⟨2014, 1, 1⟩

/-- § 25 Abs 2: Entscheidet die Behörde über den fristgerechten Antrag nicht binnen acht Wochen (56 Tage), gilt die
    Genehmigung als erteilt. -/
def giltAlsErteilt (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt einlangen paragraph25Ab then none
  else some (Wertung.nicht (behoerdenfrist einlangen (Datum.plusTage einlangen 56) tag))

/-- Am 57. Tag ohne Entscheidung gilt die Genehmigung als erteilt, am 56. noch nicht. -/
theorem schweigen_gilt_als_genehmigung :
    giltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 10, 28⟩ = some .ja ∧ giltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 10, 27⟩ = some .nein := by
  decide +kernel

/-- § 25 Abs 1: Wer im neuen Termin bieten darf. -/
def bietberechtigt (genehmigungOderMitteilung negativbestaetigung : Bool) : Bool :=
  genehmigungOderMitteilung || negativbestaetigung

/-- § 25 Abs 4: Mindestens sechs Monate zwischen Bekanntmachung und neuem Termin. **Lesart:** Der Termin genau sechs Monate nach der Bekanntmachung genügt. -/
def terminAbstandGenuegt (bekanntmachung termin : Datum) : Bool :=
  Datum.le (Datum.plusMonate bekanntmachung 6) termin

example : terminAbstandGenuegt ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = true ∧ terminAbstandGenuegt ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ = false := by
  decide +kernel

/-- § 25 Abs 5: Geringstes Gebot der erneuten Versteigerung in Cent: halber Schätzwert (aufgerundet) seit dem
    19. März 2022; für frühere Versteigerungen `none` (damals § 151 Abs 1 EO). Hat der erste Meistbietende die Anträge
    nicht fristgerecht gestellt, gilt die Exekutionsordnung über die Wiederversteigerung (Abs 8, `none`). Abs 5 verweist auf
    „Abs. 7“, der aber kein Gebot regelt; gemeint ist offenbar Abs 8 (**Lesart**). -/
def geringstesGebotCent (versteigerung : Datum) (schaetzwert : Nat) (ersterAntragVersaeumt : Bool) : Option Nat :=
  if Datum.lt versteigerung halberSchaetzwertAb || ersterAntragVersaeumt then none
  else some ((schaetzwert + 1) / 2)

/-- Schätzwert 250 000 Euro: geringstes Gebot 125 000 Euro; am 18. März 2022 noch nicht geregelt. -/
example : geringstesGebotCent ⟨2026, 5, 4⟩ 25000000 false = some 12500000
    ∧ geringstesGebotCent ⟨2022, 3, 18⟩ 25000000 false = none
    ∧ geringstesGebotCent ⟨2026, 5, 4⟩ 25000000 true = none := by decide +kernel

/-- § 26 Abs 3: Ein Überbot ist zurückzuweisen ohne fristgerechten Antrag oder bei rechtskräftiger Versagung. -/
def ueberbotZurueckweisen (antragFristgerecht : Bool) (b : Bescheid) : Bool := !zuschlagWirksam antragFristgerecht b

example : ueberbotZurueckweisen true .versagtRechtskraeftig = true ∧ ueberbotZurueckweisen true .keiner = false := by
  decide

/-! ## Strafen (§ 34) -/

/-- Die Verwaltungsübertretungen des § 34 Abs 1 lit a bis h. -/
inductive Uebertretung where
  /-- lit a: Antrag nicht fristgerecht. -/
  | antragVersaeumt
  /-- lit b: Verwendungszweck nicht in der Frist oder Nutzung nicht entsprechend. -/
  | zweckNichtErfuellt
  /-- lit c: Zweckänderung vor Ablauf von fünf Jahren. -/
  | zweckGeaendert
  /-- lit d: Ausübung des Rechts vor Genehmigung. -/
  | ausuebungOhneGenehmigung
  /-- lit e: Nutzung trotz Versagung. -/
  | nutzungTrotzVersagung
  /-- lit f: Verbot des § 33. -/
  | verbot33
  /-- lit g: Gebote, Verbote und Auflagen. -/
  | auflagen
  /-- lit h: unrichtige Angaben zur Umgehung. -/
  | unrichtigeAngaben
  deriving DecidableEq, Repr

/-- § 34 Abs 2: Höchste Geldstrafe in Euro. -/
def hoechststrafeEuro : Uebertretung → Nat
  | .antragVersaeumt => 3630
  | _ => 36330

/-- § 34 Abs 2 lit b: Ersatzfreiheitsstrafe bis zu sechs Wochen (Tage); für lit a sagt der Text keine (`none`). -/
def ersatzfreiheitsstrafeTage : Uebertretung → Option Nat
  | .antragVersaeumt => none
  | _ => some 42

/-- Nur die Fristversäumnis ist auf 3 630 Euro beschränkt; alle anderen Fälle haben den höheren Rahmen. -/
theorem nur_versaeumnis_niedrig (u : Uebertretung) : hoechststrafeEuro u = 3630 ↔ u = .antragVersaeumt := by
  cases u <;> decide

/-- § 34 Abs 1 lit c: Ohne Auflage ist eine Änderung des Verwendungszwecks vor Ablauf von fünf Jahren nach dem Erwerb
    strafbar; `ja` in der Frist. -/
def zweckaenderungStrafbar (erwerb aenderung : Datum) (auflagen : Bool) : Option Bool :=
  if Datum.lt erwerb inKraft || auflagen then none
  else some (Datum.le aenderung (Datum.plusJahre erwerb 5))

/-- Erwerb am 10. Juni 2022: die fünf Jahre laufen mit dem Ende des 10. Juni 2027 ab (§ 32 Abs 2 AVG). -/
example : zweckaenderungStrafbar ⟨2022, 6, 10⟩ ⟨2027, 6, 10⟩ false = some true
    ∧ zweckaenderungStrafbar ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ false = some false := by decide +kernel

/-- § 34 Abs 4: Das strafbare Verhalten endet bei lit a mit der Antragstellung, sonst mit der Beendigung; `none`:
    es dauert an. -/
def strafbaresVerhaltenEndet (u : Uebertretung) (antragGestellt beendet : Option Datum) : Option Datum :=
  match u with
  | .antragVersaeumt => antragGestellt
  | _ => beendet

theorem dauert_ohne_antrag_an (b : Option Datum) :
    strafbaresVerhaltenEndet .antragVersaeumt none b = none := rfl

example : strafbaresVerhaltenEndet .auflagen none (some ⟨2026, 1, 5⟩) = some ⟨2026, 1, 5⟩ := rfl

end AustrianLawLean.KGVG.Verfahren
