import AustrianLawLean.Grundlagen.Wertung

/-!
# Katalog von Garantien (Hilfsmodul für Art 4, 6 EMRK, 7. ZP Art 1, B-VG Art 83 und 144)

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist die gemeinsame Rechenregel der Module von AP 193 (Lauf B), die ein Grundrecht als **Katalog benannter Garantien** führen (jede Garantie eine Wertung `ja`, `nein`, `offen`): Art 6 EMRK (öffentlich, binnen angemessener Frist, Unschuldsvermutung,
Verteidigungsrechte), Art 1 des 7. ZP (Rechte vor der Ausweisung) und andere. Sie ist die Verallgemeinerung von `PersFrBVG.Katalog.pruefeEntzug` und `EMRK.Eingriff.pruefe` auf eine Liste von Garantien ohne Abwägungsstufen.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Eine Garantie, die ein Aufrufer nicht entscheidet, ist `offen` (Voreinstellung der Felder in den Modulen); nie `ja` und nie `nein`.
* Das Ergebnis `Pruefung` hat den eigenen Ausgang `offen` mit der ersten offenen Garantie: `offen` ist weder „gewahrt“ noch „verletzt“.
* Ein feststehender Mangel (`nein` bei einer Garantie) schlägt jedes `offen` bei anderen (`mangel_geht_vor_offen`).
* **„Gewahrt“ heißt nur: jede Garantie der Liste ist `ja`** (`gewahrt_iff`). Eine Garantie, die nicht in der Liste steht, ist nicht geprüft; das Modul, das die Liste bildet, nennt unter „Nicht modelliert“, was fehlt. Die leere Liste ist `gewahrt` (`leer_gewahrt`); die Module bilden deshalb ihre Liste immer aus festen Feldern, nie aus Eingaben
  veränderlicher Länge.

## Befunde

* **Genau dann gewahrt, wenn alle Garantien `ja` sind (`gewahrt_iff`):** Ein `offen` genügt nie, ein `nein` schlägt alles andere.
* **Ein feststehender Mangel schlägt Offen (`mangel_geht_vor_offen`):** Ist auch nur eine Garantie `nein`, ist das Ergebnis `verletzt`, gleich wie die offenen ausfallen.

## Nicht modelliert

* Gewichtung der Garantien untereinander (bei Art 6 EMRK ist der Gesamteindruck „billige Weise“ nach der Lehre mehr als die Summe der Einzelgarantien; das Modul von Art 6 führt ihn als eigene Wertung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Garantien

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ergebnis der Prüfung eines Katalogs von Garantien. `offen` ist weder `gewahrt` noch `verletzt`. -/
inductive Pruefung (G : Type) where
  /-- Alle Garantien der Liste sind `ja`. -/
  | gewahrt
  /-- Die erste Garantie mit `nein` (feststehender Mangel). -/
  | verletzt (g : G)
  /-- Nicht entschieden: die erste Garantie mit `offen`; keine ist `nein`. -/
  | offen (g : G)
  deriving DecidableEq, Repr

/-- Die erste Garantie mit `nein`. -/
def mangel? {G : Type} (l : List (G × Wertung)) : Option G :=
  (l.find? (fun p => p.2 == Wertung.nein)).map (·.1)

/-- Die erste Garantie mit `offen`. -/
def erstOffen {G : Type} (l : List (G × Wertung)) : Option G :=
  (l.find? (fun p => p.2 == Wertung.offen)).map (·.1)

/-- Prüfung eines Katalogs: Ein feststehender Mangel ergibt `verletzt` (auch wenn eine andere Garantie offen ist); ohne Mangel ist das Ergebnis `gewahrt`, wenn alle `ja` sind, und sonst `offen` bei der ersten offenen. -/
def pruefe {G : Type} (l : List (G × Wertung)) : Pruefung G :=
  match mangel? l with
  | some g => .verletzt g
  | none => match erstOffen l with
    | some g => .offen g
    | none => .gewahrt

/-- Hilfssatz: Kein Mangel genau dann, wenn keine Garantie `nein` ist. -/
theorem mangel_none_iff {G : Type} (l : List (G × Wertung)) :
    mangel? l = none ↔ ∀ p ∈ l, p.2 ≠ Wertung.nein := by
  unfold mangel?
  rw [Option.map_eq_none_iff, List.find?_eq_none]
  simp

/-- Hilfssatz: Keine offene Garantie genau dann, wenn keine Garantie `offen` ist. -/
theorem erstOffen_none_iff {G : Type} (l : List (G × Wertung)) :
    erstOffen l = none ↔ ∀ p ∈ l, p.2 ≠ Wertung.offen := by
  unfold erstOffen
  rw [Option.map_eq_none_iff, List.find?_eq_none]
  simp

/-- **Satz (gewahrt genau dann, wenn alle `ja` sind):** `gewahrt` heißt: jede Garantie der Liste ist `ja`. Ein `offen` genügt nie. -/
theorem gewahrt_iff {G : Type} (l : List (G × Wertung)) : pruefe l = .gewahrt ↔ ∀ p ∈ l, p.2 = Wertung.ja := by
  unfold pruefe
  constructor
  · intro h p hp
    cases hm : mangel? l with
    | some g => simp [hm] at h
    | none =>
      cases ho : erstOffen l with
      | some g => simp [hm, ho] at h
      | none =>
        have h1 := (mangel_none_iff l).1 hm p hp
        have h2 := (erstOffen_none_iff l).1 ho p hp
        cases hw : p.2 <;> simp_all
  · intro h
    have hm : mangel? l = none := (mangel_none_iff l).2 (fun p hp => by simp [h p hp])
    have ho : erstOffen l = none := (erstOffen_none_iff l).2 (fun p hp => by simp [h p hp])
    simp [hm, ho]

/-- **Satz (ausgewiesen: die leere Liste ist gewahrt):** Ohne Garantien gibt es nichts zu verletzen. Die Module bilden ihre Liste deshalb aus festen Feldern (siehe Kopf). -/
theorem leer_gewahrt {G : Type} : pruefe ([] : List (G × Wertung)) = .gewahrt := rfl

/-- **Satz (ein feststehender Mangel schlägt Offen):** Ist eine Garantie `nein`, ist das Ergebnis `verletzt` (mit irgendeiner Garantie), gleich wie die offenen ausfallen. -/
theorem mangel_geht_vor_offen {G : Type} (l : List (G × Wertung)) (p : G × Wertung) (hp : p ∈ l) (h : p.2 = Wertung.nein) :
    ∃ g, pruefe l = .verletzt g := by
  cases hm : mangel? l with
  | some g => exact ⟨g, by simp [pruefe, hm]⟩
  | none => exact absurd h ((mangel_none_iff l).1 hm p hp)

/-- **Satz (offen ist nie gewahrt):** Ist eine Garantie `offen` und keine `nein`, ist das Ergebnis `offen`, nie `gewahrt`. -/
theorem offen_nie_gewahrt {G : Type} (l : List (G × Wertung)) (p : G × Wertung) (hp : p ∈ l) (h : p.2 = Wertung.offen)
    (hk : ∀ q ∈ l, q.2 ≠ Wertung.nein) : ∃ g, pruefe l = .offen g := by
  have hm : mangel? l = none := (mangel_none_iff l).2 hk
  cases ho : erstOffen l with
  | some g => exact ⟨g, by simp [pruefe, hm, ho]⟩
  | none => exact absurd h ((erstOffen_none_iff l).1 ho p hp)

end AustrianLawLean.EMRK.Garantien
