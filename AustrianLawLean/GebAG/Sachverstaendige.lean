import AustrianLawLean.GebAG.Zeuge

/-!
# Gebühren der Sachverständigen (§§ 25, 31, 32, 34 bis 37 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer 10002337), geltende Fassung am 29. Dezember 2026. § 25 (`NOR40164073`), § 31
(`NOR40214135`), § 32 (`NOR40238967`), § 34 (`NOR40095139`), § 35 (`NOR40095140`), § 36 (`NOR40021656`), § 37 (`NOR12037750`), § 69a
(`NOR40238972`). Frühere Fassung des § 25: `NOR40095135` (1. 1. 2008 bis 31. 12. 2014). Beträge ab 1. 1. 2024: Verordnung BGBl. II
Nr. 430/2023, § 1 (`NOR40259332`) und § 2 (`NOR40259333`).

Zitate:
* **§ 25 Abs 1a Satz 1 und 2 GebAG:** „Ist zu erwarten oder stellt sich bei der Sachverständigentätigkeit heraus, dass die tatsächlich
  entstehende Gebühr die Höhe des Kostenvorschusses, mangels eines solchen den Wert des Streitgegenstands oder 2 000 Euro, in Verfahren vor dem
  Landesgericht und im Ermittlungsverfahren der Staatsanwaltschaft aber 4 000 Euro übersteigt, so hat die oder der Sachverständige das Gericht
  beziehungsweise die Staatsanwaltschaft rechtzeitig auf die voraussichtlich entstehende Gebührenhöhe hinzuweisen. Unterlässt der oder die
  Sachverständige diesen Hinweis, so entfällt insoweit der Gebührenanspruch.“
* **§ 25 Abs 3 GebAG:** „Ist die Tätigkeit des Sachverständigen aus seinem Verschulden unvollendet geblieben, so hat er keinen, sonst nur einen
  Anspruch auf die seiner unvollendeten Tätigkeit entsprechende Gebühr. Hat der Sachverständige aus seinem Verschulden seine Tätigkeit nicht
  innerhalb der vom Gericht festgelegten Frist erbracht oder sein Gutachten so mangelhaft abgefasst, dass es nur deshalb einer Erörterung bedarf,
  so ist die Gebühr für Mühewaltung um ein Viertel zu mindern.“
* **§ 32 Abs 1 GebAG:** „Der Sachverständige hat für die Zeit, die er wegen seiner Tätigkeit im gerichtlichen Verfahren außerhalb seiner Wohnung
  oder seiner gewöhnlichen Arbeitsstätte bis zur möglichen Wiederaufnahme der Arbeit besonders aufwenden muß, Anspruch auf eine Entschädigung für
  Zeitversäumnis im Ausmaß von 19,40 Euro (Anm. 1) für jede, wenn auch nur begonnene Stunde.“ (Anm. 1: ab 1. 1. 2024: 32,90 Euro)
* **§ 34 Abs 1 Satz 2 GebAG:** „Die Gebühr ist nach richterlichem Ermessen nach der aufgewendeten Zeit und Mühe und nach den Einkünften zu
  bestimmen, die die oder der Sachverständige für eine gleiche oder ähnliche Tätigkeit im außergerichtlichen Erwerbsleben üblicherweise bezöge,
  mindestens aber mit 20 Euro (Anm. 1) für jede wenn auch nur begonnene Stunde.“ (Anm. 1: ab 1. 1. 2024: 29 Euro)
* **§ 34 Abs 2 GebAG:** „In Verfahren, in denen eine der zur Zahlung verpflichteten Parteien Verfahrenshilfe genießt oder die oder der
  Sachverständige nicht auf Zahlung der gesamten Gebühr aus Amtsgeldern verzichtet, sowie in Strafsachen, Arbeitsrechtssachen nach § 50 Abs. 2
  ASGG, Sozialrechtssachen nach § 65 ASGG, in Insolvenzverfahren, in Verfahren außer Streitsachen mit Ausnahme des Verfahrens über das Erbrecht
  und insoweit, als in anderen Vorschriften auf die Bestimmungen dieses Bundesgesetzes verwiesen wird, ist die Gebühr für Mühewaltung nach den
  Tarifen dieses Bundesgesetzes zu bestimmen. Soweit es sich dabei um Leistungen handelt, die nicht nach Tarif zu entlohnen sind, ist bei der
  Bemessung der Gebühr nach Abs. 1 im Hinblick auf die öffentliche Aufgabe der Rechtspflege zum Wohl der Allgemeinheit ein Abschlag von 20%
  vorzunehmen.“
* **§ 35 Abs 1 GebAG:** „Für die Zeit der Teilnahme an einer Verhandlung, einem gerichtlichen Augenschein oder einer im Auftrag des Gerichts
  durchgeführten Ermittlung hat der Sachverständige, soweit er für diese Zeit nicht eine Gebühr für Mühewaltung nach Abs. 2 oder § 34 geltend
  macht, Anspruch auf eine besondere Gebühr für Mühewaltung für jede, wenn auch nur begonnene Stunde in der Höhe von 28,90 Euro (Anm. 1), handelt es
  sich aber um eine Tätigkeit nach § 34 Abs. 3 Z 1, in der Höhe von 19,40 Euro (Anm. 2); fällt die Teilnahme in die Zeit von 20 Uhr bis 6 Uhr oder
  auf einen Samstag, Sonntag oder gesetzlichen Feiertag, so erhöht sich die besondere Gebühr für Mühewaltung für jede, wenn auch nur begonnene
  Stunde auf 44,90 Euro (Anm. 3), handelt es sich aber um eine Tätigkeit nach § 34 Abs. 3 Z 1, auf 32 Euro (Anm. 4).“ (ab 1. 1. 2024: 49, 32,90,
  76,10 und 54,20 Euro)
* **§ 36 GebAG:** „Für das Studium des ersten Aktenbandes gebührt dem Sachverständigen je nach Schwierigkeit und Umfang der Akten ein Betrag von
  6,50 Euro (Anm. 1) bis 38,40 Euro (Anm. 2), für das Studium jedes weiteren Aktenbandes jeweils bis zu 33,90 Euro (Anm. 3) mehr.“ (ab 1. 1. 2024:
  11, 65,10 und 57,60 Euro)
* **§ 37 Abs 1 GebAG:** „Für die im Auftrag des Gerichtes durchgeführte Überprüfung des gerichtlichen Gutachtens eines anderen Sachverständigen
  oder von einander widersprechenden gerichtlichen Gutachten mehrerer Sachverständiger ist der Sachverständige mit der doppelten Gebühr zu
  entlohnen, die für das überprüfte Gutachten, bei einander widersprechenden Gutachten für das höher zu vergebührende Gutachten, jeweils samt
  Befund, nach diesem Bundesgesetz vorgesehen ist, selbst wenn er keinen Befund aufnimmt.“
* **§ 2 Abs 2 der Verordnung BGBl. II Nr. 430/2023:** „Sie ist auf die Gebühren für jene Tätigkeiten anzuwenden, welche nach dem Inkrafttreten
  dieser Verordnung begonnen worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gelesen: §§ 69 und 69a, Art 4 Z 2 BGBl. Nr. 623/1994, Art 6 BGBl. I Nr. 71/2014, Art 17 §§ 20 und 21 BGBl. I Nr. 111/2007, § 2 der Verordnung
BGBl. II Nr. 430/2023. Die Beträge gelten für Tätigkeiten ab dem 1. 1. 2024, § 25 Abs 1a für Aufträge ab dem 1. 1. 2008, die Viertelkürzung für
Aufträge ab dem 1. 1. 2015. Die Befreiung von der Warnpflicht durch das Gericht gibt es nur für Aufträge bis 31. 12. 2014. §§ 34 und 37 Abs 1 in der Fassung ab 1. 1. 2008 bzw. 1. 1. 1995; davor `none` bzw. `nichtModelliert`. Die Warnpflicht
ist keine Frist mit Ablauf: Die Unterbrechungen des Frühjahrs 2020 (COVID-19) berühren sie nicht.

## Rechtsprechung

Abgefragt am 29. 12. 2026 (`ris.py judikatur "GebAG §25"`: beim VwGH 22 Treffer, beim OGH und den Gerichten zweiter Instanz 32 Treffer, je die
ersten zehn gelesen).

* RW0000967 (OLG Wien 10Rs13/20k) und RL0000180 (OLG Linz 12Rs31/17s): Wird das Gutachten elektronisch übermittelt, sind Ausfertigungen nicht zu
  ersetzen (RL0000180 erging zur früheren Fassung des § 31 Abs 1 Z 3); in `schreibkosten` sind dann keine Zeichen für Ausfertigungen einzugeben.
* RS0059145 (OGH 15Os75/03 u. a.): Die Zeitversäumnisse eines Sachverständigen in einer Rechtssache innerhalb eines Tages werden zusammengerechnet und
  erst dann auf begonnene Stunden aufgerundet; die Eingabe von `zeitversaeumnis` ist diese Tagessumme.
* VwGH Ra 2021/16/0075 (29. 6. 2022, `ECLI:AT:VWGH:2022:RA2021160075.L01`): »Es kommt nach § 25 Abs. 1a GebAG 1975 zunächst auf die Höhe eines
  Kostenvorschusses, mangels eines solchen auf den Streitwert und schließlich auf die nach der gerichtlichen Zuständigkeit abgestuften
  Schwellenwerte an.« Das Modell folgt dieser Reihenfolge (`richtwert`).
* RL0000247 (OLG Linz, 7Bs169/23m, 2. 1. 2024): »Die Warnung muss also jedenfalls einen Betrag nennen, mit dem das Gericht und die Parteien
  bezüglich der Gutachtenskosten zu rechnen haben.«
* RG0000084 (OLG Graz, 3R164/12f, 9. 10. 2012): »Eine Anspruchskürzung im Sinne des § 25 Abs 1 a GebAG setzt voraus, dass nach einer (allenfalls
  auch verspäteten) Warnung nicht ein (zumindest sinngemäßer) Auftrag zur Fortführung der Gutachtenserstattung erfolgt.«

* VwGH 2012/03/0061 (26. 5. 2014, `ECLI:AT:VWGH:2014:2012030061.X04`, zu § 34 Abs 3): »Das Fehlen eines Schul- bzw Studienabschlusses iSd § 34
  Abs 3 Z 2 oder 3 GebAG 1975 kann nicht schon ausschlaggebend dafür sein, dass eine Gebührenobergrenze von EUR 60,-- pro Stunde (§ 34 Abs 3 Z 1
  GebAG 1975) eingezogen wäre«. Die Eingabe `Qualifikation` ist die Stufe der Tätigkeit, nicht der Abschluss der Person.

## Spannungen

### Ein verspäteter Hinweis mit anschließendem Auftrag zum Weitermachen
**Art:** Gerichte

**Wortlaut:** § 25 Abs 1a „Unterlässt der oder die Sachverständige diesen Hinweis, so entfällt insoweit der Gebührenanspruch.“, der Hinweis hat
„rechtzeitig“ zu erfolgen (`NOR40164073`).

**Rechtsprechung:** VwGH Ra 2021/16/0075 (`ECLI:AT:VWGH:2022:RA2021160075.L03`): Ein Hinweis muss »jedenfalls vor Anfall der Gebühren erfolgen«.
OLG Graz RG0000084: Die Kürzung setzt voraus, dass nach einer (allenfalls auch verspäteten) Warnung kein Auftrag zur Fortführung erfolgt.

**Modell:** Verspäteter Hinweis mit Fortführungsauftrag ergibt `offen` (`verspaetet_mit_auftrag_offen`).

## Befunde

* **Ohne Hinweis nur bis zum Richtwert (`ohne_hinweis_richtwert`):** Liegt die Gebühr über dem Richtwert und fehlt der Hinweis, bleibt nur der
  Richtwert. Der Richtwert ist der Kostenvorschuss, sonst der Streitwert, sonst 2 000 Euro, beim Landesgericht und im Ermittlungsverfahren 4 000 Euro.
* **Die Schwelle ist scharf (`bis_richtwert_voll`):** Bis zum Richtwert einschließlich braucht es keinen Hinweis.
* **Stundensätze seit 2024 sind die mit 45 vH erhöhten Grundbeträge (`saetze_aus_verordnung`):** Die Anmerkungen im RIS stimmen mit der
  Verordnung überein; wo die Verordnung von 2007 die Beträge schon erhöht hatte (§§ 32, 35, 36), mit 17 vH und dann 45 vH.
* **Ab 2015 kein richterliches Ermessen mehr bei der Kürzung (`viertel_weniger`):** Für Aufträge ab 1. 1. 2015 ist es ein Viertel; davor war die
  Höhe der Kürzung Ermessen (`none`).

## Nicht modelliert

* **Lesart zur Deckung:** Bei Zeitversäumnis und Teilnahme werden Minuten, für die Mühewaltung zusteht, zuerst abgezogen; dann zählt die
  begonnene Stunde.
* RWZ0000200 (LG für ZRS Wien 46R118/16t): keine Warnpflicht bei der Schätzung im Zwangsversteigerungsverfahren, wenn die betreibende Partei
  Verfahrenshilfe genießt; `warnpflicht` kennt diese Ausnahme nicht.
* Die Vorschüsse (§ 26). Die Tarife der §§ 43 bis 49 und 51 stehen in den Modulen `GebAG.TarifUntersuchung`, `GebAG.TarifAerzte`,
  `GebAG.TarifTier`, `GebAG.TarifKfz` und `GebAG.TarifSchaetzung`.
* Die Reise- und Aufenthaltskosten (§§ 27 bis 29, sinngemäß nach den Zeugenbestimmungen, `AustrianLawLean.GebAG.Zeuge`), die Hilfskräfte (§ 30)
  und die Kosten nach § 31 Abs 1 Z 1, 2, 4, 5 (Ersatz der tatsächlichen Kosten) und Z 6 (Umsatzsteuer).
* Volle Seiten nach § 31 Abs 1 Z 3 bei nicht nur aus Text bestehenden Schriftstücken (Eingabe der Seitenzahl ist nicht vorgesehen), Teilmengen
  unter 1 000 Schriftzeichen (`none`).
* Die Gebührenordnungen nach § 34 Abs 4 und die Schätzung nach § 34 Abs 5 (§ 273 ZPO), die Gebühr nach § 35 Abs 2 und § 37 Abs 2.
* Beträge für Tätigkeiten, die vor dem 1. 1. 2024 begonnen wurden (`none`), und Aufträge vor dem 1. 1. 2008.
* Im Verwaltungsverfahren wendet der VwGH § 25 Abs 1a nur differenziert sinngemäß an (Ra 2021/16/0075, `L07`); hier nur die Gerichte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 31, 32, 34 bis 37 GebAG (Warnpflicht und Gebühren der Sachverständigen) | `ohne_hinweis_richtwert`, `bis_richtwert_voll`, `saetze_aus_verordnung`

namespace AustrianLawLean.GebAG.Sachverstaendige

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Geltungsbeginn -/

/-- Die Beträge der Verordnung BGBl. II Nr. 430/2023 gelten für Tätigkeiten, die ab dem 1. 1. 2024 begonnen wurden (§ 2 Abs 2; Beginn am Tag des
    Inkrafttretens wie in `Zeuge.stufeAm`, Lesart).

@key 20012489/p2 -/
def inkraftBetraege : Tag := tagNr 2024 1 1

/-- § 25 Abs 1a gilt in dieser Gestalt für Aufträge ab dem 1. 1. 2008. -/
def inkraftWarnpflicht : Tag := tagNr 2008 1 1

/-- § 25 Abs 3 Satz 2 kürzt um ein Viertel bei Aufträgen ab dem 1. 1. 2015 (Art 7 BGBl. I Nr. 71/2014). -/
def inkraftViertel : Tag := tagNr 2015 1 1

/-! ## § 25 Abs 1a: Warnpflicht -/

/-- Was der Sachverständige über die zu erwartende Gebühr mitgeteilt hat. -/
inductive Hinweis where
  | keiner
  /-- Rechtzeitig, mit dem genannten Betrag in Cent. -/
  | rechtzeitig (betrag : Nat)
  /-- Ohne Betrag (RL0000247: genügt nicht). -/
  | ohneBetrag
  /-- Erst nach Anfall; `fortfuehrungsauftrag`: Das Gericht hat danach (sinngemäß) zum Weitermachen aufgetragen. -/
  | verspaetet (fortfuehrungsauftrag : Bool)
  deriving DecidableEq, Repr

/-- Die Lage für den Richtwert. -/
structure Warnlage where
  /-- Höhe des Kostenvorschusses, falls einer erlegt ist. -/
  vorschussCent : Option Nat
  /-- Wert des Streitgegenstands, falls es einen gibt. -/
  streitwertCent : Option Nat
  /-- Verfahren vor dem Landesgericht oder Ermittlungsverfahren der Staatsanwaltschaft. -/
  landesgerichtOderErmittlung : Bool
  auftrag : Tag
  hinweis : Hinweis
  /-- Hat das Gericht beim Auftrag von der Warnpflicht befreit? Wirkt nur für Aufträge vor dem 1. 1. 2015. -/
  befreit : Bool
  /-- Entfällt der Betrag über dem Richtwert auf unaufschiebbare Tätigkeiten, die vor der Warnung begonnen wurden (Satz 3)? -/
  dringend : Bool
  deriving Repr

/-- **Der Richtwert** (Reihenfolge nach VwGH Ra 2021/16/0075): Vorschuss, sonst Streitwert, sonst 2 000 bzw. 4 000 Euro. -/
def richtwert (l : Warnlage) : Nat :=
  match l.vorschussCent, l.streitwertCent with
  | some v, _ => v
  | none, some s => s
  | none, none => if l.landesgerichtOderErmittlung then 400000 else 200000

/-- Ergebnis der Warnpflicht für eine Gebühr. -/
inductive Warnergebnis where
  /-- Die Gebühr entfällt nicht. -/
  | voll
  /-- Die Gebühr entfällt, soweit sie den Betrag übersteigt. -/
  | hoechstens (betrag : Nat)
  | offen
  /-- Auftrag vor dem 1. 1. 2008. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- **§ 25 Abs 1a:** Bis zum Richtwert keine Folge; darüber kommt es auf den Hinweis an. Für Aufträge bis 31. 12. 2014 (`NOR40095135`) bestand die
    Pflicht nicht, wenn das Gericht oder die Staatsanwaltschaft beim Auftrag davon befreit hatte.

@key 10002337/p25/abs1a
@nicht-modelliert 10002337/p25/abs1: Auftrag, Weisung und Zweck der Untersuchung: was darüber hinausgeht, ist eine Frage des Einzelfalls ohne Rechengröße
@nicht-modelliert 10002337/p25/abs2: jeder zugezogene Sachverständige hat Anspruch auf die volle Gebühr; die Funktionen rechnen je Person und teilen nichts auf -/
def warnpflicht (l : Warnlage) (gebuehrCent : Nat) : Warnergebnis :=
  if l.auftrag < inkraftWarnpflicht then .nichtModelliert
  else if gebuehrCent ≤ richtwert l ∨ (l.auftrag < inkraftViertel ∧ l.befreit = true) then .voll
  else match l.hinweis with
    | .rechtzeitig n => if gebuehrCent ≤ n then .voll else .offen
    | .keiner => .hoechstens (richtwert l)
    | .ohneBetrag => .hoechstens (richtwert l)
    | .verspaetet false => if l.dringend then .offen else .hoechstens (richtwert l)
    | .verspaetet true => .offen

/-- **Bis zum Richtwert einschließlich** braucht es keinen Hinweis. -/
theorem bis_richtwert_voll (l : Warnlage) (g : Nat) (ha : inkraftWarnpflicht ≤ l.auftrag) (h : g ≤ richtwert l) :
    warnpflicht l g = .voll := by
  unfold warnpflicht
  rw [ite_eq_right (Nat.not_lt.mpr ha), ite_eq_left (Or.inl h)]

/-- **Ohne Hinweis** bleibt über dem Richtwert nur der Richtwert. -/
theorem ohne_hinweis_richtwert (l : Warnlage) (g : Nat) (ha : inkraftWarnpflicht ≤ l.auftrag) (h : richtwert l < g) (hb : l.befreit = false)
    (k : l.hinweis = .keiner) : warnpflicht l g = .hoechstens (richtwert l) := by
  unfold warnpflicht
  rw [ite_eq_right (Nat.not_lt.mpr ha), ite_eq_right (show ¬(g ≤ richtwert l ∨ (l.auftrag < inkraftViertel ∧ l.befreit = true)) by rw [hb]; simp; omega), k]

/-- **Verspäteter Hinweis mit Fortführungsauftrag:** die Gerichte gehen auseinander, also `offen`. -/
theorem verspaetet_mit_auftrag_offen (l : Warnlage) (g : Nat) (ha : inkraftWarnpflicht ≤ l.auftrag) (h : richtwert l < g) (hb : l.befreit = false)
    (k : l.hinweis = .verspaetet true) : warnpflicht l g = .offen := by
  unfold warnpflicht
  rw [ite_eq_right (Nat.not_lt.mpr ha), ite_eq_right (show ¬(g ≤ richtwert l ∨ (l.auftrag < inkraftViertel ∧ l.befreit = true)) by rw [hb]; simp; omega), k]

/-- Landesgericht ohne Vorschuss und Streitwert: 4 000 Euro, Grenze auf den Cent. -/
def beispielLandesgericht : Warnlage := ⟨none, none, true, tagNr 2026 3 1, .keiner, false, false⟩

example : warnpflicht beispielLandesgericht 400000 = .voll ∧ warnpflicht beispielLandesgericht 400001 = .hoechstens 400000 ∧
    warnpflicht { beispielLandesgericht with landesgerichtOderErmittlung := false } 200001 = .hoechstens 200000 ∧
    warnpflicht { beispielLandesgericht with vorschussCent := some 100000 } 100001 = .hoechstens 100000 ∧
    warnpflicht { beispielLandesgericht with streitwertCent := some 500000 } 500000 = .voll ∧
    warnpflicht { beispielLandesgericht with hinweis := .rechtzeitig 600000 } 600000 = .voll ∧
    warnpflicht { beispielLandesgericht with hinweis := .rechtzeitig 600000 } 600001 = .offen ∧
    warnpflicht { beispielLandesgericht with hinweis := .ohneBetrag } 400001 = .hoechstens 400000 ∧
    warnpflicht { beispielLandesgericht with hinweis := .verspaetet false } 400001 = .hoechstens 400000 ∧
    warnpflicht { beispielLandesgericht with hinweis := .verspaetet false, dringend := true } 400001 = .offen ∧
    warnpflicht { beispielLandesgericht with hinweis := .verspaetet true } 400001 = .offen ∧
    warnpflicht { beispielLandesgericht with auftrag := tagNr 2007 12 31 } 100 = .nichtModelliert ∧
    warnpflicht { beispielLandesgericht with auftrag := tagNr 2014 12 31, befreit := true } 400001 = .voll ∧
    warnpflicht { beispielLandesgericht with auftrag := tagNr 2015 1 1, befreit := true } 400001 = .hoechstens 400000 := by decide

/-! ## § 25 Abs 3: unvollendet, verspätet, mangelhaft -/

/-- **§ 25 Abs 3 Satz 1:** Bei Unvollendung aus Verschulden gibt es nichts, sonst den der Tätigkeit entsprechenden Teil (Eingabe).

@key 10002337/p25/abs3/satz1 -/
def unvollendet (ausVerschulden : Bool) (entsprechenderTeilCent : Nat) : Nat :=
  if ausVerschulden then 0 else entsprechenderTeilCent

/-- **§ 25 Abs 3 Satz 2:** Die Gebühr für Mühewaltung ist bei verschuldeter Fristüberschreitung oder bei einem Gutachten, das nur deshalb einer
    Erörterung bedarf, um ein Viertel zu mindern. `none`: Auftrag vor dem 1. 1. 2015 oder ein Viertel nicht in ganzen Cent (die Rundung auf volle
    Euro nach § 39 Abs 2 gilt für den Gebührenbetrag, nicht für diesen Zwischenschritt).

@key 10002337/p25/abs3/satz2 -/
def muehewaltungGemindert (auftrag : Tag) (mangel : Bool) (muehewaltungCent : Nat) : Option Nat :=
  if !mangel then some muehewaltungCent
  else if auftrag < inkraftViertel then none
  else if muehewaltungCent % 4 = 0 then some (muehewaltungCent / 4 * 3) else none

/-- **Ein Viertel weniger:** Die gekürzte Gebühr samt Viertel ergibt die volle. -/
theorem viertel_weniger (t : Tag) (h : inkraftViertel ≤ t) (m : Nat) (hm : m % 4 = 0) :
    ∃ g, muehewaltungGemindert t true m = some g ∧ g + m / 4 = m := by
  refine ⟨m / 4 * 3, ?_, by omega⟩
  unfold muehewaltungGemindert
  simp [Nat.not_lt.mpr h, hm]

example : muehewaltungGemindert (tagNr 2026 1 1) true 40000 = some 30000 ∧
    muehewaltungGemindert (tagNr 2026 1 1) false 40000 = some 40000 ∧
    muehewaltungGemindert (tagNr 2014 12 31) true 40000 = none ∧
    muehewaltungGemindert (tagNr 2015 1 1) true 40001 = none ∧
    unvollendet true 500 = 0 ∧ unvollendet false 500 = 500 := by decide

/-! ## § 31: Schreibkosten und elektronischer Rechtsverkehr -/

/-- **§ 31 Abs 1 Z 3** (ab 2024: 2,90 Euro je 1 000 Zeichen der Urschrift, 0,90 Euro je 1 000 Zeichen einer Ausfertigung), nur für Texte.
    `ausfertigungZeichen` zählt alle Ausfertigungen zusammen. `none`: vor 2024 begonnen oder nicht in ganzen Tausendern.

@key 10002337/p31/abs1/z3
@nicht-modelliert 10002337/p31/abs1/satz1: Einleitung der Aufzählung: welche Kosten notwendig und variabel sind, ist eine Frage des Einzelfalls
@nicht-modelliert 10002337/p31/abs1/z1: Materialkosten in tatsächlicher Höhe; der Betrag folgt aus den Belegen, nicht aus dem Gesetz
@nicht-modelliert 10002337/p31/abs1/z2: Verbrauchsmaterial in tatsächlicher Höhe; der Betrag folgt aus den Belegen
@nicht-modelliert 10002337/p31/abs1/z4: Benützung besonderer Geräte in tatsächlicher Höhe; der Betrag folgt aus den Belegen
@nicht-modelliert 10002337/p31/abs1/z5: Fremdleistungen und Entgelte in tatsächlicher Höhe; der Betrag folgt aus den Belegen
@nicht-modelliert 10002337/p31/abs1/z6: die Umsatzsteuer richtet sich nach dem UStG 1994, dessen Satz hier nicht geprüft ist
@nicht-modelliert 10002337/p31/abs2: alle anderen Aufwendungen sind mit der Mühewaltung abgegolten, ohne eigenen Betrag; Satz 2 ist die Anmerkung zu den Beträgen -/
def schreibkosten (beginn : Tag) (urschriftZeichen ausfertigungZeichen : Nat) : Option Nat :=
  if beginn < inkraftBetraege then none
  else if urschriftZeichen % 1000 = 0 ∧ ausfertigungZeichen % 1000 = 0 then
    some (urschriftZeichen / 1000 * 290 + ausfertigungZeichen / 1000 * 90)
  else none

/-- **§ 31 Abs 1a** (ab 2024: 13,20 Euro für Gutachten samt Gebührenantrag im elektronischen Rechtsverkehr, 2,30 Euro je weiterer notwendiger
    Übersendung). Übersendungen zum Gebührenbestimmungsantrag zählen nicht mit (Satz 2).

@key 10002337/p31/abs1a -/
def ervGebuehr (beginn : Tag) (gutachtenPerErv : Bool) (weitereSendungen : Nat) : Option Nat :=
  if beginn < inkraftBetraege then none
  else some ((if gutachtenPerErv then 1320 else 0) + weitereSendungen * 230)

example : schreibkosten (tagNr 2026 1 1) 10000 20000 = some (2900 + 1800) ∧ schreibkosten (tagNr 2026 1 1) 10500 0 = none ∧
    schreibkosten (tagNr 2023 12 31) 1000 0 = none ∧ ervGebuehr (tagNr 2024 1 1) true 2 = some 1780 ∧
    ervGebuehr (tagNr 2023 12 31) true 0 = none ∧ ervGebuehr (tagNr 2024 1 1) false 0 = some 0 := by decide

/-! ## § 32: Entschädigung für Zeitversäumnis -/

/-- **§ 32 Abs 1 und 2** (ab 2024: 32,90 Euro je begonnene Stunde). `minutenAusserNacht` und `minutenNacht` (22 bis 6 Uhr) sind die versäumten
    Zeiten; `nachtVergeben`: Für die Nacht steht ein Schlafwagen oder die Nächtigungsgebühr zu (Z 2). `gedecktAusserNacht`, `gedecktNacht`: davon
    die Minuten, für die Anspruch auf Gebühr für Mühewaltung besteht („so weit nicht“, Z 1); sie werden abgezogen, dann zählt die begonnene
    Stunde (**Lesart**). Die Minuten sind alle Zeitversäumnisse eines Tages in derselben Rechtssache zusammen (RS0059145). `none`: vor 2024
    begonnen oder mehr gedeckte als versäumte Minuten.

@key 10002337/p32/abs1
@key 10002337/p32/abs2 -/
def zeitversaeumnis (beginn : Tag) (nachtVergeben : Bool) (minutenAusserNacht minutenNacht gedecktAusserNacht gedecktNacht : Nat) : Option Nat :=
  if beginn < inkraftBetraege then none
  else if minutenAusserNacht < gedecktAusserNacht ∨ minutenNacht < gedecktNacht then none
  else some (Zeuge.begonneneStunden
    ((minutenAusserNacht - gedecktAusserNacht) + (if nachtVergeben then 0 else minutenNacht - gedecktNacht)) * 3290)

/-- **§ 32 Abs 3:** Bei `faelle` Verhandlungen an einem Tag in Zusammenhang wird die versäumte Zeit zu gleichen Teilen aufgeteilt; je Fall zählt
    die begonnene Stunde (**Lesart**: erst teilen, dann je Fall aufrunden).

@key 10002337/p32/abs3 -/
def stundenJeFall (gesamtMinuten faelle : Nat) : Option Nat :=
  if faelle = 0 then none else some ((gesamtMinuten + (60 * faelle - 1)) / (60 * faelle))

example : zeitversaeumnis (tagNr 2026 1 1) false 61 0 0 0 = some 6580 ∧ zeitversaeumnis (tagNr 2026 1 1) false 60 0 0 0 = some 3290 ∧
    zeitversaeumnis (tagNr 2026 1 1) false 30 31 0 0 = some 6580 ∧ zeitversaeumnis (tagNr 2026 1 1) true 30 31 0 0 = some 3290 ∧
    zeitversaeumnis (tagNr 2026 1 1) false 120 0 60 0 = some 3290 ∧ zeitversaeumnis (tagNr 2026 1 1) false 61 0 61 0 = some 0 ∧
    zeitversaeumnis (tagNr 2026 1 1) false 30 60 0 30 = some 3290 ∧ zeitversaeumnis (tagNr 2026 1 1) false 30 0 31 0 = none ∧
    zeitversaeumnis (tagNr 2026 1 1) false 0 30 0 31 = none ∧ zeitversaeumnis (tagNr 2023 12 31) false 61 0 0 0 = none ∧
    stundenJeFall 120 2 = some 1 ∧ stundenJeFall 121 2 = some 2 ∧ stundenJeFall 121 0 = none := by decide

example : zeitversaeumnis (tagNr 2024 1 1) true 60 30 0 0 = some 3290 := by decide

/-! ## § 34: Gebühr für Mühewaltung -/

/-- Die Merkmale, die nach § 34 Abs 2 zum Tarif führen. -/
structure Verfahrensart where
  verfahrenshilfeEinerPartei : Bool
  /-- Die oder der Sachverständige verzichtet auf die Zahlung der gesamten Gebühr aus Amtsgeldern. -/
  verzichtAufAmtsgelder : Bool
  strafsache : Bool
  arbeitsrechtssacheNach50Abs2 : Bool
  sozialrechtssache : Bool
  insolvenz : Bool
  ausserStreit : Bool
  /-- Das Verfahren über das Erbrecht. -/
  erbrechtsverfahren : Bool
  verweisAndererVorschrift : Bool
  deriving Repr

/-- § 34 in dieser Fassung seit dem 1. 1. 2008, § 37 Abs 1 seit dem 1. 1. 1995. -/
def inkraftMuehewaltung : Tag := tagNr 2008 1 1
def inkraftUeberpruefung : Tag := tagNr 1995 1 1

/-- Die Merkmale des § 34 Abs 2 Satz 1. -/
def tarifMerkmal (v : Verfahrensart) : Bool :=
  v.verfahrenshilfeEinerPartei || !v.verzichtAufAmtsgelder || v.strafsache || v.arbeitsrechtssacheNach50Abs2 || v.sozialrechtssache ||
    v.insolvenz || (v.ausserStreit && !v.erbrechtsverfahren) || v.verweisAndererVorschrift

/-- **§ 34 Abs 2 Satz 1:** Nach den Tarifen zu bestimmen (sonst nach Abs 1 nach den außergerichtlichen Einkünften). `none` vor 2008.

@key 10002337/p34/abs2/satz1 -/
def nachTarif (stichtag : Tag) (v : Verfahrensart) : Option Bool :=
  if stichtag < inkraftMuehewaltung then none else some (tarifMerkmal v)

/-- **§ 34 Abs 2 Satz 2:** Bei Leistungen, die nicht nach Tarif zu entlohnen sind, aber in einem Tarifverfahren erbracht werden, ist von der nach
    Abs 1 bemessenen Gebühr ein Abschlag von 20 vH vorzunehmen. `none` vor 2008 oder wenn 20 vH nicht in ganzen Cent sind.

@key 10002337/p34/abs2/satz2 -/
def mitAbschlag (stichtag : Tag) (v : Verfahrensart) (gebuehrNachAbs1Cent : Nat) : Option Nat :=
  match nachTarif stichtag v with
  | none => none
  | some false => some gebuehrNachAbs1Cent
  | some true => if gebuehrNachAbs1Cent % 5 = 0 then some (gebuehrNachAbs1Cent / 5 * 4) else none

/-- Der bürgerliche Rechtsstreit ohne Verfahrenshilfe, mit Verzicht auf die Amtsgelder. -/
def beispielZivil : Verfahrensart := ⟨false, true, false, false, false, false, false, false, false⟩

example : tarifMerkmal beispielZivil = false ∧ tarifMerkmal { beispielZivil with verzichtAufAmtsgelder := false } = true ∧
    tarifMerkmal { beispielZivil with strafsache := true } = true ∧ tarifMerkmal { beispielZivil with verfahrenshilfeEinerPartei := true } = true ∧
    tarifMerkmal { beispielZivil with ausserStreit := true } = true ∧
    tarifMerkmal { beispielZivil with ausserStreit := true, erbrechtsverfahren := true } = false ∧
    tarifMerkmal { beispielZivil with arbeitsrechtssacheNach50Abs2 := true } = true ∧
    tarifMerkmal { beispielZivil with sozialrechtssache := true } = true ∧ tarifMerkmal { beispielZivil with insolvenz := true } = true ∧
    tarifMerkmal { beispielZivil with verweisAndererVorschrift := true } = true ∧
    nachTarif (tagNr 2007 12 31) beispielZivil = none ∧ nachTarif (tagNr 2008 1 1) beispielZivil = some false ∧
    mitAbschlag (tagNr 2026 1 1) beispielZivil 10000 = some 10000 ∧
    mitAbschlag (tagNr 2026 1 1) { beispielZivil with strafsache := true } 10000 = some 8000 ∧
    mitAbschlag (tagNr 2026 1 1) { beispielZivil with strafsache := true } 10001 = none ∧
    mitAbschlag (tagNr 2007 12 31) beispielZivil 10000 = none := by decide

/-- Die Qualifikationsstufen des § 34 Abs 3 (Z 1 bis 3). -/
inductive Qualifikation where
  | keineQualifizierte
  | hoeherSchule
  | universitaet
  deriving DecidableEq, Repr

/-- **§ 34 Abs 3:** Gebührenrahmen je begonnene Stunde in Cent, Werte ab 1. 1. 2024. -/
def rahmen : Qualifikation → Nat × Nat
  | .keineQualifizierte => (2900, 8700)
  | .hoeherSchule => (7250, 14500)
  | .universitaet => (11600, 21750)

/-- **§ 34 Abs 1 bis 3:** Ist ein Stundensatz zulässig? `abschlag`: In einem Tarifverfahren wird eine nicht tarifierte Leistung nach Abs 1 bemessen
    und um 20 vH gekürzt (Abs 2 Satz 2; VwGH 2012/03/0061). Ohne Abschlag: `nein` unter dem Mindestsatz; im Rahmen `ja`; außerhalb nur mit Nachweis
    (`offen`), sonst `nein`. Mit Abschlag gelten Rahmen und Mindestsatz zu 80 vH; ob der Abschlag unter 29 Euro führen darf, ist **offen**.
    `none` vor 2024. Die Bemessung im Rahmen bleibt richterliches Ermessen.

@key 10002337/p34/abs1/satz2
@key 10002337/p34/abs3
@nicht-modelliert 10002337/p34/abs1/satz1: beschreibt, was die Mühewaltung deckt; der Betrag folgt aus Satz 2
@nicht-modelliert 10002337/p34/abs4: Sätze einer gesetzlichen Gebührenordnung gelten als üblich bezogene Einkünfte; die Einkünfte sind nicht Teil der Eingaben
@nicht-modelliert 10002337/p34/abs5: Verweis auf § 273 ZPO (Schätzung nach freier Überzeugung des Gerichts) und die Anmerkungen zu den Beträgen -/
def satzZulaessig (beginn : Tag) (q : Qualifikation) (abschlag nachweisAnderes : Bool) (satzCent : Nat) : Option Wertung :=
  if beginn < inkraftBetraege then none
  else if abschlag then
    if satzCent * 5 < 2900 * 4 then some .nein
    else if (rahmen q).1 * 4 ≤ satzCent * 5 ∧ satzCent * 5 ≤ (rahmen q).2 * 4 then
      (if satzCent < 2900 then some .offen else some .ja)
    else if nachweisAnderes then some .offen else some .nein
  else if satzCent < 2900 then some .nein
  else if (rahmen q).1 ≤ satzCent ∧ satzCent ≤ (rahmen q).2 then some .ja
  else if nachweisAnderes then some .offen else some .nein

/-- **Ohne Abschlag** ist auch mit Nachweis ein Satz unter 29 Euro unzulässig. -/
theorem mindestsatz (t : Tag) (h : inkraftBetraege ≤ t) (q : Qualifikation) (n : Bool) (s : Nat) (hs : s < 2900) :
    satzZulaessig t q false n s = some .nein := by
  unfold satzZulaessig
  rw [ite_eq_right (Nat.not_lt.mpr h), ite_eq_right (by decide), ite_eq_left hs]

example : satzZulaessig (tagNr 2026 1 1) .universitaet true false 9280 = some .ja ∧
    satzZulaessig (tagNr 2026 1 1) .universitaet true false 17401 = some .nein ∧
    satzZulaessig (tagNr 2026 1 1) .universitaet true true 17401 = some .offen ∧
    satzZulaessig (tagNr 2026 1 1) .keineQualifizierte true false 2320 = some .offen ∧
    satzZulaessig (tagNr 2026 1 1) .keineQualifizierte true true 2319 = some .nein := by decide

/-- Die Rahmen überlappen sich nicht rückwärts: Die höhere Stufe beginnt und endet höher. -/
theorem rahmen_steigt : (rahmen .keineQualifizierte).1 < (rahmen .hoeherSchule).1 ∧
    (rahmen .hoeherSchule).1 < (rahmen .universitaet).1 ∧ (rahmen .keineQualifizierte).2 < (rahmen .hoeherSchule).2 ∧
    (rahmen .hoeherSchule).2 < (rahmen .universitaet).2 := by decide

example : satzZulaessig (tagNr 2026 1 1) .universitaet false false 11600 = some .ja ∧
    satzZulaessig (tagNr 2026 1 1) .universitaet false false 21750 = some .ja ∧
    satzZulaessig (tagNr 2026 1 1) .universitaet false false 21751 = some .nein ∧
    satzZulaessig (tagNr 2026 1 1) .universitaet false true 21751 = some .offen ∧
    satzZulaessig (tagNr 2026 1 1) .universitaet false false 11599 = some .nein ∧
    satzZulaessig (tagNr 2026 1 1) .keineQualifizierte false false 2900 = some .ja ∧
    satzZulaessig (tagNr 2026 1 1) .keineQualifizierte false false 2899 = some .nein ∧
    satzZulaessig (tagNr 2023 12 31) .universitaet false false 12000 = none := by decide

/-! ## § 35: Teilnahme an der Verhandlung und § 36: Aktenstudium -/

/-- **§ 35 Abs 1** (Werte ab 2024): je begonnene Stunde 49 Euro, bei Tätigkeiten der Stufe Z 1 32,90; zwischen 20 und 6 Uhr, an Samstagen,
    Sonntagen und Feiertagen 76,10 bzw. 54,20. `zeitraumErhoeht` gibt an, ob die Stunde in diese Zeit fällt (Stunden, die nur teilweise
    hineinfallen, ordnet der Aufrufer zu). -/
def teilnahmeSatz (beginn : Tag) (q : Qualifikation) (zeitraumErhoeht : Bool) : Option Nat :=
  if beginn < inkraftBetraege then none
  else some (match q, zeitraumErhoeht with
    | .keineQualifizierte, false => 3290
    | .keineQualifizierte, true => 5420
    | _, false => 4900
    | _, true => 7610)

/-- **§ 35 Abs 1:** Gebühr für die Teilnahme. `muehewaltungMinuten`: Minuten der Teilnahme, für die Mühewaltung nach § 34 oder § 35 Abs 2
    geltend gemacht wird; „soweit“ sie das tut, entfällt die Teilnahmegebühr. Sie werden abgezogen, dann zählt die begonnene Stunde
    (**Lesart**). `none` vor 2024 oder wenn mehr Minuten gedeckt sind als teilgenommen wurde.

@key 10002337/p35/abs1

@nicht-modelliert 10002337/p35/abs2: weitere Gebühr für Ergänzung oder Erläuterung: Höhe nach richterlichem Ermessen im Verhältnis zur Grundleistung, ohne Betrag; Satz 2 ist die Anmerkung zu den Beträgen -/
def teilnahmeGebuehr (beginn : Tag) (q : Qualifikation) (zeitraumErhoeht : Bool) (minuten muehewaltungMinuten : Nat) : Option Nat :=
  if minuten < muehewaltungMinuten then none
  else (teilnahmeSatz beginn q zeitraumErhoeht).map (· * Zeuge.begonneneStunden (minuten - muehewaltungMinuten))

example : teilnahmeGebuehr (tagNr 2026 1 1) .universitaet false 90 0 = some 9800 ∧
    teilnahmeGebuehr (tagNr 2026 1 1) .universitaet true 60 0 = some 7610 ∧
    teilnahmeGebuehr (tagNr 2026 1 1) .keineQualifizierte false 61 0 = some 6580 ∧
    teilnahmeGebuehr (tagNr 2026 1 1) .keineQualifizierte true 1 0 = some 5420 ∧
    teilnahmeGebuehr (tagNr 2026 1 1) .hoeherSchule false 90 90 = some 0 ∧
    teilnahmeGebuehr (tagNr 2026 1 1) .hoeherSchule false 90 30 = some 4900 ∧
    teilnahmeGebuehr (tagNr 2026 1 1) .hoeherSchule false 90 29 = some 9800 ∧
    teilnahmeGebuehr (tagNr 2026 1 1) .hoeherSchule false 90 91 = none ∧
    teilnahmeGebuehr (tagNr 2023 1 1) .hoeherSchule false 90 0 = none := by decide

/-- **§ 36** (ab 2024): Rahmen der Gebühr für das Studium von `baende` Aktenbänden in Cent: 11 bis 65,10 Euro für den ersten Band, für jeden
    weiteren bis zu 57,60 Euro mehr. `none` ohne Band oder vor 2024.

@key 10002337/p36/t1 -/
def aktenstudium (beginn : Tag) (baende : Nat) : Option (Nat × Nat) :=
  if beginn < inkraftBetraege ∨ baende = 0 then none else some (1100, 6510 + (baende - 1) * 5760)

/-- Mehr Bände heben nur die Obergrenze, um genau 57,60 Euro je Band. -/
theorem aktenstudium_je_band (t : Tag) (h : inkraftBetraege ≤ t) (n : Nat) (hn : n ≠ 0) :
    aktenstudium t (n + 1) = (aktenstudium t n).map (fun p => (p.1, p.2 + 5760)) := by
  unfold aktenstudium
  simp [Nat.not_lt.mpr h, hn]
  omega

example : aktenstudium (tagNr 2026 1 1) 1 = some (1100, 6510) ∧ aktenstudium (tagNr 2026 1 1) 3 = some (1100, 18030) ∧
    aktenstudium (tagNr 2026 1 1) 0 = none ∧ aktenstudium (tagNr 2023 12 31) 1 = none := by decide

/-! ## § 37 Abs 1: Überprüfung eines anderen Gutachtens -/

/-- **§ 37 Abs 1:** Doppelte Gebühr des überprüften Gutachtens, bei einander widersprechenden die des höher vergebührten (samt Befund), in Cent.
    `none` ohne Gutachten oder vor 1995. Die Eingaben sind die nach dem Gesetz vorgesehenen Gebühren.

@key 10002337/p37/abs1
@nicht-modelliert 10002337/p37/abs2: höhere Gebühr nach Verzicht, wenn die Parteien zustimmen oder als Vertretene nicht widersprechen: es gilt der verzeichnete Betrag, nichts zu berechnen -/
def ueberpruefungsGebuehr (stichtag : Tag) (gebuehren : List Nat) : Option Nat :=
  if stichtag < inkraftUeberpruefung ∨ gebuehren = [] then none else some (2 * gebuehren.foldl Nat.max 0)

example : ueberpruefungsGebuehr (tagNr 2026 1 1) [100000] = some 200000 ∧ ueberpruefungsGebuehr (tagNr 2026 1 1) [100000, 150000] = some 300000 ∧
    ueberpruefungsGebuehr (tagNr 2026 1 1) [150000, 100000] = some 300000 ∧ ueberpruefungsGebuehr (tagNr 2026 1 1) [] = none ∧
    ueberpruefungsGebuehr (tagNr 1994 12 31) [100] = none := by decide

/-! ## Die Beträge und die Verordnungen -/

/-- **Die Werte ab 2024 aus dem Gesetzestext:** Wo die Verordnung von 2007 noch nicht erfasst hatte (§ 31 und § 34), ist es der Grundbetrag mit
    45 vH (§ 31 Abs 1a: 10 vH), sonst zuerst 17 vH, dann 45 vH, jeweils auf volle 10 Cent. Prüft die Zahlen des Modells am Rechenweg.

@key 20012489/p1 -/
theorem saetze_aus_verordnung :
    Zeuge.aufgewertet 200 45 = 290 ∧ Zeuge.aufgewertet 60 45 = 90 ∧ Zeuge.aufgewertet 1200 10 = 1320 ∧ Zeuge.aufgewertet 210 10 = 230 ∧
    Zeuge.aufgewertet 2000 45 = 2900 ∧ Zeuge.aufgewertet 6000 45 = 8700 ∧ Zeuge.aufgewertet 5000 45 = 7250 ∧
    Zeuge.aufgewertet 10000 45 = 14500 ∧ Zeuge.aufgewertet 8000 45 = 11600 ∧ Zeuge.aufgewertet 15000 45 = 21750 ∧
    Zeuge.aufgewertet (Zeuge.aufgewertet 1940 17) 45 = 3290 ∧ Zeuge.aufgewertet (Zeuge.aufgewertet 2890 17) 45 = 4900 ∧
    Zeuge.aufgewertet (Zeuge.aufgewertet 4490 17) 45 = 7610 ∧ Zeuge.aufgewertet (Zeuge.aufgewertet 3200 17) 45 = 5420 ∧
    Zeuge.aufgewertet (Zeuge.aufgewertet 650 17) 45 = 1100 ∧ Zeuge.aufgewertet (Zeuge.aufgewertet 3840 17) 45 = 6510 ∧
    Zeuge.aufgewertet (Zeuge.aufgewertet 3390 17) 45 = 5760 ∧
    rahmen .keineQualifizierte = (Zeuge.aufgewertet 2000 45, Zeuge.aufgewertet 6000 45) ∧
    rahmen .hoeherSchule = (Zeuge.aufgewertet 5000 45, Zeuge.aufgewertet 10000 45) ∧
    rahmen .universitaet = (Zeuge.aufgewertet 8000 45, Zeuge.aufgewertet 15000 45) ∧
    teilnahmeSatz (tagNr 2026 1 1) .universitaet false = some (Zeuge.aufgewertet (Zeuge.aufgewertet 2890 17) 45) ∧
    teilnahmeSatz (tagNr 2026 1 1) .universitaet true = some (Zeuge.aufgewertet (Zeuge.aufgewertet 4490 17) 45) ∧
    teilnahmeSatz (tagNr 2026 1 1) .keineQualifizierte false = some (Zeuge.aufgewertet (Zeuge.aufgewertet 1940 17) 45) ∧
    teilnahmeSatz (tagNr 2026 1 1) .keineQualifizierte true = some (Zeuge.aufgewertet (Zeuge.aufgewertet 3200 17) 45) ∧
    aktenstudium (tagNr 2026 1 1) 1 = some (Zeuge.aufgewertet (Zeuge.aufgewertet 650 17) 45, Zeuge.aufgewertet (Zeuge.aufgewertet 3840 17) 45) := by decide

end AustrianLawLean.GebAG.Sachverstaendige
