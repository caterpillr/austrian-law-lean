import AustrianLawLean.Grundlagen.Wertung

/-!
# Gurtpflicht und Helmpflicht (§ 106 Abs 2, 3, 4, 7 bis 9 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 106 (`NOR40251915`).

* **Gurt:** Hat der Sitz einen Gurt, muss ihn jeder verwenden, der dort sitzt. Jeder ist für sich selbst verantwortlich, bei Kindern unter 14 Jahren der Lenker. Braucht ein Kind keinen Kindersitz, etwa im Taxi, muss es sich trotzdem angurten.
* **Ausnahmen:** etwa beim Einparken, für Taxilenker mit Fahrgast und in Linienbussen auf Strecken bis 100 km.
* **Helm:** auf Motorrad und Moped, auf Quads und auf vielen Dreirädern. In einer geschlossenen Kabine mit gleichwertigem Gurtsystem nicht.
* **Unfall ohne Gurt oder Helm:** Man bekommt weniger Schmerzengeld, wenn die Verletzung mit Gurt oder Helm leichter gewesen wäre. Beweisen muss das Gegenteil der Verletzte. Andere Ansprüche, etwa Heilungskosten oder Verdienstausfall, werden deswegen nicht gekürzt.
* **Seit wann:** Die Fassung gilt seit 21. April 2023. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §106` 17 Treffer, OGH 11, VfGH 2, alle gelesen.

* **OGH 2 Ob 130/21p, 27. 1. 2022** (RS0133911): Wer nicht angegurtet war und dadurch das Auto beschädigt, haftet dafür nicht wegen der Gurtpflicht. Sie soll keine »Sachschäden durch beförderte Personen am Fahrzeug« verhindern.
* **OGH 8 Ob 98/79, 13. 9. 1979** (RS0038671, zuletzt 8 Ob 45/87, 9. 2. 1988): Das Schmerzengeld wird nicht gekürzt, wenn auch mit Gurt gleich schwere Verletzungen entstanden wären. Der Verletzte muss das nur wahrscheinlich machen.
* **OGH 2 Ob 67/81, 26. 5. 1981** (RS0038646): Wer in einem Pkw ohne Gurte mitfährt, trägt deswegen kein Mitverschulden.
* **OGH 2 Ob 51/86, 14. 10. 1986** (RS0065859): Mitfahrer dürfen Liegesitze auch während der Fahrt benützen.

## Zweifel

* **Besondere Verkehrslage:** Wann sie das Fahren ohne Gurt oder Helm rechtfertigt, sagt das Gesetz nicht. Eingabe des Modells.
* **Taxilenker ohne Fahrgast:** Die Ausnahme gilt nur bei der Beförderung eines Fahrgastes. Auf der Leerfahrt muss sich der Lenker nach dem Wortlaut angurten.

## Nicht modelliert

* @nicht-modelliert 10011384/p106/abs9/s1: Befristung, Ausstellen und Mitführen der Bestätigung.
* Strafen (50 oder 100 Euro): `KFG.Strafen`. Kinder: `KFG.Kindersitz`.
* Wie stark das Schmerzengeld gekürzt wird.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 106 Abs 2, 3, 4, 7 bis 9 KFG: Gurtpflicht und Helmpflicht mit Ausnahmen, weniger Schmerzengeld ohne Gurt oder Helm, Hinweis im Reisebus | `gurt_taxi`, `gurt_kind_im_taxi`, `gurt_linienbus_hundert_km`, `ohne_gurt_nur_schmerzengeld`, `helm_beispiele`

namespace AustrianLawLean.KFG.GurtUndHelm

open Grundlagen.Wertung (Wertung)

/-- Umstände, die von der Gurtpflicht befreien können (Abs 3). -/
inductive Umstand where
  | keiner
  /-- Ganz geringe Gefahr, etwa beim Einparken oder langsamen Rückwärtsfahren. -/
  | einparken
  /-- Besondere Verkehrslage. `rechtfertigt`: Sie rechtfertigt es, ohne Gurt zu fahren. -/
  | verkehrslage (rechtfertigt : Wertung)
  /-- Der Gurt lässt sich wegen der Körpergröße oder schwerster Beeinträchtigung nicht richtig verwenden. -/
  | koerperlichUnmoeglich
  /-- Einsatzfahrzeug oder Polizeifahrzeug. `unvereinbar`: Der Gurt passt nicht zum Zweck der Fahrt. -/
  | einsatz (unvereinbar : Wertung)
  /-- Straßenaufsichtsorgan bei einem Sondertransport. `erschwert`: Der Gurt würde das Regeln des Verkehrs erschweren. -/
  | transportbegleitung (erschwert : Wertung)
  /-- Lenker eines Taxis im Dienst. -/
  | taxilenker (mitFahrgast schuelertransport : Bool)
  /-- Linienbus mit der Länge der Strecke in Kilometern. -/
  | linienbus (streckeKm : Nat)
  /-- Fahrgast im Bus, der kurz aufsteht. -/
  | kurzAufgestanden
  deriving DecidableEq, Repr

/-- § 106 Abs 2 Satz 1 und Abs 3: Muss man den Gurt anlegen? Gemeint sind Lenker und Mitfahrer ab 14 Jahren.
    * @key 10011384/p106/abs2/satz1
    * @key 10011384/p106/abs3/satz1
    * @key 10011384/p106/abs3/z1
    * @key 10011384/p106/abs3/z2
    * @key 10011384/p106/abs3/z3
    * @key 10011384/p106/abs3/z4
    * @key 10011384/p106/abs3/z5
    * @key 10011384/p106/abs3/z6 -/
def gurtpflicht (sitzHatGurt : Bool) (u : Umstand) : Wertung :=
  if !sitzHatGurt then .nein else
  match u with
  | .keiner => .ja
  | .einparken | .koerperlichUnmoeglich | .kurzAufgestanden => .nein
  | .verkehrslage w | .einsatz w | .transportbegleitung w => Wertung.nicht w
  | .taxilenker mitFahrgast schuelertransport => Wertung.ofBool (!mitFahrgast || schuelertransport)
  | .linienbus km => Wertung.ofBool (decide (100 < km))

/-- § 106 Abs 2 Satz 1 letzter Satzteil: Muss ein Kind unter 14 Jahren selbst den Gurt verwenden? `abs5Gilt`: Der Lenker muss das Kind nach Abs 5 sichern, siehe `KFG.Kindersitz`; dann `none`. Gilt Abs 5 nicht, etwa im Taxi, bleibt es bei der Gurtpflicht für alle. Sie fällt weg, wenn der Gurt wegen der Körpergröße nicht passt. -/
def gurtpflichtKind (abs5Gilt sitzHatGurt : Bool) (u : Umstand) : Option Wertung := if abs5Gilt then none else some (gurtpflicht sitzHatGurt u)

/-- Fahrzeuge, bei denen die Helmpflicht in Frage kommt (Abs 7). -/
inductive Fahrzeug where
  /-- Motorrad, Moped, Motorrad mit Beiwagen. -/
  | kraftrad
  /-- Dreirädriges Fahrzeug, das als Kraftwagen genehmigt ist, mit seinem Eigengewicht in Kilogramm. -/
  | dreirad (eigengewicht : Nat)
  /-- Fahrzeug mit vier oder mehr Rädern und Lenkstange, etwa ein Quad, mit seiner Bauartgeschwindigkeit in km/h. -/
  | quad (kmh : Nat)
  | auto
  deriving DecidableEq, Repr

/-- Umstände, die von der Helmpflicht befreien können (Abs 7 und 8). -/
inductive Helmausnahme where
  | keine
  /-- Geschlossene Kabine mit gleichwertigem Sicherungssystem. -/
  | kabine
  /-- Ganz geringe Gefahr, etwa beim Einparken. -/
  | einparken
  | verkehrslage (rechtfertigt : Wertung)
  /-- Der Helm passt wegen der körperlichen Beschaffenheit nicht. -/
  | koerperlichUnmoeglich
  deriving DecidableEq, Repr

/-- § 106 Abs 7 und 8: Muss man einen Helm tragen? Gilt für Lenker und Mitfahrer.
    * @key 10011384/p106/abs7/satz1
    * @key 10011384/p106/abs7/z1
    * @key 10011384/p106/abs7/z2
    * @key 10011384/p106/abs7/z3
    * @key 10011384/p106/abs7/s1/satz1
    * @key 10011384/p106/abs8/satz1
    * @key 10011384/p106/abs8/z1
    * @key 10011384/p106/abs8/z2 -/
def helmpflicht (f : Fahrzeug) (a : Helmausnahme) : Wertung :=
  let erfasst := match f with
    | .kraftrad => true
    | .dreirad kg => decide (400 < kg)
    | .quad kmh => decide (25 < kmh)
    | .auto => false
  if !erfasst then .nein else
  match a with
  | .keine => .ja
  | .verkehrslage w => Wertung.nicht w
  | _ => .nein

/-- Was der Verletzte vom Unfallgegner verlangt. -/
inductive Anspruch where
  | schmerzengeld
  | heilungskosten
  | verdienstausfall
  | sachschaden
  deriving DecidableEq, Repr

/-- § 106 Abs 2 Satz 2 und 3, Abs 7: Wird der Anspruch gekürzt, weil jemand trotz Pflicht keinen Gurt oder Helm verwendet hat? `gleichSchwer`: Der Verletzte weist nach, dass die Verletzung sonst gleich schwer gewesen wäre.
    * @key 10011384/p106/abs2/satz2
    * @key 10011384/p106/abs2/satz3
    * @key 10011384/p106/abs7/s1/satz2
    * @key 10011384/p106/abs7/s1/satz3 -/
def anspruchGekuerzt (pflicht : Wertung) (verwendet gleichSchwer : Bool) (a : Anspruch) : Wertung :=
  if verwendet || gleichSchwer || a != .schmerzengeld then .nein else pflicht

/-- § 106 Abs 9: Wofür die Behörde festgestellt hat, dass Gurt, Rückhalteeinrichtung oder Helm nicht verwendbar sind. -/
inductive Feststellung where
  /-- Ganz allgemein. -/
  | allgemein
  /-- Nur für bestimmte Sitze, Fahrzeuge oder Kindersitze. -/
  | nurBestimmte
  deriving DecidableEq, Repr

/-- § 106 Abs 9: Deckt die Feststellung diese Fahrt? `betroffen`: Der benützte Sitz, das Fahrzeug oder der Kindersitz ist darin genannt.
    * @key 10011384/p106/abs9/satz1
    * @key 10011384/p106/abs9/satz2
    * @key 10011384/p106/abs9/z1/satz1
    * @key 10011384/p106/abs9/z1/lita
    * @key 10011384/p106/abs9/z1/litb
    * @key 10011384/p106/abs9/z1/litc
    * @key 10011384/p106/abs9/z2/satz1
    * @key 10011384/p106/abs9/z2/lita
    * @key 10011384/p106/abs9/z2/litb -/
def feststellungDeckt (f : Feststellung) (betroffen : Bool) : Bool := f == .allgemein || betroffen

/-- § 106 Abs 4: Wie im Bus auf die Gurtpflicht hingewiesen wird. -/
inductive Hinweis where
  | lenker
  | begleiterOderGruppenleiter
  | video
  /-- Schild oder Bild nach EU-Muster. `anJedemSitz`: an jedem Sitzplatz gut sichtbar. -/
  | schild (anJedemSitz : Bool)
  deriving DecidableEq, Repr

/-- § 106 Abs 4: Hat der Bus genug auf die Gurtpflicht hingewiesen? Eine der vier Arten genügt. Im Linienbus ist kein Hinweis nötig.
    * @key 10011384/p106/abs4/satz1
    * @key 10011384/p106/abs4/satz2
    * @key 10011384/p106/abs4/z1
    * @key 10011384/p106/abs4/z2
    * @key 10011384/p106/abs4/z3
    * @key 10011384/p106/abs4/z4 -/
def hinweisReicht (linienverkehr : Bool) (hinweise : List Hinweis) : Bool := linienverkehr || hinweise.any (· != .schild false)

/-! ### Sätze -/

/-- **Gurt:** Pflicht auf jedem Sitz mit Gurt. Beim Einparken nicht. -/
theorem gurt_beispiele :
    gurtpflicht true .keiner = .ja ∧ gurtpflicht false .keiner = .nein ∧ gurtpflicht true .einparken = .nein ∧ gurtpflicht true .koerperlichUnmoeglich = .nein ∧ gurtpflicht true .kurzAufgestanden = .nein ∧ gurtpflicht true (.verkehrslage .ja) = .nein ∧ gurtpflicht true (.verkehrslage .nein) = .ja ∧
    gurtpflicht true (.einsatz .ja) = .nein ∧ gurtpflicht true (.einsatz .nein) = .ja ∧ gurtpflicht true (.transportbegleitung .ja) = .nein ∧ gurtpflicht true (.transportbegleitung .offen) = .offen := by decide

/-- **Taxi:** Der Lenker muss sich mit Fahrgast nicht angurten, auf der Leerfahrt und beim Schülertransport schon. -/
theorem gurt_taxi :
    gurtpflicht true (.taxilenker true false) = .nein ∧ gurtpflicht true (.taxilenker false false) = .ja ∧ gurtpflicht true (.taxilenker true true) = .ja := by decide

/-- **Kind im Taxi:** Es muss sich angurten, außer der Gurt passt wegen der Körpergröße nicht. -/
theorem gurt_kind_im_taxi :
    gurtpflichtKind false true .keiner = some .ja ∧ gurtpflichtKind false true .koerperlichUnmoeglich = some .nein ∧ gurtpflichtKind false false .keiner = some .nein ∧ gurtpflichtKind true true .keiner = none := by decide

/-- **Linienbus:** Bis 100 km Streckenlänge keine Gurtpflicht. -/
theorem gurt_linienbus_hundert_km : gurtpflicht true (.linienbus 100) = .nein ∧ gurtpflicht true (.linienbus 101) = .ja := by decide

/-- **Helm:** Beispiele mit den Grenzen 400 kg und 25 km/h. -/
theorem helm_beispiele :
    helmpflicht .kraftrad .keine = .ja ∧ helmpflicht (.dreirad 400) .keine = .nein ∧ helmpflicht (.dreirad 401) .keine = .ja ∧ helmpflicht (.quad 25) .keine = .nein ∧ helmpflicht (.quad 26) .keine = .ja ∧ helmpflicht .auto .keine = .nein ∧
    helmpflicht .kraftrad .kabine = .nein ∧ helmpflicht .kraftrad .einparken = .nein ∧ helmpflicht .kraftrad .koerperlichUnmoeglich = .nein ∧ helmpflicht .kraftrad (.verkehrslage .ja) = .nein ∧ helmpflicht .kraftrad (.verkehrslage .nein) = .ja := by decide

/-- **Nur das Schmerzengeld** wird gekürzt, und nicht, wenn die Verletzung auch mit Gurt gleich schwer gewesen wäre. -/
theorem ohne_gurt_nur_schmerzengeld :
    anspruchGekuerzt .ja false false .schmerzengeld = .ja ∧ anspruchGekuerzt .ja false false .heilungskosten = .nein ∧ anspruchGekuerzt .ja false false .verdienstausfall = .nein ∧ anspruchGekuerzt .ja false false .sachschaden = .nein ∧ anspruchGekuerzt .ja false true .schmerzengeld = .nein ∧ anspruchGekuerzt .ja true false .schmerzengeld = .nein ∧ anspruchGekuerzt .nein false false .schmerzengeld = .nein := by decide

/-- **Reisebus:** Ein Hinweis genügt, ein Schild aber nur, wenn es an jedem Sitz hängt. -/
theorem gurt_hinweis_im_bus :
    hinweisReicht false [.video] = true ∧ hinweisReicht false [.lenker] = true ∧ hinweisReicht false [.begleiterOderGruppenleiter] = true ∧ hinweisReicht false [.schild false] = false ∧ hinweisReicht false [.schild true] = true ∧ hinweisReicht false [] = false ∧ hinweisReicht true [] = true := by decide

/-- **Bestätigung der Behörde:** Gilt sie nur für bestimmte Sitze, hilft sie auf anderen nicht. -/
theorem gurt_bestaetigung_reichweite :
    feststellungDeckt .allgemein false = true ∧ feststellungDeckt .nurBestimmte false = false ∧ feststellungDeckt .nurBestimmte true = true := by decide

end AustrianLawLean.KFG.GurtUndHelm
