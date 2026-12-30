import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Fristen zur Behebung von Mängeln (§ 28)

Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20000208), § 28 `LOO40019065` (seit 1. September 2018).

Zitate (wörtlich, gekürzt mit […]):
* **§ 28 Abs 1** (`LOO40019065`, gekürzt): „Gleichzeitig ist zu deren Behebung, außer bei Gefahr im Verzug (Abs. 2), eine angemessene, acht Wochen nicht übersteigende Frist zu setzen.“ und „innerhalb von vier Wochen nach Ablauf der Frist zu kontrollieren“
* **§ 28 Abs 1a** (`LOO40019065`): „so verlängert sich die gemäß Abs. 1 festlegbare Frist auf höchstens zwei Jahre.“ „Die Frist verlängert sich auf höchstens fünf Jahre, wenn die Emissionsgrenzwerte um nicht mehr als 100 % und die Abgasverluste um nicht mehr als 20 % überschritten werden.“
* **§ 28 Abs 2** (`LOO40019065`, gekürzt): „Die bzw. der Überprüfungsberechtigte ist verpflichtet, der Behörde unverzüglich Anzeige zu erstatten, wenn sie bzw. er“ 1. Gefahr im Verzug für gegeben hält oder 2. feststellt, dass der Mangel nicht innerhalb der Frist behoben wurde.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 28 ist in der Fassung seit 1. September 2018 geprüft (`LOO40019065`); `hoechstfrist` liefert für frühere Tage `none`; die übrigen Funktionen haben keinen Stichtag und setzen diese Fassung voraus. Die Vierwochenfrist des Abs 1 ist eine Pflicht der Prüfstelle, keine Frist in einem Verfahren vor einer Behörde oder einem Gericht; die Hemmung im Frühjahr 2020 (COVID-19-VwBG) ist deshalb nicht angewandt.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt mit `ris.py judikatur` (‚LuftREnTG OÖ 2002‘ und § 28, Gerichte Vwgh und Lvwg): 0 Treffer. Keine Rechtsprechungsaussage.

## Befunde

* **Acht Wochen sind die Obergrenze, keine feste Frist.** Die Frist ist angemessen zu setzen und darf acht Wochen nicht übersteigen; nur wenn vorgeschriebene Emissionsgrenzwerte und Abgasverluste nicht eingehalten werden, nur die Erneuerung der Anlage oder eines wesentlichen Bauteils hilft und die Feuerung höchstens 1 MW hat, bis zu zwei oder fünf Jahre (`ooelufteg_frist_grenzen`).
* **Die Fünfjahresfrist braucht beide Grenzen.** Emissionsüberschreitung bis 100 % und Verlustüberschreitung bis 20 %; ist eine darüber, bleibt es bei zwei Jahren (`ueber_hundert`).

## Nicht modelliert

* Die angemessene Dauer innerhalb der Höchstfrist (Ermessen des Prüforgans).
* § 28 Abs 4 und 5 (behördliche Aufträge, Gefahr im Verzug, Stilllegung).
* Die Überschreitung ‚um nicht mehr als 20 %‘ der Abgasverluste ist als Verhältnis zum Grenzwert gelesen (Lesart); der Text sagt nicht, ob Prozentpunkte gemeint sind.
* Annahme: Die Anlage unterliegt nicht der Industrieemissionsrichtlinie 2010/75/EU; für solche Anlagen gilt dieses Gesetz nicht (§ 2 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 28 Oö. LuftEG 2002 (Mängelbehebung, Kontrolle, Anzeige) | `ooelufteg_frist_grenzen`, `ueber_hundert`

namespace AustrianLawLean.OoeLuftEG.Maengel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (endeMitOderOhne)

/-- Beginn der geprüften Fassung des § 28. -/
def inkraft28 : Datum := ⟨2018, 9, 1⟩

/-- Die höchstzulässige Behebungsfrist. `keine`: bei Gefahr im Verzug ist keine Frist zu setzen. -/
inductive Hoechstfrist where
  | keine
  | wochen (n : Nat)
  | jahre (n : Nat)
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen nach § 28 Abs 1 und 1a. `brennstoffW`: Brennstoffwärmeleistung in Watt. `nurAustausch`: Behebung nicht durch Wartung oder Reparatur, sondern nur durch Erneuerung der Anlage oder eines wesentlichen Bauteils. `emissionProzent` und `verlustProzent`: Überschreitung in Prozent des Grenzwerts, 0 heißt eingehalten. -/
structure Mangel where
  gefahrImVerzug : Bool
  brennstoffW : Nat
  nurAustausch : Bool
  emissionProzent : Nat
  verlustProzent : Nat
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 1a. Abs 1a spricht davon, dass Emissionsgrenzwerte „und“ Abgasverluste nicht eingehalten werden: Ist nur eines überschritten, ist offen, ob die Verlängerung gilt. `none` vor dem 1. September 2018. -/
def hoechstfrist (tag : Datum) (m : Mangel) : Option Hoechstfrist :=
  if Datum.lt tag inkraft28 then none
  else some (
    if m.gefahrImVerzug then .keine
    else if m.brennstoffW ≤ 1000000 ∧ m.nurAustausch then
      if 0 < m.emissionProzent ∧ 0 < m.verlustProzent then
        if m.emissionProzent ≤ 100 ∧ m.verlustProzent ≤ 20 then .jahre 5 else .jahre 2
      else if 0 < m.emissionProzent ∨ 0 < m.verlustProzent then .offen
      else .wochen 8
    else .wochen 8)

/-- Muster: Ölheizung mit 100 kW, nur durch Austausch zu beheben, Emissionen 100 % und Verluste 20 % über dem Grenzwert. -/
def musterKessel : Mangel := ⟨false, 100000, true, 100, 20⟩

/-- § 28 Abs 1 und 1a: 100 % und 20 % sind noch fünf Jahre („nicht mehr als“); über 1 MW bleibt es bei acht Wochen; Gefahr im Verzug: keine Frist. -/
theorem ooelufteg_frist_grenzen :
    hoechstfrist ⟨2026, 12, 30⟩ musterKessel = some (.jahre 5) ∧
    hoechstfrist ⟨2026, 12, 30⟩ { musterKessel with brennstoffW := 1000000 } = some (.jahre 5) ∧
    hoechstfrist ⟨2026, 12, 30⟩ { musterKessel with brennstoffW := 1000001 } = some (.wochen 8) ∧
    hoechstfrist ⟨2026, 12, 30⟩ { musterKessel with nurAustausch := false } = some (.wochen 8) ∧
    hoechstfrist ⟨2026, 12, 30⟩ { musterKessel with gefahrImVerzug := true } = some .keine ∧
    hoechstfrist ⟨2026, 12, 30⟩ { musterKessel with emissionProzent := 0, verlustProzent := 0 } = some (.wochen 8) ∧
    hoechstfrist ⟨2026, 12, 30⟩ { musterKessel with verlustProzent := 0 } = some .offen := by
  decide

/-- § 28 Abs 1a Satz 2: Ein Prozentpunkt über 100 oder über 20 lässt nur noch zwei Jahre. -/
theorem ueber_hundert :
    hoechstfrist ⟨2026, 12, 30⟩ { musterKessel with emissionProzent := 101 } = some (.jahre 2) ∧
    hoechstfrist ⟨2026, 12, 30⟩ { musterKessel with verlustProzent := 21 } = some (.jahre 2) := by
  decide

example : hoechstfrist ⟨2018, 8, 31⟩ musterKessel = none := by decide

/-- § 28 Abs 1 letzter Satz: Ist die Kontrolle am Tag `kontrolle` rechtzeitig, das heißt innerhalb von vier Wochen nach Ablauf der gesetzten Frist (`fristende` als letzter Tag)? Zwischen dem rechnerischen und dem auf den Werktag verschobenen Ende `offen`. -/
def kontrolleRechtzeitig (fristende kontrolle : Datum) : Wertung :=
  if Datum.lt fristende ⟨2000, 1, 1⟩ then .offen
  else if Datum.le kontrolle fristende then .nein
  else (endeMitOderOhne (Datum.plusTage fristende 28)).rechtzeitig kontrolle.toTag

/-- § 28 Abs 1: Frist bis 1. 7. 2026 (Mittwoch), Kontrolle bis 29. 7. 2026 (Mittwoch) rechtzeitig, danach nicht. -/
theorem kontrolle_grenze :
    kontrolleRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ = .nein ∧
    kontrolleRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ = .ja ∧
    kontrolleRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 29⟩ = .ja ∧
    kontrolleRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 30⟩ = .nein := by
  decide +kernel

/-- § 28 Abs 2: Anzeige an die Behörde bei Gefahr im Verzug oder wenn der Mangel nicht innerhalb der Frist behoben wurde. -/
def anzeigePflicht (gefahrImVerzug nichtBehobenInDerFrist : Bool) : Bool :=
  gefahrImVerzug || nichtBehobenInDerFrist

/-- § 28 Abs 3: Zusätzlich ist das Erdgasunternehmen zu verständigen, wenn die Anlage an seine Leitungen angeschlossen ist und eine unmittelbar drohende Gefahr besteht. -/
def erdgasunternehmenVerstaendigen (angeschlossen unmittelbareGefahr : Bool) : Bool :=
  angeschlossen && unmittelbareGefahr

/-- § 28 Abs 2 und 3: Die Verständigung des Gasunternehmens braucht beides, die Anzeige an die Behörde nur eines. -/
theorem ooelufteg_pflichten_beispiele :
    anzeigePflicht false false = false ∧ anzeigePflicht true false = true ∧ anzeigePflicht false true = true ∧
    erdgasunternehmenVerstaendigen true false = false ∧ erdgasunternehmenVerstaendigen false true = false ∧
    erdgasunternehmenVerstaendigen true true = true := by
  decide

end AustrianLawLean.OoeLuftEG.Maengel
