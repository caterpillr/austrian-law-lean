import AustrianLawLean.Grundlagen.Datum

/-!
# Bundesbeamte: Disziplinarrecht, Strafen, Verjährung, Suspendierung und Einstellung (§§ 91, 92, 93, 94, 112, 118, 125a, 126, 134 BDG 1979)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979)
§ 91 (`NOR40215894`), § 92 (`NOR40250363`), § 93 (`NOR40103588`), § 94 (`NOR40250364`), § 112 (`NOR40230014`), § 118 (`NOR40185497`),
§ 125a (`NOR40215913`), § 126 (`NOR40215915`), § 134 (`NOR40133734`). Alle neun lauten in der Fassung vom 2. Jänner 2027 gleich;
eine kundgemachte künftige Fassung gibt es nicht. Die Pflichten, an die das Disziplinarrecht anknüpft, stehen in `Dienstpflichten`;
die Folgen für das Dienstverhältnis im Übrigen (Entlassung nach § 20 BDG) in `Aufloesung`.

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

Abgefragt: `ris.py judikatur "BDG 1979 §92" --gericht Vwgh --text` (581 Treffer, die ersten zehn gelesen) und `… §94 Abs1 Z2` (15 Treffer, alle gelesen; sie betreffen zum Teil die Fassung vor der Novelle 2012).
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
* **Fristberechnung:** „Innerhalb von sechs Monaten“ usw. wird mit `Datum.plusMonate` gerechnet (Klemmregel am Monatsende), das Fristende ist der Tag selbst, die Hemmung wird in Tagen
  an das Fristende angehängt. Das Gesetz sagt nichts über die Anwendung der AVG-Regeln. **Issue-Kandidat.**
* **Hemmung:** Die Hemmungstage (Abs 2 und 3) bekommt das Modell als Summe nicht überlappender Zeiten; welche Zeiten zu zählen sind, ist nicht modelliert.
* **Rundung bei der Kürzung (Abs 4):** Zwei Drittel werden in Cent abgerundet (`2 * Monatsbezug / 3`); das Gesetz regelt die Rundung nicht. **Issue-Kandidat.**
* **Abs 5:** Die Einkünfte werden monatlich gemessen; die erhöhte Kürzung kann die Auszahlung nicht unter null drücken.
* **§ 118 Abs 1 Z 4:** Alle drei Merkmale sind kumulativ gelesen (Schuld gering, keine oder unbedeutende Folgen, Bestrafung nicht geboten); für `Z 1 bis 3` genügt je ein Grund.

## Nicht modelliert

* Das Verfahren im Übrigen: Disziplinaranzeige (§ 111), Einleitung (§ 123), Disziplinarverfügung (§§ 131, 132), Verhandlung (§§ 124, 125a im Übrigen), Disziplinarerkenntnis (§ 126 im Übrigen),
  Beschwerde (§ 135a), Wiederaufnahme, Strafaussprüche und das Absehen von der Strafe (§ 115), Tilgung (§ 134a), Verjährung der Strafvollstreckung.
* Die Hemmungsgründe des § 94 Abs 2 und 3 im Einzelnen (nur die Summe der Hemmungstage), die Bundesdisziplinarbehörde als Behörde und Disziplinaranwalt.
* Die Verminderung der Kürzung nach § 112 Abs 4 Satz 4 und § 26 Abs 5 PG 1965, die Rückforderung nach § 13a GehG (AP 133), § 112 Abs 3, 6 bis 8.
* Das Verhalten der Soldaten (§ 91 Abs 2: Heeresdisziplinargesetz 2014).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BDG.Disziplinar

open AustrianLawLean.Grundlagen

/-! ## Strafen (§§ 92, 93, 134 BDG) -/

/-- Die Disziplinarstrafen des aktiven Beamten nach § 92 Abs 1 BDG: genau vier (die Ermahnung gehört nicht dazu, VwGH Ra 2024/09/0018). -/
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

/-- § 92 Abs 1 Z 2 und 3 BDG. -/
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

/-- § 92 Abs 2 BDG: Maßgeblicher Monatsbezug (ohne Kürzungen): der zum Zeitpunkt des Erkenntnisses oder der Verfügung gebührende, sonst der letzte
    gebührende. -/
def massgeblicherMonatsbezug (aktuell : Option Nat) (letzter : Nat) : Nat := aktuell.getD letzter

/-- § 93 Abs 2 BDG: Aus den Schweregraden mehrerer gleichzeitig abgeurteilter Dienstpflichtverletzungen: die schwerste als Bemessungsgrundlage
    und die Zahl der Erschwerungsgründe (jede weitere Verletzung). `none` bei keiner Verletzung. -/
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
    massgeblicherMonatsbezug (some 300000) 250000 = 300000 ∧ massgeblicherMonatsbezug none 250000 = 250000 ∧
    schwersteUndErschwerungen [2, 5, 3] = some (5, 2) ∧ schwersteUndErschwerungen [] = none := by
  decide

/-- Die Disziplinarstrafen gegen Beamte des Ruhestandes nach § 134 BDG. -/
inductive Ruhestandsstrafe where
  /-- Z 1: Verweis. -/
  | verweis
  /-- Z 2: Geldstrafe bis zur Höhe von fünf Ruhebezügen. -/
  | geldstrafe
  /-- Z 3: Verlust aller aus dem Dienstverhältnis fließenden Rechte und Ansprüche. -/
  | verlustAllerRechte
  deriving DecidableEq, Repr

/-- § 134 Z 2 BDG: Eine Geldstrafe gegen einen Beamten des Ruhestandes ist zulässig bis fünf Ruhebezüge (in Cent). -/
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
  /-- Summe der gehemmten Tage (Abs 2 und 3, nicht überlappend). -/
  hemmungTage : Nat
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
  deriving DecidableEq, Repr

/-- Ein Tag liegt (falls vorhanden) spätestens am Fristende. -/
def innerhalb (tag : Option Datum) (fristende : Datum) : Bool :=
  match tag with
  | none => false
  | some d => d.le fristende

/-- Abs 1 Z 3 und Abs 4: Länge der Frist in Jahren: drei, bei längerer strafrechtlicher Verjährung diese. -/
def fristJahreZ3 (v : Verfolgung) : Nat :=
  match v.strafrechtlicheVerjaehrungJahre with
  | some j => max 3 j
  | none => 3

/-- § 94 Abs 1 bis 4 BDG: Prüfung, ob die Verfolgung wegen der Entscheidung am Tag `strafentscheidung` noch zulässig ist. -/
def pruefeVerjaehrung (v : Verfolgung) (strafentscheidung : Datum) : Verjaehrungspruefung :=
  let gehemmt : Datum → Datum := fun d => d.plusTage v.hemmungTage
  if !innerhalb v.verfuegungOderAnzeige (gehemmt (v.kenntnis.plusMonate 6)) then .verjaehrtZ1SechsMonate
  else match v.weg with
    | .disziplinarverfuegung =>
        if !innerhalb v.verfuegungOderAnzeige (gehemmt (v.ende.plusJahre (fristJahreZ3 v))) then .verjaehrtZ3DreiJahre
        else .verfolgbar
    | .disziplinarverfahren =>
        if !innerhalb v.einleitung (gehemmt (v.kenntnis.plusJahre 1)) then .verjaehrtZ2EinJahr
        else if !innerhalb v.einleitung (gehemmt (v.ende.plusJahre (fristJahreZ3 v))) then .verjaehrtZ3DreiJahre
        else match v.zustellungEinleitung with
          | some z => if strafentscheidung.le (gehemmt (z.plusJahre 3)) then .verfolgbar else .verjaehrtAbs1a
          | none => .verfolgbar

/-- Befund: Ohne Verfügung oder Anzeige ist die Verfolgung verjährt (Z 1), welcher Weg auch gewählt wurde. -/
theorem ohne_massnahme_verjaehrt (v : Verfolgung) (s : Datum) (h : v.verfuegungOderAnzeige = none) :
    pruefeVerjaehrung v s = .verjaehrtZ1SechsMonate := by
  simp [pruefeVerjaehrung, innerhalb, h]

/-- Befund: Die Frist ist nie kürzer als drei Jahre, auch bei kürzerer strafrechtlicher Verjährung (Abs 4). -/
theorem strafrechtliche_verjaehrung_nie_kuerzer (v : Verfolgung) : 3 ≤ fristJahreZ3 v := by
  unfold fristJahreZ3
  split <;> omega

/-- Beispiele (alle Ausgänge). Felder: Kenntnis, Ende, Weg, Verfügung oder Anzeige, Einleitung, Zustellung der Einleitung, Hemmungstage,
    strafrechtliche Verjährung. -/
example :
    -- Verfügung binnen sechs Monaten
    pruefeVerjaehrung ⟨⟨2026, 1, 15⟩, ⟨2026, 1, 10⟩, .disziplinarverfuegung, some ⟨2026, 7, 15⟩, none, none, 0, none⟩ ⟨2026, 7, 15⟩ =
      .verfolgbar ∧
    -- einen Tag zu spät
    pruefeVerjaehrung ⟨⟨2026, 1, 15⟩, ⟨2026, 1, 10⟩, .disziplinarverfuegung, some ⟨2026, 7, 16⟩, none, none, 0, none⟩ ⟨2026, 7, 16⟩ =
      .verjaehrtZ1SechsMonate ∧
    -- mit zwei Tagen Hemmung rechtzeitig
    pruefeVerjaehrung ⟨⟨2026, 1, 15⟩, ⟨2026, 1, 10⟩, .disziplinarverfuegung, some ⟨2026, 7, 16⟩, none, none, 2, none⟩ ⟨2026, 7, 16⟩ =
      .verfolgbar ∧
    -- Verfahren: Anzeige rechtzeitig, Einleitung nach mehr als einem Jahr
    pruefeVerjaehrung ⟨⟨2026, 1, 15⟩, ⟨2026, 1, 10⟩, .disziplinarverfahren, some ⟨2026, 3, 1⟩, some ⟨2027, 1, 16⟩, none, 0, none⟩ ⟨2027, 2, 1⟩ =
      .verjaehrtZ2EinJahr ∧
    -- Verfahren: Einleitung rechtzeitig, Strafe aber mehr als drei Jahre nach Zustellung
    pruefeVerjaehrung ⟨⟨2026, 1, 15⟩, ⟨2026, 1, 10⟩, .disziplinarverfahren, some ⟨2026, 3, 1⟩, some ⟨2026, 9, 1⟩, some ⟨2026, 9, 10⟩, 0, none⟩
      ⟨2029, 9, 11⟩ = .verjaehrtAbs1a ∧
    pruefeVerjaehrung ⟨⟨2026, 1, 15⟩, ⟨2026, 1, 10⟩, .disziplinarverfahren, some ⟨2026, 3, 1⟩, some ⟨2026, 9, 1⟩, some ⟨2026, 9, 10⟩, 0, none⟩
      ⟨2029, 9, 10⟩ = .verfolgbar ∧
    -- Z 3: Verfügung am 1. 6. 2029 gegen eine Verletzung, die am 10. 1. 2026 endete, Kenntnis erst am 1. 4. 2029
    pruefeVerjaehrung ⟨⟨2029, 4, 1⟩, ⟨2026, 1, 10⟩, .disziplinarverfuegung, some ⟨2029, 6, 1⟩, none, none, 0, none⟩ ⟨2029, 6, 1⟩ =
      .verjaehrtZ3DreiJahre ∧
    -- Z 3 verlängert durch strafrechtliche Verjährung von fünf Jahren
    pruefeVerjaehrung ⟨⟨2029, 4, 1⟩, ⟨2026, 1, 10⟩, .disziplinarverfuegung, some ⟨2029, 6, 1⟩, none, none, 0, some 5⟩ ⟨2029, 6, 1⟩ =
      .verfolgbar := by
  decide

/-! ## Suspendierung (§ 112 BDG) -/

/-- Sachverhalt der Pflicht zur vorläufigen Suspendierung (§ 112 Abs 1 BDG). -/
structure Suspendierungslage where
  /-- Z 1: Untersuchungshaft verhängt. -/
  untersuchungshaft : Bool
  /-- Z 2: Rechtswirksame Anklage wegen eines in § 20 Abs 1 Z 3a angeführten Delikts. -/
  anklageDeliktNachParagraph20 : Bool
  /-- Z 2: Die Anklage bezieht sich auf die Tatbegehung ab dem 1. Jänner 2013. -/
  tatAb2013 : Bool
  /-- Z 3: Belassung im Dienst gefährdet das Ansehen des Amtes oder wesentliche Interessen des Dienstes (Wertung). -/
  gefaehrdungAmtOderDienst : Bool

/-- Ergebnis nach § 112 Abs 1. -/
inductive Suspendierungspflicht where
  /-- Die Dienstbehörde hat die vorläufige Suspendierung zu verfügen. -/
  | vorlaeufigZuVerfuegen
  /-- Kein Fall des Abs 1. -/
  | keinFallDesAbs1
  deriving DecidableEq, Repr

/-- § 112 Abs 1 BDG. -/
def suspendierungspflicht (l : Suspendierungslage) : Suspendierungspflicht :=
  if l.untersuchungshaft || (l.anklageDeliktNachParagraph20 && l.tatAb2013) || l.gefaehrdungAmtOderDienst then .vorlaeufigZuVerfuegen
  else .keinFallDesAbs1

/-- § 112 Abs 2 Satz 1: Letzter Tag, bis zu dem die Bundesdisziplinarbehörde über die Suspendierung zu entscheiden hat: ein Monat nach Mitteilung. -/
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
    `nebenbeschaeftigung` heißt, dass die Voraussetzung des Abs 5 vorliegt. Zwei Drittel werden abgerundet (Lesart). -/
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
    mit der Erhöhung der Kürzung nach Abs 5). -/
def rueckforderungJeMonat (monatsbezug : Nat) (nebenbeschaeftigung : Bool) (nebeneinkuenfte : Option Nat) : Nat :=
  monatsbezug - auszahlung monatsbezug .verfuegt nebenbeschaeftigung nebeneinkuenfte

example :
    suspendierungspflicht ⟨true, false, false, false⟩ = .vorlaeufigZuVerfuegen ∧
    suspendierungspflicht ⟨false, true, true, false⟩ = .vorlaeufigZuVerfuegen ∧
    suspendierungspflicht ⟨false, true, false, false⟩ = .keinFallDesAbs1 ∧
    suspendierungspflicht ⟨false, false, false, true⟩ = .vorlaeufigZuVerfuegen ∧
    entscheidungsfristEnde ⟨2026, 12, 31⟩ = ⟨2027, 1, 31⟩ ∧ entscheidungsfristEnde ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧
    auszahlung 300000 .vorlaeufig false none = 300000 ∧ auszahlung 300000 .verfuegt false none = 200000 ∧
    -- Nebeneinkünfte 150000: ein Drittel (100000) wird um 50000 überschritten, Auszahlung 200000 - 50000
    auszahlung 300000 .verfuegt true (some 150000) = 150000 ∧
    -- Nebeneinkünfte nicht bekannt gegeben: der Monatsbezug gilt als Einkommen, Auszahlung auf 0
    auszahlung 300000 .verfuegt true none = 0 ∧
    rueckforderungJeMonat 300000 false none = 100000 ∧
    -- mit Nebeneinkünften 150000 ist die Kürzung um 50000 höher: 150000 sind hereinzubringen
    rueckforderungJeMonat 300000 true (some 150000) = 150000 := by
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
  schuldGering : Bool
  /-- Z 4: Tat ohne oder nur mit unbedeutenden Folgen. -/
  folgenUnbedeutend : Bool
  /-- Z 4: Bestrafung ist nicht geboten (weder Spezial- noch Generalprävention). -/
  bestrafungNichtGeboten : Bool

/-- Stand des Disziplinarverfahrens nach § 118. -/
inductive Verfahrensstand where
  /-- Kein Einstellungsgrund: das Verfahren geht weiter. -/
  | fortzufuehren
  /-- Mit Bescheid einzustellen, aus dem Grund. -/
  | einzustellenMitBescheid (grund : Einstellungsgrund)
  /-- Gilt als eingestellt (Abs 2), ohne Bescheid. -/
  | giltAlsEingestellt
  deriving DecidableEq, Repr

/-- § 118 Abs 1 und 2 BDG. Bei mehreren Gründen gilt der erste in der Reihenfolge Z 1 bis Z 4. -/
def pruefeEinstellung (l : Einstellungslage) : Verfahrensstand :=
  if l.dienstverhaeltnisEndet then .giltAlsEingestellt
  else if l.nichtBegangenOderStrafbarkeitAusgeschlossen then .einzustellenMitBescheid .nichtBegangen
  else if l.nichtErwiesenOderKeineDpv then .einzustellenMitBescheid .nichtErwiesen
  else if l.verfolgungAusgeschlossen then .einzustellenMitBescheid .verfolgungAusgeschlossen
  else if l.schuldGering && l.folgenUnbedeutend && l.bestrafungNichtGeboten then .einzustellenMitBescheid .geringfuegig
  else .fortzufuehren

/-- Befund: Wenn das Dienstverhältnis endet, gilt das Verfahren als eingestellt, ohne dass ein Bescheid nötig ist. -/
theorem dienstverhaeltnis_ende_beendet_verfahren (l : Einstellungslage) (h : l.dienstverhaeltnisEndet = true) :
    pruefeEinstellung l = .giltAlsEingestellt := by
  simp [pruefeEinstellung, h]

/-- Befund: Z 4 verlangt alle drei Merkmale: fehlt eines, ist (ohne anderen Grund) fortzuführen. -/
theorem geringfuegig_nur_kumulativ (l : Einstellungslage) (h0 : l.dienstverhaeltnisEndet = false)
    (h1 : l.nichtBegangenOderStrafbarkeitAusgeschlossen = false) (h2 : l.nichtErwiesenOderKeineDpv = false)
    (h3 : l.verfolgungAusgeschlossen = false) (h : l.bestrafungNichtGeboten = true → False) :
    pruefeEinstellung l = .fortzufuehren := by
  have hb : l.bestrafungNichtGeboten = false := by
    cases hh : l.bestrafungNichtGeboten
    · rfl
    · exact (h hh).elim
  simp [pruefeEinstellung, h0, h1, h2, h3, hb]

example :
    pruefeEinstellung ⟨false, false, false, false, true, true, true⟩ = .einzustellenMitBescheid .geringfuegig ∧
    pruefeEinstellung ⟨false, false, false, false, true, true, false⟩ = .fortzufuehren ∧
    pruefeEinstellung ⟨true, true, false, false, false, false, false⟩ = .giltAlsEingestellt ∧
    pruefeEinstellung ⟨false, true, false, false, false, false, false⟩ = .einzustellenMitBescheid .nichtBegangen ∧
    pruefeEinstellung ⟨false, false, true, false, false, false, false⟩ = .einzustellenMitBescheid .nichtErwiesen ∧
    pruefeEinstellung ⟨false, false, false, true, false, false, false⟩ = .einzustellenMitBescheid .verfolgungAusgeschlossen := by
  decide

/-- Ergebnis zur Verhandlung in Abwesenheit (§ 125a Abs 1 BDG). -/
inductive Abwesenheitsverhandlung where
  /-- Die Verhandlung kann in Abwesenheit des Beschuldigten durchgeführt werden. -/
  | moeglich
  /-- Nicht möglich. -/
  | nichtMoeglich
  deriving DecidableEq, Repr

/-- § 125a Abs 1 BDG: Ladung ordnungsgemäß zugestellt, Beschuldigter nicht erschienen und nachweislich auf die Säumnisfolge hingewiesen. -/
def abwesenheitsverhandlung (ladungZugestellt erschienen nachweislichHingewiesen : Bool) : Abwesenheitsverhandlung :=
  if ladungZugestellt && !erschienen && nachweislichHingewiesen then .moeglich else .nichtMoeglich

/-- § 126 Abs 3: Letzter Tag, bis zu dem die schriftliche Ausfertigung zuzustellen ist: zwei Wochen nach dem Tag der Beschlussfassung (14 Tage, Lesart). -/
def zustellfristAusfertigung (beschluss : Datum) : Datum := beschluss.plusTage 14

example :
    abwesenheitsverhandlung true false true = .moeglich ∧ abwesenheitsverhandlung true false false = .nichtMoeglich ∧
    abwesenheitsverhandlung true true true = .nichtMoeglich ∧ abwesenheitsverhandlung false false true = .nichtMoeglich ∧
    (zustellfristAusfertigung ⟨2026, 11, 20⟩).le ⟨2026, 12, 4⟩ = true ∧ (zustellfristAusfertigung ⟨2026, 11, 20⟩).le ⟨2026, 12, 3⟩ = false := by
  decide

end AustrianLawLean.BDG.Disziplinar
