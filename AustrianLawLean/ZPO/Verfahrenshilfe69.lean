import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Erschleichen der Verfahrenshilfe, Einhebung beim Gegner und Verfahren (§§ 69, 70, 72 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 69 (`NOR40022187`), § 70 (`NOR40243640`), § 72 (`NOR40057879`).

Das Modul erfasst die Folgen des Erschleichens der Verfahrenshilfe (§ 69), die Einhebung der befreiten Beträge beim Gegner mit dem Antrag des Revisors nach vier Wochen (§ 70) und die Verfahrensvorschriften des Titels (§ 72). Die Wertung „erschlichen“ ist Eingabe. Fristen rechnen nach § 125 Abs 1 und § 126 Abs 2; wo der Text offen lässt, ob die Verschiebung für eine Frist gilt (§ 70 Satz 3), ist das Ergebnis `offen`.

Zitate:
* **§ 69 ZPO:**
  * § 69 Satz 1: „Gegen denjenigen, der durch unrichtige oder unvollständige Angaben im Vermögensbekenntnis (§ 66) die Verfahrenshilfe erschleicht, hat das Prozeßgericht erster Instanz eine Mutwillensstrafe zu verhängen.“
  * § 69 Satz 2: „Derjenige, gegen den eine solche Mutwillensstrafe rechtskräftig verhängt worden ist, schuldet überdies - vorbehaltlich der Nachzahlungspflicht der Partei (§ 68 Abs. 2) - die Gerichtsgebühren in zweifacher Höhe.“
  * § 69 Satz 3: „Schließlich hat das Prozeßgericht den Sachverhalt in jedem Fall der Staatsanwaltschaft anzuzeigen.“
* **§ 70 ZPO:**
  * § 70 Satz 1: „Die im § 64 Abs. 1 Z 1 genannten Beträge, von deren Bestreitung die Partei einstweilen befreit ist, sowie die der Partei gemäß § 64 Abs. 1 Z 5 einstweilen ersetzten Reisekosten sind unmittelbar beim Gegner einzuheben, soweit diesem die Kosten des Rechtsstreits auferlegt worden sind oder er sie in einem Vergleich übernommen hat.“
  * § 70 Satz 2: „Das Gericht hat auch dann, wenn die Partei zwar obsiegt, aber keinen Kostenersatz beansprucht, darüber zu entscheiden, ob und wieweit der Gegner zum Ersatz der im § 64 Abs. 1 Z 1 und Z 5 genannten Beträge verpflichtet ist.“
  * § 70 Satz 3: „Wird dieser Beschluss vom Gericht nicht innerhalb von vier Wochen nach rechtskräftiger Entscheidung über die Streitsache gefasst, so hat der Revisor eine Beschlussfassung zu beantragen.“
  * § 70 Satz 4: „Ist der Gegner der Partei zum Kostenersatz verpflichtet, so ist bei der Kostenfestsetzung so vorzugehen, als wäre der Rechtsanwalt der Partei nicht vorläufig unentgeltlich beigegeben worden.“
* **§ 72 ZPO:**
  * § 72 Abs 1: „Die nach diesem Titel ergehenden Beschlüsse sind ohne mündliche Verhandlung zu fassen, sofern das Prozeßgericht eine solche nicht zur Erörterung ihm erheblich scheinender Tatsachen für erforderlich hält.“
  * § 72 Abs 2 Satz 1: „Gegen die nach diesem Titel ergehenden Beschlüsse steht auch dem Gegner sowie dem Revisor der Rekurs zu.“
  * § 72 Abs 2 Satz 2: „Das Recht, einen Antrag nach § 68 Abs. 1 oder 2 zu stellen, bleibt ihnen vorbehalten.“
  * § 72 Abs 2a Satz 1: „Ein Rekurs ist, vorbehaltlich des § 65 Abs. 2, den Parteien und dem Revisor zuzustellen.“
  * § 72 Abs 2a Satz 2: „Diese können binnen 14 Tagen ab Zustellung des Rekurses eine Rekursbeantwortung einbringen.“
  * § 72 Abs 3 Satz 1: „Einer Vertretung durch Rechtsanwälte bedürfen die Parteien bei den nach diesem Titel bei Gericht vorzunehmenden Handlungen auch im Anwaltsprozeß nicht.“
  * § 72 Abs 3 Satz 2: „Rekurse gegen Beschlüsse über die Verfahrenshilfe sowie Rekursbeantwortungen können auch bei Gerichtshöfen mündlich zu Protokoll erklärt werden.“
  * § 72 Abs 3 Satz 3: „Ein Kostenersatz findet nicht statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 69 (3 Treffer), § 70 (8 Treffer), § 72 (43 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 69, OGH **RS0121213** (`ECLI:AT:AUSL000:2000:RS0121213`, Bsw27783/95; 2000-11-14): »Die Verhängung einer Mutwillensstrafe wegen Erschleichung der Verfahrenshilfe in Höhe von ATS 30.000,- ohne Abhaltung einer Verhandlung und ohne Anhörung des Betroffenen verletzt Art 6 Abs 1 MRK iVm Art 6 Abs 3 lit a bzw iVm Art 6 Abs 3 lit b MRK.« Einordnung: zu § 69: eine Mutwillensstrafe wegen Erschleichens ohne Verhandlung und Anhörung verletzt Art 6 MRK; Verfahrensgarantie, nicht modelliert.
* § 70, OGH **RS0132153** (`ECLI:AT:OGH0002:2018:RS0132153`, 1Ob6/18s; 2Ob200/18b; 2019-04-29): »Ist für die Kostenentscheidung von einem annähernd gleichwertigen Verfahrenserfolg der Streitteile auszugehen, hat gemäß § 78 Abs 2 und 3 AußStrG ein Ersatz der (allein verzeichneten) Vertretungskosten nicht stattzufinden. Da beide Streitteile Kostenersatz beansprucht haben, hat ein Ausspruch gemäß § 7 Abs 1 Satz 1 AußStrG iVm § 70 Satz 2 ZPO nicht zu erfolgen; über eine allfällige (teilweise) Einhebung der angefallenen Pauschal‑ und Sachverständigengebühren ist gemäß § 20 GGG bzw § 2 Abs 3 GEG im Verwaltungsweg zu erkennen.« Einordnung: zu § 70 Satz 2 im Außerstreitverfahren: haben beide Streitteile Kostenersatz beansprucht, ist kein Ausspruch zu treffen (`entscheidungUeberErsatzpflicht` liefert dann `none`).
* § 70, OGH **RS0036172** (`ECLI:AT:OGH0002:1992:RS0036172`, 3Ob14/92; 1992-02-26): »Das bis dahin bestandene Aufrechnungsverbot des § 70 Abs 2 ZPO alter Fassung wurde durch des Verfahrenshilfegesetz BGBl 1973/569 beseitigt. Durch das genannte Gesetz erfolgte eine völlige Gleichstellung des Kostenersatzes für den frei gewählten und für den gerichtlich bestellten Rechtsanwalt.« Einordnung: zu § 70: Aufrechnungsverbot weggefallen, Kostenersatz für gewählten und bestellten Rechtsanwalt gleichgestellt (`festzusetzenderAnwaltsaufwand`).
* § 70, OGH **RS0036174** (`ECLI:AT:OGH0002:1950:RS0036174`, 1Ob69/50; 3Ob104/69; 1970-01-14): »Der Kostenanspruch steht der armen Partei zu. Jedoch hat der Armenanwalt ausschließliche Inkassobefugnis.« Einordnung: zu § 70: der Kostenanspruch steht der Partei zu, der Armenanwalt hat die ausschließliche Inkassobefugnis; nicht modelliert.
* § 70, OGH **RS0036176** (`ECLI:AT:OGH0002:1932:RS0036176`, 3Ob203/32; 1932-03-08): »Dem Armenanwalt steht trotz Verzichtes der armen Partei auf Kostenersatz die Einziehungsbefugnis zu.« Einordnung: zu § 70: der Armenanwalt hat die Einziehungsbefugnis auch bei Verzicht der Partei; nicht modelliert.
* § 72, OGH **RS0111570** (`ECLI:AT:OGH0002:1999:RS0111570`, 1Ob325/98w; 1Ob95/03g; 1Ob19/16z; 1Ob205/21k; 1Ob133/24a; 1Ob133/25b; 2025-09-30): »Auch die nach § 9 Abs 4 AHG zu lösende Frage, welches Gericht zur Bewilligung oder Versagung der Verfahrenshilfe und zu einem allfälligen weiteren Verfahren zu delegieren ist, zählt zu den von der Anwaltspflicht befreiten "Verfahrenshilfefragen".« Einordnung: zu § 72 Abs 3: die Delegierung nach § 9 Abs 4 AHG zählt zu den Verfahrenshilfefragen ohne Anwaltspflicht (`anwaltspflichtBeiHandlungenNachTitel`).
* § 72, OGH **RS0110717** (`ECLI:AT:OGH0002:1998:RS0110717`, 10ObS276/98f; 3Ob130/05x; 6Ob142/22h; 3Ob73/25v; 2025-05-28): »Im Hinblick auf die Ausnahmen von der Anwaltspflicht auch im Rechtsmittelverfahren in Verfahrenshilfeangelegenheiten (§ 72 Abs 3 ZPO) ist davon auszugehen, dass die Zustellung des den Antrag auf Verfahrenshilfe abweisenden Beschlusses an den Kläger selbst, der zuvor durch einen Rechtsanwalt vertreten war, erfolgen kann.« Einordnung: zu § 72 Abs 3: die Zustellung des abweisenden Beschlusses an den früher anwaltlich vertretenen Kläger selbst ist zulässig; nicht modelliert.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **Verhältnis der doppelten Gerichtsgebühren zur Nachzahlung (§ 69 Satz 2):** Der Text sagt „vorbehaltlich der Nachzahlungspflicht der Partei (§ 68 Abs. 2)“; ob Beträge, die nach § 68 Abs 2 zu entrichten sind, auf die doppelte Gebühr angerechnet werden, sagt er nicht. `doppelteGebuehren` rechnet nur das Doppelte.
* **Verschiebung der Vierwochenfrist (§ 70 Satz 3):** Der Text sagt nicht, ob § 126 Abs 2 auf diese Frist des Gerichts anzuwenden ist; zwischen dem rechnerischen und dem verschobenen Ende ist das Ergebnis `offen` (`revisor_wochenende`).
* **Zustellung des Rekurses an den Gegner (§ 72 Abs 2a Satz 1):** Der Vorbehalt „vorbehaltlich des § 65 Abs. 2“ sagt nicht, was gilt, solange dem Gegner die Klage nicht zugestellt ist; das Modell liefert dort `Ausgang.nichtGeregelt` (`zustellung_beispiele`).
* **Hemmung der Notfristen (§ 222 ZPO):** § 222 Abs 1 hemmt zwischen dem 15. Juli und dem 17. August sowie dem 24. Dezember und dem 6. Jänner die Notfristen im Rekurs- und Revisionsrekursverfahren, nimmt aber nach Abs 2 Satz 2 Z 7 das Rekurs- und Revisionsrekursverfahren in Verfahrenshilfesachen aus. Für die Frist zur Rekursbeantwortung nach § 72 Abs 2a Satz 2 ist die Hemmung daher durch § 222 Abs 2 Satz 2 Z 7 ausgeschlossen; `rekursbeantwortungEnde` rechnet deshalb ohne Hemmung, ebenso die Vierwochenfrist des § 70 Satz 3 (keine Rechtsmittelfrist).
* **Rekursrecht des Antragstellers (§ 72 Abs 2 Satz 1):** Der Satz nennt nur „auch dem Gegner sowie dem Revisor“; für den Antragsteller liefert das Modell `Ausgang.nichtGeregelt` (das „auch“ setzt sein Rekursrecht voraus; es folgt aus den allgemeinen Vorschriften).

## Befunde

* **Erschleichen (`mutwillensstrafe_beispiele`, `abs69_beispiele`):** Ohne unrichtige oder unvollständige Angaben keine Mutwillensstrafe; doppelte Gebühren erst nach Rechtskraft; die Anzeige an die Staatsanwaltschaft hängt nicht von der Strafe ab.
* **Einhebung beim Gegner (`abs70_1_2_beispiele`, `revisor_beispiele`, `beigebung_aendert_nichts`):** Beim Gegner einzuheben, wenn ihm die Kosten auferlegt oder von ihm im Vergleich übernommen wurden; nach vier Wochen ohne Beschluss muss der Revisor beantragen; die Beigebung ändert die Kostenfestsetzung nicht.
* **Verfahren (`abs72_1_2_beispiele`, `rekursbeantwortung_beispiele`, `rekursbeantwortung_verschoben`, `abs72_3_beispiele`):** Rekurs auch für Gegner und Revisor; 14 Tage Rekursbeantwortung mit Verschiebung nach § 126 Abs 2; kein Anwaltszwang, Protokoll bei Gerichtshöfen, kein Kostenersatz.

**Annahmen:**

* Kodierung „Norm schweigt“ (einheitlich in diesem Paket): `Option.none` bei `Option`-Ergebnissen, `Ausgang.nichtGeregelt` bei `Ausgang`-Ergebnissen; „nur“-Bedingungen sind notwendig (fehlt die Bedingung: `some false` bzw. `ausgeschlossen`, ist sie erfüllt: `none` bzw. `nichtGeregelt`, kein Umkehrschluss). `Wertung.offen` bedeutet nur eine ungeklärte Wertung oder streitige Lesart, nie Schweigen.
* Beträge in Cent; Zeitpunkte als Tage (`Tag`) oder laufende Nummern.
* Vier Wochen sind 28 Tage; die Frist beginnt am Tag nach der Rechtskraft (`tagesfristEnde`).

## Mutationstest

`tools/mutiere.py` (Lauf nach der Zweitlesung): 58 Mutanten, 54 gültig, 51 getötet, 3 überlebt, 4 ungültig. Die Überlebenden sind gleichwertig: vertauschte Argumente des Kleene-`und` in `mutwillensstrafeZuVerhaengen` und Ereignis und Tage in `revisorMussBeantragen` und `rekursbeantwortungEnde` (gleiche Summe). `beigebung_aendert_nichts` ist ein Dokumentationssatz und hat keinen brechenden Mutanten; `festzusetzenderAnwaltsaufwand`, `rekursZu` und `antragNach68Vorbehalten` haben keinen gültigen Mutanten; Handmutanten sind getötet.

## Nicht modelliert

* Keine Stelle ist unmodelliert; das Maß des „soweit“ in § 70 Satz 1 (Umfang der Einhebung beim Gegner) ist nicht modelliert (`beimGegnerEinzuheben` liefert nur die Pflicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69, 70, 72 ZPO (Erschleichen, Einhebung beim Gegner, Verfahren) | `revisor_wochenende`, `rekursbeantwortung_verschoben`

namespace AustrianLawLean.ZPO.Verfahrenshilfe69

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde tagesfristEndeOffen)

/-! ## § 69: Erschleichen der Verfahrenshilfe -/

/-- **§ 69 Satz 1:** Gegen den, der durch unrichtige oder unvollständige Angaben im Vermögensbekenntnis die Verfahrenshilfe erschleicht, hat das
Prozessgericht erster Instanz eine Mutwillensstrafe zu verhängen. Ob die Verfahrenshilfe „erschlichen“ wurde, ist eine Wertung; ohne
unrichtige oder unvollständige Angaben greift der Satz nicht (`nein`).
@key p69/t1/satz1 -/
def mutwillensstrafeZuVerhaengen (unrichtigeOderUnvollstaendigeAngaben : Bool) (erschlichen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool unrichtigeOderUnvollstaendigeAngaben) erschlichen

/-- **§ 69 Satz 2:** Wer rechtskräftig mit einer solchen Mutwillensstrafe belegt ist, schuldet überdies die Gerichtsgebühren in zweifacher Höhe
(Cent): `some (2 * g)`; vor der Rechtskraft sagt der Satz nichts (`none`). Das Verhältnis zur Nachzahlungspflicht der Partei nach § 68 Abs 2
(„vorbehaltlich“) sagt der Text nicht: ob die nach § 68 Abs 2 gezahlten Beträge angerechnet werden, ist nicht modelliert.
@key p69/t1/satz2 -/
def doppelteGebuehren (rechtskraeftigVerhaengt : Bool) (gebuehren : Nat) : Option Nat :=
  if rechtskraeftigVerhaengt then some (2 * gebuehren) else none

/-- **§ 69 Satz 3:** Das Prozessgericht hat den Sachverhalt in jedem Fall der Staatsanwaltschaft anzuzeigen (`some true`), unabhängig davon, ob
eine Mutwillensstrafe verhängt wurde; ohne einen Fall des § 69 sagt der Satz nichts (`none`).
@key p69/t1/satz3 -/
def anzeigeAnStaatsanwaltschaft (fallDesErschleichens : Bool) : Option Bool := if fallDesErschleichens then some true else none

/-! ## § 70: Einhebung beim Gegner -/

/-- **§ 70 Satz 1:** Die einstweilen befreiten Beträge (§ 64 Abs 1 Z 1) und die einstweilen ersetzten Reisekosten (§ 64 Abs 1 Z 5) sind unmittelbar
beim Gegner einzuheben, soweit ihm die Kosten des Rechtsstreits auferlegt worden sind oder er sie in einem Vergleich übernommen hat
(`some true`). Sonst sagt der Satz nichts (`none`); das Maß des „soweit“ ist nicht modelliert.
@key p70/t1/satz1 -/
def beimGegnerEinzuheben (kostenAuferlegt uebernommenImVergleich : Bool) : Option Bool :=
  if kostenAuferlegt || uebernommenImVergleich then some true else none

/-- **§ 70 Satz 2:** Das Gericht hat auch dann, wenn die Partei obsiegt, aber keinen Kostenersatz beansprucht, darüber zu entscheiden, ob und wie
weit der Gegner zum Ersatz der Beträge nach § 64 Abs 1 Z 1 und Z 5 verpflichtet ist (`some true`). In den übrigen Fällen trifft der Satz keine
Aussage (`none`).
@key p70/t1/satz2 -/
def entscheidungUeberErsatzpflicht (parteiObsiegt kostenersatzBeansprucht : Bool) : Option Bool :=
  if parteiObsiegt && !kostenersatzBeansprucht then some true else none

/-- **§ 70 Satz 3:** Wird der Beschluss nicht innerhalb von vier Wochen nach rechtskräftiger Entscheidung über die Streitsache gefasst, hat der
Revisor eine Beschlussfassung zu beantragen. Vier Wochen sind 28 Tage; ob § 126 Abs 2 die Frist verschiebt, sagt der Text nicht: zwischen
rechnerischem und verschobenem Ende ist das Ergebnis `offen`. `beschluss`: Tag des Beschlusses; `none`: noch keiner (dann zählt `heute`).
@key p70/t1/satz3 -/
def revisorMussBeantragen (k : Fristkalender) (rechtskraft heute : Tag) (beschluss : Option Tag) : Wertung :=
  let e := tagesfristEndeOffen k rechtskraft 28
  match beschluss with
  | some b => Wertung.nicht (e.rechtzeitig b)
  | none => Wertung.nicht (e.rechtzeitig heute)

/-- **§ 70 Satz 4:** Ist der Gegner zum Kostenersatz verpflichtet, ist bei der Kostenfestsetzung so vorzugehen, als wäre der Rechtsanwalt nicht
vorläufig unentgeltlich beigegeben worden: Die Beigebung ändert den festzusetzenden Anwaltsaufwand (tarifmäßig, Cent) nicht.
@key p70/t1/satz4 -/
def festzusetzenderAnwaltsaufwand (_vorlaeufigUnentgeltlichBeigegeben : Bool) (tarifmaessig : Nat) : Nat := tarifmaessig

/-! ## § 72: Verfahren -/

/-- Die Beteiligten des Verfahrens über die Verfahrenshilfe. -/
inductive Rolle where
  | antragsteller
  | gegner
  | revisor
  deriving DecidableEq, Repr

/-- **§ 72 Abs 1:** Die Beschlüsse sind ohne mündliche Verhandlung zu fassen (`some true`), sofern das Prozessgericht eine solche nicht zur
Erörterung ihm erheblich scheinender Tatsachen für erforderlich hält; hält es sie für erforderlich, sagt der Text nicht, dass verhandelt werden
muss (`none`).
@key p72/abs1 -/
def ohneVerhandlungZuFassen (gerichtHaeltVerhandlungFuerErforderlich : Bool) : Option Bool :=
  if gerichtHaeltVerhandlungFuerErforderlich then none else some true

/-- **§ 72 Abs 2 Satz 1:** Gegen die Beschlüsse steht auch dem Gegner sowie dem Revisor der Rekurs zu (`besteht`). Für den Antragsteller ordnet § 72
nichts an (`nichtGeregelt`): Das „auch“ setzt sein Rekursrecht voraus, das aus den allgemeinen Vorschriften folgt (Verweis), nicht aus diesem Satz.
@key p72/abs2/satz1 -/
def rekursZu (r : Rolle) : Ausgang :=
  match r with
  | .gegner => .besteht
  | .revisor => .besteht
  | .antragsteller => .nichtGeregelt

/-- **§ 72 Abs 2 Satz 2:** Das Recht, einen Antrag nach § 68 Abs 1 oder 2 zu stellen, bleibt dem Gegner und dem Revisor vorbehalten (`besteht`); für
den Antragsteller sagt der Satz nichts (`nichtGeregelt`).
@key p72/abs2/satz2 -/
def antragNach68Vorbehalten (r : Rolle) : Ausgang := rekursZu r

/-- **§ 72 Abs 2a Satz 1:** Ein Rekurs ist, vorbehaltlich des § 65 Abs 2, den Parteien und dem Revisor zuzustellen: dem Revisor und dem
Antragsteller ja (`besteht`); dem Gegner nur, wenn ihm die Klage schon zugestellt ist (Vorbehalt § 65 Abs 2, der Beschluss geht dem Gegner nicht
vor der Klage zu); sonst sagt der Vorbehalt nicht, was gilt (`nichtGeregelt`).
@key p72/abs2a/satz1 -/
def rekursZuzustellen (empfaenger : Rolle) (klageDemGegnerZugestellt : Bool) : Ausgang :=
  match empfaenger with
  | .revisor => .besteht
  | .antragsteller => .besteht
  | .gegner => if klageDemGegnerZugestellt then .besteht else .nichtGeregelt

/-- **§ 72 Abs 2a Satz 2:** Die Beteiligten können binnen 14 Tagen ab Zustellung des Rekurses eine Rekursbeantwortung einbringen: das Ende der
Frist (§ 125 Abs 1, § 126 Abs 2).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
@key p72/abs2a/satz2 -/
def rekursbeantwortungEnde (k : Fristkalender) (zustellung : Tag) : Tag := letzterTag (fun a => tagesfristEnde k a 14) zustellung

/-- Ob die Rekursbeantwortung am Tag `tag` rechtzeitig ist. -/
def rekursbeantwortungRechtzeitig (k : Fristkalender) (zustellung tag : Tag) : Bool := decide (tag ≤ rekursbeantwortungEnde k zustellung)

/-- **§ 72 Abs 3 Satz 1:** Einer Vertretung durch Rechtsanwälte bedürfen die Parteien bei den nach diesem Titel bei Gericht vorzunehmenden Handlungen
auch im Anwaltsprozess nicht.
@key p72/abs3/satz1 -/
def anwaltspflichtBeiHandlungenNachTitel : Bool := false

/-- Die Handlungen, deren Erklärung zu Protokoll § 72 Abs 3 Satz 2 regelt. -/
inductive Handlung72 where
  | rekursGegenBeschlussUeberVerfahrenshilfe
  | rekursbeantwortung
  | andere
  deriving DecidableEq, Repr

/-- **§ 72 Abs 3 Satz 2:** Rekurse gegen Beschlüsse über die Verfahrenshilfe sowie Rekursbeantwortungen können auch bei Gerichtshöfen mündlich zu
Protokoll erklärt werden (`some true`); für andere Handlungen sagt der Satz nichts (`none`).
@key p72/abs3/satz2 -/
def zuProtokollBeiGerichtshof (h : Handlung72) : Option Bool :=
  match h with
  | .rekursGegenBeschlussUeberVerfahrenshilfe => some true
  | .rekursbeantwortung => some true
  | .andere => none

/-- **§ 72 Abs 3 Satz 3:** Ein Kostenersatz findet nicht statt.
@key p72/abs3/satz3 -/
def kostenersatzFindetStatt72 : Bool := false

/-! ## Sätze -/

/-- § 69 Satz 1: Ohne unrichtige oder unvollständige Angaben keine Mutwillensstrafe; sonst entscheidet die Wertung „erschlichen“. -/
theorem mutwillensstrafe_beispiele :
    mutwillensstrafeZuVerhaengen false .ja = .nein ∧ mutwillensstrafeZuVerhaengen true .ja = .ja ∧
    mutwillensstrafeZuVerhaengen true .nein = .nein ∧ mutwillensstrafeZuVerhaengen true .offen = .offen ∧
    mutwillensstrafeZuVerhaengen false .offen = .nein := by decide

/-- § 69 Satz 2 und 3: Doppelte Gebühren nur bei Rechtskraft; die Anzeige hängt nicht von der Strafe ab. -/
theorem abs69_beispiele :
    doppelteGebuehren true 5000 = some 10000 ∧ doppelteGebuehren false 5000 = none ∧ doppelteGebuehren true 0 = some 0 ∧
    anzeigeAnStaatsanwaltschaft true = some true ∧ anzeigeAnStaatsanwaltschaft false = none := by decide

/-- § 70 Satz 1 und 2: Alle Ausgänge. -/
theorem abs70_1_2_beispiele :
    beimGegnerEinzuheben true false = some true ∧ beimGegnerEinzuheben false true = some true ∧
    beimGegnerEinzuheben false false = none ∧ beimGegnerEinzuheben true true = some true ∧
    entscheidungUeberErsatzpflicht true false = some true ∧ entscheidungUeberErsatzpflicht true true = none ∧
    entscheidungUeberErsatzpflicht false false = none ∧ entscheidungUeberErsatzpflicht false true = none := by decide

/-- § 70 Satz 3: Rechtskraft Montag, 2. 11. 2026; vier Wochen später Montag, 30. 11. (rechnerisch und verschoben gleich). Beschluss am Ende der
Frist: kein Antrag; am Tag danach: Antrag; ohne Beschluss zählt der heutige Tag. -/
theorem revisor_beispiele :
    revisorMussBeantragen kalender2026 (tagNr 2026 11 2) (tagNr 2026 12 1) (some (tagNr 2026 11 30)) = .nein ∧
    revisorMussBeantragen kalender2026 (tagNr 2026 11 2) (tagNr 2026 12 1) (some (tagNr 2026 12 1)) = .ja ∧
    revisorMussBeantragen kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 30) none = .nein ∧
    revisorMussBeantragen kalender2026 (tagNr 2026 11 2) (tagNr 2026 12 1) none = .ja := by decide

/-- § 70 Satz 3: Fällt das rechnerische Ende auf einen Sonntag (Rechtskraft Sonntag, 22. 11. 2026 plus 28 Tage = Sonntag, 20. 12.; verschoben
Montag, 21. 12.), ist es am Montag offen. -/
theorem revisor_wochenende :
    revisorMussBeantragen kalender2026 (tagNr 2026 11 22) (tagNr 2026 12 21) none = .offen ∧
    revisorMussBeantragen kalender2026 (tagNr 2026 11 22) (tagNr 2026 12 20) none = .nein ∧
    revisorMussBeantragen kalender2026 (tagNr 2026 11 22) (tagNr 2026 12 22) none = .ja := by decide

/-- Dokumentationssatz zu § 70 Satz 4: Die Beigebung ändert den festzusetzenden Aufwand nicht; der Satz folgt aus der Definition (der Parameter wird
nicht benutzt) und beweist nichts über das Gesetz. -/
theorem beigebung_aendert_nichts (b b' : Bool) (t : Nat) : festzusetzenderAnwaltsaufwand b t = festzusetzenderAnwaltsaufwand b' t := rfl

/-- § 72 Abs 1 und 2: Alle Ausgänge. -/
theorem abs72_1_2_beispiele :
    ohneVerhandlungZuFassen false = some true ∧ ohneVerhandlungZuFassen true = none ∧
    rekursZu .gegner = .besteht ∧ rekursZu .revisor = .besteht ∧ rekursZu .antragsteller = .nichtGeregelt ∧
    antragNach68Vorbehalten .gegner = .besteht ∧ antragNach68Vorbehalten .revisor = .besteht ∧
    antragNach68Vorbehalten .antragsteller = .nichtGeregelt := by
  decide

/-- § 72 Abs 2a Satz 1: Alle Ausgänge. -/
theorem zustellung_beispiele :
    rekursZuzustellen .revisor false = .besteht ∧ rekursZuzustellen .antragsteller false = .besteht ∧
    rekursZuzustellen .gegner true = .besteht ∧ rekursZuzustellen .gegner false = .nichtGeregelt := by decide

/-- § 72 Abs 2a Satz 2: Zustellung des Rekurses Montag, 7. 12. 2026: Ende Montag, 21. 12.; am Ende rechtzeitig, am Tag danach nicht; fällt das
Ende auf einen Werktag (Zustellung Freitag, 4. 12.: Ende Freitag, 18. 12.), rückt es nicht. -/
theorem rekursbeantwortung_beispiele :
    rekursbeantwortungEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 21 ∧
    rekursbeantwortungRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 21) = true ∧
    rekursbeantwortungRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 22) = false ∧
    rekursbeantwortungEnde kalender2026 (tagNr 2026 12 4) = tagNr 2026 12 18 := by decide

/-- § 72 Abs 2a Satz 2: Fällt das Ende auf einen Samstag oder Sonntag, rückt es auf den Montag (Zustellung Sonntag, 6. 12.: 14 Tage später Sonntag,
20. 12., verschoben auf Montag, 21. 12.). -/
theorem rekursbeantwortung_verschoben :
    rekursbeantwortungEnde kalender2026 (tagNr 2026 12 6) = tagNr 2026 12 21 ∧
    rekursbeantwortungRechtzeitig kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 21) = true := by decide

/-- § 72 Abs 3: Kein Anwaltszwang, Protokoll nur für die genannten Handlungen, kein Kostenersatz. -/
theorem abs72_3_beispiele :
    anwaltspflichtBeiHandlungenNachTitel = false ∧
    zuProtokollBeiGerichtshof .rekursGegenBeschlussUeberVerfahrenshilfe = some true ∧
    zuProtokollBeiGerichtshof .rekursbeantwortung = some true ∧ zuProtokollBeiGerichtshof .andere = none ∧
    kostenersatzFindetStatt72 = false := by decide

end AustrianLawLean.ZPO.Verfahrenshilfe69
