import AustrianLawLean.FSGGV.Zucker

/-!
# Herz und Kreislauf: welche Erkrankung für welche Gruppe (FSG-GV § 10)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Führerscheingesetz-Gesundheitsverordnung, Gesetzesnummer `10012726`: § 10 (`NOR40200968`), § 2 (`NOR40131371`). § 10 samt Überschrift in der Fassung BGBl. II Nr. 64/2018 gilt ab 1. März 2018 (§ 25 Abs 7); davor ist die Antwort `offen`.

§ 10 Abs 1 Satz 1 FSG-GV: „Personen mit nachfolgend genannten Herz-Kreislauf-Erkrankungen darf eine Lenkberechtigung der jeweils genannten Gruppe(n) nur erteilt oder belassen werden, wenn die Erkrankung wirksam behandelt wurde und eine befürwortende fachärztliche Stellungnahme beigebracht wurde; erforderlichenfalls ist die Lenkberechtigung unter der Auflage amtsärztlicher Kontrolluntersuchungen und amtsärztlicher Nachuntersuchungen zu erteilen oder zu belassen:“

§ 10 Abs 2 Satz 1 FSG-GV: „Bei folgenden Herz-Kreislauf-Erkrankungen darf die Lenkberechtigung für die jeweils genannte(n) Gruppe(n) nur in besonderen Ausnahmefällen nach Beibringung einer befürwortenden fachärztlichen Stellungnahme und unter der Auflage amtsärztlicher Kontrolluntersuchungen und amtsärztlicher Nachuntersuchungen erteilt oder belassen werden:“

§ 10 Abs 3 FSG-GV: „Beim Vorliegen von anderen als die in Abs. 1 und 2 genannten Kardiomyopathien (z. B. arrhythmogene rechtsventrikuläre Kardiomyopathie, Non-Compaction-Kardiomyopathie, katecholaminerge polymorphe ventrikuläre Tachykardie und Short-QT-Syndrom) die das Risiko plötzlich eintretender Ereignisse umfassen, die zum Verlust der Fahrtüchtigkeit führen, kann eine Lenkberechtigung für die Gruppe 1 oder 2 nur erteilt oder belassen werden wenn dies durch eine befürwortende fachärztliche Stellungnahme begründet ist. Gegebenenfalls kann auch die Auflage von Kontrolluntersuchungen mit amtsärztlichen Nachuntersuchungen vorgeschrieben werden.“

§ 2 Abs 1 Schlussteil FSG-GV (gilt für §§ 5 bis 16): „Werden in den Fällen der §§ 5 bis 16 ärztliche Kontrolluntersuchungen als Auflage vorgeschrieben, so dürfen diese niemals alleine, sondern immer nur in Verbindung mit einer Befristung der Lenkberechtigung und einer amtsärztlichen Nachuntersuchung bei Ablauf dieser Befristung verfügt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: VwGH zur Norm „FSG-GV 1997 §10“ (4 Treffer, alle gelesen); LVwG zur Norm „FSG-GV 1997 §10“ (5 Treffer, nur die Trefferliste gesehen). Die vier Rechtssätze stammen aus Jahren vor der Fassung 2018 und betreffen die damaligen Absätze.

* VwGH 14. 3. 2000, 99/11/0254 (ECLI:AT:VWGH:2000:1999110254.X01): Blutdruckanomalien sind »nach den übrigen Ergebnissen der ärztlichen Untersuchung, den möglichen Komplikationen und der daraus gegebenenfalls für die Sicherheit im Straßenverkehr erwachsenden Gefahr zu beurteilen.« Gemeint ist § 10 Abs 3 in der damaligen Fassung.
* VwGH 29. 9. 2005, 2005/11/0120 (ECLI:AT:VWGH:2005:2005110120.X01): Ein Messwert von 170/104 vermag »ohne Untersuchung der Umstände, die zu diesem Messergebnis führten, nicht von vornherein« die fachärztliche Beurteilung zu widerlegen; krankhafte Hypertonie wird in der Regel erst bei wiederholten Messungen diagnostiziert. Es ging darum, ob die Behörde die Lenkberechtigung befristen durfte.

## Befunde

* **Befund:** Eine Erkrankung steht nur für die Gruppen im Klammerzusatz in der Liste (`herz_schweigt_offen`): Schrittmacher nur Gruppe 2, Defibrillator nach Abs 1 nur Gruppe 1. Für die andere Gruppe schweigt § 10, das Ergebnis ist `offen` (es bleiben § 5 Abs 1 Z 1, § 3 und, bei einem Implantat, das sich auf die Fahrtüchtigkeit auswirken kann, § 16 Abs 1: `FSGGV.Psyche13.implantat`), nie ‚kein Problem‘. Das betrifft vor allem den Schrittmacher beim Auto.
* **Befund:** Bei Herzschwäche entscheidet das Stadium je Gruppe, ob Abs 1 oder Abs 2 gilt; in Gruppe 2, Stadium I oder II mit Ejektionsfraktion unter 35 %, nennt weder Abs 1 noch Abs 2 den Fall (`herz_nyha_tabelle`).
* **Befund:** Die Grenzen sind verschieden gezogen: Aorta ‚übersteigt 5,5 cm‘, Blutdruck ‚≥ 180 oder ≥ 110‘, Long-QT ‚> 500 ms‘ (`herz_zahlen_grenzen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 10 Abs 1 Z 23 (Gruppe 1) verlangt beim Long-QT-Syndrom ‚Synkope, Torsade des Pointes oder QTc > 500 ms‘, § 10 Abs 2 Z 8 (Gruppe 2) ‚Synkope, Torsade des Pointes und QTc > 500 ms‘. Das Modell liest beides wörtlich; liegt in Gruppe 2 nur ein Teil der drei Merkmale vor, ist das Ergebnis `offen`.
* § 10 Abs 2 Z 6: Ob die Ejektionsfraktion unter 35 %, die Mitralstenose mit Hochdruck in der Lunge und die Aortenstenose eigene Alternativen sind, sagt der Satzbau nicht eindeutig; das Modell führt sie als Alternativen. Die Ausnahme für eine vollständig beschwerdefreie schwere Aortenstenose nimmt nur diesen Grund aus, nicht die anderen.
* Ein Aortendurchmesser über 5,5 cm in Gruppe 2 fällt unter Abs 1 Z 14; führt er zu einem Risiko einer Ruptur, fällt er auch unter Abs 2 Z 2. Das Modell verknüpft dann beide (strengere Folge).

## Annahmen

* § 3 Abs 4 FSG-GV (Gruppe 1: Ausgleich durch erlangte Geübtheit bei Besitzern einer Lenkberechtigung, `FSGGV.Eignung.geuebtheit`) ist nicht mitgerechnet; ob Geübtheit eine Krankheit ausgleichen kann, entscheidet das Gutachten.

* Ob eine Erkrankung wirksam behandelt ist, ob eine Stellungnahme befürwortet und ob ein besonderer Ausnahmefall vorliegt, sind Wertungen der Behörde und der Sachverständigen.
* ‚Darf nur erteilt werden, wenn‘ ist eine notwendige Bedingung: Das Ergebnis `unterBedingungen` heißt ‚zulässig, die Behörde entscheidet nach dem Gutachten‘, nie ‚Sie bekommen den Führerschein‘.

## Nicht modelliert

* Die Beschreibung der einzelnen Krankheiten (etwa die Merkmale einer Synkope nach Z 7) und welche Untersuchungen die Stellungnahme braucht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 FSG-GV (Herz-Kreislauf: 23 Ziffern Abs 1, 9 Ziffern Abs 2, Herzschwäche, Blutdruck, Aorta, Long-QT) | `herz_schweigt_offen`, `herz_nyha_tabelle`, `herz_zahlen_grenzen`, `herz_abs1_bedingungen`

set_option autoImplicit false

namespace AustrianLawLean.FSGGV.Herz10

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSGGV.Eignung (Gruppe)
open AustrianLawLean.FSGGV.Zucker (Ausgang)

/-- § 25 Abs 7: Die geltende Fassung des § 10 gilt ab dem 1. März 2018.
    * @key p25/abs7 -/
def stand2018 : Datum := ⟨2018, 3, 1⟩

/-- Die Stufe des § 10, unter die eine Erkrankung fällt. -/
inductive Absatz where
  | abs1
  | abs2
  | abs3
  deriving DecidableEq, Repr

/-- Die Folge je Stufe. Abs 1: nur bei wirksamer Behandlung und befürwortender Stellungnahme, Kontrollen erforderlichenfalls. Abs 2: nur in besonderen Ausnahmefällen mit befürwortender Stellungnahme und zwingender Auflage.
    Abs 3: nur mit befürwortender Stellungnahme, Kontrollen gegebenenfalls. Eine verfehlte Bedingung schließt aus, eine offene lässt offen.
    `herz` erreicht `.abs3` nicht: Die Liste hat keine Position dazu, `herz` gibt dort immer `offen`.
    * @key p10/abs1/satz1, p10/abs2/satz1, p10/abs3/satz1-2 -/
def folge (a : Absatz) (wirksam stellungnahme ausnahmefall : Wertung) : Ausgang :=
  match a with
  | .abs1 => match und wirksam stellungnahme with
    | .nein => .nichtErteilbar
    | .offen => .offen
    | .ja => .unterBedingungen { ermessen := .erforderlichenfalls }
  | .abs2 => match und stellungnahme ausnahmefall with
    | .nein => .nichtErteilbar
    | .offen => .offen
    | .ja => .unterBedingungen { kontrollAuflage := true, umfang := .nurAusnahmefall }
  | .abs3 => match stellungnahme with
    | .nein => .nichtErteilbar
    | .offen => .offen
    | .ja => .unterBedingungen { ermessen := .erforderlichenfalls }

theorem herz_abs1_bedingungen :
    folge .abs1 .ja .ja .offen = .unterBedingungen { ermessen := .erforderlichenfalls } ∧
    folge .abs1 .nein .ja .ja = .nichtErteilbar ∧ folge .abs1 .ja .nein .ja = .nichtErteilbar ∧
    folge .abs1 .offen .ja .ja = .offen ∧ folge .abs1 .ja .offen .ja = .offen ∧
    folge .abs2 .nein .ja .ja = .unterBedingungen { kontrollAuflage := true, umfang := .nurAusnahmefall } ∧
    folge .abs2 .ja .ja .nein = .nichtErteilbar ∧ folge .abs2 .ja .nein .ja = .nichtErteilbar ∧
    folge .abs2 .ja .ja .offen = .offen ∧
    folge .abs3 .nein .ja .nein = .unterBedingungen { ermessen := .erforderlichenfalls } ∧
    folge .abs3 .ja .nein .ja = .nichtErteilbar ∧ folge .abs3 .ja .offen .ja = .offen := by
  decide

/-- Eine Erkrankung der Liste: Stufe, Ziffer, Unterfall (`""`, `"a"`, `"b"`), die im Klammerzusatz genannten Gruppen und eine Kurzbezeichnung. -/
structure Position where
  absatz : Absatz
  ziffer : Nat
  teil : String
  gruppen : List Gruppe
  kurz : String
  deriving DecidableEq, Repr

private def p (a : Absatz) (z : Nat) (t : String) (g : List Gruppe) (k : String) : Position := ⟨a, z, t, g, k⟩

private def beide : List Gruppe := [.eins, .zwei]

/-- § 10 Abs 1 Z 1 bis 23 mit den Gruppen aus dem Klammerzusatz (Z 3 lit a/b und Z 15 je Gruppe getrennt).
    * @key p10/abs1/z1, p10/abs1/z2, p10/abs1/z3, p10/abs1/z4, p10/abs1/z5, p10/abs1/z6, p10/abs1/z7, p10/abs1/z8, p10/abs1/z9, p10/abs1/z10, p10/abs1/z11, p10/abs1/z12
    * @key p10/abs1/z13, p10/abs1/z14, p10/abs1/z15, p10/abs1/z16, p10/abs1/z17, p10/abs1/z18, p10/abs1/z19, p10/abs1/z20, p10/abs1/z21, p10/abs1/z22, p10/abs1/z23 -/
def abs1Liste : List Position :=
  [ p .abs1 1 "" beide "Rhythmusstörung mit Ohnmacht", p .abs1 2 "" [.zwei] "AV-Block II Mobitz II, III oder Schenkelblock",
    p .abs1 3 "a" beide "strukturelle Herzerkrankung mit anhaltender VT", p .abs1 3 "b" [.zwei] "polymorphe oder anhaltende VT oder Defibrillator-Indikation",
    p .abs1 4 "" beide "Angina-Symptomatik", p .abs1 5 "" [.zwei] "Schrittmacher eingesetzt oder getauscht", p .abs1 6 "" [.eins] "Defibrillator eingesetzt, getauscht oder Schock",
    p .abs1 7 "" beide "Synkope unbekannter Ursache", p .abs1 8 "" beide "akutes Koronarsyndrom", p .abs1 9 "" beide "stabile Angina", p .abs1 10 "" beide "Stent (PCI)",
    p .abs1 11 "" beide "Bypass (CABG)", p .abs1 12 "" beide "Schlaganfall oder TIA", p .abs1 13 "" [.zwei] "verengte Halsschlagader", p .abs1 14 "" [.zwei] "Aorta über 5,5 cm",
    p .abs1 15 "1" [.eins] "Herzversagen NYHA I bis III", p .abs1 15 "2" [.zwei] "Herzversagen NYHA I oder II mit EF mindestens 35 %", p .abs1 16 "" beide "Herztransplantation",
    p .abs1 17 "" [.eins] "herzunterstützendes Gerät", p .abs1 18 "" beide "Herzklappenchirurgie", p .abs1 19 "" beide "maligne Hypertonie", p .abs1 20 "" [.zwei] "Blutdruck Stadium III",
    p .abs1 21 "" beide "angeborene Herzerkrankung", p .abs1 22 "" [.eins] "hypertrophe Kardiomyopathie ohne Synkope", p .abs1 23 "" [.eins] "Long-QT-Syndrom" ]

/-- § 10 Abs 2 Z 1 bis 9 mit den Gruppen aus dem Klammerzusatz (Z 3 lit a/b je Gruppe).
    * @key p10/abs2/z1, p10/abs2/z2, p10/abs2/z3, p10/abs2/z4, p10/abs2/z5, p10/abs2/z6, p10/abs2/z7, p10/abs2/z8, p10/abs2/z9 -/
def abs2Liste : List Position :=
  [ p .abs2 1 "" [.zwei] "Defibrillator eingesetzt", p .abs2 2 "" beide "Aortenaneurysma mit Rupturrisiko", p .abs2 3 "a" [.eins] "Herzversagen NYHA IV", p .abs2 3 "b" [.zwei] "Herzversagen NYHA III oder IV",
    p .abs2 4 "" [.zwei] "herzunterstützendes Gerät", p .abs2 5 "" [.eins] "Herzklappenerkrankung NYHA IV oder mit Ohnmacht", p .abs2 6 "" [.zwei] "schwere Herzklappenerkrankung",
    p .abs2 7 "" [.zwei] "hypertrophe Kardiomyopathie mit Risikomerkmalen", p .abs2 8 "" [.zwei] "Long-QT-Syndrom", p .abs2 9 "" beide "Brugada-Syndrom mit Synkope oder Reanimation" ]

/-- Der Eintrag der Liste zu Stufe, Ziffer und Unterfall. -/
def eintrag (a : Absatz) (z : Nat) (t : String) : Option Position :=
  (abs1Liste ++ abs2Liste).find? fun q => q.absatz = a ∧ q.ziffer = z ∧ q.teil = t

/-- Der Ausgang für eine Position und eine Gruppe ab dem Stichtag: nennt der Klammerzusatz die Gruppe nicht, `offen`; die Kriterien der Ziffer (etwa Messwerte) sind vom Aufrufer zu prüfen.
    Eine Position, die es nicht gibt, ist ebenfalls `offen` (so auch jede Position nach Abs 3, es gibt keine in der Liste).
    § 3 Abs 4 FSG-GV (Geübtheit bei Besitzern, Gruppe 1) ist nicht mitgerechnet. Bei einem Implantat (etwa Schrittmacher) gilt daneben § 16 Abs 1 (`FSGGV.Psyche13.implantat`). -/
def herz (tag : Datum) (a : Absatz) (z : Nat) (t : String) (g : Gruppe) (wirksam stellungnahme ausnahmefall : Wertung) : Ausgang :=
  Ausgang.seit stand2018 tag
    (match eintrag a z t with
      | some q => if g ∈ q.gruppen then folge q.absatz wirksam stellungnahme ausnahmefall else .offen
      | none => .offen)

/-- § 10 an der Gruppengrenze: Der Schrittmacher steht nur für Gruppe 2 in der Liste (Abs 1 Z 5), der Defibrillator nach Abs 1 Z 6 nur für Gruppe 1, die Implantation nach Abs 2 Z 1 nur für Gruppe 2. Für die andere Gruppe ist
    das Ergebnis `offen`, ebenso vor dem 1. März 2018 und bei einer Ziffer, die es nicht gibt. -/
theorem herz_schweigt_offen :
    herz ⟨2026, 12, 27⟩ .abs1 5 "" .zwei .ja .ja .offen = .unterBedingungen { ermessen := .erforderlichenfalls } ∧
    herz ⟨2026, 12, 27⟩ .abs1 5 "" .eins .ja .ja .offen = .offen ∧
    herz ⟨2026, 12, 27⟩ .abs1 6 "" .eins .ja .ja .offen = .unterBedingungen { ermessen := .erforderlichenfalls } ∧
    herz ⟨2026, 12, 27⟩ .abs1 6 "" .zwei .ja .ja .offen = .offen ∧
    herz ⟨2026, 12, 27⟩ .abs2 1 "" .zwei .ja .ja .ja = .unterBedingungen { kontrollAuflage := true, umfang := .nurAusnahmefall } ∧
    herz ⟨2026, 12, 27⟩ .abs2 1 "" .eins .ja .ja .ja = .offen ∧
    herz ⟨2018, 3, 1⟩ .abs1 1 "" .eins .ja .ja .offen = .unterBedingungen { ermessen := .erforderlichenfalls } ∧
    herz ⟨2018, 2, 28⟩ .abs1 1 "" .eins .ja .ja .offen = .offen ∧
    herz ⟨2026, 12, 27⟩ .abs1 24 "" .eins .ja .ja .ja = .offen := by
  decide

/-- Die Liste hat je Ziffer des Gesetzes einen Eintrag: 23 Ziffern in Abs 1 und 9 in Abs 2, nach der Nummer. -/
theorem herz_ziffern_vollstaendig :
    (abs1Liste.map (·.ziffer)).eraseDups = (List.range 23).map (· + 1) ∧ (abs2Liste.map (·.ziffer)).eraseDups = (List.range 9).map (· + 1) := by
  decide

/-! ## Herzversagen nach NYHA-Stadium -/

/-- Das Stadium der New York Heart Association. -/
inductive Nyha where
  | i
  | ii
  | iii
  | iv
  deriving DecidableEq, Repr

/-- Unter welche Stufe Herzversagen fällt. Gruppe 1: I bis III Abs 1 Z 15, IV Abs 2 Z 3 lit a. Gruppe 2: III und IV Abs 2 Z 3 lit b; I und II Abs 1 Z 15 nur mit linksventrikulärer Ejektionsfraktion von mindestens 35 % (`none`: keine Ziffer nennt den Fall).
    * @key p10/abs1/z15, p10/abs2/z3 -/
def nyhaAbsatz (g : Gruppe) (n : Nyha) (efProzent : Nat) : Option Absatz :=
  match g, n with
  | .eins, .iv => some .abs2
  | .eins, _ => some .abs1
  | .zwei, .iii => some .abs2
  | .zwei, .iv => some .abs2
  | .zwei, _ => if 35 ≤ efProzent then some .abs1 else none

/-- Die ganze Tabelle an den Grenzen: In Gruppe 1 kommt es auf die Ejektionsfraktion nicht an, in Gruppe 2 bei Stadium II auf 35 % (34 % nennt keine Ziffer). -/
theorem herz_nyha_tabelle :
    nyhaAbsatz .eins .i 10 = some .abs1 ∧ nyhaAbsatz .eins .iii 10 = some .abs1 ∧ nyhaAbsatz .eins .iv 60 = some .abs2 ∧
    nyhaAbsatz .zwei .ii 35 = some .abs1 ∧ nyhaAbsatz .zwei .ii 34 = none ∧ nyhaAbsatz .zwei .i 35 = some .abs1 ∧
    nyhaAbsatz .zwei .iii 60 = some .abs2 ∧ nyhaAbsatz .zwei .iv 60 = some .abs2 := by
  decide

/-! ## Messwerte -/

/-- § 10 Abs 1 Z 14: Der größte Aortendurchmesser übersteigt 5,5 cm (in Millimetern, nur Gruppe 2). -/
def aortaTrifft (mm : Nat) : Bool := decide (55 < mm)

/-- § 10 Abs 1 Z 20: Blutdruck Stadium III, diastolisch mindestens 110 und/oder systolisch mindestens 180 mmHg (nur Gruppe 2). -/
def stadiumDreiTrifft (systolisch diastolisch : Nat) : Bool := decide (110 ≤ diastolisch) || decide (180 ≤ systolisch)

/-- § 10 Abs 1 Z 19: maligne Hypertonie, die Werte wie in Z 20 („oder“) und dazu drohende oder fortschreitende Organschädigung. -/
def maligneHypertonie (systolisch diastolisch : Nat) (organschaden : Wertung) : Wertung :=
  und (ofBool (stadiumDreiTrifft systolisch diastolisch)) organschaden

/-- § 10 Abs 1 Z 23 (Gruppe 1): Long-QT mit Synkope, Torsade des Pointes oder QTc über 500 ms. -/
def longQtEins (synkope torsade : Bool) (qtcMs : Nat) : Bool := synkope || torsade || decide (500 < qtcMs)

/-- § 10 Abs 2 Z 8 (Gruppe 2): „Synkope, Torsade des Pointes und QTc > 500 ms“. Liegen alle drei vor, trifft die Ziffer zu, liegt keines vor, nicht; ein Teil ist `offen` (Wortlaut und Gegenlesart). -/
def longQtZwei (synkope torsade : Bool) (qtcMs : Nat) : Wertung :=
  if synkope && torsade && decide (500 < qtcMs) then .ja
  else if !synkope && !torsade && decide (qtcMs ≤ 500) then .nein
  else .offen

/-- Alle Zahlen an der Grenze: 55 mm trifft nicht, 56 schon; 180/110 genügt je allein; ohne Organschädigung keine maligne Hypertonie; QTc 500 nicht, 501 schon. -/
theorem herz_zahlen_grenzen :
    aortaTrifft 55 = false ∧ aortaTrifft 56 = true ∧
    stadiumDreiTrifft 180 90 = true ∧ stadiumDreiTrifft 179 110 = true ∧ stadiumDreiTrifft 179 109 = false ∧
    maligneHypertonie 180 90 .ja = .ja ∧ maligneHypertonie 180 110 .nein = .nein ∧ maligneHypertonie 179 109 .ja = .nein ∧ maligneHypertonie 200 120 .offen = .offen ∧
    longQtEins false false 500 = false ∧ longQtEins false false 501 = true ∧ longQtEins true false 400 = true ∧ longQtEins false true 400 = true ∧
    longQtZwei true true 501 = .ja ∧ longQtZwei false false 500 = .nein ∧ longQtZwei true true 500 = .offen ∧ longQtZwei false false 501 = .offen ∧ longQtZwei true false 400 = .offen := by
  decide

/-- § 10 Abs 2 Z 7: hypertrophe Kardiomyopathie mit Synkopen in der Vorgeschichte oder mit zwei oder mehr der vier Merkmale: Wanddicke der linken Kammer über 3 cm (in mm), nichtanhaltende Kammertachykardie,
    plötzlicher Tod bei Verwandten ersten Grades, kein Blutdruckanstieg unter Belastung. -/
def hcmAbs2 (synkope : Bool) (wandMm : Nat) (nichtanhaltendeVt ploetzlicherTod keinAnstieg : Bool) : Bool :=
  synkope || decide (2 ≤ ([decide (30 < wandMm), nichtanhaltendeVt, ploetzlicherTod, keinAnstieg].filter id).length)

theorem herz_hcm_grenzen :
    hcmAbs2 true 10 false false false = true ∧ hcmAbs2 false 31 true false false = true ∧ hcmAbs2 false 30 true false false = false ∧
    hcmAbs2 false 30 false true true = true ∧ hcmAbs2 false 40 false false false = false := by
  decide

/-- § 10 Abs 2 Z 5 (Gruppe 1): Herzklappenerkrankung (Aorten- oder Mitralklappe), deren funktionelle Fähigkeit als NYHA IV eingeschätzt wird, oder mit Synkopen. -/
def klappeEins (nyha : Nyha) (synkope : Bool) : Bool := decide (nyha = .iv) || synkope

/-- § 10 Abs 2 Z 6 (Gruppe 2): Klappenerkrankung NYHA III oder IV oder EF unter 35 %, Mitralstenose mit schwerer pulmonaler Hypertonie, schwere Aortenstenose im Echo oder Aortenstenose mit Synkopen.
    Die vollständig beschwerdefreie schwere Aortenstenose mit erfülltem Belastungstest zählt nicht (nur der Grund ‚schwere Stenose im Echo‘). -/
def klappeZwei (nyha : Nyha) (efProzent : Nat) (mitralstenoseMitLungenhochdruck schwereStenoseImEcho stenoseMitSynkope beschwerdefreiUndTestErfuellt : Bool) : Bool :=
  decide (nyha = .iii ∨ nyha = .iv) || decide (efProzent < 35) || mitralstenoseMitLungenhochdruck || (schwereStenoseImEcho && !beschwerdefreiUndTestErfuellt) || stenoseMitSynkope

theorem herz_klappen_grenzen :
    klappeEins .iv false = true ∧ klappeEins .iii false = false ∧ klappeEins .i true = true ∧
    klappeZwei .iii 60 false false false false = true ∧ klappeZwei .ii 60 false false false false = false ∧
    klappeZwei .ii 34 false false false false = true ∧ klappeZwei .ii 35 false false false false = false ∧
    klappeZwei .i 60 true false false false = true ∧ klappeZwei .i 60 false true false false = true ∧ klappeZwei .i 60 false true false true = false ∧
    klappeZwei .i 60 false false true true = true := by
  decide

/-- Die Listen Zeile für Zeile nach dem Gesetzestext: Stufe, Ziffer, Unterfall und die Gruppen des Klammerzusatzes. -/
theorem herz_listen_nach_wortlaut :
    abs1Liste.all (fun q => decide (q.absatz = .abs1)) = true ∧ abs2Liste.all (fun q => decide (q.absatz = .abs2)) = true ∧
    abs1Liste.map (fun q => (q.ziffer, q.teil, q.gruppen)) =
      [(1, "", [.eins, .zwei]), (2, "", [.zwei]), (3, "a", [.eins, .zwei]), (3, "b", [.zwei]), (4, "", [.eins, .zwei]), (5, "", [.zwei]), (6, "", [.eins]),
       (7, "", [.eins, .zwei]), (8, "", [.eins, .zwei]), (9, "", [.eins, .zwei]), (10, "", [.eins, .zwei]), (11, "", [.eins, .zwei]), (12, "", [.eins, .zwei]),
       (13, "", [.zwei]), (14, "", [.zwei]), (15, "1", [.eins]), (15, "2", [.zwei]), (16, "", [.eins, .zwei]), (17, "", [.eins]), (18, "", [.eins, .zwei]),
       (19, "", [.eins, .zwei]), (20, "", [.zwei]), (21, "", [.eins, .zwei]), (22, "", [.eins]), (23, "", [.eins])] ∧
    abs2Liste.map (fun q => (q.ziffer, q.teil, q.gruppen)) =
      [(1, "", [.zwei]), (2, "", [.eins, .zwei]), (3, "a", [.eins]), (3, "b", [.zwei]), (4, "", [.zwei]), (5, "", [.eins]), (6, "", [.zwei]),
       (7, "", [.zwei]), (8, "", [.zwei]), (9, "", [.eins, .zwei])] := by
  decide

end AustrianLawLean.FSGGV.Herz10
