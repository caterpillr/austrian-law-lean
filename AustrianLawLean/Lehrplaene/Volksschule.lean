import AustrianLawLean.Lehrplaene.Schema

/-!
# Lehrplan der Volksschule: Geltung, Anlaufen, Zusatzbestimmungen (Art. 1 §§ 1, 3 bis 5, Art. 2)

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (CC BY 4.0). Lehrplan der Volksschule (Verordnung, Gesetzesnummer `10009275`):
Art. 1 § 1 (`NOR40250490`), Art. 1 § 3 (`NOR40265823`), Art. 1 § 4 (`NOR40265825`), Art. 1 § 5 (`NOR40271468`), Art. 2 (`NOR40226167`).

Zitate:
* **Art. 1 § 1:** „Für die Volksschule wird der in Anlage A enthaltene Lehrplan (mit Ausnahme der darin im Siebenten Teil wiedergegebenen
  Lehrpläne für den Religionsunterricht) erlassen.“
* **Art. 1 § 5 Abs 28 Z 1:** „§ 1, § 4 Abs. 1 lit. a und e sowie die Anlage A treten hinsichtlich der Vorschulstufe sowie der 1. Schulstufe
  mit 1. September 2023, hinsichtlich der 2. Schulstufe mit 1. September 2024, hinsichtlich der 3. Schulstufe mit 1. September 2025 und
  hinsichtlich der 4. Schulstufe mit 1. September 2026 in Kraft“
* **Art. 1 § 5 Abs 32 Z 1:** „gleichzeitig treten § 3, ausgenommen dessen Abs. 1 Z 6, § 4 Abs. 1 lit. c und d sowie die Anlagen C1 bis C 5
  außer Kraft“
* **Art. 1 § 4 Abs 4:** „Das Schulforum der Volksschule hat unter Bedachtnahme auf die örtlichen Gegebenheiten für die Grundschule die
  Wochenstunden im Bereich der Stundentafel der Vorschulstufe festzulegen“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026: VwGH, VfGH und Justiz zu `SchOG §6` (Verordnungsermächtigung der Lehrpläne); die zwei Rechtssätze des VwGH
betreffen Unterrichtsgegenstände und Vergleichbarkeit von Lehrplänen, keine der hier modellierten Bestimmungen. Zu dieser Verordnung selbst
ist nicht abgefragt.

## Spannungen

Keine bekannt.

## Befunde

* Die neue Anlage A läuft seit dem Schuljahr 2026/27 in allen vier Schulstufen und in der Vorschulstufe (`volksschule_2026_alle`); im
  Schuljahr 2025/26 gilt für die 4. Schulstufe noch die bisherige Fassung (`vierte_stufe_2025`).

## Annahmen

* Das Schuljahr beginnt am 1. September; „Schuljahr 2026/27“ ist das Beginnjahr 2026.
* Die Vorschulstufe ist die Stufe 0.

## Nicht modelliert

* Die Anlagen (Lehrstoff, Stundentafel), die Religionslehrpläne und spätere Änderungen einzelner Teile der Anlage A.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3 bis 5 Art. 1 Lehrplan der Volksschule | `volksschule_2026_alle`, `vierte_stufe_2025`, `sonderstunden_grenzen`

namespace AustrianLawLean.Lehrplaene.Volksschule

open AustrianLawLean.Lehrplaene

/-- Die neue Anlage A (Fassung BGBl. II Nr. 1/2023): Vorschulstufe und 1. Schulstufe ab 2023, dann je Schulstufe ein Jahr später.
    Art. 1 § 1 erlässt den Lehrplan der Volksschule (Anlage A); Art. 1 § 5 Abs 28 Z 1 regelt das Anlaufen.
    @key 10009275/art1p1
    @key 10009275/art1p5/abs28/z1 -/
def anlageA : Anlaufen := fun s => if s ≤ 4 then some (2022 + max s 1) else none

/-- Die Änderungen der Anlage A (Titel, § 4 Abs 1 und 4, Sechster und Neunter Teil) laufen je Stufenpaar 1/5, 2/6, 3/7, 4/8 und dann 9
    (§ 5 Abs 32 Z 1); gleichzeitig treten dabei die alten Sonderschullehrpläne (Anlagen C1 bis C5) außer Kraft. Von den Stufen 1 bis 9.
    @key 10009275/art1p5/abs32/z1 -/
def teile6und9 : Anlaufen := fun s =>
  if 1 ≤ s ∧ s ≤ 8 then some (2025 + (s - 1) % 4) else if s = 9 then some 2029 else none

/-- § 3 Abs 2: Zusätzliche Wochenstunden für therapeutische und funktionelle Übungen der Sonderschule für körperbehinderte Kinder
    (Vorschulstufe 2, 1. bis 4. Stufe 4, 5. bis 7. Stufe 3, 8. Stufe 2). Gilt nur, soweit § 3 noch gilt (siehe `teile6und9`).
    @key 10009275/art1p3/abs2 -/
def stundenKoerperbehindert (stufe : Nat) : Option Nat :=
  if stufe = 0 then some 2 else if stufe ≤ 4 then some 4 else if stufe ≤ 7 then some 3 else if stufe = 8 then some 2 else none

/-- § 3 Abs 3: Sonderschule für sprachgestörte Kinder: zwei Wochenstunden je Schulstufe.
    @key 10009275/art1p3/abs3 -/
def stundenSprachgestoert : Nat := 2

/-- § 3 Abs 4: Sonderschule für schwerhörige Kinder: Vorschulstufe 2, 1. bis 4. Stufe 3, 5. bis 8. Stufe 2 Wochenstunden.
    @key 10009275/art1p3/abs4 -/
def stundenSchwerhoerig (stufe : Nat) : Option Nat :=
  if stufe = 0 then some 2 else if stufe ≤ 4 then some 3 else if stufe ≤ 8 then some 2 else none

/-- § 3 Abs 7: In der Heilstättenschule darf die Gesamtwochenstundenzahl des zugrunde liegenden Lehrplans nicht überschritten werden.
    @key 10009275/art1p3/abs7 -/
def heilstaettenStundenZulaessig (bestimmt lehrplan : Nat) : Bool := bestimmt ≤ lehrplan

/-- § 3 Abs 8 und 9: Sprachheilkurse und Kurse zur Überprüfung des sonderpädagogischen Förderbedarfs: zwei Wochenstunden je Kurs; der
    zweite Kurs endet spätestens mit der Entscheidung über die Sonderschulaufnahme und dauert höchstens drei Monate. `monate` ist
    seine Dauer, `bisEntscheidung` die Zeit vom Antrag bis zur Entscheidung in Monaten.
    @key 10009275/art1p3/abs8
    @key 10009275/art1p3/abs9 -/
def foerderbedarfKursZulaessig (stunden monate bisEntscheidung : Nat) : Bool :=
  stunden == 2 && decide (monate ≤ 3) && decide (monate ≤ bisEntscheidung)

/-- § 3 Abs 1 und 5: Welcher Sonderschullehrplan der Anlagen C1 bis C5 galt; für sehgestörte Kinder der Lehrplan der Volksschule, der
    Mittelschule oder einer Sonderschule anderer Art.
    @key 10009275/art1p3/abs1
    @key 10009275/art1p3/abs5 -/
inductive Sonderschulart where
  | allgemein | gehoerlos | blind | erhoehterFoerderbedarf | sondererziehung | koerperbehindert | sprachgestoert | schwerhoerig
  | sehgestoert
  deriving DecidableEq, Repr

/-- Die Anlage C zur Sonderschulart; `none`: keine eigene Anlage, es gilt der Lehrplan einer anderen Schule. -/
def anlageC : Sonderschulart → Option Nat
  | .allgemein => some 1
  | .gehoerlos => some 2
  | .blind => some 3
  | .erhoehterFoerderbedarf => some 4
  | .sondererziehung => some 5
  | _ => none

/-- § 4 Abs 1 lit f: Bei geringer Schülerzahl und begleitenden Maßnahmen kann die Gesamtwochenstundenzahl um höchstens zwei Stunden
    verringert werden, aber nur im schulautonomen Rahmen der Stundentafel (hier nicht geprüft); ob die Zahl „gering“ ist und die
    Qualität gesichert, ist eine Eingabe. Nach § 4 Abs 1 erlässt die
    Bildungsdirektion zusätzliche Lehrplanbestimmungen (lit a bis f).
    @key 10009275/art1p4/abs1 -/
def stundenKuerzungZulaessig (klasseKleinUndBegleitet : Bool) (stunden : Nat) : Bool :=
  klasseKleinUndBegleitet && stunden ≤ 2

/-- § 4 Abs 2: Die Bildungsdirektion für Burgenland kann in der Grundschule Kroatisch, Ungarisch und Romanes als unverbindliche Übung
    mit bis zu drei Wochenstunden vorsehen.
    @key 10009275/art1p4/abs2 -/
def burgenlandSpracheZulaessig (stunden : Nat) : Bool := stunden ≤ 3

/-- Wer legt die Zusatzbestimmungen fest (§ 4 Abs 1, 3 und 4)? Vorschulstufen-Wochenstunden: das Schulforum; Praxisvolksschulen einer
    Pädagogischen Hochschule: die Bundesministerin oder der Bundesminister; sonst die Bildungsdirektion.
    @key 10009275/art1p4/abs3
    @key 10009275/art1p4/abs4 -/
inductive Zustaendig where
  | schulforum | bildungsdirektion | bundesminister
  deriving DecidableEq, Repr

/-- `vorschulStunden`: geht es um die Wochenstunden der Stundentafel der Vorschulstufe? `praxisVs`: Praxisvolksschule einer
    Pädagogischen Hochschule? -/
def zustaendig (vorschulStunden praxisVs : Bool) : Zustaendig :=
  if vorschulStunden then .schulforum else if praxisVs then .bundesminister else .bildungsdirektion

/-- @nicht-modelliert 10009275/art2: Bekanntmachung der von den Kirchen erlassenen Religionslehrpläne; keine eigene Regel für die Schule.
    @nicht-modelliert 10009275/art1p5/abs1-27, 10009275/art1p5/abs29-31, 10009275/art1p5/abs33: Inkrafttretens- und Außerkrafttretensdaten
    früherer Novellen und einzelner Teile der Anlagen (Lehrstoff); für das laufende Anlaufen zählen Abs 28 und 32 (oben).
    @nicht-modelliert 10009275/art1p5/abs28/satz1: Einleitungssatz des Absatzes.
    @nicht-modelliert 10009275/art1p5/abs32/satz1: Einleitungssatz des Absatzes.
    @nicht-modelliert 10009275/art1p5/abs32/z2: Anlage C6 (Berufsvorbereitungsjahr), außer Kraft mit Ablauf des 31. August 2025.
    @nicht-modelliert 10009275/art1p5/abs28/z2: Anlage A Erster Teil Z 4 für die 5. und höheren Stufen der Volksschul-Oberstufe. -/
theorem volksschule_2026_alle : ∀ s < 5, fassung anlageA s 2026 = .neu := by decide

/-- Im Schuljahr 2025/26 gilt für die 4. Schulstufe noch die bisherige Fassung, die Stufen 1 bis 3 sind schon neu. -/
theorem vierte_stufe_2025 :
    fassung anlageA 4 2025 = .bisher ∧ fassung anlageA 3 2025 = .neu ∧ fassung anlageA 1 2022 = .bisher ∧
    fassung anlageA 5 2026 = .nichtErfasst := by decide

/-- Die 3. Sonderschul-Stufe: 2027 ist § 3 für sie außer Kraft, 2026 noch nicht. -/
theorem sonderschule_alt_stufe3 : fassung teile6und9 3 2026 = .bisher ∧ fassung teile6und9 3 2027 = .neu ∧
    fassung teile6und9 9 2028 = .bisher ∧ fassung teile6und9 9 2029 = .neu ∧ fassung teile6und9 5 2025 = .neu ∧
    fassung teile6und9 0 2030 = .nichtErfasst := by decide

/-- Grenzen der beiden Staffeln und der Zusatzstunden. -/
example : fassung anlageA 0 2022 = .bisher ∧ fassung anlageA 0 2023 = .neu ∧ fassung anlageA 1 2023 = .neu ∧
    fassung anlageA 2 2023 = .bisher ∧ fassung teile6und9 1 2025 = .neu ∧ fassung teile6und9 8 2027 = .bisher ∧
    fassung teile6und9 8 2028 = .neu ∧ stundenKoerperbehindert 7 = some 3 ∧ stundenSchwerhoerig 8 = some 2 := by decide

/-- Zusatzstunden an den Grenzen. -/
theorem sonderstunden_grenzen :
    stundenKoerperbehindert 0 = some 2 ∧ stundenKoerperbehindert 4 = some 4 ∧ stundenKoerperbehindert 5 = some 3 ∧
    stundenKoerperbehindert 8 = some 2 ∧ stundenKoerperbehindert 9 = none ∧ stundenSchwerhoerig 0 = some 2 ∧
    stundenSchwerhoerig 4 = some 3 ∧ stundenSchwerhoerig 5 = some 2 ∧ stundenSchwerhoerig 9 = none ∧ stundenSprachgestoert = 2 ∧
    heilstaettenStundenZulaessig 20 20 = true ∧ heilstaettenStundenZulaessig 21 20 = false ∧
    foerderbedarfKursZulaessig 2 3 3 = true ∧ foerderbedarfKursZulaessig 2 4 5 = false ∧ foerderbedarfKursZulaessig 3 1 5 = false ∧
    foerderbedarfKursZulaessig 2 2 1 = false ∧
    stundenKuerzungZulaessig true 2 = true ∧ stundenKuerzungZulaessig true 3 = false ∧ stundenKuerzungZulaessig false 1 = false ∧
    burgenlandSpracheZulaessig 3 = true ∧ burgenlandSpracheZulaessig 4 = false := by decide

/-- Zuständigkeit und Sonderschul-Anlagen. -/
theorem volksschule_zustaendig_faelle :
    zustaendig true true = .schulforum ∧ zustaendig false true = .bundesminister ∧ zustaendig false false = .bildungsdirektion ∧
    anlageC .allgemein = some 1 ∧ anlageC .gehoerlos = some 2 ∧ anlageC .blind = some 3 ∧
    anlageC .erhoehterFoerderbedarf = some 4 ∧ anlageC .sondererziehung = some 5 ∧ anlageC .sehgestoert = none := by decide

end AustrianLawLean.Lehrplaene.Volksschule
