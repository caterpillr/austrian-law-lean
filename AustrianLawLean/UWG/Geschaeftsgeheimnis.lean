import AustrianLawLean.Grundlagen.Wertung

/-!
# Geschäftsgeheimnis: Begriff, rechtswidrige Offenlegung und Ausnahmen (§§ 26b, 26c Abs 2, 26d UWG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundesgesetz gegen den unlauteren Wettbewerb 1984 (BGBl. Nr. 448/1984, Gesetzesnummer `10002665`): § 26b (`NOR40212408`), § 26c (`NOR40212409`), § 26d (`NOR40212410`). Keine kundgemachte künftige Fassung.

Zitate:
* **§ 26b Abs 1:** „Geschäftsgeheimnis ist eine Information, die 1. geheim ist, weil sie weder in ihrer Gesamtheit noch in der genauen Anordnung und Zusammensetzung ihrer Bestandteile den Personen in den Kreisen, die üblicherweise mit dieser Art von Informationen zu tun haben, allgemein bekannt noch ohne weiteres zugänglich ist, 2. von kommerziellem Wert ist, weil sie geheim ist, und 3. Gegenstand von den Umständen entsprechenden angemessenen Geheimhaltungsmaßnahmen durch die Person ist, welche die rechtmäßige Verfügungsgewalt über diese Informationen ausübt.“
* **§ 26c Abs 2:** „(2) Die Nutzung oder Offenlegung eines Geschäftsgeheimnisses ist rechtswidrig, wenn sie durch eine Person erfolgt, die 1. das Geschäftsgeheimnis auf rechtswidrige Weise erworben hat oder 2. gegen eine Vertraulichkeitsvereinbarung oder eine vertragliche oder sonstige Verpflichtung, das Geschäftsgeheimnis nicht offenzulegen oder nur beschränkt zu nutzen, verstößt.“
* **§ 26d Abs 1:** „Mit Zustimmung des Inhabers eines Geschäftsgeheimnisses sind der Erwerb, die Nutzung und Offenlegung eines Geschäftsgeheimnisses rechtmäßig.“
* **§ 26d Abs 3:** „(3) Der Erwerb, die Nutzung oder die Offenlegung eines Geschäftsgeheimnisses ist rechtmäßig, wenn dies 1. durch Unionsrecht oder nationales Recht vorgeschrieben oder erlaubt ist, oder 2. in einem der folgenden Fälle erfolgt: a) zur Ausübung des Rechts der Freiheit der Meinungsäußerung und Informationsfreiheit gemäß der Charta der Grundrechte der Europäischen Union, einschließlich der Achtung der Freiheit und der Pluralität der Medien; b) zur Aufdeckung einer rechtswidrigen Handlung in Verbindung mit einem beruflichen Fehlverhalten oder einer illegalen Tätigkeit im Zusammenhang mit dem Geschäftsgeheimnis, sofern die Person, welche das Geschäftsgeheimnis erwirbt, nutzt oder offenlegt, in der Absicht gehandelt hat, das allgemeine öffentliche Interesse zu schützen; c) durch die Offenlegung von Arbeitnehmern gegenüber ihren Vertretern im Rahmen der rechtmäßigen Erfüllung der Aufgaben dieser Vertreter gemäß dem Unionsrecht oder dem nationalen Recht, sofern die Offenlegung zur Erfüllung dieser Aufgaben erforderlich war; d) zum Schutz eines durch das Unionsrecht oder das nationale Recht anerkannten legitimen Interesses.“

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS (Rechtssätze zu § 26b UWG; zu §§ 26c und 26d gab die Norm-Suche bei den Gerichten der Justiz keinen Treffer):

* **OGH RS0133480** (4 Ob 188/20f, 26. 1. 2021): »Allgemein bekannt ist eine Information, wenn sie zum gängigen Kenntnis- und Wissensstand der breiten Öffentlichkeit oder einer dem maßgeblichen Fachkreis angehörenden durchschnittlichen Person gehört.«
* **OGH RS0133481:** »Ohne weiteres zugänglich ist eine Information, die zwar nicht allgemein bekannt ist, die sich eine Person des maßgeblichen Verkehrskreises aber ohne erheblichen Aufwand und Einsatz an Zeit, Mühe, Kosten und/oder Geschick mit ansonsten lauteren Mitteln verschaffen kann.«
* **OGH RS0133483:** »Eine Information weist aufgrund der Geheimhaltung einen kommerziellen Wert auf, wenn sie über einen tatsächlichen oder künftigen Handelswert verfügt oder wenn ihr Bekanntwerden für den Inhaber des Geschäftsgeheimnisses wirtschaftliche Nachteile mit sich bringt.«
* **OGH RS0135255** (4 Ob 195/24s, 19. 11. 2024): »Zu den angemessenen Geheimhaltungsmaßnahmen, die ein Inhaber eines Geschäftsgeheimnisses zu treffen hat, gehört auch die Sperre des Zugangs zum IT-System für ehemalige Mitarbeiter.«
* **OGH RS0133484:** »Der Schutz von Geschäftsgeheimnissen setzt weder ein Wettbewerbsverhältnis noch besondere Auswirkungen auf den Wettbewerb … voraus.«
* Rechtsprechung zu den Ausnahmen des § 26d Abs 3 (Meinungsfreiheit, Aufdeckung rechtswidriger Handlungen) wurde im RIS nicht gefunden.

## Modell

`Offenlegung.beurteile` prüft: Ist die Information ein Geschäftsgeheimnis (§ 26b Abs 1: geheim, kommerzieller Wert, angemessene Geheimhaltungsmaßnahmen)? Ist die Offenlegung nach § 26c Abs 2 rechtswidrig (rechtswidrig erworben oder Verstoß gegen eine Vertraulichkeitsvereinbarung oder sonstige Pflicht)?
Greift eine Ausnahme des § 26d (Zustimmung, Abs 3 Z 1: vorgeschrieben oder erlaubt, Abs 3 Z 2 lit a bis d)? Das Ergebnis ist `Ergebnis` mit Offen-Ausgang.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Alle Wertungen haben die Voreinstellung `Wertung.offen`; die Zustimmung des Inhabers ist eine Tatsache (`Bool`, keine Voreinstellung). Ein offenes Merkmal ergibt `offen`, nie „rechtmäßig“.
* **Ausnahme schlägt Rechtswidrigkeit:** Steht eine Ausnahme des § 26d fest (`ja`), ist die Offenlegung rechtmäßig, auch wenn die Rechtswidrigkeit nach § 26c Abs 2 feststeht (`ausnahme_schlaegt_rechtswidrig`); steht ein Mangel des Geschäftsgeheimnisses fest (`nein`), liegt keines vor (`kein_geheimnis_keine_rechtswidrigkeit`).
* Der Begriff „in der Absicht gehandelt hat, das allgemeine öffentliche Interesse zu schützen“ (lit b) ist wie die Aufdeckung selbst eine Wertung; das Modell trennt beide (`aufdeckung`, `absichtOeffentlichesInteresse`), weil der Wortlaut beides verlangt.

## Befunde

* **Die Meinungsfreiheit steht als Ausnahme im Gesetz (`meinungsfreiheit_rechtmaessig`):** § 26d Abs 3 Z 2 lit a nennt die „Ausübung des Rechts der Freiheit der Meinungsäußerung und Informationsfreiheit gemäß der Charta der Grundrechte der Europäischen Union“; das Modell führt sie als Wertung `meinungsfreiheit`, ohne die Charta zu prüfen.
* **Aufdeckung braucht Absicht (`aufdeckung_braucht_absicht`):** Fehlt die Absicht, das allgemeine öffentliche Interesse zu schützen (`nein`), trägt lit b nicht.
* **Vertraulichkeitsvereinbarung allein macht die Offenlegung rechtswidrig, nicht strafbar:** § 26c Abs 2 Z 2 knüpft an den Verstoß gegen eine Vertraulichkeitsvereinbarung oder eine vertragliche oder sonstige Pflicht an; das Modell sagt nichts über Strafbarkeit oder Schadenersatz.

## Nicht modelliert

* Das Hinweisgeberschutzrecht. § 26b Abs 2 bis 4, § 26c Abs 1, 3 und 4, § 26d Abs 2 und die Rechtsfolgen (§§ 26e bis 26h) rechnet `UWG.GeheimnisAnsprueche`.
* Die Frage, was „angemessene“ Geheimhaltungsmaßnahmen im Einzelfall sind (ein Rechtssatz, RS0135255, nennt ein Beispiel) und die Prüfung der Charta.
* Betriebsgeheimnis im Dienstverhältnis (Verschwiegenheitspflicht, `AngG.Entlassung` Z 1, Konkurrenzklausel `AVRAG.Konkurrenzklausel`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26b, 26c, 26d UWG (Geschäftsgeheimnis, Rechtswidrigkeit, Ausnahmen für Meinungsfreiheit und Aufdeckung); Ausnahme schlägt Rechtswidrigkeit, Offen nie rechtswidrig | `ausnahme_schlaegt_rechtswidrig`, `meinungsfreiheit_rechtmaessig`, `kein_geheimnis_keine_rechtswidrigkeit`, `aufdeckung_braucht_absicht`, `meinungsfreiheit_offen_nie_rechtswidrig`

namespace AustrianLawLean.UWG.Geschaeftsgeheimnis

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Ausnahmen, die eine Offenlegung rechtmäßig machen (§ 26d Abs 1 und 3). -/
inductive Ausnahme where
  /-- § 26d Abs 1: Zustimmung des Inhabers. -/
  | zustimmung
  /-- § 26d Abs 3 Z 1: durch Unionsrecht oder nationales Recht vorgeschrieben oder erlaubt. -/
  | vorgeschriebenOderErlaubt
  /-- § 26d Abs 3 Z 2 lit a: Ausübung der Freiheit der Meinungsäußerung und der Informationsfreiheit. -/
  | meinungsfreiheit
  /-- § 26d Abs 3 Z 2 lit b: Aufdeckung einer rechtswidrigen Handlung in der Absicht, das allgemeine öffentliche Interesse zu schützen. -/
  | aufdeckung
  /-- § 26d Abs 3 Z 2 lit c: Offenlegung durch Arbeitnehmer gegenüber ihren Vertretern. -/
  | arbeitnehmervertreter
  /-- § 26d Abs 3 Z 2 lit d: Schutz eines anerkannten legitimen Interesses. -/
  | legitimesInteresse
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Offenlegung. -/
inductive Ergebnis where
  /-- Die Information ist (feststehend) kein Geschäftsgeheimnis im Sinn des § 26b Abs 1. -/
  | keinGeschaeftsgeheimnis
  /-- Geschäftsgeheimnis, aber die Offenlegung ist nicht nach § 26c Abs 2 rechtswidrig (feststehend). Das sagt nichts über Abs 1, 3 und 4. -/
  | nichtNachAbs2Rechtswidrig
  /-- Die Offenlegung ist rechtswidrig (§ 26c Abs 2), und keine Ausnahme steht fest. -/
  | rechtswidrig
  /-- Die Offenlegung ist aus diesem Grund rechtmäßig (§ 26d). -/
  | rechtmaessig (grund : Ausnahme)
  /-- Nicht entschieden: eine Wertung ist offen. Weder „rechtswidrig“ noch „rechtmäßig“. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Offenlegung einer Information. Alle Wertungen haben die Voreinstellung `offen`. -/
structure Offenlegung where
  /-- § 26b Abs 1 Z 1: geheim (nicht allgemein bekannt und nicht ohne weiteres zugänglich; RS0133480, RS0133481). -/
  geheim : Wertung := .offen
  /-- § 26b Abs 1 Z 2: kommerzieller Wert wegen der Geheimhaltung (RS0133483). -/
  kommerziellerWert : Wertung := .offen
  /-- § 26b Abs 1 Z 3: angemessene Geheimhaltungsmaßnahmen durch den Inhaber (RS0135255). -/
  geheimhaltungsmassnahmen : Wertung := .offen
  /-- § 26c Abs 2 Z 1: Das Geschäftsgeheimnis wurde auf rechtswidrige Weise erworben. -/
  rechtswidrigErworben : Wertung := .offen
  /-- § 26c Abs 2 Z 2: Verstoß gegen eine Vertraulichkeitsvereinbarung oder eine vertragliche oder sonstige Pflicht, das Geschäftsgeheimnis nicht offenzulegen. -/
  vertraulichkeitsverstoss : Wertung := .offen
  /-- § 26d Abs 1: Zustimmung des Inhabers (Tatsache). -/
  zustimmung : Bool
  /-- § 26d Abs 3 Z 1: durch Unionsrecht oder nationales Recht vorgeschrieben oder erlaubt. -/
  vorgeschriebenOderErlaubt : Wertung := .offen
  /-- § 26d Abs 3 Z 2 lit a: zur Ausübung der Freiheit der Meinungsäußerung und der Informationsfreiheit. -/
  meinungsfreiheit : Wertung := .offen
  /-- § 26d Abs 3 Z 2 lit b, erster Teil: zur Aufdeckung einer rechtswidrigen Handlung in Verbindung mit beruflichem Fehlverhalten oder einer illegalen Tätigkeit im Zusammenhang mit dem Geschäftsgeheimnis. -/
  aufdeckung : Wertung := .offen
  /-- § 26d Abs 3 Z 2 lit b, zweiter Teil: in der Absicht, das allgemeine öffentliche Interesse zu schützen. -/
  absichtOeffentlichesInteresse : Wertung := .offen
  /-- § 26d Abs 3 Z 2 lit c: Offenlegung durch Arbeitnehmer gegenüber ihren Vertretern, soweit zur Aufgabenerfüllung erforderlich. -/
  arbeitnehmervertreter : Wertung := .offen
  /-- § 26d Abs 3 Z 2 lit d: zum Schutz eines durch Unionsrecht oder nationales Recht anerkannten legitimen Interesses. -/
  legitimesInteresse : Wertung := .offen

namespace Offenlegung

/-- § 26b Abs 1: geheim, kommerzieller Wert und angemessene Geheimhaltungsmaßnahmen (alle drei).
    * @key p26b/abs1 -/
def istGeschaeftsgeheimnis (s : Offenlegung) : Wertung :=
  und s.geheim (und s.kommerziellerWert s.geheimhaltungsmassnahmen)

/-- § 26c Abs 2: rechtswidrig erworben oder Verstoß gegen die Vertraulichkeitspflicht.
    * @key p26c/abs2 -/
def rechtswidrigNachAbs2 (s : Offenlegung) : Wertung := oder s.rechtswidrigErworben s.vertraulichkeitsverstoss

/-- Die Ausnahme zu lit b: Aufdeckung und Absicht zusammen. -/
def aufdeckungInAbsicht (s : Offenlegung) : Wertung := und s.aufdeckung s.absichtOeffentlichesInteresse

/-- Die erste feststehende Ausnahme (Reihenfolge: Zustimmung, vorgeschrieben oder erlaubt, Meinungsfreiheit, Aufdeckung, Arbeitnehmervertreter, legitimes Interesse), falls eine feststeht. -/
def ausnahme? (s : Offenlegung) : Option Ausnahme :=
  if s.zustimmung = true then some .zustimmung
  else if s.vorgeschriebenOderErlaubt = .ja then some .vorgeschriebenOderErlaubt
  else if s.meinungsfreiheit = .ja then some .meinungsfreiheit
  else if aufdeckungInAbsicht s = .ja then some .aufdeckung
  else if s.arbeitnehmervertreter = .ja then some .arbeitnehmervertreter
  else if s.legitimesInteresse = .ja then some .legitimesInteresse
  else none

/-- Alle Ausnahmen zusammen (Kleene-„oder“); die Zustimmung ist eine Tatsache.
    * @key p26d/abs1
    * @key p26d/abs3 -/
def ausnahmen (s : Offenlegung) : Wertung :=
  oder (ofBool s.zustimmung) (oder s.vorgeschriebenOderErlaubt
    (oder s.meinungsfreiheit (oder (aufdeckungInAbsicht s) (oder s.arbeitnehmervertreter s.legitimesInteresse))))

/-- Prüfung: kein Geschäftsgeheimnis bei `nein`; sonst rechtmäßig, wenn eine Ausnahme feststeht (auch bei offener Rechtswidrigkeit); nicht rechtswidrig nach Abs 2 bei `nein`;
    rechtswidrig bei `ja` und allen Ausnahmen `nein`; sonst offen. -/
def beurteile (s : Offenlegung) : Ergebnis :=
  if istGeschaeftsgeheimnis s = .nein then .keinGeschaeftsgeheimnis
  else match ausnahme? s with
    | some g => .rechtmaessig g
    | none =>
      if rechtswidrigNachAbs2 s = .nein then .nichtNachAbs2Rechtswidrig
      else if istGeschaeftsgeheimnis s = .ja ∧ rechtswidrigNachAbs2 s = .ja ∧ ausnahmen s = .nein then .rechtswidrig
      else .offen

/-- Beispiel: Geschäftsgeheimnis, Verstoß gegen Vertraulichkeit, keine Ausnahme. -/
def vollstaendig : Offenlegung :=
  { geheim := .ja, kommerziellerWert := .ja, geheimhaltungsmassnahmen := .ja, rechtswidrigErworben := .nein, vertraulichkeitsverstoss := .ja,
    zustimmung := false, vorgeschriebenOderErlaubt := .nein, meinungsfreiheit := .nein, aufdeckung := .nein,
    absichtOeffentlichesInteresse := .nein, arbeitnehmervertreter := .nein, legitimesInteresse := .nein }

/-- Alle Ausgänge am Beispiel. -/
example :
    beurteile vollstaendig = .rechtswidrig ∧
    beurteile { vollstaendig with geheim := .nein } = .keinGeschaeftsgeheimnis ∧
    beurteile { vollstaendig with vertraulichkeitsverstoss := .nein } = .nichtNachAbs2Rechtswidrig ∧
    beurteile { vollstaendig with meinungsfreiheit := .ja } = .rechtmaessig .meinungsfreiheit ∧
    beurteile { vollstaendig with zustimmung := true } = .rechtmaessig .zustimmung ∧
    beurteile { vollstaendig with aufdeckung := .ja, absichtOeffentlichesInteresse := .ja } = .rechtmaessig .aufdeckung ∧
    beurteile { vollstaendig with aufdeckung := .ja, absichtOeffentlichesInteresse := .nein } = .rechtswidrig ∧
    beurteile { vollstaendig with meinungsfreiheit := .offen } = .offen ∧
    beurteile { vollstaendig with kommerziellerWert := .offen } = .offen := by
  decide

/-- **Satz (Ausnahme schlägt Rechtswidrigkeit):** Steht die Meinungsfreiheit als Ausnahme fest (`ja`) und liegt nicht feststehend kein Geschäftsgeheimnis vor, ist die Offenlegung rechtmäßig, gleich wie die Rechtswidrigkeit nach § 26c Abs 2 ausgeht (auch bei Verstoß gegen die Vertraulichkeit). -/
theorem ausnahme_schlaegt_rechtswidrig (s : Offenlegung) (h1 : s.meinungsfreiheit = .ja) (h2 : istGeschaeftsgeheimnis s ≠ .nein)
    (h3 : s.zustimmung = false) (h4 : s.vorgeschriebenOderErlaubt ≠ .ja) :
    beurteile s = .rechtmaessig .meinungsfreiheit := by
  simp [beurteile, ausnahme?, h1, h2, h3, h4]

/-- Befund (Meinungsfreiheit als Ausnahme): Dasselbe als Satz über den Beispielsachverhalt, auch mit feststehendem Vertraulichkeitsverstoß. -/
theorem meinungsfreiheit_rechtmaessig :
    beurteile { vollstaendig with meinungsfreiheit := .ja } = .rechtmaessig .meinungsfreiheit := by
  decide

/-- **Satz (kein Geschäftsgeheimnis, keine Rechtswidrigkeit nach § 26c):** Fehlt ein Merkmal des § 26b Abs 1 feststehend (`geheim = nein`), ist die Offenlegung nie rechtswidrig und nie rechtmäßig „aus einer Ausnahme“. -/
theorem kein_geheimnis_keine_rechtswidrigkeit (s : Offenlegung) (h : s.geheim = .nein) :
    beurteile s = .keinGeschaeftsgeheimnis := by
  simp [beurteile, istGeschaeftsgeheimnis, h, und_nein_links]
where
  und_nein_links (a : Wertung) : und .nein a = .nein := by cases a <;> rfl

/-- **Satz (Aufdeckung braucht Absicht):** Fehlt die Absicht, das allgemeine öffentliche Interesse zu schützen (`nein`), trägt die Aufdeckung allein nicht (die Ausnahme `aufdeckung` kommt nie heraus). -/
theorem aufdeckung_braucht_absicht (s : Offenlegung) (h : s.absichtOeffentlichesInteresse = .nein) : aufdeckungInAbsicht s = .nein := by
  unfold aufdeckungInAbsicht
  rw [h]
  cases s.aufdeckung <;> rfl

/-- **Satz (offen bleibt offen):** Ist die Meinungsfreiheit offen und nichts anderes entscheidet (alle übrigen Ausnahmen `nein`), kommt bei sonst rechtswidriger Offenlegung `offen` heraus, nie `rechtswidrig`. -/
theorem meinungsfreiheit_offen_nie_rechtswidrig :
    beurteile { vollstaendig with meinungsfreiheit := .offen } ≠ .rechtswidrig := by decide

end Offenlegung

end AustrianLawLean.UWG.Geschaeftsgeheimnis
