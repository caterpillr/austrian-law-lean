import AustrianLawLean.GGG.TarifBetraege

/-!
# Tarifpost 11: Beglaubigungen (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`).

Zitate:
* **TP 11 lit a Z 1 GGG:** „über 72 670 Euro für jede weitere angefangene 72 670 Euro je 29 Euro … mehr“.
* **TP 11 Anm 7a GGG:** „Für die Beglaubigung einer Unterschrift ist zusätzlich zu der Gebühr nach Tarifpost 11 lit. a eine
  wertunabhängige weitere Gebühr von 19 Euro … zu entrichten. Die Zusatzgebühr fällt auch dann bloß einmal an, wenn gleichzeitig die
  Unterschriften mehrerer Personen auf einer Urkunde beglaubigt werden.“

## Befunde

**Befund:** Lassen drei Personen auf einer Urkunde beglaubigen, zahlt jede die Gebühr nach dem Gesamtwert, die Zusatzgebühr
aber fällt nur einmal an (`ggg32_tp11_mehrere_unterschriften_zusatz_einmal`).

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP11` beim VwGH 1 Treffer (88/16/0117, 23. Februar 1989, zur formalen Anknüpfung der Gebührenpflicht);
er trägt keine Regel der Tarifpost 11.

## Nicht modelliert

* @nicht-modelliert art1p32/t1/satz29: Beglaubigungen erst nach Zahlung oder Einzugsermächtigung (Ablauf)
* lit c (Notariatstarif für Urkunden, Proteste, Ausfertigungen); Anm 1, 2 und 4 (welcher Wert zählt): Der Aufrufer gibt den Wert an.
* Anm 10 (Beglaubigung erst nach Zahlung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifpost 11 | `ggg32_tp11_mehrere_unterschriften_zusatz_einmal`

namespace AustrianLawLean.GGG.TarifBeglaubigung

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- lit a Z 1: die Stufen bis 72 670 Euro. -/
def stufen : List (Nat × Betrag) :=
  [(36000, ⟨353, 434, 459⟩), (73000, ⟨700, 860, 910⟩), (363000, ⟨1500, 1800, 1900⟩), (727000, ⟨2900, 3600, 3800⟩),
   (3634000, ⟨4500, 5500, 5800⟩), (7267000, ⟨6100, 7500, 7900⟩)]

/-- Gebühr je Unterschrift nach dem Wert; `wert = none`: nicht bestimmbar (lit a Z 2, Anm 7). Über 72 670 Euro kommen je weitere
    angefangene 72 670 Euro der Betrag der Stufe „3 630 bis 7 270“ hinzu.
    @key 10002667/art1p32/lita/satz1, art1p32/t1/satz30 -/
def jeUnterschrift (wert : Option Nat) (tag : Datum) : Option Nat :=
  match wert with
  | none => (⟨1500, 1800, 1900⟩ : Betrag).am tag
  | some w =>
    if w ≤ 7267000 then (staffel stufen ⟨0, 0, 0⟩ w).am tag
    else match (⟨6100, 7500, 7900⟩ : Betrag).am tag, (⟨2900, 3600, 3800⟩ : Betrag).am tag with
      | some g, some z => some (g + (w - 7267000 + 7266999) / 7267000 * z)
      | _, _ => none

/-- Die Beglaubigung von Unterschriften auf einer Urkunde: je Unterschrift vom Gesamtwert (Anm 3), bei Kollektivzeichnung nur
    einfach (Anm 6), dazu einmal die Zusatzgebühr (Anm 7a).
    @key 10002667/art1p32/t1/satz19, art1p32/t1/satz20, art1p32/t1/satz21, art1p32/t1/satz22, art1p32/t1/satz23, art1p32/t1/satz24, art1p32/t1/satz25, art1p32/t1/satz26 -/
def unterschriften (anzahl : Nat) (kollektivzeichnung : Bool) (wert : Option Nat) (tag : Datum) : Option Nat :=
  match jeUnterschrift wert tag, (⟨1900, 2300, 2400⟩ : Betrag).am tag with
  | some g, some z => some (if anzahl = 0 then 0 else (if kollektivzeichnung then g else anzahl * g) + z)
  | _, _ => none

/-- lit b: Beglaubigung von Abschriften je angefangene Seite (Anm 8), bei Ziffernausweisen doppelt (Anm 9).
    @key 10002667/art1p32/litb/satz1
    @key 10002667/art1p32/t1/satz27, art1p32/t1/satz28 -/
def abschriften (seiten : Nat) (ziffernausweis : Bool) (tag : Datum) : Option Nat :=
  ((⟨236, 290, 307⟩ : Betrag).am tag).map (fun b => seiten * b * (if ziffernausweis then 2 else 1))

theorem ggg32_tp11_mehrere_unterschriften_zusatz_einmal :
    unterschriften 3 false (some 100000) ⟨2026, 12, 24⟩ = some (3 * 1900 + 2400) := by decide

example : jeUnterschrift (some 36000) ⟨2023, 8, 1⟩ = some 353 := by decide
example : jeUnterschrift (some 36000) ⟨2025, 4, 1⟩ = some 434 := by decide
example : jeUnterschrift (some 36000) ⟨2026, 12, 24⟩ = some 459 := by decide
example : jeUnterschrift (some 36001) ⟨2026, 12, 24⟩ = some 910 := by decide
example : jeUnterschrift (some 73000) ⟨2023, 8, 1⟩ = some 700 := by decide
example : jeUnterschrift (some 73000) ⟨2025, 4, 1⟩ = some 860 := by decide
example : jeUnterschrift (some 73000) ⟨2026, 12, 24⟩ = some 910 := by decide
example : jeUnterschrift (some 73001) ⟨2026, 12, 24⟩ = some 1900 := by decide
example : jeUnterschrift (some 363000) ⟨2023, 8, 1⟩ = some 1500 := by decide
example : jeUnterschrift (some 363000) ⟨2025, 4, 1⟩ = some 1800 := by decide
example : jeUnterschrift (some 363000) ⟨2026, 12, 24⟩ = some 1900 := by decide
example : jeUnterschrift (some 363001) ⟨2026, 12, 24⟩ = some 3800 := by decide
example : jeUnterschrift (some 727000) ⟨2023, 8, 1⟩ = some 2900 := by decide
example : jeUnterschrift (some 727000) ⟨2025, 4, 1⟩ = some 3600 := by decide
example : jeUnterschrift (some 727000) ⟨2026, 12, 24⟩ = some 3800 := by decide
example : jeUnterschrift (some 727001) ⟨2026, 12, 24⟩ = some 5800 := by decide
example : jeUnterschrift (some 3634000) ⟨2023, 8, 1⟩ = some 4500 := by decide
example : jeUnterschrift (some 3634000) ⟨2025, 4, 1⟩ = some 5500 := by decide
example : jeUnterschrift (some 3634000) ⟨2026, 12, 24⟩ = some 5800 := by decide
example : jeUnterschrift (some 3634001) ⟨2026, 12, 24⟩ = some 7900 := by decide
example : jeUnterschrift (some 7267000) ⟨2023, 8, 1⟩ = some 6100 := by decide
example : jeUnterschrift (some 7267000) ⟨2025, 4, 1⟩ = some 7500 := by decide
example : jeUnterschrift (some 7267000) ⟨2026, 12, 24⟩ = some 7900 := by decide
example : jeUnterschrift (some 7267001) ⟨2026, 12, 24⟩ = some 11700 := by decide
example : jeUnterschrift (some 14534000) ⟨2026, 12, 24⟩ = some 11700 := by decide
example : jeUnterschrift (some 14534001) ⟨2026, 12, 24⟩ = some 15500 := by decide
example : jeUnterschrift (some 7267001) ⟨2024, 1, 1⟩ = some 9000 := by decide
example : jeUnterschrift (some 7267001) ⟨2025, 4, 1⟩ = some 11100 := by decide
example : jeUnterschrift none ⟨2023, 8, 1⟩ = some 1500 := by decide
example : jeUnterschrift none ⟨2025, 4, 1⟩ = some 1800 := by decide
example : jeUnterschrift none ⟨2026, 12, 24⟩ = some 1900 := by decide
example : jeUnterschrift (some 0) ⟨2023, 7, 31⟩ = none := by decide
example : jeUnterschrift (some 8000000) ⟨2023, 7, 31⟩ = none := by decide
example : unterschriften 1 false (some 100000) ⟨2026, 12, 24⟩ = some 4300 := by decide
example : unterschriften 2 true (some 100000) ⟨2026, 12, 24⟩ = some 4300 := by decide
example : unterschriften 0 false (some 100000) ⟨2026, 12, 24⟩ = some 0 := by decide
example : unterschriften 1 false none ⟨2026, 12, 24⟩ = some 4300 := by decide
example : unterschriften 1 false (some 100000) ⟨2024, 1, 1⟩ = some 3400 := by decide
example : unterschriften 1 false (some 100000) ⟨2025, 4, 1⟩ = some 4100 := by decide
example : abschriften 2 false ⟨2026, 12, 24⟩ = some 614 := by decide
example : abschriften 2 true ⟨2026, 12, 24⟩ = some 1228 := by decide
example : abschriften 1 false ⟨2024, 1, 1⟩ = some 236 := by decide
example : abschriften 1 false ⟨2025, 4, 1⟩ = some 290 := by decide
example : abschriften 1 false ⟨2023, 7, 31⟩ = none := by decide

end AustrianLawLean.GGG.TarifBeglaubigung
