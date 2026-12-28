import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Pruefung
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Prüfungsgebühr der Fahrprüfung (§ 15, § 6 Abs 14 FSG-PV)

Was kostet die Fahrprüfung bei der Behörde, was bei Nichtantreten, wann ist zu zahlen? Preise der Fahrschule sind nicht Gegenstand.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Fahrprüfungsverordnung, Gesetzesnummer `10012725`: § 15 (`NOR40156564`) ab 3. Oktober 2013, § 6 (`NOR40172204`), Anl. 3 (`NOR40075611`) Kostenblatt, Vordruck.

Frühere Fassungen: Dieselben Beträge standen schon ab 19. Jänner 2013 (§ 18 Abs 12). Davor galten andere Beträge (8,20, 32,70, 50,80 und 100 Euro); vor dem 19. Jänner 2013 antwortet das Modell `none` oder `offen`.

§ 15 Abs 1: „Die Prüfungsgebühr beträgt für 1. die theoretische Fahrprüfung je Antritt zu einem Modul 5,50 Euro 2. die praktische Fahrprüfung für die Klassen A(A1,A2), B, BE, und F je Klasse 60 Euro 3. die praktische Fahrprüfung für die Klassen C(C1), D(D1), CE(C1E) und DE(D1E)
gemäß § 11 Abs. 4 Z 3 FSG je Klasse 90 Euro 4. die praktische Fahrprüfung für die Klassen C(C1) und D(D1) gemäß § 11 Abs. 4a FSG 180 Euro“ (die Tabelle steht im RIS als Spalten; am RIS-HTML geprüft).

§ 15 Abs 2 Sätze 1 bis 3: „Sagt ein Prüfungswerber sein Antreten zur praktischen Fahrprüfung nicht bis zwölf Uhr des der anberaumten praktischen Fahrprüfung vorangegangenen Tages, bei der Fahrschule, bei der Behörde oder der vom Landeshauptmann bestellten Stelle ab,
so sind 50 vH der in Abs. 1 Z 2 bis 4 genannten Prüfungsgebühr einzuheben oder einzubehalten. Ebenso sind 50 vH der in Abs. 1 Z 2 bis 4 genannten Prüfungsgebühr zu entrichten oder einzubehalten, wenn ein Abbruch der praktischen Fahrprüfung aus den in § 6 Abs. 10 genannten
Gründen erfolgt ist. Die Gebühr gemäß Abs. 1 Z 4 reduziert sich auf 135 Euro, wenn der Kandidat im Zuge der Prüfung gemäß § 11 Abs. 4a FSG den Teil zum Erwerb der Lenkberechtigungsklasse C (C1) oder D(D1) nicht besteht.“

§ 6 Abs 14 Sätze 3 und 5: „Mit der Inanspruchnahme der jeweiligen behördlichen Leistung wird die Gebühr fällig, sie ist jedoch erst nach erfolgreichem Absolvieren der praktischen Fahrprüfung für diese oder eine andere Klasse zu entrichten.“ „Spätestens 18 Monate nach der
letzten Fahrprüfung sind alle noch nicht beglichenen Gebühren mit Bescheid vorzuschreiben.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 15 ist nichts gefunden: RIS-Abfrage ‚FSG-PV §15‘ (VwGH, auch ‚FSG-PV 1997 §15‘, Landesverwaltungsgerichte, Justiz) je 0 Treffer. Volltextsuche ‚Fahrprüfung Gebühr nicht erschienen‘ (Landesverwaltungsgerichte, 20 Treffer) und ‚Fahrprüfungsverordnung Prüfungsgebühr‘ (VwGH, 1 Treffer):
die Treffer sind nach Gericht und Normen durchgesehen, keiner führt § 15 FSG-PV an.

## Spannungen

**Wortlautfragen:**

* Zum Abbruch aus einem Grund des § 6 Abs 9 sagt § 15 nichts, auch nicht zur Absage, die rechtzeitig war; das Modell antwortet `none`.
* Ob die 50 Prozent entfallen, wenn der Kandidat am Prüfungstag erkrankt, sagt die Verordnung nicht; sie nennt keine Ausnahme.
* Endet die Absagefrist an einem freien Vortag (Montagsprüfung, Sonntag), ist unklar, ob sich etwas verschiebt: `offen`.
* § 15 Abs 3 nennt für Prüfer im Dienst 20 Prozent und deren Gebietskörperschaft 65 Prozent, für andere Prüfer 85 Prozent; bei beiden bleiben 15 Prozent nach Abs 4 beim Landeshauptmann.
* § 6 Abs 14 Satz 4 nennt für die Stundung keinen Beginn der 18 Monate.

## Annahmen

* **Lesart:** ‚bis zwölf Uhr‘ umfasst zwölf Uhr genau.
* **Lesart:** Die 135 Euro setzen voraus, dass die Grundqualifikations-Prüfung nach § 11 Abs 4a FSG läuft und der Teil zur Klasse C oder D nicht bestanden wurde.

## Nicht modelliert

* @nicht-modelliert 10012725/p15/abs1a/satz2: Überweisung der Beträge zwischen Behörden.
* @nicht-modelliert 10012725/p15/abs3/z1/satz1: Einleitung der Vergütung; die Fälle stehen in lit a und b.
* @nicht-modelliert 10012725/p15/abs3/satz1: Einleitung der Vergütung.
* @nicht-modelliert 10012725/p15/abs5/satz1: Ausweisen am Kostenblatt.
* @nicht-modelliert 10012725/p6/abs14/satz2: Hinweis auf die Antragsnummer beim Zahlen.
* @nicht-modelliert 10012725/anl3: Kostenblatt (Vordruck); seine Zahlen in Euro sind Muster mit 0,00.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15, § 6 Abs 14 FSG-PV (Beträge in Cent, Absage, halbe Gebühr, Aufteilung, Fälligkeit, Stundung) | `fsgpv_betraege`, `fsgpv_absage_grenzen`, `fsgpv_halb_faelle`, `fsgpv_aufteilung`, `fsgpv_absage_raender`

set_option autoImplicit false

namespace AustrianLawLean.FSGPV.Pruefungsgebuehr15

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Seit wann die heutigen Beträge gelten. -/
def beginn : Datum := ⟨2013, 1, 19⟩

/-- Die vier Tarife des § 15 Abs 1. -/
inductive Tarif where
  /-- Z 1: Theorie, je Antritt und Modul. -/
  | theorie
  /-- Z 2: Praxis A, B, BE, F. -/
  | pkw
  /-- Z 3: Praxis C, D, CE, DE und Unterklassen nach § 11 Abs 4 Z 3 FSG. -/
  | lkwBus
  /-- Z 4: Praxis C, D und Unterklassen nach § 11 Abs 4a FSG (Grundqualifikation). -/
  | grundqualifikation
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Die Beträge in Cent. Vor dem 19. Jänner 2013 `none`.

* @key 10012725/p15/abs1 -/
def tarifCent (tag : Datum) (t : Tarif) : Option Nat :=
  if Datum.lt tag beginn then none
  else some (match t with | .theorie => 550 | .pkw => 6000 | .lkwBus => 9000 | .grundqualifikation => 18000)

/-- § 15 Abs 1 Z 2 bis 4: Welcher Tarif gilt für die praktische Prüfung? Z 4 nur für C(C1) und D(D1) mit Grundqualifikation nach § 11 Abs 4a FSG. AM hat keine praktische Prüfung in dieser Aufzählung. -/
def praxisTarif (k : Klasse) (grundqualifikation : Bool) : Option Tarif :=
  match k with
  | .AM => none
  | .A | .A1 | .A2 | .B | .BE | .F => some .pkw
  | .C | .C1 | .D | .D1 => some (if grundqualifikation then .grundqualifikation else .lkwBus)
  | .CE | .C1E | .DE | .D1E => some .lkwBus

/-- Die Gebühr für die praktische Prüfung einer Klasse in Cent. -/
def praxisGebuehrCent (tag : Datum) (k : Klasse) (grundqualifikation : Bool) : Option Nat :=
  (praxisTarif k grundqualifikation).bind (tarifCent tag)

/-- § 15 Abs 1 Z 1: Theorie je Antritt und Modul: `moduleAntritte` zählt jeden Antritt zu jedem Modul. -/
def theorieGebuehrCent (tag : Datum) (moduleAntritte : Nat) : Option Nat :=
  (tarifCent tag .theorie).map (· * moduleAntritte)

/-- Die Beträge: Erstbewerber B mit zwei Modulen 11 Euro Theorie und 60 Euro Praxis; C 90, C mit Grundqualifikation 180. -/
theorem fsgpv_betraege :
    theorieGebuehrCent ⟨2026, 12, 28⟩ 2 = some 1100 ∧ theorieGebuehrCent ⟨2026, 12, 28⟩ 1 = some 550 ∧ theorieGebuehrCent ⟨2026, 12, 28⟩ 3 = some 1650 ∧
    praxisGebuehrCent ⟨2026, 12, 28⟩ .B false = some 6000 ∧ praxisGebuehrCent ⟨2026, 12, 28⟩ .A false = some 6000 ∧ praxisGebuehrCent ⟨2026, 12, 28⟩ .B true = some 6000 ∧
    praxisGebuehrCent ⟨2026, 12, 28⟩ .C false = some 9000 ∧ praxisGebuehrCent ⟨2026, 12, 28⟩ .CE true = some 9000 ∧ praxisGebuehrCent ⟨2026, 12, 28⟩ .D true = some 18000 ∧
    praxisGebuehrCent ⟨2026, 12, 28⟩ .AM false = none ∧ praxisGebuehrCent ⟨2013, 1, 18⟩ .B false = none ∧ praxisGebuehrCent ⟨2013, 1, 19⟩ .B false = some 6000 := by
  decide +kernel

/-! ## Absage (Abs 2 Satz 1) -/

/-- § 15 Abs 2 Satz 1: War die Absage rechtzeitig? Bis zwölf Uhr des Vortags der Prüfung bei Fahrschule, Behörde oder der bestellten Stelle. `minute` zählt ab Mitternacht (720 ist zwölf Uhr). Ist der Vortag frei und die Absage danach,
    spätestens am Prüfungstag, ist es `offen`; eine Absage an eine andere Stelle zählt nicht.

* @key 10012725/p15/abs2/satz1 -/
def absageRechtzeitig (pruefung absage : Datum) (minute : Nat) (beiZustaendigerStelle : Bool) : Wertung :=
  if Datum.lt pruefung beginn || decide (1440 ≤ minute) then .offen
  else if !beiZustaendigerStelle then .nein
  else if Datum.lt absage (Datum.vortag pruefung) || (absage == Datum.vortag pruefung && decide (minute ≤ 720)) then .ja
  else if Datum.lt pruefung absage then .nein
  else if inFrist (argKalender .offen) (Datum.vortag pruefung) pruefung = .nein then .nein else .offen

/-- Die Absage an der Grenze: Prüfung am Donnerstag, 10. Dezember 2026: Mittwoch 12.00 Uhr zählt, 12.01 Uhr nicht; am Montag, 7. Dezember: Sonntagnachmittag ist `offen`. -/
theorem fsgpv_absage_grenzen :
    absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ 720 true = .ja ∧ absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ 721 true = .nein ∧
    absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 8⟩ 1000 true = .ja ∧ absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ 600 false = .nein ∧
    absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 1 true = .nein ∧ absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 11⟩ 1 true = .nein ∧
    absageRechtzeitig ⟨2026, 12, 7⟩ ⟨2026, 12, 6⟩ 720 true = .ja ∧ absageRechtzeitig ⟨2026, 12, 7⟩ ⟨2026, 12, 6⟩ 800 true = .offen ∧
    absageRechtzeitig ⟨2026, 12, 7⟩ ⟨2026, 12, 7⟩ 1 true = .offen ∧ absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ 1440 true = .offen := by
  decide +kernel

/-! ## Halbe Gebühr (Abs 2 Sätze 1 bis 3) -/

/-- Wie die praktische Prüfung ausging. -/
inductive Ausgang where
  /-- Abgelegt (bestanden oder nicht bestanden). -/
  | abgelegt
  /-- Nicht rechtzeitig abgesagt (nicht angetreten). -/
  | nichtRechtzeitigAbgesagt
  /-- Rechtzeitig abgesagt. -/
  | rechtzeitigAbgesagt
  /-- Abbruch aus den Gründen des § 6 Abs 10. -/
  | abbruchAbs10
  /-- Abbruch aus den Gründen des § 6 Abs 9. -/
  | abbruchAbs9
  /-- § 11 Abs 4a FSG: der Teil zur Klasse C(C1) oder D(D1) nicht bestanden (nur Tarif Z 4). -/
  | grundqualiTeilNichtBestanden
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2: Was ist in Cent geschuldet? Halbe Gebühr bei nicht rechtzeitiger Absage und bei Abbruch nach § 6 Abs 10 (auch ohne Verschulden); 135 Euro, wenn bei Grundqualifikation der Fahrzeugklassenteil nicht bestanden ist.
    Zur rechtzeitigen Absage und zum Abbruch nach Abs 9 sagt § 15 nichts (`none`).

* @key 10012725/p15/abs2/satz2
* @key 10012725/p15/abs2/satz3 -/
def geschuldetCent (tag : Datum) (k : Klasse) (grundqualifikation : Bool) (a : Ausgang) : Option Nat :=
  match praxisTarif k grundqualifikation with
  | none => none
  | some t =>
    match a with
    | .abgelegt => tarifCent tag t
    | .nichtRechtzeitigAbgesagt | .abbruchAbs10 => (tarifCent tag t).map (· / 2)
    | .grundqualiTeilNichtBestanden => if t = .grundqualifikation then (tarifCent tag t).map (fun _ => 13500) else none
    | .rechtzeitigAbgesagt | .abbruchAbs9 => none

/-- Halbe Gebühr und 135 Euro an den Klassen. -/
theorem fsgpv_halb_faelle :
    geschuldetCent ⟨2026, 12, 28⟩ .B false .abgelegt = some 6000 ∧ geschuldetCent ⟨2026, 12, 28⟩ .B false .nichtRechtzeitigAbgesagt = some 3000 ∧
    geschuldetCent ⟨2026, 12, 28⟩ .B false .abbruchAbs10 = some 3000 ∧ geschuldetCent ⟨2026, 12, 28⟩ .C false .abbruchAbs10 = some 4500 ∧
    geschuldetCent ⟨2026, 12, 28⟩ .C true .nichtRechtzeitigAbgesagt = some 9000 ∧ geschuldetCent ⟨2026, 12, 28⟩ .C true .grundqualiTeilNichtBestanden = some 13500 ∧
    geschuldetCent ⟨2026, 12, 28⟩ .B true .grundqualiTeilNichtBestanden = none ∧ geschuldetCent ⟨2026, 12, 28⟩ .B false .abbruchAbs9 = none ∧
    geschuldetCent ⟨2026, 12, 28⟩ .B false .rechtzeitigAbgesagt = none ∧ geschuldetCent ⟨2026, 12, 28⟩ .AM false .abgelegt = none ∧ geschuldetCent ⟨2012, 6, 1⟩ .B false .abgelegt = none := by
  decide +kernel

/-! ## Aufteilung (Abs 1a, 3, 4) -/

/-- § 15 Abs 1a Satz 1 und Abs 3 Z 4: Von der Theoriegebühr eines Moduls gehen 1,50 Euro an den Bund und 20 Prozent an die Aufsichtsperson; der Rest bleibt nach Abs 4 beim Landeshauptmann. Ergebnis: (Bund, Aufsicht, Landeshauptmann) in Cent.

* @key 10012725/p15/abs1a/satz1
* @key 10012725/p15/abs3/z4
* @key 10012725/p15/abs4 -/
def theorieAufteilung (tag : Datum) : Option (Nat × Nat × Nat) :=
  (tarifCent tag .theorie).map fun g => (150, g * 20 / 100, g - 150 - g * 20 / 100)

/-- § 15 Abs 3 Z 1 und 3, Abs 4: Aufteilung einer abgelegten praktischen Prüfung (Betrag in Cent): Prüfer, Gebietskörperschaft, Landeshauptmann. Im Dienst (Z 1 lit a): 20 Prozent Prüfer, 65 Prozent Gebietskörperschaft; sonst (lit b): 85 Prozent Prüfer.

* @key 10012725/p15/abs3/z1/lita
* @key 10012725/p15/abs3/z1/litb
* @key 10012725/p15/abs3/z3 -/
def praxisAufteilung (betragCent : Nat) (imDienst : Bool) : Nat × Nat × Nat :=
  let p := if imDienst then betragCent * 20 / 100 else betragCent * 85 / 100
  let g := if imDienst then betragCent * 65 / 100 else 0
  (p, g, betragCent - p - g)

/-- § 15 Abs 3 Z 1 lit a: Höchstens 8 500 Euro im Jahr für die Gutachtertätigkeit im Dienst: Was ist von `neu` noch zu vergüten, wenn `bisher` (Cent) schon vergütet wurde? -/
def jahresdeckelDienstCent (bisher neu : Nat) : Nat := min neu (850000 - bisher)

/-- § 15 Abs 3 Z 2: Bei verfallener Gebühr (nicht rechtzeitig abgesagt) erhält der Prüfer außerhalb des Dienstes 25 Prozent für den Zeitaufwand, der im Dienst nichts; der Rest bleibt beim Landeshauptmann.

* @key 10012725/p15/abs3/z2 -/
def verfallenAufteilung (verfallenCent : Nat) (imDienst : Bool) : Nat × Nat :=
  let p := if imDienst then 0 else verfallenCent * 25 / 100
  (p, verfallenCent - p)

/-- Aufteilung an den Beträgen: 60 Euro im Dienst 12 / 39 / 9, sonst 51 / 0 / 9; Theorie 1,50 / 1,10 / 2,90; verfallene 30 Euro 7,50 / 22,50; der Jahresdeckel. -/
theorem fsgpv_aufteilung :
    praxisAufteilung 6000 true = (1200, 3900, 900) ∧ praxisAufteilung 6000 false = (5100, 0, 900) ∧
    theorieAufteilung ⟨2026, 12, 28⟩ = some (150, 110, 290) ∧ theorieAufteilung ⟨2012, 12, 1⟩ = none ∧
    verfallenAufteilung 3000 false = (750, 2250) ∧ verfallenAufteilung 3000 true = (0, 3000) ∧
    jahresdeckelDienstCent 849000 2000 = 1000 ∧ jahresdeckelDienstCent 0 1200 = 1200 ∧ jahresdeckelDienstCent 850000 1200 = 0 := by
  decide +kernel

/-! ## Fälligkeit und Führerschein (§ 6 Abs 14, § 15 Abs 5) -/

/-- § 6 Abs 14 Satz 3: Ist eine angefallene Gebühr schon zu entrichten? Erst, wenn eine praktische Fahrprüfung für diese oder eine andere Klasse bestanden ist; davor nach diesem Satz nicht.

* @key 10012725/p6/abs14/satz3 -/
def zuEntrichten (praktischBestandeneKlassen : List Klasse) : Wertung := ofBool (!praktischBestandeneKlassen.isEmpty)

/-- § 6 Abs 14 Satz 5: Spätester Tag der Vorschreibung mit Bescheid: 18 Monate nach der letzten Fahrprüfung. Auch wer nie besteht, wird also zur Zahlung aufgefordert.

* @key 10012725/p6/abs14/satz5 -/
def vorschreibungSpaetestens (letztePruefung : Datum) : Datum := Datum.plusMonate letztePruefung 18

/-- § 6 Abs 14 Satz 4: Sind die Gebühren noch gestundet? Mehrere Klassen beantragt, nicht alle bestanden, kein sofortiger Führerschein gewünscht, und höchstens 18 Monate. Der Beginn der Monate ist Eingabe.

* @key 10012725/p6/abs14/satz4 -/
def gestundet (mehrereBeantragt alleBestanden sofortGewuenscht : Bool) (monateSeitBeginn : Nat) : Bool :=
  mehrereBeantragt && !alleBestanden && !sofortGewuenscht && decide (monateSeitBeginn ≤ 18)

/-- § 6 Abs 14 Satz 1 mit Abs 11 Satz 4: Ist ein Kostenblatt auszuhändigen? Bei bestandener Prüfung ja; sind nicht alle beantragten Klassen bestanden und wird kein Führerschein gewünscht, nein. Ohne Bestehen sagt der Text nichts.

* @key 10012725/p6/abs14/satz1
* @key 10012725/p6/abs11/satz4 -/
def kostenblattAushaendigen (beantragt bestanden : List Klasse) (fuehrerscheinGewuenscht : Bool) : Wertung :=
  if bestanden.isEmpty || !bestanden.all beantragt.contains then .offen
  else if beantragt.all bestanden.contains || fuehrerscheinGewuenscht then .ja
  else .nein

/-- § 15 Abs 5 Satz 2: Darf der Führerschein hergestellt werden? Nicht, solange fällige Gebühren, auch für vorerst nicht erteilte Klassen, offen sind; sonst hängt es vom Übrigen ab.

* @key 10012725/p15/abs5/satz2 -/
def herstellungErlaubt (offenCent : Nat) : Wertung := if offenCent == 0 then .offen else .nein

/-- Fälligkeit, Stundung und Herstellung; 18 Monate nach der Prüfung am 10. Dezember 2026 ist der 10. Juni 2028. -/
theorem fsgpv_faelligkeit :
    zuEntrichten [] = .nein ∧ zuEntrichten [.A] = .ja ∧
    kostenblattAushaendigen [.B] [.B] false = .ja ∧ kostenblattAushaendigen [.A, .B] [.B] false = .nein ∧ kostenblattAushaendigen [.A, .B] [.B] true = .ja ∧
    kostenblattAushaendigen [.B] [] true = .offen ∧ kostenblattAushaendigen [.B] [.A] true = .offen ∧
    vorschreibungSpaetestens ⟨2026, 12, 10⟩ = ⟨2028, 6, 10⟩ ∧
    gestundet true false false 18 = true ∧ gestundet true false false 19 = false ∧ gestundet true false true 0 = false ∧ gestundet true true false 0 = false ∧ gestundet false false false 0 = false ∧
    herstellungErlaubt 0 = .offen ∧ herstellungErlaubt 1 = .nein := by
  decide +kernel

/-! ## Grenzen der Uhrzeit und des Beginns -/

/-- 23.59 Uhr zwei Tage vorher ist rechtzeitig; am 19. Jänner 2013 gilt die Regel schon. -/
theorem fsgpv_absage_raender :
    absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 8⟩ 1439 true = .ja ∧ absageRechtzeitig ⟨2013, 1, 19⟩ ⟨2013, 1, 17⟩ 600 true = .ja := by
  decide +kernel

end AustrianLawLean.FSGPV.Pruefungsgebuehr15
