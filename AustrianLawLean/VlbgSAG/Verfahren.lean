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

§ 46 Abs 1: „Die Übertretung der Bestimmungen dieses Gesetzes und der auf dessen Grundlage getroffenen behördlichen Anordnungen
wird von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 5.000 Euro geahndet.“

Fassung: §§ 46 (`LVB40045111`), 26 (`LVB40010130`), 43 (`LVB40045107`), 43a (`LVB40045108`), 43b (`LVB40045112`), 43c (`LVB40045109`), 43d (`LVB40045113`), 43f
(`LVB40045115`), 43g (`LVB40045116`); Gesetzesnummer `20000778`.

## Geltungsbeginn

Die modellierten Fassungen der §§ 43a bis 43g gelten seit dem 16. Juli 2025 (LGBl Nr 37/2025). Die Funktionen mit Datum antworten
für einen Beginn ab diesem Tag (`none` davor; die Fassung vom 1. Juli 2022 bis 15. Juli 2025 hat andere Verlautbarungsdauern). § 26
steht seit 1921 in dieser Fassung. § 43 Abs 1 Satz 2 hat
LGBl Nr 37/2025 angefügt (Art VI Z 2, kundgemacht am 15. Juli 2025, ohne Übergangsbestimmung): für ein vor dem 16. Juli 2025
eingeleitetes Verfahren antwortet `planEnde` nicht (`none`), weil der Text nicht sagt, ob und ab wann die drei Jahre dort laufen. `bezugszeitraum` antwortet ab dem 10. Dezember 1921. Die Funktionen mit `stichtag` antworten
für den Tag der Regelung, Entscheidung oder Veröffentlichung.

## Rechtsprechung

Siehe die Suche im Bericht `reviews/2026-12-31-servituten-fristen-tir-vlbg.md`.

## Annahmen

* § 26 Abs 1 nennt, wie die Regelung beschaffen sein soll („je nach Notwendigkeit“); das Modell prüft nur die Obergrenze von zehn
  Jahren, nicht die Notwendigkeit.
* Die Fristen vor der Behörde werden nach § 33 Abs 2 AVG verschoben.
* Die Zustellfiktion (zwei Wochen nach Beginn der Veröffentlichung) ist ein bloßer Zeitablauf, an dem die Beschwerdefrist hängt; ob das
  Ende verschoben wird, sagt der Text nicht: das Ergebnis ist die Spanne (Lesart).
* Als Tag der Einleitung des Servitutsverfahrens gilt die Eingabe `eingeleitet`.
* „mehr als 20 ha“: die Fläche steht in Quadratmetern (20 ha = 200.000 m²).

## Spannungen

### Feststellung „keine UVP“ und Unionsrecht
* **Art:** Unionsrecht
* **Wortlaut:** Gegen die Feststellung, dass keine Umweltverträglichkeitsprüfung durchzuführen ist, geben die zitierten Absätze Nachbarn und
  anderen Einzelnen kein eigenes Recht.
* **Rechtsprechung:** EuGH 16. April 2015, C-570/13, Gruber: Art 11 RL 2011/92/EU steht einer nationalen Regelung entgegen, nach der eine
  solche Feststellung Nachbarn bindet, die zur betroffenen Öffentlichkeit gehören und die nationalen Kriterien (ausreichendes Interesse
  oder Rechtsverletzung) erfüllen, aber von der Anfechtung ausgeschlossen sind; das Urteil erging auf Vorlage des VwGH.
* **Modell:** Nicht entschieden; die Funktionen sagen nur, was die zitierten Absätze nennen, und nichts über ein Recht aus dem
  Unionsrecht.

## Befunde

* **Eine ausländische Umweltorganisation ohne Einwendungen wird nicht beteiligt, darf aber den Bescheid nach § 43f Abs 1 bekämpfen**
  (`vlbg_auslaendisch_ohne_einwendung`): die Beteiligung braucht die lit a bis d, die Beschwerde nur a bis c.
* **Gegen die Feststellung der UVP-Pflicht (§ 43b Abs 2) nennt § 43g Abs 1 für die Standortgemeinde kein Beschwerderecht**
  (`vlbg_gemeinde_feststellung_ungeregelt`).

## Nicht modelliert

* Die Beschwerde der Parteien selbst (Eigentümer und Nutzungsberechtigte, § 43b Abs 3 und § 43d Abs 3) nach dem allgemeinen
  Verfahrensrecht; § 43g regelt nur die Beschwerderechte der dort Genannten.
* § 46 Abs 2 (Reichsforstgesetz), die Verjährung nach § 31 VStG und die Strafe für Taten vor dem 16. Juli 2025.
* § 43 Abs 1 Satz 1 und Abs 2 bis 7 (Erhebungen, Hauptverhandlung, Übereinkommen, Haupturkunde).
* § 26 Abs 2 und 3 (außerordentliche Bezüge), § 43a Abs 1 und 3, § 43b Abs 1 und 5, § 43c Abs 1 und 2, § 43d Abs 3, 4, 7 und 8,
  § 43e, § 43f Abs 1 Satz 2 und 3, Abs 2 und 3, § 43g Abs 2. § 43h (sinngemäße Geltung bei der Schaffung von Reinweide nach § 9) steht nur im
  Docstring von `uvpPflichtig`; die übrigen Funktionen unterscheiden die Verfahrensarten nicht.
* Der Zeitpunkt, ab dem die Akteneinsicht zu gewähren ist (§ 43b Abs 4 Satz 3, § 43f Abs 4 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 43, 43a, 43b, 43c, 43d, 43f, 43g und 46 Servituten-Ablösungsgesetz (Vorarlberg): Holzbezugszeitraum, Frist für den Plan, UVP-Schwelle, Fristen, Zustellfiktion und Beschwerderecht | `vlbg_auslaendisch_ohne_einwendung`, `vlbg_gemeinde_feststellung_ungeregelt`

namespace AustrianLawLean.VlbgSAG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder)

/-- Beginn der modellierten Fassung der §§ 43a bis 43g (LGBl Nr 37/2025).
@nicht-modelliert p43/abs2: Gesondertes Verfahren; Ermessen.
@nicht-modelliert p43/abs3: Hauptverhandlung; Verfahrenshandlung.
@nicht-modelliert p43/abs5: Genehmigung von Übereinkommen; Wertungen.
@nicht-modelliert p43/abs6: Haupturkunde; Verfahrenshandlung.
@nicht-modelliert p43/abs7: Mitteilung und grundbücherliche Durchführung.
@nicht-modelliert p46/abs2: Ausschluss des Reichsforstgesetzes.
@nicht-modelliert p26/abs2: Zielvorgabe („womöglich“); kein Maßstab in Zahlen.
@nicht-modelliert p26/abs3: Außerordentliche Bezüge sind nach Menge und Zeit zu bestimmen; keine Zahl im Gesetz.
@nicht-modelliert p43a/abs1: Aufgabe der Prüfung.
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
@nicht-modelliert p43c/abs3/satz3: Fassungsvermerk des RIS, kein Normtext.
@nicht-modelliert p43d/abs1: Übermittlung an die Gemeinde.
@nicht-modelliert p43d/abs2/satz2-3: Stellungnahmen und Inhalt der Veröffentlichung.
@nicht-modelliert p43d/abs2/lita: Inhalt des Hinweises.
@nicht-modelliert p43d/abs2/litb: Inhalt des Hinweises.
@nicht-modelliert p43d/abs2/litc: Inhalt des Hinweises.
@nicht-modelliert p43d/abs2/litd: Inhalt des Hinweises.
@nicht-modelliert p43d/abs2/lite: Inhalt des Hinweises.
@nicht-modelliert p43d/abs2/litf: Inhalt des Hinweises.
@nicht-modelliert p43d/abs2/litg: Inhalt des Hinweises.
@nicht-modelliert p43f/abs4/satz3: Akteneinsicht.
@nicht-modelliert p43/abs1/satz1: Erhebungen und Planentwurf; Verfahrenshandlungen.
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
def bezugszeitraum (stichtag : Datum) (jahre : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨1921, 12, 10⟩ then none else some (if 10 < jahre then .nein else .offen)

/-- § 26 Abs 1: Zehn Jahre sind noch möglich, elf nie. @key p26/abs1 -/
example : bezugszeitraum ⟨2026, 6, 1⟩ 10 = some .offen ∧ bezugszeitraum ⟨2026, 6, 1⟩ 11 = some .nein ∧
    bezugszeitraum ⟨2026, 6, 1⟩ 0 = some .offen ∧ bezugszeitraum ⟨1921, 12, 9⟩ 11 = none := by decide

/-- § 26 Abs 1: Die Grenze ist scharf: über zehn Jahren `nein`, bis dahin nie `nein`. @key p26/abs1 -/
theorem vlbg_bezug_bis_zehn (t : Datum) (ht : Datum.lt t ⟨1921, 12, 10⟩ = false) (jahre : Nat) :
    bezugszeitraum t jahre = some .nein ↔ 10 < jahre := by
  unfold bezugszeitraum
  simp [ht]

/-- § 43 Abs 1 Satz 2: Letzter Tag, an dem der Bescheid (Plan) spätestens ergehen muss: drei Jahre nach Einleitung des
Servitutsverfahrens. Ob sich diese Höchstfrist der Behörde am Wochenende nach § 33 Abs 2 AVG verschiebt, bleibt offen (Spanne). `none` für eine Einleitung vor dem 16. Juli 2025. @key p43/abs1/satz2 -/
def planEnde (eingeleitet : Datum) : Option Fristende.Ende :=
  if Datum.lt eingeleitet fassungBeginn then none else
  let r := eingeleitet.plusJahre 3
  some (Fristende.Ende.aus r.toTag (Fristende.fristendeAvg33 r).toTag)

/-- § 43 Abs 1: Einleitung am 1. September 2025: spätestens am 1. September 2028 (Freitag). Am 16. Juli 2025 (erster Tag): der 16. Juli
2028 ist ein Sonntag, offen bis zum 17. Juli. Vor dem 16. Juli 2025 keine Antwort. -/
theorem vlbg_plan_drei_jahre :
    planEnde ⟨2025, 9, 1⟩ = some (.am (Datum.toTag ⟨2028, 9, 1⟩)) ∧
    planEnde ⟨2025, 7, 16⟩ = some (.offen (Datum.toTag ⟨2028, 7, 16⟩) (Datum.toTag ⟨2028, 7, 17⟩)) ∧ planEnde ⟨2025, 7, 15⟩ = none := by
  decide +kernel

/-- § 43a Abs 2 Satz 1: Braucht die Trennung von Wald und Weide eine Umweltverträglichkeitsprüfung? `rodungReineWeide`: Rodung zur
Schaffung reiner Weide in einem Neuregulierungs- oder Regulierungsverfahren oder, weil die §§ 43a bis 43g dafür sinngemäß gelten
(§ 43h), Schaffung von Reinweide in einem Verfahren nach § 9; `flaecheQm`: zusammenhängende Rodungsfläche in Quadratmetern.
@key p43a/abs2/satz1 -/
def uvpPflichtig (stichtag : Datum) (rodungReineWeide : Bool) (flaecheQm : Nat) : Option Bool :=
  if Datum.lt stichtag fassungBeginn then none else some (rodungReineWeide && decide (200000 < flaecheQm))

/-- § 43a Abs 2: „mehr als 20 ha“: bei genau 20 ha noch nicht. @key p43a/abs2/satz1 -/
theorem vlbg_uvp_schwelle : uvpPflichtig ⟨2026, 6, 1⟩ true 200000 = some false ∧ uvpPflichtig ⟨2026, 6, 1⟩ true 200001 = some true ∧
    uvpPflichtig ⟨2026, 6, 1⟩ false 1000000 = some false ∧ uvpPflichtig ⟨2025, 7, 15⟩ true 1000000 = none := by decide

/-- § 43a Abs 2 Satz 2: Braucht eine Änderung oder Erweiterung eines erlassenen, durchgeführten oder in Durchführung befindlichen
Trennungsbescheids eine Umweltverträglichkeitsprüfung? `flaecheQm`: zusammenhängende Rodungsfläche zur Schaffung reiner Weide der
Änderung. Satz 2 verlangt, den Schwellenwert zu „erreichen“, Satz 1 „mehr als 20 ha“: bei genau 20 ha ist es `offen`.
@key p43a/abs2/satz2 -/
def aenderungUvpPflichtig (stichtag : Datum) (rodungReineWeide : Bool) (flaecheQm : Nat) : Option Wertung :=
  if Datum.lt stichtag fassungBeginn then none
  else some (if !rodungReineWeide then .nein else if 200000 < flaecheQm then .ja else if flaecheQm = 200000 then .offen else .nein)

/-- § 43a Abs 2 Satz 2: Grenzfälle. -/
theorem vlbg_aenderung_schwelle : aenderungUvpPflichtig ⟨2026, 6, 1⟩ true 199999 = some .nein ∧
    aenderungUvpPflichtig ⟨2026, 6, 1⟩ true 200000 = some .offen ∧ aenderungUvpPflichtig ⟨2026, 6, 1⟩ true 200001 = some .ja ∧
    aenderungUvpPflichtig ⟨2026, 6, 1⟩ false 1000000 = some .nein ∧ aenderungUvpPflichtig ⟨2025, 7, 15⟩ true 1000000 = none := by
  decide

example : aenderungUvpPflichtig ⟨2025, 7, 16⟩ true 200001 = some .ja := by decide

/-- § 43 Abs 4: Liegt die Einwendung (`einwendung`) in der 14-tägigen Veröffentlichung des Planes, die am Tag `beginn` beginnt? `offen`
an einem freien letzten Tag (ob er sich verschiebt, sagt der Text nicht). `nein` heißt nur: nach Ende der Veröffentlichung; eine
Folge (etwa Ausschluss) nennt Abs 4 nicht. Lesart zugunsten der Beteiligten: Der Tag `beginn` zählt nicht mit; zählt er mit, endet die
Veröffentlichung einen Tag früher. `none`: Beginn vor dem 16. Juli 2025 oder Einwendung vor Beginn.
@key p43/abs4 -/
def einwendungInVeroeffentlichung (beginn einwendung : Datum) : Option Wertung :=
  if Datum.lt beginn fassungBeginn || Datum.lt einwendung beginn then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (beginn.plusTage 14) einwendung)

/-- § 43 Abs 4: Beginn am 2. März 2026: bis 16. März innerhalb, am 17. März danach; bei Beginn am 7. März ist der 21. März ein Samstag. -/
theorem vlbg_einwendung_14_tage : einwendungInVeroeffentlichung ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    einwendungInVeroeffentlichung ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    einwendungInVeroeffentlichung ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = some .offen ∧
    einwendungInVeroeffentlichung ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    einwendungInVeroeffentlichung ⟨2025, 7, 15⟩ ⟨2025, 7, 20⟩ = none ∧
    einwendungInVeroeffentlichung ⟨2025, 7, 16⟩ ⟨2025, 7, 16⟩ = some .ja := by
  decide +kernel

/-- Fristen nach Wochen vor der Behörde, verschoben nach § 33 Abs 2 AVG; `none` vor dem 16. Juli 2025. -/
def wochenEnde (wochen : Nat) (beginn : Datum) : Option Datum :=
  if Datum.lt beginn fassungBeginn then none else some (Fristende.fristendeAvg33 (beginn.plusTage (7 * wochen)))

/-- § 43b Abs 2 Satz 1: Ende der sechs Wochen ab Zustellung für den Antrag des Naturschutzanwalts. @key p43b/abs2/satz1 -/
def antragEnde (zustellung : Datum) : Option Datum := wochenEnde 6 zustellung

/-- § 43b Abs 3 Satz 2 und § 43c Abs 3 Satz 2: Ende der vier Wochen für die Stellungnahme (zum Ergebnis der Beweisaufnahme bzw.
zur Umweltverträglichkeitserklärung). @key p43b/abs3/satz2 @key p43c/abs3/satz2 -/
def stellungnahmeEnde (zustellung : Datum) : Option Datum := wochenEnde 4 zustellung

/-- § 43b Abs 2 Satz 2: Ende der drei Monate für den Feststellungsbescheid nach dem Einlangen des Antrags. Ob sich dieses Ende einer
Frist der Behörde am Wochenende verschiebt, bleibt offen (Spanne). @key p43b/abs2/satz2 -/
def entscheidungEnde (einlangen : Datum) : Option Fristende.Ende :=
  if Datum.lt einlangen fassungBeginn then none else
  let r := einlangen.plusMonate 3
  some (Fristende.Ende.aus r.toTag (Fristende.fristendeAvg33 r).toTag)

/-- § 43b: Zustellung am 2. März 2026 (Montag): Antrag bis 13. April, Stellungnahme bis 30. März; Entscheidung bei Einlangen am
2. März bis 2. Juni. Zustellung am 6. März 2026 (Freitag): 17. April. Vor dem 16. Juli 2025 keine Antwort. -/
theorem vlbg_uvp_fristen :
    antragEnde ⟨2026, 3, 2⟩ = some ⟨2026, 4, 13⟩ ∧ stellungnahmeEnde ⟨2026, 3, 2⟩ = some ⟨2026, 3, 30⟩ ∧
    entscheidungEnde ⟨2026, 3, 2⟩ = some (.am (Datum.toTag ⟨2026, 6, 2⟩)) ∧ antragEnde ⟨2026, 3, 6⟩ = some ⟨2026, 4, 17⟩ ∧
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
def dauerAusreichend (stichtag : Datum) (v : Veroeffentlichung) (tage : Nat) : Option Bool :=
  if Datum.lt stichtag fassungBeginn then none else some (decide (mindestTage v ≤ tage))

example : dauerAusreichend ⟨2026, 6, 1⟩ .uvpEntscheidung 41 = some false ∧ dauerAusreichend ⟨2026, 6, 1⟩ .uvpEntscheidung 42 = some true ∧
    dauerAusreichend ⟨2026, 6, 1⟩ .uvpUnterlagen 42 = some true ∧ dauerAusreichend ⟨2026, 6, 1⟩ .trennungsBescheid 27 = some false ∧
    dauerAusreichend ⟨2026, 6, 1⟩ .trennungsBescheid 28 = some true ∧ dauerAusreichend ⟨2025, 7, 15⟩ .trennungsBescheid 28 = none := by
  decide

/-- § 43b Abs 4 Satz 2 und § 43f Abs 4 Satz 2: Die Entscheidung gilt zwei Wochen nach Beginn der Veröffentlichung als zugestellt
(Umweltorganisationen); Spanne, wenn das Ende auf einen freien Tag fällt. @key p43b/abs4/satz2 @key p43f/abs4/satz2 -/
def alsZugestellt (beginn : Datum) : Option Fristende.Ende :=
  if Datum.lt beginn fassungBeginn then none else
  let r := beginn.plusTage 14
  some (Fristende.Ende.aus r.toTag (Fristende.fristendeAvg33 r).toTag)

example : alsZugestellt ⟨2026, 3, 2⟩ = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) ∧
    alsZugestellt ⟨2026, 3, 7⟩ = some (.offen (Datum.toTag ⟨2026, 3, 21⟩) (Datum.toTag ⟨2026, 3, 23⟩)) ∧
    alsZugestellt ⟨2025, 7, 15⟩ = none := by decide +kernel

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

/-- § 43d Abs 5: Kann sich eine Umweltorganisation noch beteiligen? Sie muss in der Veröffentlichungsfrist schriftlich Stellung genommen
(`stellungnahme`) oder die Verfahrensbeteiligung verlangt (`verlangt`) haben; sonst verwirkt sie das Recht. `ausland` ist `none` für eine
anerkannte Organisation (§ 43d Abs 8), sonst die Voraussetzungen des § 43d Abs 6, die eine ausländische zusätzlich braucht.
@key p43d/abs5 -/
def beteiligungsrecht (stichtag : Datum) (stellungnahme verlangt : Wertung) (ausland : Option Auslandsvoraussetzungen) : Option Wertung :=
  if Datum.lt stichtag fassungBeginn then none else
  some <| match ausland with
    | none => oder stellungnahme verlangt
    | some v => und (oder stellungnahme verlangt) (auslandBeteiligung v)

/-- § 43d Abs 5: Für die anerkannte Organisation genügt eines der beiden; die ausländische braucht auch die lit a bis d. @key p43d/abs5 -/
theorem vlbg_verwirkt : beteiligungsrecht ⟨2026, 6, 1⟩ .nein .nein none = some .nein ∧
    beteiligungsrecht ⟨2026, 6, 1⟩ .ja .nein none = some .ja ∧ beteiligungsrecht ⟨2026, 6, 1⟩ .nein .ja none = some .ja ∧
    beteiligungsrecht ⟨2026, 6, 1⟩ .nein .ja (some ⟨.ja, .ja, .ja, .nein⟩) = some .nein ∧
    beteiligungsrecht ⟨2026, 6, 1⟩ .ja .nein (some ⟨.ja, .ja, .ja, .ja⟩) = some .ja := by
  decide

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
bedingte Vorschriften (nicht geprüft). Für die Standortgemeinde und ausländische Organisationen nennt § 43g gegen die Feststellung
der UVP-Pflicht nichts (`none`; die Gemeinde kann als Eigentümerin selbst Partei sein). @key p43g/abs1/satz1-2 -/
def beschwerde (stichtag : Datum) (e : Entscheidung) (wer : Beschwerdefuehrer) (v : Auslandsvoraussetzungen) : Option Wertung :=
  if Datum.lt stichtag fassungBeginn then none else
  match e, wer with
  | _, .naturschutzanwalt => some .ja
  | _, .anerkannteOrganisation => some .ja
  | .uvpFeststellung, _ => none
  | .trennungsBescheid, .standortgemeinde => some .ja
  | .trennungsBescheid, .auslaendischeOrganisation => some (bisC v)

/-- § 43g Abs 1: Für die Standortgemeinde und ausländische Organisationen nennt § 43g gegen die Feststellung nach § 43b Abs 2 kein
Beschwerderecht (`none`), gegen den Bescheid zur Trennung schon. @key p43g/abs1 -/
theorem vlbg_gemeinde_feststellung_ungeregelt (v : Auslandsvoraussetzungen) :
    beschwerde ⟨2026, 6, 1⟩ .uvpFeststellung .standortgemeinde v = none ∧
    beschwerde ⟨2026, 6, 1⟩ .uvpFeststellung .auslaendischeOrganisation v = none ∧
    beschwerde ⟨2026, 6, 1⟩ .trennungsBescheid .standortgemeinde v = some .ja ∧
    beschwerde ⟨2025, 7, 15⟩ .trennungsBescheid .standortgemeinde v = none := ⟨rfl, rfl, rfl, rfl⟩

/-- § 43d Abs 6 und § 43g Abs 1: ohne Einwendungen keine Beteiligung, aber Beschwerderecht gegen den Bescheid nach § 43f Abs 1. -/
theorem vlbg_auslaendisch_ohne_einwendung :
    auslandBeteiligung ⟨.ja, .ja, .ja, .nein⟩ = .nein ∧
    beschwerde ⟨2026, 6, 1⟩ .trennungsBescheid .auslaendischeOrganisation ⟨.ja, .ja, .ja, .nein⟩ = some .ja ∧
    beschwerde ⟨2026, 6, 1⟩ .trennungsBescheid .auslaendischeOrganisation ⟨.nein, .ja, .ja, .nein⟩ = some .nein := by
  decide

/-- § 43g Abs 1 Satz 3: Revision an den Verwaltungsgerichtshof gegen das Erkenntnis über einen Bescheid nach § 43f Abs 1 steht nach
diesem Satz dem Naturschutzanwalt und der Standortgemeinde zu; für andere sagt er nichts (`none`). @key p43g/abs1/satz3 -/
def revision (stichtag : Datum) (wer : Beschwerdefuehrer) : Option Wertung :=
  if Datum.lt stichtag fassungBeginn then none else
  match wer with
  | .naturschutzanwalt => some .ja
  | .standortgemeinde => some .ja
  | _ => none

example : revision ⟨2026, 6, 1⟩ .naturschutzanwalt = some .ja ∧ revision ⟨2026, 6, 1⟩ .standortgemeinde = some .ja ∧
    revision ⟨2026, 6, 1⟩ .anerkannteOrganisation = none ∧ revision ⟨2026, 6, 1⟩ .auslaendischeOrganisation = none ∧
    revision ⟨2025, 7, 15⟩ .naturschutzanwalt = none := by decide

/-- § 43f Abs 1 Satz 1: Darf der Bescheid zur Trennung erlassen werden? Nicht vor Abschluss der Umweltverträglichkeitsprüfung,
wenn eine durchzuführen ist; sonst sperrt diese Vorschrift nicht (sie gibt keine Zulässigkeit, `offen`). @key p43f/abs1/satz1 -/
def bescheidErlassbar (stichtag : Datum) (uvpPflicht uvpAbgeschlossen : Bool) : Option Wertung :=
  if Datum.lt stichtag fassungBeginn then none else some (if uvpPflicht && !uvpAbgeschlossen then .nein else .offen)

example : bescheidErlassbar ⟨2026, 6, 1⟩ true false = some .nein ∧ bescheidErlassbar ⟨2026, 6, 1⟩ true true = some .offen ∧
    bescheidErlassbar ⟨2026, 6, 1⟩ false false = some .offen ∧ bescheidErlassbar ⟨2025, 7, 15⟩ true false = none := by
  decide

/-- § 46 Abs 1: Höchstbetrag der Geldstrafe in Cent für die Übertretung des Gesetzes oder der darauf beruhenden Anordnungen, für eine Tat
ab dem 16. Juli 2025 (`none` davor: die ältere Fassung ist nicht abgeglichen). Eine Mindeststrafe nennt der Text nicht. @key p46/abs1 -/
def hoechststrafeCent (tat : Datum) : Option Nat := if Datum.lt tat fassungBeginn then none else some 500000

/-- § 46 Abs 1: bis 5.000 Euro. @key p46/abs1 -/
theorem vlbg_strafe_5000 : hoechststrafeCent ⟨2025, 7, 16⟩ = some 500000 ∧ hoechststrafeCent ⟨2027, 1, 1⟩ = some 500000 ∧
    hoechststrafeCent ⟨2025, 7, 15⟩ = none := by decide

end AustrianLawLean.VlbgSAG.Verfahren
