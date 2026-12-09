import AustrianLawLean.EAVG.Uebergang

/-!
# Energieausweis-Vorlage-Gesetz: Geschäfte und Ausnahmen (§§ 2, 5 EAVG 2012)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Energieausweis-Vorlage-Gesetz 2012 (EAVG 2012):
§ 2 (`NOR40278043`, in Kraft ab 1. Juli 2026; abgelöste Fassung `NOR40138531`), § 5 (`NOR40138534`). Eine kundgemachte
spätere Fassung gibt es nicht. Beide Fassungen des § 2 Z 5 sind modelliert (`Uebergang.Fassung`).

Zitate:
* **§ 2 Z 2, 4 und 5 EAVG (Fassung 2026):** „Nutzungsobjekt eine Wohnung, Geschäftsräumlichkeit oder sonstige
  selbständige Räumlichkeit, […] Verkauf auch einen Vertrag über den entgeltlichen Erwerb des Eigentums an einem zu
  errichtenden oder durchgreifend zu erneuernden Gebäude, […] In-Bestand-Gabe auch einen Vertrag über die Verlängerung
  eines Bestandrechts sowie auch einen Vertrag über den Erwerb eines Bestandrechts an einem zu errichtenden oder
  durchgreifend zu erneuernden Gebäude.“
* **§ 2 Z 5 EAVG (Stammfassung, abgelöst):** „In-Bestand-Gabe auch einen Vertrag über den Erwerb eines Bestandrechts an
  einem zu errichtenden oder durchgreifend zu erneuernden Gebäude.“
* **§ 2 Z 1 EAVG:** „Gebäude eine Konstruktion mit Dach und Wänden, deren Innenraumklima unter Einsatz von Energie
  konditioniert wird, und zwar sowohl das Gebäude als Ganzes als auch solche Gebäudeteile, die als eigene Nutzungsobjekte
  ausgestaltet sind“.
* **§ 5 EAVG:** „Von der Informationspflicht nach § 3 sowie der Vorlage- und Aushändigungspflicht sind folgende
  Gebäudekategorien ausgenommen: 1. Gebäude, die nur frostfrei gehalten werden, 2. im Verkaufsfall Gebäude, die auf Grund
  ihres schlechten Erhaltungszustands objektiv abbruchreif sind, sofern in einer allfälligen Anzeige nach § 3 das Gebäude
  als abbruchreif bezeichnet und im Kaufvertrag davon ausgegangen wird, dass der Käufer das Gebäude binnen dreier Jahre
  nach Vertragsabschluss abbrechen werde, 3. Gebäude, die ausschließlich für Gottesdienste und sonstige religiöse Zwecke
  genutzt werden, 4. provisorisch errichtete Gebäude mit einer geplanten Nutzungsdauer von höchstens zwei Jahren, 5.
  Industrieanlagen, Werkstätten und landwirtschaftliche Nutzgebäude, bei denen jeweils der überwiegende Anteil der für die
  Konditionierung des Innenraumklimas erforderlichen Energie durch die im Gebäude entstehende Abwärme aufgebracht wird, 6.
  Wohngebäude, die nach ihrer Art nur für die Benützung während eines begrenzten Zeitraums je Kalenderjahr bestimmt sind
  und deren voraussichtlicher Energiebedarf wegen dieser eingeschränkten Nutzungszeit unter einem Viertel des
  Energiebedarfs bei ganzjähriger Benützung liegt, und 7. frei stehende Gebäude mit einer Gesamtnutzfläche von weniger
  als 50 Quadratmetern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAVG 2012 §1"`, `"EAVG 2012 §5"` (Justiz und Verwaltungsgerichtshof): je 0 Treffer. Keine
Entscheidung zu den Ausnahmen des § 5.

## Befunde

* **Die Verlängerung eines Bestandvertrags löst die Pflichten erst seit 1. Juli 2026 aus
  (`verlaengerung_erst_seit_2026`):** Die Stammfassung kennt unter „In-Bestand-Gabe“ nur den Erwerb eines Bestandrechts an
  einem zu errichtenden oder durchgreifend zu erneuernden Gebäude; die Fassung 2026 nimmt „die Verlängerung eines
  Bestandrechts“ ausdrücklich auf. Ein Schenkungsvertrag ist weder Verkauf noch In-Bestand-Gabe
  (`schenkung_nie_erfasst`; ausgewiesen: Das Modell kennt `sonstiges` als eigenen Fall).
* **Sieben Ausnahmen, nicht gleich streng (`ausnahmen_beispiele`):** § 5 nennt sieben Kategorien (`Ausnahme`);
  Z 2 gilt nur im Verkaufsfall, Z 7 nur bei frei stehenden Gebäuden unter 50 Quadratmetern (49,99 Quadratmeter genügen,
  50,00 nicht). Der Verkäufer eines abbruchreifen Hauses ist nur ausgenommen, wenn auch der Vertrag vom Abbruch binnen
  dreier Jahre ausgeht; eine allfällige Anzeige muss das Haus als abbruchreif bezeichnen.
* **Eine Ausnahme nimmt alle drei Pflichten mit (`ausnahme_schliesst_pflichten_aus`):** § 5 nennt die Informationspflicht
  nach § 3 sowie die Vorlage- und Aushändigungspflicht; das Modell gibt dann `Geltung.ausgenommen` zurück, nie
  `pflichtenGelten`.

**Annahmen:** „Überwiegend“ (Z 5) heißt mehr als die Hälfte (Parameter `abwaermeAnteilProzent`, Wortlaut ohne Zahl). „Frei
stehend“ (Z 7) und „abbruchreif“ (Z 2) sind Wertungen des Aufrufers. Die Nutzfläche steht in Quadratdezimetern
(100 Quadratdezimeter sind ein Quadratmeter), damit „weniger als 50 Quadratmeter“ ohne Bruch gerechnet werden kann.
Der Erwerb eines zu errichtenden oder durchgreifend zu erneuernden Gebäudes gilt als Verkauf beziehungsweise
In-Bestand-Gabe nur, wenn der Vertrag den entgeltlichen Erwerb des Eigentums beziehungsweise den Erwerb des Bestandrechts
betrifft; ob ein Gebäude „durchgreifend“ erneuert wird, ist eine Wertung.

## Nicht modelliert

* Der Begriff „Gebäude“ (§ 2 Z 1: Konstruktion mit Dach und Wänden, deren Innenraumklima unter Einsatz von Energie
  konditioniert wird): wer nichts konditioniert, ist bereits kein Gebäude im Sinn des Gesetzes; Parameter des Aufrufers.
* Ob ein Vertrag „Verkauf“ ist, wenn er nicht entgeltlich ist oder nicht auf Eigentum zielt (Tausch, Schenkung, Erbteilung):
  im Modell `sonstiges`, ohne Aussage.
* Der Wert des Energiebedarfs (Z 6) und die tatsächliche Wärmebilanz (Z 5) selbst: Parameter.
* Die Gebäudekategorien des Landesrechts (Landesbauordnungen) und der Richtlinie 2024/1275.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAVG.Anwendung

open Grundlagen
open Uebergang

/-- Die Art des Geschäfts, die das EAVG erfasst (§ 1, § 2 Z 4 und 5 EAVG). -/
inductive Geschaeftsart where
  /-- Verkauf eines bestehenden Gebäudes oder Nutzungsobjekts (§ 1). -/
  | verkauf
  /-- Entgeltlicher Erwerb des Eigentums an einem zu errichtenden oder durchgreifend zu erneuernden Gebäude
      (§ 2 Z 4, „Verkauf auch“). -/
  | erwerbEigentumZuErrichten
  /-- In-Bestand-Gabe eines bestehenden Gebäudes oder Nutzungsobjekts (§ 1). -/
  | bestandgabe
  /-- Erwerb eines Bestandrechts an einem zu errichtenden oder durchgreifend zu erneuernden Gebäude
      (§ 2 Z 5, „In-Bestand-Gabe auch“). -/
  | erwerbBestandrechtZuErrichten
  /-- Verlängerung eines Bestandrechts (§ 2 Z 5 in der Fassung 2026, „In-Bestand-Gabe auch“). -/
  | bestandVerlaengerung
  /-- Jedes andere Geschäft (Schenkung, Tausch, Erbteilung und Ähnliches): das Gesetz sagt dazu nichts, das Modell
      auch nicht. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ob das Geschäft „Verkauf“ oder „In-Bestand-Gabe“ im Sinn von § 1 und § 2 Z 4 und 5 EAVG in der jeweiligen Fassung ist.
    Der Verlängerungsvertrag ist es erst in der Fassung 2026. -/
def geschaeftErfasst (f : Fassung) : Geschaeftsart → Bool
  | .verkauf => true
  | .erwerbEigentumZuErrichten => true
  | .bestandgabe => true
  | .erwerbBestandrechtZuErrichten => true
  | .bestandVerlaengerung => decide (f = .neu2026)
  | .sonstiges => false

/-- Ob es sich um einen Verkauf handelt (Eigentumserwerb); nur dann gilt die Ausnahme des § 5 Z 2. -/
def istVerkauf : Geschaeftsart → Bool
  | .verkauf => true
  | .erwerbEigentumZuErrichten => true
  | _ => false

/-- Die Gebäudekategorien des § 5 EAVG, nach Ziffern. -/
inductive Ausnahme where
  /-- § 5 Z 1: nur frostfrei gehalten. -/
  | frostfrei
  /-- § 5 Z 2: im Verkaufsfall objektiv abbruchreif, mit Abbruch binnen dreier Jahre. -/
  | abbruchreif
  /-- § 5 Z 3: ausschließlich Gottesdienste und religiöse Zwecke. -/
  | religioes
  /-- § 5 Z 4: provisorisch errichtet, geplante Nutzungsdauer höchstens zwei Jahre. -/
  | provisorisch
  /-- § 5 Z 5: Industrieanlage, Werkstatt oder landwirtschaftliches Nutzgebäude, überwiegend durch Abwärme konditioniert. -/
  | abwaerme
  /-- § 5 Z 6: nur begrenzt im Jahr benützte Wohngebäude mit unter einem Viertel des ganzjährigen Energiebedarfs. -/
  | begrenzteNutzung
  /-- § 5 Z 7: frei stehendes Gebäude unter 50 Quadratmetern Gesamtnutzfläche. -/
  | kleinesGebaeude
  deriving DecidableEq, Repr

/-- Das Gebäude, soweit § 5 EAVG an seine Eigenschaften anknüpft. Alle Felder sind Angaben des Aufrufers;
    die Voreinstellungen beschreiben ein gewöhnliches, nicht ausgenommenes Wohnhaus. -/
structure Gebaeude where
  /-- Z 1: Es wird nur frostfrei gehalten. -/
  nurFrostfrei : Bool := false
  /-- Z 2: Es ist auf Grund seines schlechten Erhaltungszustands objektiv abbruchreif. -/
  objektivAbbruchreif : Bool := false
  /-- Z 2: Der Kaufvertrag geht davon aus, dass der Käufer es binnen dreier Jahre nach Vertragsabschluss abbricht. -/
  vertragGehtVonAbbruchAus : Bool := false
  /-- Z 2: `none` = es gibt keine Anzeige nach § 3; `some b` = es gibt eine, und `b` sagt, ob sie das Gebäude als
      abbruchreif bezeichnet („allfällige Anzeige“). -/
  anzeigeBezeichnetAbbruchreif : Option Bool := none
  /-- Z 3: Es wird ausschließlich für Gottesdienste und sonstige religiöse Zwecke genutzt. -/
  ausschliesslichReligioes : Bool := false
  /-- Z 4: Geplante Nutzungsdauer in Monaten, wenn es provisorisch errichtet wurde; `none`: nicht provisorisch. -/
  provisorischGeplanteMonate : Option Nat := none
  /-- Z 5: Es ist eine Industrieanlage, Werkstatt oder ein landwirtschaftliches Nutzgebäude. -/
  industrieWerkstattOderNutzgebaeude : Bool := false
  /-- Z 5: Anteil der Abwärme an der für die Konditionierung des Innenraumklimas erforderlichen Energie in Prozent. -/
  abwaermeAnteilProzent : Nat := 0
  /-- Z 6: Es ist ein Wohngebäude, das nach seiner Art nur für einen begrenzten Zeitraum je Kalenderjahr bestimmt ist. -/
  nurBegrenzterZeitraumBestimmt : Bool := false
  /-- Z 6: Voraussichtlicher Energiebedarf bei der eingeschränkten Nutzungszeit (Einheit beliebig, wie das Folgende). -/
  energiebedarfEingeschraenkt : Nat := 0
  /-- Z 6: Energiebedarf bei ganzjähriger Benützung (dieselbe Einheit). -/
  energiebedarfGanzjaehrig : Nat := 1
  /-- Z 7: Es steht frei. -/
  freiStehend : Bool := false
  /-- Z 7: Gesamtnutzfläche in Quadratdezimetern (100 Quadratdezimeter sind ein Quadratmeter). -/
  gesamtnutzflaecheDm2 : Nat := 10000
  deriving Repr

/-- Alle Ausnahmen nach § 5 EAVG, die auf das Gebäude beim gegebenen Geschäft zutreffen (in der Reihenfolge der
    Ziffern). Z 2 nur im Verkaufsfall; die „allfällige Anzeige“ muss das Gebäude als abbruchreif bezeichnen. -/
def ausnahmen (a : Geschaeftsart) (g : Gebaeude) : List Ausnahme :=
  (if g.nurFrostfrei then [Ausnahme.frostfrei] else []) ++
  (if istVerkauf a && g.objektivAbbruchreif && g.vertragGehtVonAbbruchAus &&
      (match g.anzeigeBezeichnetAbbruchreif with | none => true | some b => b)
   then [Ausnahme.abbruchreif] else []) ++
  (if g.ausschliesslichReligioes then [Ausnahme.religioes] else []) ++
  (match g.provisorischGeplanteMonate with
   | some m => if m ≤ 24 then [Ausnahme.provisorisch] else []
   | none => []) ++
  (if g.industrieWerkstattOderNutzgebaeude && 50 < g.abwaermeAnteilProzent then [Ausnahme.abwaerme] else []) ++
  (if g.nurBegrenzterZeitraumBestimmt && 4 * g.energiebedarfEingeschraenkt < g.energiebedarfGanzjaehrig
   then [Ausnahme.begrenzteNutzung] else []) ++
  (if g.freiStehend && g.gesamtnutzflaecheDm2 < 5000 then [Ausnahme.kleinesGebaeude] else [])

/-- Ergebnis der Prüfung, ob die Pflichten des EAVG ein Geschäft treffen: ehrlich getrennt nach Gründen. -/
inductive Geltung where
  /-- Das Geschäft ist Verkauf oder In-Bestand-Gabe und keine Ausnahme des § 5 trifft zu: Die Informationspflicht (§ 3)
      und die Vorlage- und Aushändigungspflicht (§ 4) gelten. -/
  | pflichtenGelten
  /-- Das Geschäft ist in der anzuwendenden Fassung kein Verkauf und keine In-Bestand-Gabe im Sinn von § 2 Z 4 und 5. -/
  | keinVerkaufOderBestandgabe
  /-- Eine Ausnahme des § 5 trifft zu (die erste der Liste); die Pflichten nach § 3 und § 4 entfallen. -/
  | ausgenommen (a : Ausnahme)
  deriving DecidableEq, Repr

/-- Gelten die Pflichten des EAVG für das Geschäft (§§ 1, 2 Z 4 und 5, § 5 EAVG)? -/
def geltung (f : Fassung) (a : Geschaeftsart) (g : Gebaeude) : Geltung :=
  if geschaeftErfasst f a then
    match ausnahmen a g with
    | [] => .pflichtenGelten
    | x :: _ => .ausgenommen x
  else .keinVerkaufOderBestandgabe

/-- Befund: Die Verlängerung eines Bestandvertrags ist in der Stammfassung kein „In-Bestand-Gabe“-Geschäft, seit
    1. Juli 2026 schon (§ 2 Z 5; § 10a Abs 1). Ein verlängerter Mietvertrag ohne Ausnahme löst deshalb erst jetzt die
    Pflichten aus. -/
theorem verlaengerung_erst_seit_2026 :
    geschaeftErfasst .alt2012 .bestandVerlaengerung = false ∧
    geschaeftErfasst .neu2026 .bestandVerlaengerung = true ∧
    geltung .alt2012 .bestandVerlaengerung {} = .keinVerkaufOderBestandgabe ∧
    geltung .neu2026 .bestandVerlaengerung {} = .pflichtenGelten := by
  decide

/-- Befund (ausgewiesen: er entfaltet die Definition): Ein Geschäft der Art `sonstiges` löst nach keiner Fassung die
    Pflichten aus; das Modell sagt dazu nur `keinVerkaufOderBestandgabe`, nie „erlaubt“. -/
theorem schenkung_nie_erfasst (f : Fassung) (g : Gebaeude) :
    geltung f .sonstiges g = .keinVerkaufOderBestandgabe := by
  simp [geltung, geschaeftErfasst]

/-- Befund: Ist das Geschäft ein erfasstes Geschäft und trifft eine Ausnahme zu, so ist das Ergebnis nie
    `pflichtenGelten` (§ 5: „von der Informationspflicht nach § 3 sowie der Vorlage- und Aushändigungspflicht sind folgende Gebäudekategorien ausgenommen“). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ausnahme_schliesst_pflichten_aus (f : Fassung) (a : Geschaeftsart) (g : Gebaeude)
    (h : ausnahmen a g ≠ []) : geltung f a g ≠ .pflichtenGelten := by
  unfold geltung
  split
  · cases hx : ausnahmen a g with
    | nil => exact absurd hx h
    | cons x xs => simp
  · simp

/-- Befund (Gegenstück): Ohne zutreffende Ausnahme gelten die Pflichten bei jedem erfassten Geschäft. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem keine_ausnahme_pflichten_gelten (f : Fassung) (a : Geschaeftsart) (g : Gebaeude)
    (hA : geschaeftErfasst f a = true) (h : ausnahmen a g = []) : geltung f a g = .pflichtenGelten := by
  simp [geltung, hA, h]

/-- Nicht-Leerheit: Jede Ausnahme des § 5 wird erreicht, und ein gewöhnliches Wohnhaus ist nicht ausgenommen.
    Z 2 nur im Verkaufsfall (die Bestandgabe eines abbruchreifen Hauses ist nicht ausgenommen); Z 4 mit 24 Monaten ja, mit
    25 nein; Z 5 mit 51 Prozent ja, mit 50 nein; Z 6 genau ein Viertel nein, knapp darunter ja; Z 7 mit 49,99 Quadratmetern
    ja, mit 50 nein. -/
theorem ausnahmen_beispiele :
    ausnahmen .verkauf {} = [] ∧
    ausnahmen .verkauf { nurFrostfrei := true } = [.frostfrei] ∧
    ausnahmen .verkauf { objektivAbbruchreif := true, vertragGehtVonAbbruchAus := true } = [.abbruchreif] ∧
    ausnahmen .bestandgabe { objektivAbbruchreif := true, vertragGehtVonAbbruchAus := true } = [] ∧
    ausnahmen .verkauf { objektivAbbruchreif := true, vertragGehtVonAbbruchAus := true,
                         anzeigeBezeichnetAbbruchreif := some false } = [] ∧
    ausnahmen .verkauf { objektivAbbruchreif := true, vertragGehtVonAbbruchAus := true,
                         anzeigeBezeichnetAbbruchreif := some true } = [.abbruchreif] ∧
    ausnahmen .verkauf { objektivAbbruchreif := true, vertragGehtVonAbbruchAus := false } = [] ∧
    ausnahmen .bestandgabe { ausschliesslichReligioes := true } = [.religioes] ∧
    ausnahmen .bestandgabe { provisorischGeplanteMonate := some 24 } = [.provisorisch] ∧
    ausnahmen .bestandgabe { provisorischGeplanteMonate := some 25 } = [] ∧
    ausnahmen .verkauf { industrieWerkstattOderNutzgebaeude := true, abwaermeAnteilProzent := 51 } = [.abwaerme] ∧
    ausnahmen .verkauf { industrieWerkstattOderNutzgebaeude := true, abwaermeAnteilProzent := 50 } = [] ∧
    ausnahmen .verkauf { nurBegrenzterZeitraumBestimmt := true, energiebedarfEingeschraenkt := 24,
                         energiebedarfGanzjaehrig := 100 } = [.begrenzteNutzung] ∧
    ausnahmen .verkauf { nurBegrenzterZeitraumBestimmt := true, energiebedarfEingeschraenkt := 25,
                         energiebedarfGanzjaehrig := 100 } = [] ∧
    ausnahmen .verkauf { freiStehend := true, gesamtnutzflaecheDm2 := 4999 } = [.kleinesGebaeude] ∧
    ausnahmen .verkauf { freiStehend := true, gesamtnutzflaecheDm2 := 5000 } = [] ∧
    ausnahmen .verkauf { freiStehend := false, gesamtnutzflaecheDm2 := 4999 } = [] := by
  decide

end AustrianLawLean.EAVG.Anwendung
