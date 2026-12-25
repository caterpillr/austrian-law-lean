import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Der Verkürzungszuschlag (§ 30a FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 30a `NOR40273558` (seit 1. Jänner 2026).

* **§ 30a Abs 1:** „Die Abgabenbehörden sind berechtigt, eine Abgabenerhöhung von im Zuge einer abgabenrechtlichen Überprüfungsmaßnahme festgestellten Nachforderungen, soweit hinsichtlich der diese begründenden Unrichtigkeiten der Verdacht eines Finanzvergehens besteht, festzusetzen, sofern dieser Betrag für ein Jahr (einen Veranlagungszeitraum) insgesamt 33 000 Euro, in Summe jedoch 100 000 Euro nicht übersteigt, sich der Abgabe- oder Abfuhrpflichtige spätestens 14 Tage nach Festsetzung der Abgabennachforderung mit dem Verkürzungszuschlag einverstanden erklärt oder diesen beantragt und er auf die Erhebung eines Rechtsmittels gegen die Festsetzung der Abgabenerhöhung wirksam verzichtet. Werden die Abgabenerhöhung und die dieser zugrundeliegenden Abgabennachforderungen innerhalb eines Monats nach deren Festsetzung tatsächlich mit schuldbefreiender Wirkung zur Gänze entrichtet, so tritt Straffreiheit hinsichtlich der im Zusammenhang mit diesen Abgabennachforderungen begangenen Finanzvergehen ein. Für die der Abgabenerhöhung zugrundeliegenden Abgabennachforderungen kann die Monatsfrist durch Gewährung von Zahlungserleichterungen (§ 212 BAO) auf höchstens sechs Monate verlängert werden. Für die Abgabenerhöhung darf ein Zahlungsaufschub nicht gewährt werden.“
* **§ 30a Abs 1a:** „Die Abgabenerhöhung beträgt 10 % der Summe der festgestellten Nachforderungen. Übersteigt die Summe der festgestellten Nachforderungen 50 000 Euro, ist die Abgabenerhöhung mit 15 % zu bemessen.“
* **§ 30a Abs 2:** Bei mehreren Überprüfungsmaßnahmen, „gleichzeitig oder in unmittelbarer Folge durchgeführt“, ist „die Summe aller Verkürzungsbeträge“ maßgeblich.
* **§ 30a Abs 3:** Tritt Straffreiheit nicht ein, „so entfällt ab diesem Zeitpunkt die Verpflichtung zur Entrichtung der Abgabenerhöhung“. **Abs 4:** Wird die Abgabenschuld herabgesetzt, ist die Erhöhung „unter rückwirkender Berücksichtigung des Herabsetzungsbetrages“ neu zu berechnen.
* **§ 30a Abs 5:** Unzulässig „im Zusammenhang mit Eingangs- und Ausgangsabgaben sowie mit § 11 Abs. 3 des Mineralölsteuergesetzes 2022“.
* **§ 30a Abs 6:** Ausgeschlossen, „wenn hinsichtlich der betroffenen Abgaben bereits ein Finanzstrafverfahren anhängig ist, eine Selbstanzeige vorliegt oder es einer Bestrafung bedarf, um den Täter von der Begehung weiterer Finanzvergehen abzuhalten“.

| Tag der Festsetzung | Fassung | Grenze je Jahr | Grenze in Summe | Satz | Ausschluss nach Abs 5 | Verlängerung |
|---|---|---|---|---|---|---|
| ab 1. Jänner 2011 | `NOR40123217`, `NOR40144874` | 10 000 Euro | 33 000 Euro | 10 % | Zölle und Abgaben, die von den Zollämtern zu erheben sind | nein |
| ab 30. Dezember 2014 | `NOR40166767` | 10 000 Euro | 33 000 Euro | 10 % | Eingangs- und Ausgangsabgaben, Finanzvergehen mit Mindestgeldstrafe | nein |
| ab 20. Juli 2024 | `NOR40264215` | keine | 33 000 Euro | 10 % | Eingangs- und Ausgangsabgaben, § 11 Abs 3 MinStG | sechs Monate |
| ab 1. Jänner 2026 | `NOR40273558` | 33 000 Euro | 100 000 Euro | 10 oder 15 % | wie 2024 | sechs Monate |

## Rechtsprechung

Abfrage am 23. Dezember 2026 nach Norm § 30a: VwGH 5, Justiz 0 Treffer. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 2012/16/0090:** § 30a Abs 5 ist eine Verfahrensbestimmung und gilt ab dem Inkrafttreten auch für früher entstandene Abgaben; die Behörde zweiter Instanz entscheidet nach der Rechtslage im Zeitpunkt ihrer Entscheidung. Das Modell fragt deshalb nach dem Tag der Festsetzung.
* **VwGH 2012/16/0059:** Zu verzichten ist nur auf das Rechtsmittel gegen die Erhöhung; die Abgabenbescheide selbst können bekämpft werden. Für die Grenze zählt der Betrag, der als Nachforderung festgestellt wurde und hinsichtlich dessen der Verdacht eines Finanzvergehens besteht.

## Befunde

* **Die Grenze je Jahr war von Juli 2024 bis Ende 2025 weggefallen** (`grenzen_im_lauf_der_zeit`): 30 000 Euro aus einem Jahr waren 2023 zu viel, 2025 nicht.
* **Sprung bei 50 000 Euro** (`satz_sprung`): Ein Cent mehr hebt den Zuschlag von 5 000 auf 7 500 Euro.
* **Der 24. Dezember war bei der BAO immer frei** (`zustimmungsfrist_heiligabend_2012`): Vierzehn Tage nach dem 10. Dezember 2012 endeten erst am 27. Dezember, obwohl § 33 AVG den 24. Dezember erst seit 2013 nennt.

**Annahmen:** ‚Festsetzung‘ ist der Tag, an dem der Bescheid bekanntgegeben ist. Fristen enden an einem Samstag, Sonntag oder Feiertag, am Karfreitag und am 24. Dezember erst am nächsten Werktag (§ 108 Abs 3 BAO). Die Erhöhung ist auf ganze Cent abgerundet.

**Lesarten:**
* **Satz (Abs 1a):** Für „die Summe der festgestellten Nachforderungen“ zählen wie für die Grenze nur Nachforderungen mit Verdacht. Gegenlesart: alle festgestellten (`satz_nur_mit_verdacht`).
* **Monatsfrist:** Werden Nachforderung und Erhöhung an verschiedenen Tagen festgesetzt, kann „nach deren Festsetzung“ für die Nachforderung ab dem früheren oder ab dem späteren Tag rechnen; dazwischen bleibt das Ergebnis `offen`. Für die Erhöhung zählt hier der Tag ihrer eigenen
  Festsetzung; Gegenlesart: Wird die Nachforderung erst später festgesetzt, beginnt die Frist auch für die Erhöhung erst dann (`erhoehung_eigener_tag`).
* **Zuschlag trotz Ausschlusses:** Fehlt ein Erfordernis des Abs 1, tritt keine Straffreiheit ein (Abs 3). Setzt die Behörde den Zuschlag fest, obwohl Abs 5 oder 6 ihn ausschließt, und wird alles bezahlt, sagt das Gesetz nicht, ob Straffreiheit eintritt: `offen`.

## Nicht modelliert

* Die weitere Verfolgung anderer Verkürzungen (Abs 7), die Einordnung als Nebenanspruch (Abs 8), der Verfall trotz Straffreiheit (Abs 9, siehe `Verfall`), die Bewilligung der Zahlungserleichterung (§ 212 BAO), die Ermessensübung der Behörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30a FinStrG (Verkürzungszuschlag: Betragsgrenzen in vier Fassungen, Satz, Zustimmung binnen 14 Tagen, Zahlung binnen eines Monats, Ausschlüsse), VwGH 2012/16/0090, 2012/16/0059 | `grenzen_im_lauf_der_zeit`, `satz_sprung`, `festsetzung_faelle`, `straffrei_faelle`, `zustimmungsfrist_heiligabend_2012`

namespace AustrianLawLean.FinStrG.Verkuerzungszuschlag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open Geltung (seit)

/-! ## Betragsgrenzen und Satz (§ 30a Abs 1, 1a, 2) -/

/-- Eine festgestellte Nachforderung in Cent für ein Jahr (Veranlagungszeitraum). `verdacht`: Hinsichtlich der Unrichtigkeit besteht der Verdacht eines Finanzvergehens. -/
structure Nachforderung where
  jahr : Nat
  cent : Nat
  verdacht : Bool
  deriving DecidableEq, Repr

/-- Summe der Nachforderungen mit Verdacht, in Cent. Bei mehreren Überprüfungsmaßnahmen (Abs 2) gehören alle in die Liste. -/
def summe (ns : List Nachforderung) : Nat := ((ns.filter (·.verdacht)).map (·.cent)).sum

/-- Summe der Nachforderungen mit Verdacht für ein Jahr, in Cent. -/
def summeJahr (ns : List Nachforderung) (j : Nat) : Nat := summe (ns.filter fun n => n.jahr = j)

/-- § 30a Abs 1: Grenze je Jahr (`none`: keine) und Grenze in Summe, in Cent, nach dem Tag der Festsetzung. `none` vor 2011: kein Verkürzungszuschlag. -/
def grenzen (festsetzung : Datum) : Option (Option Nat × Nat) :=
  if seit .zuschlag2026 festsetzung then some (some 3300000, 10000000)
  else if seit .novelle2024 festsetzung then some (none, 3300000)
  else if seit .novelle2011 festsetzung then some (some 1000000, 3300000)
  else none

/-- § 30a Abs 1 und 2: Halten die Nachforderungen die Grenzen ein? -/
def betragZulaessig (festsetzung : Datum) (ns : List Nachforderung) : Bool :=
  match grenzen festsetzung with
  | none => false
  | some (jeJahr, gesamt) => decide (summe ns ≤ gesamt) && (match jeJahr with
    | none => true
    | some g => ns.all fun n => decide (summeJahr ns n.jahr ≤ g))

/-- **Befund:** 30 000 Euro aus einem Jahr: 2023 zu viel, ab 20. Juli 2024 zulässig, auch 2026. 45 000 Euro aus zwei Jahren erst ab 2026. Beträge ohne Verdacht zählen nicht. -/
theorem grenzen_im_lauf_der_zeit :
    betragZulaessig ⟨2024, 7, 19⟩ [⟨2020, 3000000, true⟩] = false ∧ betragZulaessig ⟨2024, 7, 20⟩ [⟨2020, 3000000, true⟩] = true ∧ betragZulaessig ⟨2026, 1, 1⟩ [⟨2020, 3000000, true⟩] = true ∧
    betragZulaessig ⟨2025, 12, 31⟩ [⟨2020, 3000000, true⟩, ⟨2021, 1500000, true⟩] = false ∧ betragZulaessig ⟨2026, 1, 1⟩ [⟨2020, 3000000, true⟩, ⟨2021, 1500000, true⟩] = true ∧
    betragZulaessig ⟨2026, 1, 1⟩ [⟨2020, 3300000, true⟩] = true ∧ betragZulaessig ⟨2026, 1, 1⟩ [⟨2020, 3300000, true⟩, ⟨2020, 1, true⟩] = false ∧ betragZulaessig ⟨2026, 1, 1⟩ [⟨2020, 3300000, true⟩, ⟨2020, 500000, false⟩] = true ∧
    betragZulaessig ⟨2026, 1, 1⟩ [⟨2020, 3300000, true⟩, ⟨2021, 3300000, true⟩, ⟨2022, 3300000, true⟩, ⟨2023, 100000, true⟩] = true ∧ betragZulaessig ⟨2026, 1, 1⟩ [⟨2020, 3300000, true⟩, ⟨2021, 3300000, true⟩, ⟨2022, 3300000, true⟩, ⟨2023, 100001, true⟩] = false ∧
    betragZulaessig ⟨2011, 1, 1⟩ [⟨2009, 1000000, true⟩] = true ∧ betragZulaessig ⟨2011, 1, 1⟩ [⟨2009, 1000001, true⟩] = false ∧ betragZulaessig ⟨2010, 12, 31⟩ [⟨2009, 1000000, true⟩] = false := by
  decide +kernel

/-- § 30a Abs 1a: Prozentsatz der Erhöhung. -/
def prozent (festsetzung : Datum) (summeCent : Nat) : Nat := if seit .zuschlag2026 festsetzung && decide (5000000 < summeCent) then 15 else 10

/-- § 30a Abs 1 und 1a: Verkürzungszuschlag in Cent. Bei nachträglicher Herabsetzung (Abs 4) mit den herabgesetzten Beträgen neu zu rechnen. -/
def zuschlagCent (festsetzung : Datum) (ns : List Nachforderung) : Nat := summe ns * prozent festsetzung (summe ns) / 100

/-- **Befund:** 50 000 Euro: 5 000 Euro Zuschlag; ein Cent mehr: 7 500 Euro. Wird auf 40 000 Euro herabgesetzt, bleiben 4 000 Euro (Abs 4). -/
theorem satz_sprung :
    zuschlagCent ⟨2026, 3, 2⟩ [⟨2020, 2500000, true⟩, ⟨2021, 2500000, true⟩] = 500000 ∧ zuschlagCent ⟨2026, 3, 2⟩ [⟨2020, 2500000, true⟩, ⟨2021, 2500001, true⟩] = 750000 ∧
    zuschlagCent ⟨2026, 3, 2⟩ [⟨2020, 2000000, true⟩, ⟨2021, 2000000, true⟩] = 400000 ∧ zuschlagCent ⟨2025, 12, 31⟩ [⟨2020, 6000000, true⟩] = 600000 := by
  decide +kernel

/-- **Lesart mit Gegenlesart (Abs 1a):** 40 000 Euro mit und 20 000 Euro ohne Verdacht: 10 % von 40 000 Euro. Nach der Gegenlesart überstiege die Summe aller Nachforderungen 50 000 Euro, und der Satz wäre 15 %. -/
theorem satz_nur_mit_verdacht :
    zuschlagCent ⟨2026, 3, 2⟩ [⟨2020, 2000000, true⟩, ⟨2021, 2000000, true⟩, ⟨2021, 2000000, false⟩] = 400000 ∧ prozent ⟨2026, 3, 2⟩ 6000000 = 15 := by
  decide +kernel

/-! ## Darf festgesetzt werden? (§ 30a Abs 1, 5, 6) -/

/-- Wovon die Nachforderung handelt, soweit es für den Ausschluss nach Abs 5 in einer der Fassungen wichtig ist. -/
inductive Zusammenhang where
  /-- Zölle, Eingangs- und Ausgangsabgaben. -/
  | eingangsAusgangsabgabe
  /-- Andere Abgabe, die von den Zollämtern zu erheben ist. -/
  | andereZollamtsabgabe
  /-- Finanzvergehen, das mit einer Mindestgeldstrafe bedroht ist. -/
  | mindestgeldstrafe
  /-- § 11 Abs 3 Mineralölsteuergesetz. -/
  | minStG11Abs3
  | uebrige
  deriving DecidableEq, Repr

/-- § 30a Abs 5: Ist der Zuschlag in diesem Zusammenhang nach der Fassung des Tages unzulässig? -/
def unzulaessigAbs5 (festsetzung : Datum) : Zusammenhang → Bool
  | .eingangsAusgangsabgabe => true
  | .andereZollamtsabgabe => !seit .zuschlag2014 festsetzung
  | .mindestgeldstrafe => seit .zuschlag2014 festsetzung && !seit .novelle2024 festsetzung
  | .minStG11Abs3 => seit .novelle2024 festsetzung
  | .uebrige => false

/-- Alle Zusammenhänge an den Grenztagen. -/
theorem abs5_faelle :
    unzulaessigAbs5 ⟨2026, 3, 2⟩ .eingangsAusgangsabgabe = true ∧ unzulaessigAbs5 ⟨2014, 12, 29⟩ .andereZollamtsabgabe = true ∧ unzulaessigAbs5 ⟨2014, 12, 30⟩ .andereZollamtsabgabe = false ∧
    unzulaessigAbs5 ⟨2014, 12, 29⟩ .mindestgeldstrafe = false ∧ unzulaessigAbs5 ⟨2014, 12, 30⟩ .mindestgeldstrafe = true ∧ unzulaessigAbs5 ⟨2024, 7, 19⟩ .mindestgeldstrafe = true ∧ unzulaessigAbs5 ⟨2024, 7, 20⟩ .mindestgeldstrafe = false ∧
    unzulaessigAbs5 ⟨2024, 7, 20⟩ .minStG11Abs3 = true ∧ unzulaessigAbs5 ⟨2024, 7, 19⟩ .minStG11Abs3 = false ∧ unzulaessigAbs5 ⟨2026, 3, 2⟩ .uebrige = false := by
  decide +kernel

/-- Umstände der Festsetzung. -/
structure Antrag where
  nachforderungen : List Nachforderung
  zusammenhang : Zusammenhang
  /-- Tag der Festsetzung der Nachforderung. -/
  nachforderungFestgesetzt : Datum
  /-- Tag, an dem der Abgabepflichtige zugestimmt oder den Zuschlag beantragt hat. -/
  zugestimmt : Option Datum
  /-- Verzicht auf das Rechtsmittel gegen die Festsetzung der Erhöhung. -/
  verzicht : Bool
  /-- Abs 6: Finanzstrafverfahren hinsichtlich dieser Abgaben schon anhängig. -/
  strafverfahrenAnhaengig : Bool
  /-- Abs 6: Selbstanzeige liegt vor. -/
  selbstanzeige : Bool
  /-- Abs 6: Bestrafung nötig, um den Täter von weiteren Finanzvergehen abzuhalten. -/
  bestrafungNoetig : Wertung
  deriving DecidableEq, Repr

/-- § 30a Abs 1: Ende der vierzehn Tage für Zustimmung oder Antrag. -/
def zustimmungsfrist (nachforderungFestgesetzt : Datum) : Ende := Regel.bao108.ende argKalender (Datum.plusTage nachforderungFestgesetzt 14).toTag

/-- § 30a Abs 1 und 2: Sind die Erfordernisse des Abs 1 erfüllt? Es gibt Nachforderungen mit Verdacht, sie halten die Grenzen ein, der Abgabepflichtige hat verzichtet und rechtzeitig zugestimmt. -/
def erfordernisseAbs1 (festsetzung : Datum) (a : Antrag) : Wertung :=
  if decide (summe a.nachforderungen = 0) || !betragZulaessig festsetzung a.nachforderungen || !a.verzicht then .nein
  else match a.zugestimmt with
    | none => .nein
    | some z => (zustimmungsfrist a.nachforderungFestgesetzt).rechtzeitig z.toTag

/-- § 30a Abs 5 und 6: Ist der Zuschlag unzulässig oder ausgeschlossen? -/
def ausgeschlossen (festsetzung : Datum) (a : Antrag) : Wertung :=
  if unzulaessigAbs5 festsetzung a.zusammenhang || a.strafverfahrenAnhaengig || a.selbstanzeige then .ja else a.bestrafungNoetig

/-- § 30a Abs 1, 2, 5, 6: Darf der Zuschlag am Tag `festsetzung` festgesetzt werden? -/
def festsetzbar (festsetzung : Datum) (a : Antrag) : Wertung := Wertung.und (erfordernisseAbs1 festsetzung a) (Wertung.nicht (ausgeschlossen festsetzung a))

/-- Musterfall: 20 000 Euro Umsatzsteuer für 2023, festgesetzt am Montag, 2. März 2026, Zustimmung am letzten Tag. -/
def musterAntrag : Antrag := ⟨[⟨2023, 2000000, true⟩], .uebrige, ⟨2026, 3, 2⟩, some ⟨2026, 3, 16⟩, true, false, false, .nein⟩

/-- Jede Voraussetzung für sich. Fällt der vierzehnte Tag auf einen Samstag (14. März 2026), genügt der Montag. -/
theorem festsetzung_faelle :
    festsetzbar ⟨2026, 3, 20⟩ musterAntrag = .ja ∧ festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with zugestimmt := some ⟨2026, 3, 17⟩ } = .nein ∧ festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with zugestimmt := none } = .nein ∧
    festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with nachforderungFestgesetzt := ⟨2026, 2, 28⟩ } = .ja ∧ festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with nachforderungFestgesetzt := ⟨2026, 2, 27⟩ } = .nein ∧
    festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with verzicht := false } = .nein ∧ festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with strafverfahrenAnhaengig := true } = .nein ∧ festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with selbstanzeige := true } = .nein ∧
    festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with bestrafungNoetig := .ja } = .nein ∧ festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with bestrafungNoetig := .offen } = .offen ∧ festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with zusammenhang := .eingangsAusgangsabgabe } = .nein ∧
    festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with nachforderungen := [⟨2023, 3300001, true⟩] } = .nein ∧
    festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with nachforderungen := [⟨2023, 2000000, false⟩] } = .nein ∧ festsetzbar ⟨2026, 3, 20⟩ { musterAntrag with nachforderungen := [] } = .nein := by
  decide +kernel

/-- § 108 Abs 3 BAO kennt den 24. Dezember ohne Stichtag: 14 Tage nach dem 10. Dezember 2012 enden erst am 27. Dezember 2012. -/
theorem zustimmungsfrist_heiligabend_2012 :
    zustimmungsfrist ⟨2012, 12, 10⟩ = .am (Datum.toTag ⟨2012, 12, 27⟩) := by decide +kernel

/-! ## Straffreiheit durch Zahlung (§ 30a Abs 1 Satz 2 bis 4, Abs 3) -/

/-- § 30a Abs 1: Monate für die Zahlung der Nachforderung: einer; seit 20. Juli 2024 mit Zahlungserleichterung bis zu sechs. Für die Erhöhung bleibt es stets bei einem. -/
def zahlungsmonate (festsetzung : Datum) (bewilligt : Option Nat) : Nat :=
  match bewilligt with
  | none => 1
  | some n => if seit .novelle2024 festsetzung then max 1 (min n 6) else 1

/-- Letzter Tag einer Frist von `n` Monaten ab `d` nach § 108 BAO. -/
def monatsende (d : Datum) (n : Nat) : Ende := Regel.bao108.ende argKalender (Datum.plusMonate d n).toTag

/-- § 30a Abs 1 Satz 2 bis 4: Ist rechtzeitig gezahlt? `erhoehungBezahlt`, `nachforderungBezahlt`: Tag der gänzlichen Entrichtung mit schuldbefreiender Wirkung. -/
def rechtzeitigGezahlt (nachforderungFestgesetzt erhoehungFestgesetzt : Datum) (bewilligt : Option Nat) (nachforderungBezahlt erhoehungBezahlt : Option Datum) : Wertung :=
  match nachforderungBezahlt, erhoehungBezahlt with
  | some n, some e =>
    let m := zahlungsmonate erhoehungFestgesetzt bewilligt
    let f := (monatsende nachforderungFestgesetzt m).frueh
    let s := (monatsende erhoehungFestgesetzt m).spaet
    Wertung.und ((Ende.aus (min f s) (max f s)).rechtzeitig n.toTag) ((monatsende erhoehungFestgesetzt 1).rechtzeitig e.toTag)
  | _, _ => .nein

/-- Beide am 2. März 2026 festgesetzt: Zahlung bis 2. April. Mit bewilligter Erleichterung darf die Nachforderung bis 2. September dauern, die Erhöhung nicht. Ungleiche Tage der Festsetzung: dazwischen offen. -/
theorem zahlung_faelle :
    let z (b : Option Nat) (n e : Option Datum) := rechtzeitigGezahlt ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ b n e
    z none (some ⟨2026, 4, 2⟩) (some ⟨2026, 4, 2⟩) = .ja ∧ z none (some ⟨2026, 4, 3⟩) (some ⟨2026, 4, 2⟩) = .nein ∧ z (some 12) (some ⟨2026, 9, 2⟩) (some ⟨2026, 4, 2⟩) = .ja ∧ z (some 12) (some ⟨2026, 9, 3⟩) (some ⟨2026, 4, 2⟩) = .nein ∧
    z (some 12) (some ⟨2026, 9, 2⟩) (some ⟨2026, 4, 3⟩) = .nein ∧ z none none (some ⟨2026, 4, 2⟩) = .nein ∧ z none (some ⟨2026, 4, 2⟩) none = .nein ∧
    rechtzeitigGezahlt ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ none (some ⟨2026, 4, 10⟩) (some ⟨2026, 4, 20⟩) = .offen := by
  decide +kernel

/-- **Lesart mit Gegenlesart:** Die Erhöhung wird am 2. März 2026 festgesetzt, die Nachforderung erst am 20. März. Zahlung der Erhöhung am 10. April ist nach der eigenen Frist zu spät; nach der Gegenlesart liefe die Frist bis 20. April. -/
theorem erhoehung_eigener_tag :
    rechtzeitigGezahlt ⟨2026, 3, 20⟩ ⟨2026, 3, 2⟩ none (some ⟨2026, 4, 2⟩) (some ⟨2026, 4, 10⟩) = .nein ∧ (monatsende ⟨2026, 3, 20⟩ 1).rechtzeitig (Datum.toTag ⟨2026, 4, 10⟩) = .ja := by
  decide +kernel

/-- § 30a Abs 1 und 3: Tritt Straffreiheit ein, wenn der Zuschlag am Tag `erhoehungFestgesetzt` festgesetzt ist? Nur mit allen Erfordernissen des Abs 1 und rechtzeitiger Zahlung. War der Zuschlag nach Abs 5 oder 6 ausgeschlossen und ist er trotzdem festgesetzt und bezahlt: `offen`. -/
def straffrei (a : Antrag) (erhoehungFestgesetzt : Datum) (bewilligt : Option Nat) (nachforderungBezahlt erhoehungBezahlt : Option Datum) : Wertung :=
  Wertung.und (Wertung.und (erfordernisseAbs1 erhoehungFestgesetzt a) (rechtzeitigGezahlt a.nachforderungFestgesetzt erhoehungFestgesetzt bewilligt nachforderungBezahlt erhoehungBezahlt))
    (if ausgeschlossen erhoehungFestgesetzt a = .nein then .ja else .offen)

/-- Straffreiheit im Musterfall (Erhöhung am 20. März 2026 festgesetzt und am 20. April bezahlt). Ohne Zustimmung, ohne Verzicht, ohne Verdacht, über der Grenze oder bei verspäteter Zahlung keine; war der Zuschlag ausgeschlossen, offen. -/
theorem straffrei_faelle :
    let s (a : Antrag) := straffrei a ⟨2026, 3, 20⟩ none (some ⟨2026, 4, 2⟩) (some ⟨2026, 4, 20⟩)
    s musterAntrag = .ja ∧ s { musterAntrag with zugestimmt := none } = .nein ∧ s { musterAntrag with verzicht := false } = .nein ∧ s { musterAntrag with nachforderungen := [⟨2023, 2000000, false⟩] } = .nein ∧
    s { musterAntrag with nachforderungen := [⟨2023, 3300001, true⟩] } = .nein ∧ straffrei musterAntrag ⟨2026, 3, 20⟩ none (some ⟨2026, 4, 2⟩) (some ⟨2026, 4, 21⟩) = .nein ∧
    s { musterAntrag with strafverfahrenAnhaengig := true } = .offen ∧ s { musterAntrag with zusammenhang := .eingangsAusgangsabgabe } = .offen ∧ s { musterAntrag with bestrafungNoetig := .offen } = .offen := by
  decide +kernel

/-- Vor dem 20. Juli 2024 half eine Zahlungserleichterung nicht. -/
theorem zahlungsmonate_faelle :
    zahlungsmonate ⟨2024, 7, 19⟩ (some 6) = 1 ∧ zahlungsmonate ⟨2024, 7, 20⟩ (some 6) = 6 ∧ zahlungsmonate ⟨2026, 3, 2⟩ (some 3) = 3 ∧ zahlungsmonate ⟨2026, 3, 2⟩ (some 0) = 1 ∧ zahlungsmonate ⟨2026, 3, 2⟩ none = 1 := by
  decide +kernel

/-- § 30a Abs 3: Was bleibt vom Zuschlag zu zahlen? Steht fest, dass keine Straffreiheit eintritt, entfällt er; schon Gezahltes ist gutzuschreiben. `none`: offen. -/
def geschuldeterZuschlag (straffreiheit : Wertung) (zuschlag : Nat) : Option Nat :=
  match straffreiheit with
  | .ja => some zuschlag
  | .nein => some 0
  | .offen => none

/-- Ausgewiesen (Fälle der Definition): Ohne Straffreiheit kein Zuschlag. -/
theorem zuschlag_entfaellt : geschuldeterZuschlag .nein 500000 = some 0 ∧ geschuldeterZuschlag .ja 500000 = some 500000 ∧ geschuldeterZuschlag .offen 500000 = none := by
  decide

/-- Die Grenze von 33 000 Euro in Summe vor 2026, auf den Cent: von 2011 an über mehrere Jahre, ab 20. Juli 2024 auch in einem Jahr. -/
theorem summengrenze_33000 :
    betragZulaessig ⟨2024, 7, 20⟩ [⟨2020, 3300000, true⟩] = true ∧ betragZulaessig ⟨2024, 7, 20⟩ [⟨2020, 3300001, true⟩] = false ∧
    betragZulaessig ⟨2023, 3, 1⟩ [⟨2018, 1000000, true⟩, ⟨2019, 1000000, true⟩, ⟨2020, 1000000, true⟩, ⟨2021, 300000, true⟩] = true ∧
    betragZulaessig ⟨2023, 3, 1⟩ [⟨2018, 1000000, true⟩, ⟨2019, 1000000, true⟩, ⟨2020, 1000000, true⟩, ⟨2021, 300001, true⟩] = false := by
  decide +kernel

end AustrianLawLean.FinStrG.Verkuerzungszuschlag
