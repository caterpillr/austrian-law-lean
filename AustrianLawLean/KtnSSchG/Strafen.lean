import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Schischulgesetz: Verwaltungsstrafen (§ 15)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10000216, § 15 `LKT40009556`
(ab 1. 1. 2014).

* **§ 15 Abs 1 lit a K-SSchG:** Verwaltungsübertretung begeht, „sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“, wer „unbefugt erwerbsmäßig Schiunterricht erteilt“.
* **§ 15 Abs 2 K-SSchG:** Übertretungen nach Abs 1 lit a sind „mit einer Geldstrafe bis 10.000 Euro“, die nach lit b und c „bis 5.000 Euro zu bestrafen.“
* **§ 15 Abs 3 K-SSchG:** Bis 3.000 Euro, „sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“.

## Geltungsbeginn

`strafrahmen` gibt für eine Tat vor dem 1. Jänner 2014 `none` aus (§ 1 Abs 2 VStG). Die früheren Fassungen und die
Übergangsbestimmungen der Anlage 1 zu § 15 (LGBl Nr 4/2007) betreffen Taten davor.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche ‚SchischulG Krnt‘ bei Vwgh, Lvwg und Justiz): keine Entscheidung zu den hier
modellierten Bestimmungen in der geltenden Fassung.

## Befunde

* **Drei Höchststrafen (`ktn_strafe_hoehe`):** 10.000 Euro für unbefugten Unterricht, 5.000 für die Auskunfts- und
  Aufforderungsfälle, 3.000 für die Pflichten der Ausgenommenen, des Inhabers und der Lehrkräfte und für unbefugt geführte Bezeichnungen. Jeder Tatbestand tritt hinter eine strengere
  andere Verwaltungsstrafe zurück.

## Nicht modelliert

* Verjährung nach § 31 VStG (ein Jahr), Strafbemessung, Aufsichtsorgane (§§ 16 bis 20; die Auskunft binnen zwei Wochen nach
  § 19 Abs 2 steht nur als Tatbestand in Abs 1 lit c).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 Kärntner Schischulgesetz (Strafrahmen, Subsidiarität) | `ktn_strafe_hoehe`

namespace AustrianLawLean.KtnSSchG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Tatbestände des § 15 Abs 1 und 3. -/
inductive Tat where
  /-- Abs 1 lit a: unbefugter erwerbsmäßiger Schiunterricht. -/
  | unbefugterUnterricht
  /-- Abs 1 lit b und c: Auskunftspflicht nach § 2 Abs 3 oder Aufforderungen der Aufsicht. -/
  | auskunftOderAufforderung
  /-- Abs 3 lit a: Pflichten nach § 2 Abs 4 Satz 1. -/
  | pflichtenAusnahme
  /-- Abs 3 lit b: Lehrkräfte, die § 8 nicht erfüllen oder nach § 10 Abs 3 nicht verwendet werden dürfen. -/
  | unzulaessigeLehrkraft
  /-- Abs 3 lit c und d: Anzeige, Nachfolger, Auskunft. -/
  | anzeigeOderAuskunft
  /-- Abs 3 lit e: Pflichten des Inhabers (§ 11) oder der Lehrkraft (§ 8 Abs 5 bis 7). -/
  | pflichtenBetrieb
  /-- Abs 3 lit f: unbefugte Bezeichnung. -/
  | bezeichnung
  deriving DecidableEq, Repr

/-- Der Rahmen in Cent nach Abs 2 und 3. -/
def Tat.hoechstCent : Tat → Nat
  | .unbefugterUnterricht => 1000000
  | .auskunftOderAufforderung => 500000
  | _ => 300000

/-- Inkrafttreten der modellierten Fassung des § 15. -/
def inkraft : Datum := ⟨2014, 1, 1⟩

/-- Höchste Geldstrafe in Cent für eine Tat am `tat`. `none`: vor dem 1. 1. 2014 oder strengere Strafe nach anderen
    Verwaltungsstrafbestimmungen (dann gilt jene). -/
def strafrahmen (tat : Datum) (t : Tat) (strengereAndere : Bool) : Option Nat :=
  if Datum.lt tat inkraft || strengereAndere then none else some t.hoechstCent

/-! ## Sätze und Beispiele -/

/-- 10.000, 5.000 und 3.000 Euro; bei strengerer anderer Strafe greift § 15 nicht; vor 2014 keine Aussage. -/
theorem ktn_strafe_hoehe :
    strafrahmen ⟨2026, 1, 1⟩ .unbefugterUnterricht false = some 1000000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .auskunftOderAufforderung false = some 500000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .unzulaessigeLehrkraft false = some 300000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .pflichtenBetrieb false = some 300000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .bezeichnung false = some 300000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .pflichtenAusnahme false = some 300000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .anzeigeOderAuskunft false = some 300000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .unbefugterUnterricht true = none ∧
    strafrahmen ⟨2013, 12, 31⟩ .unbefugterUnterricht false = none ∧
    strafrahmen ⟨2014, 1, 1⟩ .unbefugterUnterricht false = some 1000000 := by
  decide

end AustrianLawLean.KtnSSchG.Strafen
