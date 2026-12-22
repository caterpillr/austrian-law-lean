import AustrianLawLean.Grundlagen.Wertung

/-!
# Einleitung des ABGB: Haupteinteilung, Personenrechte, angeborene Rechte (§§ 14, 15, 16 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`): § 14 (`NOR12017704`, „Haupteintheilung des bürgerlichen Rechtes“), § 15 (`NOR12017705`, „Von dem Personen-Rechte“, Erstes Hauptstück), § 16 (`NOR12017706`, „Aus dem Charakter der Persönlichkeit. Angeborne Rechte“). Der Ehrenschutz des § 1330 steht in `ABGB.Ehre`, das Recht am eigenen Bild in `UrhG.Bildnis`, die Rechts- und Geschäftsfähigkeit in `ABGB.Geschaeftsfaehigkeit`.

Zitate:
* **§ 14 ABGB:** „Die in dem bürgerlichen Gesetzbuche enthaltenen Vorschriften haben das Personen-Recht, das Sachenrecht und die denselben gemeinschaftlich zukommenden Bestimmungen zum Gegenstande.“
* **§ 15 ABGB:** „Die Personen-Rechte beziehen sich theils auf persönliche Eigenschaften und Verhältnisse; theils gründen sie sich in dem Familien-Verhältnisse.“
* **§ 16 ABGB:** „Jeder Mensch hat angeborne, schon durch die Vernunft einleuchtende Rechte, und ist daher als eine Person zu betrachten. Sclaverey oder Leibeigenschaft, und die Ausübung einer darauf sich beziehenden Macht, wird in diesen Ländern nicht gestattet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 14 einer (gelesen), § 15 keiner, § 16 einundachtzig (die ersten zehn gelesen, weitere nicht abgefragt). Gelesen, hier verwendet:
* **OGH RS0118100** (`ECLI:AT:OGH0002:2003:RS0118100`, zu §§ 14, 863, § 19 AngG): betrifft die Befristung eines Dienstvertrags; ein erkennbarer Bezug zum Wortlaut des § 14 besteht nicht (nur zitiert, nicht verwendet).
* **OGH RS0008993** (`ECLI:AT:OGH0002:1990:RS0008993`, zu § 16): »§ 16 ABGB ist nicht bloß Programmsatz, sondern Zentralnorm unserer Rechtsordnung, mit normativem subjektive Rechte gewährenden Inhalt. Sie anerkennt die Persönlichkeit als Grundwert. In seinem Kernbereich schützt § 16 ABGB die Menschenwürde.« **OGH RS0008990** (`ECLI:AT:OGH0002:1983:RS0008990`): Eine Überspannung des Schutzes würde zu einer unerträglichen Einschränkung der Interessen anderer führen; »es bedarf vielmehr einer Wertung, bei welcher dem Interesse am gefährdeten Gut stets auch die Interessen der Handelnden und die der Allgemeinheit gegenübergestellt werden müssen.« **OGH RS0008987** (`ECLI:AT:OGH0002:1983:RS0008987`): Der wirtschaftliche Ruf genieße wie die persönliche Ehre absoluten Schutz; bei rechtswidrigen Eingriffen werde bei Wiederholungsgefahr ein Unterlassungsanspruch gewährt; ob der Eingriff rechtswidrig ist, könne »nur auf Grund einer umfassenden Interessenabwägung« beurteilt werden. **OGH RS0008984** (`ECLI:AT:OGH0002:1983:RS0008984`): Das Recht auf Ehre sei ein Persönlichkeitsrecht und genieße absoluten Schutz gegen jedermann; bei Wiederholungsgefahr stehe ein Unterlassungsanspruch zu, auch ohne die für Widerruf und Veröffentlichung nach § 1330 Abs 2 ABGB normierten Voraussetzungen. **OGH RS0008985** (`ECLI:AT:OGH0002:1991:RS0008985`): »Auch juristischen Personen kommt das Recht auf Ehre zu.« **OGH RS0122148** (`ECLI:AT:OGH0002:2007:RS0122148`): »Der höchstpersönliche Lebensbereich stellt den Kernbereich der geschützten Privatsphäre dar und ist daher einer den Eingriff rechtfertigenden Interessenabwägung regelmäßig nicht zugänglich.« Jedenfalls gehörten die Gesundheit, das Sexualleben und das Leben in und mit der Familie dazu; der Kernbereich sei nicht immer eindeutig abgrenzbar. **OGH RS0128659** (`ECLI:AT:OGH0002:2013:RS0128659`): Das Recht am eigenen Bild sei eine besondere Erscheinungsform des allgemeinen Persönlichkeitsrechts; schon die Herstellung eines Bildnisses ohne Einwilligung könne ein unzulässiger Eingriff sein (nur zitiert, siehe `UrhG.Bildnis`). **OGH RS0009003** (`ECLI:AT:OGH0002:1978:RS0009003`): Recht auf Achtung der Geheimsphäre als Persönlichkeitsrecht (nur zitiert, siehe `StGG.Geheimnis`). **OGH RS0103058** (`ECLI:AT:OGH0002:1996:RS0103058`): Auch vom mittelbaren Störer könne Unterlassung begehrt werden (nur zitiert, nicht modelliert). **OGH RS0038110** (`ECLI:AT:OGH0002:1992:RS0038110`): Die öffentliche Hand stehe auch bei privatrechtlicher Tätigkeit unter weitgehenden Anforderungen des Gleichheitsgrundsatzes (nur zitiert).

## Spannungen

### Der Wortlaut des § 16 spricht vom Menschen, nach der Rechtsprechung kommt das Recht auf Ehre auch juristischen Personen zu
**Art:** Ergänzung

**Wortlaut:** § 16 „Jeder Mensch hat angeborne, schon durch die Vernunft einleuchtende Rechte, und ist daher als eine Person zu betrachten.“ (`NOR12017706`)

**Rechtsprechung:** OGH RS0008985: »Auch juristischen Personen kommt das Recht auf Ehre zu.«

**Modell:** `LesartTraeger` führt beide: Nach `wortlaut` schützt § 16 nur Menschen, nach `rechtsprechung` beim Recht auf Ehre auch juristische Personen. Für andere Persönlichkeitsrechte juristischer Personen ist keine Rechtsprechung abgefragt; das Modell gibt dort in der Lesart der Rechtsprechung `offen` (`geschuetzt_andere_rechte_juristische_person_offen`). Die Lesarten weichen genau dann ab, wenn der Träger keine natürliche Person ist (`lesarten_traeger_weichen_ab_gdw`).

**Wortlautfragen ohne Rechtssatz zur selben Frage** (nicht als Spannung geführt):
* § 14 und § 15 sind Einteilungsnormen (Personenrecht, Sachenrecht, gemeinschaftliche Bestimmungen; Personenrechte aus persönlichen Eigenschaften und Verhältnissen oder aus dem Familienverhältnis) ohne Rechtsfolge; das Modell rechnet nichts.
* § 16 sagt nicht, welche Rechte „angeboren“ sind; die Rechtsprechung zählt Ehre, wirtschaftlichen Ruf, Geheimsphäre, Recht am eigenen Bild und andere zu den Persönlichkeitsrechten (RS0008984, RS0008987, RS0009003, RS0128659), eine abschließende Liste ist nicht abgefragt.
* § 16 sagt nicht, wann der Eingriff rechtswidrig ist; RS0008990 und RS0008987 verlangen eine umfassende Interessenabwägung, RS0122148 nimmt den höchstpersönlichen Kernbereich davon „regelmäßig“ aus. Das Modell nimmt das Ergebnis der Abwägung als Eingabe (Wertung) und rechnet den Kernbereich als Grund der Rechtswidrigkeit; wann ausnahmsweise auch im Kernbereich abgewogen wird, ist nicht abgefragt.
* § 16 Satz 2 (Sklaverei und Leibeigenschaft) ist eine Verbotsnorm ohne weitere Tatbestandsmerkmale; sie ist nur zitiert.

## Befunde

* **§ 16 (`kernbereich_rechtswidrig`, `ohne_eingriff_nicht_rechtswidrig`, `abwaegung_entscheidet_ausserhalb_kernbereich`, `unterlassung_braucht_wiederholungsgefahr`, `unterlassung_gdw`):** Ein Eingriff im höchstpersönlichen Kernbereich ist regelmäßig rechtswidrig, ohne dass abgewogen wird; sonst entscheidet die Interessenabwägung. Der Unterlassungsanspruch verlangt einen rechtswidrigen Eingriff und Wiederholungsgefahr.
* **§ 16 (`geschuetzt_mensch`, `lesarten_traeger_weichen_ab_gdw`):** Menschen sind in beiden Lesarten geschützt, juristische Personen nur beim Recht auf Ehre und nach der Rechtsprechung.
* **Nicht-Leerheit:** `persoenlichkeit_beispiele` und `traeger_beispiele` erreichen jeden Ausgang.

**Annahmen:** (1) Alle Angaben sind Tatsachen oder Wertungen als Eingabe (Eingriff, Ergebnis der Interessenabwägung, Kernbereich, Wiederholungsgefahr). (2) Die Wertung `gerechtfertigt` bedeutet, dass die Interessenabwägung den Eingriff rechtfertigt (RS0008990); sie wird nicht entschieden. (3) Die Ausnahmen vom Kernbereich („regelmäßig“) sind nicht modelliert; der Kernbereich wird als Wertung geführt, weil er nach RS0122148 »nicht immer eindeutig abgrenzbar« ist.

## Nicht modelliert

* § 14 und § 15: nur zitiert. Die einzige Fundstelle zu § 14 (RS0118100) hat keinen Bezug zum Wortlaut; zu § 15 gibt es keine Treffer.
* § 16: der Sklavereisatz; die Persönlichkeitsrechte im Einzelnen (Bildnis, Geheimsphäre, Name, Gesundheit), der mittelbare Störer (RS0103058), die Gleichheit der öffentlichen Hand (RS0038110), die Rechtsfolgen über die Unterlassung hinaus (Beseitigung, Schadenersatz, Widerruf, Veröffentlichung, `ABGB.Ehre` für § 1330), die Menschenwürde als Wertung im Kernbereich (RS0008993) im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14–16 ABGB, OGH RS0008993, RS0008990, RS0008984, RS0122148, RS0008985 | `kernbereich_rechtswidrig`, `ohne_eingriff_nicht_rechtswidrig`, `unterlassung_braucht_wiederholungsgefahr`, `unterlassung_gdw`, `geschuetzt_mensch`, `lesarten_traeger_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.EinleitungPersonen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Rechtswidriger Eingriff und Unterlassung (§ 16) -/

/-- Tatsachen zu einem Eingriff in ein Persönlichkeitsrecht. Keine Voreinstellungen. -/
structure Eingriff where
  /-- Es liegt ein Eingriff in ein Persönlichkeitsrecht vor. -/
  eingriff : Wertung
  /-- Der Eingriff betrifft den höchstpersönlichen Kernbereich (Gesundheit, Sexualleben, Leben in und mit der Familie, RS0122148). -/
  kernbereich : Wertung
  /-- Die umfassende Interessenabwägung rechtfertigt den Eingriff (RS0008990, RS0008987). -/
  gerechtfertigt : Wertung
  /-- Es besteht Wiederholungsgefahr (RS0008984). -/
  wiederholungsgefahr : Bool
  deriving DecidableEq, Repr

/-- Ist der Eingriff rechtswidrig? Ein Eingriff ist rechtswidrig, wenn er den Kernbereich betrifft (regelmäßig keine Abwägung, RS0122148) oder die
    Abwägung ihn nicht rechtfertigt. -/
def rechtswidrig (e : Eingriff) : Wertung :=
  und e.eingriff (oder e.kernbereich (nicht e.gerechtfertigt))

/-- Besteht ein Unterlassungsanspruch? Er verlangt einen rechtswidrigen Eingriff und Wiederholungsgefahr (RS0008984, RS0008987). -/
def unterlassung (e : Eingriff) : Wertung :=
  und (rechtswidrig e) (ofBool e.wiederholungsgefahr)

/-- Hilfssatz: Mit `nein` rechts ist die Und-Verknüpfung `nein`. -/
theorem und_nein_rechts (a : Wertung) : und a nein = nein := by cases a <;> rfl

/-- **Befund (§ 16, RS0122148):** Ein Eingriff im Kernbereich ist rechtswidrig, auch wenn die Abwägung ihn rechtfertigen würde. -/
theorem kernbereich_rechtswidrig (g : Wertung) (w : Bool) :
    rechtswidrig ⟨ja, ja, g, w⟩ = ja := by
  cases g <;> rfl

/-- **Befund (§ 16):** Ohne Eingriff ist nichts rechtswidrig, gleich was sonst feststeht. -/
theorem ohne_eingriff_nicht_rechtswidrig (k g : Wertung) (w : Bool) : rechtswidrig ⟨nein, k, g, w⟩ = nein := by
  cases k <;> cases g <;> rfl

/-- **Befund (§ 16, RS0008990):** Außerhalb des Kernbereichs entscheidet die Interessenabwägung: Rechtfertigt sie den Eingriff, ist er nicht rechtswidrig. -/
theorem abwaegung_entscheidet_ausserhalb_kernbereich (w : Bool) :
    rechtswidrig ⟨ja, nein, ja, w⟩ = nein ∧ rechtswidrig ⟨ja, nein, nein, w⟩ = ja := by
  exact ⟨rfl, rfl⟩

/-- **Befund (§ 16, RS0008984):** Ohne Wiederholungsgefahr gibt es keinen Unterlassungsanspruch, auch bei rechtswidrigem Eingriff. -/
theorem unterlassung_braucht_wiederholungsgefahr (e : Eingriff) (h : e.wiederholungsgefahr = false) : unterlassung e = nein := by
  simp [unterlassung, h, ofBool, und_nein_rechts]

/-- **Befund (§ 16):** Der Unterlassungsanspruch besteht genau dann, wenn der Eingriff rechtswidrig ist und Wiederholungsgefahr besteht. -/
theorem unterlassung_gdw (e : Eingriff) :
    unterlassung e = ja ↔ (rechtswidrig e = ja ∧ e.wiederholungsgefahr = true) := by
  cases h : e.wiederholungsgefahr <;> cases hr : rechtswidrig e <;> simp [unterlassung, h, hr, ofBool, und]

/-- Beispiele: Kernbereich mit Wiederholungsgefahr: Unterlassung; durch Abwägung gerechtfertigt: nein; Abwägung offen: offen; kein Eingriff: nein;
    Abwägung gegen den Eingriff ohne Wiederholungsgefahr: nein. -/
theorem persoenlichkeit_beispiele :
    unterlassung ⟨ja, ja, ja, true⟩ = ja ∧ unterlassung ⟨ja, nein, ja, true⟩ = nein ∧ unterlassung ⟨ja, nein, offen, true⟩ = offen ∧
    unterlassung ⟨nein, nein, nein, true⟩ = nein ∧ unterlassung ⟨ja, nein, nein, false⟩ = nein := by decide

/-! ## Wer ist geschützt (§ 16) -/

/-- Träger des Persönlichkeitsrechts. -/
inductive Traeger where
  /-- Ein Mensch. -/
  | mensch
  /-- Eine juristische Person. -/
  | juristischePerson
  deriving DecidableEq, Repr

/-- Das verletzte Gut. -/
inductive Gut where
  /-- Das Recht auf Ehre (RS0008985). -/
  | ehre
  /-- Ein anderes Persönlichkeitsrecht. -/
  | anderes
  deriving DecidableEq, Repr

/-- Lesarten zu § 16 (Spannung im Dateikopf). -/
inductive LesartTraeger where
  /-- § 16 schützt nur Menschen. -/
  | wortlaut
  /-- Auch juristische Personen haben das Recht auf Ehre (RS0008985). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Genießt der Träger den Schutz des Persönlichkeitsrechts am Gut? -/
def geschuetzt (l : LesartTraeger) (t : Traeger) (g : Gut) : Wertung :=
  match l, t, g with
  | _, .mensch, _ => ja
  | .wortlaut, .juristischePerson, _ => nein
  | .rechtsprechung, .juristischePerson, .ehre => ja
  | .rechtsprechung, .juristischePerson, .anderes => offen

/-- **Befund (§ 16):** Menschen sind in beiden Lesarten geschützt, an jedem Gut. -/
theorem geschuetzt_mensch (l : LesartTraeger) (g : Gut) : geschuetzt l .mensch g = ja := by
  cases l <;> cases g <;> rfl

/-- **Befund (§ 16, RS0008985):** Juristische Personen haben das Recht auf Ehre nach der Rechtsprechung. -/
theorem geschuetzt_ehre_juristische_person : geschuetzt .rechtsprechung .juristischePerson .ehre = ja := by
  rfl

/-- **Befund (§ 16):** Für andere Persönlichkeitsrechte juristischer Personen bleibt es nach der Rechtsprechung offen (keine Rechtssätze abgefragt). -/
theorem geschuetzt_andere_rechte_juristische_person_offen : geschuetzt .rechtsprechung .juristischePerson .anderes = offen := by
  rfl

/-- **Befund (Spannung zu § 16):** Die Lesarten weichen genau dann ab, wenn der Träger eine juristische Person ist. -/
theorem lesarten_traeger_weichen_ab_gdw (t : Traeger) (g : Gut) :
    geschuetzt .wortlaut t g ≠ geschuetzt .rechtsprechung t g ↔ t = .juristischePerson := by
  cases t <;> cases g <;> simp [geschuetzt]

/-- Beispiele: Mensch: ja; juristische Person und Ehre: Wortlaut nein, Rechtsprechung ja; juristische Person und anderes Recht: Rechtsprechung offen. -/
theorem traeger_beispiele :
    geschuetzt .wortlaut .mensch .ehre = ja ∧ geschuetzt .wortlaut .juristischePerson .ehre = nein ∧
    geschuetzt .rechtsprechung .juristischePerson .ehre = ja ∧ geschuetzt .rechtsprechung .juristischePerson .anderes = offen := by decide

end AustrianLawLean.ABGB.EinleitungPersonen
