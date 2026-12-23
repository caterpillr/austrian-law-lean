import AustrianLawLean.FinStrG.Geltung

/-!
# Spruchsenate und ihre Besetzung (§§ 65 bis 68, 71a FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 65 `NOR40218776`, § 66 `NOR40273564`, § 67 `NOR40218777`, § 68 `NOR40273565`, § 71a `NOR40149212`.

* **§ 65 Abs 1:** Spruchsenate bestehen „als Organe des Amtes für Betrugsbekämpfung und des Zollamtes Österreich in Feldkirch, Graz, Innsbruck, Klagenfurt, Linz, Salzburg und Wien“.
* **§ 66 Abs 2:** „Die Spruchsenate bestehen aus drei Mitgliedern. Den Vorsitz im Spruchsenat führt ein Richter, die weiteren Mitglieder sind ein Finanzbeamter oder Finanzbediensteter als Behördenbeisitzer und ein Laienbeisitzer.“
* **§ 67 Abs 3:** „Die Bestellung gemäß Abs. 1 gilt jeweils für die Dauer von sechs Jahren.“ Ausscheidende Mitglieder „haben bis zur Wiederbesetzung der Stellen im Amt zu bleiben“.
* **§ 68 Abs 3:** Bei selbständig berufstätigen Beschuldigten entscheidet ein Senat mit einem Laienbeisitzer aus den Berufsvertretungen der Selbständigen, bei unselbständig berufstätigen einer aus jenen der Unselbständigen. „Die Zuordnung zu einer Berufsgruppe bleibt bei Pensionierung oder Arbeitslosigkeit bestehen.“ Gehört der Beschuldigte „beiden oder keiner“ Gruppe an, gehören mehrere Beschuldigte verschiedenen an oder geht es um ein Leitungsorgan, entscheidet der Senat der Selbständigen.
* **§ 68 Abs 4:** Während des Jahres kann die Verteilung nur geändert werden, wenn „Veränderungen im Stand der Senatsmitglieder eingetreten sind oder wenn dies wegen Überlastung eines Senates oder einzelner Mitglieder notwendig ist“.
* **§ 71a Abs 2:** „Die Senate für Finanzstrafrecht beim Bundesfinanzgericht bestehen aus vier Mitgliedern.“

Früher: § 68 `NOR40123239` (Pensionisten und Arbeitslose seit 2011); Abs 3a (Verteilung unter den Vorsitzenden) seit 2026.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 65 (VwGH 5), § 66 (VwGH 5, VfGH 1), § 68 (VwGH 6). Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 93/16/0060:** Das Gesetz sieht eine feste Geschäftsverteilung »nach dem für Gerichte (Art 87 Abs 3 B-VG) geltenden Muster« vor. Ein falsch besetzter Senat ist ein schwerer Mangel, den die Berufungsentscheidung »nicht geheilt« hat.
* **VwGH 89/16/0067:** »Beruf« ist jede erlaubte, auf Dauer angelegte Tätigkeit, die eine Lebensgrundlage schafft. Für Personen im Ruhestand ist jener Senat zuständig, der unmittelbar vor dem Ende der Berufsausübung zuständig gewesen wäre; seit 2011 steht das im Gesetz.

## Befunde

* **Ein einziger Selbständiger genügt** (`ein_selbstaendiger_zieht_alle`): Sind mehrere gemeinsam beschuldigt und ist auch nur einer nicht rein unselbständig tätig, sitzt für alle ein Vertreter der Selbständigen im Senat.
* **Der Behördenvertreter allein hat im Spruchsenat nie die Mehrheit** (`mitglieder_und_mehrheit`).

## Nicht modelliert

* Veröffentlichung der Geschäftsverteilung (§ 69 `NOR40273566`), Vergütung (§ 70 `NOR40218779`), Gelöbnis der Laienbeisitzer (§ 71 `NOR40273567`), Vorschlag und Bestellung (§ 67 Abs 1 und 2).
* Ob jemand selbständig, unselbständig oder leitend tätig ist: Eingaben. Die Zuteilung gilt in der heutigen Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 65 bis 68, 71a FinStrG (Besetzung und Zuteilung der Spruchsenate), VwGH 93/16/0060, 89/16/0067 | `ein_selbstaendiger_zieht_alle`, `mitglieder_und_mehrheit`, `finstrg_senat_beispiele`, `im_amt_beispiele`

namespace AustrianLawLean.FinStrG.Spruchsenate

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (plusJahre)
open Geltung (seit)

/-! ## Zusammensetzung (§§ 65 bis 67, 71, 71a) -/

/-- Rollen im Spruchsenat (§ 66 Abs 2) und im Senat des Bundesfinanzgerichts (§ 71a Abs 2). -/
structure Besetzung where
  /-- Richter; im Spruchsenat führt er den Vorsitz. -/
  richter : Nat
  /-- Finanzbeamte oder Finanzbedienstete als Behördenbeisitzer. -/
  behoerdenbeisitzer : Nat
  /-- Laienbeisitzer, beim Bundesfinanzgericht fachkundige Laienrichter. -/
  laien : Nat
  deriving DecidableEq, Repr

/-- § 66 Abs 2: Besetzung des Spruchsenates. -/
def spruchsenat : Besetzung := ⟨1, 1, 1⟩

/-- § 71a Abs 2 (seit 2014): Besetzung des Senates für Finanzstrafrecht: zwei Richter (einer führt den Vorsitz) und zwei fachkundige Laienrichter. -/
def bfgSenat : Besetzung := ⟨2, 0, 2⟩

/-- Zahl der Mitglieder. -/
def Besetzung.mitglieder (b : Besetzung) : Nat := b.richter + b.behoerdenbeisitzer + b.laien

/-- Ausgewiesen (gezählt aus §§ 66 Abs 2 und 71a Abs 2, kein eigener Rechtssatz): Im Spruchsenat haben Richter und Laie zusammen zwei von drei Stimmen, der Behördenbeisitzer eine; im Senat des Bundesfinanzgerichts gibt es keinen Behördenbeisitzer. -/
theorem mitglieder_und_mehrheit :
    spruchsenat.mitglieder = 3 ∧ bfgSenat.mitglieder = 4 ∧ 2 * spruchsenat.behoerdenbeisitzer < spruchsenat.mitglieder ∧ bfgSenat.behoerdenbeisitzer = 0 ∧ bfgSenat.richter = bfgSenat.laien := by
  decide

/-- § 67 Abs 3: Ist ein auf sechs Jahre bestelltes Mitglied am Tag `tag` noch im Amt? Auch nach Ablauf „bis zur Wiederbesetzung“ (`wiederbesetzt`: Tag, an dem die Stelle wieder besetzt ist). `bestellt` ist der erste Tag der Amtsdauer. -/
def imAmt (bestellt : Datum) (wiederbesetzt : Option Datum) (tag : Datum) : Bool :=
  !Datum.lt tag bestellt && (Datum.lt tag (plusJahre bestellt 6) || (match wiederbesetzt with
    | none => true
    | some w => Datum.lt tag w))

/-- Beispiele zur Amtsdauer: Bestellung ab 1. Jänner 2020, sechs Jahre bis 31. Dezember 2025; ein früher bestellter Nachfolger beendet sie nicht vorzeitig. -/
theorem im_amt_beispiele :
    imAmt ⟨2020, 1, 1⟩ (some ⟨2026, 1, 1⟩) ⟨2025, 12, 31⟩ = true ∧ imAmt ⟨2020, 1, 1⟩ (some ⟨2026, 1, 1⟩) ⟨2026, 1, 1⟩ = false ∧ imAmt ⟨2020, 1, 1⟩ none ⟨2026, 3, 2⟩ = true ∧
    imAmt ⟨2020, 1, 1⟩ (some ⟨2026, 4, 1⟩) ⟨2026, 3, 2⟩ = true ∧ imAmt ⟨2020, 1, 1⟩ none ⟨2019, 12, 31⟩ = false ∧ imAmt ⟨2020, 1, 1⟩ none ⟨2020, 1, 1⟩ = true ∧ imAmt ⟨2020, 1, 1⟩ (some ⟨2025, 12, 1⟩) ⟨2025, 12, 31⟩ = true := by
  decide +kernel

/-! ## Welcher Senat? (§ 68 Abs 2 und 3) -/

/-- Von wem der Laienbeisitzer des Senates entsendet ist (§ 68 Abs 2). -/
inductive Senatsart where
  /-- lit a: gesetzliche Berufsvertretung selbständiger Berufe. -/
  | selbstaendige
  /-- lit b: gesetzliche Berufsvertretung unselbständiger Berufe. -/
  | unselbstaendige
  deriving DecidableEq, Repr

/-- Der Beschuldigte, soweit § 68 Abs 3 danach fragt. -/
structure Beschuldigter where
  /-- Selbständig berufstätig. -/
  selbstaendig : Bool
  /-- Unselbständig berufstätig. -/
  unselbstaendig : Bool
  /-- Mitglied eines vertretungsbefugten Organs einer juristischen Person oder leitender Angestellter (§ 36 Abs 2 Z 1 und 3 ArbVG), verfolgt wegen eines im Rahmen dieser Funktion begangenen Finanzvergehens. -/
  leitungsfunktion : Bool
  deriving DecidableEq, Repr

/-- § 68 Abs 3: Senat für einen einzelnen Beschuldigten. Nur wer ausschließlich unselbständig berufstätig ist und nicht als Leitungsorgan verfolgt wird, kommt vor den Senat nach lit b. Bei Pension oder Arbeitslosigkeit zählt seit 2011 die bisherige Berufsgruppe. -/
def senatFuerEinen (b : Beschuldigter) : Senatsart := if b.unselbstaendig && !b.selbstaendig && !b.leitungsfunktion then .unselbstaendige else .selbstaendige

/-- § 68 Abs 3: Senat für ein Verfahren gegen alle Beschuldigten der Liste. Gehören sie verschiedenen Gruppen an, entscheidet ein Senat nach lit a. -/
def senat (bs : List Beschuldigter) : Senatsart := if !bs.isEmpty && bs.all (fun b => decide (senatFuerEinen b = .unselbstaendige)) then .unselbstaendige else .selbstaendige

/-- Ein Arbeitnehmer. -/
def musterArbeitnehmer : Beschuldigter := ⟨false, true, false⟩

/-- Beispiele zur Zuteilung: Arbeitnehmer, Selbständiger, beides, keines, Geschäftsführer, gemischtes Verfahren. -/
theorem finstrg_senat_beispiele :
    senat [musterArbeitnehmer] = .unselbstaendige ∧ senat [⟨true, false, false⟩] = .selbstaendige ∧ senat [⟨true, true, false⟩] = .selbstaendige ∧ senat [⟨false, false, false⟩] = .selbstaendige ∧
    senat [{ musterArbeitnehmer with leitungsfunktion := true }] = .selbstaendige ∧ senat [musterArbeitnehmer, ⟨true, false, false⟩] = .selbstaendige ∧ senat [musterArbeitnehmer, musterArbeitnehmer] = .unselbstaendige := by
  decide

/-- **Satz (§ 68 Abs 3):** Sobald auch nur ein Mitbeschuldigter nicht rein unselbständig tätig ist, sitzt für alle ein Vertreter der Selbständigen im Senat. -/
theorem ein_selbstaendiger_zieht_alle (bs : List Beschuldigter) (b : Beschuldigter) (hb : b ∈ bs) (h : senatFuerEinen b = .selbstaendige) : senat bs = .selbstaendige := by
  unfold senat
  split
  · rename_i hc
    simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hc
    have := hc.2 b hb
    rw [h] at this
    exact absurd this (by decide)
  · rfl

/-! ## Geschäftsverteilung während des Jahres (§ 68 Abs 4 und 5) -/

/-- § 68 Abs 4: Darf die Geschäftsverteilung während des Jahres geändert werden? Nur, soweit der ordentliche Geschäftsgang es erfordert, und nur bei geändertem Mitgliederstand oder wegen Überlastung. -/
def aenderungWaehrendDesJahres (erforderlich : Grundlagen.Wertung.Wertung) (standGeaendert : Bool) (ueberlastung : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  .und erforderlich (.oder (.ofBool standGeaendert) ueberlastung)

/-- Beispiele zur Änderung während des Jahres. -/
theorem finstrg_aenderung_beispiele :
    aenderungWaehrendDesJahres .ja true .nein = .ja ∧ aenderungWaehrendDesJahres .ja false .ja = .ja ∧ aenderungWaehrendDesJahres .ja false .nein = .nein ∧ aenderungWaehrendDesJahres .nein true .ja = .nein ∧ aenderungWaehrendDesJahres .ja false .offen = .offen := by
  decide

/-- § 68 Abs 3a (seit 2026): Sind auch die Aufgaben der Vorsitzenden allein (etwa Festnahme- und Durchsuchungsanordnungen) im Voraus zu verteilen? -/
def vorsitzendeImVorausVerteilt (tag : Datum) : Bool := seit .zuschlag2026 tag

/-- Grenztag der Verteilung unter den Vorsitzenden. -/
theorem vorsitzende_grenztag : vorsitzendeImVorausVerteilt ⟨2025, 12, 31⟩ = false ∧ vorsitzendeImVorausVerteilt ⟨2026, 1, 1⟩ = true := by
  decide +kernel

end AustrianLawLean.FinStrG.Spruchsenate
