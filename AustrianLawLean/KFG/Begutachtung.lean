/-!
# Wiederkehrende Begutachtung („Pickerl“, § 57a KFG)

Fassung: RIS.
* KFG 1967 § 57a Abs 3, geltende Fassung am 4. Dezember 2026 (`NOR40279590`, gültig bis
  18. Mai 2027), und die bereits kundgemachte Fassung ab 19. Mai 2027 (`NOR40279608`, BGBl. I
  Nr. 79/2026; Inkrafttreten nach § 135 Abs 51 Z 2 KFG, `NOR40279606`).
* Übergangsbestimmung KFG § 132 Abs 37 in der Fassung ab 19. Mai 2027 (`NOR40279611`; geltende
  Fassung des § 132: `NOR40279604`).

**§ 57a Abs 3 KFG, Fassung bis 18. Mai 2027** (Auszug): „Die wiederkehrende Begutachtung ist jeweils
zum Jahrestag der ersten Zulassung, auch wenn diese im Ausland erfolgte, oder zum Jahrestag des von
der Behörde festgelegten Zeitpunktes vorzunehmen: 1. bei Kraftfahrzeugen, ausgenommen solche nach Z 3
und historische Kraftfahrzeuge gemäß Z 4, jährlich, 2. bei Anhängern, ausgenommen solche nach Z 3,
Z 5 und historische Fahrzeuge gemäß Z 4, jährlich, 3. bei a) Kraftfahrzeugen aa) der Klasse L und
bb) der Klasse M1, ausgenommen Taxis, Rettungs- und Krankentransportfahrzeuge, […] drei Jahre nach
der ersten Zulassung, zwei Jahre nach der ersten Begutachtung und ein Jahr nach der zweiten und nach
jeder weiteren Begutachtung, 4. bei historischen Fahrzeugen alle zwei Jahre, 5. bei
landwirtschaftlichen Anhängern, mit denen eine Geschwindigkeit von 25 km/h aber nicht 40 km/h
überschritten werden darf, drei Jahre nach der ersten Zulassung, zwei Jahre nach der ersten
Begutachtung und danach alle zwei Jahre. […] Die Begutachtung kann – ohne Wirkung für den Zeitpunkt
der nächsten Begutachtung – bei den in Z 1 und Z 2 genannten Fahrzeugen auch in einem Zeitraum von
drei Monaten vor dem vorgesehenen Begutachtungsmonat und bei den in Z 3 bis Z 5 genannten Fahrzeugen
auch in der Zeit vom Beginn des dem vorgesehenen Zeitpunkt vorausgehenden Kalendermonates bis zum
Ablauf des vierten darauffolgenden Kalendermonates vorgenommen werden.“

**§ 57a Abs 3 KFG, Fassung ab 19. Mai 2027** (Änderungen): Z 3 „vier Jahre nach der ersten
Zulassung, jeweils zwei Jahre nach der ersten, zweiten und dritten Begutachtung und ein Jahr nach der
vierten und nach jeder weiteren Begutachtung“; Fenster: „Die Begutachtung kann – ohne Wirkung für den
Zeitpunkt der nächsten Begutachtung – auch in einem Zeitraum von vier Monaten vor dem vorgesehenen
Begutachtungsmonat vorgenommen werden.“

**§ 132 Abs 37 Z 1 KFG** (Auszug): „Die Begutachtungsfristen gemäß § 57a Abs. 3 Z 3 in der Fassung
des Bundesgesetzes BGBl. I Nr. 79/2026 gelten auch für bereits vor dem 19. Mai 2027 zugelassene
Fahrzeuge.“ Der Zulassungsbesitzer kann eine Austauschplakette verlangen, ohne dass eine Begutachtung
durchgeführt werden muss. „Für Fahrzeuge, die bislang noch keine erste Begutachtung absolviert
haben, erfolgt die erste Begutachtung vier Jahre nach der erstmaligen Zulassung […]. Wurden bereits
eine oder mehrere Begutachtungen durchgeführt, so erfolgt die nächste und jede weitere Begutachtung
zwei Jahre nach der letzten Begutachtung, wobei spätestens im zehnten Jahr nach der Erstzulassung und
danach, jährlich eine Begutachtung zu erfolgen hat.“ Z 2: „Bis zur Anbringung der Austauschplakette
gilt die auf der Lochmarkierung der bisherigen Begutachtungsplakette ersichtliche
Begutachtungsfrist.“ Z 3: Für Stichtage von Februar bis Juli gelten 2027 die bisherigen Fristen
weiter; für Stichtage von August bis Oktober gilt 2027 „zusätzlich eine Fristverlängerung bis
inklusive November 2027“. Z 4: „Eine Austauschplakette darf nicht ausgestellt werden, wenn das
letzte in der Begutachtungsplakettendatenbank gespeicherte Gutachten gemäß § 57a oder § 56 einen
schweren Mangel oder einen Mangel mit Gefahr im Verzug ausweist.“ Z 5: Für die Austauschplakette
ohne Begutachtung dürfen die Stellen neben dem Plakettenpreis „einen Kostenersatz von maximal 10 Euro
einheben“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine; das Modell setzt nur den Wortlaut um.

## Befunde

* **Weniger Pickerl für Pkw ab Mai 2027 (`pkw_in_zehn_jahren`):** In den ersten zehn Jahren nach der
  Erstzulassung sind es nach der Fassung bis Mai 2027 sieben Begutachtungen (Jahr 3, 5, 6, 7, 8, 9,
  10), nach der neuen Fassung vier (Jahr 4, 6, 8, 10). Ab dem zehnten Jahr ist es in beiden
  Fassungen jährlich (`ab_jahr_zehn_jaehrlich`).
* **Die Nachfrist entfällt (`nachfrist_entfaellt`):** Bisher darf ein Pkw bis zum Ablauf des vierten
  Monats nach dem Begutachtungsmonat begutachtet werden; ab 19. Mai 2027 nicht mehr nachher, dafür
  bis zu vier Monate vorher. Für Lkw und andere Fahrzeuge nach Z 1 gab es die Nachfrist nie
  (`z1_hatte_nie_nachfrist`).
* **Übergang (`austauschplakette`):** Ein Pkw, der zuletzt im Jahr 6 nach der Erstzulassung
  begutachtet wurde, muss mit Austauschplakette erst im Jahr 8 wieder (alt: Jahr 7); einer, der noch
  nie begutachtet wurde, erst im Jahr 4; ab dem zehnten Jahr jährlich.

**Annahmen:** (1) Der ganze Begutachtungsmonat (Monat 0) ist zulässig. (2) Jede Begutachtung findet zum
vorgesehenen Zeitpunkt statt; das Fenster ändert den Zeitpunkt der nächsten nicht (Wortlaut „ohne
Wirkung für den Zeitpunkt der nächsten Begutachtung“).

## Nicht modelliert

* Die genaue Abgrenzung der Fahrzeugkategorien (Klasse L, M1, Taxis, Zugmaschinen, Anhänger nach
  Gewicht und Geschwindigkeit): Die Kategorie ist ein Parameter.
* Der von der Behörde festgelegte andere Stichtag, Einzelprüfung (§ 31 Abs 3) und besondere
  Überprüfung (§ 56) als Begutachtung, die Sonderregeln des § 132 Abs 37 Z 3 für das Jahr 2027
  (zitiert, nicht gerechnet), Plakette, Gutachten und Mängel (§ 57a Abs 4 bis 7), die Folgen einer
  versäumten Begutachtung (Strafen, Zulassung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KFG.Begutachtung

/-- Fassung des § 57a Abs 3 KFG. -/
inductive Fassung where
  /-- `NOR40279590`, bis 18. Mai 2027. -/
  | bis18Mai2027
  /-- `NOR40279608`, ab 19. Mai 2027 (BGBl. I Nr. 79/2026). -/
  | ab19Mai2027
  deriving DecidableEq, Repr

/-- Fahrzeugkategorie nach § 57a Abs 3 Z 1 bis 5 KFG. -/
inductive Kategorie where
  /-- Z 1: Kraftfahrzeuge, die nicht unter Z 3 oder Z 4 fallen (etwa Lkw, Busse, Taxis). -/
  | z1Kraftfahrzeug
  /-- Z 2: Anhänger, die nicht unter Z 3, 4 oder 5 fallen. -/
  | z2Anhaenger
  /-- Z 3: Klasse L, Klasse M1 (ohne Taxis, Rettungs- und Krankentransportfahrzeuge) und weitere,
      also vor allem Pkw und Motorräder. -/
  | z3PkwMotorrad
  /-- Z 4: historische Fahrzeuge. -/
  | z4Historisch
  /-- Z 5: landwirtschaftliche Anhänger über 25, aber nicht über 40 km/h. -/
  | z5LandwirtschaftlicherAnhaenger
  deriving DecidableEq, Repr

/-- Abstand in Jahren bis zur nächsten Begutachtung, nachdem bereits `bisher` Begutachtungen
    stattgefunden haben (`bisher = 0`: Abstand ab der ersten Zulassung). -/
def abstand (f : Fassung) (k : Kategorie) (bisher : Nat) : Nat :=
  match k with
  | .z1Kraftfahrzeug | .z2Anhaenger => 1
  | .z4Historisch => 2
  | .z5LandwirtschaftlicherAnhaenger => if bisher = 0 then 3 else 2
  | .z3PkwMotorrad =>
    match f with
    | .bis18Mai2027 => if bisher = 0 then 3 else if bisher = 1 then 2 else 1
    | .ab19Mai2027 => if bisher = 0 then 4 else if bisher ≤ 3 then 2 else 1

/-- Jahr nach der ersten Zulassung, in dem die `n`-te Begutachtung fällig ist (`n ≥ 1`). -/
def faelligImJahr (f : Fassung) (k : Kategorie) : Nat → Nat
  | 0 => 0
  | n + 1 => faelligImJahr f k n + abstand f k n

/-- Jahre, in denen innerhalb der ersten `jahre` Jahre eine Begutachtung fällig ist. -/
def begutachtungsjahre (f : Fassung) (k : Kategorie) (jahre : Nat) : List Nat :=
  ((List.range (jahre + 1)).map (fun n => faelligImJahr f k (n + 1))).filter (· ≤ jahre)

/-- Befund: Pkw in den ersten zehn Jahren: sieben Begutachtungen nach der Fassung bis Mai 2027,
    vier nach der Fassung ab Mai 2027. -/
theorem pkw_in_zehn_jahren :
    begutachtungsjahre .bis18Mai2027 .z3PkwMotorrad 10 = [3, 5, 6, 7, 8, 9, 10] ∧
    begutachtungsjahre .ab19Mai2027 .z3PkwMotorrad 10 = [4, 6, 8, 10] := by
  decide

/-- Befund: Ab der vierten (bisher: zweiten) Begutachtung ist der Abstand für Pkw in beiden
    Fassungen ein Jahr; die fünfte Begutachtung nach neuer Fassung fällt ins Jahr 11. -/
theorem ab_jahr_zehn_jaehrlich (n : Nat) (h : 4 ≤ n) :
    abstand .bis18Mai2027 .z3PkwMotorrad n = 1 ∧ abstand .ab19Mai2027 .z3PkwMotorrad n = 1 := by
  have h1 : n ≠ 0 := by omega
  have h2 : n ≠ 1 := by omega
  have h3 : ¬ n ≤ 3 := by omega
  simp [abstand, h1, h2, h3]

/-- Zulässiges Fenster in Kalendermonaten relativ zum Begutachtungsmonat (0): (frühestens,
    spätestens). -/
def fenster (f : Fassung) (k : Kategorie) : Int × Int :=
  match f, k with
  | .bis18Mai2027, .z1Kraftfahrzeug => (-3, 0)
  | .bis18Mai2027, .z2Anhaenger => (-3, 0)
  | .bis18Mai2027, _ => (-1, 4)
  | .ab19Mai2027, _ => (-4, 0)

/-- Wird die Begutachtung `monate` Monate nach dem Begutachtungsmonat (negativ: vorher) noch
    fristgerecht vorgenommen? -/
def fristgerecht (f : Fassung) (k : Kategorie) (monate : Int) : Bool :=
  (fenster f k).1 ≤ monate && monate ≤ (fenster f k).2

/-- Befund: Für Pkw entfällt mit 19. Mai 2027 die Nachfrist von vier Monaten; dafür darf man vier
    statt einem Monat früher. -/
theorem nachfrist_entfaellt :
    fristgerecht .bis18Mai2027 .z3PkwMotorrad 4 = true ∧
    fristgerecht .ab19Mai2027 .z3PkwMotorrad 1 = false ∧
    fristgerecht .bis18Mai2027 .z3PkwMotorrad (-2) = false ∧
    fristgerecht .ab19Mai2027 .z3PkwMotorrad (-4) = true := by
  decide

/-- Befund: Für Fahrzeuge nach Z 1 (etwa Lkw und Taxis) gab es nie eine Nachfrist. -/
theorem z1_hatte_nie_nachfrist (f : Fassung) (m : Int) (h : 0 < m) :
    fristgerecht f .z1Kraftfahrzeug m = false := by
  have hm : ¬ m ≤ 0 := by omega
  cases f <;> simp [fristgerecht, fenster, hm]

/-- § 132 Abs 37 Z 1 KFG: Jahr der nächsten Begutachtung eines vor dem 19. Mai 2027 zugelassenen
    Pkw mit Austauschplakette, wenn die letzte Begutachtung im Jahr `letzte` nach der
    Erstzulassung war (`none`: noch keine). -/
def naechsteMitAustauschplakette : Option Nat → Nat
  | none => 4
  | some j => if j < 10 then min (j + 2) 10 else j + 1

/-- Befund: Übergang mit Austauschplakette. -/
theorem austauschplakette :
    naechsteMitAustauschplakette none = 4 ∧
    naechsteMitAustauschplakette (some 6) = 8 ∧
    faelligImJahr .bis18Mai2027 .z3PkwMotorrad 4 = 7 ∧
    naechsteMitAustauschplakette (some 9) = 10 ∧
    naechsteMitAustauschplakette (some 10) = 11 := by
  decide

end AustrianLawLean.KFG.Begutachtung
