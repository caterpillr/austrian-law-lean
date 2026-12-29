import AustrianLawLean.Grundlagen.Fristende

/-!
# Verwaltungsvollstreckungsgesetz 1991: Zwangsstrafen, Haft, Kosten und Fristen

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Gesamtfassung des Verwaltungsvollstreckungsgesetzes 1991
(VVG, BGBl. Nr. 53/1991, Gesetzesnummer 10005772) in der Fassung, die am 29. Dezember 2026 gilt. Die Dokumentnummern der
zitierten Bestimmungen: § 5 in der geltenden Fassung `NOR40242646` (ab 1. Jänner 2022) und in der Fassung vom 5. Jänner 2008
bis 31. Dezember 2021 `NOR40095510`; § 10a `NOR40242650`; § 11 `NOR40148246`; § 13 `NOR40242649`. Die Dokumentnummern von § 2
(`NOR40132455`), § 3 (`NOR40148239`), § 7 (`NOR40148240`) und § 10 (`NOR40242648`) sind im RIS geführt, aber nicht im Zwischenspeicher.

Zitate (Wortlaut der geltenden Fassung):
* **§ 5 Abs 1:** „Die Verpflichtung zu einer Duldung oder Unterlassung oder zu einer Handlung, die sich wegen ihrer eigentümlichen
  Beschaffenheit nicht durch einen Dritten bewerkstelligen lässt, wird dadurch vollstreckt, dass der Verpflichtete von der
  Vollstreckungsbehörde durch Geldstrafen oder durch Haft bis zur Gesamtdauer von einem Jahr zur Erfüllung seiner Pflicht
  angehalten wird.“
* **§ 5 Abs 3:** „Soweit in den Verwaltungsvorschriften nicht anderes bestimmt ist, dürfen die Zwangsmittel in jedem einzelnen Fall
  an Geld den Betrag von 2 000 Euro, an Haft die Dauer von vier Wochen nicht übersteigen. Das Zwangsmittel der Haft darf überdies
  nur angedroht und verhängt werden, wenn und soweit dies nicht zum Zweck der Haft außer Verhältnis steht.“
* **§ 5 Abs 4:** „Die Vollstreckung durch Geldstrafen als Zwangsmittel ist auch gegen juristische Personen mit Ausnahme der
  Körperschaften des öffentlichen Rechts und eingetragene Personengesellschaften zulässig.“
* **§ 11 Abs 3:** „Dieser darf 10% der bei der Vollstreckung im übrigen anfallenden Barauslagen nicht übersteigen.“ (Gemeint ist der
  angemessene Beitrag zum Personal- und Sachaufwand der Vollstreckungsbehörde bei der Ersatzvornahme.)
* **§ 11 Abs 4:** „Diese Kosten sind jedenfalls angemessen, wenn sie jährlich den jeweils geltenden Basiszinssatz um nicht mehr als 2%
  übersteigen. Maßgebend ist der Zeitpunkt der Erlassung der Vollstreckungsverfügung.“
* **§ 10a Abs 3:** „Die Entscheidung des Verwaltungsgerichtes über die Fortsetzung der Haft hat binnen einer Woche zu ergehen, es sei
  denn, die Anhaltung des Verpflichteten hätte vorher geendet.“
* **§ 10a Abs 4:** „Soll ein Verpflichteter länger als vier Monate durchgehend in Haft angehalten werden, so ist die Verhältnismäßigkeit
  der Anhaltung nach dem Tag, an dem das vierte Monat überschritten wurde, und danach alle vier Wochen vom Verwaltungsgericht zu
  überprüfen.“
* **§ 13 Abs 8 (Inkrafttreten):** „§ 5 Abs. 1 und 3, § 6 Abs. 2, § 10 Abs. 1, § 10a und § 14a samt Überschrift in der Fassung des
  Bundesgesetzes BGBl. I Nr. 14/2022 treten mit 1. Jänner 2022 in Kraft.“
* **§ 10 Abs 1:** „Auf das Vollstreckungsverfahren sind, soweit sich aus diesem Bundesgesetz nicht anderes ergibt, der I. Teil, […]
  des AVG sinngemäß anzuwenden.“ Damit gilt § 33 Abs 2 AVG (Verschiebung eines Fristendes auf einen freien Tag) für die Fristen
  dieses Gesetzes, soweit keine andere Regel gilt; das ist eine Lesart, weil der Verweis den I. Teil nennt und § 33 dort steht.

## Geltungsbeginn

* Die Fassung vom 5. Jänner 2008 bis 31. Dezember 2021 (`NOR40095510`) setzt 726 Euro je Fall und vier Wochen Haft; das Modell
  rechnet sie für Tage in diesem Zeitraum. Der Höchstbetrag von 2 000 Euro gilt ab 1. Jänner 2022 (§ 5 Abs 3, BGBl. I Nr. 14/2022),
  ebenso die Gesamtdauer der Haft von einem Jahr (§ 5 Abs 1). Für Tage vor dem 5. Jänner 2008 nennt das Modell keinen Betrag (`none`);
  die dortige Fassung ist nicht gelesen. Die Kopfdaten einer weiteren Fassung im RIS (1. 1. 2022 bis 31. 12. 2021) widersprechen sich;
  sie wird nicht verwendet.
* Der Zeitpunkt, zu dem ein Zwangsmittel angedroht wurde, bestimmt die anwendbare Fassung. Das Modell nimmt den Tag der Androhung als
  Stichtag (`Datum`-Argument), nicht den Tag des Bescheides.

## Rechtsprechung

Keine Abfrage zu diesem Gesetz wurde in dieses Modul übernommen (Vwgh und Lvwg werden im Zwischenspeicher nicht geprüft). Die
Judikatur ist `nicht abgefragt`; das Modell bildet keinen Rechtssatz ab.

## Lesarten

* **Vier Wochen** (§ 5 Abs 3 Satz 2) als 28 Tage: `haftDauerZulaessig` zählt Kalendertage ab dem Tag des Beginns.
* **Ein Jahr** der Gesamtdauer (§ 5 Abs 1, seit 2022) als Datum, das bis zum gleichen Tag des Folgejahres reicht (Klemmregel der
  Monatsrechnung, `Datum.plusJahre`). Vor 2022 `offen`.
* **Die Frist von einer Woche** (§ 10a Abs 3) beginnt am Tag nach dem Eingang (§ 32 Abs 2 AVG, Lesart) und endet nach
  § 33 Abs 2 AVG am nächsten Werktag, wenn der rechnerische Tag frei ist (`Fristende.rechtzeitigMitOderOhneVerschiebung`).
* **„Nicht anderes bestimmt“** (§ 5 Abs 3): Ob eine Verwaltungsvorschrift einen anderen Höchstbetrag setzt, sieht das Modell nicht;
  deshalb ist das Ergebnis `offen`, solange die Eingabe nicht `nein` ist.

## Befunde

* **Ein Höchstbetrag mit Stichtag.** `zwangsgeldHoechstCent` gibt für Tage ab 1. Jänner 2022 `some 200000` (2 000 Euro) und sonst
  `none` aus. Ein Modell, das den heutigen Betrag auf alte Fälle anwendet, wäre falsch: `zwangsgeld_vor_2022`.
* **Haft seit 2008.** Die Fassung von 2008 bis 2021 nennt die Haft als Zwangsmittel (`haftAlsZwangsmittelZulaessig`); davor `offen`.
* **Verhältnismäßigkeit und Ausnahme.** Die Haft ist nur zulässig, wenn sie nicht außer Verhältnis steht (`verhaeltnismaessig`
  als Eingabe). Eine Haft über vier Monate ist nach § 10a Abs 4 zu prüfen, außer eine Beschwerde ist schon eingebracht
  (`ueberpruefungFaellig`, Eingabe `beschwerde`).
* **Juristische Personen.** § 5 Abs 4 nennt die Geldstrafe gegen juristische Personen des Privatrechts; für Körperschaften des
  öffentlichen Rechts und eingetragene Personengesellschaften trifft der Satz keine Aussage (`offen`, kein `nein`).

## Nicht modelliert

* § 1 (Zuständigkeit der Bezirksverwaltungsbehörde und der Landespolizeidirektionen), § 1a (Einleitung von Amts wegen oder auf Antrag),
  § 3 Abs 1 bis 3 (Eintreibung durch das Gericht nach der EO), § 4 Abs 2 (Vorauszahlung der Kosten), § 6 (Verteilung der Geldstrafen,
  Vollzug der Haft), § 9 (Organe der Vollstreckung), § 10 Abs 2 (fehlende aufschiebende Wirkung der Beschwerde), § 10a Abs 1 und 2
  (Beschwerde gegen die Haft), § 11 Abs 1, 2 und 4 Satz 1 (Kostentragung), § 12 (besondere Zwangsbefugnisse nach anderen Gesetzen).
* § 5 Abs 2 (Androhung, Stufung der Zwangsmittel) als Ablauf, nicht als Rechenregel.
* § 10a Abs 3 Satz 2 (Hemmung der Entscheidungsfrist bei einem Mängelauftrag nach § 13 Abs 3 AVG): nicht gerechnet; die Frist ist dann länger.
* Die Fassungen vor 2022 (Höchstbetrag und Verfahren) sowie die Verwaltungsvorschriften, die § 5 Abs 3 abweichend regeln können.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 5, 7, 10, 10a, 11 VVG 1991 | `zwangsgeld_betrag_grenze`, `haft_grenze_2008`, `finanzierung_grenze`, `entscheidung_wochenende`

namespace AustrianLawLean.VVG.Zwangsmittel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ist ein Umstand notwendige Bedingung (`darf nur`, `nur wenn`, `setzt voraus`): fehlt er (`nein`), ist die
    Befugnis ausgeschlossen; ist er erfüllt (`ja`), ist es nicht schon `ja`, sondern nur nicht ausgeschlossen (`offen`).
    Wie in `Grundlagen.Wertung`: `offen` bleibt `offen`. -/
def notwendig (bedingung : Wertung) : Wertung :=
  match bedingung with
  | .nein => .nein
  | _ => .offen

/-- Der Tag, ab dem die Fassung mit 2 000 Euro und Gesamtdauer gilt (§ 13 Abs 8, BGBl. I Nr. 14/2022). -/
def fassungAb2022 : Datum := ⟨2022, 1, 1⟩

/-- Der Tag, ab dem die Fassung mit Haft und 726 Euro gilt (`NOR40095510`, 5. Jänner 2008). -/
def fassungAb2008 : Datum := ⟨2008, 1, 5⟩

/-- § 5 Abs 3 Satz 1: der Höchstbetrag eines Zwangsgeldes je Fall in Cent. Stichtag ist der Tag der Androhung; ab 1. Jänner 2022 (200 000 Cent).
    Für frühere Tage `none`: die Fassung bis 31. 12. 2021 (726 Euro) ist nicht vollständig gelesen. -/
def zwangsgeldHoechstCent (stichtag : Datum) : Option Nat :=
  if Datum.le fassungAb2022 stichtag then some 200000
  else if Datum.le fassungAb2008 stichtag && Datum.le stichtag ⟨2021, 12, 31⟩ then some 72600
  else none

/-- § 5 Abs 3 Satz 1 mit Vorbehalt: Ist ein Betrag `betrag` (Cent) zulässig, wenn `anderesBestimmt` die Verwaltungsvorschrift
    bezeichnet (`anderesBestimmt = ja`: ein anderer Höchstbetrag gilt, Ergebnis `offen`) und ohne solche Vorschrift (`nein`) die
    Obergrenze gilt? Bis zur Obergrenze `offen` (notwendige Bedingung: § 2 Abs 1, § 5 Abs 2 bleiben), darüber `nein`. Für Tage ohne
    bekannten Betrag `offen`. -/
def zwangsgeldBetragZulaessig (tag : Datum) (betrag : Nat) (anderesBestimmt : Wertung) : Wertung :=
  match zwangsgeldHoechstCent tag with
  | none => .offen
  | some hoechst =>
    match anderesBestimmt with
    | .nein => if betrag ≤ hoechst then .offen else .nein
    | _ => .offen

/-- § 5 Abs 1: Haft als Zwangsmittel. Ab 5. Jänner 2008 `ja` (Fassung `NOR40095510` nennt sie), davor `offen` (nicht gelesen). -/
def haftAlsZwangsmittelZulaessig (stichtag : Datum) : Wertung :=
  if Datum.le fassungAb2008 stichtag then .ja else .offen

/-- § 5 Abs 3 Satz 2 (in beiden Fassungen vier Wochen): Die Haft dauert höchstens vier Wochen. Die Verwaltungsvorschrift (‚soweit … nicht anderes
    bestimmt‘ ist hier nicht berücksichtigt (Vorbehalt, siehe `zwangsgeldBetragZulaessig`). Lesart: vier Wochen sind 28 Kalendertage ab dem Beginn (`Datum.plusTage`).
    Ergebnis `ja` bis zum 28. Tag, `nein` danach. -/
def haftDauerZulaessig (beginn ende : Datum) : Bool :=
  Datum.le ende (beginn.plusTage 28)

/-- § 5 Abs 1 (Fassung ab 1. 1. 2022): Die Gesamtdauer der Haft ist höchstens ein Jahr. Lesart: Das Ende liegt nicht nach dem gleichen
    Tag des Folgejahres (Klemmregel der Monatsrechnung). Für Haft vor 2022 `offen`, weil die Fassung 2008 bis 2021 nicht auf die Gesamtdauer
    geprüft ist. -/
def haftGesamtZulaessig (stichtag beginn ende : Datum) : Wertung :=
  if Datum.le fassungAb2022 stichtag then
    (if Datum.le ende (beginn.plusJahre 1) then .ja else .nein)
  else .offen

/-- § 5 Abs 3 Satz 2 („wenn und soweit“): Die Haft ist nur zulässig, wenn sie nicht außer Verhältnis zum Zweck steht.
    Notwendige Bedingung; die Verhältnismäßigkeit ist eine Eingabe. -/
def haftAngedrohtZulaessig (verhaeltnismaessig : Wertung) : Wertung :=
  notwendig verhaeltnismaessig

/-- § 10a Abs 4: Eine Haft, die länger als vier Monate durchgehend dauert, ist ab dem Tag nach dem vierten Monat zu überprüfen.
    `true`, wenn der Tag `tag` nach dem Ende des vierten Monats liegt; nicht, wenn schon eine Beschwerde nach Abs 1 eingebracht ist
    (`beschwerde`, letzter Satz von Abs 4). Lesart: Die Haft dauert ununterbrochen seit `beginn`. -/
def ueberpruefungFaellig (beginn tag : Datum) (beschwerde : Bool) : Bool :=
  !beschwerde && Datum.lt (beginn.plusMonate 4) tag

/-- § 5 Abs 4: Geldstrafe gegen eine Person, nach der Art des Verpflichteten. Natürliche Personen: § 5 Abs 1 (`ja`). Juristische
    Personen des Privatrechts: § 5 Abs 4 (`ja`). Körperschaften des öffentlichen Rechts und eingetragene Personengesellschaften:
    der Satz nennt sie als Ausnahme, aber sagt nicht, dass Geldstrafen gegen sie unzulässig sind (`offen`, kein `nein`). -/
inductive Akteur where
  | natuerlichePerson
  | juristischePersonPrivatrecht
  | koerperschaftOeffentlichRecht
  | eingetragenePersonengesellschaft
  deriving DecidableEq, Repr

def geldstrafeZulaessig : Akteur → Wertung
  | .natuerlichePerson => .ja
  | .juristischePersonPrivatrecht => .ja
  | .koerperschaftOeffentlichRecht => .offen
  | .eingetragenePersonengesellschaft => .offen

/-- § 2 Abs 2: Geldleistungen dürfen nur insoweit zwangsweise eingebracht werden, als der notwendige Unterhalt nicht gefährdet
    wird. Notwendige Bedingung: `unterhaltNichtGefaehrdet` (Eingabe). -/
def geldZwangZulaessig (unterhaltNichtGefaehrdet : Wertung) : Wertung :=
  notwendig unterhaltNichtGefaehrdet

/-- § 7 Satz 1: unmittelbarer Zwang nur, wenn dies auf andere Weise nicht oder nicht rechtzeitig möglich ist, und nur, soweit
    die Gesetze nichts anderes bestimmen. Eingabe `andereWegRechtzeitigMoeglich`: ob ein anderer Weg noch rechtzeitig möglich ist
    (`ja` schließt den unmittelbaren Zwang aus, die Eingabe muss also „rechtzeitig“ mitprüfen). -/
def unmittelbarerZwangZulaessig (andereWegRechtzeitigMoeglich : Wertung) : Wertung :=
  match andereWegRechtzeitigMoeglich with
  | .ja => .nein
  | _ => .offen

/-- § 4 Abs 1: Ersatzvornahme nach vorheriger Androhung. Notwendige Bedingung: `angedroht` (Eingabe). -/
def ersatzvornahmeZulaessig (angedroht : Wertung) : Wertung :=
  notwendig angedroht

/-- § 11 Abs 3: Der Beitrag zum Personal- und Sachaufwand darf 10 % der Barauslagen nicht übersteigen. Beträge in Cent;
    `beitrag * 10 ≤ barauslagen` ist die Kreuzmultiplikation. Die Grenze gilt genau: 10 % sind zulässig, 10 % plus ein Cent nicht. -/
def ersatzBeitragZulaessig (beitrag barauslagen : Nat) : Bool :=
  beitrag * 10 ≤ barauslagen

/-- § 11 Abs 4 Satz 2: Die Finanzierungskosten sind „jedenfalls angemessen“, wenn sie den Basiszinssatz um höchstens 2 Prozentpunkte
    übersteigen. Zinssätze in 1/100 Prozent (`basis`, `zins`). Das ist eine hinreichende Bedingung: `ja`, wenn sie gilt; sonst
    `offen`, weil der Satz die Kosten nicht als unangemessen erklärt. Maßgebend ist der Basiszinssatz am Tag der Erlassung. -/
def finanzierungskostenJedenfallsAngemessen (basis zins : Nat) : Wertung :=
  if zins ≤ basis + 200 then .ja else .offen

/-- COVID-19: Die Fristen des Verwaltungsverfahrens waren vom 22. März bis 30. April 2020 gehemmt (COVID-19-Verwaltungsrechtliches
    Begleitgesetz; Lesart, hier nicht gegen die Fassung geprüft). Berührt eine Frist diesen Zeitraum, ist das Ergebnis `offen`. -/
def covidHemmungBeruehrt (beginn tag ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && Datum.le tag (ende.plusTage 40)

/-- § 10 Abs 1 mit § 33 Abs 2 AVG (Lesart, siehe Kopf): Eine Frist von einer Woche (§ 10a Abs 3) ist rechtzeitig,
    wenn die Entscheidung am Tag `tag` ergeht; das rechnerische Ende wird nach `Fristende` ermittelt. -/
def entscheidungRechtzeitig (eingang tag : Datum) (anhaltungEndeVorher : Bool) : Wertung :=
  let w := Fristende.rechtzeitigMitOderOhneVerschiebung (eingang.plusTage 7) tag
  if anhaltungEndeVorher then .offen
  else if covidHemmungBeruehrt eingang tag (eingang.plusTage 7) && w = .nein then .offen else w

/-! ## Beispiele und Sätze -/

/-- § 5 Abs 3: Die Höchstbeträge beginnen mit dem 1. Jänner 2022 und sind davor nicht bekannt. -/
theorem zwangsgeld_vor_2022 : zwangsgeldHoechstCent ⟨2021, 12, 31⟩ = some 72600 ∧ zwangsgeldHoechstCent ⟨2008, 1, 4⟩ = none := by decide

/-- Der letzte Tag vor dem Stichtag hat keinen Betrag; der erste hat 2 000 Euro. -/
theorem zwangsgeld_grenze_2022 :
    zwangsgeldHoechstCent ⟨2021, 12, 31⟩ = some 72600 ∧ zwangsgeldHoechstCent ⟨2022, 1, 1⟩ = some 200000 := by decide

/-- Nicht-Leerheit: 2 000 Euro je Fall sind ab 1. Jänner 2022 zulässig, 2 000,01 Euro nicht. -/
theorem zwangsgeld_betrag_grenze :
    zwangsgeldBetragZulaessig ⟨2022, 3, 1⟩ 200000 .nein = .offen ∧
    zwangsgeldBetragZulaessig ⟨2022, 3, 1⟩ 200001 .nein = .nein := by decide

/-- Eine Verwaltungsvorschrift kann den Betrag anders bestimmen: dann ist ein Betrag über 2 000 Euro nicht `nein`, sondern `offen`. -/
theorem zwangsgeld_vorschrift_offen :
    zwangsgeldBetragZulaessig ⟨2022, 3, 1⟩ 300000 .ja = .offen := by decide

/-- Vor 2008 ist kein Betrag bekannt: `offen`, nicht `nein`. Ab 2008 gilt 726 Euro: 100 000 Cent sind nicht zulässig. -/
theorem zwangsgeld_vor_2022_offen :
    zwangsgeldBetragZulaessig ⟨2007, 6, 1⟩ 100000 .nein = .offen ∧ zwangsgeldBetragZulaessig ⟨2021, 6, 1⟩ 100000 .nein = .nein := by decide

/-- Die Haft als Zwangsmittel ist ab dem 5. Jänner 2008 genannt. Davor `offen`. -/
theorem haft_grenze_2008 :
    haftAlsZwangsmittelZulaessig ⟨2008, 1, 4⟩ = .offen ∧ haftAlsZwangsmittelZulaessig ⟨2008, 1, 5⟩ = .ja := by decide

/-- Vier Wochen: Ende am 28. Tag ab Beginn zulässig, am 29. Tag nicht. -/
theorem haft_vier_wochen_grenze :
    haftDauerZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ = true ∧ haftDauerZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = false := by decide

/-- Ein Jahr Gesamtdauer: Ende am gleichen Tag des Folgejahres zulässig, einen Tag später nicht. -/
theorem haft_jahr_grenze :
    haftGesamtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ haftGesamtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    haftGesamtZulaessig ⟨2019, 3, 1⟩ ⟨2019, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen := by decide

/-- Die Prüfung nach § 10a Abs 4 beginnt nach dem vierten Monat: am 1. Juli 2026 (Haft seit 1. März) noch nicht, am 2. Juli schon. -/
theorem ueberpruefung_grenze :
    ueberpruefungFaellig ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ false = false ∧ ueberpruefungFaellig ⟨2026, 3, 1⟩ ⟨2026, 7, 2⟩ false = true ∧
    ueberpruefungFaellig ⟨2026, 3, 1⟩ ⟨2026, 7, 2⟩ true = false := by decide

/-- Nicht-Leerheit der Geldstrafe nach Akteur: die Ausnahme des § 5 Abs 4 ist `offen`, die Regel `ja`. -/
theorem geldstrafe_akteure :
    geldstrafeZulaessig .natuerlichePerson = .ja ∧ geldstrafeZulaessig .eingetragenePersonengesellschaft = .offen := by decide

/-- § 2 Abs 2: Ist der Unterhalt gefährdet (`nein` bei „nicht gefährdet“), ist die Zwangseintreibung nicht zulässig; sonst bleibt sie `offen`. -/
theorem unterhalt_gefaehrdet : geldZwangZulaessig .nein = .nein ∧ geldZwangZulaessig .ja = .offen := by decide

/-- § 7: Wenn eine andere Weise möglich ist, ist unmittelbarer Zwang ausgeschlossen. -/
theorem unmittelbar_nur_ohne_anderen_weg : unmittelbarerZwangZulaessig .ja = .nein ∧ unmittelbarerZwangZulaessig .nein = .offen := by decide

/-- § 11 Abs 3 an der Grenze: 10 % der Barauslagen (100 Cent von 1 000) zulässig, 101 Cent nicht. -/
theorem ersatzbeitrag_grenze : ersatzBeitragZulaessig 100 1000 = true ∧ ersatzBeitragZulaessig 101 1000 = false := by decide

/-- § 11 Abs 4 Satz 2: Basiszins 1,25 %, Finanzierungskosten 3,25 % sind jedenfalls angemessen; 3,26 % nicht mehr „jedenfalls“. -/
theorem finanzierung_grenze :
    finanzierungskostenJedenfallsAngemessen 125 325 = .ja ∧ finanzierungskostenJedenfallsAngemessen 125 326 = .offen := by decide

/-- Der Satz nennt nur eine hinreichende Bedingung: über der Grenze folgt daraus nichts Negatives (`offen`, nie `nein`). -/
theorem finanzierung_nie_nein (basis zins : Nat) : finanzierungskostenJedenfallsAngemessen basis zins ≠ .nein := by
  unfold finanzierungskostenJedenfallsAngemessen
  split <;> simp

/-- Eine Woche ab Eingang: am siebten Tag noch rechtzeitig (wenn kein freier Tag das Ende verschiebt). Der 4. Juli 2026 ist ein Samstag,
    der 5. Juli ein Sonntag; ein Eingang am 27. Juni 2026 endet rechnerisch am 4. Juli und wird nach § 33 Abs 2 AVG auf den Montag
    verschoben: `offen` zwischen beiden Tagen. -/
theorem entscheidung_wochenende :
    entscheidungRechtzeitig ⟨2026, 6, 27⟩ ⟨2026, 7, 3⟩ false = .ja ∧
    entscheidungRechtzeitig ⟨2026, 6, 27⟩ ⟨2026, 7, 6⟩ false = .offen ∧
    entscheidungRechtzeitig ⟨2026, 6, 27⟩ ⟨2026, 7, 7⟩ false = .nein := by decide

end AustrianLawLean.VVG.Zwangsmittel
