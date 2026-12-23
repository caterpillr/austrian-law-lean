import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer: Teilung eines Grundstückes unter Miteigentümern (GrEStG § 3 Abs 2)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 3 (`NOR40269927`).
Der Wortlaut des Abs 2 ist in den Fassungen ab 1. Jänner 2002 (`NOR40019037`, `NOR40254509`) gleich; frühere sind nicht gelesen.

Zitate:
* **§ 3 Abs 2 GrEStG:** „Wird ein Grundstück, das mehreren Miteigentümern gehört, von diesen der Fläche nach geteilt, so wird die Steuer nicht
  erhoben, soweit der Wert des Teilgrundstückes, das der einzelne Erwerber erhält, dem Bruchteil entspricht, mit dem er am gesamten zu
  verteilenden Grundstück beteiligt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: die VwGH-Rechtssätze zu „GrEStG 1987 §3 Abs2“ (15 Treffer) und die zu § 3.
* VwGH 91/16/0119 (ECLI:AT:VWGH:1992:1991160119.X01): Es braucht eine flächenmäßige Teilung; mehrere Parzellen einer wirtschaftlichen Einheit
  sind zulässig (X02); bei mehreren Einheiten liegt ein Tausch vor.
* VwGH 96/16/0133 und 2001/16/0402: Abs 2 nur bei der Teilung einer wirtschaftlichen Einheit; mehrere Einheiten: Tausch.
* VwGH 19. 9. 2001, 2001/16/0402 (ECLI:AT:VWGH:2001:2001160402.X00, Erkenntnis im Volltext gelesen): Werden mehrere wirtschaftliche Einheiten so
  geteilt, dass jeder Alleineigentümer einer wird, werden Miteigentumsanteile ausgetauscht. Gegenleistung ist die Tauschleistung des anderen (§ 5
  Abs 1 Z 2), also sein hingegebener Anteil, nicht der ganze Wert der erhaltenen Einheit.
* VfGH 10. 3. 1993, B 371/92 (ECLI:AT:VFGH:1993:B371.1992): Die Befreiung darf bei der Aufteilung einer rechtlichen Einheit nicht versagt werden,
  auch wenn damit eine wirtschaftliche Einheit zerteilt wird oder die Teilung eine bestehende wirtschaftliche Trennung nachvollzieht.

## Spannungen

### Welche Einheit
**Art:** Rechtsprechung gegen Rechtsprechung
**Wortlaut:** „ein Grundstück, das mehreren Miteigentümern gehört“.
**Rechtsprechung:** Der VwGH verlangt eine wirtschaftliche Einheit, der VfGH (B 371/92) lässt die Teilung einer sachenrechtlichen Einheit genügen.
**Modell:** Bejaht wird die Einheit, wenn eine sachenrechtliche oder eine wirtschaftliche Einheit geteilt wird.

## Befunde

* **Nur bis zur Quote (`realteilung_soweit_quote`):** Was über den Bruchteil hinausgeht (Wertausgleich), wird besteuert.
* **Bei Tausch und ohne Flächenteilung keine Zahl (`tausch_ohne_zahl`):** Dort gilt Abs 2 nicht, aber der Erwerber hatte schon seinen Bruchteil;
  die Bemessung nach §§ 4 und 5 ist nicht gerechnet.

**Annahmen:** Beträge in Cent, die Quote als Bruch, der Quotenwert wird abgerundet.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026: siehe Paketbericht `reviews/2026-12-23-grestg-paket-2.md`.

## Nicht modelliert

* Die Steuer auf den übersteigenden Teil und seine Bemessung (§§ 4, 5, 7); die Bemessung beim Tausch (§ 4 Abs 5, § 9 Z 4) und bei einer Teilung, die
  nicht der Fläche nach erfolgt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 2 GrEStG (Realteilung), VfGH B 371/92, VwGH 2001/16/0402 | `realteilung_soweit_quote`, `tausch_ohne_zahl`

namespace AustrianLawLean.GrEStG.Realteilung

open AustrianLawLean.Grundlagen.Wertung

/-- Eine Teilung der Fläche nach. -/
structure Teilung where
  /-- Gesamtwert des zu verteilenden Grundstückes (Cent). -/
  gesamtwert : Nat
  /-- Bruchteil des Erwerbers. -/
  zaehler : Nat
  nenner : Nat
  /-- Wert des Teilgrundstückes, das der Erwerber erhält (Cent). -/
  teilwert : Nat
  /-- Wird der Fläche nach geteilt? -/
  flaechenmaessig : Bool
  /-- Wird eine sachenrechtliche oder wirtschaftliche Einheit geteilt (sonst Tausch)? -/
  einheit : Wertung
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Der Wert, der dem Bruchteil entspricht. -/
def quotenwert (t : Teilung) : Nat := t.gesamtwert * t.zaehler / t.nenner

/-- § 3 Abs 2: Ist die Befreiung überhaupt anwendbar? Nur bei einer Teilung der Fläche nach (VwGH 91/16/0119) einer Einheit (sonst Tausch).
    @key 10004531/p3/abs2 -/
def abs2Anwendbar (t : Teilung) : Wertung :=
  if !t.flaechenmaessig then .nein else t.einheit

/-- § 3 Abs 2: Der Teil des Teilgrundstückswerts, für den die Steuer erhoben wird (Cent); `none`: Abs 2 ist nicht anwendbar oder offen. Dann hängt
    die Bemessung an §§ 4 und 5 (beim Tausch die Tauschleistung des anderen), die nicht gerechnet ist. -/
def steuerpflichtigerWert (t : Teilung) : Option Nat :=
  match abs2Anwendbar t with
  | .ja => some (t.teilwert - min t.teilwert (quotenwert t))
  | .nein => none
  | .offen => none

/-- Befund: Die Hälfte eines 400 000 Euro Grundstückes ist frei; wer 250 000 Euro Teilwert bekommt, zahlt für die 50 000 darüber. -/
theorem realteilung_soweit_quote :
    steuerpflichtigerWert ⟨40000000, 1, 2, 20000000, true, .ja⟩ = some 0 ∧
    steuerpflichtigerWert ⟨40000000, 1, 2, 25000000, true, .ja⟩ = some 5000000 ∧
    steuerpflichtigerWert ⟨40000000, 1, 2, 15000000, true, .ja⟩ = some 0 ∧
    quotenwert ⟨100, 1, 3, 0, true, .ja⟩ = 33 := by
  decide

/-- Befund (VwGH 2001/16/0402): Zwei Häuser je zur Hälfte, jeder bekommt eines: Abs 2 gilt nicht, und es wird keine Zahl genannt. Ebenso ohne
    Teilung der Fläche nach und solange offen ist, ob eine Einheit geteilt wird. -/
theorem tausch_ohne_zahl :
    abs2Anwendbar ⟨40000000, 1, 2, 20000000, true, .nein⟩ = .nein ∧
    steuerpflichtigerWert ⟨40000000, 1, 2, 20000000, true, .nein⟩ = none ∧
    abs2Anwendbar ⟨40000000, 1, 2, 20000000, false, .ja⟩ = .nein ∧
    steuerpflichtigerWert ⟨40000000, 1, 2, 20000000, false, .ja⟩ = none ∧
    abs2Anwendbar ⟨40000000, 1, 2, 20000000, true, .offen⟩ = .offen ∧
    steuerpflichtigerWert ⟨40000000, 1, 2, 20000000, true, .offen⟩ = none := by
  decide

/-- Befund: Besteuert wird nie mehr als der Teilwert. -/
theorem realteilung_nie_mehr_als_teilwert (t : Teilung) (n : Nat) (h : steuerpflichtigerWert t = some n) : n ≤ t.teilwert := by
  unfold steuerpflichtigerWert at h
  split at h
  · injection h with h; omega
  · cases h
  · cases h

/-- Quote zwei Drittel: Zwei Drittel von 300 sind 200. -/
theorem grestg_realteilung_quote : quotenwert ⟨300, 2, 3, 0, true, .ja⟩ = 200 := by
  decide

end AustrianLawLean.GrEStG.Realteilung
