import AustrianLawLean.GewO.Genehmigungspflicht74
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: wann eine Genehmigung erlischt, und die Auflassung (§§ 80 und 83 GewO 1994)

Eine Genehmigung für eine Betriebsanlage kann von selbst erlöschen: wenn der Betrieb nie begonnen wird oder lange ruht. Wer die Anlage auflöst (‚Auflassung‘), muss das anzeigen und
Vorkehrungen treffen. Dieses Modul rechnet die Fristen, Verlängerung und Anzeigen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 80 (`NOR40281311`) seit 30. Oktober 2026, § 83 (`NOR12089030`) seit 1. Juli 1997. Vorfassungen: § 80 (`NOR40029690`, 1. August 2002 bis 29. Oktober 2026; davor `NOR12082341`) mit fünf statt sieben und sieben statt zehn Jahren.
Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 80 GewO** (`NOR40281311`):
  * § 80 Abs 1 Satz 1: „Die Genehmigung der Betriebsanlage erlischt, wenn der Betrieb der Anlage nicht binnen sieben Jahren nach erteilter Genehmigung in zumindest einem für die Erfüllung des Anlagenzwecks wesentlichen Teil der Anlage aufgenommen oder durch mehr als sieben Jahre in allen für die Erfüllung des Anlagenzwecks wesentlichen Teilen der Anlage unterbrochen wird.“
  * § 80 Abs 1 Satz 2: „Der Inhaber einer genehmigten Anlage, deren Betrieb gänzlich oder teilweise unterbrochen wird, hat die notwendigen Vorkehrungen zu treffen, um eine sich aus der Betriebsunterbrechung ergebende Gefährdung, Belästigung, Beeinträchtigung oder nachteilige Einwirkung im Sinne des § 74 Abs. 2 zu vermeiden.“
  * § 80 Abs 1 Satz 3: „Er hat, soweit Abs. 2 nicht anderes bestimmt, die Betriebsunterbrechung und seine Vorkehrungen anläßlich der Betriebsunterbrechung der zur Genehmigung der Anlage zuständigen Behörde innerhalb eines Monats nach Eintritt der Betriebsunterbrechung anzuzeigen, wenn diese Unterbrechung zumindest einen für die Erfüllung des Anlagenzwecks wesentlichen Teil der Anlage betrifft und voraussichtlich länger als ein Jahr dauern wird.“
  * § 80 Abs 1 Satz 4: „Reichen die angezeigten Vorkehrungen nicht aus, um den Schutz der im § 74 Abs. 2 umschriebenen Interessen zu gewährleisten, oder hat der Inhaber der Anlage anläßlich der Betriebsunterbrechung die zur Erreichung dieses Schutzes notwendigen Vorkehrungen nicht oder nur unvollständig getroffen, so hat ihm die zur Genehmigung der Anlage zuständige Behörde die notwendigen Vorkehrungen mit Bescheid aufzutragen.“
  * § 80 Abs 1 Satz 5: „Durch einen Wechsel in der Person des Inhabers der Anlage wird die Wirksamkeit dieses bescheidmäßigen Auftrages nicht berührt.“
  * § 80 Abs 2: „Der Inhaber einer genehmigten Anlage hat durch Elementarereignisse oder sonstige besondere Umstände bewirkte Unterbrechungen des Betriebes der zur Genehmigung der Anlage zuständigen Behörde und, wenn diese Behörde nicht die Bezirksverwaltungsbehörde ist, auch der Bezirksverwaltungsbehörde unverzüglich anzuzeigen, wenn er Grund zur Annahme haben muß, daß betriebliche Vorkehrungen nicht ausreichen, um den Schutz der im § 74 Abs. 2 umschriebenen Interessen zu wahren oder Belastungen der Umwelt im Sinne des § 69a zu vermeiden. Abs. 1 vorletzter und letzter Satz gilt sinngemäß.“
  * § 80 Abs 3 Satz 1: „Die Behörde hat die Frist zur Inbetriebnahme der Anlage auf Grund eines vor Ablauf der Frist gestellten Antrages zu verlängern, wenn es Art und Umfang des Vorhabens erfordern oder die Fertigstellung des Vorhabens unvorhergesehenen Schwierigkeiten begegnet.“
  * § 80 Abs 3 Satz 2: „Durch den Antrag wird der Ablauf der Frist bis zur rechtskräftigen Entscheidung gehemmt.“
  * § 80 Abs 3 Satz 3: „Die Frist zur Inbetriebnahme der Anlage darf insgesamt zehn Jahre nicht übersteigen.“
  * § 80 Abs 4: „Abs. 3 ist auf die Unterbrechung des Betriebes sinngemäß anzuwenden.“
  * § 80 Abs 5: „Durch einen Wechsel in der Person des Inhabers der Anlage wird die Wirksamkeit der Genehmigung nicht berührt.“
* **§ 83 GewO** (`NOR12089030`):
  * § 83 Abs 1: „Beabsichtigt der Inhaber einer Anlage im Sinne des § 74 Abs. 2 die Auflassung seiner Anlage oder eines Teiles seiner Anlage, so hat er die notwendigen Vorkehrungen zur Vermeidung einer von der in Auflassung begriffenen oder aufgelassenen Anlage oder von dem in Auflassung begriffenen oder aufgelassenen Anlagenteil ausgehenden Gefährdung, Belästigung, Beeinträchtigung oder nachteiligen Einwirkung im Sinne des § 74 Abs. 2 zu treffen.“
  * § 83 Abs 2: „Der Anlageninhaber hat den Beginn der Auflassung und seine Vorkehrungen anläßlich der Auflassung der zur Genehmigung der Anlage zuständigen Behörde (Genehmigungsbehörde) vorher anzuzeigen.“
  * § 83 Abs 3: „Reichen die vom Anlageninhaber gemäß Abs. 2 angezeigten Vorkehrungen nicht aus, um den Schutz der im § 74 Abs. 2 umschriebenen Interessen zu gewährleisten, oder hat der jeweilige Inhaber der in Auflassung begriffenen Anlage oder der Anlage mit dem in Auflassung begriffenen Anlagenteil (auflassender Anlageninhaber) die zur Erreichung dieses Schutzes notwendigen Vorkehrungen nicht oder nur unvollständig getroffen, so hat ihm die Genehmigungsbehörde die notwendigen Vorkehrungen mit Bescheid aufzutragen.“
  * § 83 Abs 4: „Durch einen Wechsel in der Person des auflassenden Anlageninhabers wird die Wirksamkeit des bescheidmäßigen Auftrages gemäß Abs. 3 nicht berührt.“
  * § 83 Abs 5: „Der auflassende Anlageninhaber hat der Genehmigungsbehörde anzuzeigen, daß er die gemäß Abs. 2 angezeigten und bzw. oder die von der Genehmigungsbehörde gemäß Abs. 3 aufgetragenen Vorkehrungen getroffen hat.“
  * § 83 Abs 6 Satz 1: „Reichen die getroffenen Vorkehrungen aus, um den Schutz der im § 74 Abs. 2 umschriebenen Interessen zu gewährleisten, und sind daher dem auflassenden Anlageninhaber keine weiteren Vorkehrungen im Sinne des Abs. 3 mit Bescheid aufzutragen, so hat die Genehmigungsbehörde dies mit Bescheid festzustellen.“
  * § 83 Abs 6 Satz 2: „Dieser Feststellungsbescheid ist außer in begründeten Ausnahmefällen innerhalb von drei Monaten nach Erstattung der im Abs. 2 angeführten Anzeige bzw. nach Erlassung des im Abs. 3 angeführten Bescheides zu erlassen.“
  * § 83 Abs 6 Satz 3: „Mit Eintritt der Rechtskraft dieses Feststellungsbescheides ist die Auflassung beendet und erlischt im Falle der gänzlichen Auflassung der Anlage die Anlagengenehmigung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 nach Rechtssätzen.

VwGH, § 80 (29 Treffer, 10 gelesen; ergangen zu den alten Fünfjahresfristen):
* Ro 2022/04/0029, ECLI:AT:VWGH:2024:RO2022040029.J02: »tritt mit Ablauf der dort genannten Frist ipso iure ein«
* Ra 2024/04/0398, ECLI:AT:VWGH:2025:RA2024040398.L01: »Das Betreiben wesentlicher Anlagenteile genügt«
* Ra 2024/07/0146, ECLI:AT:VWGH:2026:RA2024070146.L19: »ist der konsensgemäße Betrieb der genehmigten Anlage zu verstehen«

VwGH, § 83 (29 Treffer, 10 gelesen):
* Ra 2020/04/0076, ECLI:AT:VWGH:2022:RA2020040076.L01: »eine der beiden Wirkungen - Unterbrechung oder Auflassung - auslöst« – maßgeblich ist der Wille hinter der Einstellung; im Modell ist die Einordnung Eingabe.
* Ra 2018/04/0186, ECLI:AT:VWGH:2020:RA2018040186.L03: »den der Anlageninhaber beginnt und die Behörde mit Feststellungsbescheid gemäß § 83 Abs. 6 GewO 1994 beendet« – so `auflassung_erst_rechtskraft`.

Unter den gelesenen Rechtssätzen zu § 80 ist keiner zum Übergang auf die Siebenjahresfrist ab 30. Oktober 2026; gezielt danach wurde nicht gesucht.

## Spannungen

**Wortlautfragen:**

* Seit 30. Oktober 2026 gilt für das Erlöschen die Siebenjahresfrist statt der Fünfjahresfrist, für die Höchstdauer zehn statt sieben Jahre. BGBl. I Nr. 100/2026 ordnet keine Übergangsregel für laufende Fristen an
  (§ 382 nennt nur das Inkrafttreten). Lief die alte Frist am 30. Oktober 2026 schon ab, ist die Genehmigung erloschen (Lesart: keine Wiederbelebung ohne Anordnung); läuft sie noch und ist die Frage zwischen
  fünf und sieben Jahren, bleibt sie offen.
* Die Verlängerung ist ‚vor Ablauf der Frist‘ zu beantragen; bis zur rechtskräftigen Entscheidung ist der Ablauf gehemmt. Wird der Antrag abgewiesen, sagt der Text nicht, ob nur der Ablauf oder auch der Lauf der Frist
  gehemmt war; für die Restzeit nach der Entscheidung bleibt das Ergebnis `offen`.
* Eine bewilligte Verlängerung über die Höchstdauer (Abs 3 Satz 3) hinaus: Das Modell hält sie bis zur Höchstdauer für wirksam, danach bleibt es `offen`.
* § 83 Abs 6 Satz 3 lässt die Genehmigung nur bei gänzlicher Auflassung erlöschen.

## Befunde

* **Seit der Novelle 2026 bleibt eine Genehmigung sieben statt fünf Jahre am Leben, auch ohne Betrieb (`neue_siebenjahresfrist`).**
* **Wer rechtzeitig die Verlängerung beantragt oder bewilligt bekommen hat, verliert die Genehmigung nicht schon mit dem ursprünglichen Fristende (`verlaengerte_frist_haelt`, `antrag_hemmt`).**
* **Eine vor dem 30. Oktober 2026 abgelaufene Fünfjahresfrist lebt nicht wieder auf (`alte_frist_abgelaufen`).**
* **Erst die Rechtskraft des Feststellungsbescheids beendet die Auflassung (`auflassung_erst_rechtskraft`).**

## Annahmen

* ‚Nach erteilter Genehmigung‘ wird ab der Rechtskraft des Genehmigungsbescheids gerechnet (VwGH Ro 2022/04/0029, gestützt auf die Materialien).
* Die Aufnahme des Betriebs ist eine Handlung; fällt der letzte Tag auf einen freien Tag, bleibt dieser Zeitraum offen.

## Nicht modelliert

* Die Strafen für unterlassene Anzeigen (§§ 366, 367, spätere Pakete).
* @nicht-modelliert 10007517/p80/abs1/satz5: Ordnet nur an, dass ein Wechsel des Inhabers den Auftrag nicht berührt; die Funktionen kennen den Inhaber nicht als Eingabe.
* @nicht-modelliert 10007517/p80/abs5: Ordnet nur an, dass ein Wechsel des Inhabers die Genehmigung nicht berührt; keine Funktion hängt an der Person.
* @nicht-modelliert 10007517/p83/abs4: Ebenso für den Auftrag nach Abs 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 80, 83 GewO | `neue_siebenjahresfrist`, `verlaengerte_frist_haelt`, `antrag_hemmt`, `alte_frist_abgelaufen`, `auflassung_erst_rechtskraft`

namespace AustrianLawLean.GewO.Erloeschen80

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Beginn der Fassung ohne Fassungsbezeichnung des § 80, die die alten Fristen enthält. -/
def fassung80Alt : Datum := ⟨2002, 8, 1⟩
/-- Beginn der Fassung nach BGBl. I Nr. 100/2026. -/
def fassung80Neu : Datum := ⟨2026, 10, 30⟩
/-- Beginn der gelesenen Fassung des § 83. -/
def fassung83 : Datum := ⟨1997, 7, 1⟩

/-! ## § 80 Abs 1 Satz 1: Nichtaufnahme und Unterbrechung -/

/-- Der letzte Tag einer Frist von `jahre` Jahren ab dem Beginn (rechnerisch). -/
def fristEnde (beginn : Datum) (jahre : Nat) : Datum := Datum.plusJahre beginn jahre

/-- Ist eine Frist mit diesem letzten Tag am Tag `tag` abgelaufen? Am rechnerischen letzten Tag und davor nein; nach dem verschobenen Tag ja; dazwischen offen. Der Kalender
    rechnet ab 2000: Endete die Frist früher, ist sie abgelaufen; Stichtage vor 2000 bleiben offen. -/
def abgelaufenBis (ende tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2000, 1, 1⟩ then .offen
  else if Datum.lt ende ⟨2000, 1, 1⟩ then .ja
  else Wertung.nicht (rechtzeitigMitOderOhneVerschiebung ende tag)

/-- Ist eine Frist von `jahre` Jahren ab `beginn` am Tag `tag` abgelaufen? -/
def abgelaufen (beginn tag : Datum) (jahre : Nat) : Wertung := abgelaufenBis (fristEnde beginn jahre) tag

/-- Die Antwort für beide Fassungen: Läuft die alte Frist bis zum 29. Oktober 2026 ab, ist sie abgelaufen; sonst zählt nach dem Stichtag die neue, und wo die beiden verschieden antworten, ist es offen. -/
def abgelaufenUebergang (beginn tag : Datum) (alt neu : Nat) : Wertung :=
  if Datum.lt tag fassung80Neu then abgelaufen beginn tag alt
  else if Datum.lt (fristEnde beginn alt) fassung80Neu then abgelaufen beginn tag alt
  else if Datum.lt beginn fassung80Neu then
    match abgelaufen beginn tag alt, abgelaufen beginn tag neu with
    | .nein, .nein => .nein
    | .ja, .ja => .ja
    | _, _ => .offen
  else abgelaufen beginn tag neu

/-! ## § 80 Abs 3 und 4: Verlängerung und Hemmung -/

/-- Die Höchstdauer der Frist insgesamt in Jahren am Stichtag. -/
def hoechstdauerJahre (tag : Datum) : Nat := if Datum.le fassung80Neu tag then 10 else 7

/-- Ein Verlängerungsantrag und seine Folgen. -/
structure Verlaengerungsstand where
  /-- Das letzte Fristende, das die Behörde auf Antrag bewilligt hat. -/
  verlaengertBis : Option Datum
  /-- Tag des letzten Antrags auf Verlängerung. -/
  antragAm : Option Datum
  /-- Tag, an dem über diesen Antrag rechtskräftig entschieden wurde. -/
  entschiedenAm : Option Datum

/-- Keine Verlängerung und kein Antrag. -/
def ohneVerlaengerung : Verlaengerungsstand := ⟨none, none, none⟩

/-- **§ 80 Abs 3 Satz 1 und Abs 4:** Zu verlängern auf einen vor Ablauf der Frist gestellten Antrag, wenn Art und Umfang des Vorhabens es erfordern oder unvorhergesehene Schwierigkeiten bestehen.
    Gilt auch für die Frist der Unterbrechung.
    * @key 10007517/p80/abs3/satz1
    * @key 10007517/p80/abs4 -/
def verlaengern (tag fristEndeTag antrag : Datum) (artUndUmfangErfordern unvorhergesehen : Wertung) : Option Wertung :=
  seit fassung80Alt tag
    (Wertung.und (rechtzeitigMitOderOhneVerschiebung fristEndeTag antrag) (Wertung.oder artUndUmfangErfordern unvorhergesehen))

/-- **§ 80 Abs 3 Satz 2:** Ein rechtzeitiger Antrag hemmt den Ablauf der Frist bis zur rechtskräftigen Entscheidung.
    * @key 10007517/p80/abs3/satz2 -/
def ablaufGehemmt (tag antrag : Datum) (rechtzeitig : Wertung) (rechtskraeftigEntschieden : Option Datum) : Option Wertung :=
  seit fassung80Alt tag
    (Wertung.und rechtzeitig (Wertung.ofBool (Datum.le antrag tag && (match rechtskraeftigEntschieden with
      | some r => Datum.lt tag r
      | none => true))))

/-- Die gesetzlichen Fristenden, die für eine Frist ab `beginn` am Tag `tag` in Betracht kommen: vor dem Stichtag und bei schon abgelaufener alter Frist nur das alte, für eine laufende Frist beide. -/
def gesetzlicheEnden (beginn tag : Datum) : List Datum :=
  if Datum.lt tag fassung80Neu || Datum.lt (fristEnde beginn 5) fassung80Neu then [fristEnde beginn 5]
  else if Datum.lt beginn fassung80Neu then [fristEnde beginn 5, fristEnde beginn 7]
  else [fristEnde beginn 7]

/-- War der Antrag vor Ablauf der Frist gestellt (maßgebend ist das bewilligte Ende, sonst das gesetzliche)? -/
def antragRechtzeitig (tag beginn antrag : Datum) (verlaengertBis : Option Datum) : Wertung :=
  let enden := match verlaengertBis with
    | some v => [v]
    | none => gesetzlicheEnden beginn antrag
  let w := enden.map (fun e => (verlaengern tag e antrag .ja .nein).getD .offen)
  if w.all (· == .ja) then .ja else if w.all (· == .nein) then .nein else .offen

/-! ## § 80 Abs 1 Satz 1: Nichtaufnahme und Unterbrechung -/

/-- Ist die Frist samt bewilligter Verlängerung am Tag `tag` abgelaufen? Eine Verlängerung über die Höchstdauer hinaus wirkt nur bis zu dieser sicher, danach bleibt es offen. -/
def abgelaufenMitVerlaengerung (beginn tag : Datum) (verlaengertBis : Option Datum) : Wertung :=
  Wertung.und (abgelaufenUebergang beginn tag 5 7)
    (match verlaengertBis with
     | none => .ja
     | some v =>
       let hoechstens := Datum.plusJahre beginn (hoechstdauerJahre tag)
       if Datum.le v hoechstens then abgelaufenBis v tag
       else if Datum.le tag hoechstens then .nein
       else if abgelaufenBis v tag == .ja then .ja else .offen)

/-- Ist die Genehmigung wegen dieser Frist erloschen? Ein rechtzeitiger Antrag hemmt. Lief die Frist während des Verfahrens ab und wurde nicht verlängert, ist für die Restzeit nach der Entscheidung offen
    (ob nur der Ablauf oder auch der Lauf gehemmt war); danach ist sie abgelaufen. -/
def erloschenNachFrist (beginn tag : Datum) (v : Verlaengerungsstand) : Wertung :=
  let grund := abgelaufenMitVerlaengerung beginn tag v.verlaengertBis
  match v.antragAm with
  | none => grund
  | some a =>
    let rechtzeitig := antragRechtzeitig tag beginn a v.verlaengertBis
    match (ablaufGehemmt tag a rechtzeitig v.entschiedenAm).getD .offen with
    | .ja => .nein
    | .offen => if grund == .nein then .nein else .offen
    | .nein =>
      match v.entschiedenAm with
      | none => grund
      | some r =>
        let ende := match v.verlaengertBis with
          | some e => e
          | none => (gesetzlicheEnden beginn a).getLast?.getD (fristEnde beginn 7)
        if grund == .ja && rechtzeitig != .nein && Datum.le r tag && Datum.lt ende r
            && decide (tag.toTag ≤ r.toTag + (ende.toTag - a.toTag)) then .offen
        else grund

/-- **§ 80 Abs 1 Satz 1 (erster Fall):** Die Genehmigung erlischt, wenn der Betrieb nicht binnen sieben (bis 29. Oktober 2026: fünf) Jahren nach Erteilung in zumindest einem für den Anlagenzweck wesentlichen Teil
    aufgenommen wird; eine bewilligte Verlängerung (Abs 3) und die Hemmung durch einen rechtzeitigen Antrag zählen. `aufnahmeImWesentlichenTeil` ist der Tag der Aufnahme in einem solchen Teil, falls es sie gab.
    `genehmigung` ist der Tag der Rechtskraft des Genehmigungsbescheids (VwGH Ro 2022/04/0029); ‚Betrieb‘ ist der konsensgemäße Betrieb (VwGH Ra 2024/07/0146).
    * @key 10007517/p80/abs1/satz1 -/
def erloschenWegenNichtaufnahme (tag genehmigung : Datum) (aufnahmeImWesentlichenTeil : Option Datum) (v : Verlaengerungsstand) : Option Wertung :=
  seit fassung80Alt tag
    (erloschenNachFrist genehmigung (match aufnahmeImWesentlichenTeil with
      | some a => if Datum.le a tag then a else tag
      | none => tag) v)

/-- **§ 80 Abs 1 Satz 1 (zweiter Fall):** Die Genehmigung erlischt, wenn der Betrieb durch mehr als sieben (bis 29. Oktober 2026: fünf) Jahre in allen wesentlichen Teilen unterbrochen wird; Verlängerung
    und Hemmung gelten sinngemäß (Abs 4).
    * @key 10007517/p80/abs1/satz1 -/
def erloschenWegenUnterbrechung (tag unterbrechungSeit : Datum) (inAllenWesentlichenTeilen : Bool) (v : Verlaengerungsstand) : Option Wertung :=
  seit fassung80Alt tag
    (if inAllenWesentlichenTeilen then erloschenNachFrist unterbrechungSeit tag v else .nein)

/-! ## § 80 Abs 1 Satz 2 bis 5 und Abs 2: Pflichten bei Unterbrechung -/

/-- **§ 80 Abs 1 Satz 2:** Wer den Betrieb ganz oder teilweise unterbricht, hat die nötigen Vorkehrungen gegen Gefährdungen, Belästigungen und Einwirkungen zu treffen.
    * @key 10007517/p80/abs1/satz2 -/
def vorkehrungenNoetig (tag : Datum) (unterbrochen : Bool) (sonstDrohendeEinwirkung : Wertung) : Option Wertung :=
  seit fassung80Alt tag (Wertung.und (Wertung.ofBool unterbrochen) sonstDrohendeEinwirkung)

/-- **§ 80 Abs 1 Satz 3:** Anzeige der Unterbrechung samt Vorkehrungen, wenn sie zumindest einen wesentlichen Teil betrifft und voraussichtlich länger als ein Jahr dauert, ‚soweit Abs. 2 nicht anderes
    bestimmt‘: Nur wenn die sofortige Anzeige nach Abs 2 greift, entfällt die Monatsanzeige; ist das offen, ist es das Ergebnis.
    * @key 10007517/p80/abs1/satz3 -/
def unterbrechungAnzuzeigen (tag : Datum) (betrifftWesentlichenTeil : Bool) (dauertVoraussichtlichLaengerAlsEinJahr : Wertung) (durchElementarereignisOderBesondereUmstaende : Bool)
    (grundZurAnnahmeUnzureichend : Wertung) : Option Wertung :=
  seit fassung80Alt tag
    (Wertung.und (Wertung.und (Wertung.ofBool betrifftWesentlichenTeil) dauertVoraussichtlichLaengerAlsEinJahr)
      (Wertung.nicht (Wertung.und (Wertung.ofBool durchElementarereignisOderBesondereUmstaende) grundZurAnnahmeUnzureichend)))

/-- **§ 80 Abs 1 Satz 3:** Die Anzeige hat binnen eines Monats nach Eintritt der Unterbrechung zu erfolgen. -/
def unterbrechungsanzeigeRechtzeitig (tag eintritt anzeige : Datum) : Option Wertung :=
  seit fassung80Alt tag (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate eintritt 1) anzeige)

/-- **§ 80 Abs 1 Satz 4:** Reichen die Vorkehrungen nicht oder sind sie nicht oder unvollständig getroffen, trägt die Behörde sie mit Bescheid auf.
    * @key 10007517/p80/abs1/satz4 -/
def vorkehrungenAufzutragen (tag : Datum) (angezeigteReichenNicht notwendigeNichtOderUnvollstaendig : Wertung) : Option Wertung :=
  seit fassung80Alt tag (Wertung.oder angezeigteReichenNicht notwendigeNichtOderUnvollstaendig)

/-- **§ 80 Abs 2:** Bei Unterbrechung durch Elementarereignisse oder besondere Umstände sofort anzeigen, wenn Grund zur Annahme besteht, dass die Vorkehrungen nicht reichen (auch wegen Umweltbelastung);
    die Anzeige geht an die Genehmigungsbehörde und, wenn das nicht die Bezirksverwaltungsbehörde ist, auch an diese.
    * @key 10007517/p80/abs2 -/
def elementarAnzeigepflicht (tag : Datum) (durchBesondereUmstaende : Bool) (grundZurAnnahmeUnzureichend : Wertung) : Option Wertung :=
  seit fassung80Alt tag (Wertung.und (Wertung.ofBool durchBesondereUmstaende) grundZurAnnahmeUnzureichend)

/-- Die Behörden, an die die Anzeige nach Abs 2 geht. -/
def elementarAnzeigeBehoerden (genehmigungsbehoerdeIstBezirksverwaltungsbehoerde : Bool) : Nat :=
  if genehmigungsbehoerdeIstBezirksverwaltungsbehoerde then 1 else 2

/-! ## § 80 Abs 3 Satz 3: Höchstdauer -/

/-- **§ 80 Abs 3 Satz 3:** Die Frist zur Inbetriebnahme darf insgesamt zehn (bis 29. Oktober 2026: sieben) Jahre nicht übersteigen.
    * @key 10007517/p80/abs3/satz3 -/
def verlaengerungZulaessig (tag genehmigung neuesEnde : Datum) : Option Bool :=
  seit fassung80Alt tag (Datum.le neuesEnde (Datum.plusJahre genehmigung (hoechstdauerJahre tag)))

/-! ## § 83: Auflassung -/

/-- **§ 83 Abs 1:** Wer die Anlage ganz oder teilweise auflassen will, trifft die Vorkehrungen gegen Gefährdung, Belästigung und Einwirkung.
    * @key 10007517/p83/abs1 -/
def auflassungsVorkehrungen (tag : Datum) (auflassungBeabsichtigt : Bool) (einwirkungDroht : Wertung) : Option Wertung :=
  seit fassung83 tag (Wertung.und (Wertung.ofBool auflassungBeabsichtigt) einwirkungDroht)

/-- **§ 83 Abs 2:** Beginn der Auflassung und Vorkehrungen sind vorher anzuzeigen; eine Anzeige am Tag des Beginns bleibt offen.
    * @key 10007517/p83/abs2 -/
def auflassungsanzeigeVorher (tag anzeige beginn : Datum) : Option Wertung :=
  seit fassung83 tag (if Datum.lt anzeige beginn then .ja else if anzeige == beginn then .offen else .nein)

/-- **§ 83 Abs 3:** Reichen die angezeigten Vorkehrungen nicht oder sind die nötigen nicht oder unvollständig getroffen, trägt die Behörde sie auf.
    * @key 10007517/p83/abs3 -/
def auflassungsAuftrag (tag : Datum) (angezeigteReichenNicht nichtOderUnvollstaendigGetroffen : Wertung) : Option Wertung :=
  seit fassung83 tag (Wertung.oder angezeigteReichenNicht nichtOderUnvollstaendigGetroffen)

/-- **§ 83 Abs 5:** Der Auflassende zeigt an, dass er die angezeigten oder aufgetragenen Vorkehrungen getroffen hat.
    * @key 10007517/p83/abs5 -/
def vollzugsanzeigeGeschuldet (tag : Datum) (angezeigtOderAufgetragen getroffen : Bool) : Option Bool :=
  seit fassung83 tag (angezeigtOderAufgetragen && getroffen)

/-- **§ 83 Abs 6 Satz 1:** Reichen die Vorkehrungen aus, so dass nichts weiter aufzutragen ist, stellt die Behörde das mit Bescheid fest.
    * @key 10007517/p83/abs6/satz1 -/
def feststellungsbescheidZuErlassen (tag : Datum) (vorkehrungenReichen weitereVorkehrungenAufzutragen : Wertung) : Option Wertung :=
  seit fassung83 tag (Wertung.und vorkehrungenReichen (Wertung.nicht weitereVorkehrungenAufzutragen))

/-- **§ 83 Abs 6 Satz 2:** Der Feststellungsbescheid ergeht innerhalb von drei Monaten nach der Anzeige (Abs 2) oder nach dem Auftrag (Abs 3), außer in begründeten Ausnahmefällen.
    * @key 10007517/p83/abs6/satz2 -/
def feststellungRechtzeitig (tag ausloesenderTag bescheid : Datum) (begruendeterAusnahmefall : Wertung) : Option Wertung :=
  seit fassung83 tag
    (Wertung.oder begruendeterAusnahmefall (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ausloesenderTag 3) bescheid))

/-- Die Folge des rechtskräftigen Feststellungsbescheids. -/
structure Auflassung where
  beendet : Bool
  genehmigungErloschen : Bool
  deriving DecidableEq, Repr

/-- **§ 83 Abs 6 Satz 3:** Mit Rechtskraft des Feststellungsbescheids ist die Auflassung beendet; die Genehmigung erlischt nur bei gänzlicher Auflassung.
    * @key 10007517/p83/abs6/satz3 -/
def auflassungsFolge (tag : Datum) (rechtskraft : Option Datum) (gaenzlich : Bool) : Option Auflassung :=
  seit fassung83 tag
    (match rechtskraft with
     | some r => let b := Datum.le r tag
       { beendet := b, genehmigungErloschen := b && gaenzlich }
     | none => { beendet := false, genehmigungErloschen := false })

/-! ## Sätze -/

/-- Genehmigt am 1. Dezember 2026 und nie begonnen: nach sechs Jahren noch gültig, nach mehr als sieben nicht. -/
theorem neue_siebenjahresfrist :
    erloschenWegenNichtaufnahme ⟨2032, 11, 30⟩ ⟨2026, 12, 1⟩ none ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2034, 12, 15⟩ ⟨2026, 12, 1⟩ none ohneVerlaengerung = some .ja := by decide

/-- Genehmigt am 2. März 2020, nie begonnen: Die fünf Jahre liefen 2025 ab; im Jahr 2026 nach dem Stichtag ist die Genehmigung erloschen. -/
theorem alte_frist_abgelaufen :
    erloschenWegenNichtaufnahme ⟨2026, 12, 25⟩ ⟨2020, 3, 2⟩ none ohneVerlaengerung = some .ja := by decide

/-- Genehmigt am 2. März 2023, nie begonnen: fünf Jahre noch offen, nach dem Ablauf der fünf, vor dem der sieben Jahre bleibt offen. -/
theorem laufende_frist_offen :
    erloschenWegenNichtaufnahme ⟨2027, 3, 2⟩ ⟨2023, 3, 2⟩ none ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2029, 3, 2⟩ ⟨2023, 3, 2⟩ none ohneVerlaengerung = some .offen := by decide

set_option maxRecDepth 10000 in
/-- Eine bewilligte Verlängerung hält die Genehmigung bis zu ihrem letzten Tag, auch für die alte Fassung; über die alte Höchstdauer von sieben Jahren hinaus bleibt es offen. -/
theorem verlaengerte_frist_haelt :
    erloschenWegenNichtaufnahme ⟨2026, 3, 2⟩ ⟨2019, 3, 4⟩ none ⟨some ⟨2026, 3, 2⟩, none, none⟩ = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2026, 3, 3⟩ ⟨2019, 3, 4⟩ none ⟨some ⟨2026, 3, 2⟩, none, none⟩ = some .ja ∧
    erloschenWegenNichtaufnahme ⟨2027, 3, 2⟩ ⟨2020, 3, 2⟩ none ⟨some ⟨2027, 3, 2⟩, none, none⟩ = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2027, 3, 3⟩ ⟨2020, 3, 2⟩ none ⟨some ⟨2027, 3, 2⟩, none, none⟩ = some .ja ∧
    erloschenWegenUnterbrechung ⟨2026, 12, 25⟩ ⟨2020, 12, 20⟩ true ⟨some ⟨2027, 12, 20⟩, none, none⟩ = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2023, 3, 2⟩ ⟨2016, 3, 2⟩ none ⟨some ⟨2026, 3, 2⟩, none, none⟩ = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2023, 3, 3⟩ ⟨2016, 3, 2⟩ none ⟨some ⟨2026, 3, 2⟩, none, none⟩ = some .offen ∧
    erloschenWegenNichtaufnahme ⟨2026, 3, 3⟩ ⟨2016, 3, 2⟩ none ⟨some ⟨2026, 3, 2⟩, none, none⟩ = some .ja := by decide

set_option maxRecDepth 10000 in
/-- Ein vor Ablauf gestellter, noch offener Antrag hemmt; ein verspäteter nicht. Nach der Abweisung bleibt für die Restzeit offen, danach ist sie abgelaufen. -/
theorem antrag_hemmt :
    erloschenWegenNichtaufnahme ⟨2026, 6, 1⟩ ⟨2021, 3, 2⟩ none ⟨none, some ⟨2026, 3, 2⟩, none⟩ = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2026, 6, 1⟩ ⟨2021, 3, 2⟩ none ⟨none, some ⟨2026, 3, 3⟩, none⟩ = some .ja ∧
    erloschenWegenNichtaufnahme ⟨2026, 5, 4⟩ ⟨2021, 3, 2⟩ none ⟨none, some ⟨2026, 2, 2⟩, some ⟨2026, 5, 4⟩⟩ = some .offen ∧
    erloschenWegenNichtaufnahme ⟨2026, 6, 1⟩ ⟨2021, 3, 2⟩ none ⟨none, some ⟨2026, 2, 2⟩, some ⟨2026, 5, 4⟩⟩ = some .offen ∧
    erloschenWegenNichtaufnahme ⟨2026, 6, 2⟩ ⟨2021, 3, 2⟩ none ⟨none, some ⟨2026, 2, 2⟩, some ⟨2026, 5, 4⟩⟩ = some .ja ∧
    erloschenWegenUnterbrechung ⟨2026, 12, 25⟩ ⟨2020, 12, 21⟩ true ⟨none, some ⟨2025, 12, 1⟩, none⟩ = some .nein := by decide

set_option maxRecDepth 10000 in
/-- Grenzen zum Antrag: welche Fristenden in Betracht kommen, ob er rechtzeitig war und was nach der Abweisung bleibt. -/
theorem grenze_antrag :
    gesetzlicheEnden ⟨2021, 3, 2⟩ ⟨2026, 10, 29⟩ = [⟨2026, 3, 2⟩] ∧
    gesetzlicheEnden ⟨2021, 10, 29⟩ ⟨2026, 10, 30⟩ = [⟨2026, 10, 29⟩] ∧
    gesetzlicheEnden ⟨2021, 10, 30⟩ ⟨2026, 10, 30⟩ = [⟨2026, 10, 30⟩, ⟨2028, 10, 30⟩] ∧
    gesetzlicheEnden ⟨2026, 10, 30⟩ ⟨2026, 10, 30⟩ = [⟨2033, 10, 30⟩] ∧
    antragRechtzeitig ⟨2026, 12, 25⟩ ⟨2023, 3, 2⟩ ⟨2028, 3, 1⟩ none = .ja ∧
    antragRechtzeitig ⟨2026, 12, 25⟩ ⟨2023, 3, 2⟩ ⟨2029, 3, 2⟩ none = .offen ∧
    antragRechtzeitig ⟨2026, 12, 25⟩ ⟨2023, 3, 2⟩ ⟨2030, 3, 6⟩ none = .nein ∧
    antragRechtzeitig ⟨2002, 7, 31⟩ ⟨1999, 3, 2⟩ ⟨2001, 3, 2⟩ none = .offen ∧
    erloschenNachFrist ⟨1995, 3, 2⟩ ⟨2001, 3, 2⟩ ⟨none, some ⟨2001, 2, 1⟩, none⟩ = .offen ∧
    erloschenNachFrist ⟨2023, 3, 2⟩ ⟨2029, 6, 1⟩ ⟨none, some ⟨2029, 3, 2⟩, none⟩ = .offen ∧
    erloschenNachFrist ⟨2023, 3, 2⟩ ⟨2030, 6, 4⟩ ⟨none, some ⟨2029, 3, 2⟩, some ⟨2030, 6, 3⟩⟩ = .offen ∧
    erloschenNachFrist ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ ⟨none, some ⟨2026, 2, 2⟩, some ⟨2026, 3, 2⟩⟩ = .ja := by decide

/-- Nach einem Brand mit ausreichenden Vorkehrungen bleibt die Monatsanzeige; greift Abs 2, entfällt sie. -/
theorem elementarereignis_nur_bei_abs2 :
    unterbrechungAnzuzeigen ⟨2026, 3, 2⟩ true .ja true .nein = some .ja ∧
    unterbrechungAnzuzeigen ⟨2026, 3, 2⟩ true .ja true .ja = some .nein ∧
    unterbrechungAnzuzeigen ⟨2026, 3, 2⟩ true .ja true .offen = some .offen := by decide

/-- Ohne Rechtskraft bleibt die Auflassung offen; mit Rechtskraft erlischt die Genehmigung nur bei gänzlicher Auflassung. -/
theorem auflassung_erst_rechtskraft :
    auflassungsFolge ⟨2026, 6, 1⟩ none true = some ⟨false, false⟩ ∧
    auflassungsFolge ⟨2026, 6, 1⟩ (some ⟨2026, 5, 1⟩) true = some ⟨true, true⟩ ∧
    auflassungsFolge ⟨2026, 6, 1⟩ (some ⟨2026, 5, 1⟩) false = some ⟨true, false⟩ := by decide

/-! ## Grenzfälle: jede Bedingung einzeln, beide Seiten der Schwellen -/

set_option maxRecDepth 4000 in
theorem grenze_erloeschen :
    let t : Datum := ⟨2026, 12, 25⟩
    let v : Datum := ⟨2002, 7, 31⟩
    erloschenWegenNichtaufnahme t ⟨2020, 3, 2⟩ none ohneVerlaengerung = some .ja ∧
    erloschenWegenNichtaufnahme t ⟨2020, 3, 2⟩ (some ⟨2022, 3, 2⟩) ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2025, 3, 2⟩ ⟨2020, 3, 2⟩ none ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2025, 3, 4⟩ ⟨2020, 3, 2⟩ none ohneVerlaengerung = some .ja ∧
    erloschenWegenNichtaufnahme ⟨2028, 3, 3⟩ ⟨2027, 3, 2⟩ none ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme v ⟨1990, 1, 1⟩ none ohneVerlaengerung = none ∧
    erloschenWegenUnterbrechung t ⟨2023, 3, 2⟩ true ohneVerlaengerung = some .nein ∧
    erloschenWegenUnterbrechung v ⟨1990, 1, 1⟩ true ohneVerlaengerung = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_unterbrechung :
    let t : Datum := ⟨2002, 8, 1⟩
    let v : Datum := ⟨2002, 7, 31⟩
    let e : Datum := ⟨2026, 3, 2⟩
    vorkehrungenNoetig t true .ja = some .ja ∧
    vorkehrungenNoetig t false .ja = some .nein ∧
    vorkehrungenNoetig t true .nein = some .nein ∧
    vorkehrungenNoetig v true .ja = none ∧
    unterbrechungAnzuzeigen t true .ja false .ja = some .ja ∧
    unterbrechungAnzuzeigen t false .ja false .nein = some .nein ∧
    unterbrechungAnzuzeigen t true .nein false .nein = some .nein ∧
    unterbrechungAnzuzeigen t true .ja true .nein = some .ja ∧
    unterbrechungAnzuzeigen v true .ja false .nein = none ∧
    unterbrechungsanzeigeRechtzeitig t e ⟨2026, 4, 2⟩ = some .ja ∧
    unterbrechungsanzeigeRechtzeitig t e ⟨2026, 4, 3⟩ = some .nein ∧
    unterbrechungsanzeigeRechtzeitig v e e = none ∧
    vorkehrungenAufzutragen t .ja .nein = some .ja ∧
    vorkehrungenAufzutragen t .nein .ja = some .ja ∧
    vorkehrungenAufzutragen t .nein .nein = some .nein ∧
    vorkehrungenAufzutragen v .ja .ja = none ∧
    elementarAnzeigepflicht t true .ja = some .ja ∧
    elementarAnzeigepflicht t false .ja = some .nein ∧
    elementarAnzeigepflicht t true .nein = some .nein ∧
    elementarAnzeigepflicht v true .ja = none ∧
    elementarAnzeigeBehoerden true = 1 ∧ elementarAnzeigeBehoerden false = 2 := by decide

set_option maxRecDepth 4000 in
theorem grenze_verlaengerung :
    let t : Datum := ⟨2002, 8, 1⟩
    let v : Datum := ⟨2002, 7, 31⟩
    let e : Datum := ⟨2026, 3, 2⟩
    hoechstdauerJahre ⟨2026, 10, 29⟩ = 7 ∧ hoechstdauerJahre ⟨2026, 10, 30⟩ = 10 ∧
    verlaengern t e e .ja .nein = some .ja ∧
    verlaengern t e e .nein .ja = some .ja ∧
    verlaengern t e e .nein .nein = some .nein ∧
    verlaengern t e ⟨2026, 3, 3⟩ .ja .ja = some .nein ∧
    verlaengern v e e .ja .ja = none ∧
    ablaufGehemmt e e .ja none = some .ja ∧
    ablaufGehemmt e e .nein none = some .nein ∧
    ablaufGehemmt e ⟨2026, 3, 3⟩ .ja none = some .nein ∧
    ablaufGehemmt e e .ja (some ⟨2026, 3, 3⟩) = some .ja ∧
    ablaufGehemmt e e .ja (some e) = some .nein ∧
    ablaufGehemmt v v .ja none = none ∧
    verlaengerungZulaessig e ⟨2020, 3, 2⟩ ⟨2027, 3, 2⟩ = some true ∧
    verlaengerungZulaessig e ⟨2020, 3, 2⟩ ⟨2027, 3, 3⟩ = some false ∧
    verlaengerungZulaessig v e e = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_auflassung :
    let t : Datum := ⟨1997, 7, 1⟩
    let v : Datum := ⟨1997, 6, 30⟩
    let e : Datum := ⟨2026, 3, 2⟩
    auflassungsVorkehrungen t true .ja = some .ja ∧
    auflassungsVorkehrungen t false .ja = some .nein ∧
    auflassungsVorkehrungen t true .nein = some .nein ∧
    auflassungsVorkehrungen v true .ja = none ∧
    auflassungsanzeigeVorher t ⟨2026, 3, 1⟩ e = some .ja ∧
    auflassungsanzeigeVorher t e e = some .offen ∧
    auflassungsanzeigeVorher t ⟨2026, 3, 3⟩ e = some .nein ∧
    auflassungsanzeigeVorher v e e = none ∧
    auflassungsAuftrag t .ja .nein = some .ja ∧
    auflassungsAuftrag t .nein .ja = some .ja ∧
    auflassungsAuftrag t .nein .nein = some .nein ∧
    auflassungsAuftrag v .ja .ja = none ∧
    vollzugsanzeigeGeschuldet t true true = some true ∧
    vollzugsanzeigeGeschuldet t false true = some false ∧
    vollzugsanzeigeGeschuldet t true false = some false ∧
    vollzugsanzeigeGeschuldet v true true = none ∧
    feststellungsbescheidZuErlassen t .ja .nein = some .ja ∧
    feststellungsbescheidZuErlassen t .nein .nein = some .nein ∧
    feststellungsbescheidZuErlassen t .ja .ja = some .nein ∧
    feststellungsbescheidZuErlassen v .ja .nein = none ∧
    feststellungRechtzeitig t e ⟨2026, 6, 2⟩ .nein = some .ja ∧
    feststellungRechtzeitig t e ⟨2026, 6, 3⟩ .nein = some .nein ∧
    feststellungRechtzeitig t e ⟨2026, 6, 3⟩ .ja = some .ja ∧
    feststellungRechtzeitig v e e .ja = none ∧
    auflassungsFolge e (some e) true = some ⟨true, true⟩ ∧
    auflassungsFolge e (some e) false = some ⟨true, false⟩ ∧
    auflassungsFolge e (some ⟨2026, 3, 3⟩) true = some ⟨false, false⟩ ∧
    auflassungsFolge e none true = some ⟨false, false⟩ ∧
    auflassungsFolge v none true = none := by decide

/-- Vor 2000 rechnet das Modell keine Werktage (`offen`); ein vor 2000 abgelaufenes Fristende ist abgelaufen. -/
theorem grenze_vor_2000 :
    abgelaufen ⟨1990, 1, 1⟩ ⟨1999, 1, 1⟩ 5 = .offen ∧
    abgelaufen ⟨1990, 1, 1⟩ ⟨1999, 12, 31⟩ 5 = .offen ∧
    abgelaufen ⟨1990, 1, 1⟩ ⟨2000, 1, 1⟩ 5 = .ja ∧
    abgelaufen ⟨1994, 12, 31⟩ ⟨2000, 1, 3⟩ 5 = .ja ∧
    abgelaufen ⟨1995, 1, 1⟩ ⟨2000, 1, 1⟩ 5 = .nein ∧
    abgelaufen ⟨1995, 1, 1⟩ ⟨2000, 1, 2⟩ 5 = .offen ∧
    abgelaufen ⟨1995, 6, 1⟩ ⟨2000, 1, 1⟩ 5 = .nein ∧
    abgelaufen ⟨2000, 1, 1⟩ ⟨2000, 6, 1⟩ 1 = .nein := by decide

set_option maxRecDepth 10000 in
/-- Die Stichtage des Übergangs und die Jahreszahlen, jede von beiden Seiten. -/
theorem grenze_uebergang :
    let t : Datum := ⟨2026, 12, 25⟩
    let g : Datum := ⟨2027, 3, 2⟩
    abgelaufenUebergang ⟨2021, 10, 29⟩ t 5 7 = .ja ∧
    abgelaufenUebergang ⟨2021, 10, 30⟩ t 5 7 = .offen ∧
    abgelaufenUebergang ⟨2022, 1, 3⟩ ⟨2030, 1, 7⟩ 5 7 = .ja ∧
    abgelaufenUebergang ⟨2026, 10, 30⟩ ⟨2032, 1, 7⟩ 5 7 = .nein ∧
    erloschenWegenNichtaufnahme t ⟨2020, 3, 2⟩ (some ⟨2026, 1, 7⟩) ohneVerlaengerung = some .ja ∧
    erloschenWegenNichtaufnahme t ⟨2020, 3, 2⟩ (some ⟨2024, 6, 3⟩) ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2024, 6, 3⟩ ⟨2020, 3, 2⟩ none ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2035, 1, 8⟩ g (some ⟨2034, 1, 5⟩) ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2035, 1, 8⟩ g (some ⟨2034, 6, 1⟩) ohneVerlaengerung = some .ja ∧
    erloschenWegenNichtaufnahme ⟨2033, 12, 1⟩ g none ohneVerlaengerung = some .nein ∧
    erloschenWegenNichtaufnahme ⟨2034, 6, 1⟩ g none ohneVerlaengerung = some .ja ∧
    erloschenWegenUnterbrechung t ⟨2020, 3, 2⟩ true ohneVerlaengerung = some .ja ∧
    erloschenWegenUnterbrechung t ⟨2020, 3, 2⟩ false ohneVerlaengerung = some .nein ∧
    erloschenWegenUnterbrechung ⟨2024, 6, 3⟩ ⟨2020, 3, 2⟩ true ohneVerlaengerung = some .nein ∧
    erloschenWegenUnterbrechung ⟨2033, 12, 1⟩ g true ohneVerlaengerung = some .nein ∧
    erloschenWegenUnterbrechung ⟨2034, 6, 1⟩ g true ohneVerlaengerung = some .ja ∧
    erloschenWegenUnterbrechung ⟨2025, 9, 1⟩ ⟨2020, 3, 2⟩ true ohneVerlaengerung = some .ja ∧
    auflassungsFolge ⟨1997, 7, 1⟩ none true = some ⟨false, false⟩ := by decide

end AustrianLawLean.GewO.Erloeschen80
