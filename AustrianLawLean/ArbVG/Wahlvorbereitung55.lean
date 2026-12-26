import AustrianLawLean.ArbVG.Wahlrecht
import AustrianLawLean.AVG.Fristen

/-!
# Wahlvorstand, Wahlvorschläge und Tätigkeitsdauer nach einer Anfechtung (§§ 52, 53, 55, 61 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 52 (`NOR40229115`), § 53 (`NOR40123091`),
§ 55 (`NOR40123092`), § 61 (`NOR40188837`).

Ergänzt `ArbVG.Wahlrecht` (Wahlrecht, Unterschriften, Ende der Tätigkeitsdauer).

Zitate:
* **§ 53 Abs 4 Satz 2 ArbVG:** „Mindestens drei Viertel der Betriebsratsmitglieder müssen Arbeitnehmer des Betriebes sein.“
* **§ 55 Abs 1 Satz 1 ArbVG:** „Der Wahlvorstand hat nach seiner Bestellung die Wahl unverzüglich vorzubereiten und innerhalb von vier Wochen durchzuführen.“
* **§ 61 Abs 2 Satz 2 ArbVG:** „Dies gilt nicht, wenn die Tätigkeitsdauer des früheren Betriebsrates gemäß § 62 vorzeitig geendet hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage; dieses Modul stützt keinen Satz auf eine Entscheidung.

## Befunde

* **Wahlvorstand (`wahlvorstand_beispiele`):** Vier Wochen für die Wahl, nach acht Wochen ist ein säumiger Wahlvorstand zu entheben.
* **Externe (`externe_beispiele`):** Funktionäre der Berufsvereinigung sind erst ab vier Mandaten wählbar und höchstens ein Viertel.
* **Weiterführen (`dauer_beispiele`):** Der frühere Betriebsrat führt höchstens drei Monate weiter, der angefochtene bis zur Rechtskraft.

**Annahmen:** Wochen und Monate werden mit §§ 32, 33 AVG (§ 169 ArbVG) gerechnet. Wird die Ungültigkeitserklärung durch Konstituierung oder Fristablauf
abgelöst, endet die Weiterführung am früheren Tag.

## Nicht modelliert

* Die Wahlordnung mit ihren Förmlichkeiten (`ArbVG.Wahlverfahren51`) und das Gerichtsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 53, 55, 61 ArbVG | `wahlvorstand_beispiele`, `externe_beispiele`, `dauer_beispiele`

namespace AustrianLawLean.ArbVG.Wahlvorbereitung55

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 53 Externe und Saisonbetrieb -/

/-- **§ 53 Abs 4 Satz 1 bis 3:** Ist die Zahl `externe` von Funktionären der Berufsvereinigung im Betriebsrat zulässig? Erst ab vier Mandaten, mindestens
drei Viertel Arbeitnehmer des Betriebs, und keiner gehört schon einem anderen Betriebsrat an.
@key p53/abs4/satz1
@key p53/abs4/satz2
@key p53/abs4/satz3 -/
def externeZulaessig (mandate externe : Nat) (schonInAnderemBetriebsrat : Bool) : Bool :=
  externe == 0 || (decide (4 ≤ mandate) && decide (3 * mandate ≤ 4 * (mandate - externe)) && !schonInAnderemBetriebsrat)

/-- **§ 53 Abs 6:** Ist es ein Saisonbetrieb? Er arbeitet der Art nach nur zu bestimmten Jahreszeiten oder regelmäßig zeitweise erheblich verstärkt.
@key p53/abs6 -/
def saisonbetrieb (nurZuBestimmtenJahreszeiten regelmaessigErheblichVerstaerkt : Wertung) : Wertung :=
  oder nurZuBestimmtenJahreszeiten regelmaessigErheblichVerstaerkt

/-- **§ 52 Abs 2:** Gehört die Person bei getrennten Betriebsräten zur wählenden Gruppe? Nur dann ist sie wahlberechtigt; bei gemeinsamem Betriebsrat
kommt es darauf nicht an.
@key p52/abs2 -/
def gruppeGenuegt (getrennteWahl gleicheGruppe : Bool) : Bool := !getrennteWahl || gleicheGruppe

/-! ## § 55 -/

/-- **§ 55 Abs 1 Satz 1:** Letzter Tag, an dem die Wahl durchzuführen ist: vier Wochen nach der Bestellung.
@key p55/abs1/satz1 -/
def wahlDurchfuehrenBis (k : AVG.Fristen.Kalender) (bestellung : Datum) : Datum := Datum.ofTag (AVG.Fristen.fristEndeWochen k bestellung.toTag 4)

/-- Aufgaben des Wahlvorstands nach § 55 Abs 2. -/
inductive Wahlaufgabe where
  | waehlerlisteVerfassen
  | waehlerlisteAuflegen
  | kundmachung
  | einwendungen
  | briefwahl
  | vorschlaegeEntgegennehmen
  | vorschlaegeEntscheiden
  deriving DecidableEq, Repr

/-- **§ 55 Abs 2 Satz 1 bis 3:** Welche Aufgaben sind noch offen?
@key p55/abs2/satz1
@key p55/abs2/satz2
@key p55/abs2/satz3 -/
def offeneAufgaben (erledigt : List Wahlaufgabe) : List Wahlaufgabe :=
  [.waehlerlisteVerfassen, .waehlerlisteAuflegen, .kundmachung, .einwendungen, .briefwahl, .vorschlaegeEntgegennehmen,
    .vorschlaegeEntscheiden].filter (fun a => !erledigt.contains a)

/-- **§ 55 Abs 3:** Schuldet der Betriebsinhaber dem Wahlvorstand die Verzeichnisse noch? Sie sind rechtzeitig zur Verfügung zu stellen.
@key p55/abs3 -/
def verzeichnisseVerletzt (rechtzeitigUebergeben : Wertung) : Wertung := nicht rechtzeitigUebergeben

/-- **§ 55 Abs 4 Satz 1:** Ist der Wahlvorschlag richtig eingebracht? Schriftlich und beim Wahlvorstand.
@key p55/abs4/satz1
@nicht-modelliert p55/abs4a: Soll-Bestimmung zur Vertretung der Geschlechter ohne Rechtsfolge. -/
def vorschlagEingebracht (schriftlich beimWahlvorstand : Bool) : Bool := schriftlich && beimWahlvorstand

/-- **§ 55 Abs 4 Satz 6:** Kann eine Unterschrift zurückgezogen werden? Nach der Überreichung nicht; davor regelt das Gesetz nichts.
@key p55/abs4/satz6 -/
def unterschriftZurueckziehbar (ueberreicht : Bool) : Wertung := if ueberreicht then nein else offen

/-- **§ 55 Abs 4 Satz 7:** Sind zugelassene Wahlvorschläge noch im Betrieb aufzulegen?
@key p55/abs4/satz7 -/
def auflegenOffen (zugelassen aufgelegt : Bool) : Bool := zugelassen && !aufgelegt

/-- **§ 55 Abs 5 Satz 1:** Ist der Wahlvorstand zu entheben? Wenn er die Pflichten aus Abs 1 acht Wochen nach der Bestellung nicht oder nur
unzureichend erfüllt hat.
@key p55/abs5/satz1 -/
def wahlvorstandZuEntheben (k : AVG.Fristen.Kalender) (bestellung heute : Datum) (ausreichendErfuellt : Wertung) : Wertung :=
  und (ofBool ((Datum.ofTag (AVG.Fristen.fristEndeWochen k bestellung.toTag 8)).lt heute)) (nicht ausreichendErfuellt)

/-- Wer die Versammlung einberufen will. -/
inductive Einberufer where
  | arbeitnehmerDesBetriebs
  | berufsvereinigung
  | interessenvertretung
  | betriebsinhaber
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 55 Abs 5 Satz 2:** Darf er die Versammlung nach der Enthebung einberufen?
@key p55/abs5/satz2 -/
def darfNachEnthebungEinberufen : Einberufer → Bool
  | .arbeitnehmerDesBetriebs => true
  | .berufsvereinigung => true
  | .interessenvertretung => true
  | _ => false

/-- **§ 55 Abs 5 Satz 3:** Hat die einberufene Versammlung noch einen neuen Wahlvorstand zu bestellen?
@key p55/abs5/satz3 -/
def neuerWahlvorstandOffen (nachEnthebungEinberufen bestellt : Bool) : Bool := nachEnthebungEinberufen && !bestellt

/-- **§ 55 Abs 1 Satz 2 mit § 116:** Steht einem Mitglied des Wahlvorstands Freizeit unter Fortzahlung des Entgelts zu? Soweit sie zur Erfüllung seiner
Obliegenheiten erforderlich ist (§ 116 gilt sinngemäß); die §§ 115 und 116 gelten auch sonst sinngemäß, die Verschwiegenheit rechnet
`Betriebsratsmandat115.verschwiegenheit`.
@key p55/abs1/satz2 -/
def wahlvorstandFreizeit (mitgliedDesWahlvorstands : Bool) (fuerObliegenheitenErforderlich : Wertung) : Wertung :=
  und (ofBool mitgliedDesWahlvorstands) fuerObliegenheitenErforderlich

/-! ## § 61 -/

/-- **§ 61 Abs 1 Satz 1:** Ende der regulären Tätigkeitsdauer: fünf Jahre ab dem Beginn.
@key p61/abs1/satz1 -/
def taetigkeitsAblauf (beginn : Datum) : Datum := beginn.plusJahre 5

/-- **§ 61 Abs 1 Satz 2:** Beginn der Tätigkeitsdauer: die Konstituierung; liegt sie vor dem Ablauf der früheren Tätigkeitsdauer, dieser Ablauf.
@key p61/abs1/satz2 -/
def taetigkeitsBeginn (konstituierung : Datum) (ablaufFrueherer : Option Datum) : Datum :=
  match ablaufFrueherer with
  | none => konstituierung
  | some a => if konstituierung.lt a then a else konstituierung

/-- Früherer Tag von zweien. -/
def frueher (a b : Datum) : Datum := if b.lt a then b else a

/-- **§ 61 Abs 2 Satz 1 und 2:** Bis wann führt der frühere Betriebsrat nach einer Ungültigkeitserklärung weiter? Bis zur Konstituierung des neuen,
höchstens drei Monate ab der Erklärung; nicht, wenn seine Tätigkeitsdauer vorzeitig nach § 62 geendet hat (`none`).
@key p61/abs2/satz1
@key p61/abs2/satz2 -/
def fruehererFuehrtBis (k : AVG.Fristen.Kalender) (erklaert : Datum) (neuKonstituiert : Option Datum) (vorzeitigGeendet : Bool) : Option Datum :=
  if vorzeitigGeendet then none
  else
    let grenze := Datum.ofTag (AVG.Fristen.fristEndeMonate k erklaert 3)
    some (match neuKonstituiert with
      | none => grenze
      | some n => frueher n grenze)

/-- **§ 61 Abs 2a Satz 1 und 3:** Bis wann setzt der Betriebsrat, dessen Wahl ein erstes Urteil für ungültig erklärt hat, seine Tätigkeit fort? Bis zur
Rechtskraft, längstens bis zum Ablauf der fünfjährigen Dauer, mit einer neuen Wahl bis zu deren Konstituierung.
@key p61/abs2a/satz1
@key p61/abs2a/satz3
@nicht-modelliert p61/abs2a/satz2: Verweis auf das Einberufungsrecht des § 45 Abs 2. -/
def angefochtenerFuehrtBis (ablaufFuenfJahre : Datum) (rechtskraft neuKonstituiert : Option Datum) : Datum :=
  let a := match rechtskraft with
    | none => ablaufFuenfJahre
    | some r => frueher r ablaufFuenfJahre
  match neuKonstituiert with
  | none => a
  | some n => frueher n a

/-- **§ 61 Abs 3:** Bleibt eine Handlung des Betriebsrats gültig, obwohl die Wahl später aufgehoben wird? Die nach Beginn der Tätigkeitsdauer gesetzten ja
(die Aufhebung ändert nichts); für andere sagt die Bestimmung nichts.
@key p61/abs3 -/
def handlungGueltig (nachBeginnGesetzt : Bool) (sonstGueltig : Wertung) : Wertung := if nachBeginnGesetzt then sonstGueltig else offen

/-! ## Beispiele -/

theorem externe_beispiele :
    externeZulaessig 3 1 false = false ∧ externeZulaessig 4 1 false = true ∧ externeZulaessig 4 2 false = false ∧
    externeZulaessig 8 2 false = true ∧ externeZulaessig 8 3 false = false ∧ externeZulaessig 8 2 true = false ∧
    externeZulaessig 2 0 false = true ∧
    gruppeGenuegt true true = true ∧ gruppeGenuegt true false = false ∧ gruppeGenuegt false false = true ∧
    saisonbetrieb ja nein = ja ∧ saisonbetrieb nein ja = ja ∧ saisonbetrieb nein nein = nein ∧ saisonbetrieb offen nein = offen := by
  decide

theorem wahlvorstand_beispiele :
    wahlDurchfuehrenBis kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ ∧
    offeneAufgaben [] = [.waehlerlisteVerfassen, .waehlerlisteAuflegen, .kundmachung, .einwendungen, .briefwahl, .vorschlaegeEntgegennehmen,
      .vorschlaegeEntscheiden] ∧
    offeneAufgaben [.waehlerlisteVerfassen, .waehlerlisteAuflegen, .kundmachung, .einwendungen, .briefwahl] =
      [.vorschlaegeEntgegennehmen, .vorschlaegeEntscheiden] ∧
    verzeichnisseVerletzt ja = nein ∧ verzeichnisseVerletzt nein = ja ∧
    vorschlagEingebracht true true = true ∧ vorschlagEingebracht false true = false ∧ vorschlagEingebracht true false = false ∧
    unterschriftZurueckziehbar true = nein ∧ unterschriftZurueckziehbar false = offen ∧
    auflegenOffen true false = true ∧ auflegenOffen true true = false ∧ auflegenOffen false false = false ∧
    wahlvorstandZuEntheben kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ nein = nein ∧
    wahlvorstandZuEntheben kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ nein = ja ∧
    wahlvorstandZuEntheben kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ ja = nein ∧
    darfNachEnthebungEinberufen .arbeitnehmerDesBetriebs = true ∧ darfNachEnthebungEinberufen .berufsvereinigung = true ∧
    darfNachEnthebungEinberufen .interessenvertretung = true ∧ darfNachEnthebungEinberufen .betriebsinhaber = false ∧
    wahlvorstandFreizeit true ja = ja ∧ wahlvorstandFreizeit false ja = nein ∧ wahlvorstandFreizeit true nein = nein ∧
    wahlvorstandFreizeit true offen = offen ∧
    neuerWahlvorstandOffen true false = true ∧ neuerWahlvorstandOffen true true = false ∧ neuerWahlvorstandOffen false false = false := by
  decide +kernel

theorem dauer_beispiele :
    taetigkeitsAblauf ⟨2026, 3, 2⟩ = ⟨2031, 3, 2⟩ ∧
    taetigkeitsBeginn ⟨2026, 3, 2⟩ (some ⟨2026, 4, 1⟩) = ⟨2026, 4, 1⟩ ∧ taetigkeitsBeginn ⟨2026, 5, 4⟩ (some ⟨2026, 4, 1⟩) = ⟨2026, 5, 4⟩ ∧
    taetigkeitsBeginn ⟨2026, 3, 2⟩ none = ⟨2026, 3, 2⟩ ∧
    fruehererFuehrtBis kalender2026 ⟨2026, 3, 2⟩ none false = some ⟨2026, 6, 2⟩ ∧
    fruehererFuehrtBis kalender2026 ⟨2026, 3, 2⟩ (some ⟨2026, 4, 1⟩) false = some ⟨2026, 4, 1⟩ ∧
    fruehererFuehrtBis kalender2026 ⟨2026, 3, 2⟩ none true = none ∧
    angefochtenerFuehrtBis ⟨2030, 3, 1⟩ none none = ⟨2030, 3, 1⟩ ∧
    angefochtenerFuehrtBis ⟨2030, 3, 1⟩ (some ⟨2027, 1, 1⟩) none = ⟨2027, 1, 1⟩ ∧
    angefochtenerFuehrtBis ⟨2030, 3, 1⟩ (some ⟨2027, 1, 1⟩) (some ⟨2026, 9, 1⟩) = ⟨2026, 9, 1⟩ ∧
    angefochtenerFuehrtBis ⟨2030, 3, 1⟩ (some ⟨2031, 1, 1⟩) none = ⟨2030, 3, 1⟩ ∧
    handlungGueltig true ja = ja ∧ handlungGueltig true nein = nein ∧ handlungGueltig false ja = offen := by
  decide +kernel

end AustrianLawLean.ArbVG.Wahlvorbereitung55
