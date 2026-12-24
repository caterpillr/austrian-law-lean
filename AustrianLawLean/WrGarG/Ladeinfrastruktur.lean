import AustrianLawLean.WrGarG.Ausstattung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
/-!
# Wiener Garagengesetz 2008: Ladeinfrastruktur (§§ 2, 3, 6 und 8 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien: § 2 `LWI40018223`, § 3 `LWI40018224`, § 6 `LWI40018225` (LGBl. Nr. 25/2026, seit
15. Juli 2026), § 8 `LWI40014388` (seit 14. Oktober 2020).

Zitate:
* **§ 2 Abs 22:** „mit Ausnahme von Vorrichtungen mit einer Ladeleistung von höchstens 3,7 kW, deren Hauptzweck nicht das Aufladen von Elektrofahrzeugen ist.“
* **§ 2 Abs 27:** „bei der mehr als 25 % der Oberfläche der Gebäudehülle einer Renovierung unterzogen werden.“
* **§ 3 Abs 1 Z 4:** „die Schaffung von Ladepunkten mit einer Leistung von jeweils mehr als 22 kW für Elektrofahrzeuge sowie die Schaffung von Batteriewechselpunkten auf Stellplätzen auf Parkdecks sowie in Garagen und Garagengebäuden;“
* **§ 6 Abs 3a:** „für mindestens 50 % der Stellplätze eine Vorverkabelung und für die übrigen Stellplätze eine Leitungsinfrastruktur“
* **§ 6 Abs 3a:** „sofern die Kosten für die Lade- und Leitungsinstallationen weniger als 10 % der Gesamtkosten der größeren Renovierung des Gebäudes betragen“
* **§ 6 Abs 3b:** „Beim Neubau von Wohngebäuden, die über mehr als drei Stellplätze verfügen, ist mindestens ein Ladepunkt zu errichten.“
* **§ 6 Abs 3c:** „Bei allen Nicht-Wohngebäuden, die über mehr als 20 Stellplätze verfügen, ist bis zum 1. Jänner 2027 für jeden zehnten Stellplatz mindestens ein Ladepunkt zu errichten oder für mindestens 50 % der Stellplätze eine Leitungsinfrastruktur“
* **§ 6 Abs 3e:** „ist bis zum 1. Jänner 2033 für mindestens 50 % der Stellplätze eine Vorverkabelung vorzusehen.“
* **§ 6 Abs 3f:** „sind so auszuführen, dass sie intelligentes Laden ermöglichen und soweit dies technisch möglich und wirtschaftlich realisierbar ist, auch für bidirektionales Laden geeignet sind.“
* **§ 8 Abs 1a:** „ist zumindest auf einem dieser Behindertenstellplätze ein Ladepunkt zu schaffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

„mindestens 50 %“ verlangt bei ungerader Zahl aufgerundet (`haelfte`). Ob ein Stellplatz mit Ladepunkt auch als
vorverkabelt zählt, sagt der Text nicht; das Modell verlangt die Vorverkabelung für die Hälfte aller Stellplätze und
Leitungen für die übrigen und rechnet die Ladepunkte daneben.

## Geltungsbeginn

§§ 2, 3 und 6 in dieser Fassung seit 15. Juli 2026. Für anhängige Verfahren gelten nach Art. V
LGBl. Nr. 25/2026 die bisherigen Bestimmungen; die Funktionen mit `stichtag` und `anhaengig` geben dann und für frühere
Stichtage `none`. `abs3c` und `abs3e` (Pflichten für den Bestand, kein Verfahren) kennen nur den Stichtag, die Hilfsfunktionen
ohne `stichtag` rechnen die geltende Regel.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 über die Norm ‚GaragenG Wr 2008 §6‘ (VwGH 8, LVwG Wien 6 Treffer) und ‚§8‘ (je 0): Die
gesehenen VwGH-Rechtssätze betreffen Nachbarrechte und Immissionen (§ 6 Abs 1), nicht die Ladeinfrastruktur der Abs 3a
bis 3f; Materialien nicht gelesen.

## Befunde

* **Wohngebäude: die Renovierung verlangt keinen Ladepunkt (`wohnen_renovierung_ohne_ladepunkt`):** § 6 Abs 3b sagt nur
  „Beim Neubau“ für den einen Ladepunkt; bei der größeren Renovierung bleiben Vorverkabelung und Leitungen.
* **Die Kostenschwelle liegt bei weniger als 10 vH (`kostenschwelle_grenze`):** Genau 10 vH lösen die Pflicht nach
  § 6 Abs 3a und 3b nicht mehr aus.
* **§ 6 Abs 3e hat keine Mindestzahl (`oeffentlich_ohne_schwelle`):** Anders als Abs 3c (mehr als 20) erfasst er auch ein
  Nicht-Wohngebäude öffentlicher Einrichtungen mit einem Stellplatz.
* **Abs 3c lässt die Wahl (`abs3c_wahl`):** Ladepunkte je zehn Stellplätze oder Leitungen für die Hälfte; die Frist läuft
  bis zum 1. Jänner 2027 (Lesart: der Tag zählt noch). Ob sich dieser Feiertag auf den nächsten Werktag verschiebt, ist
  offen: Vom 2. bis 4. Jänner 2027 gibt das Modell keine Antwort, solange die Pflicht unerfüllt ist.
* **Schnellladepunkt im Freien (Wortlautfrage ohne eigenen Rechtssatz):** § 3 Abs 1 Z 4 nennt Parkdecks, Garagen und
  Garagengebäude; ob das auch für Ladepunkte über 22 kW gilt oder nur für Batteriewechselpunkte, lässt der Satz offen
  (`bewilligung_laden_grenze`).
* **Büro-Renovierung und Kostenschwelle (Wortlautfrage ohne eigenen Rechtssatz):** Abs 3d nennt die größere Renovierung
  ohne Kostenschwelle und sagt: „Die übrigen Bestimmungen des Abs. 3a bleiben unberührt.“; ob die 10-vH-Schwelle auch für die
  Ladepunkte je zwei Stellplätze gilt, führt das Modell als offen.

## Nicht modelliert

* Die Dimensionierung der Vorverkabelung und Leitungsinfrastruktur, das Lademanagement (§ 6 Abs 3a Satz 2 und 3, Abs 3b
  Satz 2) und die Kommunikationsprotokolle (§ 6 Abs 3f Satz 2).
* Die Ausnahme nach Art 14 Abs 5 lit b der Richtlinie (EU) 2024/1275 (Abs 3c, Abs 3e): Eingabe `ausnahme`, die
  Voraussetzungen der Richtlinie sind nicht gelesen.
* **§ 6 Abs 3** (Leerverrohrung bei Garagen), **§ 3 Abs 1 Z 1 bis 3, 5 und 6** (Bewilligungen ohne Ladepunktbezug).
* Die früheren Fassungen des § 6 (vor 15. Juli 2026).

-/
-- Modultabelle: §§ 2 Abs 22 und 27, 3 Abs 1 Z 4, 6 Abs 3a bis 3f, 8 Abs 1a Wiener Garagengesetz 2008 | `abs3c_wahl`, `oeffentlich_ohne_schwelle`

namespace AustrianLawLean.WrGarG.Ladeinfrastruktur

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-! ## Begriffe -/

/-- § 2 Abs 22: Eine Schnittstelle ist ein Ladepunkt, außer sie hat höchstens 3,7 kW **und** ihr Hauptzweck ist nicht das
Aufladen von Elektrofahrzeugen. Leistung in Watt. -/
def istLadepunkt (watt : Nat) (hauptzweckLaden : Bool) : Bool := !(decide (watt ≤ 3700) && !hauptzweckLaden)

/-- § 2 Abs 27: größere Renovierung: mehr als 25 vH der Oberfläche der Gebäudehülle. Flächen in m². -/
def groessereRenovierung (renoviertM2 huelleM2 : Nat) : Bool := decide (huelleM2 * 25 < renoviertM2 * 100)

/-- § 3 Abs 1 Z 4: Bewilligungspflicht für Ladepunkte über 22 kW und für Batteriewechselpunkte, soweit nicht § 62 oder
§ 62a der Bauordnung für Wien zur Anwendung kommt (§ 3 Abs 1 erster Satz; Eingabe `ausnahmeBO`, diese Paragraphen sind
nicht gelesen). Die Ortsangabe (Parkdecks, Garagen, Garagengebäude) steht beim Batteriewechselpunkt; ob sie auch den
Ladepunkt meint, sagt der Satz nicht: außerhalb dieser Orte ist ein Ladepunkt über 22 kW `offen`. -/
def bewilligungspflichtLadenGeltend (ausnahmeBO aufParkdeckGarage : Bool) (watt : Nat) (batteriewechsel : Bool) : Wertung :=
  if ausnahmeBO then .nein
  else if aufParkdeckGarage && (decide (22000 < watt) || batteriewechsel) then .ja
  else if !aufParkdeckGarage && decide (22000 < watt) then .offen
  else .nein

/-- § 3 Abs 1 Z 4 am Stichtag (Fassung seit 15. Juli 2026); anhängige Verfahren und frühere Tage: `none`. -/
def bewilligungspflichtLaden (stichtag : Datum) (anhaengig ausnahmeBO aufParkdeckGarage : Bool) (watt : Nat)
    (batteriewechsel : Bool) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2026, 7, 15⟩ || anhaengig then none
  else some (bewilligungspflichtLadenGeltend ausnahmeBO aufParkdeckGarage watt batteriewechsel)

/-! ## Vorverkabelung, Kosten, Renovierung -/

/-- „mindestens 50 %“: die aufgerundete Hälfte. -/
def haelfte (n : Nat) : Nat := (n + 1) / 2

/-- Was zu errichten ist. -/
structure Pflicht where
  ladepunkte : Nat
  vorverkabelung : Nat
  leitungen : Nat
  deriving DecidableEq, Repr

/-- Lage der Stellplätze zum Gebäude. -/
inductive Lage where
  /-- Die Stellplätze befinden sich innerhalb des Gebäudes. -/
  | innen
  /-- Die Stellplätze grenzen an das Gebäude. -/
  | angrenzend
  /-- Weder noch. -/
  | getrennt
  deriving DecidableEq, Repr

/-- Die Voraussetzungen der größeren Renovierung in § 6 Abs 3a Satz 4 und Abs 3b Satz 3: Kosten der Lade- und
Leitungsinstallationen weniger als 10 vH der Gesamtkosten, Stellplätze im oder am Gebäude, und die Maßnahmen erfassen
Stellplätze oder die elektrische Infrastruktur (des Gebäudes bei Stellplätzen innen, der Stellplätze bei angrenzenden).
`erfasst`: die Maßnahmen umfassen das je nach Lage Verlangte. Beträge in Euro. -/
def renovierungAusloesend (lage : Lage) (installationEuro gesamtEuro : Nat) (erfasst : Bool) : Bool :=
  decide (installationEuro * 10 < gesamtEuro) && decide (lage ≠ .getrennt) && erfasst

/-- Art des Bauvorhabens. -/
inductive Vorhaben where
  | neubau
  /-- Größere Renovierung (`groessereRenovierung`) mit den Angaben für die Kostenschwelle. -/
  | renovierung (lage : Lage) (installationEuro gesamtEuro : Nat) (erfasst : Bool)
  /-- Kein Neubau und keine größere Renovierung. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 6 Abs 3a: Nicht-Wohngebäude mit mehr als fünf Stellplätzen beim Neubau (und bei der größeren Renovierung unter den
Voraussetzungen): je fünfter Stellplatz ein Ladepunkt (Lesart, `WrGarG.Ausstattung.ladepunkteNichtWohn`), Vorverkabelung
für die Hälfte, Leitungen für den Rest. -/
def pflichtNichtWohnGeltend (v : Vorhaben) (n : Nat) : Pflicht :=
  match v with
  | .neubau => if 5 < n then ⟨n / 5, haelfte n, n - haelfte n⟩ else ⟨0, 0, 0⟩
  | .renovierung l i g e =>
      if 5 < n && renovierungAusloesend l i g e then ⟨n / 5, haelfte n, n - haelfte n⟩ else ⟨0, 0, 0⟩
  | .sonstiges => ⟨0, 0, 0⟩

/-- § 6 Abs 3b: Wohngebäude mit mehr als drei Stellplätzen: Vorverkabelung für die Hälfte, Leitungen für den Rest; ein
Ladepunkt nur beim Neubau. -/
def pflichtWohnGeltend (v : Vorhaben) (n : Nat) : Pflicht :=
  match v with
  | .neubau => if 3 < n then ⟨1, haelfte n, n - haelfte n⟩ else ⟨0, 0, 0⟩
  | .renovierung l i g e =>
      if 3 < n && renovierungAusloesend l i g e then ⟨0, haelfte n, n - haelfte n⟩ else ⟨0, 0, 0⟩
  | .sonstiges => ⟨0, 0, 0⟩

/-- Am Stichtag und im Verfahren: die geltende Regel, sonst `none` (frühere Fassung, anhängiges Verfahren). -/
def amStichtag (stichtag : Datum) (anhaengig : Bool) (p : Pflicht) : Option Pflicht :=
  if Datum.lt stichtag ⟨2026, 7, 15⟩ || anhaengig then none else some p

/-- § 6 Abs 3a. Für Bürogebäude gilt für die Ladepunkte abweichend Abs 3d (`ladepunkteBueroVorhaben`); diese Funktion
ist für die übrigen Nicht-Wohngebäude. -/
def pflichtNichtWohn (stichtag : Datum) (anhaengig : Bool) (v : Vorhaben) (n : Nat) : Option Pflicht :=
  amStichtag stichtag anhaengig (pflichtNichtWohnGeltend v n)

/-- § 6 Abs 3b. -/
def pflichtWohn (stichtag : Datum) (anhaengig : Bool) (v : Vorhaben) (n : Nat) : Option Pflicht :=
  amStichtag stichtag anhaengig (pflichtWohnGeltend v n)

/-- § 6 Abs 3d: die Zahl der Ladepunkte eines Bürogebäudes mit mehr als fünf Stellplätzen: beim Neubau und bei der
größeren Renovierung je zwei Stellplätze einer. Erfüllt die Renovierung die Kostenschwelle des Abs 3a nicht, ist die
Antwort offen (`none`), siehe Befunde; ebenso, wenn die Stellplätze weder im noch am Gebäude liegen oder die Maßnahmen
sie nicht erfassen. -/
def ladepunkteBueroGeltend (v : Vorhaben) (n : Nat) : Option Nat :=
  if n ≤ 5 then some 0 else
  match v with
  | .neubau => some (n / 2)
  | .renovierung l i g e => if renovierungAusloesend l i g e then some (n / 2) else none
  | .sonstiges => some 0

/-- § 6 Abs 3d am Stichtag: `none` auch vor dem 15. Juli 2026 und bei anhängigem Verfahren. -/
def ladepunkteBueroVorhaben (stichtag : Datum) (anhaengig : Bool) (v : Vorhaben) (n : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 7, 15⟩ || anhaengig then none else ladepunkteBueroGeltend v n

/-! ## Abs 3c und 3e: Fristen für den Bestand -/

/-- Stand einer Pflicht mit Endtermin. -/
inductive Stand where
  /-- Nicht erfasst oder ausgenommen oder erfüllt. -/
  | erfuellt
  /-- Die Frist läuft noch (auch am Termintag), unerfüllt ist derzeit kein Verstoß. -/
  | fristLaeuft
  /-- Die Frist ist abgelaufen und die Pflicht nicht erfüllt. -/
  | verletzt
  /-- Offen: Ausnahme nicht entschieden oder Tag der Verschiebung des Feiertags. -/
  | offen
  deriving DecidableEq, Repr

/-- Termin „bis zum“ 1. Jänner (**Lesart:** der Tag zählt noch, die Frist läuft an ihm). Er ist ein Feiertag; ob er sich
auf den nächsten Werktag (`ende`) verschiebt, regelt das Gesetz nicht: nach dem Termin bis zum `ende` offen, danach
abgelaufen. -/
def terminStand (stichtag termin ende : Datum) (erfuellt : Bool) (ausnahme : Wertung) : Stand :=
  if erfuellt then .erfuellt
  else match ausnahme with
    | .ja => .erfuellt
    | .offen => if Datum.le stichtag termin then .fristLaeuft else .offen
    | .nein =>
        if Datum.le stichtag termin then .fristLaeuft
        else if Datum.le stichtag ende then .offen
        else .verletzt

/-- § 6 Abs 3c erster Satz, Erfüllung: ein Ladepunkt je zehnter Stellplatz **oder** Leitungen für die Hälfte. -/
def abs3cErfuellt (n ladepunkte leitungen : Nat) : Bool :=
  decide (n ≤ 20) || decide (n / 10 ≤ ladepunkte) || decide (haelfte n ≤ leitungen)

/-- § 6 Abs 3c am Stichtag (ab 15. Juli 2026; davor `none`). -/
def abs3c (stichtag : Datum) (n ladepunkte leitungen : Nat) (ausnahme : Wertung) : Option Stand :=
  if Datum.lt stichtag ⟨2026, 7, 15⟩ then none
  else some (terminStand stichtag ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ (abs3cErfuellt n ladepunkte leitungen) ausnahme)

/-- § 6 Abs 3e am Stichtag: öffentlich genutzte Nicht-Wohngebäude, Vorverkabelung für die Hälfte bis zum 1. Jänner 2033
(Feiertag und Samstag; die Verschiebung auf Montag, den 3. Jänner, ist offen). -/
def abs3e (stichtag : Datum) (oeffentlich : Bool) (n vorverkabelt : Nat) (ausnahme : Wertung) : Option Stand :=
  if Datum.lt stichtag ⟨2026, 7, 15⟩ then none
  else some (terminStand stichtag ⟨2033, 1, 1⟩ ⟨2033, 1, 3⟩ (!oeffentlich || decide (haelfte n ≤ vorverkabelt)) ausnahme)

/-! ## Abs 3f und § 8 Abs 1a -/

/-- § 6 Abs 3f Satz 1 für Ladepunkte nach Abs 3a bis 3d: intelligentes Laden ist Pflicht, bidirektional nur, soweit
technisch möglich und wirtschaftlich realisierbar (`machbar`). -/
def ladepunktAusfuehrung (intelligent bidirektional : Bool) (machbar : Wertung) : Wertung :=
  if !intelligent then .nein
  else if bidirektional then .ja
  else Wertung.nicht machbar

/-- § 8 Abs 1a: Verpflichtung zu Behindertenstellplätzen und zu Ladepunkten nach § 6 Abs 3a: mindestens ein Ladepunkt
auf einem Behindertenstellplatz. -/
def behindertenLadepunktErfuellt (behindertenPflicht ladePflicht3a ladepunktDort : Bool) : Bool :=
  !(behindertenPflicht && ladePflicht3a) || ladepunktDort

/-! ## Sätze -/

/-- Kein Ladepunkt aus § 2 Abs 22 heraus: genau 3,7 kW ohne Ladezweck fällt heraus, 3,701 kW nicht. -/
theorem ladepunkt_grenze :
    istLadepunkt 3700 false = false ∧ istLadepunkt 3701 false = true ∧ istLadepunkt 3700 true = true := by
  decide

/-- Größere Renovierung: mehr als ein Viertel; genau ein Viertel genügt nicht. -/
theorem groessere_renovierung_grenze :
    groessereRenovierung 25 100 = false ∧ groessereRenovierung 26 100 = true := by
  decide

/-- Bewilligung erst über 22 kW, auf Parkdeck und in der Garage; außerhalb ist der Schnellladepunkt offen, der
Batteriewechselpunkt nicht bewilligungspflichtig. -/
theorem bewilligung_laden_grenze :
    bewilligungspflichtLadenGeltend false true 22000 false = .nein ∧
      bewilligungspflichtLadenGeltend false true 22001 false = .ja ∧
      bewilligungspflichtLadenGeltend false false 22000 false = .nein ∧
      bewilligungspflichtLadenGeltend false false 22001 false = .offen ∧
      bewilligungspflichtLadenGeltend false false 0 true = .nein ∧
      bewilligungspflichtLadenGeltend false true 0 true = .ja := by
  decide

/-- Die stichtagsabhängige Fassung reicht die Angaben unverändert weiter. -/
theorem bewilligung_laden_am_stichtag :
    bewilligungspflichtLaden ⟨2026, 12, 24⟩ false false true 0 true = some .ja ∧
      bewilligungspflichtLaden ⟨2026, 12, 24⟩ false false true 0 false = some .nein := by
  decide

example : bewilligungspflichtLadenGeltend true true 50000 false = .nein ∧
    bewilligungspflichtLadenGeltend true false 50000 false = .nein := by decide

example : bewilligungspflichtLaden ⟨2026, 7, 14⟩ false false true 50000 false = none ∧
    bewilligungspflichtLaden ⟨2026, 7, 15⟩ false false true 50000 false = some .ja ∧
    bewilligungspflichtLaden ⟨2026, 12, 24⟩ true false true 50000 false = none := by decide

example : ladepunkteBueroVorhaben ⟨2026, 7, 14⟩ false .neubau 10 = none ∧
    ladepunkteBueroVorhaben ⟨2026, 7, 15⟩ false .neubau 10 = some 5 ∧
    ladepunkteBueroVorhaben ⟨2026, 12, 24⟩ true .neubau 10 = none := by decide

/-- Vorverkabelung und Leitungen zusammen sind alle Stellplätze, und die Vorverkabelung ist mindestens die Hälfte. -/
theorem haelfte_und_rest (n : Nat) : haelfte n + (n - haelfte n) = n ∧ n ≤ 2 * haelfte n := by
  simp only [haelfte]
  omega

/-- Ausgewiesen (entfaltet die Definition): Die Kostenschwelle verlangt weniger als 10 vH. -/
theorem kostenschwelle_grenze :
    renovierungAusloesend .innen 99 1000 true = true ∧ renovierungAusloesend .innen 100 1000 true = false ∧
      renovierungAusloesend .getrennt 1 1000 true = false ∧ renovierungAusloesend .angrenzend 1 1000 false = false := by
  decide

/-- Nicht-Wohngebäude: ab dem sechsten Stellplatz. -/
theorem nichtwohn_grenze :
    pflichtNichtWohnGeltend .neubau 5 = ⟨0, 0, 0⟩ ∧ pflichtNichtWohnGeltend .neubau 7 = ⟨1, 4, 3⟩ ∧
      pflichtNichtWohnGeltend .sonstiges 50 = ⟨0, 0, 0⟩ := by
  decide

/-- Wohngebäude: ab dem vierten Stellplatz. -/
theorem wohnen_grenze :
    pflichtWohnGeltend .neubau 3 = ⟨0, 0, 0⟩ ∧ pflichtWohnGeltend .neubau 4 = ⟨1, 2, 2⟩ := by
  decide

/-- Bei der größeren Renovierung eines Wohngebäudes ist nie ein Ladepunkt verlangt. -/
theorem wohnen_renovierung_ohne_ladepunkt (l : Lage) (i g n : Nat) (e : Bool) :
    (pflichtWohnGeltend (.renovierung l i g e) n).ladepunkte = 0 := by
  simp only [pflichtWohnGeltend]
  split <;> rfl

/-- Die Ladepunkte beim Neubau eines Bürogebäudes sind nie weniger als beim anderen Nicht-Wohngebäude. -/
theorem buero_mindestens (n : Nat) (h : 5 < n) :
    ∃ k, ladepunkteBueroGeltend .neubau n = some k ∧ (pflichtNichtWohnGeltend .neubau n).ladepunkte ≤ k := by
  refine ⟨n / 2, ?_, ?_⟩
  · simp only [ladepunkteBueroGeltend]
    simp [Nat.not_le.mpr h]
  · simp only [pflichtNichtWohnGeltend, h, ↓reduceIte]
    omega

/-- Büro-Renovierung: mit erfüllter Schwelle je zwei Stellplätze einer, sonst offen. -/
theorem buero_renovierung :
    ladepunkteBueroGeltend (.renovierung .innen 50 1000 true) 10 = some 5 ∧
      ladepunkteBueroGeltend (.renovierung .innen 500 1000 true) 10 = none ∧
      ladepunkteBueroGeltend .neubau 5 = some 0 := by
  decide

/-- Abs 3c: bei 21 Stellplätzen zwei Ladepunkte oder elf Stellplätze mit Leitungen. -/
theorem abs3c_wahl :
    abs3cErfuellt 21 2 0 = true ∧ abs3cErfuellt 21 1 11 = true ∧ abs3cErfuellt 21 1 10 = false ∧
      abs3cErfuellt 20 0 0 = true := by
  decide

/-- Abs 3c am Termintag, danach bis zum 4. und am 5. Jänner 2027, unerfüllt und ohne Ausnahme. -/
theorem abs3c_frist :
    abs3c ⟨2026, 12, 31⟩ 30 0 0 .nein = some .fristLaeuft ∧ abs3c ⟨2027, 1, 1⟩ 30 0 0 .nein = some .fristLaeuft ∧
      abs3c ⟨2027, 1, 2⟩ 30 0 0 .nein = some .offen ∧ abs3c ⟨2027, 1, 4⟩ 30 0 0 .nein = some .offen ∧
      abs3c ⟨2027, 1, 5⟩ 30 0 0 .nein = some .verletzt ∧
      abs3c ⟨2027, 1, 5⟩ 30 3 0 .nein = some .erfuellt ∧ abs3c ⟨2027, 1, 5⟩ 30 0 0 .ja = some .erfuellt ∧
      abs3c ⟨2027, 1, 1⟩ 30 0 0 .offen = some .fristLaeuft ∧ abs3c ⟨2027, 1, 5⟩ 30 0 0 .offen = some .offen ∧
      abs3c ⟨2026, 7, 14⟩ 30 0 0 .nein = none := by
  decide

/-- Abs 3e: derselbe Verlauf um den 1. Jänner 2033. -/
theorem abs3e_frist :
    abs3e ⟨2033, 1, 1⟩ true 10 0 .nein = some .fristLaeuft ∧ abs3e ⟨2033, 1, 2⟩ true 10 0 .nein = some .offen ∧
      abs3e ⟨2033, 1, 3⟩ true 10 0 .nein = some .offen ∧ abs3e ⟨2033, 1, 4⟩ true 10 0 .nein = some .verletzt := by
  decide

/-- Abs 3e erfasst auch ein Nicht-Wohngebäude öffentlicher Einrichtungen mit einem Stellplatz. -/
theorem oeffentlich_ohne_schwelle :
    abs3e ⟨2033, 1, 4⟩ true 1 0 .nein = some .verletzt ∧ abs3e ⟨2033, 1, 4⟩ true 1 1 .nein = some .erfuellt ∧
      abs3e ⟨2033, 1, 4⟩ false 100 0 .nein = some .erfuellt := by
  decide

/-- Ohne intelligentes Laden ist die Ausführung nie zulässig. -/
theorem ohne_intelligent_nie (b : Bool) (m : Wertung) : ladepunktAusfuehrung false b m = .nein := rfl

/-- § 8 Abs 1a greift nur, wenn beide Pflichten bestehen. -/
theorem behindertenLadepunkt_nur_bei_beiden :
    behindertenLadepunktErfuellt true true false = false ∧ behindertenLadepunktErfuellt true false false = true ∧
      behindertenLadepunktErfuellt false true false = true ∧ behindertenLadepunktErfuellt true true true = true := by
  decide

/-! ## Beispiele -/

example : pflichtWohn ⟨2026, 7, 14⟩ false .neubau 4 = none ∧ pflichtWohn ⟨2026, 7, 15⟩ false .neubau 4 = some ⟨1, 2, 2⟩ ∧
    pflichtWohn ⟨2026, 12, 24⟩ true .neubau 4 = none := by decide

example : pflichtNichtWohn ⟨2026, 7, 15⟩ false (.renovierung .innen 99 1000 true) 6 = some ⟨1, 3, 3⟩ ∧
    pflichtNichtWohn ⟨2026, 7, 15⟩ false (.renovierung .innen 100 1000 true) 6 = some ⟨0, 0, 0⟩ := by decide

example : ladepunktAusfuehrung true false .nein = .ja ∧ ladepunktAusfuehrung true false .ja = .nein ∧
    ladepunktAusfuehrung true true .ja = .ja ∧ ladepunktAusfuehrung true false .offen = .offen := by decide

end AustrianLawLean.WrGarG.Ladeinfrastruktur
