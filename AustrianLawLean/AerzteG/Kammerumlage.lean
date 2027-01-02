import AustrianLawLean.AerzteG.Kammerzugehoerigkeit

/-!
# Ärztegesetz 1998: Kammerumlage, Kurienumlage, Rückstände, Schlichtung vor Klage, Ordnungsstrafen (§§ 91 bis 95)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 91 (`NOR40150148`), § 93 (`NOR40072001`), § 94 (`NOR40260706`), § 95 (`NOR40022923`). § 92 ist nicht mehr enthalten.

Zitate:
* **§ 91 Abs 3 ÄrzteG** (Auszug): „Die Höchstgrenze der Kammerumlage beträgt 3 vH der Einnahmen (Einkünfte) aus ärztlicher Tätigkeit einschließlich der Umsatzanteile an Gruppenpraxen.“
* **§ 94 Abs 4 ÄrzteG:** „Eine zivilgerichtliche Klage darf erst eingebracht und eine Privatanklage darf erst erhoben werden, sobald entweder die im Abs. 3 genannte Zeit verstrichen oder noch vor Ablauf dieser Zeit das Schlichtungsverfahren beendet ist.“

## Rechtsprechung

RIS-Abfrage am 2. Jänner 2027 (`ris.py judikatur "ÄrzteG §94" --text`, Justiz), drei Treffer, alle gelesen (nur Rechtssatz).

* RS0134527 (OGH, 9Ob28/23t, 2023-07-26): »Bei einer Streitigkeit zwischen zwei Ärzten über den Abschluss eines Kaufvertrags über eine Ordination handelt es sich um keine Streitigkeit „bei Ausübung des ärztlichen Berufes“, weshalb vor Einbringung der Zivilrechtsklage die Streitigkeit nicht einem Schlichtungsausschuss der Ärztekammer zur Schlichtung nach § 94 Abs 1 ÄrzteG 1998 vorzulegen ist.« (`Gegenstand.ordinationskauf`)
* RS0119991 (OGH, 6Ob32/05g, 2005-05-19): »Das Schlichtungsverfahren nach § 94 ÄrzteG ist auch vor gerichtlicher Geltendmachung von Ansprüchen auf Unterlassung nach § 1330 ABGB durchzuführen, wenn diese ehrenrührige oder kreditschädigende Behauptungen über ein mit der ärztlichen Berufsausübung zusammenhängendes Verhalten betreffen.«
* RS0131721 (OGH, 15Os117/17w, 2017-10-24, zu § 8 Abs 1 VereinsG, im Gegenschluss zu § 94): § 94 normiert ein zeitweiliges Verfolgungshindernis und eine Hemmung der Frist (`klageEinbringbar`, `nichtEingerechnetBis`; nur Rechtssatz).

Zu §§ 91, 93 und 95 Justiz kein Treffer. VwGH: § 91 62 Treffer, § 95 8, § 94 1 (Ro 2014/09/0052 zum ZahnärztekammerG), § 93 keiner; VfGH: § 91 6, § 95 10.

* VfGH B1083/06 (2007-12-05): Der Säumniszuschlag hat erst seit 1. Jänner 2005 eine Grundlage (§ 91 Abs 4 idF BGBl I 179/2004).
* VfGH B1876/02 (2003-06-25): keine Bedenken gegen die Verordnungsermächtigung des § 91.
* VwGH Ra 2023/11/0048 und Ra 2026/11/0012: Maßgeblich ist das Einkommen nach der Umlagenordnung; ausländische Einkünfte je nach deren Wortlaut und Steuerrecht.
* VwGH 2001/11/0057 (2002-11-26): Schreibt das Kammeramt die Umlage formlos vor, ist über ihre Höhe auf Antrag mit Bescheid zu entscheiden.
* Die VfGH-Treffer zu § 95 betreffen Disziplinarsachen nach der alten Nummerierung (§ 95 ÄrzteG 1984), nicht die Ordnungsstrafen.

## Spannungen

### Höchstgrenze und Mindestsatz

**Art:** Wortlaut. **Wortlaut:** § 91 Abs 3 setzt 3 vH als Höchstgrenze und lässt zugleich einen Mindestsatz zu, ohne zu sagen, was gilt, wenn der Mindestsatz über 3 vH liegt.
**Modell:** `umlageImRahmen` antwortet dann offen.

### Einnahmen oder Einkünfte

**Art:** Wortlaut. **Wortlaut:** § 91 Abs 3 nennt „Einnahmen (Einkünfte)“; welches gilt, bleibt offen.
**Modell:** `umlageImRahmen` rechnet mit beiden und antwortet offen, wenn sie verschieden ausgehen.

## Annahmen

* Die drei Monate des § 94 Abs 3 enden am Monatstag drei Monate nach der Anrufung; mit diesem Tag ist die Zeit noch nicht verstrichen.
* Die Zinsobergrenze rechnet einfache Zinsen je Jahr zu 365 Tagen; die Rundung sagt das Gesetz nicht, der Höchstbetrag wird abgerundet.
* Die Abfuhrtermine nach § 91 Abs 5 und 6: ob ein Ende am Wochenende auf den Werktag rückt, ist offen.

## Nicht modelliert

* `@nicht-modelliert 10011138/p91/abs3/s1/satz1: Festlegung der Höhe betragsmäßig oder in Relation, in der Umlagenordnung`
* `@nicht-modelliert 10011138/p91/abs3/s1/satz2: Gruppenpraxisanteil, Kann-Bestimmung der Umlagenordnung`
* `@nicht-modelliert 10011138/p91/abs3/s1/satz5: Verweis auf die Umlagenordnung`
* `@nicht-modelliert 10011138/p91/abs3/z1-2: Bemessungskriterien, Gestaltungsauftrag ohne Rechtsfolge im Einzelfall`
* `@nicht-modelliert 10011138/p91/abs3/satz1: Bedachtnahme auf Leistungsfähigkeit und Art der Berufsausübung`
* `@nicht-modelliert 10011138/p91/abs2/satz2-3: Betrauung eines Dritten, Umlagenordnung`
* `@nicht-modelliert 10011138/p91/abs4/satz1: Inhalt der Umlagenordnung`
* `@nicht-modelliert 10011138/p91/abs5/satz2-3: Auskunft und Verbot der Weitergabe`
* `@nicht-modelliert 10011138/p91/abs6/satz2-3: Auskunft und Verbot der Weitergabe`
* `@nicht-modelliert 10011138/p91/abs9: Verwaltungskosten wirtschaftlicher Einrichtungen`
* `@nicht-modelliert 10011138/p95/abs3: Einbringung nach dem VVG`
* `@nicht-modelliert 10011138/p95/abs4: Die Strafe fließt der Kammer zu, in deren Bereich sie verhängt wurde`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91 bis 95 ÄrzteG, OGH RS0134527, RS0119991 | `aerzteg_kammerumlage_hoechstens_drei_prozent`, `aerzteg_klage_erst_nach_drei_monaten`, `aerzteg_ordnungsstrafe_hoechstens_1450`, `aerzteg_ordinationsverkauf_keine_schlichtung`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Kammerumlage

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wer zahlt (§ 91 Abs 1 und 2) -/

/-- @key 10011138/p91/abs1
    § 91 Abs 1: Die Kammerumlage zahlen alle Kammerangehörigen, auch außerordentliche. -/
def kammerumlagePflichtig (ordentlich ausserordentlich : Bool) : Bool := ordentlich || ausserordentlich

/-- @key 10011138/p91/abs2/satz1
    § 91 Abs 2: Die Kurienumlage kann die Kurienversammlung von den Kurienmitgliedern einheben; ohne Beschluss keine. -/
def kurienumlagePflichtig (kurienmitglied beschlossen : Bool) : Bool := kurienmitglied && beschlossen

/-! ## Höhe (§ 91 Abs 3 und 4) -/

/-- Höchstgrenze: 3 vH, in Cent, abgerundet. -/
def hoechstgrenze (grundlage : Nat) : Nat := grundlage * 3 / 100

/-- @key 10011138/p91/abs3/s1/satz3, 10011138/p91/abs3/s1/satz4
    § 91 Abs 3: Die Kammerumlage übersteigt 3 vH der Einnahmen (Einkünfte) aus ärztlicher Tätigkeit samt Umsatzanteilen an Gruppenpraxen nicht; die Umlagenordnung kann einen Mindestsatz vorsehen. `mindest` ist der Mindestbetrag in Cent (0, wenn keiner). Beide Grundlagen in Cent. -/
def umlageImRahmen (umlage einnahmen einkuenfte mindest : Nat) : Wertung :=
  let a := umlage ≤ hoechstgrenze einnahmen
  let b := umlage ≤ hoechstgrenze einkuenfte
  if a && b then .ja
  else if !a && !b then
    (if umlage ≤ mindest then .offen else .nein)
  else .offen

/-- @key 10011138/p91/abs3/s1/satz6
    § 91 Abs 3: Mahnspesen bei verspäteter Entrichtung nur, wenn die Umlagenordnung sie vorsieht, und angemessen. -/
def mahnspesenZulaessig (umlagenordnungSieht verspaetet : Bool) (angemessen : Wertung) : Wertung :=
  if !(umlagenordnungSieht && verspaetet) then .nein else angemessen

/-- @key 10011138/p91/abs4/satz2, 10011138/p91/abs4/satz3
    § 91 Abs 4: Wird die Erklärungspflicht nach der Umlagenordnung nicht rechtzeitig und vollständig erfüllt, wird geschätzt; die Umlagenordnung kann einen einmaligen Säumniszuschlag bis 10 vH der festzusetzenden Umlage vorsehen. Ergebnis: Höchstbetrag des Zuschlags in Cent. -/
def saeumniszuschlagHoechstens (ordnungSiehtPflicht erfuellt ordnungSiehtZuschlag : Bool) (umlage : Nat) : Nat :=
  if ordnungSiehtPflicht && !erfuellt && ordnungSiehtZuschlag then umlage * 10 / 100 else 0

/-- Die Schätzung bei nicht erfüllter Erklärungspflicht. -/
def schaetzung (ordnungSiehtPflicht erfuellt : Bool) : Wertung :=
  if ordnungSiehtPflicht && !erfuellt then .ja else .offen

/-! ## Abfuhr (§ 91 Abs 5 und 6) -/

/-- Wer einbehält und abführt. -/
inductive Einbehalt where
  /-- Sozialversicherungsträger oder Krankenfürsorgeanstalt bei der Honorarabrechnung. -/
  | versicherung
  /-- Dienstgeber bei ausschließlich Angestellten. -/
  | dienstgeber
  /-- Niemand; der Arzt zahlt selbst. -/
  | keiner
  deriving DecidableEq, Repr

/-- @key 10011138/p91/abs5/satz1, 10011138/p91/abs6/satz1
    § 91 Abs 5 und 6: Bei ausschließlich Angestellten behält der Dienstgeber ein; sonst bei Vertragsärzten der Träger, wenn die Umlagenordnung es vorsieht. -/
def wer (ausschliesslichImDienstverhaeltnis vertragsarzt ordnungSiehtEinbehalt : Bool) : Einbehalt :=
  if ausschliesslichImDienstverhaeltnis then .dienstgeber
  else if vertragsarzt && ordnungSiehtEinbehalt then .versicherung
  else .keiner

/-- Bis zum 15. Tag nach der Fälligkeit der Honorarzahlung (Träger). -/
def abfuhrTraegerRechtzeitig (faelligkeit abgefuehrt : Datum) : Wertung :=
  if Datum.lt abgefuehrt faelligkeit then .offen
  else rechtzeitigMitOderOhneVerschiebung (faelligkeit.plusTage 15) abgefuehrt

/-- Bis zum 15. Tag nach Ablauf des Kalendermonats (Dienstgeber). -/
def abfuhrDienstgeberRechtzeitig (jahr monat : Nat) (abgefuehrt : Datum) : Wertung :=
  let m := if monat = 12 then (jahr + 1, 1) else (jahr, monat + 1)
  rechtzeitigMitOderOhneVerschiebung ⟨m.1, m.2, 15⟩ abgefuehrt

/-! ## Entscheidung, Rückstände (§§ 91 Abs 7 und 8, 93) -/

/-- Welche Umlage. -/
inductive Umlageart where
  /-- Kammerumlage. -/
  | kammerumlage
  /-- Kurienumlage. -/
  | kurienumlage
  deriving DecidableEq, Repr

/-- Wer entscheidet. -/
inductive Entscheider where
  /-- Der Präsident. -/
  | praesident
  /-- Der Kurienobmann. -/
  | kurienobmann
  deriving DecidableEq, Repr

/-- @key 10011138/p91/abs7, 10011138/p91/abs8
    § 91 Abs 7 und 8: Über die Kammerumlage entscheidet der Präsident, über die Kurienumlage der Kurienobmann. -/
def entscheidet : Umlageart → Entscheider
  | .kammerumlage => .praesident
  | .kurienumlage => .kurienobmann

/-- @key 10011138/p93/abs1/satz1
    § 93 Abs 1: Rückständige Umlagen können nach dem Verwaltungsvollstreckungsgesetz 1991 eingebracht werden. -/
def vvgEinbringbar (rueckstand : Bool) : Wertung := if rueckstand then .ja else .nein

/-- @key 10011138/p93/abs1/satz2
    § 93 Abs 1: Verzugszinsen für Kammerumlagen nur, wenn die Umlagenordnung sie vorsieht, höchstens 8 vH im Jahr. `satz` ist der in Hundertsteln Prozent angesetzte Zins; `anwendbar`: die Ordnung sieht Zinsen vor. -/
def zinssatzZulaessig (ordnungSiehtZinsen : Bool) (satz : Nat) : Bool := ordnungSiehtZinsen && satz ≤ 800

/-- Höchste Zinsen auf einen Rückstand nach Tagen (8 vH, einfach). -/
def hoechstzinsen (ordnungSiehtZinsen : Bool) (rueckstand tage : Nat) : Nat :=
  if ordnungSiehtZinsen then rueckstand * 8 * tage / (100 * 365) else 0

/-- @key 10011138/p93/abs2
    § 93 Abs 2: Die Umlagenordnung kann bestimmen, dass fällige Umlagen von Leistungen abgezogen werden, auch wenn die Leistung jemand anderem zusteht. -/
def abzugZulaessig (ordnungSiehtAbzug faellig : Bool) : Bool := ordnungSiehtAbzug && faellig

/-! ## Schlichtung vor Klage (§ 94) -/

/-- Woraus sich eine Streitigkeit ergibt. -/
inductive Gegenstand where
  /-- Bei Ausübung des ärztlichen Berufes. -/
  | berufsausuebung
  /-- Abschluss eines Kaufvertrags über eine Ordination (RS0134527: keine Berufsausübung). -/
  | ordinationskauf
  /-- Anderes, etwa Privates. -/
  | sonstiges
  /-- Ob bei der Berufsausübung, ist zu beurteilen. -/
  | unklar
  deriving DecidableEq, Repr

/-- Eine Streitigkeit. -/
structure Streit where
  /-- Beide Streitteile sind Kammerangehörige. -/
  zwischenKammerangehoerigen : Bool
  /-- Woraus sich der Streit ergibt. -/
  gegenstand : Gegenstand
  /-- Im Rahmen der Tätigkeit in der Standesvertretung. -/
  inStandesvertretung : Bool
  /-- Eine Seite übt den Beruf im Dienstverhältnis zu einer Gebietskörperschaft oder Körperschaft öffentlichen Rechts aus. -/
  oeffentlicherDienst : Bool
  /-- Die Streitigkeit betrifft das Dienstverhältnis oder die Dienststellung. -/
  betrifftDienst : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p94/abs1/satz1, 10011138/p94/abs1/satz2
    § 94 Abs 1: Vor Zivilklage oder Privatanklage sind Streitigkeiten zwischen Kammerangehörigen aus der Berufsausübung oder der Standesvertretung dem Schlichtungsausschuss vorzulegen; für Ärzte im Dienst einer Körperschaft nur, soweit es nicht um Dienstverhältnis oder Dienststellung geht. -/
def schlichtungPflicht (s : Streit) : Wertung :=
  if !s.zwischenKammerangehoerigen then .nein
  else if s.oeffentlicherDienst && s.betrifftDienst then .nein
  else if s.inStandesvertretung then .ja
  else match s.gegenstand with
    | .berufsausuebung => .ja
    | .ordinationskauf => .nein
    | .sonstiges => .nein
    | .unklar => .offen

/-- @key 10011138/p94/abs2
    § 94 Abs 2: Gehören die Streitteile verschiedenen Kammern an, ist die zuerst angerufene zuständig. -/
def zustaendigeKammer (verschiedeneKammern : Bool) (zuerstAngerufen : Nat) (eigene : Nat) : Nat :=
  if verschiedeneKammern then zuerstAngerufen else eigene

/-- Ende der drei Monate ab Anrufung. -/
def dreiMonateEnde (anrufung : Datum) : Datum := Datum.plusMonate anrufung 3

/-- Ob die Schlichtung abgewartet ist: Die Befassung hat drei Monate gedauert oder ist vorher beendet. `beendet`: Tag, an dem das Verfahren endete. Am Endtag selbst ist die Frist noch nicht verstrichen. -/
def schlichtungAbgewartet (anrufung : Option Datum) (beendet : Option Datum) (heute : Datum) : Wertung :=
  match anrufung with
  | none => .nein
  | some a =>
    if Datum.lt heute a then .nein
    else match beendet with
      | some b => if Datum.le b heute then .ja else .ofBool (Datum.lt (dreiMonateEnde a) heute)
      | none => .ofBool (Datum.lt (dreiMonateEnde a) heute)

/-- @key 10011138/p94/abs4
    § 94 Abs 4: Muss geschlichtet werden, ist die Klage oder Privatanklage erst nach der Schlichtung zulässig. Ohne Schlichtungspflicht steht § 94 der Klage nicht entgegen; ist die Pflicht unklar, ist vorher offen. -/
def klageEinbringbar (s : Streit) (anrufung : Option Datum) (beendet : Option Datum) (heute : Datum) : Wertung :=
  (schlichtungPflicht s).nicht.oder (schlichtungAbgewartet anrufung beendet heute)

/-- @key 10011138/p94/abs3
    § 94 Abs 3: Die Zeit der Befassung wird in Verjährung und andere Klagefristen nicht eingerechnet, höchstens drei Monate. Ergebnis: der letzte Tag dieser Zeit. -/
def nichtEingerechnetBis (anrufung : Datum) (beendet : Option Datum) : Datum :=
  match beendet with
  | some b => if Datum.lt b (dreiMonateEnde anrufung) then b else dreiMonateEnde anrufung
  | none => dreiMonateEnde anrufung

/-! ## Ordnungsstrafen (§ 95) -/

/-- Anlass einer Ordnungsstrafe. -/
inductive Anlass where
  /-- Vernachlässigung der Pflichten nach § 69. -/
  | pflichten (disziplinarVorzugehen : Bool)
  /-- Nichterscheinen trotz Vorladung, auch im Schlichtungsverfahren. -/
  | nichterscheinen
  /-- Störung der Ordnung in der Kammer. -/
  | stoerung
  deriving DecidableEq, Repr

/-- @key 10011138/p95/abs1
    § 95 Abs 1: Der Kammervorstand kann Ordnungsstrafen bis 1 450 Euro verhängen (Betrag in Cent). -/
def hoechststrafe (anlass : Anlass) : Nat :=
  match anlass with
  | .pflichten true => 0
  | _ => 145000

/-- @key 10011138/p95/abs2
    § 95 Abs 2: Vorher Gelegenheit zur Rechtfertigung, außer bei Störung der Ordnung. -/
def verhaengungZulaessig (anlass : Anlass) (betrag : Nat) (rechtfertigungsGelegenheit : Bool) : Bool :=
  betrag ≤ hoechststrafe anlass && 0 < betrag && (anlass == .stoerung || rechtfertigungsGelegenheit)

/-! ## Sätze und Beispiele -/

/-- Bis 3 vH ist die Umlage im Rahmen, darüber ohne Mindestsatz nicht. -/
theorem aerzteg_kammerumlage_hoechstens_drei_prozent :
    umlageImRahmen 3000 100000 100000 0 = .ja ∧ umlageImRahmen 3001 100000 100000 0 = .nein ∧
    umlageImRahmen 3001 100000 100000 4000 = .offen ∧ umlageImRahmen 2000 100000 50000 0 = .offen := by decide

/-- Zwei Ärzte streiten aus der Berufsausübung. -/
def berufsstreit : Streit := ⟨true, .berufsausuebung, false, false, false⟩

/-- Muss geschlichtet werden, gibt es ohne Anrufung keine Klage; sonst erst nach drei Monaten oder nach dem Ende des Verfahrens. -/
theorem aerzteg_klage_erst_nach_drei_monaten :
    klageEinbringbar berufsstreit (some ⟨2027, 1, 11⟩) none ⟨2027, 4, 11⟩ = .nein ∧
    klageEinbringbar berufsstreit (some ⟨2027, 1, 11⟩) none ⟨2027, 4, 12⟩ = .ja ∧
    klageEinbringbar berufsstreit (some ⟨2027, 1, 11⟩) (some ⟨2027, 2, 1⟩) ⟨2027, 2, 1⟩ = .ja ∧
    klageEinbringbar berufsstreit none none ⟨2027, 5, 1⟩ = .nein := by decide +kernel

/-- Die Ordnungsstrafe ist höchstens 1 450 Euro und braucht vorher Gehör, außer bei Störung. -/
theorem aerzteg_ordnungsstrafe_hoechstens_1450 :
    verhaengungZulaessig .nichterscheinen 145000 true = true ∧ verhaengungZulaessig .nichterscheinen 145001 true = false ∧
    verhaengungZulaessig .nichterscheinen 100 false = false ∧ verhaengungZulaessig .stoerung 100 false = true ∧
    verhaengungZulaessig (.pflichten true) 100 true = false ∧ verhaengungZulaessig (.pflichten false) 100 true = true := by decide

/-- Beim Ordinationsverkauf zwischen Ärzten muss nicht geschlichtet werden (RS0134527). -/
theorem aerzteg_ordinationsverkauf_keine_schlichtung :
    schlichtungPflicht ⟨true, .ordinationskauf, false, false, false⟩ = .nein := by decide

example : kammerumlagePflichtig true false = true ∧ kammerumlagePflichtig false true = true ∧ kammerumlagePflichtig false false = false ∧ kurienumlagePflichtig true true = true ∧
    kurienumlagePflichtig true false = false ∧ kurienumlagePflichtig false true = false := by decide
example : hoechstgrenze 100000 = 3000 ∧ hoechstgrenze 3333 = 99 := by decide
example : mahnspesenZulaessig true true .ja = .ja ∧ mahnspesenZulaessig false true .ja = .nein ∧ mahnspesenZulaessig true false .ja = .nein ∧
    mahnspesenZulaessig true true .nein = .nein ∧ mahnspesenZulaessig true true .offen = .offen := by decide
example : saeumniszuschlagHoechstens true false true 100000 = 10000 ∧ saeumniszuschlagHoechstens true true true 100000 = 0 ∧
    saeumniszuschlagHoechstens false false true 100000 = 0 ∧ saeumniszuschlagHoechstens true false false 100000 = 0 := by decide
example : schaetzung true false = .ja ∧ schaetzung true true = .offen ∧ schaetzung false false = .offen := by decide
example : wer true false false = .dienstgeber ∧ wer false true true = .versicherung ∧ wer false true false = .keiner ∧
    wer false false true = .keiner := by decide
example : abfuhrTraegerRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = .ja ∧ abfuhrTraegerRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 27⟩ = .nein ∧
    abfuhrTraegerRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ = .offen := by decide +kernel
example : abfuhrDienstgeberRechtzeitig 2027 1 ⟨2027, 2, 15⟩ = .ja ∧ abfuhrDienstgeberRechtzeitig 2027 1 ⟨2027, 2, 16⟩ = .nein ∧
    abfuhrDienstgeberRechtzeitig 2027 12 ⟨2028, 1, 17⟩ = .offen := by decide +kernel
example : entscheidet .kammerumlage = .praesident ∧ entscheidet .kurienumlage = .kurienobmann := by decide
example : vvgEinbringbar true = .ja ∧ vvgEinbringbar false = .nein ∧ zinssatzZulaessig true 800 = true ∧ zinssatzZulaessig true 801 = false ∧
    zinssatzZulaessig false 100 = false ∧ hoechstzinsen true 36500 365 = 2920 ∧ hoechstzinsen false 36500 365 = 0 ∧
    abzugZulaessig true true = true ∧ abzugZulaessig true false = false ∧ abzugZulaessig false true = false := by decide
example : schlichtungPflicht ⟨false, .berufsausuebung, true, false, false⟩ = .nein ∧ schlichtungPflicht ⟨true, .berufsausuebung, false, true, true⟩ = .nein ∧
    schlichtungPflicht ⟨true, .berufsausuebung, false, true, false⟩ = .ja ∧ schlichtungPflicht ⟨true, .sonstiges, true, false, false⟩ = .ja ∧
    schlichtungPflicht ⟨true, .unklar, false, false, true⟩ = .offen ∧ schlichtungPflicht ⟨true, .sonstiges, false, false, false⟩ = .nein := by decide
example : klageEinbringbar ⟨true, .ordinationskauf, false, false, false⟩ none none ⟨2027, 2, 1⟩ = .ja ∧
    klageEinbringbar ⟨true, .berufsausuebung, false, true, true⟩ none none ⟨2027, 2, 1⟩ = .ja ∧
    klageEinbringbar ⟨true, .unklar, false, false, false⟩ none none ⟨2027, 2, 1⟩ = .offen ∧
    klageEinbringbar ⟨true, .unklar, false, false, false⟩ (some ⟨2027, 1, 11⟩) none ⟨2027, 4, 12⟩ = .ja := by decide +kernel
example : zustaendigeKammer true 1 2 = 1 ∧ zustaendigeKammer false 1 2 = 2 := by decide
example : klageEinbringbar berufsstreit (some ⟨2027, 1, 11⟩) (some ⟨2027, 3, 1⟩) ⟨2027, 2, 1⟩ = .nein ∧
    klageEinbringbar berufsstreit (some ⟨2027, 1, 11⟩) (some ⟨2027, 6, 1⟩) ⟨2027, 4, 12⟩ = .ja ∧
    klageEinbringbar berufsstreit (some ⟨2027, 1, 11⟩) none ⟨2027, 1, 10⟩ = .nein := by decide +kernel
example : nichtEingerechnetBis ⟨2027, 1, 11⟩ none = ⟨2027, 4, 11⟩ ∧ nichtEingerechnetBis ⟨2027, 1, 11⟩ (some ⟨2027, 2, 1⟩) = ⟨2027, 2, 1⟩ ∧
    nichtEingerechnetBis ⟨2027, 1, 11⟩ (some ⟨2027, 5, 1⟩) = ⟨2027, 4, 11⟩ := by decide +kernel
example : hoechststrafe .stoerung = 145000 ∧ hoechststrafe (.pflichten true) = 0 := by decide

-- Grenzfälle
example : umlageImRahmen 4000 100000 100000 4000 = .offen ∧ verhaengungZulaessig .stoerung 1 false = true ∧
    verhaengungZulaessig .stoerung 0 false = false := by decide
example : abfuhrTraegerRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .ja ∧ abfuhrDienstgeberRechtzeitig 2027 11 ⟨2027, 12, 16⟩ = .nein ∧
    abfuhrDienstgeberRechtzeitig 2027 12 ⟨2028, 1, 14⟩ = .ja ∧ abfuhrDienstgeberRechtzeitig 2027 12 ⟨2028, 1, 18⟩ = .nein := by decide +kernel
example : klageEinbringbar berufsstreit (some ⟨2027, 1, 11⟩) (some ⟨2027, 1, 11⟩) ⟨2027, 1, 11⟩ = .ja ∧
    klageEinbringbar berufsstreit (some ⟨2027, 1, 11⟩) (some ⟨2027, 6, 1⟩) ⟨2027, 4, 11⟩ = .nein := by decide +kernel

end AustrianLawLean.AerzteG.Kammerumlage
