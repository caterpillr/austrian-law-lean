import AustrianLawLean.KSchG.Wiederkehrend

/-!
# § 15 KSchG: Allaussagen zur Kündigung wiederkehrender Leistungen

Ergänzt `AustrianLawLean.KSchG.Wiederkehrend` um Sätze für alle Monate und alle Regeln; keine Definition
des Moduls wird geändert. Fassung und Wortlaut stehen im Kopf von `AustrianLawLean.KSchG.Wiederkehrend`
(RIS, geltende Fassung vom 4. Dezember 2026, § 15 KSchG `NOR12031497`, § 2 KSchG `NOR12031484`).

Zitat (§ 15 Abs 4 KSchG): „Eine Kündigung des Verbrauchers, die nicht fristgerecht ausgesprochen worden ist,
wird zum nächsten nach Ablauf der Kündigungsfrist liegenden Kündigungstermin wirksam.“

* **Zwei Lesarten des Modells, unter denen alle Sätze gelten:** (a) Abs 1 „zum Ablauf des ersten Jahres,
  nachher zum Ablauf jeweils eines halben Jahres“ ist als Raster erster Termin + 6 k Monate gelesen
  (`istTermin`); Zeitpunkte „Monat n“ sind n ganze Monate nach Vertragsbeginn. (b) „nach Ablauf der
  Kündigungsfrist“ (Abs 4) ist als „nicht vor Ablauf“ gelesen: Endet die Frist genau an einem Termin, gilt
  dieser. Bei strengem „nach“ wäre die Höchstverspätung sechs statt fünf Monate.
* **Sätze unter diesen Lesarten:** `wirksamZum_ist_frueheste` (Abs 4: der früheste Termin, der nicht vor
  Fristablauf liegt), `rechtzeitig_gdw` (Abs 1: eine Kündigung mit eingehaltener Frist wirkt zum ersten
  Termin), `verspaetung_hoechstens_fuenf` mit Schärfe `verspaetung_fuenf_erreicht`, `wirksamZum_mono_frist`
  und `abs1_raster_nicht_schlechter`.
* **Grenze des Modells** (kein Rechtssatz, keine Aussage über die Wirksamkeit): `vereinbarung_raster_verschoben`
  zeigt, dass `vereinbarungWirksam` nur Termin und Frist je für sich mit Abs 1 vergleicht. Eine Regel mit
  erstem Termin im Monat 11 und Frist 2 gilt dort als wirksam, lässt den Verbraucher aber bei einer Kündigung
  im Monat 10 erst zum Monat 17 aus dem Vertrag, die gesetzliche Regel zum Monat 12. Ob eine solche
  Vereinbarung nach § 2 Abs 2 KSchG „zum Nachteil“ des Verbrauchers abweicht, sagt das Modell nicht.

## Nicht modelliert

Wie im Modul `AustrianLawLean.KSchG.Wiederkehrend`: tagesgenaue Fristen, Abs 2 und 3 über die Parameter hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 Abs 1 und 4, § 2 Abs 2 KSchG, Allaussagen | `wirksamZum_ist_frueheste`, `rechtzeitig_gdw`, `abs1_raster_nicht_schlechter`, `vereinbarung_raster_verschoben`

namespace AustrianLawLean.KSchG.WiederkehrendAllaussagen

open AustrianLawLean.KSchG.Wiederkehrend

/-- § 15 Abs 4 KSchG, „zum nächsten nach Ablauf der Kündigungsfrist liegenden Kündigungstermin“: Jeder Termin,
    der nicht vor Fristablauf liegt, ist nicht früher als der Wirksamkeitszeitpunkt. Zusammen mit
    `wirksam_zum_ist_termin` und `wirksam_nie_vor_fristablauf` ist `wirksamZum` der früheste solche Termin
    (Lesart: „nach Ablauf“ als „nicht vor Ablauf“, so wie auch Abs 1 die Frist zählt). -/
theorem wirksamZum_ist_frueheste (r : Regel) (e t : Nat) (ht : istTermin r t = true)
    (hf : e + r.frist ≤ t) : wirksamZum r e ≤ t := by
  simp only [istTermin, decide_eq_true_eq] at ht
  unfold wirksamZum
  split <;> omega

/-- § 15 Abs 1 KSchG, „unter Einhaltung einer zweimonatigen Frist zum Ablauf des ersten Jahres“: Die Kündigung wirkt genau dann
    zum ersten Termin, wenn die Frist bis dahin eingehalten ist; sonst liegt der Zeitpunkt nach dem ersten Termin. -/
theorem rechtzeitig_gdw (r : Regel) (e : Nat) :
    wirksamZum r e = r.ersterTermin ↔ e + r.frist ≤ r.ersterTermin := by
  unfold wirksamZum
  split <;> omega

/-- Gesetzliche Regel (Abs 1): Eine Kündigung bis einschließlich Monat 10 wirkt zum Monat 12. -/
theorem abs1_rechtzeitig_bis_monat_10 (e : Nat) (h : e ≤ 10) : wirksamZum regelAbs1 e = 12 := by
  have := (rechtzeitig_gdw regelAbs1 e).2 (by simp only [regelAbs1]; omega)
  simpa [regelAbs1] using this

/-- Liegt der Fristablauf nicht vor dem ersten Termin (bei Gleichheit ist die Kündigung rechtzeitig, sonst verspätet
    gegenüber dem ersten Termin), wirkt die Kündigung höchstens fünf Monate nach Fristablauf. Entspricht
    `hoechstens_halbes_jahr_nach_fristablauf` (`< + 6`) als Fünf-Monate-Schranke. -/
theorem verspaetung_hoechstens_fuenf (r : Regel) (e : Nat) (h : r.ersterTermin ≤ e + r.frist) :
    wirksamZum r e ≤ e + r.frist + 5 := by
  unfold wirksamZum
  split <;> omega

/-- Schärfe von `verspaetung_hoechstens_fuenf`: Für jede Regel, deren Frist höchstens einen Monat länger als der
    erste Termin ist, gibt es eine Kündigung, die genau fünf Monate nach Fristablauf wirkt (bei Abs 1 etwa im
    Monat 11: Fristablauf Monat 13, Wirkung Monat 18). -/
theorem verspaetung_fuenf_erreicht (r : Regel) (h : r.frist ≤ r.ersterTermin + 1) :
    ∃ e, r.ersterTermin ≤ e + r.frist ∧ wirksamZum r e = e + r.frist + 5 := by
  refine ⟨r.ersterTermin + 1 - r.frist, by omega, ?_⟩
  unfold wirksamZum
  split <;> omega

/-- Eine längere Kündigungsfrist bei gleichem Raster lässt die Kündigung nie früher wirken. -/
theorem wirksamZum_mono_frist (t f f' e : Nat) (h : f ≤ f') :
    wirksamZum { ersterTermin := t, frist := f } e ≤ wirksamZum { ersterTermin := t, frist := f' } e := by
  unfold wirksamZum
  simp only
  split <;> split <;> omega

/-- Ist der erste Termin einer Regel höchstens Monat 12 und liegt Monat 12 auf ihrem Halbjahresraster, ist die
    Frist höchstens zwei Monate (also erster Termin 0, 6 oder 12), so wirkt jede Kündigung nie später als nach der
    gesetzlichen Regel (Abs 1): Das Raster von Abs 1 liegt in dem der Vereinbarung. -/
theorem abs1_raster_nicht_schlechter (r : Regel) (h1 : r.ersterTermin ≤ 12)
    (h2 : (12 - r.ersterTermin) % 6 = 0) (h3 : r.frist ≤ 2) (e : Nat) :
    wirksamZum r e ≤ wirksamZum regelAbs1 e := by
  have ht := wirksam_zum_ist_termin regelAbs1 e
  have hf := wirksam_nie_vor_fristablauf regelAbs1 e
  generalize wirksamZum regelAbs1 e = T at ht hf ⊢
  simp only [istTermin, regelAbs1] at ht hf
  replace ht := of_decide_eq_true ht
  apply wirksamZum_ist_frueheste
  · simp only [istTermin]
    apply decide_eq_true
    omega
  · omega

/-- Grenze des Modells: `vereinbarungWirksam` vergleicht Termin und Frist nur einzeln mit Abs 1. Die Regel mit erstem
    Termin im Monat 11 und Frist 2 gilt als wirksam, lässt eine Kündigung im Monat 10 aber erst zum Monat 17
    wirken, die gesetzliche Regel zum Monat 12 (Gegenbeispiel zu einer Umkehrung von `abs1_raster_nicht_schlechter`
    ohne die Rasterbedingung). Das ist keine Aussage darüber, ob die Vereinbarung nach § 2 Abs 2 KSchG
    zum Nachteil des Verbrauchers abweicht. -/
theorem vereinbarung_raster_verschoben :
    vereinbarungWirksam false false { ersterTermin := 11, frist := 2 } = true ∧
    wirksamZum { ersterTermin := 11, frist := 2 } 10 = 17 ∧ wirksamZum regelAbs1 10 = 12 := by
  decide

/-! ## Beispiele für die Sätze -/

/-- `wirksamZum_ist_frueheste`: Kündigung im Monat 11, Frist bis 13: Der Termin 12 liegt davor, der Termin 18 ist der früheste. -/
example : wirksamZum regelAbs1 11 = 18 ∧ istTermin regelAbs1 12 = true ∧ ¬ 13 ≤ 12 ∧
    istTermin regelAbs1 18 = true ∧ 13 ≤ 18 := by decide

/-- Gegenseite der Grenze von Frage 3: Mit erstem Termin im Monat 11 wirkt die Kündigung im Monat 9 schon zu 11. -/
example : wirksamZum { ersterTermin := 11, frist := 2 } 9 = 11 ∧ wirksamZum regelAbs1 9 = 12 := by decide

/-- `abs1_rechtzeitig_bis_monat_10` und die Gegenseite: Monat 10 wirkt zu 12, Monat 11 erst zu 18. -/
example : wirksamZum regelAbs1 10 = 12 ∧ wirksamZum regelAbs1 11 = 18 := by decide

/-- `verspaetung_fuenf_erreicht` für Abs 1 (Monat 11) und für Abs 2 (Monat 19 bei erstem Termin 24, Frist 6). -/
example : wirksamZum regelAbs1 11 = 11 + 2 + 5 ∧ wirksamZum hoechstAbs2 19 = 19 + 6 + 5 := by decide

/-- Beide Seiten der Schranke von `verspaetung_hoechstens_fuenf`: Fristablauf genau auf einem Termin (0 Monate) und
    einen Monat danach (5 Monate). -/
example : wirksamZum regelAbs1 16 = 16 + 2 ∧ wirksamZum regelAbs1 11 = 11 + 2 + 5 := by decide

/-- `wirksamZum_mono_frist`: Frist 2 gegen Frist 6 bei Kündigung im Monat 9: Monat 12 gegen Monat 18. -/
example : wirksamZum regelAbs1 9 = 12 ∧ wirksamZum { ersterTermin := 12, frist := 6 } 9 = 18 := by decide

/-- `abs1_raster_nicht_schlechter` mit erstem Termin 6 (Raster 6, 12, 18, …): Kündigung im Monat 3 wirkt zu 6,
    nach der gesetzlichen Regel erst zu 12. -/
example : wirksamZum { ersterTermin := 6, frist := 2 } 3 = 6 ∧ wirksamZum regelAbs1 3 = 12 := by decide

end AustrianLawLean.KSchG.WiederkehrendAllaussagen
