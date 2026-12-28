import AustrianLawLean.Grundlagen.Wertung

/-!
# Abschleppen und Anschieben (§ 105 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 105 (`NOR40213188`).

* **Mit dem Seil:** nur, wenn Lenkung und mindestens eine Bremse des kaputten Autos funktionieren, jemand darin lenkt, das Seil höchstens 8 m lang und gut sichtbar markiert ist.
* **Mit der Stange:** auch ohne funktionierende Bremse, wenn das ziehende Fahrzeug wesentlich schwerer ist.
* **Führerschein:** Beide Lenker brauchen einen. Für das Lenken eines abgeschleppten Kraftwagens genügt immer Klasse B.
* **Ohne Zulassung:** Auch ein nicht zugelassenes Auto darf abgeschleppt werden. Das steht seit der 7. KFG-Novelle (BGBl. Nr. 631/1982) im Gesetz.
* **Tempo:** höchstens 40 km/h. Nur Abschleppdienste mit Hubbrille dürfen schneller fahren (§ 58 KDV).
* **Immer nur eines:** Zwei Fahrzeuge auf einmal abzuschleppen ist verboten.
* **Licht:** Wer abschleppt, muss mit Abblendlicht fahren.
* **Seit wann:** Die Fassung gilt seit 7. März 2019. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §105` 1 Treffer, OGH 1.

* **VwGH 82/03/0031, 2. 6. 1982** (`ECLI:AT:VWGH:1982:1982030031.X01`): Beim Abschleppen fallen nur einige technische Vorschriften weg. Die »rechtlichen Voraussetzungen des § 36« gelten weiter. Diese Entscheidung ist überholt, soweit es um die Zulassung geht: Die Worte „auch wenn diese nicht zugelassen sind“ kamen erst danach ins Gesetz (BGBl. Nr. 631/1982, ausgegeben am 30. 12. 1982, Art. I Z 57).
* **OGH 8 Ob 45/84, 22. 11. 1984** (RS0065745): Auch der Lenker im abgeschleppten Lastwagen muss darauf achten, dass die Bremsen funktionieren.

## Zweifel

* **Wesentlich schwerer** beim Abschleppen mit der Stange: Das Gesetz nennt keine Zahl. Eingabe des Modells.

## Nicht modelliert

* @nicht-modelliert 10011384/p105/abs6: Fahrzeuge mit Zulassung nur für bestimmte Straßen und übergroße Fahrzeuge.
* Abschleppen von der Autobahn, nur bis zur nächsten Abfahrt: `StVO.Autobahn.nachPanne` (§ 46 Abs 3 StVO). Haftpflichtversicherung nicht zugelassener Autos.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 105 KFG: Abschleppen mit Seil oder Stange, Führerschein, Beleuchtung, Anschieben mit dem Auto | `abschleppen_seil_acht_meter`, `abschleppen_stange_ohne_bremse`, `abschleppen_fuehrerschein`

namespace AustrianLawLean.KFG.Abschleppen

open Grundlagen.Wertung (Wertung)

/-- Wie das kaputte Fahrzeug abgeschleppt wird. -/
inductive Art where
  | seil
  /-- Starre Stange. `wesentlichSchwerer`: Das ziehende Fahrzeug ist wesentlich schwerer. -/
  | stange (wesentlichSchwerer : Wertung)
  /-- Teilweise hochgehoben oder auf einer Abschleppachse. -/
  | hochgehoben
  deriving DecidableEq, Repr

/-- Zustand des abzuschleppenden Fahrzeugs und der Verbindung. -/
structure Lage where
  lenkungWirksam : Bool
  /-- Mindestens eine Bremsanlage wirkt ausreichend. -/
  bremseWirksam : Bool
  jemandLenkt : Bool
  /-- Länge der Verbindung in Zentimetern. -/
  laengeCm : Nat
  /-- Die Verbindung ist etwa mit einem Lappen markiert. -/
  markiert : Bool
  deriving DecidableEq, Repr

/-- § 105 Abs 1 und 2: Ist das Abschleppen auf diese Art technisch erlaubt?
    * @key 10011384/p105/abs1/satz1
    * @key 10011384/p105/abs1/lita
    * @key 10011384/p105/abs1/litb
    * @key 10011384/p105/abs1/litc
    * @key 10011384/p105/abs1/litd
    * @key 10011384/p105/abs1/s1
    * @key 10011384/p105/abs2 -/
def technischErlaubt (a : Art) (l : Lage) : Wertung :=
  let sonst := Wertung.ofBool (l.lenkungWirksam && l.jemandLenkt && decide (l.laengeCm ≤ 800) && l.markiert)
  match a with
  | .hochgehoben => .ja
  | .seil => Wertung.und sonst (Wertung.ofBool l.bremseWirksam)
  | .stange wesentlichSchwerer => Wertung.und sonst (Wertung.oder (Wertung.ofBool l.bremseWirksam) wesentlichSchwerer)

/-- § 105 Abs 1, 2 und 5: Darf man abschleppen? `anzahl`: wie viele Fahrzeuge gleichzeitig. Ob das kaputte Fahrzeug zugelassen ist, ist nach Abs 1 gleichgültig.
    * @key 10011384/p105/abs5 -/
def abschleppenErlaubt (a : Art) (l : Lage) (anzahl : Nat) : Wertung := if 1 < anzahl then .nein else technischErlaubt a l

/-- § 58 Abs 1 Z 2 lit c und d KDV (`NOR40267385`): Wie schnell darf man beim Abschleppen eines Kraftfahrzeugs höchstens fahren, in km/h? `hubbrille`: Pannen- oder Abschleppdienst mit fest eingebauter Hubbrille, das kaputte Fahrzeug rollt auf den übrigen Rädern. -/
def tempoHoechstens (hubbrille autobahnOderAutostrasse : Bool) : Nat := if hubbrille then (if autobahnOderAutostrasse then 70 else 60) else 40

/-- § 105 Abs 3: Haben beide Lenker den nötigen Führerschein? `zugfahrzeug`: Der Lenker vorne hat die Berechtigung für sein Fahrzeug. `hintenKlasse`: Der Lenker hinten hat die Berechtigung für das abgeschleppte Fahrzeug. `gelenkt`: Im abgeschleppten Fahrzeug lenkt jemand.
    * @key 10011384/p105/abs3/satz1
    * @key 10011384/p105/abs3/satz2 -/
def fuehrerscheineReichen (zugfahrzeug gelenkt hintenKlasse hintenB hintenKraftwagen : Bool) : Bool :=
  zugfahrzeug && (!gelenkt || hintenKlasse || (hintenKraftwagen && hintenB))

/-- § 105 Abs 4: Reicht die Beleuchtung? `noetig`: Es ist finster oder die Sicht ist schlecht. `erkennbar`: Notbeleuchtung oder Anleuchten vom ziehenden Fahrzeug aus. `leuchtenSichtbar`: Bei einem teilweise hochgehobenen Fahrzeug sieht man von hinten seine eigenen Leuchten oder die des ziehenden Fahrzeugs. `ersatz`: Ersatzleuchten sind angebracht.
    * @key 10011384/p105/abs4/satz1
    * @key 10011384/p105/abs4/satz2 -/
def beleuchtungReicht (a : Art) (noetig erkennbar leuchtenSichtbar ersatz : Bool) : Bool :=
  (!noetig || erkennbar) && (a != .hochgehoben || leuchtenSichtbar || ersatz)

/-- Womit das ziehende Fahrzeug beim Abschleppen leuchten darf. -/
inductive Licht where
  | abblendlicht
  | tagfahrlicht
  | keines
  deriving DecidableEq, Repr

/-- § 105 Abs 8: Beim Abschleppen eines Kraftfahrzeugs ist Abblendlicht Pflicht, auch bei Tag. Die Regeln für Nebel (§ 99 Abs 5) bleiben unberührt.
    * @key 10011384/p105/abs8 -/
def lichtRichtig (l : Licht) : Bool := l == .abblendlicht

/-- § 105 Abs 7: Darf man ein Auto mit einem anderen Auto anschieben?
    * @key 10011384/p105/abs7/satz1
    * @key 10011384/p105/abs7/lita
    * @key 10011384/p105/abs7/litb
    * @key 10011384/p105/abs7/litc
    * @key 10011384/p105/abs7/litd
    * @key 10011384/p105/abs7/lite -/
def schiebenErlaubt (ganzKurz schritttempo beideFuehrerschein : Bool) (zwingenderGrund ungefaehrlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (ganzKurz && schritttempo && beideFuehrerschein)) (Wertung.und zwingenderGrund ungefaehrlich)

/-! ### Sätze -/

/-- Lenkung und Bremse funktionieren, jemand lenkt, das Seil ist 5 m lang und markiert. -/
def allesInOrdnung : Lage := ⟨true, true, true, 500, true⟩

/-- **Abschleppseil:** höchstens 8 m, markiert, Lenkung und Bremse müssen funktionieren, und jemand muss lenken. -/
theorem abschleppen_seil_acht_meter :
    technischErlaubt .seil allesInOrdnung = .ja ∧ technischErlaubt .seil { allesInOrdnung with laengeCm := 800 } = .ja ∧ technischErlaubt .seil { allesInOrdnung with laengeCm := 801 } = .nein ∧ technischErlaubt .seil { allesInOrdnung with markiert := false } = .nein ∧
    technischErlaubt .seil { allesInOrdnung with bremseWirksam := false } = .nein ∧ technischErlaubt .seil { allesInOrdnung with lenkungWirksam := false } = .nein ∧ technischErlaubt .seil { allesInOrdnung with jemandLenkt := false } = .nein := by decide

/-- **Stange:** Ohne Bremse geht es nur mit der Stange und einem wesentlich schwereren Zugfahrzeug. Ist das Auto hinten oder vorne hochgehoben, fallen diese Bedingungen weg. -/
theorem abschleppen_stange_ohne_bremse :
    technischErlaubt (.stange .ja) { allesInOrdnung with bremseWirksam := false } = .ja ∧ technischErlaubt (.stange .nein) { allesInOrdnung with bremseWirksam := false } = .nein ∧ technischErlaubt (.stange .nein) allesInOrdnung = .ja ∧ technischErlaubt (.stange .ja) { allesInOrdnung with lenkungWirksam := false } = .nein ∧
    technischErlaubt .hochgehoben ⟨false, false, false, 900, false⟩ = .ja := by decide

/-- **Nur eines auf einmal,** und mit höchstens 40 km/h, auch auf der Autobahn. Mit der Hubbrille eines Abschleppdienstes sind es 60 km/h und auf der Autobahn 70 km/h. -/
theorem abschleppen_nur_eines :
    abschleppenErlaubt .seil allesInOrdnung 1 = .ja ∧ abschleppenErlaubt .seil allesInOrdnung 2 = .nein ∧ abschleppenErlaubt .seil { allesInOrdnung with markiert := false } 1 = .nein ∧ tempoHoechstens false false = 40 ∧ tempoHoechstens false true = 40 ∧ tempoHoechstens true false = 60 ∧ tempoHoechstens true true = 70 := by decide

/-- **Führerschein:** Für den abgeschleppten Lastwagen genügt hinten Klasse B, für ein abgeschlepptes Motorrad nicht. -/
theorem abschleppen_fuehrerschein :
    fuehrerscheineReichen true true false true true = true ∧ fuehrerscheineReichen true true false true false = false ∧ fuehrerscheineReichen true true true false false = true ∧ fuehrerscheineReichen true true false false true = false ∧ fuehrerscheineReichen true false false false true = true ∧ fuehrerscheineReichen false true true true true = false := by decide

/-- **Licht:** vorne Abblendlicht, das abgeschleppte Auto muss erkennbar sein. -/
theorem abschleppen_licht :
    lichtRichtig .abblendlicht = true ∧ lichtRichtig .tagfahrlicht = false ∧ lichtRichtig .keines = false ∧ beleuchtungReicht .seil true false true false = false ∧ beleuchtungReicht .seil true true false false = true ∧ beleuchtungReicht .seil false false false false = true ∧
    beleuchtungReicht .hochgehoben false true false false = false ∧ beleuchtungReicht .hochgehoben false true false true = true ∧ beleuchtungReicht .hochgehoben false true true false = true := by decide

/-- **Anschieben:** nur ganz kurz, im Schritttempo, aus zwingendem Grund, ohne Gefahr und mit Führerschein auf beiden Seiten. -/
theorem anschieben_mit_auto :
    schiebenErlaubt true true true .ja .ja = .ja ∧ schiebenErlaubt false true true .ja .ja = .nein ∧ schiebenErlaubt true false true .ja .ja = .nein ∧ schiebenErlaubt true true false .ja .ja = .nein ∧ schiebenErlaubt true true true .nein .ja = .nein ∧ schiebenErlaubt true true true .ja .nein = .nein ∧ schiebenErlaubt true true true .offen .ja = .offen := by decide

end AustrianLawLean.KFG.Abschleppen
