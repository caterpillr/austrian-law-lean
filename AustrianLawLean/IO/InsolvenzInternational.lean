import AustrianLawLean.IO.Bekanntmachung
import AustrianLawLean.IO.Glaeubigerausschuss
import AustrianLawLean.IO.Insolvenzgericht
import AustrianLawLean.IO.Sanierung
import AustrianLawLean.IO.Verteilung

/-!
# Insolvenz mit Bezug zum Ausland (§§ 217 bis 220i IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 217 (`NOR40194023`), § 218 (`NOR40194024`), § 219 (`NOR40194025`), § 220 (`NOR40194026`), § 220a (`NOR40194028`), § 220b (`NOR40194029`), § 220c (`NOR40194030`), § 220d (`NOR40194031`), § 220e (`NOR40194032`), § 220f (`NOR40194033`), § 220g (`NOR40194034`), § 220h (`NOR40194035`), § 220i (`NOR40194036`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: örtliche Zuständigkeit (§ 63) in `IO.Insolvenzgericht`, Angaben im Edikt (§ 74) in `IO.Bekanntmachung`, Erinnerungen gegen einen Verteilungsentwurf (§ 130) in `IO.Verteilung`, Genehmigung durch den Gläubigerausschuss oder das Gericht (§ 90) in `IO.Glaeubigerausschuss`, Mehrheiten beim Sanierungsplan (§§ 147, 148) in `IO.Sanierung`, Gründe für die Versagung (§§ 153, 154) in `IO.SanierungsplanBestaetigung`.

Diese Paragraphen ergänzen die europäische Insolvenzverordnung (EuInsVO, Verordnung (EU) 2015/848). Ein **Hauptverfahren** erfasst das Vermögen in allen Mitgliedstaaten außer Dänemark. Gibt es in einem anderen Staat eine Niederlassung, ist dort daneben ein **Sekundärverfahren** möglich, nur für das Vermögen in diesem Staat. Ohne Hauptverfahren heißt es **Partikularverfahren**.

* **§ 217:** Völkerrecht und EU-Recht gehen vor.
* **§ 218:** Ausländische Verfahren macht auf Antrag „das Handelsgericht Wien“ in der Insolvenzdatei bekannt.
* **§ 219:** Für Sicherungsmaßnahmen und Zwangsmittel ist das Gericht nach § 63 zuständig. Gibt es im Inland nichts, woran man anknüpfen kann, ist es „das Handelsgericht Wien“.
* **§ 220:** Das Gericht spricht aus, ob es „ein Haupt-, Partikular- oder Sekundärinsolvenzverfahren“ ist, auch wenn sich der Bezug zum Ausland erst später herausstellt.
* **§ 220a:** Der ausländische Verwalter kann die Bekanntmachung und die Eintragung im Grundbuch und Firmenbuch beantragen. Verletzt er seine Pflichten dazu, haftet er.
* **§ 220b:** Will ein österreichischer Verwalter ein Sekundärverfahren im Ausland vermeiden, kann er den Gläubigern dort zusichern, dass sie so viel bekommen wie in einem solchen Verfahren. Dagegen gibt es „binnen 14 Tagen“ Erinnerungen.
* **§§ 220c bis 220g:** Kommt so eine Zusicherung aus dem Ausland, stimmen die lokalen Gläubiger in Österreich vor Gericht darüber ab, mit den Mehrheiten wie beim Sanierungsplan. Das Gericht muss die Annahme bestätigen.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO: § 220 1, sonst je 0; VwGH und VfGH je 0. Der eine Rechtssatz (RS0132966) betrifft den Prüfungsprozess. Dazu Suche in den Entscheidungstexten; zur Zusicherung gibt es dort nichts. Im Volltext gelesen: 8 Ob 12/06g, OLG Wien 6 R 30/25p, 6 R 293/25i.

* **OGH 8 Ob 12/06g** (zur KO und zur alten EuInsVO, 2006): Das Gericht hat »klar auszusprechen, ob es sich um ein Haupt- oder ein Partikularverfahren handelt«. Ein Antrag auf Eröffnung umfasst auch das Sekundär- und das Partikularverfahren.
* **OGH RS0121443** (zur alten EuInsVO, zuletzt 2023): Ohne Niederlassung gibt es kein Partikular- und kein Sekundärverfahren; Vermögen allein »reicht nicht aus«.
* **OLG Wien 6 R 30/25p** (2025): Ein Partikularverfahren ist die Ausnahme. Es geht etwa, wenn es ein Gläubiger beantragt, dessen Forderung aus der Niederlassung stammt. Lokaler Gläubiger ist man wegen der Forderung, nicht wegen des Wohnorts; auch das Finanzamt kann es sein.
* **OLG Wien 6 R 293/25i** (2026): Welches Gericht in Österreich örtlich zuständig ist, sagen die §§ 63 ff, nicht die Verordnung.

**Materialien** (Auslegungshilfe): ErläutRV 1588 BlgNR XXV. GP: Wer eine Forderung nicht rechtzeitig anmeldet, hat bei der Abstimmung ‚kein Stimmrecht‘. Nötig sind ‚Kopf- und Kapitalmehrheit nach § 147‘. Der Insolvenz-Entgelt-Fonds stimmt nur mit, wenn er selbst Insolvenzgläubiger ist. Das Gericht prüft vor der Bestätigung die Versagungsgründe des Sanierungsplans.

## Befunde

* **Eine Ferienwohnung in Österreich genügt nicht** (`io_international_art`): Ohne Büro oder Betrieb gibt es hier kein eigenes Verfahren, das Hauptverfahren im Ausland erfasst sie.
* **Für Sicherungsmaßnahmen gibt es immer ein Gericht** (`sicherung_immer_ein_gericht`): Notfalls ist es das Handelsgericht Wien. Für die Abstimmung gilt das nicht.
* **Schweigen des Verwalters** (`io_zusicherung_pruefung`): Es gilt als Anerkennung. Prüft ein besonderer Verwalter, fehlt diese Regel, und Bedenken, die niemand zerstreut, führen zur Bestreitung.

## Auslegung

* **Welche Art von Verfahren,** ergibt sich aus Art 3 EuInsVO. Liegt der Mittelpunkt der Interessen außerhalb der EU oder in Dänemark, gilt die Verordnung nicht und § 220 verlangt keinen Ausspruch.
* **Ohne Bezug zum Ausland** verlangt § 220 im Modell keinen Ausspruch. Abs 1 gilt nur „Im Anwendungsbereich der EuInsVO“, und nach den Materialien fällt ein Verfahren auch dann hinein, ‚wenn nachträglich ein grenzüberschreitender Bezug hervorkommt‘, also nicht ohne einen solchen. Man kann Abs 1 auch so lesen, dass das Gericht die Art bei jedem Schuldner mit Mittelpunkt in der EU nennt, weil er den Bezug zum Ausland nicht erwähnt.
* **Abstimmung und Einhaltung einer Zusicherung** gibt es nur, wo ein Sekundärverfahren möglich wäre, also mit einer Niederlassung in Österreich (Art 3 Abs 2 EuInsVO). Ein Unternehmen, das der Schuldner hier betreibt, zählt als solche. Vermögen oder eine Wohnung allein genügen nicht. Welches Gericht es ist, sagt dann § 63.
* **Bestreitung durch den ausländischen Verwalter,** wenn ein besonderer Verwalter prüft: Sie wird angemerkt (§ 220f Abs 5), für die Abstimmung zählt aber, was der besondere Verwalter anerkennt (Abs 6).
* **Nur eine der beiden Mehrheiten:** Nach § 220g Abs 2 wäre abzuweisen, beim Sanierungsplan könnte man noch einmal abstimmen lassen (§ 147 Abs 2). Das Modell antwortet `offen`.
* **Haftung des ausländischen Verwalters:** § 220a Abs 3 nennt kein Verschulden. Ob es nötig ist, lässt das Modell als Eingabe offen.

## Zeitlicher Bereich

* Alles gilt für Insolvenzverfahren, die nach dem 25. Juni 2017 eröffnet wurden (§ 278 Abs 1, `NOR40194075`). Frühere Verfahren sind nicht modelliert.

## Nicht modelliert

* Die EuInsVO selbst, Belohnung der Gläubigerschutzverbände, Kostenvorschuss, Verteilung nach §§ 129 bis 137, Insolvenzen mit Bezug zu Staaten außerhalb der EU (§§ 221 bis 242: `IO.InsolvenzAnwendbaresRecht`, `IO.Auslandsvermoegen`, `IO.InsolvenzAnerkennung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 217 bis 220i IO (Insolvenz mit Auslandsbezug: Bekanntmachung, Gericht, Art des Verfahrens, Zusicherung und Abstimmung der lokalen Gläubiger), OGH 8 Ob 12/06g, RS0121443, OLG Wien 6 R 30/25p | `io_international_edikt`, `io_international_gericht`, `sicherung_immer_ein_gericht`, `io_international_art`, `io_international_eintragung`, `io_international_haftung`, `io_zusicherung_erinnerung`, `io_zusicherung_pruefung`, `io_zusicherung_stimme`, `io_zusicherung_abstimmung`

namespace AustrianLawLean.IO.InsolvenzInternational

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Bekanntmachung (Angabe)
open AustrianLawLean.IO.Eroeffnungsantrag (Rechtsform)
open AustrianLawLean.IO.Insolvenzgericht (Orte)
open AustrianLawLean.IO.Verteilung (Einwender)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Bekanntmachung und Gericht (§§ 218, 219, 220d, 220i) -/

/-- § 218 Abs 2: Was die Bekanntmachung eines ausländischen Verfahrens enthalten soll. Das Gleiche wie bei einem inländischen, ohne Termine und Belehrungen.
    * @key p218/abs2/satz1
    * @key p218/abs2/z1
    * @key p218/abs2/z2
    * @key p218/abs2/z3
    * @key p218/abs2/z4
    * @key p218/abs2/z5
    * @key p218/abs2/z6
    * @key p218/abs2/z7
    * @nicht-modelliert p217/t1: Vorrang von Völkerrecht und EU-Recht. -/
def angaben (schuldner : Rechtsform) (verwalter : Option Bool) : List Angabe :=
  (Bekanntmachung.erforderlich schuldner verwalter).filter (· ∉ [Angabe.glaeubigerversammlung, .aussonderung, .belehrung, .pruefungstagsatzung])

/-- Eine deutsche GmbH mit einem Anwalt als Verwalter, ein Mensch in Eigenverwaltung. -/
theorem io_international_edikt :
    angaben .juristischePerson (some false) = [.datum, .gericht, .verfahrensart, .gesellschaft, .verwalter, .eigenverwaltung, .anmeldungsfrist] ∧ angaben .natuerlichePerson none = [.datum, .gericht, .verfahrensart, .mensch, .eigenverwaltung, .anmeldungsfrist] ∧ angaben .juristischePerson (some true) = [.datum, .gericht, .verfahrensart, .gesellschaft, .verwalter, .vertreterDesVerwalters, .eigenverwaltung, .anmeldungsfrist] := by
  decide

/-- Wofür ein österreichisches Gericht gebraucht wird. -/
inductive Aufgabe where
  /-- Vorläufige Sicherung oder Zwangsmittel für ein ausländisches Verfahren (Art 52, Art 21 Abs 3 EuInsVO). -/
  | sicherung
  /-- Abstimmung über eine Zusicherung (§ 220d). -/
  | abstimmung
  /-- Maßnahmen, damit die Zusicherung eingehalten wird (§ 220i). -/
  | einhaltung
  deriving DecidableEq, Repr

/-- §§ 219, 220d Abs 2, 220i: Welche Sprengel sind zuständig? `hgWien` steht für das Handelsgericht Wien. Leere Liste: Es gibt keines, weil in Österreich kein Sekundärverfahren möglich wäre.
    * @key p219/abs1
    * @key p219/abs2
    * @key p220d/abs2
    * @key p220i/t1 -/
def zustaendig {σ : Type} (hgWien : σ) (o : Orte σ) (a : Aufgabe) : List σ :=
  match Insolvenzgericht.zustaendig o, a with
  | some (_, l), .sicherung => l
  | none, .sicherung => [hgWien]
  | some (_, l), _ => if o.unternehmen.isEmpty && o.niederlassung.isEmpty then [] else l
  | none, _ => []

/-- Niederlassung in Graz: Graz. Gibt es nur ein Grundstück in Linz, kann das Gericht dort sichern, aber abgestimmt wird nicht. Gibt es in Österreich nichts, sichert Wien. Lebt der Schuldner in Linz und hat seine Niederlassung in Graz, ist es nach § 63 Linz. -/
theorem io_international_gericht :
    zustaendig "Wien" ⟨[], [], ["Graz"], ["Linz"]⟩ .sicherung = ["Graz"] ∧ zustaendig "Wien" ⟨[], [], ["Graz"], ["Linz"]⟩ .abstimmung = ["Graz"] ∧ zustaendig "Wien" ⟨[], [], ["Graz"], ["Linz"]⟩ .einhaltung = ["Graz"] ∧ zustaendig "Wien" ⟨[], [], [], []⟩ .sicherung = ["Wien"] ∧ zustaendig "Wien" ⟨[], [], [], []⟩ .abstimmung = [] ∧ zustaendig "Wien" ⟨[], [], [], []⟩ .einhaltung = [] ∧
    zustaendig "Wien" ⟨[], [], [], ["Linz"]⟩ .sicherung = ["Linz"] ∧ zustaendig "Wien" ⟨[], [], [], ["Linz"]⟩ .abstimmung = [] ∧ zustaendig "Wien" ⟨[], [], [], ["Linz"]⟩ .einhaltung = [] ∧ zustaendig "Wien" ⟨[], ["Linz"], [], []⟩ .abstimmung = [] ∧ zustaendig "Wien" ⟨["Wels"], ["Linz"], [], []⟩ .abstimmung = ["Wels"] ∧ zustaendig "Wien" ⟨[], ["Linz"], ["Graz"], []⟩ .abstimmung = ["Linz"] := by
  decide

/-- Für Sicherungsmaßnahmen findet sich immer ein Gericht. -/
theorem sicherung_immer_ein_gericht {σ : Type} (w : σ) (o : Orte σ) : zustaendig w o .sicherung ≠ [] := by
  unfold zustaendig Insolvenzgericht.zustaendig
  split
  · rename_i h _
    split at h
    · simp_all
    · split at h
      · simp_all
      · split at h
        · simp_all
        · split at h <;> simp_all
  all_goals simp_all

/-! ## Art des Verfahrens (§ 220) -/

/-- Wo der Schuldner den Mittelpunkt seiner hauptsächlichen Interessen hat, meist dort, wo er sein Unternehmen führt. -/
inductive Mittelpunkt where
  /-- In Österreich. -/
  | oesterreich
  /-- In einem anderen Mitgliedstaat, für den die EuInsVO gilt. -/
  | andererMitgliedstaat
  /-- In einem anderen Staat, auch in Dänemark. -/
  | sonst
  deriving DecidableEq, Repr

/-- Art des Verfahrens nach der EuInsVO. -/
inductive Verfahrensart where
  /-- Hauptverfahren, für das Vermögen in allen Mitgliedstaaten. -/
  | haupt
  /-- Partikularverfahren, nur für das Vermögen in Österreich, vor einem Hauptverfahren. -/
  | partikular
  /-- Sekundärverfahren, nur für das Vermögen in Österreich, neben einem Hauptverfahren. -/
  | sekundaer
  deriving DecidableEq, Repr

/-- Was das österreichische Gericht dazu sagt. -/
inductive Ausspruch where
  /-- Es spricht diese Art aus. -/
  | art (v : Verfahrensart)
  /-- Nach der EuInsVO ist in Österreich kein Verfahren möglich. -/
  | keinVerfahren
  /-- § 220 verlangt keinen Ausspruch. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 220 mit Art 3 EuInsVO: Was spricht das Gericht aus? Es ist egal, ob der Bezug zum Ausland schon bei der Eröffnung bekannt ist oder erst später. `auslandsbezug`: Es gibt einen; sonst verlangt § 220 keinen Ausspruch (Lesart, siehe Kopf). `niederlassung`: Der Schuldner hat eine in Österreich. `hauptverfahren`: In dem anderen Mitgliedstaat läuft schon eines. `vorherMoeglich`: Ein Verfahren vor dem Hauptverfahren ist erlaubt (Art 3 Abs 4), etwa weil es ein Gläubiger der Niederlassung beantragt.
    * @key p220/abs1/satz1
    * @key p220/abs2/satz1
    * @nicht-modelliert p220/abs1/satz2: Bekanntmachung.
    * @nicht-modelliert p220/abs2/satz2: Bekanntmachung. -/
def ausspruch (auslandsbezug : Bool) (m : Mittelpunkt) (niederlassung hauptverfahren vorherMoeglich : Bool) : Ausspruch :=
  if !auslandsbezug then .keiner else match m with
  | .sonst => .keiner
  | .oesterreich => .art .haupt
  | .andererMitgliedstaat =>
    if !niederlassung then .keinVerfahren
    else if hauptverfahren then .art .sekundaer
    else if vorherMoeglich then .art .partikular else .keinVerfahren

/-- Eine slowakische Firma mit Büro in Wien: Läuft in Bratislava schon ein Verfahren, ist das in Wien ein Sekundärverfahren. Hat sie hier nur eine Wohnung, gibt es keines. -/
theorem io_international_art :
    ausspruch true .oesterreich false false false = .art .haupt ∧ ausspruch true .andererMitgliedstaat true true false = .art .sekundaer ∧ ausspruch true .andererMitgliedstaat true false true = .art .partikular ∧ ausspruch true .andererMitgliedstaat true false false = .keinVerfahren ∧ ausspruch true .andererMitgliedstaat false true true = .keinVerfahren ∧ ausspruch true .sonst true false true = .keiner ∧ ausspruch false .oesterreich true false false = .keiner := by
  decide

/-! ## Eintragung und Haftung (§§ 218, 220a) -/

/-- Wohin die Eröffnung im Ausland eingetragen werden soll. -/
inductive Register where
  /-- In die Insolvenzdatei. -/
  | insolvenzdatei
  /-- Ins Grundbuch, Firmenbuch oder ein anderes öffentliches Register. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wer in Österreich einträgt. -/
inductive Stelle where
  /-- Das Handelsgericht Wien. -/
  | handelsgerichtWien
  /-- Das Gericht, das das Register führt. -/
  | registergericht
  deriving DecidableEq, Repr

/-- § 218 Abs 1 und § 220a Abs 1 und 2: Wer trägt das Verfahren aus dem anderen Mitgliedstaat ein? `none`: niemand, weil der Antrag nicht vom Verwalter oder vom Schuldner in Eigenverwaltung kommt.
    * @key p218/abs1
    * @key p220a/abs1/satz1
    * @key p220a/abs2
    * @nicht-modelliert p220a/abs1/satz2: Angabe des Verwalters und der Zuständigkeit. -/
def eintragung (r : Register) (verwalterOderEigenverwaltung : Bool) : Option Stelle :=
  if !verwalterOderEigenverwaltung then none else some (match r with
    | .insolvenzdatei => .handelsgerichtWien
    | .anderes => .registergericht)

/-- Für das Haus in Tirol wendet sich der deutsche Verwalter an das Grundbuchsgericht, für die Insolvenzdatei nach Wien. Ein Gläubiger kann das nicht verlangen. -/
theorem io_international_eintragung : eintragung .insolvenzdatei true = some .handelsgerichtWien ∧ eintragung .anderes true = some .registergericht ∧ eintragung .insolvenzdatei false = none ∧ eintragung .anderes false = none := by
  decide

/-- § 220a Abs 3: Haftet der Verwalter des ausländischen Hauptverfahrens? `verletzt`: Er hat eine nötige Bekanntmachung oder Eintragung unterlassen. `schaden`: Jemand hat dadurch einen Vermögensnachteil. `verschulden`: Ihn trifft daran ein Verschulden.
    * @key p220a/abs3 -/
def haftet (verletzt schaden verschulden : Wertung) : Ausgang :=
  folgeWenn (verletzt.und (schaden.und (if verschulden = .ja then .ja else .offen)))

/-- Ohne Verschulden ist die Haftung nicht geklärt, ohne Schaden gibt es keine. -/
theorem io_international_haftung : haftet .ja .ja .ja = .besteht ∧ haftet .ja .ja .nein = .offen ∧ haftet .ja .nein .ja = .nichtGeregelt ∧ haftet .nein .ja .ja = .nichtGeregelt ∧ haftet .ja .ja .offen = .offen := by
  decide

/-! ## Zusicherung aus Österreich (§ 220b) -/

/-- Die Zusicherung eines österreichischen Verwalters, um ein Sekundärverfahren im Ausland zu vermeiden. -/
structure Zusicherung where
  /-- Entscheidung des Gläubigerausschusses, ob er sie genehmigt; `none`: Es gibt keinen. -/
  ausschuss : Option Bool
  /-- Wenn es keinen Ausschuss gibt: Das Gericht hat sie an seiner Stelle genehmigt (§ 90). -/
  gericht : Bool
  /-- Sie nennt, was der Verwalter seit dem Insolvenzantrag in einen anderen Staat gebracht hat, oder dass es nichts war. -/
  nenntVerbrachtes : Bool
  deriving DecidableEq, Repr

/-- § 220b: Kann jemand an diesem Tag Erinnerungen gegen die bekannt gemachte Zusicherung vorbringen? `none`: Das Gericht darf sie so noch nicht bekannt machen. `verstaendigt`: Tag, an dem ihn das Gericht verständigt hat. Die Frist ist dieselbe wie beim Verteilungsentwurf.
    * @key p220b/abs1/satz1
    * @key p220b/abs2
    * @nicht-modelliert p220b/abs1/satz2: Tagsatzung über die Erinnerungen.
    * @nicht-modelliert p220b/abs1/satz3: Entscheidung wie beim Verteilungsentwurf.
    * @nicht-modelliert p220h/t1: Verteilung des Erlöses. -/
def Zusicherung.erinnern (z : Zusicherung) (e : Einwender) (verstaendigt : Option Datum) (tag : Datum) : Option Ausgang :=
  if Glaeubigerausschuss.ausschussOderGericht z.ausschuss z.gericht && z.nenntVerbrachtes then some (Verteilung.erinnern e verstaendigt tag) else none

/-- Verständigt am 1. Juni 2027: bis 15. Juni. Fehlt die Genehmigung oder die Liste, gibt es noch nichts, wogegen man sich wenden kann. -/
theorem io_zusicherung_erinnerung :
    let z : Zusicherung := ⟨some true, false, true⟩
    z.erinnern .insolvenzglaeubiger (some ⟨2027, 6, 1⟩) ⟨2027, 6, 15⟩ = some .besteht ∧ z.erinnern .insolvenzglaeubiger (some ⟨2027, 6, 1⟩) ⟨2027, 6, 16⟩ = some .ausgeschlossen ∧ ({ z with ausschuss := none }).erinnern .schuldner none ⟨2027, 6, 1⟩ = none ∧ ({ z with ausschuss := none, gericht := true }).erinnern .schuldner none ⟨2027, 6, 1⟩ = some .besteht ∧ ({ z with nenntVerbrachtes := false }).erinnern .schuldner none ⟨2027, 6, 1⟩ = none := by
  decide +kernel

/-! ## Abstimmung in Österreich (§§ 220c bis 220g) -/

/-- Wer mitstimmen will. -/
inductive Wer where
  /-- Ein Gläubiger, dessen Forderung aus der österreichischen Niederlassung stammt. -/
  | derNiederlassung
  /-- Der Insolvenz-Entgelt-Fonds. `glaeubiger`: Er ist selbst Insolvenzgläubiger, etwa weil er offene Löhne gezahlt hat. -/
  | fonds (glaeubiger : Bool)
  /-- Ein anderer Gläubiger. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 220c Abs 2 mit Art 2 Z 11 EuInsVO: Ist er lokaler Gläubiger?
    * @key p220c/abs2 -/
def Wer.lokal : Wer → Bool
  | .derNiederlassung => true
  | .fonds g => g
  | .anderer => false

/-- Wer die Forderung geprüft hat und mit welchem Ergebnis. -/
inductive Pruefung where
  /-- Der ausländische Verwalter erkennt sie an. -/
  | anerkannt
  /-- Er bestreitet sie. -/
  | bestritten
  /-- Er hat sich in der Frist nicht erklärt. -/
  | geschwiegen
  /-- Ein besonderer Verwalter hat geprüft. `bedenken`: Es gibt begründete Bedenken. `zerstreut`: Der ausländische Verwalter konnte sie zerstreuen. -/
  | besonderer (bedenken zerstreut : Wertung)
  deriving DecidableEq, Repr

/-- § 220e Abs 1 und § 220f Abs 4 und 6: Gilt die Forderung als anerkannt?
    * @key p220e/abs1/satz2
    * @key p220e/abs1/satz3
    * @key p220f/abs4
    * @key p220f/abs6/satz1
    * @nicht-modelliert p220e/abs1/satz1: Mitteilung der Anmeldungen an den Verwalter.
    * @nicht-modelliert p220e/abs1/satz4: Äußerung, ob der Gläubiger ein lokaler ist.
    * @nicht-modelliert p220f/abs1/satz1: Das Gericht kann einen besonderen Verwalter bestellen.
    * @nicht-modelliert p220f/abs1/satz2: Kostenvorschuss.
    * @nicht-modelliert p220f/abs1/satz3: Unabhängigkeit des besonderen Verwalters.
    * @nicht-modelliert p220f/abs2: Verzeichnis und Prüfung anhand der Geschäftsbücher.
    * @nicht-modelliert p220f/abs3/satz1: Einsicht und Auskünfte.
    * @nicht-modelliert p220f/abs3/satz2: Mitteilung der Anmeldungen.
    * @nicht-modelliert p220f/abs3/satz3: Erklärung des ausländischen Verwalters.
    * @nicht-modelliert p220f/abs5/satz1: Anmerkung der Bestreitungen.
    * @nicht-modelliert p220f/abs5/satz2: Vorlage des Verzeichnisses. -/
def Pruefung.giltAnerkannt : Pruefung → Wertung
  | .anerkannt | .geschwiegen => .ja
  | .bestritten => .nein
  | .besonderer bedenken zerstreut => bedenken.nicht.oder zerstreut

/-- Schweigt der ausländische Verwalter, ist die Forderung anerkannt. Hat ein besonderer Verwalter Bedenken, muss jemand sie zerstreuen. -/
theorem io_zusicherung_pruefung :
    Pruefung.giltAnerkannt .geschwiegen = .ja ∧ Pruefung.giltAnerkannt .anerkannt = .ja ∧ Pruefung.giltAnerkannt .bestritten = .nein ∧ (Pruefung.besonderer .ja .nein).giltAnerkannt = .nein ∧ (Pruefung.besonderer .ja .ja).giltAnerkannt = .ja ∧ (Pruefung.besonderer .nein .nein).giltAnerkannt = .ja ∧ (Pruefung.besonderer .offen .nein).giltAnerkannt = .offen := by
  decide

/-- Ein Gläubiger bei der Abstimmung über die Zusicherung. -/
structure Stimme where
  /-- Wer er ist. -/
  wer : Wer
  /-- Er hat seine Forderung in der Frist angemeldet, die das Gericht gesetzt hat. -/
  angemeldet : Bool
  /-- Betrag der Forderung in Cent. -/
  forderung : Nat
  /-- Ergebnis der Prüfung. -/
  pruefung : Pruefung
  /-- Ein anderer lokaler Gläubiger bestreitet in der Tagsatzung die Forderung oder dass er ein lokaler Gläubiger ist. -/
  vonAnderemBestritten : Bool
  /-- Mit welchem Betrag ihn das Gericht nach einer Bestreitung mitstimmen lässt, in Cent; `none`: noch nicht entschieden. -/
  gerichtLaesstZu : Option Nat
  /-- Er stimmt für die Zusicherung. -/
  dafuer : Bool
  /-- Er zählt nach § 148 nur, wenn er dagegen ist: Er ist ein naher Angehöriger des Schuldners oder hat dessen Forderung frühestens sechs Monate vor der Eröffnung erworben. Das gilt nicht, wenn die Forderung nach Eintritt der Zahlungsunfähigkeit von jemandem kam, der kein naher Angehöriger ist (§ 148 Satz 2). -/
  naherAngehoeriger : Bool
  deriving DecidableEq, Repr

/-- § 220d Abs 4 und § 220e Abs 2: Mit welchem Betrag stimmt er mit? `none`: noch nicht geklärt.
    * @key p220d/abs4/satz1
    * @key p220e/abs2/satz1
    * @key p220e/abs2/satz2
    * @key p220f/abs6/satz2
    * @nicht-modelliert p220d/abs4/satz2: Inhalt der Anmeldung. -/
def Stimme.betrag (s : Stimme) : Option Nat :=
  if !s.angemeldet || !s.wer.lokal then some 0
  else if s.vonAnderemBestritten then s.gerichtLaesstZu
  else match s.pruefung.giltAnerkannt with
    | .ja => some s.forderung
    | .nein => s.gerichtLaesstZu
    | .offen => none

/-- Ein Lieferant der Wiener Filiale mit 20.000 Euro. -/
def lieferant : Stimme := ⟨.derNiederlassung, true, 2000000, .geschwiegen, false, none, true, false⟩

/-- Wer sich nicht rechtzeitig meldet oder kein lokaler Gläubiger ist, stimmt nicht mit. Wird die Forderung bestritten, entscheidet das Gericht. -/
theorem io_zusicherung_stimme :
    lieferant.betrag = some 2000000 ∧ ({ lieferant with angemeldet := false }).betrag = some 0 ∧ ({ lieferant with wer := .anderer }).betrag = some 0 ∧ ({ lieferant with wer := .fonds true }).betrag = some 2000000 ∧ ({ lieferant with wer := .fonds false }).betrag = some 0 ∧ ({ lieferant with pruefung := .bestritten }).betrag = none ∧ ({ lieferant with pruefung := .bestritten, gerichtLaesstZu := some 500000 }).betrag = some 500000 ∧ ({ lieferant with vonAnderemBestritten := true, gerichtLaesstZu := some 0 }).betrag = some 0 ∧ ({ lieferant with pruefung := .besonderer .offen .nein }).betrag = none := by
  decide

/-- Was das Gericht nach der Abstimmung tut. -/
inductive Entscheidung where
  /-- Es bestätigt die Zusicherung. -/
  | bestaetigt
  /-- Angenommen, aber die Bestätigung wird versagt. -/
  | versagt
  /-- Es weist den Antrag ab, weil die Mehrheit fehlt. -/
  | abgewiesen
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 220c Abs 1 und § 220g: Ergebnis der Abstimmung. `versagungsgrund`: Es gibt einen Grund, aus dem beim Sanierungsplan die Bestätigung zu versagen wäre.
    * @key p220c/abs1
    * @key p220g/abs1
    * @key p220g/abs2/satz1
    * @nicht-modelliert p220d/abs1: Anordnung der Tagsatzung.
    * @nicht-modelliert p220d/abs3/satz1: Beilagen zum Antrag.
    * @nicht-modelliert p220d/abs3/z1: Beilage Zusicherung.
    * @nicht-modelliert p220d/abs3/z2: Beilage Gläubigerliste.
    * @nicht-modelliert p220d/abs5: Belohnung der Gläubigerschutzverbände.
    * @nicht-modelliert p220g/abs2/satz2: Bekanntmachung. -/
def entscheide (l : List Stimme) (versagungsgrund : Wertung) : Entscheidung :=
  if l.any (·.betrag = none) then .offen
  else match Sanierung.abstimmung (l.map fun s => ⟨s.betrag.getD 0, s.betrag.getD 0 ≠ 0, s.dafuer, s.naherAngehoeriger⟩), versagungsgrund with
    | .angenommen, .nein => .bestaetigt
    | .angenommen, .ja => .versagt
    | .abgelehnt, _ => .abgewiesen
    | _, _ => .offen

/-- Nötig ist die Mehrheit der Köpfe und der Beträge. Der große Gläubiger allein kann die Zusicherung nicht durchsetzen, und die Schwester des Schuldners zählt nur mit, wenn sie dagegen ist. -/
theorem io_zusicherung_abstimmung :
    let klein : Stimme := { lieferant with forderung := 300000 }
    let gegen : Stimme := { klein with dafuer := false }
    entscheide [lieferant, klein, gegen] .nein = .bestaetigt ∧ entscheide [lieferant, klein, gegen] .ja = .versagt ∧ entscheide [lieferant, klein, gegen] .offen = .offen ∧ entscheide [klein, gegen, gegen] .nein = .abgewiesen ∧ entscheide [lieferant, gegen, gegen] .nein = .offen ∧
    entscheide [klein, gegen, { klein with naherAngehoeriger := true }] .nein = .abgewiesen ∧ entscheide [klein, gegen, { klein with angemeldet := false }] .nein = .abgewiesen ∧ entscheide [lieferant, klein, { gegen with pruefung := .bestritten }] .nein = .offen := by
  decide

end AustrianLawLean.IO.InsolvenzInternational
