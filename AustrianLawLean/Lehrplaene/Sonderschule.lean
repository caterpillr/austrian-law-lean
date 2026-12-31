import AustrianLawLean.Lehrplaene.Schema

/-!
# Lehrpläne der Sonderschulen: Geltung, Zusatzbestimmungen, Inkrafttreten (§§ 1 bis 3)

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (CC BY 4.0). Lehrpläne der Sonderschulen (Verordnung, Gesetzesnummer `20012709`):
§ 1 (`NOR40265811`), § 2 (`NOR40265812`), § 3 (`NOR40265813`), Art. 4 (`NOR40265917`).

Zitate:
* **§ 1 Abs 3:** „Über die in der jeweiligen Stundentafel vorgesehene Gesamtstundenzahl hinaus werden zwei Wochenstunden je Schulstufe für
  sprachheilpädagogische Übungen festgesetzt.“
* **§ 3:** „Diese Verordnung samt Anlagen tritt hinsichtlich der 1. und 5. Schulstufe mit 1. September 2025, hinsichtlich der 2. und
  6. Schulstufe mit 1. September 2026, hinsichtlich der 3. und 7. Schulstufe mit 1. September 2027, hinsichtlich der 4. und 8. Schulstufe
  mit 1. September 2028 und hinsichtlich der 9. Schulstufe mit 1. September 2029 schulstufenweise aufsteigend in Kraft.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

Keine bekannt.

## Befunde

* Im Schuljahr 2026/27 laufen die neuen Lehrpläne nur in der 1., 2., 5. und 6. Schulstufe (`stufen_2026`); in den anderen Stufen gelten
  noch die Sonderschullehrpläne der Verordnung über die Volksschule.

## Annahmen

* Schuljahr mit Beginnjahr. Was bis zum Anlaufen gilt, ist § 3 und den Anlagen C1 bis C5 der Volksschul-Verordnung zu entnehmen
  (deren § 5 Abs 32 hebt sie in derselben Staffel auf).

## Nicht modelliert

* Die Anlagen (Lehrstoff, Stundentafel) und die Religionslehrpläne.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 Lehrpläne der Sonderschulen | `stufen_2026`, `zusatzstunden`

namespace AustrianLawLean.Lehrplaene.Sonderschule

open AustrianLawLean.Lehrplaene

/-- § 3: Je ein Jahr später für die Stufenpaare 1/5, 2/6, 3/7, 4/8, dann die 9. Stufe.
    @key 20012709/p3 -/
def neueLehrplaene : Anlaufen := fun s =>
  if 1 ≤ s ∧ s ≤ 8 then some (2025 + (s - 1) % 4) else if s = 9 then some 2029 else none

/-- Sonderschularten nach § 1 Abs 1 und ihre Anlage (Lehrplan oder Lehrplanzusatz).
    @key 20012709/p1/abs1 -/
inductive Art where
  | allgemeinPrimar | allgemeinSekundar | erhoehterFoerderbedarf | sehen | hoeren | sondererziehung | motorik
  deriving DecidableEq, Repr

/-- Anlage 1 bis 7. -/
def anlage : Art → Nat
  | .allgemeinPrimar => 1 | .allgemeinSekundar => 2 | .erhoehterFoerderbedarf => 3 | .sehen => 4 | .hoeren => 5
  | .sondererziehung => 6 | .motorik => 7

/-- § 1 Abs 2: Die Anlagen 4 bis 7 sind Zusätze zu einem anderen Lehrplan (Volksschule, Mittelschule, AHS-Unterstufe, Förderschwerpunkt
    Lernen, einjährige Fachschule für wirtschaftliche Berufe, Polytechnische Schule, Berufsvorbereitungsjahr).
    @key 20012709/p1/abs2 -/
def istZusatz (a : Art) : Bool := 4 ≤ anlage a

/-- § 1 Abs 3: Sprachgestörte Kinder: Lehrplan nach Alter und Entwicklung; dazu zwei Wochenstunden je Schulstufe.
    @key 20012709/p1/abs3 -/
def sprachstundenJeStufe : Nat := 2

/-- § 1 Abs 4: In der Heilstättenschule darf die Gesamtwochenstundenzahl des Lehrplans nicht überschritten werden.
    @key 20012709/p1/abs4 -/
def heilstaettenStundenZulaessig (bestimmt lehrplan : Nat) : Bool := bestimmt ≤ lehrplan

/-- § 1 Abs 5 und 6: Sprachheilkurse und Kurse zur Überprüfung des Förderbedarfs: zwei Wochenstunden je Kurs; der zweite endet
    spätestens mit der Entscheidung über die Sonderschulaufnahme und dauert höchstens drei Monate. `bisEntscheidung`: Zeit vom Antrag
    bis zur Entscheidung in Monaten (zählt nur beim zweiten Kurs).
    @key 20012709/p1/abs5
    @key 20012709/p1/abs6 -/
def kursZulaessig (stunden monate bisEntscheidung : Nat) (ueberpruefungskurs : Bool) : Bool :=
  stunden == 2 && (!ueberpruefungskurs || (decide (monate ≤ 3) && decide (monate ≤ bisEntscheidung)))

/-- § 2 Abs 2: Burgenland: Kroatisch, Ungarisch, Romanes als unverbindliche Übung mit bis zu drei Wochenstunden.
    @key 20012709/p2/abs2 -/
def burgenlandSpracheZulaessig (stunden : Nat) : Bool := stunden ≤ 3

/-- Wer legt Zusatzbestimmungen fest (§ 2)? -/
inductive Zustaendig where
  | schulforum | bildungsdirektion
  deriving DecidableEq, Repr

/-- § 2 Abs 3 und Abs 1: Die Wochenstunden der Vorschulstufen-Stundentafel legt das Schulforum fest; die übrigen Zusatzbestimmungen die
    Bildungsdirektion.
    @key 20012709/p2/abs1
    @key 20012709/p2/abs3 -/
def zustaendig (vorschulStunden : Bool) : Zustaendig := if vorschulStunden then .schulforum else .bildungsdirektion

/-- @nicht-modelliert 20012709/art4: Bekanntmachung der Religionslehrpläne; keine eigene Regel. -/
theorem stufen_2026 :
    fassung neueLehrplaene 1 2026 = .neu ∧ fassung neueLehrplaene 2 2026 = .neu ∧ fassung neueLehrplaene 3 2026 = .bisher ∧
    fassung neueLehrplaene 4 2026 = .bisher ∧ fassung neueLehrplaene 5 2026 = .neu ∧ fassung neueLehrplaene 6 2026 = .neu ∧
    fassung neueLehrplaene 7 2026 = .bisher ∧ fassung neueLehrplaene 8 2026 = .bisher ∧ fassung neueLehrplaene 9 2028 = .bisher ∧
    fassung neueLehrplaene 9 2029 = .neu ∧ fassung neueLehrplaene 10 2030 = .nichtErfasst := by decide

example : fassung neueLehrplaene 0 2030 = .nichtErfasst := by decide

/-- Stunden und Zusätze an den Grenzen. -/
theorem zusatzstunden :
    sprachstundenJeStufe = 2 ∧ heilstaettenStundenZulaessig 25 25 = true ∧ heilstaettenStundenZulaessig 26 25 = false ∧
    kursZulaessig 2 3 3 true = true ∧ kursZulaessig 2 4 5 true = false ∧ kursZulaessig 2 2 1 true = false ∧
    kursZulaessig 2 9 0 false = true ∧ kursZulaessig 3 1 5 false = false ∧
    burgenlandSpracheZulaessig 3 = true ∧ burgenlandSpracheZulaessig 4 = false ∧ zustaendig true = .schulforum ∧ zustaendig false = .bildungsdirektion := by decide

/-- Die sieben Anlagen; 4 bis 7 sind Zusätze. -/
theorem anlagen :
    anlage .allgemeinPrimar = 1 ∧ anlage .allgemeinSekundar = 2 ∧ anlage .erhoehterFoerderbedarf = 3 ∧ anlage .sehen = 4 ∧
    anlage .hoeren = 5 ∧ anlage .sondererziehung = 6 ∧ anlage .motorik = 7 ∧ istZusatz .allgemeinPrimar = false ∧
    istZusatz .erhoehterFoerderbedarf = false ∧ istZusatz .sehen = true ∧ istZusatz .motorik = true := by decide

end AustrianLawLean.Lehrplaene.Sonderschule
