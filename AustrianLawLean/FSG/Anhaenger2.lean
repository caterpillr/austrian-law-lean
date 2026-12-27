import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Erteilung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anhänger, BE ohne Fahrprüfung des Zugfahrzeugs und Voraussetzungsklassen (§ 2 Abs 2 bis 4, § 3 Abs 1a FSG)

Welchen Anhänger darf man mit welcher Klasse ziehen? Und wann kann man BE, C oder D überhaupt bekommen? „Von Abs 2 nicht gedeckt“ heißt nicht „verboten“: Die Klassen BE, C1E, CE, D1E und DE decken Züge
eigens (`FSG.Klassen.deckt_zug`).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 2 FSG: `NOR40277331`, § 3 FSG: `NOR40277332`, Gesetzesnummer `10012723`.

Außerdem zitiert, ohne den Paragraphen abzudecken: ‚Leichter Anhänger‘ heißt nach § 2 Z 2 KFG 1967 (`NOR40277000`,
Gesetzesnummer 10011384): höchstes zulässiges Gesamtgewicht nicht mehr als 750 kg.

§ 2 Abs 2 FSG (Auszug): „1. Klassen AM, A1, A2, A: ein Anhänger gemäß § 104 Abs. 5 KFG 1967; 2. mit einem Zugfahrzeug der Klasse B: a) einen leichten Anhänger, b) falls bei der Genehmigung der Fahrzeuge
nichts anderes festgelegt worden ist einen anderen als leichten Anhänger, sofern die höchste zulässige Gesamtmasse der Fahrzeugkombination 3500 kg nicht übersteigt, c) […] mehr als 3500 kg aber nicht mehr
als 4250 kg beträgt; zum Ziehen solcher Anhänger ist die Absolvierung einer theoretischen und praktischen Ausbildung im Ausmaß von insgesamt sieben Unterrichtseinheiten erforderlich; 3. Klassen C1, C, D1
und D: leichte Anhänger; 4. Klasse F: in Verbindung mit einem in Abs. 1 Z 15 lit. a, b oder d genannten Zugfahrzeug: alle Anhänger; […] lit. c und g genannten Zugfahrzeug: Anhänger mit einer höchst
zulässigen Gesamtmasse von nicht mehr als 3 500 kg.“

§ 2 Abs 3 Z 9 FSG (Auszug): Wer „seit mindestens drei Jahren im Besitz einer gültigen Lenkberechtigung für die Klassen B und F“ ist, „darf eine Lenkberechtigung für die Klasse BE erteilt werden, wenn“
glaubhaft ist, dass auch andere als leichte Anhänger gezogen wurden, keine gesundheitlichen Bedenken bestehen und die praktische Fahrprüfung bestanden ist.

§ 3 Abs 1a FSG: „Eine Lenkberechtigung für die Klassen C1, C, D1 und/oder D darf nur erteilt werden, wenn der Antragsteller im Besitz der Lenkberechtigung für die Klasse B ist. Eine Lenkberechtigung für
die Klassen BE, C1E, CE, D1E und/oder DE darf nur erteilt werden, wenn der Führerscheinwerber bereits im Besitz der Klassen B, C1, C, D1 und/oder D ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Befund:** Mit dem B-Führerschein darf man nicht jeden Anhänger ziehen: Ein schwererer als 750 kg nur bis 3 500 kg Kombination, mit sieben Unterrichtseinheiten bis 4 250 kg (`anhaenger_klasse_b`).

## Rechtsprechung

Zu § 2 Abs 2 bis 4 wurde nur die in `FSG.Klassen` genannte VwGH-Rechtsprechung ausgewertet (VwGH 99/03/0001 zur Fassung von 1999).

## Annahmen

1. § 3 Abs 1a ist in `FSG.Erteilung.vorbesitzErfuellt` gerechnet (dort die Lesart der zugehörigen Grundklasse); hier steht nur die Anwendung.

## Nicht modelliert

* Die Anhängerarten des § 104 Abs 5 KFG (Motorräder), die Verordnung nach § 2 Abs 5 und das Gebührenrecht.
* Ob ein Staat die nur beschränkt geltenden Berechtigungen anerkennt (Abs 4): Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 2 bis 4, 3 Abs 1a FSG (Anhänger, BE-Erteilung, Voraussetzungsklassen) | `anhaenger_klasse_b`, `anhaenger_uebrige_klassen`, `be_ohne_ausbildung`, `voraussetzungsklassen`, `ausland_offen`, `dreirad_mit_b_ab_21`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Anhaenger2

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FSG.Klassen (Klasse Berechtigung)

/-! ## Anhänger (§ 2 Abs 2) -/

/-- § 2 Z 2 KFG: leichter Anhänger bis 750 kg höchstes zulässiges Gesamtgewicht. -/
def leichterAnhaenger (gesamtmasseKg : Nat) : Bool := gesamtmasseKg ≤ 750

/-- § 2 Abs 2 Z 2 lit a bis c (Zugfahrzeug der Klasse B). `genehmigungAnders`: Bei der Genehmigung der Fahrzeuge ist etwas anderes festgelegt (nur lit b und c). Die Massenrechnung ist
    `Klassen.abs2Z2Gedeckt`.
    * @key 10012723/p2/abs2/z2
    * @key 10012723/p2/abs2/lita
    * @key 10012723/p2/abs2/litb
    * @key 10012723/p2/abs2/litc -/
def mitKlasseB (anhaengerKg kombinationKg unterrichtseinheiten : Nat) (genehmigungAnders : Bool) : Bool :=
  if leichterAnhaenger anhaengerKg then true
  else !genehmigungAnders && Klassen.abs2Z2Gedeckt false kombinationKg unterrichtseinheiten

/-- Grenzen: 750 kg ist leicht (dann zählt die Kombination nicht), 751 kg nicht; Kombination 3500 kg ohne Ausbildung, 3501 kg nur mit sieben Einheiten, 4251 kg nie; ein anderer Genehmigungsvermerk schließt
    lit b und c aus, lit a nicht. -/
theorem anhaenger_klasse_b :
    mitKlasseB 750 4500 0 true = true ∧ mitKlasseB 751 3500 0 false = true ∧ mitKlasseB 751 3501 0 false = false ∧ mitKlasseB 751 3501 7 false = true ∧
    mitKlasseB 1300 4250 7 false = true ∧ mitKlasseB 1300 4251 7 false = false ∧ mitKlasseB 1300 4250 6 false = false ∧ mitKlasseB 1300 3000 7 true = false := by
  decide

/-- Zugfahrzeuge der Klasse F (§ 2 Abs 1 Z 15) in den Gruppen des Abs 2 Z 4. -/
inductive FZugfahrzeug where
  /-- lit a, b oder d: Zugmaschinen, Motorkarren, landwirtschaftliche selbstfahrende Arbeitsmaschinen. -/
  | zugmaschineMotorkarrenLandwirtschaft
  /-- lit c und g: selbstfahrende Arbeitsmaschinen und Sonderkraftfahrzeuge. -/
  | arbeitsmaschineOderSonderkfz
  /-- lit e und f (Transportkarren, Einachszugmaschinen): Abs 2 Z 4 nennt sie nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Z 1 und 3: Anhänger mit Motorrädern (ein Anhänger nach § 104 Abs 5 KFG) und mit C1, C, D1, D (nur leichte). `p104`: Der Anhänger entspricht § 104 Abs 5 KFG. Für die übrigen Klassen
    (B, F, BE, CE …) sagen diese Ziffern nichts (`offen`; B und F sind `mitKlasseB` und `mitKlasseF`).
    * @key 10012723/p2/abs2/satz1
    * @key 10012723/p2/abs2/z1
    * @key 10012723/p2/abs2/z3 -/
def mitAndererKlasse (k : Klasse) (p104 : Bool) (anhaengerKg anzahl : Nat) : Wertung :=
  match k with
  | .AM | .A1 | .A2 | .A => Wertung.ofBool (anzahl == 1 && p104)
  | .C1 | .C | .D1 | .D => Wertung.ofBool (leichterAnhaenger anhaengerKg)
  | _ => .offen

/-- § 2 Abs 2 Z 4: Klasse F.
    * @key 10012723/p2/abs2/z4 -/
def mitKlasseF (z : FZugfahrzeug) (anhaengerKg : Nat) : Bool :=
  match z with
  | .zugmaschineMotorkarrenLandwirtschaft => true
  | .arbeitsmaschineOderSonderkfz => anhaengerKg ≤ 3500
  | .sonstige => false

theorem anhaenger_uebrige_klassen :
    mitAndererKlasse .A2 true 100 1 = .ja ∧ mitAndererKlasse .A2 true 100 2 = .nein ∧ mitAndererKlasse .A false 100 1 = .nein ∧
    mitAndererKlasse .C false 750 1 = .ja ∧ mitAndererKlasse .C false 751 1 = .nein ∧ mitAndererKlasse .BE true 100 1 = .offen ∧
    mitKlasseF .zugmaschineMotorkarrenLandwirtschaft 20000 = true ∧ mitKlasseF .arbeitsmaschineOderSonderkfz 3500 = true ∧
    mitKlasseF .arbeitsmaschineOderSonderkfz 3501 = false ∧ mitKlasseF .sonstige 500 = false := by
  decide

/-! ## Klasse BE (§ 2 Abs 3 Z 9 und 10) -/

/-- § 2 Abs 3 Z 9: Darf BE mit B und F nach drei Jahren erteilt werden? `keineBedenken` (gesundheitliche Eignung) ist eine Wertung.
    * @key 10012723/p2/abs3/z9/satz1
    * @key 10012723/p2/abs3/z9/lita
    * @key 10012723/p2/abs3/z9/litb
    * @key 10012723/p2/abs3/z9/litc -/
def beAusBundF (monateBundF : Nat) (andereAlsLeichteGlaubhaft praktischePruefung : Bool) (keineBedenken : Wertung) : Wertung :=
  if 36 ≤ monateBundF && andereAlsLeichteGlaubhaft && praktischePruefung then keineBedenken else .nein

/-- § 2 Abs 3 Z 10: Wer B besitzt und den Code 96 eingetragen hat, braucht für BE keine Ausbildung in der Fahrschule (nur das).
    * @key 10012723/p2/abs3/z10 -/
def beOhneFahrschulausbildung (klasseB code96 : Bool) : Bool := klasseB && code96

theorem be_ohne_ausbildung :
    beAusBundF 36 true true .ja = .ja ∧ beAusBundF 35 true true .ja = .nein ∧ beAusBundF 36 false true .ja = .nein ∧ beAusBundF 36 true false .ja = .nein ∧
    beAusBundF 40 true true .offen = .offen ∧ beOhneFahrschulausbildung true true = true ∧ beOhneFahrschulausbildung true false = false := by
  decide

/-! ## Voraussetzungsklassen (§ 3 Abs 1a) -/

/-- § 3 Abs 1a: Ist die Vorbesitz-Voraussetzung erfüllt? Die Anwendung von `FSG.Erteilung.vorbesitzErfuellt` auf die angestrebte Klasse (Äquivalenzen des § 2 Abs 3 mitgerechnet). Die übrigen
    Voraussetzungen des § 3 sind gesondert zu prüfen.
    * @key 10012723/p3/abs1a/satz1
    * @key 10012723/p3/abs1a/satz2 -/
def vorbesitzNachAbs1a (angestrebt : Klasse) (besitz : List Klasse) : Bool := Erteilung.vorbesitzErfuellt besitz angestrebt

/-- Die Anwendung ist die Funktion der Erteilung. -/
theorem vorbesitzNachAbs1a_ist_erteilung (angestrebt : Klasse) (besitz : List Klasse) : vorbesitzNachAbs1a angestrebt besitz = Erteilung.vorbesitzErfuellt besitz angestrebt := rfl

/-- C setzt B voraus, CE die Klasse C (B allein genügt nicht); die Klasse C umfasst C1, also genügt sie für C1E. -/
theorem voraussetzungsklassen :
    vorbesitzNachAbs1a .C [.B] = true ∧ vorbesitzNachAbs1a .C [] = false ∧ vorbesitzNachAbs1a .BE [.B] = true ∧ vorbesitzNachAbs1a .CE [.C] = true ∧
    vorbesitzNachAbs1a .CE [.B] = false ∧ vorbesitzNachAbs1a .C1E [.C] = true ∧ vorbesitzNachAbs1a .D1E [.D] = true ∧ vorbesitzNachAbs1a .A [] = true := by
  decide

/-! ## Geltung außerhalb Österreichs (§ 2 Abs 4) und Dreirad mit B -/

/-- § 2 Abs 4: Gilt die Berechtigung in einem Staat? In Österreich ja; anderswo gelten die vier beschränkten Berechtigungen nur in anerkennenden Staaten (`anerkannt`, Eingabe); für die übrigen sagt Abs 4 nichts
    (`offen`).
    * @key 10012723/p2/abs4/satz1
    * @key 10012723/p2/abs4/z2
    * @key 10012723/p2/abs4/z3
    * @key 10012723/p2/abs4/z4 -/
def giltImStaat (b : Berechtigung) (inOesterreich : Bool) (anerkannt : Wertung) : Wertung :=
  if inOesterreich then .ja
  else if Klassen.nurInOesterreichBeschraenkt b then anerkannt
  else .offen

theorem ausland_offen :
    giltImStaat .klasseF true .offen = .ja ∧ giltImStaat .klasseF false .nein = .nein ∧ giltImStaat .dreiradMitB false .offen = .offen ∧
    giltImStaat .sonstige false .nein = .offen := by
  decide

/-- § 2 Abs 1 Z 5 lit b: Dreirädrige Kraftfahrzeuge mit Klasse B erst ab 21 Jahren.
    * @key 10012723/p2/abs1/z5/litb -/
def dreiradMitB (klasseB : Bool) (alter : Nat) : Bool := klasseB && 21 ≤ alter

theorem dreirad_mit_b_ab_21 : dreiradMitB true 21 = true ∧ dreiradMitB true 20 = false ∧ dreiradMitB false 30 = false := by
  decide

/-- § 3 Abs 1a an den übrigen E-Klassen; mit Klasse B sagen Abs 2 Z 1 und 3 nichts (`offen`). -/
theorem grundklassen_im_ganzen :
    vorbesitzNachAbs1a .C1E [.C1] = true ∧ vorbesitzNachAbs1a .D1E [.D1] = true ∧ vorbesitzNachAbs1a .DE [.D] = true ∧
    vorbesitzNachAbs1a .C1E [.B] = false ∧ vorbesitzNachAbs1a .DE [.B] = false ∧ vorbesitzNachAbs1a .D1E [] = false ∧
    mitAndererKlasse .B true 100 1 = .offen := by
  decide

/-! ## Nicht gerechnet

@nicht-modelliert 10012723/p2/abs1/satz1: Der Katalog der Klassen ist in `FSG.Klassen` abgebildet (`Klasse`)
@nicht-modelliert 10012723/p2/abs1/z1/satz1: gerechnet in `FSG.Klassen` (`inKlasse`)
@nicht-modelliert 10012723/p2/abs1/z1/lita: gerechnet in `FSG.Klassen` (`inKlasse`)
@nicht-modelliert 10012723/p2/abs1/z1/litb: gerechnet in `FSG.Klassen` (`inKlasse`)
@nicht-modelliert 10012723/p2/abs1/z2/satz1: gerechnet in `FSG.Klassen` (`inA1`)
@nicht-modelliert 10012723/p2/abs1/z2/lita: gerechnet in `FSG.Klassen` (`a1Motorrad`)
@nicht-modelliert 10012723/p2/abs1/z2/litb: gerechnet in `FSG.Klassen` (`inA1`)
@nicht-modelliert 10012723/p2/abs1/z3: gerechnet in `FSG.Klassen` (`inA2`)
@nicht-modelliert 10012723/p2/abs1/z4/satz1: gerechnet in `FSG.Klassen` (`inKlasse`)
@nicht-modelliert 10012723/p2/abs1/z4/lita: gerechnet in `FSG.Klassen` (`inKlasse`)
@nicht-modelliert 10012723/p2/abs1/z4/litb: gerechnet in `FSG.Klassen` (`inKlasse`)
@nicht-modelliert 10012723/p2/abs1/z5/satz1: gerechnet in `FSG.Klassen` (`inB`)
@nicht-modelliert 10012723/p2/abs1/z5/lita: gerechnet in `FSG.Klassen` (`inB`)
@nicht-modelliert 10012723/p2/abs1/z5/litc/satz1: gerechnet in `FSG.Klassen` (`a1MitB`)
@nicht-modelliert 10012723/p2/abs1/z5/litc/litaa: gerechnet in `FSG.Klassen` (`a1MitB`)
@nicht-modelliert 10012723/p2/abs1/z5/litc/litbb: gerechnet in `FSG.Klassen` (`a1MitB`)
@nicht-modelliert 10012723/p2/abs1/z5/litc/litcc: gerechnet in `FSG.Klassen` (`a1MitB`)
@nicht-modelliert 10012723/p2/abs1/z5/litc/litdd: gerechnet in `FSG.Klassen` (`a1MitB`)
@nicht-modelliert 10012723/p2/abs1/z6: gerechnet in `FSG.Klassen` (`inKlasseE`), ohne den Genehmigungsvorbehalt
@nicht-modelliert 10012723/p2/abs1/z7: gerechnet in `FSG.Klassen` (`inC1`)
@nicht-modelliert 10012723/p2/abs1/z8/satz1: gerechnet in `FSG.Klassen` (`inKlasseE`)
@nicht-modelliert 10012723/p2/abs1/z8/lita: gerechnet in `FSG.Klassen` (`inKlasseE`)
@nicht-modelliert 10012723/p2/abs1/z8/litb: gerechnet in `FSG.Klassen` (`inKlasseE`)
@nicht-modelliert 10012723/p2/abs1/z9/satz1: gerechnet in `FSG.Klassen` (`inC`)
@nicht-modelliert 10012723/p2/abs1/z9/lita: gerechnet in `FSG.Klassen` (`inC`)
@nicht-modelliert 10012723/p2/abs1/z9/litb: gerechnet in `FSG.Klassen` (`inC`)
@nicht-modelliert 10012723/p2/abs1/z9/s1: Anmerkung zur aufgehobenen lit c
@nicht-modelliert 10012723/p2/abs1/z10: gerechnet in `FSG.Klassen` (`inKlasseE`), ohne den Genehmigungsvorbehalt
@nicht-modelliert 10012723/p2/abs1/z11: gerechnet in `FSG.Klassen` (`inD1`)
@nicht-modelliert 10012723/p2/abs1/z12: gerechnet in `FSG.Klassen` (`inKlasseE`), ohne den Genehmigungsvorbehalt
@nicht-modelliert 10012723/p2/abs1/z13/satz1: gerechnet in `FSG.Klassen` (`inD`)
@nicht-modelliert 10012723/p2/abs1/z13/lita: gerechnet in `FSG.Klassen` (`inD`)
@nicht-modelliert 10012723/p2/abs1/z13/litb: gerechnet in `FSG.Klassen` (`inD`)
@nicht-modelliert 10012723/p2/abs1/z14: gerechnet in `FSG.Klassen` (`inKlasseE`), ohne den Genehmigungsvorbehalt
@nicht-modelliert 10012723/p2/abs1/z15/satz1: gerechnet in `FSG.Klassen` (`inF`)
@nicht-modelliert 10012723/p2/abs1/z15/lita: gerechnet in `FSG.Klassen` (`inF`)
@nicht-modelliert 10012723/p2/abs1/z15/litb: gerechnet in `FSG.Klassen` (`inF`)
@nicht-modelliert 10012723/p2/abs1/z15/litc: gerechnet in `FSG.Klassen` (`inF`)
@nicht-modelliert 10012723/p2/abs1/z15/litd: gerechnet in `FSG.Klassen` (`inF`)
@nicht-modelliert 10012723/p2/abs1/z15/lite: gerechnet in `FSG.Klassen` (`inF`)
@nicht-modelliert 10012723/p2/abs1/z15/litf: Einachszugmaschinen mit Anbaugerät (Begriff, nicht gerechnet)
@nicht-modelliert 10012723/p2/abs1/z15/litg: gerechnet in `FSG.Klassen` (`inF`)
@nicht-modelliert 10012723/p2/abs1a/satz1: gerechnet in `FSG.Klassen` (`klasseBMitAbs1a`)
@nicht-modelliert 10012723/p2/abs1a/z1: gerechnet in `FSG.Klassen` (`klasseBMitAbs1a`)
@nicht-modelliert 10012723/p2/abs1a/z2: gerechnet in `FSG.Klassen` (`klasseBMitAbs1a`)
@nicht-modelliert 10012723/p2/abs1a/z3: gerechnet in `FSG.Klassen` (`klasseBMitAbs1a`)
@nicht-modelliert 10012723/p2/abs1a/z4: gerechnet in `FSG.Klassen` (`klasseBMitAbs1a`)
@nicht-modelliert 10012723/p2/abs1a/z5: gerechnet in `FSG.Klassen` (`klasseBMitAbs1a`)
@nicht-modelliert 10012723/p2/abs1a/s1/satz1: gerechnet in `FSG.Klassen` (`klasseBMitAbs1a`)
@nicht-modelliert 10012723/p2/abs1a/s1/satz2: Nur in Österreich (Rechnung der Deckung ohne Ort)
@nicht-modelliert 10012723/p2/abs3/satz1: gerechnet in `FSG.Klassen` (`umfasst`)
@nicht-modelliert 10012723/p2/abs3/z1: gerechnet in `FSG.Klassen` (`umfasst`)
@nicht-modelliert 10012723/p2/abs3/z2: gerechnet in `FSG.Klassen` (`umfasst`)
@nicht-modelliert 10012723/p2/abs3/z3: gerechnet in `FSG.Klassen` (`umfasst`)
@nicht-modelliert 10012723/p2/abs3/z4: gerechnet in `FSG.Klassen` (`umfasst`)
@nicht-modelliert 10012723/p2/abs3/z5: gerechnet in `FSG.Klassen` (`umfasst`)
@nicht-modelliert 10012723/p2/abs3/z6: gerechnet in `FSG.Klassen` (`umfasst`)
@nicht-modelliert 10012723/p2/abs3/z7: gerechnet in `FSG.Klassen` (`umfasst`)
@nicht-modelliert 10012723/p2/abs3/z8: Gelenkkraftfahrzeug zählt als Kraftwagen (`FSG.Klassen.Art.kraftwagen`)
@nicht-modelliert 10012723/p2/abs4/z1: erfasst über `giltImStaat` und `FSG.Klassen.Berechtigung`
@nicht-modelliert 10012723/p2/abs5: Verordnungsermächtigung zum Inhalt der Ausbildung
@nicht-modelliert 10012723/p3/abs1/satz1: gerechnet in `FSG.Erteilung`
@nicht-modelliert 10012723/p3/abs1/z1: Mindestalter, gerechnet in `FSG.Mindestalter`
@nicht-modelliert 10012723/p3/abs1/z2: Verkehrszuverlässigkeit, gerechnet in `FSG.Entziehung` (§ 7)
@nicht-modelliert 10012723/p3/abs1/z3: Gesundheitliche Eignung (§§ 8 und 9, Paket 2)
@nicht-modelliert 10012723/p3/abs1/z4: Fachliche Befähigung (§§ 10 und 11, Paket 2)
@nicht-modelliert 10012723/p3/abs1/z5: gerechnet in `FSG.Erteilung`
@nicht-modelliert 10012723/p3/abs2: gerechnet in `FSG.Erteilung`
@nicht-modelliert 10012723/p3/abs3/satz1: Verordnungsermächtigung zu Erster Hilfe
@nicht-modelliert 10012723/p3/abs3/z1: Verordnungsermächtigung
@nicht-modelliert 10012723/p3/abs3/z2: Verordnungsermächtigung
-/

end AustrianLawLean.FSG.Anhaenger2
