import AustrianLawLean.FSGGV.Sehen

/-!
# Sehvermögen (FSG-GV §§ 7, 8): die Sätze für alle Eingaben

Fassung: wie `AustrianLawLean.FSGGV.Sehen` (RIS, geltende Fassung am 10. Dezember 2026; § 7 `NOR40216795`, § 8 `NOR40131378`).
Dieses Modul ändert keine Definition von `Sehen`; es beweist, was dort nur an einzelnen Werten mit `decide` geprüft ist.

Quellen: § 7 Abs 2 FSG-GV: „Das im § 6 Abs. 1 Z 6 angeführte mangelhafte Sehvermögen liegt vor, wenn nicht erreicht wird 1. ein Visus mit oder ohne Korrektur a) für das Lenken von Kraftfahrzeugen der
Gruppe 1 beim beidäugigen Sehen von mindestens 0,5 b) für das Lenken von Kraftfahrzeugen der Gruppe 2 von mindestens 0,8 auf einem Auge und von mindestens 0,1 auf dem anderen“. § 8 Abs 3 FSG-GV: „Eine
Lenkberechtigung der Gruppe 2 darf in keinem Fall einer Gesichtsfeldeinschränkung erteilt oder belassen werden.“ § 8 Abs 4 FSG-GV: „Für einen Zeitraum von sechs Monaten nach Eintritt der Einäugigkeit darf jedenfalls
keine Lenkberechtigung erteilt oder belassen werden.“

## Befunde

* **Mehr Sehschärfe schadet nie** (`visus_monoton`): Genügt ein Visus, genügt auch jeder bessere, für jede Gruppe und alle drei Messwerte (Gesetzeswortlaut „mindestens“; Satz über das Modell).
* **Mehr Gesichtsfeld schadet nie** (`gesichtsfeld_monoton`; ein zentraler Ausfall darf dabei nicht neu hinzukommen), und was Gruppe 2 genügt, genügt Gruppe 1 (`gesichtsfeld_gruppe2_genuegt_gruppe1`); die Gruppe-2-Grenzen liegen in jedem der drei Maße über denen der Gruppe 1.
* **Beim Gesichtsfeld gibt es bei Gruppe 2 nie eine Ausnahme** (`gesichtsfeldTeil_gruppe2`) und ein genügendes Gesichtsfeld ist genau der Teil »erfüllt« (`gesichtsfeldTeil_erfuellt_gdw`), für alle Messwerte, nicht nur an den Beispielen von `gesichtsfeld_teil_gruppen`.
* **Gläser:** die Grenzen sind spiegelsymmetrisch (rechtes und linkes Auge vertauschbar, `glaeserInnerhalb_tauschen`) und bleiben gleich, wenn **alle vier Vorzeichen zugleich** umgekehrt werden (`glaeserInnerhalb_negieren`); einzeln lassen sich Vorzeichen nicht umkehren, weil die Differenz zwischen den Augen zählt (+2 D rechts und +2 D links genügt, -2 D rechts und +2 D links nicht: Differenz 4 D).
* **Bedenken schließen aus, in jedem Fall** (`korrekturGruppe2_nein`): Sind Bedenken auf Grund der bisherigen Verwendung von Sehbehelfen festgestellt, ist § 8 Abs 2 nie erfüllt, gleich welche Alternative vorliegt; ohne Bedenken genügt mindestens eine der drei Alternativen (`korrekturGruppe2_ja_gdw`).
* **Einäugigkeit:** Ist sie festgestellt, ist der Teil nie »erfüllt« (`einaeugigTeil_ja_nicht_erfuellt`); ist der Teil für Gruppe 2 »unter Bedingungen«, ist er es bei gleichen Messwerten auch für Gruppe 1 (`einaeugigTeil_gruppe2_hoechstens_gruppe1`; nur diese Richtung); innerhalb der Wartefrist nie erteilbar für beide Gruppen (`einaeugigTeil_wartefrist`).
* **Die Sechs-Monate-Frist ist 182 bis 185 Tage bis zum frühesten Erteilungstag** (`einaeugigkeit_frueheste_tage`, aus `Datum.monate_laenge`): Die sechs Monate selbst sind 181 bis 184 Tage, der Folgetag einen mehr.
  Darum ist die Wartefrist nach 185 Tagen jedenfalls, nach höchstens 181 Tagen nie abgelaufen (`wartefrist_abgelaufen_gdw`, `wartefrist_jedenfalls`, `wartefrist_nie_vor`), und sie bleibt abgelaufen (`wartefrist_mono`).
  Alles unter der **Lesart** von `Sehen.einaeugigkeitFruehestens` (Monatsfrist nach § 32 AVG, § 903 ABGB; im Gesetz steht nichts über die Berechnung), und für gültige Daten ab dem Jahr 1600 (Bereich von `Datum.toTag`).

## Nicht modelliert

Was in `Sehen` nicht modelliert ist (§ 7 Abs 1, § 8 Abs 1, 6, 7, Ausnahmen des Abs 3 Satz 3 und 4), bleibt es. Keine Aussage über die Auslegung durch Gerichte; die Rechtsprechung steht im Kopf von `Sehen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8 FSG-GV: Sätze für alle Eingaben zu `FSGGV/Sehen` (Monotonie von Visus und Gesichtsfeld, Gruppe 2 strenger, Wartefrist nach Einäugigkeit 182 bis 185 Tage) | `visus_monoton`, `gesichtsfeld_gruppe2_genuegt_gruppe1`, `einaeugigkeit_frueheste_tage`, `wartefrist_abgelaufen_gdw`, `korrekturGruppe2_ja_gdw`

namespace AustrianLawLean.FSGGV.SehenAllgemein

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSGGV.Eignung (Gruppe Teil)
open AustrianLawLean.FSGGV.Sehen

/-! ## Visus und Gesichtsfeld -/

/-- § 7 Abs 2 Z 1: Ein besserer Visus (in jedem der drei Messwerte) genügt, wenn der schlechtere genügt. Satz über das Modell („mindestens“). -/
theorem visus_monoton (g : Gruppe) (b b' e e' s s' : Nat) (hb : b ≤ b') (he : e ≤ e') (hs : s ≤ s')
    (h : visusGenuegt g b e s = true) : visusGenuegt g b' e' s' = true := by
  cases g <;> simp only [visusGenuegt, Bool.and_eq_true, decide_eq_true_eq] at h ⊢ <;> omega

/-- Beispiel zu `visus_monoton`: Gruppe 2 mit 0,8 und 0,1 genügt, also auch mit 1,0 und 0,5. -/
example : visusGenuegt .zwei 0 100 50 = true :=
  visus_monoton .zwei 0 0 80 100 10 50 (by decide) (by decide) (by decide) (by decide)

/-- § 7 Abs 2 Z 2: Ein größeres Gesichtsfeld genügt, wenn das kleinere genügt; ein zentraler Ausfall wird nur besser, wenn er entfällt. -/
theorem gesichtsfeld_monoton (g : Gruppe) (f f' : Gesichtsfeld) (hh : f.horizontal ≤ f'.horizontal)
    (hr : f.rechtsLinks ≤ f'.rechtsLinks) (ho : f.obenUnten ≤ f'.obenUnten)
    (hz : f'.zentralerAusfall = true → f.zentralerAusfall = true)
    (h : gesichtsfeldGenuegt g f = true) : gesichtsfeldGenuegt g f' = true := by
  cases hzf : f'.zentralerAusfall
  · cases g <;> simp only [gesichtsfeldGenuegt, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at h ⊢ <;>
      simp [hzf] <;> omega
  · have := hz hzf
    cases g <;> simp [gesichtsfeldGenuegt, this] at h

/-- Beispiel zu `gesichtsfeld_monoton`: 120/50/20 Grad genügt Gruppe 1; ein Feld mit 130/60/25 Grad genügt auch. -/
example : gesichtsfeldGenuegt .eins ⟨130, 60, 25, false⟩ = true :=
  gesichtsfeld_monoton .eins ⟨120, 50, 20, false⟩ _ (by decide) (by decide) (by decide) (by decide) (by decide)

/-- § 7 Abs 2 Z 2 lit a und b: Genügt ein Gesichtsfeld den Anforderungen der Gruppe 2, genügt es auch denen der Gruppe 1 (160/70/30 gegen 120/50/20 Grad, beide ohne zentralen Ausfall). -/
theorem gesichtsfeld_gruppe2_genuegt_gruppe1 (f : Gesichtsfeld) (h : gesichtsfeldGenuegt .zwei f = true) :
    gesichtsfeldGenuegt .eins f = true := by
  simp only [gesichtsfeldGenuegt, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  exact ⟨⟨⟨by omega, by omega⟩, by omega⟩, h4⟩

/-- Die Umkehrung gilt nicht: 120/50/20 Grad genügt Gruppe 1, aber nicht Gruppe 2. -/
example : gesichtsfeldGenuegt .eins ⟨120, 50, 20, false⟩ = true ∧ gesichtsfeldGenuegt .zwei ⟨120, 50, 20, false⟩ = false := by
  decide

/-- § 8 Abs 3 Satz 6 (Gruppe 2 „in keinem Fall“): Für Gruppe 2 ist `gesichtsfeldTeil` nie `unterBedingungen` und nie `offen`, gleich welche Wertung zum Überlappen vorliegt. -/
theorem gesichtsfeldTeil_gruppe2 (f : Gesichtsfeld) (w : Wertung) :
    gesichtsfeldTeil .zwei f w = .erfuellt ∨ gesichtsfeldTeil .zwei f w = .nichtErfuellt := by
  unfold gesichtsfeldTeil
  cases gesichtsfeldGenuegt .zwei f <;> simp

/-- Beispiel zu `gesichtsfeldTeil_gruppe2`: Gruppe 2 mit 100/70/30 Grad ist nie ausnahmsweise erteilbar, auch nicht bei `.nein` oder `.offen` zum Überlappen. -/
example : gesichtsfeldTeil .zwei ⟨100, 70, 30, false⟩ .nein = .nichtErfuellt ∧
    gesichtsfeldTeil .zwei ⟨100, 70, 30, false⟩ .offen = .nichtErfuellt := by
  decide

/-- Beispiel zu `gesichtsfeld_gruppe2_genuegt_gruppe1` (positiv): 160/70/30 Grad genügt Gruppe 2 und damit Gruppe 1. -/
example : gesichtsfeldGenuegt .zwei ⟨160, 70, 30, false⟩ = true ∧ gesichtsfeldGenuegt .eins ⟨160, 70, 30, false⟩ = true := by
  decide

/-- § 8 Abs 3: Der Teil ist genau dann »erfüllt«, wenn das Gesichtsfeld nach § 7 Abs 2 Z 2 genügt; die Wertung zum Überlappen ändert daran nichts. -/
theorem gesichtsfeldTeil_erfuellt_gdw (g : Gruppe) (f : Gesichtsfeld) (w : Wertung) :
    gesichtsfeldTeil g f w = .erfuellt ↔ gesichtsfeldGenuegt g f = true := by
  unfold gesichtsfeldTeil
  cases hg : gesichtsfeldGenuegt g f <;> cases g <;> cases w <;> simp

/-- Beispiel zu `gesichtsfeldTeil_erfuellt_gdw`: Mit genügendem Gesichtsfeld ist der Teil erfüllt, mit 119 statt 120 Grad (Gruppe 1, `.nein`) nicht. -/
example : gesichtsfeldTeil .eins ⟨120, 50, 20, false⟩ .nein = .erfuellt ∧
    gesichtsfeldTeil .eins ⟨119, 50, 20, false⟩ .nein ≠ .erfuellt := by
  decide

/-! ## Gläser (§ 8 Abs 2) -/

/-- § 8 Abs 2 Z 1: Rechtes und linkes Auge sind vertauschbar. -/
theorem glaeserInnerhalb_tauschen (a b c d : Int) :
    glaeserInnerhalb ⟨a, b, c, d⟩ = glaeserInnerhalb ⟨b, a, d, c⟩ := by
  have h : (a - b).natAbs = (b - a).natAbs := by omega
  unfold glaeserInnerhalb betrag
  simp only [h, Bool.and_comm, Bool.and_left_comm]

/-- Alle Vorzeichen auf einmal umgekehrt (Kurzsichtigkeit gegen Weitsichtigkeit) ändert nichts: § 8 Abs 2 Z 1 nennt „+8 oder -8“ und „± 2“. -/
theorem glaeserInnerhalb_negieren (a b c d : Int) :
    glaeserInnerhalb ⟨-a, -b, -c, -d⟩ = glaeserInnerhalb ⟨a, b, c, d⟩ := by
  unfold glaeserInnerhalb betrag
  have h1 : (-a).natAbs = a.natAbs := by omega
  have h2 : (-b).natAbs = b.natAbs := by omega
  have h3 : (-c).natAbs = c.natAbs := by omega
  have h4 : (-d).natAbs = d.natAbs := by omega
  have h5 : (-a - -b).natAbs = (a - b).natAbs := by omega
  simp only [h1, h2, h3, h4, h5]

/-- Beispiel zu `glaeserInnerhalb_tauschen` und `glaeserInnerhalb_negieren`: rechts +8 D, links +6 D (Differenz 2 D) genügt; ebenso links +8 D, rechts +6 D und rechts -8 D, links -6 D (in Viertel-Dioptrien). -/
example : glaeserInnerhalb ⟨32, 24, 0, 0⟩ = true ∧ glaeserInnerhalb ⟨24, 32, 0, 0⟩ = true ∧
    glaeserInnerhalb ⟨-32, -24, 0, 0⟩ = true := by
  decide

/-- Ein einzelnes Vorzeichen lässt sich nicht umkehren (Grenze von `glaeserInnerhalb_negieren`): +2 D rechts und +2 D links genügt, -2 D rechts und +2 D links nicht (Differenz 4 D, in Viertel-Dioptrien). -/
example : glaeserInnerhalb ⟨8, 8, 0, 0⟩ = true ∧ glaeserInnerhalb ⟨-8, 8, 0, 0⟩ = false := by
  decide

/-- § 8 Abs 2: Bei festgestellten Bedenken auf Grund der bisherigen Verwendung von Sehbehelfen gilt die Eignung nie als gegeben, gleich welche der drei Alternativen vorliegt. -/
theorem korrekturGruppe2_nein (gl : Glaeser) (f k : Wertung) :
    korrekturGruppe2 .nein gl f k = .nein := by
  unfold korrekturGruppe2
  cases f <;> cases k <;> cases glaeserInnerhalb gl <;> decide

/-- § 8 Abs 2: Ohne Bedenken (`ja` bei „keine Bedenken“) gilt die Eignung genau dann als gegeben, wenn mindestens eine der drei Alternativen erfüllt ist (Gläser innerhalb der Grenzen, fachärztliche Stellungnahme oder Kontaktlinsen). -/
theorem korrekturGruppe2_ja_gdw (gl : Glaeser) (f k : Wertung) :
    korrekturGruppe2 .ja gl f k = .ja ↔ (glaeserInnerhalb gl = true ∨ f = .ja ∨ k = .ja) := by
  unfold korrekturGruppe2
  cases f <;> cases k <;> cases hg : glaeserInnerhalb gl <;> decide

/-- Beispiele zu `korrekturGruppe2_nein` und `korrekturGruppe2_ja_gdw`: Bedenken schließen aus, auch bei Gläsern innerhalb der Grenzen und Kontaktlinsen; ohne Bedenken genügen schon Kontaktlinsen. -/
example : korrekturGruppe2 .nein ⟨0, 0, 0, 0⟩ .ja .ja = .nein ∧ korrekturGruppe2 .ja ⟨40, 40, 0, 0⟩ .nein .ja = .ja ∧
    korrekturGruppe2 .ja ⟨40, 40, 0, 0⟩ .nein .nein ≠ .ja := by
  decide

/-! ## Einäugigkeit (§ 8 Abs 4) -/

/-- § 8 Abs 4: Ist die Einäugigkeit festgestellt, ist der Teil nie »erfüllt« (die Regel verlangt immer etwas: Wartefrist, Stellungnahme, Visus). -/
theorem einaeugigTeil_ja_nicht_erfuellt (g : Gruppe) (r l : Nat) (w : Bool) :
    einaeugigTeil g .ja r l w ≠ .erfuellt := by
  cases g <;> cases w <;> simp [einaeugigTeil] <;> split <;> simp

/-- § 8 Abs 4 Satz 6: Innerhalb der Sechs-Monate-Frist ist der Teil für beide Gruppen und alle Visuswerte »nicht erfüllt«. -/
theorem einaeugigTeil_wartefrist (g : Gruppe) (r l : Nat) :
    einaeugigTeil g .ja r l false = .nichtErfuellt := by
  cases g <;> simp [einaeugigTeil]

/-- § 8 Abs 4 Satz 1 und 2: Ist der Teil für Gruppe 2 »unter Bedingungen«, ist er es für Gruppe 1 auch (bei gleichen Messwerten). Nur diese Richtung ist bewiesen, keine Ordnung über alle Ausgänge von `Teil`. -/
theorem einaeugigTeil_gruppe2_hoechstens_gruppe1 (e : Wertung) (r l : Nat) (w : Bool)
    (h : einaeugigTeil .zwei e r l w = .unterBedingungen) : einaeugigTeil .eins e r l w = .unterBedingungen := by
  cases e <;> cases w <;> simp [einaeugigTeil] at h ⊢

/-- Beispiel zu `einaeugigTeil_ja_nicht_erfuellt` und `einaeugigTeil_wartefrist`: Innerhalb der Frist ist der Teil für beide Gruppen nicht erfüllt, auch bei bestem Visus. -/
example : einaeugigTeil .eins .ja 100 100 false = .nichtErfuellt ∧ einaeugigTeil .zwei .ja 100 100 false = .nichtErfuellt ∧
    einaeugigTeil .zwei .ja 100 100 true ≠ .erfuellt := by
  decide

/-- Beispiel: Gruppe 1 mit Einäugigkeit nach Ablauf der Frist: unter Bedingungen; Gruppe 2 mit 0,8 auf beiden Augen ebenfalls, mit 0,16 auf dem anderen Auge nicht. -/
example : einaeugigTeil .eins .ja 100 16 true = .unterBedingungen ∧ einaeugigTeil .zwei .ja 100 80 true = .unterBedingungen ∧
    einaeugigTeil .zwei .ja 100 16 true = .nichtErfuellt := by
  decide

/-- Grenze 0,8 bei Gruppe 2 nach Ablauf der Frist (Lesart von `einaeugigTeil`: 0,8 auf beiden Augen), für jedes Auge einzeln: 0,8 rechts und links genügt, 0,79 auf einem der beiden Augen nicht (Mutationstest: die Grenze
    stand sonst nur für das linke Auge in einem Beispiel). -/
example : einaeugigTeil .zwei .ja 80 80 true = .unterBedingungen ∧ einaeugigTeil .zwei .ja 79 80 true = .nichtErfuellt ∧
    einaeugigTeil .zwei .ja 80 79 true = .nichtErfuellt ∧ einaeugigTeil .zwei .ja 100 100 true = .unterBedingungen := by
  decide

/-! ## Länge der Wartefrist nach Einäugigkeit -/

/-- (Gültige Daten ab 1600.) Das früheste Erteilungsdatum liegt 182 bis 185 Tage nach dem Eintritt: sechs Monate (`Datum.monate_laenge`: 181 bis 184 Tage, Lesart `Sehen.einaeugigkeitFruehestens`) plus den Folgetag. -/
theorem einaeugigkeit_frueheste_tage (e : Datum) (he : e.gueltig = true) (h1600 : 1600 ≤ e.jahr) :
    Datum.toTag e + 182 ≤ Datum.toTag (einaeugigkeitFruehestens e) ∧
    Datum.toTag (einaeugigkeitFruehestens e) ≤ Datum.toTag e + 185 := by
  have hk := Datum.plusMonate_klemmt e 6 he
  have hl := Datum.monate_laenge e 6 he h1600
  have hf := Datum.toTag_folgetag (Datum.plusMonate e 6) hk.1 (by
    have : 1600 ≤ (Datum.plusMonate e 6).jahr := by
      unfold Datum.plusMonate; simp only; omega
    exact this)
  unfold einaeugigkeitFruehestens
  rw [hf]
  have h1 : Datum.monateUntergrenze 6 = 181 := by decide
  have h2 : Datum.monateObergrenze 6 = 184 := by decide
  omega

/-- Beispiel: Eintritt am 31. 8. 2026: sechs Monate enden am 28. 2. 2027 (181 Tage), frühester Erteilungstag ist der 1. 3. 2027 (182 Tage); Eintritt am 1. 3. 2027: Ende am 1. 9. 2027 (184 Tage), frühester Tag der 2. 9. 2027 (185 Tage). -/
example : einaeugigkeitFruehestens ⟨2026, 8, 31⟩ = ⟨2027, 3, 1⟩ ∧
    Datum.toTag ⟨2027, 3, 1⟩ = Datum.toTag ⟨2026, 8, 31⟩ + 182 ∧
    einaeugigkeitFruehestens ⟨2027, 3, 1⟩ = ⟨2027, 9, 2⟩ ∧
    Datum.toTag ⟨2027, 9, 2⟩ = Datum.toTag ⟨2027, 3, 1⟩ + 185 := by
  decide

/-- Hilfssatz: Für gültige Daten ab 1600 ist `Datum.le` die Ordnung der Tageszahlen. -/
theorem le_gdw_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (h1600 : 1600 ≤ a.jahr)
    (h1600' : 1600 ≤ b.jahr) : Datum.le a b = true ↔ Datum.toTag a ≤ Datum.toTag b := by
  constructor
  · intro h
    rcases Nat.lt_or_ge (Datum.toTag b) (Datum.toTag a) with hlt | hge
    · have := Datum.lt_of_toTag_lt b a hb ha h1600 hlt
      have := Datum.le_eq_false_of_lt a b this
      simp_all
    · exact hge
  · intro h
    cases hl : Datum.le a b
    · exfalso
      have hb' : Datum.lt b a = true := by
        cases hh : Datum.lt b a
        · have := Datum.lt_iff_schluessel b a hb ha
          have h2 := Datum.le_iff_schluessel a b ha hb
          have : ¬ b.schluessel < a.schluessel := by
            intro hlt; rw [← this] at hlt; simp_all
          have : a.schluessel ≤ b.schluessel := by omega
          simp_all
        · rfl
      have := Datum.toTag_lt b a hb ha h1600' hb'
      omega
    · rfl

/-- Hilfssatz: Der Folgetag eines gültigen Datums ist gültig. -/
theorem folgetag_gueltig (d : Datum) (hd : d.gueltig = true) : (Datum.folgetag d).gueltig = true := by
  have hp := Datum.tageImMonat_pos d.jahr d.monat
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  unfold Datum.folgetag
  split
  · simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega
  · split
    · have := Datum.tageImMonat_pos d.jahr (d.monat + 1) (by omega) (by omega)
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega
    · have := Datum.tageImMonat_pos (d.jahr + 1) 1 (by omega) (by omega)
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega

/-- (Gültige Daten ab 1600.) § 8 Abs 4 Satz 6: Die Wartefrist ist genau dann abgelaufen, wenn die Tageszahl von `heute` die des frühesten Erteilungstages erreicht. -/
theorem wartefrist_abgelaufen_gdw (e h : Datum) (he : e.gueltig = true) (hh : h.gueltig = true)
    (he2 : 1600 ≤ e.jahr) (hh2 : 1600 ≤ h.jahr) :
    einaeugigkeitWartefristAbgelaufen e h = true ↔ Datum.toTag (einaeugigkeitFruehestens e) ≤ Datum.toTag h := by
  have hk := Datum.plusMonate_klemmt e 6 he
  have hj : 1600 ≤ (einaeugigkeitFruehestens e).jahr := by
    unfold einaeugigkeitFruehestens Datum.folgetag Datum.plusMonate
    split <;> try split
    all_goals simp only; omega
  exact le_gdw_toTag _ _ (folgetag_gueltig _ hk.1) hh hj hh2

/-- (Gültige Daten ab 1600.) Nach 185 Tagen ab dem Eintritt der Einäugigkeit ist die Wartefrist jedenfalls abgelaufen. -/
theorem wartefrist_jedenfalls (e h : Datum) (he : e.gueltig = true) (hh : h.gueltig = true)
    (he2 : 1600 ≤ e.jahr) (hh2 : 1600 ≤ h.jahr) (ht : Datum.toTag e + 185 ≤ Datum.toTag h) :
    einaeugigkeitWartefristAbgelaufen e h = true :=
  (wartefrist_abgelaufen_gdw e h he hh he2 hh2).2 (by have := einaeugigkeit_frueheste_tage e he he2; omega)

/-- (Gültige Daten ab 1600.) Bis höchstens 181 Tage nach dem Eintritt ist die Wartefrist nie abgelaufen. -/
theorem wartefrist_nie_vor (e h : Datum) (he : e.gueltig = true) (hh : h.gueltig = true)
    (he2 : 1600 ≤ e.jahr) (hh2 : 1600 ≤ h.jahr) (ht : Datum.toTag h ≤ Datum.toTag e + 181) :
    einaeugigkeitWartefristAbgelaufen e h = false := by
  cases hc : einaeugigkeitWartefristAbgelaufen e h
  · rfl
  · have := (wartefrist_abgelaufen_gdw e h he hh he2 hh2).1 hc
    have := einaeugigkeit_frueheste_tage e he he2
    omega

/-- (Gültige Daten ab 1600.) Ist die Wartefrist an einem Tag abgelaufen, bleibt sie es an jedem späteren Tag. -/
theorem wartefrist_mono (e h h' : Datum) (he : e.gueltig = true) (hh : h.gueltig = true) (hh' : h'.gueltig = true)
    (he2 : 1600 ≤ e.jahr) (hh2 : 1600 ≤ h.jahr) (hh2' : 1600 ≤ h'.jahr) (hle : Datum.toTag h ≤ Datum.toTag h')
    (ha : einaeugigkeitWartefristAbgelaufen e h = true) : einaeugigkeitWartefristAbgelaufen e h' = true := by
  have := (wartefrist_abgelaufen_gdw e h he hh he2 hh2).1 ha
  exact (wartefrist_abgelaufen_gdw e h' he hh' he2 hh2').2 (by omega)

/-- Beispiel zu `wartefrist_jedenfalls` und `wartefrist_nie_vor`: Eintritt am 31. 8. 2026; am 28. 2. 2027 (181 Tage) nie, am 1. 3. 2027 (182 Tage, der früheste Tag) ja; Eintritt am 1. 3. 2027: am 1. 9. 2027 (184 Tage) noch nicht, am 2. 9. 2027 (185 Tage) ja. -/
example : einaeugigkeitWartefristAbgelaufen ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = false ∧
    einaeugigkeitWartefristAbgelaufen ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = true ∧
    einaeugigkeitWartefristAbgelaufen ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = false ∧
    einaeugigkeitWartefristAbgelaufen ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = true := by
  decide

end AustrianLawLean.FSGGV.SehenAllgemein
