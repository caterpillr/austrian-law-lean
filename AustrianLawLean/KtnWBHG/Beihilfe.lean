import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Wohnbeihilfegesetz (K-WBHG): Höhe der Wohnbeihilfe und der Betriebskostenunterstützung (§§ 6 bis 8, § 9 Abs 7)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Wohnbeihilfegesetz, Gesetzesnummer `20000951`, Stand 29. Dezember 2026. Dokumentnummern
der zitierten Fassungen: § 6 `LKT40020782` (ab 1. Jänner 2026; vorher `LKT40020269` 1. Juni bis 31. Dezember 2025 und `LKT40019878`),
§ 7 `LKT40019879` (ab 1. Jänner 2025, unverändert), § 8 `LKT40020783` (ab 1. Jänner 2026), § 9 `LKT40020784` (ab 1. Jänner 2026, Abs 7
unverändert seit 2025). Dazu die Kärntner Wohnbeihilfeverordnung 2026 (LGBl. Nr. 72/2025, erlassen nach § 8 Abs 4),
Gesetzesnummer `20001003`: § 1 `LKT40020742` (ab 1. Jänner 2026). Sie setzt für 2026 die Einkommensgrenzen 1.027, 1.233, 1.438, 1.643
und 1.849 Euro an die Stelle der im Gesetzestext genannten 1.000 bis 1.800 Euro; das Modell rechnet mit den Grenzen der Verordnung.
Die Beträge gelten für Monate bis Dezember 2026: Ab 1. Jänner 2027 werden auch laufende Leistungen neu bemessen (LGBl. Nr. 95/2026,
dazu die Verordnung 2027, LGBl. Nr. 79/2026; beide nicht modelliert). Modelliert ist nur die Fassung für Bewilligungen, die im Jahr 2026 beginnen; für andere Jahre antwortet das
Modell `nichtGeregelt`, weil die Beträge jährlich per Verordnung valorisiert werden (§ 8 Abs 4) und ab 2027 neu gelten.

Zitate (wörtlich, RIS, CC BY 4.0):

* **Kärntner Wohnbeihilfeverordnung 2026 § 1:** „für den Einkommensteil bis zu 1.027 Euro“
* **§ 6 Abs 2:** „maximal jedoch im Ausmaß einer Wohnungsgröße von 50m2 für eine Person und 10m2 für jede weitere im gemeinsamen
  Haushalt lebende Person“
* **§ 6 Abs 4:** „Übersteigt der im Mietvertrag festgelegte, gesetzlich zulässige Hauptmietzins bzw. das Entgelt gemäß dem
  Wohnungsgemeinnützigkeitsgesetz, jeweils einschließlich Umsatzsteuer, 11,66 Euro pro Quadratmeter, wird keine Wohnbeihilfe gewährt.“
* **§ 6 Abs 8:** „Die Höhe der Wohnbeihilfe beträgt maximal 500 Euro pro Monat.“
* **§ 7 Abs 4:** „Die zumutbaren Betriebskosten betragen 38,46% der nach § 6 Abs. 6 und 7 zumutbaren Wohn- und Betriebskosten.“
* **§ 9 Abs 7:** „Die Wohnbeihilfe oder die Betriebskostenunterstützung werden nur geleistet, wenn mindestens fünf Euro zuerkannt werden.“

## Geltungsbeginn

Gelesen: § 14 (Inkrafttreten 1. Jänner 2025; Abs 2 und 3 für Wohnbeihilfen, die vor diesem Tag zuerkannt wurden: Bemessung
nach dem K-WBFG 2017 bis zum Auslaufen) und Anlage 1 mit drei Übergangsregeln: LGBl. Nr. 82/2024 (Inkrafttreten 1. Jänner und
1. April 2025), LGBl. Nr. 30/2025 (Weiterbezug nach dem K-WBFG 2017 im Jahr 2025) und LGBl. Nr. 86/2025 (Art. I Z 5 betrifft § 9 Abs 6a,
nicht modelliert; diese befristete Regel wird nicht gerechnet). Das Modell rechnet nur Bewilligungen, die im Jahr 2026 beginnen (Parameter `stichtag`); alles andere
ist `nichtGeregelt`. Die Beträge von 2026 sind die der Fassung ab 1. Jänner 2026, nicht die 2025 gültigen.

Lesarten (der Wortlaut lässt die Frage offen):

* **Ergebnis des § 6 Abs 1:** „ergibt sich aus … abzüglich …, maximal jedoch den tatsächlich geleisteten Wohn- und Betriebskosten“.
  Modelliert: min(förderrelevant minus zumutbar; tatsächlich geleistet). Die Deckelung gilt also für das Ergebnis.
* **Stufen des § 6 Abs 6:** Die Einkommensteile zwischen den Grenzen werden stetig gerechnet (1.027,01 Euro: 30 % des Teils über
  1.027 Euro); der Unterschied zu einer Rechnung mit Cent-Lücke beträgt höchstens 0,01 Euro je Stufe.
* **Fläche bei der Mietzinsgrenze (§ 6 Abs 4):** Der Hauptmietzins je m² wird mit der tatsächlichen Wohnungsgröße gerechnet,
  nicht mit der fiktiven Größe nach § 6 Abs 3.
* **Zuschüsse (§ 8 Abs 1):** Der Abzug trifft die förderrelevanten Kosten, nicht die tatsächlich geleisteten.

Nicht modelliert: § 2 (Leistungsarten; kein gleichzeitiger Bezug nach Abs 2), § 3 Z 1 bis 5 (Begriffe; Eingaben sind schon die
Kosten), § 4 (persönliche Voraussetzungen, Abwesenheit, Nahestehende), § 5 (Einkommen nach EStG: die Eingabe `einkommen` ist das
Ergebnis des § 5 Abs 2 bis 7; Einkommensteile nach Abs 3 und 4 sind nicht nachgerechnet), § 6 Abs 5 (Pauschalmiete, 61,54 %; nicht als Eingabe geführt, die Eingabe `wohnkosten` ist der Hauptmietzins),
§ 6 Abs 7 Satz 2 (Begriff Mensch mit Behinderung; die Eingabe zählt sie), § 8 Abs 3 (Todesfall, Zeitraum von drei Jahren), § 8 Abs 4 (Valorisierung; nur die Grenzen der Verordnung 2026 sind eingesetzt),
§ 9 Abs 1 bis 6a (Antrag, Fristen, Dauer, Rückwirkung), § 10 (Meldepflicht; Satz 1 bis 3: Neubemessung und ab wann der neue Betrag ausbezahlt wird), § 11 und § 12 (Einstellung, Rückzahlung, Daten),
§ 14 und Anlage 1 (Übergang vom K-WBFG 2017 und Art. II bis V).
-/

-- Modultabelle: §§ 6 bis 9 K-WBHG (Wohnbeihilfe, Betriebskostenunterstützung, Fünf-Euro-Grenze) | `wbAusBetrag_bereich`, `zumutbarWohnBK`

namespace AustrianLawLean.KtnWBHG.Beihilfe

open AustrianLawLean.Grundlagen

/-- Angaben zum Antrag. Alle Felder sind Pflichtfelder; keine Voreinstellung. Beträge in Euro, Flächen in m². -/
structure Antrag where
  /-- Zahl der im gemeinsamen Haushalt lebenden Personen, die Antragstellerin oder Antragsteller mitgezählt. -/
  personen : Nat
  /-- § 6 Abs 7: minderjährige haushaltsangehörige Kinder (§ 3 Z 5) und Menschen mit Behinderung; je 200 Euro höhere Stufengrenzen.
      Ob ein Kind mit Behinderung einmal oder zweimal zählt, sagt der Text nicht; die Zahl ist eine Eingabe. -/
  kinderUndBehinderte : Nat
  /-- Tatsächliche Wohnungsgröße in m² (§ 3 Z 2). Muss größer als null sein. -/
  flaeche : Rat
  /-- Hauptmietzins einschließlich USt je Monat (§ 3 Z 3). -/
  wohnkosten : Rat
  /-- Betriebskosten einschließlich Heizkosten und USt je Monat (§ 3 Z 4). -/
  betriebskosten : Rat
  /-- Anderweitige Zuschüsse zur Minderung der Wohn- und Betriebskosten je Monat (§ 8 Abs 1). -/
  zuschuesse : Rat
  /-- Monatliches Familieneinkommen nach § 5 Abs 2 (Eingabe). -/
  einkommen : Rat

/-- Ergebnis für die Wohnbeihilfe. -/
inductive WBAusgang where
  /-- § 6 Abs 1 und 8: Wohnbeihilfe in Euro je Monat, höchstens 500 Euro, mindestens 5 Euro. -/
  | leistung (euro : Rat)
  /-- § 9 Abs 7: Der Betrag erreicht nicht 5 Euro; dann wird nichts geleistet. -/
  | unterFuenfEuro
  /-- § 6 Abs 4: Der Hauptmietzins übersteigt 11,66 Euro je m²; dann wird keine Wohnbeihilfe gewährt. -/
  | mietzinsZuHoch
  /-- Der Gesetzestext sagt zu diesem Fall nichts, oder das Jahr des Beginns ist nicht 2026. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6 Abs 2 und 3: förderrelevante Fläche in m². Unter 50 m² zählt 50 m²; höchstens 50 m² für eine Person und 10 m² für jede weitere.
    `none` ohne Person im Haushalt. -/
def foerderFlaeche (a : Antrag) : Option Rat :=
  if a.personen = 0 then none
  else
    let obergrenze : Rat := 50 + 10 * ((a.personen - 1 : Nat) : Rat)
    let grund : Rat := if a.flaeche < 50 then 50 else a.flaeche
    some (if grund ≤ obergrenze then grund else obergrenze)

/-- Kleinerer der beiden Werte. -/
def minR (a b : Rat) : Rat := if a ≤ b then a else b

/-- Ein Teil des Einkommens zwischen den Grenzen `lo` und `hi` (stetig gerechnet, siehe Kopf). -/
def anteil (e lo hi : Rat) : Rat :=
  if e ≤ lo then 0 else if e ≤ hi then e - lo else hi - lo

/-- § 6 Abs 6 und 7: zumutbare Wohn- und Betriebskosten je Monat (Grenzen der Wohnbeihilfeverordnung 2026 § 1).
    Die Einkommensgrenzen 1.027, 1.233, 1.438, 1.643 und 1.849 Euro steigen je Kind oder Mensch mit Behinderung um 200 Euro; die Anteile sind 0 %, 30 %, 40 %, 50 %, 60 % und 70 % (über 1.849 Euro). -/
def zumutbarWohnBK (einkommen : Rat) (kinderUndBehinderte : Nat) : Rat :=
  let v : Rat := 200 * (kinderUndBehinderte : Rat)
  let t1 : Rat := 1027 + v
  let t2 : Rat := 1233 + v
  let t3 : Rat := 1438 + v
  let t4 : Rat := 1643 + v
  let t5 : Rat := 1849 + v
  let oberhalb : Rat := if einkommen ≤ t5 then 0 else einkommen - t5
  3 / 10 * anteil einkommen t1 t2 + 4 / 10 * anteil einkommen t2 t3
    + 5 / 10 * anteil einkommen t3 t4 + 6 / 10 * anteil einkommen t4 t5 + 7 / 10 * oberhalb

/-- § 6 Abs 2 und § 8 Abs 1: förderrelevante Wohn- und Betriebskosten in Euro je Monat: Fläche mal 4 Euro (Wohnkosten) und
    mal 2,50 Euro (Betriebskosten), abzüglich der Zuschüsse. Lesart: beide Faktoren gelten für dieselbe Fläche. -/
def foerderRelevantWB (a : Antrag) : Option Rat :=
  (foerderFlaeche a).map (fun f => f * (4 + 5 / 2) - a.zuschuesse)

/-- § 7 Abs 2 und § 8 Abs 1: förderrelevante Betriebskosten in Euro je Monat: Fläche mal 2,50 Euro, abzüglich der Zuschüsse. -/
def foerderRelevantBK (a : Antrag) : Option Rat :=
  (foerderFlaeche a).map (fun f => f * (5 / 2) - a.zuschuesse)

/-- § 9 Abs 7: Ein Betrag unter fünf Euro wird nicht geleistet, sonst höchstens der Betrag selbst. -/
def wbAusBetrag (roh : Rat) (obergrenze : Rat) : WBAusgang :=
  let betrag : Rat := if roh ≤ obergrenze then roh else obergrenze
  if betrag < 5 then .unterFuenfEuro else .leistung betrag

/-- § 6 Abs 1 bis 8: Wohnbeihilfe je Monat (bis Dezember 2026) für einen Bewilligungszeitraum, der 2026 beginnt. Der Mietzins über 11,66 Euro je m² (§ 6 Abs 4)
    schließt zuerst aus. -/
def wohnbeihilfe (stichtag : Grundlagen.Datum) (a : Antrag) : WBAusgang :=
  if stichtag.jahr ≠ 2026 ∨ a.personen = 0 ∨ a.flaeche ≤ 0 then .nichtGeregelt
  else if a.wohnkosten / a.flaeche > 11 + 66 / 100 then .mietzinsZuHoch
  else
    match foerderRelevantWB a with
    | none => .nichtGeregelt
    | some fwb =>
      let zum := zumutbarWohnBK a.einkommen a.kinderUndBehinderte
      let tat := a.wohnkosten + a.betriebskosten
      wbAusBetrag (minR (fwb - zum) tat) 500

/-- § 7 Abs 1 bis 5: Betriebskostenunterstützung je Monat (bis Dezember 2026); die zumutbaren Betriebskosten betragen 38,46 % der zumutbaren Wohn- und
    Betriebskosten, die Höchstgrenze 38,46 % von 500 Euro. Der Aufrufer prüft, dass die Antragstellerin oder der Antragsteller (Mit-)Eigentum, Fruchtgenuss oder ein Wohnrecht hat (§ 4 Abs 1 Z 5); der Kreis ist weiter als Eigentum allein. -/
def betriebskostenunterstuetzung (stichtag : Grundlagen.Datum) (a : Antrag) : WBAusgang :=
  if stichtag.jahr ≠ 2026 ∨ a.personen = 0 ∨ a.flaeche ≤ 0 then .nichtGeregelt
  else
    match foerderRelevantBK a with
    | none => .nichtGeregelt
    | some fbk =>
      let zum := 3846 / 10000 * zumutbarWohnBK a.einkommen a.kinderUndBehinderte
      wbAusBetrag (minR (fbk - zum) a.betriebskosten) (3846 / 10000 * 500)

/-- Satz: Eine geleistete Wohnbeihilfe liegt zwischen 5 Euro und der Obergrenze im Monat (für die Wohnbeihilfe 500 Euro, § 6 Abs 8). -/
theorem wbAusBetrag_bereich (roh obergrenze x : Rat) (hx : wbAusBetrag roh obergrenze = .leistung x) :
    5 ≤ x ∧ x ≤ obergrenze := by
  unfold wbAusBetrag at hx
  by_cases h5 : (if roh ≤ obergrenze then roh else obergrenze) < 5
  · simp only [h5, ↓reduceIte] at hx
    cases hx
  · simp only [h5, ↓reduceIte] at hx
    cases hx
    exact ⟨Rat.not_lt.mp h5, by split <;> simp_all⟩

/-- Beispiel: Alleinlebende, 45 m² (gefördert wie 50 m²), 1.000 Euro Einkommen: zumutbar null, also 325 Euro Wohnbeihilfe
    (förderrelevant 50 mal 6,50 Euro; die Mietzinsgrenze 11,66 Euro je m² wird eingehalten). -/
example : wohnbeihilfe ⟨2026, 1, 1⟩
    { personen := 1, kinderUndBehinderte := 0, flaeche := 45, wohnkosten := 400, betriebskosten := 100, zuschuesse := 0,
      einkommen := 1000 } = .leistung 325 := by
  decide +kernel

/-- Beispiel: 1.500 Euro Einkommen: die Stufen 1.027 bis 1.233 (30 %, 61,80 Euro), 1.233 bis 1.438 (40 %, 82 Euro) und 1.438 bis
    1.500 (50 %, 31 Euro) ergeben 174,80 Euro zumutbar. -/
example : zumutbarWohnBK 1500 0 = 1748 / 10 := by decide +kernel

/-- Beispiel: An der ersten Grenze der Verordnung ist noch nichts zumutbar. -/
example : zumutbarWohnBK 1027 0 = 0 := by decide +kernel

example : wohnbeihilfe ⟨2026, 1, 1⟩
    { personen := 1, kinderUndBehinderte := 0, flaeche := 45, wohnkosten := 400, betriebskosten := 100, zuschuesse := 0,
      einkommen := 1500 } = .leistung (1502 / 10) := by
  decide +kernel

/-- Beispiel: 2.000 Euro Einkommen: zumutbar 475,60 Euro, mehr als die 325 Euro förderrelevanten Kosten; der Betrag liegt unter 5 Euro,
    also nichts. -/
example : wohnbeihilfe ⟨2026, 1, 1⟩
    { personen := 1, kinderUndBehinderte := 0, flaeche := 50, wohnkosten := 400, betriebskosten := 100, zuschuesse := 0,
      einkommen := 2000 } = .unterFuenfEuro := by
  decide +kernel

/-- Beispiel: Mietzins von 600 Euro auf 45 m² sind mehr als 11,66 Euro je m². -/
example : wohnbeihilfe ⟨2026, 1, 1⟩
    { personen := 1, kinderUndBehinderte := 0, flaeche := 45, wohnkosten := 600, betriebskosten := 100, zuschuesse := 0,
      einkommen := 1000 } = .mietzinsZuHoch := by
  decide +kernel

/-- Beispiel: Vierpersonenhaushalt ohne Einkommen, 80 m²: die Höchstgrenze von 500 Euro greift. -/
example : wohnbeihilfe ⟨2026, 1, 1⟩
    { personen := 4, kinderUndBehinderte := 0, flaeche := 80, wohnkosten := 800, betriebskosten := 200, zuschuesse := 0,
      einkommen := 0 } = .leistung 500 := by
  decide +kernel

/-- Beispiel: Ein Kind (oder Mensch mit Behinderung) verschiebt die Stufen um 200 Euro: 1.500 Euro ergeben 88,60 Euro zumutbar. -/
example : zumutbarWohnBK 1500 1 = 886 / 10 := by decide +kernel

/-- Beispiel Betriebskostenunterstützung: 125 Euro förderrelevant, 38,46 % von 174,80 Euro zumutbar: 57,77192 Euro. -/
example : betriebskostenunterstuetzung ⟨2026, 1, 1⟩
    { personen := 1, kinderUndBehinderte := 0, flaeche := 50, wohnkosten := 400, betriebskosten := 100, zuschuesse := 0,
      einkommen := 1500 } = .leistung (5777192 / 100000) := by
  decide +kernel

/-- Beispiel: Die Grenze von fünf Euro: 4,99 Euro werden nicht geleistet, 5 Euro schon. -/
example : wbAusBetrag (499 / 100) 500 = .unterFuenfEuro := by decide +kernel
example : wbAusBetrag 5 500 = .leistung 5 := by decide +kernel

/-- Beispiel: 583 Euro auf 50 m² sind genau 11,66 Euro je m²; die Grenze ist nicht überschritten. -/
example : wohnbeihilfe ⟨2026, 1, 1⟩
    { personen := 1, kinderUndBehinderte := 0, flaeche := 50, wohnkosten := 583, betriebskosten := 100, zuschuesse := 0,
      einkommen := 1000 } = .leistung 325 := by
  decide +kernel

/-- Jahr 2027: nicht geregelt. -/
example : wohnbeihilfe ⟨2027, 1, 1⟩
    { personen := 1, kinderUndBehinderte := 0, flaeche := 45, wohnkosten := 400, betriebskosten := 100, zuschuesse := 0,
      einkommen := 1000 } = .nichtGeregelt := by
  decide +kernel

/-- Grenzfall vor dem Geltungsbeginn: ein Bewilligungszeitraum, der am letzten Tag von 2025 beginnt. -/
example : wohnbeihilfe ⟨2025, 12, 31⟩
    { personen := 1, kinderUndBehinderte := 0, flaeche := 45, wohnkosten := 400, betriebskosten := 100, zuschuesse := 0,
      einkommen := 1000 } = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.KtnWBHG.Beihilfe
