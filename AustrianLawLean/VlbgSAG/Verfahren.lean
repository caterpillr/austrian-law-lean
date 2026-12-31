import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberg, Servituten-Ablösungsgesetz: Bezugszeitraum beim Holz und UVP bei der Trennung von Wald und Weide (§§ 26, 43, 43a, 43b, 43c, 43d, 43f, 43g)

Servituten-Ablösungsgesetz (Vorarlberg), Wortlaut aus dem RIS, abgerufen am 30. Dezember 2026 (Gesetzesnummer 20000778), CC BY 4.0.

§ 26 Abs 1: „Der Bezug von Bau- und Nutzholz ist anlässlich der Neuregulierung derart zu regeln, dass dieses je nach Notwendigkeit
bis zu zehn Jahren im Vorhinein oder bis auf einen Zeitraum von zehn Jahren im Nachhinein in Anspruch genommen werden kann.“

§ 43 Abs 1 Satz 2: „Der Bescheid (Plan) hat ohne unnötigen Aufschub, spätestens drei Jahre nach Einleitung des
Servitutsverfahrens zu ergehen.“

§ 43a Abs 2 Satz 1: „Vor Erlassung eines Bescheides zur Trennung von Wald und Weide (§ 43) ist im Rahmen von Neuregulierungs- und
Regulierungsverfahren bei Rodungen mit einer zusammenhängenden Fläche von mehr als 20 ha zur Schaffung reiner Weide, eine
Umweltverträglichkeitsprüfung nach den folgenden Bestimmungen durchzuführen.“

§ 43b Abs 2 Satz 1 und 2: „Der Naturschutzanwalt kann innerhalb von sechs Wochen ab Zustellung die Feststellung beantragen, ob für das
Vorhaben eine Umweltverträglichkeitsprüfung nach diesem Gesetz durchzuführen ist. Die Behörde hat über den Antrag des
Naturschutzanwaltes innerhalb von drei Monaten mit Bescheid zu entscheiden.“

§ 43b Abs 3 Satz 2: Dem Naturschutzanwalt ist Gelegenheit zu geben, „zum Ergebnis der Beweisaufnahme innerhalb einer Frist von vier
Wochen Stellung zu nehmen.“

§ 43b Abs 4 Satz 1 und 2: Die Entscheidung ist „mindestens sechs Wochen auf dem Veröffentlichungsportal im Internet zu
veröffentlichen (§ 4 ALReg-G). Zwei Wochen nach Beginn der Veröffentlichung gilt die Entscheidung gegenüber anerkannten
Umweltorganisationen (§ 43d Abs. 8) als zugestellt.“

§ 43c Abs 3 Satz 2: Der Naturschutzanwalt und die Standortgemeinde „können innerhalb von vier Wochen Stellung nehmen.“

§ 43d Abs 2 Satz 1: Die Unterlagen sind „mindestens sechs Wochen auf dem Veröffentlichungsportal im Internet zu veröffentlichen“.

§ 43d Abs 5 Satz 2: „Das Recht, sich am Verfahren zu beteiligen, verwirkt, wenn sie davon nicht oder nicht rechtzeitig Gebrauch macht.“

§ 43f Abs 1 Satz 1: „Vor Abschluss der Umweltverträglichkeitsprüfung darf der Bescheid zur Trennung von Wald und Weide nicht erlassen
werden.“ § 43f Abs 4: Der Bescheid ist „mindestens vier Wochen auf dem Veröffentlichungsportal im Internet zu veröffentlichen“; zwei
Wochen nach Beginn der Veröffentlichung gilt er gegenüber anerkannten und ausländischen Umweltorganisationen als zugestellt.

§ 43g Abs 1: Beschwerderecht des Naturschutzanwalts und anerkannter Umweltorganisationen gegen Entscheidungen nach § 43b Abs 2 und
§ 43f Abs 1; das Beschwerderecht gegen den Bescheid nach § 43f Abs 1 kommt auch der Standortgemeinde und ausländischen
Umweltorganisationen „bei Vorliegen der Voraussetzungen nach § 43d Abs. 6 lit. a bis c“ zu; Revision: Naturschutzanwalt und
Standortgemeinde.

Fassung: §§ 26 (`LVB40010130`), 43 (`LVB40045107`), 43a (`LVB40045108`), 43b (`LVB40045112`), 43c (`LVB40045109`), 43d (`LVB40045113`), 43f
(`LVB40045115`), 43g (`LVB40045116`); Gesetzesnummer `20000778`.

## Geltungsbeginn

Die modellierten Fassungen der §§ 43a bis 43g gelten seit dem 16. Juli 2025 (LGBl Nr 37/2025). Die Funktionen mit Datum antworten
für einen Beginn ab diesem Tag (`none` davor; die Fassung vom 1. Juli 2022 bis 15. Juli 2025 hat andere Verlautbarungsdauern). § 26
steht seit 1921 in dieser Fassung. § 43 Abs 1 Satz 2 hat
LGBl Nr 37/2025 angefügt (Art VI Z 2, kundgemacht am 15. Juli 2025, ohne Übergangsbestimmung): für ein vor dem 16. Juli 2025
eingeleitetes Verfahren antwortet `planEnde` nicht (`none`), weil der Text nicht sagt, ob und ab wann die drei Jahre dort laufen. Die Funktionen ohne Datum gelten für die geltende Fassung.

## Rechtsprechung

Siehe die Suche im Bericht `reviews/2026-12-31-servituten-fristen-tir-vlbg.md`.

## Annahmen

* § 26 Abs 1 nennt, wie die Regelung beschaffen sein soll („je nach Notwendigkeit“); das Modell prüft nur die Obergrenze von zehn
  Jahren, nicht die Notwendigkeit.
* Die Fristen vor der Behörde werden nach § 33 Abs 2 AVG verschoben.
* Die Zustellfiktion (zwei Wochen nach Beginn der Veröffentlichung) ist ein bloßer Zeitablauf, an dem die Beschwerdefrist hängt; ob das
  Ende verschoben wird, sagt der Text nicht: das Ergebnis ist die Spanne (Lesart).
* „mehr als 20 ha“: die Fläche steht in Quadratmetern (20 ha = 200.000 m²).

## Befunde

* **Eine ausländische Umweltorganisation ohne Einwendungen wird nicht beteiligt, darf aber den Bescheid nach § 43f Abs 1 bekämpfen**
  (`vlbg_auslaendisch_ohne_einwendung`): die Beteiligung braucht die lit a bis d, die Beschwerde nur a bis c.
* **Gegen die Feststellung der UVP-Pflicht (§ 43b Abs 2) hat die Standortgemeinde nach § 43g Abs 1 kein Beschwerderecht**
  (`vlbg_gemeinde_nicht_gegen_feststellung`).

## Nicht modelliert

* § 43 Abs 1 Satz 1 und Abs 2 bis 7 (Erhebungen, Hauptverhandlung, Übereinkommen, Haupturkunde).
* § 26 Abs 2 und 3 (außerordentliche Bezüge), § 43a Abs 1 und 3, § 43b Abs 1 und 5, § 43c Abs 1 und 2, § 43d Abs 3, 4, 7 und 8,
  § 43e, § 43f Abs 1 Satz 2 und 3, Abs 2 und 3, § 43g Abs 2, § 43h.
* Der Zeitpunkt, ab dem die Akteneinsicht zu gewähren ist (§ 43b Abs 4 Satz 3, § 43f Abs 4 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 43, 43a, 43b, 43c, 43d, 43f und 43g Servituten-Ablösungsgesetz (Vorarlberg): Holzbezugszeitraum, Frist für den Plan, UVP-Schwelle, Fristen, Zustellfiktion und Beschwerderecht | `vlbg_auslaendisch_ohne_einwendung`, `vlbg_gemeinde_nicht_gegen_feststellung`

namespace AustrianLawLean.VlbgSAG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und)

/-- Beginn der modellierten Fassung der §§ 43a bis 43g (LGBl Nr 37/2025).
@nicht-modelliert p26/abs2: Zielvorgabe („womöglich“); kein Maßstab in Zahlen.
@nicht-modelliert p26/abs3: Außerordentliche Bezüge sind nach Menge und Zeit zu bestimmen; keine Zahl im Gesetz.
@nicht-modelliert p43a/abs1: Aufgabe der Prüfung.
@nicht-modelliert p43a/abs2/satz2: Änderungen oder Erweiterungen bei Erreichen der Schwelle (nicht eigens modelliert).
@nicht-modelliert p43a/abs3: Einbettung und Schritte des Verfahrens.
@nicht-modelliert p43b/abs1: Information der Behörden und der Gemeinde.
@nicht-modelliert p43b/abs2/satz3-6: Feststellung von Amts wegen, Kriterien, Begründung.
@nicht-modelliert p43b/abs3/satz1: Parteistellung und Beteiligungsrechte.
@nicht-modelliert p43b/abs3/satz3-5: Berücksichtigung und Zustellung.
@nicht-modelliert p43b/abs4/satz3: Akteneinsicht ab Beginn der Veröffentlichung.
@nicht-modelliert p43b/abs5: Begriff der mitwirkenden Behörden.
@nicht-modelliert p43c/abs1: Inhalt der Erklärung.
@nicht-modelliert p43c/abs2: Übermittlung an mitwirkende Behörden.
@nicht-modelliert p43c/abs3/satz1: Übermittlung an Naturschutzanwalt und Gemeinde.
@nicht-modelliert p43d/abs1: Übermittlung an die Gemeinde.
@nicht-modelliert p43d/abs2/satz2-3: Stellungnahmen und Inhalt der Veröffentlichung.
@nicht-modelliert p43d/abs3: Parteistellung.
@nicht-modelliert p43d/abs4: Rechte des Naturschutzanwalts.
@nicht-modelliert p43d/abs7: Rechte der Organisationen.
@nicht-modelliert p43d/abs8: Begriff der anerkannten Umweltorganisation.
@nicht-modelliert p43f/abs1/satz2-3: Abwägung.
@nicht-modelliert p43f/abs2: Berücksichtigung der Ergebnisse.
@nicht-modelliert p43f/abs3: Inhalt des Bescheides.
@nicht-modelliert p43g/abs2: Missbräuchliche neue Gründe und unionsrechtliche Beschränkung. -/
def fassungBeginn : Datum := ⟨2025, 7, 16⟩

/-- § 26 Abs 1: Darf eine Regelung bei der Neuregulierung einen Bezug von Bau- und Nutzholz `jahre` Jahre im Vorhinein oder im
Nachhinein zulassen? Höchstens zehn; `nein` darüber, sonst `offen` (die Notwendigkeit ist eine Wertung). @key p26/abs1 -/
def bezugszeitraum (jahre : Nat) : Wertung := if 10 < jahre then .nein else .offen

/-- § 26 Abs 1: Zehn Jahre sind noch möglich, elf nie. @key p26/abs1 -/
example : bezugszeitraum 10 = .offen ∧ bezugszeitraum 11 = .nein ∧ bezugszeitraum 0 = .offen := by decide

/-- § 26 Abs 1: Die Grenze ist scharf: über zehn Jahren `nein`, bis dahin nie `nein`. @key p26/abs1 -/
theorem vlbg_bezug_bis_zehn (jahre : Nat) : bezugszeitraum jahre = .nein ↔ 10 < jahre := by
  unfold bezugszeitraum; split <;> simp_all

/-- § 43 Abs 1 Satz 2: Letzter Tag, an dem der Bescheid (Plan) spätestens ergehen muss: drei Jahre nach Einleitung des
Servitutsverfahrens, verschoben nach § 33 Abs 2 AVG. `none` für eine Einleitung vor dem 16. Juli 2025. @key p43/abs1/satz2 -/
def planEnde (eingeleitet : Datum) : Option Datum :=
  if Datum.lt eingeleitet fassungBeginn then none else some (Fristende.fristendeAvg33 (eingeleitet.plusJahre 3))

/-- § 43 Abs 1: Einleitung am 1. September 2025: spätestens am 1. September 2028 (Freitag). Am 16. Juli 2025 (erster Tag): 17. Juli
2028 (der 16. ist ein Sonntag). Vor dem 16. Juli 2025 keine Antwort. -/
theorem vlbg_plan_drei_jahre :
    planEnde ⟨2025, 9, 1⟩ = some ⟨2028, 9, 1⟩ ∧ planEnde ⟨2025, 7, 16⟩ = some ⟨2028, 7, 17⟩ ∧ planEnde ⟨2025, 7, 15⟩ = none := by
  decide +kernel

/-- § 43a Abs 2 Satz 1: Braucht die Trennung von Wald und Weide eine Umweltverträglichkeitsprüfung? `flaecheQm`: zusammenhängende
Rodungsfläche zur Schaffung reiner Weide in Quadratmetern. @key p43a/abs2/satz1 -/
def uvpPflichtig (rodungReineWeide : Bool) (flaecheQm : Nat) : Bool := rodungReineWeide && decide (200000 < flaecheQm)

/-- § 43a Abs 2: „mehr als 20 ha“: bei genau 20 ha noch nicht. @key p43a/abs2/satz1 -/
theorem vlbg_uvp_schwelle : uvpPflichtig true 200000 = false ∧ uvpPflichtig true 200001 = true ∧
    uvpPflichtig false 1000000 = false := by decide

/-- Fristen nach Wochen vor der Behörde, verschoben nach § 33 Abs 2 AVG; `none` vor dem 16. Juli 2025. -/
def wochenEnde (wochen : Nat) (beginn : Datum) : Option Datum :=
  if Datum.lt beginn fassungBeginn then none else some (Fristende.fristendeAvg33 (beginn.plusTage (7 * wochen)))

/-- § 43b Abs 2 Satz 1: Ende der sechs Wochen ab Zustellung für den Antrag des Naturschutzanwalts. @key p43b/abs2/satz1 -/
def antragEnde (zustellung : Datum) : Option Datum := wochenEnde 6 zustellung

/-- § 43b Abs 3 Satz 2 und § 43c Abs 3 Satz 2: Ende der vier Wochen für die Stellungnahme (zum Ergebnis der Beweisaufnahme bzw.
zur Umweltverträglichkeitserklärung). @key p43b/abs3/satz2 @key p43c/abs3/satz2 -/
def stellungnahmeEnde (zustellung : Datum) : Option Datum := wochenEnde 4 zustellung

/-- § 43b Abs 2 Satz 2: Ende der drei Monate für den Feststellungsbescheid nach dem Einlangen des Antrags. @key p43b/abs2/satz2 -/
def entscheidungEnde (einlangen : Datum) : Option Datum :=
  if Datum.lt einlangen fassungBeginn then none else some (Fristende.fristendeAvg33 (einlangen.plusMonate 3))

/-- § 43b: Zustellung am 2. März 2026 (Montag): Antrag bis 13. April, Stellungnahme bis 30. März; Entscheidung bei Einlangen am
2. März bis 2. Juni. Zustellung am 6. März 2026 (Freitag): 17. April. Vor dem 16. Juli 2025 keine Antwort. -/
theorem vlbg_uvp_fristen :
    antragEnde ⟨2026, 3, 2⟩ = some ⟨2026, 4, 13⟩ ∧ stellungnahmeEnde ⟨2026, 3, 2⟩ = some ⟨2026, 3, 30⟩ ∧
    entscheidungEnde ⟨2026, 3, 2⟩ = some ⟨2026, 6, 2⟩ ∧ antragEnde ⟨2026, 3, 6⟩ = some ⟨2026, 4, 17⟩ ∧
    antragEnde ⟨2025, 7, 15⟩ = none ∧ antragEnde ⟨2025, 7, 16⟩ = some ⟨2025, 8, 27⟩ := by
  decide +kernel

/-- Die Veröffentlichungen mit Mindestdauer. -/
inductive Veroeffentlichung where
  /-- § 43b Abs 4: Entscheidung über die UVP-Pflicht. -/
  | uvpEntscheidung
  /-- § 43d Abs 2: Umweltverträglichkeitserklärung und Planentwurf. -/
  | uvpUnterlagen
  /-- § 43f Abs 4: Bescheid über die Trennung. -/
  | trennungsBescheid
  deriving DecidableEq, Repr

/-- § 43b Abs 4, § 43d Abs 2 und § 43f Abs 4: Mindestdauer in Tagen. @key p43b/abs4/satz1 @key p43d/abs2/satz1 @key p43f/abs4/satz1 -/
def mindestTage : Veroeffentlichung → Nat
  | .uvpEntscheidung => 42
  | .uvpUnterlagen => 42
  | .trennungsBescheid => 28

/-- Reicht eine Veröffentlichung von `tage` Tagen? -/
def dauerAusreichend (v : Veroeffentlichung) (tage : Nat) : Bool := decide (mindestTage v ≤ tage)

example : dauerAusreichend .uvpEntscheidung 41 = false ∧ dauerAusreichend .uvpEntscheidung 42 = true ∧
    dauerAusreichend .uvpUnterlagen 42 = true ∧ dauerAusreichend .trennungsBescheid 27 = false ∧
    dauerAusreichend .trennungsBescheid 28 = true := by decide

/-- § 43b Abs 4 Satz 2 und § 43f Abs 4 Satz 2: Die Entscheidung gilt zwei Wochen nach Beginn der Veröffentlichung als zugestellt
(Umweltorganisationen); Spanne, wenn das Ende auf einen freien Tag fällt. @key p43b/abs4/satz2 @key p43f/abs4/satz2 -/
def alsZugestellt (beginn : Datum) : Option Fristende.Ende :=
  if Datum.lt beginn fassungBeginn then none else
  let r := beginn.plusTage 14
  some (Fristende.Ende.aus r.toTag (Fristende.fristendeAvg33 r).toTag)

example : alsZugestellt ⟨2026, 3, 2⟩ = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) ∧
    alsZugestellt ⟨2026, 3, 7⟩ = some (.offen (Datum.toTag ⟨2026, 3, 21⟩) (Datum.toTag ⟨2026, 3, 23⟩)) ∧
    alsZugestellt ⟨2025, 7, 15⟩ = none := by decide +kernel

/-- § 43d Abs 5: Hat eine Umweltorganisation die Beteiligung noch? Sie verwirkt sie, wenn sie in der Veröffentlichungsfrist weder
schriftlich Stellung genommen noch die Verfahrensbeteiligung verlangt hat (`rechtzeitig`). @key p43d/abs5 -/
def beteiligungsrecht (rechtzeitig : Wertung) : Wertung := rechtzeitig

/-- Ausgewiesen: folgt aus der Definition (Verwirkung). @key p43d/abs5 -/
theorem vlbg_verwirkt : beteiligungsrecht .nein = .nein ∧ beteiligungsrecht .ja = .ja := ⟨rfl, rfl⟩

/-- Die Voraussetzungen des § 43d Abs 6 lit a bis d. -/
structure Auslandsvoraussetzungen where
  /-- lit a: Benachrichtigung des ausländischen Staates nach § 43e. -/
  benachrichtigt : Wertung
  /-- lit b: voraussichtliche Auswirkungen auf den geschützten Teil seiner Umwelt. -/
  betroffen : Wertung
  /-- lit c: Beteiligung am Bewilligungsverfahren dort möglich. -/
  dortBeteiligungsfaehig : Wertung
  /-- lit d: schriftliche Einwendungen während der Veröffentlichungsfrist. -/
  einwendungen : Wertung

/-- § 43d Abs 6 lit a bis c. -/
def bisC (v : Auslandsvoraussetzungen) : Wertung := und v.benachrichtigt (und v.betroffen v.dortBeteiligungsfaehig)

/-- § 43d Abs 6: Beteiligung der ausländischen Organisation: lit a bis d. @key p43d/abs6 -/
def auslandBeteiligung (v : Auslandsvoraussetzungen) : Wertung := und (bisC v) v.einwendungen

/-- Die Entscheidungen, gegen die § 43g Abs 1 eine Beschwerde kennt. -/
inductive Entscheidung where
  /-- Feststellung nach § 43b Abs 2. -/
  | uvpFeststellung
  /-- Bescheid nach § 43f Abs 1. -/
  | trennungsBescheid
  deriving DecidableEq, Repr

/-- Wer nach § 43g Abs 1 auftritt. -/
inductive Beschwerdefuehrer where
  | naturschutzanwalt
  | anerkannteOrganisation
  | standortgemeinde
  | auslaendischeOrganisation
  deriving DecidableEq, Repr

/-- § 43g Abs 1 Satz 1 und 2: Beschwerderecht an das Landesverwaltungsgericht. Die Organisationen beschränkt Abs 2 auf unionsrechtlich
bedingte Vorschriften (nicht geprüft). @key p43g/abs1/satz1-2 -/
def beschwerde (e : Entscheidung) (wer : Beschwerdefuehrer) (v : Auslandsvoraussetzungen) : Wertung :=
  match e, wer with
  | _, .naturschutzanwalt => .ja
  | _, .anerkannteOrganisation => .ja
  | .uvpFeststellung, _ => .nein
  | .trennungsBescheid, .standortgemeinde => .ja
  | .trennungsBescheid, .auslaendischeOrganisation => bisC v

/-- § 43g Abs 1: Die Standortgemeinde und ausländische Organisationen haben gegen die Feststellung nach § 43b Abs 2 kein
Beschwerderecht aus § 43g. @key p43g/abs1 -/
theorem vlbg_gemeinde_nicht_gegen_feststellung (v : Auslandsvoraussetzungen) :
    beschwerde .uvpFeststellung .standortgemeinde v = .nein ∧ beschwerde .uvpFeststellung .auslaendischeOrganisation v = .nein ∧
    beschwerde .trennungsBescheid .standortgemeinde v = .ja := ⟨rfl, rfl, rfl⟩

/-- § 43d Abs 6 und § 43g Abs 1: ohne Einwendungen keine Beteiligung, aber Beschwerderecht gegen den Bescheid nach § 43f Abs 1. -/
theorem vlbg_auslaendisch_ohne_einwendung :
    auslandBeteiligung ⟨.ja, .ja, .ja, .nein⟩ = .nein ∧
    beschwerde .trennungsBescheid .auslaendischeOrganisation ⟨.ja, .ja, .ja, .nein⟩ = .ja ∧
    beschwerde .trennungsBescheid .auslaendischeOrganisation ⟨.nein, .ja, .ja, .nein⟩ = .nein := by
  decide

/-- § 43g Abs 1 Satz 3: Revision an den Verwaltungsgerichtshof gegen das Erkenntnis über einen Bescheid nach § 43f Abs 1 steht nach
diesem Satz dem Naturschutzanwalt und der Standortgemeinde zu; für andere sagt er nichts (`none`). @key p43g/abs1/satz3 -/
def revision (wer : Beschwerdefuehrer) : Option Wertung :=
  match wer with
  | .naturschutzanwalt => some .ja
  | .standortgemeinde => some .ja
  | _ => none

example : revision .naturschutzanwalt = some .ja ∧ revision .standortgemeinde = some .ja ∧
    revision .anerkannteOrganisation = none ∧ revision .auslaendischeOrganisation = none := by decide

/-- § 43f Abs 1 Satz 1: Darf der Bescheid zur Trennung erlassen werden? Nicht vor Abschluss der Umweltverträglichkeitsprüfung,
wenn eine durchzuführen ist; sonst sperrt diese Vorschrift nicht (sie gibt keine Zulässigkeit, `offen`). @key p43f/abs1/satz1 -/
def bescheidErlassbar (uvpPflicht uvpAbgeschlossen : Bool) : Wertung :=
  if uvpPflicht && !uvpAbgeschlossen then .nein else .offen

example : bescheidErlassbar true false = .nein ∧ bescheidErlassbar true true = .offen ∧ bescheidErlassbar false false = .offen := by
  decide

end AustrianLawLean.VlbgSAG.Verfahren
