import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum

/-!
# Kammerumlagen und Pensionssicherungsbeitrag (§§ 91 Abs 3, 117 Abs 13 ZTG 2019)

Fassung: RIS, Ziviltechnikergesetz 2019 (ZTG 2019, Gesetzesnummer 20010625, BGBl. I Nr. 29/2019, zuletzt geändert durch
BGBl. I Nr. 50/2025), geltende Fassung am 17. Dezember 2026, CC BY 4.0. Dokumentnummern: § 91 (`NOR40232118`), § 117 (`NOR40232120`). In Kraft seit 1. Juli 2019 (§ 115 Abs 1).

Zitate (wörtlich, Auszug):
* **§ 91 Abs 3 ZTG:** „Die Kosten, die der Bundeskammer der Ziviltechniker aus ihrer Geschäftsführung erwachsen, sind von den
  Länderkammern im Verhältnis der Anzahl ihrer ordentlichen Mitglieder durch Umlagen zu bedecken, wobei Mitglieder mit ruhender
  Befugnis nur zur Hälfte gezählt werden.“
* **§ 117 Abs 13 ZTG** (Auszug): „Bezugsberechtigte von Zuwendungen zur Altersversorgung aus direkten Leistungszusagen haben,
  soweit diese Zuwendungen die Höhe der jeweils geltenden monatlichen Höchstbeitragsgrundlage gemäß § 108 Abs. 1 und 3 des
  Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955 idF BGBl. Nr. 18/1956, überschreiten, für jene Anteile,
  welche den aus dem ASVG stammenden Teil übersteigen, einen Pensionssicherungsbeitrag an die jeweiligen Ziviltechnikerkammern
  zu leisten […]“ „Der Pensionssicherungsbeitrag beträgt 1. 5% für jenen Teil des Ruhe- und Versorgungsgenusses, der
  über 100% der monatlichen Höchstbeitragsgrundlage liegt, aber nicht mehr als 150% der monatlichen Höchstbeitragsgrundlage
  beträgt, 2. 10% für jenen Teil […] über 150% […] aber nicht mehr als 200% […], 3. 20% für jenen Teil […] über 200% […] aber
  nicht mehr als 300% […] und 4. 25% für jenen Teil […] der über 300% der monatlichen Höchstbeitragsgrundlage liegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das ZTG 2019 gilt seit 1. Juli 2019 (§ 115 Abs 1). § 91 Abs 3 und § 117 Abs 13 lauten in den RIS-Fassungen vom 1. Juli 2019, vom
27. Juli 2021 und in der geltenden gleich. Die datierten Funktionen (`…Am`) geben für Tage davor `none`; `anteilAm` auch, solange die neuen Kammerorgane nicht konstituiert sind (§ 117 Abs 9).

## Rechtsprechung

Abgefragt am 28. Dezember 2026 auf der RIS-Website: VwGH zu „ZTG 2019“, „ZTG 2019 § 12“ und „ZTG 1993“, VfGH und Justiz zu „ZTG 2019“: je
0 Treffer. VwGH zu „ZTKG“ (Vorgängergesetz, Disziplinarrecht): 39 Treffer; in den zehn neuesten Entscheidungstexten (2003 bis 2010)
kommt die Verjährung nicht vor. Die übrigen 29 sind nicht gelesen. Die Modelle folgen dem Wortlaut.

## Befunde

* **Kein Sprung (`beitrag_stetig`):** Der Beitrag ist stufenweise, jede Stufe nur auf ihren Teil: An den Grenzen springt er nicht.
* **Unter der Höchstbeitragsgrundlage nichts (`beitrag_null_bis_hbg`), höchstens ein Viertel (`beitrag_hoechstens_viertel`).**
* **Mehr Genuss, nie weniger Beitrag (`beitrag_monoton_zt`).**

**Annahmen (Lesarten):** (1) Der Beitrag wird ohne Rundung in Zweihundertstel-Cent gerechnet (das Gesetz nennt keine Rundung).
(2) Die Stufen sind Teilbeträge („für jenen Teil“), nicht Sätze auf den ganzen Genuss. (3) Die Höchstbeitragsgrundlage nach § 108
Abs 1 und 3 ASVG und der aus dem ASVG stammende Teil sind Eingaben; der ASVG-Teil zählt als der unterste Teil des
Genusses (Gegenlesart: er wird anteilig abgezogen). (4) § 91 Abs 3 rechnet Anteile aus Köpfen; die Kosten werden in Cent eingegeben, der Anteil
bleibt ein Bruch.

## Nicht modelliert

* § 91 Abs 1, 2, 4 bis 6 (Umlagen der Länderkammern, Eintreibung, Rückstandsausweis).
* § 117 Abs 13 zu Sonderzahlungen (ob für sie die Stufen getrennt oder gemeinsam mit dem laufenden Genuss gelten).
* § 117 Abs 13 Satz 1 im Übrigen (wer Bezugsberechtigter ist, Einbehalt durch die auszahlende Stelle).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 117 ZTG 2019 (Bundeskammerumlage, Pensionssicherungsbeitrag) | `beitrag_stetig`, `beitrag_monoton_zt`, `beitrag_hoechstens_viertel`

namespace AustrianLawLean.ZTG.Kammer

open Grundlagen

/-- § 115 Abs 1: Das ZTG 2019 gilt ab dem 1. Juli 2019. -/
def giltAm (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2019, 7, 1⟩

/-! ## Bundeskammerumlage (§ 91 Abs 3) -/

/-- § 91 Abs 3: Gewicht in halben Mitgliedern: ausübende zählen zwei, ruhende eines. -/
def gewicht (ausuebend ruhend : Nat) : Nat := 2 * ausuebend + ruhend

/-- Ausgewiesen (entfaltet die Definition): Ein ruhendes Mitglied zählt halb so viel wie ein ausübendes. -/
theorem gewicht_ruhend_halb : gewicht 1 0 = 2 * gewicht 0 1 := by decide

/-- Anteil einer Länderkammer als Zähler und Nenner: Kosten mal eigenes Gewicht, geteilt durch die Summe. -/
def anteil (kostenCent eigenes summe : Nat) : Rat := (kostenCent * eigenes : Nat) / (summe : Rat)

/-- Beispiel: 100 000 € bei Gewichten 150 und 50 (Summe 200) ergeben 75 000 €. -/
theorem anteil_beispiel_zt : anteil 10000000 (gewicht 70 10) (gewicht 70 10 + gewicht 20 10) = 7500000 := by decide +kernel

/-- `anteil` für eine am `stichtag` vorgeschriebene Umlage. Bis zur Konstituierung der neuen Organe (`konstituiert = false`) handeln
    die Kammern nach dem ZTKG (§ 117 Abs 9): `none`, ebenso bei unmöglichen Gewichten. Den Tag der Konstituierung nennt das Gesetz nicht. -/
def anteilAm (stichtag : Datum) (konstituiert : Bool) (kostenCent eigenes summe : Nat) : Option Rat :=
  if giltAm stichtag && konstituiert && decide (0 < summe ∧ eigenes ≤ summe) then some (anteil kostenCent eigenes summe) else none

example : anteilAm ⟨2019, 6, 30⟩ true 100 1 2 = none ∧ anteilAm ⟨2019, 7, 1⟩ false 100 1 2 = none ∧
    anteilAm ⟨2019, 7, 1⟩ true 100 1 2 = some 50 ∧ anteilAm ⟨2019, 7, 1⟩ true 100 3 2 = none ∧
    anteilAm ⟨2019, 7, 1⟩ true 100 0 0 = none := by decide +kernel

/-! ## Pensionssicherungsbeitrag (§ 117 Abs 13) -/

/-- Der Teil von `genuss` über `unten` bis höchstens `oben` (alles in Hundertstel der Höchstbeitragsgrundlage mal Cent, siehe
    `beitrag`). -/
def teil (genuss unten oben : Nat) : Nat := min genuss oben - unten

/-- Der Beitrag nach § 117 Abs 13. `genussCent`, `hbgCent` und `asvgCent` sind der monatliche Genuss, die
    Höchstbeitragsgrundlage und der aus dem ASVG stammende Teil. Nur Anteile über diesem Teil zählen (Annahme 3). Die Stufen
    liegen bei 100, 150, 200 und 300 Prozent; 5, 10, 20 und 25 Prozent auf den jeweiligen Teil. Gerechnet wird mit dem doppelten
    Betrag, damit 150 Prozent ganzzahlig sind; das Ergebnis ist in Zweihundertstel-Cent. -/
def beitragStufen (genussCent hbgCent asvgCent : Nat) : Nat :=
  5 * teil (2 * genussCent) (max (2 * hbgCent) (2 * asvgCent)) (3 * hbgCent)
  + 10 * teil (2 * genussCent) (max (3 * hbgCent) (2 * asvgCent)) (4 * hbgCent)
  + 20 * teil (2 * genussCent) (max (4 * hbgCent) (2 * asvgCent)) (6 * hbgCent)
  + 25 * (2 * genussCent - max (6 * hbgCent) (2 * asvgCent))

/-- § 117 Abs 13: Den Beitrag leisten nur Bezugsberechtigte aus direkten Leistungszusagen. -/
def beitrag (direkteZusage : Bool) (genussCent hbgCent asvgCent : Nat) : Nat :=
  if direkteZusage then beitragStufen genussCent hbgCent asvgCent else 0

/-- Beitrag in Cent (abgerundet, nur zum Anzeigen). -/
def beitragCent (direkteZusage : Bool) (genussCent hbgCent asvgCent : Nat) : Nat :=
  beitrag direkteZusage genussCent hbgCent asvgCent / 200

/-- Ohne direkte Leistungszusage kein Beitrag. -/
theorem beitrag_ohne_direktzusage (g h a : Nat) : beitrag false g h a = 0 := rfl

example : beitrag false 900000 600000 0 = 0 := beitrag_ohne_direktzusage _ _ _

/-- Bis zur Höchstbeitragsgrundlage kein Beitrag. -/
theorem beitrag_null_bis_hbg (d : Bool) (g h a : Nat) (hle : g ≤ h) : beitrag d g h a = 0 := by
  unfold beitrag beitragStufen teil; split <;> omega

example : beitrag true 500000 600000 0 = 0 := beitrag_null_bis_hbg _ _ _ _ (by decide)

/-- Liegt der ganze Genuss im aus dem ASVG stammenden Teil, gibt es keinen Beitrag. -/
theorem beitrag_null_bis_asvg (d : Bool) (g h a : Nat) (hle : g ≤ a) : beitrag d g h a = 0 := by
  unfold beitrag beitragStufen teil; split <;> omega

example : beitrag true 900000 600000 900000 = 0 := beitrag_null_bis_asvg _ _ _ _ (by decide)

/-- Mehr Genuss ergibt nie weniger Beitrag. -/
theorem beitrag_monoton_zt (d : Bool) (g g' h a : Nat) (hle : g ≤ g') : beitrag d g h a ≤ beitrag d g' h a := by
  unfold beitrag beitragStufen teil; split <;> omega

example : beitrag true 800000 600000 0 ≤ beitrag true 900000 600000 0 := beitrag_monoton_zt _ _ _ _ _ (by decide)

/-- Höchstens ein Viertel des Genusses (in Zweihundertstel-Cent: 50 mal Cent). -/
theorem beitrag_hoechstens_viertel (d : Bool) (g h a : Nat) : beitrag d g h a ≤ 50 * g := by
  unfold beitrag beitragStufen teil; split <;> omega

example : beitrag true 3000000 600000 0 ≤ 50 * 3000000 := beitrag_hoechstens_viertel _ _ _ _

/-- Ein Cent mehr Genuss erhöht den Beitrag um höchstens 25 Prozent eines Cents: kein Sprung an den Grenzen. -/
theorem beitrag_stetig (d : Bool) (g h a : Nat) : beitrag d (g + 1) h a ≤ beitrag d g h a + 50 := by
  unfold beitrag beitragStufen teil; split <;> omega

example : beitrag true 900001 600000 0 ≤ beitrag true 900000 600000 0 + 50 := beitrag_stetig _ _ _ _

/-- Beispiel mit 6 000 € Grundlage und ohne ASVG-Teil: 9 000 € Genuss liegen am Ende der ersten Stufe (5 % von 3 000 € =
    150 €), 12 000 € am Ende der zweiten (150 € + 300 €), 18 000 € am Ende der dritten (+ 1 200 €), 20 000 € darüber
    (+ 25 % von 2 000 €). Stammen 7 500 € aus dem ASVG, zählt bei 9 000 € nur der Teil darüber (75 €). -/
theorem beitrag_stufen_zt :
    beitragCent true 900000 600000 0 = 15000 ∧ beitragCent true 1200000 600000 0 = 45000 ∧
    beitragCent true 1800000 600000 0 = 165000 ∧ beitragCent true 2000000 600000 0 = 215000 ∧
    beitragCent true 900000 600000 750000 = 7500 := by decide +kernel

/-- `beitragCent` für eine am `auszahlung` geleistete Zuwendung. -/
def beitragCentAm (auszahlung : Datum) (direkteZusage : Bool) (genussCent hbgCent asvgCent : Nat) : Option Nat :=
  if giltAm auszahlung then some (beitragCent direkteZusage genussCent hbgCent asvgCent) else none

example : beitragCentAm ⟨2019, 6, 30⟩ true 900000 600000 0 = none ∧
    beitragCentAm ⟨2019, 7, 1⟩ true 900000 600000 0 = some 15000 := by decide +kernel

end AustrianLawLean.ZTG.Kammer
