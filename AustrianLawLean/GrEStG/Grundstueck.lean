import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer: Was ein Grundstück ist (§ 2 GrEStG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`):
§ 2 (`NOR12049298`, im RIS seit 17. 7. 1987). Die Regel gilt daher für Erwerbsvorgänge, auf die nach § 18 Abs 1 das Gesetz selbst anzuwenden
ist (`GrEStG/Uebergang`).

Zitate:
* **§ 2 Abs 1 Satz 1 und 2 GrEStG:** „Unter Grundstücken im Sinne dieses Gesetzes sind Grundstücke im Sinne des bürgerlichen Rechtes zu verstehen. Was als Zugehör des Grundstückes zu gelten hat, bestimmt sich nach den Vorschriften des bürgerlichen Rechtes.“
* **§ 2 Abs 1 Satz 3 GrEStG:** „Zum Grundstück werden jedoch nicht gerechnet: 1. Maschinen und sonstige Vorrichtungen aller Art, die zu einer Betriebsanlage gehören, 2. Gewinnungsbewilligungen nach dem Berggesetz 1975, BGBl. Nr. 259, in der jeweils geltenden Fassung sowie Apothekengerechtigkeiten.“
* **§ 2 Abs 2 GrEStG:** „Den Grundstücken stehen gleich: 1. Baurechte, 2. Gebäude auf fremdem Boden.“
* **§ 2 Abs 3 GrEStG:** „Bezieht sich ein Rechtsvorgang auf mehrere Grundstücke, die zu einer wirtschaftlichen Einheit gehören, so werden diese Grundstücke als ein Grundstück behandelt. Bezieht sich ein Rechtsvorgang auf einen oder mehrere Teile eines Grundstückes, so werden diese Teile als ein Grundstück behandelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §2“ (73 Treffer, alle geholt), VfGH (0 Treffer); OGH-Rechtssätze aus der
Vorbereitung enthalten nichts zu § 2.
* **Nutzungsrecht (ECLI:AT:VWGH:2023:RO2021160015.J02):** »Ein Nutzungsrecht stellt keine sonstige Vorrichtung im Sinne des § 2 Abs. 1 Z 1 GrEStG 1987 dar.«
  Daraus folgt nicht, dass das Nutzungsrecht zum Grundstück gehört; ein Nutzungsrecht ist daher kein Fall der Ausnahme, mehr sagt `gehoertZumGrundstueck` nicht.
* **Baurecht (ECLI:AT:VWGH:2018:RA2017160005.L02):** »Die Bestimmung des § 2 Abs. 2 Z 1 GrEStG 1987, wonach Baurechte den Grundstücken gleichstehen, bedeutet, dass die in § 1 leg. cit. angeführten Tatbestände auch auf Baurechte anzuwenden sind«
  (nicht für die Bewertung; § 6 ist nicht Teil dieses Moduls).
* **Superädifikat (ECLI:AT:VWGH:2004:2003160109.X01):** »Gemäß § 2 Abs. 2 Z 2 GrEStG stehen den Grundstücken Gebäude auf fremden Boden gleich; zu solchen Gebäuden zählen auch Superädifikate«.
* **Wirtschaftliche Einheit (ECLI:AT:VWGH:1993:1991160114.X04, zu § 3 Abs 2, mit Berufung auf § 2 Abs 1 BewG):** »Der Begriff der wirtschaftlichen Einheit ist im GrEStG 1987 nicht geregelt. Nach § 2 Abs 1 BewG ist nach den Anschauungen des Verkehrs zu entscheiden, was als wirtschaftliche Einheit zu gelten hat.«
  Darum ist die Einheit eine `Wertung`.

## Spannungen

Keine: Zu den abgefragten Treffern wurde kein Auseinandergehen von Wortlaut und Rechtsprechung festgestellt.

## Befunde

* **Ausnahmen stehen fest, Zugehör nicht (`maschinen_nie_zum_grundstueck`, `zugehoer_nach_buergerlichem_recht`):** Maschinen und Vorrichtungen
  einer Betriebsanlage gehören auch dann nicht zum Grundstück, wenn sie zivilrechtlich Zugehör wären; sonst folgt das Zugehör dem ABGB.
* **Teile eines Grundstücks sind immer eines (`teile_sind_ein_grundstueck`):** Auf die wirtschaftliche Einheit kommt es nur bei mehreren
  Grundstücken an.

**Annahmen:** Die Einordnung als Grundstück oder Zugehör nach bürgerlichem Recht und die wirtschaftliche Einheit sind Eingaben. Die Verweise auf das
Berggesetz 1975 wurden nicht geprüft.

## Nicht modelliert

* § 2 Abs 1 Satz 1 und 2: der zivilrechtliche Grundstücks- und Zugehörbegriff (§§ 293 bis 297 ABGB) ist eine Wertung, nicht gerechnet.
* Die Bewertung der gleichstehenden Rechte (§ 6, `GrEStG/Steuer`, `BauRG/Wert`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 GrEStG (Grundstück, Zugehör, Ausnahmen, Baurecht, Superädifikat, wirtschaftliche Einheit), VwGH Ro 2021/16/0015 | `maschinen_nie_zum_grundstueck`, `zugehoer_nach_buergerlichem_recht`, `teile_sind_ein_grundstueck`, `baurecht_und_superaedifikat_gleich`

namespace AustrianLawLean.GrEStG.Grundstueck

open AustrianLawLean.Grundlagen.Wertung

/-- Gegenstände, um die es beim Grundstücksbegriff geht. -/
inductive Teil where
  /-- Grundstück im Sinn des bürgerlichen Rechts (§ 2 Abs 1 Satz 1). -/
  | grundstueck (imSinnDesBuergerlichenRechts : Wertung)
  /-- Zugehör nach bürgerlichem Recht (§ 2 Abs 1 Satz 2). -/
  | zugehoer (nachBuergerlichemRecht : Wertung)
  /-- Maschinen und sonstige Vorrichtungen aller Art, die zu einer Betriebsanlage gehören (§ 2 Abs 1 Z 1). -/
  | betriebsanlagenVorrichtung
  /-- Gewinnungsbewilligung nach dem Berggesetz 1975 (§ 2 Abs 1 Z 2). -/
  | gewinnungsbewilligung
  /-- Apothekengerechtigkeit (§ 2 Abs 1 Z 2). -/
  | apothekengerechtigkeit
  /-- Baurecht (§ 2 Abs 2 Z 1). -/
  | baurecht
  /-- Gebäude auf fremdem Boden (§ 2 Abs 2 Z 2). -/
  | gebaeudeAufFremdemBoden
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und 2: Gehört der Gegenstand zu den Grundstücken im Sinn des Gesetzes? Die Ausnahmen des Abs 1 Satz 3 stehen fest, die
    Einordnung nach bürgerlichem Recht ist Eingabe, Baurechte und Gebäude auf fremdem Boden stehen gleich.
    @key 10004531/p2/abs1/z1, 10004531/p2/abs1/z2, 10004531/p2/abs1/satz1, 10004531/p2/abs1/satz2, 10004531/p2/abs1/satz3, 10004531/p2/abs2 -/
def gehoertZumGrundstueck : Teil → Wertung
  | .grundstueck w => w
  | .zugehoer w => w
  | .betriebsanlagenVorrichtung => .nein
  | .gewinnungsbewilligung => .nein
  | .apothekengerechtigkeit => .nein
  | .baurecht => .ja
  | .gebaeudeAufFremdemBoden => .ja

/-- Befund (§ 2 Abs 1 Satz 3): Maschinen einer Betriebsanlage, Gewinnungsbewilligungen und Apothekengerechtigkeiten gehören nie dazu. -/
theorem maschinen_nie_zum_grundstueck :
    gehoertZumGrundstueck .betriebsanlagenVorrichtung = .nein ∧ gehoertZumGrundstueck .gewinnungsbewilligung = .nein ∧
      gehoertZumGrundstueck .apothekengerechtigkeit = .nein := by
  decide

/-- Befund (§ 2 Abs 1 Satz 2): Beim Zugehör entscheidet allein das bürgerliche Recht. -/
theorem zugehoer_nach_buergerlichem_recht (w : Wertung) :
    gehoertZumGrundstueck (.zugehoer w) = w ∧ gehoertZumGrundstueck (.grundstueck w) = w := ⟨rfl, rfl⟩

/-- Befund (§ 2 Abs 2): Baurechte und Gebäude auf fremdem Boden stehen den Grundstücken gleich. -/
theorem baurecht_und_superaedifikat_gleich :
    gehoertZumGrundstueck .baurecht = .ja ∧ gehoertZumGrundstueck .gebaeudeAufFremdemBoden = .ja := by
  decide

/-- Worauf sich ein Rechtsvorgang bezieht (§ 2 Abs 3). -/
inductive Gegenstand where
  /-- Mehrere Grundstücke, mit der Frage der wirtschaftlichen Einheit. -/
  | mehrereGrundstuecke (anzahl : Nat) (wirtschaftlicheEinheit : Wertung)
  /-- Ein oder mehrere Teile eines Grundstücks. -/
  | teileEinesGrundstuecks (anzahlTeile : Nat)
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Zahl der Grundstücke, als die der Gegenstand behandelt wird; `none`: nicht entschieden (Einheit offen) oder der Vorgang
    bezieht sich nicht auf mehrere Grundstücke bzw. auf keinen Teil.
    @key 10004531/p2/abs3/satz1, 10004531/p2/abs3/satz2 -/
def behandeltAls : Gegenstand → Option Nat
  | .mehrereGrundstuecke n w =>
    if n < 2 then none
    else match w with
      | .ja => some 1
      | .nein => some n
      | .offen => none
  | .teileEinesGrundstuecks n => if n = 0 then none else some 1

/-- Befund (§ 2 Abs 3 Satz 2): Teile eines Grundstücks sind immer ein Grundstück. -/
theorem teile_sind_ein_grundstueck (n : Nat) : behandeltAls (.teileEinesGrundstuecks (n + 1)) = some 1 := rfl

/-- Nicht-Leerheit (§ 2 Abs 3 Satz 1): Drei Grundstücke einer wirtschaftlichen Einheit sind eines, ohne Einheit drei, offen bleibt offen; die
    Regel setzt mehrere voraus. -/
theorem einheit_beispiele :
    behandeltAls (.mehrereGrundstuecke 3 .ja) = some 1 ∧ behandeltAls (.mehrereGrundstuecke 3 .nein) = some 3 ∧
    behandeltAls (.mehrereGrundstuecke 3 .offen) = none ∧ behandeltAls (.mehrereGrundstuecke 1 .ja) = none ∧
    behandeltAls (.teileEinesGrundstuecks 0) = none := by
  decide

/-- Grenze: Ab zwei Grundstücken stellt sich die Frage der wirtschaftlichen Einheit. -/
theorem zwei_grundstuecke_genuegen :
    behandeltAls (.mehrereGrundstuecke 2 .ja) = some 1 ∧ behandeltAls (.mehrereGrundstuecke 2 .nein) = some 2 := by decide

end AustrianLawLean.GrEStG.Grundstueck
