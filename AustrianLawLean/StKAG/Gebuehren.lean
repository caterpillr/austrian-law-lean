import AustrianLawLean.SKAG.Gebuehren

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Vorauszahlung, Gebührenrechnung, Einspruch, Vollstreckbarkeit (§§ 83 und 85 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000106): § 83 (`LST40001682`, ab 7. Dezember 2012),
§ 84 nicht modelliert; § 85 (`LST40014873`, ab 1. Jänner 2014). Quelle: Rechtsinformationssystem des Bundes
(RIS), CC BY 4.0.

* **§ 83 Abs 2:** „Von zahlungsfähigen Patientinnen/Patienten, die zur Tragung der Kosten verpflichtet sind, kann verlangt werden,
  dass sie die LKF-Gebühren, Pflegegebühren und Sonderaufwendungen in der allgemeinen Gebührenklasse bis zu jeweils 10 Tagen, die
  Sondergebühren in der Sonderklasse bis zu jeweils 30 Tagen und die Kostenbeiträge bis zu jeweils 28 Tagen im Vorhinein
  entrichten.“
* **§ 85 Abs 1:** „Sie sind mit dem Tage der Vorschreibung fällig und innerhalb von zwei Wochen zu bezahlen. Nach Ablauf von sechs
  Wochen ab dem Fälligkeitstag sind die gesetzlichen Verzugszinsen zu verrechnen.“
* **§ 85 Abs 3:** „Gegen die Gebührenrechnung kann die/der Verpflichtete binnen zwei Wochen nach Zustellung schriftlich bei der
  Stelle einen begründeten Einspruch erheben, welche die Gebührenrechnung ausgestellt hat. Wird innerhalb dieser Frist kein
  begründeter Einspruch erhoben, so gilt die in der Gebührenrechnung ausgewiesene Zahlungsverpflichtung als endgültig. Ansuchen um
  Gewährung eines Zahlungsaufschubes oder von Teilzahlung gelten nicht als Einspruch.“
* **§ 85 Abs 4:** „Die Gebührenrechnung ist vollstreckbar und gilt als Rückstandsausweis entweder 1. nach Ablauf der zweiwöchigen
  Zahlungsfrist (Abs. 1) oder 2. nach Ablauf von zwei Wochen, gerechnet vom Tage des Ablaufes der erstreckten Zahlungsfrist (Abs. 1)
  oder 3. bei Nichtbezahlung von Teilbeträgen bezüglich des gesamten aushaftenden Betrages nach Ablauf von zwei Wochen nach
  Fälligkeit eines Teilbetrages oder 4. nach Ablauf von zwei Wochen nach rechtskräftiger Entscheidung.“

**Öffentlich oder privat:** §§ 83 und 85 stehen bei den öffentlichen Anstalten. Für private gilt nach § 105 (Z 5) nur § 85 Abs 1
(Fälligkeit, zwei Wochen, Verzugszinsen), und nur für gemeinnützige (§ 51); § 83 und § 85 Abs 3 und 4 stehen nicht darin. Wo die
Verweisnorm eine Vorschrift nicht nennt, gibt die Funktion `offen`.

## Stichtage

§ 83 rechnet ab 7. Dezember 2012, § 85 ab 7. Dezember 2012; die Fassung des § 85 bis 31. Dezember 2013 (`LST40001684`)
unterscheidet sich in diesen Sätzen nur in Abs 4 Z 4 (‚rechtskräftige
Entscheidung im behördlichen Verfahren‘); das Ereignis `entscheidung` meint in beiden Fassungen diese Entscheidung. Davor `offen`. Für Gebührenrechnungen nach dem KAG 1999 siehe ‚Rechtsprechung‘.

## Rechtsprechung

VwGH 4. 10. 2017, Ra 2017/11/0151, ECLI:AT:VWGH:2017:RA2017110151.L01: Die Bezirksverwaltungsbehörde ist erst zuständig, wenn
»eine Gebührenrechnung zugestellt wurde, gegenüber der diese Rechnung ausstellenden Stelle innerhalb der Einspruchsfrist ein
begründeter Einspruch erhoben wurde und, falls diesem von der Krankenanstalt nicht Rechnung getragen wurde, der Einspruch der
Bezirksverwaltungsbehörde vorgelegt wurde«.

VwGH 16. 9. 2008, 2006/11/0157, ECLI:AT:VWGH:2008:2006110157.X01 und X02, zu § 42 Abs 3 KAG 1999 (Vorgängerbestimmung, im
Wortlaut gleichlaufend; Anwendung auf § 85 ist eine **Analogie**): Ohne fristgerechten begründeten Einspruch können gegen Höhe
und Richtigkeit keine Einwendungen mehr erhoben werden; die Rechnung entfaltet aber gegenüber anderen Personen (etwa
Unterhaltspflichtigen) keine Wirkung.

Abgefragt am 25. Dezember 2026: Norm ‚StKAG § 85‘ (Justiz, VwGH, LVwG) ohne Treffer; Suchworte ‚Krankenanstalt‘ und
‚Gebührenrechnung‘ und ‚Einspruch‘ (VwGH: vier Treffer, gelesen; LVwG: 19, nur die Übersicht).

## Befunde

* **Verzugszinsen sind Pflicht** (Wortlaut): In der Steiermark ‚sind‘ sie nach sechs Wochen zu verrechnen, in
  Salzburg ‚können‘ sie verrechnet werden. Die Sätze prüfen nur den Zeitpunkt, nicht Pflicht oder Befugnis.
* **Teilzahlung ist kein Einspruch** (Wortlaut § 85 Abs 3): Wer nur um Raten ansucht, hat keinen Einspruch erhoben.

**Annahmen (Lesarten):** (1) Die Einspruchsfrist von zwei Wochen läuft ab der Zustellung; ob sie sich am Wochenende oder Feiertag
verschiebt, sagt § 85 nicht (`rahmen`, sonst `offen` zwischen beiden Tagen). (2) ‚Nach Ablauf‘ heißt ab dem folgenden Tag.

**Lücke Frühjahr 2020:** Nicht geprüft, ob die COVID-19-Fristengesetze die Zahlungsfrist, die Verzugszinsen oder die
Einspruchsfrist in der Zeit vom 22. März bis 30. April 2020 gehemmt oder unterbrochen haben; die Antworten für Fristen, die in
diese Zeit fallen, sind insoweit nicht gesichert.

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Die Erhebungen bei der Aufnahme und die Einbringung durch die Hauptanstalt (§ 83 Abs 1 und 3), die Kostentragungspflicht (§ 84), die Teilbeträge und Stundung
und die Blutabnahme (§ 85 Abs 1 im Übrigen), der Inhalt der Rechnung (§ 85 Abs 2), die Vollstreckbarkeitsbestätigung und die
Vollstreckung im Verwaltungsweg (§ 85 Abs 5).

@nicht-modelliert 20000106/p83/abs1: Erhebungen und Nachweise bei der Aufnahme.
@nicht-modelliert 20000106/p83/abs3: Einbringung durch die Hauptanstalt.
@nicht-modelliert 20000106/p85/abs2: Inhalt der Gebührenrechnung.
@nicht-modelliert 20000106/p85/abs5: Vollstreckungsbestätigung und Verwaltungsvollstreckung.
-/

-- Modultabelle: §§ 83 und 85 StKAG (Vorauszahlung, Zahlungsfrist, Einspruch, Vollstreckbarkeit) | `einspruch_grenze_stmk`

namespace AustrianLawLean.StKAG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.SKAG.Gebuehren
open AustrianLawLean.Krankenanstalten

def inKraft : Datum := ⟨2012, 12, 7⟩

/-! ## Vorauszahlung (§ 83 Abs 2) -/

/-- Art der Forderung. -/
inductive Vorauszahlung where
  /-- LKF-Gebühren, Pflegegebühren und Sonderaufwendungen in der allgemeinen Gebührenklasse. -/
  | pflegeAllgemein
  /-- Sondergebühren in der Sonderklasse. -/
  | sondergebuehrSonderklasse
  | kostenbeitrag
  deriving DecidableEq, Repr

/-- Höchstzahl der Tage je Vorauszahlung.
@key 20000106/p83/abs2 -/
def hoechstTage : Vorauszahlung → Nat
  | .pflegeAllgemein => 10
  | .sondergebuehrSonderklasse => 30
  | .kostenbeitrag => 28

/-- Darf für `tage` Tage Vorauszahlung verlangt werden? Von Patienten, die nicht zahlungsfähig oder nicht zur Tragung verpflichtet
sind, gibt § 83 keine Befugnis; das Modell sagt dort `offen`. -/
def vorauszahlungZulaessig (stichtag : Datum) (anstalt : Anstaltsart) (art : Vorauszahlung)
    (zahlungsfaehigUndVerpflichtet : Bool) (tage : Nat) : Wertung :=
  if Datum.lt stichtag inKraft then .offen
  else if anstalt != .oeffentlich then .offen
  else if hoechstTage art < tage then .nein
  else if zahlungsfaehigUndVerpflichtet then .ja else .offen

theorem vorauszahlung_grenzen :
    vorauszahlungZulaessig ⟨2026, 1, 7⟩ .oeffentlich .pflegeAllgemein true 10 = .ja ∧
      vorauszahlungZulaessig ⟨2026, 1, 7⟩ .oeffentlich .pflegeAllgemein true 11 = .nein ∧
      vorauszahlungZulaessig ⟨2026, 1, 7⟩ .oeffentlich .sondergebuehrSonderklasse true 30 = .ja ∧
      vorauszahlungZulaessig ⟨2026, 1, 7⟩ .oeffentlich .sondergebuehrSonderklasse true 31 = .nein ∧
      vorauszahlungZulaessig ⟨2026, 1, 7⟩ .oeffentlich .kostenbeitrag true 28 = .ja ∧
      vorauszahlungZulaessig ⟨2026, 1, 7⟩ .oeffentlich .kostenbeitrag true 29 = .nein ∧
      vorauszahlungZulaessig ⟨2026, 1, 7⟩ .oeffentlich .kostenbeitrag false 1 = .offen ∧
      vorauszahlungZulaessig ⟨2012, 1, 7⟩ .oeffentlich .kostenbeitrag true 1 = .offen ∧
      vorauszahlungZulaessig ⟨2026, 1, 7⟩ .privatGemeinnuetzig .kostenbeitrag true 1 = .offen := by
  decide +kernel

/-! ## Zahlungsfrist und Verzugszinsen (§ 85 Abs 1) -/

/-- § 85 Abs 1: bezahlt am `tag` innerhalb der zwei Wochen ab der Vorschreibung? Nur die Regelfrist: eine Stundung oder
Teilzahlung (§ 85 Abs 1) ist nicht berücksichtigt.
@key 20000106/p85/abs1 -/
def bezahltInRegelfrist (vorschreibung : Datum) (art : Anstaltsart) (tag : Datum) (rahmen : Option Regel) (k : Fristkalender) :
    Wertung :=
  if Datum.lt vorschreibung inKraft then .offen
  else if art == .privat then .offen
  else handlungRechtzeitig (Datum.plusTage vorschreibung 14) tag rahmen k

/-- § 85 Abs 1 letzter Satz: sind am `tag` Verzugszinsen zu verrechnen (Pflicht)? Für private ohne Gemeinnützigkeit `offen`. -/
def verzugszinsenPflicht (vorschreibung : Datum) (art : Anstaltsart) (tag : Datum) : Wertung :=
  if Datum.lt vorschreibung inKraft then .offen
  else if art == .privat then .offen
  else .ofBool (Datum.lt (Datum.plusTage vorschreibung 42) tag)

theorem zahlungsfrist_grenze :
    bezahltInRegelfrist ⟨2026, 5, 4⟩ .oeffentlich ⟨2026, 5, 18⟩ none argKalender = .ja ∧
      bezahltInRegelfrist ⟨2026, 5, 4⟩ .oeffentlich ⟨2026, 5, 19⟩ none argKalender = .nein ∧
      verzugszinsenPflicht ⟨2026, 3, 2⟩ .oeffentlich ⟨2026, 4, 13⟩ = .nein ∧
      verzugszinsenPflicht ⟨2026, 3, 2⟩ .privatGemeinnuetzig ⟨2026, 4, 14⟩ = .ja ∧
      verzugszinsenPflicht ⟨2026, 3, 2⟩ .privat ⟨2026, 4, 14⟩ = .offen ∧
      bezahltInRegelfrist ⟨2026, 5, 4⟩ .privatGemeinnuetzig ⟨2026, 5, 19⟩ none argKalender = .nein ∧
      bezahltInRegelfrist ⟨2026, 5, 4⟩ .privat ⟨2026, 5, 18⟩ none argKalender = .offen := by
  decide +kernel

/-- Am selben Tag: Salzburg ‚darf‘, Steiermark ‚muss‘. -/
theorem zinsen_steiermark_salzburg :
    verzugszinsenPflicht ⟨2026, 3, 2⟩ .oeffentlich ⟨2026, 4, 14⟩ = .ja ∧
      SKAG.Gebuehren.verzugszinsenZulaessig ⟨2026, 3, 2⟩ .oeffentlich ⟨2026, 4, 14⟩ = .ja := by
  decide +kernel

/-! ## Einspruch (§ 85 Abs 3) -/

/-- Eine Eingabe gegen die Gebührenrechnung. -/
structure Eingabe where
  tag : Datum
  schriftlich : Bool
  begruendet : Bool
  /-- bei der Stelle, die die Rechnung ausgestellt hat. -/
  beiRechnungsstelle : Bool
  /-- nur ein Ansuchen um Zahlungsaufschub oder Teilzahlung. -/
  nurAufschubOderRaten : Bool

/-- Ist die Eingabe ein wirksamer Einspruch gegen die am `zustellung` zugestellte Rechnung?
@key 20000106/p85/abs3 -/
def wirksamerEinspruch (zustellung : Datum) (art : Anstaltsart) (e : Eingabe) (rahmen : Option Regel) (k : Fristkalender) :
    Wertung :=
  if Datum.lt zustellung inKraft then .offen
  else if art != .oeffentlich then .offen
  else if !(e.schriftlich && e.begruendet && e.beiRechnungsstelle && !e.nurAufschubOderRaten) then .nein
  else if Datum.lt e.tag zustellung then .offen
  else handlungRechtzeitig (Datum.plusTage zustellung 14) e.tag rahmen k

/-- Ein Ansuchen um Raten ist nie ein Einspruch, auch wenn es am selben Tag kommt (ausgewiesen: folgt aus der Definition). -/
theorem teilzahlungsansuchen_kein_einspruch (z : Datum) (h : Datum.lt z inKraft = false) (e : Eingabe)
    (hr : e.nurAufschubOderRaten = true) (r : Option Regel) (k : Fristkalender) :
    wirksamerEinspruch z .oeffentlich e r k = .nein := by
  have hb : (Anstaltsart.oeffentlich != Anstaltsart.oeffentlich) = false := by decide
  simp [wirksamerEinspruch, h, hr]

theorem einspruch_grenze_stmk :
    wirksamerEinspruch ⟨2026, 5, 4⟩ .oeffentlich ⟨⟨2026, 5, 18⟩, true, true, true, false⟩ none argKalender = .ja ∧
      wirksamerEinspruch ⟨2026, 5, 4⟩ .oeffentlich ⟨⟨2026, 5, 19⟩, true, true, true, false⟩ none argKalender = .nein ∧
      wirksamerEinspruch ⟨2026, 5, 4⟩ .oeffentlich ⟨⟨2026, 5, 11⟩, false, true, true, false⟩ none argKalender = .nein ∧
      wirksamerEinspruch ⟨2026, 5, 4⟩ .oeffentlich ⟨⟨2026, 5, 11⟩, true, false, true, false⟩ none argKalender = .nein ∧
      wirksamerEinspruch ⟨2026, 5, 4⟩ .oeffentlich ⟨⟨2026, 5, 11⟩, true, true, false, false⟩ none argKalender = .nein ∧
      wirksamerEinspruch ⟨2012, 5, 4⟩ .oeffentlich ⟨⟨2012, 5, 11⟩, true, true, true, false⟩ none argKalender = .offen ∧
      wirksamerEinspruch ⟨2026, 5, 4⟩ .privatGemeinnuetzig ⟨⟨2026, 5, 11⟩, true, true, true, false⟩ none argKalender = .offen := by
  decide +kernel

/-- Wirkung einer unbeanstandeten Rechnung. -/
inductive Wirkung where
  /-- gegenüber dem Schuldner endgültig (Höhe und Richtigkeit). -/
  | endgueltig
  | einspruchErhoben
  | keineGegenueberDritten
  | offen
  deriving DecidableEq, Repr

/-- § 85 Abs 3 Satz 2 nach Ablauf der Frist, `gegenueberDritten`: die Frage betrifft eine andere Person als den, dem die Rechnung
zugestellt wurde (VwGH 2006/11/0157, Analogie). -/
def wirkung (art : Anstaltsart) (einspruch : Wertung) (gegenueberDritten : Bool) : Wirkung :=
  if art != .oeffentlich then .offen
  else if gegenueberDritten then .keineGegenueberDritten
  else match einspruch with
    | .ja => .einspruchErhoben
    | .nein => .endgueltig
    | .offen => .offen

/-- Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem dritte_nicht_gebunden (w : Wertung) : wirkung .oeffentlich w true = .keineGegenueberDritten := rfl

theorem wirkung_faelle_stmk :
    wirkung .oeffentlich .nein false = .endgueltig ∧ wirkung .oeffentlich .ja false = .einspruchErhoben ∧
      wirkung .oeffentlich .offen false = .offen ∧ wirkung .privat .nein false = .offen ∧
      wirkung .privatGemeinnuetzig .nein true = .offen := by decide

/-! ## Zuständigkeit der Bezirksverwaltungsbehörde (VwGH Ra 2017/11/0151) -/

/-- Die Behörde entscheidet erst nach Zustellung, fristgerechtem begründetem Einspruch, Nichterledigung durch die Krankenanstalt
und Vorlage (§ 85 Abs 3 letzte Sätze).
@key 20000106/p85/abs3 -/
def behoerdeZustaendig (art : Anstaltsart) (zugestellt : Bool) (einspruch : Wertung) (vollRechnungGetragen vorgelegt : Bool) :
    Wertung :=
  if art != .oeffentlich then .offen
  else if !zugestellt || vollRechnungGetragen || !vorgelegt then .nein else einspruch

theorem ohne_zustellung_keine_behoerde (e : Wertung) (v w : Bool) : behoerdeZustaendig .oeffentlich false e v w = .nein := rfl

theorem behoerde_faelle_stmk :
    behoerdeZustaendig .oeffentlich true .ja false true = .ja ∧ behoerdeZustaendig .oeffentlich true .ja true true = .nein ∧
      behoerdeZustaendig .oeffentlich true .ja false false = .nein ∧ behoerdeZustaendig .oeffentlich true .nein false true = .nein ∧
      behoerdeZustaendig .privat true .ja false true = .offen := by decide

/-! ## Vollstreckbarkeit (§ 85 Abs 4) -/

/-- Ab welchem Ereignis die zwei Wochen laufen. -/
inductive Ereignis where
  /-- keine Erstreckung: Vorschreibung, die zweiwöchige Zahlungsfrist läuft ab. -/
  | zahlungsfrist (vorschreibung : Datum)
  /-- erstreckte Zahlungsfrist mit Ablauftag. -/
  | erstreckt (ablauf : Datum)
  /-- nicht bezahlter Teilbetrag mit Fälligkeitstag. -/
  | teilbetrag (faellig : Datum)
  /-- rechtskräftige Entscheidung. -/
  | entscheidung (rechtskraft : Datum)
  deriving Repr

/-- Letzter Tag, an dem noch nicht vollstreckt werden kann. -/
def Ereignis.sperrtag : Ereignis → Datum
  | .zahlungsfrist v => Datum.plusTage v 14
  | .erstreckt a => Datum.plusTage a 14
  | .teilbetrag f => Datum.plusTage f 14
  | .entscheidung r => Datum.plusTage r 14

/-- Vollstreckbar am `tag`? Erst nach Ablauf der zwei Wochen; ist offen, ob sich ihr Ende verschiebt (`rahmen`), ist es auch die
Vollstreckbarkeit. `einspruch`: ist gegen die Rechnung ein Einspruch erhoben (oder noch möglich und unbekannt)? Außer nach
rechtskräftiger Entscheidung (Z 4) ist das Ergebnis dann `offen`: wie Z 1 bis 3 bei einem Einspruch wirken, sagt § 85 nicht.
@key 20000106/p85/abs4 -/
def vollstreckbar (art : Anstaltsart) (e : Ereignis) (einspruch : Wertung) (tag : Datum) (rahmen : Option Regel)
    (k : Fristkalender) : Wertung :=
  if Datum.lt e.sperrtag inKraft then .offen
  else if art != .oeffentlich then .offen
  else
    let w := (handlungRechtzeitig e.sperrtag tag rahmen k).nicht
    match e with
    | .entscheidung _ => w
    | _ => if w == .nein || einspruch == .nein then w else .offen

theorem vollstreckbar_grenzen :
    vollstreckbar .oeffentlich (.zahlungsfrist ⟨2026, 3, 2⟩) .nein ⟨2026, 3, 16⟩ none argKalender = .nein ∧
      vollstreckbar .oeffentlich (.zahlungsfrist ⟨2026, 3, 2⟩) .nein ⟨2026, 3, 17⟩ none argKalender = .ja ∧
      vollstreckbar .oeffentlich (.erstreckt ⟨2026, 4, 1⟩) .nein ⟨2026, 4, 15⟩ none argKalender = .nein ∧
      vollstreckbar .oeffentlich (.teilbetrag ⟨2026, 4, 1⟩) .nein ⟨2026, 4, 16⟩ none argKalender = .ja ∧
      vollstreckbar .oeffentlich (.entscheidung ⟨2026, 4, 1⟩) .nein ⟨2026, 4, 16⟩ none argKalender = .ja ∧
      vollstreckbar .oeffentlich (.entscheidung ⟨2011, 4, 1⟩) .nein ⟨2026, 4, 16⟩ none argKalender = .offen ∧
      vollstreckbar .oeffentlich (.zahlungsfrist ⟨2026, 5, 9⟩) .nein ⟨2026, 5, 25⟩ none argKalender = .offen ∧
      vollstreckbar .oeffentlich (.zahlungsfrist ⟨2026, 3, 2⟩) .ja ⟨2026, 3, 17⟩ none argKalender = .offen ∧
      vollstreckbar .oeffentlich (.entscheidung ⟨2026, 4, 1⟩) .ja ⟨2026, 4, 16⟩ none argKalender = .ja ∧
      vollstreckbar .privatGemeinnuetzig (.entscheidung ⟨2026, 4, 1⟩) .nein ⟨2026, 4, 16⟩ none argKalender = .offen := by
  decide +kernel

example : wirksamerEinspruch ⟨2026, 5, 4⟩ .oeffentlich ⟨⟨2026, 5, 5⟩, true, true, true, true⟩ none argKalender = .nein :=
  teilzahlungsansuchen_kein_einspruch _ (by decide +kernel) _ rfl _ _
example : wirkung .oeffentlich .nein true = .keineGegenueberDritten := dritte_nicht_gebunden _
example : behoerdeZustaendig .oeffentlich false .ja false true = .nein := ohne_zustellung_keine_behoerde _ _ _

end AustrianLawLean.StKAG.Gebuehren
