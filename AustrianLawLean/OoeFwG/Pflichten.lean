import AustrianLawLean.OoeFwG.Mitglieder
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Feuerwehrgesetz 2015: Kostenersatz, Entschädigung, Dienststrafen und Verwaltungsstrafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Feuerwehrgesetz 2015 (LGBl. Nr. 104/2014; Gesetzesnummer 20000798), Gesamtfassung abgerufen am
25. Dezember 2026, letzte Änderung LGBl. Nr. 44/2026. Dokumente: § 6 `LOO40026870`, § 21 `LOO40025504`,
§ 22 `LOO40026873`, § 51 `LOO40025527`.

## Geltungsbeginn

§§ 6 und 22 gelten in der modellierten Fassung seit 1. Juli 2026 (LGBl. Nr. 44/2026), §§ 21 und 51 seit 1. Dezember 2024.
Die Funktionen mit Stichtag geben für frühere Tage `none`. § 6 Abs 6 (Verwendung der Einnahmen) kam 2026 dazu, die
Ersatzpflichten der Abs 1 bis 3 sind gleich geblieben; § 22 Abs 2 Z 4 (Entzug von Berechtigungen, insbesondere des
Wahlrechts) kam 2026 dazu.

**§ 6 Abs 1 Oö. FWG 2015 (Auszug):** „Die Kosten für im Rahmen von Einsätzen gemäß Abs. 1 Z 1 und 2 nach den Grundsätzen
der Notwendigkeit und Zweckmäßigkeit verbrauchten Sondereinsatzmittel und Verbrauchsgüter (zB Schaummittel, Löschpulver,
Löschgase, Atemfilter, Atemluft, Bindemittel für Chemikalien, Öl usw.) sind jedenfalls zu ersetzen.“
**§ 21 Abs 2 Oö. FWG 2015 (Auszug):** „… längstens jedoch 14 Tage nach Beendigung des Einsatzes, der Übung oder der
Ausbildungs- und Bildungsveranstaltung … zu beantragen.“

## Lesarten

* **Sondereinsatzmittel bei Bränden:** Satz 2 des § 6 Abs 1 verlangt ihren Ersatz „jedenfalls“ auch dort, wo Z 1 und 2
  die sonstigen Kosten freistellen. Wer ersatzpflichtig ist, sagt der Satz nicht ausdrücklich; das Modell nimmt die
  Person, in deren Interesse die Feuerwehr tätig wird (Satz 1).
* **14 Tage:** Der Ersatz der Sachschäden ist im ordentlichen Rechtsweg zu entscheiden; fällt das Ende auf einen freien
  Tag, ist offen, welche Regel verschiebt (`rechtzeitigAvgOderArt5`).
* **Ein Jahr (§ 21 Abs 1):** Wann das Jahr beginnt, sagt der Text nicht; der Beginn ist Eingabe.

## Nicht modelliert

* § 6 Abs 4 und 5 (Betriebsfeuerwehr, Gebührenordnung), § 5 (Kostentragung), die Höhe der Kosten und die Kürzung nach
  § 1304 ABGB.
* § 21 Abs 3 und 4 außer der Mindestversicherungssumme, § 22 Abs 6 und 7, §§ 47 (Disziplinarstrafgewalt), 49 bis 50d.

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 in den Entscheidungstexten (Suchworte ‚Oö. Feuerwehrgesetz‘ oder ‚Oö.
FWG‘: VwGH 2, LVwG 1, ordentliche Gerichte 8, VfGH 0 Treffer). Die Treffer betreffen die früheren Gesetze, andere
Bestimmungen oder die Unfallversicherung; keine legt die hier modellierten Regeln aus. Das Modell folgt dem Wortlaut.

## Befunde

* **Sondereinsatzmittel trotz Brand (`schaummittel_beim_brand`).**
* **Wahlrecht als Dienststrafe (`wahlrecht_neu_alt`):** in der modellierten Fassung seit 1. Juli 2026; für davor sagt
  das Modell nichts.
-/

-- Modultabelle: §§ 6, 21, 22, 51 Oö. FWG 2015 (Kostenersatz, Verdienstentgang, Sachschaden, Dienststrafen, Strafrahmen) | `schaummittel_beim_brand`, `wahlrecht_neu_alt`, `sachschaden_frist`

namespace AustrianLawLean.OoeFwG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.OoeFwG.Mitglieder

structure Einsatzlage where
  inInteresse : Bool
  anderesGesetz : Bool
  /-- Z 1 oder 2: Brand oder Abwendung von Brandgefahr. -/
  brandOderBrandgefahr : Wertung
  /-- Z 3: Elementarereignis mit Erstmaßnahmen, Z 4: Rettung bei Unfällen und Notfällen. -/
  elementarOderRettung : Wertung
  vorsatzOderGrobeFahrlaessigkeit : Wertung := .offen
  ohneHinreichendenGrund : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Satz 1: Ersatz der übrigen Kosten durch den, in dessen Interesse die Feuerwehr tätig wird. Legt ein anderes
Gesetz etwas fest („soweit gesetzlich nichts anderes festgelegt ist“), sagt § 6 nicht, ob zu zahlen ist: `offen`. -/
def ersatzKosten (l : Einsatzlage) : Wertung :=
  if l.anderesGesetz then .offen else
  Wertung.und (Wertung.ofBool l.inInteresse)
    (Wertung.nicht (Wertung.oder l.brandOderBrandgefahr l.elementarOderRettung))

/-- § 6 Abs 1 Satz 2: verbrauchte Sondereinsatzmittel und Verbrauchsgüter bei Z 1 und 2 sind jedenfalls zu ersetzen,
wenn notwendig und zweckmäßig. `nein` heißt nur, dass es keinen gesonderten Ersatz nach Satz 2 gibt (sonst sind die Mittel
Teil der Kosten nach Satz 1); dass ohne Interesse niemand zahlt, ist eine Lesart. -/
def ersatzSondermittel (l : Einsatzlage) (notwendigZweckmaessig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool l.inInteresse) (Wertung.und l.brandOderBrandgefahr notwendigZweckmaessig)

/-- § 6 Abs 2: Ersatz von Kosten und Schäden durch den Verursacher. -/
def ersatzVerursacher (l : Einsatzlage) : Wertung :=
  Wertung.oder l.vorsatzOderGrobeFahrlaessigkeit l.ohneHinreichendenGrund

/-- § 6 Abs 3: Die Gemeinde des Einsatzortes ersetzt der pflichtbereichsfremden Feuerwehr die Sondereinsatzmittel, wenn
der Einsatz auf Anordnung erfolgte und kein Dritter nach Abs 1 oder 2 ersatzpflichtig ist. -/
def gemeindeErsatz (pflichtbereichsfremd aufAnordnung : Bool) (dritterPflichtig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (pflichtbereichsfremd && aufAnordnung)) (Wertung.nicht dritterPflichtig)

/-- § 21 Abs 1: Verdienstentgang **kann** auf Antrag ersetzt werden, nur bei Einsätzen ohne Kostenverrechnung nach § 6
Abs 1 oder 2 (`true` ist eine Befugnis der Standortgemeinde, kein Anspruch). -/
def verdienstentgangMoeglich (antrag kostenVerrechnet : Bool) : Bool := antrag && !kostenVerrechnet

/-- § 21 Abs 1 Satz 2: Antrag binnen eines Jahres ab `beginn` (Lesart: Beginn ist Eingabe); an freien Tagen offen,
welche Regel verschiebt. Kein Stichtag; ob die Unterbrechung nach dem COVID-19-VwBG 2020 diesen Antrag erfasst, ist nicht geprüft. -/
def verdienstAntragRechtzeitig (beginn antrag : Datum) : Wertung :=
  rechtzeitigAvgOderArt5 (Datum.plusJahre beginn 1) antrag

/-- § 21 Abs 2: Anspruch auf Ersatz persönlicher Sachschäden ohne eigenes Verschulden. -/
def sachschadenAnspruch (ohneVerschulden imDienst : Bool) : Bool := ohneVerschulden && imDienst

/-- § 21 Abs 2 Satz 2: Antrag längstens 14 Tage nach Beendigung; rechtzeitig nach der Lesart, ob das Ende an einem
freien Tag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb rückt.
`ja` heißt nur „innerhalb der Höchstfrist“; das zusätzliche „unverzüglich“ ist nicht geprüft.
Vor dem 1. Dezember 2024 (Fassung des § 21) `none`. -/
def sachschadenRechtzeitig (ende antrag : Datum) : Option Wertung :=
  if Datum.lt ende giltAbNovelle2024 then none else
  some (rechtzeitigAvgOderArt5 (Datum.plusTage ende 14) antrag)

/-- § 21 Abs 3: Mindestversicherungssumme der Haftpflichtversicherung in Cent. -/
def mindestversicherungCent : Nat := 300000000

inductive Feuerwehrart where
  | freiwillige
  | berufs
  | betriebs
  deriving DecidableEq, Repr

inductive Dienststrafe where
  | verwarnung
  | verweis
  | dienstgradEntzug
  /-- § 22 Abs 2 Z 4: Entzug der Berechtigungen, insbesondere des Wahlrechts (seit 2026). -/
  | berechtigungsEntzug
  | ausschluss
  deriving DecidableEq, Repr

/-- § 22 Abs 2 bis 4: welche Strafen es für welche Art der Feuerwehr gibt. Vor dem 1. Juli 2026 `none`. -/
def strafeVorgesehen (art : Feuerwehrart) (s : Dienststrafe) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAbNovelle2026 then none else
  some (match art, s with
    | _, .verwarnung | _, .verweis => true
    | .freiwillige, _ => true
    | .betriebs, .dienstgradEntzug => true
    | _, _ => false)

/-- § 22 Abs 4 Z 3: Die Aberkennung des Dienstgrades bei Betriebsfeuerwehren nur, wenn der Betrieb die Mitgliedschaft
nicht aufhebt. -/
def dienstgradEntzugBetrieb (mitgliedschaftAufgehoben : Bool) : Bool := !mitgliedschaftAufgehoben

/-- § 22 Abs 5: Verhängt die Kommandantin bzw. der Kommandant (`true`) oder das Kommando (`false`)? Bei Berufs- und
Betriebsfeuerwehren stets der Kommandant. -/
def zustaendigKommandant (art : Feuerwehrart) (s : Dienststrafe) : Bool :=
  art != .freiwillige || s == .verwarnung || s == .verweis

/-- § 51 Abs 2: Geldstrafe bis 360 Euro (in Cent). Vor dem 1. Dezember 2024 `none`. -/
def hoechststrafe (tat : Datum) : Option Nat := if Datum.lt tat giltAbNovelle2024 then none else some 36000

/-! ## Sätze -/

private def brand : Einsatzlage := ⟨true, false, .ja, .nein, .nein, .nein⟩

/-- **Schaummittel beim Brand:** die sonstigen Kosten sind frei, die verbrauchten Sondereinsatzmittel nicht. -/
theorem schaummittel_beim_brand :
    ersatzKosten brand = .nein ∧ ersatzSondermittel brand .ja = .ja ∧ ersatzVerursacher brand = .nein := by decide

/-- Ohne Ausnahme sind die Kosten zu ersetzen, die Sondereinsatzmittel nach Satz 2 aber nicht gesondert. -/
theorem sonstiger_einsatz :
    ersatzKosten { brand with brandOderBrandgefahr := .nein } = .ja ∧
    ersatzSondermittel { brand with brandOderBrandgefahr := .nein } .ja = .nein ∧
    ersatzKosten { brand with brandOderBrandgefahr := .nein, inInteresse := false } = .nein ∧
    ersatzKosten { brand with brandOderBrandgefahr := .nein, anderesGesetz := true } = .offen := by decide

/-- Grob fahrlässig verursachte Einsätze werden auch bei Brand ersetzt. -/
theorem fahrlaessig_ersetzt (l : Einsatzlage) (h : l.vorsatzOderGrobeFahrlaessigkeit = .ja) :
    ersatzVerursacher l = .ja := by
  unfold ersatzVerursacher
  rw [h]
  cases l.ohneHinreichendenGrund <;> rfl

example : ersatzVerursacher ⟨true, false, .ja, .nein, .ja, .nein⟩ = .ja ∧
    gemeindeErsatz true true .nein = .ja ∧ gemeindeErsatz true true .ja = .nein ∧ gemeindeErsatz true false .nein = .nein ∧
    gemeindeErsatz false true .nein = .nein ∧ gemeindeErsatz true true .offen = .offen := by decide

example : verdienstentgangMoeglich true false = true ∧ verdienstentgangMoeglich true true = false ∧
    verdienstentgangMoeglich false false = false ∧ verdienstAntragRechtzeitig ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = .ja ∧
    verdienstAntragRechtzeitig ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = .nein ∧
    sachschadenAnspruch true true = true ∧ sachschadenAnspruch false true = false ∧
    mindestversicherungCent = 300000000 := by decide +kernel

/-- **14 Tage:** Einsatzende am 11. Dezember 2026, rechnerisches Ende 25. Dezember (Christtag, Freitag): bis zum 28.
rechtzeitig, am 29. verspätet. -/
theorem sachschaden_frist :
    sachschadenRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩ = some .ja ∧
    sachschadenRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩ = some .nein ∧
    sachschadenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    sachschadenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    sachschadenRechtzeitig ⟨2024, 11, 30⟩ ⟨2024, 12, 2⟩ = none := by decide +kernel

/-- **Wahlrechtsentzug** gibt es als Dienststrafe seit 1. Juli 2026, nur in Freiwilligen Feuerwehren. -/
theorem wahlrecht_neu_alt :
    strafeVorgesehen .freiwillige .berechtigungsEntzug ⟨2026, 7, 1⟩ = some true ∧
    strafeVorgesehen .freiwillige .berechtigungsEntzug ⟨2026, 6, 30⟩ = none ∧
    strafeVorgesehen .berufs .berechtigungsEntzug ⟨2026, 7, 1⟩ = some false ∧
    strafeVorgesehen .berufs .dienstgradEntzug ⟨2026, 7, 1⟩ = some false ∧
    strafeVorgesehen .betriebs .dienstgradEntzug ⟨2026, 7, 1⟩ = some true ∧
    strafeVorgesehen .betriebs .ausschluss ⟨2026, 7, 1⟩ = some false ∧
    strafeVorgesehen .berufs .verweis ⟨2026, 7, 1⟩ = some true := by decide

example : zustaendigKommandant .freiwillige .verweis = true ∧ zustaendigKommandant .freiwillige .ausschluss = false ∧
    zustaendigKommandant .betriebs .dienstgradEntzug = true ∧ dienstgradEntzugBetrieb false = true ∧
    dienstgradEntzugBetrieb true = false := by decide

example : hoechststrafe ⟨2026, 1, 1⟩ = some 36000 ∧ hoechststrafe ⟨2024, 1, 1⟩ = none := by decide

end AustrianLawLean.OoeFwG.Pflichten
