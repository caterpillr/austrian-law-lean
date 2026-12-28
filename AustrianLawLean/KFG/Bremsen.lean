import AustrianLawLean.KFG.Anhaenger
import AustrianLawLean.KFG.Fahrzeugarten

/-!
# Bremsen an Auto, Motorrad und Anhänger (§ 6 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 6 (`NOR40227807`).

* **Zwei Bremsen:** Jedes Kraftfahrzeug braucht zwei Bremsanlagen, die unabhängig zu bedienen sind. Langsame Traktoren und Arbeitsmaschinen kommen mit einer aus.
* **Über 40 km/h** muss die Betriebsbremse zwei Kreise haben: Fällt einer aus, bremst der andere.
* **Größere Lkw und Busse:** Lkw über 3.500 kg und Busse brauchen ein Antiblockiersystem, wenn sie über 25 km/h fahren und höchstens vier Achsen haben. Die schwersten brauchen dazu eine Dauerbremse. Das gilt für neuere Fahrzeuge; für ältere gibt es Ausnahmen (§ 132 KFG).
* **Anhänger:** Eine Auflaufbremse genügt bis 3.500 kg. Ganz ohne Bremse darf nur ein leichter Anhänger oder ein langsamer Anhänger aus der Landwirtschaft fahren, und nur hinter einem genügend schweren Fahrzeug.
* **Reißt der Anhänger ab,** muss er selbst stehen bleiben. Kleine Anhänger dürfen stattdessen ein Sicherungsseil haben.
* **Seit wann:** Diese Fassung gilt seit 16. Dezember 2020. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §6` 8 Treffer, OGH 2, VfGH 1, alle gelesen.

* **VwGH 2153/71, 28. 9. 1972** (`ECLI:AT:VWGH:1972:1971002153.X02`): § 6 Abs 1 richtet sich nicht an den Lenker. Allein nach dieser Vorschrift kann er nicht bestraft werden. Seine eigene Pflicht zur Kontrolle vor der Fahrt steht in § 102 (siehe `KFG.VorDerFahrt`).
* **VwGH 88/02/0078, 28. 9. 1988** (`ECLI:AT:VWGH:1988:1988020078.X03`): Einen offenen Schaden an der Bremse kann die Straßenaufsicht selbst feststellen, ein Gutachten braucht es dafür nicht.

## Zweifel

* **Anhänger mit zwei Achsen (Abs 12):** Der Satz nennt die Grenze von 1.500 kg nur einmal, vor den Worten „und nur einer Achse oder mit zwei Achsen“. Das Modell wendet sie auf beide an.
* **Alte Fahrzeuge:** Ob eine Ausnahme des § 132 gilt, ist beim Antiblockiersystem und bei der Auflaufbremse eine Eingabe. Gilt eine, bleibt das Ergebnis `offen`, denn frühere Fassungen rechnet das Modell nicht.
* **Radstand:** Das RIS schreibt „1 m m nicht übersteigt“. Das Modell liest 1 Meter.
* **Nachläufer:** Für lenkbare Räder von Nachläufern gibt es bei Abs 10a eine Ausnahme. Sie ist nicht abgebildet.

## Nicht modelliert

* @nicht-modelliert 10011384/p6/abs1/satz2: Bedienung vom Lenkerplatz aus.
* @nicht-modelliert 10011384/p6/abs1/satz3: Wirksamkeit trotz Alterung und Abnützung; das prüft ein Sachverständiger.
* @nicht-modelliert 10011384/p6/abs2/litc: Aufgehoben.
* @nicht-modelliert 10011384/p6/abs2/s1: Wie die einzige Bremsanlage langsamer Fahrzeuge gebaut sein muss.
* @nicht-modelliert 10011384/p6/abs3/satz1: Betriebsbremse mit beiden Händen am Lenkrad.
* @nicht-modelliert 10011384/p6/abs3/satz2: Namen der Bremsanlagen.
* @nicht-modelliert 10011384/p6/abs3/satz3: Hilfsbremse mit einer Hand am Lenkrad.
* @nicht-modelliert 10011384/p6/abs3/satz4: Bremswirkung bei jeder Last und Steigung.
* @nicht-modelliert 10011384/p6/abs3/satz5: Hilfsbremse bei Ausfall der Betriebsbremse.
* @nicht-modelliert 10011384/p6/abs3/satz6: Abstufbare Wirkung.
* @nicht-modelliert 10011384/p6/abs3/satz8: Feststellbremse.
* @nicht-modelliert 10011384/p6/abs3/satz9: Name der Feststellbremse.
* @nicht-modelliert 10011384/p6/abs4: Gemeinsame Teile der Bremsanlagen.
* @nicht-modelliert 10011384/p6/abs5/satz1: Bremswirkung von Krafträdern.
* @nicht-modelliert 10011384/p6/abs7/satz2: Technische Beschreibung der zwei Kreise.
* @nicht-modelliert 10011384/p6/abs7a/satz1: Verteilung der Bremskraft bei Fahrzeugen ohne Antiblockiersystem.
* @nicht-modelliert 10011384/p6/abs7b: Zusammenwirken der Bremsen von Zugfahrzeug und schwerem Anhänger.
* @nicht-modelliert 10011384/p6/abs7c: Druckluftbremsen mit mehreren Leitungen.
* @nicht-modelliert 10011384/p6/abs8: Aufgehoben.
* @nicht-modelliert 10011384/p6/abs9: Bedienung der Bremse in Fahrzeugen für Menschen mit Behinderung.
* @nicht-modelliert 10011384/p6/abs10/satz2: Bremskraft nach dem Gewicht des Anhängers.
* @nicht-modelliert 10011384/p6/abs10/satz3: Feststellbremse des Anhängers.
* @nicht-modelliert 10011384/p6/abs11/satz2: Technische Beschreibung der Auflaufbremse.
* @nicht-modelliert 10011384/p6/abs11/satz3: Übertragung der Kraft bei der Auflaufbremse.
* @nicht-modelliert 10011384/p6/abs12a: Aufgehoben.
* @nicht-modelliert 10011384/p6/abs12b: Energieversorgung von Druckluft- und Hilfskraftbremsen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 6 KFG: Bremsen (zwei Anlagen, zwei Kreise über 40 km/h, ABS und Dauerbremse bei Lkw und Bus, Auflaufbremse und Abreißbremse am Anhänger) | `zwei_bremsanlagen`, `lkw_bus_bremsen`, `anhaenger_bremsart`, `anhaenger_reisst_ab`

namespace AustrianLawLean.KFG.Bremsen

open Grundlagen.Wertung (Wertung)
open Fahrzeugarten (KlasseM KlasseN KlasseO ohneAltausnahme)

/-! ### Kraftfahrzeuge -/

/-- Kraftfahrzeug, soweit § 6 unterscheidet. -/
inductive Kfz where
  /-- Traktor und andere Zugmaschinen. -/
  | zugmaschine
  /-- Motorkarren mit höchstem zulässigen Gesamtgewicht in kg. -/
  | motorkarren (kg : Nat)
  | transportkarren
  | arbeitsmaschine
  | andererKraftwagen
  | kraftrad
  deriving DecidableEq, Repr

/-- § 6 Abs 2: Genügt eine einzige Bremsanlage? Nur bei langsamen Fahrzeugen und nur, wenn die Bremse nicht elektrisch betrieben wird.
    * @key 10011384/p6/abs2/satz1
    * @key 10011384/p6/abs2/lita
    * @key 10011384/p6/abs2/litb
    * @key 10011384/p6/abs2/litd
    * @key 10011384/p6/abs2/lite -/
def eineGenuegt (k : Kfz) (kmh : Nat) (bremseElektrisch : Bool) : Bool :=
  !bremseElektrisch && (match k with
  | .zugmaschine => decide (kmh ≤ 25)
  | .motorkarren kg => decide (kmh ≤ 25) && decide (kg ≤ 3500)
  | .transportkarren | .arbeitsmaschine => decide (kmh ≤ 30)
  | .andererKraftwagen | .kraftrad => false)

/-- § 6 Abs 1 Satz 1: Wie viele Bremsanlagen braucht das Fahrzeug mindestens?
    * @key 10011384/p6/abs1/satz1 -/
def bremsanlagen (k : Kfz) (kmh : Nat) (bremseElektrisch : Bool) : Nat := if eineGenuegt k kmh bremseElektrisch then 1 else 2

/-- § 6 Abs 3 Satz 7 und Abs 5 Satz 2: Muss auf alle Räder gebremst werden können? Beim Kraftrad mit beiden Bremsen zusammen; das Rad eines Beiwagens zählt dort nicht.
    * @key 10011384/p6/abs3/satz7
    * @key 10011384/p6/abs5/satz2 -/
def alleRaeder : Kfz → Nat → Bool
  | .kraftrad, _ => true
  | .zugmaschine, kmh => decide (40 < kmh)
  | .transportkarren, kmh | .arbeitsmaschine, kmh => decide (30 < kmh)
  | .motorkarren _, kmh | .andererKraftwagen, kmh => decide (25 < kmh)

/-- § 6 Abs 7 Satz 1: Muss die Betriebsbremse zwei Kreise haben? Bei Kraftwagen über 40 km/h.
    * @key 10011384/p6/abs7/satz1 -/
def zweiKreise (k : Kfz) (kmh : Nat) : Bool := k != .kraftrad && decide (40 < kmh)

/-- Bus oder Lkw. Von ihnen abgeleitete Gelenk- und Spezialfahrzeuge und Arbeitsmaschinen zählen gleich. -/
inductive Nutzfahrzeug where
  | person (k : KlasseM)
  | gueter (k : KlasseN)
  deriving DecidableEq, Repr

/-- § 6 Abs 6: Ist eine Dauerbremse (Verlangsameranlage) nötig? Bei M3 und N3 über 25 km/h.
    * @key 10011384/p6/abs6 -/
def dauerbremseNoetig (f : Nutzfahrzeug) (kmh : Nat) : Bool := (f == .person .m3 || f == .gueter .n3) && decide (25 < kmh)

/-- § 6 Abs 7a Satz 2: Ist ein Antiblockiersystem nötig? Bei M2, M3, N2 und N3 über 25 km/h mit höchstens vier Achsen. Für andere Fahrzeuge verlangt es dieser Satz nicht. `alt`: Für das Fahrzeug gilt eine Ausnahme des § 132 Abs 12, weil es älter ist als diese Vorschrift; dann `offen`.
    * @key 10011384/p6/abs7a/satz2 -/
def absNoetig (f : Nutzfahrzeug) (kmh achsen : Nat) (alt : Wertung) : Wertung := ohneAltausnahme alt (Wertung.ofBool (f != .person .m1 && f != .gueter .n1 && decide (25 < kmh) && decide (achsen ≤ 4)))

/-- § 6 Abs 7a Satz 2: Braucht auch der Anhänger ein Antiblockiersystem? Über 3.500 kg (O3, O4) hinter einem Fahrzeug, das selbst eines braucht. `alt`: wie bei `absNoetig`, für Anhänger oder Zugfahrzeug. -/
def absAnhaengerNoetig (a : KlasseO) (f : Nutzfahrzeug) (kmh achsen : Nat) (alt : Wertung) : Wertung := Wertung.und (Wertung.ofBool (a == .o3 || a == .o4)) (absNoetig f kmh achsen alt)

/-! ### Anhänger -/

/-- Anhänger für die Bremsvorschriften. -/
structure Anhaenger where
  /-- Höchstes zulässiges Gesamtgewicht in kg. -/
  hoechstes : Nat
  /-- Landwirtschaftlicher Anhänger, der höchstens 25 km/h fahren darf. -/
  landwirtschaft25 : Bool
  /-- Sattelanhänger, Anhänger eines Gelenkfahrzeugs oder Omnibusanhänger. -/
  sattelGelenkBus : Bool
  deriving DecidableEq, Repr

/-- Bremse eines Anhängers. -/
inductive Bremsart where
  /-- Bremst mit, wenn der Lenker bremst. -/
  | mitBetriebsbremse
  /-- Bremst, wenn der Anhänger auf das Auto aufläuft. `alt`: Anhänger, der vor 2006 genehmigt wurde und unter § 132 Abs 21 fällt; dann `offen`. -/
  | auflaufbremse (alt : Wertung)
  /-- Wird unabhängig von der Betriebsbremse betätigt. -/
  | unabhaengig
  | keine
  deriving DecidableEq, Repr

/-- § 6 Abs 10 und 11: Reicht diese Bremsart als einzige Bremse? `eigengewichtZug`: Eigengewicht des Zugfahrzeugs; `gesamt`: Gesamtgewicht des Anhängers. Ob er ganz ohne Bremse fahren darf, rechnet `KFG.Anhaenger`.
    * @key 10011384/p6/abs10/satz1
    * @key 10011384/p6/abs10/satz4
    * @key 10011384/p6/abs10/lita
    * @key 10011384/p6/abs10/litb
    * @key 10011384/p6/abs11/satz1
    * @key 10011384/p6/abs11/satz4 -/
def bremsartReicht (a : Anhaenger) (eigengewichtZug gesamt : Nat) : Bremsart → Wertung
  | .mitBetriebsbremse => .ja
  | .auflaufbremse alt => ohneAltausnahme alt (Wertung.ofBool ((decide (a.hoechstes ≤ 3500) && !a.sattelGelenkBus) || a.landwirtschaft25))
  | .unabhaengig => Wertung.ofBool (a.landwirtschaft25 && decide (a.hoechstes ≤ 8000))
  | .keine => Wertung.ofBool (KFG.Anhaenger.ohneBremseErlaubt eigengewichtZug a.hoechstes gesamt || KFG.Anhaenger.landwirtschaftOhneBremse eigengewichtZug a.hoechstes a.landwirtschaft25)

/-- § 6 Abs 10a: Muss die Bremse des Anhängers auf alle Räder wirken? Wenn er schneller als 25 km/h fahren darf oder über 5.000 kg wiegt. `leichtOhneBremse`: Er ist ein leichter Anhänger, der keine Bremse braucht. Für lenkbare Räder mehrachsiger Nachläufer gibt es eine Ausnahme, die die Funktion nicht rechnet.
    * @key 10011384/p6/abs10a -/
def anhaengerAlleRaeder (hoechstes : Nat) (ueber25 leichtOhneBremse : Bool) : Bool := (ueber25 && !leichtOhneBremse) || decide (5000 < hoechstes)

/-- Achsen eines Anhängers. -/
inductive Achsen where
  | eine
  /-- Zwei Achsen mit Radstand in cm. -/
  | zwei (radstandCm : Nat)
  | mehr
  deriving DecidableEq, Repr

/-- § 6 Abs 12: Muss der Anhänger von selbst stehen bleiben, wenn er abreißt? Nicht bei kleinen Anhängern bis 1.500 kg mit Sicherungsseil (`sicherungsverbindung`) oder langsamen landwirtschaftlichen.
    * @key 10011384/p6/abs12 -/
def abreissbremseNoetig (a : Anhaenger) (achsen : Achsen) (sicherungsverbindung : Bool) : Bool :=
  !(decide (a.hoechstes ≤ 1500) && (match achsen with | .eine => true | .zwei r => decide (r ≤ 100) | .mehr => false) && (sicherungsverbindung || a.landwirtschaft25))

/-! ### Sätze -/

/-- **Zwei Bremsen:** Auto und Motorrad brauchen zwei, ein Traktor bis 25 km/h nur eine. Ist diese elektrisch, braucht auch er zwei. -/
theorem zwei_bremsanlagen :
    bremsanlagen .andererKraftwagen 180 false = 2 ∧ bremsanlagen .andererKraftwagen 20 false = 2 ∧ bremsanlagen .kraftrad 45 false = 2 ∧ bremsanlagen .zugmaschine 25 false = 1 ∧ bremsanlagen .zugmaschine 26 false = 2 ∧ bremsanlagen .zugmaschine 25 true = 2 ∧
    bremsanlagen (.motorkarren 3500) 25 false = 1 ∧ bremsanlagen (.motorkarren 3501) 25 false = 2 ∧ bremsanlagen (.motorkarren 3500) 26 false = 2 ∧ bremsanlagen .transportkarren 30 false = 1 ∧ bremsanlagen .transportkarren 31 false = 2 ∧ bremsanlagen .arbeitsmaschine 30 false = 1 ∧ bremsanlagen .arbeitsmaschine 31 false = 2 := by decide

/-- **Alle Räder, zwei Kreise:** Ein Auto über 25 km/h bremst auf alle Räder, über 40 km/h mit zwei Kreisen. Der Traktor muss erst über 40 km/h auf alle Räder bremsen. -/
theorem alle_raeder_zwei_kreise :
    alleRaeder .andererKraftwagen 25 = false ∧ alleRaeder .andererKraftwagen 26 = true ∧ alleRaeder (.motorkarren 3000) 26 = true ∧ alleRaeder (.motorkarren 3000) 25 = false ∧ alleRaeder .zugmaschine 40 = false ∧ alleRaeder .zugmaschine 41 = true ∧ alleRaeder .transportkarren 30 = false ∧ alleRaeder .transportkarren 31 = true ∧ alleRaeder .arbeitsmaschine 30 = false ∧ alleRaeder .arbeitsmaschine 31 = true ∧ alleRaeder .kraftrad 20 = true ∧
    zweiKreise .andererKraftwagen 40 = false ∧ zweiKreise .andererKraftwagen 41 = true ∧ zweiKreise .kraftrad 200 = false := by decide

/-- **Lkw und Bus:** Dauerbremse in den schwersten Klassen, Antiblockiersystem ab der mittleren Klasse und auch am Anhänger über 3.500 kg. -/
theorem lkw_bus_bremsen :
    dauerbremseNoetig (.gueter .n3) 26 = true ∧ dauerbremseNoetig (.person .m3) 26 = true ∧ dauerbremseNoetig (.gueter .n3) 25 = false ∧ dauerbremseNoetig (.gueter .n2) 90 = false ∧ dauerbremseNoetig (.person .m2) 90 = false ∧
    [Nutzfahrzeug.person .m2, .person .m3, .gueter .n2, .gueter .n3].all (fun f => absNoetig f 26 4 .nein == .ja && absNoetig f 25 4 .nein == .nein && absNoetig f 26 5 .nein == .nein && absNoetig f 26 4 .ja == .offen) = true ∧ absNoetig (.person .m1) 130 2 .nein = .nein ∧ absNoetig (.gueter .n1) 130 2 .nein = .nein ∧
    absAnhaengerNoetig .o3 (.gueter .n3) 90 3 .nein = .ja ∧ absAnhaengerNoetig .o4 (.gueter .n3) 90 3 .nein = .ja ∧ absAnhaengerNoetig .o2 (.gueter .n3) 90 3 .nein = .nein ∧ absAnhaengerNoetig .o3 (.gueter .n1) 90 2 .nein = .nein ∧ absAnhaengerNoetig .o3 (.gueter .n3) 90 3 .ja = .offen := by decide

/-- **Bremse am Anhänger:** Die Auflaufbremse reicht bis 3.500 kg, am langsamen Anhänger des Bauern auch darüber. Ein Anhänger mit 750 kg darf hinter einem Auto mit 1.426 kg ohne Bremse fahren, hinter einem mit 1.425 kg nicht. -/
theorem anhaenger_bremsart :
    bremsartReicht ⟨3500, false, false⟩ 2000 3500 (.auflaufbremse .nein) = .ja ∧ bremsartReicht ⟨3501, false, false⟩ 2000 3500 (.auflaufbremse .nein) = .nein ∧ bremsartReicht ⟨3500, false, true⟩ 2000 3500 (.auflaufbremse .nein) = .nein ∧ bremsartReicht ⟨9000, true, false⟩ 5000 9000 (.auflaufbremse .nein) = .ja ∧
    bremsartReicht ⟨8000, true, false⟩ 5000 8000 .unabhaengig = .ja ∧ bremsartReicht ⟨8001, true, false⟩ 5000 8000 .unabhaengig = .nein ∧ bremsartReicht ⟨3000, false, false⟩ 5000 3000 .unabhaengig = .nein ∧
    bremsartReicht ⟨750, false, false⟩ 1426 750 .keine = .ja ∧ bremsartReicht ⟨750, false, false⟩ 1425 750 .keine = .nein ∧ bremsartReicht ⟨750, false, false⟩ 1400 700 .keine = .ja ∧ bremsartReicht ⟨751, false, false⟩ 3000 700 .keine = .nein ∧ bremsartReicht ⟨1500, true, false⟩ 1500 1500 .keine = .ja ∧ bremsartReicht ⟨1500, false, false⟩ 1500 1500 .keine = .nein ∧ bremsartReicht ⟨9000, false, true⟩ 7000 9000 .mitBetriebsbremse = .ja ∧ bremsartReicht ⟨3000, false, false⟩ 2000 3000 (.auflaufbremse .ja) = .offen ∧
    anhaengerAlleRaeder 5000 false false = false ∧ anhaengerAlleRaeder 5001 false false = true ∧ anhaengerAlleRaeder 1000 true false = true ∧ anhaengerAlleRaeder 700 true true = false := by decide

/-- **Anhänger reißt ab:** Über 1.500 kg muss er von selbst bremsen. Darunter genügt ein Sicherungsseil, wenn er eine Achse hat oder zwei eng beieinander. -/
theorem anhaenger_reisst_ab :
    abreissbremseNoetig ⟨1501, false, false⟩ .eine true = true ∧ abreissbremseNoetig ⟨1500, false, false⟩ .eine true = false ∧ abreissbremseNoetig ⟨1500, false, false⟩ .eine false = true ∧ abreissbremseNoetig ⟨1500, true, false⟩ .eine false = false ∧
    abreissbremseNoetig ⟨1500, false, false⟩ (.zwei 100) true = false ∧ abreissbremseNoetig ⟨1500, false, false⟩ (.zwei 101) true = true ∧ abreissbremseNoetig ⟨1500, false, false⟩ .mehr true = true := by decide

end AustrianLawLean.KFG.Bremsen
