import AustrianLawLean.Grundlagen.Wertung

/-!
# Mitfahren: wie viele, wo und ab welchem Alter (§ 106 Abs 1, 10 bis 13, § 107 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 106 (`NOR40251915`), § 107 (`NOR40172216`).

* **Wie viele:** nicht mehr, als im Zulassungsschein steht, und im Auto nie mehr als acht Personen neben dem Lenker. Kinder zählen voll.
* **Motorrad:** mitfahren erst ab 12 Jahren und nur, wenn die Füße die Rasten erreichen. Am Moped geht es früher, unter 8 Jahren nur im Kindersitz.
* **Traktor:** Kinder ab 5 Jahren dürfen auf dem Beifahrersitz mitfahren, bis 12 aber nur in einer geschlossenen Kabine.
* **Ladefläche:** nur in wenigen Fällen, höchstens mit 40 km/h und nur, wenn man sich sicher festhalten kann. Kleine Kinder können das nach der Rechtsprechung nicht.
* **Schülertransport:** Für Lenker außerhalb des Personenbeförderungsgewerbes gilt eine Grenze von 0,1 Promille.
* **Seit wann:** § 106 gilt in dieser Fassung seit 21. April 2023, § 107 seit 10. Juli 2015. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §106` 17 Treffer, OGH 11, VfGH 2, alle gelesen. VwGH `§107` keine.

* **VwGH 90/02/0048, 26. 9. 1990** (`ECLI:AT:VWGH:1990:1990020048.X01`) und 88/02/0208 (19. 4. 1989): Kinder von fünf bis sieben Jahren sind auf der Ladefläche nicht sicher, »auch wenn eine Anhaltemöglichkeit vorhanden ist«.
* **VwGH 1917/72, 5. 4. 1973** (`ECLI:AT:VWGH:1973:1972001917.X01`): Auf dem Kotflügel eines Traktors mitzufahren ist verboten, auch wenn nichts passiert.
* **VwGH 85/18/0199, 12. 4. 1985** (`ECLI:AT:VWGH:1985:1985180199.X01`): Stehen, wo es keine Stehplätze gibt, ist im Bus auch dann verboten, wenn die Zahl der Personen stimmt.
* **OGH 2 Ob 101/73, 13. 9. 1973** (RS0065851): Ist ein Motorrad nur für den Lenker genehmigt, darf niemand mitfahren.

## Zweifel

* **Kinder von 8 bis 11 Jahren auf der Ladefläche:** Die Rechtsprechung nennt nur Kinder bis sieben. Ob sich ein älteres Kind sicher festhalten kann, ist Eingabe des Modells.
* **Beiwagen:** Mit einem Motorrad darf neben dem Lenker nur eine weitere Person mitfahren (Abs 12 Satz 1). Ob das auch für ein Motorrad mit Beiwagen gilt, das für mehr Personen genehmigt ist, sagt das Gesetz nicht. Ergebnis `offen`.
* **Schülertransport und Taxi:** Für Lenker im Personenbeförderungsgewerbe gilt § 106 Abs 10 nicht. Welche Grenze für sie gilt, ist hier nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10011384/p106/abs10a: offenes Oberdeck in Doppelstockbussen.
* @nicht-modelliert 10011384/p106/abs13/satz2: Verordnung über die Beförderung mit Anhängern.
* @nicht-modelliert 10011384/p106/abs13/satz3: Inhalt dieser Verordnung.
* @nicht-modelliert 10011384/p106/abs14: Ausnahmen für Touristenzüge.
* @nicht-modelliert 10011384/p106/abs15: Heeresfahrzeuge.
* @nicht-modelliert 10011384/p107/abs4: Heeresfahrzeuge im Einsatz.
* Kindersitze im Auto: `KFG.Kindersitz`. Tempolimits der StVO bei Einsatzfahrten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 106 Abs 1, 10 bis 13, § 107 KFG: Zahl der Mitfahrer, Kinder am Motorrad, Moped und Traktor, Ladefläche, Schülertransport, Einsatzfahrzeuge | `mitfahrer_hoechstens_acht`, `motorrad_mitfahren_ab_zwoelf`, `schuelertransport_promille`

namespace AustrianLawLean.KFG.Mitfahren

open Grundlagen.Wertung (Wertung)

/-- § 106 Abs 1 Satz 4 und 5, § 107 Abs 3: Dürfen so viele mitfahren? Gezählt wird ohne den Lenker. `genehmigt`: Zahl der genehmigten Plätze ohne Lenker. `einsatz`: Polizei, Feuerwehr oder Rettung auf dem Weg zum dringenden Einsatz oder zurück.
    * @key 10011384/p106/abs1/satz4
    * @key 10011384/p106/abs1/satz5
    * @key 10011384/p107/abs3 -/
def anzahlErlaubt (bus einsatz : Bool) (genehmigt mitfahrer : Nat) : Bool := einsatz || (decide (mitfahrer ≤ genehmigt) && (bus || decide (mitfahrer ≤ 8)))

/-- § 106 Abs 1 Satz 6: Wie viele Drittel einer Person ein Fahrgast im Linienbus zählt. Drei Kinder unter 14 zählen wie zwei Personen, Kinder unter 6 gar nicht. -/
def drittel (alter : Nat) : Nat := if alter < 6 then 0 else if alter < 14 then 2 else 3

/-- § 106 Abs 1 Satz 6: Haben alle Fahrgäste mit diesen Altern im Linienbus Platz?
    * @key 10011384/p106/abs1/satz6 -/
def linienbusReicht (plaetze : Nat) (alter : List Nat) : Bool := decide ((alter.map drittel).sum ≤ 3 * plaetze)

/-- § 106 Abs 1 Satz 1 bis 3: Darf jemand so mitfahren? `vorgesehenerPlatz`: Sitz- oder Stehplatz, der dafür da ist. `sicher`: Seine Sicherheit ist gewährleistet. `stoert`: Er behindert den Lenker oder gefährdet andere. `liegtImBus`: Er liegt in einem Bus. `liegenEingetragen`: Liegeplätze stehen im Genehmigungsdokument und im Zulassungsschein.
    * @key 10011384/p106/abs1/satz1
    * @key 10011384/p106/abs1/satz2
    * @key 10011384/p106/abs1/satz3 -/
def platzErlaubt (vorgesehenerPlatz liegtImBus liegenEingetragen : Bool) (sicher stoert : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (vorgesehenerPlatz && (!liegtImBus || liegenEingetragen))) (Wertung.und sicher (Wertung.nicht stoert))

/-- Wo jemand auf einer Ladefläche oder Ladung mitfährt (Abs 11 Z 1 bis 3). -/
inductive Ladeflaeche where
  /-- Fahrzeug mit dieser Bauartgeschwindigkeit in km/h, oder ein Anhänger daran. -/
  | fahrzeugMitBauart (kmh : Nat)
  /-- Fläche, die eigens zum Stehen vorgesehen ist. -/
  | standflaeche
  | strassendienst
  deriving DecidableEq, Repr

/-- § 106 Abs 11 Satz 1: Darf man auf der Ladefläche mitfahren? `kmh`: gefahrene Geschwindigkeit. `festhalten`: Man kann sich sicher festhalten. `ragtHinaus`: Man ragt über die zulässigen Maße des Fahrzeugs hinaus. `ladungFest`: Die Ladung ist befestigt und gefährdet niemanden. Bis zum Alter von sieben Jahren verneint die Rechtsprechung die Sicherheit.
    * @key 10011384/p106/abs11/satz1
    * @key 10011384/p106/abs11/z1
    * @key 10011384/p106/abs11/z2
    * @key 10011384/p106/abs11/z3
    * @key 10011384/p106/abs11/s1/satz1 -/
def ladeflaecheErlaubt (l : Ladeflaeche) (kmh alter : Nat) (festhalten : Wertung) (ragtHinaus ladungFest : Bool) : Wertung :=
  let art := match l with
    | .fahrzeugMitBauart b => decide (b ≤ 40)
    | _ => true
  Wertung.und (Wertung.ofBool (art && decide (kmh ≤ 40) && decide (7 < alter) && !ragtHinaus && ladungFest)) festhalten

/-- § 106 Abs 11 Satz 2: Darf ein Kind auf dem Beifahrersitz eines Traktors mitfahren?
    * @key 10011384/p106/abs11/s1/satz2 -/
def traktorsitzErlaubt (alter : Nat) (geschlosseneKabine : Bool) : Bool := decide (12 ≤ alter) || (decide (5 ≤ alter) && geschlosseneKabine)

/-- Zweirad, Dreirad oder Quad, auf dem jemand mitfährt. -/
inductive Zweirad where
  /-- Motorrad, offenes Dreirad oder Quad. `rasten`: Der Mitfahrer erreicht die Fußrasten. -/
  | motorrad (rasten : Bool)
  /-- Im Beiwagen. `gesichert`: in einem passenden Kindersitz oder mit Gurt. `geschuetzt`: Rand bis zur Brust und Überrollbügel, oder geschlossene Kabine. -/
  | beiwagen (gesichert geschuetzt : Bool)
  /-- Moped. `kindersitz`: Es hat einen Kindersitz in passender Größe. -/
  | moped (kindersitz : Bool)
  deriving DecidableEq, Repr

/-- § 106 Abs 12 Satz 2 bis 4: Darf jemand in diesem Alter mitfahren? Die Genehmigung für einen Mitfahrer ist vorausgesetzt.
    * @key 10011384/p106/abs12/satz2
    * @key 10011384/p106/abs12/satz3
    * @key 10011384/p106/abs12/satz4 -/
def zweiradMitfahren (z : Zweirad) (alter : Nat) : Bool :=
  match z with
  | .motorrad rasten => decide (12 ≤ alter) && rasten
  | .beiwagen gesichert geschuetzt => decide (12 ≤ alter) || (gesichert && geschuetzt)
  | .moped kindersitz => decide (8 ≤ alter) || kindersitz

/-- § 106 Abs 12 Satz 1: Dürfen so viele auf Motorrad oder Moped neben dem Lenker mitfahren? `genehmigt`: Zahl der genehmigten Plätze ohne Lenker. `beiwagen`: Es ist ein Motorrad mit Beiwagen (siehe Zweifel).
    * @key 10011384/p106/abs12/satz1 -/
def zweiradAnzahlErlaubt (beiwagen : Bool) (genehmigt mitfahrer : Nat) : Wertung :=
  if genehmigt < mitfahrer then .nein else if mitfahrer ≤ 1 then .ja else if beiwagen then .offen else .nein

/-- § 106 Abs 13 Satz 1 und 4: Dürfen Personen in einem Anhänger mitfahren? `busanhaenger`: Omnibusanhänger. `verordnungErfuellt`: Die Bedingungen der Verordnung sind erfüllt.
    * @key 10011384/p106/abs13/satz1
    * @key 10011384/p106/abs13/satz4 -/
def anhaengerMitPersonen (busanhaenger verordnungErfuellt zugelassen : Bool) (kmh : Nat) : Bool := (busanhaenger || verordnungErfuellt) && (zugelassen || decide (kmh ≤ 10))

/-- Wen man wohin bringt. -/
inductive Fahrt where
  /-- Schulpflichtige zur Schule, zu Schulveranstaltungen oder zum Hort, auch zurück. -/
  | schule
  /-- Schulpflichtige aus einem Heim, die ihre Schulpflicht nicht erfüllen, von und zu dessen Veranstaltungen. -/
  | heim
  /-- Kinder zum Kindergarten oder zu dessen Veranstaltungen. -/
  | kindergarten
  | anderes
  deriving DecidableEq, Repr

/-- § 106 Abs 10 Satz 2: Ist das ein Schülertransport? `reinPrivat`: etwa wenn Eltern das eigene Kind bringen.
    * @key 10011384/p106/abs10/satz2
    * @key 10011384/p106/abs10/z1
    * @key 10011384/p106/abs10/z2
    * @key 10011384/p106/abs10/z3 -/
def schuelertransport (reinPrivat : Bool) (f : Fahrt) : Bool := !reinPrivat && f != .anderes

/-- § 106 Abs 10 Satz 1: Braucht der Omnibus hinten zwei gelbrote Warnleuchten?
    * @key 10011384/p106/abs10/satz1 -/
def warnleuchtenNoetig (bus reinPrivat : Bool) (f : Fahrt) : Bool := bus && schuelertransport reinPrivat f

/-- Gemessener Alkohol. -/
inductive Alkohol where
  /-- Im Blut, in Hundertstel Promille. -/
  | blut (hundertstel : Nat)
  /-- In der Atemluft, in Hundertstel Milligramm je Liter. -/
  | atem (hundertstel : Nat)
  deriving DecidableEq, Repr

/-- § 106 Abs 10 letzter Satz: Hat der Lenker eines Schülertransports zu viel getrunken? `none`: Diese Grenze gilt für die Fahrt nicht. `gewerbe`: Die Fahrt fällt unter das Gelegenheitsverkehrsgesetz.
    * @key 10011384/p106/abs10/s1 -/
def zuVielAlkohol (reinPrivat gewerbe : Bool) (f : Fahrt) (a : Alkohol) : Option Bool :=
  if gewerbe || !schuelertransport reinPrivat f then none else some <| match a with
    | .blut h => decide (10 < h)
    | .atem h => decide (5 < h)

/-- § 107 Abs 1 und 2: Gelten die Höchstgeschwindigkeiten des § 98 KFG für dieses Einsatzfahrzeug nicht? `blaulicht`: Es ist eingeschaltet. `zumEinsatz`: Fahrt zu einem dringenden Einsatz. `uebungNoetig`: Übungsfahrt, deren Zweck es verlangt und bei der für Sicherheit gesorgt ist.
    * @key 10011384/p107/abs1
    * @key 10011384/p107/abs2 -/
def tempoKfgBefreit (blaulicht zumEinsatz uebungNoetig : Bool) : Bool := blaulicht && (zumEinsatz || uebungNoetig)

/-! ### Sätze -/

/-- **Höchstens acht:** Auch wenn alle Mitfahrer Kinder sind. Im Bus zählt nur die Genehmigung. -/
theorem mitfahrer_hoechstens_acht :
    anzahlErlaubt false false 4 4 = true ∧ anzahlErlaubt false false 4 5 = false ∧ anzahlErlaubt false false 9 8 = true ∧ anzahlErlaubt false false 9 9 = false ∧ anzahlErlaubt true false 50 50 = true ∧ anzahlErlaubt true false 50 51 = false ∧ anzahlErlaubt false true 4 6 = true := by decide

/-- **Linienbus:** Drei Kinder zählen wie zwei Erwachsene, unter 6 zählt niemand. -/
theorem linienbus_kinder_zaehlen :
    linienbusReicht 2 [6, 10, 13] = true ∧ linienbusReicht 2 [6, 10, 14] = false ∧ linienbusReicht 1 [40, 5, 3] = true ∧ linienbusReicht 1 [40, 6] = false := by decide

/-- **Platz:** Ohne vorgesehenen Platz geht es nicht. Im Bus darf nur liegen, wer einen eingetragenen Liegeplatz hat. -/
theorem mitfahren_platz :
    platzErlaubt true false false .ja .nein = .ja ∧ platzErlaubt false false false .ja .nein = .nein ∧ platzErlaubt true true false .ja .nein = .nein ∧ platzErlaubt true true true .ja .nein = .ja ∧ platzErlaubt true false false .nein .nein = .nein ∧ platzErlaubt true false false .ja .ja = .nein := by decide

/-- **Ladefläche:** Fahrzeug höchstens für 40 km/h gebaut, höchstens 40 km/h gefahren, sicherer Halt, und nicht mit kleinen Kindern. -/
theorem ladeflaeche_grenzen :
    ladeflaecheErlaubt (.fahrzeugMitBauart 40) 40 30 .ja false true = .ja ∧ ladeflaecheErlaubt (.fahrzeugMitBauart 41) 20 30 .ja false true = .nein ∧ ladeflaecheErlaubt .standflaeche 41 30 .ja false true = .nein ∧ ladeflaecheErlaubt .standflaeche 40 30 .ja false true = .ja ∧ ladeflaecheErlaubt .strassendienst 30 30 .ja false true = .ja ∧
    ladeflaecheErlaubt (.fahrzeugMitBauart 25) 10 7 .ja false true = .nein ∧ ladeflaecheErlaubt (.fahrzeugMitBauart 25) 10 8 .offen false true = .offen ∧ ladeflaecheErlaubt (.fahrzeugMitBauart 25) 10 30 .nein false true = .nein ∧ ladeflaecheErlaubt (.fahrzeugMitBauart 25) 10 30 .ja true true = .nein ∧ ladeflaecheErlaubt (.fahrzeugMitBauart 25) 10 30 .ja false false = .nein := by decide

/-- **Traktor:** ab 5 in der geschlossenen Kabine, ab 12 auch ohne. -/
theorem traktor_mitfahren :
    traktorsitzErlaubt 4 true = false ∧ traktorsitzErlaubt 5 true = true ∧ traktorsitzErlaubt 5 false = false ∧ traktorsitzErlaubt 11 false = false ∧ traktorsitzErlaubt 12 false = true := by decide

/-- **Motorrad ab 12,** wenn die Füße die Rasten erreichen. Im sicheren Beiwagen und am Moped auch jünger. -/
theorem motorrad_mitfahren_ab_zwoelf :
    zweiradMitfahren (.motorrad true) 11 = false ∧ zweiradMitfahren (.motorrad true) 12 = true ∧ zweiradMitfahren (.motorrad false) 12 = false ∧ zweiradMitfahren (.beiwagen true true) 6 = true ∧ zweiradMitfahren (.beiwagen true false) 11 = false ∧ zweiradMitfahren (.beiwagen false true) 11 = false ∧ zweiradMitfahren (.beiwagen false false) 12 = true ∧
    zweiradMitfahren (.moped false) 7 = false ∧ zweiradMitfahren (.moped true) 7 = true ∧ zweiradMitfahren (.moped false) 8 = true ∧ zweiradAnzahlErlaubt false 0 1 = .nein ∧ zweiradAnzahlErlaubt false 1 1 = .ja ∧ zweiradAnzahlErlaubt false 2 2 = .nein ∧ zweiradAnzahlErlaubt true 2 2 = .offen ∧ zweiradAnzahlErlaubt true 1 2 = .nein ∧ zweiradAnzahlErlaubt true 2 1 = .ja := by decide

/-- **Anhänger:** Mitfahren nur nach der Verordnung, ohne Zulassung höchstens mit 10 km/h. -/
theorem anhaenger_mitfahren :
    anhaengerMitPersonen false true false 10 = true ∧ anhaengerMitPersonen false true false 11 = false ∧ anhaengerMitPersonen false true true 25 = true ∧ anhaengerMitPersonen false false true 5 = false ∧ anhaengerMitPersonen true false true 50 = true := by decide

/-- **0,1 Promille:** Diese Grenze gilt für den Schulbus der Gemeinde, nicht für Eltern mit dem eigenen Kind. -/
theorem schuelertransport_promille :
    zuVielAlkohol false false .schule (.blut 10) = some false ∧ zuVielAlkohol false false .schule (.blut 11) = some true ∧ zuVielAlkohol false false .kindergarten (.atem 5) = some false ∧ zuVielAlkohol false false .kindergarten (.atem 6) = some true ∧ zuVielAlkohol true false .schule (.blut 11) = none ∧ zuVielAlkohol false true .schule (.blut 11) = none ∧
    schuelertransport false .heim = true ∧ schuelertransport false .anderes = false ∧ warnleuchtenNoetig true false .schule = true ∧ warnleuchtenNoetig false false .schule = false := by decide

/-- **Einsatzfahrzeug:** nur mit Blaulicht von den Tempogrenzen des KFG befreit. -/
theorem einsatzfahrt_blaulicht :
    tempoKfgBefreit true true false = true ∧ tempoKfgBefreit false true false = false ∧ tempoKfgBefreit true false false = false ∧ tempoKfgBefreit true false true = true := by decide

end AustrianLawLean.KFG.Mitfahren
