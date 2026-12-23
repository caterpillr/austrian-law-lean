import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Verjährung bei Klage: eine Funktion für die Fachmodule

Ist ein Anspruch verjährt, wenn an einem bestimmten Tag geklagt wird? Das Fachmodul rechnet den letzten Tag seiner Frist (zwei Jahre ab dem Ende
des Urlaubsjahres, sechs Jahre ab dem Monatsende und so weiter), `verjaehrtBeiKlage` gibt die Antwort als `Wertung`:

* Bis zum rechnerischen letzten Tag ist der Anspruch nicht verjährt.
* Ein letzter Tag an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das `offen`
  (`Grundlagen.MaterielleFrist.inFrist`; Sonntag und Feiertag: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; auch
  Samstag: Art 5 EuFrÜb, `NOR12010626`).
* Ist eine Hemmung oder Unterbrechung behauptet, ist ein sonst verjährter Anspruch `offen`. Ob sie vorliegt und wie lange sie wirkt, rechnet das
  Modell nicht.

**Rechnerischer Ablauf ist nicht Verjährung:** Ein Modul, das nur vergleicht, ob ein Tag nach dem rechnerischen letzten Tag liegt, beantwortet nicht,
ob der Anspruch verjährt ist. Am Montag nach einem Ende am Sonntag ist die Frist rechnerisch abgelaufen, die Klage aber rechtzeitig
(`klage_beispiele`). Umgekehrt setzt Verjährung den rechnerischen Ablauf voraus (`verjaehrt_nur_nach_ablauf`).

**Annahmen:** (1) Ob die Frist eine Verjährungsfrist ist und eine Klage sie wahrt, entscheidet das Fachmodul. (2) Eine Klage wahrt die Frist nur, wenn
sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus. (3) Eine Klage vor dem Beginn der Frist gilt hier
als nicht verjährt; ob der Anspruch da schon bestand, prüft das Fachmodul.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verjährung bei Klage: letzter Tag, freier Tag, Hemmung (§§ 903, 1497 ABGB, Art 5 EuFrÜb), gemeinsame Funktion der Fachmodule | `klage_bis_zum_letzten_tag`, `klage_mit_hemmung_nie_verjaehrt`, `verjaehrt_nur_nach_ablauf`, `klage_beispiele`

namespace AustrianLawLean.Grundlagen.Verjaehrung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung bis_zum_ende_mit_hemmung mit_hemmung_nie_abgelaufen)

/-- Ist ein Anspruch verjährt, wenn am Tag `klage` geklagt wird und die Frist rechnerisch am `letzterTag` endet? Ein freier letzter Tag rückt auf den
    nächsten Werktag; ist eine Hemmung oder Unterbrechung behauptet, ist es nach dem Ende `offen`. -/
def verjaehrtBeiKlage (k : Fristkalender) (letzterTag klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  (inFristMitHemmung k letzterTag klage hemmungBehauptet).nicht

/-- Bis zum rechnerischen letzten Tag ist kein Anspruch verjährt, für jeden Kalender. -/
theorem klage_bis_zum_letzten_tag (k : Fristkalender) (letzterTag klage : Datum) (h : Bool)
    (hz : Datum.le klage letzterTag = true) : verjaehrtBeiKlage k letzterTag klage h = .nein := by
  simp [verjaehrtBeiKlage, bis_zum_ende_mit_hemmung k _ klage h hz, Wertung.nicht]

/-- Ist eine Hemmung oder Unterbrechung behauptet, ist ein Anspruch im Modell nie sicher verjährt. -/
theorem klage_mit_hemmung_nie_verjaehrt (k : Fristkalender) (letzterTag klage : Datum) :
    verjaehrtBeiKlage k letzterTag klage true ≠ .ja := by
  have h := mit_hemmung_nie_abgelaufen k letzterTag klage
  unfold verjaehrtBeiKlage
  revert h
  cases inFristMitHemmung k letzterTag klage true <;> simp [Wertung.nicht]

/-- Was verjährt ist, dessen Frist ist auch rechnerisch abgelaufen: Die Klage liegt nach dem rechnerischen letzten Tag. Die Umkehrung gilt nicht
    (`klage_beispiele`: Montag nach einem Ende am Sonntag). -/
theorem verjaehrt_nur_nach_ablauf (k : Fristkalender) (letzterTag klage : Datum) (h : Bool)
    (hv : verjaehrtBeiKlage k letzterTag klage h = .ja) : Datum.lt letzterTag klage = true := by
  cases hle : Datum.le klage letzterTag with
  | true =>
    rw [klage_bis_zum_letzten_tag k letzterTag klage h hle] at hv
    exact absurd hv (by decide)
  | false =>
    rw [← Bool.not_eq_true] at hle
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
    omega

/-- Beispiele. Letzter Tag Mittwoch, 30. 9. 2026: an diesem Tag nicht verjährt, am 1. 10. verjährt, bei behaupteter Hemmung `offen`. Letzter Tag
    Sonntag, 31. 12. 2028: am Dienstag, 2. 1. 2029, nicht verjährt (Neujahr ist frei), am 3. 1. verjährt. Letzter Tag Samstag, 28. 2. 2026: am Montag,
    2. 3., nicht verjährt, am 3. 3. verjährt. Letzter Tag Karfreitag, 26. 3. 2027: am Dienstag nach Ostern `offen`, am Mittwoch verjährt. -/
theorem klage_beispiele :
    verjaehrtBeiKlage (argKalender .offen) ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ true = .offen ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2028, 12, 31⟩ ⟨2029, 1, 2⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2028, 12, 31⟩ ⟨2029, 1, 3⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2026, 2, 28⟩ ⟨2026, 3, 2⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2026, 2, 28⟩ ⟨2026, 3, 3⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2027, 3, 26⟩ ⟨2027, 3, 30⟩ false = .offen ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2027, 3, 26⟩ ⟨2027, 3, 31⟩ false = .ja := by
  decide +kernel

end AustrianLawLean.Grundlagen.Verjaehrung
