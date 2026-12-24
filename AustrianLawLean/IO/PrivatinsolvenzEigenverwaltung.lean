import AustrianLawLean.IO.Anfechtungsanspruch
import AustrianLawLean.IO.Forderungspruefung
import AustrianLawLean.IO.Sicherung
import AustrianLawLean.IO.Verwalterbestellung
import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Wer im Privatkonkurs handelt: Eigenverwaltung, Verwalter, Gericht, Schuldenberatung (§§ 186 bis 190, 192 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 186 (`NOR40233187`), § 187 (`NOR40236979`), § 188 (`NOR40233188`), § 189 (`NOR40194009`), § 190 (`NOR40236980`), § 192 (`NOR40237020`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Bestellung eines Verwalters (§ 80) in `IO.Verwalterbestellung`, Post (§ 78) in `IO.Sicherung`, Prüfung der Forderungen (§§ 105, 109) in `IO.Forderungspruefung`, Anfechtung (§ 37) in `IO.Anfechtungsanspruch`, Mindestlohn des Verwalters (§ 191) in `IO.Entlohnung`, regelmäßige Überprüfung (§ 189a) in `IO.PrivatinsolvenzVerlauf`, Lohn (§ 189b) in `IO.PrivatinsolvenzEinkommen`.

* **§ 186:** Dem Schuldner steht „sofern das Gericht nicht anderes bestimmt, die Verwaltung der Insolvenzmasse zu“. Zu entziehen ist sie, wenn die Verhältnisse „nicht überschaubar“ sind, Umstände „erwarten lassen“, dass sie „zu Nachteilen für die Gläubiger führen wird“, oder „ein genaues Vermögensverzeichnis“ fehlt.
* **§ 187:** Post und Entscheidungen über Verträge sind Sache des Schuldners. Verfügungen sind „nur wirksam, wenn das Insolvenzgericht zustimmt“, neue Schulden nur dann Masseforderungen. Den pfändbaren Lohn darf er nicht entgegennehmen.
* **§ 188:** „Bei Eigenverwaltung“ gilt in der Prüfungstagsatzung eine Forderung als anerkannt, „wenn er diese in der Tagsatzung nicht ausdrücklich bestreitet“. Fehlt er, wird erstreckt; fehlt er „neuerlich“, gilt sie als anerkannt.
* **§ 189:** Anfechten kann „jeder Insolvenzgläubiger“. Seine Kosten bekommt er aus dem Erlangten „vorweg“; hat ihn die Gläubigerversammlung beauftragt, den Rest „aus der Insolvenzmasse“.
* **§ 190:** Bei Eigenverwaltung gibt es keinen Verwalter, für „einzelne, mit besonderen Schwierigkeiten verbundene Tätigkeiten“ kann das Gericht einen bestellen. Was weder Verwalter noch Schuldner tun können, macht das Gericht. „Die beweglichen Sachen sind vom Gerichtsvollzieher zu verwerten und Forderungen von ihm einzuziehen.“
* **§ 192:** Auch „eine anerkannte Schuldenberatungsstelle“ kann den Schuldner vertreten. Zur „Erhebung eines Revisionsrekurses“ braucht sie die „Unterschrift eines Rechtsanwalts“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 186 1/9, § 187 0/14, § 188 1/1, § 189 0/1, § 190 1/1, § 192 1/0; VwGH zur KO: § 186 2, sonst je 0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Die Konkursordnung (KO) hieß bis 30. Juni 2010 so; Rechtssätze dazu sind gekennzeichnet. Im Volltext gelesen: 8 Ob 114/16x, 8 Ob 127/23v, 8 Ob 36/15z, 8 Ob 5/22a, 8 Ob 150/25d, 8 Ob 101/26z, OLG Innsbruck 2 R 190/25w.

* **OGH 8 Ob 114/16x** (2016, in einer Hilfsbegründung; der Rekurs war schon unzulässig): Die Eigenverwaltung ist nach dem Gesetz »den Regelfall und deren Entzug die Ausnahme«; »Im Zweifel soll somit dem Schuldner die Eigenverwaltung belassen werden«. Für drohende Nachteile braucht es »konkrete Hinweise« aus seinem bisherigen Verhalten. Ebenso nebenbei: »Die Veräußerung einer Liegenschaft der Insolvenzmasse kommt nur durch das Insolvenzgericht in Betracht«.
* **OGH 8 Ob 127/23v** (2023): Der Beschluss, mit dem die Eigenverwaltung später entzogen und ein Verwalter bestellt wird, ist öffentlich bekannt zu machen.
* **OGH RS0111635** (5 Ob 63/99x, zur KO): Die Kündigung der eigenen Mietwohnung und ihre Aufgabe in einem Räumungsvergleich brauchen keine Genehmigung.
* **OGH RS0115408, RS0111634** (zur KO): Zustimmung brauchen alle Verwertungsmaßnahmen und Prozesse über Gegenstände der Masse; der Schuldner darf keine Pfandrechte bestellen.
* **OGH RS0115402** (6 Ob 309/00k, zur KO): Wird er wegen eines Pfandrechts geklagt, darf er es ohne Zustimmung bestreiten.
* **OGH RS0107925** (9 ObA 39/97v, zur KO): Seinen Lohn kann er einklagen, den pfändbaren Teil aber nur zur »Zahlung an das Konkursgericht«.
* **OGH RS0110961** (4 Ob 276/98m, zur KO): Eine neue Schuld ist aus der Masse zu zahlen, wenn das Gericht zugestimmt hat oder das Darlehen »ganz oder auch nur teilweise der Konkursmasse zugekommen wäre«.
* **OGH RS0113331, RS0113332** (8 Ob 235/99p, zur KO): Auch eine Schuld, die durch bloßes Nichtstun entsteht, etwa das Entgelt für eine Wohnung ohne Vertrag, trifft die Masse nur mit Zustimmung.
* **OGH RS0107601** (4 Ob 99/97f, zur KO): Ist ein Verwalter bestellt, ficht er an.
* **OGH 8 Ob 36/15z** (2015, zum Rekurs gegen die Ausscheidung einer Sache aus der Masse): § 189 ist eine Sonderregelung, »die nicht verallgemeinerungsfähig ist«.
* **OGH RS0142715** (8 Ob 150/25d, 2025): Ist der Schuldner ein ehemaliger Rechtsanwalt mit Kammerkommissär, »ist […] zwingend ein Insolvenzverwalter« für die Anderkonten und die beruflichen Konten zu bestellen.
* **OGH 8 Ob 5/22a** (2022): Im Insolvenzverfahren gibt es »grundsätzlich keine Anwaltspflicht; dies gilt auch vor dem Obersten Gerichtshof«. Ausnahmen sind § 253 Abs 3 Satz 4 und § 192 Satz 3.
* **OGH 8 Ob 101/26z** (2026, vorweg gesagt, nicht tragend): Eine Revisionsrekursbeantwortung der Schuldenberatung braucht keine Unterschrift eines Anwalts.
* **OLG Innsbruck 2 R 190/25w** (2026): Auch bei Eigenverwaltung werden anhängige Prozesse nach § 7 unterbrochen.

**Materialien** (Auslegungshilfe): ErläutRV 770 BlgNR XXVII. GP zu § 188: Der Schuldner muss ‚neuerlich unentschuldigt‘ fehlen. ErläutRV 950 BlgNR XXVII. GP zu § 190: Ohne Verwalter soll es keine Postsperre geben.

## Befunde

* **Schweigen heißt anerkennen** (`io_privat_pruefung`, `io_privat_festgestellt`): Wer in Eigenverwaltung ist und in der Tagsatzung nichts sagt, hat die Forderung anerkannt.
* **Auch ohne Zustimmung haftet die Masse, soweit sie das Geld bekommen hat** (`io_privat_neue_schuld`, `io_privat_neue_schuld_grenze`).
* **Entzug heißt nicht immer Verwalter** (`io_privat_wer_verwaltet`): Beantragt ein Gläubiger das Verfahren nach der Bekanntmachung der offenkundigen Zahlungsunfähigkeit und zahlt er keinen Vorschuss, gibt es seit 1. Juli 2021 keinen.

## Auslegung

* **Prozess ohne Verwalter und ohne Eigenverwaltung:** § 190 Abs 1 verweist nur auf § 187 Abs 1 Z 1 und 2. Ob der Schuldner dann Prozesse führen darf, sagt das Gesetz nicht: `offen`.
* **Prüfungstagsatzung ohne Eigenverwaltung:** § 188 gilt dann nicht. Es zählt die Erklärung des Verwalters (siehe `IO.Forderungspruefung`); gibt es keinen, prüft das Gericht (§ 190 Abs 3).
* **Hinweis in der zweiten Ladung fehlt:** Das Gesetz sagt nicht, ob die Forderung trotzdem als anerkannt gilt: `offen`.
* **Vorbehalt des Schuldners:** Er ist unzulässig (§ 188 Abs 1) und kein ausdrückliches Bestreiten; die Forderung gilt als anerkannt.
* **Inventar:** Es steht nicht unter den Befugnissen des § 187; zuständig ist das Gericht, das ein Vollstreckungsorgan beauftragen kann.
* **Schuldenberatung nach der ersten Instanz:** Satz 2 des § 192 sagt nur für den Antrag und die erste Instanz, wer für sie handeln darf. Für Mitarbeiter im Rekurs antwortet das Modell `offen`, für die Beantwortung eines Revisionsrekurses nach 8 Ob 101/26z ja.
* **Verkauf einer Liegenschaft durch den Schuldner:** RS0115408 (zur KO) verlangt für die Verwertung beweglicher und unbeweglicher Sachen die Zustimmung des Gerichts, setzt sie also als möglich voraus. 8 Ob 114/16x sagt nebenbei, dass nur das Gericht verkauft. `darf` und `kannVornehmen` antworten mit Zustimmung `offen`, ohne Zustimmung nein.

## Spannungen

### Entschuldigtes Fehlen bei der zweiten Tagsatzung

* **Art:** Materialien
* **Wortlaut:** „Nimmt er neuerlich nicht teil, so gilt die angemeldete Forderung als anerkannt.“ Auf eine Entschuldigung kommt es danach nicht an.
* **Rechtsprechung:** Keine Entscheidung gefunden. Nach ErläutRV 770 BlgNR XXVII. GP gilt das, wenn der Schuldner ‚neuerlich unentschuldigt nicht an der Tagsatzung teilnimmt‘.
* **Modell:** `ergebnis` gibt `offen`, wenn er entschuldigt gefehlt hat.

### Verkauf beweglicher Sachen durch den Schuldner

* **Art:** Materialien
* **Wortlaut:** „Die beweglichen Sachen sind vom Gerichtsvollzieher zu verwerten“ (§ 190 Abs 3). § 187 Abs 1 Z 3 lässt den Schuldner mit Zustimmung verfügen und Z 6 verbietet ihm nur, die „kridamäßige Verwertung“ zu beantragen.
* **Rechtsprechung:** Zur Fassung seit 2021 keine Entscheidung gefunden. ErläutRV 770 BlgNR XXVII. GP: Diese Handlungen ‚können also nicht vom Schuldner vorgenommen werden‘. ErläutRV 950 BlgNR XXVII. GP, wenige Monate später: Dem Schuldner ‚soll zwar das Recht zustehen, bewegliche Sachen freihändig zu verwerten‘.
* **Modell:** `darf` und `kannVornehmen` geben für den Schuldner in Eigenverwaltung auch mit Zustimmung `offen`.

## Zeitlicher Bereich

* **Seit 1. Juli 2021** (§ 282 Abs 2, `NOR40233199`): § 186 Abs 2, § 188 Abs 3 und § 190 Abs 3 letzter Satz gelten für Verfahren, die nach dem 30. Juni 2021 eröffnet wurden. Davor war bei Entzug der Eigenverwaltung immer ein Verwalter zu bestellen (`NOR40118510`), und über das Ausbleiben des Schuldners sagte § 188 nichts (`NOR40118512`): `offen`.
* **Seit 17. Juli 2021** (§ 283 Abs 2, `NOR40237003`): §§ 187 und 190 Abs 1 in der geltenden Fassung gelten für Verfahren, die nach dem 16. Juli 2021 eröffnet oder wieder aufgenommen wurden; davor geben `darf` und `ausDerMasseCent` `none` (`NOR40118511`, § 190 zwischen 1. und 16. Juli 2021 `NOR40233189`).
* **§ 192** gilt seit 17. Juli 2021 ohne eigene Übergangsregel; davor brauchte schon der Rekurs die Unterschrift eines Anwalts (`NOR40118516`). `vertreten` rechnet nur das geltende Recht.

## Nicht modelliert

* Rekurs gegen Entzug und Weisungen, § 25 und die Folgen eines Vertragseintritts (§ 21), Entlohnung.
* Rückwirkung eines verspäteten Entzugs (RS0111368, zur KO, mit Gegenstimme in 8 Ob 4/10m).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 186 bis 190, 192 IO (Eigenverwaltung im Privatkonkurs, Zustimmung des Gerichts, Anerkennung von Forderungen, Anfechtung durch Gläubiger, Schuldenberatung), OGH 8 Ob 114/16x, RS0142715, 8 Ob 101/26z | `io_privat_entzug`, `io_privat_wer_verwaltet`, `io_privat_befugnisse`, `io_privat_post`, `io_privat_neue_schuld`, `io_privat_neue_schuld_grenze`, `io_privat_pruefung`, `io_privat_festgestellt`, `io_privat_anfechtungskosten`, `io_privat_einzelverwalter`, `io_privat_aufgaben`, `io_privat_schuldenberatung`

namespace AustrianLawLean.IO.PrivatinsolvenzEigenverwaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Anfechtungsanspruch (kostenVorweg darfAnfechten)
open AustrianLawLean.IO.Forderungspruefung (Erklaerung Person Punkt)
open AustrianLawLean.IO.Sicherung (Verwaltung postAn)
open AustrianLawLean.IO.Verwalterbestellung (verwalterBestellen)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Eigenverwaltung und ihr Entzug (§ 186, § 190 Abs 1) -/

/-- Umstände, die gegen die Eigenverwaltung sprechen. -/
structure Lage where
  /-- Z 1: Die Vermögensverhältnisse sind nicht überschaubar, etwa wegen der Zahl der Gläubiger und der Höhe der Schulden. -/
  unueberschaubar : Wertung
  /-- Z 2: Konkrete Hinweise lassen Nachteile für die Gläubiger erwarten. -/
  nachteile : Wertung
  /-- Z 3: Ein genaues Vermögensverzeichnis fehlt. -/
  verzeichnisFehlt : Wertung
  deriving DecidableEq, Repr

/-- § 186: Muss das Gericht dem Schuldner die Eigenverwaltung entziehen? Ein Grund genügt; ohne Grund behält er sie.
    * @key p186/abs1
    * @key p186/abs2
    * @key p186/abs2/z1
    * @key p186/abs2/z2
    * @key p186/abs2/z3 -/
def Lage.entziehungsgrund (l : Lage) : Wertung := l.unueberschaubar.oder (l.nachteile.oder l.verzeichnisFehlt)

/-- Ein Grund genügt. -/
theorem io_privat_entzug :
    let e := fun u n v => (⟨u, n, v⟩ : Lage).entziehungsgrund
    e .nein .nein .nein = .nein ∧ e .ja .nein .nein = .ja ∧ e .nein .ja .nein = .ja ∧ e .nein .nein .ja = .ja ∧ e .offen .nein .nein = .offen ∧ e .offen .nein .ja = .ja := by
  decide

/-- § 190 Abs 1 mit § 186 Abs 2: Wer verwaltet die Masse? `entzogen`: Die Eigenverwaltung ist entzogen. `nachOffenkundigkeit`: Ein Gläubiger hat das Verfahren nach Bekanntmachung der offenkundigen Zahlungsunfähigkeit beantragt. `vorschussErlegt`: Er hat den Vorschuss für den Verwalter erlegt.
    * @key p190/abs1/satz1
    * @key p190/abs1/satz2 -/
def werVerwaltet (eroeffnung : Datum) (entzogen nachOffenkundigkeit vorschussErlegt : Bool) : Verwaltung :=
  if !entzogen then .eigenverwaltung
  else if Datum.lt eroeffnung ⟨2021, 7, 1⟩ || verwalterBestellen (.schuldenregulierung false nachOffenkundigkeit vorschussErlegt) = .besteht then .verwalter
  else .ohneVerwalter

/-- Nur wenn der Gläubiger nach der Bekanntmachung nichts vorschießt, verwaltet niemand; das gibt es seit 1. Juli 2021. -/
theorem io_privat_wer_verwaltet :
    let w := werVerwaltet ⟨2027, 3, 1⟩
    w false true true = .eigenverwaltung ∧ w true false false = .verwalter ∧ w true true true = .verwalter ∧ w true true false = .ohneVerwalter ∧ werVerwaltet ⟨2021, 6, 30⟩ true true false = .verwalter ∧ werVerwaltet ⟨2021, 7, 1⟩ true true false = .ohneVerwalter := by
  decide

/-! ## Was der Schuldner selbst darf (§ 187, § 190 Abs 1 Satz 3) -/

/-- Zustimmung des Insolvenzgerichts. -/
inductive Zustimmung where
  /-- Keine. -/
  | keine
  /-- Für diese eine Handlung. -/
  | einzeln
  /-- Allgemein für Arten von Handlungen. `erfasst`: Diese Handlung gehört dazu. -/
  | allgemein (erfasst : Bool)
  deriving DecidableEq, Repr

/-- § 187 Abs 2: Deckt die Zustimmung diese Handlung?
    * @key p187/abs2 -/
def Zustimmung.deckt : Zustimmung → Bool
  | .keine => false
  | .einzeln => true
  | .allgemein erfasst => erfasst

/-- Was der Schuldner tun will. -/
inductive Handlung where
  /-- Seine Post selbst entgegennehmen. -/
  | post
  /-- Entscheiden, ob ein Vertrag erfüllt oder beendet wird, etwa die eigene Miete kündigen. -/
  | vertrag
  /-- Etwas aus der Masse zu Geld machen: Sachen oder die Wohnung verkaufen, Forderungen einziehen. -/
  | verwertung
  /-- Sonst über etwas aus der Masse verfügen: verpfänden, verzichten, sich vergleichen. -/
  | verfuegung
  /-- Einen Prozess über einen Gegenstand der Masse beginnen. -/
  | prozessUeberMasse
  /-- Als Beklagter ein behauptetes Pfandrecht bestreiten. -/
  | pfandrechtBestreiten
  /-- Den pfändbaren Lohn einklagen, zu zahlen an das Gericht. -/
  | lohnFuerDieMasseEinklagen
  /-- Den pfändbaren Teil des Lohns selbst entgegennehmen oder darüber verfügen. -/
  | pfaendbarerLohn
  /-- Die gerichtliche (kridamäßige) Verwertung beantragen. -/
  | kridamaessigeVerwertung
  deriving DecidableEq, Repr

/-- § 187 Abs 1 mit § 190 Abs 1 Satz 3: Kann der Schuldner das mit Wirkung für die Masse tun? `none`: Das Verfahren wurde vor dem 17. Juli 2021 eröffnet.
    * @key p187/abs1
    * @key p187/abs1/z1
    * @key p187/abs1/z2
    * @key p187/abs1/z3
    * @key p187/abs1/z5
    * @key p187/abs1/z6
    * @key p190/abs1/satz3 -/
def darf (eroeffnung : Datum) (v : Verwaltung) (z : Zustimmung) (h : Handlung) : Option Ausgang :=
  if Datum.lt eroeffnung ⟨2021, 7, 17⟩ then none else some (match v, h with
    | .verwalter, _ => .ausgeschlossen
    | _, .post | _, .vertrag => .besteht
    | _, .pfaendbarerLohn | _, .kridamaessigeVerwertung => .ausgeschlossen
    | .eigenverwaltung, .verwertung => if z.deckt then .offen else .ausgeschlossen
    | .eigenverwaltung, .verfuegung | .eigenverwaltung, .prozessUeberMasse => befugnis (Wertung.ofBool z.deckt)
    | .eigenverwaltung, .pfandrechtBestreiten | .eigenverwaltung, .lohnFuerDieMasseEinklagen => .besteht
    | .ohneVerwalter, .verwertung | .ohneVerwalter, .verfuegung => .ausgeschlossen
    | .ohneVerwalter, _ => .offen)

/-- Ohne Zustimmung kann er nichts aus der Masse verkaufen; ob er es mit Zustimmung selbst kann, ist offen. Die eigene Mietwohnung kündigt er ohne das Gericht. Den pfändbaren Lohn darf er auch mit Zustimmung nicht einstecken. -/
theorem io_privat_befugnisse :
    let e := darf ⟨2027, 3, 1⟩ .eigenverwaltung
    let o := darf ⟨2027, 3, 1⟩ .ohneVerwalter .einzeln
    e .keine .post = some .besteht ∧ e .keine .vertrag = some .besteht ∧ e .keine .verwertung = some .ausgeschlossen ∧ e .einzeln .verwertung = some .offen ∧ e (.allgemein false) .verwertung = some .ausgeschlossen ∧ o .verwertung = some .ausgeschlossen ∧ e .keine .verfuegung = some .ausgeschlossen ∧ e .einzeln .verfuegung = some .besteht ∧ e (.allgemein true) .verfuegung = some .besteht ∧ e (.allgemein false) .verfuegung = some .ausgeschlossen ∧ e .keine .prozessUeberMasse = some .ausgeschlossen ∧ e .einzeln .prozessUeberMasse = some .besteht ∧
    e .keine .pfandrechtBestreiten = some .besteht ∧ e .keine .lohnFuerDieMasseEinklagen = some .besteht ∧ e .einzeln .pfaendbarerLohn = some .ausgeschlossen ∧ e .einzeln .kridamaessigeVerwertung = some .ausgeschlossen ∧
    o .post = some .besteht ∧ o .vertrag = some .besteht ∧ o .verfuegung = some .ausgeschlossen ∧ o .prozessUeberMasse = some .offen ∧ o .pfandrechtBestreiten = some .offen ∧ o .lohnFuerDieMasseEinklagen = some .offen ∧ o .pfaendbarerLohn = some .ausgeschlossen ∧ o .kridamaessigeVerwertung = some .ausgeschlossen ∧
    darf ⟨2027, 3, 1⟩ .verwalter .einzeln .vertrag = some .ausgeschlossen ∧ darf ⟨2021, 7, 16⟩ .eigenverwaltung .keine .post = none ∧ darf ⟨2021, 7, 17⟩ .eigenverwaltung .keine .post = some .besteht := by
  decide

/-- § 187 Abs 1 Z 1 trifft sich mit § 78 Abs 2: Ohne Verwalter kommt die Post immer zum Schuldner, und er darf sie nehmen. -/
theorem io_privat_post (v : Verwaltung) (a b : Bool) (h : v ≠ .verwalter) : postAn v a b = .schuldner ∧ darf ⟨2027, 3, 1⟩ v .keine .post = some .besteht := by
  cases v <;> simp_all [postAn] <;> decide

/-- § 187 Abs 1 Z 4 mit RS0110961: Wie viel von einer Schuld, die der Schuldner in Eigenverwaltung neu macht, muss die Masse zahlen, in Cent? Mit Zustimmung alles, sonst höchstens, was der Masse zugeflossen ist. `none`: Das Verfahren wurde vor dem 17. Juli 2021 eröffnet.
    * @key p187/abs1/z4 -/
def ausDerMasseCent (eroeffnung : Datum) (z : Zustimmung) (schuld zugeflossen : Nat) : Option Nat :=
  if Datum.lt eroeffnung ⟨2021, 7, 17⟩ then none else some (if z.deckt then schuld else min schuld zugeflossen)

/-- Ein Freund leiht 2.000 Euro. Ohne Zustimmung muss die Masse nur zurückzahlen, was bei ihr angekommen ist. -/
theorem io_privat_neue_schuld :
    let m := ausDerMasseCent ⟨2027, 3, 1⟩
    m .einzeln 200000 0 = some 200000 ∧ m .keine 200000 0 = some 0 ∧ m .keine 200000 50000 = some 50000 ∧ m .keine 200000 300000 = some 200000 ∧ m (.allgemein false) 200000 0 = some 0 ∧ ausDerMasseCent ⟨2021, 7, 16⟩ .einzeln 200000 0 = none ∧ ausDerMasseCent ⟨2021, 7, 17⟩ .einzeln 200000 0 = some 200000 := by
  decide

/-- Die Masse zahlt nie mehr als die Schuld. -/
theorem io_privat_neue_schuld_grenze (e : Datum) (z : Zustimmung) (s f c : Nat) (h : ausDerMasseCent e z s f = some c) : c ≤ s := by
  unfold ausDerMasseCent at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    split at h <;> omega

/-! ## Die Prüfungstagsatzung (§ 188) -/

/-- Was der Schuldner in der Tagsatzung zu einer Forderung sagt. -/
inductive Aeusserung where
  /-- Er erkennt sie an. -/
  | anerkannt
  /-- Er bestreitet sie ausdrücklich. -/
  | bestritten
  /-- Er sagt nichts. -/
  | schweigt
  /-- Er erklärt sich nur unter Vorbehalt. -/
  | vorbehalt
  deriving DecidableEq, Repr

/-- Der Schuldner und die Prüfungstagsatzung. -/
inductive Auftritt where
  /-- Er ist da. -/
  | anwesend (a : Aeusserung)
  /-- Er fehlt zum ersten Mal. -/
  | fehlt
  /-- Er fehlt auch bei der erstreckten Tagsatzung. `hinweis`: In der zweiten Ladung stand, was dann geschieht. `entschuldigt`: Er hat einen ausreichenden Grund. -/
  | fehltWieder (hinweis : Bool) (entschuldigt : Wertung)
  deriving DecidableEq, Repr

/-- Was daraus folgt. -/
inductive Ergebnis where
  /-- Die Erklärung steht fest. -/
  | erklaerung (e : Erklaerung)
  /-- Die Tagsatzung wird erstreckt, er wird neu geladen. -/
  | erstrecken
  /-- § 188 gilt nicht, weil der Schuldner keine Eigenverwaltung hat; es zählt, was der Verwalter oder das Gericht erklärt, siehe `IO.Forderungspruefung`. -/
  | nichtGeregelt
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 188 Abs 1 und 3: Was gilt nach dem Verhalten des Schuldners für die angemeldete Forderung?
    * @key p188/abs1/satz1
    * @key p188/abs1/satz3
    * @key p188/abs3/satz1
    * @key p188/abs3/satz2
    * @key p188/abs3/satz3
    * @key p188/abs3/satz4
    * @nicht-modelliert p188/abs1/satz2: Anmerkung im Anmeldungsverzeichnis. -/
def ergebnis (eroeffnung : Datum) (v : Verwaltung) (a : Auftritt) : Ergebnis :=
  if v ≠ .eigenverwaltung then .nichtGeregelt else match a with
  | .anwesend .bestritten => .erklaerung .bestritten
  | .anwesend .anerkannt | .anwesend .schweigt => .erklaerung .anerkannt
  | a => if Datum.lt eroeffnung ⟨2021, 7, 1⟩ then .offen else match a with
    | .fehlt => .erstrecken
    | .fehltWieder true .nein | .anwesend _ => .erklaerung .anerkannt
    | .fehltWieder _ _ => .offen

/-- Nur ein klares Nein hilft. Beim ersten Fehlen gibt es eine zweite Tagsatzung. Hat ein Verwalter die Masse, kommt es auf den Schuldner nicht an. -/
theorem io_privat_pruefung :
    let e := ergebnis ⟨2027, 3, 1⟩ .eigenverwaltung
    e (.anwesend .anerkannt) = .erklaerung .anerkannt ∧ e (.anwesend .bestritten) = .erklaerung .bestritten ∧ e (.anwesend .schweigt) = .erklaerung .anerkannt ∧ e (.anwesend .vorbehalt) = .erklaerung .anerkannt ∧ e .fehlt = .erstrecken ∧ e (.fehltWieder true .nein) = .erklaerung .anerkannt ∧ e (.fehltWieder true .ja) = .offen ∧ e (.fehltWieder true .offen) = .offen ∧ e (.fehltWieder false .nein) = .offen ∧
    ergebnis ⟨2027, 3, 1⟩ .verwalter (.anwesend .schweigt) = .nichtGeregelt ∧ ergebnis ⟨2027, 3, 1⟩ .ohneVerwalter (.anwesend .bestritten) = .nichtGeregelt ∧ ergebnis ⟨2021, 6, 30⟩ .eigenverwaltung .fehlt = .offen ∧ ergebnis ⟨2021, 7, 1⟩ .eigenverwaltung .fehlt = .erstrecken ∧ ergebnis ⟨2021, 6, 30⟩ .eigenverwaltung (.anwesend .vorbehalt) = .offen ∧ ergebnis ⟨2021, 6, 30⟩ .eigenverwaltung (.anwesend .schweigt) = .erklaerung .anerkannt := by
  decide

/-- § 188 Abs 2 mit § 109: Ist die Forderung festgestellt? `bestreitende`: Gläubiger, die etwas bestritten haben. `none`: noch keine Erklärung, es ist nicht geklärt, was gilt, oder der Schuldner hat keine Eigenverwaltung.
    * @key p188/abs2 -/
def forderungFestgestellt (eroeffnung : Datum) (v : Verwaltung) (a : Auftritt) (bestreitende : List (Person × Punkt)) : Option Bool :=
  match ergebnis eroeffnung v a with
  | .erklaerung e => Forderungspruefung.festgestellt e bestreitende
  | .erstrecken | .nichtGeregelt | .offen => none

/-- Schweigt der Schuldner, kann nur noch ein anderer Gläubiger die Feststellung verhindern. -/
theorem io_privat_festgestellt :
    let f := forderungFestgestellt ⟨2027, 3, 1⟩ .eigenverwaltung
    f (.anwesend .schweigt) [] = some true ∧ f (.anwesend .schweigt) [(.glaeubiger true false false, .richtigkeit)] = some false ∧ f (.anwesend .schweigt) [(.glaeubiger false false false, .richtigkeit)] = some true ∧ f (.anwesend .bestritten) [] = some false ∧ f .fehlt [] = none ∧ f (.fehltWieder true .nein) [] = some true ∧ f (.fehltWieder true .ja) [] = none ∧ forderungFestgestellt ⟨2027, 3, 1⟩ .verwalter (.anwesend .schweigt) [] = none := by
  decide

/-! ## Anfechtung durch einen Gläubiger (§ 189) -/

/-- § 189 Satz 2 und 3: Wer trägt die Kosten eines Gläubigers, der angefochten hat, in Cent? Aus dem Erlangten, aus der übrigen Masse, er selbst. `beauftragt`: Die Gläubigerversammlung hat ihn beauftragt.
    * @key p189/t1/satz2
    * @key p189/t1/satz3 -/
def anfechtungskosten (erlangt kosten : Nat) (beauftragt : Bool) : Nat × Nat × Nat :=
  let vorweg := (kostenVorweg erlangt kosten).1
  if beauftragt then (vorweg, kosten - vorweg, 0) else (vorweg, 0, kosten - vorweg)

/-- Jeder Gläubiger kann anfechten, wenn es keinen Verwalter gibt. Kosten 3.000 Euro: Bringt der Prozess nichts, bleibt er ohne Auftrag darauf sitzen.
    * @key p189/t1/satz1 -/
theorem io_privat_anfechtungskosten :
    darfAnfechten .nachfolger false .glaeubigeranfechtung .glaeubiger = .besteht ∧ darfAnfechten .nachfolger true .glaeubigeranfechtung .glaeubiger = .ausgeschlossen ∧
    anfechtungskosten 1000000 300000 false = (300000, 0, 0) ∧ anfechtungskosten 100000 300000 true = (100000, 200000, 0) ∧ anfechtungskosten 100000 300000 false = (100000, 0, 200000) ∧ anfechtungskosten 0 300000 false = (0, 0, 300000) := by
  decide

/-! ## Verwalter für einzelne Aufgaben, Gericht, Gerichtsvollzieher (§ 190 Abs 2 und 3) -/

/-- Eine Aufgabe, für die ein eigener Verwalter in Frage kommt. -/
inductive Taetigkeit where
  /-- Anderkonten und berufliche Konten eines ehemaligen Rechtsanwalts, für den ein Kammerkommissär bestellt ist. -/
  | anwaltskonten
  /-- Eine andere. `schwierig`: Sie ist mit besonderen Schwierigkeiten verbunden. -/
  | andere (schwierig : Wertung)
  deriving DecidableEq, Repr

/-- Was das Gericht tut. -/
inductive Bestellung where
  /-- Es muss einen Verwalter für diese Aufgabe bestellen. -/
  | muss
  /-- Es kann das. -/
  | kann
  /-- Es kann das nicht. -/
  | nicht
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 190 Abs 2 mit RS0142715: Bestellt das Gericht einen Verwalter nur für diese Aufgabe? Anregen können es ein Insolvenzgläubiger und der Schuldner; es geht auch von Amts wegen.
    * @key p190/abs2 -/
def einzelverwalter : Taetigkeit → Bestellung
  | .anwaltskonten => .muss
  | .andere .ja => .kann
  | .andere .nein => .nicht
  | .andere .offen => .offen

/-- Einfache Aufgaben rechtfertigen keinen Verwalter. -/
theorem io_privat_einzelverwalter :
    einzelverwalter .anwaltskonten = .muss ∧ einzelverwalter (.andere .ja) = .kann ∧ einzelverwalter (.andere .nein) = .nicht ∧ einzelverwalter (.andere .offen) = .offen := by
  decide

/-- Aufgaben, die sonst der Verwalter hat. -/
inductive Aufgabe where
  /-- Zu angemeldeten Forderungen Stellung nehmen. -/
  | forderungenPruefen
  /-- Das Inventar errichten. -/
  | inventar
  /-- Eine Liegenschaft der Masse verkaufen. -/
  | liegenschaft
  /-- Bewegliche Sachen verwerten. -/
  | beweglicheSachen
  /-- Forderungen einziehen. -/
  | forderungenEinziehen
  /-- Jede andere Aufgabe, für die § 187 dem Schuldner nichts gibt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Wer sie wahrnimmt, wenn es keinen Verwalter gibt. -/
inductive Stelle where
  /-- Der Schuldner, bei Verfügungen mit Zustimmung des Gerichts. -/
  | schuldner
  /-- Das Insolvenzgericht. -/
  | insolvenzgericht
  /-- Das Exekutionsgericht. -/
  | exekutionsgericht
  /-- Der Gerichtsvollzieher, beim Inventar als Vollstreckungsorgan. -/
  | gerichtsvollzieher
  deriving DecidableEq, Repr

/-- § 190 Abs 3: Kann diese Stelle die Aufgabe wahrnehmen, wenn kein Verwalter bestellt ist? `eigenverwaltung`: Der Schuldner hat sie noch. `none`: Das Verfahren wurde vor dem 1. Juli 2021 eröffnet.
    * @key p190/abs3/satz1
    * @key p190/abs3/satz2
    * @key p190/abs3/satz3
    * @key p190/abs3/satz4 -/
def kannVornehmen (eroeffnung : Datum) (eigenverwaltung : Bool) (a : Aufgabe) (s : Stelle) : Option Ausgang :=
  if Datum.lt eroeffnung ⟨2021, 7, 1⟩ then none else some (match a, s with
    | .forderungenPruefen, .schuldner => if eigenverwaltung then .besteht else .ausgeschlossen
    | .forderungenPruefen, .insolvenzgericht => if eigenverwaltung then .ausgeschlossen else .besteht
    | .inventar, .insolvenzgericht | .inventar, .gerichtsvollzieher => .besteht
    | .liegenschaft, .insolvenzgericht | .liegenschaft, .exekutionsgericht => .besteht
    | .beweglicheSachen, .gerichtsvollzieher | .forderungenEinziehen, .gerichtsvollzieher => .besteht
    | .liegenschaft, .schuldner | .beweglicheSachen, .schuldner | .forderungenEinziehen, .schuldner => if eigenverwaltung then .offen else .ausgeschlossen
    | .sonstige, .insolvenzgericht => .besteht
    | _, _ => .ausgeschlossen)

/-- Das Auto verkauft der Gerichtsvollzieher; ob es auch der Schuldner mit Zustimmung darf, ist nicht geklärt. Das passt zu `darf`. -/
theorem io_privat_aufgaben :
    let k := fun e a => [Stelle.schuldner, .insolvenzgericht, .exekutionsgericht, .gerichtsvollzieher].map fun s => (kannVornehmen ⟨2027, 3, 1⟩ e a s).getD .nichtGeregelt
    k true .forderungenPruefen = [.besteht, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen] ∧ k false .forderungenPruefen = [.ausgeschlossen, .besteht, .ausgeschlossen, .ausgeschlossen] ∧ k true .inventar = [.ausgeschlossen, .besteht, .ausgeschlossen, .besteht] ∧
    k true .liegenschaft = [.offen, .besteht, .besteht, .ausgeschlossen] ∧ k false .liegenschaft = [.ausgeschlossen, .besteht, .besteht, .ausgeschlossen] ∧ k true .beweglicheSachen = [.offen, .ausgeschlossen, .ausgeschlossen, .besteht] ∧ k false .beweglicheSachen = [.ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .besteht] ∧
    k true .forderungenEinziehen = [.offen, .ausgeschlossen, .ausgeschlossen, .besteht] ∧ k false .forderungenEinziehen = [.ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .besteht] ∧ k true .sonstige = [.ausgeschlossen, .besteht, .ausgeschlossen, .ausgeschlossen] ∧ kannVornehmen ⟨2021, 6, 30⟩ true .sonstige .insolvenzgericht = none ∧ kannVornehmen ⟨2021, 7, 1⟩ true .sonstige .insolvenzgericht = some .besteht ∧
    ([Aufgabe.liegenschaft, .beweglicheSachen, .forderungenEinziehen].all fun a => kannVornehmen ⟨2027, 3, 1⟩ true a .schuldner = darf ⟨2027, 3, 1⟩ .eigenverwaltung .einzeln .verwertung) = true := by
  decide

/-! ## Vertretung durch die Schuldenberatung (§ 192) -/

/-- Wer für die anerkannte Schuldenberatungsstelle auftritt. -/
inductive Vertreter where
  /-- Ein satzungsgemäß berufenes Organ. -/
  | organ
  /-- Eine Mitarbeiterin oder ein Mitarbeiter. -/
  | bedienstete
  /-- Ein befugter Parteienvertreter, etwa ein Rechtsanwalt. -/
  | parteienvertreter
  /-- Jemand anderer, etwa eine ehrenamtliche Hilfe. -/
  | andere
  deriving DecidableEq, Repr

/-- Wofür. -/
inductive Schritt where
  /-- Antrag auf Eröffnung oder ein Schritt in der ersten Instanz. -/
  | ersteInstanz
  /-- Rekurs an die zweite Instanz. -/
  | rekurs
  /-- Revisionsrekurs an den OGH. `anwaltUnterschrieb`: Ein Rechtsanwalt hat unterschrieben. -/
  | revisionsrekurs (anwaltUnterschrieb : Bool)
  /-- Antwort auf den Revisionsrekurs der Gegenseite. -/
  | revisionsrekursbeantwortung
  deriving DecidableEq, Repr

/-- § 192: Kann die Schuldenberatungsstelle den Schuldner bei diesem Schritt vertreten? `schuldenregulierung`: Es ist ein Schuldenregulierungsverfahren.
    * @key p192/t1/satz1
    * @key p192/t1/satz2
    * @key p192/t1/satz3 -/
def vertreten (schuldenregulierung : Bool) (v : Vertreter) (s : Schritt) : Ausgang :=
  if !schuldenregulierung then .nichtGeregelt else match s, v with
    | .revisionsrekurs false, _ => .ausgeschlossen
    | .ersteInstanz, .andere => .ausgeschlossen
    | .ersteInstanz, _ | _, .organ | _, .parteienvertreter | .revisionsrekursbeantwortung, .bedienstete => .besteht
    | _, _ => .offen

/-- Vertritt die Schuldenberatung, braucht sie einen Anwalt nur für den Revisionsrekurs. Der Schuldner selbst braucht auch dafür keinen (8 Ob 5/22a). -/
theorem io_privat_schuldenberatung :
    let v := vertreten true
    v .bedienstete .ersteInstanz = .besteht ∧ v .organ .ersteInstanz = .besteht ∧ v .parteienvertreter .ersteInstanz = .besteht ∧ v .andere .ersteInstanz = .ausgeschlossen ∧ v .organ .rekurs = .besteht ∧ v .bedienstete .rekurs = .offen ∧ v .andere .rekurs = .offen ∧ v .parteienvertreter .rekurs = .besteht ∧
    v .organ (.revisionsrekurs false) = .ausgeschlossen ∧ v .organ (.revisionsrekurs true) = .besteht ∧ v .bedienstete (.revisionsrekurs true) = .offen ∧ v .bedienstete .revisionsrekursbeantwortung = .besteht ∧ v .andere .revisionsrekursbeantwortung = .offen ∧ vertreten false .bedienstete .ersteInstanz = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.PrivatinsolvenzEigenverwaltung
