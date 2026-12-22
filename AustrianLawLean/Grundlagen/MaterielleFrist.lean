import AustrianLawLean.Grundlagen.Fristende

/-!
# Materielle Frist mit Kalenderdaten, auch vor dem Jahr 2000

Ob ein Tag noch in einer materiellen Frist liegt, wenn das rechnerische Ende als Datum feststeht. Ein Ende an einem Samstag,
Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen (`Fristende.Regel.zivilrecht`: § 903 Satz 3
ABGB, `NOR12018627`, mit Art 5 EuFrÜb, `NOR12010626`). Ob eine Frist materiell ist und ob sie eine Handlung verlangt,
entscheidet das Modul, das den Baustein verwendet.

**Vor dem Jahr 2000** beginnt die Tageszählung (`Datum.toTag`) noch nicht, das Modell kennt dort keinen Wochentag. Eine
Verschiebung reicht höchstens vier Tage: Die längsten Folgen freier Tage sind Karfreitag bis Ostermontag, der 25. Dezember an
einem Donnerstag mit dem 26. Dezember und dem Wochenende, und Christi Himmelfahrt am 30. April mit dem 1. Mai und dem
Wochenende. Eine Rechnung über alle Tage der Jahre 2000 bis 2399 (Kalender des ARG) hat als größten Wert vier Tage
ergeben; der Satz `verschiebung_hoechstens_vier_tage` prüft das Jahr 2026. Die ersten vier Tage nach einem Ende
vor 2000 sind darum `offen`, danach ist die Frist abgelaufen (`nein`).

**Annahme:** Auch vor 2000 gab es keine längere Folge freier Tage als nach dem heutigen Feiertagskalender.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Materielle Frist mit Kalenderdaten (§ 903 ABGB, Art 5 EuFrÜb); vor 2000 ist die Verschiebung höchstens vier Tage lang offen | `verschiebung_hoechstens_vier_tage`, `nach_verschiebung_abgelaufen`, `vor_2000_hoechstens_vier_tage_offen`

namespace AustrianLawLean.Grundlagen.MaterielleFrist

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Der letzte Tag, bis zu dem eine Verschiebung des rechnerischen Endes `ende` reichen kann: vier Tage danach (Begründung im
    Kopf). Über `Datum.folgetag`, darum auch vor 2000 richtig. -/
def spaetestens (ende : Datum) : Datum := ende.folgetag.folgetag.folgetag.folgetag

/-- Liegt der Tag `tag` noch in der materiellen Frist mit dem rechnerischen Ende `ende`? Bis zum rechnerischen Ende `ja`. Danach
    entscheidet die Verschiebung (`Regel.zivilrecht`). Endet die Frist rechnerisch vor 2000, sind die vier Tage danach `offen`
    (`spaetestens`), jeder spätere Tag ist `nein`. -/
def inFrist (k : Fristkalender) (ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else if ende.jahr < 2000 then (if Datum.le tag (spaetestens ende) then .offen else .nein)
  else (Regel.zivilrecht.ende k ende.toTag).rechtzeitig tag.toTag

/-- Bis zum rechnerischen Ende ist jede Handlung in der Frist, für jeden Kalender und jedes Jahr. -/
theorem bis_zum_ende_in_frist (k : Fristkalender) (ende tag : Datum) (h : Datum.le tag ende = true) :
    inFrist k ende tag = .ja := by simp [inFrist, h]

/-- Ab 2000: Nach dem spätesten Ende der Verschiebung ist die Frist abgelaufen, für jeden Kalender. -/
theorem nach_verschiebung_abgelaufen (k : Fristkalender) (ende tag : Datum) (h2000 : 2000 ≤ ende.jahr)
    (hr : Datum.lt ende tag = true) (hs : (Regel.zivilrecht.ende k ende.toTag).spaet < tag.toTag) :
    inFrist k ende tag = .nein := by
  have hn := rechtzeitig_nein_wenn_spaet_lt _ _ (ende_frueh_le_spaet Regel.zivilrecht k ende.toTag) hs
  simp [inFrist, Datum.le_eq_false_of_lt _ _ hr, Nat.not_lt.mpr h2000, hn]

/-- Vor 2000: Mehr als vier Tage nach dem rechnerischen Ende ist die Frist abgelaufen; die Tage davor sind offen. -/
theorem vor_2000_hoechstens_vier_tage_offen (k : Fristkalender) (ende tag : Datum) (h2000 : ende.jahr < 2000)
    (hr : Datum.lt ende tag = true) :
    inFrist k ende tag = if Datum.le tag (spaetestens ende) then .offen else .nein := by
  simp [inFrist, Datum.le_eq_false_of_lt _ _ hr, h2000]

/-- Im Jahr 2026 verschiebt sich kein Ende um mehr als vier Tage; vom Karfreitag, 3. April, sind es genau vier. -/
theorem verschiebung_hoechstens_vier_tage :
    (∀ i < 365, (Regel.zivilrecht.ende (argKalender .offen) ((⟨2026, 1, 1⟩ : Datum).toTag + i)).spaet ≤
      (⟨2026, 1, 1⟩ : Datum).toTag + i + 4) ∧
    (Regel.zivilrecht.ende (argKalender .offen) (⟨2026, 4, 3⟩ : Datum).toTag).spaet = (⟨2026, 4, 3⟩ : Datum).toTag + 4 := by
  decide +kernel

/-- Beispiele: Ende am 31. Dezember 1999: am 1. und 4. Jänner 2000 `offen`, am 5. `nein`. Ende am Samstag, 1. Jänner 2000: wird
    gerechnet, am Montag, 3. Jänner, `ja`, am 4. `nein`. -/
theorem inFrist_grenze_2000 :
    inFrist (argKalender .offen) ⟨1999, 12, 31⟩ ⟨1999, 12, 31⟩ = .ja ∧
    inFrist (argKalender .offen) ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .offen ∧
    inFrist (argKalender .offen) ⟨1999, 12, 31⟩ ⟨2000, 1, 4⟩ = .offen ∧
    inFrist (argKalender .offen) ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = .nein ∧
    inFrist (argKalender .offen) ⟨2000, 1, 1⟩ ⟨2000, 1, 3⟩ = .ja ∧
    inFrist (argKalender .offen) ⟨2000, 1, 1⟩ ⟨2000, 1, 4⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Grundlagen.MaterielleFrist
