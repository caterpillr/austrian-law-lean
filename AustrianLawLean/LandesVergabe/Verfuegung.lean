import AustrianLawLean.BgldVergRSG.Nachpruefung
import AustrianLawLean.KtnVergRSG.Nachpruefung
import AustrianLawLean.SbgVergKG.Nachpruefung
import AustrianLawLean.StmkVergRSG.Nachpruefung
import AustrianLawLean.VbgVergNG.Nachpruefung

/-!
# Landes-Vergaberechtsschutz: einstweilige Verfügungen (K, Sbg, Vbg, Bgld, Stmk)

Keine Rechtsauskunft. Siehe README.

Solange das Landesverwaltungsgericht noch nicht über einen Nachprüfungsantrag entschieden hat, kann ein Unternehmer eine
einstweilige Verfügung beantragen, damit der Auftraggeber nicht vorher den Zuschlag erteilt. Dieses Modul modelliert die Regeln der
fünf Landesgesetze dazu: wann der Antrag möglich ist, wann er aufschiebende Wirkung hat und was ein Verstoß dagegen bedeutet, wie das
Gericht abwägt, bis wann es entscheidet, wann die Verfügung endet und wie hoch Mutwillensstrafen sein können.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000328` (K-VergRG 2018): § 21 (`LKT40012403`), § 22 (`LKT40012404`), § 23
(`LKT40012405`), § 24 (`LKT40012406`).

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20001173` (S.VKG 2018): § 19 (`LSB40021359`), § 20 (`LSB40021360`), § 21
(`LSB40021361`), § 22 (`LSB40021362`).

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000369` (Vergabenachprüfungsgesetz): § 20 (`LVB40036014`), § 21
(`LVB40036015`), § 22 (`LVB40036016`).

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `20000601` (Bgld. VergRSG): § 8 (`LBG40020115`), § 9 (`LBG40010034`), § 11
(`LBG40020117`), § 20 (`LBG40020126`), § 21 (`LBG40020127`).

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001432` (StVergRG 2018): § 12 (`LST40022656`), § 14 (`LST40022658`), § 16
(`LST40022660`), § 17 (`LST40022661`), § 32 (`LST40022676`).

**§ 22 Abs 5 K-VergRG 2018** (Auszug): „Anträgen auf Erlassung einer einstweilige Verfügung, die die Untersagung der Erteilung des
Zuschlages, die Untersagung des Abschlusses einer Rahmenvereinbarung, die Untersagung der Erklärung des Widerrufs oder die
Unterlassung der Angebotsöffnung begehren, kommt ab Zugang der Verständigung vom Einlangen des Antrages bis zur Entscheidung über den
Antrag aufschiebende Wirkung zu.“

**§ 20 Abs 5 Z 3 S.VKG 2018** (Auszug): Der Auftraggeber darf bis zur Entscheidung über den Antrag „die Angebote nicht öffnen oder die
Rahmenvereinbarung nicht abschließen“. Eine Folge eines Verstoßes nennt Z 3 nicht; „bei sonstiger Nichtigkeit“ steht nur in Z 1 (Zuschlag).

**§ 20 Abs 8 Vergabenachprüfungsgesetz** (Auszug): „Der Auftraggeber bzw. die vergebende Stelle darf – bei sonstiger Nichtigkeit – ab
Einlangen dieser Verständigung bis zur Entscheidung des Landesverwaltungsgerichtes die Entscheidung, deren Untersagung beantragt wurde,
nicht treffen.“

**§ 23 Abs 1 K-VergRG 2018** (Auszug): „Ergibt diese Abwägung ein Überwiegen der nachteiligen Folgen einer einstweiligen Verfügung, ist
der Antrag auf Erlassung der einstweiligen Verfügung abzuweisen.“

**§ 24 Abs 2 K-VergRG 2018** (Auszug): „Über Anträge auf Erlassung einstweiliger Verfügungen ist unverzüglich, längstens jedoch binnen
zehn Tagen nach Einlangen des Antrages zu entscheiden. Musste der Antrag zur Verbesserung zurückgestellt werden, ist über ihn
längstens binnen 15 Tagen zu entscheiden. Die Frist ist gewahrt, wenn die Erledigung an alle Parteien nachweislich vor ihrem Ablauf
abgesendet wurde.“

**§ 21 Abs 1 Vergabenachprüfungsgesetz** (Auszug): „… längstens jedoch binnen zehn Werktagen nach Einlangen des Antrages zu
entscheiden.“

## Geltungsbeginn

Wie im gemeinsamen Modul `LandesVergabe.Nachpruefung`: Jede Entscheidungsfunktion nimmt das Land und den Tag, an dem das
Vergabeverfahren eingeleitet wurde (`eingeleitet`), und gibt für ein vor dem Inkrafttreten des jeweiligen Gesetzes eingeleitetes
Verfahren kein Ergebnis (`none`): Kärnten 18. Dezember 2018, Salzburg 28. August 2018, Vorarlberg 21. August 2018, Burgenland
22. August 2018, Steiermark 10. Juli 2018. Die einbezogenen Dokumente sind laut Dokumentnummer die ursprünglichen der genannten
Gesetze (Burgenland § 12, § 16, § 16a und § 20 im RIS auch zum 1. September 2018 mit denselben Dokumentnummern abgefragt).

## COVID-19 (2020 bis 2023)

§ 5 COVID-19 Begleitgesetz Vergabe (`NOR40222491`, Bundesverfassungsgesetz, außer Kraft mit Ablauf des 30. Juni 2023, § 7 Abs 3
`NOR40249127`) nimmt Anträgen die aufschiebende Wirkung, wenn die Vergabe als Notvergabe der COVID-19-Bekämpfung dient
(`covidNotvergabe`). Für Fristen in der Zeit vom 22. März bis 30. April 2020 gibt es kein Ergebnis
(`LandesVergabe.Nachpruefung.covidBetroffen`).

## Lesarten

* **Die Sperre reicht über das Beantragte hinaus (K, Sbg, Bgld, Stmk):** Der Wortlaut knüpft die aufschiebende Wirkung an Anträge auf
  eine der vier Untersagungen und zählt dann alle Handlungen auf, die der Auftraggeber nicht setzen darf. Ob die Sperre auch Handlungen
  erfasst, deren Untersagung nicht begehrt wird, ist offen (`verstossFolge`). Vorarlberg beschränkt sie ausdrücklich auf „die
  Entscheidung, deren Untersagung beantragt wurde“.
* **Tag des Zugangs und Tag der Entscheidung:** An diesen Tagen entscheidet die Uhrzeit; das Modell sagt `offen`.
* **Entscheidungsfrist:** Sie läuft ab dem Einlangen (auch die 15 Tage bei Verbesserung); ein Ende an einem freien Tag ist offen
  verschoben (`innerhalbTage`). **Werktage (Vbg):** Das Gesetz sagt nicht, ob der Samstag ein Werktag ist. Das Modell rechnet Montag
  bis Freitag und Montag bis Samstag (jeweils ohne gesetzliche Feiertage, Karfreitag und 24. Dezember zählen als Werktage) und gibt
  dazwischen `offen`.
* **Entscheidungsfrist in Vorarlberg:** § 21 Abs 1 sagt „zu entscheiden“ und enthält keine Absendungsregel. Das Modell setzt für
  `absendung` den Tag, an dem die Entscheidung abgesendet wurde; ob schon die Beschlussfassung genügt, lässt es offen und prüft es
  nicht.
* **Ende der Verfügung nach der bestimmten Zeit (Vbg):** § 20 Abs 6 nennt nur das Außerkrafttreten mit der Entscheidung; der Ablauf der
  bestimmten Zeit ist dort nicht ausdrücklich Endgrund, also `offen`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (VwGH, Normtreffer ‚LVergRG Krnt 2018 §22‘ und ‚§23‘, ‚LVergKG Slbg 2018 §21‘: je ohne Treffer; die
weiteren Abfragen zu den Feststellungsverfahren stehen im Modul `LandesVergabe.Feststellung`). Keine Entscheidung zu einstweiligen
Verfügungen nach diesen Gesetzen im Treffer. Die Regeln sind nach dem Wortlaut gelesen.

## Befunde

* **Rahmenvereinbarung in Salzburg (`vergaberecht_rahmenvereinbarung_salzburg`):** Schließt der Auftraggeber während der
  aufschiebenden Wirkung eine Rahmenvereinbarung ab, nennt § 20 Abs 5 S.VKG 2018 dafür keine Nichtigkeit (anders K § 22 Abs 5,
  Stmk § 14, Bgld § 9 und Vbg § 20 Abs 8). Die Nichtigkeit nach § 21 Abs 2 S.VKG 2018 setzt eine erlassene einstweilige Verfügung
  voraus.
* **Vorarlberg sperrt nur, was beantragt ist (`vergaberecht_sperre_nur_beantragtes`).**
* **Mutwillensstrafen bei Konzessionen (`vergaberecht_mutwillen_konzession_kaernten`):** Kärnten nennt keine höhere Grenze für
  Konzessionsvergaben, die anderen vier Länder 40 000 Euro.

## Nicht modelliert

* Der Inhalt des Antrags, die Parteien, die Verständigungen, die Aufhebung und Erstreckung wegen geänderter Voraussetzungen und die
  Vollstreckung.
* Ob die Antragsvoraussetzungen offensichtlich fehlen und ob die Nachteile überwiegen (Eingaben als `Wertung`) und welche Maßnahme
  „die gelindeste“ ist.
* Ob die Voraussetzungen der formlosen Einstellung vorliegen (kein zulässiger Nachprüfungsantrag binnen der Frist oder Zurückziehung
  nach der Antragsfrist): Der Tag der Einstellung ist eine Eingabe von `verstossFolge`, das Außerkrafttreten der Verfügung eine von
  `verfuegungWirkt`.
* Die Nichtigkeit oder Unwirksamkeit eines Zuschlags, Abschlusses oder Widerrufs, der gegen eine erlassene Verfügung verstößt
  (K § 23 Abs 2, S § 21 Abs 2, Bgld § 11 Abs 2, Stmk § 16 Abs 5).
-/

-- Modultabelle: §§ 21 bis 24 K-VergRG 2018, §§ 19 bis 22 S.VKG 2018, §§ 20 bis 22 Vergabenachprüfungsgesetz, §§ 8 bis 11, 20, 21 Bgld. VergRSG, §§ 12 bis 17, 32 StVergRG 2018: einstweilige Verfügung, aufschiebende Wirkung, Abwägung, Entscheidungsfrist, Ende, Mutwillensstrafen | `vergaberecht_rahmenvereinbarung_salzburg`, `vergaberecht_sperre_nur_beantragtes`, `vergaberecht_mutwillen_konzession_kaernten`

namespace AustrianLawLean.LandesVergabe.Verfuegung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Die fünf Länder. -/
inductive Land where
  | kaernten | salzburg | vorarlberg | burgenland | steiermark
  deriving DecidableEq, Repr

/-- Der Tag des Inkrafttretens der modellierten Fassung je Land (aus den Modulen der Nachprüfungsfristen). -/
def Land.inkraft : Land → Datum
  | .kaernten => KtnVergRSG.Nachpruefung.inkraft
  | .salzburg => SbgVergKG.Nachpruefung.inkraft
  | .vorarlberg => VbgVergNG.Nachpruefung.inkraft
  | .burgenland => BgldVergRSG.Nachpruefung.inkraft
  | .steiermark => StmkVergRSG.Nachpruefung.inkraft

/-- Ob die Tageszählung für das Datum gilt (`Datum.toTag` zählt ab 2000). Für frühere Tage geben die Funktionen kein Ergebnis. -/
def ab2000 (d : Datum) : Bool := decide (2000 ≤ d.jahr)

/-- Die Handlung des Auftraggebers, deren Untersagung begehrt wird oder die er setzt. -/
inductive Handlung where
  /-- Zuschlag erteilen. -/
  | zuschlag
  /-- Rahmenvereinbarung abschließen. -/
  | rahmenvereinbarung
  /-- Vergabeverfahren widerrufen. -/
  | widerruf
  /-- Angebote öffnen. -/
  | angebotsoeffnung
  deriving DecidableEq, Repr

/-- Was der Gesetzestext über eine Handlung während der aufschiebenden Wirkung sagt. -/
inductive Folge where
  /-- „bei sonstiger Nichtigkeit“. -/
  | nichtig
  /-- „bei sonstiger Unwirksamkeit“. -/
  | unwirksam
  /-- Verboten, eine Folge nennt die Bestimmung nicht. -/
  | verbotenOhneFolge
  /-- Die Sperre erfasst die Handlung nicht. -/
  | nichtErfasst
  /-- Ob die Sperre diese Handlung erfasst, ist offen (Lesart, siehe Kopf). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Folge, die das Landesgesetz an eine Handlung knüpft, deren Untersagung begehrt wurde: K § 22 Abs 5, Stmk § 14, Bgld § 9
(Zuschlag und Rahmenvereinbarung nichtig, Widerruf unwirksam, Angebotsöffnung ohne Folge), S § 20 Abs 5 (Rahmenvereinbarung ohne
Folge), Vbg § 20 Abs 8 (jede untersagte Entscheidung nichtig). -/
def sanktion (l : Land) : Handlung → Folge
  | .zuschlag => .nichtig
  | .rahmenvereinbarung =>
    match l with
    | .salzburg => .verbotenOhneFolge
    | _ => .nichtig
  | .widerruf =>
    match l with
    | .vorarlberg => .nichtig
    | _ => .unwirksam
  | .angebotsoeffnung =>
    match l with
    | .vorarlberg => .nichtig
    | _ => .verbotenOhneFolge

/-- Ob der Antrag die aufschiebende Wirkung auslöst: Er begehrt mindestens eine der vier Untersagungen (`begehrt`; andere Maßnahmen
sind nicht Teil der Liste und lösen sie nicht aus). -/
def schiebtAuf (begehrt : List Handlung) : Bool := !begehrt.isEmpty

/-- Die Zeit der aufschiebenden Wirkung: ab Zugang der Verständigung (`zugang`, `none`: noch nicht zugegangen) bis zur Entscheidung über
den Antrag (`entscheidung`, `none`: noch nicht entschieden). Am Tag des Zugangs und am Tag der Entscheidung ist es offen. -/
def waehrendWirkung (zugang entscheidung : Option Datum) (tag : Datum) : Wertung :=
  match zugang with
  | none => .nein
  | some z =>
    if Datum.lt tag z then .nein
    else match entscheidung with
      | none => if tag = z then .offen else .ja
      | some e =>
        if Datum.lt e tag then .nein
        else if tag = z || tag = e then .offen
        else .ja

/-- Der Tag, an dem die aufschiebende Wirkung endet: die Entscheidung über den Antrag oder die formlose Einstellung des Verfahrens (K §
22 Abs 4, S § 20 Abs 4, Bgld § 8 Abs 4, Stmk § 12, Vbg § 20 Abs 2), was früher kommt. -/
def wirkungsEnde (entscheidung einstellung : Option Datum) : Option Datum :=
  match entscheidung, einstellung with
  | some a, some b => some (if Datum.le a b then a else b)
  | some a, none => some a
  | none, b => b

/-- § 5 COVID-19 Begleitgesetz Vergabe (in Kraft 5. April 2020, außer Kraft mit Ablauf des 30. Juni 2023): Ob am Tag `tag` die
Ausnahme für Notvergaben gilt. `notvergabe`: Aus dem Antrag erkennbar oder vom Auftraggeber glaubhaft eingewendet, dass die Vergabe
nach §§ 35, 36, 37 jeweils Abs 1 Z 4 oder 206 Abs 1 Z 5 BVergG 2018 (oder § 25 Z 4 BVergGVS 2012) der COVID-19-Bekämpfung dient. -/
def covidNotvergabe (tag : Datum) (notvergabe : Wertung) : Wertung :=
  if Datum.le ⟨2020, 4, 5⟩ tag && Datum.le tag ⟨2023, 6, 30⟩ then notvergabe else .nein

/-- Die Folge nach dem Landesgesetz allein, ohne die Ausnahme für Notvergaben. -/
def folgeNachLandesgesetz (l : Land) (begehrt : List Handlung) (zugang entscheidung : Option Datum) (h : Handlung) (tag : Datum) :
    Folge :=
  if !schiebtAuf begehrt then .nichtErfasst
  else match waehrendWirkung zugang entscheidung tag with
    | .nein => .nichtErfasst
    | .offen => .offen
    | .ja =>
      if begehrt.contains h then sanktion l h
      else match l with
        | .vorarlberg => .nichtErfasst
        | _ => .offen

/-- Die Folge in einer Notvergabe (§ 5): Die Anträge auf Untersagung der Angebotsöffnung, der Rahmenvereinbarung und des Zuschlages
haben keine aufschiebende Wirkung, und der Auftraggeber darf diese Handlungen setzen. Nur ein Antrag auf Untersagung des Widerrufs
behält seine Wirkung. -/
def folgeBeiNotvergabe (l : Land) (begehrt : List Handlung) (zugang entscheidung : Option Datum) (h : Handlung) (tag : Datum) :
    Folge :=
  if h != .widerruf && begehrt.any (· != .widerruf) then .nichtErfasst
  else folgeNachLandesgesetz l (begehrt.filter (· == .widerruf)) zugang entscheidung h tag

/-- K § 22 Abs 5, S § 20 Abs 5, Vbg § 20 Abs 8, Bgld § 9, Stmk § 14 mit § 5 COVID-19 Begleitgesetz Vergabe: die Folge der Handlung `h`
des Auftraggebers am Tag `tag`, während der Antrag (`begehrt`) anhängig ist. `einstellung` ist der Tag der formlosen Einstellung
(`none`: keine); wie am Tag der Entscheidung ist es an ihm offen (**Lesart**). `notvergabe` siehe `covidNotvergabe` (außerhalb seiner
Zeit ohne Wirkung). Kein Ergebnis für ein früher eingeleitetes Verfahren. -/
def verstossFolge (l : Land) (eingeleitet : Datum) (begehrt : List Handlung) (zugang entscheidung einstellung : Option Datum)
    (h : Handlung) (tag : Datum) (notvergabe : Wertung) : Option Folge :=
  abInkraft l.inkraft eingeleitet
    (let ohne := folgeNachLandesgesetz l begehrt zugang (wirkungsEnde entscheidung einstellung) h tag
     let mit_ := folgeBeiNotvergabe l begehrt zugang (wirkungsEnde entscheidung einstellung) h tag
     match covidNotvergabe tag notvergabe with
     | .nein => ohne
     | .ja => mit_
     | .offen => if ohne = mit_ then ohne else .offen)

/-- K § 22 Abs 3, S § 20 Abs 3, Bgld § 8 Abs 3, Stmk § 12 Abs 3, Vbg § 20 Abs 2: Darf der Antrag auf einstweilige Verfügung am Tag
`antragstag` noch gestellt werden? Ist bis dahin ein rechtzeitiger Nachprüfungsantrag gestellt (`npAntrag`, sein Tag), steht die Frist
dem nicht entgegen; sonst nur bis zum Ende der Nachprüfungsfrist (`npFrist`, ein `Ende` aus dem jeweiligen Fristmodul). Ein verspäteter
Nachprüfungsantrag zählt nicht. In Vorarlberg setzt der Antrag
außerdem voraus, dass die Rechtswidrigkeit durch einen Nichtigerklärungsantrag bekämpft werden könnte (`bekaempfbar`). Ob die übrigen
Antragsvoraussetzungen offensichtlich fehlen, ist hier nicht geprüft. Angenommen ist, dass noch weder der Zuschlag erteilt noch
widerrufen wurde (danach gibt es nur die Feststellung); das prüft die Funktion nicht. -/
def antragNochMoeglich (l : Land) (eingeleitet : Datum) (npAntrag : Option Datum) (npFrist : Fristende.Ende) (antragstag : Datum)
    (bekaempfbar : Wertung) : Option Wertung :=
  if !ab2000 antragstag then none else
  abInkraft l.inkraft eingeleitet
    (let nachpruefung : Wertung :=
       match npAntrag with
       | none => .nein
       | some d => if ab2000 d && Datum.le d antragstag then npFrist.rechtzeitig d.toTag else .nein
     let inFrist := nachpruefung.oder (npFrist.rechtzeitig antragstag.toTag)
     match l with
     | .vorarlberg => inFrist.und bekaempfbar
     | _ => inFrist)

/-- Was das Gericht über den Antrag entscheidet. -/
inductive Entscheidung where
  | erlassen
  | abweisen
  | offen
  deriving DecidableEq, Repr

/-- K § 23 Abs 1, S § 21 Abs 1, Vbg § 20 Abs 2 und 4, Bgld § 11 Abs 1, Stmk § 16 Abs 1: Fehlen die Antragsvoraussetzungen offensichtlich
oder überwiegen die nachteiligen Folgen der Verfügung, wird nicht verfügt; feststehende Gründe gehen offenen vor. -/
def entscheidung (voraussetzungenFehlenOffensichtlich nachteileUeberwiegen : Wertung) : Entscheidung :=
  match voraussetzungenFehlenOffensichtlich, nachteileUeberwiegen with
  | .ja, _ => .abweisen
  | _, .ja => .abweisen
  | .nein, .nein => .erlassen
  | _, _ => .offen

/-- Zahl der Werktage nach `von` bis einschließlich `von + n` Kalendertage. `samstag` ist die Lesart, ob der Samstag mitzählt; Sonntage
und gesetzliche Feiertage zählen nie (Karfreitag und 24. Dezember zählen, weil sie keine Feiertage sind). -/
def werktageNach (samstag : Bool) (von : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 =>
    let t := von + n + 1
    let w := (Datum.ofTag t).wochentag
    let frei := w == 6 || (w == 5 && !samstag) || ARG.Feiertage.istFeiertag (Datum.ofTag t)
    werktageNach samstag von n + (if frei then 0 else 1)

/-- § 21 Abs 1 Vbg: Liegt die Absendung innerhalb von zehn Werktagen nach dem Einlangen? Siehe Lesart zu den Werktagen im Kopf. -/
def innerhalbWerktage (einlangen absendung : Datum) (tage : Nat) : Wertung :=
  if !ab2000 einlangen || !ab2000 absendung then .offen else
  if Datum.le absendung einlangen then .ja else
  let n := absendung.toTag - einlangen.toTag
  let ohneSa := decide (werktageNach false einlangen.toTag n ≤ tage)
  let mitSa := decide (werktageNach true einlangen.toTag n ≤ tage)
  -- § 33 Abs 2 AVG: Fällt der letzte Werktag auf den Karfreitag, den 24. Dezember oder (Lesart mit Samstag) auf einen Samstag, kann
  -- das Ende weiterrücken; bis dahin ist es `offen`.
  let verschoben (samstag : Bool) : Bool :=
    match (List.range (n + 1)).find? (fun m => werktageNach samstag einlangen.toTag m == tage) with
    | some m => decide (absendung.toTag ≤ (Fristende.fristendeAvg33 (Datum.ofTag (einlangen.toTag + m))).toTag)
    | none => false
  if ohneSa && mitSa then .ja
  else if !ohneSa && !mitSa then (if verschoben false || verschoben true then .offen else .nein)
  else .offen

/-- K § 24 Abs 2, S § 22 Abs 3, Bgld § 20 Abs 2, Stmk § 17, Vbg § 21 Abs 1: Ist die Frist für die Entscheidung über den Antrag gewahrt?
`absendung` ist der Tag, an dem die Erledigung an alle Parteien abgesendet wurde; `verbesserung`, dass der Antrag zur Verbesserung
zurückgestellt werden musste (15 statt zehn Tage). In Vorarlberg zehn Werktage, eine Verlängerung bei Verbesserung nennt das Gesetz dort
nicht. -/
def entscheidungGewahrt (l : Land) (eingeleitet einlangen absendung : Datum) (verbesserung : Bool) : Option Wertung :=
  if !ab2000 einlangen || !ab2000 absendung then none else
  covidFrei einlangen 25 <| abInkraft l.inkraft eingeleitet
    (match l with
     | .vorarlberg => innerhalbWerktage einlangen absendung 10
     | _ => innerhalbTage einlangen absendung (if verbesserung then 15 else 10))

/-- K § 23 Abs 4, S § 21 Abs 4, Bgld § 11 Abs 4, Stmk § 16 Abs 3, Vbg § 20 Abs 6: Wirkt eine erlassene Verfügung am Tag `tag` noch?
`bisZeit` ist der letzte Tag der bestimmten Zeit, `npEntschieden` der Tag der Entscheidung über den Antrag auf Nichtigerklärung (`none`:
noch keine). Die Entscheidung beendet die Verfügung spätestens; an ihrem Tag ist es offen. `npEntfallen` (K § 22 Abs 4, S § 20 Abs 4,
Bgld § 8 Abs 4, Stmk § 12 Abs 4, Vbg § 20 Abs 2): Ist die Verfügung außer Kraft getreten, weil bis zum Ende der Nachprüfungsfrist kein
Antrag auf Nichtigerklärung gestellt oder ein gestellter danach zurückgezogen wurde? -/
def verfuegungWirkt (l : Land) (eingeleitet bisZeit : Datum) (npEntschieden : Option Datum) (npEntfallen : Wertung)
    (tag : Datum) : Option Wertung :=
  abInkraft l.inkraft eingeleitet
    (let zeit : Wertung :=
       if Datum.le tag bisZeit then .ja
       else match l with
         | .vorarlberg => .offen
         | _ => .nein
     let np : Wertung :=
       match npEntschieden with
       | none => .ja
       | some e => if Datum.lt tag e then .ja else if tag = e then .offen else .nein
     (zeit.und np).und npEntfallen.nicht)

/-- Das Verfahren, für das eine Mutwillensstrafe bemessen wird. -/
inductive Verfahren where
  | nachpruefung | verfuegung | feststellung
  deriving DecidableEq, Repr

/-- K §§ 21 und 24 Abs 3, S §§ 19 und 22 Abs 4, Vbg § 22, Bgld § 21, Stmk § 32: der Höchstbetrag in Euro neben dem Prozent des
Auftragswertes; `none`, wo die Bestimmungen für dieses Verfahren keine eigene Grenze setzen (dann gilt § 35 AVG, hier nicht
gerechnet). Kärnten nennt für Konzessionsvergaben keine eigene Grenze. -/
def mutwillenDeckel (l : Land) (v : Verfahren) (konzession : Bool) : Option Nat :=
  let mitKonzession := if konzession then 40000 else 20000
  match l, v with
  | .kaernten, .nachpruefung | .kaernten, .verfuegung => some 20000
  | .salzburg, .nachpruefung | .salzburg, .verfuegung => some mitKonzession
  | .burgenland, .nachpruefung | .burgenland, .verfuegung => some mitKonzession
  | .kaernten, .feststellung | .salzburg, .feststellung | .burgenland, .feststellung => none
  | .vorarlberg, _ | .steiermark, _ => some mitKonzession

/-- Ob eine Mutwillensstrafe von `strafe` Euro bei einem geschätzten Auftragswert von `auftragswert` Euro nach dem Deckel zulässig ist:
höchstens ein Prozent des Auftragswertes und höchstens der Betrag aus `mutwillenDeckel` (ganzzahlig verglichen). -/
def mutwillenZulaessig (l : Land) (eingeleitet : Datum) (v : Verfahren) (konzession : Bool) (auftragswert strafe : Nat) :
    Option Bool :=
  (abInkraft l.inkraft eingeleitet (mutwillenDeckel l v konzession)).bind fun d =>
    d.map fun max => decide (strafe * 100 ≤ auftragswert) && decide (strafe ≤ max)

/-! ## Sätze -/

/-- COVID-19: Ein Zuschlag am 4. Mai 2020 während eines Antrags auf Untersagung des Zuschlages ist bei einer Notvergabe nicht erfasst,
sonst nichtig; der Antrag auf Untersagung des Widerrufs behält seine Wirkung, der auf Untersagung des Zuschlages sperrt den Widerruf
dann nicht. -/
theorem vergaberecht_covid_notvergabe :
    verstossFolge .kaernten ⟨2019, 1, 7⟩ [.zuschlag] (some ⟨2020, 5, 2⟩) none none .zuschlag ⟨2020, 5, 4⟩ .ja = some .nichtErfasst ∧
    verstossFolge .kaernten ⟨2019, 1, 7⟩ [.zuschlag] (some ⟨2020, 5, 2⟩) none none .zuschlag ⟨2020, 5, 4⟩ .nein = some .nichtig ∧
    verstossFolge .kaernten ⟨2019, 1, 7⟩ [.zuschlag] (some ⟨2020, 5, 2⟩) none none .zuschlag ⟨2020, 5, 4⟩ .offen = some .offen ∧
    verstossFolge .kaernten ⟨2019, 1, 7⟩ [.widerruf] (some ⟨2020, 5, 2⟩) none none .widerruf ⟨2020, 5, 4⟩ .ja = some .unwirksam ∧
    verstossFolge .kaernten ⟨2019, 1, 7⟩ [.zuschlag] (some ⟨2020, 5, 2⟩) none none .widerruf ⟨2020, 5, 4⟩ .ja = some .nichtErfasst ∧
    verstossFolge .kaernten ⟨2019, 1, 7⟩ [.widerruf] (some ⟨2020, 5, 2⟩) none none .zuschlag ⟨2020, 5, 4⟩ .ja = some .offen ∧
    covidNotvergabe ⟨2020, 4, 4⟩ .ja = .nein ∧ covidNotvergabe ⟨2020, 4, 5⟩ .ja = .ja ∧
    covidNotvergabe ⟨2023, 6, 30⟩ .ja = .ja ∧ covidNotvergabe ⟨2023, 7, 1⟩ .ja = .nein := by
  decide +kernel

/-- Ein am 2. März 2026 zugegangener Antrag auf Untersagung von Zuschlag und Rahmenvereinbarung: Eine Rahmenvereinbarung am 4. März
ist in Kärnten, der Steiermark, im Burgenland und in Vorarlberg nichtig, in Salzburg verboten ohne genannte Folge. -/
theorem vergaberecht_rahmenvereinbarung_salzburg :
    verstossFolge .salzburg ⟨2026, 1, 5⟩ [.zuschlag, .rahmenvereinbarung] (some ⟨2026, 3, 2⟩) none none .rahmenvereinbarung ⟨2026, 3, 4⟩ .nein =
      some .verbotenOhneFolge ∧
    ∀ l, l ≠ .salzburg → verstossFolge l ⟨2026, 1, 5⟩ [.zuschlag, .rahmenvereinbarung] (some ⟨2026, 3, 2⟩) none none
      .rahmenvereinbarung ⟨2026, 3, 4⟩ .nein = some .nichtig := by
  refine ⟨by decide +kernel, ?_⟩
  intro l h
  cases l <;> first | exact absurd rfl h | decide +kernel

/-- Wird nur die Untersagung des Zuschlags begehrt, erfasst die Sperre in Vorarlberg den Widerruf nicht; in den anderen vier Ländern ist
das offen (Lesart). -/
theorem vergaberecht_sperre_nur_beantragtes :
    verstossFolge .vorarlberg ⟨2026, 1, 5⟩ [.zuschlag] (some ⟨2026, 3, 2⟩) none none .widerruf ⟨2026, 3, 4⟩ .nein = some .nichtErfasst ∧
    ∀ l, l ≠ .vorarlberg →
      verstossFolge l ⟨2026, 1, 5⟩ [.zuschlag] (some ⟨2026, 3, 2⟩) none none .widerruf ⟨2026, 3, 4⟩ .nein = some .offen := by
  refine ⟨by decide +kernel, ?_⟩
  intro l h
  cases l <;> first | exact absurd rfl h | decide +kernel

/-- Ohne Zugang der Verständigung gibt es für keine Handlung eine Sperre. -/
theorem vergaberecht_ohne_zugang_keine_sperre (l : Land) (begehrt : List Handlung) (e e' : Option Datum) (h : Handlung) (tag : Datum) (w : Wertung)
    (hi : abInkraft l.inkraft ⟨2026, 1, 5⟩ () = some ()) :
    verstossFolge l ⟨2026, 1, 5⟩ begehrt none e e' h tag w = some .nichtErfasst := by
  have hi' : Datum.le l.inkraft ⟨2026, 1, 5⟩ = true := by
    unfold abInkraft at hi
    split at hi
    · assumption
    · contradiction
  have ho : ∀ b, folgeNachLandesgesetz l b none (wirkungsEnde e e') h tag = .nichtErfasst := by
    intro b
    simp [folgeNachLandesgesetz, waehrendWirkung]
  have hm : folgeBeiNotvergabe l begehrt none (wirkungsEnde e e') h tag = .nichtErfasst := by
    simp [folgeBeiNotvergabe, ho]
  simp only [verstossFolge, abInkraft, hi', ho, hm, ite_true]
  cases covidNotvergabe tag w <;> rfl

/-- Kärnten deckelt Konzessionsvergaben nicht höher: 30 000 Euro Strafe bei einem Auftragswert von 5 Millionen Euro sind dort zu viel,
in den anderen Ländern bei Konzessionen zulässig. -/
theorem vergaberecht_mutwillen_konzession_kaernten :
    mutwillenZulaessig .kaernten ⟨2026, 1, 5⟩ .verfuegung true 5000000 30000 = some false ∧
    ∀ l, l ≠ .kaernten → mutwillenZulaessig l ⟨2026, 1, 5⟩ .verfuegung true 5000000 30000 = some true := by
  refine ⟨by decide +kernel, ?_⟩
  intro l h
  cases l <;> first | exact absurd rfl h | decide +kernel

/-- Die Grenzen der Mutwillensstrafe: ein Prozent des Auftragswertes einschließlich, 20 000 Euro einschließlich. -/
theorem vergaberecht_mutwillen_grenzen :
    mutwillenZulaessig .salzburg ⟨2026, 1, 5⟩ .nachpruefung false 1000000 10000 = some true ∧
    mutwillenZulaessig .salzburg ⟨2026, 1, 5⟩ .nachpruefung false 1000000 10001 = some false ∧
    mutwillenZulaessig .salzburg ⟨2026, 1, 5⟩ .nachpruefung false 3000000 20000 = some true ∧
    mutwillenZulaessig .salzburg ⟨2026, 1, 5⟩ .nachpruefung false 3000000 20001 = some false ∧
    mutwillenZulaessig .salzburg ⟨2026, 1, 5⟩ .nachpruefung true 5000000 40000 = some true ∧
    mutwillenZulaessig .salzburg ⟨2026, 1, 5⟩ .nachpruefung true 5000000 40001 = some false := by
  decide +kernel

/-- Im Feststellungsverfahren setzen nur Vorarlberg und die Steiermark eine eigene Grenze. -/
theorem vergaberecht_mutwillen_feststellung :
    mutwillenDeckel .vorarlberg .feststellung false = some 20000 ∧ mutwillenDeckel .steiermark .feststellung true = some 40000 ∧
    ∀ l k, l ≠ .vorarlberg → l ≠ .steiermark → mutwillenDeckel l .feststellung k = none := by
  refine ⟨rfl, rfl, ?_⟩
  intro l k h₁ h₂
  cases l <;> first | exact absurd rfl h₁ | exact absurd rfl h₂ | rfl

/-- Zehn Tage ab Einlangen am Montag, 2. März 2026, enden am Donnerstag, 12. März; 15 Tage bei Verbesserung am Dienstag, 17. März. -/
theorem vergaberecht_entscheidungsfrist_zehn_fuenfzehn :
    entscheidungGewahrt .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 12⟩ false = some .ja ∧
    entscheidungGewahrt .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 13⟩ false = some .nein ∧
    entscheidungGewahrt .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ true = some .ja ∧
    entscheidungGewahrt .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 18⟩ true = some .nein := by
  decide +kernel

/-- Zehn Werktage (Vbg) ab Einlangen am Montag, 2. März 2026: Ohne Samstage ist der 16. März der zehnte Werktag, mit Samstagen der
13. März. Bis zum 13. ist die Frist gewahrt, am 16. offen, ab dem 17. versäumt. -/
theorem vergaberecht_vorarlberg_werktage :
    entscheidungGewahrt .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 13⟩ false = some .ja ∧
    entscheidungGewahrt .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ false = some .offen ∧
    entscheidungGewahrt .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false = some .nein := by
  decide +kernel

/-- Fällt der zehnte Werktag auf den Karfreitag (3. April 2026), ist die Absendung am Dienstag nach Ostern nicht schon verspätet; und
Tage vor 2000 geben kein Ergebnis. -/
example :
    entscheidungGewahrt .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ false = some .offen ∧
    entscheidungGewahrt .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 20⟩ ⟨2026, 4, 8⟩ false = some .nein ∧
    entscheidungGewahrt .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨1999, 12, 31⟩ false = none := by
  decide +kernel

/-- Die aufschiebende Wirkung: vor dem Zugang keine, am Tag des Zugangs und der Entscheidung offen, dazwischen ja, danach keine. -/
theorem vergaberecht_wirkung_grenzen :
    waehrendWirkung (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 10⟩) ⟨2026, 3, 1⟩ = .nein ∧
    waehrendWirkung (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 10⟩) ⟨2026, 3, 2⟩ = .offen ∧
    waehrendWirkung (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 10⟩) ⟨2026, 3, 3⟩ = .ja ∧
    waehrendWirkung (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 10⟩) ⟨2026, 3, 10⟩ = .offen ∧
    waehrendWirkung (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 10⟩) ⟨2026, 3, 11⟩ = .nein ∧
    waehrendWirkung (some ⟨2026, 3, 2⟩) none ⟨2026, 3, 2⟩ = .offen ∧
    waehrendWirkung (some ⟨2026, 3, 2⟩) none ⟨2026, 4, 2⟩ = .ja := by
  decide +kernel

/-- Feststehende Gründe gehen offenen vor. -/
theorem vergaberecht_abwaegung_feststehend (w : Wertung) :
    entscheidung .ja w = .abweisen ∧ entscheidung w .ja = .abweisen := by
  cases w <;> exact ⟨rfl, rfl⟩

/-- Nach Ablauf der bestimmten Zeit wirkt die Verfügung in Vorarlberg nur noch `offen`, in Salzburg nicht mehr; mit der Entscheidung
über die Nichtigerklärung endet sie überall. -/
theorem vergaberecht_ende_verfuegung :
    verfuegungWirkt .salzburg ⟨2026, 1, 5⟩ ⟨2026, 3, 31⟩ none .nein ⟨2026, 4, 1⟩ = some .nein ∧
    verfuegungWirkt .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 31⟩ none .nein ⟨2026, 4, 1⟩ = some .offen ∧
    verfuegungWirkt .salzburg ⟨2026, 1, 5⟩ ⟨2026, 3, 31⟩ (some ⟨2026, 3, 20⟩) .nein ⟨2026, 3, 19⟩ = some .ja ∧
    verfuegungWirkt .salzburg ⟨2026, 1, 5⟩ ⟨2026, 3, 31⟩ (some ⟨2026, 3, 20⟩) .nein ⟨2026, 3, 20⟩ = some .offen ∧
    verfuegungWirkt .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 31⟩ (some ⟨2026, 3, 20⟩) .nein ⟨2026, 3, 21⟩ = some .nein ∧
    verfuegungWirkt .salzburg ⟨2026, 1, 5⟩ ⟨2026, 3, 31⟩ none .ja ⟨2026, 3, 19⟩ = some .nein ∧
    verfuegungWirkt .salzburg ⟨2026, 1, 5⟩ ⟨2026, 3, 31⟩ none .offen ⟨2026, 3, 19⟩ = some .offen := by
  decide +kernel

/-- Formlose Einstellung am 10. März 2026: davor gesperrt, an dem Tag offen, danach nicht erfasst; kommt die Entscheidung früher, zählt sie.
Ein Zuschlag nach der Einstellung ist nicht erfasst. -/
theorem vergaberecht_formlose_einstellung :
    verstossFolge .kaernten ⟨2026, 1, 5⟩ [.zuschlag] (some ⟨2026, 3, 2⟩) none (some ⟨2026, 3, 10⟩) .zuschlag ⟨2026, 3, 9⟩ .nein =
      some .nichtig ∧
    verstossFolge .kaernten ⟨2026, 1, 5⟩ [.zuschlag] (some ⟨2026, 3, 2⟩) none (some ⟨2026, 3, 10⟩) .zuschlag ⟨2026, 3, 10⟩ .nein =
      some .offen ∧
    verstossFolge .kaernten ⟨2026, 1, 5⟩ [.zuschlag] (some ⟨2026, 3, 2⟩) none (some ⟨2026, 3, 10⟩) .zuschlag ⟨2026, 3, 11⟩ .nein =
      some .nichtErfasst ∧
    verstossFolge .kaernten ⟨2026, 1, 5⟩ [.zuschlag] (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 5⟩) (some ⟨2026, 3, 10⟩) .zuschlag
      ⟨2026, 3, 9⟩ .nein = some .nichtErfasst ∧
    wirkungsEnde (some ⟨2026, 3, 10⟩) (some ⟨2026, 3, 5⟩) = some ⟨2026, 3, 5⟩ ∧ wirkungsEnde none none = none ∧
    wirkungsEnde (some ⟨2026, 3, 10⟩) none = some ⟨2026, 3, 10⟩ := by
  decide +kernel

/-- Vor dem Nachprüfungsantrag nur innerhalb der Nachprüfungsfrist; ein verspäteter Nachprüfungsantrag hilft nicht; in Vorarlberg nur bei
bekämpfbarer Rechtswidrigkeit. -/
theorem vergaberecht_antrag_vor_nachpruefung :
    antragNochMoeglich .kaernten ⟨2026, 1, 5⟩ none (.am (⟨2026, 3, 12⟩ : Datum).toTag) ⟨2026, 3, 12⟩ .nein = some .ja ∧
    antragNochMoeglich .kaernten ⟨2026, 1, 5⟩ none (.am (⟨2026, 3, 12⟩ : Datum).toTag) ⟨2026, 3, 13⟩ .ja = some .nein ∧
    antragNochMoeglich .kaernten ⟨2026, 1, 5⟩ (some ⟨2026, 3, 12⟩) (.am (⟨2026, 3, 12⟩ : Datum).toTag) ⟨2026, 3, 13⟩ .ja = some .ja ∧
    antragNochMoeglich .vorarlberg ⟨2026, 1, 5⟩ (some ⟨2026, 3, 12⟩) (.am (⟨2026, 3, 12⟩ : Datum).toTag) ⟨2026, 3, 13⟩ .nein = some .nein ∧
    antragNochMoeglich .kaernten ⟨2026, 1, 5⟩ (some ⟨2026, 3, 13⟩) (.am (⟨2026, 3, 12⟩ : Datum).toTag) ⟨2026, 3, 16⟩ .ja = some .nein ∧
    antragNochMoeglich .kaernten ⟨2026, 1, 5⟩ (some ⟨2026, 3, 16⟩) (.am (⟨2026, 3, 12⟩ : Datum).toTag) ⟨2026, 3, 13⟩ .ja = some .nein ∧
    antragNochMoeglich .kaernten ⟨2026, 1, 5⟩ (some ⟨2026, 3, 12⟩) (.am (⟨2026, 3, 12⟩ : Datum).toTag) ⟨2026, 4, 30⟩ .ja = some .ja := by
  decide +kernel

/-- Übergang: Vor dem Inkrafttreten gibt es kein Ergebnis (Kärnten: 17. gegen 18. Dezember 2018). -/
theorem vergaberecht_verfuegung_geltungsbeginn :
    verstossFolge .kaernten ⟨2018, 12, 17⟩ [.zuschlag] (some ⟨2019, 1, 2⟩) none none .zuschlag ⟨2019, 1, 3⟩ .nein = none ∧
    verstossFolge .kaernten ⟨2018, 12, 18⟩ [.zuschlag] (some ⟨2019, 1, 2⟩) none none .zuschlag ⟨2019, 1, 3⟩ .nein = some .nichtig ∧
    mutwillenZulaessig .kaernten ⟨2018, 12, 17⟩ .verfuegung false 1000000 1 = none := by
  decide +kernel

/-- Beispiele für die übrigen Folgen. -/
example :
    verstossFolge .steiermark ⟨2026, 1, 5⟩ [.widerruf] (some ⟨2026, 3, 2⟩) none none .widerruf ⟨2026, 3, 4⟩ .nein = some .unwirksam ∧
    verstossFolge .vorarlberg ⟨2026, 1, 5⟩ [.widerruf] (some ⟨2026, 3, 2⟩) none none .widerruf ⟨2026, 3, 4⟩ .nein = some .nichtig ∧
    verstossFolge .burgenland ⟨2026, 1, 5⟩ [.angebotsoeffnung] (some ⟨2026, 3, 2⟩) none none .angebotsoeffnung ⟨2026, 3, 4⟩ .nein =
      some .verbotenOhneFolge ∧
    verstossFolge .kaernten ⟨2026, 1, 5⟩ [] (some ⟨2026, 3, 2⟩) none none .zuschlag ⟨2026, 3, 4⟩ .nein = some .nichtErfasst := by
  decide +kernel

end AustrianLawLean.LandesVergabe.Verfuegung
