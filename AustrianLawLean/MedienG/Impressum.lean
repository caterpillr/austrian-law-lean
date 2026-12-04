/-!
# Impressum, Offenlegung und Verwaltungsstrafe (§§ 1, 24, 25, 27 MedienG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. MedienG § 1 (`NOR40104327`), § 24
(`NOR40064969`), § 25 (`NOR40134353`), § 27 (`NOR40277087`).

Zitate:
* **§ 1 Abs 1 Z 5a MedienG:** „„periodisches elektronisches Medium“: ein Medium, das auf
  elektronischem Wege a) ausgestrahlt wird (Rundfunkprogramm) oder b) abrufbar ist (Website) oder c)
  wenigstens vier Mal im Kalenderjahr in vergleichbarer Gestaltung verbreitet wird (wiederkehrendes
  elektronisches Medium)“.
* **§ 24 Abs 1 MedienG:** „Auf jedem Medienwerk sind der Name oder die Firma des Medieninhabers und des
  Herstellers sowie der Verlags- und der Herstellungsort anzugeben.“
* **§ 24 Abs 2 MedienG:** „Auf jedem periodischen Medienwerk sind zusätzlich die Anschrift des
  Medieninhabers und der Redaktion des Medienunternehmens sowie Name und Anschrift des Herausgebers
  anzugeben.“
* **§ 24 Abs 3 MedienG:** „In jedem wiederkehrenden elektronischen Medium sind der Name oder die Firma
  sowie die Anschrift des Medieninhabers und des Herausgebers anzugeben.“
* **§ 24 Abs 4 MedienG:** „Die Pflicht zur Veröffentlichung trifft den Medieninhaber.“
* **§ 25 Abs 1 Satz 1 MedienG:** „Der Medieninhaber jedes periodischen Mediums hat die in den Abs. 2
  bis 4 bezeichneten Angaben zu veröffentlichen.“
* **§ 25 Abs 1 Satz 4 MedienG:** „Auf einer Website sind diese Angaben ständig leicht und unmittelbar
  auffindbar zur Verfügung zu stellen.“
* **§ 25 Abs 2 Satz 1 MedienG:** „Anzugeben sind der Medieninhaber mit Namen oder Firma,
  Unternehmensgegenstand, Wohnort oder Sitz (Niederlassung) und den Namen der vertretungsbefugten
  Organe des Medieninhabers, im Falle des Bestehens eines Aufsichtsrates auch dessen Mitglieder.“
* **§ 25 Abs 3 MedienG:** „Ist eine nach den vorstehenden Bestimmungen anzugebende Person zugleich
  Inhaber eines anderen Medienunternehmens oder Mediendienstes, so müssen auch die Firma, der
  Unternehmensgegenstand und der Sitz dieses Unternehmens angeführt werden.“
* **§ 25 Abs 4 MedienG:** „Zu veröffentlichen ist ferner eine Erklärung über die grundlegende Richtung
  eines periodischen Druckwerks (Blattlinie) oder sonst eines periodischen Mediums.“
* **§ 25 Abs 5 MedienG:** „Für ein Medium im Sinne von § 1 Abs. 1 Z 5a lit. b und c, das keinen über
  die Darstellung des persönlichen Lebensbereichs oder die Präsentation des Medieninhabers
  hinausgehenden Informationsgehalt aufweist, der geeignet ist, die öffentliche Meinungsbildung zu
  beeinflussen, sind nur der Name oder die Firma, gegebenenfalls der Unternehmensgegenstand, sowie der
  Wohnort oder der Sitz des Medieninhabers anzugeben. Abs. 3 und 4 finden auf solche Medien keine
  Anwendung.“
* **§ 27 Abs 1 Z 1 MedienG:** „Eine Verwaltungsübertretung begeht und ist hiefür von der
  Bezirksverwaltungsbehörde […] mit Geldstrafe bis zu 20 000 Euro zu bestrafen, wer 1. der ihm
  obliegenden Pflicht zur Veröffentlichung eines Impressums oder der im § 25 Abs. 2 und 3 bezeichneten
  Angaben nicht oder nicht rechtzeitig nachkommt oder bei Veröffentlichung unrichtige oder
  unvollständige Angaben macht oder seine Auskunftspflicht verletzt“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "MedienG §25"` (4 Treffer) und `"MedienG §24"` (13 Treffer, zehn gesichtet),
Justiz:
* **RS0067533:** „Das Impressum soll die Medienkonsumenten darüber aufklären, wer hinter dem Medium
  steht; seine Angaben sollen aber auch den von einer Berichterstattung Betroffenen in die Lage
  versetzen, seine Ansprüche gegen die richtige Person zu richten und richtig zu adressieren.“ Das
  Modell zeigt das nur an den Angaben (Name, Anschrift), nicht an der Zweckauslegung.
* **RS0067510:** Die Pflicht zur Veröffentlichung des Impressums trifft nach dem Wortlaut des
  Gesetzes nur den Hersteller eines Medienwerkes, der Medieninhaber habe aber die erforderlichen
  Auskünfte zu erteilen. Der geltende § 24 Abs 4 nennt den Medieninhaber; der Rechtssatz betrifft
  offenbar eine frühere Fassung (nicht geprüft). Das Modell folgt dem geltenden Wortlaut
  (`impressumPflichtiger`).

## Befunde

* **Impressum für jedes Medienwerk, Offenlegung nur für periodische Medien (`impressum_ohne_offenlegung`):**
  Ein einmaliges Buch braucht ein Impressum (§ 24 Abs 1), aber keine Offenlegung (§ 25 Abs 1); ein
  periodisches Medienwerk beides.
* **Websites: Offenlegung, aber kein Impressum nach § 24 (`website_kein_impressum_nach_24`):** § 24 nennt
  Medienwerke und wiederkehrende elektronische Medien; eine Website ist nach § 1 Abs 1 Z 5a lit b ein
  periodisches elektronisches Medium und muss nach § 25 offenlegen. Im Modell ergibt § 24 für Websites
  und Rundfunk daher keine Impressumspflicht (`none`), nicht etwa „kein Impressum nötig“ (Hinweis:
  das Modell weiß es nach § 24 nicht; für den Diensteanbieter kommt § 5 ECG dazu, siehe
  `ECG/Informationspflichten.lean`).
* **Kleine Websites (`kleine_website_weniger_angaben`):** Eine Website ohne meinungsbildenden
  Informationsgehalt (zum Beispiel die private Homepage) muss nur Name oder Firma, gegebenenfalls
  Unternehmensgegenstand und Wohnort oder Sitz angeben; Blattlinie und Beteiligungen entfallen. Ob
  der Informationsgehalt „geeignet ist, die öffentliche Meinungsbildung zu beeinflussen“, ist ein
  Parameter. Rundfunkprogramme und periodische Medienwerke haben diese Erleichterung nie
  (`erleichterung_nur_website_und_wiederkehrend`).
* **Strafrahmen (`strafe_hoechstens`):** Verstöße kosten höchstens 20 000 Euro; sie betreffen nur
  Impressum und die Angaben nach § 25 Abs 2 und 3, nicht die Blattlinie nach Abs 4.

## Nicht modelliert

* Die Reichweite des Begriffs „Medium“ (§ 1 Abs 1 Z 1: „größerer Personenkreis“, „Massenherstellung“),
  wer Medieninhaber, Hersteller und Herausgeber ist (§ 1 Abs 1 Z 8 bis 10), und damit, ob ein
  Social-Media-Profil ein Medium ist.
* Die Beteiligungsangaben im Einzelnen (§ 25 Abs 2 Satz 2 bis 6), die Art der Veröffentlichung bei
  Medienwerken, Rundfunk (Teletext, Amtsblatt), wiederkehrenden elektronischen Medien (§ 25 Abs 1
  Satz 2 bis 5), das Inhaltsverzeichnis (§ 24 Abs 2 Satz 2), die gemeinsame Zurverfügungstellung mit
  den Angaben nach § 5 ECG (§ 24 Abs 4 Satz 2, § 25 Abs 1 Satz 6), der Verleger (§ 24 Abs 5),
  Auskunftspflicht, Rechtzeitigkeit, Zuständigkeit (§ 27 Abs 2), die Strafbemessung im Rahmen, die
  Verjährung und die Aufhebung der Z 3 durch BGBl. I Nr. 21/2026.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MedienG.Impressum

/-- Art des Mediums nach § 1 Abs 1 Z 3, 5 und 5a MedienG (stark vereinfacht). -/
inductive Medienart where
  /-- Nicht periodisches Medienwerk (zum Beispiel ein Buch, § 1 Abs 1 Z 3). -/
  | medienwerk
  /-- Periodisches Medienwerk (§ 1 Abs 1 Z 5). -/
  | periodischesMedienwerk
  /-- Wiederkehrendes elektronisches Medium (§ 1 Abs 1 Z 5a lit c, zum Beispiel ein Newsletter). -/
  | wiederkehrendElektronisch
  /-- Website (§ 1 Abs 1 Z 5a lit b). -/
  | website
  /-- Rundfunkprogramm (§ 1 Abs 1 Z 5a lit a). -/
  | rundfunk
  deriving DecidableEq, Repr

/-- Periodisches Medium (§ 1 Abs 1 Z 2): periodisches Medienwerk oder periodisches elektronisches
    Medium. -/
def periodisch : Medienart → Bool
  | .medienwerk => false
  | _ => true

/-- Die Angaben des Impressums (§ 24). -/
inductive ImpressumAngabe where
  | namenOderFirmaMedieninhaber
  | namenOderFirmaHersteller
  | verlagsort
  | herstellungsort
  | anschriftMedieninhaber
  | anschriftRedaktion
  | nameHerausgeber
  | anschriftHerausgeber
  deriving DecidableEq, Repr

/-- Wer zur Veröffentlichung verpflichtet ist (§ 24 Abs 4). -/
inductive Pflichtiger where
  | medieninhaber
  deriving DecidableEq, Repr

/-- § 24 Abs 4: Die Pflicht trifft den Medieninhaber. -/
def impressumPflichtiger : Pflichtiger := .medieninhaber

/-- § 24 Abs 1 bis 3 MedienG: das Impressum je nach Medienart. `none` heißt: § 24 sieht für diese
    Medienart kein Impressum vor (nicht: es ist erlaubt, keines zu haben; sondern: § 24 regelt es
    nicht, siehe die Offenlegung nach § 25). -/
def impressum : Medienart → Option (List ImpressumAngabe)
  | .medienwerk =>
      some [.namenOderFirmaMedieninhaber, .namenOderFirmaHersteller, .verlagsort, .herstellungsort]
  | .periodischesMedienwerk =>
      some [.namenOderFirmaMedieninhaber, .namenOderFirmaHersteller, .verlagsort, .herstellungsort,
        .anschriftMedieninhaber, .anschriftRedaktion, .nameHerausgeber, .anschriftHerausgeber]
  | .wiederkehrendElektronisch =>
      some [.namenOderFirmaMedieninhaber, .anschriftMedieninhaber, .nameHerausgeber,
        .anschriftHerausgeber]
  | .website => none
  | .rundfunk => none

/-- Die Angaben der Offenlegung (§ 25 Abs 2 bis 5, grob). -/
inductive OffenlegungAngabe where
  /-- Name oder Firma des Medieninhabers (Abs 2, Abs 5). -/
  | namenOderFirma
  /-- Unternehmensgegenstand (Abs 2; nach Abs 5 „gegebenenfalls“). -/
  | unternehmensgegenstand
  /-- Wohnort oder Sitz (Abs 2, Abs 5). -/
  | wohnortOderSitz
  /-- Namen der vertretungsbefugten Organe und Aufsichtsratsmitglieder (Abs 2 Satz 1). -/
  | organe
  /-- Eigentums-, Beteiligungs-, Anteils- und Stimmrechtsverhältnisse (Abs 2 Satz 2 bis 6). -/
  | beteiligungen
  /-- Andere Medienunternehmen der anzugebenden Personen (Abs 3). -/
  | andereMedienunternehmen
  /-- Erklärung über die grundlegende Richtung (Blattlinie, Abs 4). -/
  | blattlinie
  deriving DecidableEq, Repr

/-- § 25 Abs 1: Offenlegungspflichtig ist der Medieninhaber jedes periodischen Mediums. -/
def offenlegungspflichtig (m : Medienart) : Bool := periodisch m

/-- § 25 Abs 5 gilt nur für Medien nach § 1 Abs 1 Z 5a lit b und c (Website, wiederkehrendes
    elektronisches Medium). -/
def erleichterungMoeglich : Medienart → Bool
  | .website => true
  | .wiederkehrendElektronisch => true
  | _ => false

/-- § 25 Abs 2 bis 5 MedienG: die offenzulegenden Angaben. `meinungsbildend` ist der unbestimmte
    Begriff: Informationsgehalt, der über die Darstellung des persönlichen Lebensbereichs oder die
    Präsentation des Medieninhabers hinausgeht und geeignet ist, die öffentliche Meinungsbildung zu
    beeinflussen (Parameter). `none`: nicht offenlegungspflichtig (nicht periodisch). -/
def offenlegung (m : Medienart) (meinungsbildend : Bool) : Option (List OffenlegungAngabe) :=
  if !offenlegungspflichtig m then none
  else if erleichterungMoeglich m && !meinungsbildend then
    some [.namenOderFirma, .unternehmensgegenstand, .wohnortOderSitz]
  else
    some [.namenOderFirma, .unternehmensgegenstand, .wohnortOderSitz, .organe, .beteiligungen,
      .andereMedienunternehmen, .blattlinie]

/-- Ein einmaliges Medienwerk hat ein Impressum, aber keine Offenlegung; ein periodisches beides. -/
theorem impressum_ohne_offenlegung :
    (impressum .medienwerk).isSome = true ∧ offenlegung .medienwerk true = none ∧
    (impressum .periodischesMedienwerk).isSome = true ∧
    (offenlegung .periodischesMedienwerk true).isSome = true := by
  decide

/-- Für Websites und Rundfunk sieht § 24 kein Impressum vor, § 25 aber die Offenlegung. -/
theorem website_kein_impressum_nach_24 :
    impressum .website = none ∧ impressum .rundfunk = none ∧
    (offenlegung .website true).isSome = true ∧ (offenlegung .rundfunk true).isSome = true := by
  decide

/-- Eine Website ohne meinungsbildenden Gehalt legt weniger offen als eine meinungsbildende. -/
theorem kleine_website_weniger_angaben :
    offenlegung .website false = some [.namenOderFirma, .unternehmensgegenstand, .wohnortOderSitz] ∧
    ∃ l, offenlegung .website true = some l ∧ l.length = 7 := by
  refine ⟨by decide, ?_⟩
  exact ⟨_, rfl, rfl⟩

/-- Die Erleichterung des § 25 Abs 5 gibt es für Rundfunk und periodische Medienwerke nie, gleich
    wie gering der Informationsgehalt ist. -/
theorem erleichterung_nur_website_und_wiederkehrend (m : Medienart) (b : Bool)
    (h : m = .rundfunk ∨ m = .periodischesMedienwerk) :
    offenlegung m b = offenlegung m true := by
  rcases h with rfl | rfl <;> simp [offenlegung, erleichterungMoeglich, offenlegungspflichtig, periodisch]

/-- Nicht-Leerheit: alle fünf Medienarten, beide Ausgänge der Offenlegung. -/
example :
    offenlegung .medienwerk false = none ∧
    (offenlegung .wiederkehrendElektronisch false).isSome = true ∧
    offenlegung .wiederkehrendElektronisch false = offenlegung .website false ∧
    offenlegung .rundfunk false = offenlegung .rundfunk true := by
  decide

/-- Ergebnis zu § 27 Abs 1 Z 1 MedienG: Verwaltungsübertretung mit Höchststrafe, oder Tatbestand nicht
    erfüllt (nicht: „erlaubt“). -/
inductive Uebertretung where
  /-- Geldstrafe bis zu so vielen Euro (§ 27 Abs 1: 20 000). -/
  | geldstrafeBis (euro : Nat)
  /-- Der Tatbestand des § 27 Abs 1 Z 1 ist nach den Parametern nicht erfüllt. -/
  | tatbestandNichtErfuellt
  deriving DecidableEq, Repr

/-- § 27 Abs 1 Z 1: Impressum oder Angaben nach § 25 Abs 2 und 3 nicht, nicht rechtzeitig, unrichtig
    oder unvollständig veröffentlicht, obwohl eine Pflicht besteht. -/
def verwaltungsuebertretung (pflicht : Bool) (veroeffentlicht richtig vollstaendig rechtzeitig : Bool) :
    Uebertretung :=
  if pflicht && !(veroeffentlicht && richtig && vollstaendig && rechtzeitig) then .geldstrafeBis 20000
  else .tatbestandNichtErfuellt

/-- Die Höchststrafe beträgt nie mehr als 20 000 Euro. -/
theorem strafe_hoechstens (p v r vs rz : Bool) :
    ∀ e, verwaltungsuebertretung p v r vs rz = .geldstrafeBis e → e ≤ 20000 := by
  intro e h
  unfold verwaltungsuebertretung at h
  split at h <;> simp_all

/-- Nicht-Leerheit: beide Ausgänge. -/
example :
    verwaltungsuebertretung true true true true true = .tatbestandNichtErfuellt ∧
    verwaltungsuebertretung true false true true true = .geldstrafeBis 20000 ∧
    verwaltungsuebertretung false false false false false = .tatbestandNichtErfuellt := by
  decide

end AustrianLawLean.MedienG.Impressum
