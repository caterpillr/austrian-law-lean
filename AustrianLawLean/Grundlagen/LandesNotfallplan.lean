import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Externe Notfallpläne der Länder: gemeinsame Fristen

Gemeinsamer Baustein für die Notfallplan-Regeln der Katastrophenhilfegesetze von Wien, Steiermark und Niederösterreich
(`WrKHG.Notfallplaene`, `StmkKSG.Notfallplaene`, `NOeKHG.Notfallplaene`). Er enthält keine Gesetzeszitate; welche Bestimmung
eine Frist anordnet und seit wann, sagt jeweils das Landesmodul. Die Fristfunktionen nehmen den Geltungsbeginn `ab` der Fassung
und antworten davor `offen`; `planNoetig` hat kein Datum und beurteilt nur die geltende Fassung.

Keine Rechtsauskunft. Siehe README.

## Lesarten

* **Zwei Jahre für den Plan (`planRechtzeitig`)**: Frist der Behörde. Ob ein Ende an einem freien Tag rückt, ordnet das
  Landesgesetz nicht an: dazwischen `offen`, ebenso im Frühjahr 2020 (COVID-19-VwBG § 2).
* **Drei Monate vor der Inbetriebnahme (`informationenRechtzeitig`)**: zurückgerechnete Frist. Ist die Inbetriebnahme am letzten
  Tag eines Monats, ist zwischen dem gleich bezifferten Tag und dem Monatsletzten des Zielmonats `offen`. Fällt der letzte Tag auf
  einen freien Tag, ist zwischen dem vorangehenden Werktag und diesem Tag `offen`; auf einen späteren Tag rückt die Frist nie. Die COVID-Unterbrechung von
  Verfahrensfristen ist auf diese Pflicht des Betreibers nicht angewandt (Lesart: keine Frist in einem anhängigen Verfahren).
* **Sechs Wochen Auflage (`auflageReicht`)**: Der Text sagt nicht, wie gezählt wird. Zählt man den ersten Tag mit, genügen 42
  Tage; nach der Wochenrechnung (§ 32 Abs 2 AVG) erst 43. Genau 42 Tage sind daher `offen`, ab 43 `ja`. Ob ein Auflagetag mit
  Amtsstunden gemeint ist, sagt der Text ebenfalls nicht.
* **Alle drei Jahre (`ueberpruefungInFrist`)**: Höchstabstand seit der letzten Überprüfung; `ja` heißt nur, dass dieser Abstand
  eingehalten ist. Eine wesentliche Änderung des Betriebes verpflichtet unabhängig davon (`ueberpruefungFaellig`). Ob ein Ende an
  einem freien Tag rückt, ordnet das Gesetz nicht an: bis zum folgenden Werktag `offen`, ebenso bei Fristen, die das Frühjahr 2020
  berühren.
-/
-- Modultabelle: Gemeinsame Fristen der externen Notfallpläne (Wien, Steiermark, Niederösterreich) | `planRechtzeitig_grenze_beispiel`, `auflageReicht_grenze`

namespace AustrianLawLean.Grundlagen.LandesNotfallplan

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender vorangehenderTagAvg)

/-- Ist der Plan am Tag `erstellt` rechtzeitig, wenn die Informationen am Tag `info` übermittelt wurden? Höchstens zwei Jahre.
Vor `ab` (Übermittlung vor der Fassung) `offen`, ebenso wenn `erstellt` vor `info` liegt. -/
def planRechtzeitig (ab info erstellt : Datum) : Wertung :=
  if Datum.lt info ab || Datum.lt erstellt info then .offen
  else GrundverkehrFrist.behoerdenfrist info (info.plusJahre 2) erstellt

/-- Rechnerisch letzter Tag, um „drei Monate vor“ `inbetriebnahme` Informationen zu liefern (gleich bezifferter Tag, sonst
Monatsletzter). -/
def informationenLetzterTag (inbetriebnahme : Datum) : Datum := DatumZurueck.monateZurueck inbetriebnahme 3

/-- Späteste Lesart des letzten Tages: Ist die Inbetriebnahme ein Monatsletzter, der Monatsletzte des Zielmonats, sonst
`informationenLetzterTag`. -/
def informationenLetzterTagSpaet (inbetriebnahme : Datum) : Datum :=
  let d := informationenLetzterTag inbetriebnahme
  if inbetriebnahme.tag == Datum.tageImMonat inbetriebnahme.jahr inbetriebnahme.monat then
    ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩
  else d

/-- § 8 Abs 1 (Steiermark, Niederösterreich): Ist der Plan am Tag `erstellt` rechtzeitig, „spätestens innerhalb von zwei Jahren
nach dem im Abs. 4 genannten Zeitpunkt“? Was dieser Zeitpunkt ist, sagt der Text nicht: der Tag der Lieferung (`geliefert`) oder
der letzte Liefertag drei Monate vor der Inbetriebnahme (bei Monatsletzten auch dessen späte Lesart). `ja`, wenn alle Lesarten ja
sagen, `nein`, wenn alle nein sagen, sonst `offen`. -/
def planRechtzeitigNachAbs4 (ab inbetriebnahme geliefert erstellt : Datum) : Wertung :=
  let a := planRechtzeitig ab geliefert erstellt
  let b := planRechtzeitig ab (informationenLetzterTag inbetriebnahme) erstellt
  let c := planRechtzeitig ab (informationenLetzterTagSpaet inbetriebnahme) erstellt
  if a = .ja ∧ b = .ja ∧ c = .ja then .ja
  else if a = .nein ∧ b = .nein ∧ c = .nein then .nein
  else .offen

/-- Sind die Informationen „spätestens drei Monate vor der Inbetriebnahme“ am Tag `geliefert` rechtzeitig? `ja` bis zum
vorangehenden Werktag des frühesten Stichtags, `nein` nach dem spätesten Stichtag (eine zurückgerechnete Frist rückt nie
auf einen späteren Tag), sonst `offen`. Vor `ab`, auch wenn der Stichtag selbst vor `ab` liegt, `offen`. -/
def informationenRechtzeitig (ab inbetriebnahme geliefert : Datum) : Wertung :=
  if Datum.lt geliefert ab || Datum.lt (informationenLetzterTag inbetriebnahme) ab then .offen
  else
    let frueh := vorangehenderTagAvg (argKalender .offen) (informationenLetzterTag inbetriebnahme).toTag
    let spaet := (informationenLetzterTagSpaet inbetriebnahme).toTag
    if geliefert.toTag ≤ frueh then .ja else if spaet < geliefert.toTag then .nein else .offen

/-- Liegt der Entwurf mindestens sechs Wochen auf? `erster` und `letzter` sind die Tage der Auflage. `ja` ab 43 Tagen, bei genau
42 Tagen `offen` (Zählweise), vor `ab` oder bei verkehrter Reihenfolge `offen`. -/
def auflageReicht (ab erster letzter : Datum) : Wertung :=
  if Datum.lt erster ab || Datum.lt letzter erster then .offen
  else if Datum.le (erster.plusTage 42) letzter then .ja
  else if Datum.le (erster.plusTage 41) letzter then .offen else .nein

/-- Liegt `heute` noch im Höchstabstand von drei Jahren seit der Überprüfung `letzte`? Vor `ab` oder bei `heute` vor `letzte`
`offen`. Lag die letzte Überprüfung vor `ab`, ist das Ergebnis `nein`, sobald seit `ab` mehr als drei Jahre ohne
Überprüfung vergangen sind, sonst `offen`. -/
def ueberpruefungInFrist (ab letzte heute : Datum) : Wertung :=
  if Datum.lt heute letzte then .offen
  else if Datum.lt letzte ab then
    if GrundverkehrFrist.behoerdenfrist ab (ab.plusJahre 3) heute == .nein then .nein else .offen
  else GrundverkehrFrist.behoerdenfrist letzte (letzte.plusJahre 3) heute

/-- Ist eine Überprüfung jetzt geboten? Bei einer wesentlichen Änderung des Betriebes seit der letzten Überprüfung oder nach
Ablauf des Höchstabstands. `nein` nur, wenn beides feststeht; vor `ab` `offen`. -/
def ueberpruefungFaellig (ab letzte heute : Datum) (wesentlicheAenderung : Wertung) : Wertung :=
  if Datum.lt heute ab then .offen
  else (ueberpruefungInFrist ab letzte heute).nicht.oder wesentlicheAenderung

/-- Eine Entscheidung der Behörde, dass kein externer Notfallplan nötig ist. -/
inductive Absehen where
  /-- Keine solche Entscheidung. -/
  | keines
  /-- Entschieden: `form` sagt, ob die vom Land verlangte Form (etwa Bescheid) gewahrt ist, `begruendet`, ob die Entscheidung
  begründet ist und auf den Informationen des Sicherheitsberichts beruht. -/
  | entschieden (form : Bool) (begruendet : Wertung)

/-- Muss die Behörde für einen Betrieb der oberen Klasse einen externen Notfallplan erstellen? Ohne Entscheidung oder ohne die
verlangte Form `ja`; bei begründeter Entscheidung in der Form `nein`; sonst `offen` (die Entscheidung steht, ihre
Rechtmäßigkeit ist nicht geklärt). -/
def planNoetig : Absehen → Wertung
  | .keines => .ja
  | .entschieden false _ => .ja
  | .entschieden true b => if b == .ja then .nein else .offen

/-! ## Sätze und Beispiele -/

/-- Ende an einem Freitag (1. März 2030): rechtzeitig am Freitag, nicht mehr am Samstag. Ende an einem Samstag (2. März 2030):
rechtzeitig am Samstag, am Montag `offen`, am Dienstag nicht mehr. -/
theorem planRechtzeitig_grenze_beispiel :
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 1⟩ ⟨2030, 3, 1⟩ = .ja ∧
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 1⟩ ⟨2030, 3, 2⟩ = .nein ∧
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 2⟩ = .ja ∧
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 4⟩ = .offen ∧
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 5⟩ = .nein := by
  decide +kernel

/-- 43 Tage genügen, 42 sind wegen der Zählweise offen, 41 genügen nicht. -/
theorem auflageReicht_grenze :
    auflageReicht ⟨2017, 7, 7⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ = .ja ∧
    auflageReicht ⟨2017, 7, 7⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 11⟩ = .offen ∧
    auflageReicht ⟨2017, 7, 7⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 10⟩ = .nein := by
  decide +kernel

/-- Beispiele vor der Fassung: Die Fristfunktionen antworten weder mit `ja` noch mit `nein`. -/
theorem vorFassung_offen :
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2017, 7, 6⟩ ⟨2018, 1, 1⟩ = .offen ∧
    auflageReicht ⟨2017, 7, 7⟩ ⟨2017, 7, 6⟩ ⟨2017, 9, 1⟩ = .offen ∧
    ueberpruefungInFrist ⟨2017, 7, 7⟩ ⟨2017, 7, 6⟩ ⟨2018, 1, 1⟩ = .offen ∧
    informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2018, 1, 1⟩ ⟨2017, 7, 6⟩ = .offen ∧
    ueberpruefungFaellig ⟨2017, 7, 7⟩ ⟨2010, 1, 1⟩ ⟨2012, 1, 1⟩ .ja = .offen := by
  decide +kernel

/-- Zwei Jahre nach Lieferung oder nach dem letzten Liefertag: Inbetriebnahme 1. Juni 2028 (letzter Liefertag 1. März 2028),
Lieferung 1. Februar 2028. Am 1. Februar 2030 sind beide Lesarten erfüllt, dazwischen ist es offen, nach dem 1. März 2030 zu
spät. -/
theorem stmk_noe_plan_rechtzeitig_abs4 :
    planRechtzeitigNachAbs4 ⟨2017, 7, 7⟩ ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 2, 1⟩ = .ja ∧
    planRechtzeitigNachAbs4 ⟨2017, 7, 7⟩ ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 2, 15⟩ = .offen ∧
    planRechtzeitigNachAbs4 ⟨2017, 7, 7⟩ ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 3, 5⟩ = .nein ∧
    planRechtzeitigNachAbs4 ⟨2017, 7, 7⟩ ⟨2028, 6, 1⟩ ⟨2017, 7, 6⟩ ⟨2018, 1, 1⟩ = .offen := by
  decide +kernel

-- Stichtag 1. Juli 2017, vor der Fassung: keine Antwort, obwohl erst nach ihm geliefert wurde.
example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2017, 10, 1⟩ ⟨2017, 7, 7⟩ = .offen := by decide +kernel

-- Inbetriebnahme Dienstag 15. Juni 2027: Stichtag Montag 15. März 2027.
example : informationenLetzterTag ⟨2027, 6, 15⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .ja := by decide +kernel

example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2027, 6, 15⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

-- Inbetriebnahme am Monatsletzten (30. Juni 2027): zwischen 30. und 31. März offen.
example : informationenLetzterTagSpaet ⟨2027, 6, 30⟩ = ⟨2027, 3, 31⟩ := by decide +kernel

example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 30⟩ = .ja := by decide +kernel

example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 31⟩ = .offen := by decide +kernel

example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2027, 6, 30⟩ ⟨2027, 4, 1⟩ = .nein := by decide +kernel

-- Stichtag Samstag 13. März 2027 (Inbetriebnahme 13. Juni): bis Freitag ja, Samstag offen, ab Sonntag nein.
example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2027, 6, 13⟩ ⟨2027, 3, 12⟩ = .ja := by decide +kernel

example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2027, 6, 13⟩ ⟨2027, 3, 13⟩ = .offen := by decide +kernel

example : informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2027, 6, 13⟩ ⟨2027, 3, 14⟩ = .nein := by decide +kernel

-- Letzte Überprüfung vor der Fassung: 2027 ist sie jedenfalls überfällig.
example : ueberpruefungFaellig ⟨2016, 9, 2⟩ ⟨2016, 1, 1⟩ ⟨2027, 1, 1⟩ .nein = .ja := by decide +kernel

-- Überprüfung: drei Jahre nach dem 1. März 2027 ist der 1. März 2030 (Freitag).
example : ueberpruefungInFrist ⟨2017, 7, 7⟩ ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = .ja := by decide +kernel

example : ueberpruefungInFrist ⟨2017, 7, 7⟩ ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ = .nein := by decide +kernel

example : ueberpruefungFaellig ⟨2017, 7, 7⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ .nein = .nein := by decide +kernel

example : ueberpruefungFaellig ⟨2017, 7, 7⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ .ja = .ja := by decide +kernel

example : ueberpruefungFaellig ⟨2017, 7, 7⟩ ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .nein = .ja := by decide +kernel

example : ueberpruefungFaellig ⟨2017, 7, 7⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ .offen = .offen := by decide +kernel

/-- Nur eine begründete Entscheidung in der verlangten Form nimmt die Planpflicht weg. -/
theorem planNoetig_nein_gdw (a : Absehen) : planNoetig a = .nein ↔ a = .entschieden true .ja := by
  cases a with
  | keines => simp [planNoetig]
  | entschieden f b => cases f <;> cases b <;> simp [planNoetig]

example : planNoetig (.entschieden true .ja) = .nein := (planNoetig_nein_gdw _).mpr rfl

example : planNoetig (.entschieden false .ja) = .ja := by decide

example : planNoetig (.entschieden true .nein) = .offen := by decide

-- Inbetriebnahme am Monatsletzten (30. November 2027): letzter Liefertag 30. oder 31. August. Der 31. August 2029 wahrt nur
-- die späte Lesart, ob nach später oder nach früher Lieferung gerechnet wird.
example : planRechtzeitigNachAbs4 ⟨2017, 7, 7⟩ ⟨2027, 11, 30⟩ ⟨2027, 8, 31⟩ ⟨2029, 8, 31⟩ = .offen
    ∧ planRechtzeitigNachAbs4 ⟨2017, 7, 7⟩ ⟨2027, 11, 30⟩ ⟨2027, 3, 1⟩ ⟨2029, 8, 31⟩ = .offen := by decide +kernel

end AustrianLawLean.Grundlagen.LandesNotfallplan
