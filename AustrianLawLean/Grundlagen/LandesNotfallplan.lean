import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Externe Notfallpläne der Länder: gemeinsame Fristen

Gemeinsamer Baustein für die Notfallplan-Regeln der Katastrophenhilfegesetze von Wien, Steiermark und Niederösterreich
(`WrKHG.Notfallplaene`, `StmkKSG.Notfallplaene`, `NOeKHG.Notfallplaene`). Er enthält keine Gesetzeszitate; welche Bestimmung
eine Frist anordnet und seit wann, sagt jeweils das Landesmodul. Alle Funktionen nehmen den Geltungsbeginn `ab` der Fassung und
antworten davor `offen`.

Keine Rechtsauskunft. Siehe README.

## Lesarten

* **Zwei Jahre für den Plan (`planRechtzeitig`)**: Frist der Behörde. Ob ein Ende an einem freien Tag rückt, ordnet das
  Landesgesetz nicht an: dazwischen `offen`, ebenso im Frühjahr 2020 (COVID-19-VwBG § 2).
* **Drei Monate vor der Inbetriebnahme (`informationenRechtzeitig`)**: zurückgerechnete Frist. Ist die Inbetriebnahme am letzten
  Tag eines Monats, ist zwischen dem gleich bezifferten Tag und dem Monatsletzten des Zielmonats `offen`. Fällt der letzte Tag auf
  einen freien Tag, ist zwischen dem vorangehenden Werktag und diesem Tag `offen`; auf einen späteren Tag rückt die Frist nie. Die COVID-Unterbrechung von
  Verfahrensfristen ist auf diese Pflicht des Betreibers nicht angewandt (Lesart: keine Frist in einem anhängigen Verfahren).
* **Sechs Wochen Auflage (`auflageReicht`)**: 42 Tage, erster und letzter Tag mitgezählt. Ob ein Auflagetag mit Amtsstunden
  gemeint ist, sagt der Text nicht.
* **Alle drei Jahre (`ueberpruefungInFrist`)**: Höchstabstand seit der letzten Überprüfung; `ja` heißt nur, dass dieser Abstand
  eingehalten ist. Eine wesentliche Änderung des Betriebes verpflichtet unabhängig davon (`ueberpruefungFaellig`).
-/
-- Modultabelle: Gemeinsame Fristen der externen Notfallpläne (Wien, Steiermark, Niederösterreich) | `planRechtzeitig_monoton_beispiel`, `auflageReicht_grenze`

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

/-- Sind die Informationen „spätestens drei Monate vor der Inbetriebnahme“ am Tag `geliefert` rechtzeitig? `ja` bis zum
vorangehenden Werktag des frühesten Stichtags, `nein` nach dem spätesten Stichtag (eine zurückgerechnete Frist rückt nie
auf einen späteren Tag), sonst `offen`. Vor `ab` `offen`. -/
def informationenRechtzeitig (ab inbetriebnahme geliefert : Datum) : Wertung :=
  if Datum.lt geliefert ab then .offen
  else
    let frueh := vorangehenderTagAvg (argKalender .offen) (informationenLetzterTag inbetriebnahme).toTag
    let spaet := (informationenLetzterTagSpaet inbetriebnahme).toTag
    if geliefert.toTag ≤ frueh then .ja else if spaet < geliefert.toTag then .nein else .offen

/-- Plan spätestens zwei Jahre „nach dem im Abs. 4 genannten Zeitpunkt“: Lesart A zählt ab dem letzten Tag für die
Informationen (drei Monate vor der Inbetriebnahme), Lesart B ab der tatsächlichen Lieferung. Stimmen beide überein, gilt die
Antwort, sonst `offen`. -/
def planRechtzeitigNachZeitpunkt (ab inbetriebnahme geliefert erstellt : Datum) : Wertung :=
  let a := planRechtzeitig ab (informationenLetzterTag inbetriebnahme) erstellt
  let b := planRechtzeitig ab geliefert erstellt
  if a == b then a else .offen

/-- Liegt der Entwurf mindestens sechs Wochen auf? `erster` und `letzter` sind die Tage der Auflage. Vor `ab` oder bei
verkehrter Reihenfolge `offen`. -/
def auflageReicht (ab erster letzter : Datum) : Wertung :=
  if Datum.lt erster ab || Datum.lt letzter erster then .offen
  else if Datum.le (erster.plusTage 41) letzter then .ja else .nein

/-- Liegt `heute` noch im Höchstabstand von drei Jahren seit der Überprüfung `letzte`? Vor `ab` oder bei `heute` vor `letzte`
`offen`. -/
def ueberpruefungInFrist (ab letzte heute : Datum) : Wertung :=
  if Datum.lt letzte ab || Datum.lt heute letzte then .offen
  else GrundverkehrFrist.behoerdenfrist letzte (letzte.plusJahre 3) heute

/-- Ist eine Überprüfung jetzt geboten? Bei einer wesentlichen Änderung des Betriebes seit der letzten Überprüfung oder nach
Ablauf des Höchstabstands. `nein` nur, wenn beides feststeht. -/
def ueberpruefungFaellig (ab letzte heute : Datum) (wesentlicheAenderung : Wertung) : Wertung :=
  (ueberpruefungInFrist ab letzte heute).nicht.oder wesentlicheAenderung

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

/-- Beispiel mit Freitag als letztem Tag: Der Plan ist am 1. März 2030 rechtzeitig, am Samstag und am Montag `offen`, am
Dienstag nicht mehr. -/
theorem planRechtzeitig_monoton_beispiel :
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 1⟩ ⟨2030, 3, 1⟩ = .ja ∧
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 2⟩ = .ja ∧
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 4⟩ = .offen ∧
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 5⟩ = .nein := by
  decide +kernel

/-- Genau 42 Tage genügen, 41 nicht. -/
theorem auflageReicht_grenze :
    auflageReicht ⟨2017, 7, 7⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 11⟩ = .ja ∧
    auflageReicht ⟨2017, 7, 7⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 10⟩ = .nein := by
  decide +kernel

/-- Vor der Fassung antwortet keine der Fristfunktionen mit `ja` oder `nein`. -/
theorem vorFassung_offen :
    planRechtzeitig ⟨2017, 7, 7⟩ ⟨2017, 7, 6⟩ ⟨2018, 1, 1⟩ = .offen ∧
    auflageReicht ⟨2017, 7, 7⟩ ⟨2017, 7, 6⟩ ⟨2017, 9, 1⟩ = .offen ∧
    ueberpruefungInFrist ⟨2017, 7, 7⟩ ⟨2017, 7, 6⟩ ⟨2018, 1, 1⟩ = .offen ∧
    informationenRechtzeitig ⟨2017, 7, 7⟩ ⟨2018, 1, 1⟩ ⟨2017, 7, 6⟩ = .offen := by
  decide +kernel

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

-- Beide Lesarten: Lieferung genau am Stichtag (dann gleich), Lieferung früher (dann offen zwischen beiden Enden).
example : planRechtzeitigNachZeitpunkt ⟨2017, 7, 7⟩ ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ ⟨2029, 3, 15⟩ = .ja := by decide +kernel

example : planRechtzeitigNachZeitpunkt ⟨2017, 7, 7⟩ ⟨2027, 6, 15⟩ ⟨2027, 1, 15⟩ ⟨2029, 2, 15⟩ = .offen := by decide +kernel

example : planRechtzeitigNachZeitpunkt ⟨2017, 7, 7⟩ ⟨2027, 6, 15⟩ ⟨2027, 1, 15⟩ ⟨2029, 6, 1⟩ = .nein := by decide +kernel

example : planRechtzeitigNachZeitpunkt ⟨2017, 7, 7⟩ ⟨2027, 6, 15⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 10⟩ = .ja := by decide +kernel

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

example : planNoetig (.entschieden false .ja) = .ja := by decide

example : planNoetig (.entschieden true .nein) = .offen := by decide

end AustrianLawLean.Grundlagen.LandesNotfallplan
