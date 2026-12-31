import AustrianLawLean.Lehrplaene.Schema

/-!
# Lehrpläne der allgemeinbildenden höheren Schulen: Geltung, Schulautonomie, Anlaufen (Art. I bis IV)

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (CC BY 4.0). Lehrpläne – allgemeinbildende höhere Schulen (Verordnung,
Gesetzesnummer `10008568`): Art. 1 § 1 (`NOR40264235`), Art. 1 § 2 (`NOR40186525`), Art. 2 (`NOR40070505`), Art. 3 § 1 (`NOR40070506`),
Art. 3 § 2 (`NOR40281735`), Art. 3 § 3 (`NOR40070508`), Art. 3 § 4 (`NOR40255194`), Art. 4 (`NOR40070512`).

Zitate:
* **Art. 1 § 2 Abs 2:** „Soweit an der Schule die erforderlichen schulautonomen Lehrplanbestimmungen nicht getroffen werden, sind diese
  von der zuständigen Schulbehörde zu erlassen.“
* **Art. 3 § 2 Abs 30 Z 2:** „die Anlagen A, A/m1, A/m2, A/sp, A/lF und A/ThNA treten hinsichtlich der 1. Klasse mit 1. September 2023,
  hinsichtlich der 2. Klasse mit 1. September 2024, hinsichtlich der 3. Klasse mit 1. September 2025, hinsichtlich der 4. Klasse mit
  1. September 2026 und hinsichtlich der 5., 6., 7. und 8. Klasse (mit Ausnahme gemäß Z 3) mit 1. September 2023 in Kraft“
* **Art. 3 § 2 Abs 33 Z 1:** „treten hinsichtlich der 1. bis 5. Klassen mit 1. September 2027, hinsichtlich der 6. Klassen mit
  1. September 2028 und hinsichtlich der weiteren Klassen jeweils mit 1. September der Folgejahre klassenweise aufsteigend in Kraft“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026: VwGH zu `SchOG §6` (ein Rechtssatz nennt Anlage A dieser Verordnung zur Frage, was ein Unterrichtsgegenstand
ist; er betrifft keine der hier modellierten Bestimmungen). Sonst nicht abgefragt.

## Spannungen

Keine bekannt.

## Befunde

* Am Gymnasium (Anlage A) läuft die 2023 erlassene Fassung seit 2026/27 in allen acht Klassen (`ahs_2026_alle`); eine weitere Fassung läuft
  ab 2027/28 aufsteigend an (`ahs_2027`).

## Annahmen

* „Anlage A“ meint die allgemeine Form (Gymnasium, Realgymnasium, Wirtschaftskundliches Realgymnasium); Schuljahr mit Beginnjahr.

## Nicht modelliert

Mutation: „4 ≤ k“ bzw. „5 ≤ k“ als untere Grenze des zweiten Zweigs der Staffeln ist gleichwertig (der erste Zweig fängt die Klasse
schon); die Anlagennamen (`anlage`, `neueBezeichnung`) haben keine Zahlen-Mutanten, sie sind durch Beispiele festgehalten.

* Die Anlagen (Lehrstoff, Stundentafel), die Sonderformen (eigene Staffeln in Art. 3 § 2) und die Religionslehrpläne.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 1 §§ 1, 2, Art. 3 Lehrpläne der AHS | `ahs_2026_alle`, `ahs_2027`, `ahs_autonomie`

namespace AustrianLawLean.Lehrplaene.AHS

open AustrianLawLean.Lehrplaene

/-- Die Formen mit eigener Anlage nach Art. 1 § 1 (Z 1 bis 16).
    @key 10008568/art1p1 -/
inductive Form where
  | gymnasium | oberwart | werkschulheim | musikGymnasium | musikRealgymnasium | musikStudierende | sport | englisch | slowenen
  | dritteFremdsprache | theresianumTechnik | oberstufenRg | oberstufenRgMusik | oberstufenRgMusikStudierende | oberstufenRgSport
  | aufbau | berufstaetige
  deriving DecidableEq, Repr

/-- Die Anlage zur Form. -/
def anlage : Form → String
  | .gymnasium => "A" | .oberwart => "A/zbrgo" | .werkschulheim => "A/w" | .musikGymnasium => "A/m1" | .musikRealgymnasium => "A/m2"
  | .musikStudierende => "A/m3" | .sport => "A/sp" | .englisch => "A/e" | .slowenen => "A/sl" | .dritteFremdsprache => "A/lF"
  | .theresianumTechnik => "A/ThNa" | .oberstufenRg => "B" | .oberstufenRgMusik => "B/m1" | .oberstufenRgMusikStudierende => "B/m2"
  | .oberstufenRgSport => "B/sp" | .aufbau => "C" | .berufstaetige => "D"

/-- Anlage A in der Fassung BGBl. II Nr. 1/2023: 1. bis 4. Klasse ab 2023 aufsteigend, 5. bis 8. Klasse ab 2023.
    @key 10008568/art3p2/abs30/z2 -/
def anlageA2023 : Anlaufen := fun k =>
  if 1 ≤ k ∧ k ≤ 4 then some (2022 + k) else if 5 ≤ k ∧ k ≤ 8 then some 2023 else none

/-- Anlage A in der Fassung BGBl. II Nr. 323/2026: 1. bis 5. Klasse ab 2027, 6. ab 2028, dann aufsteigend.
    @key 10008568/art3p2/abs33/z1 -/
def anlageA2027 : Anlaufen := fun k =>
  if 1 ≤ k ∧ k ≤ 5 then some 2027 else if 6 ≤ k ∧ k ≤ 8 then some (2022 + k) else none

/-- Art. 3 § 1 Abs 1: Die Verordnung selbst begann 1985 klassenweise (1. Klasse 1985, die nächste je ein Jahr später); nicht an Klassen
    gebundener Lehrstoff gilt seit 1985 für alle (Abs 2).
    @key 10008568/art3p1 -/
def stammfassung : Anlaufen := fun k => if 1 ≤ k ∧ k ≤ 8 then some (1984 + k) else none

/-- Wer teilt Lehrstoff auf, wenn auf einen Unterrichtsgegenstand einer anderen Anlage verwiesen wird (Art. 1 § 2)? Nur wenn die
    Stundensummen oder die Aufteilung abweichen: die Schule; trifft sie die Bestimmungen nicht, die Schulbehörde. Sonst ist nichts
    aufzuteilen. -/
inductive Aufteilung where
  | schule | schulbehoerde | keineAufteilungNoetig
  deriving DecidableEq, Repr

/-- @key 10008568/art1p2 -/
def aufteilung (stundenWeichenAb schuleHatBestimmt : Bool) : Aufteilung :=
  if !stundenWeichenAb then .keineAufteilungNoetig else if schuleHatBestimmt then .schule else .schulbehoerde

/-- Art. 3 § 4: Bis die neuen Anlagen laufen, werden in den alten Anlagen die alten Fachbezeichnungen durch die neuen ersetzt
    (Außerkrafttreten dieser Regel mit 1. September 2027).
    @key 10008568/art3p4 -/
def neueBezeichnung : String → String
  | "Geschichte und Sozialkunde/Geschichte und Politische Bildung" => "Geschichte und Politische Bildung"
  | "Geographie und Wirtschaftskunde" => "Geographie und wirtschaftliche Bildung"
  | "Geografie und Wirtschaftskunde" => "Geographie und wirtschaftliche Bildung"
  | "Biologie und Umweltkunde" => "Biologie und Umweltbildung"
  | "Musikerziehung" => "Musik"
  | "Bildnerische Erziehung" => "Kunst und Gestaltung"
  | "Technisches und textiles Werken" => "Technik und Design"
  | "Berufsorientierung" => "Bildungs- und Berufsorientierung"
  | s => s

/-- @nicht-modelliert 10008568/art2: Einreihung der Gegenstände in Lehrverpflichtungsgruppen; die Gruppen stehen in den Stundentafeln
    (nicht nachgebaut).
    @nicht-modelliert 10008568/art3p2/abs1-29, 10008568/art3p2/abs31-32: Inkrafttreten früherer Novellen und einzelner Teile oder
    Sonderformen; welche Staffel für ein Kind zählt, hängt an Schulform und Anlage (nicht nachgebaut).
    @nicht-modelliert 10008568/art3p2/abs30/satz1: Einleitungssatz des Absatzes.
    @nicht-modelliert 10008568/art3p2/abs30/z1: Anlagen B, B/m1, B/sp und C (Oberstufenformen); nur die allgemeine Anlage A ist nachgebaut.
    @nicht-modelliert 10008568/art3p2/abs30/z3: Die Zeilen der Stundentafeln zum Pflichtgegenstand Ethik (Stundentafel).
    @nicht-modelliert 10008568/art3p2/abs33/satz1: Einleitungssatz des Absatzes.
    @nicht-modelliert 10008568/art3p2/abs33/z2-5: eigene Termine der Anlagen A/m2, A/sp, B, B/m1, B/m2, B/sp; die Anlage C tritt mit
    Ablauf des 31. August 2027 außer Kraft.
    @nicht-modelliert 10008568/art3p3: Staffel der Anlage A/sp aus 1993 (erledigt).
    @nicht-modelliert 10008568/art4: Bekanntmachung der Religionslehrpläne; keine eigene Regel. -/
theorem ahs_2026_alle :
    (∀ k < 9, 1 ≤ k → fassung anlageA2023 k 2026 = .neu) ∧ fassung anlageA2023 4 2025 = .bisher ∧
    fassung anlageA2023 5 2023 = .neu ∧ fassung anlageA2023 1 2022 = .bisher ∧ fassung anlageA2023 9 2026 = .nichtErfasst := by
  decide

/-- Ab 2027/28 laufen die 1. bis 5. Klasse auf die Fassung 2026 um, die 6. erst 2028. -/
theorem ahs_2027 :
    fassung anlageA2027 1 2027 = .neu ∧ fassung anlageA2027 5 2027 = .neu ∧ fassung anlageA2027 5 2026 = .bisher ∧
    fassung anlageA2027 6 2027 = .bisher ∧ fassung anlageA2027 6 2028 = .neu ∧ fassung anlageA2027 8 2030 = .neu ∧
    fassung anlageA2027 8 2029 = .bisher ∧ fassung anlageA2027 9 2030 = .nichtErfasst ∧ fassung stammfassung 1 1985 = .neu ∧
    fassung stammfassung 2 1985 = .bisher := by decide

/-- Grenzen der drei Staffeln: keine Klasse 0 und keine 9., die 8. Klasse 1992. -/
example : fassung anlageA2023 0 2030 = .nichtErfasst ∧ fassung anlageA2023 5 2022 = .bisher ∧
    fassung anlageA2027 0 2030 = .nichtErfasst ∧ fassung stammfassung 0 2030 = .nichtErfasst ∧
    fassung stammfassung 8 1992 = .neu ∧ fassung stammfassung 8 1991 = .bisher ∧ fassung stammfassung 9 2030 = .nichtErfasst := by
  decide

/-- Schulautonomie und Fachnamen. -/
theorem ahs_autonomie :
    aufteilung false false = .keineAufteilungNoetig ∧ aufteilung true true = .schule ∧ aufteilung true false = .schulbehoerde ∧
    neueBezeichnung "Musikerziehung" = "Musik" ∧ neueBezeichnung "Mathematik" = "Mathematik" ∧
    neueBezeichnung "Berufsorientierung" = "Bildungs- und Berufsorientierung" := by decide

/-- Die Anlagen aller 17 Formen. -/
theorem ahs_anlagen :
    anlage .gymnasium = "A" ∧ anlage .oberwart = "A/zbrgo" ∧ anlage .werkschulheim = "A/w" ∧ anlage .musikGymnasium = "A/m1" ∧
    anlage .musikRealgymnasium = "A/m2" ∧ anlage .musikStudierende = "A/m3" ∧ anlage .sport = "A/sp" ∧ anlage .englisch = "A/e" ∧
    anlage .slowenen = "A/sl" ∧ anlage .dritteFremdsprache = "A/lF" ∧ anlage .theresianumTechnik = "A/ThNa" ∧
    anlage .oberstufenRg = "B" ∧ anlage .oberstufenRgMusik = "B/m1" ∧ anlage .oberstufenRgMusikStudierende = "B/m2" ∧
    anlage .oberstufenRgSport = "B/sp" ∧ anlage .aufbau = "C" ∧ anlage .berufstaetige = "D" := by decide

end AustrianLawLean.Lehrplaene.AHS
