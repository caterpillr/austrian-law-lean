import AustrianLawLean.IO.AuskunftSchuldner
import AustrianLawLean.IO.Kostendeckung
import AustrianLawLean.IO.Masseforderungen
import AustrianLawLean.IO.PrivatinsolvenzEigenverwaltung

/-!
# Privatkonkurs ohne Geld für die Kosten: Unterlagen, Amtsgelder, Vermögensverzeichnis (§§ 183, 183a, 183b, 184, 185 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 183 (`NOR40194007`), § 183a (`NOR40233192`), § 183b (`NOR40233193`), § 184 (`NOR40194008`), § 185 (`NOR40030211`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Kostendeckung und Vorschuss (§§ 71, 71a) in `IO.Kostendeckung`, Gründe für den Entzug der Eigenverwaltung (§ 186) in `IO.PrivatinsolvenzEigenverwaltung`, Rang der Verfahrenskosten (§§ 46, 47) in `IO.Masseforderungen`, Verzeichnis im allgemeinen Verfahren (§ 100a) in `IO.AuskunftSchuldner`, Zulässigkeit des Zahlungsplans (§ 194) in `IO.Schuldenregulierung`, Aufhebung (§ 183 Abs 4 mit § 123a) in `IO.PrivatinsolvenzVerlauf`.

* **§ 183 Abs 1:** Fehlt Geld für die Kosten, wird trotzdem eröffnet, wenn der Schuldner „ein genaues Vermögensverzeichnis“ und „einen zulässigen Zahlungsplan“ vorlegt und bescheinigt, dass er ihn erfüllen wird und „dass seine Einkünfte die Kosten des Verfahrens voraussichtlich decken werden“.
* **§ 183 Abs 2 und 3:** Die Bescheinigungen „müssen in urkundlicher Form erfolgen“. Für Verzeichnis und Plan kann das Gericht „eine Frist“ bewilligen.
* **§ 183a:** Ist die offenkundige Zahlungsunfähigkeit öffentlich bekannt gemacht, scheitert der Antrag eines Gläubigers nicht an den Kosten.
* **§ 183b:** Kostendeckendes Vermögen ist im Schuldenregulierungsverfahren nur nötig, „wenn die Voraussetzungen zur Entziehung der Eigenverwaltung vorliegen“.
* **§ 184:** Kosten eines nach § 183 eröffneten Verfahrens zahlt vorläufig der Bund. Der Schuldner muss sie zurückzahlen, „soweit und sobald er ohne Beeinträchtigung des notwendigen Unterhalts dazu imstande ist“; drei Jahre „nach Beendigung oder Einstellung des Abschöpfungsverfahrens“ kann das Gericht es ihm nicht mehr auferlegen.
* **§ 185:** Das Verzeichnis nennt jedes Vermögensstück und jede Schuld, das Einkommen der „letzten drei Monaten“ und Verfügungen zugunsten naher Angehöriger „innerhalb der letzten zehn Jahre vor Stellung des Antrages“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 183 3/20, § 183a 0/0, § 183b 1/0, § 184 2/0, § 185 0/1; VwGH und VfGH je 0. Dazu Suche in den Entscheidungstexten. Die Konkursordnung (KO) hieß bis 30. Juni 2010 so; Rechtssätze dazu sind gekennzeichnet. Im Volltext gelesen: 8 Ob 147/03f, 8 Ob 63/19a, 8 Ob 84/23w, 8 Ob 25/11a, LG für ZRS Graz 4 R 237/23m, OLG Wien 6 R 79/25v, OLG Linz 2 R 22/25f.

* **OGH 8 Ob 63/19a, RS0132930** (2019): Die Kosten müssen durch die Einkünfte »voraussichtlich« gedeckt sein, gesichert sein muss das nicht. §§ 183 und 184 sind mit §§ 213 und 216 »ein in sich geschlossenes Regelungssystem«: Wer die Kosten später nicht zurückzahlt, verliert deshalb nicht die Restschuldbefreiung.
* **OGH RS0117424** (8 Ob 246/02p, zur KO): Reicht das Vermögen oder erlegt jemand einen Vorschuss, wird eröffnet »ohne Rücksicht darauf«, ob § 183 erfüllt ist.
* **OGH RS0119707** (8 Ob 5/05a, zur KO): Fehlt etwas, muss das Gericht erst eine Verbesserung auftragen, außer der Antrag ist »offenbar missbräuchlich«. Danach geht es nur noch mit einem Vorschuss.
* **OGH RS0117184** (8 Ob 70/02f, zur KO): Auch wenn ein Gläubiger den Antrag stellt, muss der Schuldner vor der Abweisung Gelegenheit zu einem Antrag nach § 183 bekommen. Es genügen auch künftige Einkünfte.
* **OGH 8 Ob 147/03f** (zur KO, 2004): Dafür braucht es »eine aus konkreten Sachverhaltselementen ableitbare Erwartung«.
* **LG für ZRS Graz 4 R 237/23m** (2024, RGZ0000099): § 183b gilt auch ohne Bekanntmachung der offenkundigen Zahlungsunfähigkeit. Seit 1. Juli 2021 muss bei Verbrauchern kein kostendeckendes Vermögen mehr da sein, außer die Eigenverwaltung ist zu entziehen und ein Verwalter zu bestellen.
* **OLG Wien 6 R 79/25v** (2025): § 184 erfasst nur »zwei ganz bestimmte« Fälle. Wird die Eröffnung im Rechtsmittelweg aufgehoben, zahlt der Bund die Verwalterin nicht.
* **OLG Linz 2 R 22/25f** (2025): § 183 gilt auch beim Antrag eines Gläubigers und auch vor dem Landesgericht, aber der Schuldner muss selbst tätig werden. § 183a gilt nur im Schuldenregulierungsverfahren.

**Materialien** (Auslegungshilfe): ErläutRV 770 BlgNR XXVII. GP zu § 183b: Bei Eigenverwaltung fallen keine Anlaufkosten an, darum stelle sich die Frage nach dem kostendeckenden Vermögen nicht. ErläutRV 1218 BlgNR XVIII. GP zu § 184: Zu den Kosten zählen Verlautbarungen und die ‚Belohnung und Entlohnung für die Konkursorgane‘.

## Befunde

* **Ein genaues Verzeichnis ersetzt meist den ganzen Rest** (`io_privat_kosten_egal`, `io_privat_eroeffnen`): Sind die Verhältnisse überschaubar und droht kein Nachteil, braucht es für die Eröffnung weder Zahlungsplan noch Kostendeckung.
* **Ohne genaues Verzeichnis bleibt nur der Vorschuss** (`io_privat_ohne_verzeichnis`): Es fehlt dann zugleich für § 183b und für § 183.
* **Der Bund streckt vor, er schenkt nicht** (`io_privat_amtsgelder`, `io_privat_nachzahlung`).

## Auslegung

* **Was „nicht mehr auferlegt werden“ kann:** Es zählt der Tag des Beschlusses. Ob die drei Jahre rücken, wenn sie an einem freien Tag enden, ist nicht entschieden; bis zum nächsten Werktag antwortet das Modell `offen`.
* **Ohne Abschöpfungsverfahren:** § 184 Abs 3 nennt dann kein Ende. Das Modell setzt keines ein.
* **Verfahren, das nur nach § 183b oder § 183a eröffnet wurde:** § 184 Abs 1 nennt es nicht. Stellt das Gericht später fest, dass § 183 erfüllt ist, zahlt der Bund (Satz 2).
* **Genaues Verzeichnis:** Das Modell verlangt alle Angaben des § 185 Abs 1 und 2. Belege (Abs 3) gehören nur dazu, „soweit zumutbar“; fehlen sie, ist das Verzeichnis deshalb nicht ungenau.
* **Angehörige:** Gemeint sind nur nahe Angehörige nach § 32 Abs 1; anders als nach § 100a sind Angestellte und Mitgesellschafter nicht zu kennzeichnen. Der zehn Jahre zurückliegende Tag zählt mit.

## Zeitlicher Bereich

* §§ 183a und 183b gelten für Verfahren, die nach dem 30. Juni 2021 eröffnet wurden (§ 282 Abs 2, `NOR40233199`). Davor brauchte es immer kostendeckendes Vermögen oder § 183.
* § 183 verlangt seit 1. November 2017 keinen gescheiterten außergerichtlichen Ausgleich mehr; § 184 gilt seit demselben Tag, § 185 seit 1. Juli 2002.

## Nicht modelliert

* Höhe der Kosten, Verfahren zur Verbesserung im Einzelnen, Einbringung durch den Bund, Strafbarkeit falscher Angaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 183, 183a, 183b, 184, 185 IO (Privatkonkurs ohne kostendeckendes Vermögen, Amtsgelder, Nachzahlung, Vermögensverzeichnis), OGH RS0132930, RS0119707, LG für ZRS Graz RGZ0000099 | `io_privat_verzeichnis`, `io_privat_angehoerige`, `io_privat_unterlagen`, `io_privat_kosten_egal`, `io_privat_eroeffnen`, `io_privat_ohne_verzeichnis`, `io_privat_amtsgelder`, `io_privat_nachzahlung`

namespace AustrianLawLean.IO.PrivatinsolvenzKosten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.AuskunftSchuldner (Posten Angabe angaben)
open AustrianLawLean.IO.Kostendeckung (Privatkonkurs Vorschuss Schritt naechsterSchritt)
open AustrianLawLean.IO.PrivatinsolvenzEigenverwaltung (Lage)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Das Vermögensverzeichnis (§ 185) -/

/-- Ein Eintrag im Verzeichnis. -/
structure Eintrag where
  /-- Vermögensstück, Forderung oder Schuld. -/
  posten : Posten
  /-- Er ist streitig. -/
  streitig : Bool
  /-- Der andere Teil ist naher Angehöriger nach § 32 Abs 1. -/
  angehoeriger : Bool
  /-- Was dazu im Verzeichnis steht. -/
  vorhanden : List Angabe
  deriving DecidableEq, Repr

/-- § 185 Abs 1: Was fehlt bei diesem Eintrag? Verlangt ist dasselbe wie nach § 100a Abs 1.
    * @key p185/abs1/satz1
    * @key p185/abs1/z1
    * @key p185/abs1/z2
    * @key p185/abs1/z3 -/
def Eintrag.fehlt (e : Eintrag) : List Angabe := (angaben e.posten e.streitig e.angehoeriger).filter fun a => !e.vorhanden.contains a

/-- Was zum Einkommen anzugeben ist. -/
structure Einkommen where
  /-- Höhe in den letzten drei Monaten samt Sonderzahlungen. -/
  dreiMonate : Bool
  /-- Abzüge nach § 291 Abs 1 EO. -/
  abzuege : Bool
  /-- Unterhaltspflichten. -/
  unterhalt : Bool
  /-- Umstände für Zusammenrechnung, Erhöhung und Herabsetzung des Freibetrags. -/
  freibetrag : Bool
  deriving DecidableEq, Repr

/-- Ein Vermögensverzeichnis. -/
structure Verzeichnis where
  /-- Die Einträge. -/
  eintraege : List Eintrag
  /-- Angaben zum Einkommen; `none`, wenn der Schuldner keines hat und das angibt. -/
  einkommen : Option Einkommen
  /-- Er sagt, ob es in den letzten zehn Jahren eine Vermögensauseinandersetzung mit nahen Angehörigen oder Verfügungen zu ihren Gunsten gab, und welche. -/
  angehoerigeErklaert : Bool
  deriving DecidableEq, Repr

/-- § 185 Abs 1 und 2: Ist das Verzeichnis genau? Ein leeres Verzeichnis ist es nicht: Wer insolvent ist, hat wenigstens Schulden.
    * @key p185/abs1
    * @key p185/abs2/satz1
    * @nicht-modelliert p185/abs3: Belege, soweit zumutbar; siehe Kopf. -/
def Verzeichnis.genau (v : Verzeichnis) : Bool :=
  !v.eintraege.isEmpty && v.eintraege.all (·.fehlt.isEmpty) && v.angehoerigeErklaert && v.einkommen.all fun e => e.dreiMonate && e.abzuege && e.unterhalt && e.freibetrag

/-- Ein Bankkredit, vollständig beschrieben. -/
def kredit : Eintrag := ⟨.verbindlichkeit false, false, false, [.betrag, .person, .anschrift, .grund, .faelligkeit, .sicherheiten]⟩

/-- Fehlt nur eine Angabe, ist es nicht genau. Schulden bei der Schwester sind als solche zu kennzeichnen. -/
theorem io_privat_verzeichnis :
    let e : Einkommen := ⟨true, true, true, true⟩
    let v : Verzeichnis := ⟨[kredit], some e, true⟩
    v.genau = true ∧ { v with einkommen := none }.genau = true ∧ { v with eintraege := [] }.genau = false ∧ { v with angehoerigeErklaert := false }.genau = false ∧ { v with einkommen := some { e with dreiMonate := false } }.genau = false ∧ { v with einkommen := some { e with abzuege := false } }.genau = false ∧ { v with einkommen := some { e with unterhalt := false } }.genau = false ∧ { v with einkommen := some { e with freibetrag := false } }.genau = false ∧
    { v with eintraege := [kredit, { kredit with vorhanden := [.betrag, .person] }] }.genau = false ∧ { kredit with vorhanden := [.betrag, .person] }.fehlt = [.anschrift, .grund, .faelligkeit, .sicherheiten] ∧ { kredit with angehoeriger := true }.fehlt = [.naheverhaeltnis] ∧ { kredit with streitig := true }.fehlt = [.streit] := by
  decide

/-- § 185 Abs 2: Muss diese Verfügung zugunsten naher Angehöriger oder diese Auseinandersetzung mit ihnen im Verzeichnis stehen? `ausgenommen`: eine unentgeltliche Verfügung, die nach § 29 Z 1 nicht anfechtbar ist.
    * @key p185/abs2/satz2 -/
def angehoerigeAnzugeben (antrag verfuegung : Datum) (angehoerige ausgenommen : Bool) : Ausgang :=
  if angehoerige && !ausgenommen && Datum.le (monateZurueck antrag 120) verfuegung && Datum.le verfuegung antrag then .besteht else .nichtGeregelt

/-- Zehn Jahre, nicht zwei wie im allgemeinen Verfahren. Antrag am 1. März 2027. -/
theorem io_privat_angehoerige :
    let a := angehoerigeAnzugeben ⟨2027, 3, 1⟩
    a ⟨2017, 3, 1⟩ true false = .besteht ∧ a ⟨2017, 2, 28⟩ true false = .nichtGeregelt ∧ a ⟨2027, 3, 1⟩ true false = .besteht ∧ a ⟨2027, 3, 2⟩ true false = .nichtGeregelt ∧ a ⟨2020, 5, 1⟩ false false = .nichtGeregelt ∧ a ⟨2020, 5, 1⟩ true true = .nichtGeregelt ∧ AuskunftSchuldner.verfuegungAnzugeben ⟨2027, 3, 20⟩ ⟨2027, 3, 1⟩ ⟨2020, 5, 1⟩ true false = some .nichtGeregelt := by
  decide

/-! ## Die Unterlagen (§ 183) -/

/-- Womit der Schuldner etwas bescheinigt. -/
inductive Bescheinigung where
  /-- Gar nicht oder nur mündlich. -/
  | keine
  /-- Mit Urkunden, etwa Lohnzetteln. `macht`: Sie machen es wahrscheinlich. -/
  | urkunden (macht : Wertung)
  deriving DecidableEq, Repr

/-- § 183 Abs 2: Genügt sie?
    * @key p183/abs2 -/
def Bescheinigung.genuegt : Bescheinigung → Wertung
  | .keine => .nein
  | .urkunden w => w

/-- Was der Schuldner vorlegt. -/
structure Unterlagen where
  /-- Das Vermögensverzeichnis. -/
  verzeichnis : Verzeichnis
  /-- Er hat es eigenhändig unterschrieben. -/
  unterschrieben : Bool
  /-- Er ist bereit, vor Gericht zu unterfertigen, dass es vollständig ist und er nichts verschwiegen hat. -/
  bereit : Bool
  /-- Er legt einen zulässigen Zahlungsplan vor (§ 194). -/
  planZulaessig : Wertung
  /-- Er beantragt dessen Annahme. -/
  annahmeBeantragt : Bool
  /-- Dass er ihn erfüllen wird. -/
  erfuellung : Bescheinigung
  /-- Dass seine Einkünfte die Kosten voraussichtlich decken. -/
  einkuenfte : Bescheinigung
  deriving DecidableEq, Repr

/-- Hat das Gericht schon Gelegenheit gegeben, Fehlendes nachzubringen? -/
inductive Verbesserung where
  /-- Noch nicht. -/
  | ausstaendig
  /-- Ja, oder der Antrag ist offenbar missbräuchlich. -/
  | erledigt
  deriving DecidableEq, Repr

/-- § 183 Abs 3 mit RS0119707: Solange der Schuldner noch nachbessern kann, steht ein Nein nicht fest.
    * @key p183/abs3 -/
def Verbesserung.vorbehalt : Verbesserung → Wertung → Wertung
  | .ausstaendig, .nein => .offen
  | _, w => w

/-- § 183b: Kommt es auf die Kosten gar nicht an? `schuldenregulierung`: Der Schuldner betreibt kein Unternehmen.
    * @key p183b/t1 -/
def kostenEgal (eroeffnung : Datum) (schuldenregulierung : Bool) (l : Lage) : Wertung :=
  (Wertung.ofBool (schuldenregulierung && Datum.le ⟨2021, 7, 1⟩ eroeffnung)).und l.entziehungsgrund.nicht

/-- Überschaubar, nichts zu befürchten, Verzeichnis genau: Die Kosten spielen keine Rolle. Für Unternehmer und vor dem 1. Juli 2021 gilt das nicht. -/
theorem io_privat_kosten_egal :
    let gut : Lage := ⟨.nein, .nein, .nein⟩
    kostenEgal ⟨2027, 3, 1⟩ true gut = .ja ∧ kostenEgal ⟨2027, 3, 1⟩ true { gut with verzeichnisFehlt := .ja } = .nein ∧ kostenEgal ⟨2027, 3, 1⟩ true { gut with nachteile := .offen } = .offen ∧ kostenEgal ⟨2027, 3, 1⟩ false gut = .nein ∧ kostenEgal ⟨2021, 6, 30⟩ true gut = .nein ∧ kostenEgal ⟨2021, 7, 1⟩ true gut = .ja := by
  decide

/-- §§ 183, 183a, 183b: Die Lage des Schuldners für `IO.Kostendeckung.naechsterSchritt`. `unueberschaubar`, `nachteile`: Gründe für den Entzug der Eigenverwaltung nach § 186 Abs 2 Z 1 und 2; Z 3 folgt aus dem Verzeichnis. `glaeubigerNachBekanntmachung`: Ein Gläubiger beantragt das Verfahren nach der Bekanntmachung der offenkundigen Zahlungsunfähigkeit.
    * @key p183/abs1
    * @key p183/abs1/z1
    * @key p183/abs1/z2
    * @key p183/abs1/z3
    * @key p183a/t1
    * @nicht-modelliert p183/abs4: Aufhebung, siehe `IO.PrivatinsolvenzVerlauf`. -/
def lage (eroeffnung : Datum) (schuldenregulierung glaeubigerNachBekanntmachung : Bool) (unueberschaubar nachteile : Wertung) (u : Unterlagen) (v : Verbesserung) : Privatkonkurs :=
  { verzeichnis := v.vorbehalt (Wertung.ofBool (u.verzeichnis.genau && u.unterschrieben && u.bereit))
    zahlungsplan := v.vorbehalt ((Wertung.ofBool u.annahmeBeantragt).und (u.planZulaessig.und u.erfuellung.genuegt))
    einkuenfte := v.vorbehalt u.einkuenfte.genuegt
    offenkundigBekannt := schuldenregulierung && glaeubigerNachBekanntmachung && Datum.le ⟨2021, 7, 1⟩ eroeffnung
    kostenEgal := kostenEgal eroeffnung schuldenregulierung ⟨unueberschaubar, nachteile, (v.vorbehalt (Wertung.ofBool u.verzeichnis.genau)).nicht⟩ }

/-- Alles da. -/
def vollstaendig : Unterlagen := ⟨⟨[kredit], some ⟨true, true, true, true⟩, true⟩, true, true, .ja, true, .urkunden .ja, .urkunden .ja⟩

/-- Hier sind die Verhältnisse nicht überschaubar, § 183b hilft nicht. Dann zählt jede einzelne Unterlage; solange nachgebessert werden kann, wird nicht abgewiesen. -/
theorem io_privat_unterlagen :
    let n := fun u v => naechsterSchritt false (.mensch (lage ⟨2027, 3, 1⟩ true false .ja .nein u v)) .versaeumt
    let u := vollstaendig
    n u .erledigt = .eroeffnen ∧ n { u with unterschrieben := false } .erledigt = .abweisen ∧ n { u with bereit := false } .erledigt = .abweisen ∧ n { u with verzeichnis := { u.verzeichnis with eintraege := [] } } .erledigt = .abweisen ∧ n { u with planZulaessig := .nein } .erledigt = .abweisen ∧ n { u with annahmeBeantragt := false } .erledigt = .abweisen ∧ n { u with erfuellung := .keine } .erledigt = .abweisen ∧ n { u with einkuenfte := .keine } .erledigt = .abweisen ∧ n { u with einkuenfte := .urkunden .offen } .erledigt = .ausnahmeKlaeren ∧
    n { u with einkuenfte := .keine } .ausstaendig = .ausnahmeKlaeren ∧ n { u with unterschrieben := false } .ausstaendig = .ausnahmeKlaeren ∧ n { u with annahmeBeantragt := false } .ausstaendig = .ausnahmeKlaeren := by
  decide

/-- Ohne Zahlungsplan und ohne Einkommen: Wer selbst verwalten kann, bekommt das Verfahren trotzdem. Ein Unternehmer beim Landesgericht nicht. Ein Vorschuss hilft immer. Nach der Bekanntmachung der offenkundigen Zahlungsunfähigkeit genügt seit 1. Juli 2021 der Antrag eines Gläubigers. -/
theorem io_privat_eroeffnen :
    let u := { vollstaendig with annahmeBeantragt := false, einkuenfte := .keine }
    let n := fun e sr g w v => naechsterSchritt false (.mensch (lage e sr g w .nein u .erledigt)) v
    n ⟨2027, 3, 1⟩ true false .nein .versaeumt = .eroeffnen ∧ n ⟨2027, 3, 1⟩ false false .nein .versaeumt = .abweisen ∧ n ⟨2027, 3, 1⟩ true false .ja .versaeumt = .abweisen ∧ n ⟨2027, 3, 1⟩ true false .ja .nichtAngeordnet = .vorschussAnordnen ∧ n ⟨2027, 3, 1⟩ false false .nein .rechtzeitigErlegt = .eroeffnen ∧
    n ⟨2027, 3, 1⟩ true true .ja .versaeumt = .eroeffnen ∧ n ⟨2027, 3, 1⟩ false true .ja .versaeumt = .abweisen ∧ n ⟨2021, 6, 30⟩ true true .ja .versaeumt = .abweisen ∧ n ⟨2021, 7, 1⟩ true true .ja .versaeumt = .eroeffnen ∧ n ⟨2021, 6, 30⟩ true false .nein .versaeumt = .abweisen := by
  decide

/-- Bleibt das Verzeichnis trotz Verbesserung ungenau, wird auf eigenen Antrag nie ohne Vorschuss eröffnet, gleich was sonst vorliegt. -/
theorem io_privat_ohne_verzeichnis (e : Datum) (sr : Bool) (a b : Wertung) (u : Unterlagen) (h : u.verzeichnis.genau = false) :
    naechsterSchritt false (.mensch (lage e sr false a b u .erledigt)) .versaeumt = .abweisen := by
  cases sr <;> cases hd : Datum.le ⟨2021, 7, 1⟩ e <;> cases a <;> cases b <;>
    simp [naechsterSchritt, Kostendeckung.trotzdemEroeffnen, lage, kostenEgal, Lage.entziehungsgrund, Verbesserung.vorbehalt, h, hd, Wertung.ofBool, Wertung.und, Wertung.oder, Wertung.nicht]

/-! ## Amtsgelder und Nachzahlung (§ 184) -/

/-- Auf welcher Grundlage das Verfahren läuft. -/
inductive Grundlage where
  /-- Es wurde nach § 183 eröffnet. -/
  | nach183
  /-- Es wurde anders eröffnet, und das Gericht hat festgestellt, dass die Voraussetzungen des § 183 vorliegen. -/
  | festgestellt
  /-- Anders, etwa mit Vorschuss oder nach § 183a oder § 183b, ohne eine solche Feststellung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 184 Abs 1: Wie viel zahlt vorläufig der Bund, in Cent? `ausMasse`: was die Masse davon zahlen kann. `faellig`: Die Kosten stehen fest und sind fällig.
    * @key p184/abs1/satz1
    * @key p184/abs1/satz2 -/
def amtsgelderCent (g : Grundlage) (faellig : Bool) (kosten ausMasse : Nat) : Nat := if faellig && g ≠ .andere then kosten - ausMasse else 0

/-- § 184 Abs 2: Was bekommt der Bund später aus der Masse zurück, in Cent? Seine Forderung hat den Rang der Forderung, die er bezahlt hat. `bezahlt`: ihr Rang und was der Bund dafür gezahlt hat. `andere`: die übrigen Masseforderungen.
    * @key p184/abs2/satz1
    * @key p184/abs2/z1
    * @key p184/abs2/s1
    * @key p184/abs2/s1/satz1
    * @key p184/abs2/s1/satz2
    * @nicht-modelliert p184/abs2/z2: Ersatz im Abschöpfungsverfahren, siehe `IO.AbschoepfungTreuhaender`. -/
def ersatzAnBund (masse : Nat) (andere : List (Masseforderungen.Posten × Nat)) (bezahlt : Masseforderungen.Posten × Nat) : Nat :=
  ((Masseforderungen.rangordnung masse (bezahlt :: andere)).head?).getD 0

/-- Kosten 1.500 Euro, in der Masse sind 400 Euro: Den Rest zahlt der Bund. Kommen später 2.000 Euro herein, bekommt er für Verfahrenskosten alles zurück, vor den übrigen Masseforderungen. Hatte er eine Forderung im letzten Rang bezahlt, teilt er mit den anderen dort. -/
theorem io_privat_amtsgelder :
    amtsgelderCent .nach183 true 150000 40000 = 110000 ∧ amtsgelderCent .festgestellt true 150000 40000 = 110000 ∧ amtsgelderCent .andere true 150000 40000 = 0 ∧ amtsgelderCent .nach183 false 150000 40000 = 0 ∧ amtsgelderCent .nach183 true 150000 200000 = 0 ∧
    ersatzAnBund 200000 [(.uebrige, 300000)] (.verfahrenskosten, 110000) = 110000 ∧ ersatzAnBund 50000 [(.uebrige, 300000)] (.verfahrenskosten, 110000) = 50000 ∧ ersatzAnBund 200000 [(.uebrige, 300000)] (.uebrige, 100000) = 50000 := by
  decide

/-- § 184 Abs 3: Kann das Gericht den Schuldner an diesem Tag zur Nachzahlung verpflichten? `ende`: Tag, an dem das Abschöpfungsverfahren beendet oder eingestellt wurde. `imstande`: Er kann es, ohne den notwendigen Unterhalt zu gefährden.
    * @key p184/abs3/satz1
    * @key p184/abs3/satz2 -/
def nachzahlungAuferlegen (ende : Option Datum) (tag : Datum) (imstande : Wertung) : Ausgang :=
  befugnis (imstande.und (match ende with
    | none => .ja
    | some e => inFristVerschiebungOffen (argKalender .offen) (e.plusJahre 3) tag))

/-- Abschöpfungsverfahren beendet am 15. Jänner 2024. Der 15. Jänner 2027 ist ein Freitag. Endete es am 16., fällt das Ende auf Samstag, 16. Jänner; am Montag ist es dann offen. -/
theorem io_privat_nachzahlung :
    let n := nachzahlungAuferlegen (some ⟨2024, 1, 15⟩)
    n ⟨2027, 1, 15⟩ .ja = .besteht ∧ n ⟨2027, 1, 16⟩ .ja = .ausgeschlossen ∧ n ⟨2026, 1, 15⟩ .nein = .ausgeschlossen ∧ n ⟨2026, 1, 15⟩ .offen = .offen ∧ nachzahlungAuferlegen (some ⟨2024, 1, 16⟩) ⟨2027, 1, 18⟩ .ja = .offen ∧ nachzahlungAuferlegen (some ⟨2024, 1, 16⟩) ⟨2027, 1, 19⟩ .ja = .ausgeschlossen ∧ nachzahlungAuferlegen none ⟨2035, 1, 1⟩ .ja = .besteht := by
  decide +kernel

end AustrianLawLean.IO.PrivatinsolvenzKosten
