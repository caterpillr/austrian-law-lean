import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bgld. IPPC-Anlagengesetz: Welche Anlagen erfasst sind (§§ 2 und 2a)

Burgenländisches IPPC-Anlagen-, SEVESO III-Betriebe- und Umweltinformationsgesetz (Bgld. IAG), Gesetzesnummer 20000607,
RIS, Landesrecht Burgenland, Fassung vom 29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Fassung: § 2 (`LBG40023561`), seit 27. April 2021; § 2a (`LBG40016340`), seit 30. Oktober 2014.

Zitate:
* § 2 Abs 1 Z 1: „Feuerungsanlagen einschließlich Dampfkesselanlagen oder Gasturbinen mit einer Feuerungswärmeleistung von mehr als 50 MW
  zur Erzeugung von Energie“
* § 2 Abs 1 Z 2 lit a bis c: „40 000 Plätzen für Geflügel“, „2 000 Plätzen für Mastschweine (Schweine über 30 kg)“, „750 Plätzen für Säue“
* § 2 Abs 1 Z 3: „wenn die eingehende Milchmenge 200 t pro Tag übersteigt (Jahresdurchschnittswert)“
* § 2a Abs 3: „Dieses Gesetz gilt daher jedenfalls nicht für Anlagen (§ 2 Abs. 1) und Betriebe (§ 2 Abs. 2), die“ (dann GewO 1994, EG-K 2013,
  AWG 2002 und MinroG, je „unterliegen“)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Modell hat § 2 in der Fassung seit 27. April 2021 (§ 2a unverändert seit 2014). Für Stichtage davor antwortet `anlageErfasst` mit `none`.

## Rechtsprechung

Keine Entscheidung zu §§ 2 und 2a Bgld. IAG gefunden.

## Befunde

* Die Schwellen sind echte „mehr als“-Schwellen: 40 000 Geflügelplätze genügen noch nicht (`gefluegel_grenze`).
* Unterliegt eine Anlage einem der in § 2a Abs 3 genannten Bundesgesetze, ist sie nicht erfasst, gleich wie groß sie ist
  (`bundesrecht_schlaegt_schwelle`).

## Richtlinienänderung

*Die Richtlinie (EU) 2024/1785 ändert die Industrieemissionsrichtlinie 2010/75/EU; ihre Umsetzungsfrist ist der 1. Juli 2026.*
Die hier gerechneten Landesfassungen enthalten sie nicht oder sind darauf nicht geprüft; Tätigkeiten und Schwellenwerte der
Anhänge können sich ändern.

## Nicht modelliert

* Die Anlage 1 (sonstige IPPC-Anlagen nach § 2 Abs 1 Z 6) und die Anlage 5 (Mengenschwellen der Seveso III-Betriebe nach § 2 Abs 2): Eingaben.
* § 2a Abs 4 (IG-L) betrifft nur einzelne Umweltauswirkungen: eigene Funktion `auswirkungErfasst`.

@nicht-modelliert 20000607/p2@LBG40023561/abs2: Mengenschwellen der Anlage 5; die Klasse des Betriebs ist in `Seveso` eine Eingabe.
@nicht-modelliert 20000607/p2@LBG40023561/abs3, 20000607/p2@LBG40023561/abs4: Verhältnis zu anderen Vorschriften und Geltung des 4. Abschnitts (Umweltinformationen).
@nicht-modelliert 20000607/p2a@LBG40016340/abs1: Auslegungsregel (verfassungskonform) ohne berechenbare Voraussetzung.
-/
-- Modultabelle: §§ 2 und 2a Bgld. IPPC-Anlagengesetz (Schwellen für Feuerung, Intensivtierhaltung, Milch, Schlachtung, Tierkörper; Ausschluss von Bundesanlagen) | `BgldIPPC.Geltung.bundesrecht_schlaegt_schwelle`

namespace AustrianLawLean.BgldIPPC.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Kennzahlen einer Anlage; was nicht zutrifft, ist 0. -/
structure Anlage where
  /-- Feuerungswärmeleistung in kW (Feuerungsanlage zur Erzeugung von Energie). -/
  feuerungKW : Nat
  /-- Plätze für Geflügel. -/
  gefluegelPlaetze : Nat
  /-- Plätze für Mastschweine über 30 kg. -/
  mastschweinPlaetze : Nat
  /-- Plätze für Säue. -/
  sauenPlaetze : Nat
  /-- Eingehende Milchmenge in Kilogramm je Tag (Jahresdurchschnitt). -/
  milchKgTag : Nat
  /-- Schlachtkapazität (Tierkörper) in Kilogramm je Tag. -/
  schlachtKgTag : Nat
  /-- Verarbeitungskapazität für Tierkörper und tierische Abfälle in Kilogramm je Tag. -/
  tierkoerperKgTag : Nat
  /-- Die Anlage steht in Anlage 1 (Z 6). -/
  anlage1 : Wertung
  /-- § 2a Abs 2 und 3: Die Gesetzgebung ist Bundessache, insbesondere weil GewO 1994, EG-K 2013, AWG 2002 oder MinroG für die Anlage gelten. -/
  bundesrecht : Wertung

/-- Fassung des § 2 seit 27. April 2021. -/
def geltungsbeginn : Datum := ⟨2021, 4, 27⟩

/-- Übersteigt die Anlage eine Schwelle der Z 1 bis 5 (jeweils „mehr als“)? -/
def ueberSchwelle (a : Anlage) : Bool :=
  decide (50000 < a.feuerungKW) || decide (40000 < a.gefluegelPlaetze) || decide (2000 < a.mastschweinPlaetze) ||
    decide (750 < a.sauenPlaetze) || decide (200000 < a.milchKgTag) || decide (50000 < a.schlachtKgTag) ||
    decide (10000 < a.tierkoerperKgTag)

/-- Fällt die Anlage unter den 2. Abschnitt? Feststehender Ausschluss nach § 2a Abs 2 oder 3 schlägt jede Schwelle.

    @key 20000607/p2@LBG40023561/abs1, 20000607/p2a@LBG40016340/abs2, 20000607/p2a@LBG40016340/abs3 -/
def anlageErfasst (stichtag : Datum) (a : Anlage) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some (((Wertung.ofBool (ueberSchwelle a)).oder a.anlage1).und a.bundesrecht.nicht)

/-- Gilt das Gesetz für eine bestimmte Umweltauswirkung der Anlage? Ist für sie eine Genehmigung nach § 21a IG-L erforderlich, nicht
(§ 2a Abs 4); die Anlage selbst bleibt für die übrigen Auswirkungen erfasst.

    @key 20000607/p2a@LBG40016340/abs4 -/
def auswirkungErfasst (stichtag : Datum) (a : Anlage) (iglGenehmigung : Wertung) : Option Wertung :=
  (anlageErfasst stichtag a).map (·.und iglGenehmigung.nicht)

/-- Steht fest, dass eines der Bundesgesetze des § 2a Abs 3 gilt, ist die Anlage nicht erfasst. -/
theorem bundesrecht_schlaegt_schwelle (t : Datum) (a : Anlage) (ht : Datum.lt t geltungsbeginn = false) (h : a.bundesrecht = .ja) :
    anlageErfasst t a = some .nein := by
  unfold anlageErfasst
  rw [h]
  cases (Wertung.ofBool (ueberSchwelle a)).oder a.anlage1 <;> simp [ht, Wertung.und, Wertung.nicht]

/-- Beispielanlage: 41 000 Hühnerplätze, kein Bundesrecht. -/
def musterStall : Anlage :=
  { feuerungKW := 0, gefluegelPlaetze := 41000, mastschweinPlaetze := 0, sauenPlaetze := 0, milchKgTag := 0,
    schlachtKgTag := 0, tierkoerperKgTag := 0, anlage1 := .nein, bundesrecht := .nein }

/-- Die Grenze liegt genau bei 40 000 Plätzen: 40 000 genügen nicht, 40 001 schon. -/
theorem gefluegel_grenze :
    anlageErfasst ⟨2027, 1, 1⟩ { musterStall with gefluegelPlaetze := 40000 } = some .nein ∧
      anlageErfasst ⟨2027, 1, 1⟩ { musterStall with gefluegelPlaetze := 40001 } = some .ja := by decide

example : anlageErfasst ⟨2027, 1, 1⟩ { musterStall with bundesrecht := .ja } = some .nein := by decide
example : anlageErfasst ⟨2027, 1, 1⟩ { musterStall with bundesrecht := .offen } = some .offen := by decide
example : anlageErfasst ⟨2021, 4, 26⟩ musterStall = none := by decide
/- Jede Schwelle für sich, einen darüber und genau darauf. -/
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, feuerungKW := 50001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, feuerungKW := 50000 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, mastschweinPlaetze := 2001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, mastschweinPlaetze := 2000 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, sauenPlaetze := 751 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, sauenPlaetze := 750 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, milchKgTag := 200001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, milchKgTag := 200000 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, schlachtKgTag := 50001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, schlachtKgTag := 50000 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, tierkoerperKgTag := 10001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, tierkoerperKgTag := 10000 } = false := by decide
example : auswirkungErfasst ⟨2027, 1, 1⟩ musterStall .ja = some .nein := by decide
example : auswirkungErfasst ⟨2027, 1, 1⟩ musterStall .nein = some .ja := by decide
/- 50,4 MW sind mehr als 50 MW. -/
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, feuerungKW := 50400 } = true := by decide

end AustrianLawLean.BgldIPPC.Geltung
