import AustrianLawLean.FSGGV.Sehen

/-!
# Sehvermögen (FSG-GV §§ 7, 8): Allaussagen statt Einzelwerte

Ergänzt `AustrianLawLean.FSGGV.Sehen`. Die Datei ändert keine Definition von `Sehen`; sie beweist für **alle** Eingaben, was dort an einzelnen Messwerten und Beispielen geprüft ist
(`visus_grenzen`, `gesichtsfeld_grenzen`, `glaeser_grenzen`, `einaeugigkeit_wartefrist` mit je einem Datum). Der Wortlaut und die Dokumentnummern der Normen stehen im Kopf von `Sehen`
(Fassung: RIS, geltende Fassung am 10. Dezember 2026, Gesetzesnummer 10012726: § 7 `NOR40216795`, § 8 `NOR40131378`); hier wird nur zitiert, was ein Satz beweist.

* § 7 Abs 2 Z 1 FSG-GV: „ein Visus mit oder ohne Korrektur a) für das Lenken von Kraftfahrzeugen der Gruppe 1 beim beidäugigen Sehen von mindestens 0,5 b) für das Lenken von Kraftfahrzeugen der
  Gruppe 2 von mindestens 0,8 auf einem Auge und von mindestens 0,1 auf dem anderen“.
* § 7 Abs 2 Z 2 FSG-GV: Gesichtsfeld der Gruppe 1 „horizontal mindestens 120 Grad, davon rechts und links mindestens 50 Grad und nach oben und unten mindestens 20 Grad und ohne Ausfall im zentralen
  Bereich von 20 Grad Radius“, der Gruppe 2 „horizontal mindestens 160 Grad, davon rechts und links mindestens 70 Grad und nach oben und unten mindestens 30 Grad und ohne Ausfall im zentralen Bereich
  von 30 Grad Radius“.
* § 8 Abs 2 Z 1 FSG-GV: „die Gläserstärke nicht mehr als +8 oder -8 Dioptrien sphärisches Äquivalent und ± 2 Dioptrien zylindrisch beträgt und die Korrekturdifferenz nicht mehr als 2 Dioptrien
  sphärisches Äquivalent zwischen den beiden Augen beträgt“.
* § 8 Abs 4 Satz 6 FSG-GV: „Für einen Zeitraum von sechs Monaten nach Eintritt der Einäugigkeit darf jedenfalls keine Lenkberechtigung erteilt oder belassen werden.“

## Befunde

Jeder Befund nennt, ob er aus dem Wortlaut folgt, eine **Lesart** von `Sehen` voraussetzt oder nur eine Eigenschaft des Modells ist (**ausgewiesen**).

* **Visus (Wortlaut, für jede Eingabe):** Bei Gruppe 1 zählt nur der beidäugige Wert, bei Gruppe 2 nur die zwei Einzelwerte (`visus_eins_iff`, `visus_zwei_iff`); mehr Sehschärfe schadet nie
  (`visus_mono`). Die Gruppe 2 verlangt für sich nicht dasselbe wie die Gruppe 1: Aus den Werten der Gruppe 2 allein folgt der beidäugige Wert 0,5 nicht (`visus_zwei_ohne_eins`); folgt er aus der
  **Annahme** (keine Rechtsfrage, eine Frage der Messung), dass das beidäugige Sehen nicht schlechter ist als das bessere Auge, genügt die Sehschärfe der Gruppe 2 auch der Gruppe 1
  (`visus_zwei_gibt_eins`, Annahme in der Voraussetzung).
* **Gesichtsfeld (Wortlaut, für jede Eingabe):** Wer die Maße der Gruppe 2 erreicht, erreicht die der Gruppe 1 (`gesichtsfeld_zwei_gibt_eins`), die Umkehrung gilt nicht
  (`gesichtsfeld_eins_ohne_zwei`). Ein Ausfall im Zentrum genügt nie (`gesichtsfeld_zentral_nie`), größere Maße schaden nie (`gesichtsfeld_mono`).
* **Gesichtsfeld, Teil nach § 8 Abs 3 (Lesart von `gesichtsfeldTeil`):** Bei Gruppe 2 hängt das Ergebnis nie an der Wertung über das Überlappen und ist nie „unter Bedingungen“
  (`gesichtsfeld_teil_zwei`); die Ausnahme „unter Bedingungen“ gibt es nur für Gruppe 1 und nur bei mangelhaftem Gesichtsfeld (`gesichtsfeld_teil_bedingt`). Genügt das Gesichtsfeld, ist der Teil
  erfüllt, was auch die Wertung sagt (`gesichtsfeld_teil_genuegt`).
* **Gläser (Wortlaut, für jede Eingabe):** Die Regel hat genau drei Teile, die je für sich scheitern können: je Auge ±8 D sphärisch (32 Viertel), je Auge ±2 D zylindrisch (8 Viertel) und höchstens 2 D
  Unterschied (8 Viertel) zwischen den Augen (`glaeser_iff`). Sie ist unabhängig von der Seite und vom Vorzeichen (`glaeser_vertauscht`, `glaeser_vorzeichen`). Die Differenzgrenze ist eine eigene
  Bedingung: +8 D und -8 D sind je für sich in Ordnung, zusammen aber nicht (`glaeser_differenz_eigen`).
* **Sechs Monate Einäugigkeit (Lesart: Monatsfrist wie in `Sehen`):** Die Wartefrist ist genau dann abgelaufen, wenn der Tag nach dem rechnerischen Ende der sechs Monate erreicht ist
  (`wartefrist_iff`). Sie wird mit der Zeit nie wieder unterbrochen (`wartefrist_mono_heute`), ein späterer Eintritt verschiebt das Ende nie nach vorn (`wartefrist_mono_eintritt`), und sie ist für jeden
  Eintritt ab 2000 zwischen 182 und 185 Tage lang gerechnet (frühester Erteilungstag, `wartefrist_laenge`); beide Grenzen werden erreicht (`wartefrist_grenzen_erreicht`).
* **Teil bei Einäugigkeit (Lesart von `einaeugigTeil`, ausgewiesen):** Festgestellte Einäugigkeit ist nie „erfüllt“ (`einaeugig_nie_erfuellt`); innerhalb der Wartefrist nie anders als „nicht erfüllt“
  (`einaeugig_wartefrist`); für Gruppe 2 gilt „unter Bedingungen“ genau, wenn die Frist abgelaufen ist und beide Augen 0,8 haben (`einaeugig_zwei_iff`). Bei Gruppe 1 geht der Visus des sehenden Auges in
  die Berechnung nicht ein (`einaeugig_eins_ohne_visus`): Das Modell verlangt ihn nicht als Zahl, sondern liegt in der geforderten fachärztlichen Bestätigung (§ 8 Abs 4 Satz 1).
* **Wertungen (ausgewiesen):** Bei Bedenken gegen die bisherige Verwendung der Sehbehelfe ist die Eignung der Gruppe 2 nach § 8 Abs 2 nie gegeben, was die Alternativen sagen (`korrektur_bedenken`); ein
  `ja` hat immer ein `ja` bei den Bedenken zur Voraussetzung (`korrektur_ja_gibt_bedenken_ja`).

## Nicht modelliert

Wie in `Sehen`. Dazu: die Messung selbst, ob das Gesichtsfeld „beidäugig“ oder getrennt je Auge bestimmt wurde, und alle Fälle, in denen der Arzt vom Schema abweichen darf (§ 7 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FSGGV.SehenAllaussagen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.FSGGV.Eignung (Gruppe Teil)
open AustrianLawLean.FSGGV.Sehen

/-! ## Visus -/

/-- § 7 Abs 2 Z 1 lit a: Für Gruppe 1 zählt allein der beidäugige Wert: mindestens 0,5 (50 Hundertstel), gleichgültig, wie die Einzelaugen sind. -/
theorem visus_eins_iff (b a c : Nat) : visusGenuegt .eins b a c = true ↔ 50 ≤ b := by
  simp [visusGenuegt]

/-- § 7 Abs 2 Z 1 lit b: Für Gruppe 2 zählen allein die zwei Einzelwerte: das bessere Auge mindestens 0,8, das andere mindestens 0,1; der beidäugige Wert geht nicht ein. -/
theorem visus_zwei_iff (b a c : Nat) : visusGenuegt .zwei b a c = true ↔ 80 ≤ a ∧ 10 ≤ c := by
  simp [visusGenuegt]

/-- Mehr Sehschärfe schadet nie: Wer genügt, genügt auch mit größeren Werten (jede Gruppe, jede Eingabe). -/
theorem visus_mono (g : Gruppe) (b a c b' a' c' : Nat) (hb : b ≤ b') (ha : a ≤ a') (hc : c ≤ c')
    (h : visusGenuegt g b a c = true) : visusGenuegt g b' a' c' = true := by
  cases g <;> simp [visusGenuegt] at h ⊢ <;> omega

/-- Aus den Werten der Gruppe 2 allein folgt der beidäugige Wert der Gruppe 1 nicht: 0,8 und 0,1 genügen der Gruppe 2, beidäugig 0,49 der Gruppe 1 nicht. -/
theorem visus_zwei_ohne_eins :
    visusGenuegt .zwei 49 80 10 = true ∧ visusGenuegt .eins 49 80 10 = false := by
  decide

/-- **Annahme** (Messung, nicht Gesetz): Ist das beidäugige Sehen nicht schlechter als das bessere Auge, genügt, wer die Sehschärfe der Gruppe 2 erreicht, auch der der Gruppe 1. -/
theorem visus_zwei_gibt_eins (b a c : Nat) (hb : a ≤ b) (h : visusGenuegt .zwei b a c = true) :
    visusGenuegt .eins b a c = true := by
  simp [visusGenuegt] at h ⊢
  omega

/-- Beispiel zu `visus_mono`: Wer beidäugig 0,5 hat (Gruppe 1), genügt mit 0,7 erst recht; ebenso Gruppe 2 von (0,8; 0,1) auf (0,9; 0,2). -/
example : visusGenuegt .eins 70 0 0 = true ∧ visusGenuegt .zwei 0 90 20 = true :=
  ⟨visus_mono .eins 50 0 0 70 0 0 (by omega) (by omega) (by omega) (by decide),
   visus_mono .zwei 0 80 10 0 90 20 (by omega) (by omega) (by omega) (by decide)⟩

/-! ## Gesichtsfeld -/

/-- § 7 Abs 2 Z 2: Wer die Maße der Gruppe 2 (160/70/30, ohne zentralen Ausfall) erreicht, erreicht die der Gruppe 1 (120/50/20). -/
theorem gesichtsfeld_zwei_gibt_eins (f : Gesichtsfeld) (h : gesichtsfeldGenuegt .zwei f = true) :
    gesichtsfeldGenuegt .eins f = true := by
  obtain ⟨hh, r, o, z⟩ := f
  cases z <;> simp [gesichtsfeldGenuegt] at h ⊢ <;> omega

/-- Die Umkehrung gilt nicht: 120/50/20 genügt der Gruppe 1, der Gruppe 2 nicht. -/
theorem gesichtsfeld_eins_ohne_zwei :
    gesichtsfeldGenuegt .eins ⟨120, 50, 20, false⟩ = true ∧ gesichtsfeldGenuegt .zwei ⟨120, 50, 20, false⟩ = false := by
  decide

/-- Ein Ausfall im zentralen Bereich genügt nie, für keine Gruppe und keine Maße. -/
theorem gesichtsfeld_zentral_nie (g : Gruppe) (h r o : Nat) :
    gesichtsfeldGenuegt g ⟨h, r, o, true⟩ = false := by
  cases g <;> simp [gesichtsfeldGenuegt]

/-- Größere Maße schaden nie: Wer genügt, genügt mit größeren Maßen, solange der Ausfall im Zentrum nicht neu entsteht. -/
theorem gesichtsfeld_mono (g : Gruppe) (f f' : Gesichtsfeld) (hh : f.horizontal ≤ f'.horizontal)
    (hr : f.rechtsLinks ≤ f'.rechtsLinks) (ho : f.obenUnten ≤ f'.obenUnten)
    (hz : f'.zentralerAusfall = true → f.zentralerAusfall = true)
    (h : gesichtsfeldGenuegt g f = true) : gesichtsfeldGenuegt g f' = true := by
  cases g <;> cases f <;> cases f' <;> simp_all [gesichtsfeldGenuegt] <;> omega

/-- Beispiel zu `gesichtsfeld_mono`: Von 120/50/20 auf 130/60/25 genügt es der Gruppe 1 weiter. -/
example : gesichtsfeldGenuegt .eins ⟨130, 60, 25, false⟩ = true :=
  gesichtsfeld_mono .eins ⟨120, 50, 20, false⟩ ⟨130, 60, 25, false⟩ (by decide) (by decide) (by decide)
    (by decide) (by decide)

/-- § 8 Abs 3, Teil Gesichtsfeld: Genügt das Gesichtsfeld, ist der Teil erfüllt, gleichgültig, wie die Wertung über das Überlappen ausfällt. -/
theorem gesichtsfeld_teil_genuegt (g : Gruppe) (f : Gesichtsfeld) (w : Wertung) (h : gesichtsfeldGenuegt g f = true) :
    gesichtsfeldTeil g f w = .erfuellt := by
  simp [gesichtsfeldTeil, h]

/-- § 8 Abs 3 Satz 6 (Gruppe 2 „in keinem Fall“): Bei Gruppe 2 ist der Teil erfüllt oder nicht erfüllt, nie „unter Bedingungen“ und nie offen, gleichgültig, wie die Wertung über das Überlappen lautet.
    Ausgewiesen: Der Beweis entfaltet nur die Definition `gesichtsfeldTeil`; die Aussage hält fest, dass das Modell die Wertung bei Gruppe 2 nicht braucht. -/
theorem gesichtsfeld_teil_zwei (f : Gesichtsfeld) (w : Wertung) :
    gesichtsfeldTeil .zwei f w = (if gesichtsfeldGenuegt .zwei f then .erfuellt else .nichtErfuellt) := by
  simp only [gesichtsfeldTeil]

/-- „Unter Bedingungen“ gibt es nur für Gruppe 1, und nur bei mangelhaftem Gesichtsfeld mit verneintem Überlappen (`w = .nein`); bei offener Wertung ist das Ergebnis nicht „unter Bedingungen“. -/
theorem gesichtsfeld_teil_bedingt (g : Gruppe) (f : Gesichtsfeld) (w : Wertung)
    (h : gesichtsfeldTeil g f w = .unterBedingungen) :
    g = .eins ∧ gesichtsfeldGenuegt g f = false ∧ w = .nein := by
  by_cases hg : gesichtsfeldGenuegt g f = true
  · simp [gesichtsfeldTeil, hg] at h
  · have hg' : gesichtsfeldGenuegt g f = false := by simpa using hg
    refine ⟨?_, hg', ?_⟩ <;> cases g <;> cases w <;> simp_all [gesichtsfeldTeil]

/-- Beispiel zu `gesichtsfeld_teil_bedingt`: 100/50/20 bei Gruppe 1 ohne Überlappen ist „unter Bedingungen“ (siehe `gesichtsfeld_teil_gruppen`). -/
example : gesichtsfeldTeil .eins ⟨100, 50, 20, false⟩ .nein = .unterBedingungen := by decide

/-! ## Gläser (§ 8 Abs 2 Z 1) -/

/-- Hilfssatz: Der Betrag einer ganzen Zahl ist höchstens `n`, wenn sie zwischen `-n` und `n` liegt (und umgekehrt). -/
theorem natAbs_le_iff (x : Int) (n : Nat) : x.natAbs ≤ n ↔ (-(n : Int) ≤ x ∧ x ≤ n) := by
  omega

/-- § 8 Abs 2 Z 1 für jede Eingabe: ±8 D sphärisch je Auge (32 Viertel), ±2 D zylindrisch je Auge (8 Viertel) und höchstens 2 D (8 Viertel) Unterschied des sphärischen Äquivalents zwischen den Augen. -/
theorem glaeser_iff (gl : Glaeser) :
    glaeserInnerhalb gl = true ↔
      (-32 ≤ gl.sphaerischRechts ∧ gl.sphaerischRechts ≤ 32) ∧ (-32 ≤ gl.sphaerischLinks ∧ gl.sphaerischLinks ≤ 32) ∧
      (-8 ≤ gl.zylinderRechts ∧ gl.zylinderRechts ≤ 8) ∧ (-8 ≤ gl.zylinderLinks ∧ gl.zylinderLinks ≤ 8) ∧
      (-8 ≤ gl.sphaerischRechts - gl.sphaerischLinks ∧ gl.sphaerischRechts - gl.sphaerischLinks ≤ 8) := by
  simp only [glaeserInnerhalb, betrag, Bool.and_eq_true, decide_eq_true_eq, natAbs_le_iff]
  omega

/-- Die Regel kennt kein „rechts“ und „links“: Vertauschen der Augen ändert das Ergebnis nicht. -/
theorem glaeser_vertauscht (a b c d : Int) :
    glaeserInnerhalb ⟨a, b, c, d⟩ = glaeserInnerhalb ⟨b, a, d, c⟩ := by
  have h1 : (glaeserInnerhalb ⟨a, b, c, d⟩ = true) ↔ (glaeserInnerhalb ⟨b, a, d, c⟩ = true) := by
    rw [glaeser_iff, glaeser_iff]
    simp only
    omega
  cases h : glaeserInnerhalb ⟨a, b, c, d⟩ <;> cases h' : glaeserInnerhalb ⟨b, a, d, c⟩ <;> simp_all

/-- Die Regel unterscheidet nicht zwischen Plus- und Minusgläsern: Das Umkehren aller Vorzeichen ändert das Ergebnis nicht (der Wortlaut sagt „+8 oder -8“ und „± 2“). -/
theorem glaeser_vorzeichen (a b c d : Int) :
    glaeserInnerhalb ⟨-a, -b, -c, -d⟩ = glaeserInnerhalb ⟨a, b, c, d⟩ := by
  have h1 : (glaeserInnerhalb ⟨-a, -b, -c, -d⟩ = true) ↔ (glaeserInnerhalb ⟨a, b, c, d⟩ = true) := by
    rw [glaeser_iff, glaeser_iff]
    simp only
    omega
  cases h : glaeserInnerhalb ⟨-a, -b, -c, -d⟩ <;> cases h' : glaeserInnerhalb ⟨a, b, c, d⟩ <;> simp_all

/-- Die Differenzgrenze ist eine eigene Bedingung: +8 D und -8 D sind je Auge in Ordnung, die Differenz von 16 D ist es nicht. Umgekehrt genügt die Differenz allein nicht (33 Viertel beidseits). -/
theorem glaeser_differenz_eigen :
    glaeserInnerhalb ⟨32, -32, 0, 0⟩ = false ∧ glaeserInnerhalb ⟨32, 32, 0, 0⟩ = true ∧
    glaeserInnerhalb ⟨33, 33, 0, 0⟩ = false := by
  decide

/-! ## Einäugigkeit: Wartefrist von sechs Monaten (§ 8 Abs 4 Satz 6, Lesart von `einaeugigkeitFruehestens`)

Die Sätze dieses Abschnitts setzen gültige Daten ab dem Jahr 2000 voraus (`gueltig = true`, `2000 ≤ jahr`), weil `Datum.toTag` nur dort rechnet. -/

/-- Der Folgetag eines gültigen Datums ist gültig. -/
theorem folgetag_gueltig (d : Datum) (hd : d.gueltig = true) : (folgetag d).gueltig = true := by
  have hp := tageImMonat_pos d.jahr d.monat (by simp [gueltig] at hd; omega) (by simp [gueltig] at hd; omega)
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  unfold folgetag
  by_cases h1 : d.tag < tageImMonat d.jahr d.monat
  · simp only [h1, ite_true, gueltig, Bool.and_eq_true, decide_eq_true_eq]
    omega
  · by_cases h2 : d.monat < 12
    · have hq := tageImMonat_pos d.jahr (d.monat + 1) (by omega) (by omega)
      simp only [h1, h2, ite_true, ite_false, gueltig, Bool.and_eq_true, decide_eq_true_eq]
      omega
    · have hq := tageImMonat_pos (d.jahr + 1) 1 (by omega) (by omega)
      simp only [h1, h2, ite_false, gueltig, Bool.and_eq_true, decide_eq_true_eq]
      omega

/-- Für gültige Daten ab 2000 ist `Datum.le` die Ordnung der Tageszahlen. -/
theorem le_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2 : 2000 ≤ a.jahr)
    (hb2 : 2000 ≤ b.jahr) : Datum.le a b = true ↔ toTag a ≤ toTag b := by
  constructor
  · intro h
    refine Classical.byContradiction fun hn => ?_
    have hlt : Datum.lt b a = true := lt_of_toTag_lt b a hb ha ha2 (by omega)
    have := le_eq_false_of_lt a b hlt
    simp_all
  · intro h
    refine Classical.byContradiction fun hn => ?_
    have hn' : Datum.le a b = false := by simpa using hn
    have hs : ¬ a.schluessel ≤ b.schluessel := fun hh => by
      have := (le_iff_schluessel a b ha hb).2 hh
      simp_all
    have hlt : Datum.lt b a = true := (lt_iff_schluessel b a hb ha).2 (by omega)
    have := toTag_lt b a hb ha hb2 hlt
    omega

/-- Die Wartefrist ist genau dann abgelaufen, wenn `heute` nach dem rechnerischen Ende der sechs Monate (`plusMonate eintritt 6`) liegt, in Tageszahlen. -/
theorem wartefrist_iff (eintritt heute : Datum) (he : eintritt.gueltig = true) (he2 : 2000 ≤ eintritt.jahr)
    (hh : heute.gueltig = true) (hh2 : 2000 ≤ heute.jahr) :
    einaeugigkeitWartefristAbgelaufen eintritt heute = true ↔ toTag (plusMonate eintritt 6) < toTag heute := by
  have hk := (plusMonate_klemmt eintritt 6 he).1
  have hk2 : 2000 ≤ (plusMonate eintritt 6).jahr := by simp only [plusMonate]; omega
  have hf := folgetag_gueltig _ hk
  have hf2 : 2000 ≤ (folgetag (plusMonate eintritt 6)).jahr := by
    have hj := tageImMonat_pos
    unfold folgetag
    split <;> (try split) <;> simp only <;> omega
  simp only [einaeugigkeitWartefristAbgelaufen, einaeugigkeitFruehestens]
  rw [le_iff_toTag _ _ hf hh hf2 hh2, toTag_folgetag _ hk hk2]
  omega

/-- Die Wartefrist wird nie wieder unterbrochen: Ist sie am Tag `heute` abgelaufen, ist sie es an jedem späteren Tag. -/
theorem wartefrist_mono_heute (eintritt h1 h2 : Datum) (he : eintritt.gueltig = true) (he2 : 2000 ≤ eintritt.jahr)
    (h1g : h1.gueltig = true) (h1j : 2000 ≤ h1.jahr) (h2g : h2.gueltig = true) (h2j : 2000 ≤ h2.jahr)
    (hle : Datum.le h1 h2 = true) (h : einaeugigkeitWartefristAbgelaufen eintritt h1 = true) :
    einaeugigkeitWartefristAbgelaufen eintritt h2 = true := by
  rw [wartefrist_iff _ _ he he2 h1g h1j] at h
  rw [wartefrist_iff _ _ he he2 h2g h2j]
  have := (le_iff_toTag _ _ h1g h2g h1j h2j).1 hle
  omega

/-- Ein späterer Eintritt verschiebt das Ende nie nach vorn: Ist die Wartefrist nach einem Eintritt `e2` an einem Tag abgelaufen, ist sie es auch nach jedem früheren Eintritt `e1`. -/
theorem wartefrist_mono_eintritt (e1 e2 heute : Datum) (h1 : e1.gueltig = true) (h1j : 2000 ≤ e1.jahr)
    (h2 : e2.gueltig = true) (hh : heute.gueltig = true) (hhj : 2000 ≤ heute.jahr) (hle : Datum.le e1 e2 = true)
    (h : einaeugigkeitWartefristAbgelaufen e2 heute = true) :
    einaeugigkeitWartefristAbgelaufen e1 heute = true := by
  have h2j : 2000 ≤ e2.jahr := by
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle
    omega
  rw [wartefrist_iff _ _ h2 h2j hh hhj] at h
  rw [wartefrist_iff _ _ h1 h1j hh hhj]
  have := plusMonate_mono e1 e2 6 h1 h2 h1j hle
  omega

/-- **Länge der Sperre:** Für jeden Eintritt ab 2000 liegt der frühestmögliche Erteilungstag 182 bis 185 Tage nach dem Eintritt (sechs Monate sind 181 bis 184 Tage, `Datum.monate_laenge`, dazu der Folgetag); das Ende wird vor jeder Verschiebung über freie Tage gerechnet. -/
theorem wartefrist_laenge (eintritt : Datum) (he : eintritt.gueltig = true) (he2 : 2000 ≤ eintritt.jahr) :
    toTag eintritt + 182 ≤ toTag (einaeugigkeitFruehestens eintritt) ∧
    toTag (einaeugigkeitFruehestens eintritt) ≤ toTag eintritt + 185 := by
  have hk := (plusMonate_klemmt eintritt 6 he).1
  have hk2 : 2000 ≤ (plusMonate eintritt 6).jahr := by simp only [plusMonate]; omega
  have hl := monate_laenge eintritt 6 he he2
  have hu : monateUntergrenze 6 = 181 := by decide
  have ho : monateObergrenze 6 = 184 := by decide
  simp only [einaeugigkeitFruehestens]
  rw [toTag_folgetag _ hk hk2]
  omega

/-- Beide Grenzen von `wartefrist_laenge` werden erreicht: Eintritt am 31. Jänner 2026, frühester Erteilungstag der 1. August 2026 (182 Tage); Eintritt am 1. März 2027, frühester Tag der 2. September 2027 (185 Tage). -/
theorem wartefrist_grenzen_erreicht :
    einaeugigkeitFruehestens ⟨2026, 1, 31⟩ = ⟨2026, 8, 1⟩ ∧
    toTag ⟨2026, 8, 1⟩ = toTag ⟨2026, 1, 31⟩ + 182 ∧
    einaeugigkeitFruehestens ⟨2027, 3, 1⟩ = ⟨2027, 9, 2⟩ ∧
    toTag ⟨2027, 9, 2⟩ = toTag ⟨2027, 3, 1⟩ + 185 := by
  decide

/-- Beispiel zu `wartefrist_laenge` und `wartefrist_iff`: Bei Eintritt am 31. Jänner 2026 ist die Frist am 31. Juli 2026 noch nicht, am 1. August 2026 abgelaufen. -/
example : einaeugigkeitWartefristAbgelaufen ⟨2026, 1, 31⟩ ⟨2026, 7, 31⟩ = false ∧
    einaeugigkeitWartefristAbgelaufen ⟨2026, 1, 31⟩ ⟨2026, 8, 1⟩ = true := by
  decide

/-! ## Teil bei Einäugigkeit (`einaeugigTeil`) -/

/-- Festgestellte Einäugigkeit ist nie „erfüllt“: Es bleibt bei „nicht erfüllt“, „unter Bedingungen“ (Lesart von `einaeugigTeil`). -/
theorem einaeugig_nie_erfuellt (g : Gruppe) (v1 v2 : Nat) (w : Bool) :
    einaeugigTeil g .ja v1 v2 w ≠ .erfuellt := by
  cases g <;> cases w <;> simp [einaeugigTeil] <;> split <;> simp

/-- Innerhalb der Wartefrist ist der Teil „nicht erfüllt“, für beide Gruppen und alle Visuswerte. -/
theorem einaeugig_wartefrist (g : Gruppe) (v1 v2 : Nat) :
    einaeugigTeil g .ja v1 v2 false = .nichtErfuellt := by
  cases g <;> simp [einaeugigTeil]

/-- Gruppe 2: „unter Bedingungen“ genau dann, wenn die Wartefrist abgelaufen ist und beide Augen mindestens 0,8 haben (Lesart des „auf beiden Augen“, siehe `Sehen`). Die Äquivalenz sagt nur, wann „unter Bedingungen“ gilt; dass sonst „nicht erfüllt“ herauskommt, zeigt `einaeugig_zwei_sonst`. -/
theorem einaeugig_zwei_iff (v1 v2 : Nat) (w : Bool) :
    einaeugigTeil .zwei .ja v1 v2 w = .unterBedingungen ↔ (w = true ∧ 80 ≤ v1 ∧ 80 ≤ v2) := by
  cases w <;> simp [einaeugigTeil] <;> split <;> simp_all <;> omega

/-- Gruppe 2, bei festgestellter Einäugigkeit: Der Teil ist „unter Bedingungen“ oder „nicht erfüllt“, nie offen und nie erfüllt. -/
theorem einaeugig_zwei_sonst (v1 v2 : Nat) (w : Bool) :
    einaeugigTeil .zwei .ja v1 v2 w =
      (if w = true ∧ 80 ≤ v1 ∧ 80 ≤ v2 then .unterBedingungen else .nichtErfuellt) := by
  cases w <;> simp [einaeugigTeil] <;> split <;> simp_all <;> omega

/-- Bei Gruppe 1 geht der Visus des sehenden Auges in `einaeugigTeil` nicht ein (Eigenschaft des Modells, ausgewiesen): Er liegt in der geforderten fachärztlichen Bestätigung. -/
theorem einaeugig_eins_ohne_visus (v1 v2 v1' v2' : Nat) (w : Bool) :
    einaeugigTeil .eins .ja v1 v2 w = einaeugigTeil .eins .ja v1' v2' w := by
  cases w <;> simp [einaeugigTeil]

/-! ## Teil Sehen und Korrektur der Gruppe 2 -/

/-- `sehenTeil`: Ein zu geringer Visus macht den Teil nicht erfüllt, sonst entscheidet das Gesichtsfeld (jede Eingabe). -/
theorem sehen_teil_gesichtsfeld (t : Teil) : sehenTeil false t = .nichtErfuellt ∧ sehenTeil true t = t := by
  cases t <;> decide

/-- § 8 Abs 2: Bei Bedenken gegen die bisherige Verwendung der Sehbehelfe ist die Eignung der Gruppe 2 nie gegeben, wie auch die Alternativen ausfallen. -/
theorem korrektur_bedenken (gl : Glaeser) (f k : Wertung) : korrekturGruppe2 .nein gl f k = .nein := by
  simp [korrekturGruppe2, und]

/-- Ein `ja` setzt immer voraus, dass die Bedenken verneint sind (`ja`). -/
theorem korrektur_ja_gibt_bedenken_ja (b : Wertung) (gl : Glaeser) (f k : Wertung)
    (h : korrekturGruppe2 b gl f k = .ja) : b = .ja := by
  simp only [korrekturGruppe2] at h
  generalize glaeserInnerhalb gl = g at h
  revert h
  cases b <;> cases f <;> cases k <;> cases g <;> decide

end AustrianLawLean.FSGGV.SehenAllaussagen
