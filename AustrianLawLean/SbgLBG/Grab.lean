import AustrianLawLean.BgldLBG.Grab

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Enterdigung, Benutzungsrecht an Grabstellen, Nachfolge und Gebühren

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986, Gesetzesnummer 10000519, Fassung vom 25. Dezember 2026,
CC BY 4.0. § 23 (`LSB12005884`), § 29 (`LSB12005890`), § 33 (`LSB12005894`), §§ 39 und 40 (`LSB12005900`,
`LSB12005901`), alle in Kraft seit 1. Oktober 1986; § 31 (`LSB40012691`, in Kraft seit 1. Juni 2011);
§ 32 (`LSB12005893`, in Kraft seit 1. April 1989).

**§ 29 Abs 3:** „Das Benutzungsrecht wird auf die Dauer von zehn Jahren oder ein Vielfaches von zehn Jahren verliehen und kann
jeweils auf weitere zehn Jahre oder ein Vielfaches von zehn Jahren erneuert werden.“ Abs 4: „Vom Zeitpunkt einer Bestattung
in einer Grabstelle - ausgenommen in einer Aschengrabstelle (§ 30 Abs. 1 Z. 3) - muß der Lauf der Mindestruhefrist von zehn
Jahren gewährleistet sein.“

**§ 31 Abs 1:** „Die Zustimmung ist zu erteilen, wenn der Übernehmer die ordnungsgemäße Instandhaltung der Grabstelle
gewährleistet und das Benutzungsrecht für eine im Gemeindegebiet wohnhafte Person in Anspruch genommen wird.“ Abs 2: „Im Fall
des Todes des Benutzungsberechtigten bestimmt sich die Rechtsnachfolge im Benutzungsrecht zuerst nach der ausdrücklichen
Verfügung des vorherigen Benutzungsberechtigten, sodann nach der Einigung der Erben und, wenn auch eine solche nicht zustande
kommt, nach der tatsächlichen Erbfolge.“

§§ 28 bis 40 stehen im IV. Abschnitt, ‚Sonderbestimmungen für Bestattungsanlagen der Gemeinden‘: Die Regeln zum
Benutzungsrecht und zu den Gebühren gelten nur für gemeindliche Anlagen (§ 28 Abs 1).

**§ 33 Abs 2:** „Werden die Gegenstände trotz schriftlicher Aufforderung der Gemeinde vom bisherigen Benutzungsberechtigten
nicht an sich genommen, so verfallen sie nach dreijähriger Lagerung zugunsten der Gemeinde.“

**§ 39:** „Die Beisetzungsgebühr soll die Hälfe der jeweiligen Grabstellengebühr für zehn Jahre nicht übersteigen. Die
Beisetzungsgebühr für Leichen von Kindern unter zehn Jahren soll die Hälfte der sonstigen Beisetzungsgebühr nicht
übersteigen.“ (Wortlaut mit „Hälfe“.) **§ 40:** „eine Enterdigungsgebühr festzusetzen, die das Zweieinhalbfache der
Beisetzungsgebühr nicht übersteigen soll.“

## Geltungsbeginn

Die §§ 23, 29, 33 und 38 bis 40 gelten seit 1. Oktober 1986, § 32 seit 1. April 1989, § 31 in dieser Fassung seit 1. Juni 2011
(davor `LSB12005892` ohne die eingetragenen Partner). Jede Funktion sagt für Tage davor nichts (`none`).

## Rechnung (Lesarten)

* Fristen, nach deren Ablauf eine Handlung der bisher berechtigten Person zu spät ist oder etwas verfällt (`nachFristende`): Ob das
  Ende nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, sagt das Gesetz nicht; dazwischen ist das Ergebnis `offen`.
* „Mindestens sechs Monate vor“: `BgldLBG.Grab.mindestensMonateVor`, mit offenem Bereich, wenn das zurückgerechnete Ende auf
  einen Werktag rücken könnte.
* § 29 Abs 4: Die Mindestruhefrist läuft ab der Bestattung; reicht die offene Dauer nicht bis zum Ablauf des zehnten
  Jahrestags, ist zu verlängern. Endet das Recht am Jahrestag selbst, reicht es.
* §§ 39 und 40 sind Sollvorschriften: Die Funktionen heißen `…ImRahmen` und sagen nur, ob der Betrag die genannte Grenze
  einhält, nicht ob eine höhere Gebühr rechtswidrig wäre. Beträge in Cent.
* § 33 Abs 1: „innerhalb einer Frist von 6 Monaten“, am letzten Tag noch nicht.
* § 31 Abs 2: Wohnt unter gleich nahen Verwandten niemand in der Gemeinde, sagt der Text nicht ausdrücklich, wer vertritt; das
  Modell nimmt auch dann den ältesten.

## Rechtsprechung

Keine Entscheidung gefunden: Abfragen am 25. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen sowie nach
‚Enterdigung‘ und ‚Benützungsrecht AND Grabstelle‘; in den gesichteten Treffern keine Entscheidung zu
diesem Gesetz; die Justiz-Entscheidungstexte sind nicht vollständig gelesen.

## Nicht modelliert

* §§ 1 bis 18, §§ 19 bis 22 (Totenbeschau, Obduktion, Bestattungsarten; Fristen in `SbgLBG/Fristen.lean`), § 23 Abs 2 bis 4,
  §§ 24 bis 28 (Bestattungsanlagen), § 29 Abs 1, 2 und 5, § 30 (Arten der Grabstellen).
* § 23 Abs 4 (Ausnahmen für die staatliche Kriegsgräberfürsorge), § 34 (ältere Benutzungsrechte: unbestimmte gelten bis zur
  Schließung oder Auflassung).
* § 32 Abs 3 und § 33 Abs 3 (Schließung und Auflassung), §§ 34 bis 37, 41 bis 45a (Gebühren), §§ 47 bis 49.
-/

-- Modultabelle: §§ 23, 29, 31, 32, 33, 39, 40 Salzburger Leichen- und Bestattungsgesetz 1986 | `ruhefrist_verlaengern`, `nachfolge`, `vertreter_aeltester`

namespace AustrianLawLean.SbgLBG.Grab

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten des Gesetzes. -/
def inKraft : Datum := ⟨1986, 10, 1⟩

/-- Inkrafttreten der heutigen Fassung des § 31. -/
def inKraft31 : Datum := ⟨2011, 6, 1⟩

/-- Inkrafttreten der heutigen Fassung des § 32. -/
def inKraft32 : Datum := ⟨1989, 4, 1⟩

/-- Ergebnis nur für Tage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

/-- § 23 Abs 1: Bewilligung der Enterdigung. Bedenken schließen aus; ohne Bedenken ist die Bewilligung möglich (das Gesetz sagt
nicht, dass sie zu erteilen ist). -/
inductive Enterdigung where
  | behoerdlich
  | zuVersagen
  | bewilligungMoeglich
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 1. -/
def enterdigung (stichtag : Datum) (behoerdlich : Bool) (bedenken : Wertung) : Option Enterdigung :=
  ab inKraft stichtag <|
    if behoerdlich then .behoerdlich
    else match bedenken with
      | .nein => .bewilligungMoeglich
      | .ja => .zuVersagen
      | .offen => .offen

/-- § 29 Abs 3: Zulässige Dauer in Jahren („zehn Jahre oder ein Vielfaches“), bei Verleihung und Erneuerung. -/
def dauerZulaessig (stichtag : Datum) (jahre : Nat) : Option Bool :=
  ab inKraft stichtag (decide (0 < jahre) && decide (jahre % 10 = 0))

/-- § 29 Abs 4: Muss das Recht wegen einer Bestattung am Tag `bestattung` verlängert werden, weil es am Tag `ablauf` endet?
In einer Aschengrabstelle nie. -/
def verlaengerungNoetig (bestattung ablauf : Datum) (aschengrab : Bool) : Option Bool :=
  ab inKraft bestattung (!aschengrab && Datum.lt ablauf (bestattung.plusJahre 10))

/-- § 31 Abs 1: Übertragung unter Lebenden. -/
inductive Uebertragung where
  /-- Ohne Zustimmung keine rechtliche Wirkung. -/
  | unwirksam
  /-- Instandhaltung und Wohnsitz im Gemeindegebiet: die Zustimmung ist zu erteilen. -/
  | zustimmungPflicht
  /-- Friedhof geschlossen oder aufgelassen: Ab dann dürfen Benutzungsrechte nicht mehr verliehen werden (§ 28 Abs 2), also
  auch nicht neu an den Erwerber. -/
  | ausgeschlossen
  /-- Die Voraussetzungen der Pflicht fehlen; ob die Gemeinde dennoch zustimmen darf, regelt das Gesetz nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Satz 1 und 2 mit § 28 Abs 2: Muss die Gemeinde zustimmen? -/
def uebertragungUnterLebenden (stichtag : Datum) (instandhaltung gemeindewohnsitz geschlossen : Bool) : Option Uebertragung :=
  ab inKraft31 stichtag
    (if geschlossen then .ausgeschlossen
     else if instandhaltung && gemeindewohnsitz then .zustimmungPflicht else .nichtGeregelt)

/-- § 31 Abs 1: Wirkt die Übertragung? Nur mit Zustimmung und gleichzeitiger Neuverleihung an den Erwerber. -/
def uebertragungWirksam (stichtag : Datum) (zustimmung neuverleihung : Bool) : Option Bool :=
  ab inKraft31 stichtag (zustimmung && neuverleihung)

/-- § 31 Abs 2 Satz 1: Wonach sich die Nachfolge richtet. -/
inductive Nachfolge where
  | verfuegung
  | einigungDerErben
  | tatsaechlicheErbfolge
  deriving DecidableEq, Repr

/-- § 31 Abs 2 Satz 1. -/
def nachfolge (stichtag : Datum) (verfuegung einigung : Bool) : Option Nachfolge :=
  ab inKraft31 stichtag <|
    if verfuegung then .verfuegung else if einigung then .einigungDerErben else .tatsaechlicheErbfolge

/-- Eine Person, die bis zur Bestellung eines gemeinsamen Vertreters als Vertreter gelten kann. -/
structure Verwandter where
  /-- Überlebender Ehegatte oder eingetragener Partner. -/
  ehegatte : Bool
  /-- Grad der Verwandtschaft oder Schwägerschaft (kleiner ist näher). -/
  grad : Nat
  imGemeindeWohnsitz : Bool
  /-- Alter in Tagen. -/
  alter : Nat
  deriving DecidableEq, Repr

/-- § 31 Abs 2: Geht `a` dem `b` als Vertreter vor? Ehegatte, dann der nähere Grad, unter Gleichen der mit Wohnsitz in der
Gemeinde, unter mehreren der älteste. -/
def vorrangig (a b : Verwandter) : Bool :=
  (a.ehegatte && !b.ehegatte) ||
  (a.ehegatte == b.ehegatte &&
    (a.grad < b.grad ||
      (a.grad == b.grad &&
        ((a.imGemeindeWohnsitz && !b.imGemeindeWohnsitz) ||
          (a.imGemeindeWohnsitz == b.imGemeindeWohnsitz && b.alter < a.alter)))))

/-- § 31 Abs 2: Der Vertreter unter den bekannten Personen. -/
def vertreter : List Verwandter → Option Verwandter
  | [] => none
  | x :: xs =>
    match vertreter xs with
    | none => some x
    | some y => some (if vorrangig x y then x else y)

/-- § 32 Abs 2 Satz 2: Bekannte Berechtigte sind mindestens sechs Monate vorher schriftlich zu benachrichtigen. -/
def benachrichtigungRechtzeitig (stichtag zustellung ablauf : Datum) : Option Wertung :=
  ab inKraft32 stichtag (BgldLBG.Grab.mindestensMonateVor 6 zustellung ablauf)

/-- § 32 Abs 2 Satz 1: Der Anschlag erfolgt im Dezember des Jahres vor dem Erlöschen und währt das ganze Kalenderjahr
(`ganzjaehrig`). -/
def anschlagRichtig (stichtag anschlag : Datum) (ablaufjahr : Nat) (ganzjaehrig : Bool) : Option Bool :=
  ab inKraft32 stichtag (anschlag.jahr + 1 == ablaufjahr && anschlag.monat == 12 && ganzjaehrig)

/-- § 33 Abs 1: Leichenreste und Urnen können in ein Gemeinschaftsgrab, „sofern sie der bisher Benutzungsberechtigte nicht
innerhalb einer Frist von 6 Monaten anderweitig beisetzen läßt“ (`andersBeigesetzt`). -/
def gemeinschaftsgrabZulaessig (stichtag ende : Datum) (andersBeigesetzt : Bool) : Option Wertung :=
  ab inKraft stichtag (Wertung.und (Wertung.ofBool (!andersBeigesetzt))
    (BgldLBG.Grab.nachFristende (ende.plusMonate 6) stichtag))

/-- § 33 Abs 2: Verfall nach dreijähriger Lagerung, wenn die Gegenstände trotz schriftlicher Aufforderung nicht abgeholt wurden. -/
def verfallen (stichtag lagerbeginn : Datum) (aufgefordert abgeholt : Bool) : Option Wertung :=
  ab inKraft stichtag (Wertung.und (Wertung.ofBool (aufgefordert && !abgeholt))
    (BgldLBG.Grab.nachFristende (lagerbeginn.plusJahre 3) stichtag))

/-- § 39: Beisetzungsgebühr innerhalb der Grenze (halbe Grabstellengebühr für zehn Jahre). -/
def beisetzungImRahmen (stichtag : Datum) (grabstellengebuehr beisetzung : Nat) : Option Bool :=
  ab inKraft stichtag (decide (2 * beisetzung ≤ grabstellengebuehr))

/-- § 39 Satz 3: Beisetzungsgebühr für ein Kind unter zehn Jahren innerhalb der Grenze (halbe sonstige Gebühr). -/
def kinderbeisetzungImRahmen (stichtag : Datum) (beisetzung kind : Nat) : Option Bool :=
  ab inKraft stichtag (decide (2 * kind ≤ beisetzung))

/-- § 40: Enterdigungsgebühr innerhalb der Grenze (das Zweieinhalbfache der Beisetzungsgebühr); bei behördlicher Anordnung
ist keine zu entrichten. -/
def enterdigungsgebuehrImRahmen (stichtag : Datum) (behoerdlich : Bool) (beisetzung enterdigung : Nat) : Option Bool :=
  ab inKraft stichtag (if behoerdlich then enterdigung == 0 else decide (2 * enterdigung ≤ 5 * beisetzung))

/-! ## Sätze -/

/-- Bestattung am 1. März 2026: Ein Recht bis zum 28. Februar 2036 reicht nicht, bis zum 1. März 2036 reicht es; im Aschengrab
nie eine Verlängerung. -/
theorem ruhefrist_verlaengern :
    verlaengerungNoetig ⟨2026, 3, 1⟩ ⟨2036, 2, 28⟩ false = some true ∧
    verlaengerungNoetig ⟨2026, 3, 1⟩ ⟨2036, 3, 1⟩ false = some false ∧
    verlaengerungNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ true = some false ∧
    verlaengerungNoetig ⟨1986, 9, 30⟩ ⟨1987, 1, 1⟩ false = none ∧
    dauerZulaessig ⟨2026, 1, 1⟩ 10 = some true ∧ dauerZulaessig ⟨2026, 1, 1⟩ 30 = some true ∧
    dauerZulaessig ⟨2026, 1, 1⟩ 0 = some false ∧ dauerZulaessig ⟨2026, 1, 1⟩ 15 = some false ∧
    dauerZulaessig ⟨1986, 9, 30⟩ 10 = none := by decide

/-- Enterdigung und Übertragung: ohne Zustimmung oder Neuverleihung unwirksam; die Pflicht zur Zustimmung braucht beides und
einen offenen Friedhof. -/
theorem uebertragung_faelle :
    enterdigung ⟨2026, 1, 1⟩ false .nein = some .bewilligungMoeglich ∧
    enterdigung ⟨2026, 1, 1⟩ false .ja = some .zuVersagen ∧ enterdigung ⟨2026, 1, 1⟩ false .offen = some .offen ∧
    enterdigung ⟨2026, 1, 1⟩ true .ja = some .behoerdlich ∧
    uebertragungWirksam ⟨2026, 1, 1⟩ false true = some false ∧ uebertragungWirksam ⟨2026, 1, 1⟩ true false = some false ∧
    uebertragungWirksam ⟨2026, 1, 1⟩ true true = some true ∧ uebertragungWirksam ⟨2011, 5, 31⟩ true true = none ∧
    uebertragungUnterLebenden ⟨2026, 1, 1⟩ true true false = some .zustimmungPflicht ∧
    uebertragungUnterLebenden ⟨2026, 1, 1⟩ true false false = some .nichtGeregelt ∧
    uebertragungUnterLebenden ⟨2026, 1, 1⟩ true true true = some .ausgeschlossen := by decide

/-- Reihenfolge der Nachfolge: Verfügung vor Einigung vor Erbfolge. -/
theorem nachfolge_reihenfolge :
    nachfolge ⟨2026, 1, 1⟩ true true = some .verfuegung ∧ nachfolge ⟨2026, 1, 1⟩ false true = some .einigungDerErben ∧
    nachfolge ⟨2026, 1, 1⟩ false false = some .tatsaechlicheErbfolge ∧ nachfolge ⟨2011, 5, 31⟩ true true = none := by decide

/-- Der Ehegatte geht einem Kind vor; unter gleich Nahen der mit Wohnsitz in der Gemeinde, dann der ältere. -/
theorem vertreter_aeltester :
    vertreter [⟨false, 1, true, 20000⟩, ⟨true, 0, false, 10000⟩] = some ⟨true, 0, false, 10000⟩ ∧
    vertreter [⟨false, 1, false, 20000⟩, ⟨false, 1, true, 10000⟩] = some ⟨false, 1, true, 10000⟩ ∧
    vertreter [⟨false, 1, true, 10000⟩, ⟨false, 1, true, 12000⟩] = some ⟨false, 1, true, 12000⟩ ∧
    vertreter [⟨false, 2, true, 30000⟩, ⟨false, 1, false, 5000⟩] = some ⟨false, 1, false, 5000⟩ ∧
    vertreter [] = none := by decide

/-- Verfahren nach Ablauf: Anschlag im Dezember davor; sechs Monate für das Gemeinschaftsgrab; drei Jahre Lagerung. -/
theorem fristen_nach_ablauf :
    anschlagRichtig ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ 2027 true = some true ∧
    anschlagRichtig ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ 2027 false = some false ∧
    anschlagRichtig ⟨2026, 11, 30⟩ ⟨2026, 11, 30⟩ 2027 true = some false ∧
    anschlagRichtig ⟨2027, 1, 2⟩ ⟨2027, 1, 2⟩ 2027 true = some false ∧
    gemeinschaftsgrabZulaessig ⟨2027, 7, 1⟩ ⟨2026, 12, 31⟩ false = some .ja ∧
    gemeinschaftsgrabZulaessig ⟨2027, 7, 1⟩ ⟨2026, 12, 31⟩ true = some .nein ∧
    gemeinschaftsgrabZulaessig ⟨2027, 6, 30⟩ ⟨2026, 12, 31⟩ false = some .nein ∧
    verfallen ⟨2030, 1, 2⟩ ⟨2027, 1, 1⟩ true false = some .offen ∧
    verfallen ⟨2030, 1, 3⟩ ⟨2027, 1, 1⟩ true false = some .ja ∧
    verfallen ⟨2030, 1, 1⟩ ⟨2027, 1, 1⟩ true false = some .nein ∧
    verfallen ⟨2030, 1, 2⟩ ⟨2027, 1, 1⟩ false false = some .nein ∧
    verfallen ⟨2030, 1, 2⟩ ⟨2027, 1, 1⟩ true true = some .nein ∧
    benachrichtigungRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = some .ja ∧
    benachrichtigungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = some .nein := by decide

/-- Gebührengrenzen am Cent: Grabstellengebühr 400 Euro, Beisetzung 200 Euro; Kind 100 Euro; Enterdigung 500 Euro. -/
theorem gebuehren_grenzen :
    beisetzungImRahmen ⟨2026, 1, 1⟩ 40000 20000 = some true ∧ beisetzungImRahmen ⟨2026, 1, 1⟩ 40000 20001 = some false ∧
    kinderbeisetzungImRahmen ⟨2026, 1, 1⟩ 20000 10000 = some true ∧
    kinderbeisetzungImRahmen ⟨2026, 1, 1⟩ 20000 10001 = some false ∧
    enterdigungsgebuehrImRahmen ⟨2026, 1, 1⟩ false 20000 50000 = some true ∧
    enterdigungsgebuehrImRahmen ⟨2026, 1, 1⟩ false 20000 50001 = some false ∧
    enterdigungsgebuehrImRahmen ⟨2026, 1, 1⟩ true 20000 1 = some false ∧
    enterdigungsgebuehrImRahmen ⟨2026, 1, 1⟩ true 20000 0 = some true := by decide

end AustrianLawLean.SbgLBG.Grab
