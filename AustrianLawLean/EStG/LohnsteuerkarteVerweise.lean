import AustrianLawLean.EStG.LohnsteuerkarteGemeinde
import AustrianLawLean.Grundlagen.Befund

/-!
# Verweise im EStG 1988 auf Stellen, die es so nicht mehr gibt (§§ 10, 49, 54, 57, 58, 72, 73, 74, 75)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 10 (`NOR40279887`), § 48 (`NOR40174046`), § 49 (`NOR12051431`), § 54 (`NOR12049949`), § 57 (`NOR12056912`), § 58 (`NOR12051435`), § 62 (`NOR40274893`), § 72 (`NOR12051440`), § 73 (`NOR12052255`), § 74 (`NOR12050395`), § 75 (`NOR12049977`), § 127 (`NOR12053111`); Bundesabgabenordnung (Gesetzesnummer `10003940`) § 57 (`NOR40217492`). Zum Vergleich wurden am 28. Dezember 2026 über das RIS gelesen: §§ 48, 54, 57, 62, 66, 75 EStG 1988 und § 57 BAO in der Fassung vom 1. Juni 1993.

Dieses Modul rechnet keine Steuer. Es hält fest, ob das Ziel eines Verweises in der alten Fassung bestand und heute besteht. Gemeldet hat die Stellen Offenes Recht (Befunde 19 und 25 bis 32); jede wurde selbst am Text geprüft.

**Geltungszeitraum.** § 127 Abs 1 EStG 1988: „Die §§ 48 bis 61, 65 und 71 bis 75 sind für Lohnzahlungszeiträume, die nach dem 31. Dezember 1993 enden, nicht mehr anzuwenden.“ Die §§ 49, 54, 57, 58 und 72 bis 75 stehen noch im Gesetz, werden aber nicht mehr angewendet; die Verweise ins Leere haben für heutige Zeiträume keine Folge. § 10 gilt dagegen weiter (Verweis bis 31. Dezember 2026, ab 1. Jänner 2027 bereinigt).

Zitate:
* **§ 49 Abs 1:** „ausgenommen Arbeitnehmer, die unter § 48 Abs. 3 fallen“
* **§ 74 Abs 2 Satz 3:** „dies gilt nicht für Dauerlohnsteuerkarten im Sinne des § 48 Abs. 3.“
* **§ 57 Abs 4 Satz 2:** „steht der Werbungskostenpauschbetrag nach § 62 Abs. 1 nicht zu.“
* **§ 73 Abs 2 Z 2 Strich 2:** „Beträge gemäß § 62 Abs. 2 Z 1 bis 5, 7 bis 9“
* **§ 72 Abs 2 Z 2:** „ein Unterhaltsabsetzbetrag im Sinne des § 57 Abs. 2 Z 3 lit. b geltend gemacht wird“
* **§ 58 Abs 1 Satz 2:** „beim Wohnsitzfinanzamt oder einem anderen sich aus § 57 Abs. 4 der Bundesabgabenordnung ergebenden Finanzamt gestellt werden.“
* **§ 54 Abs 2 Satz 3 und § 75 Abs 1 Satz 2:** „so sind die vorstehend genannten Beträge nach § 66 Abs. 1 umzurechnen.“
* **§ 10 Abs 5 Z 2 Satz 5:** „sind als solche im Verzeichnis gemäß Abs. 7 Z 2 auszuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Was in der alten Fassung stand

* § 48 war in Absätze gegliedert; Abs 3 regelte die Dauerlohnsteuerkarten. Seit 2016 ist § 48 das Barzahlungsverbot in der Bauwirtschaft, ohne Absätze.
* § 62 hatte Abs 1 (Werbungskostenpauschbeträge), Abs 2 (Abzüge, Z 1 bis 9) und Abs 3. Der heutige § 62 hat keine Absätze; der Pauschbetrag steht in Z 1.
* § 57 BAO hatte vier Absätze (Abs 4: bei welchem Finanzamt man Anträge stellt). Der heutige § 57 BAO regelt die Übertragung der Zuständigkeit in drei Absätzen.
* § 57 Abs 2 Z 3 lit a und b EStG wurden vom VfGH aufgehoben (BGBl. I Nr. 128/1997 und Nr. 31/1998).
* § 66 Abs 1 rechnete nach dem Taglohn (Woche zu sechs, Monat zu 26, Jahr zu 312 Arbeitstagen; bei anderen mehrtägigen Zeiträumen für je sieben Kalendertage ein Tag weniger). Der heutige § 66 Abs 1 rechnet das Jahreseinkommen hoch und enthält keine Umrechnung dieser Beträge; die Zeitraumrechnung steht sinngemäß in § 66 Abs 3 (Jahr zu 360 Tagen). Die Schilling-Beträge in § 54 Abs 2 und § 75 Abs 1 sind auf 26 Tage gerechnet.
* § 10 Abs 7 hatte in der Fassung ab 15. Februar 2022 die Z 1 und 2; seit 22. Juli 2023 hat er keine Ziffern.

## Befunde

* **Neun Stellen verweisen auf ein Ziel, das es so nicht mehr gibt** (`verweis_teilweise_leer`): Jedes Ziel bestand in der alten Fassung und besteht heute nicht.
* **Für die Verweise zu § 66 Abs 1 ist es keine Mehrdeutigkeit, sondern ein Verweis auf eine ausgewechselte Regel** (Offenes Recht Befund 25 und 32): Zur Zeit ihrer Anwendbarkeit war der Verweis richtig. Die Umrechnung nach der alten Regel: 14 Kalendertage sind 12 Arbeitstage, also bei der zweiten Karte 1 200 Schilling; 15 Kalendertage sind 13 Arbeitstage, also bei § 75 Abs 1 2 405 Schilling.

## Nicht modelliert

* Eine Rechtsfolge des Verweises für laufende Zeiträume: Es gibt keine, weil die Bestimmungen nach § 127 Abs 1 nicht mehr angewendet werden.
* Die Stände zwischen der Fassung vom 1. Juni 1993 und der geltenden: Wann ein Ziel weggefallen ist, rechnet das Modul nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verweise ins Leere in §§ 10, 49, 54, 57, 58, 72, 73, 74, 75 EStG 1988 | `verweis_teilweise_leer`, `verweisende_stellen_nicht_mehr_angewendet`

namespace AustrianLawLean.EStG.LohnsteuerkarteVerweise

open AustrianLawLean.Grundlagen.Befund

/-- Der verglichene Stand: die alte Fassung (1. Juni 1993, bei § 10: ab 15. Februar 2022) oder die geltende. -/
inductive Stand where
  | alt
  | heute
  deriving DecidableEq, Repr

/-- Die Ziele der Verweise. -/
inductive Ziel where
  /-- § 48 Abs 3 EStG (§ 49 Abs 1, § 74 Abs 2). -/
  | p48abs3
  /-- § 62 Abs 1 EStG (§ 57 Abs 4). -/
  | p62abs1
  /-- § 62 Abs 2 EStG (§ 73 Abs 2). -/
  | p62abs2
  /-- § 57 Abs 4 BAO (§§ 58, 72, 74). -/
  | bao57abs4
  /-- § 57 Abs 2 Z 3 lit b EStG (§ 72 Abs 2 Z 2). -/
  | p57litb
  /-- Die Umrechnungsregel in § 66 Abs 1 EStG (§ 54 Abs 2, § 75 Abs 1). -/
  | p66abs1Umrechnung
  /-- § 10 Abs 7 Z 2 EStG (§ 10 Abs 5 Z 2 und 3). -/
  | p10abs7z2
  deriving DecidableEq, Repr

/-- Die Gliederungsnummern des Zielparagrafen (Absätze, Buchstaben als Nummern oder Ziffern) je Stand. -/
def gliederung : Stand → Ziel → List Nat
  | .alt, .p48abs3 => [1, 2, 3]
  | .heute, .p48abs3 => []
  | .alt, .p62abs1 => [1, 2, 3]
  | .heute, .p62abs1 => []
  | .alt, .p62abs2 => [1, 2, 3]
  | .heute, .p62abs2 => []
  | .alt, .bao57abs4 => [1, 2, 3, 4]
  | .heute, .bao57abs4 => [1, 2, 3]
  | .alt, .p57litb => [1, 2]
  | .heute, .p57litb => []
  | .alt, .p66abs1Umrechnung => [1]
  | .heute, .p66abs1Umrechnung => []
  | .alt, .p10abs7z2 => [1, 2]
  | .heute, .p10abs7z2 => []

/-- Die Nummer, auf die verwiesen wird (Absatz 3, 1, 2, 4; lit b als 2; Umrechnung in Abs 1; Ziffer 2). -/
def nummer : Ziel → Nat
  | .p48abs3 => 3
  | .p62abs1 => 1
  | .p62abs2 => 2
  | .bao57abs4 => 4
  | .p57litb => 2
  | .p66abs1Umrechnung => 1
  | .p10abs7z2 => 2

/-- Das Ziel besteht in diesem Stand. -/
def besteht (s : Stand) (z : Ziel) : Prop := nummer z ∈ gliederung s z

/-- Jedes Ziel bestand in der alten Fassung und besteht heute nicht. -/
theorem verweis_alt_ja_heute_nein (z : Ziel) : besteht .alt z ∧ ¬ besteht .heute z := by
  cases z <;> (unfold besteht gliederung nummer; decide)

/-- Die Gliederung der Ziele am alten Stand und die verwiesenen Nummern, je Ziel wie am Text abgelesen. -/
theorem gliederung_alt_je_ziel :
    (gliederung .alt .p48abs3, nummer .p48abs3) = ([1, 2, 3], 3) ∧
    (gliederung .alt .p62abs1, nummer .p62abs1) = ([1, 2, 3], 1) ∧
    (gliederung .alt .p62abs2, nummer .p62abs2) = ([1, 2, 3], 2) ∧
    (gliederung .alt .bao57abs4, nummer .bao57abs4) = ([1, 2, 3, 4], 4) ∧
    (gliederung .alt .p57litb, nummer .p57litb) = ([1, 2], 2) ∧
    (gliederung .alt .p66abs1Umrechnung, nummer .p66abs1Umrechnung) = ([1], 1) ∧
    (gliederung .alt .p10abs7z2, nummer .p10abs7z2) = ([1, 2], 2) := by
  decide

/-- § 57 BAO hat auch heute Absätze (1 bis 3), aber keinen Abs 4; die anderen Ziele haben heute keine der Nummern. -/
theorem gliederung_heute_bao : gliederung .heute .bao57abs4 = [1, 2, 3] := by
  decide

/-- Jeder dieser Verweise ist teilweise leer: am alten Stand hatte er ein Ziel, heute nicht. -/
theorem verweis_teilweise_leer (z : Ziel) : TeilweiseLeer besteht z :=
  ⟨⟨.heute, (verweis_alt_ja_heute_nein z).2⟩, ⟨.alt, (verweis_alt_ja_heute_nein z).1⟩⟩

/-- Die §§ 48 bis 61, 65 und 71 bis 75 sind für Lohnzahlungszeiträume, die 1994 oder später enden, nicht mehr
    anzuwenden (§ 127 Abs 1); 1993 noch. § 10 gehört nicht dazu. -/
theorem verweisende_stellen_nicht_mehr_angewendet :
    LohnsteuerkarteGemeinde.anwendbar (some 1989) 1993 = true ∧
    LohnsteuerkarteGemeinde.anwendbar (some 1989) 2026 = false := by
  decide

end AustrianLawLean.EStG.LohnsteuerkarteVerweise
