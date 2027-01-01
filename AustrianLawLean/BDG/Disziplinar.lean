import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Disziplinarrecht, Strafen, Verjährung, Suspendierung und Einstellung (§§ 91, 92, 93, 94, 112, 118, 125a, 126, 134 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 91 (`NOR40215894`), § 92 (`NOR40250363`), § 93 (`NOR40103588`), § 94 (`NOR40250364`), § 112 (`NOR40230014`), § 118 (`NOR40185497`),
§ 125a (`NOR40215913`), § 126 (`NOR40215915`), § 134 (`NOR40133734`). Alle neun lauten in der Fassung vom 1. Juli 2027 gleich;
eine kundgemachte künftige Fassung gibt es nicht. Personenkreis aller Funktionen: Beamtinnen und Beamte des Bundes (§ 134: des Ruhestandes); nicht
Vertragsbedienstete, Landes- und Gemeindebeamte und Richterinnen und Richter; für Soldatinnen und Soldaten gilt das HDG 2014 (§ 91 Abs 2). Die Pflichten, an die das Disziplinarrecht anknüpft, stehen in `Dienstpflichten`;
die Folgen für das Dienstverhältnis im Übrigen (Entlassung nach § 20 BDG) in `Aufloesung`. Die übrigen Bestimmungen des Abschnitts stehen in
`DisziplinarOrgane`, `DisziplinarVerfahren`, `DisziplinarVerhandlung`, `DisziplinarFolgen` und `DisziplinarRuhestand`.

Ergänzend gelesen (nicht unter Fassung): § 284 Abs 115 BDG, die früheren Fassungen von § 92, § 94
(historisch), § 26 Abs 5 PG 1965, § 13a GehG, Ergänzungszulagenverordnung 2026.

Zitate:
* **§ 91 Abs 1 BDG:** „Der Beamte, der schuldhaft seine Dienstpflichten verletzt, ist nach diesem Abschnitt zur Verantwortung zu ziehen.“
* **§ 92 Abs 1 BDG:** „Disziplinarstrafen sind 1. der Verweis, 2. die Geldbuße bis zur Höhe eines Monatsbezugs, 3. die Geldstrafe in der Höhe von
  mehr als einem Monatsbezug bis zu fünf Monatsbezügen, 4. die Entlassung.“
* **§ 92 Abs 2 BDG:** „In den Fällen des Abs. 1 Z 2 und 3 ist von dem Monatsbezug auszugehen, der dem Beamten auf Grund seiner besoldungsrechtlichen
  Stellung im Zeitpunkt der Fällung des Disziplinarerkenntnisses der Bundesdisziplinarbehörde beziehungsweise im Zeitpunkt der Verhängung der
  Disziplinarverfügung gebührt. Gebührt der Beamtin oder dem Beamten zum maßgebenden Zeitpunkt kein Monatsbezug, so ist vom letzten der Beamtin
  oder dem Beamten gebührenden Monatsbezug auszugehen. Allfällige Kürzungen des Monatsbezuges sind bei der Strafbemessung nicht zu berücksichtigen.“
* **§ 93 Abs 1 BDG:** „Das Maß für die Höhe der Strafe ist die Schwere der Dienstpflichtverletzung. […]“
* **§ 93 Abs 2 BDG:** „Hat der Beamte durch eine Tat oder durch mehrere selbständige Taten mehrere Dienstpflichtverletzungen begangen und wird
  über diese Dienstpflichtverletzungen gleichzeitig erkannt, so ist nur eine Strafe zu verhängen, die nach der schwersten
  Dienstpflichtverletzung zu bemessen ist, wobei die weiteren Dienstpflichtverletzungen als Erschwerungsgrund zu werten sind.“
* **§ 94 Abs 1 BDG:** „Die Beamtin oder der Beamte darf wegen einer Dienstpflichtverletzung nicht mehr bestraft werden, wenn gegen sie oder ihn nicht
  1. innerhalb von sechs Monaten, gerechnet von dem Zeitpunkt, zu dem der Disziplinarbehörde die Dienstpflichtverletzung zur Kenntnis gelangt ist,
  eine Disziplinarverfügung erlassen oder eine Anzeige an die Bundesdisziplinarbehörde erstattet wurde; 2. innerhalb von einem Jahr, gerechnet von
  dem Zeitpunkt, zu dem der Disziplinarbehörde die Dienstpflichtverletzung zur Kenntnis gelangt ist, vor der Bundesdisziplinarbehörde ein
  Disziplinarverfahren eingeleitet wurde; 3. innerhalb von drei Jahren, gerechnet von dem Zeitpunkt der Beendigung der Dienstpflichtverletzung,
  eine Disziplinarverfügung erlassen oder ein Disziplinarverfahren vor der Bundesdisziplinarbehörde eingeleitet wurde.“
* **§ 94 Abs 1a BDG:** „Drei Jahre nach der an den beschuldigten Beamten erfolgten Zustellung der Entscheidung, gegen ihn ein
  Disziplinarverfahren durchzuführen, darf eine Disziplinarstrafe nicht mehr verhängt werden.“
* **§ 94 Abs 2 BDG (Einleitung):** „Der Lauf der in Abs. 1 und 1a genannten Fristen wird - sofern der der Dienstpflichtverletzung zugrundeliegende
  Sachverhalt Gegenstand der Anzeige oder eines der folgenden Verfahren ist - gehemmt 1. für die Dauer eines Verfahrens vor dem Verfassungsgerichtshof,
  dem Verwaltungsgerichtshof oder einem Verwaltungsgericht, […] 3. für die Dauer eines Strafverfahrens nach der StPO oder eines bei einem
  Verwaltungsgericht oder einer Verwaltungsbehörde anhängigen Strafverfahrens, […]“
* **§ 94 Abs 4 BDG:** „Hat der Sachverhalt, der einer Dienstpflichtverletzung zugrunde liegt, zu einer strafgerichtlichen Verurteilung geführt und ist
  die strafrechtliche Verjährungsfrist länger als die im Abs. 1 Z 3 genannte Frist, so tritt an die Stelle dieser Frist die strafrechtliche
  Verjährungsfrist.“
* **§ 112 Abs 2 Satz 2 und 3 BDG:** „Die vorläufige Suspendierung endet spätestens mit rechtskräftiger Entscheidung der Bundesdisziplinarbehörde oder des
  Bundesverwaltungsgerichts über die Suspendierung. Ab dem Einlangen der Disziplinaranzeige bei der Bundesdisziplinarbehörde hat diese bei Vorliegen
  der in Abs. 1 genannten Voraussetzungen die Suspendierung zu verfügen.“
* **§ 112 Abs 4 Satz 4 BDG:** „Die Dienstbehörde, ab Einlangen der Disziplinaranzeige bei der Bundesdisziplinarbehörde diese, hat auf Antrag der
  Beamtin oder des Beamten oder von Amts wegen die Kürzung zu vermindern oder aufzuheben, wenn und soweit das monatliche Gesamteinkommen der
  Beamtin oder des Beamten und ihrer oder seiner Familienangehörigen, für die sie oder er sorgepflichtig ist, die Höhe des Mindestsatzes im Sinne des
  § 26 Abs. 5 PG 1965 nicht erreicht.“
* **§ 284 Abs 115 BDG (Übergang, sinngemäß):** Für Verletzungen bis Ende 2022 gilt § 92 Abs 2, für bis Ende 2022 der Disziplinarbehörde zur Kenntnis
  gelangte Verletzungen § 94 jeweils in der früheren Fassung.
* **§ 112 Abs 1 BDG:** „Die Dienstbehörde hat die vorläufige Suspendierung einer Beamtin oder eines Beamten zu verfügen, 1. wenn über sie oder ihn die
  Untersuchungshaft verhängt wird oder 2. wenn gegen sie oder ihn eine rechtswirksame Anklage wegen eines in § 20 Abs. 1 Z 3a angeführten Delikts vorliegt
  und sich die Anklage auf die Tatbegehung ab dem 1. Jänner 2013 bezieht oder 3. wenn durch ihre oder seine Belassung im Dienst wegen der Art der ihr
  oder ihm zur Last gelegten Dienstpflichtverletzungen das Ansehen des Amtes oder wesentliche Interessen des Dienstes gefährdet würden. […]“
* **§ 112 Abs 2 Satz 1 BDG:** „Jede vorläufige Suspendierung ist unverzüglich der Bundesdisziplinarbehörde mitzuteilen, die über die Suspendierung
  innerhalb eines Monats zu entscheiden hat.“
* **§ 112 Abs 4 Satz 1 und 2 BDG:** „Jede Suspendierung, auch eine vorläufige, hat die Kürzung des Monatsbezuges der Beamtin oder des Beamten auf zwei
  Drittel für die Dauer der Suspendierung zur Folge. Für die Dauer der vorläufigen Suspendierung erfolgt eine Auszahlung ohne Kürzung.“
* **§ 112 Abs 5 Satz 1 BDG:** „Nimmt die Beamtin oder der Beamte während der Suspendierung eine erwerbsmäßige Nebenbeschäftigung auf oder weitet eine
  solche aus oder übt sie oder er während der Suspendierung eine unzulässige Nebenbeschäftigung aus, erhöht sich die Kürzung des Monatsbezugs gemäß
  Abs. 4 um jenen Teil, um den ihre oder seine Einkünfte aus dieser Nebenbeschäftigung ein Drittel ihres oder seines Monatsbezugs übersteigen.“
  Satz 3: „Kommt sie oder er dieser Pflicht nicht nach, so gilt der ihrer oder seiner besoldungsrechtlichen Stellung entsprechende Monatsbezug als
  monatliches Einkommen aus der Nebenbeschäftigung.“
* **§ 118 Abs 1 BDG:** „Das Disziplinarverfahren ist mit Bescheid einzustellen, wenn 1. der Beschuldigte die ihm zur Last gelegte Dienstpflichtverletzung
  nicht begangen hat oder Umstände vorliegen, die die Strafbarkeit ausschließen, 2. die dem Beschuldigten zur Last gelegte Tat nicht erwiesen werden
  kann oder keine Dienstpflichtverletzung darstellt, 3. Umstände vorliegen, die die Verfolgung ausschließen, oder 4. die Schuld des Beschuldigten gering
  ist, die Tat keine oder nur unbedeutende Folgen nach sich gezogen hat und überdies eine Bestrafung nicht geboten ist, um den Beschuldigten von der
  Verletzung der Dienstpflichten abzuhalten oder der Verletzung von Dienstpflichten durch andere Beamte entgegenzuwirken.“
* **§ 118 Abs 2 BDG:** „Das Disziplinarverfahren gilt als eingestellt, wenn das öffentlich-rechtliche Dienstverhältnis des Beschuldigten endet.“
* **§ 125a Abs 1 BDG:** „Die mündliche Verhandlung vor dem Disziplinarsenat kann ungeachtet eines Parteienantrages in Abwesenheit des Beschuldigten
  durchgeführt werden, wenn der Beschuldigte trotz ordnungsgemäß zugestellter Ladung nicht zur mündlichen Verhandlung erschienen ist, sofern er
  nachweislich auf diese Säumnisfolge hingewiesen worden ist.“
* **§ 126 Abs 3 BDG:** „Eine schriftliche Ausfertigung des Disziplinarerkenntnisses ist den Parteien längstens innerhalb von zwei Wochen zuzustellen und
  der Dienstbehörde unverzüglich zu übermitteln.“
* **§ 134 BDG (Beamte des Ruhestandes):** „Disziplinarstrafen sind 1. der Verweis, 2. die Geldstrafe bis zur Höhe von fünf Ruhebezügen, 3. der Verlust aller
  aus dem Dienstverhältnis fließenden Rechte und Ansprüche.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §92" --gericht Vwgh --text` (581 Treffer, die ersten zehn gelesen) und `… §94 Abs1 Z2` (15 Treffer, alle gelesen; sie betreffen zum Teil die Fassung vor der Novelle 2012). Für Paket 4 zusätzlich `"BDG 1979 §94"` und `"BDG 1979 §112"` (Vwgh, Auswahl gelesen).
* **VwGH Ra 2024/09/0018 (ECLI:AT:VWGH:2024:RA2024090018.L02):** Belehrung oder Ermahnung sind keine Disziplinarstrafen, weil sie in der abschließenden
  Aufzählung des § 92 Abs 1 Z 1 bis 4 nicht enthalten sind; die dienstrechtliche Ermahnung ist nicht als Bescheid zu erlassen. Das Modell
  kennt deshalb genau vier Strafen (`Disziplinarstrafe`).
* **VwGH Ra 2026/09/0067 (ECLI:AT:VWGH:2026:RA2026090067.L02, Stammrechtssatz):** Die Entscheidung über Schuld und Strafe besteht aus gebundenen
  Entscheidungen und einer Ermessensentscheidung. Bei der Schuld und deren Schwere ist kein Ermessen zu üben; die Auswahl des Strafmittels
  und die Höhe der Geldbuße oder Geldstrafe sind Ermessen. Das Modell prüft nur den Rahmen, nicht die Wahl innerhalb des Rahmens.
* **VwGH Ra 2026/09/0027 (ECLI:AT:VWGH:2026:RA2026090027.L03, Stammrechtssatz):** Seit der Dienstrechts-Novelle 2008 sind Generalprävention und
  Spezialprävention bei der Strafbemessung gleichermaßen zu berücksichtigen. Kein Modellbaustein.
* **VwGH Ra 2021/09/0257 (ECLI:AT:VWGH:2022:RA2021090257.L01):** Die längere strafrechtliche Verjährungsfrist tritt nach § 94 Abs 4 nur dann an die Stelle
  der dreijährigen disziplinären, wenn der Beamte wegen einer Tat verurteilt wurde, für die die strafgerichtliche Verjährungsfrist mehr als drei Jahre
  beträgt. Das Modell hat dafür den Parameter `strafrechtlicheVerjaehrungJahre` (nur bei Verurteilung zu setzen).
  Der Rechtssatz zitiert die Ziffern in der Fassung vor der Novelle 2012 („Abs 1 Z 2“); das Modell liest ihn auf Z 3 der geltenden Fassung.
* **VwGH 96/09/0266 (ECLI:AT:VWGH:1997:1996090266.X01):** Die Frist beginnt mit der Kenntnis (nicht dem Kennenmüssen) der Dienstbehörde von Tatsachen, die
  zur Annahme berechtigen, ein konkretes Verhalten falle unter einen Disziplinartatbestand. Das Modell nimmt den Tag der Kenntnis als Parameter.

* **VwGH Ro 2022/09/0003 (ECLI:AT:VWGH:2022:RO2022090003.J02, Stammrechtssatz):** »Allerdings ist eine (vorläufige) Suspendierung unzulässig, wenn bereits im
  Zeitpunkt der Entscheidung über ihre Verfügung offenkundig ist, das heißt auf der Hand liegt, dass die Voraussetzungen für die Einstellung des
  Disziplinarverfahrens vorliegen.« Im Modell eine eigene Eingabe neben dem Wortlaut.
* **VwGH Ra 2023/12/0090 (ECLI:AT:VWGH:2025:RA2023120090.L02):** Die Kürzung nach § 112 Abs 4 betrifft den Monatsbezug (Gehalt und Zulagen), nicht die
  Nebengebühren. Das Modell rechnet nur mit dem Monatsbezug.

## Spannungen

### § 94: Fristende an einem Wochenende oder Feiertag
**Art:** Wortlaut. **Wortlaut:** § 94 sagt „innerhalb“ von sechs Monaten, einem Jahr, drei Jahren und nennt keine Verschiebung; § 105 Z 1 erklärt das AVG
für anwendbar, dessen § 33 Abs 2 ein Fristende an einem freien Tag verschiebt. **Rechtsprechung:** dazu nichts Gelesenes. **Modell:** zwischen dem
rechnerischen und dem verschobenen Ende ist das Ergebnis offen (das Ergebnis `offenFristende`).

## Befunde

* **Vier Strafen (`geldstrafenart_geldbusse_iff`, `geldstrafenart_geldstrafe_iff`, `geldstrafenart_ueber_fuenf`):** Geldbuße bis zu einem Monatsbezug, Geldstrafe darüber bis zu fünf; darüber hinaus gibt es keine Geldleistung. Die Grenze ist
  inklusive: genau ein Monatsbezug ist noch Geldbuße, genau fünf noch Geldstrafe.
* **Monatsbezug (`massgeblicherMonatsbezug`):** Maßgeblich ist der Bezug zum Zeitpunkt des Erkenntnisses oder der Verfügung, ohne Kürzungen; fehlt er, der letzte gebührende.
* **Mehrere Verletzungen (`erschwerungsgruende_zaehlen`):** Eine Strafe nach der schwersten; jede weitere zählt als ein Erschwerungsgrund.
* **Verjährung (`ohne_massnahme_verjaehrt`, `strafrechtliche_verjaehrung_nie_kuerzer`):** Ohne rechtzeitige Verfügung oder Anzeige nach Kenntnis ist die Verfolgung verjährt; die Hemmung verlängert
  alle Fristen um die gehemmten Tage; eine längere strafrechtliche Verjährung verdrängt die drei Jahre.
* **Suspendierung (`auszahlung_gekuerzt_hoechstens_zwei_drittel`):** Die behördliche Suspendierung kürzt auf zwei Drittel; die vorläufige zahlt ungekürzt, mit Rückforderung des Mehrbetrags
  nach Verfügung durch die Bundesdisziplinarbehörde.
* **Ruhestand (`ruhestandsstrafe_ohne_geldbusse_und_entlassung`):** Beamte des Ruhestandes kennen weder Geldbuße noch Entlassung, dafür den Verlust aller Rechte und Ansprüche.

**Annahmen und Lesarten:**
* **§ 94 Abs 1 Z 1 bis 3, Zusammenspiel:** Die Ziffern werden nicht als „alle drei immer“ gelesen. Auf dem Weg der Disziplinarverfügung genügen Z 1 (Verfügung binnen sechs Monaten ab Kenntnis) und
  Z 3 (binnen drei Jahren ab Ende der Verletzung). Auf dem Weg des Disziplinarverfahrens sind nötig: Anzeige binnen sechs Monaten (Z 1), Einleitung binnen einem Jahr ab Kenntnis (Z 2)
  und Einleitung binnen drei Jahren ab Ende (Z 3). Dazu kommt Abs 1a. Der Text lässt auch andere Lesarten zu; die Rechtssätze, die dazu im RIS stehen, betreffen teils die
  alte Fassung. **Issue-Kandidat.**
* **Fristberechnung:** „Innerhalb von sechs Monaten“ usw. wird mit `Datum.plusMonate` gerechnet (Klemmregel am Monatsende), die Hemmung wird in Tagen
  an das Fristende angehängt; fällt das Ende auf einen freien Tag, siehe Spannungen. § 94 Abs 2a (Feststellungsverfahren) hemmt nur die Fristen des
  Abs 1, nicht die des Abs 1a.
* **Hemmung:** Die Hemmungstage (Abs 2 und 3) bekommt das Modell als Summe nicht überlappender Zeiten; welche Zeiten zu zählen sind, ist nicht modelliert.
* **Rundung bei der Kürzung (Abs 4):** Zwei Drittel werden in Cent abgerundet (`2 * Monatsbezug / 3`); das Gesetz regelt die Rundung nicht. **Issue-Kandidat.**
* **Abs 5:** Die Einkünfte werden monatlich gemessen; die erhöhte Kürzung kann die Auszahlung nicht unter null drücken.
* **§ 118 Abs 1 Z 4:** Alle drei Merkmale sind kumulativ gelesen (Schuld gering, keine oder unbedeutende Folgen, Bestrafung nicht geboten); für `Z 1 bis 3` genügt je ein Grund.

## Nicht modelliert

* Die Hemmungsgründe des § 94 Abs 2 bis 3 im Einzelnen (nur die Summen der Hemmungstage) und die frühere Fassung des § 94 für vor 2023 bekannte
  Verletzungen (das Ergebnis `altesRecht`, ebenso § 92 Abs 2 für bis Ende 2022 begangene ohne Monatsbezug).
* Die Modalitäten der Hereinbringung nach § 13a Abs 2 bis 4 GehG (Raten, Bescheid, Vorrang) und die Höhe des Mindestsatzes (Verordnung; 2026: 1 308,39 €
  für Beamtinnen und Beamte, 2027 nicht nachgeschlagen), als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92, 93, 94, 112, 118, 125a, 126, 134 BDG (Strafen, Verjährung, Suspendierung, Einstellung), VwGH Ra 2024/09/0018, Ra 2026/09/0067, Ra 2021/09/0257 | `geldstrafenart_geldbusse_iff`, `geldstrafenart_geldstrafe_iff`, `geldstrafenart_ueber_fuenf`, `erschwerungsgruende_zaehlen`, `ruhestandsstrafe_ohne_geldbusse_und_entlassung`, `ohne_massnahme_verjaehrt`, `strafrechtliche_verjaehrung_nie_kuerzer`, `auszahlung_gekuerzt_hoechstens_zwei_drittel`, `vorlaeufig_ungekuerzt`, `dienstverhaeltnis_ende_beendet_verfahren`, `geringfuegig_nur_kumulativ`, `bdg_susp_nach_anzeige_disziplinarbehoerde`, `bdg_susp_verminderung_hoechstens_kuerzung`

namespace AustrianLawLean.BDG.Disziplinar

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Pflichtverletzung (§ 91 BDG) -/

/-- Welches Disziplinarrecht anzuwenden ist. -/
inductive Disziplinarrechtsart where
  /-- Dieser Abschnitt des BDG. -/
  | bdg
  /-- Heeresdisziplinargesetz 2014. -/
  | hdg2014
  deriving DecidableEq, Repr

/-- § 91 Abs 2 BDG: In Disziplinarverfahren betreffend Soldatinnen und Soldaten (Dienstverhältnis zum Bundesheer) und Berufssoldaten des Ruhestandes ist
    das HDG 2014 anzuwenden.
    @key p91/abs2 -/
def anzuwendendesRecht (soldatOderBerufssoldat : Bool) : Disziplinarrechtsart :=
  if soldatOderBerufssoldat then .hdg2014 else .bdg

/-- § 91 Abs 1 BDG: Zur Verantwortung zu ziehen ist, wer schuldhaft Dienstpflichten verletzt; Verjährung und Einstellung sind gesondert zu prüfen.
    @key p91/abs1 -/
def schuldhafteVerletzung (pflichtverletzung verschulden : Wertung) : Wertung := Wertung.und pflichtverletzung verschulden

example : anzuwendendesRecht true = .hdg2014 ∧ anzuwendendesRecht false = .bdg ∧ schuldhafteVerletzung .ja .ja = .ja ∧
    schuldhafteVerletzung .ja .nein = .nein ∧ schuldhafteVerletzung .offen .ja = .offen := by
  decide

/-! ## Strafen (§§ 92, 93, 134 BDG) -/

/-- Die Disziplinarstrafen des aktiven Beamten nach § 92 Abs 1 BDG: genau vier (die Ermahnung gehört nicht dazu, VwGH Ra 2024/09/0018).
    @key p92/abs1 -/
inductive Disziplinarstrafe where
  /-- Z 1: Verweis. -/
  | verweis
  /-- Z 2: Geldbuße bis zur Höhe eines Monatsbezugs. -/
  | geldbusse
  /-- Z 3: Geldstrafe von mehr als einem bis zu fünf Monatsbezügen. -/
  | geldstrafe
  /-- Z 4: Entlassung. -/
  | entlassung
  deriving DecidableEq, Repr

/-- Welche Geldleistung zu einem Betrag (in Cent) gehört, bei Monatsbezug `monatsbezug` (in Cent). -/
inductive Geldstrafenart where
  /-- Bis zu einem Monatsbezug (inklusive): Geldbuße. -/
  | geldbusse
  /-- Über einem und bis zu fünf Monatsbezügen (inklusive): Geldstrafe. -/
  | geldstrafe
  /-- Über fünf Monatsbezüge: keine zulässige Disziplinarstrafe. -/
  | ueberHoechstmass
  deriving DecidableEq, Repr

/-- § 92 Abs 1 Z 2 und 3 BDG. @key p92/abs1/z2 @key p92/abs1/z3 -/
def geldstrafenart (betrag monatsbezug : Nat) : Geldstrafenart :=
  if betrag ≤ monatsbezug then .geldbusse
  else if betrag ≤ 5 * monatsbezug then .geldstrafe
  else .ueberHoechstmass

/-- Befund: Geldbuße ist genau der Betrag bis einschließlich eines Monatsbezugs. -/
theorem geldstrafenart_geldbusse_iff (b m : Nat) : geldstrafenart b m = .geldbusse ↔ b ≤ m := by
  unfold geldstrafenart
  by_cases h1 : b ≤ m <;> by_cases h2 : b ≤ 5 * m <;> simp [h1, h2]

/-- Befund: Geldstrafe ist genau der Betrag über einem und bis einschließlich fünf Monatsbezügen. -/
theorem geldstrafenart_geldstrafe_iff (b m : Nat) : geldstrafenart b m = .geldstrafe ↔ (m < b ∧ b ≤ 5 * m) := by
  unfold geldstrafenart
  by_cases h1 : b ≤ m <;> by_cases h2 : b ≤ 5 * m <;> simp [h1, h2] <;> omega

/-- Befund: Über fünf Monatsbezügen gibt es keine Disziplinarstrafe in Geld. -/
theorem geldstrafenart_ueber_fuenf (b m : Nat) (h : 5 * m < b) : geldstrafenart b m = .ueberHoechstmass := by
  unfold geldstrafenart
  have h1 : ¬ b ≤ m := by omega
  have h2 : ¬ b ≤ 5 * m := by omega
  simp [h1, h2]

/-- § 92 Abs 2 BDG: Maßgeblicher Monatsbezug (ohne Kürzungen einzugeben): der zum Zeitpunkt des Erkenntnisses oder der Verfügung gebührende, sonst der
    letzte gebührende. Für bis 31. Dezember 2022 begangene Verletzungen gilt die frühere Fassung (§ 284 Abs 115), die den letzten Bezug nicht nennt:
    dann `none`.
    @key p92/abs2/satz1 @key p92/abs2/satz2 @key p92/abs2/satz3 -/
def massgeblicherMonatsbezug (begangen : Datum) (aktuell : Option Nat) (letzter : Nat) : Option Nat :=
  match aktuell with
  | some b => some b
  | none => if begangen.le ⟨2022, 12, 31⟩ then none else some letzter

/- @nicht-modelliert p93/abs1/satz1: Maßstab ist die Schwere der Dienstpflichtverletzung; Auswahl der Strafe und Höhe sind Ermessen (VwGH Ra 2026/09/0067)
   @nicht-modelliert p93/abs1/satz2: Spezial- und Generalprävention als Gesichtspunkte der Ermessensausübung
   @nicht-modelliert p93/abs1/satz3: Erschwerungs- und Milderungsgründe nach dem StGB, persönliche und wirtschaftliche Verhältnisse; Ermessen -/

/-- § 93 Abs 2 BDG: Aus den Schweregraden mehrerer gleichzeitig abgeurteilter Dienstpflichtverletzungen: die schwerste als Bemessungsgrundlage
    und die Zahl der Erschwerungsgründe (jede weitere Verletzung). `none` bei keiner Verletzung.
    @key p93/abs2 -/
def schwersteUndErschwerungen (schweregrade : List Nat) : Option (Nat × Nat) :=
  match schweregrade with
  | [] => none
  | x :: xs => some (xs.foldl max x, xs.length)

/-- Befund: Jede weitere Dienstpflichtverletzung zählt als genau ein Erschwerungsgrund. -/
theorem erschwerungsgruende_zaehlen (x : Nat) (xs : List Nat) :
    (schwersteUndErschwerungen (x :: xs)).map (·.2) = some xs.length := by
  simp [schwersteUndErschwerungen]

example :
    geldstrafenart 100000 100000 = .geldbusse ∧ geldstrafenart 100001 100000 = .geldstrafe ∧
    geldstrafenart 500000 100000 = .geldstrafe ∧ geldstrafenart 500001 100000 = .ueberHoechstmass ∧
    massgeblicherMonatsbezug ⟨2027, 1, 1⟩ (some 300000) 250000 = some 300000 ∧
    massgeblicherMonatsbezug ⟨2023, 1, 1⟩ none 250000 = some 250000 ∧ massgeblicherMonatsbezug ⟨2022, 12, 31⟩ none 250000 = none ∧
    massgeblicherMonatsbezug ⟨2022, 12, 31⟩ (some 300000) 250000 = some 300000 ∧
    schwersteUndErschwerungen [2, 5, 3] = some (5, 2) ∧ schwersteUndErschwerungen [] = none := by
  decide

/-- Die Disziplinarstrafen gegen Beamte des Ruhestandes nach § 134 BDG. @key p134 -/
inductive Ruhestandsstrafe where
  /-- Z 1: Verweis. -/
  | verweis
  /-- Z 2: Geldstrafe bis zur Höhe von fünf Ruhebezügen. -/
  | geldstrafe
  /-- Z 3: Verlust aller aus dem Dienstverhältnis fließenden Rechte und Ansprüche. -/
  | verlustAllerRechte
  deriving DecidableEq, Repr

/-- § 134 Z 2 BDG: @key p134/z2
    Eine Geldstrafe gegen einen Beamten des Ruhestandes ist zulässig bis fünf Ruhebezüge (in Cent). -/
def geldstrafeRuhestandZulaessig (betrag ruhebezug : Nat) : Bool := decide (betrag ≤ 5 * ruhebezug)

/-- Befund: Gegen Beamte des Ruhestandes gibt es weder Geldbuße noch Entlassung. Die Strafen des aktiven Beamten, die der Ruhestand nicht kennt,
    sind genau die Geldbuße und die Entlassung. -/
theorem ruhestandsstrafe_ohne_geldbusse_und_entlassung :
    (Disziplinarstrafe.geldbusse ≠ Disziplinarstrafe.verweis ∧ Disziplinarstrafe.entlassung ≠ Disziplinarstrafe.verweis) ∧
    (∀ r : Ruhestandsstrafe, r = .verweis ∨ r = .geldstrafe ∨ r = .verlustAllerRechte) := by
  refine ⟨⟨by decide, by decide⟩, ?_⟩
  intro r
  cases r <;> simp

example :
    geldstrafeRuhestandZulaessig 500000 100000 = true ∧ geldstrafeRuhestandZulaessig 500001 100000 = false := by
  decide

/-! ## Verjährung (§ 94 BDG) -/

/-- Weg der Verfolgung: Disziplinarverfügung oder Disziplinarverfahren vor der Bundesdisziplinarbehörde. -/
inductive Verfolgungsweg where
  /-- Disziplinarverfügung durch die Dienstbehörde. -/
  | disziplinarverfuegung
  /-- Anzeige an die Bundesdisziplinarbehörde und Disziplinarverfahren. -/
  | disziplinarverfahren
  deriving DecidableEq, Repr

/-- Sachverhalt zur Verjährung (§ 94 BDG). -/
structure Verfolgung where
  /-- Zeitpunkt, zu dem der Disziplinarbehörde die Dienstpflichtverletzung zur Kenntnis gelangt ist. -/
  kenntnis : Datum
  /-- Zeitpunkt der Beendigung der Dienstpflichtverletzung. -/
  ende : Datum
  /-- Weg der Verfolgung. -/
  weg : Verfolgungsweg
  /-- Tag der Disziplinarverfügung oder der Anzeige an die Bundesdisziplinarbehörde (Z 1). -/
  verfuegungOderAnzeige : Option Datum
  /-- Tag der Einleitung des Disziplinarverfahrens vor der Bundesdisziplinarbehörde (Z 2, Z 3). -/
  einleitung : Option Datum
  /-- Tag der Zustellung der Entscheidung, das Disziplinarverfahren durchzuführen (Abs 1a). -/
  zustellungEinleitung : Option Datum
  /-- Summe der gehemmten Tage nach Abs 2 und 3 (nicht überlappend, nur soweit der Sachverhalt Gegenstand der Anzeige oder des Verfahrens ist). -/
  hemmungTage : Nat
  /-- Gehemmte Tage nach Abs 2a (Feststellungsverfahren), nicht in `hemmungTage` enthalten; sie wirken nur auf Abs 1. -/
  hemmungAbs2aTage : Nat
  /-- Strafrechtliche Verjährungsfrist in Jahren, nur wenn der Sachverhalt zu einer strafgerichtlichen Verurteilung geführt hat (Abs 4). -/
  strafrechtlicheVerjaehrungJahre : Option Nat

/-- Ergebnis der Verjährungsprüfung. -/
inductive Verjaehrungspruefung where
  /-- Die Verfolgung ist (noch) möglich. -/
  | verfolgbar
  /-- Z 1: Keine Verfügung oder Anzeige binnen sechs Monaten ab Kenntnis. -/
  | verjaehrtZ1SechsMonate
  /-- Z 2: Keine Einleitung binnen einem Jahr ab Kenntnis. -/
  | verjaehrtZ2EinJahr
  /-- Z 3: Keine Verfügung oder Einleitung binnen drei Jahren (oder der längeren strafrechtlichen Frist) ab Ende der Verletzung. -/
  | verjaehrtZ3DreiJahre
  /-- Abs 1a: Strafe nicht binnen drei Jahren nach Zustellung der Einleitungsentscheidung verhängt. -/
  | verjaehrtAbs1a
  /-- Eine Handlung fällt zwischen das rechnerische Fristende und den nächsten Werktag: offen (§ 33 Abs 2 AVG?). -/
  | offenFristende
  /-- Der Disziplinarbehörde bis 31. Dezember 2022 bekannt: frühere Fassung des § 94 (§ 284 Abs 115), hier nicht gerechnet. -/
  | altesRecht
  deriving DecidableEq, Repr

/-- Rechtzeitigkeit einer Handlung (`none`: nicht gesetzt) gegenüber einem rechnerischen Fristende samt Hemmungstagen. -/
def innerhalb (tag : Option Datum) (fristende : Datum) (hemmung : Nat) : Wertung :=
  match tag with
  | none => .nein
  | some d => Fristende.rechtzeitigMitOderOhneVerschiebung (fristende.plusTage hemmung) d

/-- Abs 1 Z 3 und Abs 4: Länge der Frist in Jahren: drei, bei längerer strafrechtlicher Verjährung diese. -/
def fristJahreZ3 (v : Verfolgung) : Nat :=
  match v.strafrechtlicheVerjaehrungJahre with
  | some j => max 3 j
  | none => 3

/-- Die Fristen des § 94 Abs 1 und 1a, die für den Weg gelten, je mit ihrem Ergebnis bei Versäumung. -/
def fristen (v : Verfolgung) (strafentscheidung : Datum) : List (Verjaehrungspruefung × Wertung) :=
  let h := v.hemmungTage + v.hemmungAbs2aTage
  let z1 := (Verjaehrungspruefung.verjaehrtZ1SechsMonate, innerhalb v.verfuegungOderAnzeige (v.kenntnis.plusMonate 6) h)
  match v.weg with
  | .disziplinarverfuegung =>
      [z1, (.verjaehrtZ3DreiJahre, innerhalb v.verfuegungOderAnzeige (v.ende.plusJahre (fristJahreZ3 v)) h)]
  | .disziplinarverfahren =>
      [z1, (.verjaehrtZ2EinJahr, innerhalb v.einleitung (v.kenntnis.plusJahre 1) h),
       (.verjaehrtZ3DreiJahre, innerhalb v.einleitung (v.ende.plusJahre (fristJahreZ3 v)) h),
       (.verjaehrtAbs1a, match v.zustellungEinleitung with
          | some z => innerhalb (some strafentscheidung) (z.plusJahre 3) v.hemmungTage
          | none => .ja)]

/-- § 94 Abs 1 bis 4 BDG: Ob die Verfolgung wegen der Entscheidung am Tag `strafentscheidung` noch zulässig ist. Eine feststehend versäumte Frist
    geht einem offenen Fristende vor.
    @key p94/abs1/satz1 @key p94/abs1/z1 @key p94/abs1/z2 @key p94/abs1/z3 @key p94/abs1a @key p94/abs2a @key p94/abs4 -/
def pruefeVerjaehrung (v : Verfolgung) (strafentscheidung : Datum) : Verjaehrungspruefung :=
  if v.kenntnis.le ⟨2022, 12, 31⟩ then .altesRecht
  else
    let fs := fristen v strafentscheidung
    match fs.find? (fun f => f.2 == .nein) with
    | some f => f.1
    | none => if fs.any (fun f => f.2 == .offen) then .offenFristende else .verfolgbar

/- @nicht-modelliert p94/abs2/satz1: Hemmung durch Verfahren über den Sachverhalt; nur die Summe der gehemmten Tage ist Eingabe
   @nicht-modelliert p94/abs2/z1: Hemmungsgrund (Verfahren vor VfGH, VwGH oder VwG); geht in die Summe der Hemmungstage ein
   @nicht-modelliert p94/abs2/z2: Hemmungsgrund (Maßnahmenbeschwerde); geht in die Summe der Hemmungstage ein
   @nicht-modelliert p94/abs2/z3: Hemmungsgrund (Strafverfahren); geht in die Summe der Hemmungstage ein
   @nicht-modelliert p94/abs2/z4: Hemmungsgrund (bis zur Mitteilung an die Dienstbehörde); geht in die Summe der Hemmungstage ein
   @nicht-modelliert p94/abs2/z5/satz1: Hemmungsgrund (Anzeige bis Mitteilung); geht in die Summe der Hemmungstage ein
   @nicht-modelliert p94/abs2/z5/lita: Mitteilung über die Beendigung eines Verfahrens als Hemmungsende
   @nicht-modelliert p94/abs2/z5/litb: Mitteilung der Staatsanwaltschaft als Hemmungsende
   @nicht-modelliert p94/abs2/z5/litc: Mitteilung der Verwaltungsbehörde als Hemmungsende
   @nicht-modelliert p94/abs2/z5/s1: Ort des Einlangens der Mitteilung
   @nicht-modelliert p94/abs3/satz1: Hemmung in den Fällen des § 28 PVG; geht in die Summe der Hemmungstage ein
   @nicht-modelliert p94/abs3/z1: Zustimmungsverfahren der Personalvertretung; geht in die Summe der Hemmungstage ein
   @nicht-modelliert p94/abs3/z2: Verfahren vor der Personalvertretungsaufsichtsbehörde; geht in die Summe der Hemmungstage ein
   @nicht-modelliert p94/abs3/s1: im PTA-Bereich und in der Fernmeldebehörde ist Z 1 anzuwenden; betrifft die Berechnung der Hemmungstage -/

/-- Befund: Ohne Verfügung oder Anzeige ist die Verfolgung verjährt (Z 1), welcher Weg auch gewählt wurde (außer nach früherem Recht). -/
theorem ohne_massnahme_verjaehrt (v : Verfolgung) (s : Datum) (hk : v.kenntnis.le ⟨2022, 12, 31⟩ = false)
    (h : v.verfuegungOderAnzeige = none) : pruefeVerjaehrung v s = .verjaehrtZ1SechsMonate := by
  have hz : ∀ f, innerhalb v.verfuegungOderAnzeige f (v.hemmungTage + v.hemmungAbs2aTage) = .nein := by
    intro f; simp [innerhalb, h]
  unfold pruefeVerjaehrung fristen
  cases hw : v.weg <;> simp [hk, hz]

/-- Befund: Die Frist ist nie kürzer als drei Jahre, auch bei kürzerer strafrechtlicher Verjährung (Abs 4). -/
theorem strafrechtliche_verjaehrung_nie_kuerzer (v : Verfolgung) : 3 ≤ fristJahreZ3 v := by
  unfold fristJahreZ3
  split <;> omega

/-- Muster: Verfügungsweg, Kenntnis 15. Jänner 2026, keine Hemmung, keine Verurteilung. -/
def verfolgungMuster : Verfolgung :=
  { kenntnis := ⟨2026, 1, 15⟩, ende := ⟨2026, 1, 10⟩, weg := .disziplinarverfuegung, verfuegungOderAnzeige := some ⟨2026, 7, 15⟩,
    einleitung := none, zustellungEinleitung := none, hemmungTage := 0, hemmungAbs2aTage := 0, strafrechtlicheVerjaehrungJahre := none }

/-- Muster für den Verfahrensweg: Anzeige 1. März, Einleitung 1. September, Zustellung 10. September 2026. -/
def verfahrenMuster : Verfolgung :=
  { verfolgungMuster with
    weg := .disziplinarverfahren, verfuegungOderAnzeige := some ⟨2026, 3, 2⟩, einleitung := some ⟨2026, 9, 1⟩,
    zustellungEinleitung := some ⟨2026, 9, 10⟩ }

/-- Beispiele (alle Ausgänge, Nachbartage). -/
example :
    pruefeVerjaehrung verfolgungMuster ⟨2026, 7, 15⟩ = .verfolgbar ∧
    pruefeVerjaehrung { verfolgungMuster with verfuegungOderAnzeige := some ⟨2026, 7, 16⟩ } ⟨2026, 7, 16⟩ = .verjaehrtZ1SechsMonate ∧
    pruefeVerjaehrung { verfolgungMuster with verfuegungOderAnzeige := some ⟨2026, 7, 16⟩, hemmungTage := 1 } ⟨2026, 7, 16⟩ = .verfolgbar ∧
    pruefeVerjaehrung { verfolgungMuster with verfuegungOderAnzeige := some ⟨2026, 7, 16⟩, hemmungAbs2aTage := 1 } ⟨2026, 7, 16⟩ = .verfolgbar ∧
    -- Kenntnis am 11. März 2027: sechs Monate enden am Samstag, 11. September; am Montag, 13. September, ist offen, ob die Frist verschoben ist
    pruefeVerjaehrung
      { verfolgungMuster with kenntnis := ⟨2027, 3, 11⟩, ende := ⟨2027, 3, 1⟩, verfuegungOderAnzeige := some ⟨2027, 9, 13⟩ } ⟨2027, 9, 13⟩ =
      .offenFristende ∧
    pruefeVerjaehrung verfahrenMuster ⟨2029, 9, 10⟩ = .verfolgbar ∧
    pruefeVerjaehrung verfahrenMuster ⟨2029, 9, 11⟩ = .verjaehrtAbs1a ∧
    pruefeVerjaehrung { verfahrenMuster with hemmungTage := 1 } ⟨2029, 9, 11⟩ = .verfolgbar ∧
    pruefeVerjaehrung { verfahrenMuster with hemmungAbs2aTage := 1 } ⟨2029, 9, 11⟩ = .verjaehrtAbs1a ∧
    pruefeVerjaehrung { verfahrenMuster with einleitung := some ⟨2027, 1, 19⟩ } ⟨2027, 2, 1⟩ = .verjaehrtZ2EinJahr ∧
    pruefeVerjaehrung { verfolgungMuster with kenntnis := ⟨2029, 4, 1⟩, verfuegungOderAnzeige := some ⟨2029, 6, 1⟩ } ⟨2029, 6, 1⟩ =
      .verjaehrtZ3DreiJahre ∧
    pruefeVerjaehrung
      { verfolgungMuster with
        kenntnis := ⟨2029, 4, 1⟩, verfuegungOderAnzeige := some ⟨2029, 6, 1⟩, strafrechtlicheVerjaehrungJahre := some 5 } ⟨2029, 6, 1⟩ =
      .verfolgbar ∧
    pruefeVerjaehrung { verfolgungMuster with kenntnis := ⟨2022, 12, 31⟩, ende := ⟨2022, 12, 1⟩ } ⟨2026, 7, 15⟩ = .altesRecht ∧
    pruefeVerjaehrung { verfolgungMuster with kenntnis := ⟨2023, 1, 1⟩, ende := ⟨2022, 12, 1⟩, verfuegungOderAnzeige := some ⟨2023, 2, 1⟩ }
      ⟨2023, 2, 1⟩ = .verfolgbar := by
  decide +kernel

/-! ## Suspendierung (§ 112 BDG) -/

/-- Sachverhalt der Pflicht zur Suspendierung (§ 112 Abs 1 und 2 BDG). -/
structure Suspendierungslage where
  /-- Z 1: Untersuchungshaft verhängt. -/
  untersuchungshaft : Bool
  /-- Z 2: Rechtswirksame Anklage wegen eines in § 20 Abs 1 Z 3a angeführten Delikts. -/
  anklageDeliktNachParagraph20 : Bool
  /-- Z 2: Die Anklage bezieht sich auf die Tatbegehung ab dem 1. Jänner 2013. -/
  tatAb2013 : Bool
  /-- Z 3: Belassung im Dienst gefährdet wegen der Art der zur Last gelegten Dienstpflichtverletzungen das Ansehen des Amtes oder wesentliche Interessen
      des Dienstes. -/
  gefaehrdungAmtOderDienst : Wertung
  /-- Abs 2 Satz 3: Die Disziplinaranzeige ist bei der Bundesdisziplinarbehörde eingelangt. -/
  anzeigeBeiDisziplinarbehoerde : Bool
  /-- Rechtsprechung (VwGH Ro 2022/09/0003): Es liegt auf der Hand, dass das Disziplinarverfahren einzustellen wäre. -/
  einstellungOffenkundig : Bool

/-- Ergebnis nach § 112 Abs 1 und 2. -/
inductive Suspendierungspflicht where
  /-- Die Dienstbehörde hat die vorläufige Suspendierung zu verfügen. -/
  | vorlaeufigZuVerfuegen
  /-- Nach Einlangen der Anzeige hat die Bundesdisziplinarbehörde die Suspendierung zu verfügen. -/
  | durchDisziplinarbehoerde
  /-- Kein Fall des Abs 1. -/
  | keinFallDesAbs1
  /-- Wegen offenkundiger Einstellungsgründe unzulässig (Rechtsprechung). -/
  | unzulaessig
  /-- Die Gefährdung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 112 Abs 1 und Abs 2 Satz 3 BDG. @key p112/abs1/satz1 @key p112/abs1/z1 @key p112/abs1/z2 @key p112/abs1/z3 @key p112/abs2/satz3 -/
def suspendierungspflicht (l : Suspendierungslage) : Suspendierungspflicht :=
  match Wertung.oder (.ofBool (l.untersuchungshaft || (l.anklageDeliktNachParagraph20 && l.tatAb2013))) l.gefaehrdungAmtOderDienst with
  | .nein => .keinFallDesAbs1
  | w =>
      if l.einstellungOffenkundig then .unzulaessig
      else if w == .offen then .offen
      else if l.anzeigeBeiDisziplinarbehoerde then .durchDisziplinarbehoerde else .vorlaeufigZuVerfuegen

/-- Muster: keiner der Gründe. -/
def suspendierungMuster : Suspendierungslage :=
  { untersuchungshaft := false, anklageDeliktNachParagraph20 := false, tatAb2013 := false, gefaehrdungAmtOderDienst := .nein,
    anzeigeBeiDisziplinarbehoerde := false, einstellungOffenkundig := false }

/-- Befund: Nach Einlangen der Anzeige verfügt nie mehr die Dienstbehörde vorläufig. -/
theorem bdg_susp_nach_anzeige_disziplinarbehoerde (l : Suspendierungslage) (h : l.anzeigeBeiDisziplinarbehoerde = true) :
    suspendierungspflicht l ≠ .vorlaeufigZuVerfuegen := by
  unfold suspendierungspflicht
  rw [h]
  split
  · simp
  · split
    · simp
    · split <;> simp

/- @nicht-modelliert p112/abs1/s1: Verständigungspflicht des Strafgerichts gegenüber der Dienstbehörde; keine Folge für die Suspendierung selbst -/

/-- § 112 Abs 2 Satz 1: Letzter Tag, bis zu dem die Bundesdisziplinarbehörde über die Suspendierung zu entscheiden hat: ein Monat nach Mitteilung.
    @key p112/abs2/satz1 -/
def entscheidungsfristEnde (mitteilung : Datum) : Datum := mitteilung.plusMonate 1

/-- Art der Suspendierung für die Bezugskürzung. -/
inductive Suspendierungsart where
  /-- Vorläufige Suspendierung durch die Dienstbehörde: Auszahlung ohne Kürzung. -/
  | vorlaeufig
  /-- Suspendierung durch die Bundesdisziplinarbehörde oder das Bundesverwaltungsgericht: Kürzung auf zwei Drittel. -/
  | verfuegt
  deriving DecidableEq, Repr

/-- § 112 Abs 4 und 5 BDG: Auszahlung eines Monats (in Cent). `nebeneinkuenfte` sind die Einkünfte aus einer erwerbsmäßigen oder unzulässigen
    Nebenbeschäftigung während der Suspendierung (`none`: nicht bekannt gegeben, dann gilt der Monatsbezug als Einkommen, Abs 5 Satz 3);
    `nebenbeschaeftigung` heißt, dass die Voraussetzung des Abs 5 vorliegt. Zwei Drittel werden abgerundet (Lesart).
    @key p112/abs4/satz1 @key p112/abs4/satz2 @key p112/abs5/satz1 @key p112/abs5/satz2 @key p112/abs5/satz3 -/
def auszahlung (monatsbezug : Nat) (art : Suspendierungsart) (nebenbeschaeftigung : Bool) (nebeneinkuenfte : Option Nat) : Nat :=
  match art with
  | .vorlaeufig => monatsbezug
  | .verfuegt =>
      let basis := 2 * monatsbezug / 3
      if nebenbeschaeftigung then basis - (nebeneinkuenfte.getD monatsbezug - monatsbezug / 3) else basis

/-- Befund: Bei der verfügten Suspendierung wird nie mehr als zwei Drittel (abgerundet) ausgezahlt. -/
theorem auszahlung_gekuerzt_hoechstens_zwei_drittel (m : Nat) (b : Bool) (e : Option Nat) :
    auszahlung m .verfuegt b e ≤ 2 * m / 3 := by
  by_cases hb : b = true <;> simp [auszahlung, hb]

/-- Befund: Bei der vorläufigen Suspendierung wird ungekürzt ausgezahlt, auch bei Nebenbeschäftigung. -/
theorem vorlaeufig_ungekuerzt (m : Nat) (b : Bool) (e : Option Nat) : auszahlung m .vorlaeufig b e = m := by
  simp [auszahlung]

/-- § 112 Abs 4 Satz 3: Der nach Verfügung der Suspendierung hereinzubringende, über die gekürzten Bezüge hinaus ausgezahlte Betrag eines
    Monats: der in der vorläufigen Suspendierung ungekürzt ausgezahlte Monatsbezug minus der nach Verfügung gekürzten Auszahlung (`auszahlung`,
    mit der Erhöhung der Kürzung nach Abs 5). Ein guter Glaube schützt nicht: sinngemäß gilt § 13a Abs 2 bis 4 GehG, nicht dessen Abs 1.
    @key p112/abs4/satz3 -/
def rueckforderungJeMonat (monatsbezug : Nat) (nebenbeschaeftigung : Bool) (nebeneinkuenfte : Option Nat) : Nat :=
  monatsbezug - auszahlung monatsbezug .verfuegt nebenbeschaeftigung nebeneinkuenfte

/-- § 112 Abs 4 Satz 4: Die Kürzung ist zu vermindern oder aufzuheben, soweit das monatliche Gesamteinkommen (samt Familienangehörigen, für die
    Sorgepflicht besteht) den Mindestsatz nach § 26 Abs 5 PG 1965 nicht erreicht: die Verminderung in Cent.
    @key p112/abs4/satz4 -/
def verminderungDerKuerzung (kuerzung gesamteinkommen mindestsatz : Nat) : Nat := min kuerzung (mindestsatz - gesamteinkommen)

/-- Befund: Vermindert wird nie um mehr als die Kürzung. -/
theorem bdg_susp_verminderung_hoechstens_kuerzung (k g m : Nat) : verminderungDerKuerzung k g m ≤ k := by
  unfold verminderungDerKuerzung; omega

/-- § 112 Abs 8: Wird die Kürzung auf Antrag vermindert oder aufgehoben, wirkt die Verfügung mit dem Tag der Antragstellung: gilt sie für den Tag
    `tag`? `none`: ohne Antrag (von Amts wegen) sagt das Gesetz nichts. @key p112/abs8 -/
def verminderungWirkt (antragstag : Option Datum) (tag : Datum) : Option Bool := antragstag.map (·.le tag)

/-- Stand einer Suspendierung nach § 112 Abs 2 Satz 2 und Abs 6. -/
inductive Suspendierungsstand where
  /-- Sie ist beendet. -/
  | beendet
  /-- Die Bundesdisziplinarbehörde hat sie unverzüglich aufzuheben. -/
  | aufzuheben
  /-- Aus diesen Regeln endet sie nicht. -/
  | dauertFort
  deriving DecidableEq, Repr

/-- § 112 Abs 2 Satz 2 und Abs 6: Ende. @key p112/abs2/satz2 @key p112/abs6/satz1 @key p112/abs6/satz2 -/
def suspendierungsstand (art : Suspendierungsart) (entscheidungUeberSuspendierungRechtskraeftig verfahrenRechtskraeftigBeendet umstaendeWeggefallen : Bool) :
    Suspendierungsstand :=
  if verfahrenRechtskraeftigBeendet || (art == .vorlaeufig && entscheidungUeberSuspendierungRechtskraeftig) then .beendet
  else if umstaendeWeggefallen then .aufzuheben else .dauertFort

/-- Entscheidungen, gegen die die Disziplinaranwaltschaft nach § 112 Abs 3 Beschwerde erheben kann. -/
inductive Suspendierungsentscheidung where
  /-- Die Bundesdisziplinarbehörde verfügt keine Suspendierung. -/
  | keineSuspendierung
  /-- Die Bundesdisziplinarbehörde hebt eine Suspendierung auf. -/
  | aufhebung
  /-- Eine Suspendierung wird verfügt. -/
  | verfuegung
  deriving DecidableEq, Repr

/-- § 112 Abs 3: Beschwerderecht der Disziplinaranwaltschaft an das BVwG (gegen die Verfügung steht es ihr nach dieser Bestimmung nicht zu).
    @key p112/abs3 -/
def anwaltBeschwerde (e : Suspendierungsentscheidung) : Bool := e == .keineSuspendierung || e == .aufhebung

/-- § 112 Abs 7: Hat die Beschwerde gegen eine (vorläufige) Suspendierung oder die Entscheidung über die Kürzung aufschiebende Wirkung? Nie.
    @key p112/abs7 -/
def beschwerdeAufschiebend (_gegenSuspendierungOderKuerzung : Bool) : Option Bool :=
  if _gegenSuspendierungOderKuerzung then some false else none

example :
    suspendierungspflicht { suspendierungMuster with untersuchungshaft := true } = .vorlaeufigZuVerfuegen ∧
    suspendierungspflicht { suspendierungMuster with anklageDeliktNachParagraph20 := true, tatAb2013 := true } = .vorlaeufigZuVerfuegen ∧
    suspendierungspflicht { suspendierungMuster with anklageDeliktNachParagraph20 := true } = .keinFallDesAbs1 ∧
    suspendierungspflicht { suspendierungMuster with tatAb2013 := true } = .keinFallDesAbs1 ∧
    suspendierungspflicht { suspendierungMuster with gefaehrdungAmtOderDienst := .ja } = .vorlaeufigZuVerfuegen ∧
    suspendierungspflicht { suspendierungMuster with gefaehrdungAmtOderDienst := .offen } = .offen ∧
    suspendierungspflicht { suspendierungMuster with untersuchungshaft := true, anzeigeBeiDisziplinarbehoerde := true } = .durchDisziplinarbehoerde ∧
    suspendierungspflicht { suspendierungMuster with untersuchungshaft := true, einstellungOffenkundig := true } = .unzulaessig ∧
    suspendierungspflicht { suspendierungMuster with einstellungOffenkundig := true } = .keinFallDesAbs1 ∧
    entscheidungsfristEnde ⟨2026, 12, 31⟩ = ⟨2027, 1, 31⟩ ∧ entscheidungsfristEnde ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧
    auszahlung 300000 .vorlaeufig false none = 300000 ∧ auszahlung 300000 .verfuegt false none = 200000 ∧
    -- Nebeneinkünfte 150000: ein Drittel (100000) wird um 50000 überschritten, Auszahlung 200000 - 50000
    auszahlung 300000 .verfuegt true (some 150000) = 150000 ∧
    -- Nebeneinkünfte nicht bekannt gegeben: der Monatsbezug gilt als Einkommen, Auszahlung auf 0
    auszahlung 300000 .verfuegt true none = 0 ∧
    rueckforderungJeMonat 300000 false none = 100000 ∧
    -- mit Nebeneinkünften 150000 ist die Kürzung um 50000 höher: 150000 sind hereinzubringen
    rueckforderungJeMonat 300000 true (some 150000) = 150000 ∧
    verminderungDerKuerzung 100000 100000 130839 = 30839 ∧ verminderungDerKuerzung 20000 100000 130839 = 20000 ∧
    verminderungDerKuerzung 100000 130839 130839 = 0 ∧ verminderungDerKuerzung 100000 200000 130839 = 0 ∧
    verminderungWirkt (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = some true ∧
    verminderungWirkt (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = some false ∧ verminderungWirkt none ⟨2027, 3, 1⟩ = none ∧
    suspendierungsstand .vorlaeufig true false false = .beendet ∧ suspendierungsstand .verfuegt true false false = .dauertFort ∧
    suspendierungsstand .verfuegt false true false = .beendet ∧ suspendierungsstand .verfuegt false false true = .aufzuheben ∧
    suspendierungsstand .vorlaeufig false false false = .dauertFort ∧
    anwaltBeschwerde .keineSuspendierung = true ∧ anwaltBeschwerde .aufhebung = true ∧ anwaltBeschwerde .verfuegung = false ∧
    beschwerdeAufschiebend true = some false ∧ beschwerdeAufschiebend false = none := by
  decide

/-! ## Einstellung, Verhandlung und Erkenntnis (§§ 118, 125a, 126 BDG) -/

/-- Gründe der Einstellung nach § 118 Abs 1 BDG. -/
inductive Einstellungsgrund where
  /-- Z 1: nicht begangen oder Strafbarkeit ausgeschlossen. -/
  | nichtBegangen
  /-- Z 2: nicht erweisbar oder keine Dienstpflichtverletzung. -/
  | nichtErwiesen
  /-- Z 3: Umstände, die die Verfolgung ausschließen. -/
  | verfolgungAusgeschlossen
  /-- Z 4: geringe Schuld, keine oder unbedeutende Folgen, Bestrafung nicht geboten. -/
  | geringfuegig
  deriving DecidableEq, Repr

/-- Sachverhalt für § 118 BDG. -/
structure Einstellungslage where
  /-- Das öffentlich-rechtliche Dienstverhältnis des Beschuldigten endet (Abs 2). -/
  dienstverhaeltnisEndet : Bool
  /-- Z 1. -/
  nichtBegangenOderStrafbarkeitAusgeschlossen : Bool
  /-- Z 2. -/
  nichtErwiesenOderKeineDpv : Bool
  /-- Z 3. -/
  verfolgungAusgeschlossen : Bool
  /-- Z 4: Schuld gering. -/
  schuldGering : Wertung
  /-- Z 4: Tat ohne oder nur mit unbedeutenden Folgen. -/
  folgenUnbedeutend : Wertung
  /-- Z 4: Bestrafung ist nicht geboten (weder Spezial- noch Generalprävention). -/
  bestrafungNichtGeboten : Wertung

/-- Stand des Disziplinarverfahrens nach § 118. -/
inductive Verfahrensstand where
  /-- Kein Einstellungsgrund: das Verfahren geht weiter. -/
  | fortzufuehren
  /-- Mit Bescheid einzustellen, aus dem Grund. -/
  | einzustellenMitBescheid (grund : Einstellungsgrund)
  /-- Gilt als eingestellt (Abs 2), ohne Bescheid. -/
  | giltAlsEingestellt
  /-- Ob die Voraussetzungen der Z 4 vorliegen, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 118 Abs 1 und 2 BDG. Bei mehreren Gründen gilt der erste in der Reihenfolge Z 1 bis Z 4.
    @key p118/abs1/satz1 @key p118/abs1/z1 @key p118/abs1/z2 @key p118/abs1/z3 @key p118/abs1/z4 @key p118/abs2 -/
def pruefeEinstellung (l : Einstellungslage) : Verfahrensstand :=
  if l.dienstverhaeltnisEndet then .giltAlsEingestellt
  else if l.nichtBegangenOderStrafbarkeitAusgeschlossen then .einzustellenMitBescheid .nichtBegangen
  else if l.nichtErwiesenOderKeineDpv then .einzustellenMitBescheid .nichtErwiesen
  else if l.verfolgungAusgeschlossen then .einzustellenMitBescheid .verfolgungAusgeschlossen
  else match Wertung.und (Wertung.und l.schuldGering l.folgenUnbedeutend) l.bestrafungNichtGeboten with
    | .ja => .einzustellenMitBescheid .geringfuegig
    | .offen => .offen
    | .nein => .fortzufuehren

/-- Befund: Wenn das Dienstverhältnis endet, gilt das Verfahren als eingestellt, ohne dass ein Bescheid nötig ist. -/
theorem dienstverhaeltnis_ende_beendet_verfahren (l : Einstellungslage) (h : l.dienstverhaeltnisEndet = true) :
    pruefeEinstellung l = .giltAlsEingestellt := by
  simp [pruefeEinstellung, h]

/-- Befund: Z 4 verlangt alle drei Merkmale: fehlt eines feststehend, ist (ohne anderen Grund) fortzuführen. -/
theorem geringfuegig_nur_kumulativ (l : Einstellungslage) (h0 : l.dienstverhaeltnisEndet = false)
    (h1 : l.nichtBegangenOderStrafbarkeitAusgeschlossen = false) (h2 : l.nichtErwiesenOderKeineDpv = false)
    (h3 : l.verfolgungAusgeschlossen = false) (h : l.bestrafungNichtGeboten = .nein) :
    pruefeEinstellung l = .fortzufuehren := by
  have hw : Wertung.und (Wertung.und l.schuldGering l.folgenUnbedeutend) l.bestrafungNichtGeboten = .nein := by
    rw [h]; cases l.schuldGering <;> cases l.folgenUnbedeutend <;> decide
  simp [pruefeEinstellung, h0, h1, h2, h3, hw]

/-- § 118 Abs 3: Von der Einstellung (auch der kraft Gesetzes) ist die Dienstbehörde unverzüglich zu verständigen. @key p118/abs3 -/
def dienstbehoerdeZuVerstaendigen (s : Verfahrensstand) : Bool :=
  match s with
  | .einzustellenMitBescheid _ | .giltAlsEingestellt => true
  | _ => false

/-- Muster: kein Grund, Z 4 verneint. -/
def einstellungMuster : Einstellungslage :=
  { dienstverhaeltnisEndet := false, nichtBegangenOderStrafbarkeitAusgeschlossen := false, nichtErwiesenOderKeineDpv := false,
    verfolgungAusgeschlossen := false, schuldGering := .ja, folgenUnbedeutend := .ja, bestrafungNichtGeboten := .nein }

example :
    pruefeEinstellung { einstellungMuster with bestrafungNichtGeboten := .ja } = .einzustellenMitBescheid .geringfuegig ∧
    pruefeEinstellung einstellungMuster = .fortzufuehren ∧
    pruefeEinstellung { einstellungMuster with bestrafungNichtGeboten := .offen } = .offen ∧
    pruefeEinstellung { einstellungMuster with dienstverhaeltnisEndet := true, nichtBegangenOderStrafbarkeitAusgeschlossen := true } =
      .giltAlsEingestellt ∧
    pruefeEinstellung { einstellungMuster with nichtBegangenOderStrafbarkeitAusgeschlossen := true } = .einzustellenMitBescheid .nichtBegangen ∧
    pruefeEinstellung { einstellungMuster with nichtErwiesenOderKeineDpv := true } = .einzustellenMitBescheid .nichtErwiesen ∧
    pruefeEinstellung { einstellungMuster with verfolgungAusgeschlossen := true } = .einzustellenMitBescheid .verfolgungAusgeschlossen ∧
    dienstbehoerdeZuVerstaendigen .giltAlsEingestellt = true ∧
    dienstbehoerdeZuVerstaendigen (.einzustellenMitBescheid .geringfuegig) = true ∧ dienstbehoerdeZuVerstaendigen .fortzufuehren = false ∧
    dienstbehoerdeZuVerstaendigen .offen = false := by
  decide

/-- Ergebnis zur Verhandlung in Abwesenheit (§ 125a Abs 1 BDG). -/
inductive Abwesenheitsverhandlung where
  /-- Die Verhandlung kann in Abwesenheit des Beschuldigten durchgeführt werden. -/
  | moeglich
  /-- Nicht möglich. -/
  | nichtMoeglich
  deriving DecidableEq, Repr

/-- § 125a Abs 1 BDG: @key p125a/abs1
    Ladung ordnungsgemäß zugestellt, Beschuldigter nicht erschienen und nachweislich auf die Säumnisfolge hingewiesen. -/
def abwesenheitsverhandlung (ladungZugestellt erschienen nachweislichHingewiesen : Bool) : Abwesenheitsverhandlung :=
  if ladungZugestellt && !erschienen && nachweislichHingewiesen then .moeglich else .nichtMoeglich

/-- § 126 Abs 3: @key p126/abs3
    Letzter Tag, bis zu dem die schriftliche Ausfertigung zuzustellen ist: zwei Wochen nach dem Tag der Beschlussfassung (14 Tage, Lesart). -/
def zustellfristAusfertigung (beschluss : Datum) : Datum := beschluss.plusTage 14

example :
    abwesenheitsverhandlung true false true = .moeglich ∧ abwesenheitsverhandlung true false false = .nichtMoeglich ∧
    abwesenheitsverhandlung true true true = .nichtMoeglich ∧ abwesenheitsverhandlung false false true = .nichtMoeglich ∧
    (zustellfristAusfertigung ⟨2026, 11, 20⟩).le ⟨2026, 12, 4⟩ = true ∧ (zustellfristAusfertigung ⟨2026, 11, 20⟩).le ⟨2026, 12, 3⟩ = false := by
  decide

/-- § 125a Abs 2: Von der mündlichen Verhandlung darf ungeachtet eines Parteienantrages Abstand genommen werden, wenn der Sachverhalt infolge
    Bindung an die Tatsachenfeststellung eines rechtskräftigen strafgerichtlichen Urteils oder Straferkenntnisses eines Verwaltungsgerichts hinreichend
    geklärt ist (Wertung). @key p125a/abs2/satz1 -/
def verhandlungEntbehrlich (bindendeFeststellung : Bool) (sachverhaltHinreichendGeklaert : Wertung) : Wertung :=
  Wertung.und (.ofBool bindendeFeststellung) sachverhaltHinreichendGeklaert

/- @nicht-modelliert p125a/abs2/satz2: Anmerkung über die Aufhebung des Abs 3; kein Normtext -/

/-- § 125a Abs 4: In den Fällen des Abs 1 (Abwesenheit) ist vor der schriftlichen Erlassung Gelegenheit zur Stellungnahme zu geben. Sonst sagt
    der Absatz nichts. @key p125a/abs4 -/
def stellungnahmeGelegenheit (inAbwesenheitVerhandelt : Bool) : Option Bool := if inAbwesenheitVerhandelt then some true else none

/-- § 126 Abs 1: Wurde mündlich verhandelt, darf nur das in der Verhandlung Vorgekommene und die Stellungnahme nach § 125a Abs 4 berücksichtigt werden.
    Ohne Verhandlung sagt der Absatz nichts. @key p126/abs1 -/
def beruecksichtigbar (verhandelt inVerhandlungVorgekommen stellungnahmeAbs4 : Bool) : Option Bool :=
  if verhandelt then some (inVerhandlungVorgekommen || stellungnahmeAbs4) else none

/-- Inhalt des Spruchs. -/
inductive Spruch where
  /-- Freispruch. -/
  | freispruch
  /-- Schuldspruch mit Strafe. -/
  | schuldspruchMitStrafe
  /-- Schuldspruch ohne Strafausspruch (§ 115). -/
  | schuldspruchOhneStrafe
  deriving DecidableEq, Repr

/-- § 126 Abs 2: Schuldspruch oder Freispruch; bei Schuldspruch Strafe, sofern nicht nach § 115 abgesehen wird. @key p126/abs2 -/
def spruch (schuldig absehenNachParagraph115 : Bool) : Spruch :=
  if !schuldig then .freispruch else if absehenNachParagraph115 then .schuldspruchOhneStrafe else .schuldspruchMitStrafe

/- @nicht-modelliert p126/abs4/satz1: Verständigung der anderen Partei und der Dienstbehörde über eine Beschwerde
   @nicht-modelliert p126/abs4/satz2: Übermittlung einer Beschwerdevorentscheidung an die Dienstbehörde
   @nicht-modelliert p126/abs5: Verständigung über den Eintritt der Rechtskraft -/

example :
    verhandlungEntbehrlich true .ja = .ja ∧ verhandlungEntbehrlich false .ja = .nein ∧ verhandlungEntbehrlich true .offen = .offen ∧
    stellungnahmeGelegenheit true = some true ∧ stellungnahmeGelegenheit false = none ∧
    beruecksichtigbar true true false = some true ∧ beruecksichtigbar true false true = some true ∧
    beruecksichtigbar true false false = some false ∧ beruecksichtigbar false true false = none ∧
    spruch false true = .freispruch ∧ spruch true false = .schuldspruchMitStrafe ∧ spruch true true = .schuldspruchOhneStrafe := by
  decide

/-- § 94 Abs 4: Eine kürzere strafrechtliche Verjährung verkürzt die Frist nicht. -/
example : fristJahreZ3 { verfolgungMuster with strafrechtlicheVerjaehrungJahre := some 2 } = 3 := by decide

/-- Die Fristenliste: im Verfahrensweg vier Fristen in der Reihenfolge Z 1, Z 2, Z 3 und Abs 1a; ohne Zustellung der Einleitung läuft Abs 1a nicht. -/
example : (fristen { verfahrenMuster with zustellungEinleitung := none } ⟨2040, 1, 1⟩).map (·.1) =
      [.verjaehrtZ1SechsMonate, .verjaehrtZ2EinJahr, .verjaehrtZ3DreiJahre, .verjaehrtAbs1a] ∧
    (fristen { verfahrenMuster with zustellungEinleitung := none } ⟨2040, 1, 1⟩).getLast?.map (·.2) = some .ja := by
  decide +kernel

/- Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): 212 Mutanten, 195 gültig, 182 getötet, 13 überlebt: vertauschte Argumente von `Wertung.und` sind gleichwertig (2), die übrigen ändern nur Tage der Beispieldaten `verfolgungMuster` und `verfahrenMuster`, die für keine Prüfung maßgeblich sind (11). Die Sätze `ruhestandsstrafe_ohne_geldbusse_und_entlassung` und `vorlaeufig_ungekuerzt` haben keinen brechenden Mutanten (sie folgen aus dem Datentyp beziehungsweise dem ersten Zweig). -/

end AustrianLawLean.BDG.Disziplinar
