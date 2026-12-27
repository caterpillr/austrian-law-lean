import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.StVO.Geltungsbereich

/-!
# Für wen und was das Führerscheingesetz nicht gilt; Feuerwehr, Rettung, Polizei; EWR-Führerschein (§ 1 FSG)

Ausgenommen vom Führerscheingesetz heißt nicht „alles erlaubt“: Bei Z 1 und Z 6 gelten einzelne Bestimmungen weiter, und StVO und Alkoholgrenzen der StVO gelten auch für E-Bike und E-Scooter.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 1 FSG: `NOR40277397`, Gesetzesnummer `10012723`.

**Stichtage** (davor antwortet das Modell `offen`), jede Regel mit ihrem eigenen:

* § 1 Abs 1, Abs 1a Z 1 bis 4 und 6, Abs 3 Satz 2 und 3, Abs 4 Satz 4: 19. Jänner 2013 (§ 43 Abs 19 FSG; Stand dieses Tages gelesen).
* Abs 1a Z 5 (Elektrofahrrad): 1. Oktober 2026 (§ 1 Abs 2a KFG in der Fassung `NOR40277066`; die Ausnahme für die Klasse L1e-B fehlt in den gelesenen früheren Ständen).
* Abs 1a Z 5a (E-Scooter): 1. Mai 2026 (§ 43 Abs 35 Z 2 FSG).
* Abs 3 Anhänger bis 5 500 kg (Schlussteil Satz 1 bis 3): 1. Juli 2017 (ältester gelesener Stand).
* Abs 3 Satz 4 (Feuerwehr, Rettung bis 5 500 kg) und Schlussteil Satz 4 (Sicherheitsdienst, Justizwache): 1. September 2026 (§ 43 Abs 36 FSG).
* Abs 4 Mindestalter: 1. März 2017 (Fassung des § 6 FSG, `NOR40188561`).

**Befund:** Auch ein Fahrzeug bis 10 km/h oder ein E-Bike bis 25 km/h ist vom Führerscheingesetz ausgenommen, und ein Heeresfahrzeug bleibt trotz Ausnahme an §§ 22, 37 und 38 gebunden (`ausnahmen_faelle`).

Außerdem zitiert, ohne den Paragraphen abzudecken: § 1 KFG 1967 (`NOR40277066`, Gesetzesnummer 10011384).

§ 1 Abs 1 FSG: „Dieses Bundesgesetz gilt für das Lenken von Kraftfahrzeugen und das Ziehen von Anhängern entsprechend den Begriffsbestimmungen des Kraftfahrgesetzes 1967, BGBl. Nr. 267, auf Straßen mit
öffentlichem Verkehr.“

§ 1 Abs 1a FSG (Auszug): „Von der Anwendung der Bestimmungen dieses Bundesgesetzes sind ausgenommen: 1. Kraftfahrzeuge mit einer Bauartgeschwindigkeit von nicht mehr als 10 km/h und mit solchen
Kraftfahrzeugen gezogene Anhänger; diese Fahrzeuge unterliegen jedoch den Bestimmungen des Abs. 5 sowie § 37 Abs. 1 und § 37a; […] 5. elektrisch angetriebene Fahrräder gemäß § 1 Abs. 2a KFG 1967;
5a. elektrisch betriebene Klein- und Miniroller gemäß § 1 Abs. 2b KFG 1967; 6. Heeresfahrzeuge (§ 2 Z 38 KFG 1967), diese Fahrzeuge unterliegen jedoch den Bestimmungen der §§ 22, 37 und 38.“

§ 1 Abs 2a KFG 1967: Elektrofahrräder mit „einer Nenndauerleistung von nicht mehr als 250 Watt“ und „einer Bauartgeschwindigkeit von nicht mehr als 25 km/h“, sofern nicht Klasse L1e-B.

§ 1 Abs 3 FSG (Auszug): „Das Lenken von Feuerwehrfahrzeugen gemäß § 2 Abs. 1 Z 28 KFG 1967 ist jedoch außerdem mit einer Lenkberechtigung für die Klasse B in Verbindung mit einem Feuerwehrführerschein
(§ 32a) zulässig. […] Fahrzeuge, die zur Verwendung bei Feuerwehren bestimmt sind, sowie Rettungs- und Krankentransportfahrzeuge gesetzlich anerkannter Rettungsorganisationen mit einer höchstzulässigen
Gesamtmasse bis 5 500 kg dürfen überdies mit einer Lenkberechtigung für die Klasse B gelenkt werden, wenn der Lenker 1. nicht mehr in der Probezeit ist, 2. eine interne theoretische und praktische
Ausbildung sowie eine interne theoretische und praktische Fahrprüfung erfolgreich abgelegt hat und 3. im Besitz einer Bestätigung des Landesfeuerwehrkommandanten oder der Rettungsorganisation ist, dass
er zum Lenken dieser Fahrzeuge besonders geeignet ist.“

§ 1 Abs 4 FSG: „Eine von einer zuständigen Behörde eines EWR-Staates erteilte Lenkberechtigung ist einer Lenkberechtigung gemäß Abs. 3 gleichgestellt. Das Lenken von Kraftfahrzeugen mit einer solchen
Lenkberechtigung ist jedoch nur zulässig, wenn der Lenker das in § 6 Abs. 1 genannte Mindestalter erreicht hat. Für die Anerkennung der Klasse B ist die Vollendung des 17. Lebensjahres ausreichend. […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 1 Abs 1a, Abs 3 (Feuerwehr) und Abs 4 wurde im Paket 1 keine Entscheidung ausgewertet. LVwG-Suche ‚Feuerwehrführerschein‘ (27. Dezember 2026): 63 Treffer, nicht gelesen.

## Befunde

* **Ein Feuerwehrauto bis 5 500 kg braucht mit dem B-Schein vier Dinge:** nicht in der Probezeit, interne Ausbildung, interne Prüfung, Bestätigung (`fuenfeinhalb_tonnen`). Der Feuerwehrführerschein ist ein eigener
  Weg ohne Gewichtsgrenze im Satz (`feuerwehrfuehrerschein`).
* **Die Anhängerregel bis 5 500 kg hat drei Wege**: leichter Anhänger, Kombination bis 5 500 kg oder, mit BE, Zugfahrzeug bis 5 500 kg und Anhänger bis 3 500 kg (`anhaenger_grenzen`).

## Annahmen

1. Für die Ausnahme Z 2 zählen die Art des Geräts und die Art der Fahrt als Eingaben; ob eine Strecke „ganz kurz“ ist, wertet die Behörde.
2. Die Bedingungen der Feuerwehr, Rettung und Polizei sind Eingaben (Bestätigung vorhanden oder nicht).
3. Die Bestätigung der Justizwache stellt das Justizministerium aus, die des Sicherheitsdienstes das Innenministerium („bzw.“).

## Nicht modelliert

* Die Ausstellung des Feuerwehrführerscheins (§ 32a, siehe `FSG/AndereDokumente32`) und die Regeln der EWR-Staaten; Führerscheine aus Nicht-EWR-Staaten stehen in `FSG/AuslaendischerFuehrerschein23`, die Fünfjahresgrenze für ausländische C und D in `FSG/Lastwagen20`.
* Die Bestimmungen, die trotz Ausnahme gelten (§§ 22, 37, 37a, 38), selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 FSG (Geltungsbereich und Ausnahmen, Feuerwehr, Rettung, Polizei, EWR-Führerschein) | `ausnahmen_faelle`, `feuerwehrfuehrerschein`, `fuenfeinhalb_tonnen`, `anhaenger_grenzen`, `sicherheitsdienst_grenzen`, `ewr_alter`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Geltung1

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FSG.Klassen (Klasse)
open AustrianLawLean.FSG.Stichtag (seit)

/-! ## Stichtage -/

/-- § 43 Abs 19 FSG: § 1 Abs 1a und 3 bis 6 in der Fassung BGBl. I Nr. 61/2011 gelten seit diesem Tag; ihr Stand dieses Tages ist gelesen. -/
def stand2013 : Datum := ⟨2013, 1, 19⟩

/-- § 1 Abs 2a KFG mit der Ausnahme für die Klasse L1e-B. -/
def standKfg : Datum := ⟨2026, 10, 1⟩

/-- Ältester gelesener Stand mit den Anhängersätzen bis 5 500 kg. -/
def standAnhaenger : Datum := ⟨2017, 7, 1⟩

/-- § 43 Abs 36 FSG: § 1 Abs 3 in der Fassung BGBl. I Nr. 18/2026. -/
def standAbs3 : Datum := ⟨2026, 9, 1⟩

/-- § 6 FSG in der Fassung `NOR40188561`. -/
def standMindestalter : Datum := ⟨2017, 3, 1⟩

/-! ## Ausnahmen (§ 1 Abs 1a) -/

/-- Die Art der Fahrt eines Arbeitsgeräts (§ 1 Abs 1a Z 2). -/
inductive Arbeitsfahrt where
  | ueberquert
  | ganzKurz
  | baustelle
  | sonstige
  deriving DecidableEq, Repr

/-- Die Fälle des § 1 Abs 1a. -/
inductive Fall where
  /-- Z 1: Kraftfahrzeug (oder damit gezogener Anhänger) mit dieser Bauartgeschwindigkeit in km/h. -/
  | langsam (bauartKmh : Nat)
  /-- Z 2: Transportkarren, selbstfahrende Arbeitsmaschine, Anhänger-Arbeitsmaschine oder Sonderkraftfahrzeug auf dieser Fahrt; `bestimmungsgemaess`: Die Straßen werden im Rahmen der bestimmungsgemäßen Verwendung befahren (Wertung). -/
  | arbeitsgeraet (fahrt : Arbeitsfahrt) (bestimmungsgemaess : Wertung)
  /-- Z 3: Kraftsportveranstaltung samt Training; `gesperrt`: Straße für den übrigen Verkehr gesperrt. -/
  | motorsport (gesperrt waehrend : Bool)
  /-- Z 4: nicht zum Verkehr zugelassener Anhänger nach § 104 Abs 5 dritter und vierter Satz oder Abs 7 KFG (`faelltDarunter`). -/
  | anhaengerNichtZugelassen (faelltDarunter : Bool)
  /-- Z 5: Elektrofahrrad mit Nenndauerleistung in Watt, Bauartgeschwindigkeit in km/h und Klasse L1e-B. -/
  | elektrofahrrad (leistungWatt geschwindigkeitKmh : Nat) (klasseL1eB : Bool)
  /-- Z 5a: E-Klein- oder Miniroller. -/
  | eroller (r : StVO.Geltungsbereich.ERoller)
  /-- Z 6: Heeresfahrzeug. -/
  | heeresfahrzeug
  /-- Ein Fahrzeug, das keine Ziffer nennt. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 1 Abs 1a: Ist der Fall vom Führerscheingesetz ausgenommen (am Tag `tag`)? Vor dem 19. Jänner 2013 `offen`; Elektrofahrräder vor dem 1. Oktober 2026 und E-Scooter vor dem 1. Mai 2026 ebenfalls.
    Z 2 verlangt, dass die Straßen im Rahmen der bestimmungsgemäßen Verwendung nur überquert, auf ganz kurzen Strecken oder als gekennzeichnete Baustelle befahren werden.
    * @key 10012723/p1/abs1a/satz1
    * @key 10012723/p1/abs1a/z1
    * @key 10012723/p1/abs1a/z2
    * @key 10012723/p1/abs1a/z3
    * @key 10012723/p1/abs1a/z4
    * @key 10012723/p1/abs1a/z5
    * @key 10012723/p1/abs1a/z5a
    * @key 10012723/p1/abs1a/z6 -/
def ausgenommen (f : Fall) (tag : Datum) : Wertung :=
  seit stand2013 tag (match f with
    | .langsam v => Wertung.ofBool (v ≤ 10)
    | .arbeitsgeraet fahrt bestimmungsgemaess => Wertung.und (Wertung.ofBool (fahrt != .sonstige)) bestimmungsgemaess
    | .motorsport g w => Wertung.ofBool (g && w)
    | .anhaengerNichtZugelassen d => Wertung.ofBool d
    | .elektrofahrrad w v l1eB => seit standKfg tag (Wertung.ofBool (w ≤ 250 && v ≤ 25 && !l1eB))
    | .eroller r => seit ⟨2026, 5, 1⟩ tag (Wertung.ofBool (StVO.Geltungsbereich.istEScooter tag r))
    | .heeresfahrzeug => .ja
    | .keiner => .nein)

/-- § 1 Abs 1: Gilt das Führerscheingesetz für das Lenken oder Ziehen? Nur auf Straßen mit öffentlichem Verkehr, und nicht für die Fälle des Abs 1a.
    * @key 10012723/p1/abs1 -/
def fsgGilt (oeffentlicheStrasse : Bool) (f : Fall) (tag : Datum) : Wertung :=
  seit stand2013 tag (Wertung.und (Wertung.ofBool oeffentlicheStrasse) (ausgenommen f tag).nicht)

/-- Die Bestimmungen, denen ausgenommene Fahrzeuge trotzdem unterliegen (Z 1 und Z 6). -/
inductive Gilt where
  | abs5
  | p37abs1
  | p37a
  | p22
  | p37
  | p38
  deriving DecidableEq, Repr

/-- § 1 Abs 1a Z 1 und Z 6: Die Gegenausnahmen am Tag `tag` (`none`: vor dem 19. Jänner 2013 nicht beantwortet).
    * @key 10012723/p1/abs1a/z1
    * @key 10012723/p1/abs1a/z6 -/
def gegenausnahmen (f : Fall) (tag : Datum) : Option (List Gilt) :=
  if tag.lt stand2013 then none
  else some (match f with
    | .langsam v => if v ≤ 10 then [.abs5, .p37abs1, .p37a] else []
    | .heeresfahrzeug => [.p22, .p37, .p38]
    | _ => [])

/-- Grenzfälle: 10 km/h ausgenommen (mit Gegenausnahmen), 11 km/h nicht; E-Bike 250 Watt und 25 km/h ausgenommen, 251 Watt, 26 km/h oder L1e-B nicht; E-Scooter ab 1. Mai 2026 nach § 2 Abs 1 Z 22a StVO, davor
    offen; Heeresfahrzeug ausgenommen, aber §§ 22, 37, 38 gelten; abseits öffentlicher Straßen gilt das Gesetz nicht. Ein Arbeitsgerät nur bei bestimmungsgemäßer Verwendung; vor dem Stichtag einer Regel `offen`. -/
theorem ausnahmen_faelle :
    let t : Datum := ⟨2026, 12, 27⟩
    ausgenommen (.langsam 10) t = .ja ∧ ausgenommen (.langsam 11) t = .nein ∧
    gegenausnahmen (.langsam 10) t = some [.abs5, .p37abs1, .p37a] ∧ gegenausnahmen (.langsam 11) t = some [] ∧
    ausgenommen (.elektrofahrrad 250 25 false) t = .ja ∧ ausgenommen (.elektrofahrrad 251 25 false) t = .nein ∧
    ausgenommen (.elektrofahrrad 250 26 false) t = .nein ∧ ausgenommen (.elektrofahrrad 250 25 true) t = .nein ∧
    ausgenommen (.eroller StVO.Geltungsbereich.grenzRoller) t = .ja ∧ ausgenommen (.eroller StVO.Geltungsbereich.grenzRoller) ⟨2026, 4, 30⟩ = .offen ∧
    ausgenommen (.arbeitsgeraet .ueberquert .ja) t = .ja ∧ ausgenommen (.arbeitsgeraet .sonstige .ja) t = .nein ∧
    ausgenommen (.arbeitsgeraet .ueberquert .nein) t = .nein ∧ ausgenommen (.arbeitsgeraet .ueberquert .offen) t = .offen ∧
    ausgenommen (.motorsport true true) t = .ja ∧ ausgenommen (.motorsport false true) t = .nein ∧
    ausgenommen (.anhaengerNichtZugelassen true) t = .ja ∧ ausgenommen .heeresfahrzeug t = .ja ∧ gegenausnahmen .heeresfahrzeug t = some [.p22, .p37, .p38] ∧
    fsgGilt true .keiner t = .ja ∧ fsgGilt false .keiner t = .nein ∧ fsgGilt true (.langsam 8) t = .nein ∧
    ausgenommen (.langsam 8) ⟨2013, 1, 18⟩ = .offen ∧ ausgenommen (.langsam 8) ⟨2013, 1, 19⟩ = .ja ∧ gegenausnahmen (.langsam 8) ⟨2013, 1, 18⟩ = none ∧
    ausgenommen (.elektrofahrrad 250 25 false) ⟨2026, 9, 30⟩ = .offen ∧ ausgenommen (.elektrofahrrad 250 25 false) ⟨2026, 10, 1⟩ = .ja ∧
    fsgGilt false .keiner ⟨2013, 1, 18⟩ = .offen ∧ fsgGilt true .keiner ⟨2013, 1, 19⟩ = .ja ∧ gegenausnahmen (.langsam 8) ⟨2013, 1, 19⟩ = some [.abs5, .p37abs1, .p37a] := by
  decide

/-! ## Feuerwehr, Rettung, Polizei (§ 1 Abs 3 Satz 2 ff) -/

/-- § 1 Abs 3 Satz 2: Darf ein Feuerwehrfahrzeug (§ 2 Abs 1 Z 28 KFG) mit Klasse B und Feuerwehrführerschein gelenkt werden? Der Satz nennt keine Gewichtsgrenze.
    * @key 10012723/p1/abs3/satz2 -/
def mitFeuerwehrfuehrerschein (tag : Datum) (klasseB feuerwehrfuehrerschein feuerwehrfahrzeug : Bool) : Wertung :=
  seit stand2013 tag (Wertung.ofBool (klasseB && feuerwehrfuehrerschein && feuerwehrfahrzeug))

/-- § 1 Abs 3 Satz 3: Darf ein anderer als leichter Feuerwehr-Anhänger mit einem Zugfahrzeug der Klasse C(C1) oder D(D1) gezogen werden? Nötig sind die Klasse BE und ein Feuerwehrführerschein; ob das Zugfahrzeug
    gelenkt werden darf, ist gesondert zu prüfen.
    * @key 10012723/p1/abs3/satz3 -/
def feuerwehrAnhaenger (tag : Datum) (klasseBE feuerwehrfuehrerschein istFeuerwehranhaenger leicht : Bool) (zugfahrzeug : Klasse) : Wertung :=
  seit stand2013 tag (Wertung.ofBool (klasseBE && feuerwehrfuehrerschein && istFeuerwehranhaenger && !leicht && [Klasse.C, .C1, .D, .D1].contains zugfahrzeug))

theorem feuerwehrfuehrerschein :
    let t : Datum := ⟨2026, 12, 27⟩
    mitFeuerwehrfuehrerschein t true true true = .ja ∧ mitFeuerwehrfuehrerschein t true false true = .nein ∧ mitFeuerwehrfuehrerschein t false true true = .nein ∧
    mitFeuerwehrfuehrerschein t true true false = .nein ∧ feuerwehrAnhaenger t true true true false .C1 = .ja ∧ feuerwehrAnhaenger t false true true false .C1 = .nein ∧
    feuerwehrAnhaenger t true true true true .C1 = .nein ∧ feuerwehrAnhaenger t true true true false .B = .nein ∧
    mitFeuerwehrfuehrerschein ⟨2013, 1, 18⟩ true true true = .offen ∧ feuerwehrAnhaenger ⟨2013, 1, 18⟩ true true true false .C1 = .offen ∧
    mitFeuerwehrfuehrerschein ⟨2013, 1, 19⟩ true true true = .ja ∧ feuerwehrAnhaenger ⟨2013, 1, 19⟩ true true true false .C1 = .ja := by
  decide

/-- Die persönlichen Voraussetzungen des § 1 Abs 3 Satz 4: nicht in der Probezeit, interne Ausbildung und Prüfung, Bestätigung. -/
structure Einsatzlenker where
  klasseB : Bool
  inProbezeit : Bool
  ausbildungUndPruefung : Bool
  bestaetigung : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 3 Satz 4: Fahrzeuge der Feuerwehr oder Rettungs- und Krankentransportfahrzeuge bis 5 500 kg höchstzulässige Gesamtmasse (`einsatzfahrzeug`: Widmung liegt vor) mit Klasse B.
    * @key 10012723/p1/abs3/satz4
    * @key 10012723/p1/abs3/z1
    * @key 10012723/p1/abs3/z2
    * @key 10012723/p1/abs3/z3 -/
def mitFuenfeinhalbTonnen (tag : Datum) (l : Einsatzlenker) (einsatzfahrzeug : Bool) (gesamtmasseKg : Nat) : Wertung :=
  seit standAbs3 tag (Wertung.ofBool (einsatzfahrzeug && gesamtmasseKg ≤ 5500 && l.klasseB && !l.inProbezeit && l.ausbildungUndPruefung && l.bestaetigung))

theorem fuenfeinhalb_tonnen :
    let l : Einsatzlenker := ⟨true, false, true, true⟩
    let t : Datum := ⟨2026, 9, 1⟩
    mitFuenfeinhalbTonnen t l true 5500 = .ja ∧ mitFuenfeinhalbTonnen t l true 5501 = .nein ∧ mitFuenfeinhalbTonnen t l false 4000 = .nein ∧
    mitFuenfeinhalbTonnen t { l with inProbezeit := true } true 4000 = .nein ∧ mitFuenfeinhalbTonnen t { l with ausbildungUndPruefung := false } true 4000 = .nein ∧
    mitFuenfeinhalbTonnen t { l with bestaetigung := false } true 4000 = .nein ∧ mitFuenfeinhalbTonnen t { l with klasseB := false } true 4000 = .nein ∧
    mitFuenfeinhalbTonnen ⟨2026, 8, 31⟩ l true 4000 = .offen := by
  decide

/-- § 1 Abs 3 Schlussteil Satz 1 bis 3: Welcher Anhänger darf dabei mit? Ein leichter jedenfalls; ein anderer, wenn die Kombination höchstens 5 500 kg wiegt; mit der Klasse BE auch bei einem Zugfahrzeug bis
    5 500 kg ein Anhänger bis 3 500 kg.
    * @key 10012723/p1/abs3/s1/satz1
    * @key 10012723/p1/abs3/s1/satz2
    * @key 10012723/p1/abs3/s1/satz3 -/
def anhaengerBisFuenfeinhalb (tag : Datum) (leicht klasseBE : Bool) (zugfahrzeugKg anhaengerKg kombinationKg : Nat) : Wertung :=
  seit standAnhaenger tag (Wertung.ofBool (leicht || kombinationKg ≤ 5500 || (klasseBE && zugfahrzeugKg ≤ 5500 && anhaengerKg ≤ 3500)))

theorem anhaenger_grenzen :
    let t : Datum := ⟨2017, 7, 1⟩
    anhaengerBisFuenfeinhalb t false false 3000 2500 5500 = .ja ∧ anhaengerBisFuenfeinhalb t false false 3000 2501 5501 = .nein ∧
    anhaengerBisFuenfeinhalb t true false 5500 700 6200 = .ja ∧ anhaengerBisFuenfeinhalb t false true 5500 3500 9000 = .ja ∧
    anhaengerBisFuenfeinhalb t false true 5500 3501 9001 = .nein ∧ anhaengerBisFuenfeinhalb t false true 5501 3500 9001 = .nein ∧
    anhaengerBisFuenfeinhalb ⟨2017, 6, 30⟩ true false 3000 500 3500 = .offen := by
  decide

/-- Das zu lenkende Fahrzeug nach § 1 Abs 3 Schlussteil Satz 4. -/
inductive Dienstfahrzeug where
  /-- Fahrzeug des öffentlichen Sicherheitsdienstes. -/
  | sicherheitsdienst
  /-- Fahrzeug der Justizwache für den Strafvollzug. -/
  | justizwache
  | anderes
  deriving DecidableEq, Repr

/-- Das Ministerium, das die Bestätigung ausgestellt hat. -/
inductive Ministerium where
  | inneres
  | justiz
  deriving DecidableEq, Repr

/-- Passt die Bestätigung zum Fahrzeug? (Innenministerium: Sicherheitsdienst; Justizministerium: Justizwache.) -/
def passtBestaetigung : Dienstfahrzeug → Option Ministerium → Bool
  | .sicherheitsdienst, some .inneres => true
  | .justizwache, some .justiz => true
  | _, _ => false

/-- § 1 Abs 3 Schlussteil Satz 4: Fahrzeuge des öffentlichen Sicherheitsdienstes und der Justizwache für den Strafvollzug bis 5 500 kg mit Klasse B, wenn die besondere Art und Aufgabenstellung der
    Fahrzeuge das begründet (`begruendet`, Wertung) und die passende Bestätigung vorliegt (`bestaetigung`: `none`, wenn es keine gibt). Vor dem 1. September 2026 `offen`.
    * @key 10012723/p1/abs3/s1/satz4 -/
def sicherheitsdienst (tag : Datum) (klasseB : Bool) (fahrzeug : Dienstfahrzeug) (bestaetigung : Option Ministerium) (gesamtmasseKg : Nat) (begruendet : Wertung) : Wertung :=
  seit standAbs3 tag (if klasseB && passtBestaetigung fahrzeug bestaetigung && gesamtmasseKg ≤ 5500 then begruendet else .nein)

theorem sicherheitsdienst_grenzen :
    let t : Datum := ⟨2026, 9, 1⟩
    sicherheitsdienst t true .sicherheitsdienst (some .inneres) 5500 .ja = .ja ∧ sicherheitsdienst t true .justizwache (some .justiz) 5500 .ja = .ja ∧
    sicherheitsdienst t true .justizwache (some .inneres) 5000 .ja = .nein ∧ sicherheitsdienst t true .sicherheitsdienst (some .justiz) 5000 .ja = .nein ∧
    sicherheitsdienst t true .anderes (some .inneres) 5000 .ja = .nein ∧ sicherheitsdienst t true .sicherheitsdienst (some .inneres) 5501 .ja = .nein ∧
    sicherheitsdienst t true .sicherheitsdienst (some .inneres) 5000 .offen = .offen ∧ sicherheitsdienst t true .sicherheitsdienst none 5000 .ja = .nein ∧
    sicherheitsdienst t false .sicherheitsdienst (some .inneres) 5000 .ja = .nein ∧
    sicherheitsdienst ⟨2026, 8, 31⟩ true .sicherheitsdienst (some .inneres) 5000 .ja = .offen := by
  decide

/-! ## EWR-Führerschein (Abs 4) und langsame Fahrzeuge (Abs 5) -/

/-- § 1 Abs 4 Satz 2 und 3 mit § 6 Abs 1: Genügt das Alter für das Lenken mit einer EWR-Lenkberechtigung? Bei Klasse B genügen 17 Jahre. `ausnahmen` sind die Angaben, die das Mindestalter herabsetzen
    (`Mindestalter.Ausnahmen`: etwa zwei Jahre A2 bei Klasse A, Qualifikation bei C, CE, D, DE, Beschränkung auf landwirtschaftliche Fahrzeuge bei F); `none` heißt, sie sind nicht bekannt: Dann ist
    `ja` ab dem Mindestalter ohne Ausnahmen, `nein` unter dem mit allen Ausnahmen, dazwischen `offen`. Die Dreiradvariante der Klasse A (21 Jahre, über 15 kW) unterscheidet `Klassen.Klasse` nicht.
    * @key 10012723/p1/abs4/satz2
    * @key 10012723/p1/abs4/satz3 -/
def alterEwr (k : Klasse) (alter : Nat) (ausnahmen : Option Mindestalter.Ausnahmen) : Wertung :=
  if k = .B then Wertung.ofBool (17 ≤ alter)
  else match ausnahmen with
    | some a => Wertung.ofBool (Mindestalter.alterGenuegt (Klassen.zuAlterklasse k) alter a)
    | none =>
      if Mindestalter.alterGenuegt (Klassen.zuAlterklasse k) alter Mindestalter.standard then .ja
      else if Mindestalter.alterGenuegt (Klassen.zuAlterklasse k) alter ⟨true, true, true, true⟩ then .offen
      else .nein

/-- § 1 Abs 4 Satz 1 bis 3 und 5: Darf mit einer im EWR-Staat erteilten gültigen Berechtigung gelenkt werden? Nur ab dem Mindestalter. Für Nicht-EWR-Berechtigungen gilt § 23 (`FSG/AuslaendischerFuehrerschein23`): `offen`.
    Vor dem 1. März 2017 `offen`.
    * @key 10012723/p1/abs4/satz1
    * @key 10012723/p1/abs4/satz5 -/
def auslandsberechtigung (tag : Datum) (ewr : Bool) (k : Klasse) (alter : Nat) (ausnahmen : Option Mindestalter.Ausnahmen) : Wertung :=
  seit standMindestalter tag (if ewr then alterEwr k alter ausnahmen else .offen)

/-- § 1 Abs 4 Satz 4: Eine EWR-Berechtigung gilt als österreichische, wenn der Wohnsitz nach Österreich verlegt wird oder solange er hier ist. Vor dem 19. Jänner 2013 `offen`.
    * @key 10012723/p1/abs4/satz4 -/
def giltAlsOesterreichisch (tag : Datum) (ewr wohnsitzInOesterreich : Bool) : Wertung := seit stand2013 tag (Wertung.ofBool (ewr && wohnsitzInOesterreich))

/-- Klasse B ab 17; A2 ab 18. Klasse A mit 22 nach zwei Jahren A2: ja, ohne diese Angabe offen; C mit 18 mit Qualifikation: ja, ohne: nein, ohne Angabe offen. -/
theorem ewr_alter :
    let t : Datum := ⟨2026, 12, 27⟩
    auslandsberechtigung t true .B 17 none = .ja ∧ auslandsberechtigung t true .B 16 none = .nein ∧ auslandsberechtigung t false .B 30 none = .offen ∧
    auslandsberechtigung t true .A2 18 none = .ja ∧ auslandsberechtigung t true .A2 17 none = .nein ∧
    auslandsberechtigung t true .A 22 (some { vorbesitzA2ZweiJahre := true }) = .ja ∧ auslandsberechtigung t true .A 22 (some Mindestalter.standard) = .nein ∧
    auslandsberechtigung t true .A 22 none = .offen ∧ auslandsberechtigung t true .A 24 none = .ja ∧ auslandsberechtigung t true .A 19 none = .nein ∧
    auslandsberechtigung t true .C 18 (some { qualifikationCD := true }) = .ja ∧ auslandsberechtigung t true .C 18 (some Mindestalter.standard) = .nein ∧
    auslandsberechtigung t true .C 18 none = .offen ∧ auslandsberechtigung t true .D 20 none = .nein ∧ auslandsberechtigung t true .D 21 none = .offen ∧
    auslandsberechtigung t true .F 16 none = .offen ∧ auslandsberechtigung t true .F 15 none = .nein ∧
    auslandsberechtigung ⟨2017, 2, 28⟩ true .B 30 none = .offen ∧
    giltAlsOesterreichisch t true true = .ja ∧ giltAlsOesterreichisch t true false = .nein ∧ giltAlsOesterreichisch t false true = .nein ∧
    giltAlsOesterreichisch ⟨2013, 1, 18⟩ true true = .offen ∧ giltAlsOesterreichisch ⟨2013, 1, 19⟩ true true = .ja := by
  decide

/-- § 1 Abs 5 (Rechnung in `Klassen.ohneLenkberechtigungErlaubt`): bis 10 km/h ohne Lenkberechtigung, aber erst ab 16.
    * @key 10012723/p1/abs5/satz1
    * @key 10012723/p1/abs5/satz2 -/
theorem langsam_ab_sechzehn :
    Klassen.ohneLenkberechtigungErlaubt 10 16 = true ∧ Klassen.ohneLenkberechtigungErlaubt 11 16 = false ∧ Klassen.ohneLenkberechtigungErlaubt 10 15 = false :=
  Klassen.ohne_lenkberechtigung_grenze

/-- E-Scooter am 1. Mai 2026 selbst schon nach neuem Recht; Feuerwehr-Anhänger mit jedem der vier Zugfahrzeuge. -/
theorem stichtag_und_zugfahrzeuge :
    let t : Datum := ⟨2026, 12, 27⟩
    ausgenommen (.eroller StVO.Geltungsbereich.grenzRoller) ⟨2026, 5, 1⟩ = .ja ∧
    feuerwehrAnhaenger t true true true false .C = .ja ∧ feuerwehrAnhaenger t true true true false .D = .ja ∧
    feuerwehrAnhaenger t true true true false .D1 = .ja := by
  decide

/-! ## Nicht gerechnet

@nicht-modelliert 10012723/p1/abs2: Geschlechtsneutrale Bezeichnungen
@nicht-modelliert 10012723/p1/abs3/satz1: Grundsatz der Lenkberechtigung, gerechnet in `FSG.Klassen` (`deckt`, `deckt_zug`)
@nicht-modelliert 10012723/p1/abs5/satz3: Anmerkung zum aufgehobenen Abs 6
-/

end AustrianLawLean.FSG.Geltung1
