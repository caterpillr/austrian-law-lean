import AustrianLawLean.AerzteG.Bundeshaushalt
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Disziplinarvergehen und Verjährung (§§ 136, 137)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 136 (`NOR40165473`), § 137 (`NOR40093997`).

Wer ein Disziplinarvergehen begeht (§ 136 Abs 1 und 2), für welche Taten und Personen die Disziplinarvorschriften gelten
(Abs 3 bis 6), wann nicht verfolgt wird (Abs 8) und wann die Verfolgung verjährt (§ 137).

Zitate:
* **§ 136 Abs 2 Z 2** (Auszug): „… zu einer Freiheitsstrafe von mehr als sechs Monaten oder zu einer Geldstrafe von
  zumindest 360 Tagessätzen oder zu einer Geldstrafe von mehr als 36 340 Euro verurteilt worden sind.“
* **§ 136 Abs 8:** „Ein Disziplinarvergehen ist vom Disziplinarrat nicht zu verfolgen, wenn die Schuld des Arztes gering ist und
  sein Verhalten keine oder nur unbedeutende Folgen nach sich gezogen hat.“
* **§ 137 Abs 4:** „Begeht ein Arzt innerhalb der Verjährungsfrist erneut ein gleichartiges Disziplinarvergehen, so tritt
  Verjährung nach Abs. 1 nicht ein, bevor auch für dieses Disziplinarvergehen die Verjährungsfrist abgelaufen ist.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Rechtssätze) unter ‚ÄrzteG 1998 §N‘ und ‚ÄrzteG §N‘. Justiz: kein Treffer zu
§§ 136 bis 194. VwGH: § 136 86 Treffer, § 137 15; VfGH: § 136 15, § 137 2 (alle gelesen).
* **VwGH Ra 2025/09/0076** (2026-02-23): Ein Verwaltungsstraftatbestand schließt die disziplinäre Verfolgung nicht aus
  (§ 136 Abs 5; `sperrtStraftatbestand`, dort zur schon verhängten Strafe).
* **VwGH Ra 2024/09/0079** (2025-04-24), **Ra 2025/09/0017** (2025-06-16): Das Disziplinarverfahren betrifft ein ‚civil right‘
  (Art 6 EMRK, mündliche Verhandlung); bei Äußerungen von Ärzten gilt ein strengerer Maßstab, Kritik ist aber nicht schon
  deshalb ein Vergehen.
* **VwGH Ra 2026/09/0008**, **Ra 2025/09/0078** (2026), **Ra 2023/09/0002** (2024): Einzelfälle zu Abs 1 Z 1 und 2
  (Impfbescheinigung, nicht zugelassene Arzneimittel, Aufklärung schon vor dem Behandlungsvertrag). Ob eine Tat ein Vergehen
  ist, bleibt im Modell Eingabe (`tatbestand`).
* **VfGH B446/09** (2009-12-17, `ECLI:AT:VFGH:2009:B446.2009`, im Volltext): Wer für dieselbe Werbung schon nach § 53 mit
  § 199 verwaltungsstrafrechtlich bestraft ist, darf nicht auch wegen Verletzung des Standesansehens disziplinär bestraft
  werden (Art 4 7. ZPEMRK). Im Parallelfall B1778/07 blieb die Verwaltungsstrafe bestehen.
* **VwGH Ra 2023/09/0036** (2024-09-05): Disziplinarverfahren der freien Berufe sind keine strafrechtliche Anklage; der
  „disziplinäre Überhang“ rechtfertigt eine weitere Strafe ohne Verstoß gegen Art 4 7. ZPEMRK (siehe Spannungen).
* **VwGH Ro 2014/09/0064** (2015-07-15): § 136 Abs 2 ist kein eigener Tatbestand, sondern umschreibt Fälle des Abs 1; bei
  Tagessätzen kommt es auf die Höhe des Betrags nicht an.
* **VwGH Ra 2020/09/0009** (2022-02-28), **Ra 2020/09/0034** (2022-06-14), **Ra 2021/09/0014** (2022-06-22): Abs 8 verlangt geringe Schuld und
  unbedeutende Folgen zugleich; es zählen alle Auswirkungen der Tat, nicht nur die konkret eingetretenen Folgen. Vorbeugung ist kein
  Kriterium. Eine Verletzung der Fortbildungspflicht ist nicht unbedeutend (`geringfuegig`).
* **VwGH Ra 2021/09/0269**, **Ra 2022/09/0122**, **Ra 2022/09/0149** (2023), **Ra 2015/09/0045** (2015): Meinungsfreiheit und Werbung
  (Art 10 EMRK); Abwägung im Einzelfall, daher Teil der Eingabe `ansehenBeeintraechtigt`.
* Die übrigen VwGH-Rechtssätze betreffen Einzelfälle der Berufspflichten (§§ 49, 53, 55), das Erlöschen der Berechtigung (§ 59) oder die
  Bindung an Strafurteile und ändern keine Rechenregel.
* **VfGH G237/2022 ua** (2023-03-06, im Volltext zum Begriff): Die Bundesregierung beschreibt das Disziplinarrecht als auf den
  ‚disziplinären Überhang‘ gerichtet; in B1682/07 (`ECLI:AT:VFGH:2009:B1682.2007`) gibt der VfGH die Rechtsprechung wieder, dass
  der Überhang nach gerichtlicher Verurteilung eine eigene Strafe rechtfertigen kann (VfSlg 17.763/2006). (`sperrtStraftatbestand`)
* **VwGH Ro 2015/09/0002** (2015-09-10), **Ra 2023/09/0001** (2023-03-22), **Ra 2025/09/0020** (2025-09-04): Verfolgungshandlung
  im Sinn des § 137 Abs 1 Z 1 setzen nur Disziplinarkommission und Untersuchungsführer, nicht der Disziplinaranwalt; auch der
  Einleitungsbeschluss kann die erste sein (`zaehltAlsVerfolgungshandlung`, `verjaehrt`).
* **VwGH Ra 2019/09/0104** (2021-03-09): Die Jahresfrist beginnt mit der Kenntnis des Disziplinaranwalts.
* **VwGH Ro 2019/09/0008** (2020-05-27): Das Ausscheiden aus der Kammer beendet das Verfahren nicht; § 137 Abs 2 Z 2 hemmt.
* **VfGH B1458/2012** (2013-09-13): § 137 Abs 1 Z 2 verbietet nur die Wiederaufnahme zum Nachteil, nicht eine Milderung.
* **VfGH B872/00** (2002-06-26): Verjährung erst ab Kenntnis des Disziplinaranwalts; Verfahren vor dem Disziplinarrat.
* **VwGH Ra 2022/09/0145** (2023-10-12, zum Zahnärzterecht): Die allgemeine Standespflicht des § 136 Abs 1 Z 1 erfasst das
  gesamte, auch außerberufliche Verhalten (unter Hinweis auf VwGH Ra 2020/09/0034 und Ra 2019/09/0140).
* VfGH zur Werbung und Aufklärung als Standespflicht, nur Rechtssätze, kein Bezug zu einer Rechenregel: B1142/04, B1338/03,
  B1418/06, B1797/07, B717/08, B811/11, B96/05, B189/05; G89/2014 (Individualantrag zurückgewiesen), B894/2013 (Begriff der
  Berufsausübung).

## Spannungen

### Schon bestraft: VfGH 2009 gegen VwGH 2024

**Art:** Rechtsprechung. **Wortlaut:** § 136 Abs 5 schließt die disziplinäre Verfolgung neben einem Straftatbestand nicht aus. Der VfGH
hielt 2009 (B446/09) die zusätzliche Disziplinarstrafe wegen derselben Werbung für verboten; der VwGH verneint 2024 (Ra 2023/09/0036) einen
Verstoß gegen das Doppelbestrafungsverbot für Disziplinarverfahren der freien Berufe allgemein.
**Modell:** `sperrtStraftatbestand`: Mit disziplinärem Überhang keine Sperre, ohne ihn offen.

### Mehrere Freiheitsstrafen ohne Geldstrafe

**Art:** Wortlaut. **Wortlaut:** Der Schlussteil von § 136 Abs 2 rechnet zusammen, wenn „Freiheitsstrafen und Geldstrafen
(nebeneinander)“ oder „ausschließlich … Geldstrafen“ verhängt werden. Für mehrere Urteile, die nur Freiheitsstrafen aussprechen,
sagt er nichts.
**Modell:** `strafschwelle` ist dann offen, wenn erst die Summe sechs Monate übersteigt.

### Hohe Geldstrafe neben kurzer Freiheitsstrafe

**Art:** Wortlaut. **Wortlaut:** Nach § 136 Abs 2 Z 2 genügt eine Geldstrafe über der Schwelle; stehen Freiheits- und Geldstrafen
nebeneinander, ist nach dem Schlussteil aber „die Summe der Freiheitsstrafen und der für den Fall der Uneinbringlichkeit der
Geldstrafen verhängten Freiheitsstrafen maßgeblich“. Dann stünde besser da, wer zusätzlich eine Freiheitsstrafe bekommt.
**Modell:** `strafschwelle` ist offen, wenn die Geldstrafen allein die Schwelle erreichen, die Summe aber nicht.

## Annahmen

* Eine Verurteilung im Sinn des § 136 Abs 2 Z 2 ist rechtskräftig (Lesart wegen der Unschuldsvermutung); ohne Rechtskraft ist
  das Ergebnis offen. Bedingt nachgesehene Strafen zählen mit (Lesart, der Text unterscheidet nicht).
* Eine Verurteilung durch ein Strafgericht bindet die Disziplinarbehörde in der Tatfrage (VwGH Ro 2014/09/0056); die Taten
  selbst prüft das Modell nicht.
* Die Verjährungsfristen laufen ab dem Ereignis; ihr letzter Tag wird mit und ohne Verschiebung vom freien Tag gerechnet
  (§ 167d verweist für die Berechnung von Fristen auf die StPO).
* Hemmungszeiten (bei noch laufender Hemmung bis zum gefragten Tag) und die strafrechtliche Verjährungsfrist sind Eingaben.
  Strafbare Handlungen ohne strafrechtliche Verjährung (§ 57 Abs 1 StGB) bildet die Eingabe in Jahren nicht ab.
* Eine Strafdauer in Tagen wird mit Monaten nach dem kürzesten und dem längsten möglichen Kalenderzeitraum verglichen; nur
  dazwischen ist das Ergebnis offen.

## Nicht modelliert

* `@nicht-modelliert 10011138/p136/abs4/satz3: Mitteilungspflicht der Körperschaft an die Österreichische Ärztekammer`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 136, 137 ÄrzteG (Disziplinarvergehen, Schwellen der Verurteilung, Geltung, Verjährung) | `aerzteg_strafschwelle_grenzen`, `aerzteg_verjaehrung_ein_jahr_ab_kenntnis`, `aerzteg_disziplinar_nur_bei_geringer_schuld_und_folgen`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Disziplinarvergehen

open AustrianLawLean.AerzteG.Bundeshaushalt (disziplinarArzt)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Schwellen der gerichtlichen Verurteilung (§ 136 Abs 2) -/

/-- Eine verhängte Geldstrafe: nach Tagessätzen oder als Betrag; `ersatzTage` ist die Ersatzfreiheitsstrafe. -/
structure Geldstrafe where
  /-- Zahl der Tagessätze (0, wenn die Strafe als Betrag verhängt ist). -/
  tagessaetze : Nat
  /-- Betrag in Cent (0, wenn nach Tagessätzen verhängt). -/
  betragCent : Nat
  /-- Für den Fall der Uneinbringlichkeit verhängte Freiheitsstrafe in Tagen. -/
  ersatzTage : Nat
  deriving DecidableEq, Repr

/-- Eine Freiheitsstrafe in Monaten und zusätzlichen Tagen. -/
structure Freiheitsstrafe where
  /-- Volle Monate. -/
  monate : Nat
  /-- Zusätzliche Tage. -/
  tage : Nat
  deriving DecidableEq, Repr

/-- Summe der Monate. -/
def summeMonate (f : List Freiheitsstrafe) : Nat := (f.map (·.monate)).foldl (· + ·) 0

/-- Summe der zusätzlichen Tage. -/
def summeTage (f : List Freiheitsstrafe) (g : List Geldstrafe) : Nat :=
  (f.map (·.tage)).foldl (· + ·) 0 + (g.map (·.ersatzTage)).foldl (· + ·) 0

/-- Wie viele Tage so viele aufeinanderfolgende Monate mindestens haben (bis sechs Monate). -/
def mindestTage : Nat → Nat
  | 0 => 0
  | 1 => 28
  | 2 => 59
  | 3 => 89
  | 4 => 120
  | 5 => 150
  | _ => 181

/-- Wie viele Tage so viele aufeinanderfolgende Monate höchstens haben (bis sechs Monate). -/
def hoechstTage : Nat → Nat
  | 0 => 0
  | 1 => 31
  | 2 => 62
  | 3 => 92
  | 4 => 123
  | 5 => 153
  | _ => 184

/-- Übersteigt eine Strafdauer sechs Monate? Sechs Monate und ein Tag ja, genau sechs Monate nein. Bei weniger Monaten kommt es
    darauf an, ob die Tage die auf sechs fehlenden Monate übersteigen: nach jeder Zählung ja, nach keiner nein, sonst offen. -/
def mehrAlsSechsMonate (monate tage : Nat) : Wertung :=
  if 6 < monate then .ja
  else if tage ≤ mindestTage (6 - monate) then .nein
  else if hoechstTage (6 - monate) < tage then .ja else .offen

/-- @key 10011138/p136/abs2/s1/satz2
    § 136 Abs 2 Schlussteil Satz 2: Nur Geldstrafen werden zusammengezählt: zumindest 360 Tagessätze oder mehr als
    36 340 Euro. Sind beide Arten verhängt und keine Schwelle erreicht, ist offen, wie sie sich zusammenrechnen. -/
def geldstrafenSchwelle (g : List Geldstrafe) : Wertung :=
  let t : Nat := (g.map (·.tagessaetze)).foldl (· + ·) 0
  let b : Nat := (g.map (·.betragCent)).foldl (· + ·) 0
  if 360 ≤ t ∨ 3634000 < b then .ja else if 0 < t ∧ 0 < b then .offen else .nein

/-- @key 10011138/p136/abs2/z2, 10011138/p136/abs2/s1/satz1
    § 136 Abs 2 Z 2 und Schlussteil Satz 1: Ist die Strafschwelle erreicht? Bei Freiheits- und Geldstrafen nebeneinander zählt
    die Summe der Freiheits- und Ersatzfreiheitsstrafen (offen, wenn nur die Geldstrafen für sich die Schwelle erreichen); bei nur
    Freiheitsstrafen reicht eine über sechs Monaten, bei mehreren kürzeren ist offen, ob die Summe zählt. -/
def strafschwelle (freiheit : List Freiheitsstrafe) (geld : List Geldstrafe) : Wertung :=
  match freiheit, geld with
  | [], g => geldstrafenSchwelle g
  | f, [] =>
    if f.any (fun s => decide (mehrAlsSechsMonate s.monate s.tage = .ja)) then .ja
    else if mehrAlsSechsMonate (summeMonate f) (summeTage f []) = .nein then .nein else .offen
  | f, g =>
    let summe := mehrAlsSechsMonate (summeMonate f) (summeTage f g)
    if summe = .nein ∧ geldstrafenSchwelle g = .ja then .offen else summe

/-! ## Wer und wofür (§ 136 Abs 1 bis 4) -/

/-- Wer handelt. -/
inductive Person where
  /-- Ordentlicher Kammerangehöriger. -/
  | ordentlich
  /-- Außerordentlicher Kammerangehöriger. -/
  | ausserordentlich
  /-- Arzt nach § 35. -/
  | paragraf35
  /-- Arzt nach § 36. -/
  | paragraf36
  /-- Dienstleistungserbringer nach § 37 aus der EU, dem EWR oder der Schweiz. -/
  | paragraf37
  /-- Keine dieser Gruppen. -/
  | keine
  deriving DecidableEq, Repr

/-- Das Disziplinarrecht dieses Bundesgesetzes trifft die Person (§ 135). -/
def unterliegt (p : Person) : Bool :=
  disziplinarArzt (p == .ordentlich) (p == .ausserordentlich) (p == .paragraf35 || p == .paragraf36 || p == .paragraf37)

/-- @key 10011138/p136/abs3
    § 136 Abs 3: Ärzte nach §§ 36 und 37 unterliegen dem Disziplinarrecht nur für Taten im Inland; alle anderen auch für Taten
    im Ausland (Abs 1). -/
def oertlichErfasst (p : Person) (imInland : Bool) : Bool :=
  if p == .paragraf36 || p == .paragraf37 then imInland else true

/-- Das Dienstverhältnis des Arztes. -/
inductive Dienst where
  /-- Kein Dienstverhältnis zu einer Körperschaft mit eigenem Disziplinarrecht. -/
  | keinEigenesRecht
  /-- Laufendes Dienstverhältnis zu einer Gebietskörperschaft oder Körperschaft mit eigenem Disziplinarrecht. -/
  | aufrecht
  /-- Beendet, während dort ein Disziplinarverfahren anhängig und noch nicht rechtskräftig war. -/
  | beendetVorAbschluss
  /-- Beendet ohne anhängiges Disziplinarverfahren dort. -/
  | beendetSonst
  deriving DecidableEq, Repr

/-- @key 10011138/p136/abs4/satz1, 10011138/p136/abs4/satz2
    § 136 Abs 4: Für die dienstliche Tätigkeit bei einer Körperschaft mit eigenem Disziplinarrecht gilt das Disziplinarrecht
    dieses Gesetzes nicht; endet das Dienstverhältnis, bevor das dort anhängige Disziplinarverfahren rechtskräftig ist, gilt es.
    Ob eine Tat nach Ende eines Dienstverhältnisses ohne dort anhängiges Verfahren noch „dienstlich“ bleibt, sagt der Text
    nicht. -/
def dienstlichAusgenommen (dienst : Dienst) (dienstlich : Wertung) : Wertung :=
  match dienst with
  | .keinEigenesRecht | .beendetVorAbschluss => .nein
  | .aufrecht => dienstlich
  | .beendetSonst => if dienstlich = .nein then .nein else .offen

/-! ## Der Tatbestand (§ 136 Abs 1, 2, 5 bis 8) -/

/-- Wie der Arzt gehandelt hat (§ 136 Abs 7). -/
inductive Schuldform where
  /-- Vorsatz. -/
  | vorsatz
  /-- Fahrlässigkeit (§ 6 StGB). -/
  | fahrlaessig
  /-- Keine Schuld. -/
  | keine
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- Fahrlässigkeit genügt (§ 136 Abs 7). -/
def schuldhaft : Schuldform → Wertung
  | .vorsatz | .fahrlaessig => .ja
  | .keine => .nein
  | .offen => .offen

/-- Eine strafgerichtliche Verurteilung im Sinn des § 136 Abs 2 Z 2. -/
structure Verurteilung where
  /-- Die Taten wurden vorsätzlich begangen. -/
  vorsaetzlich : Bool
  /-- Das Urteil ist rechtskräftig. -/
  rechtskraeftig : Bool
  /-- Freiheitsstrafen aus allen Urteilen. -/
  freiheit : List Freiheitsstrafe
  /-- Geldstrafen aus allen Urteilen. -/
  geld : List Geldstrafe
  deriving DecidableEq, Repr

/-- @key 10011138/p136/abs2/satz1, 10011138/p136/abs2/z1
    § 136 Abs 2: „jedenfalls“ ein Disziplinarvergehen: Berufsausübung trotz rechtskräftiger befristeter Untersagung (Z 1,
    nur soweit die Untersagung die Tätigkeit erfasst, § 139 Abs 2 Satz 3) oder Verurteilung über der Schwelle (Z 2). -/
def jedenfallsVergehen (trotzUntersagung : Bool) (urteil : Option Verurteilung) : Wertung :=
  Wertung.oder (Wertung.ofBool trotzUntersagung) <|
    match urteil with
    | none => .nein
    | some u =>
      if !u.vorsaetzlich then .nein
      else if !u.rechtskraeftig then (if strafschwelle u.freiheit u.geld = .nein then .nein else .offen)
      else strafschwelle u.freiheit u.geld

/-- @key 10011138/p136/abs5
    § 136 Abs 5: Dass die Tat auch gerichtlich oder verwaltungsstrafrechtlich strafbar ist, schließt die Verfolgung nicht aus.
    Ist der Arzt dafür schon bestraft und besteht kein disziplinärer Überhang, ist offen, ob das Doppelbestrafungsverbot sperrt
    (siehe Spannungen). -/
def sperrtStraftatbestand (schonBestraft : Bool) (ueberhang : Wertung) : Wertung :=
  if schonBestraft ∧ ueberhang ≠ .ja then .offen else .nein

/-- Folge eines Verfahrens bei einem anderen Träger der Disziplinargewalt (§ 136 Abs 6). -/
inductive Anderswo where
  /-- Ausgeschlossen. -/
  | ausgeschlossen
  /-- Zu unterbrechen. -/
  | unterbrechen
  /-- Keine Folge. -/
  | keine
  deriving DecidableEq, Repr

/-- @key 10011138/p136/abs6/satz1, 10011138/p136/abs6/satz2
    § 136 Abs 6: Hat ein anderer zuständiger Träger dieselbe Tat schon disziplinär bestraft, ist die Verfolgung
    ausgeschlossen; ist dort noch ein Verfahren anhängig, wird unterbrochen. -/
def andererTraeger (schonBestraft dortAnhaengig : Bool) : Anderswo :=
  if schonBestraft then .ausgeschlossen else if dortAnhaengig then .unterbrechen else .keine

/-- @key 10011138/p136/abs8
    § 136 Abs 8: Nicht verfolgt wird nur, wenn die Schuld gering ist und zugleich keine oder nur unbedeutende Folgen
    eingetreten sind. -/
def geringfuegig (schuldGering folgenUnbedeutend : Wertung) : Wertung := schuldGering.und folgenUnbedeutend

/-- Ein Sachverhalt. -/
structure Fall where
  /-- Wer. -/
  person : Person
  /-- Tat im Inland. -/
  imInland : Bool
  /-- Dienstverhältnis. -/
  dienst : Dienst
  /-- Die Tat gehört zur dienstlichen Tätigkeit oder den damit verbundenen Berufspflichten. -/
  dienstlich : Wertung
  /-- Abs 1 Z 1: Das Ansehen der Ärzteschaft ist beeinträchtigt. -/
  ansehenBeeintraechtigt : Wertung
  /-- Abs 1 Z 2: Berufspflichten aus dem Gelöbnis, diesem Gesetz oder anderen Vorschriften sind verletzt. -/
  berufspflichtVerletzt : Wertung
  /-- Abs 2 Z 1: Berufsausübung trotz rechtskräftiger befristeter Untersagung, soweit diese die Tätigkeit erfasst. -/
  trotzUntersagung : Bool
  /-- Abs 2 Z 2: die gerichtliche Verurteilung, falls vorhanden. -/
  urteil : Option Verurteilung
  /-- Abs 7: Schuld. -/
  schuld : Schuldform
  /-- Schon gerichtlich oder verwaltungsbehördlich bestraft. -/
  anderweitigBestraft : Bool
  /-- Ob daneben ein disziplinärer Überhang besteht. -/
  ueberhang : Wertung
  /-- Abs 6: von einem anderen für ihn zuständigen Träger der Disziplinargewalt wegen derselben Tat schon bestraft. -/
  disziplinarBestraft : Bool
  /-- Abs 6 Satz 2: Bei einem solchen Träger ist wegen derselben Tat ein Verfahren anhängig und noch nicht erledigt. -/
  andereAnhaengig : Bool
  /-- Abs 8: Die Schuld ist gering. -/
  schuldGering : Wertung
  /-- Abs 8: Keine oder nur unbedeutende Folgen, gemessen an allen Auswirkungen der Tat (VwGH Ra 2020/09/0034). -/
  folgenUnbedeutend : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 136. -/
inductive Ergebnis where
  /-- Das Disziplinarrecht dieses Gesetzes gilt für die Person oder Tat nicht (Abs 3, 4, § 135). -/
  | giltNicht
  /-- Kein Disziplinarvergehen. -/
  | keinVergehen
  /-- Verfolgung ausgeschlossen (Abs 6). -/
  | ausgeschlossen
  /-- Wegen geringer Schuld und unbedeutender Folgen nicht zu verfolgen (Abs 8). -/
  | nichtZuVerfolgen
  /-- Das Verfahren ist zu unterbrechen (Abs 6 Satz 2). -/
  | unterbrechen
  /-- Ein Disziplinarvergehen, das nach § 136 zu verfolgen ist; die Verjährung (§ 137) prüft erst `verfolgbar`. -/
  | vergehen
  /-- Nach den Angaben offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ob der Tatbestand erfüllt ist (Abs 1 und 2 samt Verschulden). -/
def tatbestand (f : Fall) : Wertung :=
  (Wertung.oder (Wertung.oder f.ansehenBeeintraechtigt f.berufspflichtVerletzt) (jedenfallsVergehen f.trotzUntersagung f.urteil)).und
    (schuldhaft f.schuld)

/-- @key 10011138/p136/abs1/satz1, 10011138/p136/abs1/z1, 10011138/p136/abs1/z2, 10011138/p136/abs7
    § 136: Die Hauptfunktion. Reihenfolge: Person und Ort (Abs 3), dienstliche Tätigkeit (Abs 4), Tatbestand (Abs 1, 2, 7),
    Sperren (Abs 5 und 6), Geringfügigkeit (Abs 8), Unterbrechung (Abs 6 Satz 2). `vergehen` steht nur fest, wenn alle
    Prüfungen feststehen; eine Sperre oder Unterbrechung greift auch, solange der Tatbestand offen ist. -/
def pruefe (f : Fall) : Ergebnis :=
  let ausgenommen := dienstlichAusgenommen f.dienst f.dienstlich
  if !unterliegt f.person || !oertlichErfasst f.person f.imInland || ausgenommen = .ja then .giltNicht
  else if tatbestand f = .nein then .keinVergehen
  else if andererTraeger f.disziplinarBestraft f.andereAnhaengig = .ausgeschlossen then .ausgeschlossen
  else if geringfuegig f.schuldGering f.folgenUnbedeutend = .ja then .nichtZuVerfolgen
  else if andererTraeger f.disziplinarBestraft f.andereAnhaengig = .unterbrechen then .unterbrechen
  else if ausgenommen = .nein ∧ tatbestand f = .ja ∧ sperrtStraftatbestand f.anderweitigBestraft f.ueberhang = .nein ∧
      geringfuegig f.schuldGering f.folgenUnbedeutend = .nein then .vergehen
  else .offen

/-! ## Verjährung (§ 137) -/

/-- @key 10011138/p137/abs4
    § 137 Abs 4: Ein innerhalb der Frist begangenes gleichartiges Vergehen verschiebt die Verjährung auf das Ende seiner
    Frist, wenn dieses später liegt. `neueres` ist der Tag der neuen Tat und das Ende ihrer Frist. -/
def mitNeuerem (ende : Datum) (neueres : Option (Datum × Datum)) : Datum :=
  match neueres with
  | none => ende
  | some (tat, neuesEnde) => if Datum.le tat ende && Datum.le ende neuesEnde then neuesEnde else ende

/-- Ist eine Frist ohne Handlung abgelaufen? `handlung` zählt nur, wenn sie bis `heute` geschehen ist. -/
def versaeumt (ende : Datum) (handlung : Option Datum) (heute : Datum) : Wertung :=
  match handlung.filter (fun h => Datum.le h heute) with
  | some h => (rechtzeitigMitOderOhneVerschiebung ende h).nicht
  | none => (rechtzeitigMitOderOhneVerschiebung ende heute).nicht

/-- @key 10011138/p137/abs2/satz1, 10011138/p137/abs2/z1, 10011138/p137/abs2/z2
    § 137 Abs 2: Während eines Verfahrens nach der StPO, eines Verwaltungsstraf- oder anderen Disziplinarverfahrens oder vor dem
    VfGH oder VwGH und vom Erlöschen der Berechtigung bis zur Wiedereintragung ist der Lauf gehemmt. Die gehemmten Tage werden
    angehängt. -/
def mitHemmung (ende : Datum) (gehemmteTage : Nat) : Datum := ende.plusTage gehemmteTage

/-- @key 10011138/p137/abs1/z1
    § 137 Abs 1 Z 1: ein Jahr ab Kenntnis des Disziplinaranwalts; ohne Kenntnis läuft die Frist nicht. -/
def endeKenntnisFrist (kenntnis : Datum) (gehemmteTage : Nat) : Datum := mitHemmung (kenntnis.plusMonate 12) gehemmteTage

/-- @key 10011138/p137/abs1/z2, 10011138/p137/abs3
    § 137 Abs 1 Z 2 und Abs 3: fünf Jahre ab Beendigung des Verhaltens; ist die strafrechtliche Verjährungsfrist länger, tritt
    sie an die Stelle. `strafJahre` ist `none`, wenn die Tat keine gerichtlich strafbare Handlung ist. -/
def fristJahreBeschluss (strafJahre : Option Nat) : Nat :=
  match strafJahre with
  | none => 5
  | some j => if 5 < j then j else 5

/-- Wer eine Handlung im Disziplinarverfahren setzt. -/
inductive Urheber where
  /-- Der Disziplinaranwalt. -/
  | disziplinaranwalt
  /-- Der Untersuchungsführer. -/
  | untersuchungsfuehrer
  /-- Die Disziplinarkommission. -/
  | kommission
  deriving DecidableEq, Repr

/-- Nur Akte der Kommission oder des Untersuchungsführers sind Verfolgungshandlungen nach § 137 Abs 1 Z 1 (VwGH
    Ro 2015/09/0002, Ra 2025/09/0020). -/
def zaehltAlsVerfolgungshandlung : Urheber → Bool
  | .disziplinaranwalt => false
  | .untersuchungsfuehrer | .kommission => true

/-- Der frühere von zwei Tagen, soweit vorhanden. -/
def frueher (a b : Option Datum) : Option Datum :=
  match a, b with
  | none, x | x, none => x
  | some x, some y => if Datum.le x y then some x else some y

/-- Die Zeitangaben zu § 137. -/
structure Zeiten where
  /-- Kenntnis des Disziplinaranwalts vom Sachverhalt oder von Wiederaufnahmsgründen. -/
  kenntnis : Option Datum
  /-- Beendigung des Verhaltens. -/
  beendigung : Datum
  /-- Erste Verfolgungshandlung der Kommission oder des Untersuchungsführers. -/
  verfolgungshandlung : Option Datum
  /-- Einleitungsbeschluss oder Wiederaufnahme zum Nachteil. -/
  einleitung : Option Datum
  /-- Gehemmte Tage in der Jahresfrist. -/
  gehemmtKenntnis : Nat
  /-- Gehemmte Tage in der Fünfjahresfrist. -/
  gehemmtBeschluss : Nat
  /-- Strafrechtliche Verjährungsfrist in Jahren, falls die Tat gerichtlich strafbar ist. -/
  strafJahre : Option Nat
  /-- Ein neues gleichartiges Vergehen: Tag der Tat und Ende seiner Frist. -/
  neueres : Option (Datum × Datum)
  /-- Der Tag, an dem gefragt wird. -/
  heute : Datum
  deriving DecidableEq, Repr

/-- @key 10011138/p137/abs1/satz1
    § 137 Abs 1: Die Verfolgung ist verjährt, wenn eine der beiden Fristen versäumt ist. Vor der Beendigung ist nichts zu
    prüfen, die Angaben sind dann unmöglich. -/
def verjaehrt (z : Zeiten) : Wertung :=
  if Datum.lt z.heute z.beendigung then .offen
  else
    let z1 : Wertung := match z.kenntnis with
      | none => .nein
      | some k =>
        if Datum.lt z.heute k then .nein
        else versaeumt (mitNeuerem (endeKenntnisFrist k z.gehemmtKenntnis) z.neueres)
          (frueher z.verfolgungshandlung z.einleitung) z.heute
    let z2 := versaeumt
      (mitNeuerem (mitHemmung (z.beendigung.plusMonate (12 * fristJahreBeschluss z.strafJahre)) z.gehemmtBeschluss) z.neueres)
      z.einleitung z.heute
    z1.oder z2

/-- §§ 136 und 137 zusammen: Darf jetzt verfolgt werden? Nur ein Vergehen, das nicht verjährt ist; solange zu unterbrechen ist
    oder etwas offen bleibt, steht das nicht fest. -/
def verfolgbar (f : Fall) (z : Zeiten) : Wertung :=
  match pruefe f with
  | .vergehen => (verjaehrt z).nicht
  | .offen | .unterbrechen => if verjaehrt z = .ja then .nein else .offen
  | .giltNicht | .keinVergehen | .ausgeschlossen | .nichtZuVerfolgen => .nein

/-! ## Sätze und Beispiele -/

/-- Die Schwellen sind genau: 360 Tagessätze genügen, 359 nicht; 36 340 Euro genügen nicht, ein Cent mehr schon; sechs Monate
    Freiheitsstrafe genügen nicht, ein Tag mehr schon. -/
theorem aerzteg_strafschwelle_grenzen :
    strafschwelle [] [⟨360, 0, 180⟩] = .ja ∧ strafschwelle [] [⟨359, 0, 179⟩] = .nein ∧
    strafschwelle [] [⟨0, 3634000, 0⟩] = .nein ∧ strafschwelle [] [⟨0, 3634001, 0⟩] = .ja ∧
    strafschwelle [⟨6, 0⟩] [] = .nein ∧ strafschwelle [⟨6, 1⟩] [] = .ja := by decide

/-- Ein Jahr ab Kenntnis des Disziplinaranwalts: Kenntnis am 1. März 2027, ohne Verfolgungshandlung ist am 1. März 2028 noch
    nicht und am 2. März 2028 verjährt; eine Handlung am letzten Tag genügt. -/
theorem aerzteg_verjaehrung_ein_jahr_ab_kenntnis :
    verjaehrt ⟨some ⟨2027, 3, 1⟩, ⟨2026, 3, 1⟩, none, none, 0, 0, none, none, ⟨2028, 3, 1⟩⟩ = .nein ∧
    verjaehrt ⟨some ⟨2027, 3, 1⟩, ⟨2026, 3, 1⟩, none, none, 0, 0, none, none, ⟨2028, 3, 2⟩⟩ = .ja ∧
    verjaehrt ⟨some ⟨2027, 3, 1⟩, ⟨2026, 3, 1⟩, some ⟨2028, 3, 1⟩, none, 0, 0, none, none, ⟨2028, 3, 2⟩⟩ = .nein := by
  decide +kernel

/-- Gering muss beides sein: Schuld und Folgen. -/
theorem aerzteg_disziplinar_nur_bei_geringer_schuld_und_folgen :
    geringfuegig .ja .ja = .ja ∧ geringfuegig .ja .nein = .nein ∧ geringfuegig .nein .ja = .nein ∧
    geringfuegig .ja .offen = .offen := by decide

/-- Ein Grundfall: eine Berufspflichtverletzung eines niedergelassenen Arztes. -/
def muster : Fall :=
  { person := .ordentlich, imInland := true, dienst := .keinEigenesRecht, dienstlich := .nein,
    ansehenBeeintraechtigt := .nein, berufspflichtVerletzt := .ja, trotzUntersagung := false, urteil := none,
    schuld := .fahrlaessig, anderweitigBestraft := false, ueberhang := .offen, disziplinarBestraft := false,
    andereAnhaengig := false, schuldGering := .nein, folgenUnbedeutend := .nein }

example : pruefe muster = .vergehen := by decide
example : pruefe { muster with person := .keine } = .giltNicht := by decide
example : pruefe { muster with person := .paragraf37, imInland := false } = .giltNicht := by decide
example : pruefe { muster with person := .paragraf36, imInland := false } = .giltNicht := by decide
example : pruefe { muster with person := .paragraf35, imInland := false } = .vergehen := by decide
example : pruefe { muster with person := .paragraf37 } = .vergehen ∧ pruefe { muster with person := .ausserordentlich } = .vergehen := by
  decide
example : pruefe { muster with dienst := .aufrecht, dienstlich := .ja } = .giltNicht := by decide
example : pruefe { muster with dienst := .aufrecht, dienstlich := .nein } = .vergehen := by decide
example : pruefe { muster with dienst := .beendetVorAbschluss, dienstlich := .ja } = .vergehen := by decide
example : pruefe { muster with dienst := .beendetSonst, dienstlich := .ja } = .offen ∧
    pruefe { muster with dienst := .beendetSonst } = .vergehen ∧
    pruefe { muster with dienst := .aufrecht, dienstlich := .offen } = .offen := by decide
example : pruefe { muster with berufspflichtVerletzt := .nein } = .keinVergehen := by decide
example : pruefe { muster with berufspflichtVerletzt := .nein, ansehenBeeintraechtigt := .ja } = .vergehen := by decide
example : pruefe { muster with berufspflichtVerletzt := .offen } = .offen := by decide
example : pruefe { muster with schuld := .keine } = .keinVergehen ∧ pruefe { muster with schuld := .vorsatz } = .vergehen ∧
    pruefe { muster with schuld := .offen } = .offen := by decide
example : pruefe { muster with berufspflichtVerletzt := .nein, trotzUntersagung := true } = .vergehen := by decide
example : pruefe { muster with berufspflichtVerletzt := .nein, urteil := some ⟨true, true, [⟨7, 0⟩], []⟩ } = .vergehen ∧
    pruefe { muster with berufspflichtVerletzt := .nein, urteil := some ⟨false, true, [⟨7, 0⟩], []⟩ } = .keinVergehen ∧
    pruefe { muster with berufspflichtVerletzt := .nein, urteil := some ⟨true, false, [⟨7, 0⟩], []⟩ } = .offen ∧
    pruefe { muster with berufspflichtVerletzt := .nein, urteil := some ⟨true, false, [⟨1, 0⟩], []⟩ } = .keinVergehen := by
  decide
example : sperrtStraftatbestand true .nein = .offen ∧ sperrtStraftatbestand true .offen = .offen ∧
    sperrtStraftatbestand true .ja = .nein ∧ sperrtStraftatbestand false .nein = .nein := by decide
example : pruefe { muster with anderweitigBestraft := true, ueberhang := .nein } = .offen ∧
    pruefe { muster with anderweitigBestraft := true, ueberhang := .ja } = .vergehen ∧
    pruefe { muster with anderweitigBestraft := true } = .offen := by decide
example : pruefe { muster with disziplinarBestraft := true } = .ausgeschlossen ∧
    pruefe { muster with andereAnhaengig := true } = .unterbrechen ∧
    pruefe { muster with schuldGering := .ja, folgenUnbedeutend := .ja } = .nichtZuVerfolgen ∧
    pruefe { muster with schuldGering := .offen, folgenUnbedeutend := .ja } = .offen := by decide

example : strafschwelle [⟨3, 0⟩] [⟨100, 0, 91⟩] = .offen ∧ strafschwelle [⟨6, 0⟩] [⟨10, 0, 5⟩] = .ja ∧
    strafschwelle [⟨3, 0⟩] [⟨10, 0, 5⟩] = .nein := by decide
example : strafschwelle [⟨4, 0⟩, ⟨4, 0⟩] [] = .offen ∧ strafschwelle [⟨2, 0⟩, ⟨2, 0⟩] [] = .nein ∧
    strafschwelle [⟨7, 0⟩, ⟨1, 0⟩] [] = .ja := by decide
example : strafschwelle [] [⟨200, 0, 100⟩, ⟨160, 0, 80⟩] = .ja ∧ strafschwelle [] [⟨100, 100000, 1⟩] = .offen ∧
    strafschwelle [] [⟨0, 2000000, 0⟩, ⟨0, 1700000, 0⟩] = .ja := by decide
example : mehrAlsSechsMonate 5 28 = .nein ∧ mehrAlsSechsMonate 5 29 = .offen ∧ mehrAlsSechsMonate 5 31 = .offen ∧
    mehrAlsSechsMonate 5 32 = .ja ∧ mehrAlsSechsMonate 7 0 = .ja ∧ mehrAlsSechsMonate 6 0 = .nein ∧
    mehrAlsSechsMonate 6 1 = .ja := by decide
example : mehrAlsSechsMonate 0 181 = .nein ∧ mehrAlsSechsMonate 0 182 = .offen ∧ mehrAlsSechsMonate 0 184 = .offen ∧
    mehrAlsSechsMonate 0 185 = .ja ∧ mehrAlsSechsMonate 1 150 = .nein ∧ mehrAlsSechsMonate 1 154 = .ja ∧
    mehrAlsSechsMonate 1 153 = .offen ∧ mehrAlsSechsMonate 1 151 = .offen := by decide
example : mehrAlsSechsMonate 2 120 = .nein ∧ mehrAlsSechsMonate 2 121 = .offen ∧ mehrAlsSechsMonate 2 123 = .offen ∧
    mehrAlsSechsMonate 2 124 = .ja ∧ mehrAlsSechsMonate 3 89 = .nein ∧ mehrAlsSechsMonate 3 90 = .offen ∧
    mehrAlsSechsMonate 3 92 = .offen ∧ mehrAlsSechsMonate 3 93 = .ja ∧ mehrAlsSechsMonate 4 59 = .nein ∧
    mehrAlsSechsMonate 4 60 = .offen ∧ mehrAlsSechsMonate 4 62 = .offen ∧ mehrAlsSechsMonate 4 63 = .ja := by decide
example : strafschwelle [⟨1, 0⟩] [⟨360, 0, 180⟩] = .ja ∧ strafschwelle [⟨1, 0⟩] [⟨100, 0, 50⟩] = .nein ∧
    strafschwelle [⟨1, 0⟩] [⟨0, 4000000, 30⟩] = .offen ∧ strafschwelle [⟨0, 60⟩] [] = .nein := by decide
example : unterliegt .ordentlich = true ∧ unterliegt .keine = false := by decide
example : zaehltAlsVerfolgungshandlung .disziplinaranwalt = false ∧ zaehltAlsVerfolgungshandlung .kommission = true ∧
    zaehltAlsVerfolgungshandlung .untersuchungsfuehrer = true := by decide
example : frueher none (some ⟨2027, 1, 1⟩) = some ⟨2027, 1, 1⟩ ∧ frueher (some ⟨2027, 2, 1⟩) (some ⟨2027, 1, 1⟩) = some ⟨2027, 1, 1⟩ ∧
    frueher (some ⟨2027, 1, 1⟩) (some ⟨2027, 2, 1⟩) = some ⟨2027, 1, 1⟩ := by decide
example : verjaehrt ⟨some ⟨2027, 3, 1⟩, ⟨2026, 3, 1⟩, none, some ⟨2028, 2, 1⟩, 0, 0, none, none, ⟨2028, 3, 2⟩⟩ = .nein := by
  decide +kernel
example : andererTraeger true true = .ausgeschlossen ∧ andererTraeger false true = .unterbrechen ∧
    andererTraeger false false = .keine := by decide
example : fristJahreBeschluss (some 3) = 5 ∧ fristJahreBeschluss (some 10) = 10 ∧ fristJahreBeschluss none = 5 := by decide
example : verjaehrt ⟨none, ⟨2026, 3, 1⟩, none, none, 0, 0, none, none, ⟨2031, 2, 28⟩⟩ = .nein ∧
    verjaehrt ⟨none, ⟨2026, 3, 3⟩, none, none, 0, 0, none, none, ⟨2031, 3, 4⟩⟩ = .ja ∧
    verjaehrt ⟨none, ⟨2026, 3, 3⟩, none, some ⟨2030, 1, 1⟩, 0, 0, none, none, ⟨2031, 3, 4⟩⟩ = .nein ∧
    verjaehrt ⟨none, ⟨2026, 3, 3⟩, none, none, 0, 100, none, none, ⟨2031, 3, 4⟩⟩ = .nein ∧
    verjaehrt ⟨none, ⟨2026, 3, 3⟩, none, none, 0, 0, some 10, none, ⟨2031, 3, 4⟩⟩ = .nein ∧
    verjaehrt ⟨none, ⟨2026, 3, 3⟩, none, none, 0, 0, none, some (⟨2030, 1, 1⟩, ⟨2035, 1, 1⟩), ⟨2031, 3, 4⟩⟩ = .nein ∧
    verjaehrt ⟨none, ⟨2026, 3, 2⟩, none, none, 0, 0, none, some (⟨2032, 1, 1⟩, ⟨2037, 1, 1⟩), ⟨2033, 3, 3⟩⟩ = .ja := by
  decide +kernel
example : verjaehrt ⟨none, ⟨2027, 3, 1⟩, none, none, 0, 0, none, none, ⟨2027, 2, 28⟩⟩ = .offen := by decide +kernel

/-- Ein nicht verjährter Fall: Kenntnis und Ende des Verhaltens 2027, gefragt im selben Jahr. -/
def frisch : Zeiten :=
  ⟨some ⟨2027, 3, 1⟩, ⟨2027, 2, 1⟩, none, none, 0, 0, none, none, ⟨2027, 6, 1⟩⟩

example : verfolgbar muster frisch = .ja ∧ verfolgbar muster { frisch with heute := ⟨2033, 6, 1⟩ } = .nein ∧
    verfolgbar { muster with schuld := .offen } frisch = .offen ∧
    verfolgbar { muster with schuld := .offen } { frisch with heute := ⟨2033, 6, 1⟩ } = .nein ∧
    verfolgbar { muster with andereAnhaengig := true } frisch = .offen ∧
    verfolgbar { muster with person := .keine } frisch = .nein ∧
    verfolgbar { muster with berufspflichtVerletzt := .nein } frisch = .nein ∧
    verfolgbar { muster with disziplinarBestraft := true } frisch = .nein ∧
    verfolgbar { muster with schuldGering := .ja, folgenUnbedeutend := .ja } frisch = .nein := by decide +kernel

example : summeTage [⟨3, 10⟩] [⟨100, 0, 5⟩] = 15 ∧ geldstrafenSchwelle [⟨1, 0, 0⟩, ⟨0, 1, 0⟩] = .offen := by decide
example : unterliegt .ordentlich = true ∧ unterliegt .ausserordentlich = true ∧ unterliegt .paragraf35 = true ∧
    unterliegt .paragraf36 = true ∧ unterliegt .paragraf37 = true ∧ unterliegt .keine = false := by decide
example : mitNeuerem ⟨2030, 1, 1⟩ (some (⟨2030, 1, 1⟩, ⟨2031, 1, 1⟩)) = ⟨2031, 1, 1⟩ ∧ fristJahreBeschluss (some 6) = 6 := by
  decide +kernel
example : verjaehrt ⟨none, ⟨2027, 3, 1⟩, none, none, 0, 0, none, none, ⟨2027, 3, 1⟩⟩ = .nein ∧
    verjaehrt ⟨some ⟨2027, 5, 1⟩, ⟨2027, 3, 1⟩, none, none, 0, 0, none, none, ⟨2027, 4, 1⟩⟩ = .nein := by decide +kernel

end AustrianLawLean.AerzteG.Disziplinarvergehen
