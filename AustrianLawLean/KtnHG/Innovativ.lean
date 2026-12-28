import AustrianLawLean.KtnHG.Bewilligung

/-!
# Kärntner Heimgesetz (K-HG): Innovative Projekte und alternative Wohnformen (§ 18a K-HG)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 27. Dezember 2026 (CC BY 4.0). Gesetzesnummer `10000206`. § 18a `LKT40017111`, seit
12. November 2022. Die Vorfassung (`LKT40011763`) kannte die unbefristete alternative Wohn- und Betreuungsform (Abs 3a und 3b) nicht;
für frühere Tage geben die Funktionen mit Stichtag `none`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 18a Abs 1 K-HG:** „Die Landesregierung kann auf Antrag mittels Bescheid unter Vorschreibung erforderlicher Auflagen und einer zeitlichen Befristung auf maximal fünf Jahre für ein solches Modell eine Abweichung von den Bestimmungen der auf §§ 7 Abs. 2 und 13 Abs. 2 beruhenden Verordnung zulassen, wenn durch die Vorlage geeigneter und fundierter Unterlagen glaubhaft gemacht wird, dass die Ziele dieses Gesetzes trotz gegebener Abweichungen von den genannten Bestimmungen gleichermaßen erreicht werden.“ „Eine Abweichung von der in der Verordnung festgelegten Mindestanzahl an Betreuungspersonal pro Bewohner ist nicht zulässig.“
* **§ 18a Abs 3 K-HG:** „Die Frist zur Umsetzung der Auflagen beträgt mindestens sechs Monate, wobei die Landesregierung die Frist in begründeten Fällen um ein Jahr verlängern kann.“
* **§ 18a Abs 3a K-HG:** „Ergibt sich aus einem Modell innovativer Projekte, dass durch dieses Modell die Ziele dieses Gesetzes erreicht werden, kann der Träger nach mindestens vier Jahren durchgehenden Betriebes einen Antrag auf unbefristete Bewilligung einer alternativen Wohn- und Betreuungsform stellen.“
* **§ 18a Abs 4 K-HG:** „Die nach Abs. 1 oder Abs. 3a erteilte Bewilligung ist von der Landesregierung abzuerkennen, sofern die Ziele dieses Gesetzes trotz erteilter Auflagen nicht erreicht werden und die Erreichung der Ziele trotz Vorschreibung weiterer Auflagen innerhalb der nach Abs. 3 gesetzten Frist nicht möglich ist oder ein Fall des § 16 Abs. 8 vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Jahres- und Monatsfristen rechnen mit `Datum.plusJahre` und `Datum.plusMonate`; eine Höchstdauer endet spätestens am
    gleichen Kalendertag, eine Mindestdauer ist an diesem Tag erreicht.
(2) Die Verlängerung nach Abs 3 ist „um ein Jahr“. Genau ein Jahr mehr ist gedeckt; ob auch eine kürzere Verlängerung zulässig
    ist, sagt der Text nicht (`offen`); eine längere deckt der Wortlaut nicht.
(3) Ob eine Abweichung die Mindestzahl des Personals berührt, legt die Verordnung fest; sie ist Eingabe.

## Rechtsprechung

Abgefragt im RIS am 27. Dezember 2026 unter der RIS-Abkürzung ‚HeimG Krnt 1996‘ (VwGH und LVwG). Die acht Rechtssätze zu ‚§ 18a‘ betreffen die frühere Anzeigepflicht für kleine Einrichtungen, die unter derselben
Paragraphennummer stand (etwa VwGH 2003/10/0252, 2004/10/0198, 2006/10/0172), nicht die innovativen Projekte. Zu § 18a in
der heutigen Fassung wurde keine Entscheidung gefunden.

## Geltungsbeginn

§ 18a gilt in der abgebildeten Fassung seit 12. November 2022 (LGBl Nr 90/2022); die Übergangsbestimmungen dieses Gesetzes
(Art II) nennen § 18a nicht. Für Projekte und Anträge davor geben die Funktionen mit Stichtag `none`. Die Funktionen zur Frist nach
Abs 3 und zur Aberkennung nach Abs 4 haben keinen Stichtag, weil die Vorfassung dort gleich lautete (bis auf Abs 3a).

## Befunde

* **Weniger Personal geht nie (`nie_unter_mindestpersonal`):** Kein Modell darf die Mindestzahl an Betreuungspersonal unterschreiten,
  wie gut die Unterlagen auch sind.
* **Vier Jahre Betrieb (`vier_jahre_grenze`):** Ein Betrieb seit 1. März 2023 kann den Antrag ab dem 1. März 2027 stellen.
* **Ohne Aberkennungsgrund keine Aberkennung (`aberkennung_braucht_beides`):** Die Ziele zu verfehlen genügt nicht, solange weitere
  Auflagen sie noch erreichen können.

## Nicht modelliert

Die Form der Bewilligung (Bescheid, Nennung der abweichenden Bestimmungen, Auflagen), die Anwendbarkeit von § 16 Abs 2, 3, 5 und 7a
(Abs 2) und § 16 Abs 9 und 10 (Abs 4 letzter Satz), sowie Abs 3b (alternative Formen gelten als Einrichtungen nach § 1 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18a K-HG (innovative Projekte, alternative Wohnformen; Landesrecht Kärnten) | `befristung_grenze_ktnheim`, `nie_unter_mindestpersonal`, `vier_jahre_grenze`, `aberkennung_braucht_beides`

namespace AustrianLawLean.KtnHG.Innovativ

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Seit diesem Tag gilt § 18a in der abgebildeten Fassung. -/
def inkraft2022 : Datum := ⟨2022, 11, 12⟩

/-! ## Befristetes Projekt (Abs 1) -/

/-- § 18a Abs 1 Satz 2 K-HG: Bleibt die Befristung von `beginn` bis `ende` innerhalb von fünf Jahren? (Annahme 1) -/
def befristungZulaessig (beginn ende : Datum) : Bool :=
  Datum.le ende (beginn.plusJahre 5)

/-- **Grenze:** fünf Jahre ja, ein Tag mehr nein. -/
theorem befristung_grenze_ktnheim :
    befristungZulaessig ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = true ∧ befristungZulaessig ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = false := by
  decide +kernel

/-- § 18a Abs 1 und 2 K-HG (`verfahren`: Antrag liegt vor, die anwendbaren Voraussetzungen des § 16 sind erfüllt, das Modell verfolgt
    die Aufgaben von Einrichtungen nach § 1 Abs 1 und weicht nur von den Verordnungen nach § 7 Abs 2 und § 13 Abs 2 ab): Darf die Abweichung bewilligt werden (`ja` heißt: die Behörde kann, sie muss nicht)? Die Unterlagen machen
    die gleichwertige Zielerreichung glaubhaft, das Mindestpersonal wird nicht unterschritten, die Befristung bleibt in der Grenze. -/
def abweichungBewilligbar (verfahren glaubhaft : Wertung) (personalUnterschritten : Bool) (beginn ende : Datum) : Option Wertung :=
  if Datum.le inkraft2022 beginn then
    some (und (und verfahren glaubhaft) (ofBool (!personalUnterschritten && befristungZulaessig beginn ende)))
  else none

/-- **Weniger Personal geht nie.** -/
theorem nie_unter_mindestpersonal (v g : Wertung) (beginn ende : Datum) (h : Datum.le inkraft2022 beginn = true) :
    abweichungBewilligbar v g true beginn ende = some .nein := by
  cases v <;> cases g <;> simp [abweichungBewilligbar, h, und, ofBool]

example : abweichungBewilligbar .ja .ja false ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = some .ja ∧
    abweichungBewilligbar .ja .offen false ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = some .offen ∧
    abweichungBewilligbar .ja .nein false ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = some .nein ∧
    abweichungBewilligbar .ja .ja false ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = some .nein ∧
    abweichungBewilligbar .nein .ja false ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = some .nein ∧
    abweichungBewilligbar .ja .ja false ⟨2022, 1, 3⟩ ⟨2024, 1, 3⟩ = none := by decide +kernel

/-! ## Weitere Auflagen (Abs 3) -/

/-- § 18a Abs 3 Satz 2 K-HG: Ist eine Umsetzungsfrist von `zustellung` bis `ende` lang genug (mindestens sechs Monate)? -/
def umsetzungsfristGenuegt (zustellung ende : Datum) : Bool :=
  Datum.le (zustellung.plusMonate 6) ende

/-- **Grenze:** sechs Monate ab dem 1. März 2027 sind der 1. September 2027; der 31. August ist zu früh. -/
theorem umsetzungsfrist_grenze :
    umsetzungsfristGenuegt ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = true ∧ umsetzungsfristGenuegt ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = false := by
  decide +kernel

/-- § 18a Abs 3 Satz 2 K-HG: Darf die Umsetzungsfrist von `alt` auf `neu` verlängert werden? Nur in begründeten Fällen, um ein Jahr
    (Annahme 2). `urspruenglich`: letzter Tag der zuerst gesetzten Frist. Ob ‚um ein Jahr‘ je Verlängerung oder insgesamt gilt, sagt
    der Text nicht: Was über ein Jahr nach der ersten Frist hinausgeht, ist offen. -/
def umsetzungsfristVerlaengerbar (begruendet : Wertung) (urspruenglich alt neu : Datum) : Wertung :=
  und begruendet
    (if Datum.le neu alt then .nein
     else if Datum.lt (alt.plusJahre 1) neu then .nein
     else if Datum.lt (urspruenglich.plusJahre 1) neu then .offen
     else if neu = alt.plusJahre 1 then .ja else .offen)

/-- **Grenze:** Um genau ein Jahr ja, länger nein, kürzer offen, gar nicht nein; eine zweite Verlängerung um ein Jahr ist offen. -/
theorem umsetzungsfrist_verlaengerung :
    umsetzungsfristVerlaengerbar .ja ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2028, 9, 1⟩ = .ja ∧
      umsetzungsfristVerlaengerbar .ja ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2028, 9, 2⟩ = .nein ∧
      umsetzungsfristVerlaengerbar .ja ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2028, 3, 1⟩ = .offen ∧
      umsetzungsfristVerlaengerbar .ja ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ = .nein ∧
      umsetzungsfristVerlaengerbar .nein ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2028, 9, 1⟩ = .nein ∧
      umsetzungsfristVerlaengerbar .ja ⟨2027, 9, 1⟩ ⟨2028, 9, 1⟩ ⟨2029, 9, 1⟩ = .offen := by
  decide +kernel

/-! ## Alternative Wohn- und Betreuungsform (Abs 3a) -/

/-- § 18a Abs 3a Satz 1 K-HG: Darf der Träger den Antrag auf unbefristete Bewilligung stellen? Nach mindestens vier Jahren
    durchgehenden Betriebs eines nach Abs 1 bewilligten Modells (`bewilligtNachAbs1`), das die Ziele erreicht. `none` vor dem 12. November 2022. -/
def antragAlternativform (bewilligtNachAbs1 : Bool) (betriebsbeginn heute : Datum) (durchgehend zieleErreicht : Wertung) : Option Wertung :=
  if Datum.le inkraft2022 heute then
    some (und (und durchgehend zieleErreicht) (ofBool (bewilligtNachAbs1 && Datum.le (betriebsbeginn.plusJahre 4) heute)))
  else none

/-- **Vier Jahre:** Betrieb seit 1. März 2023: am 28. Februar 2027 noch nicht, am 1. März 2027 ja. -/
theorem vier_jahre_grenze :
    antragAlternativform true ⟨2023, 3, 1⟩ ⟨2027, 2, 28⟩ .ja .ja = some .nein ∧
      antragAlternativform true ⟨2023, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .ja = some .ja ∧
      antragAlternativform true ⟨2023, 3, 1⟩ ⟨2027, 3, 1⟩ .nein .ja = some .nein ∧
      antragAlternativform true ⟨2023, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .nein = some .nein ∧
      antragAlternativform true ⟨2023, 3, 1⟩ ⟨2027, 3, 1⟩ .offen .ja = some .offen ∧
      antragAlternativform false ⟨2023, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .ja = some .nein ∧
      antragAlternativform true ⟨2018, 3, 1⟩ ⟨2022, 3, 1⟩ .ja .ja = none := by
  decide +kernel

/-- § 18a Abs 3a Satz 2 und 3 K-HG: Muss die unbefristete Bewilligung erteilt werden? Wenn der Antrag zulässig ist, die
    Voraussetzungen des befristeten Betriebs (Abs 1) vorliegen und voraussichtlich weiterbestehen. Sinngemäß gelten das Verbot, die
    Mindestzahl des Personals zu unterschreiten (`personalUnterschritten`), und Abs 2 (`verfahren`: die anwendbaren Voraussetzungen
    des § 16). -/
def unbefristetZuErteilen (antragZulaessig voraussetzungen weiterbestehen verfahren : Wertung)
    (personalUnterschritten : Bool) : Wertung :=
  und (und antragZulaessig (und voraussetzungen weiterbestehen)) (und verfahren (ofBool (!personalUnterschritten)))

/-- **Auch unbefristet nie mit weniger Personal.** -/
theorem unbefristet_nie_unter_mindestpersonal (a v w f : Wertung) : unbefristetZuErteilen a v w f true = .nein := by
  cases a <;> cases v <;> cases w <;> cases f <;> decide

example : unbefristetZuErteilen .ja .ja .ja .ja false = .ja ∧ unbefristetZuErteilen .ja .ja .nein .ja false = .nein ∧
    unbefristetZuErteilen .ja .nein .ja .ja false = .nein ∧ unbefristetZuErteilen .nein .ja .ja .ja false = .nein ∧
    unbefristetZuErteilen .ja .offen .ja .ja false = .offen ∧ unbefristetZuErteilen .ja .ja .ja .nein false = .nein := by decide

/-! ## Aberkennung (Abs 4) -/

/-- § 18a Abs 4 K-HG: Muss die Bewilligung aberkannt werden? Wenn die Ziele trotz erteilter Auflagen nicht erreicht werden **und**
    auch weitere Auflagen sie in der Frist nicht erreichbar machen, **oder** ein Fall des § 16 Abs 8 vorliegt (`entzugsfall`,
    `Bewilligung.entzug`). Lesart: Der Satzbau ließe auch ‚nicht erreicht und (nicht erreichbar oder Entzugsfall)‘ zu; das Modell liest
    den Entzugsfall als eigenen Grund. -/
def aberkennungPflicht (zieleTrotzAuflagenErreicht mitWeiterenAuflagenErreichbar entzugsfall : Wertung) : Wertung :=
  oder (und (nicht zieleTrotzAuflagenErreicht) (nicht mitWeiterenAuflagenErreichbar)) entzugsfall

/-- **Beides nötig:** Sind die Ziele mit weiteren Auflagen noch erreichbar oder werden sie erreicht, folgt ohne Entzugsfall keine
    Aberkennung. -/
theorem aberkennung_braucht_beides (z w : Wertung) :
    aberkennungPflicht z .ja .nein = .nein ∧ aberkennungPflicht .ja w .nein = .nein := by
  cases z <;> cases w <;> decide

example : aberkennungPflicht .nein .nein .nein = .ja ∧ aberkennungPflicht .ja .nein .ja = .ja ∧
    aberkennungPflicht .nein .offen .nein = .offen := by decide

end AustrianLawLean.KtnHG.Innovativ
