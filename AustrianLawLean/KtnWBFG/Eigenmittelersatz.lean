import AustrianLawLean.KtnWBFG.Foerderungswerber
import AustrianLawLean.Grundlagen.Datum

/-!
# K-WBFG 2017: Eigenmittelersatzkredit für Mieter (§§ 23, 24 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom 27. Dezember 2026: § 23 (`LKT40011843`),
§ 24 (`LKT40011844`), seit 1. Jänner 2018. Quelle: RIS, CC BY 4.0.

Zitate (wörtlich):
* **§ 23 Abs 1 (`LKT40011843`):** „Hat ein Erst- oder Nachfolgemieter einer mit Förderungsmitteln errichteten Wohnung Eigenmittelleistungen
  (Grund- oder Baukostenanteil) zu ersetzen, darf dafür dem Bauträger (Gemeinde, gemeinnützige Bauvereinigung) ein Eigenmittelersatzkredit
  gewährt werden, sofern dem Mieter die Aufbringung der Eigenmittel auf Grund seiner finanziellen Leistungsfähigkeit nicht oder nur zum Teil
  zumutbar ist und die Bestimmungen dieses Gesetzes und die in den Richtlinien (Abs. 4) festgesetzten Voraussetzungen erfüllt sind.“
* **§ 23 Abs 2:** „Der Eigenmittelersatzkredit kann in der Höhe gewährt werden, als das unter Berücksichtigung der angemessenen Nutzfläche iSd
  § 15 Abs. 3, des Familieneinkommens des Mieters iSd § 24 und der Anzahl der im gemeinsamen Haushalt lebenden Personen gemäß § 24 festgesetzte,
  zumutbare Ausmaß der Eigenmittelaufbringung überschritten wird.“
* **§ 23 Abs 3:** „Für die Kreditkündigung gilt § 12 sinngemäß. Eine sofortige Fälligstellung kann außer den Fällen des § 13 sinngemäß erfolgen,
  wenn 1. der Mieter, für den der Eigenmittelersatzkredit gewährt wird, sein Recht an der geförderten Wohnung verliert, 2. der
  Eigenmittelersatzkredit zu Unrecht empfangen wurde, 3. der Förderungskredit für die Errichtung der Wohnung gekündigt oder zurückgezahlt wurde,
  oder 4. der Grund- oder Baukostenanteil zurückgezahlt wurde.“
* **§ 24 (`LKT40011844`):** „Bis zu einem Jahreseinkommen (Familieneinkommen) von zwei Dritteln des höchstzulässigen Jahreseinkommens
  (Familieneinkommens) gemäß § 5 Z 22 ist die Aufbringung von Eigenmitteln, die auf die angemessene Nutzfläche iSd § 15 Abs. 3 entfallen, nicht
  zumutbar.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Seit 1. Jänner 2018, für Vorhaben nach diesem Gesetz (§ 50 Abs 6 und 7). Die Einkommensgrenze ist die der jeweiligen Verordnung nach § 5 Z 22
(Eingabe `g`, heute `Foerderungswerber.geltend`). Vor dem 1. Jänner 2018 beantragt: `none`. § 15 Abs 3, auf den §§ 23 und 24 verweisen, wurde
mit 1. Jänner 2023 neu gefasst (`LKT40017392`); die frühere Fassung ist nicht gelesen. Die Flächen gelten deshalb nur für Anträge ab 2023:
`sicherUnzumutbarCent` liefert davor `none`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur --suchworte "K-WBFG Eigenmittelersatzkredit"` beim `Lvwg` (0 Treffer); siehe auch
`KtnWBFG.Mietwohnbau`. Kein Rechtssatz.

## Befunde

* **Zwei Drittel der Einkommensgrenze sind die sichere Schwelle** (`schwelle_scharf`): Bis dahin ist der auf die angemessene Nutzfläche
  entfallende Anteil unzumutbar; darüber sagt das Gesetz nichts, die Richtlinien entscheiden (`offen`).
* **Zu große Wohnungen zählen nur anteilig** (`anteil_zu_gross`): Ist die Wohnung größer als angemessen, zählt der Grund- oder Baukostenanteil im Verhältnis der
  Flächen; der gesicherte Anteil ist nie höher als der ganze (`anteil_hoechstens_betrag`).

## Lesarten

* ‚die auf die angemessene Nutzfläche entfallen‘: der Anteil am Grund- oder Baukostenanteil im Verhältnis angemessene zu tatsächlicher
  Nutzfläche, auf Cent abgerundet.
* Die angemessene Nutzfläche ist die des § 15 Abs 3 nach der Haushaltsgröße des Mieters.
* „Bis zu“ schließt die zwei Drittel ein.

## Nicht modelliert

* Die Richtlinien nach § 23 Abs 4 (zumutbares Ausmaß oberhalb der Schwelle, Höhe und Konditionen).
* § 23 Abs 3 Satz 1: die sinngemäße Kündigung nach § 12 (Tatbestände in `KtnWBFG/Kuendigung.lean`).
-/

-- Modultabelle: §§ 23, 24 K-WBFG 2017 (Eigenmittelersatzkredit) | `schwelle_scharf`, `anteil_zu_gross`

namespace AustrianLawLean.KtnWBFG.Eigenmittelersatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnWBFG.Foerderungswerber

/-- § 50 Abs 1 und 6: Geltungsbeginn am 1. Jänner 2018; `stichtag` ist der Tag des Förderungsantrags. -/
def vorGeltungsbeginn (stichtag : Datum) : Bool := Datum.lt stichtag ⟨2018, 1, 1⟩

/-- § 24: Bis zu zwei Dritteln des höchstzulässigen Jahreseinkommens (ganzzahlig gerechnet). -/
def bisZweiDrittel (g : Grenzen) (personen einkommenCent : Nat) : Bool :=
  decide (3 * einkommenCent ≤ 2 * hoechstEinkommenCent g personen)

/-- § 24: Ist die Aufbringung des auf die angemessene Nutzfläche entfallenden Anteils zumutbar? `nein` bis zwei Drittel, sonst `offen`. -/
def aufbringungZumutbar (stichtag : Datum) (g : Grenzen) (personen einkommenCent : Nat) : Option Wertung :=
  if vorGeltungsbeginn stichtag then none
  else some (if bisZweiDrittel g personen einkommenCent then .nein else .offen)

/-- Der auf die angemessene Nutzfläche (§ 15 Abs 3) entfallende Anteil des Grund- oder Baukostenanteils in Cent. Eine Wohnung ohne Fläche gibt es
    nicht; `0` m² ergibt 0 (Lesart). Flächen nach § 15 Abs 3 in der Fassung ab 1. Jänner 2023. -/
def anteilAngemessenCent (betragCent flaecheM2 personen : Nat) : Nat :=
  betragCent * min flaecheM2 (foerderbareNutzflaecheM2 personen) / flaecheM2

/-- § 23 Abs 2: Der Teil, den der Eigenmittelersatzkredit sicher abdecken darf: der Anteil auf die angemessene Fläche bei einem Einkommen bis zwei
    Drittel. Darüber `none` (die Richtlinien legen das zumutbare Ausmaß fest). `none` auch für Anträge vor 2023 (alter § 15 Abs 3 nicht
    gelesen). -/
def sicherUnzumutbarCent (stichtag : Datum) (g : Grenzen) (personen einkommenCent betragCent flaecheM2 : Nat) : Option Nat :=
  if vorGeltungsbeginn stichtag || Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if bisZweiDrittel g personen einkommenCent then some (anteilAngemessenCent betragCent flaecheM2 personen) else none

/-- Wer den Kredit erhalten kann (§ 23 Abs 1): der Bauträger. -/
inductive Bautraeger where
  | gemeinde
  | bauvereinigung
  | sonstige
  deriving DecidableEq, Repr

/-- § 23 Abs 1: Darf ein Kredit gewährt werden? `ganzZumutbar` sagt, ob dem Mieter die Aufbringung zur Gänze zumutbar ist (Wertung;
    bei einem Einkommen bis zwei Drittel ist sie es nicht, soweit ein Anteil auf angemessene Fläche entfällt). -/
def kreditZulaessig (stichtag : Datum) (traeger : Bautraeger) (mietetGefoerdert ersetztEigenmittel : Bool)
    (ganzZumutbar uebrigeVoraussetzungen : Wertung) : Option Wertung :=
  if vorGeltungsbeginn stichtag then none
  else some (Wertung.und
    (Wertung.ofBool (mietetGefoerdert && ersetztEigenmittel && decide (traeger ≠ .sonstige)))
    (Wertung.und ganzZumutbar.nicht uebrigeVoraussetzungen))

/-- § 23 Abs 3 Satz 2 und § 13: Die Umstände, unter denen sofort fällig gestellt werden kann (Befugnis, keine Pflicht). -/
structure Faelligkeit where
  /-- Z 1: Verlust des Rechts an der Wohnung. -/
  rechtVerloren : Bool
  /-- Z 2: zu Unrecht empfangen. -/
  zuUnrecht : Bool
  /-- Z 3: der Förderungskredit für die Errichtung wurde gekündigt oder zurückgezahlt. -/
  hauptkreditBeendet : Bool
  /-- Z 4: der Grund- oder Baukostenanteil wurde zurückgezahlt. -/
  anteilZurueck : Bool
  /-- § 13 sinngemäß: Insolvenz oder Abweisung mangels Vermögens. -/
  insolvenz : Bool
  deriving Repr

/-- § 23 Abs 3 Satz 2: kann der Kredit sofort fällig gestellt werden? -/
def faelligstellbar (stichtag : Datum) (f : Faelligkeit) : Option Bool :=
  if vorGeltungsbeginn stichtag then none
  else some (f.rechtVerloren || f.zuUnrecht || f.hauptkreditBeendet || f.anteilZurueck || f.insolvenz)

/-! ## Beispiele -/

/-- Eine Person: die Grenze ist 53 000 Euro, zwei Drittel sind 35 333,33… Euro. -/
example : bisZweiDrittel geltend 1 3533333 = true ∧ bisZweiDrittel geltend 1 3533334 = false := by decide
example : aufbringungZumutbar ⟨2026, 1, 1⟩ geltend 1 3533333 = some .nein ∧ aufbringungZumutbar ⟨2026, 1, 1⟩ geltend 1 3533334 = some .offen := by decide
example : anteilAngemessenCent 1000000 100 1 = 500000 := by decide
example : anteilAngemessenCent 1000000 50 1 = 1000000 ∧ anteilAngemessenCent 1000000 40 1 = 1000000 ∧
    anteilAngemessenCent 1000000 0 1 = 0 := by decide
example : sicherUnzumutbarCent ⟨2026, 1, 1⟩ geltend 1 3000000 1000000 100 = some 500000 ∧
    sicherUnzumutbarCent ⟨2026, 1, 1⟩ geltend 1 4000000 1000000 100 = none := by decide
example : sicherUnzumutbarCent ⟨2022, 12, 31⟩ geltend 1 3000000 1000000 100 = none ∧
    sicherUnzumutbarCent ⟨2023, 1, 1⟩ geltend 1 3000000 1000000 100 = some 500000 := by decide
example : kreditZulaessig ⟨2026, 1, 1⟩ .gemeinde true true .nein .ja = some .ja ∧ kreditZulaessig ⟨2026, 1, 1⟩ .sonstige true true .nein .ja = some .nein ∧
    kreditZulaessig ⟨2026, 1, 1⟩ .bauvereinigung true true .offen .ja = some .offen ∧ kreditZulaessig ⟨2026, 1, 1⟩ .bauvereinigung false true .nein .ja = some .nein ∧
    kreditZulaessig ⟨2026, 1, 1⟩ .bauvereinigung true false .nein .ja = some .nein ∧ kreditZulaessig ⟨2026, 1, 1⟩ .gemeinde true true .ja .ja = some .nein := by decide
example : faelligstellbar ⟨2026, 1, 1⟩ ⟨false, false, false, false, false⟩ = some false ∧ faelligstellbar ⟨2026, 1, 1⟩ ⟨true, false, false, false, false⟩ = some true ∧
    faelligstellbar ⟨2026, 1, 1⟩ ⟨false, false, false, true, false⟩ = some true := by decide

example : aufbringungZumutbar ⟨2017, 12, 31⟩ geltend 1 0 = none ∧ sicherUnzumutbarCent ⟨2017, 12, 31⟩ geltend 1 0 100 50 = none ∧
    kreditZulaessig ⟨2017, 12, 31⟩ .gemeinde true true .nein .ja = none ∧
    faelligstellbar ⟨2017, 12, 31⟩ ⟨true, false, false, false, false⟩ = none := by decide

/-! ## Sätze -/

/-- § 24: die Schwelle ist auf den Cent scharf; für eine und zwei Personen. -/
theorem schwelle_scharf :
    aufbringungZumutbar ⟨2026, 1, 1⟩ geltend 1 3533333 = some .nein ∧ aufbringungZumutbar ⟨2026, 1, 1⟩ geltend 1 3533334 = some .offen ∧
    aufbringungZumutbar ⟨2026, 1, 1⟩ geltend 2 5466666 = some .nein ∧ aufbringungZumutbar ⟨2026, 1, 1⟩ geltend 2 5466667 = some .offen := by decide

/-- § 23 Abs 2: Der gesicherte Anteil übersteigt nie den Grund- oder Baukostenanteil. -/
theorem anteil_hoechstens_betrag (b f n : Nat) : anteilAngemessenCent b f n ≤ b := by
  unfold anteilAngemessenCent
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm f b]
  exact Nat.mul_le_mul_left b (Nat.min_le_left _ _)

/-- § 24: Ist die Wohnung größer als angemessen, zählt der Grund- oder Baukostenanteil nur im Verhältnis der Flächen. -/
theorem anteil_zu_gross (b f n : Nat) (h : foerderbareNutzflaecheM2 n ≤ f) :
    anteilAngemessenCent b f n = b * foerderbareNutzflaecheM2 n / f := by
  unfold anteilAngemessenCent
  rw [Nat.min_eq_right h]

example : anteilAngemessenCent 1000000 100 1 = 1000000 * 50 / 100 := anteil_zu_gross _ _ _ (by decide)

example : anteilAngemessenCent 1000000 100 3 ≤ 1000000 := anteil_hoechstens_betrag _ _ _

end AustrianLawLean.KtnWBFG.Eigenmittelersatz
