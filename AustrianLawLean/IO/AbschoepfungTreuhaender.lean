import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.IO.Entlohnung
import AustrianLawLean.IO.SanierungsplanUeberwachung

/-!
# Der Treuhänder im Abschöpfungsverfahren: Verteilung und Vergütung (§§ 203, 204, 207, 209 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 203 (`NOR40236987`), § 204 (`NOR40236988`), § 207 (`NOR40236990`), § 209 (`NOR40118529`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Bestellung (§ 202) in `IO.Abschoepfung`, Enthebung (§ 87) in `IO.Verwalterbestellung`, Staffel, Erhöhung und Herabsetzung (§§ 82b, 82c) in `IO.Entlohnung`, Rückstellung nach § 132 Abs 2 in `IO.Verteilung`.

* **§ 203 Abs 1:** Der Treuhänder sammelt, was er „durch die Abtretung erlangt“, und verteilt es „nach Ablauf der Abtretungserklärung binnen acht Wochen“: zuerst Masseforderungen, dann die Kosten, dann die Insolvenzgläubiger. Früher muss er verteilen, „jedenfalls wenn eine Quote von zumindest 10% verteilt werden kann“.
* **§ 203 Abs 2:** Er verwertet, was der Schuldner herausgibt. Er kann das dem Schuldner auftragen; der Verkauf „ist nur wirksam, wenn der Treuhänder zustimmt“. Das Gericht kann ihm auftragen zu prüfen, „ob der Schuldner seine Obliegenheiten erfüllt“.
* **§ 204:** Er bekommt 6, 4 und 2 Prozent der Eingänge, „mindestens jedoch 15 Euro monatlich“. „Die Mindestvergütung kann nicht herabgesetzt werden“.
* **§ 207:** Wer nicht angemeldet hat, bekommt nur etwas, wenn er „von der Eröffnung des Insolvenzverfahrens nicht verständigt“ wurde, die Forderung feststeht und er das dem Treuhänder anzeigt. Die Prüfung kostet ihn „50 Euro zuzüglich Umsatzsteuer“.
* **§ 209:** Gläubiger mit einer Sicherheit schicken „14 Tage vor Ende des Kalenderjahres“ eine Aufstellung.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 203 2/1, § 207 1/1, § 209 0/1, § 204 0/0; VwGH und VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 34/23t, LG Feldkirch 2 R 96/13b.

* **OGH 8 Ob 34/23t, RS0134593** (2023): Der Schuldner darf eine Erbschaft mit Zustimmung des Treuhänders selbst verwerten. »Eine gerichtliche Genehmigung solcher Verwertungshandlungen ist im Gesetz nicht vorgesehen.«
* **LG Feldkirch 2 R 96/13b, RFE0100018** (2013): Der Treuhänder kann einen Beschluss anfechten, den das Insolvenzgericht »ohne gesetzliche« Grundlage über das Pfandrecht an den Bezügen gefasst hat.
* **OGH RS0115401** (zur KO, 2001): Prozesse führt der Schuldner mit Eigenverwaltung weiter selbst, nicht der Treuhänder.
* **OGH RS0115409** (zur KO, 2001): § 209 Abs 1 gilt nur, wenn die Sicherheit unbestritten ist. Für eine bestrittene »ist im Gesetz keine ausdrückliche Regelung vorgesehen«.
* **LG Eisenstadt 13 R 212/04f, RES0000043** (zur KO, 2004): Hält der Treuhänder eine vollstreckbare Forderung für erloschen, »so ist darüber im Zivilprozess zu entscheiden«, nicht vom Insolvenzgericht.
* **LG Feldkirch 2 R 9/09b, RFE0000181** (zur KO, 2009): Eine Steuergutschrift für Jahre vor der Konkurseröffnung bekommt nicht der Treuhänder. Ist sie pfändbar, wird sie nach § 138 nachträglich verteilt.

**Materialien** (Auslegungshilfe): ErläutRV 950 BlgNR XXVII. GP: Der Mindestbetrag von 15 Euro gilt auch dann, wenn nichts eingeht. ‚Bei seltenen oder keinen Eingängen auf dem Treuhandkonto‘ sei der Aufwand sogar höher. ErläutRV 988 BlgNR XXI. GP: ‚Feststehen bedeutet hiebei nicht‘, dass es schon einen Exekutionstitel gibt, etwa ein vollstreckbares Urteil; ob sie feststeht, prüft im Einzelfall auch der Treuhänder. ErläutRV 1588 BlgNR XXV. GP: Statt jährlich wird erst am Ende verteilt, weil oft ‚nur kleine oder gar keine Beträge‘ da sind.

## Befunde

* **Die Gläubiger kommen zuletzt** (`verteilung_vorrang`, `verteilung_summe_hoechstens_betrag`, `glaeubiger_bekommen_nie_weniger`): Erst wenn Masseforderungen und Kosten ganz bezahlt sind, bekommen sie etwas.
* **Fünf Jahre lang 15 Euro im Monat** (`io_treuhaender_verguetung`): Das sind 900 Euro ohne Umsatzsteuer, auch wenn nichts eingeht. Bei schwankenden Eingängen ist nicht geklärt, ob der Mindestbetrag für jeden Monat oder im Ganzen verglichen wird; für das ganze Verfahren verglichen ist nie teurer (`verguetung_im_ganzen_nie_hoeher`).
* **Genehmigung durch das Gericht hilft nicht** (`io_treuhaender_verwertung`): Es zählt nur die Zustimmung des Treuhänders.
* **Stichtag ohne Verteilung** (`io_treuhaender_aufstellung`): § 209 verlangt die Aufstellung weiter jährlich, obwohl seit 2017 nicht mehr jährlich verteilt wird.

## Auslegung

* **Acht Wochen:** Es ist nicht entschieden, ob ein freier Tag am Ende die Frist verschiebt; dort antwortet das Modell `offen`.
* **10 Prozent:** Gerechnet wird, was nach Masseforderungen und Kosten bleibt, im Verhältnis zu allen Insolvenzforderungen, die zu berücksichtigen sind.
* **Herabsetzung bis zum Mindestbetrag:** Darüber darf das Gericht herabsetzen, darunter nicht. Für Tätigkeiten bis 1. August 2021 haben manche Gerichte auch den Mindestbetrag gekürzt (ErläutRV 950); das Modell antwortet dort mit dem verlangten Betrag.
* **§ 209 bei Verteilungen unter dem Jahr:** Das Modell nimmt den letzten 17. Dezember vor der Verteilung. Eine spätere oder eine ältere Aufstellung ist `offen`.

## Zeitlicher Bereich

* § 203: Anträge auf Einleitung nach dem 16. Juli 2021 (§ 283 Abs 6, `NOR40237003`). Davor fehlte nur die Regel über die Verwertung (`NOR40194018`). Bei Anträgen bis 31. Oktober 2017 wird am Jahresende verteilt, eine Regel über 10 Prozent gibt es dort nicht (`NOR40118523`; § 279 Abs 3, `NOR40214130`).
* § 204: Der Mindestbetrag von 15 Euro und das Verbot der Kürzung gelten für Tätigkeiten nach dem 1. August 2021 (§ 283 Abs 7), davor 10 Euro (`NOR40118524`).
* § 207: Dass der Gläubiger nicht verständigt worden sein darf, gilt für Anträge nach dem 16. Juli 2021 (davor `NOR40118527`).

## Nicht modelliert

* Mitteilung an den Drittschuldner, getrennte Verwahrung, Rechnungslegung im Einzelnen, Umsatzsteuer auf die Vergütung, Verfahren nach § 125, Haftung des Treuhänders.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 203, 204, 207, 209 IO (Treuhänder im Abschöpfungsverfahren: Verteilung, Verwertung, Vergütung, nicht angemeldete und gesicherte Forderungen), OGH 8 Ob 34/23t, LG Feldkirch 2 R 96/13b | `verteilung_summe_hoechstens_betrag`, `verteilung_vorrang`, `glaeubiger_bekommen_nie_weniger`, `io_treuhaender_verteilung`, `io_treuhaender_acht_wochen`, `io_treuhaender_vorzeitig`, `io_treuhaender_verwertung`, `io_treuhaender_pruefauftrag`, `io_treuhaender_enthebung`, `io_treuhaender_verguetung`, `verguetung_im_ganzen_nie_hoeher`, `io_treuhaender_herabsetzung`, `io_treuhaender_erhoehung`, `io_treuhaender_nicht_angemeldet`, `io_treuhaender_pruefkosten`, `io_treuhaender_aufstellung`, `io_treuhaender_rueckstellung`

namespace AustrianLawLean.IO.AbschoepfungTreuhaender

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Entlohnung (Abweichung Umstand abweichung staffelRoh)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Verteilung (§ 203 Abs 1) -/

/-- Wer von einem verteilten Betrag wie viel bekommt, in Cent. -/
structure Verteilt where
  /-- Masseforderungen. -/
  masse : Nat
  /-- Kosten des Abschöpfungsverfahrens, vor allem die Vergütung des Treuhänders. -/
  kosten : Nat
  /-- Insolvenzgläubiger, gemeinsam. -/
  glaeubiger : Nat
  deriving DecidableEq, Repr

/-- § 203 Abs 1: Verteilung von `betrag`. `m`: offene Masseforderungen. `k`: offene Kosten des Abschöpfungsverfahrens.
    * @key p203/abs1/satz3
    * @key p203/abs1/z1
    * @key p203/abs1/z2
    * @key p203/abs1/z3
    * @key p203/abs1/s1/satz1 -/
def verteile (betrag m k : Nat) : Verteilt :=
  { masse := min betrag m,
    kosten := min (betrag - min betrag m) k,
    glaeubiger := betrag - min betrag m - min (betrag - min betrag m) k }

/-- Verteilt wird genau, was eingegangen ist; Masse und Kosten bekommen nie mehr als ihre Forderung. -/
theorem verteilung_summe_hoechstens_betrag (betrag m k : Nat) :
    (verteile betrag m k).masse + (verteile betrag m k).kosten + (verteile betrag m k).glaeubiger = betrag ∧
    (verteile betrag m k).masse ≤ m ∧ (verteile betrag m k).kosten ≤ k := by
  unfold verteile
  simp
  omega

/-- Die Kosten bekommen erst etwas, wenn die Masseforderungen gedeckt sind, die Insolvenzgläubiger erst, wenn beides gedeckt ist. -/
theorem verteilung_vorrang (betrag m k : Nat) :
    (0 < (verteile betrag m k).kosten → (verteile betrag m k).masse = m) ∧
    (0 < (verteile betrag m k).glaeubiger → (verteile betrag m k).masse = m ∧ (verteile betrag m k).kosten = k) := by
  unfold verteile
  simp
  omega

/-- Geht mehr ein, bekommen die Insolvenzgläubiger nie weniger, wenn Masseforderungen und Kosten gleich bleiben. -/
theorem glaeubiger_bekommen_nie_weniger (b1 b2 m k : Nat) (h : b1 ≤ b2) :
    (verteile b1 m k).glaeubiger ≤ (verteile b2 m k).glaeubiger := by
  unfold verteile
  simp
  omega

/-- 10.000 Euro sind da, 1.000 Euro Masseforderungen und 2.000 Euro Kosten offen: 7.000 Euro für die Gläubiger. Sind nur 2.500 Euro da, bekommen sie nichts. -/
theorem io_treuhaender_verteilung : verteile 1000000 100000 200000 = ⟨100000, 200000, 700000⟩ ∧ verteile 250000 100000 200000 = ⟨100000, 150000, 0⟩ ∧ verteile 50000 100000 200000 = ⟨50000, 0, 0⟩ := by
  decide

/-- § 203 Abs 1 Satz 2 mit § 279 Abs 3: Von wann an laufen die acht Wochen für einen Betrag, der an diesem Tag eingegangen ist? `antrag`: Antrag auf das Abschöpfungsverfahren. `ablauf`: Ende der Abtretungserklärung. -/
def verteilungAb (antrag ablauf eingang : Datum) : Datum := if Datum.lt antrag ⟨2017, 11, 1⟩ then ⟨eingang.jahr, 12, 31⟩ else ablauf

/-- Hat der Treuhänder an diesem Tag rechtzeitig verteilt, wenn er nicht schon früher verteilen musste?
    * @key p203/abs1/satz2
    * @nicht-modelliert p203/abs1/satz1: Mitteilung an den Drittschuldner. -/
def rechtzeitigVerteilt (antrag ablauf eingang tag : Datum) : Wertung := inFristVerschiebungOffen (argKalender .offen) ((verteilungAb antrag ablauf eingang).plusTage 56) tag

/-- Ablauf am Montag, 1. März 2032: verteilt wird bis 26. April. Bei einem Antrag vom Oktober 2017 war es jährlich, bis 25. Februar. Endet die Frist am Sonntag, 28. März 2032, ist der Montag danach offen. -/
theorem io_treuhaender_acht_wochen :
    let neu := rechtzeitigVerteilt ⟨2027, 1, 10⟩ ⟨2032, 3, 1⟩ ⟨2028, 5, 1⟩
    let alt := rechtzeitigVerteilt ⟨2017, 10, 31⟩ ⟨2024, 12, 1⟩ ⟨2019, 5, 1⟩
    neu ⟨2032, 4, 26⟩ = .ja ∧ neu ⟨2032, 4, 27⟩ = .nein ∧ alt ⟨2020, 2, 25⟩ = .ja ∧ alt ⟨2020, 2, 26⟩ = .nein ∧
    verteilungAb ⟨2017, 11, 1⟩ ⟨2022, 12, 1⟩ ⟨2019, 5, 1⟩ = ⟨2022, 12, 1⟩ ∧ rechtzeitigVerteilt ⟨2027, 1, 10⟩ ⟨2032, 2, 1⟩ ⟨2028, 5, 1⟩ ⟨2032, 3, 28⟩ = .ja ∧ rechtzeitigVerteilt ⟨2027, 1, 10⟩ ⟨2032, 2, 1⟩ ⟨2028, 5, 1⟩ ⟨2032, 3, 29⟩ = .offen := by
  decide +kernel

/-- § 203 Abs 1 letzter Satz: Muss der Treuhänder schon vor dem Ablauf verteilen? `verteilbar`: was für die Insolvenzgläubiger da ist. `forderungen`: alle ihre Forderungen. `hinreichend`: Auch ohne 10 Prozent ist genug da.
    * @key p203/abs1/s1/satz2 -/
def vorzeitigVerteilen (verteilbar forderungen : Nat) (hinreichend : Wertung) : Ausgang :=
  if 0 < verteilbar ∧ forderungen ≤ 10 * verteilbar then .besteht else folgeWenn ((Wertung.ofBool (decide (0 < verteilbar))).und hinreichend)

/-- 50.000 Euro Schulden: Ab 5.000 Euro wird jedenfalls verteilt. Darunter kommt es darauf an, ob es sich lohnt. -/
theorem io_treuhaender_vorzeitig : vorzeitigVerteilen 500000 5000000 .nein = .besteht ∧ vorzeitigVerteilen 499999 5000000 .nein = .nichtGeregelt ∧ vorzeitigVerteilen 499999 5000000 .offen = .offen ∧ vorzeitigVerteilen 400000 5000000 .ja = .besteht ∧ vorzeitigVerteilen 0 5000000 .ja = .nichtGeregelt ∧ vorzeitigVerteilen 0 0 .ja = .nichtGeregelt ∧ vorzeitigVerteilen 1 10 .nein = .besteht ∧ vorzeitigVerteilen 1 11 .ja = .besteht := by
  decide

/-! ## Verwertung und Prüfung (§ 203 Abs 2 bis 4) -/

/-- Wer herausgegebenes Vermögen verkauft. -/
inductive Verkaeufer where
  /-- Der Treuhänder. -/
  | treuhaender
  /-- Der Schuldner. -/
  | schuldner (treuhaenderStimmtZu gerichtGenehmigt : Bool)
  deriving DecidableEq, Repr

/-- § 203 Abs 2 Satz 1 mit 8 Ob 34/23t: Ist die Verwertung wirksam?
    * @key p203/abs2/satz1 -/
def verwertung : Verkaeufer → Ausgang
  | .treuhaender | .schuldner true _ => .besteht
  | .schuldner false _ => .ausgeschlossen

/-- Verkauft der Schuldner das geerbte Haus, braucht er die Zustimmung des Treuhänders. Ein Beschluss des Gerichts ersetzt sie nicht. -/
theorem io_treuhaender_verwertung : verwertung .treuhaender = .besteht ∧ verwertung (.schuldner true false) = .besteht ∧ verwertung (.schuldner false true) = .ausgeschlossen ∧ verwertung (.schuldner false false) = .ausgeschlossen := by
  decide

/-- § 203 Abs 2 Satz 2 und 3: Kann das Gericht den Treuhänder beauftragen, die Obliegenheiten zu prüfen? `antragVersammlung`: Die Gläubigerversammlung hat es beantragt. `gedeckt`: Die Kosten sind voraussichtlich gedeckt. `vorschuss`: Jemand hat sie vorgeschossen.
    * @key p203/abs2/satz2
    * @key p203/abs2/satz3
    * @nicht-modelliert p203/abs2/satz4: unverzügliche Benachrichtigung bei einem Verstoß. -/
def pruefauftrag (antragVersammlung : Bool) (gedeckt : Wertung) (vorschuss : Bool) : Ausgang :=
  if antragVersammlung then befugnis (gedeckt.oder (Wertung.ofBool vorschuss)) else .ausgeschlossen

/-- Ein einzelner Gläubiger kann das nicht erreichen, und ohne Geld geht es auch nicht. -/
theorem io_treuhaender_pruefauftrag : pruefauftrag true .ja false = .besteht ∧ pruefauftrag true .nein true = .besteht ∧ pruefauftrag true .nein false = .ausgeschlossen ∧ pruefauftrag true .offen false = .offen ∧ pruefauftrag false .ja true = .ausgeschlossen := by
  decide

/-- § 203 Abs 4 mit § 87: Jeder Insolvenzgläubiger kann die Enthebung des Treuhänders beantragen, wie beim Sanierungsplan. Beim Insolvenzverwalter kann das ein einzelner nicht.
    * @key p203/abs4
    * @nicht-modelliert p203/abs3/satz1: Empfänger der Rechnung.
    * @nicht-modelliert p203/abs3/z1: jährliche Rechnung.
    * @nicht-modelliert p203/abs3/z2: Rechnung nach Ablauf.
    * @nicht-modelliert p203/abs3/z3: Rechnung bei Beendigung.
    * @nicht-modelliert p203/abs3/s1: Rechnungslegung. -/
theorem io_treuhaender_enthebung : SanierungsplanUeberwachung.enthebungBeantragen .einzelnerGlaeubiger = .besteht ∧ Verwalterbestellung.enthebungsantrag .einzelnerGlaeubiger = .ausgeschlossen := by
  decide

/-! ## Vergütung (§ 204) -/

/-- § 204 Abs 1 mit § 283 Abs 7: Mindestbetrag in Cent für einen Monat, je nach dem Tag der Tätigkeit. -/
def mindestImMonat (taetigkeit : Datum) : Nat := if Datum.lt ⟨2021, 8, 1⟩ taetigkeit then 1500 else 1000

/-- Prozente aus den gesamten Eingängen, in Hundertstel Prozent eines Cents. -/
def prozente (eingang : Nat) : Nat := staffelRoh eingang 200 0 [⟨4400000, 600⟩, ⟨10000000, 400⟩]

/-- Was die Prozente Monat für Monat dazubringen. `bisher`: Eingänge der Monate davor. -/
def zuwachs (bisher : Nat) : List Nat → List Nat
  | [] => []
  | m :: rest => (prozente (bisher + m) - prozente bisher) :: zuwachs (bisher + m) rest

/-- § 204 Abs 1: Regelvergütung in Cent ohne Umsatzsteuer, erster Wert: Mindestbetrag und Prozente im Ganzen verglichen, zweiter Wert: für jeden Monat verglichen. Welche Rechnung gilt, ist nicht geklärt. `mindest`: Mindestbetrag im Monat. `eingaenge`: Eingänge der einzelnen Monate.
    * @key p204/abs1/satz1
    * @key p204/abs1/satz2
    * @key p204/abs1/satz3
    * @key p204/abs1/satz4
    * @nicht-modelliert p204/abs1/satz5: Der Treuhänder darf sie von den Eingängen einbehalten.
    * @nicht-modelliert p204/abs1/satz6: Zahlung aus Amtsgeldern auf seinen Antrag. -/
def verguetung (mindest : Nat) (eingaenge : List Nat) : Nat × Nat :=
  let z := zuwachs 0 eingaenge
  (max z.sum (mindest * 10000 * z.length) / 10000, (z.map (max · (mindest * 10000))).sum / 10000)

/-- Geht fünf Jahre nichts ein, sind es 900 Euro. Bei 285 Euro im Monat bringen die Prozente 17,10 Euro und damit mehr als den Mindestbetrag. Ein Jahr mit sechs Monaten zu 1.000 Euro und sechs ohne Eingang: 360 oder 450 Euro. Von 120.000 Euro auf einmal: 5.280 Euro. -/
theorem io_treuhaender_verguetung :
    verguetung 1500 (List.replicate 60 0) = (90000, 90000) ∧ verguetung 1500 (List.replicate 60 28500) = (102600, 102600) ∧ verguetung 1500 (List.replicate 6 100000 ++ List.replicate 6 0) = (36000, 45000) ∧ verguetung 1500 [12000000] = (528000, 528000) ∧ verguetung 1500 [4400000] = (264000, 264000) ∧ verguetung 1500 [10000000] = (488000, 488000) ∧ verguetung 1500 [] = (0, 0) ∧ verguetung 1500 [3000000, 3000000, 5000000] = (508000, 508000) ∧ prozente 4400001 = 2640000400 ∧ prozente 10000001 = 4880000200 ∧
    mindestImMonat ⟨2021, 8, 1⟩ = 1000 ∧ mindestImMonat ⟨2021, 8, 2⟩ = 1500 ∧ verguetung 1000 [0] = (1000, 1000) := by
  decide +kernel

/-- Summe der größeren Werte ist nie kleiner als die größere Summe. -/
theorem summe_max (c : Nat) (l : List Nat) : max l.sum (c * l.length) ≤ (l.map (max · c)).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_one]
    omega

/-- Im Ganzen verglichen kostet der Treuhänder nie mehr als Monat für Monat. -/
theorem verguetung_im_ganzen_nie_hoeher (mindest : Nat) (eingaenge : List Nat) : (verguetung mindest eingaenge).1 ≤ (verguetung mindest eingaenge).2 :=
  Nat.div_le_div_right (summe_max _ _)

/-- § 204 Abs 2 Satz 1 mit § 283 Abs 7: Vergütung nach einer Herabsetzung auf `neu` Cent für so viele Monate.
    * @key p204/abs2/satz1 -/
def herabgesetzt (taetigkeit : Datum) (monate neu : Nat) : Nat := if Datum.lt ⟨2021, 8, 1⟩ taetigkeit then max neu (mindestImMonat taetigkeit * monate) else neu

/-- Für ein Jahr bleiben wenigstens 180 Euro. Für Tätigkeiten bis 1. August 2021 gab es dieses Verbot nicht. -/
theorem io_treuhaender_herabsetzung : herabgesetzt ⟨2027, 1, 1⟩ 12 10000 = 18000 ∧ herabgesetzt ⟨2027, 1, 1⟩ 12 25000 = 25000 ∧ herabgesetzt ⟨2021, 8, 2⟩ 12 10000 = 18000 ∧ herabgesetzt ⟨2021, 8, 1⟩ 12 5000 = 5000 := by
  decide

/-- § 204 Abs 2 mit §§ 82b und 82c: Wohin weicht die Vergütung ab? `pruefauftrag`: Der Treuhänder muss auch die Obliegenheiten prüfen. Sonst zählt der Umstand `u`.
    * @key p204/abs2/satz2
    * @nicht-modelliert p204/abs2/satz3: Über Erhöhung und Herabsetzung entscheidet das Insolvenzgericht.
    * @nicht-modelliert p204/abs2/satz4: Verfahren nach § 125. -/
def richtung (pruefauftrag : Bool) (u : Umstand) (aussergewoehnlich : Wertung) : Abweichung :=
  match pruefauftrag, abweichung u aussergewoehnlich with
  | false, a => a
  | true, .niedriger | true, .offen => .offen
  | true, _ => .hoeher

/-- Der Prüfauftrag ist ein Grund für mehr. Spricht zugleich etwas für weniger, muss das Gericht abwägen. -/
theorem io_treuhaender_erhoehung : richtung true .einfach .nein = .hoeher ∧ richtung true .gross .ja = .hoeher ∧ richtung true .einfach .ja = .offen ∧ richtung true .gross .offen = .offen ∧ richtung false .gross .ja = .hoeher ∧ richtung false .einfach .ja = .niedriger ∧ richtung false .einfach .nein = .keine := by
  decide

/-! ## Nicht angemeldete Forderungen (§ 207) -/

/-- Ein Insolvenzgläubiger, der nicht angemeldet hat. -/
structure NichtAngemeldet where
  /-- Er wurde von der Eröffnung des Insolvenzverfahrens verständigt. -/
  verstaendigt : Bool
  /-- Seine Forderung steht fest. Ein Urteil braucht es dafür nicht. -/
  stehtFest : Wertung
  /-- Er hat das dem Treuhänder angezeigt. -/
  angezeigt : Bool
  deriving DecidableEq, Repr

/-- § 207 Abs 1 mit § 283 Abs 6: Bekommt er bei den folgenden Verteilungen etwas? `antrag`: Antrag auf das Abschöpfungsverfahren.
    * @key p207/abs1 -/
def beruecksichtigt (antrag : Datum) (g : NichtAngemeldet) : Ausgang :=
  if (g.verstaendigt && Datum.lt ⟨2021, 7, 16⟩ antrag) || !g.angezeigt then .ausgeschlossen else befugnis g.stehtFest

/-- Wer verständigt war und nicht angemeldet hat, geht heute leer aus. Bei Anträgen bis 16. Juli 2021 schadete das nicht. -/
theorem io_treuhaender_nicht_angemeldet :
    beruecksichtigt ⟨2027, 1, 1⟩ ⟨false, .ja, true⟩ = .besteht ∧ beruecksichtigt ⟨2027, 1, 1⟩ ⟨true, .ja, true⟩ = .ausgeschlossen ∧ beruecksichtigt ⟨2021, 7, 17⟩ ⟨true, .ja, true⟩ = .ausgeschlossen ∧ beruecksichtigt ⟨2021, 7, 16⟩ ⟨true, .ja, true⟩ = .besteht ∧ beruecksichtigt ⟨2027, 1, 1⟩ ⟨false, .ja, false⟩ = .ausgeschlossen ∧ beruecksichtigt ⟨2027, 1, 1⟩ ⟨false, .nein, true⟩ = .ausgeschlossen ∧ beruecksichtigt ⟨2027, 1, 1⟩ ⟨false, .offen, true⟩ = .offen := by
  decide

/-- § 207 Abs 2: Was der Gläubiger ausbezahlt bekommt und was er für die Prüfung noch schuldet, in Cent. 50 Euro und 20 Prozent Umsatzsteuer werden vom Anteil abgezogen.
    * @key p207/abs2/satz1
    * @key p207/abs2/satz2 -/
def nachPruefkosten (anteil : Nat) : Nat × Nat := (anteil - 6000, 6000 - anteil)

/-- Von 200 Euro bleiben 140. Bei einem Anteil von 45 Euro zahlt er 15 Euro drauf. -/
theorem io_treuhaender_pruefkosten : nachPruefkosten 20000 = (14000, 0) ∧ nachPruefkosten 4500 = (0, 1500) ∧ nachPruefkosten 6000 = (0, 0) := by
  decide

/-! ## Gläubiger mit Sicherheiten (§ 209) -/

/-- Stand einer Sicherheit an künftigen Forderungen, etwa an den Bezügen des Schuldners. -/
inductive Sicherheit where
  /-- Sie besteht noch, der Ausfall steht nicht fest. `bestritten`: Jemand bestreitet sie. `aufstellung`: Tag der letzten Aufstellung über die offene Forderung. -/
  | besteht (bestritten : Bool) (aufstellung : Option Datum)
  /-- Sie ist erloschen. `aufstellung`: Tag, an dem der Treuhänder die Aufstellung über den Ausfall bekommen hat. -/
  | erloschen (aufstellung : Option Datum)
  deriving DecidableEq, Repr

/-- § 209 Abs 1: letzter 17. Dezember vor dieser Verteilung, 14 Tage vor Jahresende. -/
def stichtag (verteilung : Datum) : Datum := if Datum.lt ⟨verteilung.jahr, 12, 17⟩ verteilung then ⟨verteilung.jahr, 12, 17⟩ else ⟨verteilung.jahr - 1, 12, 17⟩

/-- § 209 mit RS0115409: Bekommt der gesicherte Gläubiger bei dieser Verteilung etwas?
    * @key p209/abs1/satz1
    * @key p209/abs2/satz1
    * @nicht-modelliert p209/abs2/satz2: Mitteilung des Drittschuldners, dass die Sicherheit vorzeitig erloschen ist. -/
def Sicherheit.beruecksichtigt (verteilung : Datum) : Sicherheit → Wertung
  | .besteht true _ => .offen
  | .besteht false none | .erloschen none => .nein
  | .besteht false (some a) => if Datum.lt verteilung a then .nein else if Datum.le a (stichtag verteilung) && decide (a.jahr = (stichtag verteilung).jahr) then .ja else .offen
  | .erloschen (some a) => Wertung.ofBool (Datum.le a verteilung)

/-- Verteilung am 1. Februar 2028: Die Aufstellung war bis 17. Dezember 2027 fällig. Ist die Sicherheit erloschen, zählt ab der Aufstellung über den Ausfall jede weitere Verteilung. -/
theorem io_treuhaender_aufstellung :
    let v : Datum := ⟨2028, 2, 1⟩
    (Sicherheit.besteht false (some ⟨2027, 12, 17⟩)).beruecksichtigt v = .ja ∧ (Sicherheit.besteht false (some ⟨2027, 12, 18⟩)).beruecksichtigt v = .offen ∧ (Sicherheit.besteht false (some ⟨2026, 12, 1⟩)).beruecksichtigt v = .offen ∧ (Sicherheit.besteht false (some ⟨2028, 2, 1⟩)).beruecksichtigt v = .offen ∧ (Sicherheit.besteht false (some ⟨2028, 2, 2⟩)).beruecksichtigt v = .nein ∧ (Sicherheit.besteht false none).beruecksichtigt v = .nein ∧ (Sicherheit.besteht true (some ⟨2027, 12, 1⟩)).beruecksichtigt v = .offen ∧
    (Sicherheit.erloschen none).beruecksichtigt v = .nein ∧ (Sicherheit.erloschen (some ⟨2028, 2, 1⟩)).beruecksichtigt v = .ja ∧ (Sicherheit.erloschen (some ⟨2028, 2, 2⟩)).beruecksichtigt v = .nein ∧ stichtag ⟨2027, 12, 18⟩ = ⟨2027, 12, 17⟩ ∧ stichtag ⟨2027, 12, 17⟩ = ⟨2026, 12, 17⟩ := by
  decide

/-- § 209 Abs 1 Satz 2 mit § 132 Abs 2: Was der Gläubiger zurückstellen muss, wenn er mehr bekommen hat, als ihm nach dem tatsächlichen Ausfall gebührt, in Cent. Erst nach dem Erlöschen wird abgerechnet.
    * @key p209/abs1/satz2 -/
def rueckstellung (s : Sicherheit) (erhalten gebuehrt : Nat) : Nat := match s with
  | .besteht _ _ => 0
  | .erloschen _ => erhalten - gebuehrt

/-- 3.000 Euro bekommen, 2.000 hätten gebührt: 1.000 Euro zurück, aber erst wenn die Sicherheit erloschen ist. -/
theorem io_treuhaender_rueckstellung : rueckstellung (.erloschen none) 300000 200000 = 100000 ∧ rueckstellung (.besteht false none) 300000 200000 = 0 ∧ rueckstellung (.erloschen none) 100000 200000 = 0 := by
  decide

end AustrianLawLean.IO.AbschoepfungTreuhaender
