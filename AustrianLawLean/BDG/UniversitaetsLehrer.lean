import AustrianLawLean.BDG.Ruhestand
import AustrianLawLean.UG.Studierende

/-!
# Bundesbeamte: Universitätsprofessoren und Universitätsdozenten (§§ 154 bis 173 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Universitätslehrerinnen und Universitätslehrer in einem öffentlich-rechtlichen Dienstverhältnis zum Bund (Professorinnen und
Professoren, Dozentinnen und Dozenten). Nicht Professorinnen und Professoren mit Arbeitsvertrag nach dem Universitätsgesetz 2002, nicht
Vertragsbedienstete. Das Studienjahr beginnt am 1. Oktober und endet am 30. September (§ 52 Abs 1 UG 2002, `UG.Studierende.studienjahr`).
§ 154 (`NOR40060965`), § 155 (`NOR40185510`), § 156 (`NOR12117274`), § 157 (`NOR40060967`), § 158 (`NOR40060968`), § 159 (`NOR40047318`),
§ 160 (`NOR40201515`), § 160a (`NOR40060969`), § 161 (`NOR40274181`), § 161a (`NOR40159611`), § 162 (`NOR40047323`), § 163 (`NOR40270942`),
§ 164 (`NOR40220039`), § 165 (`NOR40060971`), § 166 (`NOR40047326`), § 167 (`NOR40047327`), § 169 (`NOR40274185`), § 170 (`NOR40178565`),
§ 171 (`NOR40047330`), § 171a (`NOR12117292`), § 171b (`NOR40220040`), § 172 (`NOR40047331`), § 172a (`NOR40060972`), § 172b (`NOR12117295`),
§ 172c (`NOR40047333`), § 173 (`NOR40145345`).
Eine am 1. Juni 2029 abweichende Fassung dieser Paragrafen zeigt das RIS nicht.

Zitate:
* **§ 160 Abs 1 BDG:** „Den Universitätslehrern kann für Forschungs- bzw. Lehrzwecke (für Zwecke der Entwicklung und Erschließung der Künste), die in ihren
  wissenschaftlichen (künstlerischen) Aufgaben begründet sind, eine Freistellung von jenen Dienstpflichten gewährt werden, die ihre Anwesenheit an der
  Universitätseinrichtung erfordern.“
* **§ 160a Abs 6 BDG:** „Der Anspruch auf diese Freistellung ist bis zum dritten auf die Beendigung der Ausübung der akademischen Funktion folgenden
  Studienjahr geltend zu machen und möglichst ein Jahr vor dem beabsichtigten Antritt anzumelden.“
* **§ 163 Abs 1 BDG:** „Der Universitätsprofessor gemäß § 161a tritt mit Ablauf des Studienjahres, in dem er das 65. Lebensjahr vollendet, in den Ruhestand.“
* **§ 164 Satz 3 BDG:** „Eine Versetzung in den Ruhestand durch Erklärung wird für Universitätsprofessorinnen und Universitätsprofessoren nur wirksam, wenn
  sie eine tatsächliche Verwendung im Bundesdienst von mindestens 18 Jahren aufweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §163" --gericht Vwgh --text` (34 Treffer, die ersten zehn gelesen), "BDG 1979 §160" (8 Treffer, alle gelesen) und
"BDG 1979 §160a" (2 Treffer, Kopfdaten).
* **VwGH 2010/12/0168 (ECLI:AT:VWGH:2013:2010120168.X08):** Die automatische Beendigung mit Ablauf des Studienjahres, in dem das 65. Lebensjahr erreicht wird,
  ist nach Art 6 Abs 1 der Richtlinie 2000/78/EG angemessen. Das Modell rechnet die Altersgrenze unverändert.
* **VwGH 2001/08/0104 (ECLI:AT:VWGH:2003:2001080104.X01):** Bei einer Freistellung nach § 160 werden nur die Dienstpflichten erlassen, die die Anwesenheit
  an der Universitätseinrichtung erfordern; die übrigen bleiben. Ergibt sich aus dem Wortlaut, nicht eigens gerechnet.
* Zu den übrigen Paragrafen nicht abgefragt.

## Spannungen

**Forschungssemester-Frist (§ 160a Abs 6):** Art Wortlaut. **Wortlaut:** „bis zum dritten auf die Beendigung der Ausübung der akademischen Funktion folgenden
Studienjahr geltend zu machen“. **Rechtsprechung:** nicht abgefragt zur Frist. **Modell:** `.offen` zwischen Beginn und Ende dieses Studienjahres.

## Befunde

* **Ruhestand (`bdg_uebertritt_am_30_september`):** Wer an einer Universität beamtet lehrt, tritt nicht mit dem Monatsende, sondern erst mit dem 30. September in den
  Ruhestand, in dem Studienjahr, in dem das 65. Lebensjahr vollendet wird; ein Tag Unterschied bei der Geburt kann ein ganzes Studienjahr ausmachen.
* **Kein Aufschub für Professoren (`bdg_professor_kein_aufschub`):** Der Aufschub des Ruhestands (§ 13 Abs 2) gilt für Dozentinnen, Assistenten und Lehrer an
  Universitäten, nicht aber für Professorinnen und Professoren; für sie gibt es nur die Emeritierung (§ 163 Abs 2 bis 5).

## Annahmen

* Vollendung eines Lebensjahres am Tag vor dem Geburtstag (`BDG.Ruhestand.vollendungstag`).
* § 160a Abs 6: ‚bis zum dritten auf die Beendigung folgenden Studienjahr‘ kann den Beginn oder das Ende dieses Studienjahres meinen; zwischen beiden
  ist das Ergebnis `.offen` (siehe Spannungen).
* § 164 sinngemäß nach § 15b Abs 4 bis 6 (`BDG.Ruhestand.wirksamMonat` mit festgestellter Zeit; die Sechsmonatsfrist für nicht festgestellte
  Schwerarbeitsmonate passt nicht). Die Höchstfrist von zwölf Monaten vor dem Wirksamwerden (§ 15b Abs 6 Satz 1) ist angewandt.

## Nicht modelliert

* @nicht-modelliert 10008470/p155/abs1/satz1: Aufgabenbeschreibung ohne eigene Rechtsfolge.
* @nicht-modelliert 10008470/p155/abs2: Erfüllung in Verbindung mit Fachbereichen; Ordnungsvorschrift.
* @nicht-modelliert 10008470/p155/abs3: Weiterbildungspflicht ohne Ausmaß und Folge.
* @nicht-modelliert 10008470/p155/abs4: Tätigkeiten nach §§ 27 und 56 UG sind Nebentätigkeiten (§ 37, `BDG.Zuteilung`).
* @nicht-modelliert 10008470/p155/abs5: Mitwirkung an der Patientenversorgung; Pflicht ohne Ausmaß.
* @nicht-modelliert 10008470/p155/abs6: Dasselbe für Tierärzte.
* @nicht-modelliert 10008470/p155/abs7: Auslegungsregel.
* @nicht-modelliert 10008470/p155/abs8: Ausgewogene Verteilung des Lehrangebots; Organisationspflicht.
* @nicht-modelliert 10008470/p155/abs9: § 20 Abs 4 bis 7 (Ausbildungskostenersatz) gilt nicht; Folge: kein Ersatz nach `BDG.Aufloesung`.
* @nicht-modelliert 10008470/p155/abs10/satz1: Lehrverpflichtung in Semesterstunden; Einheit ohne eigene Folge.
* @nicht-modelliert 10008470/p156: Rechte aus der Lehrbefugnis bleiben bei Freistellung nach §§ 17 bis 19 unberührt.
* @nicht-modelliert 10008470/p157: Vorgesetztenpflichten und Einhaltung der Ordnungsvorschriften; ohne Zahl oder Frist, Meldung eines Kündigungsgrundes
  an die Dienstbehörde (§ 175 Abs 8) ohne Frist außer „unverzüglich“.
* @nicht-modelliert 10008470/p158/abs1: Maßstab für die Nebenbeschäftigung (Verbindung mit Fachbereichen berücksichtigen); Abwägung.
* @nicht-modelliert 10008470/p160/abs3: Leistungen Dritter und Mehraufwendungen sind bei der Entscheidung über die Bezüge zu berücksichtigen; Abwägung.
* @nicht-modelliert 10008470/p160a/abs5: Während des Forschungssemesters freigestellt mit Ausnahme der Forschungspflicht, Bezug und Aufwandsentschädigung bleiben; Folge: kein Entfall, nichts zu rechnen.
* @nicht-modelliert 10008470/p161/abs2/satz1: Disziplinaranwälte: rechtskundige Universitätslehrer; Bestellung.
* @nicht-modelliert 10008470/p161/abs2/satz2: Unterstellung; Organisation.
* @nicht-modelliert 10008470/p162/abs1: Inhalt des Ernennungsbescheids; das Dienstverhältnis ist von Anfang an definitiv.
* @nicht-modelliert 10008470/p165/abs1: Dienstpflichten ohne Zahl; Lehrverpflichtung nach Abs 4 in `lehrbetrauung`.
* @nicht-modelliert 10008470/p165/abs2: Örtliche und zeitliche Bindung, Erreichbarkeit; Maßstab ohne Zahl.
* @nicht-modelliert 10008470/p166/abs2: Recht zur Führung des alten Titels „ordentlicher Universitätsprofessor“ bleibt.
* @nicht-modelliert 10008470/p169/abs2: §§ 25 bis 31 (Grundausbildung) gelten doch, wenn die Person eine Verwendung anstrebt, die sie verlangt; in `nichtAnwendbarProfessor` als Eingabe.
* @nicht-modelliert 10008470/p169/abs4: Pflichten der Vorgesetzten nach §§ 81 bis 90 bleiben; ohne eigene Rechnung.
* @nicht-modelliert 10008470/p169/abs5: Lehrverpflichtung außerordentlicher Professoren wird durch Teilzeit nicht geändert; ausgesprochen, ohne Rechnung.
* @nicht-modelliert 10008470/p170/abs3/satz1: Überstellung auch für Bundeslehrer und wissenschaftliche Beamte unter weiteren Bedingungen; Anwendung von `ueberstellungDozentBeginn`.
* @nicht-modelliert 10008470/p170/abs4: Überholtes Übergangsrecht an Universitäten der Künste.
* @nicht-modelliert 10008470/p171: Inhalt des Ernennungsbescheids; das Dienstverhältnis ist von Anfang an definitiv.
* @nicht-modelliert 10008470/p172/abs1: Dienstpflichten ohne Zahl; Lehrumfang nach § 172a in `lehrbetrauung`.
* @nicht-modelliert 10008470/p172/abs2: Persönliche Erfüllung, Anwesenheit einteilen, gleitende Dienstzeit wenn es der Betrieb zulässt; Ermessen.
* @nicht-modelliert 10008470/p172/abs3: Einhaltung der Dienstzeit, örtliche Bindung, Erreichbarkeit; Maßstab ohne Zahl.
* @nicht-modelliert 10008470/p172/abs4: Befreiung als Ersatzmitglied des VfGH im angemessenen Ausmaß; Wertung.
* @nicht-modelliert 10008470/p173/abs2: §§ 25 bis 31 gelten doch, wenn eine Verwendung mit Grundausbildung angestrebt wird; Eingabe in `nichtAnwendbarDozent`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 154 bis 173 BDG (Universitätsprofessorinnen und -dozentinnen: Freistellung, Forschungssemester, Ruhestand, Lehrverpflichtung, Urlaub), VwGH 2010/12/0168 | `bdg_uebertritt_am_30_september`, `bdg_professor_kein_aufschub`, `bdg_forschungssemester_hoechstens_drei`

namespace AustrianLawLean.BDG.UniversitaetsLehrer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Ruhestand (vollendungstag monatsindex wirksamMonat)

/-- § 154: Wer ist Universitätslehrer im Sinne des BDG? @key p154/t1/satz1 @key p154/lita @key p154/litb @key p154/litc @key p154/litd -/
inductive Gruppe | professor | dozent | assistent | bundeslehrer | sonstige
  deriving DecidableEq, Repr

/-- § 154. -/
def istUniversitaetslehrer : Gruppe → Bool
  | .professor | .dozent | .assistent | .bundeslehrer => true
  | .sonstige => false

/-- § 161a: Der Unterabschnitt der Professoren gilt für alle Universitätsprofessoren. § 170 Abs 1: der Dozenten-Unterabschnitt für die Dozenten.
    @key p161a @key p170/abs1 -/
def unterabschnitt (g : Gruppe) : Option Nat :=
  match g with | .professor => some 161 | .dozent => some 170 | _ => none

/-- § 161 Abs 1: Die nebenberuflichen Mitglieder des Disziplinarsenats sind zwei Professorinnen oder Professoren (gegen Professoren) oder zwei
    sonstige Universitätslehrer (gegen die anderen). @key p161/abs1 -/
def senatBesetztRichtig (beschuldigt : Gruppe) (mitglied1 mitglied2 : Gruppe) : Bool :=
  if beschuldigt = .professor then mitglied1 = .professor && mitglied2 = .professor
  else istUniversitaetslehrer mitglied1 && istUniversitaetslehrer mitglied2 && mitglied1 != .professor && mitglied2 != .professor

example : istUniversitaetslehrer .professor = true ∧ istUniversitaetslehrer .bundeslehrer = true ∧ istUniversitaetslehrer .sonstige = false ∧
    unterabschnitt .professor = some 161 ∧ unterabschnitt .dozent = some 170 ∧ unterabschnitt .assistent = none ∧
    senatBesetztRichtig .professor .professor .professor = true ∧ senatBesetztRichtig .professor .professor .dozent = false ∧
    senatBesetztRichtig .dozent .dozent .assistent = true ∧ senatBesetztRichtig .dozent .professor .assistent = false ∧
    senatBesetztRichtig .assistent .sonstige .assistent = false := by decide

/-! ## Semesterstunden, Evaluierung, Privatunterricht, Journaldienst (§§ 155, 158, 159) -/

/-- § 155 Abs 10: Eine Semesterstunde sind so viele Unterrichtseinheiten zu 45 Minuten, wie das Semester Unterrichtswochen hat. Ergebnis in Minuten je Semesterstunde.
    @key p155/abs10/satz2 @key p155/abs10/satz3 -/
def semesterstundeMinuten (unterrichtswochen : Nat) : Nat := unterrichtswochen * 45

/-- § 155 Abs 1 Satz 2: Zumindest alle fünf Jahre ist zu evaluieren. true: die Frist ist überschritten. @key p155/abs1/satz2 -/
def evaluierungUeberfaellig (monateSeitLetzter : Nat) : Bool := decide (60 < monateSeitLetzter)

/-- § 155 Abs 5a: Ärztliche Universitätslehrer mit herabgesetzter Wochendienstzeit dürfen mit ihrer Zustimmung zu Journaldiensten über die
    maßgebende Wochendienstzeit hinaus herangezogen werden; ohne Zustimmung nicht (§ 50c Abs 3 bleibt: `.offen`). @key p155/abs5a -/
def journaldienstUeberHerabsetzung (aerztlicheVerwendung herabgesetzt zustimmung paragraf50cAbs3 : Bool) : Wertung :=
  if !(aerztlicheVerwendung && herabgesetzt) then .offen
  else if paragraf50cAbs3 then .offen
  else Wertung.ofBool zustimmung

/-- § 158 Abs 2: Entgeltlicher Privatunterricht an Studierende der Universität, deren Studienrichtung die Lehrperson mitbewertet, erweckt die Vermutung der
    Befangenheit (Nebenbeschäftigung, § 56 Abs 2). Bei außerordentlichen Studierenden sinngemäß. @key p158/abs2 -/
def privatunterrichtBefangenheit (entgeltlich studierendeDerUniversitaet mitbewertung : Bool) : Wertung :=
  if entgeltlich && studierendeDerUniversitaet && mitbewertung then .ja else .offen

/-- § 159: Jährliche nachträgliche Meldung außergerichtlicher Gutachten, für die Personal oder Sachmittel der Universität nötig waren; Inhalt mit
    Arbeitsaufwand und Inanspruchnahme. @key p159/t1/satz1 @key p159/t1/satz2 -/
def gutachtenMeldepflicht (gerichtlich personalOderSachmittel : Bool) : Bool := !gerichtlich && personalOderSachmittel

example : semesterstundeMinuten 15 = 675 ∧ evaluierungUeberfaellig 60 = false ∧ evaluierungUeberfaellig 61 = true ∧
    journaldienstUeberHerabsetzung true true true false = .ja ∧ journaldienstUeberHerabsetzung true true false false = .nein ∧
    journaldienstUeberHerabsetzung true false true false = .offen ∧ journaldienstUeberHerabsetzung false true true false = .offen ∧
    journaldienstUeberHerabsetzung true true true true = .offen ∧ privatunterrichtBefangenheit true true true = .ja ∧
    privatunterrichtBefangenheit false true true = .offen ∧ privatunterrichtBefangenheit true false true = .offen ∧
    privatunterrichtBefangenheit true true false = .offen ∧ gutachtenMeldepflicht false true = true ∧
    gutachtenMeldepflicht true true = false ∧ gutachtenMeldepflicht false false = false := by decide

/-! ## Freistellung und Forschungssemester (§§ 160, 160a) -/

/-- § 160 Abs 1 bis 3: Freistellung für Forschung oder Lehre: die Behörde „kann“. Ohne Forschungs- oder Lehrzweck nicht.
    @key p160/abs1 @key p160/abs2/satz1 -/
def freistellung160 (zweckInAufgabenBegruendet : Wertung) : Wertung := if zweckInAufgabenBegruendet = .nein then .nein else .offen

/-- § 160 Abs 2 Satz 2 und 3: Wie viele Monate der Freistellung unter Entfall der Bezüge zählen für Vorrückung und Ruhegenuss? Bis fünf Jahre; dazu
    die Zeit als vertraglich bestellte Professorin oder bestellter Professor (§ 97 Abs 1 UG), längstens auf 15 Jahre.
    @key p160/abs2/satz2 @key p160/abs2/satz3 -/
def beruecksichtigteFreistellungMonate (entfallMonate ug97Monate : Nat) : Nat := min entfallMonate (min (60 + ug97Monate) 180)

/-- § 160 Abs 4: Richterinnen und Richter am VwGH oder OGH und Mitglieder des VfGH können in beantragtem Prozentausmaß unter anteiliger Kürzung
    freigestellt werden (Ermessen). Ergebnis: Bezug in Prozent, wenn die Freistellung gewährt wird; none: keine Freistellung nach Abs 4. @key p160/abs4/satz1 @key p160/abs4/satz2 -/
def freistellungHoechstrichter (hoechstgericht antrag : Bool) (prozent : Nat) : Option Nat :=
  if hoechstgericht && antrag && prozent ≤ 100 then some (100 - prozent) else none

example : freistellung160 .nein = .nein ∧ freistellung160 .ja = .offen ∧
    beruecksichtigteFreistellungMonate 72 0 = 60 ∧ beruecksichtigteFreistellungMonate 48 0 = 48 ∧
    beruecksichtigteFreistellungMonate 72 12 = 72 ∧ beruecksichtigteFreistellungMonate 80 12 = 72 ∧
    beruecksichtigteFreistellungMonate 200 200 = 180 ∧ freistellungHoechstrichter true true 30 = some 70 ∧
    freistellungHoechstrichter false true 30 = none ∧ freistellungHoechstrichter true false 30 = none ∧
    freistellungHoechstrichter true true 101 = none := by decide

/-- § 160a Abs 1: Wahl zum Rektor oder hauptamtlichen Vizerektor: Beurlaubung unter Entfall der Bezüge; die Zeit zählt für dienstzeitabhängige
    Rechte, der Arbeitsplatz bleibt. @key p160a/abs1 -/
def rektorBeurlaubung (bundesdienstverhaeltnis gewaehlt : Bool) : Wertung := if bundesdienstverhaeltnis && gewaehlt then .ja else .offen

/-- § 160a Abs 2: Wer Mitglied eines der genannten Parlamente oder Höchstgerichte wird, dessen Funktion als nicht hauptamtlicher Vizerektor,
    Senatsvorsitzender oder studienrechtliches Organ ruht. @key p160a/abs2 -/
def funktionRuht (mandat funktion : Bool) : Bool := mandat && funktion

/-- § 160a Abs 3: akademische Funktionen und ihre Semester. Rektor und Dekan nach dem UOG (mit Stellvertretung), Vorsitzende des Senats,
    studienrechtliches Organ usw. geben ein Semester; Rektorat und Dekanat nach UOG 1993, KUOG und UG 2002 geben zwei. -/
inductive Funktion | einSemester | zweiSemester
  deriving DecidableEq, Repr

/-- § 160a Abs 3 und 4: Semester der Freistellung: Grundanspruch nur nach einer vollen Funktionsperiode; für weitere Perioden insgesamt ein
    weiteres Semester. Welche Funktion zu welcher Zeile gehört (Z 1: ein Semester, Z 2: zwei), ist Eingabe (`Funktion`).
    @key p160a/abs3 @key p160a/abs4 -/
def forschungssemester (f : Funktion) (volleFunktionsperioden : Nat) : Nat :=
  if volleFunktionsperioden = 0 then 0
  else (match f with | .einSemester => 1 | .zweiSemester => 2) + (if 2 ≤ volleFunktionsperioden then 1 else 0)

/-- § 160a Abs 6: Geltendmachung ‚bis zum dritten auf die Beendigung folgenden Studienjahr‘: sicher rechtzeitig bis zu dessen Beginn, sicher zu spät
    nach dessen Ende, dazwischen offen. `ende`: Ende der Funktion; `d`: Tag der Geltendmachung. @key p160a/abs6 -/
def forschungssemesterRechtzeitig (ende d : Datum) : Wertung :=
  let drittes := UG.Studierende.studienjahr ende + 3
  if Datum.lt d ⟨drittes, 10, 1⟩ then .ja else if Datum.le d ⟨drittes + 1, 9, 30⟩ then .offen else .nein

theorem bdg_forschungssemester_hoechstens_drei (f : Funktion) (n : Nat) : forschungssemester f n ≤ 3 := by
  have h : (if 2 ≤ n then 1 else 0) ≤ 1 := by split <;> omega
  unfold forschungssemester
  cases f <;> split <;> simp <;> omega

example : rektorBeurlaubung true true = .ja ∧ rektorBeurlaubung false true = .offen ∧ rektorBeurlaubung true false = .offen ∧
    funktionRuht true true = true ∧ funktionRuht false true = false ∧ funktionRuht true false = false ∧
    forschungssemester .einSemester 0 = 0 ∧ forschungssemester .einSemester 1 = 1 ∧ forschungssemester .zweiSemester 1 = 2 ∧
    forschungssemester .zweiSemester 2 = 3 ∧ forschungssemester .einSemester 5 = 2 ∧
    forschungssemesterRechtzeitig ⟨2027, 9, 30⟩ ⟨2029, 9, 30⟩ = .ja ∧ forschungssemesterRechtzeitig ⟨2027, 9, 30⟩ ⟨2029, 10, 1⟩ = .offen ∧
    forschungssemesterRechtzeitig ⟨2027, 9, 30⟩ ⟨2030, 9, 30⟩ = .offen ∧ forschungssemesterRechtzeitig ⟨2027, 9, 30⟩ ⟨2030, 10, 1⟩ = .nein ∧
    forschungssemesterRechtzeitig ⟨2027, 10, 1⟩ ⟨2030, 10, 1⟩ = .offen := by decide +kernel

/-! ## Ernennung (§ 162) -/

/-- § 162: Ernennungen zum Professor im öffentlich-rechtlichen Dienstverhältnis nach dem 30. September 2001 nur, wenn die Planstelle dafür
    ausgeschrieben wurde; seit 1. September 2001 werden Planstellen nur für privatrechtliche Dienstverhältnisse ausgeschrieben.
    @key p162/abs2 @key p162/abs3 -/
def ernennungOeffentlichZulaessig (wirksamkeit : Datum) (oeffentlichAusgeschrieben : Bool) : Bool :=
  Datum.le wirksamkeit ⟨2001, 9, 30⟩ || oeffentlichAusgeschrieben

example : ernennungOeffentlichZulaessig ⟨2001, 9, 30⟩ false = true ∧ ernennungOeffentlichZulaessig ⟨2001, 10, 1⟩ false = false ∧
    ernennungOeffentlichZulaessig ⟨2001, 10, 1⟩ true = true := by decide

/-! ## Übertritt und Versetzung in den Ruhestand (§§ 163, 164, 171a, 171b) -/

/-- Der letzte Tag des Studienjahres, in dem das `n`-te Lebensjahr vollendet wird. -/
def studienjahrEnde (geburt : Datum) (n : Nat) : Datum := ⟨UG.Studierende.studienjahr (vollendungstag geburt n) + 1, 9, 30⟩

/-- § 163 Abs 1, § 171a Satz 1 (und § 178a, § 191): letzter Tag im Dienststand: 30. September des Studienjahres, in dem das 65. Lebensjahr vollendet wird.
    Zum Aufschub siehe `aufschubRuhestand`. @key p163/abs1 @key p171a/t1/satz1 -/
def uebertrittstag (geburt : Datum) : Datum := studienjahrEnde geburt 65

/-- Befund: Wer am 1. Oktober 1962 geboren ist, tritt mit 30. September 2027 in den Ruhestand, wer am 2. Oktober 1962 geboren ist, erst 2028. -/
theorem bdg_uebertritt_am_30_september :
    uebertrittstag ⟨1962, 10, 1⟩ = ⟨2027, 9, 30⟩ ∧ uebertrittstag ⟨1962, 10, 2⟩ = ⟨2028, 9, 30⟩ ∧
    uebertrittstag ⟨1962, 5, 15⟩ = ⟨2027, 9, 30⟩ := by decide +kernel

/-- Kann der Übertritt aufgeschoben werden? § 171a Satz 2, § 178a Satz 2 und § 191 Satz 2 wenden § 13 Abs 2 mit dem Studienjahr statt des Jahres an
    (je Entscheidung höchstens ein Studienjahr, insgesamt höchstens fünf, Ermessen: `.offen`; `BDG.Ruhestand.aufschubZulaessig`). Für Professoren
    gilt § 13 nicht (§ 169 Abs 1 Z 2), und § 163 verweist nicht darauf; für sie gibt es nur die Emeritierung. @key p171a/t1/satz2 -/
def aufschubRuhestand : Gruppe → Wertung
  | .professor => .nein
  | _ => .offen

example : aufschubRuhestand .professor = .nein ∧ aufschubRuhestand .dozent = .offen ∧ aufschubRuhestand .bundeslehrer = .offen := by decide

/-- Die Gruppen, die sich ab 65 durch Erklärung in den Ruhestand versetzen lassen (§ 164, § 171b, § 178b, § 191a). -/
inductive Erklaerende | professor | dozent | assistent | lehrer
  deriving DecidableEq, Repr

inductive Erklaerung
  | wirksam (monatsindex : Nat)
  | alterNochNichtErreicht
  | erklaerungZuFrueh
  | verwendungZuKurz
  deriving DecidableEq, Repr

/-- §§ 164, 171b (und 178b, 191a): Versetzung durch schriftliche Erklärung frühestens mit Ablauf des Monats, in dem das 65. Lebensjahr vollendet
    wird; §§ 15b Abs 4 bis 6 sinngemäß. Bei Professoren dazu mindestens 18 Jahre (216 Monate) tatsächliche Verwendung im Bundesdienst (§ 164 Satz 3).
    `abgabe` und gewuenscht sind Monatsindizes (`BDG.Ruhestand.monatsindex`).
    @key p164/t1/satz1 @key p164/t1/satz2 @key p164/t1/satz3 @key p171b/t1/satz1 @key p171b/t1/satz2 -/
def erklaerung65 (g : Erklaerende) (geburt : Datum) (abgabe : Nat) (gewuenscht : Option Nat) (verwendungMonate : Nat) : Erklaerung :=
  let w := wirksamMonat abgabe gewuenscht true
  if 12 < w - abgabe then .erklaerungZuFrueh
  else if w < monatsindex (vollendungstag geburt 65) then .alterNochNichtErreicht
  else if g = .professor ∧ verwendungMonate < 216 then .verwendungZuKurz
  else .wirksam w

example : erklaerung65 .professor ⟨1962, 5, 15⟩ (monatsindex ⟨2027, 2, 1⟩) none 216 = .wirksam (monatsindex ⟨2027, 5, 1⟩) ∧
    erklaerung65 .professor ⟨1962, 5, 15⟩ (monatsindex ⟨2027, 2, 1⟩) none 215 = .verwendungZuKurz ∧
    erklaerung65 .dozent ⟨1962, 5, 15⟩ (monatsindex ⟨2027, 2, 1⟩) none 0 = .wirksam (monatsindex ⟨2027, 5, 1⟩) ∧
    erklaerung65 .assistent ⟨1962, 5, 15⟩ (monatsindex ⟨2027, 1, 1⟩) none 0 = .alterNochNichtErreicht ∧
    erklaerung65 .lehrer ⟨1962, 5, 15⟩ (monatsindex ⟨2026, 5, 1⟩) (some (monatsindex ⟨2027, 6, 1⟩)) 0 = .erklaerungZuFrueh := by decide +kernel

/-- § 163 Abs 2 bis 4: Emeritierung an Stelle des Übertritts: mit Zustimmung, Verfügung spätestens in dem Studienjahr, in dem das 64. Lebensjahr
    vollendet wird, und nur, wenn der Senat Bedarf und besonderes Interesse bestätigt. Die Verfügung selbst ist Ermessen.
    @key p163/abs2 @key p163/abs3 @key p163/abs4 -/
def emeritierungVerfuegbar (geburt verfuegung : Datum) (zustimmung senatBestaetigt : Bool) : Bool :=
  zustimmung && senatBestaetigt && Datum.le verfuegung (studienjahrEnde geburt 64)

/-- § 163 Abs 5: Die Emeritierung erfolgt mit Ablauf des Studienjahres, in dem das 66., 67. oder 68. Lebensjahr vollendet wird, je nach der
    Zustimmungserklärung. @key p163/abs5 -/
def emeritierungstag (geburt : Datum) (alter : Nat) : Option Datum :=
  if alter = 66 ∨ alter = 67 ∨ alter = 68 then some (studienjahrEnde geburt alter) else none

/-- § 163 Abs 6: Der emeritierte Professor ist kein Beamter des Dienststandes; anzuwenden bleiben § 20 Abs 2, § 46, § 53 Abs 2 Z 1 bis 4, § 80 Abs 9
    und die §§ 133 bis 135. true: Paragraf `n` gilt weiter,
    bei den §§ 20, 53 und 80 nur in den genannten Absätzen und Ziffern. @key p163/abs6 -/
def giltFuerEmeritus (n : Nat) : Bool :=
  n == 20 || n == 46 || n == 53 || n == 80 || (133 ≤ n && n ≤ 135)

example : emeritierungVerfuegbar ⟨1963, 5, 15⟩ ⟨2027, 9, 30⟩ true true = true ∧
    emeritierungVerfuegbar ⟨1963, 5, 15⟩ ⟨2027, 10, 1⟩ true true = false ∧
    emeritierungVerfuegbar ⟨1963, 5, 15⟩ ⟨2027, 9, 30⟩ false true = false ∧
    emeritierungVerfuegbar ⟨1963, 5, 15⟩ ⟨2027, 9, 30⟩ true false = false ∧
    emeritierungstag ⟨1962, 5, 15⟩ 66 = some ⟨2028, 9, 30⟩ ∧ emeritierungstag ⟨1962, 5, 15⟩ 68 = some ⟨2030, 9, 30⟩ ∧
    emeritierungstag ⟨1962, 5, 15⟩ 65 = none ∧ emeritierungstag ⟨1962, 5, 15⟩ 69 = none ∧
    giltFuerEmeritus 20 = true ∧ giltFuerEmeritus 46 = true ∧ giltFuerEmeritus 53 = true ∧ giltFuerEmeritus 80 = true ∧
    giltFuerEmeritus 134 = true ∧ giltFuerEmeritus 136 = false ∧ giltFuerEmeritus 43 = false := by decide +kernel

/-! ## Lehrverpflichtung, Urlaub, Titel (§§ 165, 166, 167, 172a, 172b, 172c) -/

/-- Fachrichtung: wissenschaftlich oder künstlerisch. -/
inductive Fach | wissenschaftlich | kuenstlerisch
  deriving DecidableEq, Repr

/-- § 165 Abs 4 Satz 1: Professoren mindestens sechs Semesterstunden (wissenschaftlich) oder zwölf (künstlerisch). § 172a Abs 2 und 3: Dozenten
    mindestens vier (höchstens acht) oder zwölf (höchstens 22). -/
def lehrBereich (professor : Bool) (f : Fach) : Nat × Option Nat :=
  if professor then ((if f = .wissenschaftlich then 6 else 12), none)
  else if f = .wissenschaftlich then (4, some 8) else (12, some 22)

/-- § 165 Abs 4 und § 172a: Ist der Lehrauftrag (Semesterstunden) zulässig? Unter der Untergrenze nur in besonders begründeten Fällen vorübergehend
    (bei Künstlern: § 165 Abs 4 Satz 2 gilt allgemein für Professoren, § 172a Abs 2 Satz 2 nur für wissenschaftliche Dozenten). Über der Obergrenze
    (Dozenten) nicht; bei Professoren ist die Obergrenze nach §§ 51, 51a GehG hier nicht gerechnet (`.offen`).
    @key p165/abs4/satz1 @key p165/abs4/satz2 @key p165/abs4/satz3 @key p172a/abs1 @key p172a/abs2 @key p172a/abs3 -/
def lehrbetrauung (professor : Bool) (f : Fach) (stunden : Nat) (besondersBegruendet voruebergehend : Bool) : Wertung :=
  let (u, o) := lehrBereich professor f
  if stunden < u then
    if besondersBegruendet && voruebergehend && (professor || f = .wissenschaftlich) then .ja else .nein
  else match o with
    | some h => if h < stunden then .nein else .ja
    | none => .offen

example : lehrbetrauung true .wissenschaftlich 5 false false = .nein ∧ lehrbetrauung true .wissenschaftlich 6 false false = .offen ∧
    lehrbetrauung true .kuenstlerisch 11 false false = .nein ∧ lehrbetrauung true .kuenstlerisch 12 false false = .offen ∧
    lehrbetrauung true .kuenstlerisch 11 true true = .ja ∧ lehrbetrauung true .wissenschaftlich 5 true false = .nein ∧
    lehrbetrauung true .wissenschaftlich 5 false true = .nein ∧
    lehrbetrauung false .wissenschaftlich 3 false false = .nein ∧ lehrbetrauung false .wissenschaftlich 3 true true = .ja ∧
    lehrbetrauung false .wissenschaftlich 4 false false = .ja ∧ lehrbetrauung false .wissenschaftlich 8 false false = .ja ∧
    lehrbetrauung false .wissenschaftlich 9 true true = .nein ∧ lehrbetrauung false .kuenstlerisch 11 true true = .nein ∧
    lehrbetrauung false .kuenstlerisch 22 false false = .ja ∧ lehrbetrauung false .kuenstlerisch 23 false false = .nein := by decide

/-- § 165 Abs 3: Durch die persönliche Erfüllung der Dienstpflichten gilt die regelmäßige Wochendienstzeit der Professoren als erbracht. @key p165/abs3 -/
def wochendienstzeitErbracht (professor persoenlichErfuellt : Bool) : Wertung :=
  if professor && persoenlichErfuellt then .ja else .offen

/-- § 167 Abs 1 und § 172c Abs 1: 240 Stunden Erholungsurlaub je Kalenderjahr (unabhängig vom Alter), Verbrauch nur tageweise, ein Tag acht Stunden.
    § 65 Abs 1 (200 Stunden) gilt nicht (§ 169 Abs 1 Z 9, § 173 Abs 1 Z 8). @key p167/abs1 @key p172c/abs1 -/
def urlaubStunden (professorOderDozent : Bool) : Option Nat := if professorOderDozent then some 240 else none

/-- § 167 Abs 2 und § 172c Abs 2: Der Urlaub ist nicht auf die lehrveranstaltungsfreie Zeit beschränkt, aber unter Berücksichtigung der dienstlichen
    Interessen festzulegen. @key p167/abs2 @key p172c/abs2 -/
def urlaubInLehrzeit (dienstlicheInteressenEntgegen : Wertung) : Wertung := if dienstlicheInteressenEntgegen = .nein then .ja else .offen

/-- § 166 Abs 1 und 3, § 172b: Amtstitel. Emeritierte dürfen „Emeritierter“ voranstellen. @key p166/abs1 @key p166/abs3 @key p172b -/
def amtstitel (professor emeritiert : Bool) : String :=
  if professor then (if emeritiert then "Emeritierter Universitätsprofessor" else "Universitätsprofessor")
  else "Außerordentlicher Universitätsprofessor"

example : wochendienstzeitErbracht true true = .ja ∧ wochendienstzeitErbracht true false = .offen ∧ wochendienstzeitErbracht false true = .offen ∧
    urlaubStunden true = some 240 ∧ urlaubStunden false = none ∧ urlaubInLehrzeit .nein = .ja ∧ urlaubInLehrzeit .ja = .offen ∧
    amtstitel true false = "Universitätsprofessor" ∧ amtstitel true true = "Emeritierter Universitätsprofessor" ∧
    amtstitel false false = "Außerordentlicher Universitätsprofessor" := by decide

/-! ## Nicht anwendbare Bestimmungen und Versetzung (§§ 169, 173) -/

/-- Wie weit eine Bestimmung nach §§ 169, 173, 187, 200 oder 200l ausgenommen ist: `ganz`, nur `teilweise` (einzelne Absätze, Ziffern oder Sätze)
    oder gar nicht (`keine`). -/
inductive Ausnahme | ganz | teilweise | keine
  deriving DecidableEq, Repr

/-- § 169 Abs 1 und 2: Welche Paragrafen gelten für den Universitätsprofessor nicht? `n` ist die Paragrafennummer; `dienstzeitZusatz` steht für die
    Buchstabenparagrafen 47a und 48a bis 48e (`n` = 47 oder 48), andere Buchstabenparagrafen sind nicht erfasst. Teilweise ausgenommen sind § 4 (nur
    Abs 1 Z 1), § 48, § 65 und § 66. § 47 (Befangenheit) gilt. Die §§ 25 bis 31 gelten doch, wenn eine Verwendung mit Grundausbildung angestrebt wird.
    @key p169/abs1 @key p169/abs2 -/
def nichtAnwendbarProfessor (n : Nat) (dienstzeitZusatz grundausbildungAngestrebt : Bool) : Ausnahme :=
  if dienstzeitZusatz then (if n = 47 ∨ n = 48 then .ganz else .keine)
  else if n = 4 ∨ n = 48 ∨ n = 65 ∨ n = 66 then .teilweise
  else if (10 ≤ n ∧ n ≤ 13) ∨ n = 22 ∨ (25 ≤ n ∧ n ≤ 31 ∧ grundausbildungAngestrebt = false) ∨ n = 40 ∨ n = 41 ∨ n = 57 ∨ n = 58 ∨ n = 67 ∨
      (81 ≤ n ∧ n ≤ 90) then .ganz
  else .keine

/-- Befund: Für Professoren ist § 13 ausgenommen und damit auch der Aufschub des Ruhestands; für Dozenten gilt § 13. -/
theorem bdg_professor_kein_aufschub :
    nichtAnwendbarProfessor 13 false false = .ganz ∧ aufschubRuhestand .professor = .nein ∧ aufschubRuhestand .dozent = .offen := by decide

/-- § 173 Abs 1 und 2: dasselbe für den Dozenten: teilweise § 12 (Abs 2), § 48, § 65 und § 66; ganz ohne § 4 und die §§ 10 bis 13.
    @key p173/abs1 @key p173/abs2 -/
def nichtAnwendbarDozent (n : Nat) (dienstzeitZusatz grundausbildungAngestrebt : Bool) : Ausnahme :=
  if dienstzeitZusatz then (if n = 47 ∨ n = 48 then .ganz else .keine)
  else if n = 12 ∨ n = 48 ∨ n = 65 ∨ n = 66 then .teilweise
  else if n = 22 ∨ (25 ≤ n ∧ n ≤ 31 ∧ grundausbildungAngestrebt = false) ∨ n = 40 ∨ n = 41 ∨ n = 57 ∨ n = 58 ∨ n = 67 ∨ (81 ≤ n ∧ n ≤ 90) then .ganz
  else .keine

/-- Die Nummern bis 95, die in der angegebenen Weise ausgenommen sind (für die Beispiele). -/
def ausgenommen (a : Ausnahme) (f : Nat → Ausnahme) : List Nat := (List.range 96).filter (fun n => decide (f n = a))

example : ausgenommen .ganz (nichtAnwendbarProfessor · false false) =
      [10, 11, 12, 13, 22, 25, 26, 27, 28, 29, 30, 31, 40, 41, 57, 58, 67, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90] ∧
    ausgenommen .teilweise (nichtAnwendbarProfessor · false false) = [4, 48, 65, 66] ∧
    ausgenommen .ganz (nichtAnwendbarProfessor · false true) = [10, 11, 12, 13, 22, 40, 41, 57, 58, 67, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90] ∧
    ausgenommen .ganz (nichtAnwendbarProfessor · true false) = [47, 48] ∧
    ausgenommen .ganz (nichtAnwendbarDozent · false false) =
      [22, 25, 26, 27, 28, 29, 30, 31, 40, 41, 57, 58, 67, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90] ∧
    ausgenommen .teilweise (nichtAnwendbarDozent · false false) = [12, 48, 65, 66] ∧
    ausgenommen .ganz (nichtAnwendbarDozent · false true) = [22, 40, 41, 57, 58, 67, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90] ∧
    ausgenommen .ganz (nichtAnwendbarDozent · true false) = [47, 48] := by decide +kernel

/-- § 169 Abs 3 und § 173 Abs 3: Versetzung oder Dienstzuteilung nur mit Zustimmung; keine Zustimmung in den Fällen des § 38 Abs 3 Z 5 und beim
    Wegfall des Faches (Professoren) oder wesentlichen Bedarfsänderungen (Dozenten). @key p169/abs3 @key p173/abs3 -/
def versetzungZulaessig (zustimmung paragraf38Abs3Z5 fachOderBedarfEntfallen : Bool) : Bool :=
  zustimmung || paragraf38Abs3Z5 || fachOderBedarfEntfallen

example : versetzungZulaessig false false false = false ∧
    versetzungZulaessig true false false = true ∧
    versetzungZulaessig false true false = true ∧
    versetzungZulaessig false false true = true := by decide

/-! ## Überstellung zum Dozenten (§ 170) -/

/-- § 170 Abs 2: Wer als Assistent die Lehrbefugnis als Dozent erwirbt und sie braucht, wird auf Ansuchen mit Beginn des folgenden Semesters überstellt.
    Die Semester beginnen am 1. Oktober und am 1. März (§ 52 Abs 1 UG). none ohne Ansuchen oder ohne passende Lehrbefugnis.
    @key p170/abs2 -/
def ueberstellungDozentBeginn (verleihung : Datum) (ansuchen befugnisPasst : Bool) : Option Datum :=
  if !(ansuchen && befugnisPasst) then none
  else if verleihung.monat < 3 then some ⟨verleihung.jahr, 3, 1⟩
  else if verleihung.monat < 10 then some ⟨verleihung.jahr, 10, 1⟩
  else some ⟨verleihung.jahr + 1, 3, 1⟩

/-- § 170 Abs 3 Satz 2: Bei übergeleiteten Beamten, die nach Erreichen der Zielstufe überstellt werden, verbessert sich das Besoldungsdienstalter um zwei
    Jahre (24 Monate). @key p170/abs3/satz2 -/
def bdaNachUeberstellung (bdaMonate : Nat) (uebergeleitet zielstufeErreicht : Bool) : Nat :=
  if uebergeleitet && zielstufeErreicht then bdaMonate + 24 else bdaMonate

example : ueberstellungDozentBeginn ⟨2027, 2, 28⟩ true true = some ⟨2027, 3, 1⟩ ∧ ueberstellungDozentBeginn ⟨2027, 3, 1⟩ true true = some ⟨2027, 10, 1⟩ ∧
    ueberstellungDozentBeginn ⟨2027, 9, 30⟩ true true = some ⟨2027, 10, 1⟩ ∧ ueberstellungDozentBeginn ⟨2027, 10, 1⟩ true true = some ⟨2028, 3, 1⟩ ∧
    ueberstellungDozentBeginn ⟨2027, 5, 1⟩ false true = none ∧ ueberstellungDozentBeginn ⟨2027, 5, 1⟩ true false = none ∧
    bdaNachUeberstellung 100 true true = 124 ∧ bdaNachUeberstellung 100 false true = 100 ∧ bdaNachUeberstellung 100 true false = 100 := by decide

example : freistellungHoechstrichter true true 100 = some 0 ∧ freistellungHoechstrichter true true 101 = none ∧
    emeritierungstag ⟨1962, 5, 15⟩ 66 = some ⟨2028, 9, 30⟩ ∧ emeritierungstag ⟨1962, 5, 15⟩ 67 = some ⟨2029, 9, 30⟩ ∧
    emeritierungstag ⟨1962, 5, 15⟩ 68 = some ⟨2030, 9, 30⟩ ∧ emeritierungstag ⟨1962, 5, 15⟩ 65 = none ∧ emeritierungstag ⟨1962, 5, 15⟩ 69 = none ∧
    (List.range 140).filter giltFuerEmeritus = [20, 46, 53, 80, 133, 134, 135] ∧
    erklaerung65 .dozent ⟨1962, 5, 15⟩ (monatsindex ⟨2026, 5, 1⟩) (some (monatsindex ⟨2027, 5, 1⟩)) 0 = .wirksam (monatsindex ⟨2027, 5, 1⟩) ∧
    erklaerung65 .dozent ⟨1962, 5, 15⟩ (monatsindex ⟨2026, 5, 1⟩) (some (monatsindex ⟨2027, 6, 1⟩)) 0 = .erklaerungZuFrueh ∧
    lehrBereich false .kuenstlerisch = (12, some 22) := by decide +kernel

end AustrianLawLean.BDG.UniversitaetsLehrer
