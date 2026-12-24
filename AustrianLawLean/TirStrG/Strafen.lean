import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Straßengesetz: Strafbestimmungen (§ 76)

Fassung: RIS, Landesrecht Tirol, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000250. Geltendes Dokument: § 76 `LTI40050635`
(gültig ab 26. 3. 2024, LGBl. Nr. 13/2024).
Zitate (RIS, Landesrecht Tirol, Gesetzesnummer 20000250):
* **§ 76 Abs 1:** „Wer a) Wässer, Abwässer oder sonstige Flüssigkeiten auf eine öffentliche Straße ableitet, b) an der vorgesehenen Einhebungsstelle die für die Benutzung einer öffentlichen Straße vorgeschriebene Maut- oder Benutzungsgebühr nicht entrichtet, c) die durch Organe und sonstige Beauftragte des Straßenverwalters nach § 42 Abs. 5 oder nach § 68 Abs. 3 angebrachten Kennzeichnungen unbefugt entfernt oder beschädigt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 720,– Euro zu bestrafen.“
* **§ 76 Abs 2:** „Zulassungsbesitzer haften für die über die Lenker ihres Fahrzeuges wegen Übertretung des Abs. 1 lit. b verhängten Geldstrafen und für die Verfahrenskosten zur ungeteilten Hand, wenn sie dem Lenker das Fahrzeug selbst oder über Dritte überlassen haben.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStG Tir §76`): 0 Treffer. OGH, VfGH und Entscheidungstexte nicht abgefragt.

## Geltungsbeginn

`hoechststrafeCent` und `zulassungsbesitzerHaftet` sagen `none` für eine Tat vor dem 26. 3. 2024. Frühere Fassungen ab 1. 4. 1989, 1. 3. 1998, 10. 7. 2002 und 20. 11. 2021:
Die Höchststrafe war in den gelesenen Fassungen (2002, 2021) ebenfalls 720 Euro. Beide lauten in lit b anders (Benützen ohne Entrichtung
des Benützungsentgeltes, § 57) und haben keinen Abs 2 (Haftung des Zulassungsbesitzers); nicht modelliert.

## Befunde

* **Nur die Mautübertretung zieht eine Haftung des Zulassungsbesitzers nach sich (`haftung_nur_maut`).**

## Nicht modelliert

* Der Vorrang der Gerichte (§ 22 Abs 1 VStG): Vorausgesetzt ist, dass die Tat keine gerichtlich strafbare Handlung bildet; eine
  vorsätzliche Sachbeschädigung kann nach dem StGB strafbar sein, was die Funktionen nicht prüfen.
* Verschulden, Verjährung und die Vollstreckung; die §§ 42 Abs 5 und 68 Abs 3 (Kennzeichnungen) selbst.
-/

-- Modultabelle: § 76 Tiroler Straßengesetz (Ableitung auf die Straße, Maut, Kennzeichnungen; bis 720 Euro; Haftung des Zulassungsbesitzers) | `haftung_nur_maut`, `hoechststrafe_einheitlich`

namespace AustrianLawLean.TirStrG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Tag gilt die modellierte Fassung (26. 3. 2024, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2024, 3, 26⟩

/-- Die drei Tatbestände des § 76 Abs 1. -/
inductive Tat where
  /-- lit a: Ableiten von Wässern auf die Straße. -/
  | ableitung
  /-- lit b: Maut- oder Benutzungsgebühr nicht entrichtet. -/
  | maut
  /-- lit c: Kennzeichnungen unbefugt entfernt oder beschädigt. -/
  | kennzeichnung (unbefugt : Bool)
  deriving DecidableEq, Repr

/-- **§ 76 Abs 1**: Höchste Geldstrafe in Cent; `none`, wenn keine Übertretung vorliegt (befugtes Entfernen) oder die Tat vor dem
    Geltungsbeginn der Fassung liegt.
    @key 20000250/p76/abs1 -/
def hoechststrafeCent (tatTag : Datum) (tat : Tat) : Option Nat :=
  if tatTag.lt giltAb then none
  else match tat with
    | .kennzeichnung false => none
    | _ => some 72000

/-- **§ 76 Abs 2**: Haftung des Zulassungsbesitzers für Geldstrafe und Verfahrenskosten zur ungeteilten Hand mit dem Lenker, nur bei lit b und nur, wenn er das Fahrzeug
    selbst oder über Dritte überlassen hat. `none` für eine Tat vor dem Geltungsbeginn der Fassung.
    @key 20000250/p76/abs2 -/
def zulassungsbesitzerHaftet (tatTag : Datum) (tat : Tat) (ueberlassen : Bool) : Option Bool :=
  if tatTag.lt giltAb then none else some (tat == .maut && ueberlassen)

/-- **Nur die Maut begründet eine Haftung.** -/
theorem haftung_nur_maut (d : Datum) (t : Tat) (u : Bool) (h : zulassungsbesitzerHaftet d t u = some true) :
    t = .maut ∧ u = true := by
  unfold zulassungsbesitzerHaftet at h
  split at h
  · simp at h
  · simp only [Option.some.injEq, Bool.and_eq_true, beq_iff_eq] at h; exact h

/-- **Für jede der Taten gilt derselbe Höchstbetrag**, wenn sie eine Übertretung ist. -/
theorem hoechststrafe_einheitlich (d : Datum) (t : Tat) (n : Nat) (h : hoechststrafeCent d t = some n) : n = 72000 := by
  unfold hoechststrafeCent at h
  split at h
  · simp at h
  · split at h <;> simp at h; exact h.symm

example : hoechststrafeCent ⟨2024, 3, 25⟩ .maut = none ∧ hoechststrafeCent ⟨2024, 3, 26⟩ .maut = some 72000 ∧
    hoechststrafeCent ⟨2025, 1, 1⟩ .ableitung = some 72000 ∧ hoechststrafeCent ⟨2025, 1, 1⟩ (.kennzeichnung false) = none ∧
    hoechststrafeCent ⟨2025, 1, 1⟩ (.kennzeichnung true) = some 72000 := by decide
example : zulassungsbesitzerHaftet ⟨2025, 1, 1⟩ .maut true = some true ∧ zulassungsbesitzerHaftet ⟨2025, 1, 1⟩ .maut false = some false ∧
    zulassungsbesitzerHaftet ⟨2025, 1, 1⟩ .ableitung true = some false ∧ zulassungsbesitzerHaftet ⟨2024, 3, 25⟩ .maut true = none := by decide

end AustrianLawLean.TirStrG.Strafen
