import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Stand der Technik, bewilligungsfreie Vorhaben, Typengenehmigung (§§ 12a bis 12c WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 12a (`NOR40151467`), § 12b (`NOR40044084`), § 12c (`NOR40044085`). § 12a gilt in dieser Fassung seit 1. Jänner 2014. Die Verordnungen nach diesen Bestimmungen sind nicht gelesen.

Zitate:
* **§ 12a WRG:**
  * § 12a Abs 1 Satz 1: „Der Stand der Technik im Sinne dieses Bundesgesetzes ist der auf den einschlägigen wissenschaftlichen Erkenntnissen beruhende Entwicklungsstand fortschrittlicher Verfahren, Einrichtungen oder Betriebsweisen, deren Funktionstüchtigkeit erprobt und erwiesen ist.“
  * § 12a Abs 1 Satz 2: „Bei der Bestimmung des Standes der Technik sind insbesondere jene vergleichbaren Verfahren, Einrichtungen oder Betriebsweisen heranzuziehen, welche am wirksamsten zur Erreichung eines allgemein hohen Schutzniveaus für die Umwelt insgesamt sind.“
  * § 12a Abs 1 Satz 3: „Bei der Festlegung des Standes der Technik sind unter Beachtung der sich aus einer bestimmten Maßnahme ergebenden Kosten und ihres Nutzens und des Grundsatzes der Vorsorge und der Vorbeugung im Allgemeinen wie auch im Einzelfall die Kriterien des Anhangs G zu berücksichtigen.“
  * § 12a Abs 2: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann durch Verordnung für bestimmte Wasserbenutzungen sowie für diesem Bundesgesetz unterliegende Anlagen und Maßnahmen den maßgeblichen Stand der Technik bestimmen.“
  * § 12a Abs 3 Satz 1: „Der Stand der Technik ist bei allen Wasserbenutzungen sowie diesem Bundesgesetz unterliegenden Anlagen und Maßnahmen, nach Maßgabe der nachfolgenden Bestimmungen sowie den auf diesem Bundesgesetz basierenden Verordnungen einzuhalten.“
  * § 12a Abs 3 Satz 2: „Sofern der Antragsteller nachweist, dass im Einzelfall auf Grund besonderer Umstände mit wirtschaftlich zumutbarem Aufwand der Stand der Technik nicht eingehalten werden kann bzw. technisch nicht herstellbar ist, darf eine Bewilligung mit weniger strengen Regelungen dann erteilt werden, wenn dies im Hinblick auf die gegebenen wasserwirtschaftlichen Verhältnisse vorübergehend hingenommen werden kann.“
  * § 12a Abs 3 Satz 3: „Eine solche Ausnahme ist kurz zu befristen und mit den gebotenen Vorkehrungen, Auflagen oder Nebenbestimmungen zu versehen.“
  * § 12a Abs 3 Satz 4: „Dem Antrag sind die zu seiner Prüfung erforderlichen Unterlagen, insbesondere jene nach § 103 anzuschließen.“
  * § 12a Abs 3 Satz 5: „Es besteht die Möglichkeit zur Erhebung einer Amtsbeschwerde (§ 116).“
  * § 12a Abs 4: „In einer Verordnung nach Abs. 2 kann für bestimmte Vorhaben die Anwendung des Anzeigeverfahrens (§ 114) vorgesehen werden.“
* **§ 12b WRG:**
  * § 12b Abs 1 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann durch Verordnung Vorhaben von minderer wasserwirtschaftlicher Bedeutung nach den §§ 9, 10, 31c, 32 und 38 bewilligungsfrei stellen.“
  * § 12b Abs 1 Satz 2: „Ein Vorhaben von minderer wasserwirtschaftlicher Bedeutung ist dann gegeben, wenn unter Zugrundelegung der wasserwirtschaftlichen Verhältnisse und Entwicklung öffentliche Interessen (§ 105) nicht beeinträchtigt werden.“
  * § 12b Abs 1 Satz 3: „Derartige Vorhaben sind der Behörde zu melden.“
  * § 12b Abs 2: „Wenn die wasserwirtschaftlichen Verhältnisse es auf Grund des Zusammentreffens mehrerer bewilligungsfreier Tatbestände erfordern, kann der Landeshauptmann durch Verordnung Vorhaben der Bewilligungspflicht unterstellen sowie geeignete Maßnahmen verfügen, um negative Auswirkungen von Summationseffekten hintanzuhalten.“
* **§ 12c WRG:**
  * § 12c Abs 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann durch Verordnung die Möglichkeit einer Typisierung von Anlagen oder Anlagenteilen vorsehen.“
  * § 12c Abs 2 Satz 1: „Eine Typengenehmigung kann auf Antrag für Anlagen oder Anlagenteile erteilt werden.“
  * § 12c Abs 2 Satz 2: „Die für eine Typisierung beantragten Anlagen oder Anlagenteile sind einem Typenprüfungsverfahren zu unterziehen.“
  * § 12c Abs 2 Satz 3: „Die positive Beurteilung der geprüften Anlage oder des geprüften Anlagenteils ist Voraussetzung für die Erlangung der Typengenehmigung.“
  * § 12c Abs 2 Satz 4: „Genehmigende Stelle ist der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft.“
  * § 12c Abs 2 Satz 5: „Er kann sich erforderlichenfalls gemäß Abs. 5 auch unabhängiger nichtamtlicher technischer Sachverständiger bedienen.“
  * § 12c Abs 3 Satz 1: „Bei der Typengenehmigung ist ein Typengenehmigungszeichen zu vergeben.“
  * § 12c Abs 3 Satz 2: „Ist eine Type gemäß dieser Bestimmung genehmigt, so gelten alle Anlagen oder Anlagenteile, die dieser Type entsprechen, als genehmigt.“
  * § 12c Abs 3 Satz 3: „Die Entsprechung von Type und seriellem Produkt wird durch Werkskontrollen überprüft.“
  * § 12c Abs 4 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann durch Verordnung folgende Bereiche einer näheren Regelung unterziehen:“
  * § 12c Abs 4 Z 1: „Inhalt und Ausstattung der Typengenehmigungsanträge sowie Bestimmungen über die Antragslegitimation;“
  * § 12c Abs 4 Z 2: „Inhalt und Ausgestaltung des Typenprüfungsverfahrens;“
  * § 12c Abs 4 Z 3: „Inhalt, Ausgestaltung und Dauer der Typengenehmigung;“
  * § 12c Abs 4 Z 4: „Bestimmungen über das Typengenehmigungszeichen;“
  * § 12c Abs 4 Z 5: „Bestimmungen über Werkskontrollen.“
  * § 12c Abs 5 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann unabhängige nichtamtliche technische Sachverständige bestellen.“
  * § 12c Abs 5 Satz 2: „Die Sachverständigen müssen für diesen Zweck besonders geeignet sein.“
  * § 12c Abs 5 Satz 3: „Die Eignungsvoraussetzungen für die Bestellung als Sachverständiger sowie nähere Festlegungen über die Ausübung der Tätigkeit und deren Vergütung können durch Verordnung des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft im Einvernehmen mit dem Bundesminister für wirtschaftliche Angelegenheiten sowie dem Bundesminister für Finanzen festgelegt werden.“
  * § 12c Abs 5 Satz 4: „Ein Verzeichnis der bestellten Sachverständigen ist im Bundesministerium für Land- und Forstwirtschaft zur allgemeinen Einsicht aufzulegen.“
  * § 12c Abs 6: „Die Kosten des Typenprüfungsverfahrens sowie der Überprüfungen trägt der Antragsteller, sie werden durch Verordnung des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft im Einvernehmen mit dem Bundesminister für Finanzen tarifmäßig festgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026, Justiz: `WRG §12a`, `WRG §12b` und `WRG §12c`, je 0 Treffer (nur unter dieser Normbezeichnung). VwGH: `WRG 1959 §12a` (48 Treffer, die ersten zehn geholt) und `WRG 1959 §12b` (0 Treffer).
* **§ 12a Abs 3, VwGH Ra 2019/07/0054** (27. 6. 2019, `ECLI:AT:VWGH:2019:RA2019070054.L02`): »Nach § 12a Abs. 3 WRG 1959 ist der Stand der Technik bei allen Wasserbenutzungen sowie diesem Bundesgesetz unterliegenden Anlagen und Maßnahmen, somit auch bei der Festlegung eines Schutzgebietes nach § 34 Abs. 1 WRG 1959, einzuhalten« Die Ausnahme (`ausnahme`) bleibt die Ausnahme.

## Annahmen

* Ob die Voraussetzungen der Ausnahme nach § 12a Abs 3 vorliegen, ist eine Wertung der Behörde. ‚Kann … nicht eingehalten werden bzw. technisch nicht herstellbar ist‘ liest das Modell als zwei Wege, beide „auf Grund besonderer Umstände“ (`ausnahme`).
* § 12b Abs 1 Satz 3 („sind der Behörde zu melden“) ist eine Pflicht; ob ihre Verletzung die Freistellung berührt, sagt der Text nicht. Das Modell knüpft die Freistellung nicht an die Meldung.

## Befunde

* **Befund in Alltagssprache (`ohne_verordnung_nicht_frei`):** Ohne eigene Verordnung ist kein Vorhaben von der Bewilligung befreit.
* **Stand der Technik braucht beides (`stand_braucht_entwicklung_und_erprobung`):** fortschrittlicher Entwicklungsstand auf wissenschaftlicher Grundlage und erprobte, erwiesene Funktionstüchtigkeit.
* **Ausnahme nur befristet (`ausnahme_ist_befristet`):** Lässt sich der Stand der Technik nicht einhalten, darf eine Bewilligung mit weniger strengen Regeln erteilt werden, wenn das vorübergehend hinnehmbar ist, und nur kurz befristet.
* **Bewilligungsfrei nur durch Verordnung (`ohne_verordnung_nicht_frei`):** Ohne Verordnung nach § 12b Abs 1 gibt es keine Freistellung; die Meldepflicht bleibt; der Landeshauptmann kann die Pflicht wieder anordnen.

## Nicht modelliert

* Die Kriterien des Anhangs G und die Abwägung von Kosten und Nutzen, der Inhalt der Verordnungen, die Kostentarife.
* @nicht-modelliert p12a/abs1/satz2: Maßstab für die Bestimmung des Standes der Technik ohne eigene Rechtsfolge
* @nicht-modelliert p12a/abs1/satz3: Abwägungsmaßstab mit Anhang G ohne eigene Rechtsfolge
* @nicht-modelliert p12a/abs2: Verordnungsermächtigung
* @nicht-modelliert p12a/abs3/satz4: Unterlagen nach § 103, Verfahren
* @nicht-modelliert p12a/abs3/satz5: Hinweis auf die Amtsbeschwerde nach § 116
* @nicht-modelliert p12a/abs4: Verordnungsermächtigung für das Anzeigeverfahren
* @nicht-modelliert p12c/abs1: Verordnungsermächtigung
* @nicht-modelliert p12c/abs2/satz2: Verfahrensschritt Typenprüfung
* @nicht-modelliert p12c/abs2/satz4: Zuständigkeit ohne prüfbare Voraussetzung
* @nicht-modelliert p12c/abs2/satz5: Befugnis zur Heranziehung von Sachverständigen
* @nicht-modelliert p12c/abs3/satz1: Vergabe des Zeichens ohne prüfbare Voraussetzung
* @nicht-modelliert p12c/abs3/satz3: Art der Kontrolle
* @nicht-modelliert p12c/abs4/satz1: Verordnungsermächtigung
* @nicht-modelliert p12c/abs4/z1: Verordnungsermächtigung
* @nicht-modelliert p12c/abs4/z2: Verordnungsermächtigung
* @nicht-modelliert p12c/abs4/z3: Verordnungsermächtigung
* @nicht-modelliert p12c/abs4/z4: Verordnungsermächtigung
* @nicht-modelliert p12c/abs4/z5: Verordnungsermächtigung
* @nicht-modelliert p12c/abs5/satz1: Befugnis zur Bestellung von Sachverständigen
* @nicht-modelliert p12c/abs5/satz2: Eignung als Wertung ohne Rechtsfolge im Modell
* @nicht-modelliert p12c/abs5/satz3: Verordnungsermächtigung
* @nicht-modelliert p12c/abs5/satz4: Verzeichnis, Organisationsvorschrift
* @nicht-modelliert p12c/abs6: Kosten trägt der Antragsteller nach Tarif der Verordnung; der Tarif ist nicht gelesen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12a bis 12c WRG: Stand der Technik, Ausnahme, bewilligungsfreie Vorhaben durch Verordnung, Typengenehmigung | `ausnahme_ist_befristet`, `ohne_verordnung_nicht_frei`

namespace AustrianLawLean.WRG.TechnikVorhaben12a

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 12a Abs 1 Satz 1 WRG: Stand der Technik ist der auf wissenschaftlichen Erkenntnissen beruhende Entwicklungsstand fortschrittlicher Verfahren, dessen
    Funktionstüchtigkeit erprobt und erwiesen ist.
    @key p12a/abs1/satz1 -/
def istStandDerTechnik (fortschrittlicherWissenschaftlicherStand erprobtUndErwiesen : Wertung) : Wertung :=
  fortschrittlicherWissenschaftlicherStand.und erprobtUndErwiesen

/-- Die Antwort zur Ausnahme vom Stand der Technik (§ 12a Abs 3). -/
inductive Ausnahme where
  /-- Die Bewilligung darf mit weniger strengen Regeln erteilt werden, kurz befristet und mit Vorkehrungen oder Auflagen. -/
  | darfKurzBefristetMitAuflagen
  /-- Die Voraussetzungen fehlen: Der Stand der Technik ist einzuhalten (Satz 1). -/
  | standEinzuhalten
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12a Abs 3 Satz 1 bis 3 WRG: Der Stand der Technik ist einzuhalten; weist der Antragsteller besondere Umstände nach, unter denen er mit zumutbarem
    Aufwand nicht eingehalten werden kann oder technisch nicht herstellbar ist, und ist das vorübergehend hinnehmbar, darf die Bewilligung weniger streng sein.
    @key p12a/abs3/satz1
    @key p12a/abs3/satz2
    @key p12a/abs3/satz3 -/
def ausnahme (besondereUmstaendeNachgewiesen nichtZumutbar technischNichtHerstellbar voruebergehendHinnehmbar : Wertung) : Ausnahme :=
  match (besondereUmstaendeNachgewiesen.und (nichtZumutbar.oder technischNichtHerstellbar)).und voruebergehendHinnehmbar with
  | .ja => .darfKurzBefristetMitAuflagen
  | .nein => .standEinzuhalten
  | .offen => .offen

/-- § 12b Abs 1 Satz 2 WRG: Ein Vorhaben ist von minderer wasserwirtschaftlicher Bedeutung, wenn öffentliche Interessen (§ 105) nicht beeinträchtigt werden.
    @key p12b/abs1/satz2 -/
def vonMindererBedeutung (oeffentlicheInteressenBeeintraechtigt : Wertung) : Wertung := oeffentlicheInteressenBeeintraechtigt.nicht

/-- Die Antwort zur Freistellung nach § 12b. -/
inductive Freistellung where
  /-- Durch Verordnung bewilligungsfrei, aber der Behörde zu melden (Abs 1 Satz 1 und 3). -/
  | bewilligungsfreiMeldepflichtig
  /-- Der Landeshauptmann hat das Vorhaben wieder der Bewilligungspflicht unterstellt (Abs 2). -/
  | wiederBewilligungspflichtig
  /-- Keine Freistellung nach § 12b: Es gelten die allgemeinen Regeln. -/
  | keineFreistellung
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12b Abs 1 und 2 WRG: Freistellung nur durch Verordnung für Vorhaben nach den §§ 9, 10, 31c, 32 und 38; dann meldepflichtig; der Landeshauptmann
    kann Vorhaben durch Verordnung wieder der Bewilligungspflicht unterstellen.
    @key p12b/abs1/satz1
    @key p12b/abs1/satz3
    @key p12b/abs2 -/
def freistellung (verordnungStelltFrei : Wertung) (landeshauptmannUnterstellt : Wertung) : Freistellung :=
  match verordnungStelltFrei, landeshauptmannUnterstellt with
  | .nein, _ => .keineFreistellung
  | .ja, .ja => .wiederBewilligungspflichtig
  | .ja, .nein => .bewilligungsfreiMeldepflichtig
  | _, _ => .offen

/-- § 12c Abs 2 Satz 1 und 3 WRG: Eine Typengenehmigung kann auf Antrag erteilt werden; Voraussetzung ist die positive Beurteilung der geprüften Anlage.
    `ja` heißt: kann erteilt werden, nicht: muss.
    @key p12c/abs2/satz1
    @key p12c/abs2/satz3 -/
def typengenehmigungMoeglich (antrag positivBeurteilt : Bool) : Bool := antrag && positivBeurteilt

/-- § 12c Abs 3 Satz 2 WRG: Ist die Type genehmigt, gelten alle Anlagen oder Anlagenteile, die ihr entsprechen, als genehmigt.
    @key p12c/abs3/satz2 -/
def giltAlsGenehmigt (typeGenehmigt entsprichtDerType : Bool) : Bool := typeGenehmigt && entsprichtDerType

/-- Der Stand der Technik verlangt beide Merkmale. -/
theorem stand_braucht_entwicklung_und_erprobung :
    istStandDerTechnik .ja .ja = .ja ∧ istStandDerTechnik .ja .nein = .nein ∧ istStandDerTechnik .nein .ja = .nein ∧
    istStandDerTechnik .ja .offen = .offen := by
  decide

/-- Die Ausnahme: einer der zwei Wege mit besonderen Umständen und Hinnehmbarkeit; ohne eines davon gilt der Stand der Technik. -/
theorem ausnahme_ist_befristet :
    ausnahme .ja .ja .nein .ja = .darfKurzBefristetMitAuflagen ∧ ausnahme .ja .nein .ja .ja = .darfKurzBefristetMitAuflagen ∧
    ausnahme .ja .nein .nein .ja = .standEinzuhalten ∧ ausnahme .nein .ja .ja .ja = .standEinzuhalten ∧
    ausnahme .ja .ja .ja .nein = .standEinzuhalten ∧ ausnahme .ja .ja .nein .offen = .offen := by
  decide

/-- Ohne beeinträchtigte öffentliche Interessen ist die Bedeutung minder. -/
theorem minder_beispiele : vonMindererBedeutung .nein = .ja ∧ vonMindererBedeutung .ja = .nein ∧ vonMindererBedeutung .offen = .offen := by
  decide

/-- Ohne Verordnung keine Freistellung, mit Verordnung meldepflichtig, mit Rückausnahme des Landeshauptmanns wieder bewilligungspflichtig. -/
theorem ohne_verordnung_nicht_frei (lh : Wertung) :
    freistellung .nein lh = .keineFreistellung ∧ freistellung .ja .nein = .bewilligungsfreiMeldepflichtig ∧
    freistellung .ja .ja = .wiederBewilligungspflichtig ∧ freistellung .ja .offen = .offen ∧ freistellung .offen .nein = .offen := by
  cases lh <;> decide

/-- Die Typengenehmigung braucht Antrag und positive Prüfung; die genehmigte Type deckt nur entsprechende Anlagen. -/
theorem typen_beispiele :
    typengenehmigungMoeglich true true = true ∧ typengenehmigungMoeglich true false = false ∧ typengenehmigungMoeglich false true = false ∧
    giltAlsGenehmigt true true = true ∧ giltAlsGenehmigt true false = false ∧ giltAlsGenehmigt false true = false := by
  decide

end AustrianLawLean.WRG.TechnikVorhaben12a
