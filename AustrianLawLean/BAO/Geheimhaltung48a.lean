import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abgabenrechtliche Geheimhaltung und Grundlagen der Datenverarbeitung (§§ 48a bis 48d BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 48a (`NOR40271071`), § 48b (`NOR40271072`), § 48c (`NOR40271073`), § 48d (`NOR40271074`), Gesetzesnummer `10003940`. Die §§ 48a bis 48d gelten in dieser Fassung seit 1. September 2025
(§ 323 Abs 85); davor § 48a `NOR40230895`. § 48c Abs 11 gilt ab 1. Jänner 2027 (§ 323 Abs 92).

Zitate:
* **§ 48a Abs 1 Satz 1:** „Im Zusammenhang mit der Durchführung von Abgabenverfahren, Tabakmonopolverfahren, Finanzstrafverfahren und
  abgabenrechtlichen Verwaltungsstrafverfahren besteht die Pflicht zur abgabenrechtlichen Geheimhaltung personenbezogener Daten.“
* **§ 48a Abs 1 Satz 2:** „Daten, die sich auf juristische Personen oder auf Personenvereinigungen (Personengemeinschaften) beziehen, sind für
  Zwecke dieser Bestimmung wie personenbezogene Daten zu behandeln.“
* **§ 48a Abs 3 Satz 1:** „Eine Person, die weder Beamter noch ehemaliger Beamter im Sinn des Abs. 2 ist und an einem der in Abs. 1 angeführten
  Verfahren mitwirkt, verletzt diese Pflicht, wenn sie der Öffentlichkeit unbekannte personenbezogene Daten, die ihr ausschließlich aufgrund
  dieses Verfahrens anvertraut wurden oder zugänglich geworden sind, unzulässigerweise offenbart oder verwertet.“
* **§ 48a Abs 4 Satz 1:** „Zulässig ist die Offenbarung oder Verwertung von personenbezogenen Daten, die durch die abgabenrechtliche
  Geheimhaltungspflicht geschützt sind, insoweit, als sie der Durchführung eines der in Abs. 1 angeführten Verfahren dient oder sonst eine
  datenschutzrechtliche Grundlage für die zur Offenbarung oder Verwertung erforderliche Datenverarbeitung vorliegt.“
* **§ 48a Abs 4 Satz 3:** „Die Offenbarung oder Verwertung von personenbezogenen Daten gegenüber Verwaltungsbehörden oder Gerichten, die weder in
  Erfüllung einer rechtlichen Verpflichtung noch im lebenswichtigen Interesse des Betroffenen oder mit seiner Zustimmung erfolgt, ist nur
  zulässig, wenn die Verwaltungsbehörde oder das Gericht bei der Ermittlung des Sachverhaltes von Amts wegen vorzugehen hat.“
* **§ 48b Abs 1:** „Die ganz oder teilweise automatisierte sowie die nichtautomatisierte Verarbeitung personenbezogener Daten durch eine
  Abgabenbehörde ist zulässig, wenn sie für Zwecke der Abgabenerhebung oder sonst zur Erfüllung ihrer Aufgaben oder in Ausübung öffentlicher
  Gewalt, die ihr übertragen wurde, erforderlich ist.“
* **§ 48c Abs 1:** „Die Abgabenbehörden sind verpflichtet, von ihnen aufgegriffene Umstände über Personen, die unter § 4 Abs. 4 des Allgemeinen
  Sozialversicherungsgesetzes – ASVG, BGBl. Nr. 189/1955, fallen könnten, im Wege des Austausches von Nachrichten für Zwecke der Durchführung des
  Versicherungs-, Melde- und Beitragswesens der Österreichischen Gesundheitskasse mitzuteilen.“
* **§ 48d:** „Für Landes- und Gemeindeabgaben gilt § 48c Abs. 1 und 5 bis 8 nicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH über „BAO §48a“ und VwGH (`ris.py judikatur "BAO §48a" --gericht Vwgh`, die ersten zehn) gelesen; Rechtssätze zur früheren Fassung sind so
bezeichnet.

* **OGH RS0115737** (`ECLI:AT:OGH0002:2001:RS0115737`): »§ 48a BAO ist als Schutznorm im Sinne des § 1311 ABGB zu werten.« (frühere Fassung)
* **OGH RS0115738** (`ECLI:AT:OGH0002:2001:RS0115738`): »Anders als die meisten strafrechtlichen Vorschriften verbietet § 48a BAO bereits die
  abstrakte Gefährdung und nicht bloß die konkrete Gefährdung eines Guts.« (frühere Fassung)
* **OGH RS0122999** (`ECLI:AT:OGH0002:2008:RS0122999`): Als öffentlich bekannt gelten Umstände, die einem nicht umgrenzten Personenkreis schon
  zugänglich sind. Zum Merkmal ‚unbekannt‘ (frühere Fassung, gleiche Wortfolge).
* **OGH RS0122998** (`ECLI:AT:OGH0002:2008:RS0122998`): zur Veröffentlichung von Akteninhalten nach öffentlicher Vernehmung im
  Untersuchungsausschuss (frühere Fassung).
* **OGH RS0053233** (`ECLI:AT:OGH0002:1988:RS0053233`): Die Aufklärung gerichtlich strafbarer Handlungen liegt im zwingenden öffentlichen Interesse
  (frühere Fassung, lit b).
* **OGH RS0053232** (`ECLI:AT:OGH0002:1983:RS0053232`): Die Offenbarung von Vorstrafen eines Angestellten wegen Finanzvergehen liegt nicht im
  zwingenden öffentlichen Interesse (frühere Fassung).
* **OGH RS0053234** (`ECLI:AT:OGH0002:1989:RS0053234`): Zeugen sagen im Finanzstrafverfahren aus (§ 208 FinStrG).
* **OGH RS0118338** (`ECLI:AT:OGH0002:2003:RS0118338`): Zweck der Geheimhaltung im Finanzstrafverfahren (Disziplinarsache, frühere Fassung).
* **VwGH 94/15/0015** (`ECLI:AT:VWGH:1997:1994150015.X07`): »Als "zwingend" iSd § 48a Abs 4 lit b BAO ist ein öffentliches Interesse anzusehen,
  wenn der zur Wahrung der öffentlichen Aufgabe Berufene ohne die betreffende Mitteilung außerstande wäre, die ihm übertragenen Aufgaben zu
  erfüllen.« (frühere Fassung)
* **VwGH 94/16/0275** (`ECLI:AT:VWGH:1995:1994160275.X02`): Die Akteneinsicht des Haftungspflichtigen scheitert nicht an der Geheimhaltung
  (frühere Fassung, lit a).
* **VwGH 91/13/0249** (`ECLI:AT:VWGH:1993:1991130249.X04`): »Eine Verschwiegenheitspflicht besteht grundsätzlich auch gegenüber Personen, denen
  selbst wieder eine Verschwiegenheitspflicht obliegt«.

Nicht abgefragt: VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 48a Abs 4 Satz 1 sagt, wann die Offenbarung zulässig ist. Das Modell liest die Aufzählung als abschließend (‚insoweit, als‘).

## Befunde

* **Befund:** Auch Daten über Gesellschaften sind geschützt (`bao_gesellschaftsdaten`).
* **Befund:** Vor einer Behörde oder einem Gericht ohne rechtliche Pflicht, ohne lebenswichtiges Interesse, ohne Zustimmung darf nur ausgesagt
  werden, wenn diese von Amts wegen ermitteln muss (`bao_vor_behoerde`).

**Annahmen:** Die datenschutzrechtliche Grundlage und die Erforderlichkeit sind Wertungen; der Tag der Offenbarung entscheidet über die Fassung.

## Nicht modelliert

* Die Strafe für die Verletzung (§ 251 FinStrG), die Akteneinsicht (§ 90), Behörden-Beistand und die Übermittlung nach anderen Gesetzen.

## Stellen

@nicht-modelliert p48a/abs2/satz1: Aufzählung im nachfolgenden Satz (`verletzung`).
@nicht-modelliert p48a/abs3/satz2: Beispiel (‚insbesondere‘) der mitwirkenden Person.
@nicht-modelliert p48a/abs4/satz2: Beispiel (IFG) für eine datenschutzrechtliche Grundlage.
@nicht-modelliert p48c/abs3: Verarbeitung zu Schulungen: Befugnis ohne Rechtsfolge für Beteiligte.
@nicht-modelliert p48c/abs4: Nutzung des Prüfservice der RTR: organisatorisch.
@nicht-modelliert p48c/abs6: Übermittlung an Finanzstrafbehörden und zur Zustellung (vbPK): organisatorisch.
@nicht-modelliert p48c/abs9: Verarbeitung für die Verständigung nach § 10 IFG: Verweis auf das IFG.
@nicht-modelliert p48c/abs10: Verarbeitung zur Vorbereitung eines Rechtsetzungsverfahrens: organisatorisch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48a bis 48d BAO, OGH RS0115737, VwGH 94/15/0015 | `bao_gesellschaftsdaten`, `bao_vor_behoerde`, `bao_fma_amtshilfe`

namespace AustrianLawLean.BAO.Geheimhaltung48a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Geheimhaltung (§ 48a) -/

/-- Wessen Daten. -/
inductive Daten where
  /-- Eine natürliche Person. -/
  | natuerlich
  /-- Juristische Person oder Personenvereinigung. -/
  | juristischeOderGemeinschaft
  /-- Keine personenbezogenen Daten. -/
  | anonym
  deriving DecidableEq, Repr

/-- § 48a Abs 1 Satz 1 und 2: Stehen die Daten aus einem der genannten Verfahren unter Geheimhaltung?
    @key p48a/abs1/satz1, p48a/abs1/satz2 -/
def geschuetzt (verfahrenNachAbs1 : Bool) (d : Daten) : Bool :=
  verfahrenNachAbs1 && decide (d ≠ .anonym)

/-- Die Art, in der jemand mit den Daten zu tun hat. -/
inductive Person where
  /-- Beamter oder ehemaliger Beamter (§ 74 Abs 1 Z 4 StGB). -/
  | beamter
  /-- Jemand anderer, der an einem Verfahren mitwirkt. -/
  | mitwirkend
  /-- Jemand ohne Mitwirkung. -/
  | sonst
  deriving DecidableEq, Repr

/-- Was offenbart oder verwertet wird. -/
inductive Gegenstand where
  /-- Der Öffentlichkeit unbekannte Daten, anvertraut ausschließlich kraft Amtes bzw. aufgrund des Verfahrens. -/
  | unbekannteDaten
  /-- Der Inhalt von Akten (Abs 2 Z 2). -/
  | akteninhalt
  /-- Verlauf der Beratung und Abstimmung (Abs 2 Z 3). -/
  | beratung
  /-- Allgemein bekannte Daten. -/
  | oeffentlichBekannt
  deriving DecidableEq, Repr

/-- § 48a Abs 2 und 3: Wird die Pflicht verletzt? `unzulaessig`: die Offenbarung ist nicht nach Abs 4 zulässig. `none`: § 48a nennt
    die Person nicht.
    @key p48a/abs2/z1, p48a/abs2/z2, p48a/abs2/z3, p48a/abs2/s1, p48a/abs3/satz1 -/
def verletzung (p : Person) (g : Gegenstand) (unzulaessig : Bool) : Option Bool :=
  match p with
  | .beamter => some (unzulaessig && decide (g ≠ .oeffentlichBekannt))
  | .mitwirkend => some (unzulaessig && decide (g = .unbekannteDaten))
  | .sonst => none

/-- Die Merkmale einer Offenbarung (Abs 4 seit 1. September 2025, davor Abs 4 lit a bis d). -/
structure Offenbarung where
  /-- Tag der Offenbarung. -/
  tag : Datum
  /-- Dient der Durchführung eines Verfahrens nach Abs 1. -/
  verfahrenDient : Bool
  /-- Eine datenschutzrechtliche Grundlage (neue Fassung). -/
  datenschutzGrundlage : Wertung
  /-- Gegenüber einer Verwaltungsbehörde oder einem Gericht. -/
  anBehoerde : Bool
  /-- In Erfüllung einer rechtlichen Verpflichtung. -/
  pflicht : Bool
  /-- Im lebenswichtigen Interesse des Betroffenen. -/
  lebenswichtig : Bool
  /-- Mit Zustimmung des Betroffenen. -/
  zustimmung : Bool
  /-- Die Behörde oder das Gericht hat von Amts wegen zu ermitteln. -/
  vonAmtsWegen : Bool
  /-- Alte Fassung lit b: zwingendes öffentliches Interesse (VwGH 94/15/0015: ohne Mitteilung unerfüllbare Aufgabe). -/
  zwingendesInteresse : Wertung
  /-- Alte Fassung lit c: ein schutzwürdiges Interesse liegt offensichtlich nicht vor. -/
  keinSchutzinteresse : Bool
  deriving DecidableEq, Repr

/-- § 48a Abs 4 in der Fassung seit 1. September 2025.
    @key p48a/abs4/satz1, p48a/abs4/satz3 -/
def zulaessigNeu (o : Offenbarung) : Wertung :=
  let grund := Wertung.oder (if o.verfahrenDient then .ja else .nein) o.datenschutzGrundlage
  let behoerde := if !o.anBehoerde || o.pflicht || o.lebenswichtig || o.zustimmung || o.vonAmtsWegen then .ja else .nein
  Wertung.und grund behoerde

/-- § 48a Abs 4 lit a bis c der Fassung bis 31. August 2025 (lit d, § 48b Abs 2 bis 4 a. F., ist nicht gerechnet). -/
def zulaessigAlt (o : Offenbarung) : Wertung :=
  Wertung.oder (if o.verfahrenDient || o.pflicht || o.zustimmung || o.keinSchutzinteresse then .ja else .nein) o.zwingendesInteresse

/-- § 48a Abs 4: die Fassung am Tag der Offenbarung. -/
def zulaessig (o : Offenbarung) : Wertung :=
  if Datum.lt o.tag ⟨2025, 9, 1⟩ then zulaessigAlt o else zulaessigNeu o

/-- Beispiel: Offenbarung ohne jeden Grund an eine Privatperson. -/
def musterOffenbarung : Offenbarung := ⟨⟨2026, 3, 1⟩, false, .nein, false, false, false, false, false, .nein, false⟩

theorem bao_vor_behoerde :
    zulaessig { musterOffenbarung with verfahrenDient := true } = .ja ∧
    zulaessig { musterOffenbarung with verfahrenDient := true, anBehoerde := true } = .nein ∧
    zulaessig { musterOffenbarung with verfahrenDient := true, anBehoerde := true, vonAmtsWegen := true } = .ja ∧
    zulaessig { musterOffenbarung with datenschutzGrundlage := .ja, anBehoerde := true, pflicht := true } = .ja ∧
    zulaessig { musterOffenbarung with datenschutzGrundlage := .ja, anBehoerde := true, zustimmung := true } = .ja ∧
    zulaessig { musterOffenbarung with datenschutzGrundlage := .ja, anBehoerde := true, lebenswichtig := true } = .ja ∧
    zulaessig { musterOffenbarung with datenschutzGrundlage := .offen } = .offen ∧
    zulaessig musterOffenbarung = .nein := by decide

theorem bao_fruehere_fassung :
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, zwingendesInteresse := .ja } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 9, 1⟩, zwingendesInteresse := .ja } = .nein ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, zwingendesInteresse := .offen } = .offen ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, keinSchutzinteresse := true } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, verfahrenDient := true } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, pflicht := true } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, zustimmung := true } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩ } = .nein := by decide

theorem bao_gesellschaftsdaten :
    geschuetzt true .juristischeOderGemeinschaft = true ∧ geschuetzt true .natuerlich = true ∧
    geschuetzt true .anonym = false ∧ geschuetzt false .natuerlich = false ∧
    verletzung .beamter .akteninhalt true = some true ∧ verletzung .beamter .oeffentlichBekannt true = some false ∧
    verletzung .beamter .unbekannteDaten false = some false ∧ verletzung .beamter .beratung true = some true ∧
    verletzung .mitwirkend .unbekannteDaten true = some true ∧ verletzung .mitwirkend .akteninhalt true = some false ∧
    verletzung .sonst .unbekannteDaten true = none := by decide

/-! ## Datenverarbeitung (§§ 48b bis 48d) -/

/-- Die Deckung einer Verarbeitung durch § 48b. -/
inductive Grundlage where
  /-- Auf diese Grundlage gestützt zulässig. -/
  | gedeckt
  /-- § 48b trägt die Verarbeitung nicht (andere Grundlagen nicht geprüft). -/
  | nichtNach48b
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48b Abs 1 und 2: besondere Kategorien (Art 9 Abs 1 DSGVO) brauchen zusätzlich ein erhebliches öffentliches Interesse.
    @key p48b/abs1, p48b/abs2 -/
def verarbeitung (erforderlich erheblichesInteresse : Wertung) (besondereKategorie : Bool) : Grundlage :=
  match (if besondereKategorie then Wertung.und erforderlich erheblichesInteresse else erforderlich) with
  | .ja => .gedeckt
  | .nein => .nichtNach48b
  | .offen => .offen

/-- § 48c Abs 1 und 2 mit § 48d: Pflicht zur Mitteilung an die ÖGK und Berechtigung zur Verständigung anderer Behörden. `landesabgabe`:
    Die Behörde erhebt Landes- oder Gemeindeabgaben (dann gilt Abs 1 nicht).
    @key p48c/abs1, p48d -/
def oegkMitteilungPflicht (landesabgabe koennteUnterParagraph4Abs4 : Bool) : Bool := !landesabgabe && koennteUnterParagraph4Abs4

/-- § 48c Abs 2: Bei begründetem Verdacht auf Übertretungen „insbesondere“ der genannten Rechtsgebiete dürfen die Behörden
    verständigen (Befugnis).
    @key p48c/abs2 -/
def darfVerstaendigen (begruendeterVerdacht : Bool) : Bool := begruendeterVerdacht

/-- § 48c Abs 5 mit § 48d: Weitergabe von Aufzeichnungen nach § 18 Abs 11 und 12 UStG für Nächtigungsabgaben nur auf Anfrage mit
    Bestätigung, im erforderlichen Umfang.
    @key p48c/abs5 -/
def darfAufzeichnungenUebermitteln (landesabgabe anfrage bestaetigung : Bool) : Bool := !landesabgabe && anfrage && bestaetigung

/-- Die drei Fälle der Amtshilfe an die FMA (Abs 8). -/
inductive Fma where
  /-- Z 1: substantiierte Hinweise auf Verletzungen der Aufsichtsgesetze. -/
  | verstoss
  /-- Z 2: Anlagebetrug oder systematische Steuerhinterziehungsmodelle. -/
  | betrug
  /-- Z 3: Abgabenrückstände im Einzelfall nach Ansicht der FMA erforderlich. -/
  | rueckstand
  deriving DecidableEq, Repr

/-- § 48c Abs 8 mit § 48d: Darf die Behörde der FMA ohne vorheriges Ersuchen Auskunft erteilen? Z 1 nur durch das Finanzamt für
    Großbetriebe.
    @key p48c/abs8 -/
def fmaAuskunft (landesabgabe ersuchen finanzamtGrossbetriebe : Bool) : Fma → Bool
  | .verstoss => !landesabgabe && finanzamtGrossbetriebe
  | .betrug => !landesabgabe
  | .rueckstand => !landesabgabe && ersuchen

theorem bao_fma_amtshilfe :
    fmaAuskunft false false true .verstoss = true ∧ fmaAuskunft false true false .verstoss = false ∧
    fmaAuskunft false false false .betrug = true ∧ fmaAuskunft true false true .betrug = false ∧
    fmaAuskunft false false true .rueckstand = false ∧ fmaAuskunft false true false .rueckstand = true ∧
    fmaAuskunft true true true .verstoss = false ∧ fmaAuskunft true true true .rueckstand = false := by decide

theorem bao_datenverarbeitung :
    verarbeitung .ja .nein false = .gedeckt ∧ verarbeitung .ja .nein true = .nichtNach48b ∧ verarbeitung .ja .ja true = .gedeckt ∧
    verarbeitung .nein .ja false = .nichtNach48b ∧ verarbeitung .offen .ja false = .offen ∧ verarbeitung .ja .offen true = .offen ∧
    oegkMitteilungPflicht false true = true ∧ oegkMitteilungPflicht true true = false ∧ oegkMitteilungPflicht false false = false ∧
    darfVerstaendigen true = true ∧ darfVerstaendigen false = false ∧
    darfAufzeichnungenUebermitteln false true true = true ∧ darfAufzeichnungenUebermitteln false true false = false ∧
    darfAufzeichnungenUebermitteln false false true = false ∧ darfAufzeichnungenUebermitteln true true true = false := by decide

/-- § 48c Abs 11 (ab 1. Jänner 2027): Daten des Bundesamts für Eich- und Vermessungswesen zum Einheitswert dürfen auch zur
    Abgabenerhebung verarbeitet werden. `none`: diese Befugnis gibt es am Tag noch nicht. -/
def einheitswertDatenWeiterverarbeiten (tag : Datum) : Option Bool :=
  if Datum.lt tag ⟨2027, 1, 1⟩ then none else some true

theorem bao_einheitswertdaten :
    einheitswertDatenWeiterverarbeiten ⟨2026, 12, 31⟩ = none ∧ einheitswertDatenWeiterverarbeiten ⟨2027, 1, 1⟩ = some true := by decide

end AustrianLawLean.BAO.Geheimhaltung48a
