import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.StVG.Vollzugsbehoerden

/-!
# Flucht und Exekutivbefugnisse im Ausland (§§ 106 und 106a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 106 (`NOR40281224`, seit 1. November 2026), § 106a (`NOR40145189`, seit 1. Jänner 2013). Früherer gelesener Stand des § 106: `NOR40203105` (25. Mai 2018 bis 31. Oktober 2026).

Zitate:
* **§ 106 StVG:**
  * § 106 Abs 1 Satz 1: „Ein Strafgefangener, der flüchtet, ist, soweit dies ohne Vernachlässigung der Aufsicht über andere Strafgefangene geschehen kann, unverzüglich und nachdrücklich zu verfolgen und wieder einzubringen.“
  * § 106 Abs 1 Satz 2: „Die Strafvollzugsbediensteten sind ermächtigt, im Zuge der Nacheile Grundstücke und Räume zu betreten, sofern dies zur Wiedereinbringung des flüchtenden Strafgefangenen erforderlich ist, sowie Grundstücke, Räume und Kraftfahrzeuge nach dem flüchtenden Strafgefangenen zu durchsuchen, sofern auf Grund bestimmter Tatsachen anzunehmen ist, daß dieser sich dort aufhält.“
  * § 106 Abs 1 Satz 3: „Für Durchsuchungen gelten die Bestimmungen der §§ 122 Abs. 3 … sowie 121 Abs. 2 und 3 sinngemäß.“
  * § 106 Abs 1 Satz 4: „Auch beim Betreten von Grundstücken und Räumen haben die Strafvollzugsbediensteten mit Vermeidung unnötigen Aufsehens, jeder nicht unumgänglich nötigen Belästigung oder Störung betroffener Personen sowie mit möglichster Schonung ihres Rufes vorzugehen.“
  * § 106 Abs 2 Satz 1: „Kann ein geflohener Strafgefangener nicht sogleich eingebracht werden (Abs. 1), so hat der Anstaltsleiter unverzüglich im Wege der nächsten Sicherheitsbehörde oder -dienststelle die Fahndung und Ausschreibung zur Festnahme zu erwirken.“
  * § 106 Abs 2 Satz 2: „Die Organe des öffentlichen Sicherheitsdienstes sind zur Festnahme des geflohenen Strafgefangenen ermächtigt.“
  * § 106 Abs 2a Satz 1: „Neben der Fahndung nach Abs. 2 sind die Sicherheitsbehörden auch zur“
  * § 106 Abs 2a Z 1: „Erkundigung,“
  * § 106 Abs 2a Z 2: „Sicherstellung und Beschlagnahme von Gegenständen sowie Datenträgern und Daten,“
  * § 106 Abs 2a Z 3: „Auskunft über Bankkonten und Bankgeschäfte,“
  * § 106 Abs 2a Z 4: „Identitätsfeststellung, Durchsuchung von Orten und Gegenständen,“
  * § 106 Abs 2a Z 5: „Observation und verdeckten Ermittlung,“
  * § 106 Abs 2a Z 6: „Beschlagnahme von Briefen, Auskunft über Daten einer Nachrichtenübermittlung, Lokalisierung einer technischen Einrichtung, Anlassdatenspeicherung und Überwachung von Nachrichten sowie optischen und akustischen Überwachung von Personen“
  * § 106 Abs 2a Schlussteil Satz 1: „ermächtigt, wenn auf Grund bestimmter Tatsachen zu erwarten ist, dass dadurch der Aufenthalt des Geflohenen ermittelt werden kann.“
  * § 106 Abs 2a Schlussteil Satz 2: „Observation nach § 130 Abs. 3 StPO, verdeckte Ermittlung nach § 131 Abs. 2 StPO, Beschlagnahme von Briefen nach § 135 Abs. 1 StPO und Auskunft über Daten einer Nachrichtenübermittlung sowie Überwachung von Nachrichten nach § 135 Abs. 2 und 3 StPO, Lokalisierung einer technischen Einrichtung nach § 135 Abs. 2a StPO, Anlassdatenspeicherung nach § 135 Abs. 2b StPO und die optische Überwachung von Personen nach § 136 Abs. 3 Z 2 StPO sind überdies nur zulässig, wenn die Verurteilung wegen einer vorsätzlich begangenen Straftat, die mit mehr als einjähriger Freiheitsstrafe bedroht ist, ausgesprochen worden ist.“
  * § 106 Abs 2a Schlussteil Satz 3: „Im Fall einer optischen und akustischen Überwachung nach § 136 Abs. 1 Z 3 StPO muss die Verurteilung wegen einer dort angeführten Straftat erfolgt sein.“
  * § 106 Abs 2a Schlussteil Satz 4: „Darüber hinaus ist die Auskunft aus dem Kontenregister zulässig.“
  * § 106 Abs 2a Schlussteil Satz 5: „Die Bestimmungen der §§ 5, 93, 109, 110 Abs. 2 bis 4, 111 bis 115, 115f bis 115l, 116, 117 Z 1 und Z 2, 118 bis 120, 129 Z 1 und 2, 130 bis 133, 134 Z 2 bis 4, 135 bis 140, 144 bis 148, 152 und 167 bis 169 StPO sind sinngemäß anzuwenden, wobei das Gericht (§ 16 Abs. 2 Z 8) für das Verfahren der Anordnung und Durchführung dieser Ermittlungsmaßnahmen § 210 Abs. 3 erster und zweiter Satz StPO anzuwenden hat.“
  * § 106 Abs 3 Satz 1: „Der unmittelbar aufsichtführende Strafvollzugsbedienstete hat jeden Fall einer gelungenen oder versuchten Flucht unverzüglich dem Anstaltsleiter zu melden.“
  * § 106 Abs 3 Satz 2: „Dieser hat den Fall zu untersuchen.“
  * § 106 Abs 3 Satz 3: „Die Untersuchung hat sich insbesondere auch darauf zu erstrecken, ob die Flucht durch ein pflichtwidriges Verhalten einer im Strafvollzug tätigen Person oder durch Mängel der Anstaltseinrichtungen begünstigt worden ist.“
  * § 106 Abs 3 Satz 4: „Über Ausbrüche und aufsehenerregende Fluchtfälle sowie über solche Fluchtfälle, die durch pflichtwidriges Verhalten im Strafvollzug tätiger Personen ermöglicht worden sind, haben die Anstaltsleiter sogleich unmittelbar dem Bundesministerium für Justiz zu berichten.“
  * § 106 Abs 3 Satz 5: „Ist aufgrund bestimmter Tatsachen zu befürchten, dass vom geflohenen Strafgefangenen eine unmittelbare Gefahr für das Leben, die Gesundheit, die Freiheit oder das Vermögen einer konkreten Person ausgeht, so hat der Anstaltsleiter unverzüglich die Sicherheitsbehörde von diesem Umstand zu verständigen und dieser allfällig bekannte Kontaktdaten der gefährdeten Person bekannt zu geben.“
  * § 106 Abs 4: „§ 149 Abs. 5 gilt sinngemäß, wobei nach Maßgabe dieser Bestimmung auch eine Verständigung im Fall der Wiedereinbringung des Geflohenen zu erfolgen hat.“
  * § 106 Abs 5 Satz 1: „Die außerhalb der Strafe verbrachte Zeit ist nicht in die Strafzeit einzurechnen.“
  * § 106 Abs 5 Satz 2: „Die Entscheidung darüber obliegt der Vollzugsbehörde erster Instanz.“
  * § 106 Abs 5 Satz 3: „(__________ Anm. 1: Art. 1 Z 51 der Strafvollzugsnovelle 2026, BGBl. I Nr. 91/2026 lautet: … In § 106 Abs. 1 wird die Wendung … §§ 122 Abs. 3 sowie 121 Abs. 2 und 3 … durch die Wendung … §§ 122 Abs. 3 sowie 121 Abs. 2 und 3 StPO … ersetzt. … .“
  * § 106 Abs 5 Satz 4: „Diese Novellierungsanordnung konnte nicht durchgeführt werden.)“
* **§ 106a StVG:**
  * § 106a Abs 1: „Die Wahrnehmung der den Strafvollzugsbediensteten nach diesem Bundesgesetz zukommenden Aufgaben und Befugnisse, insbesondere auch zur Ausübung unmittelbaren Zwanges und zum Waffengebrauch nach den §§ 101 Abs. 4 und 5, 104 bis 106 (Exekutivbefugnisse) ist nach Maßgabe der Abs. 2 und 3 auch im Ausland zulässig.“
  * § 106a Abs 2 Satz 1: „Strafvollzugsbedienstete dürfen im Ausland Exekutivbefugnisse auf der Grundlage einer Entsendung durch die Bundesregierung im Einvernehmen mit dem Hauptausschuss des Nationalrates nach dem Bundesverfassungsgesetz über Kooperation und Solidarität bei der Entsendung von Einheiten und Einzelpersonen in das Ausland (KSE-BVG), BGBl. I Nr. 38/1997, in der Fassung BGBl. I Nr. 35/1998, ausüben.“
  * § 106a Abs 2 Satz 2: „Ihre Tätigkeit hat sich dabei auf den Umfang zu beschränken, der vom Entsendebeschluss nach § 2 Abs. 1 KSE-BVG und den diesem zu Grunde liegenden internationalen Beschlüssen oder Übereinkommen gedeckt ist.“
  * § 106a Abs 3 Satz 1: „Das Einschreiten unter Ausübung von Exekutivbefugnissen muss sowohl nach österreichischem Recht als auch nach dem im Einsatzgebiet anzuwendenden Recht zulässig sein.“
  * § 106a Abs 3 Satz 2: „Es muss zu den durch Weisungen von Organen nach § 4 Abs. 3 KSE-BVG im Zuge der Entsendung zugewiesenen Aufgaben gehören.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter der Norm § 106 StVG (3 Rechtssätze) und § 106a StVG (0 Treffer). VwGH und VfGH nicht abgefragt.

* § 106 Abs 5 (Zählung der Zeit), OGH **RS0087272** (9Os53/72, 1972; nur der Rechtssatz gelesen): »Auch die ausländische Auslieferungshaft eines im Inland entwichenen Strafgefangenen ist ex lege Strafhaft.«
* § 106 Abs 5, OGH **RS0087280** (9Os53/72; nur der Rechtssatz gelesen): »Die Haft eines geflüchteten Strafgefangenen von der Festnahme bis zur Wiedereinlieferung in die zuständige Anstalt ist ex lege Strafhaft. Eine beschlußmäßige Anrechnung gemäß § 400 StPO findet daher nicht statt.« Beide Sätze sprechen dafür, dass die ‚außerhalb der Strafe verbrachte Zeit‘ mit der Festnahme endet (Lesart).
* § 106, OGH **RS0087284** (9Os53/72; nur der Rechtssatz gelesen): Zur Einrechnung von Haft außerhalb der zuständigen Anstalt; sie kommt nicht darauf an, ob der Verurteilte sie durch die Flucht verschuldet hat.

## Spannungen

**Formulierungsfragen ohne erkennbare Folge:**
* § 106 Abs 2a nennt ‚144 bis 148‘ StPO; § 146 StPO gibt es in der heutigen Fassung nicht mehr, die Spanne umfasst die übrigen Paragraphen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Verweis in § 106a Abs 1 auf aufgehobene Absätze.** § 106a Abs 1 nennt Exekutivbefugnisse ‚nach den §§ 101 Abs. 4 und 5, 104 bis 106‘; § 101 Abs 4 und 5 sind seit 1. November 2026 aufgehoben (ihr Inhalt steht in § 101b). Fehlerseite `stvg-106a-abs-1-verweis-101-abs-4-und-5`.
* **Verweis in § 106 Abs 1 ohne Gesetzesbezeichnung.** Die Anmerkung des RIS zeigt, dass die Novelle 2026 den Verweis auf ‚§§ 122 Abs. 3 sowie 121 Abs. 2 und 3‘ um ‚StPO‘ ergänzen sollte und die Anordnung nicht durchführbar war; im Text steht zudem ein einzelnes Anführungszeichen. Gemeint sind nach dem Zusammenhang die Bestimmungen der StPO über die Durchsuchung, das StVG selbst hat unter diesen Nummern Regeln über Beschwerden und Aufsicht. Fehlerseite `stvg-106-abs-1-verweis-122-121`.

## Befunde

* **Fahndung und Festnahme (`stvgFluchtFahndung`):** Seit 1. November 2026 hat der Anstaltsleiter unverzüglich die Fahndung und Ausschreibung zu erwirken, und die Organe des öffentlichen Sicherheitsdienstes sind zur Festnahme ermächtigt.
* **Eingriffsmaßnahmen nur bei schwereren Verurteilungen (`stvgFluchtErmittlung`):** Observation nach § 130 Abs 3 StPO, verdeckte Ermittlung, Briefbeschlagnahme und Nachrichtenüberwachung setzen eine Verurteilung wegen einer vorsätzlichen Straftat mit mehr als einem Jahr Strafdrohung voraus.
* **Flucht verlängert den Vollzug (`stvgFluchtZeit`):** Seit 1. November 2026 wird die außerhalb der Strafe verbrachte Zeit nicht in die Strafzeit eingerechnet; die erste Vollzugsbehörde entscheidet.

**Annahmen:** Die ‚bestimmten Tatsachen‘ und die Erforderlichkeit sind Wertungen. Die Anzahl der außerhalb der Strafe verbrachten Tage wird als gegeben genommen; nach RS0087280 endet sie mit der Festnahme (Lesart).

## Nicht modelliert

* @nicht-modelliert p106/abs1/satz3: Verweis auf StPO-Bestimmungen über die Durchsuchung (siehe Spannungen).
* @nicht-modelliert p106/abs1/satz4: Schonung von Betroffenen beim Betreten.
* @nicht-modelliert p106/abs1/satz5: Anmerkungszeichen des RIS zur Novellierungsanordnung, kein Gesetzestext.
* @nicht-modelliert p106/abs2a/s1/satz5: Sinngemäße Anwendung der genannten StPO-Bestimmungen und des § 210 Abs 3 StPO auf das Verfahren; Verfahrensrecht des Gerichts, nicht gerechnet.
* @nicht-modelliert p106/abs3/satz1: unverzügliche Meldung an den Anstaltsleiter.
* @nicht-modelliert p106/abs3/satz2: Untersuchung des Falles.
* @nicht-modelliert p106/abs3/satz3: Gegenstand der Untersuchung.
* @nicht-modelliert p106/abs4: Verweis auf § 149 Abs 5 (Verständigung).
* @nicht-modelliert p106/abs5/satz3: Anmerkung des RIS zu einer nicht durchführbaren Novellierungsanordnung.
* @nicht-modelliert p106/abs5/satz4: Fortsetzung dieser Anmerkung.
* Die Zuständigkeit des Vollzugsgerichts für die Maßnahmen nach Abs 2a (§ 16 Abs 2 Z 8) und das Verfahren nach der StPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106 und 106a StVG (Flucht, Fahndung, Ermittlungsmaßnahmen, Strafzeit, Auslandseinsatz) | `stvgFluchtFahndung`, `stvgFluchtErmittlung`, `stvgFluchtZeit`, `stvgFluchtStichtage`

namespace AustrianLawLean.StVG.Flucht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb novelle2026)
open AustrianLawLean.StVG.Strafzeit (Vollzug)
open AustrianLawLean.StVG.Vollzugsbehoerden (Behoerde ersteInstanz)

def standP106 : Datum := ⟨2018, 5, 25⟩
def standP106a : Datum := ⟨2013, 1, 1⟩

/-! ## Verfolgung und Fahndung -/

/-- § 106 Abs 1 Satz 1: Verfolgen und wiedereinbringen, soweit ohne Vernachlässigung der Aufsicht über andere möglich.
@key p106/abs1/satz1 -/
def nacheilePflicht (tag : Datum) (ohneVernachlaessigungDerAufsicht : Wertung) : Option Folge :=
  (fassungAb standP106 novelle2026 tag).map fun _ => Folge.wenn ohneVernachlaessigungDerAufsicht

/-- § 106 Abs 1 Satz 2: Betreten von Grundstücken und Räumen bei der Nacheile, soweit zur Wiedereinbringung erforderlich.
@key p106/abs1/satz2 -/
def betretenBeiNacheile (tag : Datum) (erforderlich : Wertung) : Option Folge :=
  (fassungAb standP106 novelle2026 tag).map fun _ => Folge.wenn erforderlich

/-- § 106 Abs 1 Satz 2: Durchsuchen von Grundstücken, Räumen und Kraftfahrzeugen, sofern bestimmte Tatsachen den Aufenthalt dort annehmen lassen.
@key p106/abs1/satz2 -/
def durchsuchenBeiNacheile (tag : Datum) (bestimmteTatsachenFuerAufenthaltDort : Wertung) : Option Folge :=
  (fassungAb standP106 novelle2026 tag).map fun _ => Folge.wenn bestimmteTatsachenFuerAufenthaltDort

/-- § 106 Abs 2 Satz 1: Wird der Geflohene nicht sogleich eingebracht, erwirkt der Anstaltsleiter Fahndung und Ausschreibung zur Festnahme (früher: Fahndung erwirken, Ausschreibung rechtzeitig beantragen).
@key p106/abs2/satz1 -/
def fahndungZuErwirken (tag : Datum) (sogleichEingebracht : Bool) : Option Folge :=
  (fassungAb standP106 novelle2026 tag).map fun _ => Folge.wenn (Wertung.ofBool (!sogleichEingebracht))

/-- § 106 Abs 2 Satz 2 (seit 1. November 2026): Die Organe des öffentlichen Sicherheitsdienstes dürfen den Geflohenen festnehmen.
@key p106/abs2/satz2 -/
def festnahmeDurchSicherheitsorgane (tag : Datum) : Option Folge :=
  (fassungAb standP106 novelle2026 tag).map fun
    | .neu => .besteht
    | .alt => .nichtGeregelt

/-! ## Abs 2a: Ermittlungsmaßnahmen -/

/-- Die Maßnahmen des § 106 Abs 2a. -/
inductive Massnahme where
  | erkundigung
  | sicherstellungBeschlagnahme
  | bankauskunft
  | identitaetsfeststellungDurchsuchung
  /-- Observation und verdeckte Ermittlung, die nicht unter die folgenden Fälle fallen. -/
  | einfacheObservation
  | observationNachParagraph130Abs3
  | verdeckteErmittlungNachParagraph131Abs2
  | briefbeschlagnahmeNachParagraph135Abs1
  /-- § 135 Abs 2 und 3 StPO: Auskunft über Daten einer Nachrichtenübermittlung und Überwachung von Nachrichten. -/
  | nachrichtenNachParagraph135Abs2und3
  | lokalisierungNachParagraph135Abs2a
  | anlassdatenNachParagraph135Abs2b
  | optischeUeberwachungNachParagraph136Abs3Z2
  | optischAkustischNachParagraph136Abs1Z3
  | kontenregisterAuskunft
  deriving DecidableEq, Repr

/-- Braucht die Maßnahme eine Verurteilung wegen einer vorsätzlichen Straftat mit mehr als einem Jahr Strafdrohung? -/
def brauchtSchwereVerurteilung : Massnahme → Bool
  | .observationNachParagraph130Abs3 | .verdeckteErmittlungNachParagraph131Abs2 | .briefbeschlagnahmeNachParagraph135Abs1
  | .nachrichtenNachParagraph135Abs2und3 | .lokalisierungNachParagraph135Abs2a | .anlassdatenNachParagraph135Abs2b
  | .optischeUeberwachungNachParagraph136Abs3Z2 => true
  | _ => false

/-- § 106 Abs 2a (seit 1. November 2026): Die Sicherheitsbehörden sind zu den Maßnahmen ermächtigt, wenn bestimmte Tatsachen erwarten lassen, dass der Aufenthalt ermittelt werden kann;
die eingriffsstärkeren zusätzlich nur bei Verurteilung wegen einer vorsätzlichen Straftat mit mehr als einjähriger Strafdrohung; die optische und akustische Überwachung nach § 136 Abs 1 Z 3 StPO nur bei Verurteilung wegen einer dort angeführten Straftat.
@key p106/abs2a/satz1
@key p106/abs2a/z1
@key p106/abs2a/z2
@key p106/abs2a/z3
@key p106/abs2a/z4
@key p106/abs2a/z5
@key p106/abs2a/z6
@key p106/abs2a/s1/satz1
@key p106/abs2a/s1/satz2
@key p106/abs2a/s1/satz3
@key p106/abs2a/s1/satz4 -/
def ermittlungsmassnahmeZulaessig (tag : Datum) (m : Massnahme) (tatsachenErwartenErfolg : Wertung) (vorsaetzlichMitMehrAlsEinemJahr straftatDesParagraph136Abs1Z3 : Bool) : Option Folge :=
  match fassungAb standP106 novelle2026 tag with
  | some .neu =>
    some <| if brauchtSchwereVerurteilung m then Folge.wenn (Wertung.und tatsachenErwartenErfolg (Wertung.ofBool vorsaetzlichMitMehrAlsEinemJahr))
      else if m = .optischAkustischNachParagraph136Abs1Z3 then Folge.wenn (Wertung.und tatsachenErwartenErfolg (Wertung.ofBool straftatDesParagraph136Abs1Z3))
      else Folge.wenn tatsachenErwartenErfolg
  | some .alt => some .nichtGeregelt
  | none => none

/-! ## Abs 3 bis 5: Berichte, Verständigung, Strafzeit -/

/-- § 106 Abs 3 Satz 4: Ausbrüche, aufsehenerregende Fluchtfälle und durch Pflichtwidrigkeit ermöglichte Fluchtfälle sind dem Ministerium sogleich zu berichten.
@key p106/abs3/satz4 -/
def berichtAnMinisterium (tag : Datum) (ausbruch aufsehenerregend durchPflichtwidrigkeitErmoeglicht : Wertung) : Option Folge :=
  (fassungAb standP106 novelle2026 tag).map fun _ => Folge.wenn (Wertung.oder ausbruch (Wertung.oder aufsehenerregend durchPflichtwidrigkeitErmoeglicht))

/-- § 106 Abs 3 Satz 5 (seit 1. November 2026): Bei unmittelbarer Gefahr für Leben, Gesundheit, Freiheit oder Vermögen einer konkreten Person ist die Sicherheitsbehörde zu verständigen.
@key p106/abs3/satz5 -/
def sicherheitsbehoerdeVerstaendigen (tag : Datum) (bestimmteTatsachenFuerUnmittelbareGefahr : Wertung) : Option Folge :=
  (fassungAb standP106 novelle2026 tag).map fun
    | .neu => Folge.wenn bestimmteTatsachenFuerUnmittelbareGefahr
    | .alt => .nichtGeregelt

/-- § 106 Abs 5 Satz 1 (seit 1. November 2026): Die außerhalb der Strafe verbrachte Zeit wird nicht eingerechnet; das Strafende rückt entsprechend nach hinten. Vor dem Stichtag keine Antwort.
@key p106/abs5/satz1 -/
def vollzugNachFlucht (tag : Datum) (v : Vollzug) (tageAusserhalb : Nat) : Option Vollzug :=
  match fassungAb standP106 novelle2026 tag with
  | some .neu => some { v with nichtEingerechnet := v.nichtEingerechnet + tageAusserhalb }
  | _ => none

/-- § 106 Abs 5 Satz 2: Darüber entscheidet die Vollzugsbehörde erster Instanz.
@key p106/abs5/satz2 -/
def behoerdeUeberEinrechnung (tag : Datum) : Option Behoerde :=
  match fassungAb standP106 novelle2026 tag with
  | some .neu => some ersteInstanz
  | _ => none

/-! ## § 106a: Ausland -/

/-- § 106a: Exekutivbefugnisse im Ausland nur bei Entsendung nach dem KSE-BVG, im vom Entsendebeschluss gedeckten Umfang, rechtmäßig nach österreichischem und Einsatzrecht und als zugewiesene Aufgabe.
@key p106a/abs1
@key p106a/abs2/satz1
@key p106a/abs2/satz2
@key p106a/abs3/satz1
@key p106a/abs3/satz2 -/
def exekutivbefugnisImAusland (tag : Datum) (entsendungNachKseBvg vomEntsendebeschlussGedeckt nachOesterreichischemRecht nachRechtDesEinsatzgebiets zugewieseneAufgabe : Wertung) : Option Folge :=
  (fassungAb standP106a standP106a tag).map fun _ =>
    Folge.nurWenn (Wertung.und entsendungNachKseBvg (Wertung.und vomEntsendebeschlussGedeckt (Wertung.und nachOesterreichischemRecht
      (Wertung.und nachRechtDesEinsatzgebiets zugewieseneAufgabe))))

/-! ## Sätze -/

/-- § 106 Abs 1 bis 3: Verfolgung, Fahndung, Festnahme und Verständigung. -/
theorem stvgFluchtFahndung :
    fahndungZuErwirken ⟨2026, 12, 23⟩ false = some .besteht ∧ fahndungZuErwirken ⟨2026, 12, 23⟩ true = some .ausgeschlossen
      ∧ festnahmeDurchSicherheitsorgane ⟨2026, 11, 1⟩ = some .besteht ∧ festnahmeDurchSicherheitsorgane ⟨2026, 10, 31⟩ = some .nichtGeregelt
      ∧ sicherheitsbehoerdeVerstaendigen ⟨2026, 11, 1⟩ .ja = some .besteht ∧ sicherheitsbehoerdeVerstaendigen ⟨2026, 10, 31⟩ .ja = some .nichtGeregelt
      ∧ nacheilePflicht ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen ∧ durchsuchenBeiNacheile ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ betretenBeiNacheile ⟨2026, 12, 23⟩ .ja = some .besteht
      ∧ berichtAnMinisterium ⟨2026, 12, 23⟩ .nein .nein .nein = some .ausgeschlossen ∧ berichtAnMinisterium ⟨2026, 12, 23⟩ .nein .ja .nein = some .besteht
      ∧ fahndungZuErwirken ⟨2018, 5, 24⟩ false = none := by
  decide

/-- § 106 Abs 2a: Die schärferen Maßnahmen brauchen die schwere Verurteilung, die Kontenregisterauskunft nicht. -/
theorem stvgFluchtErmittlung :
    ermittlungsmassnahmeZulaessig ⟨2026, 11, 1⟩ .nachrichtenNachParagraph135Abs2und3 .ja false false = some .ausgeschlossen
      ∧ ermittlungsmassnahmeZulaessig ⟨2026, 11, 1⟩ .nachrichtenNachParagraph135Abs2und3 .ja true false = some .besteht
      ∧ ermittlungsmassnahmeZulaessig ⟨2026, 11, 1⟩ .erkundigung .ja false false = some .besteht
      ∧ ermittlungsmassnahmeZulaessig ⟨2026, 11, 1⟩ .erkundigung .nein true true = some .ausgeschlossen
      ∧ ermittlungsmassnahmeZulaessig ⟨2026, 11, 1⟩ .kontenregisterAuskunft .ja false false = some .besteht
      ∧ ermittlungsmassnahmeZulaessig ⟨2026, 11, 1⟩ .optischAkustischNachParagraph136Abs1Z3 .ja true false = some .ausgeschlossen
      ∧ ermittlungsmassnahmeZulaessig ⟨2026, 11, 1⟩ .optischAkustischNachParagraph136Abs1Z3 .ja false true = some .besteht
      ∧ ermittlungsmassnahmeZulaessig ⟨2026, 10, 31⟩ .erkundigung .ja true true = some .nichtGeregelt := by
  decide

/-- § 106 Abs 5 und § 106a: Die Zeit verlängert das Strafende; im Ausland gelten alle Voraussetzungen zusammen. -/
theorem stvgFluchtZeit :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }
    (vollzugNachFlucht ⟨2027, 3, 1⟩ v 10).map (fun w => w.nichtEingerechnet) = some 10
      ∧ vollzugNachFlucht ⟨2026, 10, 31⟩ v 10 = none
      ∧ behoerdeUeberEinrechnung ⟨2026, 11, 1⟩ = some .anstaltsleiter
      ∧ exekutivbefugnisImAusland ⟨2026, 12, 23⟩ .ja .ja .ja .ja .ja = some .nichtAusgeschlossen
      ∧ exekutivbefugnisImAusland ⟨2026, 12, 23⟩ .ja .ja .ja .nein .ja = some .ausgeschlossen
      ∧ exekutivbefugnisImAusland ⟨2012, 12, 31⟩ .ja .ja .ja .ja .ja = none := by
  decide

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon; die Folgen der Nichteinrechnung nach § 106 Abs 5 beginnen mit dem 1. November 2026. -/
theorem stvgFluchtStichtage :
    (nacheilePflicht ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (nacheilePflicht ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (betretenBeiNacheile ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (betretenBeiNacheile ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (durchsuchenBeiNacheile ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (durchsuchenBeiNacheile ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (fahndungZuErwirken ⟨2018, 5, 24⟩ true).isNone = true ∧ (fahndungZuErwirken ⟨2018, 5, 25⟩ true).isSome = true
      ∧ (festnahmeDurchSicherheitsorgane ⟨2018, 5, 24⟩ ).isNone = true ∧ (festnahmeDurchSicherheitsorgane ⟨2018, 5, 25⟩ ).isSome = true
      ∧ (ermittlungsmassnahmeZulaessig ⟨2018, 5, 24⟩ .erkundigung .ja true true).isNone = true ∧ (ermittlungsmassnahmeZulaessig ⟨2018, 5, 25⟩ .erkundigung .ja true true).isSome = true
      ∧ (berichtAnMinisterium ⟨2018, 5, 24⟩ .ja .ja .ja).isNone = true ∧ (berichtAnMinisterium ⟨2018, 5, 25⟩ .ja .ja .ja).isSome = true
      ∧ (sicherheitsbehoerdeVerstaendigen ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (sicherheitsbehoerdeVerstaendigen ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (vollzugNachFlucht ⟨2026, 10, 31⟩ { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 5 } } 0).isNone = true ∧ (vollzugNachFlucht ⟨2026, 11, 1⟩ { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 5 } } 0).isSome = true
      ∧ (behoerdeUeberEinrechnung ⟨2026, 10, 31⟩ ).isNone = true ∧ (behoerdeUeberEinrechnung ⟨2026, 11, 1⟩ ).isSome = true
      ∧ (exekutivbefugnisImAusland ⟨2012, 12, 31⟩ .ja .ja .ja .ja .ja).isNone = true ∧ (exekutivbefugnisImAusland ⟨2013, 1, 1⟩ .ja .ja .ja .ja .ja).isSome = true := by
  decide +kernel

end AustrianLawLean.StVG.Flucht
