import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Unterstützungsfonds für Menschen mit Behinderung: Zuwendungen, Rückzahlung, Mittel (§§ 22 bis 33 BBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer `10008713`:
§ 22 (`NOR40263944`), § 25 (`NOR12104710`), § 26 (`NOR12104711`), § 28 (`NOR40263945`), § 33 (`NOR40263946`), § 27
(`NOR40190449`), § 32 (`NOR40018837`). Zum Vergleich gelesen: die Fassung am 18. Juli 2024 (§ 22 `NOR40248418`, seit 1. 1. 2023:
gleiche Voraussetzungen, andere Anhörungsstelle; § 28 `NOR40248419` ohne Abs 3; § 33 `NOR40248422` nur Abs 2).

Zitate:
* **§ 22 Abs 1 BBG:** „Zuwendungen aus dem Fonds können Menschen mit Behinderung gewährt werden, die durch ein insbesondere mit
  ihrer Behinderung im Zusammenhang stehendes Ereignis in eine soziale Notlage geraten sind, sofern rasche Hilfestellung die
  Notlage zu mildern oder zu beseitigen vermag. Vor Gewährung einer Zuwendung von mehr als 1 817 Euro ist der Österreichische
  Behindertenrat anzuhören.“
* **§ 22 Abs 2 BBG:** „Empfänger von Zuwendungen aus dem Fonds können nur sein: 1. behinderte Menschen, die österreichische
  Staatsbürger sind oder ihren ständigen Aufenthalt im Bundesgebiet haben; 2. Personen, die nach dem Ableben eines behinderten
  Menschen Kosten zu tragen haben, für die eine Zuwendung gemäß Z 1 beantragt war und auch in Betracht gekommen wäre, sofern
  dadurch eine soziale Härte beseitigt werden kann;“
* **§ 25 Abs 1 BBG:** „Auf die Gewährung von Zuwendungen besteht kein Rechtsanspruch.“
* **§ 25 Abs 2 BBG:** „Zuwendungen dürfen nur auf Grund eines Vertrages gewährt werden und sind stets an den Nachweis der
  widmungsgemäßen Verwendung zu binden.“
* **§ 26 Abs 1 BBG:** „Der Fonds hat sich vor Gewährung von Zuwendungen auszubedingen, daß die Leistung zurückzuzahlen ist oder
  deren Auszahlung zu unterbleiben hat, wenn 1. er vom Empfänger der Zuwendung über wesentliche Umstände unvollständig oder
  falsch unterrichtet wird; 2. das geförderte Vorhaben nicht oder durch Verschulden des Empfängers nicht rechtzeitig
  durchgeführt wird; 3. die Zuwendung widmungswidrig verwendet oder Bedingungen aus Verschulden des Empfängers nicht eingehalten
  werden; 4. vom Empfänger der Zuwendung die Überprüfung der widmungsgemäßen Verwendung vereitelt wird.“
* **§ 26 Abs 2 BBG:** „Bei Vorliegen berücksichtigungswürdiger Umstände, insbesondere im Bereich der Familien-, Einkommens- und
  Vermögensverhältnisse des Empfängers, kann auf die Rückzahlung verzichtet, die Forderung gestundet oder die Abstattung in Raten
  bewilligt werden. Alle noch aushaftenden Teilbeträge werden aber sofort fällig, wenn der Ersatzpflichtige mit mindestens zwei
  Raten im Verzug ist.“
* **§ 28 Abs 2 BBG:** „Zur Erfüllung der Aufgaben des Fonds gemäß § 33 werden die erforderlichen Mittel insbesondere durch
  Zuwendungen aus allgemeinen Budgetmitteln des Bundeshaushalts in Höhe von je 50 Mio. Euro in den Jahren 2023 und 2024
  aufgebracht.“
* **§ 28 Abs 3 BBG:** „Zusätzlich zu den gemäß Abs. 2 zur Verfügung gestellten Mitteln werden zur Erfüllung der Aufgaben des
  Fonds gemäß § 33 aus allgemeinen Budgetmitteln des Bundeshaushalts Mittel in Höhe von 50 Mio. Euro dem Fonds zugewiesen.“
* **§ 33 BBG:** „Die Mittel des Fonds gemäß § 28 Abs. 2 und 3 können für Projekte und Maßnahmen von gemeinnützigen
  Organisationen, Gebietskörperschaften, Gemeindeverbänden und Fonds öffentlichen Rechts gewährt werden, wenn diese zur Umsetzung
  des Übereinkommens über die Rechte von Menschen mit Behinderungen sowie des Fakultativprotokolls zum Übereinkommen über die
  Rechte von Menschen mit Behinderungen, BGBl. III Nr. 155/2008, verwendet werden und von überregionaler Bedeutung sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BBG §22"` (Justiz), 1 Treffer (RS0123205), und `"BBG §26"` (Justiz), 2 Treffer
(RS0124205, RS0124206): nach den Normangaben zum Bundesbahngesetz 1992, nicht zu diesem Gesetz. Dieselben Abfragen mit
`--gericht Vwgh`: 0 Treffer.

## Befunde

* **Die Anhörung des Behindertenrats ist erst über 1 817 Euro nötig (`bbg_anhoerung_grenze`):** Genau 1 817 Euro brauchen sie nicht.
* **Zwei Raten im Verzug machen alle aushaftenden Teilbeträge sofort fällig (`terminsverlust`):** Die Fälligkeit tritt nach dem
  Wortlaut von selbst ein, anders als die Erleichterungen nach Satz 1, die der Fonds bewilligen „kann“.
* **Die zusätzlichen 50 Millionen nach Abs 3 nennen kein Jahr:** Ob sie einmal oder jährlich zufließen, sagt
  der Text nicht.

## Geltungsbeginn

§§ 22, 28 und 33 in dieser Fassung seit 19. Juli 2024 (§ 54 Abs 25 BBG). § 33 nannte bis dahin nur die Mittel nach § 28 Abs 2. Die Voraussetzungen des § 22 galten in gleicher Form in der
Fassung seit 1. 1. 2023; §§ 25 und 26 gelten seit 1. 7. 1990. Vor dem 1. 1. 2023 antwortet `anhoerungNoetig` mit `none`.

## Nicht modelliert

* @nicht-modelliert p22/abs1/satz1-2: Errichtung und Bezeichnung des Fonds.
* @nicht-modelliert p22/abs3: gemeinnützige Zwecke, Rechtspersönlichkeit und Sitz in Wien.
* @nicht-modelliert p25/abs1: kein Rechtsanspruch auf Zuwendungen; das Modell gibt deshalb nie einen Anspruch aus, nur „möglich“.
* @nicht-modelliert p25/abs2/satz2-3: Überprüfung der Verwendung und Ausbedingen der Auskünfte.
* @nicht-modelliert p27/t1: Einbringung der Ansuchen beim Ministerium, beim Bundesamt oder bei einem Rehabilitationsträger (Stellen).
* @nicht-modelliert p32/t1: Verwaltungsaufwand trägt der Bund.
* @nicht-modelliert p26/abs2/satz1: Befugnis („kann“) zu Verzicht, Stundung oder Raten bei berücksichtigungswürdigen Umständen; kein Ergebnis zu rechnen.
* @nicht-modelliert p28/abs3: Zuweisung von 50 Millionen Euro ohne Jahr und ohne „jährlich“; keine Rechenregel.
* @nicht-modelliert p28/abs1: Quellen der Mittel (Zuwendungen, Erbschaften, Zinsen), ohne Rechenregel.
* §§ 23 (aufgehoben), 24 (Richtlinien über Art und Höhe; Zuwendungen nur als Geldleistungen nach Maßgabe der Fondsmittel), 29 bis 31 (Abgabenrecht, Auskunftspflicht,
  Verwaltung).

## Annahmen

Die Rückzahlungsgründe des § 26 Abs 1 sind vereinbart: Der Fonds muss sie sich ausbedingen, das Modell prüft nur die Gründe.
Beträge in ganzen Cent. „Verzug“ mit Raten ist eine Zahl; die Umstände der sozialen Notlage sind Wertungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 33 BBG: Unterstützungsfonds, Zuwendungen und Rückzahlung | `bbg_anhoerung_grenze`, `terminsverlust`

namespace AustrianLawLean.BBG.Unterstuetzungsfonds

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 22 Abs 1 Satz 3: die Wertungen des Tatbestands der Zuwendung. -/
structure Notlage where
  /-- Mensch mit Behinderung. -/
  behindert : Wertung
  /-- Die Notlage ist durch ein Ereignis eingetreten; der Zusammenhang mit der Behinderung ist nur ein Beispiel („insbesondere“). -/
  ereignis : Wertung
  /-- In eine soziale Notlage geraten. -/
  sozialeNotlage : Wertung
  /-- Rasche Hilfe vermag sie zu mildern oder zu beseitigen. -/
  rascheHilfeWirkt : Wertung
  deriving Repr

/-- § 22 Abs 1 Satz 3: Tatbestand erfüllt. Wer Empfänger sein kann, prüft `empfaengerkreis` getrennt (Abs 2).
    @key p22/abs1/satz3 -/
def tatbestandAbs1 (n : Notlage) : Wertung :=
  Wertung.und n.behindert (Wertung.und n.ereignis (Wertung.und n.sozialeNotlage n.rascheHilfeWirkt))

theorem ohne_notlage_nie (n : Notlage) (h : n.sozialeNotlage = .nein) : tatbestandAbs1 n = .nein := by
  cases n with
  | mk b e s r => cases b <;> cases e <;> cases r <;> simp_all [tatbestandAbs1, Wertung.und]

example : tatbestandAbs1 ⟨.ja, .ja, .ja, .ja⟩ = .ja := by decide
example : tatbestandAbs1 ⟨.ja, .ja, .ja, .nein⟩ = .nein := by decide
example : tatbestandAbs1 ⟨.ja, .offen, .ja, .ja⟩ = .offen := by decide

/-- § 22 Abs 2 Z 1 und 2: Empfängerkreis. -/
inductive Empfaenger where
  /-- Z 1: behinderter Mensch. -/
  | behinderterMensch (oesterreicher staendigerAufenthalt : Bool)
  /-- Z 2: Kostentragende nach dem Ableben. -/
  | nachAbleben (beantragt inBetrachtGekommen : Bool) (haerteBeseitigbar : Wertung)
  /-- Andere. -/
  | sonstige

/-- § 22 Abs 2: „nur“ diese Personen können Empfänger sein. `ja` heißt nur: Die Person gehört zu diesem Kreis; ob ihr etwas
    gewährt wird, ist damit nicht gesagt. @key p22/abs2 -/
def empfaengerkreis : Empfaenger → Wertung
  | .behinderterMensch oe auf => Wertung.ofBool (oe || auf)
  | .nachAbleben b k h => Wertung.und (Wertung.ofBool (b && k)) h
  | .sonstige => .nein

theorem bbg_sonstige_nie : empfaengerkreis .sonstige = .nein := rfl

example : empfaengerkreis (.behinderterMensch true false) = .ja := by decide
example : empfaengerkreis (.behinderterMensch false true) = .ja := by decide
example : empfaengerkreis (.behinderterMensch false false) = .nein := by decide
example : empfaengerkreis (.nachAbleben true true .ja) = .ja := by decide
example : empfaengerkreis (.nachAbleben false true .ja) = .nein := by decide
example : empfaengerkreis (.nachAbleben true true .offen) = .offen := by decide

/-- § 22 Abs 1 Satz 4: Anhörung des Österreichischen Behindertenrats vor einer Zuwendung von mehr als 1 817 Euro; `none` vor dem
    1. 1. 2023 (frühere Fassungen nicht gelesen). Bis 18. 7. 2024 war eine andere Vereinigung anzuhören. @key p22/abs1/satz4 -/
def anhoerungNoetig (stichtag : Datum) (cent : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none else some (decide (181700 < cent))

theorem bbg_anhoerung_grenze : anhoerungNoetig ⟨2026, 12, 25⟩ 181700 = some false ∧
    anhoerungNoetig ⟨2026, 12, 25⟩ 181701 = some true ∧ anhoerungNoetig ⟨2022, 12, 31⟩ 500000 = none := by decide

/-- § 22 Abs 1 Satz 5: Projekte nach § 33 können mit den Mitteln nach § 28 Abs 2 gefördert werden. @key p22/abs1/satz5 -/
inductive Mittelherkunft where
  /-- § 28 Abs 1 (Schenkungen, Zinsen). -/
  | abs1
  /-- § 28 Abs 2. -/
  | abs2
  /-- § 28 Abs 3. -/
  | abs3
  deriving DecidableEq, Repr

/-- § 33 Satz 1: Projekte dürfen aus den Mitteln nach § 28 Abs 2 und 3 gefördert werden; aus anderen sagt der Text nichts. `none` vor
    dem 19. 7. 2024 (die frühere Fassung nannte nur Abs 2). @key p33/t1/satz1 p22/abs1/satz5 -/
def projektmittel (stichtag : Datum) (m : Mittelherkunft) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 7, 19⟩ then none
  else some (match m with
    | .abs2 => .ja
    | .abs3 => .ja
    | .abs1 => .offen)

/-- § 33 Satz 1: Träger. -/
inductive Traeger where
  /-- Gemeinnützige Organisation. -/
  | gemeinnuetzig
  /-- Gebietskörperschaft. -/
  | gebietskoerperschaft
  /-- Gemeindeverband. -/
  | gemeindeverband
  /-- Fonds öffentlichen Rechts. -/
  | fonds
  /-- Andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 33 Satz 1: Förderfähigkeit eines Projekts: Träger, Verwendung zur Umsetzung des Übereinkommens und überregionale Bedeutung.
    @key p33/t1/satz1 -/
def projektFoerderbar (t : Traeger) (umsetzung ueberregional : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (t != .sonstige)) (Wertung.und umsetzung ueberregional)

theorem sonstiger_traeger_nie (u r : Wertung) : projektFoerderbar .sonstige u r = .nein := by cases u <;> cases r <;> rfl

example : projektFoerderbar .fonds .ja .ja = .ja := by decide
example : projektFoerderbar .gemeindeverband .ja .nein = .nein := by decide
example : projektFoerderbar .gemeinnuetzig .offen .ja = .offen := by decide
example : projektFoerderbar .gebietskoerperschaft .ja .ja = .ja := by decide
example : projektmittel ⟨2026, 1, 1⟩ .abs1 = some .offen ∧ projektmittel ⟨2026, 1, 1⟩ .abs2 = some .ja ∧
    projektmittel ⟨2026, 1, 1⟩ .abs3 = some .ja ∧ projektmittel ⟨2024, 7, 18⟩ .abs3 = none := by decide

/-- § 33 Satz 2 Z 1 bis 3: „insbesondere“ genannte Projektarten, keine abschließende Liste. -/
inductive Projektart where
  /-- Z 1 Qualitätssicherung. -/
  | qualitaetssicherung
  /-- Z 2 Bewusstseinsbildung. -/
  | oeffentlichkeitsarbeit
  /-- Z 3 Harmonisierung. -/
  | harmonisierung
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 33 Satz 2: Ob das Projekt im Katalog der Beispiele steht. Ein anderes ist nicht ausgeschlossen (`offen`).
    @key p33/t1/satz2 p33/z1 p33/z2 p33/z3 -/
def imBeispielkatalog : Projektart → Wertung
  | .andere => .offen
  | _ => .ja

example : imBeispielkatalog .harmonisierung = .ja ∧ imBeispielkatalog .qualitaetssicherung = .ja ∧
    imBeispielkatalog .oeffentlichkeitsarbeit = .ja ∧ imBeispielkatalog .andere = .offen := by decide

/-- § 25 Abs 2 Satz 1: Zuwendungen dürfen nur auf Grund eines Vertrages gewährt werden und sind an den Verwendungsnachweis
    zu binden. Geprüft ist nur diese Voraussetzung: `false` heißt, so darf nicht gewährt werden; `true` gewährt noch nichts.
    @key p25/abs2/satz1 -/
def zuwendungVoraussetzung (vertrag nachweisBindung : Bool) : Bool := vertrag && nachweisBindung

example : zuwendungVoraussetzung true true = true ∧ zuwendungVoraussetzung true false = false ∧
    zuwendungVoraussetzung false true = false := by decide

/-- § 26 Abs 1 Z 1 bis 4: Gründe der Rückzahlung oder Nichtauszahlung. -/
structure Verstoss where
  /-- Z 1 unvollständige oder falsche Unterrichtung über wesentliche Umstände. -/
  falschUnterrichtet : Wertung
  /-- Z 2 nicht durchgeführt. -/
  nichtDurchgefuehrt : Wertung
  /-- Z 2 verspätet durch Verschulden. -/
  verschuldetVerspaetet : Wertung
  /-- Z 3 widmungswidrig verwendet. -/
  widmungswidrig : Wertung
  /-- Z 3 Bedingungen aus Verschulden nicht eingehalten. -/
  bedingungenVerschuldet : Wertung
  /-- Z 4 Überprüfung vereitelt. -/
  ueberpruefungVereitelt : Wertung
  deriving Repr

/-- § 26 Abs 1: Gründe, für die sich der Fonds Rückzahlung oder Unterbleiben auszubedingen hat (als vereinbart angenommen).
    @key p26/abs1 -/
def rueckzahlungsgrund (v : Verstoss) : Wertung :=
  Wertung.oder v.falschUnterrichtet (Wertung.oder v.nichtDurchgefuehrt (Wertung.oder v.verschuldetVerspaetet
    (Wertung.oder v.widmungswidrig (Wertung.oder v.bedingungenVerschuldet v.ueberpruefungVereitelt))))

def ohneVerstoss : Verstoss := ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩

theorem ohneVerstoss_kein_grund : rueckzahlungsgrund ohneVerstoss = .nein := by decide

/-- Jeder einzelne Grund genügt. -/
theorem jeder_grund_genuegt :
    rueckzahlungsgrund { ohneVerstoss with falschUnterrichtet := .ja } = .ja ∧
    rueckzahlungsgrund { ohneVerstoss with nichtDurchgefuehrt := .ja } = .ja ∧
    rueckzahlungsgrund { ohneVerstoss with verschuldetVerspaetet := .ja } = .ja ∧
    rueckzahlungsgrund { ohneVerstoss with widmungswidrig := .ja } = .ja ∧
    rueckzahlungsgrund { ohneVerstoss with bedingungenVerschuldet := .ja } = .ja ∧
    rueckzahlungsgrund { ohneVerstoss with ueberpruefungVereitelt := .ja } = .ja := by decide

/-- § 26 Abs 2 Satz 2: Alle noch aushaftenden Teilbeträge werden fällig, wenn mindestens zwei Raten im Verzug sind.
    @key p26/abs2/satz2 -/
def sofortFaellig (ratenImVerzug : Nat) : Bool := decide (2 ≤ ratenImVerzug)

/-- Höhe des sofort Fälligen: alle noch aushaftenden Teilbeträge. -/
def faelligCent (ratenImVerzug : Nat) (rueckstaendig offen : Nat) : Nat :=
  if sofortFaellig ratenImVerzug then rueckstaendig + offen else rueckstaendig

theorem terminsverlust (n r o : Nat) (h : 2 ≤ n) : faelligCent n r o = r + o := by simp [faelligCent, sofortFaellig, h]

theorem eine_rate_nicht (r o : Nat) : faelligCent 1 r o = r := by simp [faelligCent, sofortFaellig]

example : faelligCent 2 20000 80000 = 100000 ∧ faelligCent 1 10000 90000 = 10000 := by decide
example : sofortFaellig 0 = false ∧ sofortFaellig 2 = true := by decide

/-- § 28 Abs 2 und 3: zugewiesene Mittel nach Abs 2 im Kalenderjahr, in Cent; der Text nennt „insbesondere“ diese. Für andere Jahre
    sagt er nichts über Abs 2 (`none`). @key p28/abs2 -/
def mittelAbs2 (jahr : Nat) : Option Nat :=
  if jahr = 2023 ∨ jahr = 2024 then some 5000000000 else none

theorem abs2_zwei_jahre : mittelAbs2 2023 = some 5000000000 ∧ mittelAbs2 2024 = some 5000000000 ∧ mittelAbs2 2025 = none := by
  decide

end AustrianLawLean.BBG.Unterstuetzungsfonds
