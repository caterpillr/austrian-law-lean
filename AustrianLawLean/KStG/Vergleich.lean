import AustrianLawLean.KStG.Koerperschaftsteuer
import AustrianLawLean.EStG.Kapitalertraege
import AustrianLawLean.EStG.Tarif

/-!
# GmbH oder Einzelunternehmen: was bleibt vom Gewinn?

Ein Vergleich zweier Steuerbelastungen als **Modell**, nicht als Steuerberatung. Verglichen wird, was
von einem Gewinn `G` bleibt:

* **Einzelunternehmen:** Einkommensteuer nach dem Tarif des § 33 Abs 1 EStG 1988 (`EStG.Tarif`), hier
  für 2026.
* **GmbH, Gewinn voll ausgeschüttet:** Körperschaftsteuer nach § 22 Abs 1 KStG (23 %), mindestens die
  Mindeststeuer nach § 24 Abs 4 KStG, dann Kapitalertragsteuer von 27,5 % auf die Ausschüttung
  (§ 27a Abs 1 Z 2, § 93 EStG), durch den Abzug abgegolten (§ 97 Abs 1).
* **GmbH, Gewinn im Unternehmen belassen:** nur die Körperschaftsteuer.

Die zitierten Bestimmungen stehen in `KStG.Koerperschaftsteuer` und `EStG.Kapitalertraege` (RIS,
Fassung vom 4. Dezember 2026, CC BY 4.0) und in `EStG.Tarif` (§ 33 Abs 1 EStG, `NOR40279893`).

## Befunde

* **Die GmbH mit voller Ausschüttung belastet höchstens mit 44,175 %, solange die
  Körperschaftsteuer über der Mindeststeuer liegt (`gesamtbelastung_hoechstens`):** 23 %
  Körperschaftsteuer, vom Rest 27,5 %, das sind 0,23 + 0,77 · 0,275 = 0,44175. Bei kleinen Gewinnen
  schlägt die Mindeststeuer von 500 Euro durch: Bei 1 000 Euro Gewinn sind es 63,75 %, und bei
  Gewinnen unter 500 Euro klemmt der Rest der GmbH im Modell auf null (Nat-Subtraktion). Bei
  100 000 Euro Gewinn bleiben 55 825 Euro (`beispiel_100000_gmbh`).
* **Beim Einzelunternehmen bleiben bei 100 000 Euro 66 182 Euro übrig (`beispiel_100000_einzel`)**,
  beim Tarif 2026 und ohne Sozialversicherung, Gewinnfreibetrag und Absetzbeträge: Der Einzelunternehmer
  ist bei 100 000 Euro Gewinn besser dran, wenn die GmbH alles ausschüttet.
* **Zwischen 279 000 und 280 000 Euro Gewinn kippt es (`grenze_unter`, `grenze_ueber`):** Bei
  279 000 Euro bleibt dem Einzelunternehmer noch etwas mehr als der GmbH mit voller Ausschüttung, bei
  280 000 Euro der GmbH mehr (bewiesen sind diese beiden Punkte, nicht die Lage der Grenze für alle
  Beträge). Der Grund: Die Einkommensteuer macht dort im Durchschnitt mehr als 44,175 % aus; der
  Grenzsteuersatz von 50 % gilt 2026 schon ab 104 859 Euro, wirkt aber nur auf den Teil darüber.
  Wird der Gewinn nicht ausgeschüttet, bleibt der GmbH mehr (`thesaurierung_besser`).
* **Bei kleinen Gewinnen ist das Einzelunternehmen nie schlechter (`kleiner_gewinn_einzel`):** Bis
  zum ersten Grenzbetrag des Tarifs (13 539 Euro) ist die Einkommensteuer null, die GmbH zahlt immer
  mindestens die Mindeststeuer.

**Wichtige Vereinfachungen (das Modell ist kein Rat):** (1) Der Gewinn ist bei beiden gleich und
nach Abzug aller Betriebsausgaben; ein Geschäftsführerbezug der Gesellschafterin ist nicht
abgezogen (er würde die Steuer der GmbH senken, aber Lohnsteuer, Kommunalsteuer und Dienstgeberbeitrag
bringen). (2) Keine Sozialversicherung (die Pflichtbeiträge des Einzelunternehmers nach GSVG, die der
Gesellschafter-Geschäftsführer nach GSVG oder ASVG), kein Gewinnfreibetrag (§ 10 EStG), keine
Absetzbeträge, keine Sonderausgaben. (3) Das Einkommensteuer-Einkommen ist der ganze Gewinn.
(4) Gründungs- und Umgründungskosten, Buchhaltungs- und Prüfaufwand der GmbH, Haftung. (5) Die
Mindeststeuer ist als jährlicher Betrag ohne Anrechnung (hier gilt nur die Zahllast des einen Jahres).
(6) Beide Seiten für das Kalenderjahr 2026.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KStG.Vergleich

open Koerperschaftsteuer

/-- Die Zahllast der GmbH in einem vollen Jahr nach § 22 Abs 1 und § 24 Abs 4 KStG: das Größere
    aus der Körperschaftsteuer (`s` Prozent des Gewinns) und der Mindeststeuer für vier Vierteljahre.
    (Die Anrechnung eines Vortrags nach Abs 4 Z 4 bleibt außer Betracht.) -/
def zahllast (s : Nat) (gewinn : Nat) : Nat :=
  max (steuer s gewinn) (mindeststeuer 4)

/-- Was die GmbH nach der Körperschaftsteuer behält (Gewinn nicht ausgeschüttet), in Cent. -/
def gmbhBehalten (s : Nat) (gewinn : Nat) : Nat := gewinn - zahllast s gewinn

/-- Was der Gesellschafterin nach Körperschaftsteuer und Kapitalertragsteuer bleibt, wenn der ganze
    Rest ausgeschüttet wird, in Cent (§ 27a Abs 1 Z 2 EStG: 27,5 %). -/
def gmbhAusgeschuettet (s : Nat) (gewinn : Nat) : Nat :=
  EStG.Kapitalertraege.nettoDividende (gmbhBehalten s gewinn)

/-- Was dem Einzelunternehmer nach Einkommensteuer bleibt, in Hundertstel Cent (die Tarifsteuer ist
    in Hundertstel Cent genau, ohne Rundung, siehe `EStG.Tarif.nettoGenau`). -/
def einzelNettoGenau (t : EStG.Tarif.Tarif) (gewinn : Nat) : Int :=
  EStG.Tarif.nettoGenau t gewinn

/-- Die GmbH-Seite in Hundertstel Cent, vergleichbar mit `einzelNettoGenau`. -/
def gmbhNettoGenau (s : Nat) (gewinn : Nat) : Int := 100 * (gmbhAusgeschuettet s gewinn : Int)

/-! ## Sätze -/

/-- Ausschütten kostet immer etwas: Was nach der Ausschüttung bleibt, ist höchstens das, was in der
    GmbH bleibt. -/
theorem thesaurierung_besser (s gewinn : Nat) :
    gmbhAusgeschuettet s gewinn ≤ gmbhBehalten s gewinn := by
  unfold gmbhAusgeschuettet EStG.Kapitalertraege.nettoDividende
  omega

/-- Die Gesamtbelastung der GmbH mit voller Ausschüttung ist höchstens 44,175 % des Gewinns, sobald die
    Körperschaftsteuer über der Mindeststeuer liegt (bei 23 %). Die Hundertstel Prozent sind
    44 175 von 100 000. -/
theorem gesamtbelastung_hoechstens (gewinn : Nat) (h : mindeststeuer 4 ≤ steuer 23 gewinn) :
    100000 * (gewinn - gmbhAusgeschuettet 23 gewinn) ≤ 44175 * gewinn := by
  unfold gmbhAusgeschuettet gmbhBehalten zahllast EStG.Kapitalertraege.nettoDividende
  have hm : max (steuer 23 gewinn) (mindeststeuer 4) = steuer 23 gewinn := by omega
  rw [hm]
  unfold steuer
  simp only [Int.toNat_natCast]
  omega

/-- Grenzfall zu `gesamtbelastung_hoechstens`: Bei 1 000 Euro Gewinn greift die Mindeststeuer von
    500 Euro; nach Kapitalertragsteuer bleiben 362,50 Euro, die Belastung ist 63,75 %. Bei 400 Euro
    Gewinn bleibt der GmbH null. -/
example : gmbhAusgeschuettet 23 100000 = 36250 ∧ gmbhBehalten 23 40000 = 0 := by decide

/-- Bei kleinen Gewinnen bis zum ersten Grenzbetrag (13 539 Euro für 2026) bleibt dem
    Einzelunternehmer mindestens so viel wie der GmbH mit voller Ausschüttung: Die Einkommensteuer ist
    null, die GmbH zahlt Körperschaftsteuer oder mindestens die Mindeststeuer. -/
theorem kleiner_gewinn_einzel (t : EStG.Tarif.Tarif) {gewinn : Nat} (h : gewinn ≤ 100 * t.g1) (s : Nat) :
    gmbhNettoGenau s gewinn ≤ einzelNettoGenau t gewinn := by
  have h0 := EStG.Tarif.steuerfrei t h
  unfold gmbhNettoGenau einzelNettoGenau EStG.Tarif.nettoGenau
  rw [h0]
  have := thesaurierung_besser s gewinn
  unfold gmbhBehalten at this
  omega

/-! ## Beispiele und die Grenze -/

/-- Bei 100 000 Euro Gewinn bleiben der Gesellschafterin 55 825 Euro, wenn alles ausgeschüttet wird. -/
theorem beispiel_100000_gmbh : gmbhAusgeschuettet 23 10000000 = 5582500 := by decide

/-- Bei 100 000 Euro Gewinn bleiben dem Einzelunternehmer (Tarif 2026) 66 182 Euro: 33 818 Euro
    Einkommensteuer. -/
theorem beispiel_100000_einzel :
    einzelNettoGenau EStG.Tarif.tarif2026 10000000 = 100 * 6618200 := by decide

/-- Bei 100 000 Euro ist das Einzelunternehmen besser. -/
example : gmbhNettoGenau 23 10000000 < einzelNettoGenau EStG.Tarif.tarif2026 10000000 := by decide

/-- Bei 279 000 Euro Gewinn ist das Einzelunternehmen (Tarif 2026) noch etwas besser … -/
theorem grenze_unter :
    gmbhNettoGenau 23 27900000 < einzelNettoGenau EStG.Tarif.tarif2026 27900000 := by decide

/-- … bei 280 000 Euro die GmbH mit voller Ausschüttung. -/
theorem grenze_ueber :
    einzelNettoGenau EStG.Tarif.tarif2026 28000000 < gmbhNettoGenau 23 28000000 := by decide

/-- Nicht ausgeschüttet bleibt der GmbH bei 100 000 Euro mehr (77 000 Euro) als dem
    Einzelunternehmer. -/
example : 100 * (gmbhBehalten 23 10000000 : Int) > einzelNettoGenau EStG.Tarif.tarif2026 10000000 := by
  decide

/-- Kleiner Gewinn, 10 000 Euro: Dem Einzelunternehmer bleibt alles (unter dem ersten Grenzbetrag),
    der Gesellschafterin der GmbH bei voller Ausschüttung 5 582,50 Euro (2 300 Euro Körperschaftsteuer,
    2 117,50 Euro Kapitalertragsteuer). -/
example : einzelNettoGenau EStG.Tarif.tarif2026 1000000 = 100 * 1000000 ∧
    gmbhAusgeschuettet 23 1000000 = 558250 := by decide

/-- Bei 1 000 Euro Gewinn greift die Mindeststeuer: Sie ist 500 Euro, die Körperschaftsteuer von
    23 % wären 230 Euro. -/
example : zahllast 23 100000 = 50000 := by decide

end AustrianLawLean.KStG.Vergleich
