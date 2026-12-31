import AustrianLawLean.ASVG.FreiwilligeVersicherung16
import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ersatzzeiten 1956 bis 2004 (§§ 227 bis 229b ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 227 (`NOR40124981`), § 227a
(`NOR40264353`), § 228 (`NOR40066986`), § 228a (`NOR40049409`), § 229 (`NOR12093728`), § 229a (`NOR12093729`), § 229b
(`NOR12115894`).
Ergänzend gelesen: § 227a in der Fassung vom 1. Dezember 2016 (`NOR40192729`, historisch, zu Abs 6) und § 698 Abs 1 (`NOR40182331`).

Zitate:
* **§ 227 Abs 1 Z 1 ASVG:** „und zwar jedes volle Schuljahr, angefangen von demjenigen, das im Kalenderjahr der Vollendung des
  15. Lebensjahres begonnen hat, mit zwölf Monaten, jedes Studiensemester mit sechs Monaten, und die Ausbildungszeit,
  zurückgerechnet vom letzten Ausbildungsmonat.“
* **§ 227 Abs 2 ASVG:** „Die in Abs. 1 Z 1 angeführten Zeiten sind nicht zu berücksichtigen:“ „für die Anspruchsvoraussetzungen
  und für die Bemessung der Leistungen aus den Versicherungsfällen des Alters und der geminderten Arbeitsfähigkeit;“ „für die
  Bemessung der Leistungen aus dem Versicherungsfall des Todes.“ „Sie können jedoch nach Maßgabe der folgenden Bestimmungen
  durch Beitragsentrichtung ganz oder teilweise anspruchs- bzw. leistungswirksam werden.“
* **§ 227 Abs 3 Satz 1 ASVG:** „Für jeden Ersatzmonat nach Abs. 1 Z 1, der anspruchs- bzw. leistungswirksam werden soll, ist ein
  Beitrag in der Höhe von 22,8 vH zu entrichten.“
* **§ 227a Abs 1 ASVG:** „die Zeit dieser Erziehung im Inland im Ausmaß von höchstens 48 Kalendermonaten, gezählt ab der Geburt
  des Kindes. Im Fall einer Mehrlingsgeburt verlängert sich diese Frist auf 60 Kalendermonate.“
* **§ 227a Abs 3 ASVG:** „so erstreckt sich diese nur bis zu dieser neuerlichen Geburt (Annahme an Kindes Statt, Übernahme der
  unentgeltlichen Pflege des Kindes); endet die Erziehung des weiteren Kindes (Abs. 1) vor Ablauf dieser 48-Kalendermonate-Frist
  (60-Kalendermonate-Frist), sind die folgenden Kalendermonate bis zum Ablauf wieder zu zählen.“
* **§ 227a Abs 5 Schlussteil Satz 2 ASVG:** „Hinsichtlich der in Z 2 genannten Personen kann der Elternteil, der im
  maßgeblichen Zeitraum der Pflichtversicherung in der Pensionsversicherung unterlegen ist, diese Vermutung widerlegen.“
* **§ 227a Abs 6 ASVG:** „Waren beide Elternteile in der Pensionsversicherung pflichtversichert oder lag bei keinem der
  Elternteile eine Pflichtversicherung in der Pensionsversicherung bzw. ein Kinderbetreuungsgeldbezug oder Karenzgeldbezug vor
  oder bezogen beide Elternteile Kinderbetreuungsgeld oder Karenzgeld (Karenzgeld bei Teilzeitbeschäftigung), besteht die
  Vermutung, daß die weibliche Versicherte das Kind tatsächlich und überwiegend erzogen hat.“ „Diese Vermutung kann widerlegt
  werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §227‘: 26 Treffer, ‚ASVG §227a‘: 11 Treffer, je zehn gelesen). VwGH und VfGH
nicht abgefragt.
* **OGH RS0130112** (`ECLI:AT:OGH0002:2015:RS0130112`): »Für Personen, die ab 1.1.1955 geboren wurden, sind Versicherungsmonate,
  die vor dem 1.1.2005 gelegen sind, als Beitrags- oder Ersatzmonate zu qualifizieren; Versicherungsmonate, die ab 1.1.2005
  liegen, stellen immer Beitragszeiten dar.«
* **OGH RS0110724** (`ECLI:AT:OGH0002:1998:RS0110724`): Schulzeiten ohne Beiträge zählen nicht für die Bemessung der vorzeitigen
  Alterspension.
* **OGH RS0130605** (`ECLI:AT:OGH0002:2016:RS0130605`): »Es sind nur ganze Schuljahre anzurechnen und es sind höchstens drei
  Schuljahre anzurechnen.« (höhere Schule).
* **OGH RS0127736** (`ECLI:AT:OGH0002:2012:RS0127736`): »Eine Maturaschule ist keine höhere Schule iSd § 227 Abs 1 Z 1 erster
  Satz ASVG.«
* **OGH RS0116272** (`ECLI:AT:OGH0002:2002:RS0116272`): »Kindererziehungsmonate werden somit in den jeweiligen Zeiträumen von dem
  Elternteil erworben, der das Kind tatsächlich und überwiegend erzogen hat.«
* **OGH RS0112984** (`ECLI:AT:OGH0002:1999:RS0112984`): Zeiten der Erziehung eines Wahlkindes zählen erst ab der Adoption, auch
  wenn das Kind schon davor in Pflege war.
* **OGH RS0130846** (`ECLI:AT:OGH0002:2016:RS0130846`): Die Beschränkung auf Erziehung im Inland kann nicht verhindern, dass
  Unionsrecht in bestimmten Fällen Zeiten in anderen Mitgliedstaaten berücksichtigen lässt.

## Spannungen

**Konkurrierende Vermutungen.** Z 1 spricht für den Elternteil, der Kinderbetreuungsgeld bezogen hat, Z 2 für den nicht
pensionsversicherten, wenn der andere versichert war. Treffen sie verschiedene Elternteile (etwa der versicherte Vater bezog das
Geld), sagt der Text keinen Vorrang, und das Modell ordnet nicht zu (`asvg_vermutung_widerspruch`).

## Annahmen

* § 227: Fassung ab 1. Jänner 2011, § 227a ab 20. Juli 2024; für einen früheren Stichtag `offen` bzw. `none`.
* Die Schulausbildung zählt nur, soweit sie in der anerkannten Art im normalen Ausbildungsgang besucht wurde (Eingabe).
* Die Eltern sind eine weibliche Versicherte und ein männlicher Versicherter; für andere Elternpaare gibt Abs 6 keine Regel.
* Die Monate der Kindererziehung zählen ab der Geburt; welcher Kalendermonat der erste Versicherungsmonat ist, rechnet
  § 231 Z 3 (`ASVG.VersicherungsmonatPension231`).
* Auslandsbezug: Unionsrecht und Abkommen können weitere Zeiten berücksichtigen lassen; das Modell rechnet sie nicht.

## Nicht modelliert

@nicht-modelliert p227/abs1/z2: Kriegsgefangenschaft, Internierung und Heimkehr des zweiten Weltkriegs (alte Zeiten)
@nicht-modelliert p227/abs1/z9: Ordensangehörige in Dienstverhältnissen vor 1973 (alte Zeiten)
@nicht-modelliert p227/abs1/z11: unentgeltliche Ausbildung Beschädigter vor 1973 (alte Zeiten)
@nicht-modelliert p227/abs4/s1: Wirksamwerden mit dem Einlangen; einzelne Zahlungen rechnet das Modell nicht
@nicht-modelliert p227a/abs6/satz3: Anmerkung über den aufgehobenen Abs 7
@nicht-modelliert p227/abs5/satz2: Anmerkung über den aufgehobenen Abs 6
@nicht-modelliert p227a/abs4/satz2: Verweis auf Abs 5 und 6
@nicht-modelliert p227a/abs8: Beitrag aus dem Ausgleichsfonds für Familienbeihilfen (Finanzierung)
@nicht-modelliert p228/abs1: Ersatzzeiten vor 1956 (alte Zeiten, Katalog-Regel)
@nicht-modelliert p228/abs2: Kriegsgefangenschaft, Internierung und Staatsbürgerschaft 1938 (alte Zeiten, Katalog-Regel)
@nicht-modelliert p228a/abs2: Kindererziehung vor 1956, weiteres Kind (alte Zeiten, Katalog-Regel)
@nicht-modelliert p228a/abs3: Kindererziehung vor 1956, welcher Elternteil (alte Zeiten, Katalog-Regel)
@nicht-modelliert p228a/abs1: Kindererziehung vor 1956 (alte Zeiten, Katalog-Regel)
@nicht-modelliert p229/abs1: Ersatzzeiten aus Dienstverhältnissen vor 1956 (alte Zeiten, Katalog-Regel)
@nicht-modelliert p229/abs2: Zählung der alten Dienstzeiten für die Wartezeit (vor 1956, Katalog-Regel)
@nicht-modelliert p229/abs3: Bemessung bei Dienstzeiten vor 1939 (alte Zeiten, Katalog-Regel)
@nicht-modelliert p229/abs4: Ausdehnung von Abs 3 (alte Zeiten, Katalog-Regel)
@nicht-modelliert p229/abs5: Ausdehnung von Abs 3 (alte Zeiten, Katalog-Regel)
@nicht-modelliert p229a/abs2: Kürzung bei öffentlich-rechtlichem Ruhegenuss (alte Zeiten)
@nicht-modelliert p229a/abs3: Ausnahme für §§ 308 und 529 (alte Zeiten)
@nicht-modelliert p229a/abs1: Ersatzzeiten vor 1956 bei Selbständigen (alte Zeiten)
@nicht-modelliert p229b/t1: Sonderregel für alte Zeiten

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 227, 227a ASVG (Ersatzzeiten, Kindererziehung), OGH RS0130112, RS0130605, RS0116272 | `asvg_studium_ohne_nachkauf`, `asvg_kindererziehung_48_60`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Ersatzzeiten227

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.ASVG.FreiwilligeVersicherung16 (Bildung hoechstMonate)

/-- Ab diesem Tag gilt die gelesene Fassung des § 227. -/
def fassung227Ab : Datum := ⟨2011, 1, 1⟩
/-- Ab diesem Tag gilt die gelesene Fassung des § 227a. -/
def fassung227aAb : Datum := ⟨2024, 7, 20⟩

/-- § 227 Abs 1 Einleitung: der Zeitraum, aus dem Ersatzzeiten stammen. -/
def imErsatzzeitraum (zeit : Datum) : Bool := (⟨1956, 1, 1⟩ : Datum).le zeit && zeit.lt ⟨2005, 1, 1⟩

/-! ## § 227 Abs 1 Z 1: Schul-, Studien- und Ausbildungszeiten -/

/-- § 227 Abs 1 Z 1: Zählt das Schuljahr? Es muss im Kalenderjahr der Vollendung des 15. Lebensjahres oder später begonnen haben.

    @key p227/abs1/z1 -/
def schuljahrZaehlt (beginnjahr geburtsjahr : Nat) : Bool := decide (geburtsjahr + 15 ≤ beginnjahr)

/-- § 227 Abs 1 Z 1: Ersatzmonate aus der Ausbildung. `einheiten` sind volle Schuljahre (Schulen, Dentisten), Studiensemester
(Hochschule) oder Ausbildungsmonate (vorgeschriebene Berufsausbildung). Höchstmaße wie in § 18 Abs 3.

    @key p227/abs1/z1 -/
def ausbildungsMonate : Bildung → Nat → Nat
  | .dentisten, jahre => min (12 * jahre) (hoechstMonate .dentisten)
  | .mittlereSchule, jahre => min (12 * jahre) (hoechstMonate .mittlereSchule)
  | .hoehereSchuleOderAkademie, jahre => min (12 * jahre) (hoechstMonate .hoehereSchuleOderAkademie)
  | .hochschule, semester => min (6 * semester) (hoechstMonate .hochschule)
  | .vorgeschriebeneAusbildung, monate => min monate (hoechstMonate .vorgeschriebeneAusbildung)

/-- Versicherungsfall, für den die Leistung berechnet wird. -/
inductive Leistungsfall where
  | alterOderMinderung
  | tod
  deriving DecidableEq

/-- Ob die Zeit für die Anspruchsvoraussetzungen oder die Höhe zählen soll. -/
inductive Zweck where
  | anspruch
  | bemessung
  deriving DecidableEq

/-- § 227 Abs 2 und 5: Sind Schul- und Studienzeiten wirksam? Nach Beitragsentrichtung immer; ohne Beiträge nur für die
Anspruchsvoraussetzungen beim Tod und bei besonderem Pensionsbeitrag mit Überweisungsbetrag (Abs 5 Satz 1).

    @key p227/abs2
    @key p227/abs5/satz1 -/
def ausbildungWirksam (fall : Leistungsfall) (zweck : Zweck) (beitraegeEntrichtet pensionsbeitragMitUeberweisung : Bool) : Bool :=
  beitraegeEntrichtet || pensionsbeitragMitUeberweisung || (fall == .tod && zweck == .anspruch)

/-- § 227 Abs 3 Satz 3: Ist das 40. Lebensjahr am Tag der Beitragsentrichtung vollendet? -/
def vollendet40 (geburt tag : Datum) : Bool := Datum.vollendetAmAnfang geburt tag 40

/-- § 227 Abs 3 Satz 2: Beitragsgrundlage ist das Dreißigfache der täglichen Höchstbeitragsgrundlage. Satz 1: 22,8 vH.
Satz 3: nach Vollendung des 40. Lebensjahres mal einem Faktor der Verordnung (in Tausendsteln); ohne ihn `none`.

    @key p227/abs3/satz1
    @key p227/abs3/satz2
    @key p227/abs3/satz3 -/
def nachkaufBeitragJeMonat (hoechstbeitragsgrundlageTagCent : Nat) (nachVollendung40 : Bool) (faktorTausendstel : Option Nat) :
    Option Rat :=
  let beitrag : Rat := (30 * hoechstbeitragsgrundlageTagCent : Nat) * 228 / 1000
  if nachVollendung40 then faktorTausendstel.map fun f => beitrag * (f : Rat) / 1000 else some beitrag

/-- § 227 Abs 4 Satz 1 und 2: Antrag auf Beitragsentrichtung. Bis zum Stichtag, wenn beim Träger ein Versicherungsmonat besteht.
Später nur, soweit die Berechtigung in einem vor dem Stichtag eingeleiteten Verfahren festgestellt wird.

    @key p227/abs4/satz1
    @key p227/abs4/satz2 -/
def nachkaufMoeglich (antrag stichtag : Datum) (versicherungsmonateBeimTraeger : Nat) (vorDemStichtagEingeleitet : Bool) : Wertung :=
  if versicherungsmonateBeimTraeger = 0 then nein
  else if antrag.le stichtag then ja
  else if vorDemStichtagEingeleitet then offen
  else nein

/-- § 227 Abs 4 Satz 3: Teilbeträge höchstens das Dreifache der Ersatzmonate; darunter entscheidet der Träger unter
Berücksichtigung der Verhältnisse.

    @key p227/abs4/satz3 -/
def teilbetraegeZulaessig (teilbetraege ersatzmonate : Nat) : Wertung := if 3 * ersatzmonate < teilbetraege then nein else offen

/-- § 227 Abs 4 Satz 4: Ist der Beitrag neu festzusetzen? Teilzahlung ohne triftigen Grund unterbrochen, oder (ohne Teilbeträge)
der Gesamtbetrag nicht binnen drei Monaten ab der schriftlichen Verständigung gezahlt. `zahlung`: `none`, noch nicht gezahlt;
dann entscheidet `heute`.

    @key p227/abs4/z1
    @key p227/abs4/z2
    @key p227/abs4/satz4 -/
def neuFestsetzung (k : Fristkalender) (teilbetraegeVereinbart : Bool) (unterbrochenOhneGrund : Wertung)
    (verstaendigung : Datum) (zahlung : Option Datum) (heute : Datum) : Wertung :=
  if teilbetraegeVereinbart then unterbrochenOhneGrund
  else
    let ende := verstaendigung.plusMonate 3
    match zahlung with
    | some z => nicht (inFristVerschiebungOffen k ende z)
    | none => nicht (inFristVerschiebungOffen k ende heute)

/-! ## § 227 Abs 1 Z 3 bis 10: Ersatzzeiten nach Art -/

/-- Die übrigen Ersatzzeiten des § 227 Abs 1 (Z 3, 5, 6, 7, 8, 10). -/
inductive Art where
  /-- Z 3: Wochengeld bezogen oder Anspruch ruhte. -/
  | wochengeld
  /-- Z 5: Geldleistung bei Arbeitslosigkeit (Arbeitslosengeld, Überbrückungshilfe, Sonderunterstützung) rechtmäßig bezogen, nur
  nach dem 31. Dezember 1970. -/
  | arbeitslosengeld (rechtmaessig : Bool)
  /-- Z 5: Anspruch auf Arbeitslosengeld ruhte ausschließlich nach § 16 Abs 1 lit l AlVG. -/
  | arbeitslosengeldRuht16l
  /-- Z 5: Weiterbildungsgeld nach Vollendung des 45. Lebensjahres. -/
  | weiterbildungsgeld (rechtmaessig nachVollendung45 : Bool)
  /-- Z 5: vom Bezug der Notstandshilfe nach § 34 AlVG ausgeschlossen. -/
  | notstandshilfeAusschluss34
  /-- Z 5: Beihilfe zur Deckung des Lebensunterhaltes nach § 35 AMSG, nur nach dem 31. Dezember 2003. -/
  | beihilfe35AMSG
  /-- Z 6: Krankengeld, nur nach dem 31. Dezember 1970. -/
  | krankengeld
  /-- Z 7 und 8: Präsenz-, Ausbildungs-, Zivil- oder Auslandsdienst. -/
  | dienst
  /-- Z 10: Übergangsgeld aus der gesetzlichen Unfall- oder Pensionsversicherung. -/
  | uebergangsgeld
  deriving DecidableEq

/-- § 227 Abs 1: Ist die Zeit am Tag `zeit` eine Ersatzzeit dieser Art? Vor dem 1. 1. 1956 und ab dem 1. 1. 2005 nicht. Die
Frage wird für den Pensionsstichtag beantwortet; vor der gelesenen Fassung `offen`.

    @key p227/abs1/satz1
    @key p227/abs1/z3
    @key p227/abs1/z5
    @key p227/abs1/z6
    @key p227/abs1/z7
    @key p227/abs1/z8
    @key p227/abs1/z10 -/
def istErsatzzeit (stichtag zeit : Datum) (a : Art) : Wertung :=
  seit fassung227Ab stichtag (ofBool (imErsatzzeitraum zeit && (match a with
    | .wochengeld => true
    | .arbeitslosengeld recht => recht && (⟨1971, 1, 1⟩ : Datum).le zeit
    | .arbeitslosengeldRuht16l => true
    | .weiterbildungsgeld recht alt => recht && alt
    | .notstandshilfeAusschluss34 => true
    | .beihilfe35AMSG => (⟨2004, 1, 1⟩ : Datum).le zeit
    | .krankengeld => (⟨1971, 1, 1⟩ : Datum).le zeit
    | .dienst => true
    | .uebergangsgeld => true)))

/-- § 227 Abs 1 Z 7 und 8: Ein Auslandsdienst nach § 12b Zivildienstgesetz zählt höchstens 14 Monate.

    @key p227/abs1/z7
    @key p227/abs1/z8 -/
def auslandsdienstMonate (monate : Nat) : Nat := min monate 14

/-! ## § 227a: Kindererziehung -/

/-- § 227a Abs 2: das Kindschaftsverhältnis. -/
inductive Kindschaft where
  | eigenesKind
  | stiefkind
  | wahlkind
  /-- Z 6: Pflegekind; `uebernahme` ist der Tag, an dem die unentgeltliche Pflege übernommen wurde. -/
  | pflegekind (uebernahme : Datum)

/-- § 227a Abs 2: Zählt das Kind? Pflegekinder nur bei Übernahme nach dem 31. Dezember 1987.

    @key p227a/abs2/satz1
    @key p227a/abs2/z1
    @key p227a/abs2/z4
    @key p227a/abs2/z5
    @key p227a/abs2/z6 -/
def kindschaftZaehlt : Kindschaft → Bool
  | .eigenesKind => true
  | .stiefkind => true
  | .wahlkind => true
  | .pflegekind u => (⟨1988, 1, 1⟩ : Datum).le u

/-- § 227a Abs 1: höchstens 48 Kalendermonate, bei Mehrlingsgeburt 60.

    @key p227a/abs1/satz1
    @key p227a/abs1/satz2 -/
def hoechstErziehungsmonate (mehrling : Bool) : Nat := if mehrling then 60 else 48

/-- § 227a Abs 1 und 3: Erziehungsmonate für ein Kind. `dauer`: Monate ab Geburt, in denen die Person es tatsächlich und
überwiegend im Inland erzogen hat. `naechstes`: Alter des ersten Kindes in Monaten bei der Geburt (Annahme, Übernahme) des
nächsten Kindes und, falls dessen Erziehung geendet hat, dieses Alter beim Ende. Widerspricht das Ende dem Beginn, `none`.

    @key p227a/abs3 -/
def erziehungsMonate (mehrling : Bool) (dauer : Nat) (naechstes : Option (Nat × Option Nat)) : Option Nat :=
  let frist := hoechstErziehungsmonate mehrling
  match naechstes with
  | none => some (min dauer frist)
  | some (beginn, ende) =>
    if frist ≤ beginn then some (min dauer frist)
    else match ende with
      | none => some (min dauer beginn)
      | some e => if e < beginn then none else some (min dauer beginn + (min dauer frist - e))

/-- § 227a Abs 1: Gelten diese Monate als Ersatzzeit? Die Erziehung muss im Inland und vor 2005 liegen; das Ausland regelt der
Text nicht (Unionsrecht kann mehr verlangen, RS0130846).

    @key p227a/abs1/satz1 -/
def istErziehungsErsatzzeit (stichtag zeit : Datum) (imInland tatsaechlichUndUeberwiegend : Wertung) (k : Kindschaft) : Wertung :=
  seit fassung227aAb stichtag
    (und (ofBool (imErsatzzeitraum zeit && kindschaftZaehlt k))
      (und tatsaechlichUndUeberwiegend (if imInland = nein then offen else imInland)))

/-! ## § 227a Abs 4 bis 6: welcher Elternteil -/

/-- Die zwei Elternteile. -/
inductive Elternteil where
  | mutter
  | vater
  deriving DecidableEq

/-- Was ein Elternteil im maßgeblichen Zeitraum getan hat. -/
structure Elterndaten where
  /-- Kinderbetreuungsgeld, Karenzgeld, Sondernotstandshilfe oder Betriebshilfegesetz-Leistung bezogen. -/
  bezogGeld : Bool
  /-- in der Pensionsversicherung pflichtversichert. -/
  pflichtversichert : Bool

/-- Vermutung: wer, und ob sie widerlegbar ist. -/
structure Vermutung where
  elternteil : Elternteil
  widerlegbar : Bool
  deriving DecidableEq

/-- § 227a Abs 5 und 6: Wen vermutet das Gesetz? Z 1 (Bezug des Geldes) ist nicht widerlegbar, Z 2 und Abs 6 (Mutter) sind es
(Z 1 unwiderlegbar: OGH RS0116272 spricht von ‚unwiderlegbaren und widerlegbaren Zuordnungsvermutungen‘; der Gesetzestext nennt
das Widerlegen nur für Z 2 und Abs 6).
Zeigen Z 1 und Z 2 verschiedene Eltern, oder bezogen beide das Geld (Abs 6: Mutter) und Z 2 zeigt auf den Vater, ist nichts vermutet (`none`).

    @key p227a/abs5/satz1
    @key p227a/abs5/z1
    @key p227a/abs5/z2
    @key p227a/abs5/s1
    @key p227a/abs6/satz1 -/
def vermutung (mutter vater : Elterndaten) : Option Vermutung :=
  let z1 : Option Elternteil :=
    match mutter.bezogGeld, vater.bezogGeld with
    | true, false => some .mutter
    | false, true => some .vater
    | _, _ => none
  let z2 : Option Elternteil :=
    match mutter.pflichtversichert, vater.pflichtversichert with
    | true, false => some .vater
    | false, true => some .mutter
    | _, _ => none
  match z1, z2 with
  | some a, some b => if a = b then some ⟨a, false⟩ else none
  | some a, none => some ⟨a, false⟩
  | none, some b => if mutter.bezogGeld && vater.bezogGeld && b == .vater then none else some ⟨b, true⟩
  | none, none => some ⟨.mutter, true⟩

/-- § 227a Abs 6 nach dem Geburtstag des Kindes: Dass auch bei beiderseitigem Kinderbetreuungsgeld die Mutter vermutet wird, gilt nach
    § 698 Abs 1 erst für Geburten nach dem 28. Februar 2017. Davor nennt Abs 6 nur das Karenzgeld beider Eltern; bezogen beide
    nur Kinderbetreuungsgeld (`nurKbg`) und war keiner pensionsversichert, ist nichts vermutet. -/
def vermutungNachGeburt (geburt : Datum) (nurKbg : Bool) (mutter vater : Elterndaten) : Option Vermutung :=
  if geburt.lt ⟨2017, 3, 1⟩ && nurKbg && mutter.bezogGeld && vater.bezogGeld && !mutter.pflichtversichert &&
      !vater.pflichtversichert then none
  else vermutung mutter vater

/-- § 227a Abs 4 und 6: Wird dieser Elternteil für dieses Kind angerechnet? `widerlegt` sagt, ob die Vermutung widerlegt ist.

    @key p227a/abs4/satz1
    @key p227a/abs6/satz2 -/
def angerechnetFuer (v : Option Vermutung) (widerlegt : Wertung) (e : Elternteil) : Wertung :=
  match v with
  | none => offen
  | some v =>
    if v.widerlegbar then
      (if v.elternteil = e then nicht widerlegt else widerlegt)
    else ofBool (decide (v.elternteil = e))

/-! ## Sätze -/

/-- Schuljahr 2000 bei Geburt 1985 zählt, 1999 nicht; Höchstmaße: drei Schuljahre, zwölf Semester. -/
theorem asvg_ausbildungsmonate_hoechstens :
    schuljahrZaehlt 2000 1985 = true ∧ schuljahrZaehlt 1999 1985 = false ∧
    ausbildungsMonate .hoehereSchuleOderAkademie 3 = 36 ∧ ausbildungsMonate .hoehereSchuleOderAkademie 4 = 36 ∧
    ausbildungsMonate .hoehereSchuleOderAkademie 2 = 24 ∧ ausbildungsMonate .mittlereSchule 3 = 24 ∧
    ausbildungsMonate .hochschule 11 = 66 ∧ ausbildungsMonate .hochschule 13 = 72 ∧
    ausbildungsMonate .dentisten 2 = 12 ∧ ausbildungsMonate .vorgeschriebeneAusbildung 80 = 72 := by decide

/-- Studium ohne Beitragsentrichtung zählt für die Alterspension nicht, für die Anspruchsvoraussetzungen beim Tod schon. -/
theorem asvg_studium_ohne_nachkauf :
    ausbildungWirksam .alterOderMinderung .anspruch false false = false ∧
    ausbildungWirksam .alterOderMinderung .bemessung false false = false ∧
    ausbildungWirksam .tod .anspruch false false = true ∧
    ausbildungWirksam .tod .bemessung false false = false ∧
    ausbildungWirksam .alterOderMinderung .bemessung true false = true ∧
    ausbildungWirksam .alterOderMinderung .bemessung false true = true := by decide

/-- Bei 200 Euro täglicher Höchstbeitragsgrundlage: 22,8 % von 6 000 Euro sind 1 368 Euro; nach 40 mit Faktor. -/
theorem asvg_nachkauf_beitrag :
    nachkaufBeitragJeMonat 20000 false none = some 136800 ∧ nachkaufBeitragJeMonat 20000 true (some 1500) = some 205200 ∧
    nachkaufBeitragJeMonat 20000 true none = none := by decide +kernel

/-- Ab dem 40. Geburtstag gilt der Faktor. -/
theorem asvg_nachkauf_ab_40 :
    vollendet40 ⟨1987, 3, 10⟩ ⟨2027, 3, 9⟩ = false ∧ vollendet40 ⟨1987, 3, 10⟩ ⟨2027, 3, 10⟩ = true := by decide

/-- Antrag am Stichtag geht, danach nur offen bei früher eingeleitetem Verfahren; ohne Versicherungsmonat beim Träger nicht. -/
theorem asvg_nachkauf_bis_stichtag :
    nachkaufMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 5 false = ja ∧ nachkaufMoeglich ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ 5 false = nein ∧
    nachkaufMoeglich ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ 5 true = offen ∧ nachkaufMoeglich ⟨2027, 2, 2⟩ ⟨2027, 3, 1⟩ 0 false = nein := by
  decide

theorem asvg_teilbetraege_dreifach :
    teilbetraegeZulaessig 36 12 = offen ∧ teilbetraegeZulaessig 37 12 = nein := by decide

/-- Ohne Teilbeträge: Zahlung am letzten Tag der drei Monate genügt, am Tag danach ist neu festzusetzen. -/
theorem asvg_neu_festsetzung :
    neuFestsetzung (argKalender .offen) false nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 2⟩) ⟨2026, 7, 1⟩ = nein ∧
    neuFestsetzung (argKalender .offen) false nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 3⟩) ⟨2026, 7, 1⟩ = ja ∧
    neuFestsetzung (argKalender .offen) false nein ⟨2026, 3, 2⟩ none ⟨2026, 6, 3⟩ = ja ∧
    neuFestsetzung (argKalender .offen) false nein ⟨2026, 3, 2⟩ none ⟨2026, 6, 2⟩ = nein ∧
    neuFestsetzung (argKalender .offen) true ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 2⟩ = ja := by decide +kernel

/-- Endet die Frist an einem Samstag und ist noch nicht gezahlt, ist am Montag offen, ob neu festzusetzen ist. -/
theorem asvg_neu_festsetzung_verschiebung_offen :
    neuFestsetzung (argKalender .offen) false nein ⟨2026, 3, 6⟩ none ⟨2026, 6, 6⟩ = nein ∧
    neuFestsetzung (argKalender .offen) false nein ⟨2026, 3, 6⟩ none ⟨2026, 6, 8⟩ = offen ∧
    neuFestsetzung (argKalender .offen) false nein ⟨2026, 3, 6⟩ none ⟨2026, 6, 9⟩ = ja := by decide +kernel

/-- Krankengeld erst nach 1970, Ersatzzeiten nur bis 2004. -/
theorem asvg_ersatzzeit_grenzen :
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1970, 12, 31⟩ .krankengeld = nein ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1971, 1, 1⟩ .krankengeld = ja ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨2004, 12, 31⟩ .wochengeld = ja ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨2005, 1, 1⟩ .wochengeld = nein ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1955, 12, 31⟩ .dienst = nein ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1970, 12, 31⟩ (.arbeitslosengeld true) = nein ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1971, 1, 1⟩ (.arbeitslosengeld true) = ja ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1990, 1, 1⟩ (.arbeitslosengeld false) = nein ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1990, 1, 1⟩ (.weiterbildungsgeld true false) = nein ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1990, 1, 1⟩ (.weiterbildungsgeld true true) = ja ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨2003, 12, 31⟩ .beihilfe35AMSG = nein ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨2004, 1, 1⟩ .beihilfe35AMSG = ja ∧
    istErsatzzeit ⟨2010, 12, 31⟩ ⟨1990, 1, 1⟩ .uebergangsgeld = offen ∧ auslandsdienstMonate 20 = 14 ∧
    auslandsdienstMonate 13 = 13 := by decide

/-- Vier Jahre je Kind, bei Zwillingen fünf; nach der nächsten Geburt enden sie, außer das zweite Kind fällt wieder weg. -/
theorem asvg_kindererziehung_48_60 :
    erziehungsMonate false 70 none = some 48 ∧ erziehungsMonate true 70 none = some 60 ∧
    erziehungsMonate false 70 (some (24, none)) = some 24 ∧
    erziehungsMonate false 70 (some (48, none)) = some 48 ∧
    erziehungsMonate false 70 (some (24, some 36)) = some 36 ∧
    erziehungsMonate false 30 (some (24, some 36)) = some 24 ∧
    erziehungsMonate false 70 (some (24, some 23)) = none := by decide

/-- Pflegekind ab 1988; Ausland ist offen. -/
theorem asvg_erziehung_voraussetzungen :
    kindschaftZaehlt (.pflegekind ⟨1987, 12, 31⟩) = false ∧ kindschaftZaehlt (.pflegekind ⟨1988, 1, 1⟩) = true ∧
    istErziehungsErsatzzeit ⟨2027, 1, 1⟩ ⟨1995, 6, 1⟩ ja ja .stiefkind = ja ∧
    istErziehungsErsatzzeit ⟨2027, 1, 1⟩ ⟨1995, 6, 1⟩ nein ja .eigenesKind = offen ∧
    istErziehungsErsatzzeit ⟨2027, 1, 1⟩ ⟨1995, 6, 1⟩ ja nein .eigenesKind = nein ∧
    istErziehungsErsatzzeit ⟨2027, 1, 1⟩ ⟨2005, 1, 1⟩ ja ja .eigenesKind = nein := by decide

/-- Bezog nur der Vater das Kinderbetreuungsgeld, wird er vermutet (nicht widerlegbar); sind beide pflichtversichert, die Mutter,
widerlegbar; war nur eine Seite versichert, die andere. -/
theorem asvg_vermutung_wer :
    vermutung ⟨false, false⟩ ⟨true, false⟩ = some ⟨.vater, false⟩ ∧
    vermutung ⟨false, true⟩ ⟨false, true⟩ = some ⟨.mutter, true⟩ ∧
    vermutung ⟨false, false⟩ ⟨false, false⟩ = some ⟨.mutter, true⟩ ∧
    vermutung ⟨true, true⟩ ⟨true, true⟩ = some ⟨.mutter, true⟩ ∧
    vermutung ⟨false, true⟩ ⟨false, false⟩ = some ⟨.vater, true⟩ ∧
    angerechnetFuer (vermutung ⟨false, true⟩ ⟨false, true⟩) ja .vater = ja ∧
    angerechnetFuer (vermutung ⟨false, true⟩ ⟨false, true⟩) nein .vater = nein ∧
    angerechnetFuer (vermutung ⟨false, true⟩ ⟨false, true⟩) nein .mutter = ja ∧
    angerechnetFuer (vermutung ⟨false, false⟩ ⟨true, false⟩) ja .mutter = nein := by decide

/-- Bezog der versicherte Vater das Geld und war die Mutter nicht versichert, widersprechen Z 1 und Z 2: offen. -/
theorem asvg_vermutung_widerspruch :
    vermutung ⟨false, false⟩ ⟨true, true⟩ = none ∧
    angerechnetFuer (vermutung ⟨false, false⟩ ⟨true, true⟩) nein .vater = offen := by decide

/-- Grenzen der gelesenen Fassungen (1. Jänner 2011, 20. Juli 2024) und des Ersatzzeitraums (1956 bis 2004). -/
theorem asvg_ersatzzeit_fassung_zeitraum :
    istErsatzzeit ⟨2011, 1, 1⟩ ⟨1990, 1, 1⟩ .wochengeld = ja ∧
    istErsatzzeit ⟨2010, 12, 31⟩ ⟨1990, 1, 1⟩ .wochengeld = offen ∧
    istErziehungsErsatzzeit ⟨2024, 7, 20⟩ ⟨1990, 1, 1⟩ ja ja .eigenesKind = ja ∧
    istErziehungsErsatzzeit ⟨2024, 7, 19⟩ ⟨1990, 1, 1⟩ ja ja .eigenesKind = offen ∧
    imErsatzzeitraum ⟨1955, 12, 31⟩ = false ∧ imErsatzzeitraum ⟨1956, 1, 1⟩ = true ∧
    imErsatzzeitraum ⟨2004, 12, 31⟩ = true ∧ imErsatzzeitraum ⟨2005, 1, 1⟩ = false := by decide

/-- Ruhen nach § 16 Abs 1 lit l AlVG, Ausschluss nach § 34 AlVG, Dienst und Übergangsgeld sind Ersatzzeiten. -/
theorem asvg_ersatzzeit_weitere_arten :
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1999, 1, 1⟩ .arbeitslosengeldRuht16l = ja ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1999, 1, 1⟩ .notstandshilfeAusschluss34 = ja ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1999, 1, 1⟩ .dienst = ja ∧
    istErsatzzeit ⟨2027, 1, 1⟩ ⟨1999, 1, 1⟩ .uebergangsgeld = ja ∧
    kindschaftZaehlt .wahlkind = true := by decide

/-- Ein Schuljahr einer Schule oder beim Lehrinstitut für Dentisten sind zwölf Monate. -/
theorem asvg_ausbildungsmonate_ein_jahr :
    ausbildungsMonate .dentisten 1 = 12 ∧ ausbildungsMonate .mittlereSchule 1 = 12 := by decide

/-- Kommt das nächste Kind genau nach Ablauf der 48 Monate, ändert es nichts; endet seine Erziehung im Monat ihres Beginns,
    zählen die Monate danach wieder. -/
theorem asvg_erziehung_naechstes_kind_grenzen :
    erziehungsMonate false 70 (some (48, some 30)) = some 48 ∧
    erziehungsMonate false 70 (some (24, some 24)) = some 48 := by decide

/-- Bezog nur die Mutter das Geld, wird sie vermutet, auch wenn die Versicherung auf dieselbe Person zeigt. Bezogen beide und
    zeigt die Versicherung auf den Vater, ist nichts vermutet. -/
theorem asvg_vermutung_mutter :
    vermutung ⟨true, false⟩ ⟨false, false⟩ = some ⟨.mutter, false⟩ ∧
    vermutung ⟨true, false⟩ ⟨false, true⟩ = some ⟨.mutter, false⟩ ∧
    vermutung ⟨true, true⟩ ⟨true, false⟩ = none ∧
    vermutung ⟨true, false⟩ ⟨true, true⟩ = some ⟨.mutter, true⟩ := by decide

/-- Bezogen beide nur Kinderbetreuungsgeld, ist bei Geburten vor März 2017 nichts vermutet; war ein Elternteil
    pensionsversichert oder bezogen beide Karenzgeld, bleibt es bei der Regel. -/
theorem asvg_vermutung_geburt_2017 :
    vermutungNachGeburt ⟨2004, 5, 1⟩ true ⟨true, false⟩ ⟨true, false⟩ = none ∧
    vermutungNachGeburt ⟨2017, 2, 28⟩ true ⟨true, false⟩ ⟨true, false⟩ = none ∧
    vermutungNachGeburt ⟨2017, 3, 1⟩ true ⟨true, false⟩ ⟨true, false⟩ = some ⟨.mutter, true⟩ ∧
    vermutungNachGeburt ⟨2004, 5, 1⟩ false ⟨true, false⟩ ⟨true, false⟩ = some ⟨.mutter, true⟩ ∧
    vermutungNachGeburt ⟨2004, 5, 1⟩ true ⟨false, false⟩ ⟨true, false⟩ = some ⟨.vater, false⟩ ∧
    vermutungNachGeburt ⟨2004, 5, 1⟩ true ⟨true, false⟩ ⟨false, false⟩ = some ⟨.mutter, false⟩ ∧
    vermutungNachGeburt ⟨2004, 5, 1⟩ true ⟨true, false⟩ ⟨true, true⟩ = some ⟨.mutter, true⟩ ∧
    vermutungNachGeburt ⟨2004, 5, 1⟩ true ⟨true, true⟩ ⟨true, false⟩ = none := by decide +kernel

end AustrianLawLean.ASVG.Ersatzzeiten227
