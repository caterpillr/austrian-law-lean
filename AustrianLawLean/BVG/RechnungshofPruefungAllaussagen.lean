import AustrianLawLean.BVG.RechnungshofPruefung

/-!
# Allaussagen zur Prüfzuständigkeit des Rechnungshofes (Art 126b, 127, 127a, 127c B-VG)

Ergänzt `BVG.RechnungshofPruefung`: Dort prüfen `decide`-Beispiele einzelne Werte an den Schwellen (50 vH, 10 000 Einwohner,
ein Drittel der Landtagsmitglieder, 31. Dezember, drei Monate). Dieses Modul beweist, was für **alle** Eingaben gilt. Die Fassung
und die Wortlaute der Bestimmungen stehen im Kopf von `BVG.RechnungshofPruefung` (RIS, geltende Fassung vom 15. Dezember 2026,
B-VG, Gesetzesnummer `10000138`); neu gelesen wird hier nichts, jede Aussage bezieht sich auf die dort zitierten Definitionen.

Gezeigt wird:
* Die Prüfbarkeit einer Unternehmung geht mit mehr Beteiligung nie verloren (`unternehmung_mono_beteiligung`); eine feststehende
  Beherrschung genügt bei jeder Beteiligung (`unternehmung_beherrscht_ja`) und Entscheiden der Beherrschung ändert nichts Feststehendes
  (`unternehmung_beherrschung_verfeinert`); ab 5000 Basispunkten oder bei Betreiben ist sie `ja`, wie die Beherrschung auch ausgeht
  (`unternehmung_ja_gdw`); `nein` gibt es genau, wenn alle drei Gründe fehlen (`unternehmung_nein_gdw`; im Modell, das nur Art 126b Abs 2 Satz 1 und 2 rechnet,
  nicht Satz 3 und nicht Abs 1 und 3).
* Der unmittelbare Zugang besteht genau ab 10 000 Einwohnern (`gemeinde_zugang_gdw`; ausgewiesen als Umformung der Definition). Das Ersuchen
  nach Art 127a Abs 7 und 8 ist im Modell nur unter 10 000 Einwohnern `ja` (`ersuchen_ja_voraussetzungen`); ab der Grenze ist der Ausgang `nein`
  im Sinn von ‚kein Weg nach Abs 7 oder 8‘ (`ersuchen_ab_grenze_nein`), das sagt der Anwendungsbereich dieser Absätze („weniger als 10 000“),
  kein eigenes Verbot. Die Ermächtigung nach Art 127c Z 2 und Z 3 trifft für jede Einwohnerzahl genau eine Ziffer (`lvg_z2_z3_genau_eine`).
* Weitere Sätze: Zwei oder mehr Ersuchen im Jahr schließen ein weiteres aus (`ersuchen_zwei_im_jahr_nein`); ab der Grenze gilt für Unternehmungen
  die Regel des Art 126b Abs 2 (`gemeinde_unternehmung_ab_grenze`); ohne Landesrechnungshof ermächtigt Art 127c keine Ziffer (`lvg_ohne_lrh_nein`);
  Beschluss oder Ersuchen genügen, `nein` nur ohne jedes Verlangen (`besonderer_akt_bund_nein_gdw`); die Körperschaftsbefugnis ist `ja` genau bei
  Mitteln und, bei Gemeinden, ab 10 000 Einwohnern (`koerperschaft_ja_gdw`); der Ausschluss beider Wege steht in `zugang_und_ersuchen_getrennt`.
* Schweigen des Textes wird nie zu „nein“: Die Befugnis für Körperschaften und die Gemeindeprüfung haben nie den Ausgang `nein`
  (`koerperschaft_nie_nein`, `gemeinde_gebarung_nie_nein`).
* Die Zahl der Landtagsmitglieder, deren Verlangen die Landesverfassung festlegen darf, ist höchstens ein Drittel: `verlangenAnzahlZulaessig`
  ist genau dann wahr, wenn die Anzahl höchstens `mitglieder / 3` ist (`verlangen_anzahl_gdw`); das Verlangen von mehr Mitgliedern
  lässt ein `ja` nicht verloren gehen (`besonderer_akt_land_mono`).
* Fristen: Die Berichtsvorlage ist für jedes Datum bis zum 31. Dezember rechtzeitig und für jedes spätere nicht
  (`bericht_rechtzeitig_gdw`); die Mitteilung nach drei Monaten bleibt rechtzeitig, wenn sie früher eingeht
  (`mitteilung_rechtzeitig_frueher`; das Modell hat keine Untergrenze: eine Mitteilung vor der Bekanntgabe gilt als rechtzeitig, ebenso eine
  Vorlage in einem früheren Jahr). Die Veröffentlichung hat genau drei Ausgänge je nach Reihenfolge (`veroeffentlichung_gdw`).

Annahmen: Alle Sätze gelten im Modell von `BVG.RechnungshofPruefung`; Kalendertage sind dort Felder `⟨Jahr, Monat, Tag⟩` ohne
Prüfung der Gültigkeit, wo der Satz es nicht ausdrücklich verlangt. Die Verschiebung eines Fristendes auf einen Werktag ist in
diesem Modell nicht enthalten; das Ausgangsmodul rechnet die Dreimonatsfrist mit `Datum.plusMonate`, nicht mit `Grundlagen.Fristende`
(Altbestand). Ob und nach welcher Regel das Fristende zu verschieben ist, ist offen.
Ausgewiesene Umformungen von Definitionen (für alle Eingaben statt Einzelwerten): `unternehmung_ja_gdw`, `unternehmung_nein_gdw`,
`gemeinde_zugang_gdw`, `koerperschaft_ja_gdw`, `besonderer_akt_bund_nein_gdw`, `veroeffentlichung_gdw`.

## Rechtsprechung

Keine eigene; die Sätze betreffen das Modell des Wortlauts, nicht eine Entscheidung.

## Befunde

* **Unternehmungen:** Bei mehr Beteiligung geht ein `ja` zur Prüfbarkeit nicht verloren (`unternehmung_mono_beteiligung`); die Beherrschung genügt allein
  (`unternehmung_beherrscht_ja`). Der Modellausgang `nein` verlangt Beteiligung unter 50 vH, kein Betreiben und Nicht-Beherrschung
  zugleich (`unternehmung_nein_gdw`); weitere Stufen (Satz 3) und Abs 1 und 3 sind darin nicht enthalten, `nein` heißt also nur ‚keiner der drei
  Gründe von Satz 1 und 2‘.
* **Gemeinden:** Der unmittelbare Zugang besteht genau ab 10 000 Einwohnern (`gemeinde_zugang_gdw`); unter 10 000 Einwohnern gibt Abs 3 selbst
  keine unmittelbare Zuständigkeit, das Modell lässt es `offen` (`gemeinde_unternehmung_nie_nein_klein`), denn Abs 7 und 8 verweisen sinngemäß
  auf Abs 3 und andere Rechtsträger können die Zuständigkeit begründen.
* **Drittel-Grenze:** Mit `mitglieder / 3` (abgerundet) ist die größte zulässige Anzahl genannt (`verlangen_anzahl_gdw`); bei 37
  Mitgliedern sind es 12, nicht 12,33 (das `example` im Abschnitt „Besondere Akte“).
* **Fristen:** `bericht_rechtzeitig_gdw` gilt für alle Daten mit Monat höchstens 12 und Tag höchstens 31 (sonst kein Kalendertag),
  `mitteilung_rechtzeitig_frueher` für alle Daten ohne Gültigkeitsvoraussetzung.

## Nicht modelliert

Siehe `BVG.RechnungshofPruefung`; dieses Modul fügt keine Bestimmung hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 126b, 127, 127a, 127c B-VG: Allaussagen zu Schwellen, Gemeindegrenze, Drittel-Grenze und Berichtsfristen | `unternehmung_mono_beteiligung`, `ersuchen_ja_voraussetzungen`, `verlangen_anzahl_gdw`, `bericht_rechtzeitig_gdw`

namespace AustrianLawLean.BVG.RechnungshofPruefung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open scoped AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Unternehmungen (Art 126b Abs 2) -/

/-- **Satz (genau wann `ja`):** Die Prüfbarkeit ist `ja`, wenn die Beteiligung mindestens 5000 Basispunkte beträgt, die Unternehmung betrieben
    wird oder die Beherrschung `ja` ist. Ausgewiesen als Umformung von `unternehmungPruefbar` (Kleene-Verknüpfung), jedoch für alle Eingaben. -/
theorem unternehmung_ja_gdw (u : Beteiligung) :
    unternehmungPruefbar u = .ja ↔ (5000 ≤ u.basispunkte ∨ u.betrieben = true ∨ u.beherrscht = .ja) := by
  obtain ⟨b, t, w⟩ := u
  unfold unternehmungPruefbar
  cases t <;> cases w <;> by_cases h : 5000 ≤ b <;>
    simp [h, Wertung.ofBool, Wertung.oder]

-- Anwendung auf konkrete Werte:
example : unternehmungPruefbar ⟨5000, false, .offen⟩ = .ja := (unternehmung_ja_gdw _).2 (Or.inl (by decide))

/-- **Satz (genau wann `nein`):** `nein` gibt es nur, wenn die Beteiligung unter 5000 Basispunkten liegt, nicht betrieben wird und die
    Beherrschung `nein` ist. -/
theorem unternehmung_nein_gdw (u : Beteiligung) :
    unternehmungPruefbar u = .nein ↔ (u.basispunkte < 5000 ∧ u.betrieben = false ∧ u.beherrscht = .nein) := by
  obtain ⟨b, t, w⟩ := u
  unfold unternehmungPruefbar
  cases t <;> cases w <;> by_cases h : 5000 ≤ b <;>
    simp [h, Wertung.ofBool, Wertung.oder] <;> omega

-- Anwendung auf konkrete Werte:
example : unternehmungPruefbar ⟨4999, false, .nein⟩ = .nein := (unternehmung_nein_gdw _).2 ⟨by decide, rfl, rfl⟩

/-- **Satz (Monotonie in der Beteiligung):** Wer bei weniger Beteiligung prüfbar ist (`ja`), ist es bei mehr auch. -/
theorem unternehmung_mono_beteiligung (b b' : Nat) (t : Bool) (w : Wertung) (h : b ≤ b')
    (hja : unternehmungPruefbar ⟨b, t, w⟩ = .ja) : unternehmungPruefbar ⟨b', t, w⟩ = .ja := by
  rw [unternehmung_ja_gdw] at hja ⊢
  simp only at hja ⊢
  rcases hja with h1 | h1 | h1
  · exact Or.inl (by omega)
  · exact Or.inr (Or.inl h1)
  · exact Or.inr (Or.inr h1)

-- Anwendung auf konkrete Werte:
example : unternehmungPruefbar ⟨6000, false, .nein⟩ = .ja := unternehmung_mono_beteiligung 5000 6000 false .nein (by decide) (by decide)

/-- **Satz (Beherrschung genügt):** Steht fest, dass die Unternehmung beherrscht wird, ist sie prüfbar, bei jeder Beteiligung. -/
theorem unternehmung_beherrscht_ja (b : Nat) (t : Bool) :
    unternehmungPruefbar ⟨b, t, .ja⟩ = .ja := by
  rw [unternehmung_ja_gdw]; simp

-- Anwendung auf konkrete Werte:
example : unternehmungPruefbar ⟨100, false, .ja⟩ = .ja := unternehmung_beherrscht_ja 100 false

/-- **Satz (Verfeinerung der Beherrschung):** Wird eine offene Beherrschung entschieden, ändert das ein feststehendes Ergebnis nicht: Ist
    die Prüfbarkeit bei offener Beherrschung schon `ja` oder `nein`, bleibt sie es bei `ja` und `nein` (Monotonie im Sinn von `⊑`). -/
theorem unternehmung_beherrschung_verfeinert (b : Nat) (t : Bool) (w w' : Wertung) (h : w ⊑ w') :
    unternehmungPruefbar ⟨b, t, w⟩ ⊑ unternehmungPruefbar ⟨b, t, w'⟩ := by
  unfold unternehmungPruefbar
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) h

-- Anwendung auf konkrete Werte:
example := unternehmung_beherrschung_verfeinert 100 false .offen .offen (by decide)

/-- **Beispiel:** Bei 4999 Basispunkten ist die Prüfbarkeit mit offener Beherrschung `offen`, mit `ja` `ja`, mit `nein` `nein`; bei 5000 Basispunkten in jedem Fall `ja`. -/
example :
    unternehmungPruefbar ⟨4999, false, .offen⟩ = .offen ∧ unternehmungPruefbar ⟨4999, false, .ja⟩ = .ja ∧
    unternehmungPruefbar ⟨4999, false, .nein⟩ = .nein ∧ unternehmungPruefbar ⟨5000, false, .nein⟩ = .ja := by decide

/-! ## Gemeinden (Art 127a) -/

/-- **Satz (Gemeindegrenze):** Der unmittelbare Zugang besteht genau ab 10 000 Einwohnern; darunter bleibt nur der Weg über Ersuchen oder Beschluss. (Ausgewiesen als Umformung der Definition.) -/
theorem gemeinde_zugang_gdw (e : Nat) : gemeindeZugang e = .unmittelbar ↔ 10000 ≤ e := by
  unfold gemeindeZugang; split <;> simp_all

-- Anwendung auf konkrete Werte:
example : gemeindeZugang 10000 = .unmittelbar := (gemeinde_zugang_gdw 10000).2 (by decide)

/-- **Satz (Ersuchen, nur unter der Grenze):** Ein Ersuchen oder Beschluss nach Art 127a Abs 7 und 8 ist nur `ja`, wenn die Gemeinde weniger
    als 10 000 Einwohner hat, höchstens ein Ersuchen im Jahr gestellt wurde und die Entwicklung auffällig ist. -/
theorem ersuchen_ja_voraussetzungen (e n : Nat) (w : Wertung) (h : ersuchenZulaessig e n w = .ja) :
    e < 10000 ∧ n < 2 ∧ w = .ja := by
  unfold ersuchenZulaessig at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · refine ⟨by omega, by omega, h⟩

-- Anwendung auf konkrete Werte:
example : 9999 < 10000 ∧ 1 < 2 ∧ Wertung.ja = .ja := ersuchen_ja_voraussetzungen 9999 1 .ja (by decide)

/-- **Satz (Ersuchen ab der Grenze):** Ab 10 000 Einwohnern gibt es keinen Weg nach Art 127a Abs 7 und 8 (Anwendungsbereich „weniger als 10 000“; `nein` heißt hier nur das, kein
    eigenes Verbot), gleich wie viele Ersuchen im Jahr gestellt
    wurden und wie die Entwicklung ausgeht. -/
theorem ersuchen_ab_grenze_nein (e n : Nat) (w : Wertung) (h : 10000 ≤ e) : ersuchenZulaessig e n w = .nein := by
  unfold ersuchenZulaessig; simp [h]

-- Anwendung auf konkrete Werte:
example : ersuchenZulaessig 10000 0 .ja = .nein := ersuchen_ab_grenze_nein _ _ _ (by decide)

/-- **Satz (zwei Wege schließen sich aus):** Ist der Zugang unmittelbar (`gemeindeZugang e = .unmittelbar`), ist das Ersuchen `nein`: Beide Wege
    sind im Modell nie zugleich eröffnet. Die Gegenrichtung (unter der Grenze ist der Ersuchensweg eröffnet) gilt nicht allgemein: Sie hängt an
    der Zahl der Ersuchen im Jahr und an der Auffälligkeit. -/
theorem zugang_und_ersuchen_getrennt (e n : Nat) (w : Wertung) (h : gemeindeZugang e = .unmittelbar) :
    ersuchenZulaessig e n w = .nein :=
  ersuchen_ab_grenze_nein e n w ((gemeinde_zugang_gdw e).1 h)

-- Anwendung auf konkrete Werte:
example : ersuchenZulaessig 20000 0 .ja = .nein := zugang_und_ersuchen_getrennt _ _ _ (by decide)

/-- **Satz (zwei Ersuchen im Jahr):** Ist `n ≥ 2` (die Zahl dessen, was für den jeweiligen Weg schon gestellt wurde, so zählt `ersuchenZulaessig`), ist
    ein weiteres im Modell `nein`; ob Ersuchen (Abs 7) und Anträge (Abs 8) zusammen zählen, lässt der Text offen. -/
theorem ersuchen_zwei_im_jahr_nein (e n : Nat) (w : Wertung) (h : 2 ≤ n) : ersuchenZulaessig e n w = .nein := by
  unfold ersuchenZulaessig; split <;> simp [*] <;> omega

-- Anwendung auf konkrete Werte:
example : ersuchenZulaessig 5000 2 .ja = .nein := ersuchen_zwei_im_jahr_nein _ _ _ (by decide)

/-- **Satz (Schweigen ist nicht „nein“, Gemeinde unter der Grenze):** Unter 10 000 Einwohnern sagt Art 127a Abs 3 über Unternehmungen
    nichts: Das Ergebnis ist `offen`, nie `nein`. -/
theorem gemeinde_unternehmung_nie_nein_klein (e : Nat) (u : Beteiligung) (h : e < 10000) :
    gemeindeUnternehmungPruefbar e u = .offen := by
  unfold gemeindeUnternehmungPruefbar gemeindeZugang
  simp [Nat.not_le.2 h]

-- Anwendung auf konkrete Werte:
example : gemeindeUnternehmungPruefbar 9999 ⟨0, false, .nein⟩ = .offen := gemeinde_unternehmung_nie_nein_klein _ _ (by decide)

/-- **Satz (ab der Grenze gilt die allgemeine Regel):** Ab 10 000 Einwohnern ist die Prüfbarkeit der Unternehmungen die des Art 126b Abs 2. -/
theorem gemeinde_unternehmung_ab_grenze (e : Nat) (u : Beteiligung) (h : 10000 ≤ e) :
    gemeindeUnternehmungPruefbar e u = unternehmungPruefbar u := by
  unfold gemeindeUnternehmungPruefbar gemeindeZugang
  simp [h]

-- Anwendung auf konkrete Werte:
example := gemeinde_unternehmung_ab_grenze 10000 ⟨6000, false, .nein⟩ (by decide)

/-- **Satz (Gemeindegebarung nie `nein`):** Die Prüfpflicht der Gemeindegebarung ist für jede Einwohnerzahl und jede Tatsachenlage `ja` oder
    `offen`; der Text verneint sie nirgends. -/
theorem gemeinde_gebarung_nie_nein (e : Nat) (a b c : Bool) : gemeindeGebarungPruefpflicht e a b c ≠ .nein := by
  unfold gemeindeGebarungPruefpflicht gebarungPruefpflicht
  split <;> (try split) <;> simp

-- Anwendung auf konkrete Werte:
example : gemeindeGebarungPruefpflicht 5000 false false false ≠ .nein := gemeinde_gebarung_nie_nein _ _ _ _

/-- **Satz (Körperschaften nie `nein`):** Die Befugnis nach Art 126b Abs 3, 127 Abs 4 und 127a Abs 4 ist `ja` oder `offen`, nie `nein`. -/
theorem koerperschaft_nie_nein (e : Option Nat) (m : Bool) : koerperschaftBefugt e m ≠ .nein := by
  unfold koerperschaftBefugt
  split <;> (try split) <;> (try split) <;> simp

-- Anwendung auf konkrete Werte:
example : koerperschaftBefugt (some 5000) true ≠ .nein := koerperschaft_nie_nein _ _

/-- **Satz (Körperschaften genau wann `ja`):** `ja` genau bei Mitteln der Gebietskörperschaft, und bei einer Gemeinde nur ab 10 000 Einwohnern. -/
theorem koerperschaft_ja_gdw (e : Option Nat) (m : Bool) :
    koerperschaftBefugt e m = .ja ↔ (m = true ∧ ∀ n, e = some n → 10000 ≤ n) := by
  unfold koerperschaftBefugt
  cases e <;> cases m <;> simp <;> split <;> simp_all

-- Anwendung auf konkrete Werte:
example : koerperschaftBefugt none true = .ja := (koerperschaft_ja_gdw none true).2 ⟨rfl, fun _ h => by cases h⟩

/-! ## Landesrechnungshof (Art 127c) -/

/-- **Satz (Z 2 und Z 3 trennen die Gemeinden):** Mit Landesrechnungshof ermächtigt Art 127c für jede Einwohnerzahl genau eine der Ziffern
    Z 2 und Z 3: Z 2 bei weniger als 10 000, Z 3 ab 10 000 Einwohnern. -/
theorem lvg_z2_z3_genau_eine (e : Nat) :
    (lvgErmaechtigt true .z2 e = .ja ∧ lvgErmaechtigt true .z3 e = .nein) ∨
    (lvgErmaechtigt true .z2 e = .nein ∧ lvgErmaechtigt true .z3 e = .ja) := by
  unfold lvgErmaechtigt
  by_cases h : e < 10000
  · left; simp [h]
  · right; have : 10000 ≤ e := by omega
    simp [h, this]

-- Anwendung auf konkrete Werte:
example := lvg_z2_z3_genau_eine 10000

/-- **Satz (ohne Landesrechnungshof nie):** Ohne eingerichteten Landesrechnungshof ermächtigt Art 127c keine Ziffer. -/
theorem lvg_ohne_lrh_nein (r : LrhRegelung) (e : Nat) : lvgErmaechtigt false r e = .nein := by
  simp [lvgErmaechtigt]

-- Anwendung auf konkrete Werte:
example : lvgErmaechtigt false .z1 5000 = .nein := lvg_ohne_lrh_nein _ _

/-! ## Besondere Akte (Art 126b Abs 4, 127 Abs 7) -/

/-- **Satz (Drittel, genau):** Die festgelegte Anzahl von Mitgliedern darf ein Drittel der Mitglieder nicht übersteigen; das ist genau
    `anzahl ≤ mitglieder / 3` (ganzzahlig abgerundet). (Ausgewiesen als Umformung der Definition.) -/
theorem verlangen_anzahl_gdw (mitglieder anzahl : Nat) :
    verlangenAnzahlZulaessig mitglieder anzahl = true ↔ anzahl ≤ mitglieder / 3 := by
  simp only [verlangenAnzahlZulaessig, decide_eq_true_eq]
  omega

-- Anwendung auf konkrete Werte:
example : verlangenAnzahlZulaessig 36 12 = true := (verlangen_anzahl_gdw 36 12).2 (by decide)

/-- **Beispiel:** Bei 37 Mitgliedern ist 12 die größte zulässige Anzahl (ein Drittel sind 12,33), bei 39 sind es 13. -/
example : (37 / 3 = 12) ∧ verlangenAnzahlZulaessig 37 12 = true ∧ verlangenAnzahlZulaessig 37 13 = false ∧
    verlangenAnzahlZulaessig 39 13 = true ∧ verlangenAnzahlZulaessig 39 14 = false := by decide

/-- **Satz (Verlangen von mehr Mitgliedern):** Genügt das Verlangen einer bestimmten Zahl von Mitgliedern, genügt es auch mit mehr
    Mitgliedern (bei sonst gleichen Eingaben). -/
theorem besonderer_akt_land_mono (b : Bool) (v v' f : Nat) (r : Bool) (h : v ≤ v')
    (hja : besondererAktLand b v f r = .ja) : besondererAktLand b v' f r = .ja := by
  unfold besondererAktLand at hja ⊢
  split at hja
  · simp_all
  · split at hja
    · simp at hja
    · split at hja
      · rename_i h1 h2 h3
        simp [h1, h2]
        omega
      · simp at hja

-- Anwendung auf konkrete Werte:
example : besondererAktLand false 13 12 true = .ja :=
  besonderer_akt_land_mono false 12 13 12 true (by decide) (by decide)

/-- **Satz (Bund: `nein` nur ohne jedes Verlangen):** Der Ausgang `nein` steht für „weder Beschluss noch Ersuchen noch Verlangen“. -/
theorem besonderer_akt_bund_nein_gdw (b : Bool) (n : Nat) (r : Bool) :
    besondererAktBund b n r = .nein ↔ (b = false ∧ r = false ∧ n = 0) := by
  unfold besondererAktBund
  cases b <;> cases r <;> by_cases h : n = 0 <;> simp [h]

-- Anwendung auf konkrete Werte:
example : besondererAktBund false 0 false = .nein := (besonderer_akt_bund_nein_gdw _ _ _).2 ⟨rfl, rfl, rfl⟩

/-! ## Fristen (Art 126d Abs 1, 127 Abs 5) -/

/-- **Satz (Berichtsfrist, alle Daten):** Die Vorlage ist genau dann rechtzeitig für `jahr`, wenn das Jahr der Vorlage nicht nach `jahr` liegt;
    jeder Tag eines Jahres bis einschließlich 31. Dezember zählt, jeder Tag eines späteren Jahres nicht. Voraussetzung: Monat höchstens 12,
    Tag höchstens 31 (sonst ist es kein Kalendertag; `⟨2026, 13, 1⟩` zählt nicht). Das Modell kennt keine Untergrenze: Ein früheres Jahr gilt als rechtzeitig. -/
theorem bericht_rechtzeitig_gdw (jahr : Nat) (v : Datum) (hm : v.monat ≤ 12) (ht : v.tag ≤ 31) :
    berichtRechtzeitig jahr v = true ↔ v.jahr ≤ jahr := by
  simp [berichtRechtzeitig, berichtsstichtag, Datum.le]
  rcases Nat.lt_trichotomy v.jahr jahr with h | h | h
  · simp [h, Nat.le_of_lt h]
  · by_cases h12 : v.monat < 12
    · simp [h, h12]
    · have : v.monat = 12 := by omega
      simp [h, this, ht]
  · simp [Nat.not_le.2 h, Nat.not_lt.2 (Nat.le_of_lt h), Nat.ne_of_gt h]

-- Anwendung auf konkrete Werte:
example : berichtRechtzeitig 2025 ⟨2025, 12, 31⟩ = true := (bericht_rechtzeitig_gdw 2025 _ (by decide) (by decide)).2 (by decide)

/-- **Beispiel:** Für 2026: 31. Dezember 2026 und 1. März 2026 rechtzeitig, 1. Jänner 2027 nicht. -/
example : berichtRechtzeitig 2026 ⟨2026, 12, 31⟩ = true ∧ berichtRechtzeitig 2026 ⟨2026, 3, 1⟩ = true ∧
    berichtRechtzeitig 2026 ⟨2027, 1, 1⟩ = false := by decide +kernel

/-- **Satz (früher ist nie später):** Geht die Mitteilung früher ein, bleibt sie rechtzeitig (für beliebige Daten). Das Modell kennt keine Untergrenze:
    Auch eine Mitteilung vor der Bekanntgabe gilt als rechtzeitig. -/
theorem mitteilung_rechtzeitig_frueher (bek m m' : Datum) (hle : Datum.le m' m = true)
    (h : mitteilungRechtzeitig bek m = true) : mitteilungRechtzeitig bek m' = true := by
  unfold mitteilungRechtzeitig at h ⊢
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h hle ⊢
  omega

-- Anwendung auf konkrete Werte:
example : mitteilungRechtzeitig ⟨2025, 1, 10⟩ ⟨2025, 2, 1⟩ = true :=
  mitteilung_rechtzeitig_frueher _ ⟨2025, 3, 1⟩ _ (by decide) (by decide)

/-- **Beispiel:** Bekanntgabe am 15. März 2026: Eingang am 15. Mai 2026 (früher als das Fristende 15. Juni 2026) ist rechtzeitig, wie die
    Mitteilung am Fristende selbst. -/
example : mitteilungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩ = true ∧ mitteilungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = true := by
  decide +kernel

/-- **Satz (Veröffentlichung, genau drei Ausgänge):** `ja` genau, wenn die Veröffentlichung streng nach der Vorlage liegt, `offen` genau am selben
    Tag, `nein` genau davor (für beliebige Daten; die strenge Ordnung ist die von `Datum.lt`). -/
theorem veroeffentlichung_gdw (v w : Datum) :
    (veroeffentlichungNachVorlage v w = .ja ↔ Datum.lt v w = true) ∧
    (veroeffentlichungNachVorlage v w = .offen ↔ v = w) ∧
    (veroeffentlichungNachVorlage v w = .nein ↔ (Datum.lt v w = false ∧ v ≠ w)) := by
  unfold veroeffentlichungNachVorlage
  by_cases h2 : v = w
  · subst h2
    have : Datum.lt v v = false := by simp [Datum.lt]
    simp [this]
  · by_cases h1 : Datum.lt v w = true <;> simp [h1, h2]

-- Anwendung auf konkrete Werte:
example : veroeffentlichungNachVorlage ⟨2025, 1, 1⟩ ⟨2025, 1, 2⟩ = .ja := (veroeffentlichung_gdw _ _).1.2 (by decide)

end AustrianLawLean.BVG.RechnungshofPruefung
