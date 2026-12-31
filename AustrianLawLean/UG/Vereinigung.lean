import AustrianLawLean.ArbVG.Betriebsvereinbarung97
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vereinigung von Universitäten (§§ 140a bis 140h UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 140a (`NOR40154639`), § 140b (`NOR40154640`), § 140c (`NOR40154641`), § 140d (`NOR40154642`), § 140e (`NOR40154643`), § 140f (`NOR40154644`), § 140g (`NOR40154645`), § 140h (`NOR40154646`).

Zitate:
* **§ 140a UG:**
  * § 140a Abs 1 Satz 1: „Zwei oder mehrere Universitäten können durch Bundesgesetz vereinigt werden (§ 6 Abs. 3 bis 6).“
  * § 140a Abs 1 Satz 2: „Die Vereinigungsrahmenbestimmungen gemäß § 6 Abs. 4 haben auch die Rechtsnachfolge festzulegen.“
  * § 140a Abs 2: „Ist eine an einer Vereinigung beteiligte Medizinische Universität nicht die rechtsnachfolgende Universität, so ist für diesen Bereich von der rechtsnachfolgenden Universität durch den Organisationsplan eine Medizinische Fakultät einzurichten.“
  * § 140a Abs 3: „Die Rechte und Pflichten aus den Leistungsvereinbarungen der beteiligten Universitäten gehen mit dem Zeitpunkt des Wirksamwerdens der Vereinigung gemäß § 6 Abs. 3 bis 6 auf die rechtsnachfolgende Universität über.“
* **§ 140b UG:**
  * § 140b Abs 1: „In Abweichung von § 22 Abs. 1 Z 1 haben die Senate der beteiligten Universitäten unter Berücksichtigung der jeweiligen Satzungen bis zum Wirksamwerden der Vereinigung gemäß § 6 Abs. 3 bis 6 eine vorläufige gemeinsame Satzung zu beschließen und im Mitteilungsblatt der beteiligten Universitäten zu verlautbaren.“
  * § 140b Abs 2 Satz 1: „Bis längstens drei Jahre ab dem Zeitpunkt des Wirksamwerdens der Vereinigung gemäß § 6 Abs. 3 bis 6 sind von den zuständigen Organen der rechtsnachfolgenden Universität eine Satzung, ein Entwicklungs- sowie ein Organisationsplan zu beschließen und im Mitteilungsblatt zu verlautbaren.“
  * § 140b Abs 2 Satz 2: „Die vorläufige gemeinsame Satzung gemäß Abs. 1 sowie der vorläufige Organisations- sowie Entwicklungsplan gemäß § 6 Abs. 5 Z 3 bleiben bis zu diesem Zeitpunkt in Geltung.“
* **§ 140c UG:**
  * § 140c Abs 1: „Die Mietrechte an den von den beteiligten Universitäten angemieteten Liegenschaften, Bauwerken und Räumlichkeiten gehen mit dem Tag des Wirksamwerdens der Vereinigung (Stichtag) unter Ausschluss der Rechtsfolgen der §§ 12a und 46a des Mietrechtsgesetzes im Wege der Gesamtrechtsnachfolge auf die rechtsnachfolgende Universität über.“
  * § 140c Abs 2: „Zu dem im Abs. 1 genannten Stichtag tritt die rechtsnachfolgende Universität auch als Verpächterin oder Leihgeberin anstelle der beteiligten Universitäten in die bestehenden Pacht- und Leihverträge ein.“
* **§ 140d UG:**
  * § 140d Abs 1: „Beamtinnen und Beamte, die am Tag vor dem Wirksamwerden der Vereinigung gemäß § 6 Abs. 3 bis 6 den beteiligten Universitäten im Sinne des § 125 Abs. 2 angehören, gehören ab dem auf diesen Zeitpunkt folgenden Tag für die Dauer des Dienststandes dem Amt der rechtsnachfolgenden Universität an und sind dieser Universität zur dauernden Dienstleistung zugewiesen, solange sie nicht zu einer anderen Bundesdienststelle versetzt werden.“
  * § 140d Abs 2 Satz 1: „Für die Arbeitnehmerinnen und Arbeitnehmer der beteiligten Universitäten gilt die Vereinigung gemäß § 6 Abs. 3 bis 6 als Betriebsübergang gemäß § 3 des Arbeitsvertragsrechts-Anpassungsgesetz – AVRAG, BGBl. Nr. 459/1993.“
  * § 140d Abs 2 Satz 2: „Auf diese sind das AVRAG sowie die auf den Betriebsübergang bezogenen Bestimmungen der Arbeitsverfassung (Arbeitsverfassungsgesetz – ArbVG), BGBl. Nr. 22/1974, anzuwenden.“
  * § 140d Abs 2 Satz 3: „Auf jene dieser Arbeitnehmerinnen und Arbeitnehmer, die gemäß § 126 Abs. 1 in ein Arbeitsverhältnis zur einer der beteiligten Universitäten übergeleitet wurden und die am Tag vor dem Stichtag der Wirksamkeit der Vereinigung einem Kollektivvertrag gemäß § 108 nicht unterliegen, ist § 126 Abs. 4 weiter anzuwenden.“
  * § 140d Abs 3: „Eine an einer beteiligten Universität verliehene Lehrbefugnis (§ 103) gilt ab dem Zeitpunkt des Wirksamwerdens der Vereinigung gemäß § 6 Abs. 3 bis 6 als von der rechtsnachfolgenden Universität verliehene Lehrbefugnis.“
* **§ 140e UG:**
  * § 140e Abs 1 Satz 1: „Ab dem Zeitpunkt des Wirksamwerdens der Vereinigung gemäß § 6 Abs. 3 bis 6 bilden die Betriebsräte gemäß § 135 Abs. 3 der beteiligten Universitäten jeweils einen Betriebsrat.“
  * § 140e Abs 1 Satz 2: „Die Betriebsräte sind längstens binnen eines Jahres ab dem Wirksamwerden der Vereinigung gemäß § 6 Abs. 3 bis 6 neu zu wählen.“
  * § 140e Abs 1 Satz 3: „Die Funktionsperiode der Betriebsräte endet mit der Konstituierung der neugewählten Betriebsräte.“
  * § 140e Abs 2: „Hinsichtlich der Betriebsvereinbarungen der beteiligten Universitäten gilt § 31 Abs. 7 ArbVG.“
* **§ 140f UG:**
  * § 140f Satz 1: „Die an den beteiligten Universitäten eingerichteten Diplom-, Bachelor-, Master- und Doktoratsstudien gelten ab dem Wirksamwerden der Vereinigung gemäß § 6 Abs. 3 bis 6 als an der rechtsnachfolgenden Universität eingerichtet.“
  * § 140f Satz 2: „Auf diese Studien sind die jeweiligen Curricula in der zum Zeitpunkt des Wirksamwerdens der Vereinigung geltenden Fassung weiterhin anzuwenden, und diese Studienpläne dürfen gemäß § 25 Abs. 1 Z 10 auch abgeändert werden.“
  * § 140f Satz 3: „An Absolventinnen und Absolventen dieser Studien sind jeweils jene akademischen Grade zu verleihen, die zum Zeitpunkt des Wirksamwerdens der Vereinigung für die jeweiligen Studien vorgesehen sind.“
  * § 140f Satz 4: „§ 80 bis § 80b UniStG sind sinngemäß anzuwenden.“
  * § 140f Satz 5: „Werden an Stelle bestehender Studien gemäß § 54 Abs. 1 Bachelor- und Masterstudien eingerichtet, so sind in den Curricula den § 80 Abs. 2 und § 80a Abs. 2 UniStG entsprechende Übergangsbestimmungen vorzusehen.“
* **§ 140g UG:**
  * § 140g Satz 1: „Die rechtsnachfolgende Universität und die beteiligten Universitäten gemäß § 6 Abs. 3 bis 6 sind hinsichtlich der Vereinigung von allen dadurch entstehenden Gebühren und Abgaben befreit.“
  * § 140g Satz 2: „Davon ausgenommen sind Gerichts- und Justizverwaltungsgebühren.“
* **§ 140h UG:**
  * § 140h: „Zivilrechtliche Vertragsverhältnisse zwischen der rechtsnachfolgenden Universität und den beteiligten Universitäten erlöschen mit dem Wirksamwerden der Vereinigung (§ 1445 Abs. 1 ABGB).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** Die §§ 140a bis 140h gelten für Vereinigungen durch Bundesgesetz (§ 6 Abs 3 bis 6). Die Funktionen rechnen die heutige Fassung. Ob und wann Universitäten vereinigt werden, ist nicht Gegenstand. Der Stichtag ist der Tag des Wirksamwerdens der Vereinigung.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz, VwGH und VfGH, zu §§ 140a bis 140h: unter § 140 nachgesehen; die Buchstabenparagraphen sind nur bei Justiz abgefragt, ohne Treffer.

## Spannungen

## Befunde

**Annahmen:** Die Funktionen setzen voraus, dass ein Bundesgesetz die Vereinigung anordnet und die rechtsnachfolgende Universität bestimmt. Fristen ab dem Wirksamwerden: offen, ob ein Ende am freien Tag nach § 33 Abs 2 AVG weiterrückt.

## Nicht modelliert

* @nicht-modelliert 20002128/p140f/t1/satz4: Verweis auf die §§ 80 bis 80b UniStG (Übergang bei Curriculumsänderungen); diese aufgehobenen Bestimmungen sind nicht modelliert.
* @nicht-modelliert 20002128/p140f/t1/satz5: Vorgabe an den Inhalt künftiger Curricula (Übergangsbestimmungen), ein Prüfauftrag ohne Rechenergebnis.
* @nicht-modelliert 20002128/p140a/abs1/satz1: Vereinigung nur durch Bundesgesetz; eine Zuständigkeitsregel ohne Anwendung für Einzelne.
* @nicht-modelliert 20002128/p140a/abs1/satz2: Pflicht des Gesetzgebers, die Rechtsnachfolge festzulegen.
* @nicht-modelliert 20002128/p140b/abs1: Beschluss einer vorläufigen Satzung vor der Vereinigung (Organisation).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 140a bis 140h UG: Rechtsnachfolge, Mietrechte, Personal, Betriebsrat, Studien, Gebührenbefreiung und Erlöschen von Verträgen bei Vereinigung | `uni_vereinigung_personal`, `uni_vereinigung_fristen`

set_option autoImplicit false

namespace AustrianLawLean.UG.Vereinigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 140a Abs 2: Muss die rechtsnachfolgende Universität eine Medizinische Fakultät einrichten? Ja, wenn eine beteiligte
    Medizinische Universität nicht die Rechtsnachfolgerin ist. Sonst sagt der Satz nichts.
    * @key 20002128/p140a/abs2 -/
def medizinischeFakultaetEinzurichten (medUniBeteiligt medUniIstNachfolgerin : Bool) : Wertung :=
  if medUniBeteiligt && !medUniIstNachfolgerin then .ja else .offen

/-- § 140a Abs 3 und § 140c: Was geht beim Wirksamwerden auf die rechtsnachfolgende Universität über? -/
inductive Position where
  /-- Rechte und Pflichten aus den Leistungsvereinbarungen. -/
  | leistungsvereinbarung
  /-- Mietrecht an angemieteten Liegenschaften, Bauwerken und Räumen. -/
  | mietrecht
  /-- Stellung als Verpächterin oder Leihgeberin. -/
  | pachtOderLeihvertrag
  | anderes
  deriving DecidableEq, Repr

/-- Gehen die genannten Positionen einer beteiligten Universität auf die Nachfolgerin über? Andere regeln diese Sätze nicht.
    * @key 20002128/p140a/abs3
    * @key 20002128/p140c/abs1
    * @key 20002128/p140c/abs2 -/
def gehtUeber (p : Position) (beiBeteiligterUniversitaet : Bool) : Wertung :=
  if p == .anderes then .offen else if beiBeteiligterUniversitaet then .ja else .offen

/-- § 140c Abs 1: Kann der Vermieter wegen des Übergangs der Mietrechte eine Zinserhöhung nach § 12a oder § 46a
    Mietrechtsgesetz verlangen? Nein, diese Rechtsfolgen sind für den Übergang ausgeschlossen. Andere Gründe berührt das
    nicht.
    * @key 20002128/p140c/abs1 -/
def rechtsfolgen12a46a (uebergangDurchVereinigung : Bool) : Wertung := if uebergangDurchVereinigung then .nein else .offen

/-- § 140b Abs 2 Satz 1: Satzung, Entwicklungs- und Organisationsplan der Nachfolgerin sind längstens binnen drei Jahren ab
    dem Wirksamwerden zu beschließen und zu verlautbaren.
    * @key 20002128/p140b/abs2/satz1 -/
def neueRegelungenRechtzeitig (wirksam verlautbart : Datum) : Wertung :=
  if verlautbart.lt wirksam then .offen else rechtzeitigMitOderOhneVerschiebung (wirksam.plusJahre 3) verlautbart

/-- § 140b Abs 2 Satz 2: Bis die neuen Regelungen beschlossen sind, längstens aber bis zum Ende der drei Jahre, bleiben die
    vorläufigen in Geltung. Nach drei Jahren ohne Beschluss sagt das Gesetz nichts (`offen`).
    * @key 20002128/p140b/abs2/satz2 -/
def vorlaeufigeGelten (wirksam tag : Datum) (neueBeschlossen : Bool) : Wertung :=
  if tag.lt wirksam || neueBeschlossen then .offen
  else if tag.le (wirksam.plusJahre 3) then .ja else .offen

/-- § 140d Abs 1: Beamtinnen und Beamte, die am Vortag einer beteiligten Universität nach § 125 Abs 2 angehören, gehören ab dem
    folgenden Tag für die Dauer des Dienststands dem Amt der Nachfolgerin an, solange sie nicht zu einer anderen
    Bundesdienststelle versetzt werden.
    * @key 20002128/p140d/abs1 -/
def beamtenUeberleitung (amVortagNach125Abs2 imDienststand versetzt : Bool) : Wertung :=
  if amVortagNach125Abs2 && imDienststand && !versetzt then .ja else .offen

/-- Was das Personalrecht der Vereinigung anordnet. -/
inductive Personalfolge where
  /-- Betriebsübergang nach § 3 AVRAG. -/
  | betriebsuebergang
  /-- Dazu gilt § 126 Abs 4 weiter (Vertragsbedienstetenrecht als Vertragsinhalt). -/
  | betriebsuebergangMit126Abs4
  /-- Kein Arbeitsverhältnis zu einer beteiligten Universität: diese Sätze sagen nichts. -/
  | offen
  deriving DecidableEq, Repr

/-- § 140d Abs 2: Für Arbeitnehmerinnen und Arbeitnehmer der beteiligten Universitäten gilt die Vereinigung als
    Betriebsübergang (AVRAG und ArbVG). Wer nach § 126 Abs 1 übergeleitet wurde und am Vortag keinem Kollektivvertrag nach
    § 108 unterliegt, für den gilt § 126 Abs 4 weiter.
    * @key 20002128/p140d/abs2/satz1
    * @key 20002128/p140d/abs2/satz2
    * @key 20002128/p140d/abs2/satz3 -/
def personalfolge (arbeitnehmerBeteiligterUni nach126Abs1Uebergeleitet unterliegtKv108 : Bool) : Personalfolge :=
  if !arbeitnehmerBeteiligterUni then .offen
  else if nach126Abs1Uebergeleitet && !unterliegtKv108 then .betriebsuebergangMit126Abs4 else .betriebsuebergang

/-- § 140d Abs 3: Als von welcher Universität verliehen gilt eine Lehrbefugnis? Ab der Vereinigung als von der Nachfolgerin,
    wenn sie eine beteiligte Universität verliehen hat.
    * @key 20002128/p140d/abs3 -/
def lehrbefugnisGiltAlsVonNachfolgerin (vonBeteiligterVerliehen : Bool) (wirksam tag : Datum) : Wertung :=
  if vonBeteiligterVerliehen && wirksam.le tag then .ja else .offen

/-- § 140e Abs 1 Satz 2: Die vereinigten Betriebsräte sind längstens binnen eines Jahres ab dem Wirksamwerden neu zu wählen.
    * @key 20002128/p140e/abs1/satz1
    * @key 20002128/p140e/abs1/satz2 -/
def neuwahlRechtzeitig (wirksam wahl : Datum) : Wertung :=
  if wahl.lt wirksam then .offen else rechtzeitigMitOderOhneVerschiebung (wirksam.plusJahre 1) wahl

/-- § 140e Abs 1 Satz 3: Bis wann dauert die Funktionsperiode der vereinigten Betriebsräte? Ab dem Wirksamwerden der
    Vereinigung bis zur Konstituierung der neu gewählten. Vor dem Wirksamwerden `offen`.
    * @key 20002128/p140e/abs1/satz3 -/
def alterBetriebsratImAmt (wirksam : Datum) (neuKonstituiert : Option Datum) (tag : Datum) : Wertung :=
  if tag.lt wirksam then .offen
  else match neuKonstituiert with
    | none => .ja
    | some k => if tag.lt k then .ja else .nein

/-- § 140e Abs 2: Für die Betriebsvereinbarungen der beteiligten Universitäten gilt § 31 Abs 7 ArbVG; die Weitergeltung
    rechnet `ArbVG.Betriebsvereinbarung97` für die Aufnahme in einen anderen Betrieb.
    * @key 20002128/p140e/abs2 -/
def betriebsvereinbarungGiltWeiter (aufnehmendRegelt : Wertung) : Wertung :=
  ArbVG.Betriebsvereinbarung97.geltungNachUmstrukturierung .aufnahme aufnehmendRegelt

/-- § 140f: Die Studien gelten an der Nachfolgerin als eingerichtet, die Curricula und Grade des Tages des Wirksamwerdens
    bleiben. Betroffen sind die an den beteiligten Universitäten eingerichteten Diplom-, Bachelor-, Master- und
    Doktoratsstudien.
    * @key 20002128/p140f/t1/satz1
    * @key 20002128/p140f/t1/satz2
    * @key 20002128/p140f/t1/satz3 -/
def studienFortfuehrung (diplomBachelorMasterOderDoktorat anBeteiligterEingerichtet : Bool) : Wertung :=
  if diplomBachelorMasterOderDoktorat && anBeteiligterEingerichtet then .ja else .offen

/-- Art der Gebühr oder Abgabe. -/
inductive Abgabe where
  | gerichtsgebuehr
  | justizverwaltungsgebuehr
  | andere
  deriving DecidableEq, Repr

/-- § 140g: Ist die Gebühr oder Abgabe befreit? Alle durch die Vereinigung entstehenden sind es, ausgenommen Gerichts- und
    Justizverwaltungsgebühren. Entsteht sie nicht durch die Vereinigung, sagt § 140g nichts.
    * @key 20002128/p140g/t1/satz1
    * @key 20002128/p140g/t1/satz2 -/
def abgabenbefreit (a : Abgabe) (durchVereinigungEntstanden beteiligtOderNachfolgerin : Bool) : Wertung :=
  if !(durchVereinigungEntstanden && beteiligtOderNachfolgerin) then .offen
  else if a == .andere then .ja else .nein

/-- § 140h: Ein zivilrechtlicher Vertrag zwischen Nachfolgerin und beteiligter Universität erlischt mit dem Wirksamwerden
    (Vereinigung von Gläubiger und Schuldner, § 1445 Abs 1 ABGB).
    * @key 20002128/p140h/t1 -/
def vertragErloschen (zivilrechtlich zwischenNachfolgerinUndBeteiligter : Bool) (wirksam tag : Datum) : Wertung :=
  if zivilrechtlich && zwischenNachfolgerinUndBeteiligter && wirksam.le tag then .ja else .offen

/-- **Personal, Positionen und Abgaben.** -/
theorem uni_vereinigung_personal :
    medizinischeFakultaetEinzurichten true false = .ja ∧ medizinischeFakultaetEinzurichten true true = .offen ∧
    medizinischeFakultaetEinzurichten false false = .offen ∧ gehtUeber .leistungsvereinbarung true = .ja ∧
    gehtUeber .mietrecht true = .ja ∧ gehtUeber .pachtOderLeihvertrag true = .ja ∧ gehtUeber .anderes true = .offen ∧
    gehtUeber .mietrecht false = .offen ∧ rechtsfolgen12a46a true = .nein ∧ rechtsfolgen12a46a false = .offen ∧
    beamtenUeberleitung true true false = .ja ∧ beamtenUeberleitung true true true = .offen ∧
    beamtenUeberleitung true false false = .offen ∧ beamtenUeberleitung false true false = .offen ∧
    personalfolge true true false = .betriebsuebergangMit126Abs4 ∧ personalfolge true true true = .betriebsuebergang ∧
    personalfolge true false false = .betriebsuebergang ∧ personalfolge false true false = .offen ∧
    studienFortfuehrung true true = .ja ∧ studienFortfuehrung false true = .offen ∧ studienFortfuehrung true false = .offen ∧
    abgabenbefreit .andere true true = .ja ∧ abgabenbefreit .gerichtsgebuehr true true = .nein ∧
    abgabenbefreit .justizverwaltungsgebuehr true true = .nein ∧ abgabenbefreit .andere false true = .offen ∧
    abgabenbefreit .andere true false = .offen ∧ betriebsvereinbarungGiltWeiter .nein = .ja ∧
    betriebsvereinbarungGiltWeiter .ja = .nein ∧ betriebsvereinbarungGiltWeiter .offen = .offen := by decide

/-- **Fristen und Zeitpunkte.** Wirksamwerden am 1. Jänner 2030: drei Jahre enden am 1. Jänner 2033 (Feiertag, Samstag),
    ein Jahr am 1. Jänner 2031. -/
theorem uni_vereinigung_fristen :
    neueRegelungenRechtzeitig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = .ja ∧ neueRegelungenRechtzeitig ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ = .nein ∧ neueRegelungenRechtzeitig ⟨2027, 3, 3⟩ ⟨2030, 3, 4⟩ = .offen ∧
    neueRegelungenRechtzeitig ⟨2027, 3, 1⟩ ⟨2030, 3, 5⟩ = .nein ∧ neueRegelungenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    vorlaeufigeGelten ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ false = .ja ∧ vorlaeufigeGelten ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ false = .ja ∧
    vorlaeufigeGelten ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ false = .offen ∧ vorlaeufigeGelten ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ false = .offen ∧
    vorlaeufigeGelten ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ true = .offen ∧
    neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧ neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 6⟩ = .nein ∧
    neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    alterBetriebsratImAmt ⟨2027, 3, 1⟩ none ⟨2028, 1, 1⟩ = .ja ∧
    alterBetriebsratImAmt ⟨2027, 3, 1⟩ (some ⟨2028, 1, 10⟩) ⟨2028, 1, 9⟩ = .ja ∧
    alterBetriebsratImAmt ⟨2027, 3, 1⟩ (some ⟨2028, 1, 10⟩) ⟨2028, 1, 10⟩ = .nein ∧
    alterBetriebsratImAmt ⟨2027, 3, 1⟩ none ⟨2027, 3, 1⟩ = .ja ∧
    alterBetriebsratImAmt ⟨2027, 3, 1⟩ none ⟨2027, 2, 28⟩ = .offen ∧
    lehrbefugnisGiltAlsVonNachfolgerin true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    lehrbefugnisGiltAlsVonNachfolgerin true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    lehrbefugnisGiltAlsVonNachfolgerin false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    vertragErloschen true true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ vertragErloschen true true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    vertragErloschen false true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    vertragErloschen true false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.UG.Vereinigung
