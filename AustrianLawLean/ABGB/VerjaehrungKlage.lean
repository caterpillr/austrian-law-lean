import AustrianLawLean.AHG.Haftung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Verjährung bei Klage: eine Funktion für die Fachmodule (§§ 903, 1497 ABGB, § 2 1. COVID-19-JuBG)

Ist ein Anspruch verjährt, wenn an einem bestimmten Tag geklagt wird? Das Fachmodul nennt den Beginn und den rechnerischen letzten Tag seiner Frist
(sechs Jahre ab dem Monatsende, drei Jahre ab der Fälligkeit und so weiter), `verjaehrtBeiKlage` gibt die Antwort als `Wertung`:

* Bis zum rechnerischen letzten Tag ist der Anspruch nicht verjährt (`klage_bis_zum_letzten_tag`).
* Ein letzter Tag an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das `offen`
  (`Grundlagen.MaterielleFrist`; Sonntag und Feiertag: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; auch Samstag:
  Art 5 EuFrÜb, `NOR12010626`).
* Lief die Frist am 22. März 2020 oder begann sie bis zum 29. April 2020, wird sie um höchstens 40 Tage länger (unten).
* Ist eine andere Hemmung oder eine Unterbrechung behauptet, ist ein sonst verjährter Anspruch `offen`. Ob sie vorliegt und wie lange sie wirkt,
  rechnet das Modell nicht.

**§ 2 1. COVID-19-JuBG** (`NOR40221458`): „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der
bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht eingerechnet.“ In Kraft seit 22. März 2020 (§ 12,
`NOR40221468`). Der OGH rechnet das bei einer Verjährungsfrist als Fortlaufhemmung (OGH 1 Ob 87/23k, zum AHG, siehe `AHG.Haftung`). Gerechnet wird mit
demselben Baustein (`AHG.Haftung.covidTage`): Es zählen die Tage vom 22. März bis 30. April 2020, die nach dem Beginn liegen. Endet die Frist
rechnerisch vor dem 22. März 2020, erst nach der Verschiebung aber an diesem Tag oder später, ist beides möglich (`offen`).

**Nur Klagefristen:** Die Funktion gilt für Ansprüche, die mit Klage bei Gericht geltend zu machen sind.

**Annahmen:** (1) Ob die Frist eine Verjährungsfrist ist und eine Klage sie wahrt, entscheidet das Fachmodul. (2) Eine Klage wahrt die Frist nur, wenn
sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus. (3) Eine Klage vor dem Beginn der Frist gilt
hier als nicht verjährt; ob der Anspruch da schon bestand, prüft das Fachmodul. (4) Endet die Frist rechnerisch vor dem Jahr 2000, sind die vier Tage
danach `offen` (`Grundlagen.MaterielleFrist`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verjährung bei Klage: letzter Tag, freier Tag, Hemmung im Frühjahr 2020 (§§ 903, 1497 ABGB, Art 5 EuFrÜb, § 2 1. COVID-19-JuBG), gemeinsame Funktion der Fachmodule | `klage_bis_zum_letzten_tag`, `klage_mit_hemmung_nie_verjaehrt`, `verjaehrt_nur_nach_ablauf`, `covid_ohne_bedeutung`, `covid_verkuerzt_nie`, `klagefrist_beispiele`, `klage_covid_beispiele`

namespace AustrianLawLean.ABGB.VerjaehrungKlage

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist neinWirdOffen)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.AHG.Haftung (covidTage covidVon covidBis)

/-- Das Ende einer Klagefrist mit dem Beginn `beginn` und dem rechnerischen Ende `ende` (Tageszahlen ab 2000): verlängert um die Tage des § 2
    1. COVID-19-JuBG, dann auf den nächsten Werktag verschoben. -/
def endeMitCovid (k : Fristkalender) (beginn ende : Tag) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende .zivilrecht k beginn ende

/-- Liegt der Tag `tag` noch in der Klagefrist mit dem Beginn `beginn` und dem rechnerischen Ende `ende`? Wie `MaterielleFrist.inFrist`, dazu die
    Tage des § 2 1. COVID-19-JuBG. -/
def inKlagefrist (k : Fristkalender) (beginn ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else if ende.jahr < 2000 then inFrist k ende tag
  else (endeMitCovid k beginn.toTag ende.toTag).rechtzeitig tag.toTag

/-- Ist ein Anspruch verjährt, wenn am Tag `klage` geklagt wird und die Frist nach dem Tag `beginn` läuft und rechnerisch am Tag `letzterTag` endet?
    `hemmungBehauptet`: eine Hemmung oder Unterbrechung ist behauptet, außer der des § 2 1. COVID-19-JuBG, die das Modell selbst rechnet; dann ist es
    nach dem Ende `offen`. -/
def verjaehrtBeiKlage (k : Fristkalender) (beginn letzterTag klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  (neinWirdOffen (inKlagefrist k beginn letzterTag klage) hemmungBehauptet).nicht

/-- Bis zum rechnerischen letzten Tag ist kein Anspruch verjährt, für jeden Kalender. -/
theorem klage_bis_zum_letzten_tag (k : Fristkalender) (beginn letzterTag klage : Datum) (h : Bool)
    (hz : Datum.le klage letzterTag = true) : verjaehrtBeiKlage k beginn letzterTag klage h = .nein := by
  simp [verjaehrtBeiKlage, inKlagefrist, hz, neinWirdOffen, Wertung.nicht]

/-- Ist eine Hemmung oder Unterbrechung behauptet, ist ein Anspruch im Modell nie sicher verjährt. -/
theorem klage_mit_hemmung_nie_verjaehrt (k : Fristkalender) (beginn letzterTag klage : Datum) :
    verjaehrtBeiKlage k beginn letzterTag klage true ≠ .ja := by
  unfold verjaehrtBeiKlage
  cases inKlagefrist k beginn letzterTag klage <;> simp [neinWirdOffen, Wertung.nicht]

/-- Was verjährt ist, dessen Frist ist auch rechnerisch abgelaufen: Die Klage liegt nach dem rechnerischen letzten Tag. Die Umkehrung gilt nicht: Am
    Montag nach einem Ende am Sonntag ist die Frist rechnerisch abgelaufen, die Klage aber rechtzeitig. -/
theorem verjaehrt_nur_nach_ablauf (k : Fristkalender) (beginn letzterTag klage : Datum) (h : Bool)
    (hv : verjaehrtBeiKlage k beginn letzterTag klage h = .ja) : Datum.lt letzterTag klage = true := by
  cases hle : Datum.le klage letzterTag with
  | true =>
    rw [klage_bis_zum_letzten_tag k beginn letzterTag klage h hle] at hv
    exact absurd hv (by decide)
  | false =>
    rw [← Bool.not_eq_true] at hle
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
    omega

/-- **Befund:** Ist die Frist samt Verschiebung vor dem 22. März 2020 abgelaufen, ändert das COVID-19-Gesetz nichts. -/
theorem covid_ohne_bedeutung_davor (k : Fristkalender) (beginn ende tag : Datum) (h : (Regel.zivilrecht.ende k ende.toTag).spaet < covidVon) :
    inKlagefrist k beginn ende tag = inFrist k ende tag := by
  have h0 : ∀ kf g, Regel.zivilrecht.verschiebe k kf ende.toTag < covidVon → covidTage .zivilrecht k kf g beginn.toTag ende.toTag = 0 := fun kf g hv => by
    have he : ende.toTag < covidVon := Nat.lt_of_le_of_lt (Grundlagen.Fristende.verschiebe_nie_frueher _ _ _ _) hv
    unfold covidTage AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit
    apply ite_eq_right
    cases g
    · exact Nat.not_le.mpr he
    · exact Nat.not_le.mpr hv
  have he : endeMitCovid k beginn.toTag ende.toTag = Regel.zivilrecht.ende k ende.toTag := by
    unfold covidTage at h0
    unfold Regel.ende at h
    unfold endeMitCovid AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende Regel.ende Fristkalender.auswerten
    have hle := Grundlagen.Fristende.ende_frueh_le_spaet .zivilrecht k ende.toTag
    unfold Regel.ende at hle
    cases hk : k.karfreitagNotifiziert <;> rw [hk] at h hle <;> dsimp only at h hle ⊢
    · simp only [Ende.spaet] at h
      simp [Ende.frueh, Ende.spaet, Ende.aus, h0 _ _ h]
    · simp only [Ende.spaet] at h
      simp [Ende.frueh, Ende.spaet, Ende.aus, h0 _ _ h]
    · rw [aus_spaet] at h hle
      rw [aus_frueh] at hle
      simp only [h0 _ _ h, h0 _ _ (Nat.lt_of_le_of_lt hle h), Nat.add_zero, aus_frueh, aus_spaet]
  unfold inKlagefrist inFrist
  rw [he]
  split
  · rfl
  · split <;> rfl

/-- **Befund:** Beginnt die Frist am 30. April 2020 oder später, ändert das COVID-19-Gesetz nichts. -/
theorem covid_ohne_bedeutung (k : Fristkalender) (beginn ende tag : Datum) (h : covidBis ≤ beginn.toTag) :
    inKlagefrist k beginn ende tag = inFrist k ende tag := by
  have h0 : ∀ kf g, covidTage .zivilrecht k kf g beginn.toTag ende.toTag = 0 := fun kf g => by
    have hs : covidBis - max beginn.toTag (covidVon - 1) = 0 := Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_max_left _ _))
    unfold covidTage AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit
    rw [hs, ite_self]
  have he : endeMitCovid k beginn.toTag ende.toTag = Regel.zivilrecht.ende k ende.toTag := by
    unfold covidTage at h0
    unfold endeMitCovid AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende Regel.ende Fristkalender.auswerten
    simp only [h0, Nat.add_zero]
    cases k.karfreitagNotifiziert
    · simp [Ende.frueh, Ende.spaet, Ende.aus]
    · simp [Ende.frueh, Ende.spaet, Ende.aus]
    · simp only [aus_frueh, aus_spaet]
  unfold inKlagefrist inFrist
  rw [he]
  split
  · rfl
  · split <;> simp_all

/-- **Befund:** Das COVID-19-Gesetz verkürzt keine Frist: Was mit ihm verjährt ist, ist es auch ohne. -/
theorem covid_verkuerzt_nie (k : Fristkalender) (beginn ende tag : Datum) (h : inKlagefrist k beginn ende tag = .nein) :
    inFrist k ende tag = .nein := by
  unfold inKlagefrist at h
  split at h
  · exact absurd h (by decide)
  · rename_i hle
    split at h
    · exact h
    · rename_i hj
      have hs := spaet_lt_of_rechtzeitig_nein _ _ h
      have hz : (Regel.zivilrecht.ende k ende.toTag).spaet ≤ (endeMitCovid k beginn.toTag ende.toTag).spaet := by
        have hm : ∀ kf g, Regel.zivilrecht.verschiebe k kf ende.toTag ≤
            Regel.zivilrecht.verschiebe k kf (ende.toTag + covidTage .zivilrecht k kf g beginn.toTag ende.toTag) :=
          fun kf g => verschiebeP_mono _ _ _ _ (Nat.le_add_right _ _)
        unfold covidTage at hm
        unfold endeMitCovid AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende Regel.ende Fristkalender.auswerten
        cases k.karfreitagNotifiziert
        · rw [aus_spaet]
          exact hm true true
        · rw [aus_spaet]
          exact hm false true
        · simp only [aus_spaet]
          exact hm true true
      simp [inFrist, hle, hj, rechtzeitig_nein_wenn_spaet_lt _ _ (ende_frueh_le_spaet _ k ende.toTag) (Nat.lt_of_le_of_lt hz hs)]

/-- Beispiele. Letzter Tag Mittwoch, 30. 9. 2026: an diesem Tag nicht verjährt, am 1. 10. verjährt, bei behaupteter Hemmung `offen`. Letzter Tag
    Sonntag, 31. 12. 2028: am Dienstag, 2. 1. 2029, nicht verjährt (Neujahr ist frei), am 3. 1. verjährt. Letzter Tag Samstag, 28. 2. 2026: am Montag,
    2. 3., nicht verjährt, am 3. 3. verjährt. Letzter Tag Karfreitag, 26. 3. 2027: am Dienstag nach Ostern `offen`, am Mittwoch verjährt. Letzter Tag
    30. 9. 1998: am 4. 10. `offen`, am 5. 10. verjährt. -/
theorem klagefrist_beispiele :
    verjaehrtBeiKlage (argKalender .offen) ⟨2023, 9, 30⟩ ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2023, 9, 30⟩ ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2023, 9, 30⟩ ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ true = .offen ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2025, 12, 31⟩ ⟨2028, 12, 31⟩ ⟨2029, 1, 2⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2025, 12, 31⟩ ⟨2028, 12, 31⟩ ⟨2029, 1, 3⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2023, 2, 28⟩ ⟨2026, 2, 28⟩ ⟨2026, 3, 2⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2023, 2, 28⟩ ⟨2026, 2, 28⟩ ⟨2026, 3, 3⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 26⟩ ⟨2027, 3, 30⟩ false = .offen ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 26⟩ ⟨2027, 3, 31⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨1995, 9, 30⟩ ⟨1998, 9, 30⟩ ⟨1998, 10, 4⟩ false = .offen ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨1995, 9, 30⟩ ⟨1998, 9, 30⟩ ⟨1998, 10, 5⟩ false = .ja := by
  decide +kernel

/-- Beispiele zu § 2 1. COVID-19-JuBG, Frist von drei Jahren. Ende am Freitag, 20. 3. 2020: am 21. 3. verjährt. Ende am Samstag, 21. 3.: am Montag,
    23. 3., nicht verjährt, vom 24. 3. bis 30. 4. `offen`, am 1. 5. verjährt. Ende am Sonntag, 22. 3.: 40 Tage länger, der 1. 5. ist frei, also am
    Montag, 4. 5., nicht verjährt, am 5. 5. verjährt. Beginn am 31. 3. 2020: 30 Tage länger, statt 31. 3. bis Sonntag, 30. 4. 2023, der 1. 5. ist
    frei, also am 2. 5. nicht verjährt, am 3. 5. verjährt. Frist von einem Jahr mit Beginn am 29. 4. 2020: ein Tag länger, also bis Freitag, 30. 4. 2021;
    mit Beginn am 30. 4. 2020 keine Verlängerung, das Ende ist derselbe Tag. -/
theorem klage_covid_beispiele :
    verjaehrtBeiKlage (argKalender .offen) ⟨2017, 3, 20⟩ ⟨2020, 3, 20⟩ ⟨2020, 3, 21⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2017, 3, 21⟩ ⟨2020, 3, 21⟩ ⟨2020, 3, 23⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2017, 3, 21⟩ ⟨2020, 3, 21⟩ ⟨2020, 3, 24⟩ false = .offen ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2017, 3, 21⟩ ⟨2020, 3, 21⟩ ⟨2020, 4, 30⟩ false = .offen ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2017, 3, 21⟩ ⟨2020, 3, 21⟩ ⟨2020, 5, 1⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2017, 3, 22⟩ ⟨2020, 3, 22⟩ ⟨2020, 5, 4⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2017, 3, 22⟩ ⟨2020, 3, 22⟩ ⟨2020, 5, 5⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2020, 3, 31⟩ ⟨2023, 3, 31⟩ ⟨2023, 5, 2⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2020, 3, 31⟩ ⟨2023, 3, 31⟩ ⟨2023, 5, 3⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2020, 4, 29⟩ ⟨2021, 4, 29⟩ ⟨2021, 4, 30⟩ false = .nein ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2020, 4, 29⟩ ⟨2021, 4, 29⟩ ⟨2021, 5, 1⟩ false = .ja ∧
    verjaehrtBeiKlage (argKalender .offen) ⟨2020, 4, 30⟩ ⟨2021, 4, 30⟩ ⟨2021, 5, 1⟩ false = .ja := by
  decide +kernel

end AustrianLawLean.ABGB.VerjaehrungKlage
