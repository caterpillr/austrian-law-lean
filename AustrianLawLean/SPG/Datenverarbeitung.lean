import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wann darf die Polizei Daten über mich verarbeiten? (§§ 51, 52, 53, 53b SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 51 (`NOR40202111`), § 52 (`NOR40202112`) und § 53b (`NOR40202119`) in Kraft ab 25. Mai 2018, § 53 (`NOR40271546`) in Kraft ab 30. September 2025.

* **Nur für bestimmte Zwecke:** Hilfe, Abwehr und Vorbeugung von Angriffen, Fahndung und Ordnung bei einem bestimmten Ereignis.
* **Nur so viel wie nötig:** Die Daten müssen erforderlich und der Eingriff verhältnismäßig sein.
* **Heikle Daten:** Gesundheit, Religion, politische Meinung und Ähnliches nur, wenn es unbedingt erforderlich ist.
* **Öffentliches im Internet:** Auch das darf die Polizei für diese Zwecke auswerten.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 51, 52, 53 und 53b SPG. Zu § 53b gab es keine Treffer.

* **VwGH 99/09/0101** (Dokumentnummer `JWR_1999090101_20010404X01`): »Das unberechtigte Stellen einer EKIS-Abfrage durch einen Sicherheitswachebeamten bedeutet eine Dienstpflichtverletzung«. Polizisten dürfen also nicht aus Neugier nachsehen.
* **VwGH 98/01/0213** (Dokumentnummer `JWR_1998010213_20040329X11`): Personenbezogene Daten sind auch »auf Film festgehaltene - Informationen aller Art über bestimmte oder bestimmbare Personen«, auch »ein konkretes Verhalten«.
* **VfGH B1590/03 ua** (Dokumentnummer `JFR_09948785_03B01590_01`): Auch Karteien und Protokolle der Polizei fallen unter diese Regeln. Der VfGH rügt die »Unterlassung der gebotenen Interessenabwägung für eine allfällige Löschung der Daten«. Ein Kopienakt aus Papier, der nicht nach Personen geordnet ist, gehört nicht dazu.

## Befunde

* **Ohne Zweck keine Daten** (`spg_daten_zweck`, `spg_daten_verarbeiten`): § 53 Abs 1 zählt sechs Zwecke auf. Ein Vorrat für später steht nicht darunter; für andere Zwecke braucht es eine eigene Erlaubnis.
* **Ämter müssen der Polizei meist antworten** (`spg_daten_amtsauskunft`): Verweigern dürfen sie nur, wenn andere öffentliche Interessen überwiegen oder ein besonderes Gesetz Geheimhaltung verlangt.
* **Rasterfahndung bleibt verboten** (`spg_daten_eigene`): Den automatischen Datenabgleich im Sinn des § 141 StPO dürfen Sicherheitsbehörden nach diesem Gesetz nicht machen.

## Auslegung

* **Andere Zwecke:** Das SPG erlaubt an anderen Stellen weitere Zwecke, etwa in § 53a Abs 1 die Leitung von Einsätzen und in Abs 1a den Personen- und Objektschutz (`SPG/Polizeidateien`). Für einen Zweck außerhalb des § 53 Abs 1 antwortet das Modell deshalb `offen`.
* **Vorkehrungen bei heiklen Daten:** Nach § 51 Abs 1 sind sie „dabei“ zu treffen. § 39 DSG (`NOR40195935`) lässt die Verarbeitung aber nur zu, wenn wirksame Schutzmaßnahmen getroffen werden. Das Modell behandelt sie daher als Voraussetzung.
* **Andere Gesetze:** `darfVerarbeiten` antwortet nur für das SPG. Nach § 52 bleiben Ermächtigungen anderer Bundesgesetze daneben bestehen, etwa der StPO.
* **Vorbeugung:** Der erste Fall des § 53 Abs 1 Z 4 nennt Leben, Gesundheit, Sittlichkeit, Freiheit, Vermögen und Umwelt. Der zweite, die Kriminalitätsanalyse, verlangt dafür, dass Wiederholung wahrscheinlich ist.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 30. September 2025; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p51/abs2: Verweis auf das DSG für alles, was das SPG nicht regelt.
* @nicht-modelliert p51/abs3/satz1: Der Innenminister als Auftragsverarbeiter.
* @nicht-modelliert p51/abs3/satz2: Weitere Auftragsverarbeiter.
* @nicht-modelliert p51/abs3/satz3: Unterrichtung über Änderungen beim Auftragsverarbeiter.
* @nicht-modelliert p52/t1/satz2: Ermächtigungen nach anderen Bundesgesetzen bleiben unberührt; siehe Auslegung.
* @nicht-modelliert p53/abs1/z6/satz2: Anmerkung des RIS zu einer aufgehobenen Ziffer.
* @nicht-modelliert p53b/t1: Das Fundamt darf die Daten verarbeiten, die es für die Ausfolgung braucht.
* § 53 Abs 3a bis 3c (`SPG/Telekomauskunft`) und Abs 5 (`SPG/Videoueberwachung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 52, 53, 53b SPG; VwGH 99/09/0101; VfGH B1590/03 | `spg_daten_zweck`, `spg_daten_verarbeiten`, `spg_daten_eigene`, `spg_daten_amtsauskunft`, `spg_daten_umweltanlage`, `spg_daten_gemeinsam`

namespace AustrianLawLean.SPG.Datenverarbeitung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wofür die Polizei die Daten braucht. -/
inductive Zweck where
  /-- Erste allgemeine Hilfeleistung (§ 19). -/
  | hilfeleistung
  | kriminelleVerbindungAbwehren
  /-- Mit der dafür nötigen Gefahrenerforschung. -/
  | angriffAbwehren
  /-- Vorbeugung. `wahrscheinlich`: Ein gefährlicher Angriff auf Leben, Gesundheit, Sittlichkeit, Freiheit, Vermögen oder Umwelt ist wahrscheinlich. -/
  | vorbeugung (wahrscheinlich : Wertung)
  /-- `wiederholung`: Nach der Art des Angriffs ist eine wiederholte Begehung wahrscheinlich. -/
  | kriminalitaetsanalyse (wiederholung : Wertung)
  | fahndung
  /-- Öffentliche Ordnung. `bestimmtesEreignis`: bei einem bestimmten Ereignis. -/
  | ordnung (bestimmtesEreignis : Bool)
  /-- Etwas, das § 53 Abs 1 nicht nennt. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 53 Abs 1: Ist das ein Zweck, für den die Polizei Daten verarbeiten darf? Nennt § 53 Abs 1 ihn nicht, kann ihn eine andere Bestimmung erlauben, etwa § 53a; das bleibt `offen`.
    * @key p53/abs1/satz1
    * @key p53/abs1/z1
    * @key p53/abs1/z2
    * @key p53/abs1/z3
    * @key p53/abs1/z4
    * @key p53/abs1/z5
    * @key p53/abs1/z6/satz1 -/
def Zweck.zulaessig : Zweck → Wertung
  | .hilfeleistung | .kriminelleVerbindungAbwehren | .angriffAbwehren | .fahndung => ja
  | .vorbeugung w | .kriminalitaetsanalyse w => w
  | .ordnung e => ofBool e
  | .anderer => offen

/-- Wie heikel die Daten sind. -/
inductive Datenart where
  | gewoehnlich
  /-- Besondere Kategorien nach § 39 DSG, zum Beispiel Gesundheit, Religion, politische Meinung. `vorkehrungen`: Die Behörde schützt die Geheimhaltung angemessen. -/
  | besonders (unbedingtErforderlich vorkehrungen : Wertung)
  deriving DecidableEq, Repr

/-- § 51 Abs 1, § 52, § 53 Abs 1 und 4: Darf die Polizei diese Daten nach dem SPG verarbeiten? Gilt auch für Daten aus öffentlich zugänglichen Quellen, etwa aus dem Internet.
    * @key p51/abs1/satz1
    * @key p51/abs1/satz2
    * @key p52/t1/satz1
    * @key p53/abs4 -/
def darfVerarbeiten (z : Zweck) (erforderlich verhaeltnismaessig : Wertung) (art : Datenart) : Wertung :=
  und z.zulaessig (und erforderlich (und verhaeltnismaessig (match art with
    | .gewoehnlich => ja
    | .besonders unbedingt vorkehrungen => und unbedingt vorkehrungen)))

/-- § 53 Abs 2: Darf die Behörde Daten weiterverwenden, die sie nach einem anderen Gesetz verarbeitet hat? `rasterabgleich`: automationsunterstützter Datenabgleich im Sinn des § 141 StPO. `uebermittlungsverbot`: Ein anderes Gesetz verbietet die Übermittlung.
    * @key p53/abs2/satz1
    * @key p53/abs2/satz2 -/
def darfEigeneDatenVerwenden (nachAbs1 : Wertung) (rasterabgleich uebermittlungsverbot : Bool) : Wertung :=
  und nachAbs1 (ofBool (!rasterabgleich && !uebermittlungsverbot))

/-- § 53 Abs 3: Muss ein Amt der Polizei Auskunft geben? `fuerAbwehr`: Sie braucht die Auskunft, um gefährliche Angriffe oder kriminelle Verbindungen abzuwehren. `besonderesGeheimnis`: eine gesetzliche Geheimhaltungspflicht, die über die Gründe des § 46 Abs 1 BDG hinausgeht. `nein` heißt: aus dieser Bestimmung nicht.
    * @key p53/abs3/satz1
    * @key p53/abs3/satz2 -/
def amtMussAntworten (fuerAbwehr andereInteressenUeberwiegen : Wertung) (besonderesGeheimnis : Bool) : Wertung :=
  und fuerAbwehr (nicht (oder andereInteressenUeberwiegen (ofBool besonderesGeheimnis)))

/-- § 53 Abs 3d: Muss die Behörde Auskunft über eine von ihr genehmigte Anlage geben? `gefaehrlichBeiAbweichung`: Weicht die Anlage vom rechtmäßigen Zustand ab, ist besonders zu befürchten, dass Leben, Gesundheit mehrerer Menschen oder in großem Ausmaß Eigentum oder Umwelt in Gefahr geraten.
    * @key p53/abs3d/satz1
    * @key p53/abs3d/satz2 -/
def anlagenauskunft (zumSchutzDerUmwelt : Bool) (gefaehrlichBeiAbweichung : Wertung) : Wertung :=
  und (ofBool zumSchutzDerUmwelt) gefaehrlichBeiAbweichung

/-- Was mit einem Antrag auf Auskunft, Berichtigung oder Löschung geschieht. -/
inductive Antrag where
  | erledigen
  /-- An die Behörde verweisen, die die Daten ursprünglich verarbeitet hat. -/
  | verweisen
  /-- Es liegt ein Fall des § 43 Abs 4 DSG vor; dann muss sie nicht verweisen. -/
  | nichtVerweisen
  deriving DecidableEq, Repr

/-- § 51 Abs 4: Mehrere Behörden führen eine Datei gemeinsam. Was tut die Behörde, an die sich jemand mit nachgewiesener Identität wendet?
    * @key p51/abs4/satz1
    * @key p51/abs4/satz2 -/
def antragBeiGemeinsamen (hatDatenUrspruenglichVerarbeitet fall43Abs4 : Bool) : Antrag :=
  if hatDatenUrspruenglichVerarbeitet then .erledigen else if fall43Abs4 then .nichtVerweisen else .verweisen

/-- Die sechs Zwecke des § 53 Abs 1. Ob ein anderer Zweck erlaubt ist, sagt er nicht. -/
theorem spg_daten_zweck :
    Zweck.hilfeleistung.zulaessig = ja ∧ Zweck.kriminelleVerbindungAbwehren.zulaessig = ja ∧ Zweck.angriffAbwehren.zulaessig = ja ∧ Zweck.fahndung.zulaessig = ja ∧
    (Zweck.vorbeugung ja).zulaessig = ja ∧ (Zweck.vorbeugung nein).zulaessig = nein ∧ (Zweck.kriminalitaetsanalyse nein).zulaessig = nein ∧ (Zweck.kriminalitaetsanalyse offen).zulaessig = offen ∧
    (Zweck.ordnung true).zulaessig = ja ∧ (Zweck.ordnung false).zulaessig = nein ∧ Zweck.anderer.zulaessig = offen := by
  decide

/-- Befund: Ohne Erforderlichkeit und Verhältnismäßigkeit geht nichts; ein Zweck außerhalb der Liste ist offen; bei heiklen Daten muss es unbedingt erforderlich sein. -/
theorem spg_daten_verarbeiten :
    darfVerarbeiten .fahndung ja ja .gewoehnlich = ja ∧ darfVerarbeiten .anderer ja ja .gewoehnlich = offen ∧ darfVerarbeiten .anderer nein ja .gewoehnlich = nein ∧ darfVerarbeiten .fahndung nein ja .gewoehnlich = nein ∧
    darfVerarbeiten .fahndung ja nein .gewoehnlich = nein ∧ darfVerarbeiten .fahndung ja ja (.besonders nein ja) = nein ∧ darfVerarbeiten .fahndung ja ja (.besonders ja nein) = nein ∧
    darfVerarbeiten .fahndung ja ja (.besonders ja ja) = ja ∧ darfVerarbeiten .fahndung ja offen .gewoehnlich = offen := by
  decide

/-- Befund: Rasterabgleich ist nach dem SPG verboten, Übermittlungsverbote gelten weiter. -/
theorem spg_daten_eigene :
    darfEigeneDatenVerwenden ja false false = ja ∧ darfEigeneDatenVerwenden ja true false = nein ∧ darfEigeneDatenVerwenden ja false true = nein ∧ darfEigeneDatenVerwenden nein false false = nein := by
  decide

/-- Befund: Ein Amt darf der Polizei nur aus zwei Gründen die Auskunft verweigern. -/
theorem spg_daten_amtsauskunft :
    amtMussAntworten ja nein false = ja ∧ amtMussAntworten ja ja false = nein ∧ amtMussAntworten ja nein true = nein ∧ amtMussAntworten nein nein false = nein ∧ amtMussAntworten ja offen false = offen := by
  decide

/-- Über gefährliche genehmigte Anlagen muss die Behörde Auskunft geben. -/
theorem spg_daten_umweltanlage :
    anlagenauskunft true ja = ja ∧ anlagenauskunft true nein = nein ∧ anlagenauskunft false ja = nein := by
  decide

/-- Bei gemeinsamen Dateien ist die Behörde zuständig, die die Daten zuerst verarbeitet hat; eine andere muss weiterverweisen. -/
theorem spg_daten_gemeinsam :
    antragBeiGemeinsamen true false = .erledigen ∧ antragBeiGemeinsamen false false = .verweisen ∧ antragBeiGemeinsamen false true = .nichtVerweisen ∧ antragBeiGemeinsamen true true = .erledigen := by
  decide

end AustrianLawLean.SPG.Datenverarbeitung
