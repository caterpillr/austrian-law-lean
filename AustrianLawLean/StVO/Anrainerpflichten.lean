import AustrianLawLean.StVO.Strafkatalog

/-!
# Schnee räumen, Hecke schneiden, Hundekot, Baustelle (§§ 90 bis 93 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 90 (`NOR40147692`) in Kraft ab 31. März 2013, § 91 (`NOR40108960`) in Kraft ab 19. August 2009, § 92 (`NOR40147693`) in Kraft ab 31. März 2013, § 93 (`NOR40245693`) in Kraft ab 1. Oktober 2022.

* **Schnee:** Eigentümer im Ortsgebiet müssen den Gehsteig vor ihrem Grundstück von 6 bis 22 Uhr räumen und bei Schnee und Glatteis streuen. Ohne Gehsteig ist es ein Meter Straßenrand.
* **Dach:** Schneewächten und Eis sind vom Dach zu entfernen.
* **Hecke:** Die Behörde fordert auf, sie zurückzuschneiden, wenn sie die Verkehrssicherheit beeinträchtigt.
* **Hund:** Der Halter muss dafür sorgen, dass der Gehsteig sauber bleibt.
* **Baustelle:** Beeinträchtigt sie den Verkehr, braucht sie eine Bewilligung.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach §§ 90 bis 93 StVO; gelesen sind die meistzitierten und neuesten Rechtssätze, zu § 93 rund 50.

* **OGH 2Ob35/22v** (Dokumentnummer `JJR_20220426_OGH0002_0020OB00035_22V0000_001`): Zu räumen ist der Gehsteig »in seiner gesamten Breite, sofern nur die (straßenabgewandte) Gehsteigbegrenzung nicht mehr als drei Meter von der Liegenschaftsgrenze entfernt ist«. Das gelte auch für breitere Gehsteige.
* **VwGH 2008/02/0242** (Dokumentnummer `JWR_2008020242_20110916X01`): Ist der Gehsteig breiter als drei Meter, »so besteht eine gesetzliche Verpflichtung nach § 93 Abs. 1 StVO 1960 hinsichtlich des darüber hinausgehenden Teiles nicht«.
* **OGH 2Ob76/23z** (Dokumentnummer `JJR_20230516_OGH0002_0020OB00076_23Z0000_000`): Über den Gehsteig hinaus muss niemand räumen, »auch wenn der Gehsteig schmäler als 1m ist«.
* **OGH 2Ob156/05p** (Dokumentnummer `JJR_20070323_OGH0002_0020OB00156_05P0000_003`): Die Pflicht gilt auch für einen öffentlich benützten Gehsteig, der dem Anrainer selbst gehört.
* **OGH 1Ob625/78** (Dokumentnummer `JJR_19780607_OGH0002_0010OB00625_7800000_003`): Wer die Pflicht vertraglich übernimmt, »tritt« »in jeder, insbesonders auch in zivilrechtlicher Hinsicht, an die Stelle des Eigentümers«.
* **OGH 3Ob512/80** (`ECLI:AT:OGH0002:1981:RS0030023`): Wer nach § 93 räumen muss, ist nicht Halter des Weges nach § 1319a ABGB und hat »auch für leichte Fahrlässigkeit einzustehen«. Verletzt sich jemand, haftet er also strenger als der Halter des Weges.
* **OGH 2Ob156/05p** (Dokumentnummer `JJR_20070323_OGH0002_0020OB00156_05P0000_004`): »Auch eine nur teilweise Überbindung der Pflichten gemäß § 93 Abs 1 StVO ist möglich«.
* **OGH 2Ob112/59** (`ECLI:AT:OGH0002:1959:RS0023277`): Die Grenze der Streupflicht liegt auch »an der Zumutbarkeit für den Streupflichtigen«.
* **VwGH 2000/03/0312** (Dokumentnummer `JWR_2000030312_20010228X01`): Verschmutzt jemand die Straße gröblich, gilt § 99 Abs 4 lit g; gefährdet die Verschmutzung andere, gilt § 99 Abs 3 lit a.
* **VwGH 2009/02/0206** (`ECLI:AT:VWGH:2013:2009020206.X01`): »Auch ein nicht strafbares Zuwiderhandeln (zB ohne Verschulden) verpflichtet nach Abs. 3 zur Kostentragung.«
* **VwGH 2012/02/0216** (Dokumentnummer `JWR_2012020216_20121214X04`): Die Pflicht, eine Hecke zu schneiden, kann der Eigentümer nicht wie das Schneeräumen auf einen anderen übertragen. Eine solche Regelung ist »im § 91 StVO 1960 nicht vorgesehen«.
* **OGH 2Ob1/71** (Dokumentnummer `JJR_19710121_OGH0002_0020OB00001_7100000_003`): § 91 Abs 1 enthält »keinen an den Besitzer bzw Grundeigentümer gerichteten Gesetzesbefehl«.
* **OGH 2Ob250/69** (`ECLI:AT:OGH0002:1969:RS0027488`): Wer ohne Bewilligung nach § 90 baut, »verstößt gegen ein Schutzgesetz im Sinne des § 1311 ABGB«.

## Spannungen

* **Gehsteig breiter als drei Meter** (`stvo_raeumflaeche`): Der OGH verlangt die ganze Breite, der VwGH nur die ersten drei Meter. Das Modell gibt für den Teil jenseits von drei Metern `offen`.

## Befunde

* **Ackerfläche im Ortsgebiet** (`stvo_wer`): Ausgenommen ist nur, was unverbaut **und** land- oder forstwirtschaftlich genutzt ist. Das leere Baugrundstück ist nicht ausgenommen.
* **Nachts** (`stvo_zeit`): Zwischen 22 und 6 Uhr verlangt § 93 kein Räumen.
* **Hecke** (`stvo_hecke`): Eine Strafe oder Pflicht folgt erst aus der Aufforderung der Behörde. Geld kann es nur für Obstbäume geben, die nicht über die Straße ragen.
* **Baustellentempo** (`stvo_baustelle`): Anordnen darf es nur die Behörde, und nur so streng wie unbedingt nötig. Ein aufgestelltes Zeichen ist aber zu befolgen, auch wenn man es für zu streng hält.
* **Winterdienst** (`stvo_wer`): Mit der Übernahme der ganzen Pflicht wechselt sie. Ist nur ein Teil übertragen, trägt den Rest der Eigentümer; wer für eine bestimmte Arbeit zuständig ist, hängt vom Vertrag ab (`nachVertrag`).
* **Ölspur** (`stvo_verunreinigung`): Gefährdet sie andere, drohen bis 726 Euro, sonst bis 72 Euro bei gröblicher Verunreinigung. Die Behörde kann den Verursacher reinigen oder die Reinigung bezahlen lassen, auch wenn ihn kein Verschulden trifft.

## Auslegung

* **„unverbauten, land- und forstwirtschaftlich genutzten“** ist als „unverbaut und so genutzt“ gelesen. Es genügt Landwirtschaft oder Forstwirtschaft.
* **Zumutbarkeit** ist Eingabe. Bei ununterbrochenem Schneefall kann sie fehlen.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p90/abs2/satz2, p90/abs2/satz3, p90/abs4: Tafel „Baustelle“, Schutzkleidung und Unterlagen zum Antrag.
* @nicht-modelliert p90/abs3/satz1: Auflagen der Bewilligung; Entscheidung der Behörde.
* @nicht-modelliert p91/abs2/satz2: Verfahren über die Entschädigung.
* @nicht-modelliert p93/abs5/satz1: Hausbesorgergesetz und andere Vorschriften bleiben unberührt.
* Haftung bei Stürzen und Dachlawinen im Einzelnen (§§ 1295, 1311, 1319, 1319a ABGB), Reinigungsregeln der Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 90 bis 93 StVO, OGH 2Ob35/22v, 2Ob76/23z, 3Ob512/80, 2Ob156/05p, VwGH 2008/02/0242, 2000/03/0312, 2009/02/0206 | `stvo_wer`, `stvo_zeit`, `stvo_raeumflaeche`, `stvo_raeumen`, `stvo_dach`, `stvo_verunreinigung`, `stvo_hecke`, `stvo_zaun`, `stvo_baustelle`

namespace AustrianLawLean.StVO.Anrainerpflichten

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Strafen (Rahmen)

/-! ## Schnee und Eis (§ 93) -/

/-- Das Grundstück an der Straße. -/
structure Liegenschaft where
  ortsgebiet : Bool
  /-- Verkaufshütte statt Grundstück. -/
  verkaufshuette : Bool
  unverbaut : Bool
  landOderForstwirtschaft : Bool
  deriving DecidableEq, Repr

/-- Wer räumen muss. -/
inductive Pflichtiger where
  | eigentuemer
  /-- Wer die Pflicht durch Vertrag übernommen hat, etwa ein Winterdienst. -/
  | uebernehmer
  /-- Nur ein Teil der Pflicht ist übertragen: Wer für die einzelne Arbeit zuständig ist, sagt der Vertrag. Den Rest trägt der Eigentümer. -/
  | nachVertrag
  | niemand
  deriving DecidableEq, Repr

/-- Ob die Pflicht durch Vertrag übertragen ist. -/
inductive Uebertragung where
  | keine
  /-- Nur zum Teil, etwa nur das Streuen oder nur an Wochentagen (OGH 2Ob156/05p). -/
  | teilweise
  | ganz
  deriving DecidableEq, Repr

/-- § 93 Abs 1 Satz 1 und 3, Abs 5 Satz 2: Wer muss räumen und streuen?
    * @key p93/abs1/satz3
    * @key p93/abs5/satz2 -/
def pflichtiger (l : Liegenschaft) (u : Uebertragung) : Pflichtiger :=
  if l.ortsgebiet && (l.verkaufshuette || !(l.unverbaut && l.landOderForstwirtschaft)) then
    match u with
    | .keine => .eigentuemer
    | .teilweise => .nachVertrag
    | .ganz => .uebernehmer
  else .niemand

/-- Befund: Hausbesitzer und Besitzer leerer Baugründe müssen räumen, der Acker nicht. Mit dem Winterdienst-Vertrag wechselt die Pflicht. -/
theorem stvo_wer :
    pflichtiger ⟨true, false, false, false⟩ .keine = .eigentuemer ∧ pflichtiger ⟨true, false, false, false⟩ .ganz = .uebernehmer ∧ pflichtiger ⟨true, false, false, false⟩ .teilweise = .nachVertrag ∧ pflichtiger ⟨true, false, true, false⟩ .keine = .eigentuemer ∧ pflichtiger ⟨true, false, true, true⟩ .keine = .niemand ∧ pflichtiger ⟨true, false, false, true⟩ .keine = .eigentuemer ∧
    pflichtiger ⟨false, false, false, false⟩ .keine = .niemand ∧ pflichtiger ⟨true, true, true, true⟩ .keine = .eigentuemer := by
  decide

/-- § 93 Abs 1 Satz 1, Abs 4 lit a: Gilt die Pflicht zu dieser Zeit? Minuten seit Mitternacht; von 6 bis 22 Uhr, außer die Behörde hat die Zeiten eingeschränkt. -/
def zeitErfasst (minute : Nat) (behoerdeNimmtAus : Bool) : Bool := decide (360 ≤ minute) && decide (minute ≤ 1320) && !behoerdeNimmtAus

/-- Befund: Um 5:59 Uhr noch nicht, um 6 Uhr schon; nach 22 Uhr nicht mehr. -/
theorem stvo_zeit : zeitErfasst 359 false = false ∧ zeitErfasst 360 false = true ∧ zeitErfasst 1320 false = true ∧ zeitErfasst 1321 false = false ∧ zeitErfasst 600 true = false := by decide

/-- Was vor der Liegenschaft liegt; Maße in cm. -/
inductive Weg where
  /-- Gehsteig, Gehweg oder Stiege im öffentlichen Verkehr: Abstand seiner Innenkante von der Grundgrenze und Breite. -/
  | gehsteig (abstand breite : Nat)
  /-- Straße ohne Gehsteig: Es zählt ein Streifen am Straßenrand. -/
  | strassenrand
  /-- Fußgängerzone oder Wohnstraße ohne Gehsteig: Es zählt ein Streifen an der Häuserfront. -/
  | zoneOhneGehsteig
  deriving DecidableEq, Repr

/-- § 93 Abs 1 Satz 1 und 2, Abs 1a: Muss diese Stelle geräumt werden? `cm`: beim Gehsteig der Abstand von der Grundgrenze, sonst der Abstand vom Straßenrand oder von der Häuserfront. Jenseits von drei Metern auf einem Gehsteig, der näher beginnt, widersprechen einander OGH und VwGH.
    * @key p93/abs1/satz2
    * @key p93/abs1a -/
def zuRaeumen (w : Weg) (cm : Nat) : Wertung :=
  match w with
  | .gehsteig abstand breite =>
    if 300 < abstand || cm < abstand || abstand + breite < cm then nein
    else if cm ≤ 300 then ja else offen
  | .strassenrand | .zoneOhneGehsteig => ofBool (decide (cm ≤ 100))

/-- Befund: Zwei Meter Gehsteig sind ganz zu räumen. Beginnt er erst nach drei Metern, gar nicht. Ohne Gehsteig ist es ein Meter. -/
theorem stvo_raeumflaeche :
    zuRaeumen (.gehsteig 0 200) 200 = ja ∧ zuRaeumen (.gehsteig 0 200) 201 = nein ∧ zuRaeumen (.gehsteig 0 400) 300 = ja ∧ zuRaeumen (.gehsteig 0 400) 301 = offen ∧ zuRaeumen (.gehsteig 300 100) 300 = ja ∧ zuRaeumen (.gehsteig 301 100) 301 = nein ∧ zuRaeumen (.gehsteig 100 100) 99 = nein ∧
    zuRaeumen .strassenrand 100 = ja ∧ zuRaeumen .strassenrand 101 = nein ∧ zuRaeumen .zoneOhneGehsteig 100 = ja ∧ zuRaeumen .zoneOhneGehsteig 101 = nein := by
  decide

/-- Der Zustand der Fläche. -/
inductive Zustand where
  | schnee
  | glatteis
  /-- Laub, Schmutz und Ähnliches. -/
  | verunreinigt
  | sauber
  deriving DecidableEq, Repr

/-- § 93 Abs 1 Satz 1: Ist die Pflicht verletzt? Schnee ist zu räumen und zu bestreuen, Glatteis zu bestreuen, Schmutz zu entfernen; soweit zumutbar.
    * @key p93/abs1/satz1 -/
def verletzt (z : Zustand) (geraeumt gestreut : Bool) (zumutbar : Wertung) : Wertung :=
  und zumutbar (ofBool (match z with
    | .schnee => !(geraeumt && gestreut)
    | .glatteis => !gestreut
    | .verunreinigt => !geraeumt
    | .sauber => false))

/-- Befund: Schnee nur wegschaufeln genügt nicht; es ist auch zu streuen. -/
theorem stvo_raeumen :
    verletzt .schnee true true ja = nein ∧ verletzt .schnee true false ja = ja ∧ verletzt .schnee false true ja = ja ∧ verletzt .glatteis false true ja = nein ∧ verletzt .glatteis true false ja = ja ∧ verletzt .verunreinigt false false ja = ja ∧ verletzt .verunreinigt true false ja = nein ∧
    verletzt .sauber false false ja = nein ∧ verletzt .schnee false false nein = nein ∧ verletzt .schnee false false offen = offen := by
  decide

/-- § 93 Abs 2 und 3: Ist die Pflicht zum Dach erfüllt? Schneewächten und Eis über der Straße müssen weg. Bei der Arbeit darf niemand gefährdet werden; wenn nötig, ist abzusperren. Bäume, Wasserabläufe und Leitungen sind zu schonen; Salz darf nicht auf Baumscheiben und Grünflächen.
    * @key p93/abs2
    * @key p93/abs3/satz1
    * @key p93/abs3/satz2
    * @key p93/abs3/satz3 -/
def dachPflichtErfuellt (waechteOderEis entfernt absperrenNoetig abgesperrt allesGeschont : Bool) : Bool :=
  !waechteOderEis || (entfernt && (!absperrenNoetig || abgesperrt) && allesGeschont)

/-- § 93 Abs 6: Muss die Behörde bewilligen, dass Schnee vom Grundstück auf die Straße kommt? Ohne Bewilligung ist es verboten.
    * @key p93/abs6/satz1
    * @key p93/abs6/satz2 -/
def schneeAblagernBewilligen (verkehrBeeintraechtigt : Wertung) : Wertung := nicht verkehrBeeintraechtigt

/-- § 93 Abs 4: Liegt die Voraussetzung vor, die Pflicht einzuschränken, etwa Zeiten, Breite oder Arten der Arbeit? Nur soweit weder Fußgänger noch der übrige Verkehr die Arbeit brauchen. Dann schränkt die Behörde durch Verordnung ein oder, wenn im Einzelfall ein Antrag des Verpflichteten in Betracht kommt, durch Bescheid; welchen Weg sie wählt, rechnet das Modell nicht.
    * @key p93/abs4/satz1
    * @key p93/abs4/lita
    * @key p93/abs4/litb
    * @key p93/abs4/litc
    * @key p93/abs4/litd -/
def einschraenkungVoraussetzung (fussgaengerBrauchenEs verkehrBrauchtEs : Wertung) : Wertung := und (nicht fussgaengerBrauchenEs) (nicht verkehrBrauchtEs)

/-- Befund: Die Wächte muss weg, und unten ist abzusperren, wenn es nötig ist. Schnee vom Hof auf die Straße braucht eine Bewilligung, die nur ohne Behinderung erteilt wird. -/
theorem stvo_dach :
    dachPflichtErfuellt true true true true true = true ∧ dachPflichtErfuellt true false false false true = false ∧ dachPflichtErfuellt true true true false true = false ∧ dachPflichtErfuellt true true false false true = true ∧ dachPflichtErfuellt true true false false false = false ∧ dachPflichtErfuellt false false false false true = true ∧
    schneeAblagernBewilligen nein = ja ∧ schneeAblagernBewilligen ja = nein ∧ einschraenkungVoraussetzung nein nein = ja ∧ einschraenkungVoraussetzung ja nein = nein ∧ einschraenkungVoraussetzung nein ja = nein := by
  decide

/-! ## Schmutz und Hundekot (§ 92) -/

/-- Wie die Straße verschmutzt wurde. -/
inductive Verschmutzung where
  /-- Schutt, Abfall, Öl und Ähnliches; ob gröblich; ob es andere gefährdet. -/
  | stoffe (groeblich gefaehrdet : Wertung)
  /-- Wasser oder andere Flüssigkeit ausgegossen; ob Glatteis droht. -/
  | fluessigkeitBeiGlatteisgefahr (glatteisDroht : Bool)
  /-- Erde an den Rädern vor dem Einfahren auf eine staubfreie Straße nicht entfernt; ob größere Mengen. -/
  | erdeAnRaedern (groessereMengen : Bool)
  /-- Hundekot; ob auf Gehsteig, Gehweg, Geh- und Radweg, in Fußgängerzone, Wohnstraße oder Begegnungszone. -/
  | hund (geschuetzteFlaeche : Bool)
  deriving DecidableEq, Repr

/-- § 92 Abs 1 bis 3: Verstößt das gegen § 92? Dann kann die Behörde auch verlangen, dass der Verursacher reinigt oder die Reinigung bezahlt, selbst ohne Verschulden (VwGH 2009/02/0206).
    * @key p92/abs1/satz1
    * @key p92/abs1/satz2
    * @key p92/abs2
    * @key p92/abs3 -/
def verschmutzungVerboten : Verschmutzung → Wertung
  | .stoffe groeblich gefaehrdet => oder groeblich gefaehrdet
  | .fluessigkeitBeiGlatteisgefahr droht => ofBool droht
  | .erdeAnRaedern mengen => ofBool mengen
  | .hund flaeche => ofBool flaeche

/-- § 99 Abs 3 lit a und Abs 4 lit g nach VwGH 2000/03/0312: Der Strafrahmen für Abfall, Öl und Hundekot. `none`: kein Verstoß, offen oder ein Fall, den diese Entscheidung nicht betrifft. -/
def strafrahmenVerschmutzung : Verschmutzung → Option Rahmen
  | .stoffe _ .ja => some (Strafen.rahmenDerTat .abs3litA)
  | .stoffe .ja .nein | .hund true => some (Strafkatalog.rahmen .verunreinigung)
  | _ => none

/-- Befund: Die gefährliche Ölspur kostet bis 726 Euro, Hundekot am Gehsteig bis 72 Euro. Für die Wiese neben der Straße gilt § 92 Abs 2 nicht. -/
theorem stvo_verunreinigung :
    verschmutzungVerboten (.stoffe nein ja) = ja ∧ verschmutzungVerboten (.stoffe ja nein) = ja ∧ verschmutzungVerboten (.stoffe nein nein) = nein ∧ verschmutzungVerboten (.fluessigkeitBeiGlatteisgefahr true) = ja ∧ verschmutzungVerboten (.erdeAnRaedern true) = ja ∧ verschmutzungVerboten (.hund true) = ja ∧ verschmutzungVerboten (.hund false) = nein ∧
    strafrahmenVerschmutzung (.stoffe ja ja) = some ⟨0, 72600, 0, 336⟩ ∧ strafrahmenVerschmutzung (.stoffe ja nein) = some ⟨0, 7200, 0, 48⟩ ∧ strafrahmenVerschmutzung (.hund true) = some ⟨0, 7200, 0, 48⟩ ∧ strafrahmenVerschmutzung (.hund false) = none ∧ strafrahmenVerschmutzung (.stoffe ja offen) = none := by
  decide

/-! ## Hecken und Zäune (§ 91) -/

/-- § 91 Abs 1: Muss die Behörde den Grundeigentümer auffordern, Hecke oder Baum zu schneiden oder zu entfernen? Wenn die Verkehrssicherheit, besonders die Sicht, oder die Benützbarkeit der Straße leidet. Einen Unfall braucht es nicht.
    * @key p91/abs1 -/
def aufforderungHecke (sichtOderSicherheitBeeintraechtigt benuetzbarkeitBeeintraechtigt : Wertung) : Wertung := oder sichtOderSicherheitBeeintraechtigt benuetzbarkeitBeeintraechtigt

/-- § 91 Abs 2 Satz 1: Gibt es eine Entschädigung? Nur für Obstbäume, die nicht über die Straße ragen; ob und wie viel dort zusteht, entscheidet die Behörde, daher `offen`.
    * @key p91/abs2/satz1 -/
def entschaedigung (obstbaum ragtUeberDieStrasse : Bool) : Wertung := if obstbaum && !ragtUeberDieStrasse then offen else nein

/-- Befund: Für die Hecke gibt es kein Geld, für den Obstbaum neben der Straße ist es möglich. -/
theorem stvo_hecke :
    aufforderungHecke ja nein = ja ∧ aufforderungHecke nein ja = ja ∧ aufforderungHecke nein nein = nein ∧ entschaedigung true false = offen ∧ entschaedigung true true = nein ∧ entschaedigung false false = nein := by
  decide

/-- § 91 Abs 3: Sind Stacheldraht oder Glasscherben am Zaun nach der StVO erlaubt? Maße in cm. Bis zwei Meter neben der Straße nur höher als zwei Meter und so, dass niemand gefährdet ist. Für Zäune, die weiter weg stehen, sagt § 91 nichts: `offen`, etwa wegen des Baurechts.
    * @key p91/abs3 -/
def spitzesErlaubt (abstandStrasse hoehe : Nat) (gefaehrdungAusgeschlossen : Wertung) : Wertung :=
  if 200 < abstandStrasse then offen else und (ofBool (decide (200 < hoehe))) gefaehrdungAusgeschlossen

/-- § 91 Abs 5: Muss auf frische Farbe hingewiesen werden? Solange sie abfärbt.
    * @key p91/abs5 -/
def hinweisFrischeFarbe (anDerStrasse faerbtAb : Bool) : Bool := anDerStrasse && faerbtAb

/-- Befund: Der Stacheldraht in 1,80 m Höhe direkt am Gehsteig ist verboten. -/
theorem stvo_zaun :
    spitzesErlaubt 0 180 ja = nein ∧ spitzesErlaubt 200 200 ja = nein ∧ spitzesErlaubt 200 201 ja = ja ∧ spitzesErlaubt 200 250 nein = nein ∧ spitzesErlaubt 201 100 nein = offen ∧ hinweisFrischeFarbe true true = true ∧ hinweisFrischeFarbe true false = false ∧ hinweisFrischeFarbe false true = false := by
  decide

/-! ## Baustellen (§ 90) -/

/-- Welche Arbeit auf oder neben der Straße. -/
inductive Arbeit where
  /-- Jede Arbeit, die keiner der folgenden Fälle ist, etwa ein Gerüst oder eine Künette. -/
  | sonstige
  /-- Mautanlage, Erhaltung, Pflege oder Reinigung der Straße, Vermessung. -/
  | erhaltungOderVermessung
  /-- Kurze dringende Reparatur an öffentlichen Einrichtungen, etwa ein Rohrbruch. -/
  | dringendeReparatur
  /-- Verkehrsfremde Tätigkeit, die schon nach § 82 eine Bewilligung braucht. -/
  | nachParagraph82
  deriving DecidableEq, Repr

/-- § 90 Abs 1 Satz 1, Abs 2 Satz 1: Braucht die Arbeit eine Bewilligung nach § 90?
    * @key p90/abs1/satz1
    * @key p90/abs2/satz1 -/
def bewilligung90Noetig (a : Arbeit) (verkehrBeeintraechtigt : Wertung) : Wertung := und (ofBool (a == .sonstige)) verkehrBeeintraechtigt

/-- § 90 Abs 1 Satz 2: Muss die Behörde bewilligen?
    * @key p90/abs1/satz2 -/
def bewilligung90Erteilen (wesentlichBeeintraechtigt andersVorgesorgt : Wertung) : Wertung := oder (nicht wesentlichBeeintraechtigt) andersVorgesorgt

/-- § 90 Abs 3 Satz 2: Durfte dieses Tempolimit an der Baustelle so angeordnet werden? Nur von der Behörde, nur so niedrig und nur auf der Strecke, wie es unbedingt nötig ist. Sind diese Bedingungen erfüllt, bleibt es `offen`, weil auch die übrigen Voraussetzungen einer Verordnung vorliegen müssen (§§ 43, 44).
    Ein `nein` heißt nicht, dass man schneller fahren darf: Ein aufgestelltes Verkehrszeichen ist zu befolgen, bis es aufgehoben ist.
    * @key p90/abs3/satz2 -/
def tempolimitAnordnungZulaessig (vonBehoerde : Bool) (ausmassNoetig streckeNoetig : Wertung) : Wertung := und (und (ofBool vonBehoerde) (und ausmassNoetig streckeNoetig)) offen

/-- Befund: Das Gerüst am Gehsteig braucht eine Bewilligung, der Rohrbruch nicht. Der Bauführer darf kein Tempolimit selbst festlegen. -/
theorem stvo_baustelle :
    bewilligung90Noetig .sonstige ja = ja ∧ bewilligung90Noetig .sonstige nein = nein ∧ bewilligung90Noetig .dringendeReparatur ja = nein ∧ bewilligung90Noetig .erhaltungOderVermessung ja = nein ∧ bewilligung90Noetig .nachParagraph82 ja = nein ∧ bewilligung90Erteilen ja nein = nein ∧ bewilligung90Erteilen ja ja = ja ∧ bewilligung90Erteilen nein nein = ja ∧
    tempolimitAnordnungZulaessig true ja ja = offen ∧ tempolimitAnordnungZulaessig false ja ja = nein ∧ tempolimitAnordnungZulaessig true ja nein = nein ∧ tempolimitAnordnungZulaessig true nein ja = nein := by
  decide

end AustrianLawLean.StVO.Anrainerpflichten
