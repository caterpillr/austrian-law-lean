import AustrianLawLean.AZG.Ueberstunden7
import AustrianLawLean.Grundlagen.Fristende

/-!
# Dienstplan: Wer ist erfasst, wann darf der Arbeitgeber die Lage ändern? (§§ 19b, 19c, 19g, 20 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 19b (`NOR40243246`),
§ 19c (`NOR12113709`), § 19g (`NOR12113713`), § 20 (`NOR40243248`).

§ 19b Abs 3 gilt in dieser Form ab 1. September 2018 (Z 3 und 5, § 34 Abs 37) bzw. 1. Juni 2022 (§ 34 Abs 38); § 20 Abs 2 ab
1. August 2017 (§ 34 Abs 35). `gilt` gibt für frühere Tage als den 1. September 2018 keine Antwort. § 20 Abs 1 (wann ein
außergewöhnlicher Fall vorliegt) rechnet `AZG.Ueberstunden7.paragraf20`; hier steht, welche Bestimmungen der §§ 18 bis 19f dann
wegfallen, und die Anzeige nach Abs 2.

Zitate:
* **§ 19b AZG:**
  * § 19b Abs 1: „Dieser Abschnitt gilt für Arbeitsverhältnisse aller Art.“
  * § 19b Abs 2 Satz 1: „Dieser Abschnitt ist jedoch nicht auf Arbeitnehmer anzuwenden, die in einem Arbeitsverhältnis zu einer Gebietskörperschaft oder einem Gemeindeverband stehen.“
  * § 19b Abs 2 Satz 2: „Die Bestimmungen dieses Abschnittes gelten jedoch für Arbeitnehmer, die in einem Arbeitsverhältnis zum Bund stehen, sofern für ihr Arbeitsverhältnis ein Kollektivvertrag wirksam ist.“
  * § 19b Abs 3 Satz 1: „Ausgenommen sind weiters“
  * § 19b Abs 3 Z 1: „Arbeiterinnen und Arbeiter im Sinne des LAG 2021;“
  * § 19b Abs 3 Z 2: „Arbeitnehmer, für die das Hausbesorgergesetz, BGBl. Nr. 16/1970, gilt;“
  * § 19b Abs 3 Z 3 Satz 1: „leitende Angestellte oder sonstige Arbeitnehmerinnen und Arbeitnehmer, denen maßgebliche selbständige Entscheidungsbefugnis übertragen ist und deren gesamte Arbeitszeit auf Grund der besonderen Merkmale der Tätigkeit“
  * § 19b Abs 3 Z 3 lit a: „nicht gemessen bzw. im Voraus festgelegt wird, oder“
  * § 19b Abs 3 Z 3 lit b: „von diesen Arbeitnehmerinnen bzw. Arbeitnehmern hinsichtlich Lage und Dauer selbst festgelegt werden kann;“
  * § 19b Abs 3 Z 4: „Heimarbeiter im Sinne des Heimarbeitsgesetzes 1960, BGBl. Nr. 105/1961;“
  * § 19b Abs 3 Z 5 Satz 1: „nahe Angehörige der Arbeitgeberin bzw. des Arbeitgebers (Eltern, volljährige Kinder, im gemeinsamen Haushalt lebende Ehegattin oder Ehegatte, eingetragene Partnerin oder Partner, sowie Lebensgefährtin oder Lebensgefährte, wenn seit mindestens drei Jahren ein gemeinsamer Haushalt besteht), deren gesamte Arbeitszeit auf Grund der besonderen Merkmale der Tätigkeit“
  * § 19b Abs 3 Z 5 lit a: „nicht gemessen oder im Voraus festgelegt wird, oder“
  * § 19b Abs 3 Z 5 lit b: „von diesen Arbeitnehmerinnen bzw. Arbeitnehmern hinsichtlich Lage und Dauer selbst festgelegt werden kann.“
  * § 19b Abs 4 Satz 1: „Von den §§ 19e und 19f sind weiters ausgenommen:“
  * § 19b Abs 4 Z 1: „Arbeitnehmer, die in einem Arbeitsverhältnis zu einer Stiftung, zu einem Fonds oder zu einer Anstalt stehen, sofern diese Einrichtungen von Organen einer Gebietskörperschaft oder von Personen verwaltet werden, die hiezu von Organen einer Gebietskörperschaft bestellt sind;“
  * § 19b Abs 4 Z 2: „Arbeitnehmer, für die die Vorschriften des Bäckereiarbeiter/innengesetzes 1996, BGBl. Nr. 410, gelten;“
  * § 19b Abs 4 Z 3: „Arbeitnehmer, für die die Vorschriften des Hausgehilfen- und Hausangestelltengesetzes, BGBl. Nr. 235/1962, gelten;“
  * § 19b Abs 4 Z 4: „Lehr- und Erziehungskräfte an Unterrichts- und Erziehungsanstalten, soweit sie nicht unter Abs. 2 fallen;“
  * § 19b Abs 4 Z 5: „Arbeitnehmer, die im Rahmen des Bordpersonals von Luftverkehrsunternehmungen tätig sind;“
  * § 19b Abs 4 Z 6: „Arbeitnehmer, für die die Vorschriften des Krankenanstalten-Arbeitszeitgesetzes, BGBl. I Nr. 8/1997, gelten.“
* **§ 19c AZG:**
  * § 19c Abs 1: „Die Lage der Normalarbeitszeit und ihre Änderung ist zu vereinbaren, soweit sie nicht durch Normen der kollektiven Rechtsgestaltung festgesetzt wird.“
  * § 19c Abs 2 Satz 1: „Abweichend von Abs. 1 kann die Lage der Normalarbeitszeit vom Arbeitgeber geändert werden, wenn“
  * § 19c Abs 2 Z 1: „dies aus objektiven, in der Art der Arbeitsleistung gelegenen Gründen sachlich gerechtfertigt ist,“
  * § 19c Abs 2 Z 2: „dem Arbeitnehmer die Lage der Normalarbeitszeit für die jeweilige Woche mindestens zwei Wochen im vorhinein mitgeteilt wird,“
  * § 19c Abs 2 Z 3: „berücksichtigungswürdige Interessen des Arbeitnehmers dieser Einteilung nicht entgegenstehen und“
  * § 19c Abs 2 Z 4: „keine Vereinbarung entgegensteht.“
  * § 19c Abs 3 Satz 1: „Von Abs. 2 Z 2 kann abgewichen werden, wenn dies in unvorhersehbaren Fällen zur Verhinderung eines unverhältnismäßigen wirtschaftlichen Nachteils erforderlich ist und andere Maßnahmen nicht zumutbar sind.“
  * § 19c Abs 3 Satz 2: „Durch Normen der kollektiven Rechtsgestaltung können wegen tätigkeitsspezifischer Erfordernisse von Abs. 2 Z 2 abweichende Regelungen getroffen werden.“
* **§ 19g AZG:**
  * § 19g: „Die dem Arbeitnehmer auf Grund dieses Abschnittes zustehenden Rechte können durch Arbeitsvertrag weder aufgehoben noch beschränkt werden.“
* **§ 20 AZG:**
  * § 20 Abs 2 Satz 1: „Der Arbeitgeber hat die Vornahme von Arbeiten auf Grund des Abs. 1 ehestens, längstens jedoch binnen zehn Tagen nach Beginn der Arbeiten dem Arbeitsinspektorat schriftlich anzuzeigen.“
  * § 20 Abs 2 Satz 2: „Die Anzeige hat die Gründe der Arbeitszeitverlängerung sowie die Anzahl der zur Mehrarbeit herangezogenen Arbeitnehmer zu enthalten.“
  * § 20 Abs 2 Satz 3: „Die Aufgabe der Mitteilung bei der Post gilt als Erstattung der Anzeige.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz: ‚AZG §19b‘ 1 Treffer, ‚§19c‘ 12, ‚§19g‘ 1, ‚§20‘ 0; VwGH: ‚§19b‘ 1, ‚§19c‘ 2 (nicht gelesen).

* **RS0116255** (`ECLI:AT:OGH0002:2002:RS0116255`, 8ObA314/01m; 9ObA210/01z): »Die Ausnahmebestimmung des § 1 Abs 2 Z 6 AZG gilt
  nicht für den Abschnitt 6a des AZG.«
* **RS0110659** (`ECLI:AT:OGH0002:1998:RS0110659`, zuletzt 8ObA12/20b vom 27. Mai 2020), zu § 19c Abs 2 Z 4: Eine einseitige Änderung
  ist demnach nur zulässig, »wenn dies in der Vereinbarung über die Lage der Arbeitszeit ausdrücklich vorgesehen ist.«
* **OGH 8ObA12/20b** (27. Mai 2020) wiederholt das (‚Änderungs- oder Gestaltungsvorbehalt‘) und lässt für eine Vereinbarung aus der Zeit
  vor Einführung des § 19c einen Verweis auf eine Dienstplanregel genügen.
* **RS0116729** (`ECLI:AT:OGH0002:2002:RS0116729`, 8ObA116/02w): Ohne ausdrückliche Vereinbarung kommt sie regelmäßig
  »durch das Anbot einer bestimmten Arbeitszeit durch den Arbeitgeber zu Beginn des Arbeitsverhältnisses und die Akzeptanz dieser Lage der
  Arbeitszeit durch den Arbeitnehmer konkludent zustandekommen.«
* **RS0116731** (`ECLI:AT:OGH0002:2002:RS0116731`): »Für eine Änderung der Arbeitszeit reicht die bloße Zustimmung des Betriebsrates
  nicht aus; erforderlich wäre eine Betriebsvereinbarung im Sinne des § 97 Abs 1 Z 2 ArbVG.«
* **RS0012675** (`ECLI:AT:OGH0002:2002:RS0012675`), zur Überlassung: Die Mitteilung des Überlassers »stellt für sich allein regelmäßig
  keine vertragliche Vereinbarung über die Lage der Arbeitszeit dar«.
* **RS0107926** (`ECLI:AT:OGH0002:2002:RS0107926`), zur Überlassung bei Nacht- und Schichtarbeit: Leiharbeitnehmer dürfen nicht
  schlechter behandelt werden, insoweit ist »den Voraussetzungen des § 19c AZG zu entsprechen«.
* **RS0128165** (`ECLI:AT:OGH0002:2012:RS0128165`, 9ObA107/11t): betrifft eine Betriebsvereinbarung der ÖBB über Ablöserschichten; für die
  Voraussetzungen des § 19c Abs 2 ergibt der Satz nichts.
* **RS0116830** (`ECLI:AT:OGH0002:2002:RS0116830`) und **RS0116831** (`ECLI:AT:OGH0002:2002:RS0116831`): Feiertage bei freier
  Diensteinteilung in Ordensspitälern; hier nicht modelliert.

Die übrigen Treffer zu ‚§19c‘ (RS0118331, RS0119668, RS0116790) betreffen die Teilzeit und stehen in `AZG.Teilzeit19d`.

## Spannungen

### Eine einseitige Änderung braucht nach der Rechtsprechung einen Vorbehalt in der Vereinbarung
**Art:** Einschränkung

**Wortlaut:** § 19c Abs 2 Z 4 AZG: „keine Vereinbarung entgegensteht.“ (`NOR12113709`)

**Rechtsprechung:** OGH RS0110659, zuletzt 8ObA12/20b: »wenn dies in der Vereinbarung über die Lage der Arbeitszeit ausdrücklich
vorgesehen ist.«

**Modell:** Folgt der Rechtsprechung: ohne Vorbehalt keine einseitige Änderung. Nach dem Wortlaut allein wäre sie in einer Lage zulässig,
in der alle vier Ziffern vorliegen (`azg_vorbehalt_noetig`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 19c Abs 2 spricht von der Abweichung von Abs 1, also von der vereinbarten Lage. Ob der Arbeitgeber auch eine durch Kollektivvertrag
  oder Betriebsvereinbarung festgesetzte Lage einseitig ändern darf, sagt er nicht: `offen`.
* § 19c Abs 2 Z 2 sagt ‚zwei Wochen im vorhinein‘. Gerechnet wird: spätestens 14 Tage vor dem ersten Tag der Woche.
* § 20 Abs 2 sagt nicht, ob sich das Ende der zehn Tage am freien Tag verschiebt: zwischen den beiden Tagen `offen`.

## Befunde

* **Befund:** Der Abschnitt gilt auch unter 18 Jahren und für Personen, die vom übrigen AZG ausgenommen sind, etwa Lehrkräfte
  (`azg_abschnitt6a_weiter`).
* **Befund:** Im Notfall fällt für Teilzeitbeschäftigte nur die Voraussetzung der Z 1 und 2 weg, nicht Z 3, und § 19c bleibt
  (`azg_notfall_was_wegfaellt`).
* **Befund:** Der Notfall des § 19c Abs 3 ersetzt nur die Ankündigungsfrist, nicht die anderen Voraussetzungen
  (`azg_notfall_nur_frist`).

**Annahmen:** Wertungen (sachlich gerechtfertigt, Interessen, unvorhersehbar) sind Eingaben. Der Tag der Mitteilung ist der Tag, an dem sie
dem Arbeitnehmer zugeht.

## Nicht modelliert

* Der Versetzungsschutz (§ 101 ArbVG), die Arbeitszeit nach dem Arbeitskräfteüberlassungsgesetz und die Ankündigung nach anderen
  Gesetzen. Die Elternteilzeit (MSchG, VKG) wird nur als `offen` geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19b, 19c, 19g, 20 AZG, OGH RS0110659, RS0116255, RS0116729 | `azg_abschnitt6a_weiter`, `azg_vorbehalt_noetig`, `azg_notfall_nur_frist`, `azg_notfall_was_wegfaellt`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Dienstplan19b

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (argKalender Regel Ende)
open Geltungsbereich1 (reformTag Angehoerige nah arbeitszeitFrei)

/-! ## § 19b: Geltungsbereich des Abschnitts 6a -/

/-- Zu wem das Arbeitsverhältnis besteht (§ 19b Abs 2). -/
inductive Arbeitgeber where
  | sonstiger
  | bund (kollektivvertragWirksam : Bool)
  | landGemeindeOderVerband
  deriving DecidableEq, Repr

/-- Die Ausnahmen des § 19b Abs 3, je Ziffer eine. -/
inductive Ausschluss where
  | z1LandarbeitArbeiter
  | z2Hausbesorger
  /-- Leitende Angestellte oder sonst mit maßgeblicher selbständiger Entscheidungsbefugnis, samt den Arbeitszeitmerkmalen. -/
  | z3Leitend (befugnis aufGrundDerMerkmale nichtGemessen selbstFestlegbar : Wertung)
  | z4Heimarbeit
  | z5Angehoerige (wer : Angehoerige) (aufGrundDerMerkmale nichtGemessen selbstFestlegbar : Wertung)
  deriving DecidableEq, Repr

/-- Die Personen, die nach § 19b Abs 4 nur von den §§ 19e und 19f ausgenommen sind. -/
inductive NurZeitguthaben where
  /-- `vonOrganenVerwaltet`: von Organen einer Gebietskörperschaft oder von ihnen Bestellten verwaltet. -/
  | z1StiftungFondsAnstalt (vonOrganenVerwaltet : Bool)
  | z2Baeckerei
  | z3Hausgehilfen
  | z4Lehrkraft (lehrOderErziehungskraft unterrichtsOderErziehungsanstalt : Wertung)
  | z5Bordpersonal
  | z6KaAzg
  deriving DecidableEq, Repr

/-- Das Arbeitsverhältnis, soweit § 19b danach fragt. Das Alter und die Ausnahmen des § 1 Abs 2 spielen keine Rolle. -/
structure Verhaeltnis where
  arbeitgeber : Arbeitgeber
  abs3 : List Ausschluss
  abs4 : List NurZeitguthaben
  deriving Repr

/-- Die Paragrafen des Abschnitts 6a, die eine Rechtsfolge haben. -/
inductive Paragraf where
  | p19c | p19d | p19e | p19f | p19g
  deriving DecidableEq, Repr

/-- § 19b Abs 2: Gebietskörperschaft und Gemeindeverband sind ausgenommen, der Bund nur ohne wirksamen Kollektivvertrag.
    @key p19b/abs2/satz1
    @key p19b/abs2/satz2 -/
def abs2Erfasst : Arbeitgeber → Wertung
  | .sonstiger => .ja
  | .bund kv => .ofBool kv
  | .landGemeindeOderVerband => .nein

/-- § 19b Abs 3: Trifft die Ausnahme zu? Die Arbeitszeitmerkmale der Z 3 und 5 sind dieselben wie in § 1 Abs 2 Z 7 und 8.
    @key p19b/abs3/satz1
    @key p19b/abs3/z1
    @key p19b/abs3/z2
    @key p19b/abs3/z3/satz1
    @key p19b/abs3/z3/lita
    @key p19b/abs3/z3/litb
    @key p19b/abs3/z4
    @key p19b/abs3/z5/satz1
    @key p19b/abs3/z5/lita
    @key p19b/abs3/z5/litb -/
def abs3Trifft : Ausschluss → Wertung
  | .z1LandarbeitArbeiter | .z2Hausbesorger | .z4Heimarbeit => .ja
  | .z3Leitend befugnis m n s => .und befugnis (arbeitszeitFrei m n s)
  | .z5Angehoerige wer m n s => .und (nah wer) (arbeitszeitFrei m n s)

/-- § 19b Abs 4: Trifft die Ausnahme von den §§ 19e und 19f zu? Z 4 gilt nur, soweit nicht schon Abs 2 greift.
    @key p19b/abs4/satz1
    @key p19b/abs4/z1
    @key p19b/abs4/z2
    @key p19b/abs4/z3
    @key p19b/abs4/z4
    @key p19b/abs4/z5
    @key p19b/abs4/z6 -/
def abs4Trifft : NurZeitguthaben → Wertung
  | .z1StiftungFondsAnstalt v => .ofBool v
  | .z2Baeckerei | .z3Hausgehilfen | .z5Bordpersonal | .z6KaAzg => .ja
  | .z4Lehrkraft kraft anstalt => .und kraft anstalt

/-- Die Paragrafen, für die die Ausnahmen des Abs 4 zählen. -/
def istZeitguthaben : Paragraf → Bool
  | .p19e | .p19f => true
  | _ => false

/-- § 19b: Gilt der Paragraf für dieses Arbeitsverhältnis? Alle Funktionen der §§ 19c bis 19f fragen hier. Vor dem 1. September 2018
    `offen`. `nein` heißt nur: nicht nach dem AZG; anderes Recht (Dienstrecht, LAG, HBeG) kann Gleiches vorsehen.
    @key p19b/abs1 -/
def gilt (tag : Datum) (v : Verhaeltnis) (p : Paragraf) : Wertung :=
  if Datum.lt tag reformTag then .offen
  else
    .und (abs2Erfasst v.arbeitgeber)
      (.und (v.abs3.foldl (fun w a => .und w (.nicht (abs3Trifft a))) .ja)
        (if istZeitguthaben p then v.abs4.foldl (fun w a => .und w (.nicht (abs4Trifft a))) .ja else .ja))

/-- Ein gewöhnliches privates Arbeitsverhältnis ohne Ausnahme. -/
def muster : Verhaeltnis := ⟨.sonstiger, [], []⟩

/-! ## § 19c: Lage der Normalarbeitszeit -/

/-- Woraus sich die bisherige Lage ergibt (§ 19c Abs 1). -/
inductive Festlegung where
  | vereinbarung
  | kollektiveNorm
  deriving DecidableEq, Repr

/-- § 19c Abs 3 Satz 1: Die drei Voraussetzungen des Notfalls. -/
structure Eilfall where
  unvorhersehbar : Wertung
  /-- Erforderlich zur Verhinderung eines unverhältnismäßigen wirtschaftlichen Nachteils. -/
  nachteilErforderlich : Wertung
  andereNichtZumutbar : Wertung
  deriving DecidableEq, Repr

/-- § 19c Abs 3 Satz 2: Eine kollektive Norm mit eigener Ankündigungsregel. -/
structure Kollektivfrist where
  wegenTaetigkeitsspezifischerErfordernisse : Wertung
  eingehalten : Wertung
  deriving DecidableEq, Repr

/-- Eine einseitige Änderung der Lage durch den Arbeitgeber für eine Woche. -/
structure Aenderung where
  festlegung : Festlegung
  /-- Die Vereinbarung sieht ein Änderungsrecht des Arbeitgebers ausdrücklich vor (RS0110659). -/
  vorbehalt : Wertung
  /-- Z 1: aus objektiven, in der Art der Arbeitsleistung gelegenen Gründen sachlich gerechtfertigt. -/
  sachlich : Wertung
  /-- Z 2: Tag, an dem die neue Lage mitgeteilt wurde. -/
  mitgeteilt : Datum
  /-- Erster Tag der betroffenen Woche. -/
  wochenbeginn : Datum
  /-- Z 3: Berücksichtigungswürdige Interessen des Arbeitnehmers stehen entgegen. -/
  interessenEntgegen : Wertung
  /-- Z 4: Eine Vereinbarung steht entgegen. -/
  vereinbarungEntgegen : Wertung
  eilfall : Eilfall
  kollektivfrist : Kollektivfrist
  deriving Repr

/-- § 19c Abs 2 Z 2: Die Mitteilung liegt mindestens 14 Tage vor dem ersten Tag der Woche. -/
def rechtzeitigMitgeteilt (mitgeteilt wochenbeginn : Datum) : Bool := decide (mitgeteilt.toTag + 14 ≤ wochenbeginn.toTag)

/-- § 19c Abs 3: Ersatz für Z 2 (Notfall oder kollektive Regel wegen tätigkeitsspezifischer Erfordernisse).
    @key p19c/abs3/satz1
    @key p19c/abs3/satz2 -/
def abweichungVonDerFrist (a : Aenderung) : Wertung :=
  .oder (.und a.eilfall.unvorhersehbar (.und a.eilfall.nachteilErforderlich a.eilfall.andereNichtZumutbar))
    (.und a.kollektivfrist.wegenTaetigkeitsspezifischerErfordernisse a.kollektivfrist.eingehalten)

/-- § 19c Abs 2 Z 2 samt Abs 3.
    @key p19c/abs2/z2 -/
def fristErfuellt (a : Aenderung) : Wertung :=
  .oder (.ofBool (rechtzeitigMitgeteilt a.mitgeteilt a.wochenbeginn)) (abweichungVonDerFrist a)

/-- § 19c Abs 2: Alle vier Ziffern, dazu der Vorbehalt nach RS0110659.
    @key p19c/abs2/satz1
    @key p19c/abs2/z1
    @key p19c/abs2/z3
    @key p19c/abs2/z4 -/
def voraussetzungen (a : Aenderung) : Wertung :=
  .und a.vorbehalt
    (.und a.sachlich (.und (fristErfuellt a) (.und (.nicht a.interessenEntgegen) (.nicht a.vereinbarungEntgegen))))

/-- Nach dem Wortlaut allein: die vier Ziffern ohne Vorbehalt. -/
def wortlautLesart (a : Aenderung) : Wertung :=
  .und a.sachlich (.und (fristErfuellt a) (.und (.nicht a.interessenEntgegen) (.nicht a.vereinbarungEntgegen)))

/-- Das Ergebnis zur einseitigen Änderung. -/
inductive Ergebnis where
  | zulaessig
  | unzulaessig
  | offen
  /-- Der Abschnitt 6a gilt nicht; anderes Recht entscheidet. -/
  | nichtNachAzg
  deriving DecidableEq, Repr

/-- § 19c: Darf der Arbeitgeber die Lage der Normalarbeitszeit für diese Woche einseitig ändern? `elternteilzeit`: Teilzeit nach
    MSchG, VKG oder § 13a AVRAG (§ 19d Abs 8; Lage nach den dortigen Regeln, hier `offen`).
    @key p19c/abs1 -/
def einseitigeAenderung (tag : Datum) (v : Verhaeltnis) (elternteilzeit : Bool) (a : Aenderung) : Ergebnis :=
  match gilt tag v .p19c with
  | .nein => .nichtNachAzg
  | .offen => .offen
  | .ja =>
    if elternteilzeit then .offen
    else if a.festlegung = .kollektiveNorm then .offen
    else match voraussetzungen a with
      | .ja => .zulaessig
      | .nein => .unzulaessig
      | .offen => .offen

/-! ## § 19g: Unabdingbarkeit -/

/-- Woraus eine abweichende Regelung stammt. -/
inductive Quelle where
  | arbeitsvertrag
  | kollektivvertrag
  | betriebsvereinbarung
  deriving DecidableEq, Repr

/-- Die Stellen des Abschnitts 6a, die eine abweichende kollektive Regelung ausdrücklich zulassen. -/
inductive Oeffnung where
  | abs19cAbs3
  | abs19dAbs2b
  | abs19dAbs3f
  | abs19eAbs2
  | abs19fAbs1
  | abs19fAbs2
  deriving DecidableEq, Repr

/-- Lässt die Stelle die Quelle zu? Der Kollektivvertrag überall, die Betriebsvereinbarung nur bei ‚Normen der kollektiven
    Rechtsgestaltung‘ (§ 19c Abs 3) und in § 19f Abs 1. -/
def oeffnet : Oeffnung → Quelle → Bool
  | _, .kollektivvertrag => true
  | .abs19cAbs3, .betriebsvereinbarung => true
  | .abs19fAbs1, .betriebsvereinbarung => true
  | _, _ => false

/-- § 19g: Wirkt eine Regelung? Günstigeres immer; Nachteiliges nie durch den Arbeitsvertrag, durch Kollektivvertrag und
    Betriebsvereinbarung, soweit die Stelle das zulässt. Sonst sagt § 19g nichts (`offen`). Setzt voraus, dass Abschnitt 6a gilt (`gilt`).
    @key p19g/t1 -/
def abweichungWirkt (quelle : Quelle) (nachteilig : Bool) (stelle : Option Oeffnung) : Wertung :=
  if !nachteilig then .ja
  else if quelle = .arbeitsvertrag then .nein
  else match stelle with
    | some s => if oeffnet s quelle then .ja else .offen
    | none => .offen

/-! ## § 20: Was im außergewöhnlichen Fall wegfällt, und die Anzeige -/

/-- Die Bestimmungen der §§ 18 bis 19f, soweit § 20 Abs 1 sie unterscheidet. -/
inductive Bestimmung where
  | p18 | p18a | p18bAbs1 | p18bAbs2 | p18bAbs3bis6 | p18bAbs7bis9 | p18cAbs1 | p18cAbs2 | p18d | p18e | p18f | p18gBis18i | p18j
  | p18k | p19 | p19a | p19c | p19dAbs3Z1Z2 | p19dAbs3Z3 | p19e | p19f
  deriving DecidableEq, Repr

/-- § 20 Abs 1: Nennt der Einleitungssatz die Bestimmung? -/
def vonParagraf20Genannt : Bestimmung → Bool
  | .p18 | .p18a | .p18bAbs1 | .p18bAbs3bis6 | .p18cAbs1 | .p18d | .p18e | .p18gBis18i | .p19dAbs3Z1Z2 => true
  | _ => false

/-- § 20 Abs 1: Gilt die Bestimmung trotz der Arbeiten dieses Falls? Ob er außergewöhnlich ist, rechnet `Ueberstunden7.paragraf20`. -/
def giltTrotz20 (b : Bestimmung) (n : Ueberstunden7.Notfall) : Wertung :=
  if vonParagraf20Genannt b then .nicht (Ueberstunden7.paragraf20 n) else .ja

/-- § 20 Abs 2 Satz 3 ist am Tag der Aufgabe zur Post zu messen. -/
structure Anzeige where
  beginnDerArbeiten : Datum
  /-- Tag der Aufgabe bei der Post bzw. des Einlangens auf anderem schriftlichem Weg. -/
  abgesendet : Datum
  /-- ‚ehestens‘: so früh wie möglich. -/
  ehestens : Wertung
  gruende : Bool
  anzahlArbeitnehmer : Bool
  deriving Repr

/-- § 20 Abs 2 Satz 1: Längstens zehn Tage nach Beginn. Fällt das Ende auf einen freien Tag, ist zwischen dem zehnten Tag und dem nächsten
    Werktag `offen`. -/
def zehnTageEnde (beginn : Datum) : Ende :=
  Ende.aus (beginn.toTag + 10) (Regel.zivilrecht.ende (argKalender .offen) (beginn.toTag + 10)).spaet

/-- § 20 Abs 2: Ist die Anzeige in Ordnung? Vor dem 1. August 2017 `offen`.
    @key p20/abs2/satz1
    @key p20/abs2/satz2
    @key p20/abs2/satz3 -/
def anzeigeInOrdnung (a : Anzeige) : Wertung :=
  if Datum.lt a.beginnDerArbeiten ⟨2017, 8, 1⟩ then .offen
  else .und ((zehnTageEnde a.beginnDerArbeiten).rechtzeitig a.abgesendet.toTag)
    (.und a.ehestens (.ofBool (a.gruende && a.anzahlArbeitnehmer)))

/-! ## Beispiele und Sätze -/

/-- Muster: vereinbarte Lage mit Vorbehalt, alle Voraussetzungen, Mitteilung genau 14 Tage vorher. -/
def musterAenderung : Aenderung :=
  { festlegung := .vereinbarung, vorbehalt := .ja, sachlich := .ja, mitgeteilt := ⟨2027, 3, 1⟩, wochenbeginn := ⟨2027, 3, 15⟩,
    interessenEntgegen := .nein, vereinbarungEntgegen := .nein, eilfall := ⟨.nein, .nein, .nein⟩,
    kollektivfrist := ⟨.nein, .nein⟩ }

/-- **Satz:** Frist genau: 14 Tage vorher reichen, 13 nicht. -/
theorem azg_zwei_wochen :
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false musterAenderung = .zulaessig ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with mitgeteilt := ⟨2027, 3, 2⟩ } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with sachlich := .nein } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with interessenEntgegen := .ja } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with vereinbarungEntgegen := .ja } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with interessenEntgegen := .offen } = .offen ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster true musterAenderung = .offen ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with festlegung := .kollektiveNorm } = .offen := by
  decide +kernel

/-- **Satz:** Ohne Vorbehalt ist die Änderung nach der Rechtsprechung unzulässig, nach dem Wortlaut allein nicht. -/
theorem azg_vorbehalt_noetig :
    einseitigeAenderung ⟨2027, 3, 1⟩ muster false { musterAenderung with vorbehalt := .nein } = .unzulaessig ∧
    wortlautLesart { musterAenderung with vorbehalt := .nein } = .ja := by
  decide +kernel

/-- **Satz:** Der Notfall (alle drei Merkmale) und die kollektive Regel (beide Merkmale) ersetzen die Frist, aber nur sie. -/
theorem azg_notfall_nur_frist :
    let kurz := { musterAenderung with mitgeteilt := ⟨2027, 3, 12⟩ }
    einseitigeAenderung ⟨2027, 3, 12⟩ muster false kurz = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 12⟩ muster false { kurz with eilfall := ⟨.ja, .ja, .ja⟩ } = .zulaessig ∧
    einseitigeAenderung ⟨2027, 3, 12⟩ muster false { kurz with eilfall := ⟨.nein, .ja, .ja⟩ } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 12⟩ muster false { kurz with eilfall := ⟨.ja, .nein, .ja⟩ } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 12⟩ muster false { kurz with eilfall := ⟨.ja, .ja, .nein⟩ } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 12⟩ muster false { kurz with kollektivfrist := ⟨.ja, .ja⟩ } = .zulaessig ∧
    einseitigeAenderung ⟨2027, 3, 12⟩ muster false { kurz with kollektivfrist := ⟨.nein, .ja⟩ } = .unzulaessig ∧
    einseitigeAenderung ⟨2027, 3, 12⟩ muster false
      { kurz with eilfall := ⟨.ja, .ja, .ja⟩, interessenEntgegen := .ja } = .unzulaessig := by
  decide +kernel

/-- **Satz:** Der Abschnitt gilt unabhängig von Alter und § 1 Abs 2; ausgenommen sind nur die Fälle der Abs 2 bis 4. -/
theorem azg_abschnitt6a_weiter :
    gilt ⟨2027, 1, 1⟩ muster .p19d = .ja ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [], [.z4Lehrkraft .ja .ja]⟩ .p19d = .ja ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [], [.z4Lehrkraft .ja .ja]⟩ .p19e = .nein ∧
    gilt ⟨2027, 1, 1⟩ ⟨.landGemeindeOderVerband, [], []⟩ .p19c = .nein ∧
    gilt ⟨2027, 1, 1⟩ ⟨.bund true, [], []⟩ .p19c = .ja ∧ gilt ⟨2027, 1, 1⟩ ⟨.bund false, [], []⟩ .p19c = .nein ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [.z3Leitend .ja .ja .ja .nein], []⟩ .p19c = .nein ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [.z3Leitend .ja .ja .nein .nein], []⟩ .p19c = .ja ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [.z5Angehoerige .volljaehrigesKind .ja .nein .ja], []⟩ .p19d = .nein ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [.z5Angehoerige .minderjaehrigesKind .ja .nein .ja], []⟩ .p19d = .ja ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [.z1LandarbeitArbeiter], []⟩ .p19f = .nein ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [], [.z1StiftungFondsAnstalt false]⟩ .p19f = .ja ∧
    gilt ⟨2027, 1, 1⟩ ⟨.sonstiger, [], [.z6KaAzg]⟩ .p19f = .nein ∧
    gilt ⟨2018, 8, 31⟩ muster .p19d = .offen ∧ gilt ⟨2018, 9, 1⟩ muster .p19d = .ja := by
  decide +kernel

/-- **Satz:** § 19g: Der Arbeitsvertrag kann nur zum Vorteil abweichen. -/
theorem azg_unabdingbar :
    abweichungWirkt .arbeitsvertrag true (some .abs19fAbs1) = .nein ∧ abweichungWirkt .arbeitsvertrag false none = .ja ∧
    abweichungWirkt .kollektivvertrag true (some .abs19dAbs3f) = .ja ∧
    abweichungWirkt .betriebsvereinbarung true (some .abs19dAbs3f) = .offen ∧
    abweichungWirkt .betriebsvereinbarung true (some .abs19fAbs1) = .ja ∧
    abweichungWirkt .betriebsvereinbarung true (some .abs19cAbs3) = .ja ∧
    abweichungWirkt .kollektivvertrag true none = .offen := by
  decide

/-- **Satz:** Im außergewöhnlichen Fall fallen die genannten Bestimmungen weg, § 19c, § 19d Abs 3 Z 3, §§ 19e und 19f bleiben. -/
theorem azg_notfall_was_wegfaellt :
    let n : Ueberstunden7.Notfall := ⟨.ja, .ja, .ja, .ja, .nein, .nein, .nein⟩
    Ueberstunden7.paragraf20 n = .ja ∧ giltTrotz20 .p19dAbs3Z1Z2 n = .nein ∧ giltTrotz20 .p19dAbs3Z3 n = .ja ∧
    giltTrotz20 .p19c n = .ja ∧ giltTrotz20 .p19e n = .ja ∧ giltTrotz20 .p18f n = .ja ∧ giltTrotz20 .p18j n = .ja ∧
    giltTrotz20 .p18gBis18i n = .nein ∧ giltTrotz20 .p18bAbs2 n = .ja ∧ giltTrotz20 .p18bAbs3bis6 n = .nein ∧
    giltTrotz20 .p19a n = .ja := by
  decide

/-- **Satz:** Anzeige: am zehnten Tag rechtzeitig, am elften nicht; am freien Tag `offen`; ohne Angaben nicht in Ordnung. -/
theorem azg_anzeige_zehn_tage :
    let a : Anzeige := ⟨⟨2027, 3, 1⟩, ⟨2027, 3, 11⟩, .ja, true, true⟩
    anzeigeInOrdnung a = .ja ∧ anzeigeInOrdnung { a with abgesendet := ⟨2027, 3, 12⟩ } = .nein ∧
    anzeigeInOrdnung { a with ehestens := .nein } = .nein ∧ anzeigeInOrdnung { a with gruende := false } = .nein ∧
    anzeigeInOrdnung { a with anzahlArbeitnehmer := false } = .nein ∧
    anzeigeInOrdnung ⟨⟨2027, 3, 3⟩, ⟨2027, 3, 15⟩, .ja, true, true⟩ = .offen ∧
    anzeigeInOrdnung ⟨⟨2017, 7, 31⟩, ⟨2017, 8, 1⟩, .ja, true, true⟩ = .offen := by
  decide +kernel

/-- **Satz:** Grenzfälle der Ausnahmen, der Lesart nach dem Wortlaut und der Anzeigefrist. -/
theorem azg_dienstplan_grenzen :
    abs3Trifft (.z3Leitend .ja .ja .nein .ja) = .ja ∧ abs3Trifft (.z3Leitend .ja .ja .ja .nein) = .ja ∧
    abs3Trifft (.z3Leitend .ja .nein .ja .nein) = .nein ∧ abs3Trifft (.z5Angehoerige .volljaehrigesKind .ja .nein .ja) = .ja ∧
    abs4Trifft (.z4Lehrkraft .ja .nein) = .nein ∧ abs4Trifft (.z4Lehrkraft .nein .ja) = .nein ∧
    wortlautLesart { musterAenderung with sachlich := .nein } = .nein ∧
    wortlautLesart { musterAenderung with mitgeteilt := ⟨2027, 3, 2⟩ } = .nein ∧
    wortlautLesart { musterAenderung with interessenEntgegen := .ja } = .nein ∧
    einseitigeAenderung ⟨2027, 3, 1⟩ ⟨.landGemeindeOderVerband, [], []⟩ false musterAenderung = .nichtNachAzg ∧
    anzeigeInOrdnung ⟨⟨2017, 8, 1⟩, ⟨2017, 8, 2⟩, .ja, true, true⟩ = .ja := by
  decide +kernel

end AustrianLawLean.AZG.Dienstplan19b
