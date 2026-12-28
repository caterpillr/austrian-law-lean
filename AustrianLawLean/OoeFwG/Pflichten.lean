import AustrianLawLean.OoeFwG.Mitglieder
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Flurverfassung.Fristen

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
  die sonstigen Kosten freistellen. Wer ersatzpflichtig ist, sagt der Satz nicht ausdrücklich. Wird die Feuerwehr im
  Interesse einer Person tätig (Satz 1), nimmt das Modell diese als Schuldnerin; ohne solches Interesse ist `offen`.
* **Verdienstentgang-Antrag und COVID-19 2020 (§ 21 Abs 1):** Ob der Antrag bei der Standortgemeinde ein
  verfahrenseinleitender Antrag nach § 2 Abs 1 Z 1 COVID-19-VwBG oder eine Frist in einem anhängigen Verfahren nach § 1
  Abs 1 ist (§ 6 Abs 1 betrifft nur Verwaltungsgerichte), ist offen; darum rechnet das Modell beide Enden (`mitCovid2020`).
* **14 Tage:** Der Ersatz der Sachschäden ist im ordentlichen Rechtsweg zu entscheiden; fällt das Ende auf einen freien
  Tag, ist offen, welche Regel verschiebt (`rechtzeitigAvgOderArt5`).
* **Ein Jahr (§ 21 Abs 1):** Wann das Jahr beginnt, sagt der Text nicht; der Beginn ist Eingabe.

## Nicht modelliert

* § 6 Abs 4 und 5 (Betriebsfeuerwehr, Gebührenordnung), § 5 (Kostentragung), die Höhe der Kosten und die Kürzung nach
  § 1304 ABGB.
* § 21 Abs 3 und 4 außer der Mindestversicherungssumme, § 22 Abs 6 und 7, § 47 außer der Zuständigkeit (`OoeFwG.Funktionen`), §§ 49 bis 50d.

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
Teil der Kosten nach Satz 1). Wird die Feuerwehr in niemandes Interesse tätig, nennt Satz 2 keinen Schuldner: `offen`. -/
def ersatzSondermittel (l : Einsatzlage) (notwendigZweckmaessig : Wertung) : Wertung :=
  Wertung.und (Wertung.und l.brandOderBrandgefahr notwendigZweckmaessig) (if l.inInteresse then .ja else .offen)

/-- § 6 Abs 2: Ersatz von Kosten und Schäden durch den Verursacher. -/
def ersatzVerursacher (l : Einsatzlage) : Wertung :=
  Wertung.oder l.vorsatzOderGrobeFahrlaessigkeit l.ohneHinreichendenGrund

/-- § 6 Abs 3: Die Gemeinde des Einsatzortes ersetzt der pflichtbereichsfremden Feuerwehr die Sondereinsatzmittel, wenn
der Einsatz auf Anordnung erfolgte und kein Dritter nach Abs 1 oder 2 ersatzpflichtig ist. -/
def gemeindeErsatz (pflichtbereichsfremd aufAnordnung : Bool) (dritterPflichtig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (pflichtbereichsfremd && aufAnordnung)) (Wertung.nicht dritterPflichtig)

inductive Feuerwehrart where
  | freiwillige
  | berufs
  | betriebs
  deriving DecidableEq, Repr

/-- Wobei der Schaden oder der Verdienstentgang eingetreten ist (§ 21 Abs 1 und 2). -/
inductive Anlass where
  | einsatz
  | angeordneteUebung
  /-- Ausbildungs- oder Bildungsveranstaltung im Rahmen des Feuerwehrdienstes. -/
  | bildung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Mitglieder der Freiwilligen Feuerwehren **kann** der Verdienstentgang auf Antrag ersetzt werden, nur bei
Einsätzen ohne Kostenverrechnung nach § 6 Abs 1 oder 2 (`true` ist eine Befugnis der Standortgemeinde, kein Anspruch). -/
def verdienstentgangMoeglich (art : Feuerwehrart) (anlass : Anlass) (antrag kostenVerrechnet : Bool) : Bool :=
  art == .freiwillige && anlass == .einsatz && antrag && !kostenVerrechnet

/-- § 21 Abs 1 Satz 2: Antrag binnen eines Jahres ab `beginn` (Lesart: Beginn ist Eingabe); an freien Tagen offen,
welche Regel verschiebt. Kein Stichtag. Berührt die Frist die Zeit vom 22. März bis 30. April 2020, liegt das Ende
zwischen dem ungehemmten und dem der ab dem 1. Mai 2020 neu laufenden Frist (Lesart im Dateikopf). -/
def verdienstAntragRechtzeitig (beginn antrag : Datum) : Wertung :=
  (Flurverfassung.Fristen.mitCovid2020 beginn fun b => endeAvgOderArt5 (Datum.plusJahre b 1)).rechtzeitig antrag.toTag

/-- § 21 Abs 2: Anspruch auf Ersatz persönlicher Sachschäden ohne eigenes Verschulden, für Mitglieder Freiwilliger
Feuerwehren und Betriebsfeuerwehren bei Einsätzen, angeordneten Übungen und Ausbildungs- und
Bildungsveranstaltungen. -/
def sachschadenAnspruch (art : Feuerwehrart) (anlass : Anlass) (ohneVerschulden : Bool) : Bool :=
  art != .berufs && anlass != .sonstiger && ohneVerschulden

/-- § 21 Abs 2 Satz 2: Antrag längstens 14 Tage nach Beendigung; rechtzeitig nach der Lesart, ob das Ende an einem
freien Tag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb rückt.
`ja` heißt nur „innerhalb der Höchstfrist“; das zusätzliche „unverzüglich“ ist nicht geprüft.
Vor dem 1. Dezember 2024 (Fassung des § 21) `none`. -/
def sachschadenRechtzeitig (ende antrag : Datum) : Option Wertung :=
  if Datum.lt ende giltAbNovelle2024 then none else
  some (rechtzeitigAvgOderArt5 (Datum.plusTage ende 14) antrag)

/-- § 21 Abs 3: Mindestversicherungssumme der Haftpflichtversicherung in Cent. -/
def mindestversicherungCent : Nat := 300000000

inductive Dienststrafe where
  | verwarnung
  | verweis
  | dienstgradEntzug
  /-- § 22 Abs 2 Z 4: Entzug der Berechtigungen, insbesondere des Wahlrechts (seit 2026). -/
  | berechtigungsEntzug
  | ausschluss
  deriving DecidableEq, Repr

/-- § 22 Abs 2 bis 4: welche Strafen es für welche Art der Feuerwehr gibt. -/
def strafeFuerArt : Feuerwehrart → Dienststrafe → Bool
  | _, .verwarnung | _, .verweis => true
  | .freiwillige, _ => true
  | .betriebs, .dienstgradEntzug => true
  | _, _ => false

/-- § 22 Abs 2 bis 4: gibt es die Strafe für diese Art der Feuerwehr? Vor dem 1. Juli 2026 `none`. -/
def strafeVorgesehen (art : Feuerwehrart) (s : Dienststrafe) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAbNovelle2026 then none else some (strafeFuerArt art s)

/-- § 22 Abs 4 Z 3: Die Aberkennung des Dienstgrades bei Betriebsfeuerwehren nur, wenn der Betrieb die Mitgliedschaft
nicht aufhebt. -/
def dienstgradEntzugBetrieb (mitgliedschaftAufgehoben : Bool) : Bool := !mitgliedschaftAufgehoben

/-- § 22 Abs 5: Verhängt die Kommandantin bzw. der Kommandant (`true`) oder das Kommando (`false`)? Bei Berufs- und
Betriebsfeuerwehren stets der Kommandant. `none`, wenn § 22 Abs 2 bis 4 die Strafe für diese Art nicht kennt. -/
def zustaendigKommandant (art : Feuerwehrart) (s : Dienststrafe) : Option Bool :=
  if strafeFuerArt art s then some (art != .freiwillige || s == .verwarnung || s == .verweis) else none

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

/-- Ohne Interessenten ist bei Bränden offen, wer die Sondereinsatzmittel zahlt. -/
theorem sondermittel_ohne_interesse :
    ersatzSondermittel { brand with inInteresse := false } .ja = .offen ∧
    ersatzSondermittel { brand with inInteresse := false } .nein = .nein := by decide

/-- Grob fahrlässig verursachte Einsätze werden auch bei Brand ersetzt. -/
theorem fahrlaessig_ersetzt (l : Einsatzlage) (h : l.vorsatzOderGrobeFahrlaessigkeit = .ja) :
    ersatzVerursacher l = .ja := by
  unfold ersatzVerursacher
  rw [h]
  cases l.ohneHinreichendenGrund <;> rfl

example : ersatzVerursacher ⟨true, false, .ja, .nein, .ja, .nein⟩ = .ja ∧
    gemeindeErsatz true true .nein = .ja ∧ gemeindeErsatz true true .ja = .nein ∧ gemeindeErsatz true false .nein = .nein ∧
    gemeindeErsatz false true .nein = .nein ∧ gemeindeErsatz true true .offen = .offen := by decide

example : verdienstentgangMoeglich .freiwillige .einsatz true false = true ∧
    verdienstentgangMoeglich .freiwillige .einsatz true true = false ∧
    verdienstentgangMoeglich .freiwillige .einsatz false false = false ∧
    verdienstentgangMoeglich .berufs .einsatz true false = false ∧
    verdienstentgangMoeglich .betriebs .einsatz true false = false ∧
    verdienstentgangMoeglich .freiwillige .angeordneteUebung true false = false ∧ verdienstAntragRechtzeitig ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = .ja ∧
    verdienstAntragRechtzeitig ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = .nein ∧
    verdienstAntragRechtzeitig ⟨2019, 5, 1⟩ ⟨2020, 6, 1⟩ = .offen ∧
    sachschadenAnspruch .freiwillige .einsatz true = true ∧ sachschadenAnspruch .betriebs .angeordneteUebung true = true ∧
    sachschadenAnspruch .freiwillige .bildung true = true ∧ sachschadenAnspruch .berufs .einsatz true = false ∧
    sachschadenAnspruch .freiwillige .sonstiger true = false ∧ sachschadenAnspruch .freiwillige .einsatz false = false ∧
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

example : zustaendigKommandant .freiwillige .verweis = some true ∧ zustaendigKommandant .freiwillige .verwarnung = some true ∧
    zustaendigKommandant .freiwillige .ausschluss = some false ∧
    zustaendigKommandant .betriebs .dienstgradEntzug = some true ∧ zustaendigKommandant .betriebs .ausschluss = none ∧
    zustaendigKommandant .berufs .dienstgradEntzug = none ∧ dienstgradEntzugBetrieb false = true ∧
    dienstgradEntzugBetrieb true = false := by decide

example : hoechststrafe ⟨2026, 1, 1⟩ = some 36000 ∧ hoechststrafe ⟨2024, 1, 1⟩ = none := by decide

end AustrianLawLean.OoeFwG.Pflichten
