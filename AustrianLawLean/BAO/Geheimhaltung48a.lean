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
* **§ 48d:** „Für Landes- und Gemeindeabgaben gilt § 48c Abs. 1 und 5 bis 8 nicht.“ (bis 31. 12. 2026)
* **§ 48d BAO ab 2027** (BGBl. I Nr. 129/2026, § 323 Abs 93 BAO, ab 1. Jänner 2027; die RIS-Gesamtfassung zeigte das am 30. Dezember 2026 noch nicht, gelesen ist die Kundmachung; Art 13 Z 3): statt „Abs. 1 und 5 bis 8“ nennt der Satz „Abs. 1 und 6 bis 8“; § 48c Abs 5 gilt dann auch für Landes- und Gemeindeabgaben.
* **§ 48c Abs 7 Z 1 BAO ab 2027** (Art 13 Z 2): Die Voraussetzung zur Übermittlung des vbPK-ZU wird neu gefasst, lit c entfällt; Abs 7 ist in diesem Modul nicht gerechnet.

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

VfGH zu § 48a (Trefferliste: UA16/2024, E3249/2016, UA2/2015): **UA16/2024** (16. 5. 2024) betrifft die Vorlage von Akten einer laufenden
Steuerprüfung an den COFAG-Untersuchungsausschuss; § 48a steht dort in der Normenliste, zum Umfang der Geheimhaltung sagt der gelesene
Rechtssatz nichts. **E3249/2016** (12. 12. 2017) betrifft die Löschung von Papierakten beim Finanzamt (Art 8 EMRK), nicht den Inhalt des § 48a.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 48a Abs 4 Satz 1 sagt, wann die Offenbarung zulässig ist. Das Modell liest die Aufzählung als abschließend (‚insoweit, als‘).
* § 48a Abs 4 Satz 1 nennt ‚sonst eine datenschutzrechtliche Grundlage‘. Das Modell zählt eine rechtliche Verpflichtung, das
  lebenswichtige Interesse und die Zustimmung als solche Grundlage (Lesart nach Art 6 Abs 1 DSGVO).
* § 48a Abs 2 Z 2 und 3 verlangen kein ‚unbekannt‘; Abs 2 Z 1 und Abs 3 schon. Das Modell fragt ‚öffentlich bekannt‘ daher getrennt.

## Befunde

* **Befund:** Auch Daten über Gesellschaften sind geschützt (`bao_gesellschaftsdaten`).
* **Befund:** Vor einer Behörde oder einem Gericht ohne rechtliche Pflicht, ohne lebenswichtiges Interesse, ohne Zustimmung darf nur ausgesagt
  werden, wenn diese von Amts wegen ermitteln muss (`bao_vor_behoerde`).
* **Befund:** Beamte dürfen den Inhalt von Steuerakten auch dann nicht unbefugt weitergeben, wenn er schon bekannt ist
  (`bao_akteninhalt`).

**Annahmen:** Die datenschutzrechtliche Grundlage und die Erforderlichkeit sind Wertungen; der Tag der Offenbarung entscheidet über die Fassung.

## Nicht modelliert

* Die Strafe für die Verletzung (§ 251 FinStrG), die Akteneinsicht (§ 90), Behörden-Beistand und die Übermittlung nach anderen Gesetzen.

## Stellen

@nicht-modelliert p48a/abs2/satz1: Aufzählung im nachfolgenden Satz (`verletzung`).
@nicht-modelliert p48a/abs3/satz2: Beispiel (‚insbesondere‘) der mitwirkenden Person.
@nicht-modelliert p48a/abs4/satz2: Beispiel (IFG) für eine datenschutzrechtliche Grundlage.
@nicht-modelliert p48c/abs2: Befugnis mit einer einzigen Voraussetzung (begründeter Verdacht), ohne Rechnung; welche Behörde zuständig ist, regelt das Materiengesetz.
@nicht-modelliert p48c/abs3: Verarbeitung zu Schulungen: Befugnis ohne Rechtsfolge für Beteiligte.
@nicht-modelliert p48c/abs4: Nutzung des Prüfservice der RTR: organisatorisch.
@nicht-modelliert p48c/abs6/z3/litb: Auftragsverarbeiter-Stellung des Betreibers: Einordnung nach Art 4 Z 8 DSGVO ohne eigene Folge im Modell.
@nicht-modelliert p48c/abs6/z3/litc: Protokollierung durch das Anzeigemodul: technische Pflicht.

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

/-- § 48a Abs 1 Satz 1 und 2: Stehen die Daten aus einem der genannten Verfahren unter Geheimhaltung? `none`: vor dem 1. September
    2025 galt die frühere Fassung (‚Verhältnisse oder Umstände‘), die das Modell nicht rechnet.
    @key p48a/abs1/satz1, p48a/abs1/satz2 -/
def geschuetzt (tag : Datum) (verfahrenNachAbs1 : Bool) (d : Daten) : Option Bool :=
  if Datum.lt tag ⟨2025, 9, 1⟩ then none else some (verfahrenNachAbs1 && decide (d ≠ .anonym))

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
  /-- Personenbezogene Daten, anvertraut ausschließlich kraft Amtes bzw. aufgrund des Verfahrens. -/
  | personendaten
  /-- Der Inhalt von Akten (Abs 2 Z 2); `enthaeltPersonendaten`: darin stehen personenbezogene Daten. -/
  | akteninhalt (enthaeltPersonendaten : Bool)
  /-- Verlauf der Beratung und Abstimmung (Abs 2 Z 3). -/
  | beratung (enthaeltPersonendaten : Bool)
  deriving DecidableEq, Repr

/-- Sind unter den offenbarten Sachen personenbezogene Daten? -/
def Gegenstand.mitPersonendaten : Gegenstand → Bool
  | .personendaten => true
  | .akteninhalt d => d
  | .beratung d => d

/-- § 48a Abs 2 und 3: Wird die Pflicht verletzt? `oeffentlichBekannt`: der Öffentlichkeit bekannt (nur bei Abs 2 Z 1 und Abs 3 von
    Bedeutung); `unzulaessig`: die Offenbarung ist nicht nach Abs 4 zulässig. `none`: § 48a nennt die Person nicht, oder der Tag
    liegt vor dem 1. September 2025.
    @key p48a/abs2/z1, p48a/abs2/z2, p48a/abs2/z3, p48a/abs2/s1, p48a/abs3/satz1 -/
def verletzung (tag : Datum) (p : Person) (g : Gegenstand) (oeffentlichBekannt unzulaessig : Bool) : Option Bool :=
  if Datum.lt tag ⟨2025, 9, 1⟩ then none
  else match p with
    | .beamter =>
      match g with
      | .personendaten => some (unzulaessig && !oeffentlichBekannt)
      | _ => some unzulaessig
    | .mitwirkend => some (unzulaessig && g.mitPersonendaten && !oeffentlichBekannt)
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
  /-- Alte Fassung lit d: nach § 48b Abs 2 bis 4 befugt (nicht gerechnet). -/
  befugtNach48bAlt : Wertung
  deriving DecidableEq, Repr

/-- § 48a Abs 4 in der Fassung seit 1. September 2025.
    @key p48a/abs4/satz1, p48a/abs4/satz3 -/
def zulaessigNeu (o : Offenbarung) : Wertung :=
  let grund := Wertung.oder
    (if o.verfahrenDient || o.pflicht || o.lebenswichtig || o.zustimmung then .ja else .nein) o.datenschutzGrundlage
  let behoerde := if !o.anBehoerde || o.pflicht || o.lebenswichtig || o.zustimmung || o.vonAmtsWegen then .ja else .nein
  Wertung.und grund behoerde

/-- § 48a Abs 4 der Fassung bis 31. August 2025: lit a bis c; lit d (§ 48b Abs 2 bis 4 a. F.) ist eine Eingabe. -/
def zulaessigAlt (o : Offenbarung) : Wertung :=
  Wertung.oder (if o.verfahrenDient || o.pflicht || o.zustimmung || o.keinSchutzinteresse then .ja else .nein)
    (Wertung.oder o.zwingendesInteresse o.befugtNach48bAlt)

/-- § 48a Abs 4: die Fassung am Tag der Offenbarung. -/
def zulaessig (o : Offenbarung) : Wertung :=
  if Datum.lt o.tag ⟨2025, 9, 1⟩ then zulaessigAlt o else zulaessigNeu o

/-- Beispiel: Offenbarung ohne jeden Grund an eine Privatperson. -/
def musterOffenbarung : Offenbarung := ⟨⟨2026, 3, 1⟩, false, .nein, false, false, false, false, false, .nein, false, .nein⟩

theorem bao_vor_behoerde :
    zulaessig { musterOffenbarung with verfahrenDient := true } = .ja ∧
    zulaessig { musterOffenbarung with verfahrenDient := true, anBehoerde := true } = .nein ∧
    zulaessig { musterOffenbarung with verfahrenDient := true, anBehoerde := true, vonAmtsWegen := true } = .ja ∧
    zulaessig { musterOffenbarung with datenschutzGrundlage := .ja, anBehoerde := true, pflicht := true } = .ja ∧
    zulaessig { musterOffenbarung with datenschutzGrundlage := .ja, anBehoerde := true, zustimmung := true } = .ja ∧
    zulaessig { musterOffenbarung with datenschutzGrundlage := .ja, anBehoerde := true, lebenswichtig := true } = .ja ∧
    zulaessig { musterOffenbarung with datenschutzGrundlage := .offen } = .offen ∧
    zulaessig { musterOffenbarung with zustimmung := true } = .ja ∧
    zulaessig { musterOffenbarung with pflicht := true } = .ja ∧
    zulaessig { musterOffenbarung with lebenswichtig := true } = .ja ∧
    zulaessig musterOffenbarung = .nein := by decide

theorem bao_fruehere_fassung :
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, zwingendesInteresse := .ja } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 9, 1⟩, zwingendesInteresse := .ja } = .nein ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, zwingendesInteresse := .offen } = .offen ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, keinSchutzinteresse := true } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, verfahrenDient := true } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, pflicht := true } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, zustimmung := true } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩ } = .nein ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, befugtNach48bAlt := .ja } = .ja ∧
    zulaessig { musterOffenbarung with tag := ⟨2025, 8, 31⟩, befugtNach48bAlt := .offen } = .offen ∧
    zulaessig { musterOffenbarung with befugtNach48bAlt := .ja } = .nein := by decide

theorem bao_gesellschaftsdaten :
    geschuetzt ⟨2026, 1, 1⟩ true .juristischeOderGemeinschaft = some true ∧ geschuetzt ⟨2025, 9, 1⟩ true .natuerlich = some true ∧
    geschuetzt ⟨2026, 1, 1⟩ true .anonym = some false ∧ geschuetzt ⟨2026, 1, 1⟩ false .natuerlich = some false ∧
    geschuetzt ⟨2025, 8, 31⟩ true .natuerlich = none := by decide

theorem bao_akteninhalt :
    verletzung ⟨2026, 1, 1⟩ .beamter (.akteninhalt true) true true = some true ∧
    verletzung ⟨2026, 1, 1⟩ .beamter (.akteninhalt false) false true = some true ∧
    verletzung ⟨2026, 1, 1⟩ .beamter .personendaten true true = some false ∧
    verletzung ⟨2026, 1, 1⟩ .beamter .personendaten false true = some true ∧
    verletzung ⟨2026, 1, 1⟩ .beamter .personendaten false false = some false ∧
    verletzung ⟨2026, 1, 1⟩ .beamter (.beratung false) false true = some true ∧
    verletzung ⟨2026, 1, 1⟩ .mitwirkend (.akteninhalt true) false true = some true ∧
    verletzung ⟨2026, 1, 1⟩ .mitwirkend (.akteninhalt false) false true = some false ∧
    verletzung ⟨2026, 1, 1⟩ .mitwirkend .personendaten true true = some false ∧
    verletzung ⟨2026, 1, 1⟩ .mitwirkend (.beratung true) false true = some true ∧
    verletzung ⟨2026, 1, 1⟩ .sonst .personendaten false true = none ∧
    verletzung ⟨2025, 8, 31⟩ .beamter .personendaten false true = none ∧
    verletzung ⟨2025, 9, 1⟩ .mitwirkend .personendaten false true = some true := by decide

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

/-- § 48c Abs 5 mit § 48d: Weitergabe von Aufzeichnungen nach § 18 Abs 11 und 12 UStG für Nächtigungsabgaben nur auf Anfrage mit
    Bestätigung, im erforderlichen Umfang. Bis 2026 schließt § 48d den Absatz für Landes- und Gemeindeabgaben aus, ab 2027 nicht
    mehr (`landesabgabe` wirkt dann nicht).
    @key p48c/abs5 -/
def darfAufzeichnungenUebermitteln (tag : Datum) (landesabgabe anfrage bestaetigung : Bool) : Bool :=
  (!landesabgabe || !Datum.lt tag ⟨2027, 1, 1⟩) && anfrage && bestaetigung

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
    darfAufzeichnungenUebermitteln ⟨2026, 3, 1⟩ false true true = true ∧
    darfAufzeichnungenUebermitteln ⟨2026, 3, 1⟩ false true false = false ∧
    darfAufzeichnungenUebermitteln ⟨2026, 3, 1⟩ false false true = false ∧
    darfAufzeichnungenUebermitteln ⟨2026, 12, 31⟩ true true true = false ∧
    darfAufzeichnungenUebermitteln ⟨2027, 1, 1⟩ true true true = true ∧
    darfAufzeichnungenUebermitteln ⟨2027, 1, 1⟩ true false true = false := by decide

/-- Wozu die Abgabenbehörden oder der Bundesminister nach § 48c Abs 6 übermitteln dürfen. -/
inductive Uebermittlung where
  /-- Satz 1: an die Finanzstrafbehörden zur Sicherung, Einhebung oder Einbringung von Geldstrafen, Wertersätzen und Ansprüchen
      aus dem Finanzstrafverfahren. -/
  | anFinanzstrafbehoerde (zweckEinbringung : Bool)
  /-- Satz 2: das verschlüsselte Personenkennzeichen für Zustellungen an einen der vier genannten Empfänger (lit a bis d);
      `ordnungsgemaessAngefordert`: in der vorgesehenen Weise elektronisch angefordert. -/
  | zustellkennzeichen (empfaengerGenannt ordnungsgemaessAngefordert : Bool)
  /-- Z 2: elektronische Verständigungsadressen an den Betreiber eines Anzeigemoduls. -/
  | adressenAnAnzeigemodul (elektronischeZustellung : Bool)
  /-- Z 3 Satz 1: Daten zu einem über FinanzOnline zugestellten Dokument an den Betreiber des Anzeigemoduls. -/
  | dokumentAnAnzeigemodul (ueberFinanzOnline technischMoeglich : Bool)
  deriving DecidableEq, Repr

/-- § 48c Abs 6: Erlaubt (bei Z 3: verlangt) die Bestimmung diese Übermittlung? `none`: ihre Voraussetzungen liegen nicht vor, andere
    Grundlagen sind nicht geprüft. § 48d schließt Abs 6 für Landes- und Gemeindeabgaben aus.
    @key p48c/abs6, p48c/abs6/satz1, p48c/abs6/satz2, p48c/abs6/lita, p48c/abs6/litb, p48c/abs6/litd,
    @key p48c/abs6/s1/satz1, p48c/abs6/s1/satz2, p48c/abs6/z2, p48c/abs6/z3/satz1, p48c/abs6/z3/satz2 -/
def uebermittlungNachAbs6 (landesabgabe : Bool) (u : Uebermittlung) : Option Bool :=
  if landesabgabe then none
  else
    let erfuellt := match u with
      | .anFinanzstrafbehoerde z => z
      | .zustellkennzeichen genannt angefordert => genannt && angefordert
      | .adressenAnAnzeigemodul z => z
      | .dokumentAnAnzeigemodul f t => f && t
    if erfuellt then some true else none

/-- § 48c Abs 6 Z 3 lit a: Wer darf das Dokument im Anzeigemodul abholen?
    @key p48c/abs6/z3/lita -/
def abholungsberechtigt (empfaenger bevollmaechtigtZurEmpfangnahme ausgeschlossen : Bool) : Bool :=
  empfaenger || (bevollmaechtigtZurEmpfangnahme && !ausgeschlossen)

/-- Wer im Verfahren nach § 10 IFG verarbeitet (Abs 9). -/
inductive IfgStelle where
  /-- Einrichtung der Bundesfinanzverwaltung. -/
  | bundesfinanzverwaltung
  /-- Abgabenbehörde eines Landes oder einer Gemeinde. -/
  | abgabenbehoerdeLandGemeinde
  /-- Verwaltungsgericht. -/
  | verwaltungsgericht
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- § 48c Abs 9: Darf die Stelle die personenbezogenen Daten für die Anhörung oder Verständigung der betroffenen Person (§ 10 IFG)
    verarbeiten? `erforderlich`: im erforderlichen Ausmaß. `none`: Abs 9 gibt diese Befugnis nicht.
    @key p48c/abs9 -/
def verarbeitungNachAbs9 (stelle : IfgStelle) (zweckAnhoerungOderVerstaendigung : Bool) (erforderlich : Wertung) : Option Wertung :=
  if stelle = .andere || !zweckAnhoerungOderVerstaendigung then none else some erforderlich

/-- § 48c Abs 10: Darf eine Abgabenbehörde Daten verarbeiten, um ein Rechtsetzungsverfahren vorzubereiten? `none`: Abs 10 gibt
    diese Befugnis nicht.
    @key p48c/abs10 -/
def verarbeitungNachAbs10 (abgabenbehoerde dientRechtsetzung : Bool) : Option Bool :=
  if abgabenbehoerde && dientRechtsetzung then some true else none

theorem bao_uebermittlung :
    uebermittlungNachAbs6 false (.anFinanzstrafbehoerde true) = some true ∧
    uebermittlungNachAbs6 false (.anFinanzstrafbehoerde false) = none ∧
    uebermittlungNachAbs6 true (.anFinanzstrafbehoerde true) = none ∧
    uebermittlungNachAbs6 false (.zustellkennzeichen true true) = some true ∧
    uebermittlungNachAbs6 false (.zustellkennzeichen true false) = none ∧
    uebermittlungNachAbs6 false (.zustellkennzeichen false true) = none ∧
    uebermittlungNachAbs6 false (.adressenAnAnzeigemodul true) = some true ∧
    uebermittlungNachAbs6 false (.adressenAnAnzeigemodul false) = none ∧
    uebermittlungNachAbs6 false (.dokumentAnAnzeigemodul true true) = some true ∧
    uebermittlungNachAbs6 false (.dokumentAnAnzeigemodul true false) = none ∧
    uebermittlungNachAbs6 false (.dokumentAnAnzeigemodul false true) = none ∧
    abholungsberechtigt true false true = true ∧ abholungsberechtigt false true false = true ∧
    abholungsberechtigt false true true = false ∧ abholungsberechtigt false false false = false := by decide

theorem bao_ifg_und_rechtsetzung :
    verarbeitungNachAbs9 .bundesfinanzverwaltung true .ja = some .ja ∧
    verarbeitungNachAbs9 .abgabenbehoerdeLandGemeinde true .nein = some .nein ∧
    verarbeitungNachAbs9 .verwaltungsgericht true .offen = some .offen ∧
    verarbeitungNachAbs9 .andere true .ja = none ∧ verarbeitungNachAbs9 .verwaltungsgericht false .ja = none ∧
    verarbeitungNachAbs10 true true = some true ∧ verarbeitungNachAbs10 true false = none ∧
    verarbeitungNachAbs10 false true = none := by decide

/-- § 48c Abs 11 (ab 1. Jänner 2027): Daten des Bundesamts für Eich- und Vermessungswesen zum Einheitswert dürfen auch zur
    Abgabenerhebung verarbeitet werden. `none`: diese Befugnis gibt es am Tag noch nicht.
    @key p48c/abs11 -/
def einheitswertDatenWeiterverarbeiten (tag : Datum) : Option Bool :=
  if Datum.lt tag ⟨2027, 1, 1⟩ then none else some true

theorem bao_einheitswertdaten :
    einheitswertDatenWeiterverarbeiten ⟨2026, 12, 31⟩ = none ∧ einheitswertDatenWeiterverarbeiten ⟨2027, 1, 1⟩ = some true := by decide

end AustrianLawLean.BAO.Geheimhaltung48a
