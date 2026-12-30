import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Fleischuntersuchungsgebühren-Verordnung 2024 (StFlUGV 2024): Pauschalgebühr, Zeitgebühr, Zuschläge und Aufwandersatz (§§ 2 bis 4)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001779`, abgefragt am 30. Dezember 2026 (Stichtag 31. Dezember 2026).
Fassung: § 2 (`LST40035520`), § 3 (`LST40035521`), § 4 (`LST40035522`), je ab 1. Jänner 2026, Gesetzesnummer 20001779.
Verordnung in der Fassung der Verordnung LGBl. Nr. 120/2025, die § 2 Abs 2, § 3 Abs 2 und 3 sowie § 4 Abs 1 bis 3 mit 1. Jänner 2026
in Kraft setzt (§ 6a Abs 3). Die Verordnung
gilt ab 1. Jänner 2024 (§ 6); die Beträge der Jahre 2024 und 2025 sind hier nicht modelliert (sie geben `nichtImModell`).

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 2 Abs 2 StFlUGV 2024:** „Die Pauschalgebühr beträgt für die erste Einheit 37,60 Euro und für die zweite bis sechste Einheit (Folgepauschalen) jeweils 14,20 Euro.“
* **§ 2 Abs 4 StFlUGV 2024:** „Die Pauschalgebühr für die erste Einheit ist nur zur Hälfte zu entrichten, wenn höchstens die Hälfte der Tiere dieser Einheit untersucht wird.“
* **§ 2 Abs 5 StFlUGV 2024:** „Die Pauschalgebühr ist zur Hälfte zu entrichten, wenn nur die Schlachttieruntersuchung, nicht jedoch die Fleischuntersuchung, durchgeführt wird.“
* **§ 3 Abs 2 Satz 2 StFlUGV 2024:** „Die ersten fünf Minuten der letzten angefangenen Viertelstunde lösen keine Gebührenpflicht aus.“
* **§ 3 Abs 4 StFlUGV 2024:** „Bei der Berechnung der Zeitgebühr gemäß Abs. 1 Z 1 bis 3 ist der Untersuchungszeit eine Rüstzeit von 10 Minuten zuzurechnen.“
* **§ 4 Abs 3 Satz 1 StFlUGV 2024:** „Für jedes Untersuchungsorgan ist pro Schlacht- und Kontrollvorgang sowie in den Fällen des § 2 Abs. 6 ein pauschalierter Aufwandersatz in Höhe von 15,20 Euro zu entrichten.“

## Rechtsprechung

Keine Entscheidung zu dieser Verordnung gefunden: Titelabfrage im RIS-Index vom 30. Dezember 2026 (VwGH, LVwG, VfGH), ohne Norm-Abfrage.

## Geltungsbeginn

Beträge und Zeitregeln gelten in der Fassung seit dem 1. Jänner 2026 (`betragsFassungGilt`). Für davor geben die Funktionen mit Stichtag `nichtImModell`:
die Beträge der Fassungen LGBl. Nr. 150/2024 und 73/2025 sind nicht gesichtet.

## Befunde

* **Mehr als sechs Einheiten sind keine Pauschale (`pauschaleErgebnis`):** Ab der siebten Einheit in einem Schlachtvorgang gilt die Zeitgebühr
  (§ 3 Abs 1 Z 1), nicht eine siebte Folgepauschale. Die Sechs ist eine Grenze, kein fester Wert.
* **Die Halbierung nach § 2 Abs 4 trifft nur die erste Einheit, die nach § 2 Abs 5 die ganze Pauschale.** Beide zusammen sind
  nicht geregelt (`offen`).
* **Die Viertelstunden decken die Zeit bis auf höchstens fünf Minuten und überschreiten sie um höchstens neun (`viertelstunden_deckt`,
  `viertelstunden_ueberschuss`).** Eine angefangene Viertelstunde zählt nur mit mehr als fünf Minuten Rest.
* **Die Rüstzeit von zehn Minuten geht vor der Rundung in die Zeit ein (`zeitgebuehr`).**

**Annahmen (Lesarten):** (1) Die Eingabe `einheiten` zählt die Einheiten nach § 2 Abs 1; ihre Zusammensetzung aus Tierarten
prüft das Modell nicht. (2) Die Viertelstunden-Regel (Abs 2 Satz 2) liest sich so, dass ein Rest von höchstens fünf Minuten keine
Gebühr auslöst und ein längerer Rest die ganze Viertelstunde zählt. (3) Ein Samstag, der zugleich Feiertag ist, zählt als Sonn-
und Feiertag (100 %), nicht als Samstag (50 %). (4) Der Samstag nach 19:30 Uhr zählt als Werktag-Nacht (100 %), weil § 3 Abs 5
Z 1 nur den Samstag bis 19:30 Uhr nennt. (5) Die Zuschläge der Pauschale (§ 2 Abs 7) und der Zeitgebühr (§ 3 Abs 5) gelten nur,
wenn die Untersuchung auf Verlangen erfolgt (`aufVerlangen`).

## Nicht modelliert

§ 2 Abs 1 (die Zusammensetzung der Einheiten aus Tierarten), § 2 Abs 3 (was die Pauschale abgilt), § 2 Abs 6 (Pauschale bei
vergeblichem Erscheinen, nur als Fall des Aufwandersatzes modelliert), § 2 Abs 8 (gemeinsame Untersuchung nach mobiler Schlachtung),
§ 3 Abs 1 Z 2 bis 6 (andere Tierarten, Hygienekontrollen, Probenahmen, Wartezeiten des Betriebes, mobile Schlachtung), § 3 Abs 3
(Dokumentationszeit der Hygienekontrollen), § 4 Abs 1 Z 3 bis 5 (Schafe, Ziegen, Farm- und Klauenwild je Tier; Geflügel und Kaninchen je 1000 bzw. 100
Stück, bei angefangenen Mengen nicht geregelt), § 4 Abs 2 (Probenahme-Zuschlag mit Versandkosten) und § 4 Abs 4 (Endbeurteilung).
§ 5 (Aufzeichnungen) ist keine Gebührenregel.

-/

-- Modultabelle: §§ 2 bis 4 Steiermärkische Fleischuntersuchungsgebühren-Verordnung 2024 | `pauschaleErgebnis`, `zeitgebuehr`, `aufwandersatz`, `rueckstandRind`

namespace AustrianLawLean.StmkFleischUGV.Gebuehren

open AustrianLawLean.Grundlagen (Datum)

/-- Die Beträge gelten ab dem 1. Jänner 2026 (LGBl. Nr. 120/2025, § 6a Abs 3). -/
def betragsFassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2026, 1, 1⟩ stichtag

/-- Ergebnis einer Gebührenberechnung. `zeitgebuehr` ist keine Pauschale, sondern § 3 Abs 1 Z 1.
`nichtImModell` heißt: Beträge dieser Fassung sind nicht im Modell. `offen`: Kombination nicht geregelt. -/
inductive Ergebnis where
  /-- Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Mehr als sechs Einheiten in einem Schlachtvorgang (§ 3 Abs 1 Z 1). -/
  | zeitgebuehr
  /-- Kombination aus § 2 Abs 4 und Abs 5 ist nicht geregelt. -/
  | offen
  /-- Das Datum liegt vor 1. Jänner 2026: die Beträge sind nicht im Modell. -/
  | nichtImModell
  deriving DecidableEq, Repr

/-- Die Tatsachen einer Pauschalberechnung. -/
structure Pruefung where
  /-- Anzahl der Einheiten nach § 2 Abs 1 in einem Schlachtvorgang. -/
  einheiten : Nat
  /-- § 2 Abs 4: höchstens die Hälfte der Tiere der ersten Einheit untersucht. -/
  hoechstensHaelfte : Bool
  /-- § 2 Abs 5: nur die Schlachttieruntersuchung, nicht die Fleischuntersuchung. -/
  nurSchlachttier : Bool

/-- Pauschale ohne Halbierung: § 2 Abs 2, 37,60 Euro für die erste Einheit, 14,20 Euro für jede Folgeeinheit bis zur sechsten. -/
def grundbetrag (n : Nat) : Nat :=
  if n = 0 then 0 else 3760 + 1420 * (n - 1)

/-- Pauschale mit der Halbierung nur der ersten Einheit (§ 2 Abs 4). -/
def halbeErste (n : Nat) : Nat :=
  if n = 0 then 0 else 1880 + 1420 * (n - 1)

/-- Die Pauschalgebühr nach §§ 2 und 3 Abs 1 Z 1. Die Beträge stehen in §§ 2 Abs 2, 2 Abs 4 und 2 Abs 5. -/
def pauschaleErgebnis (stichtag : Datum) (p : Pruefung) : Ergebnis :=
  if betragsFassungGilt stichtag = false then .nichtImModell
  else if 6 < p.einheiten then .zeitgebuehr
  else if p.hoechstensHaelfte && p.nurSchlachttier then .offen
  else if p.nurSchlachttier then .betrag (grundbetrag p.einheiten / 2)
  else if p.hoechstensHaelfte then .betrag (halbeErste p.einheiten)
  else .betrag (grundbetrag p.einheiten)

/-- Anzahl der Viertelstunden nach § 3 Abs 2: eine angefangene Viertelstunde zählt nur, wenn ihr Rest über fünf Minuten liegt.
Lesart, siehe Befunde. -/
def viertelstunden (minuten : Nat) : Nat :=
  minuten / 15 + (if 5 < minuten % 15 then 1 else 0)

/-- Zeitgebühr je Untersuchungsorgan nach § 3 Abs 1 Z 1 bis 3, Abs 2 (24,80 Euro je angefangene Viertelstunde)
mit der Rüstzeit von zehn Minuten (§ 3 Abs 4). -/
def zeitgebuehr (stichtag : Datum) (organe untersuchungMinuten : Nat) : Ergebnis :=
  if betragsFassungGilt stichtag = false then .nichtImModell
  else .betrag (organe * (2480 * viertelstunden (untersuchungMinuten + 10)))

/-- Zuschlag auf Verlangen in Prozent (§ 2 Abs 7 und § 3 Abs 5) nach dem Zeitfenster der Untersuchung. -/
inductive Zeitfenster where
  /-- Werktag von 5:30 bis 19:30 Uhr (kein Zuschlag). -/
  | werktagTag
  /-- Samstag von 5:30 bis 19:30 Uhr (50 %). -/
  | samstagTag
  /-- Werktag von 19:30 bis 5:30 Uhr, auch Samstagnacht (100 %). -/
  | werktagNacht
  /-- Sonn- und Feiertag (100 %). -/
  | sonnOderFeiertag

/-- Zuschlag in Prozent: nur bei Untersuchung auf Verlangen, je nach Zeitfenster. -/
def zuschlagAufVerlangen (aufVerlangen : Bool) (fenster : Zeitfenster) : Nat :=
  if aufVerlangen = false then 0
  else match fenster with
    | .werktagTag => 0
    | .samstagTag => 50
    | .werktagNacht => 100
    | .sonnOderFeiertag => 100

/-- Ein Betrag mit einem Zuschlag in Prozent. -/
def mitZuschlag (prozent cent : Nat) : Nat := cent * (100 + prozent) / 100

/-- Aufwandersatz nach § 4 Abs 3: 15,20 Euro je Untersuchungsorgan und Schlacht- oder Kontrollvorgang, bei § 2 Abs 5 die Hälfte. -/
def aufwandersatz (organe : Nat) (nurSchlachttier : Bool) : Nat :=
  if nurSchlachttier then organe * 760 else organe * 1520

/-- Zuschlag für Rückstandskontrollen bei Rindern und Einhufern, § 4 Abs 1 Z 1: 1,00 Euro je Tier. -/
def rueckstandRind (tiere : Nat) : Nat := 100 * tiere

/-- Zuschlag für Rückstandskontrollen bei Schweinen, § 4 Abs 1 Z 2: 0,30 Euro je Tier. -/
def rueckstandSchwein (tiere : Nat) : Nat := 30 * tiere

/-! ### Beispiele und Sätze -/

/-- Eine Einheit: die volle Grundgebühr von 37,60 Euro. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨1, false, false⟩ = .betrag 3760 := by decide

/-- Sechs Einheiten: 37,60 plus fünfmal 14,20 Euro, also 108,60 Euro. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨6, false, false⟩ = .betrag 10860 := by decide

/-- Sieben Einheiten sind keine Pauschale mehr (§ 3 Abs 1 Z 1). -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨7, false, false⟩ = .zeitgebuehr := by decide

/-- Vor 1. Jänner 2026 gibt die Funktion keinen Betrag aus. -/
example : pauschaleErgebnis ⟨2025, 12, 31⟩ ⟨1, false, false⟩ = .nichtImModell := by decide

/-- Beide Halbierungen zusammen sind nicht geregelt. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨2, true, true⟩ = .offen := by decide

/-- Nur die Schlachttieruntersuchung: die Hälfte der ganzen Pauschale. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨2, false, true⟩ = .betrag 2590 := by decide

/-- Eine Pauschale von 40 Minuten Untersuchung mit Rüstzeit (50 Minuten) ergibt drei Viertelstunden zu 24,80 Euro. -/
example : zeitgebuehr ⟨2026, 3, 1⟩ 1 40 = .betrag 7440 := by decide

/-- Die Pauschale mit einem Samstagszuschlag von 50 Prozent: 37,60 Euro werden 56,40 Euro. -/
example : mitZuschlag (zuschlagAufVerlangen true .samstagTag) 3760 = 5640 := by decide

/-- Mehr Einheiten kosten nie weniger (die Grenze von sechs steht in `pauschaleErgebnis`). -/
theorem grundbetrag_monoton (n : Nat) : grundbetrag n ≤ grundbetrag (n + 1) := by
  unfold grundbetrag
  split <;> split <;> omega

/-- Die Halbierung nur der ersten Einheit spart genau 18,80 Euro, unabhängig von der Zahl der Einheiten. -/
theorem halbeErste_spart_erste (n : Nat) (h : 1 ≤ n) : grundbetrag n - halbeErste n = 1880 := by
  unfold grundbetrag halbeErste
  have h0 : n ≠ 0 := by omega
  simp [h0]
  omega

/-- Die Viertelstunden decken die Zeit bis auf höchstens fünf Minuten, bevor sie gezählt werden. -/
theorem viertelstunden_deckt (m : Nat) : m ≤ 15 * viertelstunden m + 5 := by
  unfold viertelstunden
  split <;> omega

/-- Die gezählte Zeit überschreitet die Untersuchungszeit um höchstens neun Minuten. -/
theorem viertelstunden_ueberschuss (m : Nat) : 15 * viertelstunden m ≤ m + 9 := by
  unfold viertelstunden
  split <;> omega

/-- Längere Untersuchungen kosten nie weniger Viertelstunden. -/
theorem viertelstunden_monoton (m : Nat) :
    viertelstunden m ≤ viertelstunden (m + 1) := by
  unfold viertelstunden
  split <;> split <;> omega

/-- Der Aufwandersatz bei § 2 Abs 5 ist die Hälfte des vollen. -/
theorem aufwandersatz_halb (organe : Nat) : aufwandersatz organe true * 2 = aufwandersatz organe false := by
  unfold aufwandersatz
  simp
  omega

/-- Ein Rind kostet 1,00 Euro Rückstandszuschlag, zehn Rinder 10,00 Euro. -/
example : rueckstandRind 10 = 1000 := by decide

end AustrianLawLean.StmkFleischUGV.Gebuehren
