import AustrianLawLean.Grundlagen.Wertung

/-!
# Pkw, Bus, Lkw, Moped, Wohnmobil: welche Art Fahrzeug das ist (§§ 2, 3 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 2 (`NOR40277000`), § 3 (`NOR40251887`). Was überhaupt ein Kraftfahrzeug ist, steht in `KFG.Geltung`, was ein Oldtimer ist, in `KFG.HistorischeFahrzeuge`.

* **Pkw oder Bus:** Bis acht Plätze neben dem Lenkerplatz ist es ein Pkw, ab neun ein Omnibus.
* **Lkw-Klassen:** bis 3.500 kg N1, bis 12.000 kg N2, darüber N3. Es zählt das zulässige Gesamtgewicht.
* **Anhänger:** Bis 750 kg ist er ein leichter Anhänger (O1). Darüber folgen O2 bis 3.500 kg, O3 bis 10.000 kg und O4.
* **Moped:** ein Kraftfahrzeug mit höchstens 45 km/h und beim Hubkolbenmotor höchstens 50 cm³. Wer es frisiert, fährt ein Motorrad und braucht dessen Führerschein.
* **Wohnmobil:** Tisch und Sitze, Betten, Kochstelle und Stauraum müssen da sein, und zwar fest eingebaut. Nur der Tisch darf herausnehmbar sein.
* **Seit wann:** § 2 gilt in dieser Fassung seit 24. April 2026, § 3 seit 21. April 2023. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §2` 97 Treffer, `§3` 6, OGH 13 und 1, VfGH 2 und 1, alle gelesen.

* **VwGH 91/11/0040, 1. 10. 1991** (`ECLI:AT:VWGH:1991:1991110040.X01`): Pkw und Omnibus unterscheiden sich nach der Zahl der Plätze. Ein Fahrzeug kann nicht beides zugleich sein.
* **OGH RS0065509, 19. 5. 1994** (`ECLI:AT:OGH0002:1994:RS0065509`): Beim Omnibus kommt es auf die »Zahl der tatsächlichen Plätze an und nicht auf die Genehmigung«.
* **OGH RS0065535, 14. 5. 1981** (`ECLI:AT:OGH0002:1978:RS0065535`): Ein als Moped zugelassenes Fahrzeug, das nach einem Umbau 90 km/h fährt, ist ein Motorrad.
* **VwGH Ra 2024/15/0078, 18. 12. 2025** (`ECLI:AT:VWGH:2025:RA2024150078.L01`): Auch für die NoVA richtet sich die Fahrzeugklasse nach § 3 KFG. Maßgeblich sind die Papiere des Fahrzeugs.

## Zweifel

* **Pkw und Omnibus nach der Klasse:** Für den Pkw nennt § 2 die Zahl von acht Personen außer dem Lenker, für den Omnibus mehr als acht. Dazwischen gibt es keine Lücke.
* **Bauart und Bestimmung,** etwa ob ein Auto vorwiegend Güter befördern soll, sind Eingaben.

* **Frisiertes Moped der Klasse L1e:** Nach § 2 Z 14 zählt jedes Fahrzeug dieser Klasse als Moped. Fährt es nach einem Umbau schneller als 45 km/h, spricht OGH RS0065535 für ein Motorrad. Das Modell gibt `offen` an.
* **Nachläufer:** Für ihn nennt § 2 Z 39 den Überhang von einem Fünftel der Ladung. Als Anhänger fällt er dem Wortlaut nach auch unter die Grenze von einem Viertel seiner Länge. Ist nur diese überschritten, bleibt das Ergebnis `offen`.
* **Alternative Kraftstoffe:** Die Liste in § 2 Z 47 beginnt mit „dazu zählt“. Andere Energien sind also nicht ausgeschlossen, das Modell gibt für sie `offen` an.

## Nicht modelliert

* @nicht-modelliert 10011384/p2/t1/satz1: Einleitung der Begriffe.
* @nicht-modelliert 10011384/p2/z2: Anhänger ist, was zum Ziehen durch Kraftfahrzeuge bestimmt ist oder so gezogen wird. Die 750 kg für leichte Anhänger stehen in `anhaengerklasse`.
* @nicht-modelliert 10011384/p2/z4b: Klasse L6e nach der EU-Verordnung.
* @nicht-modelliert 10011384/p2/z4c: Klasse L7e nach der EU-Verordnung.
* @nicht-modelliert 10011384/p2/z6: Beschreibung des Kombinationskraftwagens; die Grenze von acht Personen ist dieselbe wie beim Pkw.
* @nicht-modelliert 10011384/p2/z8: Beschreibung des Lastkraftwagens nach seiner Bestimmung.
* @nicht-modelliert 10011384/p2/z9: Beschreibung der Zugmaschine nach ihrer Bestimmung.
* @nicht-modelliert 10011384/p2/z10: Beschreibung des Sattelkraftfahrzeugs.
* @nicht-modelliert 10011384/p2/z11: Beschreibung des Sattelzugfahrzeugs.
* @nicht-modelliert 10011384/p2/z12: Beschreibung des Sattelanhängers.
* @nicht-modelliert 10011384/p2/z13: Beschreibung des Gelenkkraftfahrzeugs.
* @nicht-modelliert 10011384/p2/z16: Beschreibung des Motorrads mit Beiwagen.
* @nicht-modelliert 10011384/p2/z17: Beschreibung des Motordreirads.
* @nicht-modelliert 10011384/p2/z19: Beschreibung des Transportkarrens.
* @nicht-modelliert 10011384/p2/z21: Beschreibung der selbstfahrenden Arbeitsmaschine.
* @nicht-modelliert 10011384/p2/z22: Beschreibung der Anhänger-Arbeitsmaschine.
* @nicht-modelliert 10011384/p2/z22a: Spezialkraftwagen als Restgruppe.
* @nicht-modelliert 10011384/p2/z23: Beschreibung des Sonderkraftfahrzeugs.
* @nicht-modelliert 10011384/p2/z24: Beschreibung des Ausgleichkraftfahrzeugs.
* @nicht-modelliert 10011384/p2/z25: Beschreibung des Anhängewagens.
* @nicht-modelliert 10011384/p2/z25a: Beschreibung des Omnibusanhängers.
* @nicht-modelliert 10011384/p2/z26: Beschreibung des Einachsanhängers.
* @nicht-modelliert 10011384/p2/z26a: Beschreibung des Nachläufers.
* @nicht-modelliert 10011384/p2/z26c: Beschreibung des Starrdeichselanhängers.
* @nicht-modelliert 10011384/p2/z26d: Beschreibung des land- oder forstwirtschaftlichen Anhängers nach der EU-Richtlinie.
* @nicht-modelliert 10011384/p2/z26e: Beschreibung des gezogenen auswechselbaren Geräts.
* @nicht-modelliert 10011384/p2/z27: Beschreibung des Sonderanhängers.
* @nicht-modelliert 10011384/p2/z28: Beschreibung des Feuerwehrfahrzeugs.
* @nicht-modelliert 10011384/p2/z28b: Beschreibung des beschussgeschützten Fahrzeugs.
* @nicht-modelliert 10011384/p2/z28c: Beschreibung des Krankenwagens.
* @nicht-modelliert 10011384/p2/z28d: Beschreibung des Leichenwagens.
* @nicht-modelliert 10011384/p2/z30a: Gewicht heißt hier Masse.
* @nicht-modelliert 10011384/p2/z31: Eigengewicht, zum Teil nach EU-Regeln.
* @nicht-modelliert 10011384/p2/z32: Gesamtgewicht; die Summe rechnet `StVO.Geltungsbereich`.
* @nicht-modelliert 10011384/p2/z32a: Höchstgewicht ist eine Angabe des Erzeugers.
* @nicht-modelliert 10011384/p2/z33: Das höchste zulässige Gesamtgewicht setzt die Behörde für jedes Fahrzeug fest.
* @nicht-modelliert 10011384/p2/z33a: Zulässiges Gesamtgewicht unter bestimmten Bedingungen.
* @nicht-modelliert 10011384/p2/z34: Was eine Achslast ist.
* @nicht-modelliert 10011384/p2/z34a: Achshöchstlast ist eine Angabe des Erzeugers.
* @nicht-modelliert 10011384/p2/z35: Höchste zulässige Achslast, je Fahrzeug festgesetzt.
* @nicht-modelliert 10011384/p2/z35a: Was eine Sattellast ist.
* @nicht-modelliert 10011384/p2/z35b: Höchste zulässige Sattellast, je Fahrzeug festgesetzt.
* @nicht-modelliert 10011384/p2/z37: Höchste zulässige Nutzlast, je Fahrzeug festgesetzt.
* @nicht-modelliert 10011384/p2/z37a: Bauartgeschwindigkeit, eine technische Eingabe.
* @nicht-modelliert 10011384/p2/z37b: Beschreibung des landwirtschaftlichen Fahrzeugs.
* @nicht-modelliert 10011384/p2/z37c: Was ein Wendekreis ist.
* @nicht-modelliert 10011384/p2/z38: Beschreibung des Heeresfahrzeugs.
* @nicht-modelliert 10011384/p2/z42: Beschreibung des Fahrzeugs nach Schaustellerart.
* @nicht-modelliert 10011384/p2/z46: Fahrgestell nach EU-Recht.
* @nicht-modelliert 10011384/p3/abs1/satz1: Einleitung der Klassen.
* @nicht-modelliert 10011384/p3/abs1/z1: Klassen L1e bis L5e nach der EU-Verordnung.
* @nicht-modelliert 10011384/p3/abs1/z3: Klassen der Sonderkraftfahrzeuge nach der EU-Verordnung.
* @nicht-modelliert 10011384/p3/abs1/z4/satz1: Einleitung der Anhängerklassen.
* @nicht-modelliert 10011384/p3/abs1/z4/s1: Welche Last bei Sattel- und Zentralachsanhängern für die Klasse zählt.
* @nicht-modelliert 10011384/p3/abs1/z5: Sonderanhänger als eigene Gruppe.
* @nicht-modelliert 10011384/p3/abs2: Weitere Arten fallen in die Klasse, die ihrer Bauart entspricht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 3 KFG: Fahrzeugarten und Klassen (Pkw oder Bus, Lkw N1 bis N3, Anhänger O1 bis O4), Moped, Wohnmobil, Kraftwagenzug, Langgutfuhr, kombinierter Verkehr, unteilbare Ladung | `pkw_oder_bus`, `lkw_klassen`, `anhaenger_klassen`, `moped_grenzen`, `wohnmobil_ausstattung`

namespace AustrianLawLean.KFG.Fahrzeugarten

open Grundlagen.Wertung (Wertung)

/-- § 132: Was gilt für ältere Fahrzeuge? `ausnahme`: Für dieses Fahrzeug gilt eine Ausnahme von der heutigen Vorschrift, weil es vor ihr genehmigt oder zugelassen wurde. Dann bleibt das Ergebnis `offen`, denn oft gilt für das Fahrzeug eine frühere Fassung, die das Modell nicht rechnet. Die Module zu Ausrüstung, Leuchten und Bremsen verwenden diese Funktion. -/
def ohneAltausnahme (ausnahme ergebnis : Wertung) : Wertung := if ausnahme == .nein then ergebnis else .offen

/-! ### Klassen nach Plätzen und Gewicht -/

/-- Klassen für Autos zur Beförderung von Personen. -/
inductive KlasseM where
  | m1
  | m2
  | m3
  deriving DecidableEq, Repr

/-- § 2 Z 5 und 7, § 3 Abs 1 Z 2: Klasse nach Plätzen (ohne Lenkerplatz) und zulässigem Gesamtgewicht in kg. M1 ist der Pkw, M2 und M3 sind Omnibusse.
    * @key 10011384/p2/z5
    * @key 10011384/p2/z7 -/
def klasseM (plaetzeOhneLenker kg : Nat) : KlasseM := if plaetzeOhneLenker ≤ 8 then .m1 else if kg ≤ 5000 then .m2 else .m3

/-- § 2 Z 29: Ist es ein Mannschaftstransportfahrzeug? Dafür bestimmt und mehr als acht Plätze außer dem Lenkerplatz.
    * @key 10011384/p2/z29 -/
def istMannschaftstransport (fuerMannschaften : Bool) (plaetzeOhneLenker : Nat) : Bool := fuerMannschaften && decide (8 < plaetzeOhneLenker)

/-- Klassen für Autos zur Beförderung von Gütern. -/
inductive KlasseN where
  | n1
  | n2
  | n3
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 2: Klasse eines Lkw nach dem zulässigen Gesamtgewicht in kg.
    * @key 10011384/p3/abs1/z2/satz1 -/
def klasseN (kg : Nat) : KlasseN := if kg ≤ 3500 then .n1 else if kg ≤ 12000 then .n2 else .n3

/-- § 3 Abs 1 Z 2: Gruppe (1 bis 3) eines Lkw der Klasse N1 nach der Bezugsmasse in kg.
    * @key 10011384/p3/abs1/z2/strich1
    * @key 10011384/p3/abs1/z2/strich2
    * @key 10011384/p3/abs1/z2/strich3 -/
def gruppeN1 (bezugsmasse : Nat) : Nat := if bezugsmasse ≤ 1305 then 1 else if bezugsmasse ≤ 1760 then 2 else 3

/-- Klassen der Anhänger. -/
inductive KlasseO where
  | o1
  | o2
  | o3
  | o4
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 4: Klasse eines Anhängers nach dem zulässigen Gesamtgewicht in kg. O1 ist der leichte Anhänger (§ 2 Z 2). Bei Sattel-, Zentralachs- und Starrdeichselanhängern zählt statt des Gesamtgewichts die Summe der Achslasten.
    * @key 10011384/p3/abs1/z4/strich1
    * @key 10011384/p3/abs1/z4/strich2
    * @key 10011384/p3/abs1/z4/strich3
    * @key 10011384/p3/abs1/z4/strich4
    * @key 10011384/p3/abs1/z4/strich5 -/
def anhaengerklasse (kg : Nat) : KlasseO := if kg ≤ 750 then .o1 else if kg ≤ 3500 then .o2 else if kg ≤ 10000 then .o3 else .o4

/-! ### Räder, Moped, Motorrad -/

/-- § 2 Z 3: Ist es ein Kraftwagen? Mehrspurig mit mindestens vier Rädern; Zwillingsräder zählen als eines.
    * @key 10011384/p2/z3 -/
def istKraftwagen (mehrspurig : Bool) (raeder zwillingspaare : Nat) : Bool := mehrspurig && decide (4 ≤ raeder - zwillingspaare)

/-- Ein Zwei- oder Dreirad mit Motor. -/
structure Kraftrad where
  /-- Es ist ein Kraftfahrzeug, siehe `KFG.Geltung`. Ein gewöhnliches E-Bike ist keines. -/
  kraftfahrzeug : Bool
  raeder : Nat
  /-- Bauartgeschwindigkeit, wie das Fahrzeug jetzt gebaut ist, also auch nach einem Umbau. -/
  bauartKmh : Nat
  /-- Hubraum in cm³, wenn es einen Hubkolbenmotor hat. -/
  hubraum : Option Nat
  /-- Als Klasse L1e nach der EU-Verordnung genehmigt. -/
  klasseL1e : Bool
  deriving DecidableEq, Repr

/-- Höchstens 50 cm³ oder kein Hubkolbenmotor. -/
def kleinerMotor (k : Kraftrad) : Bool := k.hubraum.all (fun h => decide (h ≤ 50))

/-- § 2 Z 14 mit Z 4: Ist es ein Moped (Motorfahrrad)? Zwei oder drei Räder, höchstens 45 km/h und kleiner Motor, oder Klasse L1e. Fährt ein Fahrzeug der Klasse L1e nach einem Umbau schneller, bleibt es `offen`. Was kein Kraftfahrzeug ist, ist auch kein Moped.
    * @key 10011384/p2/z4
    * @key 10011384/p2/z14 -/
def istMoped (k : Kraftrad) : Wertung :=
  if !k.kraftfahrzeug then .nein
  else if decide (k.bauartKmh ≤ 45) && (((k.raeder == 2 || k.raeder == 3) && kleinerMotor k) || k.klasseL1e) then .ja
  else if k.klasseL1e then .offen else .nein

/-- § 2 Z 15: Ist es ein Motorrad? Zwei Räder, Klasse L3e und kein Moped.
    * @key 10011384/p2/z15 -/
def istMotorrad (k : Kraftrad) (klasseL3e : Bool) : Wertung := Wertung.und (Wertung.ofBool (k.kraftfahrzeug && k.raeder == 2 && klasseL3e)) (Wertung.nicht (istMoped k))

/-- § 2 Z 15a: Ist es ein Kleinmotorrad? Ein Motorrad mit höchstens 50 cm³ (wenn Hubkolbenmotor).
    * @key 10011384/p2/z15a -/
def istKleinmotorrad (k : Kraftrad) (klasseL3e : Bool) : Wertung := Wertung.und (istMotorrad k klasseL3e) (Wertung.ofBool (kleinerMotor k))

/-- § 2 Z 4a: Ist es ein dreirädriges Kraftfahrzeug? Drei symmetrische Räder und mehr als 50 cm³ oder mehr als 45 km/h.
    * @key 10011384/p2/z4a -/
def istDreiraedrig (k : Kraftrad) (symmetrisch : Bool) : Bool := k.kraftfahrzeug && k.raeder == 3 && symmetrisch && (k.hubraum.any (fun h => decide (50 < h)) || decide (45 < k.bauartKmh))

/-- § 2 Z 20: Passt das Fahrzeug nach Gewicht (kg) und Geschwindigkeit in die Gruppe der Motorkarren? Es muss auch zur wahlweisen Verwendung bestimmt sein, etwa als Lkw oder Zugmaschine.
    * @key 10011384/p2/z20 -/
def istMotorkarren (kg kmh : Nat) (wahlweiseVerwendung : Bool) : Bool := decide (kg ≤ 7000) && decide (kmh ≤ 40) && wahlweiseVerwendung

/-! ### Wohnmobil -/

/-- Was im Wohnbereich vorhanden ist. -/
structure Wohnbereich where
  tischUndSitze : Bool
  schlafplaetze : Bool
  kochgelegenheit : Bool
  stauraum : Bool
  /-- Alles außer dem Tisch ist fest eingebaut. -/
  festEingebaut : Bool
  deriving DecidableEq, Repr

/-- § 2 Z 28a: Ist es ein Wohnmobil? Klasse M1 mit allen vier Ausstattungen, fest eingebaut. Der Tisch darf herausnehmbar sein.
    * @key 10011384/p2/z28a/satz1
    * @key 10011384/p2/z28a/strich1
    * @key 10011384/p2/z28a/strich2
    * @key 10011384/p2/z28a/strich3
    * @key 10011384/p2/z28a/strich4
    * @key 10011384/p2/z28a/s1 -/
def istWohnmobil (k : KlasseM) (w : Wohnbereich) : Bool := k == .m1 && w.tischUndSitze && w.schlafplaetze && w.kochgelegenheit && w.stauraum && w.festEingebaut

/-! ### Züge, Ladung, Gewichte -/

/-- § 2 Z 30: Ist es ein Kraftwagenzug? Ein Anhänger über 750 kg oder mehr als ein Anhänger. Sattel- und Gelenkfahrzeuge sind es nicht. `anhaenger`: höchste zulässige Gesamtgewichte in kg.
    * @key 10011384/p2/z30 -/
def istKraftwagenzug (sattelOderGelenk : Bool) (anhaenger : List Nat) : Bool := !sattelOderGelenk && (anhaenger.any (fun g => decide (750 < g)) || decide (1 < anhaenger.length))

/-- § 2 Z 26b: Ist die Last auf der Kupplung klein genug für einen Zentralachsanhänger? Höchstens 10 Prozent seines Gesamtgewichts und höchstens 1.000 daN; der niedrigere Wert zählt. Das Modell setzt 1 daN gleich 1 kg.
    * @key 10011384/p2/z26b -/
def stuetzlastFuerZentralachse (gesamtgewicht stuetzlast : Nat) : Bool := decide (10 * stuetzlast ≤ gesamtgewicht) && decide (stuetzlast ≤ 1000)

/-- § 2 Z 33b: Bleibt der angehängte Anhänger unter der höchsten zulässigen Anhängelast? Bei Zentralachs-, Starrdeichsel- und Sattelanhängern zählt sein Gewicht ohne die Stützlast. Mehr als der Hersteller erlaubt, darf nie festgesetzt sein.
    * @key 10011384/p2/z33b/satz1
    * @key 10011384/p2/z33b/satz2
    * @key 10011384/p2/z33b/satz3 -/
def anhaengelastEingehalten (hoechste herstellerwert gewicht stuetzlast : Nat) (stuetzlastAbziehen : Bool) : Bool := decide ((if stuetzlastAbziehen then gewicht - stuetzlast else gewicht) ≤ min hoechste herstellerwert)

/-- § 2 Z 36: Höchste zulässige Belastung: höchstes zulässiges Gesamtgewicht minus Eigengewicht.
    * @key 10011384/p2/z36 -/
def hoechsteBelastung (hoechstesGesamtgewicht eigengewicht : Nat) : Nat := hoechstesGesamtgewicht - eigengewicht

/-- Womit lange Ladung fährt. -/
inductive Lang where
  /-- Kraftfahrzeug ohne Anhänger: seine Länge. -/
  | ohneAnhaenger (fahrzeug : Nat)
  /-- Letzter Anhänger: seine Länge. -/
  | mitAnhaenger (anhaenger : Nat)
  /-- Letzter Anhänger ist ein Nachläufer: seine Länge und die Länge der Ladung. -/
  | nachlaeufer (anhaenger ladung : Nat)
  deriving DecidableEq, Repr

/-- § 2 Z 39: Ist es eine Langgutfuhr? Fahrzeug samt Ladung länger als 14 m, oder die Ladung ragt hinten um mehr als ein Viertel der Fahrzeuglänge hinaus; beim Nachläufer um mehr als ein Fünftel der Ladungslänge. Ragt sie dort nur über ein Viertel des Nachläufers hinaus, bleibt es `offen`. Alle Längen in cm.
    * @key 10011384/p2/z39/satz1
    * @key 10011384/p2/z39/lita/satz1
    * @key 10011384/p2/z39/lita/litaa
    * @key 10011384/p2/z39/lita/litbb
    * @key 10011384/p2/z39/litb/satz1
    * @key 10011384/p2/z39/litb/litaa
    * @key 10011384/p2/z39/litb/litbb
    * @key 10011384/p2/z39/litb/litcc -/
def istLanggutfuhr (l : Lang) (samtLadung ueberhang : Nat) : Wertung :=
  if 1400 < samtLadung then .ja else match l with
    | .ohneAnhaenger f => Wertung.ofBool (decide (f < 4 * ueberhang))
    | .mitAnhaenger a => Wertung.ofBool (decide (a < 4 * ueberhang))
    | .nachlaeufer a lad => if lad < 5 * ueberhang then .ja else if a < 4 * ueberhang then .offen else .nein

/-- Ziel der Straßenfahrt im kombinierten Verkehr. -/
inductive Umschlag where
  /-- Bahnhof: der nächstgelegene technisch geeignete. -/
  | bahnhof (naechstgelegen : Bool)
  /-- Hafen: Luftlinie in km. -/
  | hafen (luftlinieKm : Nat)
  deriving DecidableEq, Repr

/-- § 2 Z 40: Zählt die Straßenfahrt als Vorlauf oder Nachlauf im kombinierten Verkehr? Zum nächsten geeigneten Bahnhof oder zu einem Hafen bis 150 km Luftlinie, auf der kürzesten zumutbaren Route. Container für die Hauptstrecke mindestens 6 m und höchstens 45 Fuß lang (Eingabe `behaelterPasst`). `hauptstreckeBahnOderSchiff`: Dazwischen fährt die Ladung mit Eisenbahn oder Schiff.
    * @key 10011384/p2/z40/satz1
    * @key 10011384/p2/z40/lita
    * @key 10011384/p2/z40/litb
    * @key 10011384/p2/z40/litc
    * @key 10011384/p2/z40/s1/satz1
    * @key 10011384/p2/z40/s1/satz2 -/
def istVorOderNachlauf (u : Umschlag) (hauptstreckeBahnOderSchiff behaelterPasst kuerzesteRoute : Bool) : Bool :=
  (match u with | .bahnhof n => n | .hafen km => decide (km ≤ 150)) && hauptstreckeBahnOderSchiff && behaelterPasst && kuerzesteRoute

/-- § 2 Z 41: Ist es eine Luftfederung? Mindestens 75 Prozent der Federwirkung durch Luft.
    * @key 10011384/p2/z41 -/
def istLuftfederung (prozentLuft : Nat) : Bool := decide (75 ≤ prozentLuft)

/-- § 2 Z 44: Ist es ein klimatisiertes Fahrzeug? Aufbau für temperaturgeführte Güter und Seitenwände von mindestens 45 mm.
    * @key 10011384/p2/z44 -/
def istKlimatisiert (temperaturgefuehrt : Bool) (wandMm : Nat) : Bool := temperaturgefuehrt && decide (45 ≤ wandMm)

/-- § 2 Z 45: Ist die Ladung unteilbar? Teilen wäre unverhältnismäßig teuer oder riskant, und ein normales Fahrzeug kann sie nicht befördern. Ob auch Ballast und Zubehör dazuzählen, sagt `zubehoerZaehltMit`.
    * @key 10011384/p2/z45/satz1 -/
def istUnteilbar (teilenUnverhaeltnismaessig : Wertung) (passtAufNormalesFahrzeug : Bool) : Wertung := Wertung.und teilenUnverhaeltnismaessig (Wertung.ofBool (!passtAufNormalesFahrzeug))

/-- § 2 Z 45 lit a und b: Gelten auch Ballastgewichte und Zubehör als unteilbar? Bei einer unteilbaren Ladung bis 10 Prozent ihres Gewichts, bei Kränen immer. Mehr Zubehör macht die Ladung selbst nicht teilbar.
    * @key 10011384/p2/z45/lita
    * @key 10011384/p2/z45/litb -/
def zubehoerZaehltMit (ladungUnteilbar : Wertung) (kran : Bool) (ladungKg zubehoerKg : Nat) : Wertung :=
  if kran then .ja else Wertung.und ladungUnteilbar (Wertung.ofBool (decide (10 * zubehoerKg ≤ ladungKg)))

/-- Womit ein Fahrzeug angetrieben wird. -/
inductive Energie where
  | benzinOderDiesel
  | strom
  | wasserstoff
  | erdgas
  | fluessiggas
  /-- Mechanische Energie aus Speichern im Fahrzeug. -/
  | mechanischerSpeicher
  /-- Energie, die das Gesetz nicht nennt, etwa ein synthetischer Kraftstoff. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 2 Z 47: Hat das Fahrzeug einen alternativen Antrieb? Ganz oder teilweise mit einer dieser Energien und nach der EU-Verordnung 2018/858 genehmigt. Die Liste ist nicht abschließend, für andere Energien bleibt es `offen`.
    * @key 10011384/p2/z47/satz1
    * @key 10011384/p2/z47/lita
    * @key 10011384/p2/z47/litb
    * @key 10011384/p2/z47/litc
    * @key 10011384/p2/z47/litd
    * @key 10011384/p2/z47/lite -/
def alternativerAntrieb (nachEuGenehmigt : Bool) (energien : List Energie) : Wertung :=
  if !nachEuGenehmigt then .nein else if energien.any (fun e => e != .benzinOderDiesel && e != .nichtGenannt) then .ja else if energien.contains .nichtGenannt then .offen else .nein

/-! ### Sätze -/

/-- **Pkw oder Bus:** Acht Plätze neben dem Lenker sind noch ein Pkw, neun ein Omnibus. -/
theorem pkw_oder_bus :
    klasseM 8 3000 = .m1 ∧ klasseM 9 3000 = .m2 ∧ klasseM 9 5000 = .m2 ∧ klasseM 9 5001 = .m3 ∧ klasseM 4 6000 = .m1 ∧ istMannschaftstransport true 9 = true ∧ istMannschaftstransport true 8 = false ∧ istMannschaftstransport false 9 = false := by decide

/-- **Lkw:** bis 3.500 kg N1, bis 12.000 kg N2, darüber N3. -/
theorem lkw_klassen :
    klasseN 3500 = .n1 ∧ klasseN 3501 = .n2 ∧ klasseN 12000 = .n2 ∧ klasseN 12001 = .n3 ∧ gruppeN1 1305 = 1 ∧ gruppeN1 1306 = 2 ∧ gruppeN1 1760 = 2 ∧ gruppeN1 1761 = 3 := by decide

/-- **Anhänger:** bis 750 kg O1, bis 3.500 kg O2, bis 10.000 kg O3, darüber O4. -/
theorem anhaenger_klassen :
    anhaengerklasse 750 = .o1 ∧ anhaengerklasse 751 = .o2 ∧ anhaengerklasse 3500 = .o2 ∧ anhaengerklasse 3501 = .o3 ∧ anhaengerklasse 10000 = .o3 ∧ anhaengerklasse 10001 = .o4 := by decide

/-- **Moped:** 45 km/h und 50 cm³. Frisiert auf 46 km/h ist es ein Motorrad, wenn es sonst zur Klasse L3e passt. War es als L1e genehmigt, bleibt das offen. Ein E-Bike ist kein Moped. -/
theorem moped_grenzen :
    istMoped ⟨true, 2, 45, some 50, false⟩ = .ja ∧ istMoped ⟨true, 2, 46, some 50, false⟩ = .nein ∧ istMoped ⟨true, 2, 45, some 51, false⟩ = .nein ∧ istMoped ⟨true, 2, 45, none, false⟩ = .ja ∧ istMoped ⟨true, 3, 45, none, false⟩ = .ja ∧ istMoped ⟨true, 4, 45, none, false⟩ = .nein ∧
    istMoped ⟨true, 2, 45, some 51, true⟩ = .ja ∧ istMoped ⟨true, 2, 46, none, true⟩ = .offen ∧ istMoped ⟨false, 2, 25, none, false⟩ = .nein ∧
    istMotorrad ⟨true, 2, 90, some 50, false⟩ true = .ja ∧ istMotorrad ⟨true, 2, 90, some 50, true⟩ true = .offen ∧ istMotorrad ⟨true, 2, 45, some 50, false⟩ true = .nein ∧ istMotorrad ⟨true, 3, 90, some 50, false⟩ true = .nein ∧ istMotorrad ⟨true, 2, 90, some 50, false⟩ false = .nein ∧ istMotorrad ⟨false, 2, 90, some 50, false⟩ true = .nein ∧
    istKleinmotorrad ⟨true, 2, 90, some 50, false⟩ true = .ja ∧ istKleinmotorrad ⟨true, 2, 90, some 51, false⟩ true = .nein ∧
    istDreiraedrig ⟨true, 3, 45, some 51, false⟩ true = true ∧ istDreiraedrig ⟨true, 3, 46, none, false⟩ true = true ∧ istDreiraedrig ⟨true, 3, 45, some 50, false⟩ true = false ∧ istDreiraedrig ⟨true, 3, 46, none, false⟩ false = false ∧ istDreiraedrig ⟨true, 2, 46, none, false⟩ true = false ∧ istDreiraedrig ⟨false, 3, 46, none, false⟩ true = false := by decide

/-- **Kraftwagen und Motorkarren:** vier Räder, Zwillingsräder zählen als eines. Der Motorkarren hat höchstens 7.000 kg und 40 km/h. -/
theorem kraftwagen_raeder :
    istKraftwagen true 4 0 = true ∧ istKraftwagen true 3 0 = false ∧ istKraftwagen true 4 1 = false ∧ istKraftwagen true 6 2 = true ∧ istKraftwagen false 4 0 = false ∧
    istMotorkarren 7000 40 true = true ∧ istMotorkarren 7001 40 true = false ∧ istMotorkarren 7000 41 true = false ∧ istMotorkarren 7000 40 false = false := by decide

/-- **Wohnmobil:** Fehlt eines der vier Dinge oder ist es nicht fest eingebaut, ist es kein Wohnmobil. -/
theorem wohnmobil_ausstattung :
    istWohnmobil .m1 ⟨true, true, true, true, true⟩ = true ∧ istWohnmobil .m1 ⟨false, true, true, true, true⟩ = false ∧ istWohnmobil .m1 ⟨true, false, true, true, true⟩ = false ∧ istWohnmobil .m1 ⟨true, true, false, true, true⟩ = false ∧
    istWohnmobil .m1 ⟨true, true, true, false, true⟩ = false ∧ istWohnmobil .m1 ⟨true, true, true, true, false⟩ = false ∧ istWohnmobil .m2 ⟨true, true, true, true, true⟩ = false := by decide

/-- **Züge und Lasten:** Ein Anhänger über 750 kg oder ein zweiter Anhänger macht den Kraftwagenzug. Die Stützlast senkt die Anhängelast. -/
theorem zug_und_lasten :
    istKraftwagenzug false [750] = false ∧ istKraftwagenzug false [751] = true ∧ istKraftwagenzug false [400, 400] = true ∧ istKraftwagenzug true [9000] = false ∧ istKraftwagenzug false [] = false ∧
    stuetzlastFuerZentralachse 7500 750 = true ∧ stuetzlastFuerZentralachse 7500 751 = false ∧ stuetzlastFuerZentralachse 18000 1000 = true ∧ stuetzlastFuerZentralachse 18000 1001 = false ∧
    anhaengelastEingehalten 1500 1500 1575 75 true = true ∧ anhaengelastEingehalten 1500 1500 1576 75 true = false ∧ anhaengelastEingehalten 1500 1500 1575 75 false = false ∧ anhaengelastEingehalten 2000 1500 1501 0 false = false ∧ anhaengelastEingehalten 1500 2000 1501 0 false = false ∧ anhaengelastEingehalten 1500 1500 1500 0 false = true ∧
    hoechsteBelastung 3500 2100 = 1400 := by decide

/-- **Lange Ladung:** über 14 m oder mehr als ein Viertel Überhang, beim Nachläufer mehr als ein Fünftel der Ladung. Ragt sie dort nur mehr als ein Viertel über den kurzen Nachläufer hinaus, bleibt es offen. -/
theorem langgutfuhr_grenzen :
    istLanggutfuhr (.ohneAnhaenger 800) 1400 200 = .nein ∧ istLanggutfuhr (.ohneAnhaenger 800) 1401 200 = .ja ∧ istLanggutfuhr (.ohneAnhaenger 800) 1001 201 = .ja ∧
    istLanggutfuhr (.mitAnhaenger 600) 750 150 = .nein ∧ istLanggutfuhr (.mitAnhaenger 600) 751 151 = .ja ∧
    istLanggutfuhr (.nachlaeufer 800 1000) 1300 200 = .nein ∧ istLanggutfuhr (.nachlaeufer 800 1000) 1300 201 = .ja ∧ istLanggutfuhr (.nachlaeufer 799 1000) 1300 200 = .offen ∧ istLanggutfuhr (.nachlaeufer 300 1000) 1401 0 = .ja := by decide

/-- **Kombinierter Verkehr und Technik:** Hafen bis 150 km Luftlinie; Luftfederung ab 75 Prozent; Kühlwagen ab 45 mm Wand. -/
theorem kombinierter_verkehr :
    istVorOderNachlauf (.hafen 150) true true true = true ∧ istVorOderNachlauf (.hafen 151) true true true = false ∧ istVorOderNachlauf (.bahnhof true) true true true = true ∧ istVorOderNachlauf (.bahnhof false) true true true = false ∧ istVorOderNachlauf (.bahnhof true) false true true = false ∧ istVorOderNachlauf (.bahnhof true) true false true = false ∧ istVorOderNachlauf (.bahnhof true) true true false = false ∧
    istLuftfederung 75 = true ∧ istLuftfederung 74 = false ∧ istKlimatisiert true 45 = true ∧ istKlimatisiert true 44 = false ∧ istKlimatisiert false 45 = false := by decide

/-- **Unteilbar und alternativ:** Zubehör bis 10 Prozent zählt zur unteilbaren Ladung. Ist es schwerer, zählt nur das Zubehör nicht mit. Hybrid zählt als alternativer Antrieb, reiner Diesel nicht. -/
theorem unteilbar_und_alternativ :
    istUnteilbar .ja false = .ja ∧ istUnteilbar .ja true = .nein ∧ istUnteilbar .nein false = .nein ∧ istUnteilbar .offen false = .offen ∧
    zubehoerZaehltMit .ja false 50000 5000 = .ja ∧ zubehoerZaehltMit .ja false 50000 5001 = .nein ∧ zubehoerZaehltMit .ja true 50000 20000 = .ja ∧ zubehoerZaehltMit .nein false 50000 5000 = .nein ∧ zubehoerZaehltMit .offen false 50000 5000 = .offen ∧
    alternativerAntrieb true [.benzinOderDiesel, .strom] = .ja ∧ alternativerAntrieb true [.benzinOderDiesel] = .nein ∧ alternativerAntrieb false [.strom] = .nein ∧ alternativerAntrieb true [.benzinOderDiesel, .nichtGenannt] = .offen ∧ alternativerAntrieb true [.nichtGenannt, .strom] = .ja ∧ [Energie.strom, .wasserstoff, .erdgas, .fluessiggas, .mechanischerSpeicher].all (fun e => alternativerAntrieb true [e] == .ja) = true := by decide

/-- **Alte Fahrzeuge:** Nur wenn keine Ausnahme des § 132 greift, gilt das heutige Ergebnis. -/
theorem altausnahme_offen :
    ohneAltausnahme .nein .ja = .ja ∧ ohneAltausnahme .nein .nein = .nein ∧ ohneAltausnahme .ja .ja = .offen ∧ ohneAltausnahme .ja .nein = .offen ∧ ohneAltausnahme .offen .ja = .offen := by decide

end AustrianLawLean.KFG.Fahrzeugarten
