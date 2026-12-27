/-!
# Entziehungsdauer in den Sonderfällen des § 26 FSG

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 26 FSG: `NOR40277412`, § 7 FSG:
`NOR40236370`.

§ 26 FSG legt für bestimmte Alkohol- und Geschwindigkeitsdelikte die Dauer der Entziehung der
Lenkberechtigung selbst fest, teils als **fixe Dauer**, teils als **Mindestdauer**:

* § 26 Abs 1 Satz 1 FSG (Auszug): „[…] so ist, wenn es sich nicht um einen Lenker eines
  Kraftfahrzeuges der Klasse C oder D handelt und zuvor keine andere der in § 7 Abs. 3 Z 1 und 2
  genannten Übertretungen begangen wurde, die Lenkberechtigung für die Dauer von einem Monat zu
  entziehen.“
* § 26 Abs 2 Z 1 FSG: „erstmalig ein Delikt gemäß § 99 Abs. 1 StVO 1960 begangen, so ist die
  Lenkberechtigung auf die Dauer von mindestens sechs Monaten zu entziehen“
* § 26 Abs 3 FSG (Auszug): „[…] hat die Entziehungsdauer 1. ein Monat, 2. wenn die jeweils
  zulässige Höchstgeschwindigkeit im Ortsgebiet um mehr als 60 km/h oder außerhalb des Ortsgebiets
  um mehr als 70 km/h überschritten worden ist, mindestens drei Monate […] zu betragen.“

Welche Dauer im Einzelfall gilt, rechnen `StVO/Alkohol.lean` (§ 26 Abs 1, 2 und 5) und
`StVO/Geschwindigkeit.lean` (§ 26 Abs 2a, 3 und 4) aus. Diese Datei hält fest, wie aus der
gesetzlichen Dauer die ausgesprochene Dauer wird. Die Verlängerung um zwei Wochen je Vormerkung (§ 25 Abs 3 zweiter Satz, in § 26 sinngemäß) rechnet `FSG/EntziehungEnde27.verlaengerungWochen`; hier ist sie nicht eingerechnet.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2025/11/0054** (8. Juli 2026, `ECLI:AT:VWGH:2026:RA2025110054.L01`, Stammrechtssatz VwGH Ra 2023/11/0148 vom 16. Dezember 2025, Normen: `FSG 1997 §25 Abs3; §26 Abs1; §26 Abs2; §26 Abs2a; §26 Abs3; §7 Abs4`): »Die Behörde hat bei Vorliegen der in § 26 Abs. 1 bis 3 FSG
  umschriebenen Voraussetzungen - unter Entfall der gemäß § 7 Abs. 4 FSG sonst vorgesehenen Wertung
  - jedenfalls eine Entziehung der Lenkberechtigung für den jeweils vorgesehenen fixen Zeitraum oder
  Mindestzeitraum auszusprechen […]. Die in § 26 Abs. 1 und 2 FSG normierten Mindestentziehungszeiten stehen dem Ausspruch einer Entziehung für einen längeren Zeitraum dann nicht entgegen, wenn Umstände vorliegen, die auf Grund der Verwerflichkeit und Gefährlichkeit der strafbaren Handlung die Prognose der Verkehrsunzuverlässigkeit für einen über die Mindestentziehungszeit hinausreichenden Zeitraum rechtfertigen […]«; die Behörde »darf über eine
  solche Mindestentziehungszeit nur insoweit hinausgehen, als der Betreffende noch im maßgeblichen
  Entscheidungszeitpunkt für einen die Mindestentziehungsdauer überschreitenden Zeitraum
  verkehrsunzuverlässig ist« (`ausgesprocheneDauer`, `mindestdauer_nur_durch_prognose_verlaengert`).
* **VwGH Ra 2025/11/0097** (8. Juli 2026, `ECLI:AT:VWGH:2026:RA2025110097.L02`, Stammrechtssatz VwGH Ra 2023/11/0067 vom 28. August 2024): Bei Vorliegen der Voraussetzungen des § 26 Abs 1 bis 3 ist die Entziehung »jedenfalls - das heißt alleine aufgrund der Verwirklichung einer bestimmten
  Tatsache im Sinne des § 7 Abs. 3 FSG und damit unabhängig davon, ob der Revisionswerber bei
  Einleitung des Entziehungsverfahrens oder bei Erlassung der Entscheidung über die Entziehung als
  verkehrsunzuverlässig zu betrachten war -« für den fixen Zeitraum bzw. Mindestzeitraum
  auszusprechen (`gesetzliche_dauer_unabhaengig_von_prognose`).

**Abgrenzung (Wortlauttreue):** Der im RIS angezeigte Text des Rechtssatzes Ra 2025/11/0054 L01 spricht die
Verlängerung über die Mindestdauer in seinem zweiten Satz für die Mindestentziehungszeiten des
**§ 26 Abs 1 und 2** aus; der Hinweis auf den Stammrechtssatz vermerkt, dass der zweite Satz in
Ra 2025/11/0054 selbst mit »Die in § 26 Abs. 1 bis 3 FSG« beginnt, und der Entscheidungstext sagt in
Randzahl 17 »Die in § 26 Abs. 1 bis 3 FSG normierten Mindestentziehungszeiten stehen […] dem Ausspruch
einer Entziehung für einen längeren Zeitraum« nicht entgegen und wendet das in Randzahl 20 auf § 26 Abs 3
zweiter Satz (Wiederholung binnen vier Jahren) an (Praxisfall 11, `Praxisfaelle/EntziehungMindestdauer.lean`).
Für diese Mindestdauer ist die Verlängerung durch die Prognose also belegt (so geprüft beim Review von AP 111).
Dass dasselbe für die Mindestdauer nach § 26 Abs 2a und die übrigen Mindestdauern des Abs 3 gilt, ist im
Modell weiter eine **Analogie** (alle verweisen auf die allgemeine Regel des § 25 Abs 3 FSG, die in
`FSG/EntziehungEnde27` steht; dieses Modul rechnet sie nicht). Eine fixe Dauer („für die Dauer von einem Monat“, „ein Monat“) wird im Modell
weder verkürzt noch verlängert; das folgt aus dem Wortlaut „für die Dauer von“, nicht aus dem
Rechtssatz.

## Befunde

* Die ausgesprochene Dauer liegt **nie unter** der gesetzlichen Dauer des § 26
  (`nie_unter_gesetzlicher_dauer`), gleich welche Prognose die Behörde stellt.
* Bei einer **fixen** Dauer spielt die Prognose keine Rolle; bei einer **Mindestdauer** wird die
  Dauer genau dann länger, wenn die Prognose der Verkehrsunzuverlässigkeit über die Mindestdauer
  hinausreicht (`mindestdauer_nur_durch_prognose_verlaengert`).

## Nicht modelliert

* Die Prognose der Verkehrsunzuverlässigkeit (§ 7 Abs 4 FSG): Sie ist ein **Parameter** (`prognoseMonate`) und wird
  nicht berechnet.
* Die allgemeine Entziehung und die begleitenden Maßnahmen stehen in `FSG/Massnahmen24`, Dauer, Ende und
  Ausfolgung in `FSG/EntziehungEnde27`, die Lenkverbote in `FSG/EntziehungAusland30`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 FSG (fixe Dauer und Mindestdauer), VwGH Ra 2025/11/0054, Ra 2025/11/0097 | `nie_unter_gesetzlicher_dauer`, `gesetzliche_dauer_unabhaengig_von_prognose`, `mindestdauer_nur_durch_prognose_verlaengert`

namespace AustrianLawLean.FSG.Entziehung

/-- Gesetzliche Entziehungsdauer in Monaten nach § 26 FSG. -/
inductive EntziehungsDauer where
  /-- Fixe Dauer (§ 26 Abs 1 Satz 1: „für die Dauer von einem Monat“; Abs 3 Z 1: „ein Monat“). -/
  | fix (monate : Nat)
  /-- Mindestdauer („mindestens … Monate“, § 26 Abs 1 Z 1 und 2, Abs 2, Abs 2a, Abs 3). -/
  | mindestens (monate : Nat)
  /-- Der Fall ist in § 26 nicht geregelt; die Dauer richtet sich nach der allgemeinen Regel des
      § 25 FSG mit Wertung nach § 7 Abs 4 FSG (hier nicht gerechnet). Ein Alkoholdelikt, das wegen gerichtlicher
      Strafbarkeit keine Verwaltungsübertretung ist (§ 99 Abs 6 lit c StVO), gehört nach VwGH Ra 2019/11/0061
      nicht hierher: § 26 Abs 2 gilt auch dann (siehe `StGB/Verkehrsunfall.lean`,
      `entziehungNachGerichtsdelikt`). -/
  | nichtIn26Geregelt
  deriving DecidableEq, Repr

/-- Untergrenze der gesetzlichen Dauer, `none` außerhalb des § 26. -/
def EntziehungsDauer.untergrenze : EntziehungsDauer → Option Nat
  | .fix n => some n
  | .mindestens n => some n
  | .nichtIn26Geregelt => none

/-- Ausgesprochene Entziehungsdauer in Monaten (VwGH Ra 2025/11/0054 und Ra 2025/11/0097):
    * fixe Dauer: genau diese Dauer, unabhängig von der Prognose;
    * Mindestdauer: die Mindestdauer, verlängert nur so weit, wie die Behörde im
      Entscheidungszeitpunkt eine darüber hinausreichende Verkehrsunzuverlässigkeit prognostiziert
      (`prognoseMonate`, Parameter; für § 26 Abs 2a und Abs 3 außer dem zweiten Satz Analogie, siehe Dateikopf);
    * außerhalb des § 26: `none` (§ 25 FSG, hier nicht gerechnet). -/
def ausgesprocheneDauer (d : EntziehungsDauer) (prognoseMonate : Nat) : Option Nat :=
  match d with
  | .fix n => some n
  | .mindestens n => some (max n prognoseMonate)
  | .nichtIn26Geregelt => none

/-- Befund: Die ausgesprochene Dauer liegt nie unter der gesetzlichen Dauer des § 26 FSG. -/
theorem nie_unter_gesetzlicher_dauer (d : EntziehungsDauer) (p n u : Nat)
    (h : ausgesprocheneDauer d p = some n) (hu : d.untergrenze = some u) : u ≤ n := by
  cases d with
  | fix m =>
    simp only [ausgesprocheneDauer, Option.some.injEq] at h
    simp only [EntziehungsDauer.untergrenze, Option.some.injEq] at hu
    omega
  | mindestens m =>
    simp only [ausgesprocheneDauer, Option.some.injEq] at h
    simp only [EntziehungsDauer.untergrenze, Option.some.injEq] at hu
    omega
  | nichtIn26Geregelt => simp [ausgesprocheneDauer] at h

/-- Rechtsprechungssatz (VwGH Ra 2025/11/0097, `ECLI:AT:VWGH:2026:RA2025110097.L02`): Liegt ein
    Fall des § 26 vor, wird die Entziehung jedenfalls ausgesprochen, auch wenn die Behörde keine
    weitere Verkehrsunzuverlässigkeit prognostiziert (Prognose 0 Monate). -/
theorem gesetzliche_dauer_unabhaengig_von_prognose (d : EntziehungsDauer) (u : Nat)
    (hu : d.untergrenze = some u) : ausgesprocheneDauer d 0 = some u := by
  cases d with
  | fix m =>
    simp only [EntziehungsDauer.untergrenze, Option.some.injEq] at hu
    simp [ausgesprocheneDauer, hu]
  | mindestens m =>
    simp only [EntziehungsDauer.untergrenze, Option.some.injEq] at hu
    simp [ausgesprocheneDauer, hu]
  | nichtIn26Geregelt => simp [EntziehungsDauer.untergrenze] at hu

/-- Rechtsprechungssatz (VwGH Ra 2025/11/0054, `ECLI:AT:VWGH:2026:RA2025110054.L01`): Über eine
    Mindestdauer geht die ausgesprochene Dauer genau dann hinaus, wenn die prognostizierte
    Verkehrsunzuverlässigkeit über die Mindestdauer hinausreicht; eine fixe Dauer bleibt fix. -/
theorem mindestdauer_nur_durch_prognose_verlaengert (m p : Nat) :
    (ausgesprocheneDauer (.mindestens m) p = some m ↔ p ≤ m) ∧
    ausgesprocheneDauer (.fix m) p = some m := by
  constructor
  · simp only [ausgesprocheneDauer, Option.some.injEq]
    constructor
    · intro h; omega
    · intro h; omega
  · rfl

/-- Beispiel: Mindestdauer sechs Monate, die Behörde prognostiziert Verkehrsunzuverlässigkeit für
    neun Monate: Entziehung für neun Monate. Ohne weitergehende Prognose bleibt es bei sechs. -/
example : ausgesprocheneDauer (.mindestens 6) 9 = some 9 ∧
    ausgesprocheneDauer (.mindestens 6) 0 = some 6 ∧
    ausgesprocheneDauer (.fix 1) 9 = some 1 := by decide

end AustrianLawLean.FSG.Entziehung
