import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Pflichtschulcluster

/-!
# Oö. Pflichtschulorganisationsgesetz 1992: Deutschförderung, Berufsschulen, Schulcluster (§§ 3b, 3c, 25, 27b)

Keine Rechtsauskunft. Siehe README.

Fassung: § 3b (`LOO40026886`), § 3c (`LOO40019118`), § 25 (`LOO40019160`), § 27b (`LOO40019176`), Gesetzesnummer `10000353`.
Zu den Tagen siehe „Geltungsbeginn“.

§ 3b Abs 2 und 3 richtet Deutschförderklassen und -kurse „jedenfalls ab einer Schülerzahl von acht Schülerinnen und Schülern“ ein;
§ 3c gilt für Berufsschulen (nur Kurse, höchstens vier Wochenstunden). § 25 regelt die Organisationsformen der Berufsschulen,
§ 27b die Pflichtschulcluster.

## Lesarten (nicht im Wortlaut entschieden)

* **Unter acht.** Bei zu geringer Zahl sind die Kinder integrativ zu unterrichten, beim Klassenfall sechs Wochenstunden parallel
  (Abs 2 letzter Satz). ‚Zu geringe Schülerzahl‘ liest das Modell als weniger als acht.
* **Schulautonomie (Abs 4).** Bei einem Sprachförderkonzept kann abgewichen werden; dann sagt das Modell `abweichungMoeglich`.

## Geltungsbeginn

§ 3b seit 26. Juni 2026, § 3c seit 1. September 2018, § 25 seit 1. Jänner 2019, § 27b seit 1. September 2018 (Daten des RIS). Die
Vorfassungen sind nicht gelesen. Die Einführungsregel für das Schuljahr 2018/2019 (Art. XI Abs 4 der Novelle LGBl.Nr. 64/2018)
liegt vor diesen Daten. Bis 31. Dezember 2018 trat in § 25 Abs 3 und § 27b die Landesregierung bzw. der Landesschulrat an die
Stelle der Bildungsdirektion (Art. XI Abs 3); die gerechneten Zahlen ändert das nicht.

## Rechtsprechung

Unter den gelesenen Rechtssätzen zum Gesetz (Stand 30. Dezember 2026) keiner zu §§ 3b, 3c, 25, 27b.

## Befunde

* **Ab acht Kindern derselben Feststellung wird eingerichtet**, außer ein Sprachförderkonzept weicht ab
  (`ab_acht_eingerichtet`, ausgewiesen: folgt unmittelbar aus der Definition).

## Nicht modelliert

* § 3c außer der Höchstzahl der Wochenstunden (Kurse auch für ordentliche Schülerinnen und Schüler, § 3b Abs 1 und 3 sinngemäß).
* Schulcluster mit Bundesschulen (§ 27c, Schulorganisationsgesetz); Praxisschulen und die Schulen nach Art. V Z 1 der
  5. Schulorganisationsgesetz-Novelle sind vom Cluster nach § 27b ausgenommen, Praxisschulen vom ganzen Gesetz (§ 1 Abs 2).

* § 3a (siehe `Tagesbetreuung.lean`), § 3d (Sommerschule: nur Termin der Verordnung), die Zuweisung von Lehrpersonal in § 3b
  Abs 4, § 25 Abs 1 und 4, die Errichtung und Leitung der Cluster (§ 27b Abs 1, 5, 6).
-/

-- Modultabelle: §§ 3b, 3c, 25, 27b Oö. POG 1992: Deutschförderung, Berufsschulen, Pflichtschulcluster | `foerderung`

namespace AustrianLawLean.OOePflichtschulorgG.Organisation

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassung `LOO40026886` des § 3b. -/
def foerderungGiltAb : Datum := ⟨2026, 6, 26⟩

/-- Fassung `LOO40019160` des § 25. -/
def berufsschuleGiltAb : Datum := ⟨2019, 1, 1⟩

/-- Fassung `LOO40019176` des § 27b. -/
def clusterGiltAb : Datum := ⟨2018, 9, 1⟩

/-- Das Ergebnis der Feststellung der Kenntnisse der Unterrichtssprache bei außerordentlichen Schülerinnen und Schülern. -/
inductive Feststellung where
  | klasse
  | kurs
deriving DecidableEq, Repr

/-- Was § 3b für eine Gruppe verlangt. -/
inductive Foerderung where
  | deutschfoerderklasse
  | deutschfoerderkurs
  /-- Integrativ; `stundenParallel` sind die Wochenstunden parallel zum Unterricht, `none`, wo der Text keine nennt. -/
  | integrativ (stundenParallel : Option Nat)
  | abweichungMoeglich
deriving DecidableEq, Repr

/-- § 3b Abs 2 bis 4 (allgemeinbildende Pflichtschulen). `kinder` sind die Kinder derselben Feststellung (acht je Maßnahme).
    `konzeptAngewiesen`: Ein Sprachförderkonzept liegt vor und wird auf Anweisung der Schulleitung in Absprache mit den
    Lehrpersonen umgesetzt (Abs 4). -/
def foerderung (stichtag : Datum) (f : Feststellung) (kinder : Nat) (konzeptAngewiesen : Bool) : Option Foerderung :=
  if Datum.lt stichtag foerderungGiltAb then none
  else some <|
    if konzeptAngewiesen then .abweichungMoeglich
    else if 8 ≤ kinder then
      match f with
      | .klasse => .deutschfoerderklasse
      | .kurs => .deutschfoerderkurs
    else
      match f with
      | .klasse => .integrativ (some 6)
      | .kurs => .integrativ none

/-- § 3c Z 2: Ist das Wochenstundenausmaß eines Kurses an einer Berufsschule zulässig? -/
def berufsschulkursAusmassEingehalten (stunden : Nat) : Bool := decide (stunden ≤ 4)

/-- § 3b Abs 3: Dauert ein Kurs zulässig lange (Unterrichtsjahre)? -/
def kursDauerZulaessig (unterrichtsjahre : Nat) : Bool := decide (1 ≤ unterrichtsjahre ∧ unterrichtsjahre ≤ 2)

/-- § 25 Abs 2 Z 1: Reichen die Schultage je Woche bei ganzjähriger Führung? -/
def ganzjaehrigErfuellt (volleTage halbeTage : Nat) : Bool := decide (1 ≤ volleTage ∨ 2 ≤ halbeTage)

/-- § 25 Abs 2 Z 2: Reicht die Lehrgangsdauer in Wochen? Wird die Zeit eines halben Lehrjahrs auf frühere Schulstufen
    aufgeteilt, sagt der Text keine Mindestdauer für diese halbe Stufe (`none`). -/
def lehrgangWochenErfuellt (halbesJahr aufgeteilt : Bool) (wochen : Nat) : Option Bool :=
  if halbesJahr then
    if aufgeteilt then none else some (decide (4 ≤ wochen))
  else some (decide (8 ≤ wochen))

/-- § 25 Abs 3: Bleibt eine Unterbrechung innerhalb der Grenze (höchstens ein Zehntel weniger Stunden)? -/
def stundenGrenzeEingehalten (stichtag : Datum) (lehrplan gehalten : Nat) : Option Bool :=
  if Datum.lt stichtag berufsschuleGiltAb then none
  else some (decide (9 * lehrplan ≤ 10 * gehalten))

/-- § 27b Abs 2: Größe des Pflichtschulclusters. -/
def clusterGroesse (stichtag : Datum) (v : Pflichtschulcluster.Vorhaben) : Option Wertung :=
  if Datum.lt stichtag clusterGiltAb then none else Pflichtschulcluster.groesseErfuellt v

/-- § 27b Abs 3: jedenfalls anzustreben. -/
def clusterAnzustreben (stichtag : Datum) (l : Pflichtschulcluster.Lage) : Option Wertung :=
  if Datum.lt stichtag clusterGiltAb then none else some (Pflichtschulcluster.anzustreben l)

/-- Ab acht Kindern derselben Feststellung wird ohne Abweichung die Klasse oder der Kurs eingerichtet. Ausgewiesen: folgt
    unmittelbar aus der Definition. -/
theorem ab_acht_eingerichtet (f : Feststellung) (n : Nat) (h : 8 ≤ n) (s : Datum)
    (hs : Datum.lt s foerderungGiltAb = false) :
    foerderung s f n false = some (match f with | .klasse => .deutschfoerderklasse | .kurs => .deutschfoerderkurs) := by
  unfold foerderung
  simp only [hs, Bool.false_eq_true, ite_false, ite_eq_left h]

example : foerderung ⟨2027, 1, 1⟩ .klasse 8 false = some .deutschfoerderklasse :=
  ab_acht_eingerichtet .klasse 8 (by decide) _ (by decide)
example : foerderung ⟨2027, 1, 1⟩ .klasse 8 false = some .deutschfoerderklasse ∧
    foerderung ⟨2027, 1, 1⟩ .klasse 7 false = some (.integrativ (some 6)) ∧
    foerderung ⟨2027, 1, 1⟩ .kurs 8 false = some .deutschfoerderkurs ∧
    foerderung ⟨2027, 1, 1⟩ .kurs 7 false = some (.integrativ none) ∧
    foerderung ⟨2027, 1, 1⟩ .kurs 3 true = some .abweichungMoeglich ∧
    foerderung ⟨2026, 6, 25⟩ .kurs 8 false = none := by decide
example : berufsschulkursAusmassEingehalten 4 = true ∧ berufsschulkursAusmassEingehalten 5 = false ∧
    kursDauerZulaessig 2 = true ∧ kursDauerZulaessig 3 = false ∧ kursDauerZulaessig 0 = false := by decide
example : ganzjaehrigErfuellt 1 0 = true ∧ ganzjaehrigErfuellt 0 2 = true ∧ ganzjaehrigErfuellt 0 1 = false := by decide
example : lehrgangWochenErfuellt false false 8 = some true ∧ lehrgangWochenErfuellt false false 7 = some false ∧
    lehrgangWochenErfuellt true false 4 = some true ∧ lehrgangWochenErfuellt true false 3 = some false ∧
    lehrgangWochenErfuellt true true 2 = none := by decide
example : stundenGrenzeEingehalten ⟨2027, 1, 1⟩ 360 324 = some true ∧
    stundenGrenzeEingehalten ⟨2027, 1, 1⟩ 360 323 = some false ∧
    stundenGrenzeEingehalten ⟨2018, 12, 31⟩ 360 360 = none := by decide
example : clusterGroesse ⟨2027, 1, 1⟩ ⟨4, 600, .offen, .offen⟩ = some .ja ∧
    clusterGroesse ⟨2018, 8, 31⟩ ⟨4, 600, .offen, .offen⟩ = none ∧
    clusterAnzustreben ⟨2027, 1, 1⟩ ⟨4000, 60, .ja, false, .offen, .offen, .offen⟩ = some .ja ∧
    clusterAnzustreben ⟨2018, 8, 31⟩ ⟨4000, 60, .ja, false, .offen, .offen, .offen⟩ = none := by decide

end AustrianLawLean.OOePflichtschulorgG.Organisation
