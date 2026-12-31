import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Bautechnikgesetz 2013: Nebengebäude, Stellplätze, Gemeinschaftsanlagen (§§ 42 bis 46)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Fassung am 31. Dezember 2026 (Gesetzesnummer 20000726). § 42 (`LOO40013732`), § 43
(`LOO40013733`), § 44 (`LOO40013734`) seit 1. Juli 2013; § 46 (`LOO40022297`) seit 1. September 2021 (Vorfassung `LOO40013736`
nicht verwertet, vorher `none`).

Zitate (wörtlich):
* **§ 42 Satz 2:** „Soweit der Bebauungsplan nichts anderes festlegt, darf das Ausmaß der mit Nebengebäuden bebauten Fläche des
  Bauplatzes oder des zu bebauenden Grundstücks 10 % dessen Gesamtfläche nicht übersteigen“, „insgesamt höchstens 100 m² betragen“.
* **§ 43 Abs 2:** „innerhalb einer angemessenen, 300 m nicht überschreitenden Wegentfernung“.
* **§ 43 Abs 5:** „ein Stauraum zur Straßenfluchtlinie oder zur Grenze der öffentlichen Verkehrsfläche von mindestens 5 m vorzusehen“.
* **§ 43 Abs 7:** „Die Errichtung und Verwendung von Stellplätzen für Kraftfahrzeuge mit einem höchstzulässigen Gesamtgewicht von über
  7.500 kg in Wohngebieten (§ 22 Abs. 1 Oö. Raumordnungsgesetz 1994) ist unzulässig.“
* **§ 43 Abs 9:** „ist für je begonnene 30 Stellplätze mindestens ein barrierefrei ausgeführter Stellplatz vorzusehen“.
* **§ 44 Abs 2:** „innerhalb einer angemessenen, 100 m nicht überschreitenden Wegentfernung“.
* **§ 46 Abs 1:** „Bei jedem Neubau mit mehr als drei Wohnungen sind – vorbehaltlich des Abs. 2 – jedenfalls folgende
  Gemeinschaftsanlagen zu schaffen“.

## Annahmen und Lesarten

1. Flächen in m², Entfernungen und Stauraum in cm bzw. m (Feldname sagt es).
2. **§ 42.** Die 10 % gelten für jede Hauptbebauung, die 100 m² nur, wenn die Hauptbebauung Wohnzwecken dient. Garagen für
   Stellplätze nach § 43 zählen nach dem letzten Halbsatz nicht mit; die Eingabe ist die Nebengebäudefläche **ohne** diese Garagen
   (Lesart: der Halbsatz steht nach beiden Grenzen und nimmt die Garagen aus beiden aus).
3. **§ 43 Abs 2** gilt nur, „soweit“ die Stellplätze nicht am Grundstück errichtet werden können; das Modell prüft die ganze
   Pflicht als erfüllt nur, wenn beide Voraussetzungen (nicht möglich; höchstens 300 m und dauernd privatrechtlich gesichert)
   vorliegen. Die Zahl der nötigen Stellplätze nennt das Gesetz nicht („in ausreichender Anzahl“).
3a. **§ 46 Abs 1 Z 3.** Die Trockeneinrichtungen sind nur verlangt, wenn sich die Abstellräume nach § 3 Abs 3 letzter Satz Oö.
   Bautechnikverordnung 2013 (`LOO40026404`: ein Abstellraum „innerhalb oder außerhalb des Gebäudes“) nicht innerhalb der Wohnung befinden
   (Tatsache, Eingabe `abstellraumInDerWohnung`).
4. **§ 43 Abs 9.** Begonnene Dreißiger: 1 bis 30 Stellplätze verlangen einen, 31 zwei.

## Geltungsbereich

Vorausgesetzt ist, dass für das Vorhaben auch die Oö. Bauordnung 1994 gilt (§ 1 Abs 3).

## Geltungsbeginn

§§ 42 bis 44 seit 1. Juli 2013 (§ 88 Abs 1); § 46 in der gelesenen Fassung seit 1. September 2021. Sachverhalte davor beurteilt
die Funktionen mit Stichtag nicht (`none`); die übrigen setzen voraus, dass das Gesetz gilt. Für am 1. September 2021 anhängige individuelle Verfahren gilt nach dem Übergangsrecht der Novelle *LGBl. Nr. 56/2021* das bisherige Recht:
Dann ist als Stichtag ein Tag davor anzugeben.

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach ‚Bautechnikgesetz Einfriedung‘ (VwGH: 19 Treffer, die zehn jüngsten gelesen) und ‚Bautechnikgesetz‘ (LVwG
Oberösterreich: 5 Treffer, alle gelesen) gesucht. Die Normensuche zu §§ 42 und 43 ist **nicht** durchgeführt. Keine Entscheidung ist im
Modell verwertet.

## Befunde

* Auf einem Grundstück mit 800 m² erlauben die 10 % nur 80 m² Nebengebäude, obwohl die 100 m²-Grenze höher liegt; ab 1.000 m² bindet
  bei Wohnzwecken die 100 m²-Grenze (`ooebautg_nebengebaeude_grenzen`).
* Ab dem 31. Stellplatz braucht es einen zweiten barrierefreien (`barrierefrei_je_begonnene_dreissig`).

## Nicht modelliert

* § 42 Satz 1 (Hauptbebauung darf nicht gehindert werden); § 43 Abs 1, 3 (Zahl „ausreichend“: siehe `OoeBauTG.Stellplatzzahl` zur Bautechnikverordnung; Zusatzverkehr), Abs 4 (Nebenräume in
  Garagen), Abs 8 nur als Eingabe; § 44 Abs 1 Zahl („ausreichende Anzahl“: ebenfalls `OoeBauTG.Stellplatzzahl`); § 45 (Erholungsflächen, Maß ohne Zahl); § 46 Abs 3
  (Lage der Spielplätze); § 53 (Ausnahmen der Baubehörde im Einzelfall, vor allem Abs 3 für Änderungen an am 1. Juli 2013 bestehenden
  Anlagen: jedes Ergebnis gilt vorbehaltlich eines solchen Bescheids); die Größe der Spielplätze (§ 11 Bautechnikverordnung 2013: 100 m² und 10 m² je Wohnung, höchstens 200 m Weg) und der
  Bebauungsplan als Ausschluss. Die Ausnahmen von den Stellplatzpflichten (§ 17 Bautechnikverordnung 2013) stehen in `OoeBauTG.Stellplatzzahl`.

## Stellen ohne Modell

@nicht-modelliert 20000726/p43/abs1: „ausreichende Anzahl“ nach Verwendung und Bedarf; die Zahlen rechnet `OoeBauTG.Stellplatzzahl` (Bautechnikverordnung 2013)
@nicht-modelliert 20000726/p42/t1/satz1: Hauptbebauung darf nicht gehindert werden, Wertung
@nicht-modelliert 20000726/p43/abs3: sinngemäße Geltung der Abs 1 und 2 für andere Bauvorhaben mit zusätzlichem Verkehr, noch nicht modelliert
@nicht-modelliert 20000726/p43/abs4: Befugnis zu Nebenräumen in Garagen ohne Zahl oder Frist
@nicht-modelliert 20000726/p46/abs3: Lage und Sicherheit der Spielplätze (‚kurze und günstige Wegverbindung‘, „möglichst gefahrlos“), Wertung ohne Zahl
-/

-- Modultabelle: Oö. BauTG §§ 42 bis 46 (Nebengebäudefläche, Stellplätze, Ersatzstellplätze, Stauraum, Gemeinschaftsanlagen) | `ooebautg_nebengebaeude_grenzen`, `barrierefrei_je_begonnene_dreissig`, `gemeinschaft_ab_vier`

namespace AustrianLawLean.OoeBauTG.Stellplaetze

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn des Gesetzes. -/
def beginn : Datum := ⟨2013, 7, 1⟩

/-- Beginn der gelesenen Fassung des § 46. -/
def beginnGemeinschaft : Datum := ⟨2021, 9, 1⟩

/-- Halten die Nebengebäude (ohne Garagen für Stellplätze nach § 43) das Maß des § 42? `none`: Bebauungsplan regelt anderes,
    vor dem Gesetz, oder die Nebengebäude sind größer als das Grundstück (unmöglich).
    @key 20000726/p42/t1/satz2 -/
def nebengebaeudeImMass (stichtag : Datum) (bebauungsplanAbweichend : Bool) (grundstueckQm nebenQm : Nat)
    (hauptbebauungWohnen : Bool) : Option Bool :=
  if stichtag.lt beginn || bebauungsplanAbweichend || decide (grundstueckQm < nebenQm) then none
  else some (decide (10 * nebenQm ≤ grundstueckQm) && (!hauptbebauungWohnen || decide (nebenQm ≤ 100)))

/-- Genügen Stellplätze außerhalb des Grundstücks (§ 43 Abs 2)? Nur, wenn sie am Grundstück nicht errichtet werden können.
    @key 20000726/p43/abs2 -/
def ersatzstellplatzKfz (amGrundstueckMoeglich : Bool) (wegM : Nat) (angemessen privatrechtlichDauerhaft : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!amGrundstueckMoeglich && decide (wegM ≤ 300))) (Wertung.und angemessen privatrechtlichDauerhaft)

/-- Dasselbe für Fahrräder (§ 44 Abs 2, Weg höchstens 100 m).
    @key 20000726/p44/abs2 -/
def ersatzstellplatzRad (amGrundstueckMoeglich : Bool) (wegM : Nat) (angemessen privatrechtlichDauerhaft : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!amGrundstueckMoeglich && decide (wegM ≤ 100))) (Wertung.und angemessen privatrechtlichDauerhaft)

/-- Verlangt § 44 Abs 1 Fahrradabstellplätze (Neubau, außer Wohngebäude mit höchstens drei Wohnungen)?
    @key 20000726/p44/abs1 -/
def fahrradpflicht (neubau wohngebaeude : Bool) (wohnungen : Nat) : Bool :=
  neubau && !(wohngebaeude && decide (wohnungen ≤ 3))

/-- Wie der Stauraum vor Toren oder Schranken beurteilt wird (§ 43 Abs 5, 6). -/
structure Zufahrt where
  /-- Die Zufahrt wird durch ein Garagentor, einen Schranken, eine andere nur zeitweilig freigebende Einrichtung oder eine
      mechanische Förderanlage freigegeben (Voraussetzung des Abs 5). -/
  torSchrankeOderFoerderanlage : Bool
  /-- Vorhandener Stauraum in cm. -/
  stauraumCm : Nat
  /-- Automatische Freigabe der Einfahrt oder ähnliche Vorkehrung (Abs 6 Z 1). -/
  automatischeFreigabe : Wertung
  /-- Einhaltung nach den örtlichen Verhältnissen technisch unmöglich (Abs 6 Z 2). -/
  technischUnmoeglich : Wertung
  /-- Mit einer wesentlichen Beeinträchtigung des Verkehrs ist nicht zu rechnen (Abs 6 Z 2). -/
  keineWesentlicheBeeintraechtigung : Wertung
  /-- Geschlossen bebautes Gebiet (Abs 6 Z 3). -/
  geschlossenBebaut : Wertung
  deriving DecidableEq, Repr

/-- `ja`: Abs 5 steht nicht entgegen (keine Sperreinrichtung oder die 5 m sind eingehalten). Liegt nur eine Voraussetzung des Abs 6 vor, ist das Ergebnis `offen`: Ausnahmen
    sind nach dem Wortlaut zulässig, befreien also nicht von selbst. Ohne beides `nein`.
    @key 20000726/p43/abs5
    @key 20000726/p43/abs6 -/
def stauraumGenuegt (z : Zufahrt) : Wertung :=
  if !z.torSchrankeOderFoerderanlage || decide (500 ≤ z.stauraumCm) then .ja
  else match Wertung.oder z.automatischeFreigabe (Wertung.oder
      (Wertung.und z.technischUnmoeglich z.keineWesentlicheBeeintraechtigung) z.geschlossenBebaut) with
    | .nein => .nein
    | _ => .offen

/-- Ist ein Stellplatz für schwere Fahrzeuge unzulässig (§ 43 Abs 7)?
    @key 20000726/p43/abs7 -/
def schwerfahrzeugUnzulaessig (gesamtgewichtKg : Nat) (wohngebiet : Bool) : Bool :=
  decide (7500 < gesamtgewichtKg) && wohngebiet

/-- Stellplätze auf Spielplätzen oder Erholungsflächen sind unzulässig (§ 43 Abs 8).
    @key 20000726/p43/abs8 -/
def aufSpielOderErholungUnzulaessig (aufSpielplatzFlaeche aufErholungsflaeche : Bool) : Bool :=
  aufSpielplatzFlaeche || aufErholungsflaeche

/-- Mindestzahl barrierefreier Stellplätze (§ 43 Abs 9): je begonnene 30 einer, für öffentliche Gebäude, Parkhäuser, Tiefgaragen
    und Wohnbauten mit mehr als drei Wohnungen; sonst verlangt der Absatz keinen.
    @key 20000726/p43/abs9 -/
def barrierefreieMindestens (oeffentlichOderParkhausOderTiefgarage : Bool) (wohnbauWohnungen stellplaetze : Nat) : Nat :=
  if oeffentlichOderParkhausOderTiefgarage || decide (3 < wohnbauWohnungen) then (stellplaetze + 29) / 30 else 0

/-- Die Gemeinschaftsanlagen des § 46. -/
structure Anlagen where
  /-- Kinderspielplatz (Z 1). -/
  spielplatz : Bool
  /-- Abstellräume für Kinderwagen (Z 2). -/
  kinderwagenraum : Bool
  /-- Trockeneinrichtungen (Z 3). -/
  trocknen : Bool
  deriving DecidableEq, Repr

/-- Welche Anlagen verlangt § 46 Abs 1 und 2 bei einem Neubau? `nachbarn`: die Anlagen stehen auf Nachbargrundstücken zur Verfügung.
    @key 20000726/p46/abs1
    @key 20000726/p46/abs2 -/
def gemeinschaftsanlagen (stichtag : Datum) (neubau : Bool) (wohnungen : Nat) (reihenhausJeEineWohnung wohnenOhneKinder
    abstellraumInDerWohnung : Bool) (nachbarn : Anlagen) : Option Anlagen :=
  if stichtag.lt beginnGemeinschaft then none
  else if !neubau || decide (wohnungen ≤ 3) || reihenhausJeEineWohnung then some ⟨false, false, false⟩
  else some ⟨!wohnenOhneKinder && !nachbarn.spielplatz, !nachbarn.kinderwagenraum,
    !abstellraumInDerWohnung && !nachbarn.trocknen⟩

/-! ## Sätze und Beispiele -/

/-- Befund: Die 10 % und die 100 m² wirken nebeneinander. Bei Wohnzwecken gelten beide, sonst nur die 10 %. -/
theorem ooebautg_nebengebaeude_grenzen :
    nebengebaeudeImMass ⟨2026, 1, 1⟩ false 800 80 true = some true ∧
    nebengebaeudeImMass ⟨2026, 1, 1⟩ false 800 81 true = some false ∧
    nebengebaeudeImMass ⟨2026, 1, 1⟩ false 2000 100 true = some true ∧
    nebengebaeudeImMass ⟨2026, 1, 1⟩ false 2000 101 true = some false ∧
    nebengebaeudeImMass ⟨2026, 1, 1⟩ false 2000 200 false = some true ∧
    nebengebaeudeImMass ⟨2026, 1, 1⟩ false 2000 201 false = some false ∧
    nebengebaeudeImMass ⟨2026, 1, 1⟩ true 800 500 true = none ∧
    nebengebaeudeImMass ⟨2013, 6, 30⟩ false 800 80 true = none ∧
    nebengebaeudeImMass ⟨2026, 1, 1⟩ false 50 51 true = none ∧
    nebengebaeudeImMass ⟨2026, 1, 1⟩ false 50 50 false = some false := by decide

/-- Befund: Ab dem 31. Stellplatz zwei barrierefreie. -/
theorem barrierefrei_je_begonnene_dreissig (n : Nat) (h : 0 < n) (h30 : n ≤ 30) :
    barrierefreieMindestens true 0 n = 1 ∧ barrierefreieMindestens true 0 (n + 30) = 2 := by
  unfold barrierefreieMindestens
  simp
  omega

example : barrierefreieMindestens true 0 1 = 1 ∧ barrierefreieMindestens true 0 31 = 2 :=
  barrierefrei_je_begonnene_dreissig 1 (by decide) (by decide)

example : barrierefreieMindestens false 3 90 = 0 ∧ barrierefreieMindestens false 4 90 = 3 ∧
    barrierefreieMindestens true 0 0 = 0 := by decide

/-- Befund: Gemeinschaftsanlagen erst ab der vierten Wohnung; Reihenhäuser mit je einer Wohnung nie. -/
theorem gemeinschaft_ab_vier (s : Datum) (hs : s.lt beginnGemeinschaft = false) (w : Nat) (hw : w ≤ 3) (r k t : Bool) (n : Anlagen) :
    gemeinschaftsanlagen s true w r k t n = some ⟨false, false, false⟩ := by
  unfold gemeinschaftsanlagen
  simp [hs, hw]

example : gemeinschaftsanlagen ⟨2026, 1, 1⟩ true 4 false false false ⟨false, false, false⟩ = some ⟨true, true, true⟩ ∧
    gemeinschaftsanlagen ⟨2026, 1, 1⟩ true 4 false true true ⟨false, false, false⟩ = some ⟨false, true, false⟩ ∧
    gemeinschaftsanlagen ⟨2026, 1, 1⟩ true 4 false false false ⟨true, true, true⟩ = some ⟨false, false, false⟩ ∧
    gemeinschaftsanlagen ⟨2026, 1, 1⟩ true 12 true false false ⟨false, false, false⟩ = some ⟨false, false, false⟩ ∧
    gemeinschaftsanlagen ⟨2026, 1, 1⟩ false 12 false false false ⟨false, false, false⟩ = some ⟨false, false, false⟩ ∧
    gemeinschaftsanlagen ⟨2021, 8, 31⟩ true 4 false false false ⟨false, false, false⟩ = none := by decide

example : gemeinschaftsanlagen ⟨2026, 1, 1⟩ true 3 false false false ⟨false, false, false⟩ = some ⟨false, false, false⟩ :=
  gemeinschaft_ab_vier _ (by decide) 3 (by decide) false false false _

example : ersatzstellplatzKfz false 300 .ja .ja = .ja ∧ ersatzstellplatzKfz false 301 .ja .ja = .nein ∧
    ersatzstellplatzKfz true 100 .ja .ja = .nein ∧ ersatzstellplatzKfz false 100 .ja .offen = .offen ∧
    ersatzstellplatzKfz false 100 .nein .ja = .nein ∧ ersatzstellplatzKfz false 100 .offen .ja = .offen ∧
    ersatzstellplatzRad false 100 .ja .ja = .ja ∧ ersatzstellplatzRad false 101 .ja .ja = .nein := by decide

example : fahrradpflicht true true 3 = false ∧ fahrradpflicht true true 4 = true ∧ fahrradpflicht true false 1 = true ∧
    fahrradpflicht false false 9 = false := by decide

example : stauraumGenuegt ⟨true, 500, .nein, .nein, .nein, .nein⟩ = .ja ∧
    stauraumGenuegt ⟨true, 499, .nein, .nein, .nein, .nein⟩ = .nein ∧ stauraumGenuegt ⟨false, 0, .nein, .nein, .nein, .nein⟩ = .ja ∧
    stauraumGenuegt ⟨true, 0, .ja, .nein, .nein, .nein⟩ = .offen ∧ stauraumGenuegt ⟨true, 0, .nein, .ja, .ja, .nein⟩ = .offen ∧
    stauraumGenuegt ⟨true, 0, .nein, .ja, .nein, .nein⟩ = .nein ∧ stauraumGenuegt ⟨true, 0, .nein, .offen, .ja, .nein⟩ = .offen := by
  decide

example : schwerfahrzeugUnzulaessig 7500 true = false ∧ schwerfahrzeugUnzulaessig 7501 true = true ∧
    schwerfahrzeugUnzulaessig 7501 false = false ∧ aufSpielOderErholungUnzulaessig true false = true ∧
    aufSpielOderErholungUnzulaessig false false = false := by decide

/-- Die Grenze für Nebengebäude gilt schon vor den Gemeinschaftsanlagen der Fassung 2021. -/
example : nebengebaeudeImMass ⟨2020, 1, 1⟩ false 800 90 true = some false := by decide +kernel

end AustrianLawLean.OoeBauTG.Stellplaetze
