import AustrianLawLean.FlugAbgG.Abgabe

/-!
# Flugabgabe: Allaussagen zu Tarif, Fassungswechsel und Abgabe (§§ 4, 5, 16 Abs 7 FlugAbgG)

Dieses Modul beweist Aussagen über `FlugAbgG.Abgabe` für **alle** Eingaben (Entfernung, Zone, Passagierlisten, Daten), wo das Ausgangsmodul einzelne Werte
prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Dokumentnummern (`NOR40225646`, `NOR40191827`, `NOR40225648`) und Fassungsdatum
(geltende Fassung 7. Dezember 2026) stehen im Kopf von `FlugAbgG.Abgabe`.

Alle Sätze gelten für das **Modell**; was ein Satz über das Gesetz sagt, steht in seinem Docstring. Daten sind wie dort `Jahr * 10000 + Monat * 100 + Tag`; die Sätze
über Daten gelten für alle Zahlen, nicht nur für gültige Kalendertage (für gültige Tage stimmt die Ordnung der Zahlen mit der Zeitfolge überein).

## Befunde

* **Mit der Entfernung nie teurer (`betrag_neu_fallend_in_entfernung`):** In der geltenden Fassung (`Fassung.ab2020`; sie gilt nach § 16 Abs 7 nicht für Abflüge, denen ein Rechtsgeschäft vor dem 1. September 2020 zugrunde liegt) ist der Tarif je Passagier in der Entfernung nicht steigend (schwach monoton, eine Stufe bei 350 km): 30 Euro unter 350 km,
  12 Euro ab 350 km (`betrag_neu_gdw`), unabhängig von der Zone. Das folgt aus § 5 Abs 1 und 2 FlugAbgG in der geltenden Fassung (Abs 2 „weniger als 350 km“) und ist eine
  Eigenschaft des Wortlauts, keine Lesart; beide Seiten der Grenze: 349 999 m und 350 000 m (Beispiel unten).
* **Wann die Neufassung billiger ist (`neu_billiger_gdw`):** Für denselben Flug ist der Tarif seit 1. September 2020 genau dann niedriger als nach der Staffel bis 31. August 2020, wenn
  die Zone die Langstrecke ist und die Entfernung mindestens 350 km beträgt. Annahme: Die Zone der Anlage 1 und 2 ist Eingabe und für die alte Fassung richtig bestimmt.
* **Welche Fassung gilt (`fassungFuer_frueher_gdw`, `fassungFuer_bis2020_gdw`, `fassungFuer_ab2020_gdw`, `fassungFuer_monoton`):** Die drei Fassungen sind eine vollständige Einteilung nach
  Abflugdatum und Rechtsgeschäft (§ 16 Abs 7 Satz 3 und 4; die Grenze 1. Jänner 2018 stammt aus dem Modell von `fassungFuer`, § 16 Abs 5, der hier nicht zitiert ist); mit festem Rechtsgeschäft geht die Fassung mit dem Abflugdatum nie zurück. Ein Rechtsgeschäft ab 1. September 2020 ändert nichts
  (`rechtsgeschaeft_ab_2020_ohne_wirkung`), eines vor diesem Tag hält die alte Fassung für jeden späteren Abflug am Leben (`altes_rechtsgeschaeft_haelt_alt`; Lesart zum Wortlaut „in Fällen,
  in denen einem Abflug nach dem 31. August 2020 ein Rechtsgeschäft zu Grunde liegt“: das Modell prüft nicht, ob das Rechtsgeschäft zeitlich vor dem Abflug liegt).
* **Abgabe eines Abflugs (`abgabe_gdw_pflichtig`, `abgabe_nicht_pflichtig_null`, `abgabe_neu_grenzen`):** Für die nicht modellierte Fassung vor 2018 ist das Ergebnis `none`; sonst ist die Abgabe
  Tarif mal Zahl der nicht befreiten Personen, wenn der Abflug abgabepflichtig ist, und sonst 0. In der geltenden Fassung (`.ab2020`) liegt sie bei Pflicht zwischen 12 Euro und 30 Euro je zahlendem
  Passagier (nicht für Abflüge mit altem Rechtsgeschäft, die nach der Staffel zahlen, auch weniger). Die Umsatzsteuer ist nicht gesondert modelliert (§ 5 Abs 3: Lesart, Annahme (5) in `FlugAbgG.Abgabe`). Das Ergebnis `none` für die Fassung vor 2018 zeigt hier kein Satz, nur ein Beispiel in `FlugAbgG.Abgabe`.
* **Additivität (`abgabe_append`):** Teilt man die Passagiere eines Abflugs in zwei Listen, ist die Abgabe die Summe der beiden Abgaben (gleicher Tarif, gleicher Abflug).

## Nicht modelliert

Dieselben Punkte wie in `FlugAbgG.Abgabe` (Zwischenlandung im Einzelnen, Rundflüge, Rundung der Großkreisentfernung, Fassungen vor 2018). Rechtsprechung: keine
(Abfrage im Kopf von `FlugAbgG.Abgabe`), daher kein Rechtsprechungssatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 16 Abs 7 FlugAbgG, Allaussagen (Tarif fällt mit der Entfernung, Neufassung billiger genau auf der Langstrecke, Fassungswechsel, Abgabe je Passagier) | `betrag_neu_fallend_in_entfernung`, `neu_billiger_gdw`, `fassungFuer_monoton`, `abgabe_append`

namespace AustrianLawLean.FlugAbgG.Abgabe

/-! ## Tarif (§ 5) -/

/-- § 5 Abs 1 und 2 (geltende Fassung): Der Tarif ist 30 Euro genau bei einer Entfernung unter 350 km, sonst 12 Euro; für jede Zone und jede Entfernung. -/
theorem betrag_neu_gdw (z : Zone) (e : Nat) :
    (betrag .ab2020 z e = some 3000 ↔ e < kurzstreckeMeter) ∧ (betrag .ab2020 z e = some 1200 ↔ kurzstreckeMeter ≤ e) := by
  unfold betrag
  by_cases h : e < kurzstreckeMeter
  · simp [h]
  · simp [h, Nat.not_lt.mp h]

/-- Der Tarif seit 1. September 2020 hängt nicht von der Zone ab (§ 5 Abs 1 und 2 nennen keine Zone). -/
theorem betrag_neu_zonenfrei (z z' : Zone) (e : Nat) : betrag .ab2020 z e = betrag .ab2020 z' e := rfl

/-- Der Tarif der Staffel bis 31. August 2020 hängt nicht von der Entfernung ab (§ 5 Abs 1 alte Fassung nennt nur die Zone). -/
theorem betrag_alt_entfernungsfrei (z : Zone) (e e' : Nat) : betrag .bis2020 z e = betrag .bis2020 z e' := rfl

/-- Mit der Entfernung nie teurer (schwach monoton): In der geltenden Fassung `.ab2020` ist der Tarif je Passagier in der Entfernung nicht steigend. Das ist eine Eigenschaft des Wortlauts („weniger als 350 km“ kostet mehr); für Abflüge mit Rechtsgeschäft vor dem 1. September 2020 gilt die Staffel (`fassungFuer`). -/
theorem betrag_neu_fallend_in_entfernung (z : Zone) (e e' : Nat) (h : e ≤ e') :
    ∀ b b', betrag .ab2020 z e = some b → betrag .ab2020 z e' = some b' → b' ≤ b := by
  intro b b' hb hb'
  unfold betrag at hb hb'
  by_cases h1 : e < kurzstreckeMeter <;> by_cases h2 : e' < kurzstreckeMeter <;> simp [h1, h2] at hb hb' <;> omega

/-- Beide Seiten der Grenze: 349 999 m kosten 30 Euro, 350 000 m und mehr 12 Euro; die weitere Strecke ist billiger. -/
example : betrag .ab2020 .kurz 349999 = some 3000 ∧ betrag .ab2020 .kurz 350000 = some 1200 ∧ betrag .ab2020 .lang 20000000 = some 1200 := by decide

/-- Die Neufassung ist für denselben Flug genau dann billiger als die Staffel bis 31. August 2020, wenn die Zone die Langstrecke ist und die Entfernung mindestens 350 km beträgt
(Annahme: die Zone der Anlagen 1 und 2 ist richtig bestimmt). -/
theorem neu_billiger_gdw (z : Zone) (e : Nat) :
    ∀ a n, betrag .bis2020 z e = some a → betrag .ab2020 z e = some n → (n < a ↔ (z = .lang ∧ kurzstreckeMeter ≤ e)) := by
  intro a n ha hn
  unfold betrag at ha hn
  by_cases h : e < kurzstreckeMeter <;> cases z <;> simp [h] at ha hn <;> subst ha <;> subst hn <;> simp [kurzstreckeMeter] at * <;> omega

/-- Beispiele zu `neu_billiger_gdw` (auch die Zonen `.kurz` und `.mittel` an beiden Seiten der Grenze): Kurz und Mittel sind nie billiger; Langstrecke ab 350 km billiger (12 statt 17,50), Langstrecke unter 350 km teurer (30 statt 17,50), Mittelstrecke ab 350 km teurer (12 statt 7,50). -/
example : betrag .ab2020 .kurz 349999 = some 3000 ∧ betrag .bis2020 .kurz 349999 = some 350 ∧ betrag .ab2020 .kurz 350000 = some 1200 ∧
    betrag .ab2020 .mittel 349999 = some 3000 ∧ betrag .ab2020 .lang 350000 = some 1200 ∧ betrag .bis2020 .lang 350000 = some 1750 ∧
    betrag .ab2020 .lang 349999 = some 3000 ∧ betrag .ab2020 .mittel 350000 = some 1200 ∧ betrag .bis2020 .mittel 350000 = some 750 := by decide

/-! ## Fassungswechsel (§ 16 Abs 7) -/

/-- Die Fassung vor 2018 gilt genau für Abflüge vor dem 1. Jänner 2018, gleich welches Rechtsgeschäft zugrunde liegt. -/
theorem fassungFuer_frueher_gdw (a : Nat) (r : Option Nat) : fassungFuer a r = .frueher ↔ a < 20180101 := by
  rcases r with _ | g <;> by_cases h1 : a < 20180101 <;> by_cases h2 : a ≤ 20200831 <;> (try by_cases hg : g < 20200901) <;>
    simp [fassungFuer, datum, *] <;> omega

/-- Die Fassung bis 31. August 2020 gilt genau für Abflüge ab 1. Jänner 2018, die bis zu diesem Tag erfolgen oder denen ein Rechtsgeschäft vor dem 1. September 2020 zugrunde liegt (§ 16 Abs 7 Satz 3 und 4). -/
theorem fassungFuer_bis2020_gdw (a : Nat) (r : Option Nat) :
    fassungFuer a r = .bis2020 ↔ (20180101 ≤ a ∧ (a ≤ 20200831 ∨ ∃ g, r = some g ∧ g < 20200901)) := by
  rcases r with _ | g <;> by_cases h1 : a < 20180101 <;> by_cases h2 : a ≤ 20200831 <;> (try by_cases hg : g < 20200901) <;>
    simp [fassungFuer, datum, *] <;> omega

/-- Die geltende Fassung gilt genau für Abflüge nach dem 31. August 2020 ohne Rechtsgeschäft oder mit einem Rechtsgeschäft ab 1. September 2020. -/
theorem fassungFuer_ab2020_gdw (a : Nat) (r : Option Nat) :
    fassungFuer a r = .ab2020 ↔ (20200831 < a ∧ (r = none ∨ ∃ g, r = some g ∧ 20200901 ≤ g)) := by
  rcases r with _ | g <;> by_cases h1 : a < 20180101 <;> by_cases h2 : a ≤ 20200831 <;> (try by_cases hg : g < 20200901) <;>
    simp [fassungFuer, datum, *] <;> omega

/-- Reihenfolge der Fassungen (alt vor neu), für die Monotonie. -/
def rang : Fassung → Nat
  | .frueher => 0
  | .bis2020 => 1
  | .ab2020 => 2

/-- Mit festem Rechtsgeschäft geht die Fassung mit dem Abflugdatum nie zurück: später abfliegen heißt nie eine ältere Fassung. -/
theorem fassungFuer_monoton (a a' : Nat) (r : Option Nat) (h : a ≤ a') : rang (fassungFuer a r) ≤ rang (fassungFuer a' r) := by
  rcases r with _ | g <;> by_cases h1 : a < 20180101 <;> by_cases h2 : a ≤ 20200831 <;> by_cases h3 : a' < 20180101 <;> by_cases h4 : a' ≤ 20200831 <;>
    (try by_cases hg : g < 20200901) <;> simp [fassungFuer, datum, rang, *] <;> omega

/-- Ein Rechtsgeschäft ab 1. September 2020 ändert nichts: Die Fassung ist dieselbe wie ohne Rechtsgeschäft. -/
theorem rechtsgeschaeft_ab_2020_ohne_wirkung (a g : Nat) (h : 20200901 ≤ g) : fassungFuer a (some g) = fassungFuer a none := by
  by_cases h1 : a < 20180101 <;> by_cases h2 : a ≤ 20200831 <;> simp [fassungFuer, datum, h1, h2, Nat.not_lt.mpr h] <;> omega

/-- Ein Rechtsgeschäft vor dem 1. September 2020 hält die alte Fassung für jeden Abflug ab 1. Jänner 2018 am Leben, auch lange nach dem 31. August 2020. Lesart: Das Modell
prüft nicht, ob das Rechtsgeschäft vor dem Abflug liegt. -/
theorem altes_rechtsgeschaeft_haelt_alt (a g : Nat) (ha : 20180101 ≤ a) (hg : g < 20200901) : fassungFuer a (some g) = .bis2020 :=
  (fassungFuer_bis2020_gdw a (some g)).2 ⟨ha, Or.inr ⟨g, rfl, hg⟩⟩

/-- Beispiele zu den Fassungen: ein Abflug im Jahr 2030 mit Ticket vom 31. August 2020 zahlt noch nach der Staffel, mit Ticket vom 1. September 2020 nach dem geltenden Tarif; mit dem Ticket
vom 15. August 2020 gilt für den Abflug am 31. August 2020 selbst ebenfalls die alte Fassung. -/
example : fassungFuer (datum 2020 9 1) (some (datum 2020 8 31)) = .bis2020 ∧ fassungFuer (datum 2030 6 1) (some (datum 2020 8 31)) = .bis2020 ∧ fassungFuer (datum 2030 6 1) (some (datum 2020 9 1)) = .ab2020 ∧
    fassungFuer (datum 2020 8 31) (some (datum 2020 8 15)) = .bis2020 := by decide

/-! ## Abgabe (§ 4) -/

/-- Die Zahl der Personen, die nicht befreit sind. -/
def zahlende (ps : List Person) : Nat := (ps.filter (fun p => !personBefreit p)).length

/-- Die Zahl der zahlenden Personen ist höchstens die Zahl aller Personen an Bord. -/
theorem zahlende_le (ps : List Person) : zahlende ps ≤ ps.length := List.length_filter_le _ _

/-- Ist der Abflug nicht abgabepflichtig (kein inländischer Flughafen, kein Mineralöl oder eine Befreiung nach § 3 Z 3, 4, 6, 7, 8), ist die Abgabe 0, für jede Fassung ab 2018. -/
theorem abgabe_nicht_pflichtig_null (f : Fassung) (z : Zone) (e : Nat) (a : Abflug) (ps : List Person) (h : abgabepflichtig a = false) (hf : f ≠ .frueher) :
    abgabe f z e a ps = some 0 := by
  cases f
  · exact absurd rfl hf
  · simp [abgabe, betrag, h]
  · simp [abgabe, betrag, h]

/-- Implikation (kein „genau dann“): Ist der Abflug abgabepflichtig, ist die Abgabe der Tarif mal die Zahl der nicht befreiten Personen (§ 4: Lage des Zielflugplatzes und Zahl der beförderten Passagiere). -/
theorem abgabe_gdw_pflichtig (f : Fassung) (z : Zone) (e : Nat) (a : Abflug) (ps : List Person) (b : Nat) (hb : betrag f z e = some b) (h : abgabepflichtig a = true) :
    abgabe f z e a ps = some (b * zahlende ps) := by
  simp [abgabe, hb, h, zahlende]

/-- In der geltenden Fassung `.ab2020` liegt die Abgabe eines abgabepflichtigen Abflugs zwischen 12 Euro je zahlendem Passagier und 30 Euro je zahlendem Passagier. -/
theorem abgabe_neu_grenzen (z : Zone) (e : Nat) (a : Abflug) (ps : List Person) (h : abgabepflichtig a = true) :
    ∃ x, abgabe .ab2020 z e a ps = some x ∧ 1200 * zahlende ps ≤ x ∧ x ≤ 3000 * zahlende ps := by
  by_cases hk : e < kurzstreckeMeter
  · exact ⟨3000 * zahlende ps, abgabe_gdw_pflichtig _ _ _ _ _ 3000 ((betrag_neu_gdw z e).1.2 hk) h, Nat.mul_le_mul_right _ (by omega), Nat.le_refl _⟩
  · exact ⟨1200 * zahlende ps, abgabe_gdw_pflichtig _ _ _ _ _ 1200 ((betrag_neu_gdw z e).2.2 (Nat.not_lt.mp hk)) h, Nat.le_refl _, Nat.mul_le_mul_right _ (by omega)⟩

/-- Additivität: Teilt man die Personen eines Abflugs in zwei Listen, ist die Abgabe der ganzen Liste die Summe der Abgaben der Teile (gleicher Tarif, gleicher Abflug). -/
theorem abgabe_append (f : Fassung) (z : Zone) (e : Nat) (a : Abflug) (ps qs : List Person) :
    ∀ x y, abgabe f z e a ps = some x → abgabe f z e a qs = some y → abgabe f z e a (ps ++ qs) = some (x + y) := by
  intro x y hx hy
  unfold abgabe at hx hy ⊢
  cases hb : betrag f z e with
  | none => simp [hb] at hx
  | some b =>
    simp only [hb, Option.some.injEq] at hx hy ⊢
    subst hx
    subst hy
    by_cases ha : abgabepflichtig a = true
    · simp [ha, List.filter_append, Nat.mul_add]
    · simp [ha]

/-- Beispiele: Das Beispiel `personenBeispiel` hat 88 zahlende Personen (88 mal 12 Euro bei 1 000 km, 88 mal 30 Euro bei 300 km); in zwei Hälften geteilt ergibt die Summe dasselbe. -/
example : abgabe .ab2020 .lang 349999 linienflug personenBeispiel = some (3000 * 88) ∧ abgabe .ab2020 .lang 350000 linienflug personenBeispiel = some (1200 * 88) ∧
    zahlende personenBeispiel = 88 ∧ abgabe .ab2020 .lang 1000000 linienflug (personenBeispiel.take 50) = some 60000 ∧
    abgabe .ab2020 .lang 1000000 linienflug (personenBeispiel.drop 50) = some 45600 ∧
    abgabe .ab2020 .lang 1000000 linienflug (personenBeispiel.take 50 ++ personenBeispiel.drop 50) = some 105600 ∧
    abgabe .ab2020 .lang 300000 linienflug personenBeispiel = some (3000 * 88) := by decide

end AustrianLawLean.FlugAbgG.Abgabe
