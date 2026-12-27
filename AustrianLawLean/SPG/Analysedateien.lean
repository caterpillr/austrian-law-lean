import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Was darf die Polizei über Verdächtige, Opfer und Zeugen speichern? (§ 53a Abs 2, § 58d Abs 1 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 53a (`NOR40263020`) in Kraft ab 23. Juli 2024, § 58d (`NOR40202131`) in Kraft ab 25. Mai 2018.

* **Über Verdächtige am meisten:** Auch Beruf, Finanzen, Fingerabdrücke, Autos und Waffen.
* **Über Opfer und Zeugen weniger:** Zu Zeugen nur Angaben zur Person, Dokumente und was für ihren Schutz nötig ist.
* **Schwere Gewalt- und Sexualdelikte:** Dafür gibt es eine eigene Datei. Namen von Opfern stehen nicht auf ihrer Liste.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 53a und 58d SPG. Zu diesen Listen fand sich keine Entscheidung.

## Befunde

* **Opfer ohne Namen** (`spg_gewaltdatei_daten`): In der Datei nach § 58d stehen bei Opfern Geschlecht, Geburtsdatum, Staatsangehörigkeit, Lebensverhältnisse und Beschreibung. Von der Adresse darf die Hausnummer nur hinein, wenn sie nötig ist.
* **Auch Bekannte eines Verdächtigen** (`spg_analyse_kontaktperson`): Über sie darf die Polizei so viel speichern wie über ihn selbst. Der Kontakt darf aber nicht nur zufällig sein, und sie muss die Beziehung möglichst rasch klären.

## Auslegung

* **Listen als Grenze:** Was die Liste für eine Gruppe nicht nennt, darf nach dem Modell in dieser Datei nicht stehen. Daten zur Tat und zum Fall sind daneben erlaubt.
* **Eltern, Finanzen, Dokumente in der Datei nach § 58d:** Die Liste nennt sie nicht, daher antwortet das Modell `false`.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 23. Juli 2024; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p53a/abs2/s1: Tat- und fallbezogene Informationen und Verwaltungsdaten.
* @nicht-modelliert p58d/abs1/s1/satz1: Spuren, Hinweise, Objekt- und Sachdaten.
* @nicht-modelliert p58d/abs1/s1/satz2: Zugriff nur für befasste Bedienstete.
* Löschfristen: `SPG/Polizeidateien`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53a, 58d SPG | `spg_analyse_zweck`, `spg_analyse_daten`, `spg_analyse_kontaktperson`, `spg_gewaltdatei_anlass`, `spg_gewaltdatei_daten`

namespace AustrianLawLean.SPG.Analysedateien

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wozu die Polizei analysiert. -/
inductive Zweck where
  | abwehrKriminelleVerbindung
  | abwehrAngriff
  /-- Vorbeugung. `wiederholung`: Nach der Art des Angriffs ist eine wiederholte Begehung wahrscheinlich. -/
  | vorbeugung (wiederholung : Wertung)
  | anderer
  deriving DecidableEq, Repr

/-- § 53a Abs 2: Darf die Polizei dafür eine Analysedatei führen?
    * @key p53a/abs2/satz1 -/
def Zweck.erlaubt : Zweck → Wertung
  | .abwehrKriminelleVerbindung | .abwehrAngriff => ja
  | .vorbeugung w => w
  | .anderer => nein

/-- Die Datenarten des § 53a Abs 2 Z 1 lit a bis n, in dieser Reihenfolge, und zuletzt zwei aus § 58d. -/
inductive Datenart where
  | name
  | fruehererName
  | aliasname
  | eltern
  | geschlecht
  | geburt
  | staatsangehoerigkeit
  | anschrift
  | beschreibung
  | dokumente
  | berufUndLeben
  | erkennungsdienst
  | finanzen
  | fahrzeugeUndWaffen
  /-- Verurteilungen, Maßnahmen und polizeiliche Vorerkenntnisse. -/
  | vorstrafen
  | verhalten
  deriving DecidableEq, Repr

/-- Stelle in der Liste des § 53a Abs 2 Z 1 (lit a = 1); 0: steht nicht darin.
    * @key p53a/abs2/z1/lita
    * @key p53a/abs2/z1/litb
    * @key p53a/abs2/z1/litc
    * @key p53a/abs2/z1/litd
    * @key p53a/abs2/z1/lite
    * @key p53a/abs2/z1/litf
    * @key p53a/abs2/z1/litg
    * @key p53a/abs2/z1/lith
    * @key p53a/abs2/z1/liti
    * @key p53a/abs2/z1/litj
    * @key p53a/abs2/z1/litk
    * @key p53a/abs2/z1/litl
    * @key p53a/abs2/z1/litm
    * @key p53a/abs2/z1/litn -/
def Datenart.stelle : Datenart → Nat
  | .name => 1 | .fruehererName => 2 | .aliasname => 3 | .eltern => 4 | .geschlecht => 5 | .geburt => 6 | .staatsangehoerigkeit => 7
  | .anschrift => 8 | .beschreibung => 9 | .dokumente => 10 | .berufUndLeben => 11 | .erkennungsdienst => 12 | .finanzen => 13 | .fahrzeugeUndWaffen => 14
  | .vorstrafen | .verhalten => 0

/-- Um wen es geht. -/
inductive Person where
  | verdaechtiger
  /-- Opfer oder wahrscheinliches künftiges Opfer einer schweren Straftat. -/
  | opfer
  | zeuge
  /-- Kontakt- oder Begleitperson. -/
  | kontaktperson
  | informant
  deriving DecidableEq, Repr

/-- § 53a Abs 2: Darf diese Angabe in die Analysedatei?
    * @key p53a/abs2/z1/satz1
    * @key p53a/abs2/z2
    * @key p53a/abs2/z3
    * @key p53a/abs2/z5 -/
def Person.darfSpeichern (p : Person) (d : Datenart) : Bool :=
  d.stelle != 0 && decide (d.stelle ≤ match p with
    | .verdaechtiger | .kontaktperson => 14
    | .opfer => 11
    | .zeuge | .informant => 10)

/-- § 53a Abs 2 Z 4: Gilt jemand als Kontaktperson? `zufaellig`: Er steht nur zufällig mit dem Verdächtigen in Verbindung. `informationenZuErwarten`: ausreichende Gründe für die Annahme, dass über ihn Informationen zum Verdächtigen zu bekommen sind. `beziehungGeklaert`: Dann endet diese Befugnis.
    * @key p53a/abs2/z4 -/
def istKontaktperson (zufaellig informationenZuErwarten beziehungGeklaert : Wertung) : Wertung := und (und (nicht zufaellig) informationenZuErwarten) (nicht beziehungGeklaert)

/-- Worum es in der zentralen Datei nach § 58d geht. -/
inductive Delikt where
  | toetung
  /-- Sexualstraftat. -/
  | sexualstraftat (mitGewalt : Bool)
  /-- Vermisstenfall. -/
  | vermisst (deutetAufVerbrechen : Wertung)
  /-- Verdächtiges Ansprechen von Menschen. -/
  | ansprechen (hinweiseAufSexuellesMotiv : Wertung)
  | anderes
  deriving DecidableEq, Repr

/-- § 58d Abs 1 Satz 1 und 2: Gehört der Fall in diese Datei?
    * @key p58d/abs1/satz1
    * @key p58d/abs1/satz2 -/
def Delikt.inGewaltdatei : Delikt → Wertung
  | .toetung => ja
  | .sexualstraftat g => ofBool g
  | .vermisst w | .ansprechen w => w
  | .anderes => nein

inductive Betroffener where
  | verdaechtiger
  | vermisster
  | opfer
  deriving DecidableEq, Repr

/-- § 58d Abs 1 Satz 3: Darf diese Angabe in die Datei? Bei Opfern die Anschrift ohne Haus- und Türnummer.
    * @key p58d/abs1/satz3
    * @key p58d/abs1/z1/satz1
    * @key p58d/abs1/z1/lita
    * @key p58d/abs1/z1/litb
    * @key p58d/abs1/z1/litc
    * @key p58d/abs1/z1/litd
    * @key p58d/abs1/z1/lite
    * @key p58d/abs1/z1/litf
    * @key p58d/abs1/z1/litg
    * @key p58d/abs1/z1/lith
    * @key p58d/abs1/z1/liti
    * @key p58d/abs1/z1/litj
    * @key p58d/abs1/z1/litk
    * @key p58d/abs1/z1/litl
    * @key p58d/abs1/z2 -/
def Betroffener.darfSpeichern : Betroffener → Datenart → Bool
  | _, .eltern | _, .dokumente | _, .finanzen | _, .fahrzeugeUndWaffen => false
  | .verdaechtiger, _ => true
  | _, .geschlecht | _, .geburt | _, .staatsangehoerigkeit | _, .anschrift | _, .berufUndLeben | _, .beschreibung => true
  | .vermisster, .name | .vermisster, .fruehererName | .vermisster, .erkennungsdienst => true
  | _, _ => false

/-- § 58d Abs 1 Z 3: Darf bei einem Opfer auch die Haus- oder Türnummer hinein?
    * @key p58d/abs1/z3 -/
def opferHausnummer (fuerZweckErforderlich : Wertung) : Wertung := und (ofBool (Betroffener.opfer.darfSpeichern .anschrift)) fuerZweckErforderlich

/-- Zwecke der Analyse. -/
theorem spg_analyse_zweck :
    Zweck.abwehrAngriff.erlaubt = ja ∧ Zweck.abwehrKriminelleVerbindung.erlaubt = ja ∧ (Zweck.vorbeugung ja).erlaubt = ja ∧ (Zweck.vorbeugung nein).erlaubt = nein ∧ Zweck.anderer.erlaubt = nein := by
  decide

/-- Alle Datenarten der Liste, für die Beispiele. -/
def liste : List Datenart := [.name, .fruehererName, .aliasname, .eltern, .geschlecht, .geburt, .staatsangehoerigkeit, .anschrift, .beschreibung, .dokumente, .berufUndLeben, .erkennungsdienst, .finanzen, .fahrzeugeUndWaffen, .vorstrafen, .verhalten]

/-- Über Verdächtige 14 Datenarten, über Opfer elf, über Zeugen und Informanten zehn. -/
theorem spg_analyse_daten :
    liste.filter Person.verdaechtiger.darfSpeichern = liste.take 14 ∧ liste.filter Person.kontaktperson.darfSpeichern = liste.take 14 ∧ liste.filter Person.opfer.darfSpeichern = liste.take 11 ∧
    liste.filter Person.zeuge.darfSpeichern = liste.take 10 ∧ liste.filter Person.informant.darfSpeichern = liste.take 10 ∧ liste.map Datenart.stelle = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 0, 0] := by
  decide

/-- Befund: Kontaktperson ist nicht, wer jemanden nur zufällig kennt, und nur bis die Beziehung geklärt ist. -/
theorem spg_analyse_kontaktperson :
    istKontaktperson nein ja nein = ja ∧ istKontaktperson ja ja nein = nein ∧ istKontaktperson nein nein nein = nein ∧ istKontaktperson nein ja ja = nein ∧ istKontaktperson nein offen nein = offen := by
  decide

/-- Welche Fälle in die zentrale Datei über Gewaltdelikte kommen. -/
theorem spg_gewaltdatei_anlass :
    Delikt.toetung.inGewaltdatei = ja ∧ (Delikt.sexualstraftat true).inGewaltdatei = ja ∧ (Delikt.sexualstraftat false).inGewaltdatei = nein ∧ (Delikt.vermisst ja).inGewaltdatei = ja ∧ (Delikt.vermisst nein).inGewaltdatei = nein ∧
    (Delikt.ansprechen ja).inGewaltdatei = ja ∧ (Delikt.ansprechen nein).inGewaltdatei = nein ∧ Delikt.anderes.inGewaltdatei = nein := by
  decide

/-- Befund: Namen von Opfern stehen nicht auf der Liste, Hausnummern nur wenn nötig. -/
theorem spg_gewaltdatei_daten :
    liste.filter Betroffener.verdaechtiger.darfSpeichern = [.name, .fruehererName, .aliasname, .geschlecht, .geburt, .staatsangehoerigkeit, .anschrift, .beschreibung, .berufUndLeben, .erkennungsdienst, .vorstrafen, .verhalten] ∧
    liste.filter Betroffener.vermisster.darfSpeichern = [.name, .fruehererName, .geschlecht, .geburt, .staatsangehoerigkeit, .anschrift, .beschreibung, .berufUndLeben, .erkennungsdienst] ∧
    liste.filter Betroffener.opfer.darfSpeichern = [.geschlecht, .geburt, .staatsangehoerigkeit, .anschrift, .beschreibung, .berufUndLeben] ∧ opferHausnummer nein = nein ∧ opferHausnummer ja = ja := by
  decide

end AustrianLawLean.SPG.Analysedateien
