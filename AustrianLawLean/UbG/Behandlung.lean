import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UbG.Geltung

/-!
# Medizinische Behandlung und Entscheidung des Gerichts (§§ 35, 36, 36a UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 35 (`NOR40245873`),
§ 36 (`NOR40245874`), § 36a (`NOR40245887`).

Zitate:
* **§ 35 UbG:**
  * § 35 Abs 1 Satz 1: „Der Patient darf nur nach den Grundsätzen und anerkannten Methoden der medizinischen Wissenschaft behandelt werden.“
  * § 35 Abs 1 Satz 2: „Diese Behandlung, sei sie auch nicht psychiatrischer Art, ist nur insoweit zulässig, als sie zu ihrem Zweck nicht außer Verhältnis steht.“
  * § 35 Abs 2: „Der Grund und die Bedeutung der medizinischen Behandlung sind, soweit dies möglich und seinem Wohl nicht abträglich ist, dem Patienten, weiters, wenn vorhanden, dem gewählten oder gesetzlichen Vertreter und auf Verlangen des Patientenanwalts auch diesem zu erläutern.“
  * § 35 Abs 3 Satz 1: „Hält der Arzt den Patienten für nicht entscheidungsfähig, so hat er sich nachweislich um die Beiziehung von Angehörigen, anderen nahestehenden Personen, Vertrauenspersonen und im Umgang mit Menschen in solchen schwierigen Lebenslagen besonders geübten Fachleuten zu bemühen, die den Patienten dabei unterstützen können, seine Entscheidungsfähigkeit zu erlangen.“
  * § 35 Abs 3 Satz 2: „Soweit der Patient aber zu erkennen gibt, dass er mit der beabsichtigten Beiziehung anderer Personen und der Weitergabe von medizinischen Informationen nicht einverstanden ist, hat der Arzt dies zu unterlassen.“
* **§ 36 UbG:**
  * § 36 Abs 1: „Soweit der Patient entscheidungsfähig ist, darf er nur mit seiner Einwilligung behandelt werden; eine besondere Heilbehandlung darf nur mit seiner schriftlichen Einwilligung durchgeführt werden.“
  * § 36 Abs 2: „Soweit der Patient nicht entscheidungsfähig ist und einen gewählten oder gesetzlichen Vertreter hat, darf er nur mit Zustimmung seines Vertreters behandelt werden; eine besondere Heilbehandlung darf nur mit schriftlicher Zustimmung des Vertreters durchgeführt werden.“
  * § 36 Abs 3: „Soweit der Patient nicht entscheidungsfähig ist und keinen gewählten oder gesetzlichen Vertreter hat, darf er ohne Einwilligung und Zustimmung behandelt werden; von der Behandlung ist unverzüglich der Patientenanwalt zu verständigen.“
* **§ 36a UbG:**
  * § 36a Abs 1 Satz 1: „Das Gericht hat vor einer Behandlung über deren Zulässigkeit zu entscheiden,“
  * § 36a Abs 1 Z 1: „wenn in den Fällen des § 36 Abs. 2 und 3 eine besondere Heilbehandlung vorgenommen werden soll,“
  * § 36a Abs 1 Z 2: „wenn in den Fällen des § 36 Abs. 2 der gewählte oder gesetzliche Vertreter der medizinischen Behandlung nicht zustimmt und dadurch dem Willen des Patienten nicht entspricht oder“
  * § 36a Abs 1 Z 3: „wenn der Patient dies nach entsprechender Belehrung verlangt sowie auf Verlangen seines Vertreters oder des Abteilungsleiters.“
  * § 36a Abs 2: „Erklärt das Gericht die Behandlung für zulässig, so ersetzt es im Fall des Abs. 1 Z 2 damit die Zustimmung des Vertreters“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (OGH): § 35: 13 Treffer, § 36: 24 Treffer, § 36a: 0 Treffer (auch die Volltextsuche nach „§ 36a UbG“: 0);
VwGH und VfGH zu §§ 35, 36, 36a: 0. Gelesen wurden die Sätze und OGH 7 Ob 168/18h. Sie sind zur alten Fassung.
* **RS0123594** (`ECLI:AT:OGH0002:2008:RS0123594`, 3Ob263/07h; 7Ob26/15x; 7Ob168/15d; 2015-11-19): »Jede Heilbehandlung, die an einem untergebrachten, nicht einsichtsfähigen und (in der Frage seiner Zustimmung zur Behandlung) nicht vertretenen Kranken vorgenommen wird, unterliegt der gerichtlichen Kontrolle nach den §§35ff UbG.« — zur alten Fassung.
* **RS0130547** (`ECLI:AT:OGH0002:2015:RS0130547`, 7Ob168/15d; 7Ob14/21s; 2021-02-24): »Der Begriff „Heilbehandlung“ umfasst nicht nur unmittelbar therapeutische, sondern auch diagnostische und physikalische Maßnahmen, wie etwa eine Blutabnahme. Die Wortfolge „nicht gegen den Willen“ in § 36 UbG bedeutet, dass eine ausdrückliche oder schlüssige Zustimmung des einsichts‑ oder urteilsfähigen Kranken zur Heilbehandlung vorliegen muss. Sind weder psychiatrische Behandlungen noch Behandlungen der psychiatrischen Anlasskrankheit vom Unterbringungsgericht im Verfahren nach §§ 35 ff UbG zu überprüfen, dann ist die nachträgliche Prüfung der Zulässigkeit der Heilbehandlung auf die Frage der Zustimmung zur gewählten Behandlung beschränkt. Die Prüfung und Feststellung der fehlenden Zustimmung zu einem innerhalb dieser Behandlung gesetzten einzelnen Behandlungsschritt ist hingegen nicht zulässig.« — zur alten Fassung; die geltende Fassung verlangt bei entscheidungsfähigen Personen die Einwilligung.
* **RS0076093** (`ECLI:AT:OGH0002:1994:RS0076093`, 4Ob549/94; 6Ob546/95; 6Ob2117/96h; 7Ob17/97v; 3Ob263/07h; 6Ob62/10a; 7Ob26/15x; 7Ob168/15d; 7Ob154/19a; 7Ob199/19v; 2020-01-22): »Das Gesetz definiert den Begriff der "besonderen Heilbehandlung" nicht. Behandlungen, die die körperliche Integrität des Betroffenen in besonderer Weise beeinträchtigen, wie etwa "Elektroschocks", werden in diesem Sinn als "besondere Heilbehandlung" anzusehen sein. Bei Behandlungen, mit denen Persönlichkeitsveränderungen verbunden sind, wird zu unterscheiden sein: Behandlungen, die auf die Heilung (und damit die Veränderung) der kranken Persönlichkeit selbst abzielen, werden nicht schlechthin "besondere Heilbehandlungen" sein. Wenn eine Behandlung aber über das Ziel einer solchen Heilung hinaus - vorübergehende oder dauernde - Veränderungen der Persönlichkeit des Kranken, andere erhebliche Nebenwirkungen oder sonst schwerwiegende Beeinträchtigungen der körperlichen oder psychischen Verfassung nach sich zieht, wird eine "besondere Heilbehandlung" vorliegen. Nach diesen Grundsätzen wird auch der Einsatz der Psychopharmaka, insbesondere der Neuroleptika, vor allem durch "Depotinjektion", zu beurteilen sein.« — zur alten Fassung.
* **RS0132534** (`ECLI:AT:OGH0002:2019:RS0132534`, 7Ob168/18h; 2019-01-30): »Die Bestimmung des § 36 Abs 2 UbG, wonach die Behandlung nicht einsichtsfähiger Personen nicht gegen den Willen des Vertreters vorgenommen werden darf, bedeutet keine vorbehaltlose Beachtlichkeit des Vertreterwillens. Einer missbräuchlichen Ausübung des Personensorgerechts kann auch gegenüber untergebrachten Personen keine endgültige Wirksamkeit zukommen. Vielmehr ist auch hier die Behandlung aufgrund der Notfallsregelung des § 37 UbG im Sinn des § 283 Abs 3 ABGB zulässig.« — zur alten Fassung.
* **RS0135505** (`ECLI:AT:OGH0002:2025:RS0135505`, 7Ob78/25h; 2025-06-25): »Die aus der Beachtung einer Patientenverfügung resultierende ernstliche und erhebliche Fremdgefährdung hat nicht die (Teil-)Unwirksamkeit der betreffenden Patientenverfügung zur Folge. Vielmehr führt die in einem solchen Fall vorzunehmende Abwägung zwischen dem Recht des Patienten auf Selbstbestimmung und dem Recht dritter Personen auf körperliche Unversehrtheit als widerstreitende Grundrechte dazu, dass eine wirksame Patientenverfügung bei ernstlicher und erheblicher Fremdgefährdung zugunsten des Schutzes anderer Personen im konkreten Fall unangewendet zu bleiben hat.« — zur alten Fassung.

## Spannungen

### Wann der Eilfall vorgeht

`Behandlungsfall.eilfall`: § 37 (unaufschiebbare Behandlung) ist Paket 2; liegt ein Eilfall vor, gibt `zustimmung` die Antwort „§ 37“ und
prüft die §§ 36 und 36a nicht.

### Wirkung der Verweigerung des Vertreters

`gericht`: § 36a Abs 1 Z 2 verlangt neben der Verweigerung, dass der Vertreter „dadurch dem Willen des Patienten nicht entspricht“. Ob das
so ist, ist eine Wertung. Zum alten Recht OGH RS0132534: Der Wille des Vertreters ist nicht unbedingt bindend.

### Vergleich mit § 252 bis § 254 ABGB

Im ABGB (`ABGB.ErwachsenenschutzBehandlung`) entscheidet bei Entscheidungsfähigkeit die Person selbst, und bei einer Ablehnung des Vertreters
entscheidet das Gericht. Das UbG folgt demselben Grundsatz, verlangt aber bei besonderer Heilbehandlung nicht entscheidungsfähiger Personen
zusätzlich die vorherige Entscheidung des Gerichts (§ 36a Abs 1 Z 1). § 158 StVG betrifft die Anstalten und nicht die Einwilligung.

## Befunde

**Annahmen:**

* **Entscheidungsfähigkeit** und **besondere Heilbehandlung** (§ 2 Abs 3 Z 15) sind Eingaben.
* **§ 35 Abs 2** nennt Patient, gewählten oder gesetzlichen Vertreter und auf Verlangen den Patientenanwalt. Ob „auf Verlangen“ auch für den
  Vertreter gilt, ist nach der Stellung im Satz nicht so gelesen.
* **§ 36a Abs 1 Z 1 bis 3:** Z 1 und Z 2 verlangen einen Fall des § 36 Abs 2 (Z 1 auch Abs 3); Z 3 („wenn der Patient dies … verlangt sowie
  auf Verlangen seines Vertreters oder des Abteilungsleiters“) gilt für jede Behandlung; das Verlangen des Patienten nur nach Belehrung.
* **Nur die neue Fassung:** § 35 und § 36 (§ 42 Abs 5 Z 2), § 36a (Z 2 und Z 3, siehe `UbG.Geltung`).

## Nicht modelliert

* @nicht-modelliert p35/abs1/satz1: „nur nach den Grundsätzen und anerkannten Methoden der medizinischen Wissenschaft“ ist eine
  Fachfrage der Medizin.
* Unaufschiebbare Behandlung (§ 37), Paket 2; die alten Fassungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35–36a UbG (Einwilligung, Zustimmung, Gericht) | `ubgBehandlung_faehig_nie_ohne_einwilligung`, `ubgBehandlung_ohne_vertreter_anwalt`, `ubgBehandlung_besondere_gericht`, `ubgBehandlung_gericht_nicht_bei_faehig`, `ubgBehandlung_beispiele`

namespace AustrianLawLean.UbG.Behandlung

open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 35 Abs 1 Satz 2: Die Behandlung ist nur insoweit zulässig, als sie zu ihrem Zweck nicht außer Verhältnis steht.

    @key 10002936/p35/abs1/satz2 -/
def verhaeltnis (l : Lage) (nichtAusserVerhaeltnis : Wertung) : Zeitlich Wertung :=
  anwenden .ereignis l nichtAusserVerhaeltnis

/-- Wem Grund und Bedeutung zu erläutern sind. -/
structure Erlaeuterung where
  /-- Dem Patienten. -/
  patient : Wertung
  /-- Dem gewählten oder gesetzlichen Vertreter. -/
  vertreter : Bool
  /-- Dem Patientenanwalt. -/
  patientenanwalt : Bool
  deriving DecidableEq, Repr

/-- § 35 Abs 2 UbG: dem Patienten, soweit möglich und seinem Wohl nicht abträglich; dem Vertreter, wenn vorhanden; dem Patientenanwalt auf
    dessen Verlangen.

    @key 10002936/p35/abs2 -/
def erlaeuterung (l : Lage) (moeglich wohlAbtraeglich : Wertung) (vertreter anwaltVerlangt : Bool) : Zeitlich Erlaeuterung :=
  anwenden .ereignis l ⟨Wertung.und moeglich (Wertung.nicht wohlAbtraeglich), vertreter, anwaltVerlangt⟩

/-- § 35 Abs 3: Was der Arzt zur Unterstützung tun muss. -/
inductive Unterstuetzung where
  /-- Sich nachweislich um die Beiziehung bemühen. -/
  | bemuehen
  /-- Unterlassen: Die Person ist nicht einverstanden. -/
  | unterlassen
  /-- § 35 Abs 3 verlangt nichts: Die Person wird für entscheidungsfähig gehalten. -/
  | nichtGeboten
  deriving DecidableEq, Repr

/-- § 35 Abs 3 UbG.

    @key 10002936/p35/abs3/satz1
    @key 10002936/p35/abs3/satz2 -/
def unterstuetzung (l : Lage) (arztHaeltNichtEntscheidungsfaehig nichtEinverstanden : Bool) : Zeitlich Unterstuetzung :=
  anwenden .ereignis l
    (if arztHaeltNichtEntscheidungsfaehig = false then .nichtGeboten
    else if nichtEinverstanden = true then .unterlassen else .bemuehen)

/-- Die Tatsachen für §§ 36 und 36a. -/
structure Behandlungsfall where
  /-- § 37: unaufschiebbar. -/
  eilfall : Bool
  /-- Die Person ist entscheidungsfähig. -/
  entscheidungsfaehig : Bool
  /-- Besondere Heilbehandlung (§ 2 Abs 3 Z 15). -/
  besondere : Bool
  /-- Es gibt einen gewählten oder gesetzlichen Vertreter. -/
  vertreter : Bool
  deriving DecidableEq, Repr

/-- Wessen Erklärung die Behandlung braucht (§ 36). -/
inductive Zustimmung where
  /-- Unaufschiebbar: § 37. -/
  | paragraf37
  /-- Einwilligung des Patienten. -/
  | einwilligung (schriftlich : Bool)
  /-- Zustimmung des Vertreters. -/
  | vertreterZustimmung (schriftlich : Bool)
  /-- Ohne Einwilligung und Zustimmung; der Patientenanwalt ist unverzüglich zu verständigen. -/
  | ohneMitVerstaendigung
  deriving DecidableEq, Repr

/-- § 36 UbG.

    @key 10002936/p36/abs1
    @key 10002936/p36/abs2
    @key 10002936/p36/abs3 -/
def zustimmung (l : Lage) (f : Behandlungsfall) : Zeitlich Zustimmung :=
  anwenden .ereignis l
    (if f.eilfall = true then .paragraf37
    else if f.entscheidungsfaehig = true then .einwilligung f.besondere
    else if f.vertreter = true then .vertreterZustimmung f.besondere
    else .ohneMitVerstaendigung)

/-- Die Anlässe des § 36a Abs 1. -/
structure Anlass where
  /-- Z 2: Der Vertreter stimmt nicht zu. -/
  vertreterStimmtNichtZu : Bool
  /-- Z 2: Er entspricht dadurch nicht dem Willen des Patienten. -/
  nichtDemWillenDesPatienten : Wertung
  /-- Z 3: Der Patient verlangt es nach Belehrung. -/
  patientVerlangtNachBelehrung : Bool
  /-- Z 3: Der Vertreter oder der Abteilungsleiter verlangt es. -/
  vertreterOderAbteilungsleiterVerlangt : Bool
  deriving DecidableEq, Repr

/-- Die drei Ziffern des § 36a Abs 1. -/
def gerichtZiffern (f : Behandlungsfall) (a : Anlass) : Wertung :=
  let abs2 := !f.entscheidungsfaehig && f.vertreter
  let abs2oder3 := !f.entscheidungsfaehig
  Wertung.oder (Wertung.ofBool (abs2oder3 && f.besondere))
    (Wertung.oder (Wertung.und (Wertung.ofBool (abs2 && a.vertreterStimmtNichtZu)) a.nichtDemWillenDesPatienten)
      (Wertung.ofBool (a.patientVerlangtNachBelehrung || a.vertreterOderAbteilungsleiterVerlangt)))

/-- § 36a Abs 1 UbG: Ob das Gericht vor der Behandlung zu entscheiden hat. Im Eilfall nicht (§ 37).

    @key 10002936/p36a/abs1/satz1
    @key 10002936/p36a/abs1/z1
    @key 10002936/p36a/abs1/z2
    @key 10002936/p36a/abs1/z3 -/
def gericht (l : Lage) (f : Behandlungsfall) (a : Anlass) : Zeitlich Wertung :=
  anwenden .beides l (if f.eilfall = true then .nein else gerichtZiffern f a)

/-- § 36a Abs 2 UbG: Erklärt das Gericht die Behandlung im Fall der Z 2 für zulässig, ersetzt es die Zustimmung.

    @key 10002936/p36a/abs2 -/
def ersetztZustimmung (l : Lage) (zulaessigErklaert fallDerZiffer2 : Bool) : Zeitlich Bool :=
  anwenden .beides l (zulaessigErklaert && fallDerZiffer2)

/-- § 36 Abs 1: Eine entscheidungsfähige Person wird außerhalb des Eilfalls nie ohne ihre Einwilligung behandelt; bei besonderer
    Heilbehandlung schriftlich. -/
theorem ubgBehandlung_faehig_nie_ohne_einwilligung (b v : Bool) :
    zustimmung Geltung.neu ⟨false, true, b, v⟩ = .geprueft (.einwilligung b) := rfl

/-- § 36 Abs 3: Ohne Entscheidungsfähigkeit und ohne Vertreter wird behandelt und der Patientenanwalt verständigt. -/
theorem ubgBehandlung_ohne_vertreter_anwalt (b : Bool) :
    zustimmung Geltung.neu ⟨false, false, b, false⟩ = .geprueft .ohneMitVerstaendigung := rfl

/-- § 36a Abs 1 Z 1: Eine besondere Heilbehandlung ohne Entscheidungsfähigkeit braucht immer die vorherige Entscheidung des Gerichts. -/
theorem ubgBehandlung_besondere_gericht (v : Bool) (a : Anlass) :
    gericht Geltung.neu ⟨false, false, true, v⟩ a = .geprueft .ja := by
  cases v <;> cases a with | mk s n p t => cases s <;> cases n <;> cases p <;> cases t <;> decide

/-- § 36a Abs 1: Bei entscheidungsfähiger Person entscheidet das Gericht nur auf Verlangen. -/
theorem ubgBehandlung_gericht_nicht_bei_faehig (b v s : Bool) (w : Wertung) :
    gericht Geltung.neu ⟨false, true, b, v⟩ ⟨s, w, false, false⟩ = .geprueft .nein := by
  cases b <;> cases v <;> cases s <;> cases w <;> decide

/-- §§ 35 bis 36a: Beispiele. -/
theorem ubgBehandlung_beispiele :
    zustimmung Geltung.neu ⟨false, false, true, true⟩ = .geprueft (.vertreterZustimmung true) ∧
    zustimmung Geltung.neu ⟨true, true, true, true⟩ = .geprueft .paragraf37 ∧
    gericht Geltung.neu ⟨false, false, false, true⟩ ⟨true, .ja, false, false⟩ = .geprueft .ja ∧
    gericht Geltung.neu ⟨false, false, false, true⟩ ⟨true, .offen, false, false⟩ = .geprueft .offen ∧
    gericht Geltung.neu ⟨false, false, false, false⟩ ⟨true, .ja, false, false⟩ = .geprueft .nein ∧
    gericht Geltung.neu ⟨false, false, false, true⟩ ⟨false, .nein, false, true⟩ = .geprueft .ja ∧
    gericht Geltung.neu ⟨true, false, true, true⟩ ⟨true, .ja, true, true⟩ = .geprueft .nein ∧
    ersetztZustimmung Geltung.neu true true = .geprueft true ∧ ersetztZustimmung Geltung.neu true false = .geprueft false ∧
    verhaeltnis Geltung.neu .offen = .geprueft .offen ∧
    erlaeuterung Geltung.neu .ja .nein true false = .geprueft ⟨.ja, true, false⟩ ∧
    erlaeuterung Geltung.neu .ja .ja false true = .geprueft ⟨.nein, false, true⟩ ∧
    unterstuetzung Geltung.neu true true = .geprueft .unterlassen ∧ unterstuetzung Geltung.neu false true = .geprueft .nichtGeboten ∧
    unterstuetzung Geltung.neu true false = .geprueft .bemuehen := by
  decide

end AustrianLawLean.UbG.Behandlung
