import AustrianLawLean.FSG.Klassen
import AustrianLawLean.StVO.Geltungsbereich

/-!
# Für wen und was das Führerscheingesetz nicht gilt; Feuerwehr, Rettung, Polizei; EWR-Führerschein (§ 1 FSG)

Ausgenommen vom Führerscheingesetz heißt nicht „alles erlaubt“: Bei Z 1 und Z 6 gelten einzelne Bestimmungen weiter, und StVO und Alkoholgrenzen der StVO gelten auch für E-Bike und E-Scooter.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 1 FSG: `NOR40277397`, Gesetzesnummer `10012723`. Z 5a gilt ab 1. Mai 2026
(§ 43 Abs 35 Z 2 FSG); davor antwortet das Modell zu E-Scootern `offen`.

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

## Nicht modelliert

* Der Feuerwehrführerschein (§ 32a), die Regeln der EWR-Staaten und Drittstaatsführerscheine (§ 23, spätere Pakete).
* Die Bestimmungen, die trotz Ausnahme gelten (§§ 22, 37, 37a, 38), selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 FSG (Geltungsbereich und Ausnahmen, Feuerwehr, Rettung, Polizei, EWR-Führerschein) | `ausnahmen_faelle`, `feuerwehrfuehrerschein`, `fuenfeinhalb_tonnen`, `anhaenger_grenzen`, `ewr_alter`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Geltung1

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FSG.Klassen (Klasse)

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
  /-- Z 2: Transportkarren, selbstfahrende Arbeitsmaschine, Anhänger-Arbeitsmaschine oder Sonderkraftfahrzeug auf dieser Fahrt. -/
  | arbeitsgeraet (fahrt : Arbeitsfahrt)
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

/-- § 1 Abs 1a: Ist der Fall vom Führerscheingesetz ausgenommen (am Tag `tag`)? E-Scooter vor dem 1. Mai 2026 sind `offen` (frühere Fassung nicht gelesen).
    * @key 10012723/p1/abs1a/satz1
    * @key 10012723/p1/abs1a/z1
    * @key 10012723/p1/abs1a/z2
    * @key 10012723/p1/abs1a/z3
    * @key 10012723/p1/abs1a/z4
    * @key 10012723/p1/abs1a/z5
    * @key 10012723/p1/abs1a/z5a
    * @key 10012723/p1/abs1a/z6 -/
def ausgenommen (f : Fall) (tag : Datum) : Wertung :=
  match f with
  | .langsam v => Wertung.ofBool (v ≤ 10)
  | .arbeitsgeraet fahrt => Wertung.ofBool (fahrt != .sonstige)
  | .motorsport g w => Wertung.ofBool (g && w)
  | .anhaengerNichtZugelassen d => Wertung.ofBool d
  | .elektrofahrrad w v l1eB => Wertung.ofBool (w ≤ 250 && v ≤ 25 && !l1eB)
  | .eroller r =>
    if tag.lt ⟨2026, 5, 1⟩ then .offen else Wertung.ofBool (StVO.Geltungsbereich.istEScooter tag r)
  | .heeresfahrzeug => .ja
  | .keiner => .nein

/-- § 1 Abs 1: Gilt das Führerscheingesetz für das Lenken oder Ziehen? Nur auf Straßen mit öffentlichem Verkehr, und nicht für die Fälle des Abs 1a.
    * @key 10012723/p1/abs1 -/
def fsgGilt (oeffentlicheStrasse : Bool) (f : Fall) (tag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool oeffentlicheStrasse) (ausgenommen f tag).nicht

/-- Die Bestimmungen, denen ausgenommene Fahrzeuge trotzdem unterliegen (Z 1 und Z 6). -/
inductive Gilt where
  | abs5
  | p37abs1
  | p37a
  | p22
  | p37
  | p38
  deriving DecidableEq, Repr

/-- § 1 Abs 1a Z 1 und Z 6: Die Gegenausnahmen.
    * @key 10012723/p1/abs1a/z1
    * @key 10012723/p1/abs1a/z6 -/
def gegenausnahmen : Fall → List Gilt
  | .langsam v => if v ≤ 10 then [.abs5, .p37abs1, .p37a] else []
  | .heeresfahrzeug => [.p22, .p37, .p38]
  | _ => []

/-- Grenzfälle: 10 km/h ausgenommen (mit Gegenausnahmen), 11 km/h nicht; E-Bike 250 Watt und 25 km/h ausgenommen, 251 Watt, 26 km/h oder L1e-B nicht; E-Scooter ab 1. Mai 2026 nach § 2 Abs 1 Z 22a StVO, davor
    offen; Heeresfahrzeug ausgenommen, aber §§ 22, 37, 38 gelten; abseits öffentlicher Straßen gilt das Gesetz nicht. -/
theorem ausnahmen_faelle :
    let t : Datum := ⟨2026, 12, 27⟩
    ausgenommen (.langsam 10) t = .ja ∧ ausgenommen (.langsam 11) t = .nein ∧
    gegenausnahmen (.langsam 10) = [.abs5, .p37abs1, .p37a] ∧ gegenausnahmen (.langsam 11) = [] ∧
    ausgenommen (.elektrofahrrad 250 25 false) t = .ja ∧ ausgenommen (.elektrofahrrad 251 25 false) t = .nein ∧
    ausgenommen (.elektrofahrrad 250 26 false) t = .nein ∧ ausgenommen (.elektrofahrrad 250 25 true) t = .nein ∧
    ausgenommen (.eroller StVO.Geltungsbereich.grenzRoller) t = .ja ∧ ausgenommen (.eroller StVO.Geltungsbereich.grenzRoller) ⟨2026, 4, 30⟩ = .offen ∧
    ausgenommen (.arbeitsgeraet .ueberquert) t = .ja ∧ ausgenommen (.arbeitsgeraet .sonstige) t = .nein ∧
    ausgenommen (.motorsport true true) t = .ja ∧ ausgenommen (.motorsport false true) t = .nein ∧
    ausgenommen (.anhaengerNichtZugelassen true) t = .ja ∧ ausgenommen .heeresfahrzeug t = .ja ∧ gegenausnahmen .heeresfahrzeug = [.p22, .p37, .p38] ∧
    fsgGilt true .keiner t = .ja ∧ fsgGilt false .keiner t = .nein ∧ fsgGilt true (.langsam 8) t = .nein := by
  decide

/-! ## Feuerwehr, Rettung, Polizei (§ 1 Abs 3 Satz 2 ff) -/

/-- § 1 Abs 3 Satz 2: Darf ein Feuerwehrfahrzeug (§ 2 Abs 1 Z 28 KFG) mit Klasse B und Feuerwehrführerschein gelenkt werden? Der Satz nennt keine Gewichtsgrenze.
    * @key 10012723/p1/abs3/satz2 -/
def mitFeuerwehrfuehrerschein (klasseB feuerwehrfuehrerschein feuerwehrfahrzeug : Bool) : Bool :=
  klasseB && feuerwehrfuehrerschein && feuerwehrfahrzeug

/-- § 1 Abs 3 Satz 3: Darf ein anderer als leichter Feuerwehr-Anhänger mit einem Zugfahrzeug der Klasse C(C1) oder D(D1) gezogen werden? Nötig sind die Klasse BE und ein Feuerwehrführerschein; ob das Zugfahrzeug
    gelenkt werden darf, ist gesondert zu prüfen.
    * @key 10012723/p1/abs3/satz3 -/
def feuerwehrAnhaenger (klasseBE feuerwehrfuehrerschein istFeuerwehranhaenger leicht : Bool) (zugfahrzeug : Klasse) : Bool :=
  klasseBE && feuerwehrfuehrerschein && istFeuerwehranhaenger && !leicht && [Klasse.C, .C1, .D, .D1].contains zugfahrzeug

theorem feuerwehrfuehrerschein :
    mitFeuerwehrfuehrerschein true true true = true ∧ mitFeuerwehrfuehrerschein true false true = false ∧ mitFeuerwehrfuehrerschein false true true = false ∧
    mitFeuerwehrfuehrerschein true true false = false ∧ feuerwehrAnhaenger true true true false .C1 = true ∧ feuerwehrAnhaenger false true true false .C1 = false ∧
    feuerwehrAnhaenger true true true true .C1 = false ∧ feuerwehrAnhaenger true true true false .B = false := by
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
def mitFuenfeinhalbTonnen (l : Einsatzlenker) (einsatzfahrzeug : Bool) (gesamtmasseKg : Nat) : Bool :=
  einsatzfahrzeug && gesamtmasseKg ≤ 5500 && l.klasseB && !l.inProbezeit && l.ausbildungUndPruefung && l.bestaetigung

theorem fuenfeinhalb_tonnen :
    let l : Einsatzlenker := ⟨true, false, true, true⟩
    mitFuenfeinhalbTonnen l true 5500 = true ∧ mitFuenfeinhalbTonnen l true 5501 = false ∧ mitFuenfeinhalbTonnen l false 4000 = false ∧
    mitFuenfeinhalbTonnen { l with inProbezeit := true } true 4000 = false ∧ mitFuenfeinhalbTonnen { l with ausbildungUndPruefung := false } true 4000 = false ∧
    mitFuenfeinhalbTonnen { l with bestaetigung := false } true 4000 = false ∧ mitFuenfeinhalbTonnen { l with klasseB := false } true 4000 = false := by
  decide

/-- § 1 Abs 3 Schlussteil Satz 1 bis 3: Welcher Anhänger darf dabei mit? Ein leichter jedenfalls; ein anderer, wenn die Kombination höchstens 5 500 kg wiegt; mit der Klasse BE auch bei einem Zugfahrzeug bis
    5 500 kg ein Anhänger bis 3 500 kg.
    * @key 10012723/p1/abs3/s1/satz1
    * @key 10012723/p1/abs3/s1/satz2
    * @key 10012723/p1/abs3/s1/satz3 -/
def anhaengerBisFuenfeinhalb (leicht klasseBE : Bool) (zugfahrzeugKg anhaengerKg kombinationKg : Nat) : Bool :=
  leicht || kombinationKg ≤ 5500 || (klasseBE && zugfahrzeugKg ≤ 5500 && anhaengerKg ≤ 3500)

theorem anhaenger_grenzen :
    anhaengerBisFuenfeinhalb false false 3000 2500 5500 = true ∧ anhaengerBisFuenfeinhalb false false 3000 2501 5501 = false ∧
    anhaengerBisFuenfeinhalb true false 5500 700 6200 = true ∧ anhaengerBisFuenfeinhalb false true 5500 3500 9000 = true ∧
    anhaengerBisFuenfeinhalb false true 5500 3501 9001 = false ∧ anhaengerBisFuenfeinhalb false true 5501 3500 9001 = false := by
  decide

/-- § 1 Abs 3 Schlussteil Satz 4: Fahrzeuge des öffentlichen Sicherheitsdienstes und der Justizwache bis 5 500 kg mit Klasse B, wenn die Art der Fahrzeuge das begründet (`begruendet`, Wertung) und eine
    Bestätigung des Innen- oder Justizministeriums vorliegt.
    * @key 10012723/p1/abs3/s1/satz4 -/
def sicherheitsdienst (klasseB bestaetigung : Bool) (gesamtmasseKg : Nat) (begruendet : Wertung) : Wertung :=
  if klasseB && bestaetigung && gesamtmasseKg ≤ 5500 then begruendet else .nein

theorem sicherheitsdienst_grenzen :
    sicherheitsdienst true true 5500 .ja = .ja ∧ sicherheitsdienst true true 5501 .ja = .nein ∧ sicherheitsdienst true true 5000 .offen = .offen ∧
    sicherheitsdienst true false 5000 .ja = .nein ∧ sicherheitsdienst false true 5000 .ja = .nein := by
  decide

/-! ## EWR-Führerschein (Abs 4) und langsame Fahrzeuge (Abs 5) -/

/-- § 1 Abs 4 Satz 2 und 3: Das Mindestalter für das Lenken mit einer EWR-Lenkberechtigung: das des § 6 Abs 1, bei Klasse B 17 Jahre.
    * @key 10012723/p1/abs4/satz2
    * @key 10012723/p1/abs4/satz3 -/
def mindestalterEwr (k : Klasse) : Nat :=
  if k = .B then 17 else Mindestalter.mindestalter (Klassen.zuAlterklasse k) Mindestalter.standard

/-- § 1 Abs 4 Satz 1 bis 3 und 5: Darf mit einer im EWR-Staat erteilten gültigen Berechtigung gelenkt werden? Nur ab dem Mindestalter. Für Nicht-EWR-Berechtigungen gilt § 23 (Paket 4): `offen`.
    * @key 10012723/p1/abs4/satz1
    * @key 10012723/p1/abs4/satz5 -/
def auslandsberechtigung (ewr : Bool) (k : Klasse) (alter : Nat) : Wertung :=
  if ewr then Wertung.ofBool (mindestalterEwr k ≤ alter) else .offen

/-- § 1 Abs 4 Satz 4: Eine EWR-Berechtigung gilt als österreichische, wenn der Wohnsitz nach Österreich verlegt wird oder solange er hier ist.
    * @key 10012723/p1/abs4/satz4 -/
def giltAlsOesterreichisch (ewr wohnsitzInOesterreich : Bool) : Bool := ewr && wohnsitzInOesterreich

theorem ewr_alter :
    auslandsberechtigung true .B 17 = .ja ∧ auslandsberechtigung true .B 16 = .nein ∧ auslandsberechtigung false .B 30 = .offen ∧
    auslandsberechtigung true .A2 18 = .ja ∧ auslandsberechtigung true .A2 17 = .nein ∧
    giltAlsOesterreichisch true true = true ∧ giltAlsOesterreichisch true false = false ∧ giltAlsOesterreichisch false true = false := by
  decide

/-- § 1 Abs 5 (Rechnung in `Klassen.ohneLenkberechtigungErlaubt`): bis 10 km/h ohne Lenkberechtigung, aber erst ab 16.
    * @key 10012723/p1/abs5/satz1
    * @key 10012723/p1/abs5/satz2 -/
theorem langsam_ab_sechzehn :
    Klassen.ohneLenkberechtigungErlaubt 10 16 = true ∧ Klassen.ohneLenkberechtigungErlaubt 11 16 = false ∧ Klassen.ohneLenkberechtigungErlaubt 10 15 = false :=
  Klassen.ohne_lenkberechtigung_grenze

/-- E-Scooter am 1. Mai 2026 selbst schon nach neuem Recht; Feuerwehr-Anhänger mit jedem der vier Zugfahrzeuge. -/
theorem stichtag_und_zugfahrzeuge :
    ausgenommen (.eroller StVO.Geltungsbereich.grenzRoller) ⟨2026, 5, 1⟩ = .ja ∧
    feuerwehrAnhaenger true true true false .C = true ∧ feuerwehrAnhaenger true true true false .D = true ∧
    feuerwehrAnhaenger true true true false .D1 = true := by
  decide

/-! ## Nicht gerechnet

@nicht-modelliert 10012723/p1/abs2: Geschlechtsneutrale Bezeichnungen
@nicht-modelliert 10012723/p1/abs3/satz1: Grundsatz der Lenkberechtigung, gerechnet in `FSG.Klassen` (`deckt`, `deckt_zug`)
@nicht-modelliert 10012723/p1/abs5/satz3: Anmerkung zum aufgehobenen Abs 6
-/

end AustrianLawLean.FSG.Geltung1
