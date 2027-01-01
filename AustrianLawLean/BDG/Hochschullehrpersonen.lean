import AustrianLawLean.BDG.UniversitaetsLehrer
import AustrianLawLean.BDG.Urlaub

/-!
# Bundesbeamte: Lehrer an Universitäten und Hochschullehrpersonen an Pädagogischen Hochschulen (§§ 190 bis 200l BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Lehrerinnen und Lehrer der Verwendungsgruppe L 1, die ausschließlich an Universitäten verwendet werden (§§ 190 bis 200), und
Hochschullehrpersonen (Verwendungsgruppen PH 1 bis PH 3) an Pädagogischen Hochschulen (§§ 200a bis 200l), jeweils im öffentlich-rechtlichen
Dienstverhältnis zum Bund. Nicht Vertragshochschullehrpersonen, nicht Lehrpersonen an Praxisschulen, nicht Lehrpersonen an Schulen.
§ 190 (`NOR40047352`), § 191 (`NOR40088953`), § 191a (`NOR40220042`), § 192 (`NOR40047353`), § 193 (`NOR40047354`), § 194 (`NOR40274156`),
§ 195 (`NOR12103302`), § 196 (`NOR40047359`), § 197 (`NOR40060978`), § 198 (`NOR40212017`), § 198a (`NOR40047362`), § 199 (`NOR40047363`),
§ 200 (`NOR40047365`), § 200a (`NOR40139779`), § 200b (`NOR40139780`), § 200c (`NOR40139781`), § 200d (`NOR40250376`), § 200e (`NOR40220043`),
§ 200f (`NOR40265556`), § 200g (`NOR40139785`), § 200h (`NOR40139786`), § 200i (`NOR40139787`), § 200j (`NOR40230026`), § 200k (`NOR40230027`),
§ 200l (`NOR40270943`).
Eine am 1. Juni 2029 abweichende Fassung dieser Paragrafen zeigt das RIS nicht.

Zitate:
* **§ 194 Abs 3 BDG:** „Ergeben sich bei der Ermittlung des Ausmaßes der Lehrverpflichtung zuletzt nicht volle Werteinheiten, so sind Bruchteile ab der
  vierten Dezimalstelle zu vernachlässigen.“
* **§ 198 Abs 1 BDG:** „Der Lehrer hat seinen Erholungsurlaub ausschließlich in der lehrveranstaltungsfreien Zeit zu verbrauchen.“
* **§ 200l Abs 7 BDG:** „Das Ausmaß des Erholungsurlaubes beträgt für Hochschullehrpersonen, die vor dem 1. September 2013 in ein (nunmehr) der
  Pädagogischen Hochschule zugeordnetes Dienstverhältnis aufgenommen worden sind und seit diesem Zeitpunkt ununterbrochen in einem solchen
  Dienstverhältnis stehen, in jedem Kalenderjahr 240 Stunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §194" --gericht Vwgh` (2 Treffer, Kopfdaten) und "BDG 1979 §200e" (0 Treffer in den Rechtssätzen).
Zu den übrigen Paragrafen nicht abgefragt.

## Spannungen

**Umrechnungsfaktoren (§ 194 Abs 2):** Art Wortlaut. **Wortlaut:** Die Lehrverpflichtung „ist unter Verwendung von Werteinheiten auf eine Lehrverpflichtung
von 20 Semesterstunden umzurechnen“, mit gerundeten Faktoren. **Rechtsprechung:** nicht abgefragt. **Modell:** die Faktoren wie kundgemacht; die volle
Lehrverpflichtung ergibt damit je nach Gruppe 19,992 bis 20,007 statt 20 Werteinheiten.

## Befunde

* **Werteinheiten (`bdg_volle_lehrverpflichtung_nicht_genau_zwanzig`):** Mit den kundgemachten Faktoren ergibt die volle Lehrverpflichtung in keiner Gruppe genau
  20 Werteinheiten; bei 19 Semesterstunden sind es mehr als 20.

## Annahmen

* § 194 Abs 2 und 3: Werteinheiten als Tausendstel (ganzzahlig); bei ganzen Stunden fällt keine vierte Dezimalstelle an.
* § 198 Abs 4: „vermindert sich entsprechend“ bei herabgesetzter Wochendienstzeit: anteilig nach dem Beschäftigungsausmaß in Prozent, auf volle Stunden
  aufgerundet (Abs 4 letzter Satz).
* § 200e Abs 2: „160 bis 480“ Lehrveranstaltungsstunden im Zeitraum 1. September bis 31. August; die weiteren 320 Stunden über 480 hinaus.

## Nicht modelliert

* @nicht-modelliert 10008470/p190: Geltungsbereich des Unterabschnitts (L 1 an Universitäten); als Personenkreis im Kopf.
* @nicht-modelliert 10008470/p192: Aufgaben ohne Zahl.
* @nicht-modelliert 10008470/p193: Festlegung der Lehrveranstaltungen; Zuständigkeit und Anhörung.
* @nicht-modelliert 10008470/p194/abs4: Einrechnung weiterer Aufgaben durch Verordnung oder im Einzelfall; Verordnung nicht gelesen.
* @nicht-modelliert 10008470/p194/abs5: § 213 gilt sinngemäß für das Studienjahr; Folge: wie dort, nicht gerechnet (Paket zu §§ 201 ff).
* @nicht-modelliert 10008470/p195: §§ 182 und 183 gelten sinngemäß; siehe `BDG.UniversitaetsAssistenten.veroeffentlichungZulaessig`.
* @nicht-modelliert 10008470/p196: Benützung von Universitätseinrichtungen nach Organisationsrecht.
* @nicht-modelliert 10008470/p198/abs2: Anwesenheit in der lehrveranstaltungsfreien Zeit nur soweit nötig, Erreichbarkeit; Maßstab.
* @nicht-modelliert 10008470/p200b/abs1: Berufspraxis nach abgeschlossener Ausbildung; Reihenfolge ohne Zahl.
* @nicht-modelliert 10008470/p200b/abs2: Religionspädagogik verlangt die kirchliche Befähigung und Ermächtigung; Feststellung nach Kirchenrecht.
* @nicht-modelliert 10008470/p200b/abs4: § 207m Abs 2 gilt sinngemäß; nicht gelesen (Paket zu §§ 201 ff).
* @nicht-modelliert 10008470/p200d: Aufgabenbeschreibung ohne Zahl.
* @nicht-modelliert 10008470/p200e/abs1: Festlegung der Aufgaben je Studienjahr durch die Rektorin oder den Rektor; Verfahren.
* @nicht-modelliert 10008470/p200e/abs2/satz1: Lehre in Studiengängen und Lehrgängen; Begriff.
* @nicht-modelliert 10008470/p200e/abs3: Forschung im Ziel- und Leistungsplan; ohne Zahl.
* @nicht-modelliert 10008470/p200e/abs4: Lehre an Universitäten mit Antrag und Zustimmung gegen Kostenersatz; ohne Zahl.
* @nicht-modelliert 10008470/p200e/abs6: Bindung an die Hochschule, Ausnahmen bei gesicherter Erreichbarkeit; Maßstab.
* @nicht-modelliert 10008470/p200e/abs7: Das BLVG gilt nicht; Folge: keine Lehrverpflichtung nach BLVG.
* @nicht-modelliert 10008470/p200e/abs8: Verordnungen über Aufgaben und Qualifikationen in der Schulentwicklung; nicht gelesen.
* @nicht-modelliert 10008470/p200h: Einteilung der Wochendienstzeit durch die Institutsleitung; Einhaltung; ohne Zahl.
* @nicht-modelliert 10008470/p200k/abs2: Bei Religionspädagogen gleiches Bekenntnis und Vorschlag der Kirche; Verfahren.
* @nicht-modelliert 10008470/p200l/abs2/z1: Versetzung usw. auch an private Hochschulen; Anwendung von `BDG.Zuteilung` und `BDG.Verwendung`.
* @nicht-modelliert 10008470/p200l/abs2/z2: Mitarbeitergespräch mit Institutsleitung oder Rektorat als Vorgesetzte.
* @nicht-modelliert 10008470/p200l/abs2/z3: Geheimhaltung auch zugunsten des privaten Trägers, Hinweisgebung erlaubt; siehe `BDG.Dienstpflichten` zu § 46.
* @nicht-modelliert 10008470/p200l/abs2/z5: Sabbatical mit den Maßgaben des 7. Abschnitts (§ 213e, Paket zu §§ 201 ff); nicht gerechnet.
* @nicht-modelliert 10008470/p200l/abs3: §§ 208 Abs 2 und 219 Abs 5c (Auslandsverwendung, Austausch); im Paket zu §§ 201 ff.
* @nicht-modelliert 10008470/p200l/abs8: „L PH“ in anderen Vorschriften heißt PH 1; Auslegungsregel.
* @nicht-modelliert 10008470/p198a/t1/satz1: § 78a gilt mit den Abweichungen der Z 1 bis 4; Einleitung.
* @nicht-modelliert 10008470/p200e/abs2/satz2: Einleitung zu Z 1 und 2.
* @nicht-modelliert 10008470/p200e/abs2/s1/satz1: Satzende des Einleitungssatzes.
* @nicht-modelliert 10008470/p200g/abs3: Anrechnung vermögenswerter Leistungen Dritter bei der Entfallsentscheidung; Maßstab ohne Zahl.
* @nicht-modelliert 10008470/p200l/abs2/satz1: Einleitung zu Z 1 bis 6.
* @nicht-modelliert 10008470/p200l/abs5a/satz2: Anmerkung zum Außerkrafttreten von Abs 6; kein Normgehalt.
* @nicht-modelliert 10008470/p198a/z4: Eine weitere Lehrpflichtermäßigung für Gemeindemandatare gibt es nicht; Folge: nichts zu rechnen.
* @nicht-modelliert 10008470/p200j: Art und Umfang der Mitarbeit sind zu bezeichnen; eigene Arbeiten darf man veröffentlichen, wer beigetragen hat, ist als Mitautorin oder Mitautor zu nennen. Pflicht ohne Bedingung und Zahl.
* @nicht-modelliert 10008470/p200k/abs1: Beide nebenberuflichen Mitglieder des Disziplinarsenats gehören den Hochschullehrpersonen an; Besetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 190 bis 200l BDG (Lehrer an Universitäten und Hochschullehrpersonen: Lehrverpflichtung, Urlaub, Pflegefreistellung, Lehrauftrag, Freistellung) | `bdg_volle_lehrverpflichtung_nicht_genau_zwanzig`, `bdg_ph_beauftragung_hoechstens_800`

namespace AustrianLawLean.BDG.Hochschullehrpersonen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UniversitaetsLehrer (uebertrittstag Ausnahme ausgenommen)

/-! ## Lehrer an Universitäten: Ruhestand, Lehrverpflichtung, Urlaub (§§ 191 bis 199) -/

/-- § 191: Ruhestand mit Ablauf des Studienjahres, in dem das 65. Lebensjahr vollendet wird; § 13 Abs 2 mit Studienjahr statt Jahr.
    @key p191/t1/satz1 @key p191/t1/satz2 -/
def ruhestandstagLehrer (geburt : Datum) : Datum := uebertrittstag geburt

/-- § 191a: freiwillig ab 65, siehe `UniversitaetsLehrer.erklaerung65`. @key p191a/t1/satz1 @key p191a/t1/satz2 -/
def erklaerungLehrer (geburt : Datum) (abgabe : Nat) (gewuenscht : Option Nat) : UniversitaetsLehrer.Erklaerung :=
  UniversitaetsLehrer.erklaerung65 .lehrer geburt abgabe gewuenscht 0

example : ruhestandstagLehrer ⟨1962, 10, 1⟩ = ⟨2027, 9, 30⟩ ∧ ruhestandstagLehrer ⟨1962, 10, 2⟩ = ⟨2028, 9, 30⟩ ∧
    erklaerungLehrer ⟨1962, 5, 15⟩ (BDG.Ruhestand.monatsindex ⟨2027, 2, 1⟩) none =
      .wirksam (BDG.Ruhestand.monatsindex ⟨2027, 5, 1⟩) := by decide +kernel

/-- Die Fächergruppen des § 194 Abs 1. Universitäten nach § 6 Z 1 bis 15 UG: wissenschaftlich 13, künstlerisch oder Sprachfach (das nicht Diplomprüfungsfach ist) 17, praktisch 19
    Semesterstunden. Universitäten nach Z 16 bis 21 UG: zusätzlich Korrepetition 21, Werkstättenleitung 26, künstlerische Assistenz 19. -/
inductive Fachgruppe
  | wissenschaftlich | kuenstlerischOderSprache | praktisch | korrepetition | werkstaette | kuenstlerischeAssistenz
  deriving DecidableEq, Repr

/-- § 194 Abs 1: Lehrverpflichtung in Semesterstunden. kunstuni: Universität nach § 6 Z 16 bis 21 UG. none: die Gruppe gibt es dort nicht.
    @key p194/abs1 -/
def lehrverpflichtungStunden (kunstuni : Bool) : Fachgruppe → Option Nat
  | .wissenschaftlich => some 13
  | .kuenstlerischOderSprache => some 17
  | .praktisch => some 19
  | .korrepetition => if kunstuni then some 21 else none
  | .werkstaette => if kunstuni then some 26 else none
  | .kuenstlerischeAssistenz => if kunstuni then some 19 else none

/-- § 194 Abs 2: Werteinheiten (Tausendstel) je Semesterstunde der Lehrverpflichtung mit `n` Stunden. @key p194/abs2 -/
def faktorTausendstel : Nat → Option Nat
  | 13 => some 1538 | 17 => some 1176 | 19 => some 1053 | 21 => some 952 | 26 => some 769 | _ => none

/-- § 194 Abs 2 und 3: Werteinheiten in Tausendsteln für stundenHundertstel Semesterstunden (in Hundertsteln); Bruchteile ab der vierten Dezimalstelle
    entfallen. @key p194/abs3 -/
def werteinheiten (verpflichtung stundenHundertstel : Nat) : Option Nat :=
  (faktorTausendstel verpflichtung).map (fun f => stundenHundertstel * f / 100)

/-- Befund: Die volle Lehrverpflichtung ergibt in keiner Gruppe genau 20 Werteinheiten (13: 19,994; 17: 19,992; 19: 20,007; 21: 19,992; 26: 19,994). -/
theorem bdg_volle_lehrverpflichtung_nicht_genau_zwanzig :
    werteinheiten 13 1300 = some 19994 ∧ werteinheiten 17 1700 = some 19992 ∧ werteinheiten 19 1900 = some 20007 ∧
    werteinheiten 21 2100 = some 19992 ∧ werteinheiten 26 2600 = some 19994 := by decide

example : lehrverpflichtungStunden false .wissenschaftlich = some 13 ∧ lehrverpflichtungStunden true .kuenstlerischOderSprache = some 17 ∧
    lehrverpflichtungStunden false .praktisch = some 19 ∧ lehrverpflichtungStunden false .korrepetition = none ∧
    lehrverpflichtungStunden true .korrepetition = some 21 ∧ lehrverpflichtungStunden true .werkstaette = some 26 ∧
    lehrverpflichtungStunden false .werkstaette = none ∧ lehrverpflichtungStunden true .kuenstlerischeAssistenz = some 19 ∧
    lehrverpflichtungStunden false .kuenstlerischeAssistenz = none ∧ faktorTausendstel 14 = none ∧
    werteinheiten 13 333 = some 5121 ∧ werteinheiten 14 100 = none := by decide

/-- § 197: Amtstitel „Professor“, für die (geschäftsführende) Leitung eines Universitäts-Sportinstituts „Direktor“. @key p197 -/
def amtstitelLehrer (leitungSportinstitut : Bool) : String := if leitungSportinstitut then "Direktor" else "Professor"

/-- § 198 Abs 1: Urlaubsverbrauch ausschließlich in der lehrveranstaltungsfreien Zeit. @key p198/abs1 -/
def urlaubVerbrauchZulaessig (lehrveranstaltungsfrei : Bool) : Wertung := if lehrveranstaltungsfrei then .offen else .nein

/-- § 198 Abs 3 und 4: Höchstausmaß der Pflegefreistellung je Studienjahr in Wochenstunden (im Sinne des § 194 Abs 2 und 4), nach § 76 Abs 1 oder
    nach Abs 4 je 20; bei herabgesetzter Wochendienstzeit anteilig (aufgerundet), bei Überschreitung nach § 61 Abs 1 GehG entsprechend mehr
    (mehrStundenAnteil in Prozent). @key p198/abs3 @key p198/abs4 -/
def pflegefreistellungHoechst (beschaeftigungProzent mehrProzent : Nat) : Nat := (20 * (beschaeftigungProzent + mehrProzent) + 99) / 100

/-- § 198 Abs 4 letzter Satz: § 76 Abs 6 und 7 gelten mit dem Studienjahr statt des Kalenderjahres. -/
def pflegefreistellungZeitraum (hochschullehrer : Bool) : String := if hochschullehrer then "Studienjahr" else "Kalenderjahr"

example : amtstitelLehrer true = "Direktor" ∧ amtstitelLehrer false = "Professor" ∧ urlaubVerbrauchZulaessig false = .nein ∧
    urlaubVerbrauchZulaessig true = .offen ∧ pflegefreistellungHoechst 100 0 = 20 ∧ pflegefreistellungHoechst 50 0 = 10 ∧
    pflegefreistellungHoechst 33 0 = 7 ∧ pflegefreistellungHoechst 100 10 = 22 ∧ pflegefreistellungZeitraum true = "Studienjahr" ∧
    pflegefreistellungZeitraum false = "Kalenderjahr" := by decide

/-- § 198a Z 1 bis 3: Mandate nach § 78a an Universitäten: freie Zeit höchstens 32 Unterrichtsstunden je Studienjahr (Bürgermeister 64), Dienstfreistellung
    höchstens 80 je Semester, je Kalenderwoche höchstens die Hälfte der als Monatsdurchschnitt festgelegten Freistellung. Die Monatsdurchschnitte (4
    bzw. 8, Dienstfreistellung 20) sind Sollgrenzen. @key p198a/z1 @key p198a/z3 -/
def freieZeitZulaessig (buergermeister : Bool) (stundenStudienjahr : Nat) : Bool := decide (stundenStudienjahr ≤ if buergermeister then 64 else 32)

/-- § 198a Z 3: Dienstfreistellung: höchstens 80 Unterrichtsstunden je Semester, in vollen Stunden, je Woche höchstens die Hälfte des Monatsdurchschnitts. -/
def dienstfreistellungZulaessig (stundenSemester stundenWoche monatsdurchschnitt : Nat) : Bool :=
  decide (stundenSemester ≤ 80) && decide (2 * stundenWoche ≤ monatsdurchschnitt)

/-- § 198a Z 2 und Z 3 Satz 2: Sollgrenze im Monatsdurchschnitt. true: eingehalten; Überschreiten ist nicht verboten. @key p198a/z2 -/
def monatsdurchschnittEingehalten (dienstfreistellung buergermeister : Bool) (stunden : Nat) : Bool :=
  decide (stunden ≤ if dienstfreistellung then 20 else if buergermeister then 8 else 4)

/-- § 199 (und § 200l Abs 2 Z 6): Bei der Leistungsfeststellung tritt das Studienjahr an die Stelle des Kalenderjahres und November an die Stelle des
    Jänners. Ergebnis: Berichtsmonat. @key p199 @key p200l/abs2/z6 -/
def berichtsmonat (universitaetslehrerOderHochschul : Bool) : Nat := if universitaetslehrerOderHochschul then 11 else 1

example : freieZeitZulaessig false 32 = true ∧ freieZeitZulaessig false 33 = false ∧ freieZeitZulaessig true 64 = true ∧ freieZeitZulaessig true 65 = false ∧
    dienstfreistellungZulaessig 80 10 20 = true ∧ dienstfreistellungZulaessig 81 10 20 = false ∧ dienstfreistellungZulaessig 80 11 20 = false ∧
    monatsdurchschnittEingehalten false false 4 = true ∧ monatsdurchschnittEingehalten false false 5 = false ∧
    monatsdurchschnittEingehalten false true 8 = true ∧ monatsdurchschnittEingehalten true false 20 = true ∧
    monatsdurchschnittEingehalten true true 21 = false ∧ berichtsmonat true = 11 ∧ berichtsmonat false = 1 := by decide

/-! ## Ausnahmen und Verwendung als Assistent (§ 200) -/

/-- § 200 Abs 1 und 2: Nicht anwendbar: §§ 25 bis 31 (außer eine Verwendung mit Grundausbildung wird angestrebt), §§ 47a bis 50, § 57. § 47
    (Befangenheit) gilt; `dienstzeitZusatz` wie bei `UniversitaetsLehrer.nichtAnwendbarProfessor`. @key p200/abs1 @key p200/abs2 -/
def nichtAnwendbarLehrer (n : Nat) (dienstzeitZusatz grundausbildungAngestrebt : Bool) : Ausnahme :=
  if dienstzeitZusatz then (if n = 47 ∨ n = 48 then .ganz else .keine)
  else if (25 ≤ n ∧ n ≤ 31 ∧ grundausbildungAngestrebt = false) ∨ (48 ≤ n ∧ n ≤ 50) ∨ n = 57 then .ganz
  else .keine

/-- § 200 Abs 3: Verwendung ausschließlich als Assistent oder in der Verwaltung: dann gelten die Regeln der dortigen Beamten über Tätigkeit, Pflichten,
    Feiertagsruhe und Urlaub; nur vorübergehend, in besonders begründeten Fällen und mit Zustimmung. true: zulässig. @key p200/abs3 -/
def verwendungAndersZulaessig (voruebergehend besonderesBegruendet zustimmung : Bool) : Bool := voruebergehend && besonderesBegruendet && zustimmung

example : verwendungAndersZulaessig true true true = true ∧
    verwendungAndersZulaessig false true true = false ∧
    verwendungAndersZulaessig true false true = false ∧
    verwendungAndersZulaessig true true false = false := by decide

/-! ## Hochschullehrpersonen: Geltung und Zuweisung (§§ 200a bis 200c) -/

/-- Die Verwendungsgruppen der Hochschullehrpersonen (§ 200a Abs 3). -/
inductive PH | ph1 | ph2 | ph3
  deriving DecidableEq, Repr

/-- § 200a Abs 1 und 2: Gilt dieser Abschnitt? Für Lehrpersonen, die ausschließlich der Hochschule zur dauernden Dienstleistung zugewiesen sind (Stamm),
    nicht für Praxisschulen. @key p200a/abs1 @key p200a/abs2 @key p200a/abs3 -/
def istHochschullehrperson (ausschliesslichZugewiesen dauernd praxisschule : Bool) : Bool := ausschliesslichZugewiesen && dauernd && !praxisschule

/-- § 200b Abs 3: Überstellung in PH 1 nur nach Ausschreibungs- und Bewerbungsverfahren (§ 20 HG). @key p200b/abs3 -/
def ueberstellungPh1Zulaessig (ausschreibungDurchgefuehrt : Bool) : Wertung := if ausschreibungDurchgefuehrt then .offen else .nein

/-- § 200c Abs 1 bis 3: Vorübergehende Zuweisung an Verwaltungsdienststelle, Schule oder andere Hochschule nur mit Zustimmung und bei dem jeweiligen
    Anlass (Bedarf, wichtige oder dienstliche Gründe). @key p200c/abs1 @key p200c/abs2 @key p200c/abs3 -/
def zuweisungZulaessig (zustimmung anlass voruebergehend : Bool) : Bool := zustimmung && anlass && voruebergehend

example : istHochschullehrperson true true false = true ∧ istHochschullehrperson false true false = false ∧
    istHochschullehrperson true false false = false ∧ istHochschullehrperson true true true = false ∧
    ueberstellungPh1Zulaessig false = .nein ∧ ueberstellungPh1Zulaessig true = .offen ∧
    zuweisungZulaessig true true true = true ∧ zuweisungZulaessig false true true = false ∧ zuweisungZulaessig true false true = false ∧
    zuweisungZulaessig true true false = false := by decide

/-! ## Lehrauftrag (§§ 200e, 200f, 200l Abs 4 bis 5a) -/

/-- Gründe, aus denen die Untergrenze von 320 Lehrveranstaltungsstunden (PH 2 und PH 3) unterschritten werden darf. -/
inductive Unterschreitung
  | keine | forschungMehrAlsHalb | fortbildungSpezialisierung | schulentwicklung | qualitaetssicherung
  deriving DecidableEq, Repr

/-- Die Untergrenze in Lehrveranstaltungsstunden je Zeitraum (1. September bis 31. August), bei vollem Beschäftigungsausmaß. § 200e Abs 2: PH 1 160,
    PH 2 und PH 3 320. Unterschreitungen: PH 2 mit mehr als der Hälfte Forschung bis 160 (§ 200e Abs 2 Schlussteil); Fortbildung mit fachlicher
    Spezialisierung bis 160 (§ 200l Abs 4); Schulentwicklungsberatung PH 2 und PH 3 bis 160 (Abs 5); Qualitätssicherung PH 2 und PH 3 bis 80
    (Abs 5a). Der Fortbildungsfall nennt keine Verwendungsgruppe.
    @key p200e/abs2/z1 @key p200e/abs2/z2 @key p200e/abs2/s1/satz3 @key p200l/abs4 @key p200l/abs5 @key p200l/abs5a/satz1 -/
def untergrenze (g : PH) (u : Unterschreitung) : Nat :=
  match g, u with
  | .ph1, _ => 160
  | .ph2, .forschungMehrAlsHalb => 160
  | _, .fortbildungSpezialisierung => 160
  | _, .schulentwicklung => 160
  | _, .qualitaetssicherung => 240
  | _, _ => 320

/-- § 200e Abs 2 Schlussteil Satz 2: Bis 320 weitere Stunden über 480; Zustimmung ab mehr als 64 (PH 1) bzw. 160 (sonst) weiteren Stunden. -/
def zustimmungsfrei (g : PH) : Nat := if g = .ph1 then 480 + 64 else 480 + 160

/-- § 200e Abs 5: Bei herabgesetzter Wochendienstzeit oder Teilzeit treten die dem Beschäftigungsausmaß (Promille) entsprechenden Zahlen an die Stelle.
    Die Zahlen werden abgerundet (das Gesetz nennt keine Rundung; ganzzahlig, wenn das Ausmaß sie teilt). @key p200e/abs5 -/
def anteilig (stunden beschaeftigungPromille : Nat) : Nat := stunden * beschaeftigungPromille / 1000

/-- § 200e Abs 2: Ist die Beauftragung mit `stunden` Lehrveranstaltungsstunden zulässig (Vollzeit: promille = 1000)? Mehr als 800 nie; über 480
    nur im Bedarfsfall (`bedarf`); über der zustimmungsfreien Grenze nur mit Zustimmung; unter der Untergrenze nicht. @key p200e/abs2/s1/satz2 -/
def beauftragungZulaessig (g : PH) (u : Unterschreitung) (stunden promille : Nat) (bedarf zustimmung : Bool) : Bool :=
  decide (anteilig (untergrenze g u) promille ≤ stunden) && decide (stunden ≤ anteilig 800 promille) &&
  (bedarf || decide (stunden ≤ anteilig 480 promille)) && (zustimmung || decide (stunden ≤ anteilig (zustimmungsfrei g) promille))

/-- Befund: Über 800 Stunden (480 und 320 weitere) bei Vollzeit ist nichts zulässig, auch nicht mit Zustimmung. -/
theorem bdg_ph_beauftragung_hoechstens_800 (g : PH) (u : Unterschreitung) (b z : Bool) (n : Nat) (h : 800 < n) :
    beauftragungZulaessig g u n 1000 b z = false := by
  have h' : ¬ n ≤ anteilig 800 1000 := by unfold anteilig; omega
  simp [beauftragungZulaessig, h']

example : untergrenze .ph1 .keine = 160 ∧ untergrenze .ph1 .fortbildungSpezialisierung = 160 ∧ untergrenze .ph1 .schulentwicklung = 160 ∧
    untergrenze .ph2 .keine = 320 ∧ untergrenze .ph3 .keine = 320 ∧ untergrenze .ph2 .forschungMehrAlsHalb = 160 ∧
    untergrenze .ph3 .forschungMehrAlsHalb = 320 ∧ untergrenze .ph3 .fortbildungSpezialisierung = 160 ∧ untergrenze .ph3 .schulentwicklung = 160 ∧
    untergrenze .ph2 .qualitaetssicherung = 240 ∧ zustimmungsfrei .ph1 = 544 ∧ zustimmungsfrei .ph2 = 640 ∧ zustimmungsfrei .ph3 = 640 ∧
    anteilig 320 500 = 160 ∧ anteilig 480 750 = 360 ∧
    beauftragungZulaessig .ph1 .keine 159 1000 false true = false ∧ beauftragungZulaessig .ph1 .keine 160 1000 false false = true ∧
    beauftragungZulaessig .ph1 .keine 544 1000 true false = true ∧ beauftragungZulaessig .ph1 .keine 545 1000 true false = false ∧
    beauftragungZulaessig .ph1 .keine 545 1000 true true = true ∧ beauftragungZulaessig .ph2 .keine 640 1000 true false = true ∧
    beauftragungZulaessig .ph2 .keine 641 1000 true false = false ∧ beauftragungZulaessig .ph2 .keine 800 1000 true true = true ∧
    beauftragungZulaessig .ph2 .keine 801 1000 true true = false ∧ beauftragungZulaessig .ph2 .keine 319 1000 false true = false ∧
    beauftragungZulaessig .ph2 .keine 160 500 false false = true ∧ beauftragungZulaessig .ph2 .keine 159 500 false false = false ∧
    beauftragungZulaessig .ph2 .keine 321 500 true false = false ∧
    beauftragungZulaessig .ph2 .keine 480 1000 false false = true ∧ beauftragungZulaessig .ph2 .keine 481 1000 false true = false := by decide

/-- § 200f: Wer ein Institut leitet, bekommt keine Festlegung nach § 200e Abs 1 bis 5; mit Zustimmung dürfen Forschung und bis zu 192
    Lehrveranstaltungsstunden übertragen werden. @key p200f/abs1 @key p200f/abs2 -/
def institutsleitungLehre (zustimmung : Bool) (stunden : Nat) : Bool := zustimmung && decide (stunden ≤ 192)

/-- § 200g Abs 1: Freistellung für Forschungs- oder Lehrzwecke: nur PH 1, nach jeweils sieben Jahren ununterbrochener Beschäftigung, bis zu sechs Monate
    (bis zu einem Monat durch das Rektorat). .nein außerhalb dieser Voraussetzungen; sonst Ermessen. @key p200g/abs1 @key p200g/abs2 -/
def freistellungPh (g : PH) (jahreUnunterbrochen monate : Nat) : Wertung :=
  if g = .ph1 ∧ 7 ≤ jahreUnunterbrochen ∧ monate ≤ 6 then .offen else .nein

/-- § 200g Abs 2: Freistellung unter Entfall der Bezüge zählt für dienstzeitabhängige Rechte bis insgesamt fünf Jahre. -/
def berueckPhMonate (entfallMonate : Nat) : Nat := min entfallMonate 60

/-- § 200g Abs 1 Satz 2: Zuständig für bis zu einen Monat ist namens der Ministerin oder des Ministers die Rektorin oder der Rektor. -/
def zustaendigPh (monate : Nat) : String := if monate ≤ 1 then "Rektorin oder Rektor" else "Bundesministerin oder Bundesminister"

example : institutsleitungLehre true 192 = true ∧ institutsleitungLehre true 193 = false ∧ institutsleitungLehre false 10 = false ∧
    freistellungPh .ph1 7 6 = .offen ∧ freistellungPh .ph1 6 6 = .nein ∧ freistellungPh .ph1 7 7 = .nein ∧ freistellungPh .ph2 20 1 = .nein ∧
    berueckPhMonate 59 = 59 ∧ berueckPhMonate 72 = 60 ∧ zustaendigPh 1 = "Rektorin oder Rektor" ∧
    zustaendigPh 2 = "Bundesministerin oder Bundesminister" := by decide

/-! ## Titel, Veröffentlichung, Disziplinarsenat, Ausnahmen, Urlaub (§§ 200i bis 200l) -/

/-- § 200i: Verwendungsbezeichnungen; Institutsleitung abweichend. @key p200i/abs1 @key p200i/abs2 -/
def bezeichnung (g : PH) (institutsleitung : Bool) : String :=
  if institutsleitung then "Institutsleiterin oder Institutsleiter"
  else if g = .ph1 then "Hochschulprofessorin oder Hochschulprofessor" else "Professorin oder Professor"

/-- § 200l Abs 1: Nicht anwendbar: §§ 25 bis 31, 40, 41, 47a, 48a bis 48e, 49 und 50; teilweise § 48 und § 65 (nur Abs 4). § 47 (Befangenheit) gilt.
    @key p200l/abs1 -/
def nichtAnwendbarPh (n : Nat) (dienstzeitZusatz : Bool) : Ausnahme :=
  if dienstzeitZusatz then (if n = 47 ∨ n = 48 then .ganz else .keine)
  else if n = 48 ∨ n = 65 then .teilweise
  else if (25 ≤ n ∧ n ≤ 31) ∨ n = 40 ∨ n = 41 ∨ n = 49 ∨ n = 50 then .ganz
  else .keine

example : ausgenommen .ganz (nichtAnwendbarLehrer · false false) = [25, 26, 27, 28, 29, 30, 31, 48, 49, 50, 57] ∧
    ausgenommen .ganz (nichtAnwendbarLehrer · false true) = [48, 49, 50, 57] ∧
    ausgenommen .ganz (nichtAnwendbarLehrer · true false) = [47, 48] ∧
    ausgenommen .ganz (nichtAnwendbarPh · false) = [25, 26, 27, 28, 29, 30, 31, 40, 41, 49, 50] ∧
    ausgenommen .teilweise (nichtAnwendbarPh · false) = [48, 65] ∧ ausgenommen .ganz (nichtAnwendbarPh · true) = [47, 48] := by decide +kernel

/-- § 200l Abs 2 Z 4: Urlaub nicht auf die lehrveranstaltungsfreie Zeit beschränkt, darf aber der Terminisierung der Lehrveranstaltungen nicht
    widersprechen; ein Urlaubstag sind acht Stunden. @key p200l/abs2/z4 -/
def urlaubPhZulaessig (widersprichtLehrveranstaltungstermin : Bool) : Wertung := if widersprichtLehrveranstaltungstermin then .nein else .offen

/-- § 200l Abs 7: Urlaubsausmaß: 240 Stunden bei Aufnahme vor dem 1. September 2013 in ein der Hochschule zugeordnetes Dienstverhältnis und seither
    ununterbrochenem Verbleib; sonst nach § 65 Abs 1 (`BDG.Urlaub.grundausmass`). @key p200l/abs7 -/
def urlaubStundenPh (aufnahme : Datum) (ununterbrochen : Bool) (geburt : Datum) (jahr : Nat) : Nat :=
  if Datum.lt aufnahme ⟨2013, 9, 1⟩ && ununterbrochen then 240 else BDG.Urlaub.grundausmass geburt jahr

example : bezeichnung .ph1 false = "Hochschulprofessorin oder Hochschulprofessor" ∧
    bezeichnung .ph2 false = "Professorin oder Professor" ∧
    bezeichnung .ph1 true = "Institutsleiterin oder Institutsleiter" ∧
    urlaubPhZulaessig true = .nein ∧
    urlaubPhZulaessig false = .offen ∧
    urlaubStundenPh ⟨2013, 8, 31⟩ true ⟨2000, 1, 1⟩ 2027 = 240 ∧
    urlaubStundenPh ⟨2013, 9, 1⟩ true ⟨2000, 1, 1⟩ 2027 = 200 ∧
    urlaubStundenPh ⟨2013, 8, 31⟩ false ⟨2000, 1, 1⟩ 2027 = 200 ∧
    urlaubStundenPh ⟨2015, 1, 1⟩ true ⟨1970, 1, 1⟩ 2027 = 240 := by decide

example : monatsdurchschnittEingehalten false true 9 = false ∧ anteilig 999 1000 = 999 ∧ anteilig 320 1000 = 320 := by decide

end AustrianLawLean.BDG.Hochschullehrpersonen
