import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EisbG.Genehmigung

/-!
# Welche Bahn ist das? Arten, Begriffe und Geltungsbereich (§§ 1 bis 11 EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 1 (`NOR40078883`), § 1a (`NOR40078884`), § 1b (`NOR40176399`), § 1c (`NOR40051558`), § 1d (`NOR40216422`), § 1e (`NOR40216395`), § 1f (`NOR40216396`), § 1g (`NOR40216397`), § 1h (`NOR40216398`), § 1i (`NOR40216399`), § 2 (`NOR40176402`), § 3 (`NOR40051564`), § 4 (`NOR40051565`), § 5 (`NOR40078889`), § 7 (`NOR40078890`), § 8 (`NOR40078891`), § 9 (`NOR40078892`), § 9a (`NOR40078893`), § 9b (`NOR40263657`), § 10 (`NOR40176403`), § 10a (`NOR40176404`), § 10b (`NOR40228447`), § 11 (`NOR40078897`).

* **Arten:** § 1 unterscheidet öffentliche Bahnen (Haupt-, Neben- und Straßenbahnen) und nicht-öffentliche (Anschluss- und Materialbahnen). Das Modell ordnet eine Schienenbahn nach ihren Merkmalen ein.
* **Entscheidung geht vor:** Wurde eine Bahn durch Erklärung, Verordnung oder Bescheid eingeordnet (etwa nach § 11), zählt diese Einordnung und nicht unsere Bewertung.
* **Oberleitungs-Omnibusse** sind Straßenbahnen, außer bei der Haftung für Schäden beim Betrieb.
* **Ausgenommen:** bestimmte Materialbahnen von Betrieben und Feldbahnen (§ 8 Abs 2).

Für die Berechtigungen (§§ 14 bis 17) bleibt die Einteilung in `EisbG/Genehmigung.lean` maßgeblich; dort ist auch die Unterscheidung vernetzter und nicht vernetzter Nebenbahnen angelegt.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "EisenbahnG 1957 §…" --gericht Vwgh` und `--gericht Vfgh` sowie `ris.py judikatur "EisbG §…" --gericht Justiz` (der OGH führt das Gesetz als „EisbG“; unter „EisenbahnG 1957“ gibt es dort keine Treffer). Gelesen sind die Rechtssätze, nicht die Entscheidungstexte.
Treffer VwGH/VfGH/OGH: § 1 20/0/1, § 1a 3/1/0, § 1b 4/0/0, § 2 0/2/0, § 3 2/0/0, § 4 11/0/0, § 5 10/0/0, § 7 9/0/0, § 8 2/0/2, § 9 0/0/1, § 9b 4/0/0, § 10 69/4/0, § 10a 4/0/0, § 11 26/0/2, übrige 0.

* **VwGH Ra 2015/03/0067** (ECLI:AT:VWGH:2016:RA2015030067.L02): »Für die korrekte Einordnung einer Eisenbahn kommt es grundsätzlich nicht auf die Bezeichnung der Eisenbahnlinie in einer Konzessionsurkunde an.« Deshalb ist `bescheid` in `einordnen` nur eine wirkliche Erklärung, Verordnung oder Feststellung.
* **VwGH 2012/03/0156** (ECLI:AT:VWGH:2014:2012030156.X09): Bei Bahnen, die teilweise im Straßenraum liegen, kommt es darauf an, ob die Gegebenheiten »weitaus überwiegend denen einer Straßenbahn oder denen einer Nebenbahn oder Hauptbahn entsprechen«; die ganze Bahn fällt in eine Kategorie (X10). Deshalb das Merkmal `gesamtbildStrassenbahn`; es gilt nur für Bahnen im Straßenraum, nicht für Ortsbahnen auf eigenem Bahnkörper.
* **VwGH Ra 2022/03/0209** (ECLI:AT:VWGH:2023:RA2022030209.L03): § 11 bezieht sich nur auf Fälle, in denen die Entscheidung »eines Gerichtes oder einer anderen Verwaltungsbehörde (nicht der Eisenbahnbehörde selbst)« von der Frage abhängt. Deshalb die Eingabe `eisenbahnbehoerde`.
* **OGH 2 Ob 19/97a** (RS0111196): Kommt es im Haftungsprozess nicht darauf an, ob die Einrichtung eine Eisenbahn ist, ist § 11 nicht anzuwenden. Das ist `haengtAbVon`.
* **VwGH Ra 2018/16/0008** (ECLI:AT:VWGH:2018:RA2018160008.L01): Ob eine Anlage der Bahn unmittelbar oder mittelbar dient, ist keine Vorfrage des § 11.
* **VwGH Ro 2023/03/0001** (ECLI:AT:VWGH:2023:RO2023030001.J02) und **Ra 2023/03/0133**: Die Traktion ist auch sichergestellt, wenn ein anderes Unternehmen sie als Traktionär erbringt (`Verkehrsleistung.diensteMitTraktion`).
* Zu § 10 (Eisenbahnanlagen, 69 Rechtssätze): Entscheidend ist die Zweckbestimmung, ein bloß wirtschaftlicher Zusammenhang oder der Bau der Bahn genügt nicht (VwGH Ro 2014/03/0008, 2011/03/0079). Das Modell führt diese Wertung als Eingabe `dientBetriebOderVerkehr`.
* Ältere Rechtssätze zu Seil- und Materialseilbahnen und zum Baurecht der Länder betreffen Rechtslagen oder Fragen außerhalb dieser Paragraphen und sind nicht abgebildet.

## Annahmen

* Zeitlich: Gerechnet wird die geltende Fassung. § 9b, § 12 Abs 1a, § 14c, § 15c, § 15j Abs 2, § 17 und § 17c gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14); für Sachverhalte davor ist das Modell nicht anwendbar.
* „Dazu zählen“ in § 4 Abs 1 wird nicht als abschließend gelesen: Auch ohne Erklärung ist eine Bahn größerer Verkehrsbedeutung Hauptbahn (VwGH 2012/03/0156, ECLI:AT:VWGH:2014:2012030156.X07: »wobei Eisenbahnen mit größerer Verkehrsbedeutung als Hauptbahnen gelten«).
* § 5 Abs 1 Z 1: straßenabhängig sind nur Bahnen, die beide Merkmale (lit a und b) haben.
* § 1e: Für Sitze außerhalb der genannten Staaten ist das Ergebnis `offen`, weil der Satz nur sagt, welche Staaten es sein „können“.
* § 1d Abs 2 gilt nur für ein getrenntes Infrastruktur- und Verkehrsunternehmen, nicht für ein integriertes.

## Nicht modelliert

* @nicht-modelliert 10011302/p1c/t1/satz2: Zuordnung der Rechte und Pflichten eines integrierten Unternehmens zu seinen zwei Funktionen.
* @nicht-modelliert 10011302/p1c/z1: Rechte und Pflichten als Infrastrukturunternehmen gelten für diese Funktion.
* @nicht-modelliert 10011302/p1c/z2: Rechte und Pflichten als Verkehrsunternehmen gelten für diese Funktion.
* @nicht-modelliert 10011302/p1f: reine Begriffsbestimmung (Stadt- und Vorortverkehr); wann ein Dienst dazu gehört, ist Eingabe bei § 16.
* @nicht-modelliert 10011302/p1g: reine Begriffsbestimmung (Regionalverkehr); Eingabe bei § 16.
* @nicht-modelliert 10011302/p7/t1/satz2: Anschlussbahnen werden nach der Art der Betriebsführung eingeteilt, ohne Rechtsfolge in diesen Paragrafen.
* @nicht-modelliert 10011302/p7/z1: Art Eigenbetrieb mit Triebfahrzeugen, ohne eigene Folge.
* @nicht-modelliert 10011302/p7/z2: Art Eigenbetrieb mit Verschubeinrichtungen, ohne eigene Folge.
* @nicht-modelliert 10011302/p7/z3: Art „ohne Eigenbetrieb“, ohne eigene Folge.
* @nicht-modelliert 10011302/p9: Beschreibung der gemeinsamen Sicherheitsmethoden, die die Europäische Kommission erlässt; Folgen im 11. Teil.
* @nicht-modelliert 10011302/p9a: Beschreibung der gemeinsamen Sicherheitsziele der Europäischen Kommission; Folgen im 11. Teil.
* @nicht-modelliert 10011302/p9b/abs1: Definition des Standes der Technik aus Wertungen; im Einzelfall Gutachterfrage.
* @nicht-modelliert 10011302/p10a: Verweis auf den Anhang I der Richtlinie 2012/34/EU, deren Text hier nicht nachgelesen ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 11 EisbG: Bahnarten, Eisenbahnunternehmen, vertikale Integration, Verkehrsarten, Geltungsbereich, Vorfrage | `eisbg_einordnung_entscheidung_geht_vor`, `eisbg_trolleybus_haftung`, `eisbg_materialbahn_ausnahme`

namespace AustrianLawLean.EisbG.Bahnarten

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung
open AustrianLawLean.EisbG.Genehmigung (Bahnart)

/-! ## Verkehrsart: öffentlich oder nicht-öffentlich (§§ 1 bis 3) -/

/-- Öffentliche oder nicht-öffentliche Bahn. -/
inductive Verkehrsart where
  | oeffentlich
  | nichtOeffentlich
  | offen
  deriving DecidableEq, Repr

/-- §§ 2 und 3: Öffentlich ist eine Bahn, die dem allgemeinen Personen-, Reisegepäck- oder Güterverkehr zu dienen bestimmt ist **und** auf der die Verpflichtung zur Erbringung der Verkehrsdienste besteht. Nicht-öffentlich ist eine Bahn, die ein Unternehmen vornehmlich für eigene Zwecke betreibt. Trifft beides zu, sind die Angaben widersprüchlich.
    * @key 10011302/p2
    * @key 10011302/p3 -/
def verkehrsart (allgemeinerVerkehr befoerderungspflicht eigeneZwecke : Wertung) : Verkehrsart :=
  match und allgemeinerVerkehr befoerderungspflicht, eigeneZwecke with
  | .ja, .nein => .oeffentlich
  | .ja, _ => .offen
  | .nein, .ja => .nichtOeffentlich
  | .nein, _ => .offen
  | .offen, _ => .offen

/-- Beide Merkmale müssen vorliegen: Nur die Bestimmung für den allgemeinen Verkehr ohne Beförderungspflicht macht eine Bahn nicht öffentlich. -/
theorem eisbg_oeffentlich_braucht_pflicht :
    verkehrsart .ja .nein .ja = .nichtOeffentlich ∧ verkehrsart .ja .ja .nein = .oeffentlich ∧
    verkehrsart .ja .ja .ja = .offen ∧ verkehrsart .nein .ja .nein = .offen ∧ verkehrsart .ja .offen .nein = .offen ∧
    verkehrsart .nein .nein .ja = .nichtOeffentlich := by decide

/-! ## Einordnung nach Merkmalen (§§ 1, 4, 5, 7, 8) -/

/-- Was eine Bahn als Straßenbahn ausmacht (§ 5 Abs 1 und 2). -/
structure Strassenmerkmale where
  /-- § 5 Abs 1: für den Verkehr innerhalb eines Ortes bestimmt. -/
  innerOrts : Wertung
  /-- § 5 Abs 1 Z 1 lit a: Bau und Betrieb befinden sich zumindest teilweise im Verkehrsraum öffentlicher Straßen. -/
  anlagenImStrassenraum : Wertung
  /-- § 5 Abs 1 Z 1 lit b: Schienenfahrzeuge benützen zumindest teilweise den Straßenraum und passen sich dem Straßenverkehr an. -/
  fahrzeugeImStrassenraum : Wertung
  /-- Nur für Bahnen im Straßenraum (Z 1): Entspricht die Bahn im Gesamtbild (bauliche und betriebliche Einrichtung, Art des Verkehrs) weitaus überwiegend einer Straßenbahn und nicht einer Neben- oder Hauptbahn (VwGH 2012/03/0156, X09)? -/
  gesamtbildStrassenbahn : Wertung
  /-- § 5 Abs 1 Z 2: ausschließlich eigener Bahnkörper (Hoch-, Untergrund-, Schwebebahn oder Ähnliches). -/
  eigenerBahnkoerper : Wertung
  /-- § 5 Abs 2: verbindet mehrere benachbarte Orte und entspricht im Wesentlichen einer Ortsstraßenbahn. -/
  nachbarorteWieOrtsbahn : Wertung

/-- § 5 Abs 1 und 2: Ist die öffentliche Schienenbahn eine Straßenbahn? Das Gesamtbild zählt nur bei Bahnen im Straßenraum (Z 1); eine Ortsbahn auf eigenem Bahnkörper (Z 2, etwa eine U-Bahn) ist es ohne diese Prüfung, und Abs 2 enthält mit `nachbarorteWieOrtsbahn` einen eigenen Vergleich.
    * @key 10011302/p5/abs1/satz1
    * @key 10011302/p5/abs1/z1/satz1
    * @key 10011302/p5/abs1/z1/lita
    * @key 10011302/p5/abs1/z1/litb
    * @key 10011302/p5/abs1/z2
    * @key 10011302/p5/abs2 -/
def istStrassenbahn (m : Strassenmerkmale) : Wertung :=
  oder (und m.innerOrts (oder (und m.anlagenImStrassenraum (und m.fahrzeugeImStrassenraum m.gesamtbildStrassenbahn)) m.eigenerBahnkoerper)) m.nachbarorteWieOrtsbahn

/-- Art einer Schienenbahn nach dem Gesetz. -/
inductive Einordnung where
  | hauptbahn
  | nebenbahn
  | strassenbahn
  | anschlussbahn
  | materialbahn
  | offen
  deriving DecidableEq, Repr

/-- Die Merkmale einer Schienenbahn für die Einordnung. -/
structure Merkmale where
  /-- Öffentlich oder nicht (§§ 2, 3). -/
  art : Verkehrsart
  /-- § 4 Abs 1 Z 1: nach § 1 Hochleistungsstreckengesetz zur Hochleistungsstrecke erklärt. -/
  hochleistungsstrecke : Bool
  /-- § 4 Abs 1 Z 2: durch Verordnung zur Hauptbahn erklärt. -/
  zurHauptbahnErklaert : Bool
  /-- § 4 Abs 1: Verkehrsbedeutung („größere“). -/
  groessereBedeutung : Wertung
  strasse : Strassenmerkmale
  /-- § 7: vermittelt den Verkehr von Unternehmen mit Haupt-, Neben- oder Straßenbahnen und ist so verbunden, dass Schienenfahrzeuge übergehen können. -/
  anschlussMitUebergang : Wertung
  /-- § 8 Abs 1: für den nicht-öffentlichen Güterverkehr bestimmt. -/
  gueterverkehr : Wertung

/-- §§ 1, 4, 5 Abs 1 und 2, 7, 8 Abs 1: Welche Art ist die Schienenbahn? `bescheid` ist eine bereits getroffene Entscheidung (Verordnung, Erklärung oder Feststellung, etwa nach § 11); liegt sie vor, zählt sie. Die bloße Bezeichnung in einer Konzessionsurkunde ist keine solche Entscheidung (VwGH Ra 2015/03/0067). Die Einordnung gilt für die ganze Bahn, nicht für Teilstrecken.
    * @key 10011302/p1/t1/satz1
    * @key 10011302/p1/z1/satz1
    * @key 10011302/p1/z1/lita
    * @key 10011302/p1/z1/litb
    * @key 10011302/p1/z1/litc
    * @key 10011302/p1/z2/satz1
    * @key 10011302/p1/z2/lita
    * @key 10011302/p1/z2/litb
    * @key 10011302/p4/abs1/satz1
    * @key 10011302/p4/abs1/satz2
    * @key 10011302/p4/abs1/z1
    * @key 10011302/p4/abs1/z2
    * @key 10011302/p4/abs2
    * @key 10011302/p7/t1/satz1
    * @key 10011302/p8/abs1 -/
def einordnen (bescheid : Option Einordnung) (m : Merkmale) : Einordnung :=
  match bescheid with
  | some e => e
  | none =>
    match m.art with
    | .oeffentlich =>
      if m.hochleistungsstrecke || m.zurHauptbahnErklaert then .hauptbahn
      else
        match istStrassenbahn m.strasse with
        | .ja => .strassenbahn
        | .offen => .offen
        | .nein => match m.groessereBedeutung with
          | .ja => .hauptbahn
          | .nein => .nebenbahn
          | .offen => .offen
    | .nichtOeffentlich =>
      match m.anschlussMitUebergang, m.gueterverkehr with
      | .ja, _ => .anschlussbahn
      | .nein, .ja => .materialbahn
      | _, _ => .offen
    | .offen => .offen

/-- **Eine getroffene Entscheidung geht vor:** Bescheid oder Erklärung ersetzen die eigene Bewertung. -/
theorem eisbg_einordnung_entscheidung_geht_vor (e : Einordnung) (m : Merkmale) : einordnen (some e) m = e := by simp [einordnen]

/-- Beispiele: Eine erklärte Hochleistungsstrecke ist Hauptbahn, eine Ortsbahn im Straßenraum Straßenbahn, eine kleine öffentliche Überlandbahn Nebenbahn, der Anschluss eines Werks Anschlussbahn, eine Güterbahn ohne Anschluss Materialbahn. -/
example :
    let s : Strassenmerkmale := ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩
    let strab : Strassenmerkmale := { s with innerOrts := .ja, anlagenImStrassenraum := .ja, fahrzeugeImStrassenraum := .ja, gesamtbildStrassenbahn := .ja }
    let ubahn : Strassenmerkmale := { s with innerOrts := .ja, eigenerBahnkoerper := .ja }
    let m : Merkmale := ⟨.oeffentlich, false, false, .nein, s, .nein, .nein⟩
    einordnen none m = .nebenbahn ∧
    einordnen none { m with hochleistungsstrecke := true } = .hauptbahn ∧
    einordnen none { m with zurHauptbahnErklaert := true } = .hauptbahn ∧
    einordnen none { m with groessereBedeutung := .ja } = .hauptbahn ∧
    einordnen none { m with groessereBedeutung := .offen } = .offen ∧
    einordnen none { m with strasse := strab } = .strassenbahn ∧
    einordnen none { m with groessereBedeutung := .ja, strasse := strab } = .strassenbahn ∧
    einordnen none { m with strasse := { strab with fahrzeugeImStrassenraum := .nein } } = .nebenbahn ∧
    einordnen none { m with strasse := { strab with anlagenImStrassenraum := .nein } } = .nebenbahn ∧
    einordnen none { m with strasse := { strab with innerOrts := .nein } } = .nebenbahn ∧
    einordnen none { m with strasse := { strab with gesamtbildStrassenbahn := .nein } } = .nebenbahn ∧
    einordnen none { m with groessereBedeutung := .ja, strasse := { strab with gesamtbildStrassenbahn := .nein } } = .hauptbahn ∧
    einordnen none { m with strasse := { strab with gesamtbildStrassenbahn := .offen } } = .offen ∧
    einordnen none { m with strasse := ubahn } = .strassenbahn ∧
    einordnen none { m with strasse := { ubahn with innerOrts := .offen } } = .offen ∧
    einordnen none { m with strasse := { s with nachbarorteWieOrtsbahn := .ja } } = .strassenbahn ∧
    einordnen none { m with art := .offen } = .offen ∧
    einordnen none { m with art := .nichtOeffentlich, anschlussMitUebergang := .ja } = .anschlussbahn ∧
    einordnen none { m with art := .nichtOeffentlich, gueterverkehr := .ja } = .materialbahn ∧
    einordnen none { m with art := .nichtOeffentlich, anschlussMitUebergang := .offen, gueterverkehr := .ja } = .offen ∧
    einordnen none { m with art := .nichtOeffentlich } = .offen ∧
    einordnen (some .strassenbahn) m = .strassenbahn := by decide

/-! ## Oberleitungs-Omnibusse (§ 5 Abs 3) -/

/-- § 5 Abs 3: Oberleitungs-Omnibusse gelten als Straßenbahnen, außer wenn es um die Haftung für Schäden beim Betrieb eines Oberleitungs-Kraftfahrzeuges geht, auch wenn ortsfeste eisenbahntechnische Einrichtungen beteiligt sind.
    * @key 10011302/p5/abs3 -/
def oberleitungsbusAlsStrassenbahn (haftungBetriebsschaden : Bool) : Wertung :=
  if haftungBetriebsschaden then .nein else .ja

/-- **Trolleybus:** Straßenbahn im Sinne des Gesetzes, aber nicht für die Haftung für Betriebsschäden. -/
theorem eisbg_trolleybus_haftung : oberleitungsbusAlsStrassenbahn true = .nein ∧ oberleitungsbusAlsStrassenbahn false = .ja := by decide

/-! ## Geltungsbereich (§ 8 Abs 2) -/

/-- § 8 Abs 2: Das Gesetz ist nicht anwendbar auf Materialbahnen ohne beschränkt-öffentlichen Verkehr, die Bestandteil eines Bergwerks, eines gewerblichen oder eines land- oder forstwirtschaftlichen Betriebes sind, und auf Bahnen ohne besondere Herstellung des Unterbaues (Feldbahnen).
    * @key 10011302/p8/abs2 -/
def gesetzAnwendbar (art : Bahnart) (beschraenktOeffentlicherVerkehr bestandteilEinesBetriebs feldbahn : Bool) : Bool :=
  !(feldbahn || (art == .materialbahn && !beschraenktOeffentlicherVerkehr && bestandteilEinesBetriebs))

/-- **Ausgenommene Bahnen:** Die Werksbahn eines Bergwerks fällt heraus, nicht aber mit beschränkt-öffentlichem Verkehr und nicht als Anschlussbahn; Feldbahnen immer. -/
theorem eisbg_materialbahn_ausnahme :
    gesetzAnwendbar .materialbahn false true false = false ∧ gesetzAnwendbar .materialbahn true true false = true ∧
    gesetzAnwendbar .materialbahn false false false = true ∧ gesetzAnwendbar .anschlussbahn false true false = true ∧
    gesetzAnwendbar .anschlussbahn false false true = false := by decide

/-! ## Vernetzung und Unternehmen (§§ 1a bis 1e) -/

/-- § 1a Satz 2 und 3: Sind Haupt- oder Nebenbahnen vernetzt? Ein Übergang von Schienenfahrzeugen über die örtliche Verknüpfung hinaus ohne Spurwechsel und ohne technische Hilfsmittel (etwa Rollschemel), oder eine grenzüberschreitende Verknüpfung mit gleichartigen Bahnen im Nachbarstaat.
    * @key 10011302/p1a/t1/satz2
    * @key 10011302/p1a/t1/satz3 -/
def vernetzt (uebergang spurwechsel hilfsmittel grenzueberschreitendGleichartig : Bool) : Bool :=
  (uebergang && !spurwechsel && !hilfsmittel) || grenzueberschreitendGleichartig

example :
    vernetzt true false false false = true ∧ vernetzt true true false false = false ∧ vernetzt true false true false = false ∧
    vernetzt false false false false = false ∧ vernetzt false true true true = true := by decide

/-- § 1a Satz 1: Eisenbahninfrastrukturunternehmen ist ein Eisenbahnunternehmen, das dem Bau und Betrieb von Haupt- und Nebenbahnen dient (ausgenommen nicht vernetzte Nebenbahnen) und darüber verfügungsberechtigt ist.
    * @key 10011302/p1a/t1/satz1 -/
def infrastrukturunternehmen (bahn : Bahnart) (verfuegungsberechtigt : Bool) : Bool :=
  (bahn == .hauptbahn || bahn == .vernetzteNebenbahn) && verfuegungsberechtigt

example :
    infrastrukturunternehmen .hauptbahn true = true ∧ infrastrukturunternehmen .vernetzteNebenbahn true = true ∧
    infrastrukturunternehmen .nichtVernetzteNebenbahn true = false ∧ infrastrukturunternehmen .strassenbahn true = false ∧
    infrastrukturunternehmen .hauptbahn false = false := by decide

/-- Was ein Unternehmen auf der Schiene leistet (§ 1b). -/
inductive Verkehrsleistung where
  /-- Verkehrsdienste mit sichergestellter Traktion. -/
  | diensteMitTraktion
  /-- Nur die Traktionsleistung. -/
  | nurTraktion
  /-- Verkehrsdienste ohne sichergestellte Traktion. -/
  | diensteOhneTraktion
  deriving DecidableEq, Repr

/-- § 1b: Eisenbahnverkehrsunternehmen ist, wer auf der Infrastruktur von Hauptbahnen oder vernetzten Nebenbahnen Verkehrsdienste mit Traktion (oder nur die Traktion) erbringt **und** eine Verkehrsgenehmigung, Verkehrskonzession oder gleichzuhaltende Genehmigung (§ 41) hat.
    * @key 10011302/p1b -/
def verkehrsunternehmen (bahn : Bahnart) (l : Verkehrsleistung) (genehmigtOderKonzessioniert : Bool) : Bool :=
  (bahn == .hauptbahn || bahn == .vernetzteNebenbahn) && l != .diensteOhneTraktion && genehmigtOderKonzessioniert

example :
    verkehrsunternehmen .hauptbahn .diensteMitTraktion true = true ∧ verkehrsunternehmen .vernetzteNebenbahn .nurTraktion true = true ∧
    verkehrsunternehmen .hauptbahn .diensteOhneTraktion true = false ∧ verkehrsunternehmen .hauptbahn .diensteMitTraktion false = false ∧
    verkehrsunternehmen .strassenbahn .diensteMitTraktion true = false := by decide

/-- § 1c Satz 1: integriert ist, wer zugleich Infrastruktur- und Verkehrsunternehmen ist. Das müssen nicht dieselben Strecken sein: `infrastruktur` ist die Bahn, über die es verfügt, `verkehr` die, auf der es fährt.
    * @key 10011302/p1c/t1/satz1 -/
def integriert (infrastruktur : Bahnart) (verfuegungsberechtigt : Bool) (verkehr : Bahnart) (l : Verkehrsleistung) (genehmigtOderKonzessioniert : Bool) : Bool :=
  infrastrukturunternehmen infrastruktur verfuegungsberechtigt && verkehrsunternehmen verkehr l genehmigtOderKonzessioniert

example :
    integriert .hauptbahn true .hauptbahn .diensteMitTraktion true = true ∧ integriert .vernetzteNebenbahn true .hauptbahn .diensteMitTraktion true = true ∧
    integriert .hauptbahn false .hauptbahn .diensteMitTraktion true = false ∧ integriert .hauptbahn true .hauptbahn .diensteMitTraktion false = false ∧
    integriert .strassenbahn true .hauptbahn .diensteMitTraktion true = false ∧ integriert .hauptbahn true .strassenbahn .diensteMitTraktion true = false := by decide

/-- Kontrolle im Sinne der EG-Fusionskontrollverordnung (§ 1d Abs 1 Z 1 bis 3), jeweils nur, wenn das Verkehrsunternehmen Dienste auf dem Netz des Infrastrukturunternehmens erbringt. -/
structure Kontrolle where
  /-- Z 1: Ein Dritter kontrolliert zugleich beide. -/
  gemeinsamerDritter : Bool
  /-- Z 2: Das Verkehrsunternehmen kontrolliert das Infrastrukturunternehmen. -/
  verkehrKontrolliertInfrastruktur : Bool
  /-- Z 3: Das Infrastrukturunternehmen kontrolliert das Verkehrsunternehmen. -/
  infrastrukturKontrolliertVerkehr : Bool

/-- § 1d: Vertikal integriert? `integriertesUnternehmen` ist ein integriertes Eisenbahnunternehmen (§ 1c). `ausnahmeStaat`: die beiden Unternehmen sind völlig voneinander unabhängig, aber unmittelbar vom Bund oder einem Land ohne Zwischenstelle kontrolliert (Abs 2). Widersprüchliche Angaben ergeben `offen`.
    * @key 10011302/p1d/abs1/satz1
    * @key 10011302/p1d/abs1/z1
    * @key 10011302/p1d/abs1/z2
    * @key 10011302/p1d/abs1/z3
    * @key 10011302/p1d/abs2 -/
def vertikalIntegriert (integriertesUnternehmen : Bool) (k : Kontrolle) (ausnahmeStaat : Bool) : Wertung :=
  if ausnahmeStaat then
    (if integriertesUnternehmen || k.verkehrKontrolliertInfrastruktur || k.infrastrukturKontrolliertVerkehr then .offen else .nein)
  else ofBool (integriertesUnternehmen || k.gemeinsamerDritter || k.verkehrKontrolliertInfrastruktur || k.infrastrukturKontrolliertVerkehr)

/-- **Staatsbetriebe:** Kontrolliert nur der Staat unmittelbar zwei völlig unabhängige Unternehmen, sind sie nicht vertikal integriert. -/
theorem eisbg_staatliche_trennung_nicht_integriert :
    vertikalIntegriert false ⟨true, false, false⟩ true = .nein ∧ vertikalIntegriert false ⟨true, false, false⟩ false = .ja ∧
    vertikalIntegriert true ⟨false, false, false⟩ false = .ja ∧ vertikalIntegriert false ⟨false, true, false⟩ false = .ja ∧
    vertikalIntegriert false ⟨false, false, true⟩ false = .ja ∧ vertikalIntegriert false ⟨false, false, false⟩ false = .nein ∧
    vertikalIntegriert true ⟨false, false, false⟩ true = .offen ∧ vertikalIntegriert false ⟨false, true, false⟩ true = .offen ∧
    vertikalIntegriert false ⟨false, false, true⟩ true = .offen := by decide

/-- Staat des Sitzes eines Verkehrsunternehmens. -/
inductive Staatsart where
  | euMitglied
  | ewrOhneEu
  | schweiz
  | drittstaat
  deriving DecidableEq, Repr

/-- § 1e: Internationale Gruppierung: mindestens zwei Verkehrsunternehmen mit Sitz in verschiedenen Staaten zum Zweck grenzüberschreitender Dienste. `sitze` nennt je Unternehmen eine Nummer des Sitzstaates und seine Art. `offen` bei einem Drittstaat.
    * @key 10011302/p1e/t1/satz1
    * @key 10011302/p1e/t1/satz2 -/
def internationaleGruppierung (sitze : List (Nat × Staatsart)) (zweckGrenzueberschreitend : Bool) : Wertung :=
  if (sitze.map Prod.fst).eraseDups.length < 2 || !zweckGrenzueberschreitend then .nein
  else if sitze.any (fun s => s.2 == .drittstaat) then .offen else .ja

example :
    internationaleGruppierung [(1, .euMitglied), (2, .schweiz)] true = .ja ∧ internationaleGruppierung [(1, .euMitglied), (2, .ewrOhneEu)] true = .ja ∧
    internationaleGruppierung [(1, .euMitglied), (1, .euMitglied)] true = .nein ∧ internationaleGruppierung [(1, .euMitglied)] true = .nein ∧
    internationaleGruppierung [(1, .euMitglied), (2, .euMitglied)] false = .nein ∧ internationaleGruppierung [(1, .euMitglied), (2, .drittstaat)] true = .offen := by decide

/-! ## Grenzüberschreitender Verkehr (§§ 1h, 1i) -/

/-- § 1h: internationaler Güterverkehr: Der Zug überquert mindestens eine Grenze eines Mitgliedstaates der EU, einer EWR-Vertragspartei oder der Schweiz. Wird er erweitert oder geteilt, müssen alle Fahrzeuge eine Grenze überqueren.
    * @key 10011302/p1h -/
def internationalerGueterverkehr (grenzeVertragsstaat erweitertOderGeteilt alleFahrzeugeUeberqueren : Bool) : Bool :=
  grenzeVertragsstaat && (!erweitertOderGeteilt || alleFahrzeugeUeberqueren)

example :
    internationalerGueterverkehr true false false = true ∧ internationalerGueterverkehr true true false = false ∧
    internationalerGueterverkehr true true true = true ∧ internationalerGueterverkehr false false true = false := by decide

/-- § 1i: grenzüberschreitender Personenverkehrsdienst: mindestens eine Grenze eines **EU- oder EWR-Staates** (die Schweiz nennt § 1i nicht) und Hauptzweck die Fahrgastbeförderung zwischen Bahnhöfen in verschiedenen EU- und EWR-Staaten.
    * @key 10011302/p1i -/
def grenzueberschreitenderPersonenverkehr (grenzeEuEwr : Bool) (hauptzweckZwischenStaaten : Wertung) (geteilt alleFahrzeugeUeberqueren : Bool) : Wertung :=
  und (ofBool (grenzeEuEwr && (!geteilt || alleFahrzeugeUeberqueren))) hauptzweckZwischenStaaten

example :
    grenzueberschreitenderPersonenverkehr true .ja false false = .ja ∧ grenzueberschreitenderPersonenverkehr false .ja false false = .nein ∧
    grenzueberschreitenderPersonenverkehr true .ja true false = .nein ∧ grenzueberschreitenderPersonenverkehr true .ja true true = .ja ∧
    grenzueberschreitenderPersonenverkehr true .nein false false = .nein ∧ grenzueberschreitenderPersonenverkehr true .offen false false = .offen := by decide

/-! ## Stand der Technik, Anlagen, Akteure (§§ 9b, 10, 10b) -/

/-- Woraus eine anerkannte Regel der Technik stammt (§ 9b Abs 3). -/
inductive Regelquelle where
  /-- Einschlägige TSI (§ 89). -/
  | tsi
  /-- In den geltenden TSI angeführte europäische Norm. -/
  | normInTsi
  /-- Einschlägige nationale Vorschrift oder europäisch harmonisierte Norm. -/
  | nationalOderHarmonisiert
  /-- Etwas anderes. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 9b Abs 3: Ist die Quelle eine anerkannte Regel der Technik? `ersatzfall`: keine TSI anwendbar oder keine in den TSI angeführte Norm kommt zur Anwendung. Die Aufzählung ist mit „insbesondere“ nicht abschließend.
    * @key 10011302/p9b/abs3 -/
def anerkannteRegel (q : Regelquelle) (ersatzfall : Bool) : Wertung :=
  match q with
  | .tsi => .ja
  | .normInTsi => .ja
  | .nationalOderHarmonisiert => if ersatzfall then .ja else .offen
  | .sonstige => .offen

/-- § 9b Abs 2: Soweit die Einhaltung anerkannter Regeln nachgewiesen ist, gilt der Nachweis des Standes der Technik jedenfalls als erbracht. Ohne diesen Nachweis ist die Frage nach dem Stand der Technik offen.
    * @key 10011302/p9b/abs2 -/
def standDerTechnikNachgewiesen (einhaltungNachgewiesen : Bool) : Wertung :=
  if einhaltungNachgewiesen then .ja else .offen

/-- Beispiele: TSI und angeführte Normen zählen, nationale Vorschriften im Ersatzfall; ohne Nachweis bleibt der Stand der Technik offen. -/
example :
    anerkannteRegel .tsi false = .ja ∧ anerkannteRegel .normInTsi false = .ja ∧ anerkannteRegel .nationalOderHarmonisiert true = .ja ∧
    anerkannteRegel .nationalOderHarmonisiert false = .offen ∧ anerkannteRegel .sonstige true = .offen ∧
    standDerTechnikNachgewiesen true = .ja ∧ standDerTechnikNachgewiesen false = .offen := by decide

/-- Was ein Vermögenswert ist (§ 10 Satz 1). -/
inductive Anlagenart where
  | bau
  | ortsfesteSicherungseinrichtung
  | grundstueck
  | sonstiges
  deriving DecidableEq, Repr

/-- § 10: Eisenbahnanlagen sind Bauten, ortsfeste sicherungstechnische Einrichtungen und Grundstücke, die ganz oder teilweise, unmittelbar oder mittelbar der Abwicklung oder Sicherung des Betriebes oder Verkehrs dienen. Ein räumlicher Zusammenhang mit der Infrastruktur ist nicht nötig. `bescheid` ist eine Entscheidung nach § 11.
    * @key 10011302/p10/t1/satz1
    * @key 10011302/p10/t1/satz2 -/
def eisenbahnanlage (a : Anlagenart) (dientBetriebOderVerkehr : Wertung) (bescheid : Option Bool) : Wertung :=
  match bescheid with
  | some b => ofBool b
  | none => und (ofBool (a != .sonstiges)) dientBetriebOderVerkehr

/-- Beispiele: Ein Grundstück, das der Bahn dient, ist Anlage; ein Fahrzeug nicht; ein Bescheid geht vor. -/
example :
    eisenbahnanlage .grundstueck .ja none = .ja ∧ eisenbahnanlage .bau .ja none = .ja ∧ eisenbahnanlage .ortsfesteSicherungseinrichtung .ja none = .ja ∧
    eisenbahnanlage .sonstiges .ja none = .nein ∧ eisenbahnanlage .bau .nein none = .nein ∧ eisenbahnanlage .bau .offen none = .offen ∧
    eisenbahnanlage .sonstiges .nein (some true) = .ja ∧ eisenbahnanlage .bau .ja (some false) = .nein := by decide

/-- Eine Rolle aus § 10b Abs 2, oder eine andere Person. -/
inductive Rolle where
  | eisenbahnunternehmen
  | hersteller
  | instandhaltungsbetrieb
  | halter
  | dienstleister
  | befoerderer
  | absender
  | empfaenger
  | verlader
  | entlader
  | befueller
  | entleerer
  | andere
  deriving DecidableEq, Repr

/-- § 10b: Akteur ist jedes Eisenbahnunternehmen, jede in Abs 2 genannte Rolle und sonst, wer die Sicherheit potentiell beeinflussen kann. Die Aufzählung in Abs 2 ist mit „insbesondere“ nicht abschließend.
    * @key 10011302/p10b/abs1
    * @key 10011302/p10b/abs2/satz1
    * @key 10011302/p10b/abs2/z1
    * @key 10011302/p10b/abs2/z2
    * @key 10011302/p10b/abs2/z3
    * @key 10011302/p10b/abs2/z4
    * @key 10011302/p10b/abs2/z5
    * @key 10011302/p10b/abs2/z6
    * @key 10011302/p10b/abs2/z8
    * @key 10011302/p10b/abs2/z9/satz1
    * @key 10011302/p10b/abs2/z9/lita
    * @key 10011302/p10b/abs2/z9/litb
    * @key 10011302/p10b/abs2/z9/litc
    * @key 10011302/p10b/abs2/z10
    * @key 10011302/p10b/abs2/z11 -/
def akteur (r : Rolle) (kannSicherheitBeeinflussen : Wertung) : Wertung :=
  match r with
  | .andere => kannSicherheitBeeinflussen
  | _ => .ja

/-- **Akteur:** Auch wer nur verlädt oder absendet, ist Akteur; eine unbenannte Person nur, wenn sie die Sicherheit beeinflussen kann. -/
theorem eisbg_verlader_ist_akteur :
    akteur .verlader .nein = .ja ∧ akteur .eisenbahnunternehmen .nein = .ja ∧ akteur .andere .ja = .ja ∧ akteur .andere .nein = .nein ∧ akteur .andere .offen = .offen := by decide

/-- § 10b Abs 2 Z 7: Wer ist Empfänger? Bei Beförderung mit Vertrag, wer die Güter danach erhalten soll; ohne Vertrag, wer sie bei Ankunft übernimmt.
    * @key 10011302/p10b/abs2/z7 -/
def empfaenger (mitBefoerderungsvertrag erhaeltNachVertrag uebernimmtBeiAnkunft : Bool) : Bool :=
  if mitBefoerderungsvertrag then erhaeltNachVertrag else uebernimmtBeiAnkunft

example :
    empfaenger true true false = true ∧ empfaenger true false true = false ∧ empfaenger false false true = true ∧ empfaenger false true false = false := by decide

/-! ## Vorfragen (§ 11) -/

/-- Welche Vorfrage ein Gericht oder eine Behörde klären muss (§ 11 lit a bis e). -/
inductive Vorfrage where
  /-- lit a: Ist die Beförderungseinrichtung eine Eisenbahn? -/
  | istEisenbahn
  /-- lit b: Welche Art Eisenbahn ist sie? -/
  | welcheBahnart
  /-- lit c: Werksverkehr oder beschränkt-öffentlicher Verkehr? -/
  | verkehrNachParagraph17b
  /-- lit d: Ist eine Anlage Eisenbahnanlage? -/
  | istEisenbahnanlage
  /-- lit e: Erhebliche Beeinträchtigung nach § 18c? -/
  | erheblicheBeeintraechtigung
  /-- Eine andere Vorfrage. -/
  | andere
  deriving DecidableEq, Repr

/-- § 11: Muss vorher die Entscheidung der Bundesministerin (des Bundesministers) eingeholt werden? Nur, wenn die Entscheidung von der Klärung abhängt, und nur für Gerichte und andere Verwaltungsbehörden: Die Eisenbahnbehörde selbst (und das Verwaltungsgericht in der Eisenbahnsache) entscheidet die Frage selbst (`eisenbahnbehoerde`; VwGH Ra 2022/03/0209). Für andere Vorfragen ordnet § 11 nichts an.
    * @key 10011302/p11/t1/satz1
    * @key 10011302/p11/lita
    * @key 10011302/p11/litb
    * @key 10011302/p11/litc
    * @key 10011302/p11/litd
    * @key 10011302/p11/lite
    * @key 10011302/p11/s1 -/
def ministerEntscheidungEinholen (f : Vorfrage) (haengtAbVon eisenbahnbehoerde : Bool) : Bool :=
  haengtAbVon && !eisenbahnbehoerde && f != .andere

/-- **Vorfrage:** Ob eine Anlage zur Bahn gehört, entscheidet für andere Behörden zuerst das Ministerium, die Eisenbahnbehörde selbst. -/
theorem eisbg_vorfrage_minister :
    ministerEntscheidungEinholen .istEisenbahnanlage true false = true ∧ ministerEntscheidungEinholen .istEisenbahnanlage false false = false ∧
    ministerEntscheidungEinholen .istEisenbahnanlage true true = false ∧
    ministerEntscheidungEinholen .andere true false = false ∧ ministerEntscheidungEinholen .welcheBahnart true false = true := by decide

end AustrianLawLean.EisbG.Bahnarten
