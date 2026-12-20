import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Diversion
import AustrianLawLean.Grundlagen.Datum

/-!
# Höchstdauer der Untersuchungshaft (§ 178 StPO) und das Ende der Haftfristen (§ 175 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 178 (`NOR40164026`).

Das Modul rechnet, **wie lange die Untersuchungshaft bis zum Beginn der Hauptverhandlung höchstens dauern darf** (§ 178 Abs 1: zwei Monate bei bloßer Verdunkelungsgefahr, sonst sechs Monate bei Vergehen, ein Jahr
bei Verbrechen, zwei Jahre bei Verbrechen mit mehr als fünfjähriger Strafdrohung), **wann sie über sechs Monate hinaus aufrechterhalten werden darf** (Abs 2), **wie lange eine neuerliche Haft zur
Durchführung der Hauptverhandlung höchstens dauern darf** (Abs 3) und **wann die Fristen enden**: die Höchstdauer und, als Brücke zu `StPO.Haft`, die Haftfristen des § 175 Abs 2 (14 Tage, ein Monat, zwei Monate; `Haft.haftfrist`).
Fristen nach Tagen rechnet `StPO.Fristberechnung84`; für Fristen nach Monaten und Jahren sagt § 84 nur, dass das Fristende nach Z 5 auf den nächsten Werktag rückt, nicht, ob es für die Höchstdauer gilt: Das Ergebnis führt beide Enden
(`Ende`, wie bei `StPO.AntragEinstellung.endeMitOderOhneVerschiebung`).

Zitate:
* **§ 178 StPO:**
  * § 178 Abs 1 Satz 1: „Bis zum Beginn der Hauptverhandlung darf die Untersuchungshaft folgende Fristen nicht übersteigen:“
  * § 178 Abs 1 Z 1: „zwei Monate, wenn der Beschuldigte nur aus dem Grunde der Verdunkelungsgefahr (§ 173 Abs. 2 Z 2), im Übrigen“
  * § 178 Abs 1 Z 2: „sechs Monate, wenn er wegen des Verdachts eines Vergehens, ein Jahr, wenn er wegen des Verdachts eines Verbrechens und zwei Jahre, wenn er wegen des Verdachts eines Verbrechens, das mit einer fünf Jahre übersteigenden Freiheitsstrafe bedroht ist, angehalten wird.“
  * § 178 Abs 2: „Über sechs Monate hinaus darf die Untersuchungshaft jedoch nur dann aufrecht erhalten werden, wenn dies wegen besonderer Schwierigkeiten oder besonderen Umfangs der Ermittlungen im Hinblick auf das Gewicht des Haftgrundes unvermeidbar ist.“
  * § 178 Abs 3: „Muss ein wegen Fristablaufs freigelassener Angeklagter zum Zweck der Durchführung der Hauptverhandlung neuerlich in Haft genommen werden, so darf dies jeweils höchstens für die Dauer von sechs weiteren Wochen geschehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 178: 10 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.

* **OGH RS0129060** (`ECLI:AT:OGH0002:2013:RS0129060`, 13Os91/13a; 2025-11-12; zu § 178 Abs 2): »Die Untersuchungshaft darf nur bei besonderer Schwierigkeit oder besonderem Umfang der Ermittlungen wegen der dem Haftbeschluss zugrunde liegenden Tatvorwürfe über sechs Monate hinaus aufrecht erhalten werden. Die Überschreitung dieser Frist kann daher nicht darauf gestützt werden, dass die in § 178 Abs 2 StPO genannten Ermittlungserschwernisse nur in Bezug auf ein Verhalten vorliegen, das nicht dem Untersuchungshaftkalkül unterliegt (hier: mangelnder dringender Tatverdacht).«
  Gerechnet in `schwierigkeitMassgeblich`: Die besondere Schwierigkeit oder der besondere Umfang der Ermittlungen zählt nur, soweit sie die Tatvorwürfe betreffen, die dem Haftbeschluss zugrunde liegen (dem Haftkalkül unterliegen); eine Schwierigkeit bei einem Verhalten ohne dringenden Tatverdacht zählt nicht.
* **OGH RS0125949** (`ECLI:AT:OGH0002:2010:RS0125949`, 11Os71/10s; 2017-05-30; zu § 178 Abs 1 und 2): »Die Fristen des § 178 Abs 1 und 2 StPO gelten nur bis zum Beginn der Hauptverhandlung. Danach ist die Dauer der Untersuchungshaft nur mehr am Verhältnismäßigkeitsgebot (§ 177 Abs 1 StPO) zu messen.«
  Gerechnet in `fristenGelten`: Die Fristen des Abs 1 und 2 gelten nur bis zum Beginn der Hauptverhandlung; danach bleibt die Verhältnismäßigkeit (§ 177 Abs 1).
* **OLG Linz RL0000157** (`ECLI:AT:OLG0459:2015:RL0000157`, 8Bs8/15f; 2015-01-26; zu § 178 Abs 1 Z 2 mit § 173 Abs 1 letzter Satz): »Zeitliche Nähe zum Ablauf der Höchstfrist des § 178 Abs 1 Z 2 StPO ist bei der Verhältnismäßigkeitsprüfung des § 173 Abs 1 letzter Satz StPO nicht in Anschlag zu bringen.«
  Gerechnet in `gesichtspunktBeiVerhaeltnismaessigkeit`: Die zeitliche Nähe zum Ablauf der Höchstfrist ist bei der Verhältnismäßigkeitsprüfung nicht in Anschlag zu bringen (ausgeschlossen als Gesichtspunkt; der Rechtssatz sagt nichts über andere Gesichtspunkte). Der Rechtssatz stammt vom OLG Linz (zweite Instanz) und zitiert die Verhältnismäßigkeitsbestimmung des § 173 Abs 1 letzter Satz.

Gelesen und nicht übernommen:
* RS0133154 (OGH): Die Bejahung oder Verneinung der Voraussetzungen für eine Fristüberschreitung nach Abs 2 fällt in den Bereich gebundenen Ermessens. Das ordnet die Entscheidung ein, ohne eine Rechenregel zu enthalten; die Wertungen gehen als Eingaben in `ueberSechsMonateZulaessig` ein.
* RS0098035 (OGH): nennt die Bestimmung in der früheren Zählung (§ 193 Abs 5 alt); der Inhalt (die zeitliche Beschränkung entfällt mit Beginn der Hauptverhandlung endgültig, auch bei Vertagung und Zurückverweisung, nur bei Rückleitung ins Ermittlungsverfahren gelten die Fristen wieder) ist in der heutigen Fassung durch RS0125949 gedeckt; die Rückleitung ist nicht gerechnet.
* RS0130180 (OGH): Nach einem rechtskräftigen Unzuständigkeitsurteil (§ 261 Abs 2) wirken zuvor gefasste Haftbeschlüsse nur für die restliche Dauer der Fristen des § 175 Abs 2, und die Grenzen des § 178 sind zu beachten. Betrifft die Wirksamkeit bestehender Haftbeschlüsse nach § 261 Abs 2, die dieses Modul nicht rechnet.
* RS0124407 (OGH): Bei Auslandstaten kann ausländisches Recht als Vergleichsnorm zur Bestimmung der Gesamtauswirkungen im Sinn des § 65 Abs 2 StGB heranzuziehen sein (auch für die Grenzen des Abs 1 Z 2). Die Strafdrohung (`drohung`) ist eine Eingabe; welches Recht maßgeblich ist, rechnet das Modul nicht.
* RS0122230 (OGH): nennt die frühere Zählung (§ 179 Abs 2 alt, 48 Stunden des Untersuchungsrichters); betrifft die Erhebungen vor der Einlieferung, nicht die Höchstdauer.
* RS0108848 (OGH): zur Belehrungspflicht nach der früheren Zählung (§ 178 alt, heute § 171 Abs 4); gehört zu `StPO.FestnahmeAnordnungDurchfuehrung`.
* RS0102721 (OGH): zur Grundrechtsbeschwerde gegen Mängel der Ausführung eines richterlichen Auftrags; mit der Höchstdauer nichts zu tun.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nur aus dem Grunde der Verdunkelungsgefahr … im Übrigen‘ (Abs 1 Z 1 und 2):** Z 1 wird zuerst geprüft; nur wenn Verdunkelungsgefahr der einzige Haftgrund ist (kein weiterer nach `Haft.haftgrund`), gelten zwei Monate, im Übrigen Z 2.
* **‚Wegen des Verdachts eines Vergehens/Verbrechens‘ (Abs 1 Z 2):** Die Einteilung folgt § 17 StGB (`StGB.AllgemeinerTeil.deliktsart`: Verbrechen sind vorsätzliche Taten mit mehr als drei Jahren oder lebenslang); dass die Strafdrohung ‚fünf Jahre übersteigt‘, rechnet `Diversion.hoechstmassUeber`.
* **Beginn der Frist:** Der Text nennt keinen Beginn; das Modell rechnet vom Tag, an dem die Untersuchungshaft (bzw. die Anhaltung) beginnt, und zählt diesen Tag nicht mit (§ 84 Abs 1 Z 3).
* **‚Jahre‘ und ‚Monate‘ (Abs 1):** § 84 sagt nicht, wie Monate und Jahre zu zählen sind; das Modell rechnet kalendermonatlich (`Datum.plusMonate`: Tag mit gleicher Zahl, sonst letzter Tag des Monats).
* **Verschiebung nach § 84 Abs 1 Z 5:** Der Text nennt die Dauer eine ‚Frist‘, sagt aber nicht, ob das Ende auf den nächsten Werktag rückt; das Ergebnis führt beide Enden.
* **‚Jeweils … sechs weitere Wochen‘ (Abs 3):** Die Höchstdauer ist eine Grenze (‚darf höchstens‘), keine Pflicht zur Haft; das Ergebnis `besteht` heißt nur, dass die Haft bis zu diesem Tag zulässig ist.
* **Fristen mit einem Ende und mit zwei Enden (Hinweis, Review 20. 12. 2026):** Tagesfristen und Wochenfristen (die sechs Wochen des Abs 3, die 14 Tage der Haftfrist) stehen fest und werden mit einem Ende nach `Fristberechnung84` gerechnet (`neuerlicheHaftEnde`, `haftfristEnde` bei Tagen); Monatsfristen führen dagegen zwei Enden, weil offen ist, ob § 84 Abs 1 Z 5 das Ende verschiebt. Die Uneinheitlichkeit hat diesen Grund; dieselbe Unterscheidung gilt in `StPO.Haftverhandlung` (`haftBeschwerdefristEnde`), `StPO.EinstellungFortfuehrung` und `StPO.AntragFortfuehrung`.
* **‚Unvermeidbar‘ (Abs 2):** ‚Dann‘ in ‚nur dann‘ macht beide Teile (besondere Schwierigkeit oder Umfang, Unvermeidbarkeit im Hinblick auf das Gewicht des Haftgrundes) zur notwendigen Bedingung.

## Befunde

* **Höchstdauer (`hoechstdauer_hoechstdauer_beispiele`, `hoechstdauer_setzt_haftgrund_voraus`):** Zwei Monate bei bloßer Verdunkelungsgefahr; sonst sechs Monate bei Vergehen, zwölf bei Verbrechen und 24 bei Verbrechen mit mehr als fünfjähriger Strafdrohung (60 Monate: nein, 61: ja); die Brücke zu `Haft.haftgrund` ist bewiesen.
* **Ende der Fristen (`hoechstdauer_ende_beispiele`, `haftfrist_ende_beispiele`):** Die Höchstdauer endet mit dem Tag gleicher Zahl nach der Monatszahl; fällt er auf einen freien Tag, ist das Ende offen bis zum nächsten Werktag. Die Haftfristen des § 175 Abs 2 (14 Tage, ein Monat) rechnen ebenso (Tage: nur mit Verschiebung).
* **Über sechs Monate (`ueber_sechs_monate_beispiele`):** Nur bei besonderer Schwierigkeit oder besonderem Umfang und Unvermeidbarkeit; fehlt eines, ist es ausgeschlossen; die Schwierigkeit muss das Haftkalkül betreffen (RS0129060).
* **Neuerliche Haft (`neuerliche_haft_beispiele`):** Sechs Wochen ab dem Tag der neuerlichen Haft; das Ende fällt auf den nächsten Werktag.
* **Geltung (`fristen_gelten_beispiele`):** Die Fristen gelten nur bis zum Beginn der Hauptverhandlung (RS0125949); die Nähe zur Höchstfrist ist kein Gesichtspunkt der Verhältnismäßigkeit (RL0000157).

**Annahmen:** Alle Wertungen sind Eingaben. Der Kalender ist ein Parameter (`Grundlagen.Fristende.argKalender`); Beginndaten sind Kalendertage (`Datum.gueltig`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 43 Mutanten, 38 gültig, 35 getötet, 3 überlebt, 5 ungültig. Die 3 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig) und die beiden Zahlenargumente von `fristende` (die Addition ist vertauschbar). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten, oder ihre einzigen gültigen Mutanten sind gleichwertig): `hoechstdauer_ende_beispiele`, `haftfrist_ende_beispiele`. Definitionen ohne Killer (der einzige Mutant ist gleichwertig): `haftfristEnde`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: die Rückleitung ins Ermittlungsverfahren und die Wirksamkeit alter Haftbeschlüsse nach einem Unzuständigkeitsurteil (RS0098035, RS0130180).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 178 StPO, OGH RS0129060, RS0125949, OLG Linz RL0000157 | `hoechstdauer_hoechstdauer_beispiele`, `hoechstdauer_setzt_haftgrund_voraus`, `hoechstdauer_ende_beispiele`, `haftfrist_ende_beispiele`, `ueber_sechs_monate_beispiele`, `neuerliche_haft_beispiele`, `fristen_gelten_beispiele`

namespace AustrianLawLean.StPO.HaftHoechstdauer

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende wochenfristEnde tagesfristRechtzeitig)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.StPO.Diversion (hoechstmassUeber)
open AustrianLawLean.StGB.AllgemeinerTeil (Deliktsart deliktsart)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 178 Abs 1: Höchstdauer -/

/-- Verdunkelungsgefahr ist der einzige Haftgrund: sie liegt vor, Fluchtgefahr (nach der Ausnahme des § 173 Abs 3) und Tatbegehungsgefahr nicht (`Haft.fluchtgefahrAnnehmbar`, `Haft.tatbegehungAnnehmbar`). -/
def nurVerdunkelung (l : Haft.Haftlage) : Bool :=
  l.verdunkelungsgefahr && !Haft.fluchtgefahrAnnehmbar l && !Haft.tatbegehungAnnehmbar l

/-- § 178 Abs 1: Bis zum Beginn der Hauptverhandlung darf die Untersuchungshaft folgende Fristen nicht übersteigen (Monate): Z 1 zwei, wenn der Beschuldigte nur aus dem Grund der Verdunkelungsgefahr angehalten wird; im Übrigen Z 2: sechs bei Verdacht eines Vergehens, zwölf bei Verdacht eines Verbrechens, 24 bei Verdacht eines Verbrechens, das mit mehr als fünfjähriger Freiheitsstrafe bedroht ist. `none`, wenn kein Haftgrund besteht (`Haft.haftgrund`; ohne Haftgrund gibt es keine Untersuchungshaft). Z 1 wird zuerst geprüft.
    * @key p178/abs1/satz1
    * @key p178/abs1/z1
    * @key p178/abs1/z2 -/
def hoechstdauerMonate (l : Haft.Haftlage) (vorsaetzlich : Bool) : Option Nat :=
  if !Haft.haftgrund l then none
  else if nurVerdunkelung l then some 2
  else match deliktsart vorsaetzlich l.drohung with
    | .vergehen => some 6
    | .verbrechen => some (if hoechstmassUeber l.drohung 60 then 24 else 12)

/-- Brücke zu `Haft`: Wo § 178 Abs 1 eine Höchstdauer nennt, liegt ein Haftgrund nach `Haft.haftgrund` vor. -/
theorem hoechstdauer_setzt_haftgrund_voraus (l : Haft.Haftlage) (v : Bool) (n : Nat) (h : hoechstdauerMonate l v = some n) :
    Haft.haftgrund l = true := by
  unfold hoechstdauerMonate at h
  cases hg : Haft.haftgrund l <;> simp_all

/-- Das Ende der Höchstdauer: die Zahl der Monate ab dem Beginn der Untersuchungshaft (`Datum.plusMonate`, Tag gleicher Zahl, sonst letzter Tag des Monats), mit und ohne Verschiebung nach § 84 Abs 1 Z 5 (`StPO.AntragEinstellung.endeMitOderOhneVerschiebung`). Der Beginn ist ein Kalendertag (`Datum.gueltig`).
    * @key p178/abs1/satz1 -/
def hoechstdauerEnde (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) (monate : Nat) : Ende :=
  endeMitOderOhneVerschiebung k (beginn.val.plusMonate monate).toTag

/-- Ob die Höchstdauer an einem gegebenen Tag noch eingehalten ist: `ja` bis zum rechnerischen Ende, `nein` nach dem nach Z 5 verschobenen Ende, dazwischen `offen`. -/
def hoechstdauerEingehalten (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) (monate : Nat) (heute : Tag) : Wertung :=
  (hoechstdauerEnde k beginn monate).rechtzeitig heute

/-- RS0125949 (OGH): Die Fristen des Abs 1 und 2 gelten nur bis zum Beginn der Hauptverhandlung (`besteht`); danach gelten sie nicht mehr (`ausgeschlossen`, ‚nur‘).
    * @key p178/abs1/satz1
    * Rechtsprechung zu § 178 (RS0125949). -/
def fristenGelten (hauptverhandlungBegonnen : Bool) : Ausgang :=
  if hauptverhandlungBegonnen then .ausgeschlossen else .besteht

/-- Ein Gesichtspunkt der Verhältnismäßigkeitsprüfung nach § 173 Abs 1 letzter Satz. -/
inductive Gesichtspunkt where
  | naeheZumAblaufDerHoechstfrist
  | anderer
  deriving DecidableEq, Repr

/-- RL0000157 (OLG Linz): Die zeitliche Nähe zum Ablauf der Höchstfrist des Abs 1 Z 2 ist bei der Verhältnismäßigkeitsprüfung nicht in Anschlag zu bringen (`ausgeschlossen`); für andere Gesichtspunkte sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p178/abs1/z2
    * Rechtsprechung zu § 178 (RL0000157). -/
def gesichtspunktBeiVerhaeltnismaessigkeit : Gesichtspunkt → Ausgang
  | .naeheZumAblaufDerHoechstfrist => .ausgeschlossen
  | .anderer => .nichtGeregelt

/-! ## § 178 Abs 2 und 3 -/

/-- RS0129060 (OGH): Die besondere Schwierigkeit oder der besondere Umfang der Ermittlungen zählt nur, soweit sie die Tatvorwürfe betreffen, die dem Haftbeschluss zugrunde liegen (dem Haftkalkül unterliegen): Kleene-„und“ beider Wertungen.
    * Rechtsprechung zu § 178 (RS0129060). -/
def schwierigkeitMassgeblich (besondereSchwierigkeitOderUmfang betrifftHaftkalkuel : Wertung) : Wertung :=
  Wertung.und besondereSchwierigkeitOderUmfang betrifftHaftkalkuel

/-- § 178 Abs 2: Über sechs Monate hinaus darf die Untersuchungshaft nur dann aufrechterhalten werden, wenn dies wegen besonderer Schwierigkeiten oder besonderen Umfangs der Ermittlungen im Hinblick auf das Gewicht des Haftgrundes unvermeidbar ist. Notwendige Bedingung (‚nur dann‘): fehlt eines der beiden (Schwierigkeit nach RS0129060, Unvermeidbarkeit), ist die Aufrechterhaltung `ausgeschlossen`; sind beide gegeben, bleibt es bei `nichtGeregelt` (die Ermächtigung folgt nicht aus dem Satz). Innerhalb der sechs Monate sagt der Absatz nichts.
    * @key p178/abs2 -/
def ueberSechsMonateZulaessig (ueberSechsMonate : Bool) (besondereSchwierigkeitOderUmfang betrifftHaftkalkuel unvermeidbar : Wertung) : Ausgang :=
  if ueberSechsMonate then vonWertungNotwendig (Wertung.und (schwierigkeitMassgeblich besondereSchwierigkeitOderUmfang betrifftHaftkalkuel) unvermeidbar)
  else .nichtGeregelt

/-- § 178 Abs 3: Muss ein wegen Fristablaufs freigelassener Angeklagter zum Zweck der Durchführung der Hauptverhandlung neuerlich in Haft genommen werden, so darf dies jeweils höchstens für die Dauer von sechs weiteren Wochen geschehen: Das Ende ist die Wochenfrist von sechs Wochen ab dem Tag der neuerlichen Haftnahme (`Fristberechnung84.wochenfristEnde`, nach Z 5 verschoben).
    * @key p178/abs3 -/
def neuerlicheHaftEnde (k : Fristkalender) (beginn : Tag) : Tag :=
  wochenfristEnde k beginn 6

/-- § 178 Abs 3: Zulässig ist die neuerliche Haft für die Hauptverhandlung bis zum Ende der sechs Wochen (`besteht`); darüber hinaus nicht (`ausgeschlossen`). Gilt nur für einen wegen Fristablaufs freigelassenen Angeklagten und den Zweck der Hauptverhandlung; sonst `nichtGeregelt`.
    * @key p178/abs3 -/
def neuerlicheHaftZulaessig (freigelassenWegenFristablaufs zweckHauptverhandlung : Bool) (k : Fristkalender) (beginn heute : Tag) : Ausgang :=
  if !(freigelassenWegenFristablaufs && zweckHauptverhandlung) then .nichtGeregelt
  else if tagesfristRechtzeitig k beginn 42 heute then .besteht else .ausgeschlossen

/-! ## Brücke zu § 175: Ende der Haftfristen -/

/-- Das Ende einer Haftfrist nach § 175 Abs 2 (`Haft.haftfrist`: 14 Tage, ein Monat, zwei Monate) ab dem Beginn: Tage rechnet `Fristberechnung84.fristende` (mit Verschiebung nach Z 5, die Tagesfrist steht fest); Monate rechnet `Datum.plusMonate` mit und ohne Verschiebung (`endeMitOderOhneVerschiebung`). Brücke zwischen `Haft.Dauer` und den Fristen der StPO; § 175 nennt den Beginn mit dem Beschluss. -/
def haftfristEnde (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) : Haft.Dauer → Ende
  | .tage n => .am (fristende k beginn.val.toTag n)
  | .monate n => endeMitOderOhneVerschiebung k (beginn.val.plusMonate n).toTag

/-! ## Beispiele -/

/-- Beispiele zu Abs 1: Bei bloßer Verdunkelungsgefahr zwei Monate; sonst sechs (Vergehen, auch bei vorsätzlicher Tat mit bis zu 36 Monaten), zwölf (Verbrechen, 37 Monate) und 24 Monate (Verbrechen mit 61 Monaten, nicht mit 60); Fluchtgefahr neben der Verdunkelung bringt die Frist von Z 2; ohne Haftgrund keine Höchstdauer. -/
theorem hoechstdauer_hoechstdauer_beispiele :
    hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 12, verdunkelungsgefahr := true } true = some 2 ∧
    hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 12, verdunkelungsgefahr := true, fluchtgefahr := true } true = some 6 ∧
    hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 36, fluchtgefahr := true } true = some 6 ∧
    hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 37, fluchtgefahr := true } true = some 12 ∧
    hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 37, fluchtgefahr := true } false = some 6 ∧
    hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 60, fluchtgefahr := true } true = some 12 ∧
    hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 61, fluchtgefahr := true } true = some 24 ∧
    hoechstdauerMonate { drohung := .lebenslang, fluchtgefahr := true } true = some 24 ∧
    hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 61 } true = none := by
  decide

/-- Beispiele zum Ende der Höchstdauer (Kalender `argKalender .offen`): Beginn Donnerstag, 10. Dezember 2026, Ende nach zwei Monaten am Mittwoch, 10. Februar 2027, steht fest; Beginn Sonntag, 13. Dezember 2026: rechnerisches Ende Samstag, 13. Februar 2027, nach Z 5 Montag, 15. Februar 2027, dazwischen offen; die Frist ist am letzten Tag noch eingehalten, einen Tag später nicht. -/
theorem hoechstdauer_ende_beispiele :
    hoechstdauerEnde (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ 2 = .am (tagNr 2027 2 10) ∧
    hoechstdauerEnde (argKalender .offen) ⟨⟨2026, 12, 13⟩, by decide⟩ 2 = .offen (tagNr 2027 2 13) (tagNr 2027 2 15) ∧
    hoechstdauerEingehalten (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ 2 (tagNr 2027 2 10) = .ja ∧
    hoechstdauerEingehalten (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ 2 (tagNr 2027 2 11) = .nein ∧
    hoechstdauerEingehalten (argKalender .offen) ⟨⟨2026, 12, 13⟩, by decide⟩ 2 (tagNr 2027 2 14) = .offen := by
  decide +kernel

/-- Beispiele zum Ende der Haftfristen nach § 175 Abs 2: 14 Tage ab dem 10. Dezember 2026 enden am Donnerstag, 24. Dezember 2026 (Werktag, steht fest); ein Monat ab dem 10. Dezember 2026 rechnerisch am Sonntag, 10. Jänner 2027, nach Z 5 am Montag, 11. Jänner 2027 (offen dazwischen). -/
theorem haftfrist_ende_beispiele :
    haftfristEnde (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (Haft.haftfrist 0) = .am (tagNr 2026 12 24) ∧
    haftfristEnde (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (Haft.haftfrist 1) = .offen (tagNr 2027 1 10) (tagNr 2027 1 11) := by
  decide +kernel

/-- Beispiele zu Abs 2: Über sechs Monate nur, wenn Schwierigkeit (am Haftkalkül) und Unvermeidbarkeit zusammen gegeben sind (dann `nichtGeregelt`, keine Ermächtigung aus dem Satz); fehlt eines, ist es `ausgeschlossen` (bei offener Wertung `offen`); innerhalb der sechs Monate sagt der Absatz nichts. -/
theorem ueber_sechs_monate_beispiele :
    ueberSechsMonateZulaessig true .ja .ja .ja = .nichtGeregelt ∧ ueberSechsMonateZulaessig true .nein .ja .ja = .ausgeschlossen ∧
    ueberSechsMonateZulaessig true .ja .nein .ja = .ausgeschlossen ∧ ueberSechsMonateZulaessig true .ja .ja .nein = .ausgeschlossen ∧
    ueberSechsMonateZulaessig true .ja .ja .offen = .offen ∧ ueberSechsMonateZulaessig false .nein .nein .nein = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 3: Sechs Wochen ab Montag, 14. Dezember 2026, enden am Montag, 25. Jänner 2027; die Haft ist bis dahin zulässig, am Tag danach nicht; sie gilt nur für einen wegen Fristablaufs Freigelassenen und den Zweck der Hauptverhandlung. -/
theorem neuerliche_haft_beispiele :
    neuerlicheHaftEnde (argKalender .offen) (tagNr 2026 12 14) = tagNr 2027 1 25 ∧
    neuerlicheHaftZulaessig true true (argKalender .offen) (tagNr 2026 12 14) (tagNr 2027 1 25) = .besteht ∧
    neuerlicheHaftZulaessig true true (argKalender .offen) (tagNr 2026 12 14) (tagNr 2027 1 26) = .ausgeschlossen ∧
    neuerlicheHaftZulaessig true true (argKalender .offen) (tagNr 2026 12 15) (tagNr 2027 1 26) = .besteht ∧
    neuerlicheHaftZulaessig true true (argKalender .offen) (tagNr 2026 12 15) (tagNr 2027 1 27) = .ausgeschlossen ∧
    neuerlicheHaftZulaessig false true (argKalender .offen) (tagNr 2026 12 14) (tagNr 2027 1 26) = .nichtGeregelt ∧
    neuerlicheHaftZulaessig true false (argKalender .offen) (tagNr 2026 12 14) (tagNr 2027 1 26) = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zur Geltung: Die Fristen gelten bis zum Beginn der Hauptverhandlung, danach nicht mehr (RS0125949); die Nähe zur Höchstfrist ist als Gesichtspunkt ausgeschlossen (RL0000157), andere Gesichtspunkte sind nicht geregelt. -/
theorem fristen_gelten_beispiele :
    fristenGelten false = .besteht ∧ fristenGelten true = .ausgeschlossen ∧
    gesichtspunktBeiVerhaeltnismaessigkeit .naeheZumAblaufDerHoechstfrist = .ausgeschlossen ∧
    gesichtspunktBeiVerhaeltnismaessigkeit .anderer = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.HaftHoechstdauer
