import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Verhandlung, Erkenntnis, Kosten, Vollstreckung, Verfahrensrecht (§§ 158 bis 167d)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 158 (`NOR12142796`), § 159 (`NOR40022963`), § 160 (`NOR12142798`), § 161 (`NOR12142799`), § 162 (`NOR40190756`),
§ 163 (`NOR40094003`), § 164 (`NOR12142802`), § 165 (`NOR12142803`), § 166 (`NOR40094004`), § 167 (`NOR40150168`),
§ 167a (`NOR40150177`), § 167b (`NOR40150178`), § 167c (`NOR40150179`), § 167d (`NOR40150180`).

Zitate:
* **§ 158 Satz 1 bis 3:** „Die mündliche Verhandlung ist nicht öffentlich. Auf Verlangen des Beschuldigten dürfen jedoch drei
  Personen seines Vertrauens anwesend sein. Zeugen sind als Vertrauenspersonen ausgeschlossen.“
* **§ 160 Abs 3 Satz 2:** „Stimmenthaltung ist nicht zulässig.“
* **§ 165:** „Zivilrechtliche Ansprüche, die jemand aus dem Disziplinarvergehen des Beschuldigten ableitet, können nicht im
  Disziplinarverfahren geltend gemacht werden.“
* **§ 167c Abs 3 Satz 2** (Auszug): „… bei Geldstrafen (einschließlich der Verfahrenskosten) bis zu 14 530 Euro … nicht mehr
  als ein Jahr, bei Geldstrafen (einschließlich der Verfahrenskosten) über 14 350 Euro insgesamt nicht mehr als zwei Jahre
  betragen.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 unter ‚ÄrzteG 1998 §N‘ bei VwGH und VfGH (§ 158: 0, § 159: 0, § 160: 0 und 1 Treffer, § 161: 6 und 0,
§ 162: 2 und 0, § 163: 3 und 1, § 164: 1 und 0, §§ 165 bis 167b: 0, § 167c: 1 und 0, § 167d: 2 und 0); Justiz keiner.
Rechtssätze gelesen.
* **VwGH Ra 2025/09/0061** (2026-05-28): Die nachträgliche Strafmilderung passt die Sanktion bei unberührtem Schuldspruch an
  neu hervorgekommene Bemessungsgründe an (`strafmilderungZuPruefen`).
* **VwGH Ra 2024/09/0064** (2024-12-17): Schuld- oder Freispruch muss sich auf bestimmte Anschuldigungspunkte beziehen
  (`erkenntnisVollstaendig`).
* **VwGH Ra 2019/09/0026** (2020-05-25), **Ra 2020/09/0009** (2022-02-28): Nach Einleitung und angeordneter Verhandlung kommt
  keine Einstellung mehr in Betracht, nur Schuld- oder Freispruch (`einstellungNachVerhandlungsanordnung`).
* **VwGH Ro 2020/09/0009** (2020-10-12): Das Erkenntnis ist nach Beratung sogleich zu verkünden, mit Kosten bei Schuldspruch;
  berücksichtigt werden darf nur, was in der Verhandlung vorkam (`verwertbar`).
* **VwGH Ra 2015/09/0090** (2016): Kosten nach § 163 sind nicht schematisch nach der Zahl der Strafen zu kürzen.
* **VwGH Ro 2019/09/0008** (2020): § 167d verweist für Fristen, Beratung, Wiederaufnahme auf die StPO; Ausscheiden aus der Kammer
  ist nicht geregelt. **Ra 2024/09/0079**: § 43 Abs 2 StPO gilt vor den Verwaltungsgerichten nicht.
* **VfGH B872/00** (2002): Art 6 EMRK offengelassen; Verfahren vor dem Disziplinarrat.

## Spannungen

### Zwei Beträge für den Aufschub

**Art:** Wortlaut. **Wortlaut:** § 167c Abs 3 Satz 2 nennt für ein Jahr „bis zu 14 530 Euro“ und für zwei Jahre „über 14 350
Euro“; für Beträge zwischen beiden passen beide Fristen.
**Modell:** `hoechstAufschubMonate` ist dort `none`.

## Annahmen

* Das Disziplinarerkenntnis ist ein Bescheid: Die Beschwerde an das Verwaltungsgericht des Landes hat die Frist des § 7
  Abs 4 VwGVG (Lesart: § 167d Abs 1 verweist für Fristen des dritten Hauptstücks auf die StPO, diese Frist steht aber im
  VwGVG und wird nach ihm und dem AVG gerechnet).
* Die 14 Tage des § 167c Abs 2 laufen ab der Zustellung der Aufforderung.

## Nicht modelliert

* `@nicht-modelliert 10011138/p159/abs1/satz1: Vortrag des Einleitungsbeschlusses`
* `@nicht-modelliert 10011138/p159/abs1/satz2: Recht zur Gegenäußerung`
* `@nicht-modelliert 10011138/p159/abs1/satz3: Beweisaufnahme`
* `@nicht-modelliert 10011138/p159/abs3/satz1: weitere Erhebungen außerhalb der Verhandlung`
* `@nicht-modelliert 10011138/p159/abs3/satz2: Beauftragung des Untersuchungsführers (kann)`
* `@nicht-modelliert 10011138/p159/abs4: sinngemäße Geltung der Beweisregeln`
* `@nicht-modelliert 10011138/p160/abs3/satz3: Reihenfolge der Abstimmung nach dem Lebensalter`
* `@nicht-modelliert 10011138/p164/abs1/satz2: Schallträger zulässig`
* `@nicht-modelliert 10011138/p167/abs1/satz3: keine Bestellung von Mitgliedern des Disziplinarrats oder Anwälten als Vertreter`
* `@nicht-modelliert 10011138/p167a/t1/satz1: Kanzleigeschäfte führt die Österreichische Ärztekammer`
* `@nicht-modelliert 10011138/p167a/t1/satz2: Kostentragung der Kanzleigeschäfte`
* `@nicht-modelliert 10011138/p167c/abs4: sinngemäße Anwendung des § 409a Abs 3 und 4 StPO`
* `@nicht-modelliert 10011138/p167d/abs3: Verweis auf das AVG mit Ausnahmen und das Zustellgesetz`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 158 bis 167d ÄrzteG (Verhandlung, Abstimmung, Erkenntnis, Kosten, Ordnungsstrafen, Vollstreckung) | `aerzteg_freispruch_verteidiger_selbst`, `aerzteg_aufschub_zwischen_beiden_betraegen_offen`, `aerzteg_keine_zivilansprueche`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Disziplinarverhandlung

open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Verhandlung (§§ 158, 159) -/

/-- Wer bei der Verhandlung zusehen will. -/
inductive Zuhoerer where
  /-- Beliebige Öffentlichkeit, auch Medien und Angehörige des Anzeigers. -/
  | oeffentlichkeit
  /-- Vertrauensperson auf Verlangen des Beschuldigten. -/
  | vertrauensperson (nummer : Nat) (istZeuge : Bool)
  deriving DecidableEq, Repr

/-- @key 10011138/p158/t1/satz1, 10011138/p158/t1/satz2, 10011138/p158/t1/satz3
    § 158: Nicht öffentlich; auf Verlangen des Beschuldigten bis zu drei Vertrauenspersonen, die nicht Zeugen sein dürfen.
    `nummer` zählt ab 1. -/
def darfAnwesendSein (verlangtVomBeschuldigten : Bool) : Zuhoerer → Bool
  | .oeffentlichkeit => false
  | .vertrauensperson n zeuge => verlangtVomBeschuldigten && 1 ≤ n && n ≤ 3 && !zeuge

/-- @key 10011138/p158/t1/satz4
    § 158 Satz 4: Das Mitteilungsverbot des § 194 Satz 1 gilt auch für die beigezogenen Vertrauenspersonen. -/
def vertrauenspersonSchweigepflichtig (beigezogen : Bool) : Wertung := if beigezogen then .ja else .offen

/-- @key 10011138/p159/abs2
    § 159 Abs 2: Auf Taten, die der Einleitungsbeschluss nicht erfasst, darf nur mit Zustimmung des Beschuldigten und des
    Anwalts ausgedehnt werden. -/
def ausdehnungZulaessig (imEinleitungsbeschluss zustimmungBeschuldigter zustimmungAnwalt : Bool) : Bool :=
  imEinleitungsbeschluss || (zustimmungBeschuldigter && zustimmungAnwalt)

/-- Wer in den Schlussvorträgen spricht. -/
inductive Redner where
  /-- Der Disziplinaranwalt. -/
  | anwalt
  /-- Der Verteidiger. -/
  | verteidiger
  /-- Der Beschuldigte. -/
  | beschuldigter
  deriving DecidableEq, Repr

/-- @key 10011138/p159/abs5/satz1, 10011138/p159/abs5/satz2
    § 159 Abs 5: Schlussvorträge des Anwalts, des Verteidigers und des Beschuldigten; das Schlusswort gebührt jedenfalls dem
    Beschuldigten. Für die anderen sagt Satz 2 das nicht. -/
def hatJedenfallsSchlusswort : Redner → Wertung
  | .beschuldigter => .ja
  | .anwalt | .verteidiger => .offen

/-! ## Beratung und Erkenntnis (§§ 160 bis 162) -/

/-- @key 10011138/p160/abs1/satz1, 10011138/p160/abs1/satz2
    § 160 Abs 1: Beratung und Abstimmung sind geheim; Anwalt, Beschuldigter, Verteidiger und Vertrauenspersonen dürfen nicht
    dabei sein. -/
def beiBeratungAnwesend (disziplinaranwaltBeschuldigterVerteidigerOderVertrauensperson : Bool) : Wertung :=
  if disziplinaranwaltBeschuldigterVerteidigerOderVertrauensperson then .nein else .offen

/-- Wo ein Umstand herkommt. -/
inductive Fundort where
  /-- In der mündlichen Verhandlung vorgekommen. -/
  | verhandlung
  /-- Nur im Akt, nicht vorgetragen. -/
  | nurImAkt
  /-- Außerhalb des Verfahrens. -/
  | ausserhalb
  deriving DecidableEq, Repr

/-- @key 10011138/p160/abs2
    § 160 Abs 2: Berücksichtigt werden darf nur, was in der mündlichen Verhandlung vorgekommen ist. -/
def verwertbar : Fundort → Bool
  | .verhandlung => true
  | .nurImAkt | .ausserhalb => false

/-- @key 10011138/p160/abs3/satz1, 10011138/p160/abs3/satz2, 10011138/p160/abs3/satz4
    § 160 Abs 3: Einfache Mehrheit, Enthaltung unzulässig, der Vorsitzende stimmt zuletzt. Mit drei Mitgliedern ergibt sich
    immer eine Mehrheit; `none`, wenn sich jemand enthält. -/
def abstimmung (ja nein enthaltung : Nat) : Option Bool :=
  if 0 < enthaltung ∨ ja + nein = 0 then none else some (nein < ja)

/-- Der Ausgang. -/
inductive Urteil where
  /-- Freispruch. -/
  | freispruch
  /-- Schuldspruch. -/
  | schuld
  deriving DecidableEq, Repr

/-- @key 10011138/p161/abs1, 10011138/p161/abs2/satz1, 10011138/p161/abs2/satz2
    § 161: Freispruch oder Schuldspruch, jeweils zu bestimmten Anschuldigungspunkten (VwGH Ra 2024/09/0064); der Schuldspruch
    nennt ausdrücklich die verletzten Pflichten oder die Beeinträchtigung des Ansehens und die Strafe. -/
def erkenntnisVollstaendig (u : Urteil) (punkteBezeichnet pflichtOderAnsehenBenannt strafeBenannt : Bool) : Bool :=
  punkteBezeichnet && match u with
  | .freispruch => true
  | .schuld => pflichtOderAnsehenBenannt && strafeBenannt

/-- @key 10011138/p161/abs1
    § 161 Abs 1 mit VwGH Ra 2019/09/0026: Ist die Verhandlung angeordnet, endet die Sache mit Frei- oder Schuldspruch; eine
    Einstellung kommt nicht mehr in Betracht. Davor sagt der Satz dazu nichts. -/
def einstellungNachVerhandlungsanordnung (verhandlungAngeordnet : Bool) : Wertung :=
  if verhandlungAngeordnet then .nein else .offen

/-- Wer eine Ausfertigung bekommt. -/
inductive Empfaenger where
  /-- Der Beschuldigte. -/
  | beschuldigter
  /-- Der Disziplinaranwalt. -/
  | anwalt
  /-- Die zuständige Ärztekammer. -/
  | landeskammer
  /-- Die Österreichische Ärztekammer. -/
  | bundeskammer
  /-- Der Anzeiger. -/
  | anzeiger
  deriving DecidableEq, Repr

/-- @key 10011138/p162/t1
    § 162: Das Erkenntnis wird sogleich verkündet; Ausfertigung und Protokollabschrift gehen an Beschuldigten, Anwalt und beide
    Kammern. Der Anzeiger ist nicht genannt. -/
def bekommtAusfertigung : Empfaenger → Wertung
  | .beschuldigter | .anwalt | .landeskammer | .bundeskammer => .ja
  | .anzeiger => .offen

/-- Letzter Tag der Beschwerde gegen das Erkenntnis an das Verwaltungsgericht des Landes: vier Wochen ab Zustellung
    (§ 7 Abs 4 VwGVG, gerechnet über `VwGVG.Beschwerde.beschwerdefristEnde`; § 162 ÄrzteG stellt die Ausfertigung zu). Das
    ÄrzteG nennt die Frist nicht selbst. -/
def beschwerdefristErkenntnisEnde (k : AustrianLawLean.AVG.Fristen.Kalender) (zustellung : AustrianLawLean.AVG.Fristen.Tag) :
    AustrianLawLean.AVG.Fristen.Tag :=
  AustrianLawLean.VwGVG.Beschwerde.beschwerdefristEnde k .bescheid zustellung

/-! ## Kosten (§ 163) -/

/-- Wer welche Kosten trägt. -/
inductive Traeger where
  /-- Der Beschuldigte. -/
  | beschuldigter
  /-- Die Österreichische Ärztekammer. -/
  | bundeskammer
  deriving DecidableEq, Repr

/-- @key 10011138/p163/abs1/satz1, 10011138/p163/abs2
    § 163 Abs 1 und 2: Bei Schuldspruch trägt der Beschuldigte die Verfahrenskosten samt Veröffentlichung, bei Freispruch oder
    Uneinbringlichkeit endgültig die Österreichische Ärztekammer. -/
def verfahrenskosten (u : Urteil) (uneinbringlich : Bool) : Traeger :=
  match u with
  | .freispruch => .bundeskammer
  | .schuld => if uneinbringlich then .bundeskammer else .beschuldigter

/-- @key 10011138/p163/abs1/satz2
    § 163 Abs 1 Satz 2: Die Kosten werden nach freiem Ermessen mit einem Pauschalbetrag unter Bedachtnahme auf Aufwand,
    Besonderheiten und Vermögen festgesetzt, und zwar für den Fall des Schuldspruchs; der Betrag selbst ist Ermessen. -/
def pauschaleFestzusetzen : Urteil → Bool
  | .freispruch => false
  | .schuld => true

/-- @key 10011138/p163/abs1/satz3
    § 163 Abs 1 Satz 3: Betraf das Verfahren mehrere Handlungen, sind die Kosten zu jenen ohne Schuldspruch auszuscheiden, soweit es
    tunlich ist. Zu den Handlungen mit Schuldspruch ist nichts auszuscheiden. -/
def kostenAuszuscheiden (handlungSchuldig : Bool) (tunlich : Wertung) : Wertung := if handlungSchuldig then .nein else tunlich

/-- @key 10011138/p163/abs4/satz1, 10011138/p163/abs4/satz2
    § 163 Abs 4: Erhebungskosten nach § 153 Abs 3 zu Handlungen mit Schuldspruch fließen in den Pauschalbetrag ein; zu den anderen
    trägt sie endgültig die Österreichische Ärztekammer, ohne den Vorbehalt „soweit es tunlich ist“. -/
def traegerErhebungskosten (handlungSchuldig : Bool) : Traeger := if handlungSchuldig then .beschuldigter else .bundeskammer

/-- @key 10011138/p163/abs3
    § 163 Abs 3: Die Kosten des Verteidigers trägt in allen Fällen der Beschuldigte, auch beim Freispruch. -/
def verteidigerkosten (_u : Urteil) : Traeger := .beschuldigter

/-! ## Niederschrift, Zivilansprüche, Zustellung, Abwesende (§§ 164 bis 167) -/

/-- @key 10011138/p164/abs1/satz1, 10011138/p164/abs2
    § 164: Niederschrift mit allen Beteiligten und dem wesentlichen Verlauf, vom Vorsitzenden und Schriftführer unterschrieben. -/
def niederschriftOrdentlich (inhaltVollstaendig unterschriftVorsitz unterschriftSchriftfuehrer : Bool) : Bool :=
  inhaltVollstaendig && unterschriftVorsitz && unterschriftSchriftfuehrer

/-- @key 10011138/p165/t1
    § 165: Zivilrechtliche Ansprüche aus dem Disziplinarvergehen (etwa Schadenersatz) können im Disziplinarverfahren nicht
    geltend gemacht werden. -/
def imDisziplinarverfahrenGeltendZuMachen (zivilrechtlicherAnspruch : Bool) : Wertung :=
  if zivilrechtlicherAnspruch then .nein else .offen

/-- Art der Zustellung. -/
inductive Zustellweg where
  /-- An den Beschuldigten zu eigenen Handen und an den Verteidiger. -/
  | zuEigenenHaendenUndVerteidiger
  /-- An den Beschuldigten und an den Verteidiger. -/
  | anBeschuldigtenUndVerteidiger
  /-- An den Beschuldigten selbst, zu eigenen Handen. -/
  | zuEigenenHaenden
  /-- An den Beschuldigten. -/
  | anBeschuldigten
  /-- An den Verteidiger. -/
  | anVerteidiger
  deriving DecidableEq, Repr

/-- Was zugestellt wird. -/
inductive Schriftstueck where
  /-- Einleitungsbeschluss (§ 154 Abs 2). -/
  | einleitungsbeschluss
  /-- Erkenntnis. -/
  | erkenntnis
  /-- Ladung. -/
  | ladung
  /-- Sonstiges Schriftstück. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- @key 10011138/p166/t1/satz1, 10011138/p166/t1/satz2, 10011138/p166/t1/satz3
    § 166: Zustellung nach §§ 81 bis 83 StPO; Einleitungsbeschluss und Erkenntnis zu eigenen Handen. Mit Verteidiger wird nur an
    ihn zugestellt, außer bei Ladungen und beim Einleitungsbeschluss: die gehen an beide (§ 154 Abs 2, § 155 Abs 1). -/
def zustellweg (s : Schriftstueck) (verteidigerBestellt : Bool) : Zustellweg :=
  match s with
  | .einleitungsbeschluss => if verteidigerBestellt then .zuEigenenHaendenUndVerteidiger else .zuEigenenHaenden
  | .ladung => if verteidigerBestellt then .anBeschuldigtenUndVerteidiger else .anBeschuldigten
  | .erkenntnis => if verteidigerBestellt then .anVerteidiger else .zuEigenenHaenden
  | .sonstiges => if verteidigerBestellt then .anVerteidiger else .anBeschuldigten

/-- @key 10011138/p167/abs1/satz1, 10011138/p167/abs1/satz2, 10011138/p167/abs2
    § 167: Ist der Aufenthalt unbekannt oder nicht bloß vorübergehend im Ausland und kein Verteidiger bestellt, wird für
    Zustellungen ein Kammerangehöriger bestellt, der die Interessen des Abwesenden mit allen Rechten wahrt. -/
def vertreterFuerAbwesende (aufenthaltUnbekannt dauerndImAusland verteidigerBestellt abwesenheitsverfahrenNach157 : Bool) : Bool :=
  (aufenthaltUnbekannt || dauerndImAusland) && !verteidigerBestellt && !abwesenheitsverfahrenNach157

/-! ## Ordnungsstrafen (§ 167b) -/

/-- Wen es trifft. -/
inductive Stoerer where
  /-- Öffentliches Organ oder berufsmäßiger Parteienvertreter unter Disziplinarrecht. -/
  | unterDisziplinarrecht
  /-- Sonstige Person. -/
  | sonst
  deriving DecidableEq, Repr

/-- Anlass einer Ordnungsmaßnahme. -/
inductive Anlass where
  /-- Störung oder Verletzung des Anstands in der Verhandlung. -/
  | stoerungInVerhandlung
  /-- Beleidigende Schreibweise in einer Eingabe. -/
  | beleidigendeEingabe
  /-- Zeuge, der sich der Pflicht zum Erscheinen entzieht. -/
  | ausbleibenderZeuge
  deriving DecidableEq, Repr

/-- @key 10011138/p167b/abs1/satz1, 10011138/p167b/abs1/satz2, 10011138/p167b/abs1/satz3, 10011138/p167b/abs3, 10011138/p167b/abs4, 10011138/p167b/abs5
    § 167b Abs 1 und 3 bis 5: Höchstens 1 450 Euro, bei Störungen erst nach erfolgloser Ermahnung und Androhung, immer nach
    Gelegenheit zur Rechtfertigung (§ 45 Abs 3 AVG); bei öffentlichen Organen und Parteienvertretern unter Disziplinarrecht nur
    Anzeige an die Disziplinarbehörde. Betrag in Cent. -/
def ordnungsstrafeZulaessig (wer : Stoerer) (anlass : Anlass) (cent : Nat) (ermahnt angedroht gelegenheitZurRechtfertigung : Bool) : Bool :=
  decide (wer = .sonst) && 0 < cent && cent ≤ 145000 && gelegenheitZurRechtfertigung &&
    (match anlass with
     | .stoerungInVerhandlung => ermahnt && angedroht
     | .beleidigendeEingabe | .ausbleibenderZeuge => true)

/-- @key 10011138/p167b/abs2
    § 167b Abs 2: Befolgt der Verteidiger die Ermahnung nicht, kann dem Beschuldigten ein anderer aufgetragen werden. -/
def andererVerteidigerAuftragbar (verteidigerBefolgtErmahnung : Bool) : Wertung :=
  if verteidigerBefolgtErmahnung then .offen else .ja

/-- @key 10011138/p167b/abs6
    § 167b Abs 6: Die Ordnungsstrafe schließt die strafgerichtliche Verfolgung derselben Handlung nicht aus. -/
def strafverfolgungTrotzOrdnungsstrafe (ordnungsstrafeVerhaengt : Bool) : Wertung := if ordnungsstrafeVerhaengt then .ja else .offen

/-- @key 10011138/p167b/abs7
    § 167b Abs 7: Mit Beschwerde ist der Vollzug der Ordnungsstrafe bis zur Entscheidung des Verwaltungsgerichts ausgesetzt. -/
def ordnungsstrafeVollziehbar (beschwerdeErhoben entschieden : Bool) : Bool := !beschwerdeErhoben || entschieden

/-- @key 10011138/p167b/abs8
    § 167b Abs 8: Die nach Abs 1 verhängten Strafgelder fließen der Österreichischen Ärztekammer zu; für Abs 3 schweigt der Satz. -/
def ordnungsgeldFliesstBund (verhaengtNachAbs1 : Bool) : Wertung := if verhaengtNachAbs1 then .ja else .offen

/-! ## Geldstrafen, Aufschub, Strafmilderung, Verfahrensrecht (§§ 167c, 167d) -/

/-- @key 10011138/p167c/abs1
    § 167c Abs 1: Geldstrafen und Kosten fließen der Österreichischen Ärztekammer zu und können nach dem VVG eingebracht werden. -/
def einbringungNachVvg (geldstrafeOderKosten : Bool) : Wertung := if geldstrafeOderKosten then .ja else .offen

/-- @key 10011138/p167c/abs2
    § 167c Abs 2: Wird nicht unverzüglich nach Rechtskraft bezahlt, ist binnen 14 Tagen schriftlich aufzufordern; erst danach
    wird zwangsweise eingetrieben. Letzter Tag der Frist, nach § 84 StPO gerechnet (§ 167d Abs 1). -/
def zahlungsfristEnde (k : Fristkalender) (aufforderung : Datum) : AustrianLawLean.AVG.Fristen.Tag :=
  fristende k aufforderung.toTag 14

/-- Darf zwangsweise eingetrieben werden? Nicht ohne Aufforderung, nicht vor Ablauf der 14 Tage und nicht, solange ein nach Abs 3
    gewährter Aufschub läuft (`aufschubBis`, letzter Tag). -/
def zwangsweiseEintreibbar (k : Fristkalender) (aufforderung : Option Datum) (bezahlt : Bool) (aufschubBis : Option Datum)
    (heute : Datum) : Bool :=
  match aufforderung with
  | none => false
  | some a => !bezahlt && decide (zahlungsfristEnde k a < heute.toTag) && aufschubBis.all (fun b => Datum.lt b heute)

/-- @key 10011138/p167c/abs3/satz1
    § 167c Abs 3 Satz 1: Aufschub auf Antrag durch Bescheid der Disziplinarkommission, wenn die sofortige Zahlung unbillig hart träfe. -/
def aufschubZuGewaehren (antrag : Bool) (unbilligHart : Wertung) : Wertung := (Wertung.ofBool antrag).und unbilligHart

/-- @key 10011138/p167c/abs3/satz2
    § 167c Abs 3 Satz 2: Höchste Dauer des Aufschubs in Monaten nach Strafe samt Kosten in Cent: ein Jahr bis 14 530 Euro, zwei
    Jahre über 14 350 Euro. Zwischen beiden Beträgen passen beide Fristen: `none`. -/
def hoechstAufschubMonate (cent : Nat) : Option Nat :=
  if cent ≤ 1435000 then some 12 else if cent ≤ 1453000 then none else some 24

/-- @key 10011138/p167c/abs5
    § 167c Abs 5: Nach Rechtskraft hervorgekommene gewichtige, damals nicht vorhandene oder unbekannte Milderungsgründe, die
    offenbar eine mildere Strafe herbeigeführt hätten, führen zum Beschluss über die Strafmilderung, von Amts wegen oder auf
    Antrag. -/
def strafmilderungZuPruefen (rechtskraeftig neuOderUnbekannt : Bool) (gewichtig milderStrafeOffenbar : Wertung) : Wertung :=
  (Wertung.ofBool (rechtskraeftig && neuOderUnbekannt)).und (gewichtig.und milderStrafeOffenbar)

/-- Gegenstände, für die § 167d eine Verfahrensordnung nennt. -/
inductive Gegenstand where
  /-- Berechnung von Fristen. -/
  | fristberechnung
  /-- Beratung und Abstimmung. -/
  | beratungUndAbstimmung
  /-- Wiederaufnahme. -/
  | wiederaufnahme
  /-- Wiedereinsetzung. -/
  | wiedereinsetzung
  /-- Anderes. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Die maßgebliche Verfahrensordnung. -/
inductive Rahmen where
  /-- StPO. -/
  | stpo
  /-- AVG. -/
  | avg
  deriving DecidableEq, Repr

/-- @key 10011138/p167d/abs1, 10011138/p167d/abs2/satz1
    § 167d Abs 1 und 2: Fristenberechnung, Beratung, Abstimmung, Wiederaufnahme und Wiedereinsetzung nach der StPO; im Übrigen
    AVG, soweit das dritte Hauptstück nichts anderes bestimmt (Abs 3). -/
def anwendbar : Gegenstand → Rahmen
  | .fristberechnung | .beratungUndAbstimmung | .wiederaufnahme | .wiedereinsetzung => .stpo
  | .sonstiges => .avg

/-- @key 10011138/p167d/abs2/satz1, 10011138/p167d/abs2/satz2
    § 167d Abs 2: Die Wiedereinsetzung ist gegen alle Fristen zulässig und scheitert nicht an leichtem Versehen; darüber
    entscheidet der Disziplinarrat. -/
def wiedereinsetzungNichtAmVersehenAusgeschlossen (minderesVersehen : Bool) : Wertung := if minderesVersehen then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- Beim Freispruch trägt die Österreichische Ärztekammer das Verfahren, den eigenen Verteidiger zahlt der Beschuldigte trotzdem. -/
theorem aerzteg_freispruch_verteidiger_selbst :
    verfahrenskosten .freispruch false = .bundeskammer ∧ verteidigerkosten .freispruch = .beschuldigter := by decide

/-- Zwischen 14 350 und 14 530 Euro ist die Höchstdauer des Aufschubs nach dem Wortlaut nicht bestimmt. -/
theorem aerzteg_aufschub_zwischen_beiden_betraegen_offen :
    hoechstAufschubMonate 1435000 = some 12 ∧ hoechstAufschubMonate 1435001 = none ∧
    hoechstAufschubMonate 1453000 = none ∧ hoechstAufschubMonate 1453001 = some 24 := by decide

/-- Die Verteidigerkosten hängen nicht vom Ausgang ab. -/
theorem aerzteg_verteidiger_unabhaengig_vom_ausgang : verteidigerkosten .freispruch = verteidigerkosten .schuld := rfl

/-- Schadenersatz gibt es im Disziplinarverfahren nicht. -/
theorem aerzteg_keine_zivilansprueche : imDisziplinarverfahrenGeltendZuMachen true = .nein := rfl

example : imDisziplinarverfahrenGeltendZuMachen false = .offen := by decide
example : darfAnwesendSein true .oeffentlichkeit = false ∧ darfAnwesendSein true (.vertrauensperson 3 false) = true ∧
    darfAnwesendSein true (.vertrauensperson 4 false) = false ∧ darfAnwesendSein true (.vertrauensperson 0 false) = false ∧
    darfAnwesendSein true (.vertrauensperson 1 true) = false ∧ darfAnwesendSein false (.vertrauensperson 1 false) = false := by
  decide
example : vertrauenspersonSchweigepflichtig true = .ja ∧ vertrauenspersonSchweigepflichtig false = .offen := by decide
example : ausdehnungZulaessig true false false = true ∧ ausdehnungZulaessig false true true = true ∧
    ausdehnungZulaessig false true false = false ∧ ausdehnungZulaessig false false true = false := by decide
example : hatJedenfallsSchlusswort .beschuldigter = .ja ∧ hatJedenfallsSchlusswort .anwalt = .offen ∧
    hatJedenfallsSchlusswort .verteidiger = .offen := by decide
example : beiBeratungAnwesend true = .nein ∧ beiBeratungAnwesend false = .offen ∧ verwertbar .verhandlung = true ∧
    verwertbar .nurImAkt = false ∧ verwertbar .ausserhalb = false := by decide
example : abstimmung 2 1 0 = some true ∧ abstimmung 1 2 0 = some false ∧ abstimmung 1 1 0 = some false ∧
    abstimmung 2 0 1 = none ∧ abstimmung 0 0 0 = none := by decide
example : erkenntnisVollstaendig .freispruch true false false = true ∧ erkenntnisVollstaendig .freispruch false true true = false ∧
    erkenntnisVollstaendig .schuld true true true = true ∧ erkenntnisVollstaendig .schuld true true false = false ∧
    erkenntnisVollstaendig .schuld true false true = false ∧ erkenntnisVollstaendig .schuld false true true = false := by decide
example : einstellungNachVerhandlungsanordnung true = .nein ∧ einstellungNachVerhandlungsanordnung false = .offen := by decide
example : bekommtAusfertigung .beschuldigter = .ja ∧ bekommtAusfertigung .anwalt = .ja ∧
    bekommtAusfertigung .landeskammer = .ja ∧ bekommtAusfertigung .bundeskammer = .ja ∧
    bekommtAusfertigung .anzeiger = .offen := by decide
example : verfahrenskosten .schuld false = .beschuldigter ∧ verfahrenskosten .schuld true = .bundeskammer ∧
    verfahrenskosten .freispruch true = .bundeskammer := by decide
example : pauschaleFestzusetzen .schuld = true ∧ pauschaleFestzusetzen .freispruch = false := by decide
example : traegerErhebungskosten true = .beschuldigter ∧ traegerErhebungskosten false = .bundeskammer ∧
    verteidigerkosten .schuld = .beschuldigter := by decide
example : niederschriftOrdentlich true true true = true ∧ niederschriftOrdentlich false true true = false ∧
    niederschriftOrdentlich true false true = false ∧ niederschriftOrdentlich true true false = false := by decide
example : zustellweg .einleitungsbeschluss false = .zuEigenenHaenden ∧ zustellweg .ladung false = .anBeschuldigten := by decide
example : zustellweg .einleitungsbeschluss true = .zuEigenenHaendenUndVerteidiger ∧ zustellweg .erkenntnis false = .zuEigenenHaenden ∧
    zustellweg .erkenntnis true = .anVerteidiger ∧ zustellweg .ladung true = .anBeschuldigtenUndVerteidiger ∧
    zustellweg .sonstiges true = .anVerteidiger ∧ zustellweg .sonstiges false = .anBeschuldigten := by decide
example : vertreterFuerAbwesende true false false false = true ∧ vertreterFuerAbwesende false true false false = true ∧
    vertreterFuerAbwesende false false false false = false ∧ vertreterFuerAbwesende true false true false = false ∧
    vertreterFuerAbwesende true false false true = false := by decide
example : ordnungsstrafeZulaessig .sonst .stoerungInVerhandlung 145000 true true true = true ∧
    ordnungsstrafeZulaessig .sonst .stoerungInVerhandlung 145001 true true true = false ∧
    ordnungsstrafeZulaessig .sonst .stoerungInVerhandlung 0 true true true = false ∧
    ordnungsstrafeZulaessig .sonst .stoerungInVerhandlung 100 false true true = false ∧
    ordnungsstrafeZulaessig .sonst .stoerungInVerhandlung 100 true false true = false ∧
    ordnungsstrafeZulaessig .sonst .stoerungInVerhandlung 100 true true false = false ∧
    ordnungsstrafeZulaessig .sonst .beleidigendeEingabe 100 false false true = true ∧
    ordnungsstrafeZulaessig .sonst .ausbleibenderZeuge 100 false false true = true ∧
    ordnungsstrafeZulaessig .unterDisziplinarrecht .beleidigendeEingabe 100 true true true = false := by decide
example : andererVerteidigerAuftragbar false = .ja ∧ andererVerteidigerAuftragbar true = .offen ∧
    strafverfolgungTrotzOrdnungsstrafe true = .ja ∧
    strafverfolgungTrotzOrdnungsstrafe false = .offen := by decide
example : ordnungsstrafeVollziehbar false false = true ∧ ordnungsstrafeVollziehbar true false = false ∧
    ordnungsstrafeVollziehbar true true = true ∧ ordnungsgeldFliesstBund true = .ja ∧ ordnungsgeldFliesstBund false = .offen ∧
    einbringungNachVvg true = .ja ∧ einbringungNachVvg false = .offen := by decide
example : zwangsweiseEintreibbar (argKalender .offen) none false none ⟨2027, 6, 1⟩ = false ∧
    zwangsweiseEintreibbar (argKalender .offen) (some ⟨2027, 3, 1⟩) false none ⟨2027, 3, 15⟩ = false ∧
    zwangsweiseEintreibbar (argKalender .offen) (some ⟨2027, 3, 1⟩) false none ⟨2027, 3, 16⟩ = true ∧
    zwangsweiseEintreibbar (argKalender .offen) (some ⟨2027, 3, 1⟩) true none ⟨2027, 3, 16⟩ = false ∧
    zwangsweiseEintreibbar (argKalender .offen) (some ⟨2027, 3, 6⟩) false none ⟨2027, 3, 22⟩ = false ∧
    zwangsweiseEintreibbar (argKalender .offen) (some ⟨2027, 3, 6⟩) false none ⟨2027, 3, 23⟩ = true ∧
    zwangsweiseEintreibbar (argKalender .offen) (some ⟨2027, 3, 1⟩) false (some ⟨2027, 9, 1⟩) ⟨2027, 9, 1⟩ = false ∧
    zwangsweiseEintreibbar (argKalender .offen) (some ⟨2027, 3, 1⟩) false (some ⟨2027, 9, 1⟩) ⟨2027, 9, 2⟩ = true := by decide +kernel
example : kostenAuszuscheiden true .ja = .nein ∧ kostenAuszuscheiden false .ja = .ja ∧ kostenAuszuscheiden false .offen = .offen := by
  decide
example : aufschubZuGewaehren true .ja = .ja ∧ aufschubZuGewaehren false .ja = .nein ∧ aufschubZuGewaehren true .offen = .offen := by
  decide
example : strafmilderungZuPruefen true true .ja .ja = .ja ∧ strafmilderungZuPruefen false true .ja .ja = .nein ∧
    strafmilderungZuPruefen true false .ja .ja = .nein ∧ strafmilderungZuPruefen true true .nein .ja = .nein ∧
    strafmilderungZuPruefen true true .ja .offen = .offen := by decide
example : anwendbar .fristberechnung = .stpo ∧ anwendbar .beratungUndAbstimmung = .stpo ∧ anwendbar .wiederaufnahme = .stpo ∧
    anwendbar .wiedereinsetzung = .stpo ∧ anwendbar .sonstiges = .avg ∧ wiedereinsetzungNichtAmVersehenAusgeschlossen true = .ja ∧
    wiedereinsetzungNichtAmVersehenAusgeschlossen false = .offen := by decide

example : beschwerdefristErkenntnisEnde AustrianLawLean.AVG.Fristen.kalender2026 (AustrianLawLean.AVG.Fristen.tagNr 2026 12 4) =
    AustrianLawLean.AVG.Fristen.tagNr 2027 1 4 := by decide

example : darfAnwesendSein true (.vertrauensperson 1 false) = true ∧ abstimmung 3 0 0 = some true ∧
    ordnungsstrafeZulaessig .sonst .beleidigendeEingabe 1 false false true = true := by decide

end AustrianLawLean.AerzteG.Disziplinarverhandlung
