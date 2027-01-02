import AustrianLawLean.AMG.Betriebe
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsbewilligung: Antrag, Fristen, Erteilung, Änderung und Widerruf (§§ 63 bis 66b, 94i Abs 4 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 63 (`NOR40148017`), § 63a (`NOR40148026`), § 64 (`NOR40256834`), § 65
(`NOR40148019`), § 66 (`NOR40256835`), § 66a (`NOR40071272`), § 66b (`NOR40148027`), § 94i (`NOR40148039`).

* **§ 63 Abs 1:** Herstellen, Inverkehrbringen und Kontrolle „erst auf Grund einer Bewilligung“ des Bundesamts. Abs 3: Entscheidung „innerhalb von 90 Tagen nach Einlangen“; Abs 4: Verlangt das
  Bundesamt ergänzende Angaben, wird die Frist bis zu deren Eingang gehemmt.
* **§ 63a (nur Wirkstoffe):** Antrag „mindestens 60 Tage vor dem beabsichtigten Beginn“; kündigt das Bundesamt binnen 60 Tagen eine Betriebsüberprüfung an, darf erst nach Bewilligung begonnen
  werden; „Äußert sich das Bundesamt … nicht innerhalb von 60 Tagen, so gilt der Antrag als bewilligt.“
* **§ 64:** Erteilung, wenn Betriebsordnung eingehalten und die Beschaffenheit gewährleistet ist; Auflagen, eingeschränkte Bewilligung, Probebetrieb.
* **§ 65:** wesentliche Änderungen brauchen eine Bewilligung; Entscheidung binnen 30, in Ausnahmefällen bis 90 Tagen.
* **§ 66a:** Rücknahme oder Widerruf; statt Widerrufs Ruhen möglich, wenn der Grund in angemessener Zeit beseitigbar ist.
* **§ 94i Abs 4:** vor BGBl. I Nr. 48/2013 bewilligte Wirkstoffbetriebe „gelten als bewilligt gemäß § 63a Abs. 2“.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 63 bis 66b: kein einschlägiger Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **Behördenfristen:** Fällt das Ende auf einen freien Tag, wird offen gelassen, ob es rückt (§ 33 Abs 2 AVG).
* **Antrag 60 Tage vor Beginn:** Rückwärtsfrist; offen zwischen dem rechnerischen Tag und dem letzten Arbeitstag davor.
* **Genehmigung durch Schweigen:** nur bei vollständigen Unterlagen (`unterlagenVollstaendig`). Eine Ankündigung nach den 60 Tagen hindert sie nicht mehr.
* **Auflagen (§ 64 Abs 3):** Sie sollen die Beschaffenheit gewährleisten. Ob sie auch eine nicht eingehaltene Betriebsordnung ausgleichen, sagt der Text nicht (`offen`).
* **Eingang vor dem 13. März 2013:** § 94i Abs 4 zählt Bewilligungen vor dem Inkrafttreten der Novelle (Kundmachung 12. März 2013).

## Nicht modelliert

* @nicht-modelliert p94i/abs1: Übergang für Arzneibuchmonographien, 2016 abgelaufen.
* @nicht-modelliert p94i/abs2: Inkrafttreten des § 17 Abs 5a durch Verordnung.
* @nicht-modelliert p94i/abs3: Inkrafttreten der §§ 59 Abs 10 Z 1 und 59a Abs 1 bis 4; nach § 13 Abs 2 Fernabsatz-Verordnung (BGBl. II Nr. 105/2015) seit 25. Juni 2015.
* @nicht-modelliert p63/abs2/satz1: Welche Unterlagen der Antrag enthalten muss; Beilagen.
* @nicht-modelliert p63/abs2/z1-4: einzelne Beilagen.
* @nicht-modelliert p63/abs2/s1: Schluss der Aufzählung.
* @nicht-modelliert p63a/abs1/satz2: Beilagen des Antrags.
* @nicht-modelliert p63a/abs1/z1-3: Inhalt der Beilagen.
* @nicht-modelliert p63a/abs4: Verweis auf §§ 64 bis 66a, 67, 69 und 71, die sinngemäß gelten; dieselben Funktionen.
* @nicht-modelliert p64/abs5: Eingabe der Daten in die EU-Datenbank durch das Bundesamt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63–66b, 94i Abs 4 AMG: Betriebsbewilligung mit Fristen, Genehmigung durch Schweigen, Widerruf | `amg_wirkstoffbetrieb_schweigen`, `amg_widerruf_oder_ruhen`

namespace AustrianLawLean.AMG.Betriebsbewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung argKalender Fristfunktion)
open Grundlagen.Wertung.Wertung

/-- § 63 Abs 1: Steht die Bewilligungspflicht dem Beginn nicht entgegen? `betrieb` kommt aus `AMG.Betriebe.betrieb`; `bewilligt`: Bewilligung des Bundesamts liegt vor.
    * @key p63/abs1 -/
def bewilligungStehtNichtEntgegen (betrieb : Wertung) (bewilligt : Bool) : Wertung := oder (nicht betrieb) (ofBool bewilligt)

/-- Rechnerisches Ende der 90-Tage-Frist des Bundesamts (§ 63 Abs 3 und 4): `hemmungTage`: Tage vom Verlangen bis zum Eingang der Angaben. -/
def entscheidungsEndeRechnerisch (einlangen : Datum) (hemmungTage : Nat) : Datum := Datum.ofTag (einlangen.toTag + 90 + hemmungTage)

/-- § 63 Abs 3 und 4: War die Entscheidung am Tag `am` noch rechtzeitig? Vor dem Einlangen `offen`.
    * @key p63/abs3
    * @key p63/abs4/satz1
    * @key p63/abs4/satz2 -/
def entscheidungRechtzeitig (einlangen : Datum) (hemmungTage : Nat) (am : Datum) : Wertung :=
  if Datum.lt am einlangen then .offen else rechtzeitigMitOderOhneVerschiebung (entscheidungsEndeRechnerisch einlangen hemmungTage) am

/-- § 63a Abs 1 Satz 1: Ist der Antrag mindestens 60 Tage vor dem beabsichtigten Beginn gestellt?
    * @key p63a/abs1/satz1 -/
def antragFruehGenug (antrag beginn : Datum) : Wertung := (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - 60)).rechtzeitig antrag.toTag

/-- Was der Wirkstoffbetrieb tun darf. -/
inductive Wirkstoffstand where
  /-- Bewilligung erteilt. -/
  | bewilligt
  /-- Der Antrag gilt als bewilligt. -/
  | giltAlsBewilligt
  /-- Das Bundesamt hat die Überprüfung angekündigt: erst nach Bewilligung. -/
  | erstNachBewilligung
  /-- Das Bundesamt hat mit Bescheid festgestellt, dass die Voraussetzungen fehlen. -/
  | bescheidNichtErfuellt
  /-- Die 60 Tage laufen noch. -/
  | abwarten
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 63a Abs 2: Stand am Tag `heute`. `eingang`: vollständig oder unvollständig eingegangene Unterlagen; `ankuendigung`: Tag, an dem eine Betriebsüberprüfung angekündigt wurde;
    `bescheidVoraussetzungenFehlen`: Der negative Bescheid ist erlassen; `sonstAeusserung`: Das Bundesamt hat sich innerhalb der 60 Tage anders geäußert. Die 60 Tage enden am `eingang + 60`; das Ende zählt dazu.
    * @key p63a/abs2/satz1
    * @key p63a/abs2/satz2
    * @key p63a/abs2/satz3
    * @key p63a/abs2/satz4 -/
def wirkstoffStand (eingang heute : Datum) (unterlagenVollstaendig : Bool) (ankuendigung : Option Datum) (sonstAeusserung bewilligungErteilt bescheidVoraussetzungenFehlen : Bool) : Wirkstoffstand :=
  if bewilligungErteilt then .bewilligt
  else if bescheidVoraussetzungenFehlen then .bescheidNichtErfuellt
  else if Datum.lt heute eingang then .offen
  else
    let ende := Datum.ofTag (eingang.toTag + 60)
    match ankuendigung.elim .nein (rechtzeitigMitOderOhneVerschiebung ende) with
    | .ja => .erstNachBewilligung
    | .offen => .offen
    | .nein =>
        if sonstAeusserung then .offen
        else match rechtzeitigMitOderOhneVerschiebung ende heute with
          | .ja => .abwarten
          | .nein => if unterlagenVollstaendig then .giltAlsBewilligt else .offen
          | .offen => .offen

/-- Ergebnis nach § 64. -/
inductive Erteilung where
  /-- Bewilligung ist zu erteilen. -/
  | erteilen
  /-- Mit Auflagen, die die Beschaffenheit gewährleisten (Abs 3). -/
  | mitAuflagen
  /-- Eingeschränkte Bewilligung möglich (Abs 4). -/
  | eingeschraenkt
  /-- Kein Anspruch auf die Bewilligung. -/
  | keinAnspruch
  /-- Offen; das Bundesamt kann einen Probebetrieb anordnen (Abs 2). -/
  | probebetriebMoeglich
  | offen
  deriving DecidableEq, Repr

/-- § 64 Abs 1 bis 4: `betriebsordnung` und `beschaffenheit` sind die zwei Voraussetzungen; `auflagenReichen`: Auflagen gewährleisten die Beschaffenheit; `teilweiseErfuellt`: Die
    Voraussetzungen liegen in eingeschränktem Ausmaß vor; `probebetriebNoetig`: Zur Beurteilung erforderlich.
    * @key p64/abs1
    * @key p64/abs2
    * @key p64/abs3
    * @key p64/abs4 -/
def erteilung (betriebsordnung beschaffenheit auflagenReichen teilweiseErfuellt : Wertung) (probebetriebNoetig : Bool) : Erteilung :=
  match und betriebsordnung beschaffenheit with
  | .ja => .erteilen
  | .offen => if probebetriebNoetig then .probebetriebMoeglich else .offen
  | .nein =>
      if auflagenReichen = .ja && betriebsordnung = .ja then .mitAuflagen else if teilweiseErfuellt = .ja then .eingeschraenkt
      else if auflagenReichen = .nein && teilweiseErfuellt = .nein then .keinAnspruch else .offen

/-- Die Änderung. -/
inductive Aenderung where
  /-- Beim Arzneimittel- oder Wirkstoffbetrieb nach § 65 Abs 1: `wesentlich` und `kannAuswirken` (Beschaffenheit, Produktions- oder Vertriebsprogramm). -/
  | betrieb (wesentlich kannAuswirken : Wertung)
  /-- Beim reinen Wirkstoffbetrieb nach § 63a Abs 3: `kannAuswirken` (Qualität oder Unbedenklichkeit). -/
  | wirkstoffbetrieb (kannAuswirken : Wertung)
  deriving DecidableEq, Repr

/-- § 65 Abs 1 Satz 1 und § 63a Abs 3: Braucht die Änderung eine Bewilligung?
    * @key p63a/abs3
    * @key p65/abs1/satz1 -/
def aenderungBewilligung : Aenderung → Wertung
  | .betrieb w k => und w k
  | .wirkstoffbetrieb k => k

/-- § 65 Abs 1 Satz 2 und 3, Abs 2: War die Entscheidung am Tag `am` rechtzeitig? `verlaengertAuf`: In Ausnahmefällen verlängerte Frist (höchstens 90 Tage); mehr als 90 oder weniger als 30
    ergibt `offen`.
    * @key p65/abs1/satz2
    * @key p65/abs1/satz3
    * @key p65/abs2/satz1
    * @key p65/abs2/satz2 -/
def aenderungsFristGewahrt (einlangen : Datum) (verlaengertAuf : Option Nat) (hemmungTage : Nat) (am : Datum) : Wertung :=
  let tage := verlaengertAuf.getD 30
  if tage < 30 || tage > 90 || Datum.lt am einlangen then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.ofTag (einlangen.toTag + tage + hemmungTage)) am

/-- Wann eine Änderung bei der sachkundigen Person mitzuteilen ist. -/
inductive MitteilungsZeit where
  | imVoraus
  | unverzueglich
  deriving DecidableEq, Repr

/-- § 65 Abs 3: Mitteilung geplanter Änderungen im Voraus, unvorhergesehene unverzüglich.
    * @key p65/abs3/satz1
    * @key p65/abs3/satz2 -/
def sachkundigePersonMitteilung (unvorhergesehen : Bool) : MitteilungsZeit := if unvorhergesehen then .unverzueglich else .imVoraus

/-- Was mit der Bewilligung geschieht. -/
inductive Entzug where
  /-- Zurückzunehmen (Voraussetzungen fehlten von Anfang an). -/
  | zuruecknehmen
  /-- Zu widerrufen (nicht mehr gegeben). -/
  | widerrufen
  /-- Statt des Widerrufs kann das Ruhen verfügt werden; welches, ist offen. -/
  | ruhenOderWiderruf
  /-- Aufzuheben wegen Verzichts. -/
  | aufheben
  /-- Andere oder zusätzliche Auflagen sind vorzuschreiben (§ 66). -/
  | zusatzauflagen
  | bleibt
  deriving DecidableEq, Repr

/-- §§ 66, 66a und 66b: `fehltenVonAnfang`: nachträglich bekannt; `nichtMehrGegeben`; `behebbar`: Grund kann möglicherweise in angemessener Zeit beseitigt werden; `verzicht`;
    `auflagenUnzureichend`: trotz Einhaltung der Auflagen nicht ausreichend gewährleistet.
    * @key p66/t1
    * @key p66a/t1/satz1
    * @key p66a/t1/satz2
    * @key p66a/t1/satz3
    * @key p66b/t1 -/
def entzug (fehltenVonAnfang nichtMehrGegeben behebbar verzicht auflagenUnzureichend : Bool) : Entzug :=
  if verzicht then .aufheben
  else if fehltenVonAnfang then .zuruecknehmen
  else if nichtMehrGegeben then (if behebbar then .ruhenOderWiderruf else .widerrufen)
  else if auflagenUnzureichend then .zusatzauflagen
  else .bleibt

/-- § 66a letzter Satz: Das Bundesamt informiert die EWR-Staaten, die Schweiz und die Kommission bei Rücknahme, Widerruf und Ruhen.
    * @key p66a/t1/satz4 -/
def informationDerStaaten : Entzug → Bool
  | .zuruecknehmen | .widerrufen | .ruhenOderWiderruf => true
  | .aufheben | .zusatzauflagen | .bleibt => false

/-- § 94i Abs 4: Gilt ein vor der Novelle nach § 63 Abs 1 bewilligter Betrieb, der (auch) Wirkstoffe herstellt, kontrolliert oder in Verkehr bringt (`wirkstoffe`), als nach § 63a Abs 2 bewilligt? `bewilligtAm`: Tag der alten Bewilligung.
    * @key p94i/abs4 -/
def altbewilligungGilt (bewilligtAm : Datum) (wirkstoffe : Bool) : Bool := wirkstoffe && Datum.lt bewilligtAm ⟨2013, 3, 13⟩

/-- Wirkstoffbetriebe: Antrag 60 Tage vorher; kündigt das Bundesamt innerhalb von 60 Tagen die Überprüfung an, erst nach Bewilligung; schweigt es über die 60 Tage hinaus bei vollständigen
    Unterlagen, gilt der Antrag als bewilligt. Der 60. Tag gehört noch zur Frist. -/
theorem amg_wirkstoffbetrieb_schweigen :
    wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ true none false false false = .offen ∧ wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ true none false false false = .abwarten ∧
    wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 13⟩ true none false false false = .giltAlsBewilligt ∧
    wirkstoffStand ⟨2027, 1, 12⟩ ⟨2027, 3, 13⟩ true none false false false = .abwarten ∧ wirkstoffStand ⟨2027, 1, 12⟩ ⟨2027, 3, 15⟩ true none false false false = .offen ∧
    wirkstoffStand ⟨2027, 1, 12⟩ ⟨2027, 3, 16⟩ true none false false false = .giltAlsBewilligt ∧ wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 16⟩ true none false false false = .giltAlsBewilligt ∧
    wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 16⟩ false none false false false = .offen ∧ wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 16⟩ true none true false false = .offen ∧
    wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 16⟩ true (some ⟨2027, 3, 12⟩) false false false = .erstNachBewilligung ∧
    wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 16⟩ true (some ⟨2027, 3, 13⟩) false false false = .giltAlsBewilligt ∧
    wirkstoffStand ⟨2027, 1, 12⟩ ⟨2027, 3, 16⟩ true (some ⟨2027, 3, 15⟩) false false false = .offen ∧
    wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 16⟩ true (some ⟨2027, 2, 1⟩) false true false = .bewilligt ∧
    wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 3, 16⟩ true (some ⟨2027, 2, 1⟩) false false true = .bescheidNichtErfuellt := by
  decide +kernel

/-- Fristen des Bundesamts und des Antragstellers am Grenztag. -/
theorem amg_bewilligungsfristen :
    entscheidungRechtzeitig ⟨2027, 1, 11⟩ 0 ⟨2027, 4, 11⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 1, 11⟩ 0 ⟨2027, 4, 12⟩ = .offen ∧
    entscheidungRechtzeitig ⟨2027, 1, 11⟩ 0 ⟨2027, 4, 13⟩ = .nein ∧ entscheidungRechtzeitig ⟨2027, 1, 11⟩ 10 ⟨2027, 4, 21⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 1, 11⟩ 10 ⟨2027, 4, 22⟩ = .nein ∧ entscheidungRechtzeitig ⟨2027, 1, 11⟩ 0 ⟨2027, 1, 10⟩ = .offen ∧
    antragFruehGenug ⟨2027, 1, 7⟩ ⟨2027, 3, 8⟩ = .ja ∧ antragFruehGenug ⟨2027, 1, 8⟩ ⟨2027, 3, 8⟩ = .nein ∧
    aenderungsFristGewahrt ⟨2027, 3, 1⟩ none 0 ⟨2027, 3, 31⟩ = .ja ∧ aenderungsFristGewahrt ⟨2027, 3, 1⟩ none 0 ⟨2027, 4, 1⟩ = .nein ∧
    aenderungsFristGewahrt ⟨2027, 3, 1⟩ (some 90) 0 ⟨2027, 4, 1⟩ = .ja ∧ aenderungsFristGewahrt ⟨2027, 3, 1⟩ (some 91) 0 ⟨2027, 4, 1⟩ = .offen ∧
    aenderungsFristGewahrt ⟨2027, 3, 1⟩ (some 29) 0 ⟨2027, 4, 1⟩ = .offen ∧ aenderungsFristGewahrt ⟨2027, 3, 1⟩ none 5 ⟨2027, 4, 5⟩ = .ja ∧
    aenderungsFristGewahrt ⟨2027, 3, 1⟩ none 0 ⟨2027, 2, 28⟩ = .offen := by
  decide +kernel

/-- Widerruf, Ruhen und Verzicht: Ist der Grund beseitigbar, bleibt offen, ob widerrufen oder ruhend gestellt wird. -/
theorem amg_widerruf_oder_ruhen :
    entzug false true true false false = .ruhenOderWiderruf ∧ entzug false true false false true = .widerrufen ∧ entzug true true true false false = .zuruecknehmen ∧
    entzug true false false false false = .zuruecknehmen ∧ entzug false false false false false = .bleibt ∧ entzug false true false true false = .aufheben ∧
    entzug false false false false true = .zusatzauflagen ∧
    informationDerStaaten .widerrufen = true ∧ informationDerStaaten .zuruecknehmen = true ∧ informationDerStaaten .ruhenOderWiderruf = true ∧
    informationDerStaaten .bleibt = false ∧ informationDerStaaten .aufheben = false ∧ informationDerStaaten .zusatzauflagen = false := by
  decide

/-- Erteilung, Probebetrieb und Änderungen. -/
theorem amg_erteilung_und_aenderung :
    erteilung .ja .ja .nein .nein false = .erteilen ∧ erteilung .ja .nein .ja .nein true = .mitAuflagen ∧ erteilung .nein .ja .nein .ja false = .eingeschraenkt ∧
    erteilung .nein .nein .nein .nein true = .keinAnspruch ∧ erteilung .nein .ja .offen .nein false = .offen ∧ erteilung .nein .ja .ja .nein false = .offen ∧ erteilung .offen .ja .ja .ja false = .offen ∧
    erteilung .offen .ja .ja .ja true = .probebetriebMoeglich ∧
    bewilligungStehtNichtEntgegen .ja false = .nein ∧ bewilligungStehtNichtEntgegen .ja true = .ja ∧ bewilligungStehtNichtEntgegen .nein false = .ja ∧
    bewilligungStehtNichtEntgegen .offen false = .offen ∧
    aenderungBewilligung (.betrieb .ja .ja) = .ja ∧ aenderungBewilligung (.betrieb .ja .nein) = .nein ∧ aenderungBewilligung (.wirkstoffbetrieb .ja) = .ja ∧
    aenderungBewilligung (.wirkstoffbetrieb .nein) = .nein ∧
    sachkundigePersonMitteilung true = .unverzueglich ∧ sachkundigePersonMitteilung false = .imVoraus ∧
    altbewilligungGilt ⟨2013, 3, 12⟩ true = true ∧ altbewilligungGilt ⟨2013, 3, 13⟩ true = false ∧ altbewilligungGilt ⟨2010, 1, 1⟩ false = false := by
  decide +kernel

/-- Randtage: Der Tag des Einlangens zählt schon zur Frist. -/
theorem amg_bewilligung_am_tag_des_einlangens :
    entscheidungRechtzeitig ⟨2027, 1, 11⟩ 0 ⟨2027, 1, 11⟩ = .ja ∧ wirkstoffStand ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ true none false false false = .abwarten ∧
    aenderungsFristGewahrt ⟨2027, 1, 11⟩ none 0 ⟨2027, 1, 11⟩ = .ja ∧ antragFruehGenug ⟨2027, 3, 13⟩ ⟨2027, 5, 12⟩ = .offen ∧ antragFruehGenug ⟨2027, 12, 24⟩ ⟨2028, 2, 22⟩ = .offen ∧
    antragFruehGenug ⟨2027, 12, 27⟩ ⟨2028, 2, 22⟩ = .nein ∧ antragFruehGenug ⟨2027, 3, 26⟩ ⟨2027, 5, 25⟩ = .offen := by
  decide +kernel

end AustrianLawLean.AMG.Betriebsbewilligung
