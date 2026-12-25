import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Rekurs
import AustrianLawLean.AussStrG.Durchsetzung
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Anerkennung, Vollstreckbarerklärung und Durchsetzung ausländischer Schutzentscheidungen (§§ 131a bis 131g AußStrG)

Was mit ausländischen Entscheidungen und Maßnahmen zum Schutz Erwachsener in Österreich geschieht. Zwei Wege: eine **Entscheidung** aus einem Staat, der **nicht** Vertragsstaat des Haager Erwachsenenschutzübereinkommens ist
(§ 131a Z 1), und eine **Maßnahme** nach dem Übereinkommen (§ 131a Z 2); deren Voraussetzungen richten sich nach dem Übereinkommen und sind hier Eingabe mit Fundstelle. **Ab wann:** seit 1. November 2013 (§ 207j; der Abschnitt gilt auch für Entscheidungen
und anhängige Verfahren von vorher); für frühere Tage ‚none‘. §§ 131b und 131e lauteten am 15. Jänner 2014 (`NOR40154218`, `NOR40154221`) und am 15. Juli 2018 (`NOR40192629`, `NOR40192631`) der Sache nach wie heute; geändert haben sich die Bezeichnungen (früher ‚Sachwalterschaft für behinderte Personen‘) und in § 131b Abs 4 die Zitate, deshalb rechnet das Modell sie ab 1. November 2013. Die allgemeine Rekursfrist und der Kostenersatz stehen in `AussStrG.Rekurs` und
`AussStrG.Kostenersatz`, die Zwangsmittel in `AussStrG.Durchsetzung`.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 131a (`NOR40192628`), § 131b (`NOR40245815`), § 131c (`NOR40192630`), § 131d (`NOR40154220`), § 131e (`NOR40192631`), § 131f (`NOR40154222`), § 131g (`NOR40192632`).

Zitate:
* **§ 131a AußStrG:**
  * § 131a Satz 1: „Dieser Abschnitt regelt“
  * § 131a Z 1 Satz 1: „das Verfahren und die Voraussetzungen zur Anerkennung und Vollstreckbarerklärung von Entscheidungen zum Schutz von Erwachsenen aus einem Staat, der nicht Vertragsstaat des Übereinkommens über den internationalen Schutz von Erwachsenen ist, insbesondere über“
  * § 131a Z 1 lit a: „die Bestellung, Umbestellung oder Enthebung eines endgültigen oder einstweiligen gesetzlichen Vertreters für Erwachsene sowie die Änderung dessen Wirkungskreises,“
  * § 131a Z 1 lit b: „den Entzug oder die Einschränkung ihrer Geschäftsfähigkeit wegen einer psychischen Krankheit oder vergleichbaren Beeinträchtigung der Entscheidungsfähigkeit,“
  * § 131a Z 1 lit c: „ihre Vermögensangelegenheiten, soweit sie in den Wirkungskreis des gesetzlichen Vertreters fallen, wie die Überwachung und Sicherung des Vermögens sowie die Gewährung von Entgelt, Entschädigung für persönliche Bemühungen und Aufwandersatz eines gesetzlichen Vertreters, oder“
  * § 131a Z 1 lit d: „die pflegschaftsgerichtliche Genehmigung von Handlungen eines gesetzlichen Vertreters,“
  * § 131a Z 2: „das Verfahren zur Anerkennung und Vollstreckbarerklärung von Maßnahmen zum Schutz von Erwachsenen nach dem Übereinkommen über den internationalen Schutz von Erwachsenen sowie die Durchsetzung solcher Maßnahmen zum Schutz der Person.“
* **§ 131b AußStrG:**
  * § 131b Abs 1: „Die Voraussetzungen der Anerkennung einer Maßnahme zum Schutz eines Erwachsenen (§ 131a Z 2) richten sich nach dem Übereinkommen über den internationalen Schutz von Erwachsenen.“
  * § 131b Abs 2: „Eine Entscheidung zum Schutz eines Erwachsenen (§ 131a Z 1) wird in Österreich anerkannt, wenn kein Grund zur Verweigerung der Anerkennung vorliegt.“
  * § 131b Abs 3: „Die Anerkennung kann als Vorfrage selbständig beurteilt werden, ohne dass es eines besonderen Verfahrens bedarf.“
  * § 131b Abs 4 Satz 1: „Die Anerkennung der Entscheidung zum Schutz eines Erwachsenen (§ 131a Z 1) ist zu verweigern, wenn“
  * § 131b Abs 4 Z 1: „sie den Grundwertungen der österreichischen Rechtsordnung (ordre public) offensichtlich widerspricht oder“
  * § 131b Abs 4 Z 2: „das rechtliche Gehör der betroffenen Person nicht gewahrt wurde oder“
  * § 131b Abs 4 Z 3: „die Entscheidung mit einer späteren österreichischen Maßnahme zum Schutz eines Erwachsenen (§ 131a Z 2) oder einer späteren Entscheidung zum Schutz eines Erwachsenen (§ 131a Z 1), die die Voraussetzungen für eine Anerkennung in Österreich erfüllt, unvereinbar ist oder“
  * § 131b Abs 4 Z 4: „die erkennende Behörde bei Anwendung österreichischen Rechts für die Entscheidung international nicht zuständig gewesen wäre.“
* **§ 131c AußStrG:**
  * § 131c Abs 1: „Die Anerkennung einer Entscheidung zum Schutz eines Erwachsenen (§ 131a Z 1) und einer Maßnahme zum Schutz eines Erwachsenen (§ 131a Abs. 2) in einem selbständigen Verfahren kann beantragen, wer ein rechtliches Interesse daran hat.“
  * § 131c Abs 2 Satz 1: „Dem Antrag sind eine Ausfertigung der Entscheidung, ein Nachweis ihrer Rechtskraft oder vorläufigen Wirksamkeit sowie ein Nachweis über die Wahrung des rechtlichen Gehörs der betroffenen Person anzuschließen.“
  * § 131c Abs 2 Satz 2: „Das Gericht kann sich mit gleichwertigen Urkunden begnügen oder die Parteien von der Vorlage der Urkunden befreien, wenn es eine weitere Klärung nicht für erforderlich hält.“
  * § 131c Abs 3 Satz 1: „Richtet sich ein Rekurs gegen eine Entscheidung erster Instanz, so beträgt die Frist für Rekurs und Rekursbeantwortung einen Monat.“
  * § 131c Abs 3 Satz 2: „Befindet sich der gewöhnliche Aufenthalt einer Partei im Ausland und stellt ein Rekurs oder eine Rekursbeantwortung ihre erste Möglichkeit dar, sich am Verfahren zu beteiligen, so beträgt die Frist für den Rekurs oder die Rekursbeantwortung für sie zwei Monate.“
  * § 131c Abs 4: „Ein Kostenersatz findet nicht statt.“
  * § 131c Abs 5 Satz 1: „Ist die ausländische Entscheidung zum Schutz eines Erwachsenen (§ 131a Z 1) oder die Maßnahme zum Schutz eines Erwachsenen (§ 131a Z 2) nach den Vorschriften des Ursprungsstaats noch nicht rechtskräftig, so kann auf Antrag einer Partei das Verfahren zur Anerkennung bis zum Eintritt der Rechtskraft unterbrochen werden.“
  * § 131c Abs 5 Satz 2: „Erforderlichenfalls kann einer Partei eine Frist für die Bekämpfung der ausländischen Entscheidung gesetzt werden.“
  * § 131c Abs 6 Satz 1: „Die Verständigungspflichten des § 126 Abs. 1 und 2 sowie des § 128 Abs. 1 sind in Verfahren über die Anerkennung entsprechender Entscheidungen anzuwenden.“
  * § 131c Abs 6 Satz 2: „§ 130 Abs. 3 sowie § 128 Abs. 1 sind in Verfahren über die Anerkennung und die Nichtanerkennung entsprechender Entscheidungen anzuwenden.“
* **§ 131d AußStrG:**
  * § 131d: „Die §§ 131b und 131c sind auf Anträge, mit denen die Nichtanerkennung geltend gemacht wird, entsprechend anzuwenden.“
* **§ 131e AußStrG:**
  * § 131e Abs 1: „Entscheidungen zum Schutz eines Erwachsenen (§ 131a Z 1) und Maßnahmen zum Schutz Erwachsener (§ 131a Z 2) können nur vollstreckt werden, wenn sie vom Gericht für Österreich für vollstreckbar erklärt wurden.“
  * § 131e Abs 2: „Die Voraussetzungen der Vollstreckbarerklärung einer Maßnahme zum Schutz Erwachsener (§ 131a Z 2) richten sich nach dem Übereinkommen über den internationalen Schutz von Erwachsenen.“
  * § 131e Abs 3 Satz 1: „Eine Entscheidung zum Schutz eines Erwachsenen (§ 131a Z 1) ist für vollstreckbar zu erklären, wenn sie nach dem Recht des Ursprungsstaats vollstreckbar ist und kein Grund für die Verweigerung der Vollstreckbarerklärung vorliegt.“
  * § 131e Abs 3 Satz 2: „Für die Verweigerung der Vollstreckbarerklärung gilt § 131b Abs. 4 sinngemäß.“
* **§ 131f AußStrG:**
  * § 131f Abs 1: „Dem Antrag auf Vollstreckbarerklärung sind neben den in § 131c Abs. 2 genannten Urkunden ein Nachweis über die Vollstreckbarkeit der Entscheidung nach dem Recht des Ursprungsstaats anzuschließen.“
  * § 131f Abs 2: „Für das weitere Verfahren zur Vollstreckbarerklärung gilt § 131c Abs. 3 bis 6 sinngemäß.“
  * § 131f Abs 3 Satz 1: „Die Vollstreckung kann, soweit eine solche im Verfahren außer Streitsachen erfolgt, zugleich mit der Vollstreckbarerklärung beantragt werden.“
  * § 131f Abs 3 Satz 2: „Das Gericht hat über beide Anträge zugleich zu entscheiden.“
* **§ 131g AußStrG:**
  * § 131g Abs 1: „Soweit eine ausländische Maßnahme zum Schutz der Person eines Erwachsenen (§ 131a Z 2) zwangsweise durchzusetzen ist, ist eine Vollstreckung nach der Exekutionsordnung, RGBl. Nr. 79/1896, ausgeschlossen.“
  * § 131g Abs 2 Satz 1: „Das Gericht hat auf Antrag oder von Amts wegen angemessene Zwangsmittel nach § 79 Abs. 2 anzuordnen.“
  * § 131g Abs 2 Satz 2: „Das Gericht kann Entscheidungen, die nicht das Recht auf persönliche Kontakte betreffen, auch durch Anwendung angemessenen unmittelbaren Zwanges vollziehen.“
  * § 131g Abs 3: „Das Gericht kann von der Fortsetzung der Durchsetzung auch von Amts wegen nur absehen, wenn und solange sie das Wohl des schutzbedürftigen Erwachsenen gefährdet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (OGH und Untergerichte), mit Text: zu §§ 131a bis 131g keine Rechtssätze. VwGH nicht abgefragt; VfGH abgefragt (Rechtssätze je Norm, 23. Dezember 2026): keine Treffer, keine Aufhebung.

## Spannungen

**Wortlautfragen.**
* § 131c Abs 1 nennt für Maßnahmen ‚§ 131a Abs. 2‘; § 131a hat keine Absätze. Gemeint ist Z 2 (siehe Befunde).
* § 131g Abs 2 Satz 2: unmittelbarer Zwang ist für Entscheidungen über persönliche Kontakte ausgeschlossen; § 110 Abs 3 (Kinder) regelt den Zwang anders.

## Befunde

* **§ 131c Abs 1 verweist für die Maßnahmen auf ‚§ 131a Abs. 2‘, den es nicht gibt; gelesen wird § 131a Z 2.**
* **Die Frist für Rekurs und Beantwortung beträgt einen Monat, für eine Partei im Ausland, die sich erst damit beteiligen kann, zwei (`ausstr_frist131c`).**
* **Ein Vertragsstaat führt in den Weg der Maßnahme: Ob anerkannt wird, entscheidet dann das Übereinkommen (`ausstr_anerkennung131b`).**

## Annahmen

* ‚Offensichtlich‘, ‚gewahrt‘, ‚unvereinbar‘, die internationale Zuständigkeit und die Gefährdung des Wohls sind Wertungen.
* Die Monatsfrist läuft nach § 23 ab der Zustellung an die jeweilige Partei.

## Nicht modelliert

* Die Voraussetzungen der Anerkennung und Vollstreckbarerklärung einer Maßnahme nach dem Haager Erwachsenenschutzübereinkommen (§§ 131b Abs 1, 131e Abs 2): Eingabe `HesueBefund` mit Fundstelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 131a bis 131g AußStrG (ausländische Schutzentscheidungen: Anerkennung, Vollstreckbarerklärung, Durchsetzung) | `ausstr_anerkennung131b`, `ausstr_frist131c`, `ausstr_durchsetzung131g`

namespace AustrianLawLean.AussStrG.SchutzentscheidungenAusland

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.AussStrG.Fristen (monatsfrist23)
open AustrianLawLean.AussStrG.Rekurs (Eigenfrist46)
open AustrianLawLean.AussStrG.Durchsetzung (Zwangsmittel79 Pflichtart79 zwangsmittelZulaessig79)
open AustrianLawLean.AussStrG.Geltung (nurAb fassungAb131a)

/-- Die Sache, um die es geht (§ 131a). -/
inductive Art131a where
  /-- Entscheidung aus einem Nichtvertragsstaat (Z 1). -/
  | entscheidung
  /-- Maßnahme nach dem Haager Erwachsenenschutzübereinkommen (Z 2). -/
  | massnahme
  deriving DecidableEq, Repr

/-- Der Gegenstand der Entscheidung (§ 131a Z 1 lit a bis d, beispielhaft ‚insbesondere‘). -/
inductive Gegenstand131a where
  | vertreterBestellungOderAenderung
  | geschaeftsfaehigkeit
  | vermoegensangelegenheiten
  | genehmigung
  | anderer
  deriving DecidableEq, Repr

/-- **§ 131a Z 1:** Fällt der Gegenstand ausdrücklich darunter? Die vier genannten ja; ein anderer bleibt offen („insbesondere“).
    * @key 20003047/p131a/z1/lita
    * @key 20003047/p131a/z1/litb
    * @key 20003047/p131a/z1/litc
    * @key 20003047/p131a/z1/litd -/
def genannterGegenstand (tag : Datum) : Gegenstand131a → Option Ausgang
  | .anderer => nurAb fassungAb131a tag .offen
  | _ => nurAb fassungAb131a tag .besteht

/-- **§ 131a:** Welcher Weg? Für einen Vertragsstaat die Maßnahme (Z 2), sonst die Entscheidung (Z 1); ist es offen, ‚none‘.
    * @key 20003047/p131a/t1/satz1
    * @key 20003047/p131a/z1/satz1
    * @key 20003047/p131a/z2 -/
def art131a (tag : Datum) (ursprungsstaatVertragsstaat : Wertung) : Option Art131a :=
  (nurAb fassungAb131a tag ()).bind fun _ =>
    match ursprungsstaatVertragsstaat with | .ja => some .massnahme | .nein => some .entscheidung | .offen => none

/-- Das Ergebnis der Prüfung nach dem Übereinkommen (außerhalb des Modells), mit Fundstelle. -/
structure HesueBefund where
  anerkennungsfaehig : Wertung
  belegstelle : String
  deriving DecidableEq, Repr

/-- Die Tatsachen zu den Gründen nach § 131b Abs 4. -/
structure Gruende131b where
  /-- Offensichtlicher Widerspruch zum ordre public (Z 1). -/
  ordrePublic : Wertung
  /-- Das Gehör der betroffenen Person wurde nicht gewahrt (Z 2). -/
  gehoerVerletzt : Wertung
  /-- Unvereinbar mit einer späteren österreichischen Maßnahme oder späteren anerkennungsfähigen Entscheidung (Z 3). -/
  unvereinbar : Wertung
  /-- Die Behörde wäre bei Anwendung österreichischen Rechts nicht international zuständig gewesen (Z 4). -/
  unzustaendig : Wertung

/-- **§ 131b Abs 4:** Liegt ein Grund zur Verweigerung vor? Einer der vier genügt.
    * @key 20003047/p131b/abs4/satz1
    * @key 20003047/p131b/abs4/z1
    * @key 20003047/p131b/abs4/z2
    * @key 20003047/p131b/abs4/z3
    * @key 20003047/p131b/abs4/z4 -/
def grundZurVerweigerung131b (g : Gruende131b) : Wertung :=
  Wertung.oder g.ordrePublic (Wertung.oder g.gehoerVerletzt (Wertung.oder g.unvereinbar g.unzustaendig))

/-- **§ 131b Abs 1 und 2:** Wird in Österreich anerkannt? Die Maßnahme nach dem Übereinkommen (`befund`), die Entscheidung, wenn kein Grund nach Abs 4 vorliegt.
    * @key 20003047/p131b/abs1
    * @key 20003047/p131b/abs2 -/
def anerkannt131b (tag : Datum) (art : Art131a) (befund : HesueBefund) (g : Gruende131b) : Option Ausgang :=
  nurAb fassungAb131a tag
    (match (match art with | .massnahme => befund.anerkennungsfaehig | .entscheidung => Wertung.nicht (grundZurVerweigerung131b g)) with
     | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 131b Abs 3:** Kann die Anerkennung als Vorfrage ohne besonderes Verfahren beurteilt werden? Ja.
    * @key 20003047/p131b/abs3 -/
def vorfrage131b (tag : Datum) : Option Ausgang := nurAb fassungAb131a tag .besteht

/-- **§ 131c Abs 1:** Wer kann die Anerkennung in einem selbständigen Verfahren beantragen? Wer ein rechtliches Interesse hat (für Entscheidung und Maßnahme; der Verweis auf ‚§ 131a Abs. 2‘ ist als Z 2 gelesen).
    * @key 20003047/p131c/abs1 -/
def antragsbefugt131c (tag : Datum) (rechtlichesInteresse : Wertung) : Option Ausgang :=
  nurAb fassungAb131a tag (match rechtlichesInteresse with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- Die Beilagen eines Antrags. -/
structure Beilagen131c where
  ausfertigung : Bool
  /-- Nachweis der Rechtskraft oder vorläufigen Wirksamkeit. -/
  rechtskraftNachweis : Bool
  /-- Nachweis des Gehörs. -/
  gehoerNachweis : Bool
  /-- Das Gericht begnügt sich mit gleichwertigen Urkunden oder befreit von der Vorlage (keine weitere Klärung erforderlich). -/
  erleichterung : Bool

/-- **§ 131c Abs 2:** Sind die Beilagen vollständig (oder befreit)?
    * @key 20003047/p131c/abs2/satz1
    * @key 20003047/p131c/abs2/satz2 -/
def beilagenVollstaendig131c (tag : Datum) (b : Beilagen131c) : Option Bool :=
  nurAb fassungAb131a tag (b.erleichterung || (b.ausfertigung && b.rechtskraftNachweis && b.gehoerNachweis))

/-- Die Lage einer Partei für die Rekursfrist. -/
structure Rekurslage131c where
  gewoehnlicherAufenthaltImAusland : Bool
  /-- Der Rekurs oder die Beantwortung ist ihre erste Möglichkeit, sich zu beteiligen. -/
  ersteBeteiligungsmoeglichkeit : Wertung

/-- **§ 131c Abs 3:** Ein Monat, zwei Monate, wenn die Partei im Ausland lebt und erstmals beteiligt sein kann.
    * @key 20003047/p131c/abs3/satz1
    * @key 20003047/p131c/abs3/satz2 -/
def rekursmonate131c (l : Rekurslage131c) : Wertung := Wertung.und (Wertung.ofBool l.gewoehnlicherAufenthaltImAusland) l.ersteBeteiligungsmoeglichkeit

/-- **§ 131c Abs 3 mit § 23 und § 46 Abs 1:** Die eigene Frist für das Rekursmodul (Rekurs und Beantwortung, jeweils ab der eigenen Zustellung `zustellung`); gegen eine Entscheidung zweiter Instanz keine eigene. Ist offen, ob zwei
    Monate gelten, und führen beide zum selben Ende, steht es fest, sonst `unbekannt`. War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1 -/
def eigenfrist131c (k : Fristkalender) (zustellung : Datum) (l : Rekurslage131c) (gegenEntscheidungErsterInstanz : Bool) : Eigenfrist46 :=
  if !gegenEntscheidungErsterInstanz then .keine
  else
    let eins := letzterTag (fun a => monatsfrist23 k (Datum.ofTag a) 1) zustellung.toTag
    let zwei := letzterTag (fun a => monatsfrist23 k (Datum.ofTag a) 2) zustellung.toTag
    match rekursmonate131c l with
    | .nein => .endet eins
    | .ja => .endet zwei
    | .offen => if eins = zwei then .endet eins else .unbekannt

/-- **§ 131c Abs 4:** Findet Kostenersatz statt? Nein, in Verfahren über die Anerkennung, Nichtanerkennung und Vollstreckbarerklärung (§ 131d, § 131f Abs 2).
    * @key 20003047/p131c/abs4 -/
def kostenersatz131c (tag : Datum) : Option Ausgang := nurAb fassungAb131a tag .ausgeschlossen

/-- **§ 131c Abs 5:** Kann das Verfahren bis zur Rechtskraft unterbrochen werden? Auf Antrag einer Partei, solange nach dem Ursprungsstaat nicht rechtskräftig (‚kann‘).
    * @key 20003047/p131c/abs5/satz1 -/
def unterbrechung131c (tag : Datum) (rechtskraeftigImUrsprungsstaat antragEinerPartei : Bool) : Option Ausgang :=
  nurAb fassungAb131a tag (if !rechtskraeftigImUrsprungsstaat && antragEinerPartei then .besteht else .nichtGeregelt)

/-- **§ 131c Abs 5 Satz 2:** Darf einer Partei eine Frist für die Bekämpfung der ausländischen Entscheidung gesetzt werden? Erforderlichenfalls (‚kann‘).
    * @key 20003047/p131c/abs5/satz2 -/
def fristsetzung131c (tag : Datum) (erforderlich : Wertung) : Option Ausgang :=
  nurAb fassungAb131a tag (match erforderlich with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- Welche Pflicht aus § 131c Abs 6. -/
inductive Pflicht131c where
  /-- Verständigung nach § 126 Abs 1 und 2 sowie § 128 Abs 1 (Anerkennung). -/
  | verstaendigungNach126
  /-- Auskunft nach § 130 Abs 3 und § 128 Abs 1 (Anerkennung und Nichtanerkennung). -/
  | auskunftNach130
  deriving DecidableEq, Repr

/-- **§ 131c Abs 6:** Ist die Pflicht anzuwenden? Die Verständigung in Anerkennungsverfahren, die Auskunft auch bei der Nichtanerkennung.
    * @key 20003047/p131c/abs6/satz1
    * @key 20003047/p131c/abs6/satz2 -/
def pflichtAnwendbar131c (tag : Datum) (p : Pflicht131c) (nichtanerkennung : Bool) : Option Ausgang :=
  nurAb fassungAb131a tag (if nichtanerkennung && p == .verstaendigungNach126 then .nichtGeregelt else .besteht)

/-- **§ 131d:** Gelten §§ 131b und 131c für Anträge auf Nichtanerkennung entsprechend? Ja.
    * @key 20003047/p131d/t1 -/
def entsprechend131d (tag : Datum) (antragAufNichtanerkennung : Bool) : Option Ausgang :=
  nurAb fassungAb131a tag (if antragAufNichtanerkennung then .besteht else .nichtGeregelt)

/-- **§ 131e Abs 1:** Darf ohne Vollstreckbarerklärung vollstreckt werden? Nein.
    * @key 20003047/p131e/abs1 -/
def vollstreckung131e (tag : Datum) (fuerVollstreckbarErklaert : Bool) : Option Ausgang :=
  nurAb fassungAb131a tag (if fuerVollstreckbarErklaert then .nichtGeregelt else .ausgeschlossen)

/-- **§ 131e Abs 2 und 3:** Ist für vollstreckbar zu erklären? Die Maßnahme nach dem Übereinkommen (`befund`); die Entscheidung, wenn sie nach dem Ursprungsrecht vollstreckbar ist und kein Grund nach § 131b Abs 4 vorliegt.
    * @key 20003047/p131e/abs2
    * @key 20003047/p131e/abs3/satz1
    * @key 20003047/p131e/abs3/satz2 -/
def vollstreckbarErklaeren131e (tag : Datum) (art : Art131a) (befund : HesueBefund) (imUrsprungsstaatVollstreckbar : Wertung) (g : Gruende131b) : Option Ausgang :=
  nurAb fassungAb131a tag
    (match (match art with
        | .massnahme => befund.anerkennungsfaehig
        | .entscheidung => Wertung.und imUrsprungsstaatVollstreckbar (Wertung.nicht (grundZurVerweigerung131b g))) with
     | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 131f Abs 1:** Sind die Beilagen zur Vollstreckbarerklärung vollständig? Die Urkunden des § 131c Abs 2 und der Nachweis der Vollstreckbarkeit.
    * @key 20003047/p131f/abs1 -/
def beilagenVollstreckbarerklaerung (tag : Datum) (b : Beilagen131c) (nachweisVollstreckbarkeit : Bool) : Option Bool :=
  (beilagenVollstaendig131c tag b).map (· && nachweisVollstreckbarkeit)

/-- Die Absätze des § 131c. -/
inductive Absatz131c where
  | abs1 | abs2 | abs3 | abs4 | abs5 | abs6
  deriving DecidableEq, Repr

/-- **§ 131f Abs 2:** Gilt der Absatz des § 131c im weiteren Verfahren zur Vollstreckbarerklärung sinngemäß? Die Abs 3 bis 6; die Beilagen (Abs 2) verlangt § 131f Abs 1, den Abs 1 nennt Abs 2 nicht.
    * @key 20003047/p131f/abs2 -/
def sinngemaess131f (tag : Datum) : Absatz131c → Option Ausgang
  | .abs1 | .abs2 => nurAb fassungAb131a tag .nichtGeregelt
  | _ => nurAb fassungAb131a tag .besteht

/-- **§ 131f Abs 3:** Ist über Vollstreckbarerklärung und Vollstreckung zugleich zu entscheiden? Wenn die Vollstreckung im Verfahren außer Streitsachen erfolgt und zugleich beantragt wurde; erfolgt sie anders, kann sie nicht zugleich
    beantragt werden.
    * @key 20003047/p131f/abs3/satz1
    * @key 20003047/p131f/abs3/satz2 -/
def zugleichEntscheiden131f (tag : Datum) (vollstreckungImAusserstreit vollstreckungZugleichBeantragt : Bool) : Option Ausgang :=
  nurAb fassungAb131a tag
    (if !vollstreckungImAusserstreit then .ausgeschlossen else if vollstreckungZugleichBeantragt then .besteht else .nichtGeregelt)

/-- **§ 131g Abs 1:** Ist die Exekution nach der EO ausgeschlossen? Ja, soweit eine Maßnahme zum Schutz der Person zwangsweise durchzusetzen ist; für Entscheidungen aus Nichtvertragsstaaten sagt Abs 1 nichts.
    * @key 20003047/p131g/abs1 -/
def exekutionNachEo (tag : Datum) (art : Art131a) (schutzDerPerson : Bool) : Option Ausgang :=
  nurAb fassungAb131a tag (if art == .massnahme && schutzDerPerson then .ausgeschlossen else .nichtGeregelt)

/-- **§ 131g Abs 2 Satz 1:** Darf das Zwangsmittel angeordnet werden (auf Antrag oder von Amts wegen)? Wie nach § 79 Abs 2.
    * @key 20003047/p131g/abs2/satz1 -/
def zwangsmittel131g (tag : Datum) (m : Zwangsmittel79) (a : Pflichtart79) (angemessen : Wertung) : Option Ausgang :=
  nurAb fassungAb131a tag (zwangsmittelZulaessig79 m a angemessen)

/-- **§ 131g Abs 2 Satz 2:** Darf unmittelbarer Zwang angewendet werden? Wenn angemessen und die Entscheidung nicht das Recht auf persönliche Kontakte betrifft.
    * @key 20003047/p131g/abs2/satz2 -/
def unmittelbarerZwang131g (tag : Datum) (betrifftPersoenlicheKontakte : Bool) (angemessen : Wertung) : Option Ausgang :=
  nurAb fassungAb131a tag
    (if betrifftPersoenlicheKontakte then .ausgeschlossen else match angemessen with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 131g Abs 3:** Darf von der Fortsetzung der Durchsetzung abgesehen werden? Nur, wenn und solange sie das Wohl gefährdet.
    * @key 20003047/p131g/abs3 -/
def absehen131g (tag : Datum) (wohlGefaehrdet : Wertung) : Option Ausgang :=
  nurAb fassungAb131a tag (match wohlGefaehrdet with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

def keinGrund : Gruende131b := ⟨.nein, .nein, .nein, .nein⟩
def befundJa : HesueBefund := ⟨.ja, "Haager Erwachsenenschutzübereinkommen"⟩

theorem ausstr_art131a :
    art131a ⟨2026, 3, 1⟩ .ja = some .massnahme ∧ art131a ⟨2026, 3, 1⟩ .nein = some .entscheidung ∧ art131a ⟨2026, 3, 1⟩ .offen = none ∧
    art131a ⟨2013, 10, 31⟩ .ja = none ∧ genannterGegenstand ⟨2026, 3, 1⟩ .genehmigung = some .besteht ∧ genannterGegenstand ⟨2026, 3, 1⟩ .anderer = some .offen := by decide

theorem ausstr_anerkennung131b :
    anerkannt131b ⟨2026, 3, 1⟩ .entscheidung befundJa keinGrund = some .besteht ∧
    anerkannt131b ⟨2026, 3, 1⟩ .entscheidung befundJa { keinGrund with ordrePublic := .ja } = some .ausgeschlossen ∧
    anerkannt131b ⟨2026, 3, 1⟩ .entscheidung befundJa { keinGrund with gehoerVerletzt := .ja } = some .ausgeschlossen ∧
    anerkannt131b ⟨2026, 3, 1⟩ .entscheidung befundJa { keinGrund with unvereinbar := .ja } = some .ausgeschlossen ∧
    anerkannt131b ⟨2026, 3, 1⟩ .entscheidung befundJa { keinGrund with unzustaendig := .ja } = some .ausgeschlossen ∧
    anerkannt131b ⟨2026, 3, 1⟩ .entscheidung befundJa { keinGrund with unzustaendig := .offen } = some .offen ∧
    anerkannt131b ⟨2026, 3, 1⟩ .massnahme { befundJa with anerkennungsfaehig := .nein } keinGrund = some .ausgeschlossen ∧
    anerkannt131b ⟨2026, 3, 1⟩ .massnahme befundJa { keinGrund with ordrePublic := .ja } = some .besteht ∧
    anerkannt131b ⟨2022, 8, 31⟩ .entscheidung befundJa keinGrund = some .besteht ∧
    anerkannt131b ⟨2013, 11, 1⟩ .entscheidung befundJa keinGrund = some .besteht ∧
    anerkannt131b ⟨2013, 10, 31⟩ .entscheidung befundJa keinGrund = none := by decide

theorem ausstr_antrag131c :
    vorfrage131b ⟨2026, 3, 1⟩ = some .besteht ∧ antragsbefugt131c ⟨2026, 3, 1⟩ .ja = some .besteht ∧ antragsbefugt131c ⟨2026, 3, 1⟩ .nein = some .ausgeschlossen ∧
    beilagenVollstaendig131c ⟨2026, 3, 1⟩ ⟨true, true, true, false⟩ = some true ∧ beilagenVollstaendig131c ⟨2026, 3, 1⟩ ⟨false, true, true, false⟩ = some false ∧
    beilagenVollstaendig131c ⟨2026, 3, 1⟩ ⟨true, false, true, false⟩ = some false ∧ beilagenVollstaendig131c ⟨2026, 3, 1⟩ ⟨true, true, false, false⟩ = some false ∧
    beilagenVollstaendig131c ⟨2026, 3, 1⟩ ⟨false, false, false, true⟩ = some true ∧
    kostenersatz131c ⟨2026, 3, 1⟩ = some .ausgeschlossen ∧
    unterbrechung131c ⟨2026, 3, 1⟩ false true = some .besteht ∧ unterbrechung131c ⟨2026, 3, 1⟩ true true = some .nichtGeregelt ∧
    unterbrechung131c ⟨2026, 3, 1⟩ false false = some .nichtGeregelt ∧
    pflichtAnwendbar131c ⟨2026, 3, 1⟩ .verstaendigungNach126 false = some .besteht ∧ pflichtAnwendbar131c ⟨2026, 3, 1⟩ .verstaendigungNach126 true = some .nichtGeregelt ∧
    pflichtAnwendbar131c ⟨2026, 3, 1⟩ .auskunftNach130 true = some .besteht ∧
    fristsetzung131c ⟨2026, 3, 1⟩ .ja = some .besteht ∧ fristsetzung131c ⟨2026, 3, 1⟩ .nein = some .ausgeschlossen ∧
    fristsetzung131c ⟨2026, 3, 1⟩ .offen = some .offen ∧ fristsetzung131c ⟨2013, 10, 31⟩ .ja = none ∧ entsprechend131d ⟨2026, 3, 1⟩ true = some .besteht ∧
    entsprechend131d ⟨2026, 3, 1⟩ false = some .nichtGeregelt := by decide

/-- Zustellung am Montag, 2. März 2026: ein Monat endet am Donnerstag, 2. April; zwei Monate am Samstag, 2. Mai, also am Montag, 4. Mai. -/
theorem ausstr_frist131c :
    eigenfrist131c kalender2026 ⟨2026, 3, 2⟩ ⟨false, .nein⟩ true = .endet (tagNr 2026 4 2) ∧
    eigenfrist131c kalender2026 ⟨2026, 3, 2⟩ ⟨true, .ja⟩ true = .endet (tagNr 2026 5 4) ∧
    eigenfrist131c kalender2026 ⟨2026, 3, 2⟩ ⟨true, .nein⟩ true = .endet (tagNr 2026 4 2) ∧
    eigenfrist131c kalender2026 ⟨2026, 3, 2⟩ ⟨false, .ja⟩ true = .endet (tagNr 2026 4 2) ∧
    eigenfrist131c kalender2026 ⟨2026, 3, 2⟩ ⟨true, .offen⟩ true = .unbekannt ∧
    eigenfrist131c kalender2026 ⟨2026, 3, 2⟩ ⟨true, .ja⟩ false = .keine := by decide +kernel

theorem ausstr_vollstreckbar131e :
    vollstreckung131e ⟨2026, 3, 1⟩ false = some .ausgeschlossen ∧ vollstreckung131e ⟨2026, 3, 1⟩ true = some .nichtGeregelt ∧
    vollstreckbarErklaeren131e ⟨2026, 3, 1⟩ .entscheidung befundJa .ja keinGrund = some .besteht ∧
    vollstreckbarErklaeren131e ⟨2026, 3, 1⟩ .entscheidung befundJa .nein keinGrund = some .ausgeschlossen ∧
    vollstreckbarErklaeren131e ⟨2026, 3, 1⟩ .entscheidung befundJa .ja { keinGrund with ordrePublic := .ja } = some .ausgeschlossen ∧
    vollstreckbarErklaeren131e ⟨2026, 3, 1⟩ .massnahme befundJa .nein keinGrund = some .besteht ∧
    beilagenVollstreckbarerklaerung ⟨2026, 3, 1⟩ ⟨true, true, true, false⟩ true = some true ∧
    beilagenVollstreckbarerklaerung ⟨2026, 3, 1⟩ ⟨true, true, true, false⟩ false = some false ∧
    zugleichEntscheiden131f ⟨2026, 3, 1⟩ true true = some .besteht ∧ zugleichEntscheiden131f ⟨2026, 3, 1⟩ true false = some .nichtGeregelt ∧
    zugleichEntscheiden131f ⟨2026, 3, 1⟩ false true = some .ausgeschlossen ∧
    sinngemaess131f ⟨2026, 3, 1⟩ .abs1 = some .nichtGeregelt ∧ sinngemaess131f ⟨2026, 3, 1⟩ .abs2 = some .nichtGeregelt ∧
    sinngemaess131f ⟨2026, 3, 1⟩ .abs3 = some .besteht ∧ sinngemaess131f ⟨2026, 3, 1⟩ .abs4 = some .besteht ∧
    sinngemaess131f ⟨2026, 3, 1⟩ .abs5 = some .besteht ∧ sinngemaess131f ⟨2026, 3, 1⟩ .abs6 = some .besteht ∧
    sinngemaess131f ⟨2013, 10, 31⟩ .abs3 = none ∧ vollstreckbarErklaeren131e ⟨2013, 10, 31⟩ .massnahme befundJa .ja keinGrund = none ∧
    vollstreckbarErklaeren131e ⟨2013, 11, 1⟩ .massnahme befundJa .ja keinGrund = some .besteht := by decide

theorem ausstr_durchsetzung131g :
    exekutionNachEo ⟨2026, 3, 1⟩ .massnahme true = some .ausgeschlossen ∧ exekutionNachEo ⟨2026, 3, 1⟩ .massnahme false = some .nichtGeregelt ∧
    exekutionNachEo ⟨2026, 3, 1⟩ .entscheidung true = some .nichtGeregelt ∧
    zwangsmittel131g ⟨2026, 3, 1⟩ .geldstrafe .duldung .ja = some .besteht ∧ zwangsmittel131g ⟨2026, 3, 1⟩ .geldstrafe .duldung .nein = some .ausgeschlossen ∧
    unmittelbarerZwang131g ⟨2026, 3, 1⟩ true .ja = some .ausgeschlossen ∧ unmittelbarerZwang131g ⟨2026, 3, 1⟩ false .ja = some .besteht ∧
    unmittelbarerZwang131g ⟨2026, 3, 1⟩ false .nein = some .ausgeschlossen ∧ unmittelbarerZwang131g ⟨2026, 3, 1⟩ false .offen = some .offen ∧
    absehen131g ⟨2026, 3, 1⟩ .ja = some .besteht ∧ absehen131g ⟨2026, 3, 1⟩ .nein = some .ausgeschlossen := by decide

/-- **Frühjahr 2020, Monatsfrist:** Die einmonatige Frist läuft ab 1. 5. neu und endet rechnerisch am Pfingstmontag, 1. 6.; letzter Tag ist der 2. 6. Zustellung am 20. 2.: 20. 3., abgelaufen. -/
theorem monatsfrist131c_fruehjahr2020 :
    letzterTag (fun a => monatsfrist23 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.Grundlagen.Datum.ofTag a) 1) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 2) = (AustrianLawLean.AVG.Fristen.tagNr 2020 6 2) ∧
    letzterTag (fun a => monatsfrist23 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.Grundlagen.Datum.ofTag a) 1) (AustrianLawLean.AVG.Fristen.tagNr 2020 2 20) = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) := by decide +kernel

/-- **Frühjahr 2020, § 131c Abs 3:** Zustellung am 2. 3.: ein Monat bis 2. 6., zwei Monate bis 1. 7. -/
theorem eigenfrist131c_fruehjahr2020 :
    eigenfrist131c (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (⟨2020, 3, 2⟩ : AustrianLawLean.Grundlagen.Datum) ⟨false, .nein⟩ true = .endet (AustrianLawLean.AVG.Fristen.tagNr 2020 6 2) ∧
    eigenfrist131c (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (⟨2020, 3, 2⟩ : AustrianLawLean.Grundlagen.Datum) ⟨true, .ja⟩ true = .endet (AustrianLawLean.AVG.Fristen.tagNr 2020 7 1) := by decide +kernel

end AustrianLawLean.AussStrG.SchutzentscheidungenAusland
