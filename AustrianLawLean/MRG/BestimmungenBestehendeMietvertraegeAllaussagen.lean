import AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege

/-!
# Allaussagen zu §§ 45, 46, 46a und 46b MRG: Anhebung bei Altverträgen, Eintritt, Fünfzehntel, Rundung

Fassung: wie `MRG.BestimmungenBestehendeMietvertraege` (RIS, geltende Fassung vom 15. Dezember 2026, MRG, `NOR40080543` für § 45, `NOR40080544` für § 46,
`NOR40080545` für § 46a, `NOR40021896` für § 46b). Dieses Modul ändert keine Definition; es beweist für alle Eingaben, was
`MRG.BestimmungenBestehendeMietvertraege` nur an einzelnen Werten prüft (`BestimmungenBestehendeMietvertraege.anhebung45_grenzen`,
`BestimmungenBestehendeMietvertraege.anhebung45_geschaeft_grenzen`, `BestimmungenBestehendeMietvertraege.zins46_beispiele`,
`BestimmungenBestehendeMietvertraege.runde_grenzen` und andere). Wortlaut, Rechtsprechung und Spannungen stehen im Kopf von
`MRG.BestimmungenBestehendeMietvertraege`; hier werden Normen nur genannt, nicht neu zitiert.

## Was bewiesen ist

* **Anhebung nach § 45 Abs 1.** Für alle Eingaben gibt es genau dann `.auf x`, wenn der Vertrag vor dem 1. März 1994 geschlossen wurde, kein Abbruch vorliegt, der bisherige Zins unter dem Betrag
  der Tabelle liegt und `x` dieser Betrag ist (`anhebung45_auf_gdw`); die Anhebung erhöht den Zins immer (`anhebung45_auf_erhoeht`); sinkt der bisherige Zins, bleibt die Anhebung bestehen
  (`anhebung45_auf_mono`); der Abbruch schlägt jeden anderen Ausgang außer ‚nicht erfasst‘ (`anhebung45_abbruch_vor_zins`).
  Ist die Tabelle geordnet (D unbrauchbar ≤ C ≤ B ≤ A), so ist kein Betrag höher als A, und eine schlechtere Ausstattung bringt nie einen höheren Betrag
  (`satz45_betrag_le_a`, `satz45_betrag_kategorien_geordnet`); in der Tabelle des Abs 1 steht eine Geschäftsräumlichkeit bei Kategorie A (`satz45_betrag_geschaeftsraum`, Entfaltung). Für Geschäftsräumlichkeiten gilt `anhebung45` nur, wenn der zulässige Zins die Schwelle erreicht; darunter geht Abs 2 vor (`anhebung45Geschaeft`).
* **Geschäftsräumlichkeiten nach § 45 Abs 2.** `.aufZweiDrittelVon z` setzt voraus, dass der zulässige Zins unter der Schwelle liegt und der bisherige Zins unter zwei Dritteln davon
  (`anhebung45_geschaeft_zweidrittel_gdw`), und dass er auch unter dem Betrag der Kategorie A liegt; die Anhebung geht über den bisherigen Zins (`anhebung45_geschaeft_zweidrittel_erhoeht`). **Offen:** Liegt der bisherige Zins
  unter zwei Dritteln, aber nicht unter dem Betrag der Kategorie A, gibt das Modell `.offenAbs1Voraussetzung` (`abs2_voraussetzung_abs1_offen`: bei zulässigen 2,63 Euro und bisher 1,75 Euro; Abs 1 sagt für 1,75 Euro ‚nicht niedriger‘).
  **Lesart:** Abs 2 gilt ‚abweichend von Abs. 1‘ insgesamt, auch von dessen Voraussetzung; dann wäre die Anhebung zulässig. **Gegenlesart:** ‚nur‘ begrenzt das Ziel, die Voraussetzung bleibt; dann nicht. Kein Rechtssatz dazu gelesen. Das Beispiel ist nur mit den Beträgen des Gesetzestextes (`grundbetraege`) bewiesen.
* **Eintritt nach § 46.** Der Höchstbetrag der Erhöhung liegt nie über der Schwelle (2,64 Euro, valorisiert, `zins46_erhoehung_le_schwelle`), nie über dem nach § 16 zulässigen Betrag und immer über
  dem bisherigen Zins (`zins46_erhoehung_bedingungen`). Wer als Ehegatte, Lebensgefährte oder minderjähriges Kind eintritt und noch nicht alle Genannten weg sind, löst nie eine Erhöhung nach Abs 2 aus (Voraussetzung: der Vertrag bestand am 1. März 1994; Abs 1 lässt ‚den Hauptmietzins, den er ohne den Eintritt begehren dürfte‘ unberührt, also auch eine Anhebung nach § 45; das Modell gibt `.bisherigerZins`), mit oder ohne
  sonstige Angehörige und welche Beträge es auch sind (`zins46_abs1_schuetzt`). Offene Ersatzansprüche nach § 10 ändern nur, ob angehoben werden darf, nicht den Betrag: Wo ohne sie
  `.erhoehungBis` herauskäme, kommt mit ihnen `.gehindertDurchErsatz`, sonst bleibt alles gleich (`zins46_ersatz_nur_hinderung`). Ein höherer Zinsrahmen (valorisierte Schwelle) senkt den Höchstbetrag nie
  (`zins46_schwelle_mono`).
* **Fünfzehntel nach § 46a Abs 2.** ‚Anhebungsjahr‘ ist das Todesjahr bzw. das Jahr des Begehrens. Im Anhebungsjahr und davor gilt der bisherige Zins, ohne die Valorisierung nach § 16 Abs 6 (nicht modelliert) beträgt jeder Jahresschritt gleich viel (`zinsFuenfzehntel_schritt`), er ist positiv, wenn der bisherige Zins
  unter dem angemessenen liegt (`zinsFuenfzehntel_streng`; die Umkehrung ist nicht eigens bewiesen), und nach fünfzehn Jahren ist der angemessene Zins erreicht, sofern der bisherige nicht über dem angemessenen liegt (`zinsFuenfzehntel_erreicht`).
* **Wirkung und Rundung nach § 46b.** Ohne Schriftform ist die Wirkung immer `.ungeregelt` (`wirkung46b_ohne_schriftform`); `.keinVerlustFuerKalenderjahr` setzt ein schriftliches, verspätetes Begehren bei schrittweiser
  Anhebung voraus (`wirkung46b_kein_verlust_gdw`). Die Rundung: ein halber Cent rundet ab, mehr als ein halber auf, für jeden Centbetrag (`runde_halber_cent`, `runde_ueber_halbem_cent`); genau ausgedrückt
  `runde_eq` (Entfaltung) (Rest über 50 rundet auf), monoton (`runde46b_mono`), und ganze Cent bleiben unverändert (`runde_ganze_cent`).

**Annahmen:** Wie im Hauptmodul: Beträge in Cent je Quadratmeter und Monat (Hundertstelcent, wo es dort so steht); Tabelle `Satz45` als Parameter (valorisiert nach § 16 Abs 6); Zulässigkeit nach bisherigem Recht, Brauchbarkeit,
Abbruch und offene Ersatzansprüche sind Eingaben. Die Ordnung der Tabelle (D ≤ C ≤ B ≤ A) ist eine Voraussetzung der Sätze, die sie nennen; `grundbetraege`, `betraegeAb2023` und `betraegeAb2026` erfüllen sie
(`grundbetraege_geordnet`, `betraege_ab2023_geordnet`, `betraege_ab2026_geordnet`).

## Nicht bewiesen

* Die Monotonie von `BestimmungenBestehendeMietvertraege.begehrenRechtzeitig` im Zugangstag (ein früherer Zugang bleibt rechtzeitig): sie folgt aus `Datum.plusMonate_mono` nur über eine Brücke von `toTag` zu `Datum.le`, die hier nicht gebaut ist.
* Die Verträglichkeit von `BestimmungenBestehendeMietvertraege.monateZwischen` mit `Datum.plusMonate` an Monatsenden.
* Die Valorisierung des fehlenden Betrags in § 46a Abs 2 (im Hauptmodul nicht modelliert).

## Mutationstest

Geprüft am 21. Dezember 2026 mit tools/mutiere.py an `MRG.BestimmungenBestehendeMietvertraege` mit den Sätzen dieses Moduls (`--saetze-in`; mutiert nur `zins46`, `anhebung45`, `anhebung45Geschaeft`, `zinsFuenfzehntel`, `wirkung46b`, `runde`, `Satz45.betrag`, `begehrenRechtzeitig`, `inAbs1Genannt`): 78 Mutanten, 77 gültig, 77 getötet, 0 überlebt, 1 ungültig. An den Definitionen dieses Moduls (`geordnet`): drei Mutanten der Ordnung überlebten zunächst (strengere Vergleiche, deren Sätze weiter beweisbar sind); das Beispiel mit der gleichen Tabelle bei `geordnet` tötet sie. Nach der Änderung an `anhebung45Geschaeft` am 22. Dezember 2026 (nur diese Definition und `betraegeAb2026` des Hauptmoduls): 31 Mutanten, 31 gültig, 31 getötet.

## Nicht modelliert

Wie in `MRG.BestimmungenBestehendeMietvertraege`; dieses Modul fügt keine Stelle hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 46, 46a, 46b MRG (Allaussagen) | `abs2_voraussetzung_abs1_offen`, `zins46_schwelle_mono`, `zins46_ersatz_nur_hinderung`, `zinsFuenfzehntel_erreicht`, `runde_halber_cent`

namespace AustrianLawLean.MRG.BestimmungenBestehendeMietvertraegeAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (vor)
open AustrianLawLean.MRG.Mietzins (Kategorie)
open AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege

/-! ## § 45 Abs 1: Anhebung -/

/-- Entfaltung von `anhebung45` (ausgewiesen): § 45 Abs 1: `.auf x` genau dann, wenn der Vertrag vor dem 1. März 1994 geschlossen wurde, kein Abbruch vorliegt, der bisherige Zins unter dem Betrag der Tabelle liegt und `x` dieser Betrag ist. -/
theorem anhebung45_auf_gdw (s : Satz45) (abschluss : Datum) (g : Bool) (k : Kategorie) (br : Bool) (bisher : Nat) (abbruch : Bool) (x : Nat) :
    anhebung45 s abschluss g k br bisher abbruch = .auf x ↔
      (vor abschluss maerz1994 = true ∧ abbruch = false ∧ bisher < s.betrag g k br ∧ x = s.betrag g k br) := by
  unfold anhebung45
  by_cases h1 : vor abschluss maerz1994 = true <;> by_cases h2 : abbruch = true <;>
    by_cases h3 : bisher < s.betrag g k br <;> simp [h1, h2, h3, eq_comm]

/-- Beispiel zu `anhebung45_auf_gdw`: Kategorie B, 1,31 Euro bisher, Vertrag vom 28. Februar 1994: Anhebung auf 1,32 Euro. -/
example : anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .b true 131 false = .auf 132 :=
  (anhebung45_auf_gdw _ _ _ _ _ _ _ _).2 ⟨by decide, rfl, by decide, by decide⟩

/-- Die Anhebung nach Abs 1 erhöht den Zins immer: der angehobene Betrag liegt über dem bisherigen. -/
theorem anhebung45_auf_erhoeht (s : Satz45) (abschluss : Datum) (g : Bool) (k : Kategorie) (br : Bool) (bisher : Nat) (abbruch : Bool) (x : Nat)
    (h : anhebung45 s abschluss g k br bisher abbruch = .auf x) : bisher < x := by
  obtain ⟨_, _, h3, h4⟩ := (anhebung45_auf_gdw _ _ _ _ _ _ _ _).1 h
  omega

/-- Beispiel zu `anhebung45_auf_erhoeht`: von 87 auf 88 Cent. -/
example : 87 < 88 := anhebung45_auf_erhoeht grundbetraege ⟨1994, 2, 28⟩ false .c true 87 false 88 (by decide)

/-- Sinkt der bisherige Zins, so bleibt die Anhebung auf denselben Betrag bestehen. -/
theorem anhebung45_auf_mono (s : Satz45) (abschluss : Datum) (g : Bool) (k : Kategorie) (br : Bool) (b1 b2 : Nat) (abbruch : Bool) (x : Nat)
    (hb : b2 ≤ b1) (h : anhebung45 s abschluss g k br b1 abbruch = .auf x) :
    anhebung45 s abschluss g k br b2 abbruch = .auf x := by
  obtain ⟨h1, h2, h3, h4⟩ := (anhebung45_auf_gdw _ _ _ _ _ _ _ _).1 h
  exact (anhebung45_auf_gdw _ _ _ _ _ _ _ _).2 ⟨h1, h2, by omega, h4⟩

/-- Beispiel zu `anhebung45_auf_mono`: bei 174 Cent wird auf 175 angehoben, bei 100 Cent ebenso. -/
example : anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .a true 100 false = .auf 175 :=
  anhebung45_auf_mono _ _ _ _ _ 174 100 _ _ (by decide) (by decide)

/-- Entfaltung (ausgewiesen). Satz 3 (Abbruch): Bei einem vor dem 1. März 1994 geschlossenen Vertrag ist der Ausgang mit Abbruch immer `.abbruchHindert`, gleichgültig, wie hoch der bisherige Zins ist. -/
theorem anhebung45_abbruch_vor_zins (s : Satz45) (abschluss : Datum) (g : Bool) (k : Kategorie) (br : Bool) (bisher : Nat)
    (h : vor abschluss maerz1994 = true) : anhebung45 s abschluss g k br bisher true = .abbruchHindert := by
  simp [anhebung45, h]

/-- Beispiel zu `anhebung45_abbruch_vor_zins`: auch bei 0 Cent bisher. -/
example : anhebung45 grundbetraege ⟨1994, 2, 28⟩ false .a true 0 true = .abbruchHindert :=
  anhebung45_abbruch_vor_zins _ _ _ _ _ _ (by decide)

/-- Entfaltung (ausgewiesen). Ein am oder nach dem 1. März 1994 geschlossener Vertrag ist nie erfasst, gleichgültig, was sonst gilt. -/
theorem anhebung45_nicht_erfasst (s : Satz45) (abschluss : Datum) (g : Bool) (k : Kategorie) (br : Bool) (bisher : Nat) (abbruch : Bool)
    (h : vor abschluss maerz1994 = false) : anhebung45 s abschluss g k br bisher abbruch = .nichtErfasst := by
  simp [anhebung45, h]

/-- Beispiel: Abschluss am 1. März 1994. -/
example : anhebung45 grundbetraege ⟨1994, 3, 1⟩ false .a true 0 false = .nichtErfasst :=
  anhebung45_nicht_erfasst _ _ _ _ _ _ _ (by decide)

/-! ## Die Tabelle des § 45 -/

/-- Die Tabelle ist geordnet: D unbrauchbar ≤ C ≤ B ≤ A. -/
def geordnet (s : Satz45) : Prop := s.d ≤ s.c ∧ s.c ≤ s.b ∧ s.b ≤ s.a

instance (s : Satz45) : Decidable (geordnet s) := by unfold geordnet; infer_instance

/-- Auch eine Tabelle mit lauter gleichen Beträgen ist geordnet (die Ordnung ist nicht streng), und eine verkehrte nicht. -/
example : geordnet ⟨1, 1, 1, 1, 1⟩ ∧ ¬ geordnet ⟨1, 2, 1, 1, 1⟩ ∧ ¬ geordnet ⟨1, 1, 2, 1, 1⟩ ∧ ¬ geordnet ⟨1, 1, 1, 2, 1⟩ := by decide

/-- Die Zahlen des Gesetzestextes sind geordnet. -/
theorem grundbetraege_geordnet : geordnet grundbetraege := by decide

/-- Die Beträge ab 1. Juli 2023 sind geordnet. -/
theorem betraege_ab2023_geordnet : geordnet betraegeAb2023 := by decide

/-- Die Beträge ab 1. April 2026 sind geordnet. -/
theorem betraege_ab2026_geordnet : geordnet betraegeAb2026 := by decide

/-- Entfaltung (ausgewiesen): Im Betrag der Tabelle des Abs 1 steht eine Geschäftsräumlichkeit bei Kategorie A; ob Abs 2 vorgeht, sagt dieser Satz nicht. Gleichgültig, was Kategorie und Brauchbarkeit auch sind (Abs 1 Satz 1: „Wohnung der Ausstattungskategorie A oder eine Geschäftsräumlichkeit“). -/
theorem satz45_betrag_geschaeftsraum (s : Satz45) (k : Kategorie) (br : Bool) : s.betrag true k br = s.a := by
  simp [Satz45.betrag]

/-- Beispiel: Geschäftsräumlichkeit mit Kategorie D, unbrauchbar: 1,75 Euro. -/
example : grundbetraege.betrag true .d false = 175 := satz45_betrag_geschaeftsraum _ _ _

/-- Bei geordneter Tabelle ist kein Betrag höher als der der Kategorie A. -/
theorem satz45_betrag_le_a (s : Satz45) (hs : geordnet s) (g : Bool) (k : Kategorie) (br : Bool) : s.betrag g k br ≤ s.a := by
  obtain ⟨h1, h2, h3⟩ := hs
  cases g <;> cases k <;> cases br <;> simp [Satz45.betrag] <;> omega

/-- Beispiel: höchstens 2,99 Euro nach den Beträgen ab 2026. -/
example : betraegeAb2026.betrag false .d false ≤ 299 := satz45_betrag_le_a _ betraege_ab2026_geordnet _ _ _

/-- Bei geordneter Tabelle bringt eine schlechtere Ausstattung nie einen höheren Betrag: D unbrauchbar ≤ D brauchbar = C ≤ B ≤ A (Wohnungen). -/
theorem satz45_betrag_kategorien_geordnet (s : Satz45) (hs : geordnet s) :
    s.betrag false .d false ≤ s.betrag false .d true ∧ s.betrag false .d true = s.betrag false .c true ∧
    s.betrag false .c true ≤ s.betrag false .b true ∧ s.betrag false .b true ≤ s.betrag false .a true := by
  obtain ⟨h1, h2, h3⟩ := hs
  simp [Satz45.betrag]
  omega

/-- Beispiel: 0,66 ≤ 0,88 = 0,88 ≤ 1,32 ≤ 1,75. -/
example : grundbetraege.betrag false .d false ≤ grundbetraege.betrag false .d true := (satz45_betrag_kategorien_geordnet _ grundbetraege_geordnet).1

/-! ## § 45 Abs 2: Geschäftsräumlichkeiten -/

/-- Entfaltung von `anhebung45Geschaeft` (ausgewiesen): § 45 Abs 2: `.aufZweiDrittelVon z` genau dann, wenn der Vertrag vor dem 1. März 1994 geschlossen wurde, kein Abbruch vorliegt, der zulässige Zins `z` unter der Schwelle liegt
    der bisherige Zins unter zwei Dritteln davon (`3 * bisher < 2 * z`) und unter dem Betrag der Kategorie A (sonst offen, `abs2_voraussetzung_abs1_offen`). -/
theorem anhebung45_geschaeft_zweidrittel_gdw (s : Satz45) (abschluss : Datum) (zulaessig bisher : Nat) (abbruch : Bool) (z : Nat) :
    anhebung45Geschaeft s abschluss zulaessig bisher abbruch = .aufZweiDrittelVon z ↔
      (vor abschluss maerz1994 = true ∧ abbruch = false ∧ zulaessig < s.schwelle ∧ 3 * bisher < 2 * zulaessig ∧ bisher < s.a ∧ z = zulaessig) := by
  unfold anhebung45Geschaeft
  by_cases h1 : vor abschluss maerz1994 = true <;> by_cases h2 : abbruch = true <;>
    by_cases h3 : zulaessig < s.schwelle <;> by_cases h4 : 3 * bisher < 2 * zulaessig <;> by_cases h5 : bisher < s.a <;>
    simp [h1, h2, h3, h4, h5, eq_comm]

/-- Beispiel: zulässig 150, bisher 99 Cent: zwei Drittel von 150 sind 100. -/
example : anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 150 99 false = .aufZweiDrittelVon 150 :=
  (anhebung45_geschaeft_zweidrittel_gdw _ _ _ _ _ _).2 ⟨by decide, rfl, by decide, by decide, by decide, rfl⟩

/-- Die Anhebung auf zwei Drittel erhöht den Zins: Zwei Drittel des zulässigen Betrags liegen über dem bisherigen (`3 * bisher < 2 * z`). -/
theorem anhebung45_geschaeft_zweidrittel_erhoeht (s : Satz45) (abschluss : Datum) (zulaessig bisher : Nat) (abbruch : Bool) (z : Nat)
    (h : anhebung45Geschaeft s abschluss zulaessig bisher abbruch = .aufZweiDrittelVon z) : 3 * bisher < 2 * z := by
  obtain ⟨_, _, _, h4, _, h5⟩ := (anhebung45_geschaeft_zweidrittel_gdw _ _ _ _ _ _).1 h
  omega

/-- Beispiel: 3 · 99 < 2 · 150. -/
example : 3 * 99 < 2 * 150 := anhebung45_geschaeft_zweidrittel_erhoeht grundbetraege ⟨1994, 2, 28⟩ 150 99 false 150 (by decide)

/-- **Offene Lesart (§ 45 Abs 2 gegen die Voraussetzung des Abs 1):** Bei zulässigen 2,63 Euro und bisher 1,75 Euro liegen zwei Drittel (rund 1,7533 Euro) über dem bisherigen Zins, während Abs 1 auf den Betrag der
    Kategorie A (1,75 Euro) nichts anheben lässt. Unter der Lesart, dass Abs 2 auch die Voraussetzung des Abs 1 ersetzt, wäre die Anhebung zulässig, unter der Gegenlesart nicht; das Modell gibt `.offenAbs1Voraussetzung`.
    Bei 1,74 Euro bisher stimmen beide Lesarten überein. -/
theorem abs2_voraussetzung_abs1_offen :
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 263 175 false = .offenAbs1Voraussetzung ∧
    anhebung45Geschaeft grundbetraege ⟨1994, 2, 28⟩ 263 174 false = .aufZweiDrittelVon 263 ∧
    anhebung45 grundbetraege ⟨1994, 2, 28⟩ true .a true 175 false = .bisherNichtNiedriger := by
  decide

/-! ## § 46: Eintritt -/

/-- Entfaltung von `zins46` (ausgewiesen, kein eigener Rechtsgedanke): § 46 Abs 2: Die Erhöhung bis `h` gibt es genau dann, wenn der Vertrag am 1. März 1994 bestand, Personen eingetreten sind, nicht (ein in Abs 1 Genannter ohne dass alle Genannten weg sind) vorliegt,
    der bisherige Zins unter dem Mindestbetrag aus zulässigem Betrag und Schwelle liegt, kein Ersatzanspruch offen ist und `h` dieser Mindestbetrag ist. -/
theorem zins46_erhoehung_gdw (s : Satz45) (best : Bool) (e : Eintretende) (weg : Bool) (zulaessig bisher : Nat) (ersatz : Bool) (h : Nat) :
    zins46 s best e weg zulaessig bisher ersatz = .erhoehungBis h ↔
      (best = true ∧ (inAbs1Genannt e = true ∨ e.sonstigeAngehoerige = true) ∧ ¬(inAbs1Genannt e = true ∧ weg = false) ∧
        bisher < min zulaessig s.schwelle ∧ ersatz = false ∧ h = min zulaessig s.schwelle) := by
  unfold zins46
  generalize inAbs1Genannt e = a
  generalize e.sonstigeAngehoerige = b
  cases best <;> cases weg <;> cases ersatz <;> cases a <;> cases b <;>
    by_cases hc : bisher < min zulaessig s.schwelle <;> simp [hc] <;> omega

/-- § 46 Abs 2: Der Höchstbetrag der Erhöhung liegt nie über der Schwelle, nie über dem zulässigen Betrag, der bisherige Zins liegt darunter, und es liegt kein offener Ersatzanspruch vor. -/
theorem zins46_erhoehung_bedingungen (s : Satz45) (best : Bool) (e : Eintretende) (weg : Bool) (zulaessig bisher : Nat) (ersatz : Bool) (h : Nat)
    (hz : zins46 s best e weg zulaessig bisher ersatz = .erhoehungBis h) :
    h ≤ s.schwelle ∧ h ≤ zulaessig ∧ bisher < h ∧ ersatz = false := by
  obtain ⟨_, _, _, h4, h5, h6⟩ := (zins46_erhoehung_gdw _ _ _ _ _ _ _ _).1 hz
  refine ⟨by omega, by omega, by omega, h5⟩

/-- Beispiel zu `zins46_erhoehung_bedingungen`: Erhöhung auf 200 bei zulässigen 200 und Schwelle 264 (nicht über beiden), bisher 100, kein offener Ersatzanspruch. -/
example : 200 ≤ grundbetraege.schwelle ∧ 200 ≤ 200 ∧ 100 < 200 ∧ (false = false) :=
  zins46_erhoehung_bedingungen grundbetraege true ⟨false, false, true⟩ false 200 100 false 200 (by decide)

/-- Der Höchstbetrag der Erhöhung nach § 46 Abs 2 liegt nie über der Schwelle (2,64 Euro, valorisiert), für alle Eingaben. -/
theorem zins46_erhoehung_le_schwelle (s : Satz45) (best : Bool) (e : Eintretende) (weg : Bool) (zulaessig bisher : Nat) (ersatz : Bool) (h : Nat)
    (hz : zins46 s best e weg zulaessig bisher ersatz = .erhoehungBis h) : h ≤ s.schwelle :=
  (zins46_erhoehung_bedingungen _ _ _ _ _ _ _ _ hz).1

/-- Beispiel: Mit den Beträgen ab 2023 liegt die Erhöhung nie über 4,47 Euro (447 Cent). -/
example : ∀ h, zins46 betraegeAb2023 true ⟨false, false, true⟩ false 600 100 false = .erhoehungBis h → h ≤ 447 :=
  fun _ hz => zins46_erhoehung_le_schwelle _ _ _ _ _ _ _ _ hz

/-- **§ 46 Abs 1:** Tritt ein Ehegatte, Lebensgefährte, ein minderjähriges Kind oder auf Grund gerichtlicher Anordnung jemand ein (`inAbs1Genannt`), und sind noch nicht alle Genannten weg,
    gibt es keine Erhöhung wegen des Eintritts (das Modell gibt `.bisherigerZins`; Entfaltung von `zins46`, ausgewiesen): für alle Beträge, mit oder ohne sonstige Angehörige und mit oder ohne offene Ersatzansprüche. -/
theorem zins46_abs1_schuetzt (s : Satz45) (e : Eintretende) (zulaessig bisher : Nat) (ersatz : Bool)
    (h1 : inAbs1Genannt e = true) : zins46 s true e false zulaessig bisher ersatz = .bisherigerZins := by
  simp [zins46, h1]

/-- Beispiel: Ehegatte mit sonstigen Angehörigen, 400 zulässig, 100 bisher, Ersatzansprüche offen: weiterhin der bisherige Zins. -/
example : zins46 grundbetraege true ⟨true, false, true⟩ false 400 100 true = .bisherigerZins :=
  zins46_abs1_schuetzt _ _ _ _ _ (by decide)

/-- Offene Ersatzansprüche nach § 10 ändern nur, ob angehoben werden darf, nie den Betrag: Gäbe es ohne sie `.erhoehungBis`, so gibt es mit ihnen `.gehindertDurchErsatz`; sonst bleibt der Ausgang gleich. -/
theorem zins46_ersatz_nur_hinderung (s : Satz45) (best : Bool) (e : Eintretende) (weg : Bool) (zulaessig bisher : Nat) :
    (∀ h, zins46 s best e weg zulaessig bisher false = .erhoehungBis h → zins46 s best e weg zulaessig bisher true = .gehindertDurchErsatz) ∧
    ((∀ h, zins46 s best e weg zulaessig bisher false ≠ .erhoehungBis h) →
      zins46 s best e weg zulaessig bisher true = zins46 s best e weg zulaessig bisher false) := by
  unfold zins46
  generalize inAbs1Genannt e = a
  generalize e.sonstigeAngehoerige = b
  cases best <;> cases weg <;> cases a <;> cases b <;>
    by_cases hc : bisher < min zulaessig s.schwelle <;> simp [hc]

/-- Beispiel: 100 bisher, 400 zulässig, sonstige Angehörige: ohne Ersatzanspruch Erhöhung bis 264, mit ihm gehindert. -/
example : zins46 grundbetraege true ⟨false, false, true⟩ false 400 100 false = .erhoehungBis 264 ∧
    zins46 grundbetraege true ⟨false, false, true⟩ false 400 100 true = .gehindertDurchErsatz := by
  decide

/-- Ein höherer Zinsrahmen (valorisierte Schwelle) senkt den Höchstbetrag nie: Ist die Erhöhung bei der Schwelle `s1` möglich, so ist sie bei `s2 ≥ s1` möglich und mindestens so hoch. -/
theorem zins46_schwelle_mono (s1 s2 : Satz45) (hs : s1.schwelle ≤ s2.schwelle) (best : Bool) (e : Eintretende) (weg : Bool) (zulaessig bisher : Nat) (ersatz : Bool) (h : Nat)
    (hz : zins46 s1 best e weg zulaessig bisher ersatz = .erhoehungBis h) :
    ∃ h', zins46 s2 best e weg zulaessig bisher ersatz = .erhoehungBis h' ∧ h ≤ h' := by
  obtain ⟨a1, a2, a3, a4, a5, a6⟩ := (zins46_erhoehung_gdw _ _ _ _ _ _ _ _).1 hz
  refine ⟨min zulaessig s2.schwelle, (zins46_erhoehung_gdw _ _ _ _ _ _ _ _).2 ⟨a1, a2, a3, by omega, a5, rfl⟩, by omega⟩

/-- Beispiel: Von 2,64 auf 4,47 Euro steigt der Höchstbetrag von 264 auf 400 (zulässig 400). -/
example : ∃ h', zins46 betraegeAb2023 true ⟨false, false, true⟩ false 400 100 false = .erhoehungBis h' ∧ 264 ≤ h' :=
  zins46_schwelle_mono grundbetraege betraegeAb2023 (by decide) _ _ _ _ _ _ _ (by decide)

/-! ## § 46a Abs 2: Fünfzehntel -/

/-- Entfaltung (ausgewiesen). Im Anhebungsjahr und davor gilt der bisherige Zins (in Fünfzehntelcent). -/
theorem zinsFuenfzehntel_vor_beginn (anhebungsjahr jahr bisher angemessen : Nat) (h : jahr ≤ anhebungsjahr) :
    zinsFuenfzehntel anhebungsjahr jahr bisher angemessen = 15 * bisher := by
  unfold zinsFuenfzehntel
  have : jahr - anhebungsjahr = 0 := by omega
  simp [this]

/-- Beispiel: Ein Jahr vor dem Todesjahr 2030 gilt der bisherige Zins. -/
example : zinsFuenfzehntel 2030 2029 150 600 = 15 * 150 := zinsFuenfzehntel_vor_beginn _ _ _ _ (by decide)

/-- Ohne die Valorisierung des fehlenden Betrags nach § 16 Abs 6 (nicht modelliert) ist jeder der fünfzehn Jahresschritte gleich groß: Ein Jahr später (innerhalb der fünfzehn Jahre) beträgt der Zins genau `angemessen - bisher` mehr. -/
theorem zinsFuenfzehntel_schritt (anhebungsjahr jahr bisher angemessen : Nat) (h1 : anhebungsjahr ≤ jahr) (h2 : jahr < anhebungsjahr + 15) :
    zinsFuenfzehntel anhebungsjahr (jahr + 1) bisher angemessen = zinsFuenfzehntel anhebungsjahr jahr bisher angemessen + (angemessen - bisher) := by
  unfold zinsFuenfzehntel
  have e1 : min (jahr + 1 - anhebungsjahr) 15 = min (jahr - anhebungsjahr) 15 + 1 := by omega
  rw [e1, Nat.add_mul, Nat.one_mul]
  omega

/-- Beispiel: Vom Jahr 2031 auf 2032 steigt der Zins um 450 Fünfzehntelcent, also 30 Cent (angemessen 600, bisher 150 Cent). -/
example : zinsFuenfzehntel 2030 2032 150 600 = zinsFuenfzehntel 2030 2031 150 600 + (600 - 150) :=
  zinsFuenfzehntel_schritt _ _ _ _ (by decide) (by decide)

/-- Nach fünfzehn Jahren und danach ist der angemessene Zins erreicht (in Fünfzehntelcent), wenn der bisherige Zins nicht über dem angemessenen liegt. -/
theorem zinsFuenfzehntel_erreicht (anhebungsjahr jahr bisher angemessen : Nat) (h : anhebungsjahr + 15 ≤ jahr) (hb : bisher ≤ angemessen) :
    zinsFuenfzehntel anhebungsjahr jahr bisher angemessen = 15 * angemessen := by
  unfold zinsFuenfzehntel
  have e1 : min (jahr - anhebungsjahr) 15 = 15 := by omega
  rw [e1]
  omega

/-- Beispiel: 2045 und 2100 (Todesjahr 2030). -/
example : zinsFuenfzehntel 2030 2045 150 600 = 15 * 600 ∧ zinsFuenfzehntel 2030 2100 150 600 = 15 * 600 :=
  ⟨zinsFuenfzehntel_erreicht _ _ _ _ (by decide) (by decide), zinsFuenfzehntel_erreicht _ _ _ _ (by decide) (by decide)⟩

/-- Innerhalb der fünfzehn Jahre steigt der Zins streng, wenn der bisherige Zins unter dem angemessenen liegt. -/
theorem zinsFuenfzehntel_streng (anhebungsjahr jahr bisher angemessen : Nat) (h1 : anhebungsjahr ≤ jahr) (h2 : jahr < anhebungsjahr + 15) (hb : bisher < angemessen) :
    zinsFuenfzehntel anhebungsjahr jahr bisher angemessen < zinsFuenfzehntel anhebungsjahr (jahr + 1) bisher angemessen := by
  rw [zinsFuenfzehntel_schritt _ _ _ _ h1 h2]
  omega

/-- Beispiel: 2044 gegen 2045. -/
example : zinsFuenfzehntel 2030 2044 150 600 < zinsFuenfzehntel 2030 2045 150 600 :=
  zinsFuenfzehntel_streng _ _ _ _ (by decide) (by decide) (by decide)

/-! ## § 46b: Begehren und Rundung -/

/-- Entfaltung (ausgewiesen). Ohne Schriftform ist die Wirkung eines Begehrens immer `.ungeregelt`, wann auch zugegangen und welche Anhebungsart. -/
theorem wirkung46b_ohne_schriftform (zugang zinstermin : Datum) (schrittweise : Bool) :
    wirkung46b false zugang zinstermin schrittweise = .ungeregelt := by
  simp [wirkung46b]

/-- Beispiel: Zugang im April für den 1. Juni, schrittweise Anhebung, aber nicht schriftlich. -/
example : wirkung46b false ⟨2024, 4, 1⟩ ⟨2024, 6, 1⟩ true = .ungeregelt := wirkung46b_ohne_schriftform _ _ _

/-- Entfaltung (ausgewiesen). `.keinVerlustFuerKalenderjahr` genau dann, wenn schriftlich, verspätet und schrittweise nach § 46a Abs 2 bis 4. -/
theorem wirkung46b_kein_verlust_gdw (zugang zinstermin : Datum) (schriftlich schrittweise : Bool) :
    wirkung46b schriftlich zugang zinstermin schrittweise = .keinVerlustFuerKalenderjahr ↔
      (schriftlich = true ∧ begehrenRechtzeitig schriftlich zugang zinstermin = false ∧ schrittweise = true) := by
  unfold wirkung46b
  cases schriftlich
  · simp [begehrenRechtzeitig]
  · cases hr : begehrenRechtzeitig true zugang zinstermin <;> cases schrittweise <;> simp

/-- Beispiel: verspätet (2. Mai für den 1. Juni), schriftlich, schrittweise. -/
example : wirkung46b true ⟨2024, 5, 2⟩ ⟨2024, 6, 1⟩ true = .keinVerlustFuerKalenderjahr :=
  (wirkung46b_kein_verlust_gdw _ _ _ _).2 ⟨rfl, by decide +kernel, rfl⟩

/-- Entfaltung von `runde` (ausgewiesen): Die Rundung nach Satz 3 in Worten der Zahlen: Rest bis 50 Hundertstelcent rundet ab, Rest ab 51 auf. -/
theorem runde_eq (h : Nat) : runde h = h / 100 + (if 50 < h % 100 then 1 else 0) := by
  unfold runde
  split <;> omega

/-- Ein halber Cent rundet ab: für jeden Centbetrag `c` (auch `c = 0`). -/
theorem runde_halber_cent (c : Nat) : runde (100 * c + 50) = c := by
  unfold runde
  omega

/-- Mehr als ein halber Cent rundet auf: für jeden Centbetrag `c` und jeden Rest von 51 bis 99. -/
theorem runde_ueber_halbem_cent (c r : Nat) (h1 : 50 < r) (h2 : r < 100) : runde (100 * c + r) = c + 1 := by
  unfold runde
  omega

/-- Weniger als ein halber Cent rundet ab: für jeden Centbetrag `c` und jeden Rest unter 50. -/
theorem runde_unter_halbem_cent (c r : Nat) (h : r < 50) : runde (100 * c + r) = c := by
  unfold runde
  omega

/-- Ganze Cent bleiben unverändert. -/
theorem runde_ganze_cent (c : Nat) : runde (100 * c) = c := by
  unfold runde
  omega

/-- Die Rundung ist monoton: Ein größerer Betrag wird nie auf weniger gerundet. -/
theorem runde46b_mono (h1 h2 : Nat) (h : h1 ≤ h2) : runde h1 ≤ runde h2 := by
  unfold runde
  omega

/-- Beispiele für alle Rundungssätze: 4550 Hundertstelcent (45,50 Cent) auf 45, 4551 auf 46, 4549 auf 45, 4500 auf 45. -/
example : runde 4550 = 45 ∧ runde 4551 = 46 ∧ runde 4549 = 45 ∧ runde 4500 = 45 ∧ runde 0 = 0 :=
  ⟨runde_halber_cent 45, by simpa using runde_ueber_halbem_cent 45 51 (by decide) (by decide),
    by simpa using runde_unter_halbem_cent 45 49 (by decide), runde_ganze_cent 45, by decide⟩

/-- Beispiel zu `runde46b_mono` und `runde_eq`: 149 ≤ 151 und 1 ≤ 2; 151 hat Rest 51 über 50, also 1 + 1. -/
example : runde 149 ≤ runde 151 ∧ runde 151 = 151 / 100 + (if 50 < 151 % 100 then 1 else 0) :=
  ⟨runde46b_mono _ _ (by decide), runde_eq 151⟩

end AustrianLawLean.MRG.BestimmungenBestehendeMietvertraegeAllaussagen
