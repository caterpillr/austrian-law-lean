import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Langsame Fahrzeuge, Begleitfahrzeuge und andere Sonderregeln (§§ 87 bis 98 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 87 (`NOR40279593`), § 88 (`NOR12147226`), § 89 (`NOR12147227`), § 89a (`NOR12147228`), § 90 (`NOR12147229`), § 91 (`NOR12147230`), § 91a (`NOR12147231`), § 92 (`NOR40277040`), § 93 (`NOR12147233`), § 93a (`NOR12147234`), § 94 (`NOR40180893`), § 95 (`NOR12147236`), § 96 (`NOR40227850`), § 97 (`NOR40277042`), § 98 (`NOR40030637`).

* **Fahrzeuge bis 10 km/h:** Sie brauchen hinten eine weiße Tafel »10 km«, dürfen nicht übermäßig laut sein, und der Lenker führt eine Bescheinigung mit. Ferngesteuerte sind erlaubt, wenn jemand in der Nähe steht und einen Notschalter hat.
* **Begleitung von Sondertransporten:** Das Begleitfahrzeug braucht ein Gutachten, das fünf Jahre gilt und mitzuführen ist.
* **Schneller zur Probe:** Der Landeshauptmann kann erlauben, auf Freilandstraßen zur Erprobung schneller zu fahren, als für das Fahrzeug vorgesehen ist.
* **Tiertransporter:** ausbruchsicher, rutschfest, gegen das Wetter geschützt und gelüftet.
* **Seit wann:** § 87 gilt in dieser Fassung seit 30. Juli 2026, § 91a seit 20. Juli 1982, § 92 und § 97 seit 24. April 2026, § 94 seit 1. Oktober 2016, § 96 seit 16. Dezember 2020, § 98 seit 25. Mai 2002. Die übrigen Bestimmungen sind älter. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §87` 1 Treffer, `§96` 1, `§98` 3. Die beiden ersten enthalten keinen Text. Zu `§98` betrifft einer (Ra 2022/02/0085, 15. 3. 2024) nur, nach welcher Bestimmung gestraft wird.

## Zweifel

* **Nähe bei der Fernsteuerung:** Wie nah die Person beim Fahrzeug sein muss, sagt § 96 Abs 1 nicht. Sie muss Gefahren rechtzeitig erkennen können. Eingabe des Modells.

## Nicht modelliert

* @nicht-modelliert 10011384/p87/abs1: Bau und Ausstattung von Omnibussen.
* @nicht-modelliert 10011384/p87/abs2: Lenkerplatz im Omnibus.
* @nicht-modelliert 10011384/p87/abs3: Omnibusanhänger.
* @nicht-modelliert 10011384/p87/abs5: Verordnung über Omnibusse.
* @nicht-modelliert 10011384/p87/abs6: Arrestantenfahrzeuge.
* @nicht-modelliert 10011384/p88: Kombinationskraftwagen.
* @nicht-modelliert 10011384/p89: Verordnung über Elektrofahrzeuge.
* @nicht-modelliert 10011384/p89a: Verordnung über Kraftgas.
* @nicht-modelliert 10011384/p90: Verordnung über Zugmaschinen.
* @nicht-modelliert 10011384/p91: Verordnung über Transportkarren und Motorkarren.
* @nicht-modelliert 10011384/p91a/abs1: Bau nach Art und Zahl der Tiere.
* @nicht-modelliert 10011384/p92/abs1: Fahrzeuge für gefährliche Güter.
* @nicht-modelliert 10011384/p92/abs2: Übergangsregel bis 30. Juni 2007.
* @nicht-modelliert 10011384/p93: Verordnung über Arbeitsmaschinen.
* @nicht-modelliert 10011384/p93a: Verordnung über Krafträder.
* @nicht-modelliert 10011384/p94/abs2/satz4: Verordnung über Begleitfahrzeuge.
* @nicht-modelliert 10011384/p94/abs2/satz5: Anmerkung des RIS zu einer Novelle.
* @nicht-modelliert 10011384/p94/abs2/satz6: Anmerkung des RIS zu einer Novelle.
* @nicht-modelliert 10011384/p95: Verordnung über Sonderkraftfahrzeuge.
* @nicht-modelliert 10011384/p96/abs2: Verordnung über Fahrzeuge bis 10 km/h.
* @nicht-modelliert 10011384/p96/abs3: Ausstellen der Bescheinigung.
* @nicht-modelliert 10011384/p96/abs4/satz1: Bescheinigung durch den Hersteller.
* @nicht-modelliert 10011384/p96/abs4/satz2: Inhalt dieser Bescheinigung.
* @nicht-modelliert 10011384/p96/abs6: aufgehoben.
* @nicht-modelliert 10011384/p96/abs7/satz2: Inhalt der Bewilligung.
* @nicht-modelliert 10011384/p97: Heeresfahrzeuge.
* @nicht-modelliert 10011384/p98/abs1: Verordnung über Höchstgeschwindigkeiten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 91a, 94, 96, 98 KFG: Fahrzeuge bis 10 km/h, auch ferngesteuert, Begleitfahrzeuge für Sondertransporte, Tiertransporter, schnellere Probefahrten (Rest der §§ 87 bis 98 nicht modelliert) | `zehn_kmh_fahrzeug`, `begleitfahrzeug_gutachten`, `tiertransporter`

namespace AustrianLawLean.KFG.Sonderfahrzeuge

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Wie das langsame Fahrzeug gelenkt wird. -/
inductive Lenkung where
  | mitLenker
  /-- Ferngesteuert. `nahe`: Die Person ist nahe genug, um Gefahren rechtzeitig zu erkennen. `notschalter`: Sie kann das Fahrzeug jederzeit anhalten. -/
  | fernsteuerung (nahe : Wertung) (notschalter : Bool)
  deriving DecidableEq, Repr

/-- § 96 Abs 1, 5 und 7: Darf ein Fahrzeug, das nur für diese Geschwindigkeit gebaut ist, nach dieser Sonderregel auf der Straße fahren? `none`: Es ist für mehr als 10 km/h gebaut, die Sonderregel gilt nicht. `leise`: Es kann keinen übermäßigen Lärm machen. `tafel`: Hinten ist die weiße Tafel »10 km« gut sichtbar. `bescheinigung`: Der Lenker führt sie mit. `zuGross`: Es überschreitet die Grenzen der Verordnung. `bewilligt`: Der Landeshauptmann hat das bewilligt.
    * @key 10011384/p96/abs1/satz1
    * @key 10011384/p96/abs1/satz2
    * @key 10011384/p96/abs1/satz3
    * @key 10011384/p96/abs1/satz4
    * @key 10011384/p96/abs1/satz5
    * @key 10011384/p96/abs5
    * @key 10011384/p96/abs7/satz1 -/
def langsamesFahrzeug (bauartKmh : Nat) (l : Lenkung) (leise tafel bescheinigung zuGross bewilligt : Bool) : Option Wertung :=
  if 10 < bauartKmh then none else some <| Wertung.und (Wertung.ofBool (leise && tafel && bescheinigung && (!zuGross || bewilligt))) <|
    match l with
    | .mitLenker => .ja
    | .fernsteuerung nahe notschalter => Wertung.und nahe (Wertung.ofBool notschalter)

/-- § 96 Abs 4 Satz 3: Bis wann muss der Hersteller das Verzeichnis der Bescheinigungen aufbewahren? `letzte`: Ausstellung der letzten Bescheinigung darin.
    * @key 10011384/p96/abs4/satz3 -/
def verzeichnisBis (letzte : Datum) : Datum := letzte.plusJahre 10

/-- § 94: Darf dieses Fahrzeug heute einen Sondertransport begleiten? `eingetragen`: Der Zweck steht im Zulassungsschein. `gutachten`: Tag des Gutachtens der Landesprüfstelle, falls es eines gibt. `mitgefuehrt`: Das Straßenaufsichtsorgan hat es dabei.
    * @key 10011384/p94/abs1
    * @key 10011384/p94/abs2/satz1
    * @key 10011384/p94/abs2/satz2
    * @key 10011384/p94/abs2/satz3 -/
def begleitungErlaubt (eingetragen : Bool) (gutachten : Option Datum) (mitgefuehrt : Bool) (heute : Datum) : Bool :=
  eingetragen && mitgefuehrt && match gutachten with
    | some g => Datum.le g heute && Datum.lt heute (g.plusJahre 5)
    | none => false

/-- Ausstattung eines Tiertransporters. -/
structure Tiertransporter where
  ausbruchsicher : Bool
  rutschfesterBoden : Bool
  wetterschutz : Bool
  /-- Geschlossener Aufbau. -/
  geschlossen : Bool
  lueftung : Bool
  /-- Es gibt Trennwände, und sie sind aus festem Material. Ohne Trennwände ist das `true`. -/
  trennwaendeFest : Bool
  /-- Vor allem Großtiere, die angebunden werden. -/
  grosstiere : Bool
  anbindung : Bool
  rutschfesteRampe : Bool
  deriving DecidableEq, Repr

/-- § 91a Abs 2: Erfüllt der Tiertransporter diese Bedingungen? Der Platz je Tier ist nicht geprüft.
    * @key 10011384/p91a/abs2/satz1
    * @key 10011384/p91a/abs2/satz2
    * @key 10011384/p91a/abs2/satz3
    * @key 10011384/p91a/abs2/satz4 -/
def ausstattungReicht (t : Tiertransporter) : Bool :=
  t.ausbruchsicher && t.rutschfesterBoden && t.wetterschutz && (!t.geschlossen || t.lueftung) && t.trennwaendeFest && (!t.grosstiere || (t.anbindung && t.rutschfesteRampe))

/-- § 98 Abs 2: Darf das Fahrzeug auf der Probefahrt schneller fahren als allgemein erlaubt? `bewilligt`: Der Landeshauptmann hat es für diese Zeit bewilligt. `hoechstens`: bewilligte Geschwindigkeit. `angeschrieben`: Sie steht gut lesbar hinten am Fahrzeug. Tempolimits der StVO bleiben.
    * @key 10011384/p98/abs2/satz1
    * @key 10011384/p98/abs2/satz2 -/
def schnellerZurErprobung (bewilligt freiland angeschrieben : Bool) (kmh hoechstens : Nat) : Bool := bewilligt && freiland && angeschrieben && decide (kmh ≤ hoechstens)

/-! ### Sätze -/

/-- **Bis 10 km/h:** Ohne Tafel, ohne Bescheinigung oder zu laut geht es nicht. -/
theorem zehn_kmh_fahrzeug :
    langsamesFahrzeug 10 .mitLenker true true true false false = some .ja ∧ langsamesFahrzeug 11 .mitLenker true true true false false = none ∧ langsamesFahrzeug 10 .mitLenker false true true false false = some .nein ∧ langsamesFahrzeug 10 .mitLenker true false true false false = some .nein ∧ langsamesFahrzeug 10 .mitLenker true true false false false = some .nein ∧
    langsamesFahrzeug 10 .mitLenker true true true true false = some .nein ∧ langsamesFahrzeug 10 .mitLenker true true true true true = some .ja := by decide

/-- **Ferngesteuert:** nur mit einer Person in der Nähe und mit Notschalter. -/
theorem ferngesteuertes_fahrzeug :
    langsamesFahrzeug 6 (.fernsteuerung .ja true) true true true false false = some .ja ∧ langsamesFahrzeug 6 (.fernsteuerung .ja false) true true true false false = some .nein ∧ langsamesFahrzeug 6 (.fernsteuerung .nein true) true true true false false = some .nein ∧ langsamesFahrzeug 6 (.fernsteuerung .offen true) true true true false false = some .offen := by decide

/-- **Begleitfahrzeug:** Ein Gutachten vom 1. März 2027 gilt bis 29. Februar 2032. -/
theorem begleitfahrzeug_gutachten :
    begleitungErlaubt true (some ⟨2027, 3, 1⟩) true ⟨2032, 2, 29⟩ = true ∧ begleitungErlaubt true (some ⟨2027, 3, 1⟩) true ⟨2032, 3, 1⟩ = false ∧ begleitungErlaubt true (some ⟨2027, 3, 1⟩) true ⟨2027, 2, 28⟩ = false ∧ begleitungErlaubt true none true ⟨2027, 3, 1⟩ = false ∧ begleitungErlaubt false (some ⟨2027, 3, 1⟩) true ⟨2027, 3, 1⟩ = false ∧ begleitungErlaubt true (some ⟨2027, 3, 1⟩) false ⟨2027, 3, 1⟩ = false ∧
    verzeichnisBis ⟨2027, 3, 1⟩ = ⟨2037, 3, 1⟩ ∧
    begleitungErlaubt true (some ⟨2027, 3, 1⟩) true ⟨2027, 3, 1⟩ = true := by decide +kernel

/-- Geschlossener Transporter für Kleintiere mit Lüftung. -/
def transporterBeispiel : Tiertransporter := ⟨true, true, true, true, true, true, false, false, false⟩

/-- **Tiertransporter:** Jede fehlende Bedingung schadet. Rampe und Anbindung braucht nur, wer Großtiere führt. -/
theorem tiertransporter :
    ausstattungReicht transporterBeispiel = true ∧ ausstattungReicht { transporterBeispiel with ausbruchsicher := false } = false ∧ ausstattungReicht { transporterBeispiel with rutschfesterBoden := false } = false ∧ ausstattungReicht { transporterBeispiel with wetterschutz := false } = false ∧ ausstattungReicht { transporterBeispiel with lueftung := false } = false ∧ ausstattungReicht { transporterBeispiel with lueftung := false, geschlossen := false } = true ∧
    ausstattungReicht { transporterBeispiel with trennwaendeFest := false } = false ∧ ausstattungReicht { transporterBeispiel with grosstiere := true, anbindung := true } = false ∧ ausstattungReicht { transporterBeispiel with grosstiere := true, rutschfesteRampe := true } = false ∧ ausstattungReicht { transporterBeispiel with grosstiere := true, anbindung := true, rutschfesteRampe := true } = true := by decide

/-- **Schneller zur Probe:** nur bewilligt, im Freiland und mit Aufschrift. -/
theorem erprobung_schneller :
    schnellerZurErprobung true true true 80 80 = true ∧ schnellerZurErprobung true true true 81 80 = false ∧ schnellerZurErprobung false true true 80 80 = false ∧ schnellerZurErprobung true false true 80 80 = false ∧ schnellerZurErprobung true true false 80 80 = false := by decide

end AustrianLawLean.KFG.Sonderfahrzeuge
