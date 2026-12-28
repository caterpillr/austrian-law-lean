import AustrianLawLean.StVO.Geltungsbereich

/-!
# E-Bike, E-Scooter, Moped: Was ein Kraftfahrzeug ist und wo das KFG gilt (§ 1, § 2 Z 1 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 1 (`NOR40277066`), § 2 Z 1 (`NOR40277000`).

* **Kraftfahrzeug** ist jedes Fahrzeug mit Motor, das für Straßen bestimmt ist oder dort gefahren wird und nicht auf Schienen fährt. Dann braucht es im Regelfall Zulassung, Versicherung und Führerschein.
* **E-Bike:** Bis 250 Watt Nenndauerleistung und 25 km/h ist es ein Fahrrad. Ein Watt oder ein km/h mehr macht es zum Kraftfahrzeug.
* **E-Mopeds der Klasse L1e-B** sind seit 1. Oktober 2026 immer Kraftfahrzeuge, auch wenn sie nicht stärker und nicht schneller sind.
* **E-Scooter** bis 600 Watt und 25 km/h sind keine Kraftfahrzeuge. Mit Sitz, großen Rädern oder mehr Leistung schon.
* **Sehr langsame Fahrzeuge** bis 10 km/h sind von den meisten Regeln befreit. Der Höchstwert muss aber angeschrieben sein, und die Behörde darf sie überprüfen.
* **Auf der gesperrten Rennstrecke** gelten die meisten Regeln während der Veranstaltung und des Trainings nicht.
* **Seit wann:** Der Satz über L1e-B gilt seit 1. Oktober 2026. Dass E-Scooter keine Kraftfahrzeuge sind, steht seit 24. April 2026 ausdrücklich im Gesetz. 250 Watt und 25 km/h galten beim E-Bike auch davor schon. Für die Zeit vor dem 23. April 2026 ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §1` 30 Treffer, `§2` 97, OGH 12 und 13, VfGH 0 und 2, alle gelesen.

* **VwGH Ro 2023/02/0010, 16. 3. 2023** (`ECLI:AT:VWGH:2023:RO2023020010.J04`): Ein Gefährt mit 2400 Watt und 70 km/h ist »unzweifelhaft als Kraftfahrzeug zu qualifizieren«.
* **VwGH Ra 2023/02/0104, 3. 4. 2025** (`ECLI:AT:VWGH:2025:RA2023020104.L01`): Was nach der StVO kein Fahrzeug ist, ist auch kein Kraftfahrzeug.
* **VwGH Ra 2023/02/0200, 6. 10. 2024** (`ECLI:AT:VWGH:2024:RA2023020200.L02`): Ein E-Scooter über den Grenzen der StVO ist ein Kraftfahrzeug. Die Regeln für E-Scooter gelten für ihn nicht.
* **OGH RS0065499, 5. 9. 1978** (`ECLI:AT:OGH0002:1978:RS0065499`): Eine Gummiradwalze ist ein Kraftfahrzeug.

## Zweifel

* **Fahrzeuge auf Ketten:** Der OGH hat eine Planierraupe auf Gleisketten nicht als Kraftfahrzeug angesehen (RS0058078, `ECLI:AT:OGH0002:1985:RS0058078`). Das Gesetz nennt aber in § 2 Z 23 ein „Kraftfahrzeug, das nicht oder nicht ausschließlich auf Rädern läuft“. Das Modell folgt hier keiner Seite: Ob das Gerät für Straßen bestimmt ist, bleibt eine Eingabe.
* **Ganz kurze Strecken:** Das Gesetz nennt keine Zahl. Eingabe des Modells.
* **Mehrere Ausnahmen zugleich:** Nach dem Modell genügt eine davon.

## Nicht modelliert

* @nicht-modelliert 10011384/p1/abs3: Für Sonderfahrzeuge gilt das Gesetz nur sinngemäß. Was das im Einzelfall heißt, rechnet das Modell nicht.
* Versicherungspflicht und Führerschein. Sie stehen in anderen Modulen und Gesetzen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2 Z 1 KFG: Kraftfahrzeug oder nicht (E-Bike bis 250 Watt und 25 km/h, E-Scooter, L1e-B), Ausnahmen für sehr langsame Fahrzeuge, Baustelle, Rennstrecke, Heer | `kraftfahrzeug_ebike`, `kraftfahrzeug_escooter`, `kraftfahrzeug_l1eb`, `kfg_ausnahmen`

namespace AustrianLawLean.KFG.Geltung

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)
open StVO.Geltungsbereich (Geraet ERoller istFahrzeug istEScooter istFahrrad l1eBAusgenommen grenzRoller)

/-- § 1 Abs 2a: Bleibt der Elektroantrieb in den Grenzen für ein Fahrrad? Höchstens 250 Watt Nenndauerleistung und höchstens 25 km/h Bauartgeschwindigkeit.
    * @key 10011384/p1/abs2a/z1
    * @key 10011384/p1/abs2a/z2 -/
def antriebFuerFahrrad (watt kmh : Nat) : Bool := decide (watt ≤ 250) && decide (kmh ≤ 25)

/-- § 1 Abs 2a: Gilt das elektrische Rad als Fahrrad und nicht als Kraftfahrzeug? Seit 1. Oktober 2026 darf es nicht zur Klasse L1e-B gehören.
    * @key 10011384/p1/abs2a/satz1
    * @key 10011384/p1/abs2a/s1 -/
def ebikeIstFahrrad (amTag : Datum) (watt kmh : Nat) (l1eB : Bool) : Bool := antriebFuerFahrrad watt kmh && !(l1eB && l1eBAusgenommen.le amTag)

/-- Womit jemand unterwegs ist. -/
inductive Gefaehrt where
  /-- Fahrrad mit Elektroantrieb. -/
  | ebike (watt kmh : Nat) (l1eB : Bool)
  /-- Elektrischer Roller. -/
  | eroller (r : ERoller)
  /-- Etwas anderes. `motor`: fährt mit technischer Energie; `gleise`: an Schienen gebunden. -/
  | anderes (g : Geraet) (motor gleise : Bool)
  deriving DecidableEq, Repr

/-- § 2 Z 1 mit § 1 Abs 2a und 2b: Ist es ein Kraftfahrzeug? `strasse`: für Straßen bestimmt oder dort gefahren.
    * @key 10011384/p2/z1
    * @key 10011384/p1/abs2b -/
def istKraftfahrzeug (amTag : Datum) (strasse : Wertung) : Gefaehrt → Wertung
  | .ebike w v l => if ebikeIstFahrrad amTag w v l then .nein else strasse
  | .eroller r => if istEScooter amTag r then .nein else Wertung.und strasse (istFahrzeug amTag (.miniroller r.felgeMm true r.sitz))
  | .anderes g motor gleise => if motor && !gleise then Wertung.und strasse (istFahrzeug amTag g) else .nein

/-! ### Wo und wofür das Gesetz gilt -/

/-- Gruppen von Regeln des KFG. -/
inductive Regel where
  /-- § 27 Abs 1: Aufschriften am Fahrzeug. -/
  | aufschriften
  /-- § 58: Überprüfung durch die Behörde. -/
  | ueberpruefung
  /-- § 96: Regeln für langsame Fahrzeuge. -/
  | langsameFahrzeuge
  /-- § 97 Abs 2: Heeresfahrzeuge. -/
  | heer
  /-- Alles andere im II. bis XI. Abschnitt, etwa Zulassung, Pickerl, Pflichten des Lenkers. -/
  | sonstigeII_XI
  /-- Der I. Abschnitt und die Abschnitte nach dem XI. -/
  | uebrigeAbschnitte
  deriving DecidableEq, Repr

/-- Das Fahrzeug und die Fahrt. -/
structure Fahrt where
  bauartKmh : Nat
  /-- Transportkarren, Arbeitsmaschine oder Sonderkraftfahrzeug bei der bestimmungsgemäßen Arbeit. -/
  arbeitsfahrzeug : Bool
  /-- Straße nur überquert, ganz kurze Strecke oder gekennzeichnete Baustelle. -/
  nurKurz : Wertung
  /-- Motorsportveranstaltung oder Training auf gesperrter Straße. -/
  sport : Bool
  /-- Für Kampfeinsätze gebautes, ausgerüstetes oder gewidmetes Heeresfahrzeug. -/
  kampffahrzeug : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 2: Ist die Fahrt von dieser Regel ausgenommen? Eine der vier Ausnahmen genügt.
    * @key 10011384/p1/abs2/satz1
    * @key 10011384/p1/abs2/satz2
    * @key 10011384/p1/abs2/lita
    * @key 10011384/p1/abs2/litb
    * @key 10011384/p1/abs2/litc
    * @key 10011384/p1/abs2/litd -/
def ausgenommen (f : Fahrt) (r : Regel) : Wertung :=
  if r == .uebrigeAbschnitte then .nein else
  Wertung.oder (Wertung.ofBool ((decide (f.bauartKmh ≤ 10) && !(r == .aufschriften || r == .ueberpruefung || r == .langsameFahrzeuge)) || f.sport || (f.kampffahrzeug && r != .heer)))
    (Wertung.und (Wertung.ofBool f.arbeitsfahrzeug) f.nurKurz)

/-- § 1 Abs 1: Gilt die Regel für diese Fahrt? Nur auf Straßen mit öffentlichem Verkehr und nur ohne Ausnahme.
    * @key 10011384/p1/abs1/satz1
    * @key 10011384/p1/abs1/satz2 -/
def gilt (oeffentlicheStrasse : Wertung) (f : Fahrt) (r : Regel) : Wertung := Wertung.und oeffentlicheStrasse (Wertung.nicht (ausgenommen f r))

/-- Gewöhnliches Auto auf einer gewöhnlichen Fahrt. -/
def autofahrt : Fahrt := { bauartKmh := 180, arbeitsfahrzeug := false, nurKurz := .nein, sport := false, kampffahrzeug := false }

/-! ### Sätze -/

/-- **E-Bike:** 250 Watt und 25 km/h sind noch ein Fahrrad. Ein Watt oder ein km/h mehr macht es auf der Straße zum Kraftfahrzeug. -/
theorem kraftfahrzeug_ebike :
    istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.ebike 250 25 false) = .nein ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.ebike 251 25 false) = .ja ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.ebike 250 26 false) = .ja ∧
    istKraftfahrzeug ⟨2026, 12, 28⟩ .nein (.ebike 750 45 false) = .nein := by decide

/-- **L1e-B:** Seit 1. Oktober 2026 ist so ein Fahrzeug immer ein Kraftfahrzeug, davor war es bis 250 Watt und 25 km/h ein Fahrrad. -/
theorem kraftfahrzeug_l1eb :
    istKraftfahrzeug ⟨2026, 9, 30⟩ .ja (.ebike 250 25 true) = .nein ∧ istKraftfahrzeug ⟨2026, 10, 1⟩ .ja (.ebike 250 25 true) = .ja ∧ istKraftfahrzeug ⟨2026, 9, 30⟩ .ja (.ebike 251 25 true) = .ja := by decide

/-- **E-Scooter:** An den Grenzen der StVO (600 Watt, 25 km/h, 300 mm) ist er kein Kraftfahrzeug. Mit 601 Watt, 26 km/h oder Sitz ist er eines. -/
theorem kraftfahrzeug_escooter :
    istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.eroller grenzRoller) = .nein ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.eroller { grenzRoller with hoechstleistungWatt := 601 }) = .ja ∧
    istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.eroller { grenzRoller with bauartgeschwindigkeitKmh := 26 }) = .ja ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.eroller { grenzRoller with sitz := true }) = .ja ∧
    istKraftfahrzeug ⟨2026, 12, 28⟩ .nein (.eroller { grenzRoller with hoechstleistungWatt := 601 }) = .nein := by decide

/-- **Andere Geräte:** Das Auto ist ein Kraftfahrzeug, die Straßenbahn nicht, ein Rad ohne Motor nicht und ein Rollstuhl auch mit Motor nicht. -/
theorem kraftfahrzeug_andere :
    istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.anderes .anderes true false) = .ja ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.anderes .anderes true true) = .nein ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.anderes .anderes false false) = .nein ∧
    istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.anderes .rollstuhl true false) = .nein ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .nein (.anderes .anderes true false) = .nein ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .offen (.anderes .anderes true false) = .offen := by decide

/-- **Fahrrad oder Kraftfahrzeug:** StVO und KFG passen zusammen. Auf der Straße ist ein elektrisches Rad an jedem Tag genau dann kein Kraftfahrzeug, wenn es nach der StVO ein Fahrrad ist. -/
theorem fahrrad_genau_wenn_kein_kfz (amTag : Datum) (w v : Nat) (l : Bool) :
    (istKraftfahrzeug amTag .ja (.ebike w v l) = .nein) ↔ istFahrrad amTag .menschlicheKraftUndElektro (antriebFuerFahrrad w v) l = true := by
  show (if ebikeIstFahrrad amTag w v l = true then Wertung.nein else Wertung.ja) = .nein ↔ ebikeIstFahrrad amTag w v l = true
  by_cases h : ebikeIstFahrrad amTag w v l = true <;> simp [h]

/-- **Ausnahmen:** Ein Fahrzeug mit 10 km/h ist von der Zulassung frei, nicht von Aufschrift und Überprüfung. Mit 11 km/h gilt alles. Auf der gesperrten Rennstrecke gilt der II. bis XI. Abschnitt nicht. -/
theorem kfg_ausnahmen :
    gilt .ja autofahrt .sonstigeII_XI = .ja ∧ gilt .nein autofahrt .sonstigeII_XI = .nein ∧ gilt .offen autofahrt .sonstigeII_XI = .offen ∧
    gilt .ja { autofahrt with bauartKmh := 10 } .sonstigeII_XI = .nein ∧ gilt .ja { autofahrt with bauartKmh := 11 } .sonstigeII_XI = .ja ∧ [Regel.aufschriften, .ueberpruefung, .langsameFahrzeuge].all (fun r => gilt .ja { autofahrt with bauartKmh := 10 } r == .ja) = true ∧
    gilt .ja { autofahrt with sport := true } .sonstigeII_XI = .nein ∧ gilt .ja { autofahrt with sport := true } .aufschriften = .nein ∧ gilt .ja { autofahrt with sport := true } .uebrigeAbschnitte = .ja ∧
    gilt .ja { autofahrt with kampffahrzeug := true } .sonstigeII_XI = .nein ∧ gilt .ja { autofahrt with kampffahrzeug := true } .heer = .ja ∧
    gilt .ja { autofahrt with arbeitsfahrzeug := true, nurKurz := .ja } .sonstigeII_XI = .nein ∧ gilt .ja { autofahrt with arbeitsfahrzeug := true, nurKurz := .offen } .sonstigeII_XI = .offen ∧ gilt .ja { autofahrt with nurKurz := .ja } .sonstigeII_XI = .ja := by decide

end AustrianLawLean.KFG.Geltung
