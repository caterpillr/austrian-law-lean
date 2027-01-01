import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflichtschulcluster: die gemeinsame Regel von Oberösterreich und der Steiermark

Keine Rechtsauskunft. Siehe README.

§ 27b Oö. Pflichtschulorganisationsgesetz 1992 (Abs 2 bis 4) und § 10a Steiermärkisches Pflichtschulerhaltungsgesetz 2004
(Abs 2 bis 4) nennen dieselben Zahlen und Voraussetzungen. Beide gehen auf die gemeinsame Quelle § 5a
Pflichtschulerhaltungs-Grundsatzgesetz (`NOR40196865`) zurück. Dieses Modul rechnet die Regel einmal; die Fassungen und der
Stichtag stehen in den Landesmodulen.

## Lesarten (nicht im Wortlaut entschieden)

* **‚Nicht weiter als fünf Straßenkilometer‘** ist der größte Straßenabstand zweier beteiligter Schulen, in Metern.
* **‚Von 200 bis 2.500‘** schließt beide Zahlen ein.
* **Abs 4 ‚kann … vorgesehen werden, wenn‘** nennt notwendige Voraussetzungen. Das Modell sagt nur, ob sie erfüllt sind, nicht,
  dass der Cluster zu errichten ist.

## Rechtsprechung

Unter den gelesenen Rechtssätzen zu beiden Gesetzen (Stand 30. Dezember 2026) keiner zu § 27b oder § 10a.

## Befunde

* **Acht Schulen sind das Höchste, auch bei kleinen Schulen** (`neun_schulen_nie`, ausgewiesen: folgt unmittelbar aus der Definition).
* **Unter 200 Schülerinnen und Schülern geht es nur, wenn die geografische Lage keinen größeren Cluster zulässt und Ausstattung
  und Personaleinsatz gewährleistet sind** (`pflichtschulcluster_unter200`).

## Nicht modelliert

* Praxisschulen, der Schulclusterverbund und der Campus, die Einbeziehung von Sonderschulen ‚nach Möglichkeit‘, die
  Bestellung der Leitung und des Organisationsplans (jeweils Abs 5 ff) und die Errichtung durch die Bildungsdirektion.
-/

-- Modultabelle: Pflichtschulcluster: § 27b Oö. POG 1992 und § 10a StPEG 2004, Größe, anzustrebende und sonstige Cluster | `pflichtschulcluster_ab200`, `pflichtschulcluster_unter200`

namespace AustrianLawLean.Grundlagen.Pflichtschulcluster

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein geplanter Schulcluster. `lageZwingt` und `gewaehrleistet` sind die Wertungen der Ausnahme unter 200
    Schülerinnen und Schülern. -/
structure Vorhaben where
  schulen : Nat
  schueler : Nat
  lageZwingt : Wertung := .offen
  gewaehrleistet : Wertung := .offen

/-- Abs 2: Sind Schulzahl und Schülerzahl mit den Grenzen vereinbar? `none`, wenn es keinen Verbund gibt (weniger als zwei
    Schulen). -/
def groesseErfuellt (v : Vorhaben) : Option Wertung :=
  if v.schulen < 2 then none
  else some <|
    if 8 < v.schulen ∨ 2500 < v.schueler then .nein
    else if 200 ≤ v.schueler then .ja
    else v.lageZwingt.und v.gewaehrleistet

/-- Abs 2 letzter Satz: Ist die Zustimmung der Zentralausschüsse nötig? -/
def zentralausschussZustimmungNoetig (schulen schueler : Nat) : Bool :=
  decide (schueler < 200 ∨ 1300 < schueler ∨ 3 < schulen)

/-- Die Merkmale des Abs 3 und 4. `berufsbildend` heißt, dass berufsbildende Pflichtschulen in Betracht kommen. -/
structure Lage where
  abstandMeter : Nat
  kleinsteSchule : Nat
  rueckgang : Wertung := .offen
  berufsbildend : Bool
  konferenzenStimmenZu : Wertung := .offen
  erhalterStimmenZu : Wertung := .offen
  organisationsplanZweckmaessig : Wertung := .offen

/-- Abs 3: Ist die Bildung jedenfalls anzustreben? -/
def anzustreben (l : Lage) : Wertung :=
  if 5000 < l.abstandMeter ∨ 100 ≤ l.kleinsteSchule then .nein
  else l.rueckgang.und
    (if l.berufsbildend then l.konferenzenStimmenZu.und l.erhalterStimmenZu else .ja)

/-- Abs 4: Sind die Voraussetzungen für einen Cluster ohne Abs 3 erfüllt? -/
def abs4Erfuellt (l : Lage) : Wertung :=
  (l.konferenzenStimmenZu.und l.erhalterStimmenZu).und l.organisationsplanZweckmaessig

/-- Mehr als acht Schulen sind nie vereinbar. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem neun_schulen_nie (v : Vorhaben) (h : 8 < v.schulen) : groesseErfuellt v = some .nein := by
  unfold groesseErfuellt
  rw [ite_eq_right (by omega), ite_eq_left (Or.inl h)]

/-- Ab 200 bis 2.500 Schülerinnen und Schülern hängt die Größe nicht von den Wertungen ab. -/
theorem pflichtschulcluster_ab200 (v : Vorhaben) (h2 : 2 ≤ v.schulen) (h8 : v.schulen ≤ 8) (hu : 200 ≤ v.schueler)
    (ho : v.schueler ≤ 2500) : groesseErfuellt v = some .ja := by
  unfold groesseErfuellt
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left hu]

/-- Unter 200 Schülerinnen und Schülern passt die Größe genau dann, wenn beide Voraussetzungen der Ausnahme feststehen. -/
theorem pflichtschulcluster_unter200 (v : Vorhaben) (h2 : 2 ≤ v.schulen) (h8 : v.schulen ≤ 8) (hu : v.schueler < 200) :
    groesseErfuellt v = some .ja ↔ v.lageZwingt = .ja ∧ v.gewaehrleistet = .ja := by
  unfold groesseErfuellt
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
  cases v.lageZwingt <;> cases v.gewaehrleistet <;> decide

example : groesseErfuellt ⟨2, 199, .ja, .ja⟩ = some .ja :=
  (pflichtschulcluster_unter200 _ (by decide) (by decide) (by decide)).2 ⟨rfl, rfl⟩
example : groesseErfuellt ⟨9, 900, .ja, .ja⟩ = some .nein := neun_schulen_nie _ (by decide)
example : groesseErfuellt ⟨3, 200, .nein, .nein⟩ = some .ja :=
  pflichtschulcluster_ab200 _ (by decide) (by decide) (by decide) (by decide)
example : groesseErfuellt ⟨2, 199, .nein, .ja⟩ = some .nein ∧ groesseErfuellt ⟨2, 199, .ja, .ja⟩ = some .ja ∧
    groesseErfuellt ⟨2, 199, .offen, .ja⟩ = some .offen ∧ groesseErfuellt ⟨2, 2501, .ja, .ja⟩ = some .nein ∧
    groesseErfuellt ⟨8, 2500, .ja, .ja⟩ = some .ja ∧ groesseErfuellt ⟨1, 500, .ja, .ja⟩ = none := by decide
example : zentralausschussZustimmungNoetig 3 200 = false ∧ zentralausschussZustimmungNoetig 3 199 = true ∧
    zentralausschussZustimmungNoetig 3 1300 = false ∧ zentralausschussZustimmungNoetig 3 1301 = true ∧
    zentralausschussZustimmungNoetig 4 500 = true := by decide
example : anzustreben ⟨5000, 99, .ja, false, .nein, .nein, .nein⟩ = .ja ∧
    anzustreben ⟨5001, 99, .ja, false, .ja, .ja, .ja⟩ = .nein ∧
    anzustreben ⟨5000, 100, .ja, false, .ja, .ja, .ja⟩ = .nein ∧
    anzustreben ⟨800, 60, .nein, false, .ja, .ja, .ja⟩ = .nein ∧
    anzustreben ⟨800, 60, .offen, false, .ja, .ja, .ja⟩ = .offen ∧
    anzustreben ⟨800, 60, .ja, true, .ja, .nein, .ja⟩ = .nein ∧
    anzustreben ⟨800, 60, .ja, true, .ja, .ja, .nein⟩ = .ja := by decide
example : abs4Erfuellt ⟨9000, 400, .nein, false, .ja, .ja, .ja⟩ = .ja ∧
    abs4Erfuellt ⟨9000, 400, .nein, false, .ja, .nein, .ja⟩ = .nein ∧
    abs4Erfuellt ⟨9000, 400, .nein, false, .nein, .ja, .ja⟩ = .nein ∧
    abs4Erfuellt ⟨9000, 400, .nein, false, .ja, .ja, .offen⟩ = .offen := by decide

end AustrianLawLean.Grundlagen.Pflichtschulcluster
