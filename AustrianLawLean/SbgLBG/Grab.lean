import AustrianLawLean.BgldLBG.Grab

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Enterdigung, Benutzungsrecht an Grabstellen, Nachfolge und Gebühren

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986, Gesetzesnummer 10000519, Fassung vom 25. Dezember 2026,
CC BY 4.0. § 23 (`LSB12005884`), § 29 (`LSB12005890`), § 33 (`LSB12005894`), §§ 39 und 40 (`LSB12005900`,
`LSB12005901`), alle in Kraft seit 1. Oktober 1986; § 28 (`LSB12009302`); § 31 (`LSB40012691`, in Kraft seit 1. Juni 2011);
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

**§ 31 Abs 2 Satz 4 und 5:** „Bis dahin gilt der bekannte überlebende Ehegatte oder eingetragene Partner und sodann der bekannte
nächste Verwandte (Verschwägerte) des verstorbenen Benutzungsberechtigten als Vertreter des (der) Rechtsnachfolger(s) im
Benutzungsrecht. Unter gleichen nahen Verwandten (Verschwägerten) gilt hiebei derjenige als vertretungsbefugt, der in der
Gemeinde, in der sich die Bestattungsanlage befindet, seinen Wohnsitz hat, unter mehreren hienach Berufenen der älteste.“

**§ 32 Abs 2:** „Die gemäß Abs. 1 lit. a im Lauf eines Kalenderjahres erlöschenden Benutzungsrechte sind jeweils im Monat
Dezember des vorhergehenden Jahres öffentlich durch einen das ganze Kalenderjahr währenden Anschlag an der Kundmachungstafel
des betreffenden Friedhofes unter Hinweis auf das Erlöschen des Benutzungsrechtes und die Säumnisfolgen zu verlautbaren.“ Satz 3:
„Auf die Verlautbarung an der Kundmachungstafel des Friedhofes ist von der Gemeinde auf die Art hinzuweisen, die für die
Kundmachung der Anordnungen ihrer Gemeindeorgane, die die Allgemeinheit betreffen, vorgesehen ist.“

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
* § 31 Abs 2: Der nächste Verwandte vertritt auch ohne Wohnsitz in der Gemeinde. Der Satz 5 wählt nur „unter gleichen nahen
  Verwandten“ aus: Wohnt unter mehreren gleich nahen niemand in der Gemeinde, sagt der Text nicht, wer vertritt
  (`nichtGeregelt`); ebenso bei gleichem Alter.

## Rechtsprechung

* **VwGH 25. 2. 2003, 2001/11/0129** (ECLI:AT:VWGH:2003:2001110129.X00): Enteignung nach § 27 für eine Friedhofserweiterung; die
  Gemeinde muss keinen zweiten Friedhof errichten. § 27 steht in `SbgLBG/Anlagen.lean`.
* **VwGH 21. 11. 2006, 2003/11/0191** (ECLI:AT:VWGH:2006:2003110191.X00): Kostenersatz in dieser Enteignung (§ 27 in Verbindung
  mit § 44 EisbEG). Nicht modelliert.
* **VwGH 26. 6. 1997, 95/11/0359** (ECLI:AT:VWGH:1997:1995110359.X01): Ist ein Benutzungsrecht durch Zeitablauf erloschen
  (§ 32 Abs 1 lit a), »so kann eine neuerliche Verleihung nur durch schriftlichen Bescheid des Bürgermeisters gem § 29 Abs 1 Slbg
  LeichenbestattungsG iVm § 80 Abs 1 Slbg GdO 1994 (zuvor § 63 Abs 1 Slbg GdO 1976) erfolgen«; die Zahlung für eine weitere Belegfrist
  und ein Eintrag in der Friedhofskartei genügen nicht. § 29 Abs 1 ist hier nicht modelliert.

Abfrage am 28. 12. 2026 unter ‚LeichenbestattungsG Slbg 1986‘ (VwGH 7 Rechtssätze zu § 27 und §§ 29 bis 32; LVwG, VfGH, Justiz 0).

## Nicht modelliert

* §§ 1 bis 13 stehen in `SbgLBG/Totenbeschau.lean`, §§ 17, 18, 22 und 23 Abs 3 in `SbgLBG/Ueberfuehrung.lean`, §§ 24 bis
  28 in `SbgLBG/Anlagen.lean`, Fristen in `SbgLBG/Fristen.lean`; § 29 Abs 1, 2 und 5 und § 30 (Arten der Grabstellen) sind
  nicht modelliert.
* § 33 Abs 2 Sätze 1 bis 4 (Aufforderung und Lagerung der Gegenstände im Übrigen).
* § 23 Abs 4 (Ausnahmen für die staatliche Kriegsgräberfürsorge), § 32 Abs 3 und § 33 Abs 3 (Schließung und Auflassung).
* § 14 (Bestattungspflicht: nur Erd- oder Feuerbestattung) und § 16 sind nicht modelliert; § 15 steht in `SbgLBG/Bestimmung.lean`.
* §§ 34 bis 38 und 41 bis 45 stehen in `SbgLBG/Anlagen.lean`; §§ 45a, 47 und 48 sind nicht modelliert.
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

/-- Wer nach § 31 Abs 2 Satz 4 und 5 die Rechtsnachfolger vertritt, bis ein gemeinsamer Vertreter bestellt ist. -/
inductive Vertretung where
  | person (v : Verwandter)
  /-- Mehrere gleich nahe, und keiner wohnt in der Gemeinde oder die ältesten sind gleich alt. -/
  | nichtGeregelt
  | niemandBekannt
  deriving DecidableEq, Repr

/-- Ist `a` näher als `b`? Der Ehegatte zuerst, dann der kleinere Grad. -/
def naeher (a b : Verwandter) : Bool := (a.ehegatte && !b.ehegatte) || (!a.ehegatte && !b.ehegatte && a.grad < b.grad)

/-- Die nächsten bekannten Personen. -/
def naechste (l : List Verwandter) : List Verwandter := l.filter fun x => !l.any (fun y => naeher y x)

/-- § 31 Abs 2: Eine einzige nächste Person vertritt; unter mehreren gleich nahen die mit Wohnsitz in der Gemeinde, unter diesen
die älteste. `none` vor dem 1. Juni 2011. -/
def vertreter (stichtag : Datum) (l : List Verwandter) : Option Vertretung :=
  ab inKraft31 stichtag <|
    match naechste l with
    | [] => .niemandBekannt
    | [x] => .person x
    | nah =>
      let ortsansaessig := nah.filter (·.imGemeindeWohnsitz)
      match ortsansaessig.filter (fun x => !ortsansaessig.any (fun y => x.alter < y.alter)) with
      | [x] => .person x
      | _ => .nichtGeregelt

/-- § 32 Abs 2 Satz 2: Bekannte Berechtigte sind mindestens sechs Monate vorher schriftlich zu benachrichtigen. -/
def benachrichtigungRechtzeitig (stichtag zustellung ablauf : Datum) : Option Wertung :=
  ab inKraft32 stichtag (BgldLBG.Grab.mindestensMonateVor 6 zustellung ablauf)

/-- § 32 Abs 2 Satz 1 und 3: Der Anschlag erfolgt im Dezember des Jahres vor dem Erlöschen, währt das ganze Kalenderjahr
(`ganzjaehrig`) und weist auf das Erlöschen und die Säumnisfolgen hin (`hinweisFolgen`); die Gemeinde weist auf die
Verlautbarung hin (`gemeindeHinweis`). -/
def anschlagRichtig (stichtag anschlag : Datum) (ablaufjahr : Nat) (ganzjaehrig hinweisFolgen gemeindeHinweis : Bool) :
    Option Bool :=
  ab inKraft32 stichtag
    (anschlag.jahr + 1 == ablaufjahr && anschlag.monat == 12 && ganzjaehrig && hinweisFolgen && gemeindeHinweis)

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
theorem uebertragung_faelle_sbg :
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

/-- Der Ehegatte geht einem Kind vor; unter gleich Nahen der mit Wohnsitz in der Gemeinde, dann der ältere. Ein einziger
Nächster vertritt auch ohne Wohnsitz; bei zwei gleich Nahen ohne Wohnsitz ist nichts geregelt. -/
theorem vertreter_aeltester :
    vertreter ⟨2026, 1, 1⟩ [⟨false, 1, true, 20000⟩, ⟨true, 0, false, 10000⟩] = some (.person ⟨true, 0, false, 10000⟩) ∧
    vertreter ⟨2026, 1, 1⟩ [⟨false, 1, false, 20000⟩, ⟨false, 1, true, 10000⟩] = some (.person ⟨false, 1, true, 10000⟩) ∧
    vertreter ⟨2026, 1, 1⟩ [⟨false, 1, true, 10000⟩, ⟨false, 1, true, 12000⟩] = some (.person ⟨false, 1, true, 12000⟩) ∧
    vertreter ⟨2026, 1, 1⟩ [⟨false, 2, true, 30000⟩, ⟨false, 1, false, 5000⟩] = some (.person ⟨false, 1, false, 5000⟩) ∧
    vertreter ⟨2026, 1, 1⟩ [⟨false, 1, false, 20000⟩, ⟨false, 1, false, 10000⟩] = some .nichtGeregelt ∧
    vertreter ⟨2026, 1, 1⟩ [⟨false, 1, true, 10000⟩, ⟨false, 1, true, 10000⟩] = some .nichtGeregelt ∧
    vertreter ⟨2026, 1, 1⟩ [] = some .niemandBekannt ∧
    vertreter ⟨2011, 5, 31⟩ [⟨true, 0, false, 10000⟩] = none := by decide

/-- Verfahren nach Ablauf: Anschlag im Dezember davor; sechs Monate für das Gemeinschaftsgrab; drei Jahre Lagerung. -/
theorem fristen_nach_ablauf :
    anschlagRichtig ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ 2027 true true true = some true ∧
    anschlagRichtig ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ 2027 false true true = some false ∧
    anschlagRichtig ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ 2027 true false true = some false ∧
    anschlagRichtig ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ 2027 true true false = some false ∧
    anschlagRichtig ⟨2026, 11, 30⟩ ⟨2026, 11, 30⟩ 2027 true true true = some false ∧
    anschlagRichtig ⟨2027, 1, 2⟩ ⟨2027, 1, 2⟩ 2027 true true true = some false ∧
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

/-- Vor dem 1. April 1989 keine Antwort zum Anschlag. -/
example : anschlagRichtig ⟨1989, 3, 31⟩ ⟨1988, 12, 1⟩ 1989 true true true = none := by decide

end AustrianLawLean.SbgLBG.Grab
