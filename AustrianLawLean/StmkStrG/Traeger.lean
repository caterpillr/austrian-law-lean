import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: wer Straßen erklärt, verwaltet und bezahlt (§§ 8, 10 bis 12, 14 Abs 2, 35, 37 bis 39, 43, 45, 46 und 57)

Fassung: RIS, Landesrecht Steiermark, Stichtag 29. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068.
Geltende Dokumente: § 8 `LST40028093` und § 37 `LST40028094` (seit 17. 7. 2021), § 45 `LST40020476` (seit 26. 11. 2016),
§ 57 `LST40015419` (seit 1. 1. 2014), sonst seit 5. 7. 2008: § 10 `LST40000916`, § 11 `LST40000917`, § 12 `LST40000918`,
§ 14 `LST40000920`, § 35 `LST40000942`, § 38 `LST40000945`, § 39 `LST40000946`, § 43 `LST40000949`, § 46 `LST40000951`.

Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 8 Abs 1:** „Die Einreihung (Erklärung) und Neuanlage, sowie die Auflassung einer Straße als Landesstraße (§ 7 Abs. 1 Z 1) beschließt der Landtag über Antrag der Landesregierung. Die Einreihung (Erklärung) und Neuanlage sowie die Auflassung einer Zufahrtstraße, einer Eisenbahn-Zufahrtstraße oder einer Konkurrenzstraße (§ 7 Abs. 1 Z 2, 2a und 3) beschließt die Landesregierung.“
* **§ 8 Abs 3:** „Die Einreihung, Neuanlage, Verlegung, den Umbau, die Verbreiterung und wesentliche Verbesserung sowie die Aufassung einer Gemeindestraße (§ 7 Abs. 1 Z 4) sowie eines öffentlichen Interessentenweges (§ 7 Abs. 1 Z 5) erfolgt durch Verordnung der Gemeinde.“
* **§ 8 Abs 4 Satz 1:** „Landesstraßen, Zufahrtstraßen, Eisenbahn-Zufahrt- und Konkurrenzstraßen oder Teile dieser Straßen sind, wenn sie als solche entbehrlich geworden sind, aufzulassen.“
* **§ 8 Abs 5:** „Durch die Auflassung von Gemeindestraßen darf das Recht der Anlieger auf Wahrung des Zuganges nicht beeinträchtigt werden.“
* **§ 10 Satz 1:** „Brücken und andere Straßenbauwerke sind als Teile jener öffentlichen Straßen anzusehen, in derem Zuge sie liegen, wenn nicht ein anderes Eigentumsverhältnis nachgewiesen ist.“
* **§ 12:** „Die Verwaltung der Gemeindestraßen und öffentlichen Interessentenwege obliegt den Gemeinden.“
* **§ 14 Abs 2:** „Vor Durchführung größerer Neuanlagen, Verlegungen oder Umbauten einer Straße oder vor dem Neubau oder der Wiederherstellung einer Straßenbrücke von mindestens 6 m Lichtweite ist zur Wahrnehmung der Interessen der Landesverteidigung das Einvernehmen mit der zuständigen Militärbehörde zu pflegen. Den Militärbehörden steht insbesondere das Recht zu, den Einbau beständiger Sicherungsanlagen zu verlangen.“
* **§ 35 Satz 2:** „Rückständige Konkurrenzbeiträge können nach erfolgloser Mahnung seitens der Landesregierung im Verwaltungswege eingebracht werden.“
* **§ 37:** „Auf Zufahrtstraßen gemäß § 7 Abs. 1 Z 2a sind die Bestimmungen über Eisenbahn-Zufahrtstraßen sinngemäß anzuwenden, wobei hinsichtlich der Kostentragung und Erhaltung abweichend von § 33 Abs. 2 und § 36 eine vertragliche Vereinbarung zu treffen ist.“
* **§ 38 Abs 2:** „Den Ausbaukosten werden auch die Projektierungs- und Reisekosten sowie die Kosten des erforderlichen Personals und die bis zur Bauabnahme anfallenden Kosten der Erhaltung bereits fertiggestellter Teilstrecken zugeschlagen. Die ständigen Bezüge der mit den einschlägigen Arbeiten betrauten Staatsbediensteten fallen jedoch der Konkurrenz nicht zur Last.“
* **§ 39 Abs 1 Satz 1 und 2:** „Die Gemeinden haben innerhalb ihres Gebietes für die Herstellung und Erhaltung der Gemeindestraßen zu sorgen. Die Herstellung der Begleitstraßen obliegt der Landesstraßenverwaltung.“
* **§ 39 Abs 2 Satz 2:** „In Streitfällen über solche Verpflichtungen oder wenn der Verpflichtete seiner Verbindlichkeit nicht nachkommt, obliegt bis zu deren Austragung die weitere Erhaltung der Straße der Gemeinde, vorbehaltlich der Ersatzansprüche für die Aufwendungen.“
* **§ 43 Abs 2:** „Solche Verpflichtungen sind auf Antrag eines Beteiligten neu zu regeln oder ganz aufzuheben, wenn sich die Verkehrsverhältnisse wesentlich geändert haben.“
* **§ 45 Abs 1:** „Die Kosten der Herstellung und Erhaltung öffentlicher Interessentenwege fallen den Liegenschaftseigentümern oder sonstigen Verkehrsinteressenten zur Last. Die Gemeinde ist jedoch verpflichtet, nach Maßgabe ihres Interesses an dem Bestand einer solchen Straße Beiträge zu leisten.“
* **§ 46:** „Die Eigenschaft eines öffentlichen Interessentenweges kann einer Straße von der Gemeinde durch Verordnug aberkannt werden, sobald infolge geänderter Verhältnisse ein Bedürfnis nach Weitererhaltung einer öffentlichen Straße nicht mehr besteht.“
* **§ 57 Abs 2:** „Rückständige Geldbeträge und Kostenersätze sind auf Grund der hierüber ergangenen vollstreckbaren Entscheidungen nach dem Verwaltungsvollstreckungsgesetz einzubringen.“

Keine Rechtsauskunft. Siehe README.

Annahme aller Funktionen: Die Straße ist keine Bundesstraße (§ 1 Abs 1 nimmt Bundesstraßen aus).

## Geltungsbeginn

Die Funktionen mit `…Am` nehmen den Stichtag und sagen `none` vor der modellierten Fassung der jeweiligen Bestimmung (§ 8 und § 37:
17. 7. 2021, § 45: 26. 11. 2016). Die übrigen Funktionen geben den Inhalt der geltenden Fassung wieder. Die früheren Fassungen sind
nicht gelesen. Die Bestimmungen haben keine Fristen; die COVID-Fristenunterbrechung 2020 berührt sie nicht.

## Lesarten

* **§ 11 und Zufahrtstraßen:** § 11 nennt die Zufahrtstraßen (§ 7 Abs 1 Z 2a) nicht. § 37 wendet die ‚Bestimmungen über
  Eisenbahn-Zufahrtstraßen‘ sinngemäß an und weicht nur bei Kostentragung und Erhaltung ab; das Modell folgt dem und gibt die Verwaltung
  der Landes-Straßenverwaltung. Gegenlesart: § 37 steht im Zusammenhang der Kosten und meint § 11 nicht; dann wäre nichts geregelt.
* **§ 39 Abs 2 Satz 3:** Verwiesen wird auf die Behörde des § 23 Abs 3. Dessen Vorbehalt für Verpflichtungen aus privatem Rechtstitel, die
  vor die ordentlichen Gerichte gehören, wird mit übernommen.
* **§ 8 Abs 4 und 5:** ‚sind aufzulassen‘ ist eine Pflicht, sobald die Straße entbehrlich ist. Abs 5 ist eine Schranke: Beeinträchtigt die
  Auflassung den Zugang der Anlieger, ist sie unzulässig; sonst sagt das Gesetz nicht, dass sie zulässig ist.
* **§ 43 Abs 2:** ‚sind … neu zu regeln oder ganz aufzuheben‘ ist eine Pflicht bei Antrag und wesentlicher Änderung; welche der beiden
  Möglichkeiten, sagt das Gesetz nicht.
* **§ 46:** ‚kann‘ gibt der Gemeinde Ermessen; ohne weggefallenes Bedürfnis nein, sonst offen.

* **§ 14 Abs 2:** Fehlt eine der beiden Voraussetzungen, sagt der Text nichts über ein Einvernehmen; das Ergebnis ist dann `offen`,
  nicht `nein`. Ob ein Vorhaben ‚größer‘ ist, ist eine Wertung. Gemessen wird die Lichtweite in Zentimetern.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 29. 12. 2026: § 8 26 Treffer, § 45 36 Treffer (je die 20 neuesten gelesen). Für die übrigen
Bestimmungen nicht abgefragt. OGH, VfGH und LVwG nicht abgefragt.
* **VwGH 10. 10. 1991, 87/17/0185** (`ECLI:AT:VWGH:1991:1987170185.X05`): Alle öffentlichen Straßen, auf die das Gesetz anzuwenden ist,
  müssen zu einer der Gattungen des § 7 gehören; § 8 ist eine vor allem als Zuständigkeitsvorschrift aufzufassende Regelung.
* **VwGH 18. 6. 2003, 2001/06/0097** (`ECLI:AT:VWGH:2003:2001060097.X07`): Eine nicht näher begründete bloße Kostenschätzung kann nicht
  Grundlage eines Leistungsbescheides nach § 45 Abs 1 sein.

## Befunde

* **Der Landtag beschließt nur bei Landesstraßen und nur über Einreihung, Neuanlage und Auflassung (`landtag_gdw`).**

## Nicht modelliert

* @nicht-modelliert 20000068/p14@LST40000920/abs1: Ausbaugrundsätze der Straßen (Ordnungsvorschrift ohne Rechtsfolge)
* @nicht-modelliert 20000068/p14@LST40000920/abs3: Bedachtnahme auf Landschafts-, Orts- und Denkmalschutz und Einvernehmen mit den Fachstellen (ohne Maßstab)
* @nicht-modelliert 20000068/p8@LST40028093/abs4/satz2: Zuführung zu anderen Zwecken oder Überlassung an Gemeinden im Verhandlungsweg (‚können‘)
* @nicht-modelliert 20000068/p10@LST40000916/t1/satz2-3: Erklärung als selbständiges Straßenbauwerk oder Konkurrenzobjekt (‚können‘)
* @nicht-modelliert 20000068/p35@LST40000942/t1/satz1: Vorschreibung von Vorschüssen und Anteilen (‚kann‘, Höhe nach Kostenvoranschlag)
* @nicht-modelliert 20000068/p38@LST40000945/abs1: Festsetzung von Ausmaß und Umfang im Einvernehmen, ohne Maßstab
* @nicht-modelliert 20000068/p39@LST40000946/abs1/satz3: vertragliche Beitragsleistung Dritter (‚kann vereinbart werden‘)
* @nicht-modelliert 20000068/p39@LST40000946/abs2/satz1: Vorbehalt anderweitiger Verpflichtungen und Vereinbarungen
* @nicht-modelliert 20000068/p10@LST40000916/t1/satz4: Novellenvermerk des RIS, kein Normtext
* @nicht-modelliert 20000068/p35@LST40000942/t1/satz3: Novellenvermerk des RIS, kein Normtext
* @nicht-modelliert 20000068/p39@LST40000946/abs2/satz4: Novellenvermerk des RIS, kein Normtext
* @nicht-modelliert 20000068/p43@LST40000949/abs1: Aufrechterhaltung bestehender Übung und Vereinbarungen
* @nicht-modelliert 20000068/p45@LST40020476/abs5: Eintreibung rückständiger Genossenschaftsbeiträge nach dem VVG (wie § 57 Abs 2)
* @nicht-modelliert 20000068/p45@LST40020476/abs6: entfallen
-/

-- Modultabelle: §§ 8, 10 bis 12, 14 Abs 2, 35, 37 bis 39, 43, 45, 46, 57 Stmk. Landes-Straßenverwaltungsgesetz 1964 (Erklärung, Verwaltung, Kosten und Pflichten je Straßengattung) | `landtag_gdw`, `militaer_lichtweite_grenze`

namespace AustrianLawLean.StmkStrG.Traeger

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Straßengattungen des § 7 Abs 1 (Z 4 lit b Begleitstraßen eigens). -/
inductive Gattung where
  | landesstrasse | eisenbahnZufahrt | zufahrt | konkurrenz | gemeindestrasse | begleitstrasse | interessentenweg
  deriving DecidableEq, Repr

/-- Die in § 8 genannten Maßnahmen. -/
inductive Massnahme where
  | einreihung | neuanlage | auflassung | verlegung | umbau | verbreiterung | wesentlicheVerbesserung
  deriving DecidableEq, Repr

/-- Wer beschließt. -/
inductive Organ where
  | landtagAufAntragDerLandesregierung | landesregierung | gemeindeDurchVerordnung
  deriving DecidableEq, Repr

/-! ## § 8: Erklärung, Änderung und Auflassung -/

/-- Seit diesem Tag gilt die modellierte Fassung von § 8 und § 37. -/
def giltAb2021 : Datum := ⟨2021, 7, 17⟩

/-! ## § 14 Abs 2: Landesverteidigung -/

/-- **§ 14 Abs 2 Satz 1**: Muss vor dem Vorhaben das Einvernehmen mit der zuständigen Militärbehörde gepflegt werden? `ja` bei
    größeren Neuanlagen, Verlegungen oder Umbauten einer Straße und beim Neubau oder der Wiederherstellung einer Straßenbrücke mit
    mindestens 600 cm Lichtweite; sonst `offen`.
    @key 20000068/p14@LST40000920/abs2/satz1 -/
def militaerEinvernehmen (groesseresStrassenvorhaben : Wertung) (brueckeNeubauOderWiederherstellung : Bool) (lichtweiteCm : Nat) :
    Wertung :=
  if brueckeNeubauOderWiederherstellung && decide (600 ≤ lichtweiteCm) then ja
  else match groesseresStrassenvorhaben with
    | .ja => ja
    | _ => offen

/-- **§ 14 Abs 2 Satz 2**: Haben die Militärbehörden das Recht, den Einbau beständiger Sicherungsanlagen zu verlangen? Ausgewiesen:
    gibt nur den Satz wieder.
    @key 20000068/p14@LST40000920/abs2/satz2 -/
def militaerDarfSicherungsanlagenVerlangen : Bool := true

/-- Brücken: ab 600 cm Lichtweite ja, darunter allein nicht entschieden. -/
theorem militaer_lichtweite_grenze :
    militaerEinvernehmen nein true 600 = ja ∧ militaerEinvernehmen nein true 599 = offen ∧
      militaerEinvernehmen nein false 600 = offen ∧ militaerEinvernehmen ja false 0 = ja ∧
      militaerEinvernehmen offen true 599 = offen := by decide

example : militaerDarfSicherungsanlagenVerlangen = true := by decide

/-- **§ 8 Abs 1 bis 3**: welches Organ über die Maßnahme beschließt.
    @key 20000068/p8@LST40028093/abs1
    @key 20000068/p8@LST40028093/abs2
    @key 20000068/p8@LST40028093/abs3 -/
def beschliesst : Gattung → Massnahme → Organ
  | .gemeindestrasse, _ | .begleitstrasse, _ | .interessentenweg, _ => .gemeindeDurchVerordnung
  | .landesstrasse, .einreihung | .landesstrasse, .neuanlage | .landesstrasse, .auflassung =>
      .landtagAufAntragDerLandesregierung
  | _, _ => .landesregierung

/-- `beschliesst` zum Stichtag; `none` vor dem 17. 7. 2021. -/
def beschliesstAm (tag : Datum) (g : Gattung) (m : Massnahme) : Option Organ :=
  if Datum.lt tag giltAb2021 then none else some (beschliesst g m)

/-- Der Landtag beschließt genau bei Einreihung, Neuanlage oder Auflassung einer Landesstraße. -/
theorem landtag_gdw (g : Gattung) (m : Massnahme) :
    beschliesst g m = .landtagAufAntragDerLandesregierung ↔
      g = .landesstrasse ∧ (m = .einreihung ∨ m = .neuanlage ∨ m = .auflassung) := by
  cases g <;> cases m <;> simp [beschliesst]

/-- **§ 8 Abs 4 Satz 1**: Ist die Straße aufzulassen? Für Landes-, Zufahrt-, Eisenbahn-Zufahrt- und Konkurrenzstraßen, sobald sie als solche
    entbehrlich geworden ist; für die anderen Gattungen sagt Abs 4 nichts (`none`).
    @key 20000068/p8@LST40028093/abs4/satz1 -/
def aufzulassen (g : Gattung) (entbehrlich : Wertung) : Option Wertung :=
  match g with
  | .landesstrasse | .zufahrt | .eisenbahnZufahrt | .konkurrenz => some entbehrlich
  | .gemeindestrasse | .begleitstrasse | .interessentenweg => none

/-- **§ 8 Abs 5**: Darf die Gemeindestraße aufgelassen werden? Nein, wenn der Zugang der Anlieger beeinträchtigt wird; sonst offen.
    @key 20000068/p8@LST40028093/abs5 -/
def auflassungGemeindestrasseZulaessig (zugangBeeintraechtigt : Wertung) : Wertung := und (nicht zugangBeeintraechtigt) offen

example : beschliesst .landesstrasse .auflassung = .landtagAufAntragDerLandesregierung := by decide
example : beschliesst .landesstrasse .umbau = .landesregierung := by decide
example : beschliesst .zufahrt .einreihung = .landesregierung := by decide
example : beschliesst .begleitstrasse .neuanlage = .gemeindeDurchVerordnung := by decide
example : beschliesst .interessentenweg .auflassung = .gemeindeDurchVerordnung := by decide
example : beschliesstAm ⟨2021, 7, 16⟩ .zufahrt .einreihung = none := by decide
example : beschliesstAm ⟨2021, 7, 17⟩ .zufahrt .einreihung = some .landesregierung := by decide
example : aufzulassen .konkurrenz ja = some ja := by decide
example : aufzulassen .landesstrasse nein = some nein := by decide
example : aufzulassen .gemeindestrasse ja = none := by decide
example : auflassungGemeindestrasseZulaessig ja = nein := by decide
example : auflassungGemeindestrasseZulaessig nein = offen := by decide

/-! ## §§ 10 bis 12: Bauwerke und Verwaltung -/

/-- **§ 10 Satz 1**: Ist ein Brücken- oder Straßenbauwerk Teil der Straße? Ja, wenn es in ihrem Zug liegt und nicht ein anderes
    Eigentumsverhältnis nachgewiesen ist; liegt es nicht in ihrem Zug, sagt der Satz nichts (`none`).
    @key 20000068/p10@LST40000916/t1/satz1 -/
def bauwerkTeilDerStrasse (liegtImZugDerStrasse anderesEigentumNachgewiesen : Bool) : Option Bool :=
  if liegtImZugDerStrasse then some (!anderesEigentumNachgewiesen) else none

/-- Wer eine Straße verwaltet. -/
inductive Verwaltung where
  | landesStrassenverwaltung | gemeinde
  deriving DecidableEq, Repr

/-- **§§ 11 und 12**: wer die Straße verwaltet (Zufahrtstraßen über § 37, siehe `## Lesarten`); `none` für Konkurrenzstraßen mit anderer
    Vereinbarung.
    @key 20000068/p11@LST40000917
    @key 20000068/p12@LST40000918 -/
def verwaltung : Gattung → (andereVereinbarung : Bool) → Option Verwaltung
  | .landesstrasse, _ | .eisenbahnZufahrt, _ => some .landesStrassenverwaltung
  | .konkurrenz, false => some .landesStrassenverwaltung
  | .konkurrenz, true => none
  | .zufahrt, _ => some .landesStrassenverwaltung
  | .gemeindestrasse, _ | .begleitstrasse, _ | .interessentenweg, _ => some .gemeinde

example : bauwerkTeilDerStrasse true false = some true := by decide
example : bauwerkTeilDerStrasse true true = some false := by decide
example : bauwerkTeilDerStrasse false false = none := by decide
example : verwaltung .landesstrasse true = some .landesStrassenverwaltung := by decide
example : verwaltung .konkurrenz false = some .landesStrassenverwaltung := by decide
example : verwaltung .konkurrenz true = none := by decide
example : verwaltung .zufahrt false = some .landesStrassenverwaltung := by decide
example : verwaltung .interessentenweg false = some .gemeinde := by decide

/-! ## §§ 35, 37 und 38: Eisenbahn-Zufahrt-, Zufahrt- und Konkurrenzstraßen -/

/-- **§ 35 Satz 2**: Darf die Landesregierung den Rückstand im Verwaltungsweg einbringen? Nur, wenn er rückständig ist und die Mahnung
    erfolglos war.
    @key 20000068/p35@LST40000942/t1/satz2 -/
def verwaltungswegMoeglich (rueckstaendig mahnungErfolglos : Bool) : Bool := rueckstaendig && mahnungErfolglos

/-- Woraus Kosten und Erhaltung folgen. -/
inductive Kostenregel where
  | gesetzlich | vertraglich
  deriving DecidableEq, Repr

/-- **§ 37**: Kostentragung und Erhaltung richten sich bei Zufahrtstraßen nach Vertrag, bei Eisenbahn-Zufahrtstraßen nach §§ 33 Abs 2 und
    36; für die anderen Gattungen sagt § 37 nichts.
    @key 20000068/p37@LST40028094 -/
def zufahrtKostenregel : Gattung → Option Kostenregel
  | .zufahrt => some .vertraglich
  | .eisenbahnZufahrt => some .gesetzlich
  | _ => none

/-- Kosten einer Konkurrenzstraße in Cent. -/
structure Ausbaukosten where
  bau : Nat
  projektierung : Nat
  reise : Nat
  /-- Kosten des erforderlichen Personals, das nicht aus ständigen Bezügen von Staatsbediensteten besteht. -/
  personalSonstig : Nat
  /-- Ständige Bezüge der mit den Arbeiten betrauten Staatsbediensteten. -/
  staendigeBezuege : Nat
  /-- Erhaltung bereits fertiger Teilstrecken bis zur Bauabnahme. -/
  erhaltungBisAbnahme : Nat

/-- **§ 38 Abs 2**: die auf die Konkurrenz entfallenden Kosten; die ständigen Bezüge zählen nicht.
    @key 20000068/p38@LST40000945/abs2 -/
def konkurrenzKosten (k : Ausbaukosten) : Nat := k.bau + k.projektierung + k.reise + k.personalSonstig + k.erhaltungBisAbnahme

/-- Die ständigen Bezüge ändern die Kosten der Konkurrenz nicht. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem staendige_bezuege_unerheblich (k : Ausbaukosten) (b : Nat) :
    konkurrenzKosten { k with staendigeBezuege := b } = konkurrenzKosten k := rfl

example : konkurrenzKosten ⟨1000000, 50000, 2000, 30000, 999999, 8000⟩ = 1090000 := by decide
example : konkurrenzKosten ⟨100, 0, 0, 0, 500, 0⟩ = 100 := by decide
example (k : Ausbaukosten) : konkurrenzKosten { k with staendigeBezuege := 0 } = konkurrenzKosten k :=
  staendige_bezuege_unerheblich k 0

/-- **§ 38 Abs 3 und 4**: Wer setzt fest bzw. führt durch: die Vereinbarung, mangels einer solchen die Landesregierung.
    @key 20000068/p38@LST40000945/abs3/satz1
    @nicht-modelliert 20000068/p38@LST40000945/abs3/satz2: Einvernehmen mit der Dienststelle des Bundes, soweit Leistungen des Bundes in Frage kommen
    @key 20000068/p38@LST40000945/abs4 -/
def teilleistungenNach (vereinbarung : Bool) : String := if vereinbarung then "Vereinbarung" else "Landesregierung"

/-- **§ 38 Abs 5**: Haben die Beitragsfaktoren Einsicht in Abrechnungen und Belege?
    @key 20000068/p38@LST40000945/abs5 -/
def einsichtsrecht (beitragsfaktor : Bool) : Option Bool := if beitragsfaktor then some true else none

example : verwaltungswegMoeglich true true = true := by decide
example : verwaltungswegMoeglich true false = false := by decide
example : verwaltungswegMoeglich false true = false := by decide
example : zufahrtKostenregel .zufahrt = some .vertraglich := by decide
example : zufahrtKostenregel .eisenbahnZufahrt = some .gesetzlich := by decide
example : zufahrtKostenregel .landesstrasse = none := by decide
example : teilleistungenNach true = "Vereinbarung" := by decide
example : teilleistungenNach false = "Landesregierung" := by decide
example : einsichtsrecht true = some true := by decide
example : einsichtsrecht false = none := by decide

/-! ## §§ 39 und 43: Gemeindestraßen -/

/-- **§ 39 Abs 1 Satz 1 und 2**: Wer muss herstellen? Gemeindestraßen die Gemeinde, Begleitstraßen die Landesstraßenverwaltung; für die
    anderen Gattungen sagt § 39 nichts.
    @key 20000068/p39@LST40000946/abs1/satz1
    @key 20000068/p39@LST40000946/abs1/satz2 -/
def herstellungObliegt : Gattung → Option Verwaltung
  | .gemeindestrasse => some .gemeinde
  | .begleitstrasse => some .landesStrassenverwaltung
  | _ => none

/-- **§ 39 Abs 1 Satz 1**: Wer muss erhalten? Die Gemeinde, auch bei Begleitstraßen (Satz 2 nennt nur die Herstellung).
    @key 20000068/p39@LST40000946/abs1/satz1 -/
def erhaltungObliegt : Gattung → Option Verwaltung
  | .gemeindestrasse | .begleitstrasse => some .gemeinde
  | _ => none

/-- **§ 39 Abs 2 Satz 2**: Muss die Gemeinde bis zur Entscheidung weiter erhalten? Ja, bei Streit oder wenn der Verpflichtete nicht
    leistet; sonst sagt Satz 2 nichts.
    @key 20000068/p39@LST40000946/abs2/satz2 -/
def gemeindeErhaeltVorlaeufig (streit verpflichteterLeistetNicht : Bool) : Option Bool :=
  if streit || verpflichteterLeistetNicht then some true else none

/-- **§ 39 Abs 2 Satz 3** mit **§ 23 Abs 3**: Über Streit entscheidet bei Gemeindestraßen die Bezirksverwaltungsbehörde; `none`, wenn die
    Verpflichtung auf einem privaten Rechtstitel beruht, der vor den ordentlichen Gerichten auszutragen ist.
    @key 20000068/p39@LST40000946/abs2/satz3 -/
def streitbehoerde : Gattung → (privatrechtstitelVorGericht : Bool) → Option String
  | .gemeindestrasse, false | .begleitstrasse, false => some "Bezirksverwaltungsbehörde"
  | _, _ => none

/-- **§ 43 Abs 2**: Ist eine bestehende Erhaltungsverpflichtung neu zu regeln oder aufzuheben? Auf Antrag eines Beteiligten, wenn sich die
    Verkehrsverhältnisse wesentlich geändert haben.
    @key 20000068/p43@LST40000949/abs2 -/
def neuZuRegeln (antragBeteiligter : Bool) (wesentlichGeaendert : Wertung) : Wertung := und (ofBool antragBeteiligter) wesentlichGeaendert

example : herstellungObliegt .begleitstrasse = some .landesStrassenverwaltung := by decide
example : herstellungObliegt .gemeindestrasse = some .gemeinde := by decide
example : herstellungObliegt .landesstrasse = none := by decide
example : erhaltungObliegt .begleitstrasse = some .gemeinde := by decide
example : erhaltungObliegt .konkurrenz = none := by decide
example : gemeindeErhaeltVorlaeufig true false = some true := by decide
example : gemeindeErhaeltVorlaeufig false true = some true := by decide
example : gemeindeErhaeltVorlaeufig false false = none := by decide
example : streitbehoerde .gemeindestrasse true = none := by decide
example : streitbehoerde .gemeindestrasse false = some "Bezirksverwaltungsbehörde" := by decide
example : streitbehoerde .zufahrt false = none := by decide
example : neuZuRegeln true ja = ja := by decide
example : neuZuRegeln false ja = nein := by decide
example : neuZuRegeln true offen = offen := by decide

/-! ## §§ 45 und 46: öffentliche Interessentenwege -/

/-- Seit diesem Tag gilt die modellierte Fassung von § 45. -/
def giltAb45 : Datum := ⟨2016, 11, 26⟩

/-- Wer nach § 45 Abs 1 zahlt. -/
structure Lastentraeger where
  liegenschaftseigentuemerUndInteressenten : Bool
  gemeindeNachInteresse : Bool
  deriving DecidableEq, Repr

/-- **§ 45 Abs 1**: Die Kosten tragen Eigentümer und Verkehrsinteressenten; die Gemeinde muss nach Maßgabe ihres Interesses beitragen.
    `none` vor dem 26. 11. 2016.
    @key 20000068/p45@LST40020476/abs1 -/
def lastAm (tag : Datum) : Option Lastentraeger :=
  if Datum.lt tag giltAb45 then none else some ⟨true, true⟩

/-- **§ 45 Abs 2**: Wer entscheidet über Ausmaß und Art der Beiträge? Auf Antrag oder von Amts wegen die Gemeinde; sonst `none`.
    @key 20000068/p45@LST40020476/abs2 -/
def beitragsentscheidung (antrag vonAmtsWegen : Bool) : Option Verwaltung :=
  if antrag || vonAmtsWegen then some .gemeinde else none

example : beitragsentscheidung true false = some .gemeinde := by decide
example : beitragsentscheidung false true = some .gemeinde := by decide
example : beitragsentscheidung false false = none := by decide

/-- **§ 45 Abs 1** (VwGH 2001/06/0097): Trägt eine Kostenschätzung einen Leistungsbescheid? Eine nicht näher begründete bloße Schätzung
    nicht; sonst sagt der Rechtssatz nichts (`none`).
    @key 20000068/p45@LST40020476/abs1 -/
def schaetzungTraegtBescheid (bloszUnbegruendeteSchaetzung : Bool) : Option Bool :=
  if bloszUnbegruendeteSchaetzung then some false else none

example : schaetzungTraegtBescheid true = some false := by decide
example : schaetzungTraegtBescheid false = none := by decide

/-- **§ 45 Abs 3**: Kann die Gemeinde durch Verordnung eine Wegegenossenschaft bilden? Nur wenn es zur Sicherstellung der Erhaltung
    erforderlich ist; dann Ermessen.
    @key 20000068/p45@LST40020476/abs3 -/
def genossenschaftMoeglich (zurSicherstellungErforderlich : Wertung) : Wertung := und zurSicherstellungErforderlich offen

/-- Die Punkte, die die Satzung einer Wegegenossenschaft nach § 45 Abs 4 regeln muss (lit a bis k, ohne lit j). -/
inductive Satzungspunkt where
  | name | mitgliedschaft | stimmen | beitraege | organe | vertretung | qualifizierteMehrheit | voranschlag | schlichtung | aufloesung
  deriving DecidableEq, Repr

/-- Alle Punkte. -/
def alleSatzungspunkte : List Satzungspunkt :=
  [.name, .mitgliedschaft, .stimmen, .beitraege, .organe, .vertretung, .qualifizierteMehrheit, .voranschlag, .schlichtung,
   .aufloesung]

/-- **§ 45 Abs 4**: Enthält die Satzung alles, was sie enthalten muss?
    @key 20000068/p45@LST40020476/abs4 -/
def satzungVollstaendig (geregelt : List Satzungspunkt) : Bool := alleSatzungspunkte.all geregelt.contains

/-- **§ 46**: Kann die Gemeinde einem Weg die Eigenschaft als Interessentenweg durch Verordnung aberkennen? Ohne weggefallenes Bedürfnis
    nein, sonst Ermessen.
    @key 20000068/p46@LST40000951 -/
def aberkennbar (beduerfnisWeggefallen : Wertung) : Wertung := und beduerfnisWeggefallen offen

example : lastAm ⟨2016, 11, 25⟩ = none := by decide
example : lastAm ⟨2016, 11, 26⟩ = some ⟨true, true⟩ := by decide
example : genossenschaftMoeglich nein = nein := by decide
example : genossenschaftMoeglich ja = offen := by decide
example : satzungVollstaendig alleSatzungspunkte = true := by decide
example : satzungVollstaendig alleSatzungspunkte.tail = false := by decide
example : satzungVollstaendig (alleSatzungspunkte.dropLast) = false := by decide
example : aberkennbar nein = nein := by decide
example : aberkennbar ja = offen := by decide

/-! ## § 57: Ersatzvornahme und Eintreibung -/

/-- Eine nach dem Gesetz obliegende Leistung. -/
structure Leistung where
  arbeitsOderNaturalleistung : Bool
  /-- Gar nicht, nicht vollständig oder nicht zur gehörigen Zeit erfüllt. -/
  nichtOrdnungsgemaessErfuellt : Bool
  vollstreckbareEntscheidung : Bool

/-- **§ 57 Abs 1**: Ist die Ersatzvornahme durchzuführen?
    @key 20000068/p57@LST40015419/abs1 -/
def ersatzvornahme (l : Leistung) : Bool :=
  l.arbeitsOderNaturalleistung && l.nichtOrdnungsgemaessErfuellt && l.vollstreckbareEntscheidung

/-- **§ 57 Abs 2**: Sind rückständige Geldbeträge nach dem VVG einzubringen?
    @key 20000068/p57@LST40015419/abs2 -/
def geldNachVVG (rueckstaendig vollstreckbareEntscheidung : Bool) : Bool := rueckstaendig && vollstreckbareEntscheidung

example : ersatzvornahme ⟨true, true, true⟩ = true := by decide
example : ersatzvornahme ⟨true, true, false⟩ = false := by decide
example : ersatzvornahme ⟨false, true, true⟩ = false := by decide
example : ersatzvornahme ⟨true, false, true⟩ = false := by decide
example : geldNachVVG true true = true := by decide
example : geldNachVVG true false = false := by decide

end AustrianLawLean.StmkStrG.Traeger
