import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärnten: Kärntner Totalisateur- und Buchmacherwettengesetz (K-TBWG), Bewilligung, Kreditrahmen und vorübergehende Tätigkeit

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000213 (K-TBWG), geltende Fassung am 29. Dezember 2026.
Dokumentnummern: § 1 Abs 3 und 4 LKT40011976 (Fassung ab 1. Jänner 2018), § 3 LKT40014410 (ab 17. Dezember 2019),
§ 5 LKT40011978 (ab 1. Jänner 2018). Vor 2018 galten für § 5 andere Fassungen (LKT40011241 und LKT12004140, 1996 bis 2017); nicht
Wortlaut-geprüft, deshalb in diesem Modell nicht als Rechtsfolge angesetzt.

Zitate (wörtlich, gekürzt mit …):
* **§ 1 Abs 4** (LKT40011976): „Die Ausübung einer Tätigkeit im Sinne des Abs. 3 ist bloß vorübergehend, wenn sie durch einen Zeitraum von höchstens zwei Wochen oder bei höchstens drei Veranstaltungen im Kalenderjahr erfolgt.“
* **§ 3 Abs 1 lit d** (LKT40014410): „… die Bestätigung einer Bank darüber erbringt, daß er für einen Zeitraum von mindestens einem Jahr unwiderruflich über einen bestimmten Kreditrahmen verfügen kann (§ 5) …“
* **§ 5 Abs 1** (LKT40011978): „Die Höhe des verfügbaren Kreditrahmens … muß a) bei einem Antrag aus Anlaß einer bestimmten Veranstaltung oder Veranstaltungsreihe (§ 2 Abs. 1 lit. a) wenigstens 7260 Euro und b) bei einem Antrag für einen festen Standort (§ 2 Abs. 1 lit. b) wenigstens 72.600 Euro übersteigen.“
* **§ 5 Abs 1a** (LKT40011978): „Der Betrag gemäß Abs. 1 lit. b ist für alle Bewilligungen gemeinsam mit 500.000 Euro begrenzt, wenn der Bewilligungsinhaber in Kärnten über mehr als sechs Bewilligungen verfügt und/oder der Antragsteller mehr als sechs Bewilligungen gemäß § 2 Abs. 1 lit. b beantragt.“

## Befunde

* **§ 5 Abs 1 sagt „wenigstens“ und „übersteigen“ zugleich.** Ein Kreditrahmen von genau 72 600 Euro für einen festen Standort
  erfüllt ‚wenigstens 72 600 Euro‘, erfüllt aber nicht ‚übersteigen 72 600 Euro‘. Das Gesetz entscheidet nicht, welche
  Lesart gilt. Das Modell führt beide Lesarten (`Vergleich`) und stellt sie einander gegenüber (`lesart_bank_grenze`). Die
  Frage ist `offen`.
* **Die Sammelgrenze in § 5 Abs 1a ist zweideutig.** ‚und/oder‘: Sicher greift die
  Grenze, wenn mehr als sechs Bewilligungen vorhanden oder mehr als sechs beantragt sind. Sind es nur zusammen mehr als sechs,
  ist es offen (`sammelgrenze`). Lesart der Rechtsfolge: Die Summe der Kreditrahmen aller Bewilligungen ist mit 500 000 Euro
  begrenzt (`mindestRahmenGesamt`), nicht der Betrag je Bewilligung. Lesart in § 1 Abs 4: „im Kalenderjahr“ gilt für beide Grenzen;
  das Modell zählt nur die übergebenen Tage und
  Veranstaltungen, der Aufrufer begrenzt sie auf das Kalenderjahr.

## Lesarten

* **Zwei Wochen.** § 1 Abs 4 zählt „höchstens zwei Wochen“. Lesart: 14 Kalendertage (`voruebergehend`). Ob Werktage oder
  Wochen mit Sonntagen gemeint sind, sagt das Gesetz nicht.
* **Veranstaltungen.** „Oder“ in § 1 Abs 4 heißt: Eine der beiden Grenzen genügt (Disjunktion). Das ist die Lesart des Modells;
  die Gesetzesmaterialien sind nicht gelesen.

## Geltungsbeginn

§ 5 gilt in der Fassung ab 1. Jänner 2018 (LKT40011978). Die Kreditrahmen-Beträge der Fassung vor 2018 sind nicht geprüft.
Die Funktionen mit `…Am` nehmen den Stichtag und geben davor `none`.

## Rechtsprechung

* **§ 1 und § 12**: LVwG Kärnten, 24. Jänner 2024, KLVwG-688-689/9/2023 (ECLI:AT:LVWGKA:2024:KLVwG.688.689.9.2023): Das Straferkenntnis
  wurde aufgehoben. Die Vorschriften (§ 1 Abs 1 und 4, § 2 Abs 1 lit b, § 12 Abs 1 Z 1 und 2, Abs 2) sind darin zitiert, die
  zwei Wochen und die Veranstaltungen nicht ausgelegt. Kein Rechtssatz zu § 1 Abs 4 gefunden. Die Suche lautete nach dem Titel
  des Gesetzes und den Normen.
* **§ 5**: In den Normlisten der fünf neuesten Entscheidungen des Zwischenspeichers kommt § 5 nicht vor; im Text von zwei Entscheidungen (LVwG Kärnten 24. Jänner 2024 und 5. Juni 2015, KLVwG-130/6/2015) wird ‚gemäß § 5‘ zitiert, ohne Auslegung der Lesarten (die Entscheidung von 2015 ist nicht geprüft, ob sie das K-TBWG betrifft); die Suche nach dem Titel ‚Totalisateur
  BuchmacherwettenG Krnt 1996‘ ergab bei Vwgh 0, bei Lvwg 5 Treffer (Stand 29. Dezember 2026). Zu den Lesarten in § 5 gibt es
  damit keine Entscheidung, die das Modell stützt oder widerlegt.

## Nicht modelliert

* § 1 Abs 3 Nr 1 und 2 (Befugnisse anderer Bewilligungsinhaber und EWR-Staatsangehöriger): nur die Dauer und die Zahl der
  Veranstaltungen sind modelliert; die Herkunft der Befugnis ist eine Voraussetzung, die der Aufrufer prüft.
* § 1 Abs 4 zweiter Satz (Anzeige ‚spätestens eine Woche vor Beginn‘ mit Bewilligung, Bestätigung, Zustimmung des Veranstalters):
  eine Rückwärtsfrist, die das Modell nicht rechnet. Ob ein Wochenende oder ein Feiertag sie vorverlegt, ist nicht geregelt und daher `offen`.
* § 3 Abs 1 lit d, soweit er die Unwiderruflichkeit und die Dauer von mindestens einem Jahr verlangt.
* § 3 Abs 1 lit a bis c und e sowie Abs 1a (Geschäftsfähigkeit, Staatsbürgerschaft, Zuverlässigkeit, fachliche Befähigung,
  Wettreglement, Präventionsbeauftragter): eigene Voraussetzungen, nicht in dieser Datei.
* §§ 2, 4, 6 und 7 (Arten der Bewilligung, Zuverlässigkeit, fachliche Befähigung und Ausnahmen davon) und § 8 (Wettreglement):
  persönliche und inhaltliche Voraussetzungen, die kein Ergebnis dieser Funktionen ändern.
* § 11 (Anwendung der Gewerbeordnung, auch auf Endigung und Ruhen der Bewilligung): nicht gerechnet.
* § 5 Abs 2 (Erlöschen mit dem Auslaufen der Bestätigung, Erneuerung um mindestens ein Jahr): Fristrechnung über Kalenderdaten,
  nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 5 K-TBWG | `lesart_bank_grenze`

namespace AustrianLawLean.KrntTBWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Antragsart nach § 2 Abs 1: lit a Veranstaltung (oder Veranstaltungsreihe), lit b fester Standort. -/
inductive Antragsart where
  | veranstaltung
  | festerStandort
  deriving DecidableEq, Repr

/-- Die zwei Lesarten des § 5 Abs 1 („wenigstens“ gegenüber „übersteigen“). -/
inductive Vergleich where
  /-- Lesart 1: der Kreditrahmen muss mindestens den Betrag erreichen. -/
  | wenigstens
  /-- Lesart 2: der Kreditrahmen muss den Betrag übersteigen. -/
  | uebersteigen
  deriving DecidableEq, Repr

/-- Mindestbetrag des Kreditrahmens in Euro nach § 5 Abs 1 (lit a 7 260 Euro, lit b 72 600 Euro). -/
def mindest : Antragsart → Nat
  | .veranstaltung => 7260
  | .festerStandort => 72600

/-- Reicht der Betrag einer Bankbestätigung über `betrag` Euro? Unwiderruflichkeit und Mindestdauer von einem Jahr
    (§ 3 Abs 1 lit d) sind nicht geprüft. Nach der gewählten Lesart. -/
def betragReicht (art : Antragsart) (v : Vergleich) (betrag : Nat) : Bool :=
  match v with
  | .wenigstens => decide (mindest art ≤ betrag)
  | .uebersteigen => decide (mindest art < betrag)

/-- § 5 gilt nach dem RIS-Fassungsdatum ab dem 1. Jänner 2018 (LKT40011978). Vor diesem Tag keine Aussage des Modells. -/
def fassungAb : Datum := { jahr := 2018, monat := 1, tag := 1 }

/-- Bankbestätigung am Tag `stichtag`: `none` vor dem 1. Jänner 2018 (die Beträge vor 2018 sind nicht geprüft). -/
def betragReichtAm (stichtag : Datum) (art : Antragsart) (v : Vergleich) (betrag : Nat) : Option Bool :=
  if Datum.lt stichtag fassungAb then none else some (betragReicht art v betrag)

/-- Greift die Sammelgrenze des § 5 Abs 1a? `vorhanden`: Bewilligungen in Kärnten; `beantragt`: beantragte Bewilligungen
    für feste Standorte. `offen`, wenn nur die Summe mehr als sechs ergibt (siehe Kopf). -/
def sammelgrenze (vorhanden beantragt : Nat) : Wertung :=
  if 6 < vorhanden ∨ 6 < beantragt then .ja
  else if 6 < vorhanden + beantragt then .offen else .nein

/-- Erforderliche Summe (wenigstens) der Kreditrahmen in Euro für alle vorhandenen und beantragten festen Standorte (vorhanden: als feste Standorte
    angenommen): `72 600` je Standort, bei greifender Sammelgrenze höchstens 500 000. `none`, wenn die Grenze offen ist. -/
def mindestRahmenGesamt (vorhanden beantragt : Nat) : Option Nat :=
  match sammelgrenze vorhanden beantragt with
  | .ja => some (min (mindest .festerStandort * (vorhanden + beantragt)) 500000)
  | .nein => some (mindest .festerStandort * (vorhanden + beantragt))
  | .offen => none

/-- Vorübergehende Tätigkeit nach § 1 Abs 4: höchstens 14 Kalendertage („zwei Wochen“) oder höchstens drei
    Veranstaltungen im Kalenderjahr; eine der beiden Grenzen genügt. Die Grenze der Veranstaltungen setzt mindestens eine
    Veranstaltung voraus (Lesart). -/
def voruebergehend (tage veranstaltungen : Nat) : Bool :=
  decide (tage ≤ 14) || (decide (1 ≤ veranstaltungen) && decide (veranstaltungen ≤ 3))

/-- Summe der Kreditrahmen (§ 5 Abs 1a) am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung. -/
def mindestRahmenGesamtAm (stichtag : Datum) (vorhanden beantragt : Nat) : Option Nat :=
  if Datum.lt stichtag fassungAb then none else mindestRahmenGesamt vorhanden beantragt

/-- Vorübergehende Tätigkeit (§ 1 Abs 4) am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung. -/
def voruebergehendAm (stichtag : Datum) (tage veranstaltungen : Nat) : Option Bool :=
  if Datum.lt stichtag fassungAb then none else some (voruebergehend tage veranstaltungen)

example : mindestRahmenGesamtAm ⟨2017, 12, 31⟩ 0 7 = none ∧ voruebergehendAm ⟨2017, 12, 31⟩ 14 0 = none ∧
    voruebergehendAm ⟨2018, 1, 1⟩ 14 0 = some true := by decide

/-! ## Sätze und Beispiele -/

/-- Beispiel Stichtag: vor dem 1. Jänner 2018 keine Aussage, danach die Lesart. -/
example : betragReichtAm { jahr := 2017, monat := 12, tag := 31 } .festerStandort .wenigstens 80000 = none := by decide
example : betragReichtAm { jahr := 2018, monat := 1, tag := 1 } .festerStandort .wenigstens 80000 = some true := by decide

/-- Beispiel Mindestbetrag: 72 600 Euro für einen festen Standort. -/
example : mindest .festerStandort = 72600 := by decide

/-- Beispiel: 80 000 Euro reichen für einen festen Standort (beide Lesarten). -/
example : betragReicht .festerStandort .wenigstens 80000 = true := by decide
example : betragReicht .festerStandort .uebersteigen 80000 = true := by decide

/-- Befund § 5 Abs 1: bei genau 72 600 Euro entscheiden die Lesarten verschieden. -/
theorem lesart_bank_grenze :
    betragReicht .festerStandort .wenigstens 72600 = true ∧
      betragReicht .festerStandort .uebersteigen 72600 = false := by
  decide

/-- Beispiel Veranstaltung: 7 260 Euro reichen nach der Lesart „wenigstens“. -/
example : betragReicht .veranstaltung .wenigstens 7260 = true := by decide

/-- Beispiele Sammelgrenze: sieben beantragte Standorte; sechs; vier vorhandene und drei beantragte. -/
example : sammelgrenze 0 7 = .ja ∧ sammelgrenze 0 6 = .nein ∧ sammelgrenze 4 3 = .offen := by decide

/-- Beispiele Summe: sieben Standorte 500 000 Euro (statt 508 200), sechs Standorte 435 600 Euro, 4 + 3 offen. -/
example : mindestRahmenGesamt 0 7 = some 500000 ∧ mindestRahmenGesamt 0 6 = some 435600 ∧ mindestRahmenGesamt 4 3 = none := by decide

/-- Beispiel § 1 Abs 4: 14 Tage oder drei Veranstaltungen sind vorübergehend; 15 Tage und vier Veranstaltungen nicht. -/
example : voruebergehend 14 0 = true := by decide
example : voruebergehend 15 3 = true := by decide
example : voruebergehend 15 4 = false := by decide
example : voruebergehend 365 0 = false := by decide
example : betragReichtAm ⟨2026, 12, 29⟩ .festerStandort .uebersteigen 72600 = some false := by decide

end AustrianLawLean.KrntTBWG
