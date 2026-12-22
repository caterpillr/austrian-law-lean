import AustrianLawLean.LiegTeilG.Abschreibungsverfahren
import AustrianLawLean.LiegTeilG.Uebergangsrecht

/-!
# Liegenschaftsteilungsgesetz: Straßen-, Weg-, Eisenbahn- und Wasserbauanlagen (§§ 15, 16, 18, 19, 21, 22)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Liegenschaftsteilungsgesetz (Gesetzesnummer `10001787`): § 15 (`NOR40099959`), § 16 (`NOR40155670`), § 18 (`NOR40138414`),
§ 19 (`NOR40099962`), § 22 (`NOR40099964`). § 21 (`NOR12023826`) gilt in der Fassung von 1930.

Die Sonderbestimmungen erlauben, die durch eine Anlage verursachten Änderungen mit weniger Förmlichkeit in das Grundbuch zu übernehmen: ohne Zustimmung der Eigentümer und Buchberechtigten, mit Rechtsschutz durch
Einspruch (§ 20, `Einspruchsverfahren`). Die Wertgrenze der alten Fassung (§§ 17, 18 bis 2008) ist mitmodelliert.

Zitate:
* **§ 15 Satz 1:** „Die folgenden Bestimmungen sind anzuwenden:“
* **§ 15 Z 1:** „auf Grundstücke, die zur Herstellung, Umlegung oder Erweiterung und Erhaltung einer Straßen-, Weg- oder Eisenbahnanlage oder einer Anlage zur Leitung, Benützung, Reinhaltung oder Abwehr eines Gewässers oder zur Abwehr von Lawinen und dergleichen (zum Beispiel Bewässerungs-, Entwässerungs-, Kanalisations-, Wasserleitungsanlage, Schutz- oder Regulierungsbau, Wildbachverbauung) einschließlich der hiezu erforderlichen besonderen Werkanlagen (zum Beispiel Trieb- und Stauwerke), verwendet worden sind;“
* **§ 15 Z 2:** „auf Grundstücksreste, die durch eine solche Anlage von den Stammgrundstücken abgeschnitten worden sind, und zwar auch bei Übertragung des Eigentumsrechts;“
* **§ 15 Z 3:** „auf aufgelassene Straßenkörper, Wege oder Eisenbahngrundstücke oder das Bett frei gewordener Gewässer.“
* **§ 16 Satz 1:** „Die Vermessungsbehörde kann den Antrag auf lastenfreie Ab- und Zuschreibung der in § 15 angeführten Grundstücke beurkunden; wenn der Antragsteller gegenüber der Vermessungsbehörde erklärt, dass bestimmte Dienstbarkeiten, die auf diesen Grundstücken lasten, aufrecht bleiben sollen, ist der Antrag auf Mitübertragung dieser Dienstbarkeiten zu beurkunden.“
* **§ 16 Satz 2:** „Überdies hat die Vermessungsbehörde in der Beurkundung nach Maßgabe der tatsächlichen Verhältnisse zu bestätigen, dass eine der in § 15 angeführten Anlagen errichtet bzw. aufgelassen wurde.“
* **§ 18 Satz 1:** „Der Beschluss über die Ab- und Zuschreibung ergeht auf Grund dieser Beurkundung, des dem Anmeldungsbogen zugrundeliegenden Planes sowie allfälliger Erhebungen des Gerichts.“
* **§ 18 Satz 2:** „Eines Nachweises der Zustimmung der Eigentümer oder der Buchberechtigten bedarf es nicht.“
* **§ 19 Abs 1:** „Der Beschluss über die bücherliche Durchführung der Veränderungen ist dem Antragsteller, den Eigentümern der betroffenen Grundstücke und den Buchberechtigten nach den für die Zustellung von Klagen geltenden Vorschriften zuzustellen.“
* **§ 19 Abs 2 Satz 1:** „Für Personen, an die der Beschluss nicht zugestellt werden kann, weil sie unbekannten Aufenthaltes sind, hat das Gericht auf Kosten des Antragstellers von Amts wegen Kuratoren zu bestellen.“
* **§ 19 Abs 2 Satz 2:** „Vor Bestellung eines Kurators ist dem Antragsteller Gelegenheit zur Äußerung zu geben.“
* **§ 21:** „Soweit die durch die Anlage verursachten Veränderungen nicht nach den vorstehenden Bestimmungen bücherlich durchgeführt werden können, ist gemäß § 28 vorzugehen.“
* **§ 22 Satz 1:** „Berührt die Anlage die Sprengel mehrerer Bezirksgerichte, so ist jedes für den in seinem Sprengel gelegenen Teil der Anlage zuständig.“
* **§ 22 Satz 2:** „Diese Gerichte haben das Verfahren auch für die von der Anlage berührten, in Eisenbahneinlagen eingetragenen Liegenschaften durchzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz: `"LiegTeilG §15"` 32 Treffer, `§16` 4, `§18` 12, `§21` 2, `§22` null; VwGH zu §§ 15, 16; VfGH: null Rechtssätze). Die für das Modell tragenden:

* **OGH RS0118786** (`ECLI:AT:OGH0002:2004:RS0118786`, 5Ob9/04s): »Ist nur eine der in § 15 ff LiegTeilG normierten Voraussetzungen für die Durchführung des vereinfachten Verfahrens nicht erfüllt, kann die Verbücherung der Rechtsänderungen nur nach den strikten Vorgaben des GBG erfolgen (§§ 21, 28 LiegTeilG).«
* **OGH RS0118785** (`ECLI:AT:OGH0002:2004:RS0118785`, 5Ob9/04s): »Die Bestimmungen der § 15 ff LiegTeilG sind restriktiv auszulegen. Nur so ist die Verfassungskonformität der Regelung - insbesondere im Hinblick auf den Eigentumsschutz - zu wahren.«
* **OGH RS0066248** (`ECLI:AT:OGH0002:1976:RS0066248`, 5Ob20/76; 5Ob101/01s): »Veränderungen nur im rechtlichen, nicht aber im tatsächlichen Bereich genügen nicht zur Anwendung der §§ 15 ff LiegTeilG.«
* **OGH RS0066271** (`ECLI:AT:OGH0002:1992:RS0066271`, 5Ob52/92; 5Ob104/95; 5Ob9/04s): »Ohne Änderung der Eigentumsverhältnisse an den Grundflächen und ohne ihre Verwendung zur Herstellung der Straßenanlage - nur zur Schaffung einer besseren Übersicht durch Zusammenziehung mit anderen im gleichen Eigentum stehenden Grundstücken - ist die Zuschreibung und Abschreibung im vereinfachten Verfahren nicht zulässig (so schon 5 Ob 30/84).«
* **OGH RS0066272** (`ECLI:AT:OGH0002:1995:RS0066272`, 5Ob104/95; 5Ob102/99g; 5Ob101/01s; 1Ob7/01p): »Ohne Zusammenhang mit einem durchgeführten Wegbau findet das vereinfachte Verfahren nach den §§ 15 ff LiegTeilG keine Anwendung. Eine lastenfreie Abschreibung von einer verbücherten Weganlage - zugunsten von Anrainern, aber zu Lasten von Dienstbarkeitsberechtigten - kann in diesem Wege nicht erfolgen.«
* **OGH RS0066245** (`ECLI:AT:OGH0002:1992:RS0066245`, 5Ob52/92): »Es bestehen keine Bedenken, die Verbücherung eines Anmeldungsbogens nur hinsichtlich einzelner Grundbuchskörper durchzuführen, wenn die Voraussetzungen hiefür für andere Grundbuchskörper nicht gegeben sind.«
* **OGH RS0060882** (`ECLI:AT:OGH0002:1975:RS0060882`, 5Ob181/75; 5Ob40/81; 5Ob501/85; 5Ob50/87; 5Ob53/02h): »Das Gericht hat die Übereinstimmung der auf dem Anmeldebogen der Vermessungsbehörde enthaltenen Bestätigung mit den tatsächlichen Verhältnissen nicht zu überprüfen (hier: Wegregulierung).«
* **OGH RS0018221** (`ECLI:AT:OGH0002:1974:RS0018221`, 7Ob238/74; 1Ob13/86; 3Ob2406/96m; 5Ob9/04s; 1Ob243/08d): »Der Eigentumserwerb kraft Verbücherung des Anmeldungsbogens nach §§ 15 ff LiegTeilG ist vom tatsächlichen Eigentum des bücherlichen Vormannes unabhängig.«
* **OGH RS0122486** (`ECLI:AT:OGH0002:2007:RS0122486`, 5Ob128/07w): »Ein von einem Verfahren nach §§ 15 ff LiegTeilG betroffener Grundeigentümer kann nur eigene Rechte geltend machen; für die Wahrnehmung der Rechte Dritter fehlt ihm die materielle Beschwer.«
* **OGH RS0017895** (`ECLI:AT:OGH0002:1982:RS0017895`, 5Ob31/82): »Bei der Verbücherung von Eigentumsänderungen im vereinfachten Verfahren nach §§ 15 ff LiegTeilG ist die Mitübertragung von bücherlichen Rechten bzw Lasten ausgeschlossen. § 3 LiegTeilG ist unanwendbar.«
* **VwGH** (`ECLI:AT:VWGH:2020:RA2019060060.L02`, Ra 2019/06/0060): »Gemäß § 16 LiegTeilG 1929 hat die Vermessungsbehörde in der Beurkundung nach Maßgabe der tatsächlichen Verhältnisse zu bestätigen, dass eine der in § 15 LiegTeilG 1929 angeführten Anlagen errichtet bzw. aufgelassen wurde. Bereits aus dem Wortlaut dieser Bestimmung geht eindeutig hervor, dass nur beurkundet werden soll, was tatsächlich errichtet bzw. aufgelassen wurde und somit in natura vorhanden oder eben nicht mehr existent ist.«
* **VwGH** (`ECLI:AT:VWGH:2009:2008060016.X03`, 2008/06/0016): »Der Verwaltungsgerichtshof teilt die in der Literatur vertretene Ansicht (vgl. Kodek, Grundbuchsrecht, § 15 Rz 2), dass im Hinblick auf den Zweck des Sonderverfahrens gemäß §§ 15 ff LiegTeilG (neben der Verfahrensbeschleunigung auch die Kostenersparnis gemäß § 35 LiegTeilG für den Bauherrn der Anlage) nicht nur der Grundstückseigentümer, sondern auch der Bauherr der Anlage ein Antragsrecht auf Einleitung des Verfahrens gemäß §§ 15 ff LiegTeilG hat. Der Bfin (als Eigentümerin zweier an der verfahrensgegenständlichen Weganlage gelegener angrenzender Grundstücke) kommt hingegen ein Antragsrecht auf Einleitung eines Verfahrens gemäß §§ 15 ff LiegTeilG nicht zu. Es stand der Bfin daher auch kein Recht auf Ausstellung eines Anmeldungsbogens im Sinne des § 16 LiegTeilG zu.«
* **OGH RS0007485** (`ECLI:AT:OGH0002:1974:RS0007485`, 5Ob313/74): »Wertermittlungen nach § 18 Abs 3 LiegTeilG durch den Rechtspfleger sind nichtig.«

Weitere Treffer zu §§ 15 bis 21 betreffen Rechtsmittel (RS0066283, RS0066401, `Grundkataster`), verfassungsrechtliche Bedenken (RS0066251, RS0066253: keine) und die Überprüfungspflicht des Gerichts.

## Spannungen

Keine.

## Befunde

* **Ein nur rechtlicher Wechsel reicht nicht (`nur_rechtliche_aenderung_genuegt_nicht`):** OGH RS0066248, RS0066271.
* **Lawinenschutz zählt erst seit 2009 (`lawinen_seit_2009`).**
* **Die Zustimmung der Eigentümer und Buchberechtigten ist nicht nachzuweisen (`keine_zustimmung_noetig`).**
* **Die alte Wertgrenze (5 200 Euro, davor Schillingbeträge) ist gerechnet (`alte_wertgrenze`).**

## Annahmen

* ‚Allfällige Erhebungen‘ des Gerichts (seit 1. 5. 2012) haben keine Folge im Modell.
* Der Bau im Gange ist weder errichtet noch aufgelassen; offen.

## Nicht modelliert

* Die Zustellung nach den Vorschriften für Klagen und die Kosten des Kurators.
* Die Ermittlung der Werte ohne förmliche Schätzung (§ 17 Abs 2 alt).
* Die Einbücherung aufgelassener Anlagen, die nicht als öffentliches Gut eingetragen waren (§ 18 Abs 2 alt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16, 18, 19, 21, 22 LiegTeilG, OGH RS0118786, RS0118785, RS0066248, RS0017895, VwGH Ra 2019/06/0060, 2008/06/0016 | `nur_rechtliche_aenderung_genuegt_nicht`, `lawinen_seit_2009`, `keine_zustimmung_noetig`, `alte_wertgrenze`, `teile_nach_paragraf_28`

namespace AustrianLawLean.LiegTeilG.Anlagenverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LiegTeilG

/-! ## § 15: Anwendungsbereich -/

/-- Wozu das Grundstück verwendet worden ist. -/
inductive Zweck where
  | strasseWegEisenbahn
  | gewaesseranlage
  | lawinenschutz
  | andererZweck
  deriving DecidableEq, Repr

/-- Was für ein Grundstück vorliegt. -/
inductive Grundstueck where
  /-- Z 1: zur Herstellung, Umlegung, Erweiterung oder Erhaltung verwendet. -/
  | verwendet (z : Zweck)
  /-- Z 2: durch eine solche Anlage abgeschnittener Grundstücksrest. -/
  | rest
  /-- Z 3: aufgelassener Straßenkörper, Weg, Eisenbahngrundstück oder frei gewordenes Gewässerbett. -/
  | aufgelassen
  | sonstiges
  deriving DecidableEq, Repr

/-- § 15 mit OGH RS0066248, RS0118785 (restriktiv): Sind die Sonderbestimmungen anzuwenden? `inNatur`: es gibt eine tatsächliche, nicht bloß rechtliche Änderung. Lawinenschutz zählt seit 2009, davor offen.
    @key 10001787/p15/t1/satz1
    @key 10001787/p15/z1
    @key 10001787/p15/z2
    @key 10001787/p15/z3 -/
def sonderverfahrenAnwendbar (tag : Datum) (g : Grundstueck) (inNatur : Wertung) : Wertung :=
  Wertung.und (match g with
    | .verwendet .lawinenschutz => if Uebergangsrecht.fassungGilt .p15 tag == .vorher then .offen else .ja
    | .verwendet .andererZweck | .sonstiges => .nein
    | _ => .ja) inNatur

/-- **Satz (OGH RS0066248):** Ohne tatsächliche Änderung gibt es das Sonderverfahren nie. -/
theorem nur_rechtliche_aenderung_genuegt_nicht (tag : Datum) (g : Grundstueck) : sonderverfahrenAnwendbar tag g .nein = .nein := by
  have h : ∀ a : Wertung, Wertung.und a .nein = .nein := fun a => by cases a <;> rfl
  exact h _

/-- Die Fälle des § 15 und die Grenze 2009 für den Lawinenschutz. -/
theorem lawinen_seit_2009 :
    sonderverfahrenAnwendbar ⟨2009, 1, 1⟩ (.verwendet .lawinenschutz) .ja = .ja ∧ sonderverfahrenAnwendbar ⟨2008, 12, 31⟩ (.verwendet .lawinenschutz) .ja = .offen ∧
    sonderverfahrenAnwendbar ⟨2026, 1, 1⟩ (.verwendet .strasseWegEisenbahn) .ja = .ja ∧ sonderverfahrenAnwendbar ⟨2026, 1, 1⟩ (.verwendet .gewaesseranlage) .offen = .offen ∧
    sonderverfahrenAnwendbar ⟨2026, 1, 1⟩ (.verwendet .andererZweck) .ja = .nein ∧ sonderverfahrenAnwendbar ⟨2026, 1, 1⟩ .rest .ja = .ja ∧
    sonderverfahrenAnwendbar ⟨2026, 1, 1⟩ .aufgelassen .ja = .ja ∧ sonderverfahrenAnwendbar ⟨2026, 1, 1⟩ .sonstiges .ja = .nein := by decide

/-- Wer den Antrag stellen will. -/
inductive Rolle where
  | bauherr
  | eigentuemer
  | anrainer
  deriving DecidableEq, Repr

/-- VwGH 2008/06/0016: Wer hat ein Antragsrecht auf Einleitung des Verfahrens? Bauherr und Grundeigentümer; der bloße Anrainer nicht. -/
def antragsrecht15 : Rolle → Bool
  | .bauherr | .eigentuemer => true
  | .anrainer => false

/-- Der Anrainer hat kein Antragsrecht. -/
theorem anrainer_ohne_antragsrecht : antragsrecht15 .anrainer = false ∧ antragsrecht15 .bauherr = true ∧ antragsrecht15 .eigentuemer = true := by decide

/-! ## § 16: Beurkundung -/

/-- § 16 Satz 1: Wird die Dienstbarkeit mitübertragen? Seit 2009 genau die, zu der der Antragsteller erklärt, sie solle aufrecht bleiben; sonst lastenfrei. Davor offen.
    @key 10001787/p16/t1/satz1 -/
def dienstbarkeitMituebertragen (tag : Datum) (erklaertAufrecht : Bool) : Wertung :=
  if Uebergangsrecht.fassungGilt .p16 tag == .vorher then .offen else Wertung.ofBool erklaertAufrecht

/-- Der Stand der Anlage in der Natur. -/
inductive Anlagenstand where
  | errichtet
  | aufgelassen
  | imBau
  | geplant
  deriving DecidableEq, Repr

/-- § 16 Satz 2 mit VwGH Ra 2019/06/0060: Darf die Vermessungsbehörde bestätigen, dass die Anlage errichtet bzw. aufgelassen wurde? Nur für Vorhandenes; im Bau offen.
    @key 10001787/p16/t1/satz2 -/
def bestaetigungMoeglich : Anlagenstand → Wertung
  | .errichtet | .aufgelassen => .ja
  | .geplant => .nein
  | .imBau => .offen

/-- Nur erklärte Dienstbarkeiten bleiben; bestätigt wird nur, was da ist. -/
theorem beurkundung16 :
    dienstbarkeitMituebertragen ⟨2009, 1, 1⟩ true = .ja ∧ dienstbarkeitMituebertragen ⟨2009, 1, 1⟩ false = .nein ∧
    dienstbarkeitMituebertragen ⟨2008, 12, 31⟩ true = .offen ∧ bestaetigungMoeglich .geplant = .nein ∧
    bestaetigungMoeglich .errichtet = .ja ∧ bestaetigungMoeglich .aufgelassen = .ja ∧ bestaetigungMoeglich .imBau = .offen := by decide

/-! ## § 18: Beschluss ohne Zustimmung -/

/-- § 18 Satz 1: Kann der Beschluss auf Grund der Beurkundung und des Planes ergehen? Ohne beide nicht; mit beiden bleiben die übrigen Voraussetzungen offen. Allfällige Erhebungen ändern nichts daran.
    @key 10001787/p18/t1/satz1 -/
def beschlussGrundlage (beurkundung plan : Bool) : Wertung := if beurkundung && plan then .offen else .nein

/-- Was nachzuweisen wäre. -/
inductive Nachweisfrage where
  | zustimmungEigentuemer
  | zustimmungBuchberechtigte
  | sonstigeVoraussetzung
  deriving DecidableEq, Repr

/-- § 18 Satz 2: Ist der Nachweis nötig? Die Zustimmung der Eigentümer und Buchberechtigten nicht.
    @key 10001787/p18/t1/satz2 -/
def nachweisNoetig : Nachweisfrage → Wertung
  | .zustimmungEigentuemer | .zustimmungBuchberechtigte => .nein
  | .sonstigeVoraussetzung => .offen

/-- **Satz:** Weder Eigentümer noch Buchberechtigte müssen zustimmen; Beurkundung und Plan müssen vorliegen. -/
theorem keine_zustimmung_noetig :
    nachweisNoetig .zustimmungEigentuemer = .nein ∧ nachweisNoetig .zustimmungBuchberechtigte = .nein ∧
    nachweisNoetig .sonstigeVoraussetzung = .offen ∧ beschlussGrundlage true true = .offen ∧ beschlussGrundlage false true = .nein ∧
    beschlussGrundlage true false = .nein := by decide

/-! ## Alte Fassung: die Wertgrenze der §§ 17 und 18 (bis 2008) -/

/-- § 18 alter Fassung (bis 31. 12. 2008): Ist die Änderung von Amts wegen ohne Zustimmung durchzuführen? Bei Grundstücken nach § 15 Z 1 und 2 bis zur Grenze ja, darüber wenn der Mehrbetrag durch Wertsteigerung ausgeglichen wird (Wertung).
    Bei Z 3 ja, wenn keine neue Einlage eröffnet werden muss. `none`: Grenze für den Tag unbekannt oder aufgehoben, oder andere Währung. -/
def alteDurchfuehrung (tag : Datum) (aufgelassen neueEinlage : Bool) (wert : Uebergangsrecht.Betrag) (wertsteigerungGleichtAus : Wertung) : Option Wertung :=
  match Uebergangsrecht.grenze17 tag with
  | none => none
  | some g =>
    if aufgelassen then some (if neueEinlage then .offen else .ja)
    else if wert.waehrung != g.waehrung then none
    else some (if wert.wert ≤ g.wert then .ja else wertsteigerungGleichtAus)

/-- **Satz:** An der Grenze und darüber, in Euro und Schilling, und nach der Aufhebung. -/
theorem alte_wertgrenze :
    alteDurchfuehrung ⟨2008, 12, 31⟩ false false ⟨5200, .euro⟩ .nein = some .ja ∧ alteDurchfuehrung ⟨2008, 12, 31⟩ false false ⟨5201, .euro⟩ .nein = some .nein ∧
    alteDurchfuehrung ⟨2008, 12, 31⟩ false false ⟨5201, .euro⟩ .offen = some .offen ∧ alteDurchfuehrung ⟨2008, 12, 31⟩ true false ⟨99999, .euro⟩ .nein = some .ja ∧
    alteDurchfuehrung ⟨2008, 12, 31⟩ true true ⟨1, .euro⟩ .ja = some .offen ∧ alteDurchfuehrung ⟨2001, 12, 31⟩ false false ⟨67600, .schilling⟩ .nein = some .ja ∧
    alteDurchfuehrung ⟨2001, 12, 31⟩ false false ⟨5000, .euro⟩ .nein = none ∧ alteDurchfuehrung ⟨2009, 1, 1⟩ false false ⟨1, .euro⟩ .nein = none := by decide

/-! ## § 19: Zustellung und Kurator -/

/-- An wen zuzustellen ist. -/
inductive Empfaenger where
  | antragsteller
  | bauherr
  | eigentuemer
  | buchberechtigter
  | sonstige
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Ist der Beschluss dieser Person zuzustellen? Seit 2009 dem Antragsteller, davor dem Bauherrn; den Eigentümern und Buchberechtigten stets.
    @key 10001787/p19/abs1 -/
def zustellungPflicht (tag : Datum) : Empfaenger → Wertung
  | .eigentuemer | .buchberechtigter => .ja
  | .antragsteller => if Uebergangsrecht.fassungGilt .p19 tag == .vorher then .offen else .ja
  | .bauherr => if Uebergangsrecht.fassungGilt .p19 tag == .vorher then .ja else .offen
  | .sonstige => .offen

/-- § 19 Abs 2: Ist ein Kurator zu bestellen? Bei unbekanntem Aufenthalt ja, aber erst nach Gelegenheit zur Äußerung; bis 2008 auch bei umständlicher Zustellung in einem Staat mit schwierigem Zustellverkehr. Sonst sagt Abs 2 nichts.
    @key 10001787/p19/abs2/satz1
    @key 10001787/p19/abs2/satz2 -/
def kuratorBestellen (tag : Datum) (unbekannt schwierigerStaat angehoert : Bool) : Wertung :=
  if unbekannt || (schwierigerStaat && Uebergangsrecht.fassungGilt .p19 tag == .vorher) then Wertung.ofBool angehoert else .offen

/-- Empfänger und Kurator an der Grenze 2009. -/
theorem zustellung19 :
    zustellungPflicht ⟨2009, 1, 1⟩ .antragsteller = .ja ∧ zustellungPflicht ⟨2008, 12, 31⟩ .antragsteller = .offen ∧
    zustellungPflicht ⟨2008, 12, 31⟩ .bauherr = .ja ∧ zustellungPflicht ⟨2009, 1, 1⟩ .bauherr = .offen ∧
    zustellungPflicht ⟨2009, 1, 1⟩ .eigentuemer = .ja ∧ zustellungPflicht ⟨2009, 1, 1⟩ .sonstige = .offen ∧
    kuratorBestellen ⟨2026, 1, 1⟩ true false true = .ja ∧ kuratorBestellen ⟨2026, 1, 1⟩ true false false = .nein ∧
    kuratorBestellen ⟨2026, 1, 1⟩ false true true = .offen ∧ kuratorBestellen ⟨2008, 12, 31⟩ false true true = .ja := by decide

/-! ## §§ 21 und 22: Restfälle und Zuständigkeit -/

/-- Wohin die einzelnen Änderungen gehen. -/
structure Aufteilung where
  sonderverfahren : List Nat
  nach28 : List Nat
  klaerungsbeduerftig : List Nat
  deriving DecidableEq, Repr

/-- § 21 mit OGH RS0118786 und RS0066245: Soweit Änderungen nicht im Sonderverfahren durchgeführt werden können, ist nach § 28 vorzugehen; der Rest wird durchgeführt. Offene bleiben getrennt.
    @key 10001787/p21/t1 -/
def aufteilen (aenderungen : List (Nat × Wertung)) : Aufteilung :=
  { sonderverfahren := (aenderungen.filter (fun a => a.2 == .ja)).map (·.1)
    nach28 := (aenderungen.filter (fun a => a.2 == .nein)).map (·.1)
    klaerungsbeduerftig := (aenderungen.filter (fun a => a.2 == .offen)).map (·.1) }

/-- **Satz:** Ein nicht durchführbarer Teil verhindert die übrigen nicht. -/
theorem teile_nach_paragraf_28 :
    aufteilen [(1, .ja), (2, .nein), (3, .offen), (4, .ja)] = ⟨[1, 4], [2], [3]⟩ := by decide

/-- § 22: Für welche Teile der Anlage ist das Gericht zuständig? Für die in seinem Sprengel; dieselben Gerichte führen das Verfahren auch für berührte Liegenschaften in Eisenbahneinlagen.
    @key 10001787/p22/t1/satz1
    @key 10001787/p22/t1/satz2 -/
def teileDesGerichts (teile : List (Nat × Nat)) (sprengel : Nat) : List Nat :=
  (teile.filter (fun t => t.1 == sprengel)).map (·.2)

/-- Die Anlage über zwei Sprengel: jeder sein Teil. -/
theorem je_sprengel_ein_teil :
    teileDesGerichts [(10, 1), (20, 2), (10, 3)] 10 = [1, 3] ∧ teileDesGerichts [(10, 1), (20, 2), (10, 3)] 20 = [2] ∧
    teileDesGerichts [(10, 1)] 30 = [] := by decide

end AustrianLawLean.LiegTeilG.Anlagenverfahren
