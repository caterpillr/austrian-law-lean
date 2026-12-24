import AustrianLawLean.LandesAbg.JagdFischerei

/-!
# Jagd- und Fischereiabgaben der Länder: Allaussagen statt Einzelwerte

Fassung: wie `LandesAbg.JagdFischerei` (RIS, Landesrecht, geltende Fassung am 7. Dezember 2026). Den Wortlaut der Landesgesetze und die
Dokumentnummern (`LKT40011973`, `LKT12000312`, `LOO40001942`, `LOO40001943`, `LST40009800`, `LST40009805`, `LTI40009620`, `LTI40004819`,
`LVB40004799`, `LSB40011199`) nennt der Kopf von `LandesAbg.JagdFischerei`; dieses Modul ändert dort nichts, es beweist nur mehr über dieselben
Definitionen.

`LandesAbg.JagdFischerei` prüft die Formeln an einzelnen Zahlen (`decide` an erfundenen Pachtzinsen). Hier stehen Aussagen für **alle** Eingaben:

* **Kärnten, Mindestjagdwert (§ 6a Abs 1 K-JAG; Lesart der Rundung: abgerundet auf ganze Cent):** `ktn_mindestjagdwert_rundung` (der Wert liegt
  höchstens bei 75 vH des Hektarproduktes und weniger als einen Cent darunter), `ktnJagdwert_eq_pachtzins_iff` (der Pachtzins gilt genau dann, wenn er den
  Mindestjagdwert erreicht; die Grenze gehört zum Pachtzins), `ktnJagdwert_unter_mindest`, `ktnJagdwert_mono`, `ktn_abgabe_untergrenze` (auch bei
  niedrigem Pachtzins zahlt jede Schuldnergruppe des Modells mindestens 22 vH des Mindestjagdwerts; der Antrag nach § 6a Abs 2 K-JAG ist nicht modelliert).
* **Jagdabgabe allgemein:** `jagdabgabe_isSome_iff` (nur in den fünf Ländern mit gefundenem Satz), `jagdabgabe_hoechstens_35_vh`, `jagdabgabe_mono`,
  `ktn_andere_nie_weniger`, `vbg_andere_nie_weniger`.
* **Oberösterreich, Neubemessung (§ 4 Abs 2 Oö. Jagdabgabegesetz; Lesart: Änderung nach oben und unten):** `ooeNeubemessung_iff`, `ooeNeubemessung_symmetrisch`,
  `ooeMassgeblich_abweichung` (der maßgebliche Jagdwert weicht vom Wert am 31. März nie um mehr als 75 Euro ab),
  `ooe_abgabe_abweichung` (und die Abgabe daher nie um mehr als 22,50 Euro).
* **Steiermark, Verteilung (§ 8 Stmk. Jagdabgabegesetz; Lesart: der Rundungsrest geht an die Landesjägerschaft):** `stmkErtrag_land_rundung`,
  `stmkErtrag_jaegerschaft_rundung`, `stmkErtragLand_mono`, `stmkErtragJaegerschaft_mono`.
* **Fischereiabgabe (Tirol § 5, Salzburg § 50 Abs 3):** `tirolFischereiabgabe_mono`, `tirolFischereiabgabe_teilen`, `sbgFischereiabgabe_mono`,
  `fischereiabgabe_aus_satz` (Betrag und `fischereiAbgabeProzent` rechnen gleich).
* **Kartenabgaben (Tabellen):** `bgld_geltend_andere_jahre`, `bgld_grundbetrag_jahresunabhaengig`, `bgld_verordnung_steigt`,
  `jagdkarte_nichtGefunden_gdw`, `fischkarte_nichtGefunden_gdw`, `noe_geltend_nach_jahr`, `noe_nur_jahreskarte`, `stmk_andere_jahre`,
  `stmk_jagdkarte_2027_hoeher` (Tabellenaussagen über die Werte des Modells, keine Aussage des Gesetzes).

Die Sätze sagen nichts darüber, ob das Gesetz so rundet; wo das Modell abrundet oder dem Rest einer Seite zuschlägt, ist das eine **Lesart** der
Annahme 1 im Kopf von `LandesAbg.JagdFischerei`.

## Abgleich der Kartenbeträge mit den Quellen (Issue #967, Teil Jagd und Fischerei)

Am 24. Dezember 2026 auf der Website des RIS gelesen und mit der Tabelle verglichen; alle verglichenen Beträge stimmen:

* Steiermark, Jagdkartenabgabegesetz 1999 § 1: `LST40009688` (bis 31. August 2026), `LST40036618` (LGBl. Nr. 84/2026), Geltung nach § 5 Abs 7 (`LST40036619`).
* Niederösterreich: NÖ Jagdverordnung § 43 (`LNO40070400`, dazu die Fassung vom 21. Dezember 2023 mit 35,40 Euro), LGBl. Nr. 62/2026 Art 2 Z 31 und 33 (authentische Kundmachung), § 63 NÖ JG (`LNO40085773`),
  § 15 NÖ FischG 2001 (`LNO40010860`).
* Burgenland: `LBG40023464`, `LBG40028753`, `LBG40024447`, `LBG40028757` und die Kundmachungen LGBl. Nr. 78/2026 und 80/2026.

Die steirische Fischerkarte (`LST40035343`, `LST40036621`, § 30 Abs 9 `LST40036622`) wurde an den am 13. Dezember 2026 abgerufenen RIS-Texten verglichen.

Die Tarifwerte der Verwaltungsabgaben, die Issue #967 auch nennt, sind hier nicht geprüft.

## Rechtsprechung

Die Sätze sind Aussagen über das Modell, keine Rechtsprechungssätze. Die Rechtsprechung steht im Kopf von `LandesAbg.JagdFischerei` (VfGH 29. 2. 2012, G36/11: der Landesgesetzgeber darf den Jagdwert aus dem vereinbarten Pachtentgelt ableiten, die Jagdabgabe ist
„Steuer“, keine Gebühr; VfGH 25. 2. 1999, G212/98, V90/98: Durchschnittsbetrachtung für nicht verpachtete Jagden; beide Rechtssätze zur Kontrolle gegen das RIS gelesen). Zu den Zahlen, zur Rundung, zur Neubemessung nach § 4 Abs 2 Oö. Jagdabgabegesetz, zum Mindestjagdwert
nach § 6a K-JAG und zur Verteilung nach § 8 Stmk. Jagdabgabegesetz liegt kein Rechtssatz vor (VfGH-Suche „Jagdabgabe“: drei Rechtssätze, davon einer zum Nationalpark Kalkalpen und den Bundesforsten, B229/05; „Fischereiabgabe“: ein Rechtssatz von 1962, nicht einschlägig).
Die VwGH-Treffer zu „Jagdabgabe“ (176) wurden nicht durchgesehen.

## Nicht modelliert

* Alles, was in `LandesAbg.JagdFischerei` unter „Nicht modelliert“ steht (Fälligkeit, Befreiungen, Jagdwert nicht verpachteter Jagden, der Antrag nach
  § 6a Abs 2 K-JAG, die Kärntner Staatsangehörigkeitsgruppen im Einzelnen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6a K-JAG, § 4 Abs 2 Oö. Jagdabgabegesetz, § 8 Stmk. Jagdabgabegesetz, § 5 Tiroler Fischereiabgabegesetz, § 50 Abs 3 Sbg. Fischereigesetz 2002 (Ergänzung zu `LandesAbg/JagdFischerei.lean`; Wortlaut und Rechtsprechung VfGH G36/11, G212/98 dort) | `ktnJagdwert_eq_pachtzins_iff`, `ktn_abgabe_untergrenze`, `ooeMassgeblich_abweichung`, `ooe_abgabe_abweichung`, `stmkErtrag_jaegerschaft_rundung`, `tirolFischereiabgabe_teilen`, `noe_geltend_nach_jahr`, `stmk_jagdkarte_2027_hoeher`, `jagdkarte_nichtGefunden_gdw`

namespace AustrianLawLean.LandesAbg.JagdFischereiAllaussagen

open AustrianLawLean.LandesAbg.JagdFischerei
open AustrianLawLean.LandesAbg.Wohnsitzabgaben (Land Stufe)

/-! ## Kärnten: Mindestjagdwert (§ 6a Abs 1 K-JAG) -/

/-- **Satz (Rundung des Mindestjagdwerts, für alle Eingaben):** Der Mindestjagdwert liegt höchstens bei 75 vH des Hektarproduktes
(Durchschnitt je Hektar mal Hektar) und weniger als einen Cent darunter; abgerundet (Annahme 1, Lesart). -/
theorem ktn_mindestjagdwert_rundung (d h : Nat) :
    100 * ktnMindestjagdwert d h ≤ 75 * (h * d) ∧ 75 * (h * d) < 100 * ktnMindestjagdwert d h + 100 := by
  unfold ktnMindestjagdwert
  rw [Nat.mul_comm h d]
  omega

/-- **Satz (scharfe Stelle, § 6a Abs 1):** Der Jagdwert ist genau dann der Pachtzins, wenn dieser den Mindestjagdwert erreicht (bei Gleichheit gilt der
Pachtzins, beide Werte sind dann gleich). -/
theorem ktnJagdwert_eq_pachtzins_iff (p d h : Nat) : ktnJagdwert p d h = p ↔ ktnMindestjagdwert d h ≤ p := by
  unfold ktnJagdwert
  omega

/-- **Satz (Mindestjagdwert gilt, § 6a Abs 1):** Liegt der Pachtzins unter dem Mindestjagdwert, ist dieser der Jagdwert; er ist nie kleiner als der Mindestjagdwert. -/
theorem ktnJagdwert_unter_mindest (p d h : Nat) :
    ktnMindestjagdwert d h ≤ ktnJagdwert p d h ∧ (p < ktnMindestjagdwert d h → ktnJagdwert p d h = ktnMindestjagdwert d h) := by
  unfold ktnJagdwert
  omega

/-- **Satz (Monotonie):** Ein höherer Pachtzins, ein höherer Landesdurchschnitt je Hektar und eine größere Fläche geben nie einen niedrigeren Jagdwert. -/
theorem ktnJagdwert_mono (p p' d d' h h' : Nat) (hp : p ≤ p') (hd : d ≤ d') (hh : h ≤ h') :
    ktnJagdwert p d h ≤ ktnJagdwert p' d' h' := by
  unfold ktnJagdwert ktnMindestjagdwert
  have h1 : h * d ≤ h' * d' := Nat.mul_le_mul hh hd
  omega

/-- **Satz (Untergrenze der Abgabe in Kärnten, § 4 mit § 6a Abs 1 K-JAG):** Gleich welche Schuldnergruppe und gleich wie niedrig der Pachtzins ist,
die Abgabe beträgt mindestens 22 vH des Mindestjagdwerts. Sätze der Schuldnergruppen verkürzt (Annahme 4); der Antrag nach § 6a Abs 2 K-JAG (20 vH bei Schalenwildbeschränkung)
ist nicht modelliert (Annahme 5), die Untergrenze gilt nur ohne ihn. -/
theorem ktn_abgabe_untergrenze (s : Schuldner) (p d h : Nat) :
    ∃ a, jagdabgabe .kaernten s (ktnJagdwert p d h) = some a ∧ ktnMindestjagdwert d h * 22 / 100 ≤ a := by
  have h1 := (ktnJagdwert_unter_mindest p d h).1
  unfold jagdabgabe jagdabgabeProzent
  by_cases hs : (s.euEwr || (s.hauptwohnsitzInland && s.eigenjagd)) = true
  · simp only [hs, ite_true]
    exact ⟨_, rfl, by omega⟩
  · simp only [hs]
    exact ⟨_, rfl, by omega⟩

/-! ## Jagdabgabe allgemein -/

/-- Hilfssatz: Ein Satz wird genau in den fünf Ländern gefunden (dass keiner über 35 vH liegt, steht in `prozent_hoechstens_35`). -/
theorem prozent_gefunden_iff (l : Land) (s : Schuldner) :
    jagdabgabeProzent l s ≠ .nichtGefunden ↔
      (l = .kaernten ∨ l = .oberoesterreich ∨ l = .steiermark ∨ l = .tirol ∨ l = .vorarlberg) := by
  cases l <;> simp [jagdabgabeProzent] <;> split <;> simp

/-- Hilfssatz: Kein Satz im Modell liegt über 35 vH. -/
theorem prozent_hoechstens_35 (l : Land) (s : Schuldner) (p : Nat) (h : jagdabgabeProzent l s = .vh p) : p ≤ 35 := by
  cases l <;> simp only [jagdabgabeProzent, Prozent.vh.injEq, reduceCtorEq] at h <;> try omega
  all_goals (split at h <;> simp at h <;> omega)

/-- **Satz (wo es einen Satz gibt):** Das Modell rechnet die Jagdabgabe genau in Kärnten, Oberösterreich, der Steiermark, Tirol und Vorarlberg; in den
übrigen Ländern gibt es keinen gefundenen Satz (`none` heißt „nicht gefunden“, nicht „keine Abgabe“). -/
theorem jagdabgabe_isSome_iff (l : Land) (s : Schuldner) (j : Nat) :
    (jagdabgabe l s j).isSome = true ↔
      (l = .kaernten ∨ l = .oberoesterreich ∨ l = .steiermark ∨ l = .tirol ∨ l = .vorarlberg) := by
  rw [← prozent_gefunden_iff l s]
  unfold jagdabgabe
  cases jagdabgabeProzent l s <;> simp

/-- **Satz (nie mehr als 35 vH des Jagdwerts):** Wo das Modell eine Jagdabgabe angibt, ist sie nicht größer als 35 vH des Jagdwerts, des höchsten Satzes
(Vorarlberg, andere Personen). -/
theorem jagdabgabe_hoechstens_35_vh (l : Land) (s : Schuldner) (j a : Nat) (h : jagdabgabe l s j = some a) :
    a ≤ j * 35 / 100 := by
  unfold jagdabgabe at h
  cases hp : jagdabgabeProzent l s with
  | nichtGefunden => simp [hp] at h
  | vh p =>
    simp only [hp, Option.some.injEq] at h
    subst h
    exact Nat.div_le_div_right (Nat.mul_le_mul_left j (prozent_hoechstens_35 l s p hp))

/-- **Satz (Monotonie im Jagdwert, jedes Land):** Ein höherer Jagdwert gibt nie eine niedrigere Jagdabgabe. -/
theorem jagdabgabe_mono (l : Land) (s : Schuldner) (j j' a : Nat) (hj : j ≤ j') (h : jagdabgabe l s j = some a) :
    ∃ a', jagdabgabe l s j' = some a' ∧ a ≤ a' := by
  unfold jagdabgabe at h ⊢
  cases hp : jagdabgabeProzent l s with
  | nichtGefunden => simp [hp] at h
  | vh p =>
    simp only [hp, Option.some.injEq] at h
    subst h
    exact ⟨_, rfl, Nat.div_le_div_right (Nat.mul_le_mul_right p hj)⟩

/-- **Satz (Kärnten: 30 vH nie weniger als 22 vH):** Für jeden Jagdwert zahlt die Gruppe mit 30 vH nicht weniger als die mit 22 vH (Annahme 4: die
Gruppen sind verkürzt, „andere“ heißt alle übrigen, nicht nur Drittstaatsangehörige; das ist ein Satz über die beiden Sätze des Modells, nicht über die Zuordnung der Personen). -/
theorem ktn_andere_nie_weniger (j : Nat) :
    jagdabgabe .kaernten ⟨true, true, false⟩ j = some (j * 22 / 100) ∧
    jagdabgabe .kaernten ⟨false, false, false⟩ j = some (j * 30 / 100) ∧ j * 22 / 100 ≤ j * 30 / 100 := by
  refine ⟨rfl, rfl, ?_⟩
  omega

/-- **Satz (Vorarlberg: 35 vH nie weniger als 15 vH; Entfaltung der Definition, ausgewiesen):** Wer weder Hauptwohnsitz im Inland hat noch Unionsbürger ist, zahlt für jeden Jagdwert nicht weniger
als ein Inländer. -/
theorem vbg_andere_nie_weniger (j : Nat) :
    jagdabgabe .vorarlberg ⟨true, true, false⟩ j = some (j * 15 / 100) ∧
    jagdabgabe .vorarlberg ⟨false, false, false⟩ j = some (j * 35 / 100) ∧ j * 15 / 100 ≤ j * 35 / 100 := by
  refine ⟨rfl, rfl, ?_⟩
  omega

/-! ## Oberösterreich: Neubemessung (§ 4 Abs 2) -/

/-- **Satz (Neubemessung genau bei mehr als 75 Euro Unterschied):** Die Abgabe wird genau dann neu bemessen, wenn sich der Jagdwert um mehr als 7 500 Cent
nach oben oder nach unten ändert (Lesart: „ändert sich … um mehr als“ gilt in beide Richtungen). -/
theorem ooeNeubemessung_iff (a b : Nat) : ooeNeubemessung a b = true ↔ (a + 7500 < b ∨ b + 7500 < a) := by
  unfold ooeNeubemessung
  split <;> simp <;> omega

/-- **Satz (Symmetrie):** Ob neu zu bemessen ist, hängt nicht von der Richtung der Änderung ab. -/
theorem ooeNeubemessung_symmetrisch (a b : Nat) : ooeNeubemessung a b = ooeNeubemessung b a := by
  cases h : ooeNeubemessung a b <;> cases h' : ooeNeubemessung b a <;> try rfl
  · have := (ooeNeubemessung_iff b a).1 h'
    have h2 : ooeNeubemessung a b = true := (ooeNeubemessung_iff a b).2 (by omega)
    simp [h] at h2
  · have := (ooeNeubemessung_iff a b).1 h
    have h2 : ooeNeubemessung b a = true := (ooeNeubemessung_iff b a).2 (by omega)
    simp [h'] at h2

/-- **Satz (Abweichung höchstens 75 Euro):** Der maßgebliche Jagdwert (1. Juni, bei Neubemessung 31. März) weicht vom Jagdwert am 31. März nie um mehr als
7 500 Cent ab: ändert er sich um mehr, gilt der Wert vom 31. März ohnehin. -/
theorem ooeMassgeblich_abweichung (a b : Nat) :
    ooeMassgeblicherJagdwert a b ≤ b + 7500 ∧ b ≤ ooeMassgeblicherJagdwert a b + 7500 := by
  unfold ooeMassgeblicherJagdwert
  by_cases h : ooeNeubemessung a b = true
  · simp [h]
  · have h2 : ¬ (a + 7500 < b ∨ b + 7500 < a) := fun hh => h ((ooeNeubemessung_iff a b).2 hh)
    simp [h]
    omega

/-- **Satz (Abgabe weicht höchstens 22,50 Euro ab):** Die Abgabe von 30 vH vom maßgeblichen Jagdwert weicht von der Abgabe vom Jagdwert am 31. März
um höchstens 2 250 Cent ab (30 vH von 75 Euro). -/
theorem ooe_abgabe_abweichung (s : Schuldner) (a b : Nat) :
    ∃ x y, jagdabgabe .oberoesterreich s (ooeMassgeblicherJagdwert a b) = some x ∧
      jagdabgabe .oberoesterreich s b = some y ∧ x ≤ y + 2250 ∧ y ≤ x + 2250 := by
  have h := ooeMassgeblich_abweichung a b
  refine ⟨_, _, rfl, rfl, ?_, ?_⟩ <;> omega

/-! ## Steiermark: Verteilung des Ertrags (§ 8) -/

/-- **Satz (Rundung beim Landesanteil):** Der Landesanteil ist 85 vH des Ertrags, auf ganze Cent abgerundet, nie mehr als der Ertrag. -/
theorem stmkErtrag_land_rundung (e : Nat) :
    100 * stmkErtragLand e ≤ 85 * e ∧ 85 * e < 100 * stmkErtragLand e + 100 ∧ stmkErtragLand e ≤ e := by
  unfold stmkErtragLand
  omega

/-- **Satz (Rundung beim Anteil der Landesjägerschaft; Lesart):** Der Rest geht an die Landesjägerschaft: ihr Anteil ist 15 vH des Ertrags, auf ganze Cent
**aufgerundet**; bei einem Ertrag von einem Cent erhält sie ihn ganz, das Land nichts. -/
theorem stmkErtrag_jaegerschaft_rundung (e : Nat) :
    15 * e ≤ 100 * stmkErtragJaegerschaft e ∧ 100 * stmkErtragJaegerschaft e < 15 * e + 100 := by
  unfold stmkErtragJaegerschaft stmkErtragLand
  omega

/-- **Satz (Summe):** Land und Landesjägerschaft erhalten zusammen genau den Ertrag. -/
theorem stmkErtrag_summe (e : Nat) : stmkErtragLand e + stmkErtragJaegerschaft e = e :=
  AustrianLawLean.LandesAbg.JagdFischerei.stmk_ertrag_summe e

/-- **Satz (Monotonie):** Ein höherer Ertrag gibt weder dem Land noch der Landesjägerschaft weniger. -/
theorem stmkErtragLand_mono (e e' : Nat) (h : e ≤ e') : stmkErtragLand e ≤ stmkErtragLand e' := by
  unfold stmkErtragLand; omega

/-- **Satz (Monotonie, Landesjägerschaft):** siehe `stmkErtragLand_mono`. -/
theorem stmkErtragJaegerschaft_mono (e e' : Nat) (h : e ≤ e') : stmkErtragJaegerschaft e ≤ stmkErtragJaegerschaft e' := by
  unfold stmkErtragJaegerschaft stmkErtragLand; omega

/-- Beispiele zu `stmkErtrag_jaegerschaft_rundung` und `stmkErtrag_land_rundung`: Ertrag von einem Cent: Land 0, Landesjägerschaft 1; bei 20 Cent
ohne Rest 17 und 3; bei 1 000 000 Cent (10 000 Euro) 850 000 und 150 000. -/
example : stmkErtragLand 1 = 0 ∧ stmkErtragJaegerschaft 1 = 1 ∧ stmkErtragLand 20 = 17 ∧ stmkErtragJaegerschaft 20 = 3 ∧
    stmkErtragLand 1000000 = 850000 ∧ stmkErtragJaegerschaft 1000000 = 150000 := by decide

/-! ## Fischereiabgabe (Tirol § 5, Salzburg § 50 Abs 3) -/

/-- **Satz (Monotonie, Tirol):** Eine höhere Bemessungsgrundlage gibt nie eine niedrigere Abgabe; die Abgabe ist höchstens ein Fünftel der Bemessungsgrundlage. -/
theorem tirolFischereiabgabe_mono (b b' : Nat) (h : b ≤ b') :
    tirolFischereiabgabe b ≤ tirolFischereiabgabe b' ∧ 5 * tirolFischereiabgabe b ≤ b := by
  unfold tirolFischereiabgabe; omega

/-- **Satz (Aufteilen, Tirol; Folge der Abrundung):** Wer die Bemessungsgrundlage auf zwei Teile aufteilt (etwa zwei Reviere; das Gesetz sagt nichts zur Aufteilung) und je Teil abrundet, zahlt höchstens
einen Cent weniger als bei einer gemeinsamen Berechnung und nie mehr. -/
theorem tirolFischereiabgabe_teilen (a b : Nat) :
    tirolFischereiabgabe a + tirolFischereiabgabe b ≤ tirolFischereiabgabe (a + b) ∧
    tirolFischereiabgabe (a + b) ≤ tirolFischereiabgabe a + tirolFischereiabgabe b + 1 := by
  unfold tirolFischereiabgabe; omega

/-- **Satz (Monotonie, Salzburg):** Eine höhere Fischereiumlage gibt nie eine niedrigere Abgabe; die Abgabe ist höchstens ein Zehntel der Umlage. -/
theorem sbgFischereiabgabe_mono (u u' : Nat) (h : u ≤ u') :
    sbgFischereiabgabe u ≤ sbgFischereiabgabe u' ∧ 10 * sbgFischereiabgabe u ≤ u := by
  unfold sbgFischereiabgabe; omega

/-- **Satz (Betrag und Satz rechnen gleich; Entfaltung der Definition, ausgewiesen):** Die Beträge von Tirol und Salzburg sind Prozent des Satzes aus `fischereiAbgabeProzent`. -/
theorem fischereiabgabe_aus_satz (b : Nat) :
    (∃ p, fischereiAbgabeProzent .tirol = .vh p ∧ tirolFischereiabgabe b = b * p / 100) ∧
    (∃ p, fischereiAbgabeProzent .salzburg = .vh p ∧ sbgFischereiabgabe b = b * p / 100) :=
  ⟨⟨20, rfl, rfl⟩, ⟨10, rfl, rfl⟩⟩

/-! ## Kartenabgaben: Tabellen -/

/-- **Satz (Burgenland, Tabelle: andere Jahre als 2026 und 2027):** Für jedes andere Jahr und jede Kartenart liest das Modell keinen geltenden Wert
(`geltenderWertNichtGelesen`, nicht „keine Abgabe“); die Jagdkarten- und die Fischereikartenabgabe gleichermaßen. -/
theorem bgld_geltend_andere_jahre (jahr : Nat) (h1 : jahr ≠ 2026) (h2 : jahr ≠ 2027) :
    (∀ k, jagdkartenabgabe .burgenland jahr .geltend k = .geltenderWertNichtGelesen) ∧
    (∀ k, fischkartenabgabe .burgenland jahr .geltend k = .geltenderWertNichtGelesen) := by
  constructor
  · intro k; cases k <;> simp [jagdkartenabgabe, h1, h2]
  · intro k; cases k <;> simp [fischkartenabgabe, h1, h2]

/-- **Satz (Burgenland, Tabelle; Entfaltung der Definition):** Der Grundbetrag des Gesetzes hängt nicht vom Jahr ab (der Gesetzestext ändert sich in diesem Modell
nicht mit dem Jahr; nur die Verordnung). -/
theorem bgld_grundbetrag_jahresunabhaengig (j j' : Nat) (k : JagdKarte) (f : FischKarte) :
    jagdkartenabgabe .burgenland j .grundbetrag k = jagdkartenabgabe .burgenland j' .grundbetrag k ∧
    fischkartenabgabe .burgenland j .grundbetrag f = fischkartenabgabe .burgenland j' .grundbetrag f := by
  constructor
  · cases k <;> rfl
  · cases f <;> rfl

/-- **Satz (Burgenland, Verordnungen steigen):** Für jede Kartenart, die das Land kennt, liegt der Betrag 2026 über dem Grundbetrag und der Betrag 2027
über dem von 2026 (die Verordnung setzt die Höhe nach den Lebenshaltungskosten (Jagd) bzw. der Preissteigerungsrate (Fischerei) fest, § 68 Abs 1 Bgld. JagdG 2017,
§ 31 Abs 2 Bgld. FischG 2022; dass sie nie sinkt, sagt das Gesetz nicht, es zeigt nur diese Tabelle). -/
theorem bgld_verordnung_steigt :
    (∀ k, k = .jahreskarte ∨ k = .gastKurz ∨ k = .gastLang →
      ∃ a b c, jagdkartenabgabe .burgenland 2026 .grundbetrag k = .cent a ∧ jagdkartenabgabe .burgenland 2026 .geltend k = .cent b ∧
        jagdkartenabgabe .burgenland 2027 .geltend k = .cent c ∧ a < b ∧ b < c) ∧
    (∀ f : FischKarte,
      ∃ a b c, fischkartenabgabe .burgenland 2026 .grundbetrag f = .cent a ∧ fischkartenabgabe .burgenland 2026 .geltend f = .cent b ∧
        fischkartenabgabe .burgenland 2027 .geltend f = .cent c ∧ a < b ∧ b < c) := by
  constructor
  · intro k hk
    rcases hk with rfl | rfl | rfl
    · exact ⟨5740, 7740, 7990, rfl, rfl, rfl, by decide, by decide⟩
    · exact ⟨1800, 2430, 2510, rfl, rfl, rfl, by decide, by decide⟩
    · exact ⟨3490, 4690, 4840, rfl, rfl, rfl, by decide, by decide⟩
  · intro f
    cases f
    · exact ⟨2500, 2530, 2610, rfl, rfl, rfl, by decide, by decide⟩
    · exact ⟨5000, 5070, 5230, rfl, rfl, rfl, by decide, by decide⟩
    · exact ⟨1500, 1520, 1570, rfl, rfl, rfl, by decide, by decide⟩

/-! ## Kartenabgaben: welche Antwort für welches Jahr und welche Karte -/

/-- **Satz („nicht gefunden“ betrifft nur das Land):** Die Tabelle der Jagdkartenabgabe antwortet `nichtGefunden` genau für die Länder ohne gefundene
Abgabe, nie wegen des Jahres, der Stufe oder der Kartenart. Fehlt nur die Karte oder der Wert, heißt die Antwort anders. -/
theorem jagdkarte_nichtGefunden_gdw (l : Land) (jahr : Nat) (s : Stufe) (k : JagdKarte) :
    jagdkartenabgabe l jahr s k = .nichtGefunden ↔ l ≠ .burgenland ∧ l ≠ .niederoesterreich ∧ l ≠ .steiermark := by
  cases l <;> simp only [jagdkartenabgabe, ne_eq, reduceCtorEq, not_false_eq_true, not_true_eq_false, and_self, and_false, false_and,
    iff_false] <;> (split <;> (try split) <;> (try split) <;> simp)

/-- **Satz (dasselbe für die Fischerkartenabgabe).** -/
theorem fischkarte_nichtGefunden_gdw (l : Land) (jahr : Nat) (s : Stufe) (k : FischKarte) :
    fischkartenabgabe l jahr s k = .nichtGefunden ↔ l ≠ .burgenland ∧ l ≠ .niederoesterreich ∧ l ≠ .steiermark := by
  cases l <;> simp only [fischkartenabgabe, ne_eq, reduceCtorEq, not_false_eq_true, not_true_eq_false, and_self, and_false, false_and,
    iff_false] <;> (split <;> (try split) <;> (try split) <;> simp)

/-- **Satz (Niederösterreich, geltender Wert der Jahreskarte nach Jahren):** 37,90 Euro genau für 2024 bis 2026, 40,40 Euro genau für 2027; für jedes
andere Jahr liest das Modell keinen Wert. Die Jahre 2024 und 2027 stehen in § 43 NÖ Jagdverordnung (alt und neu). Dass vor 2024 und nach 2027 nichts
herauskommt, ist eine Grenze des Modells: Für 2022 und 2023 nennt die frühere Fassung 35,40 Euro, und die Fassung ab 2027 nennt kein Ende. -/
theorem noe_geltend_nach_jahr (jahr : Nat) :
    (jagdkartenabgabe .niederoesterreich jahr .geltend .jahreskarte = .cent 3790 ↔ 2024 ≤ jahr ∧ jahr ≤ 2026) ∧
    (jagdkartenabgabe .niederoesterreich jahr .geltend .jahreskarte = .cent 4040 ↔ jahr = 2027) ∧
    (jagdkartenabgabe .niederoesterreich jahr .geltend .jahreskarte = .geltenderWertNichtGelesen ↔ jahr < 2024 ∨ 2027 < jahr) := by
  simp only [jagdkartenabgabe]
  split
  · simp; omega
  · split <;> simp <;> omega

/-- **Satz (Niederösterreich, nur die Jahreskarte):** Für eine andere Karte als die Jahreskarte führt die Tabelle in keinem Jahr einen Betrag, weder
bei der Jagd noch bei der Fischerei (`nichtGeregelt`). Das heißt nur: kein Betrag in der Tabelle. Fischergastkarten nimmt § 15 Abs 1 NÖ FischG 2001 von
der Fischerkartenabgabe aus. -/
theorem noe_nur_jahreskarte (jahr : Nat) (s : Stufe) :
    (∀ k, k ≠ JagdKarte.jahreskarte → jagdkartenabgabe .niederoesterreich jahr s k = .nichtGeregelt) ∧
    (∀ k, k ≠ FischKarte.jahreskarte → fischkartenabgabe .niederoesterreich jahr s k = .nichtGeregelt) := by
  constructor
  · intro k hk; cases s <;> cases k <;> first | rfl | exact absurd rfl hk
  · intro k hk; cases s <;> cases k <;> first | rfl | exact absurd rfl hk

/-- **Satz (Steiermark, andere Jahre als 2026 und 2027):** Für jedes andere Jagdjahr bzw. Kalenderjahr liest das Modell weder Grundbetrag noch
geltenden Wert. Das ist eine Grenze des Modells: Die Jagdkartenbeträge von 2026 stehen nach den Anmerkungen des RIS seit 1. Jänner 2013 im Gesetz, und für
2028 hängt der Betrag an Verordnungen nach § 1a. Auch die Drittstaatenkarte beantwortet das Modell für 2028 so, obwohl die neue Fassung sie
nicht mehr nennt (eine weitere Grenze des Modells; für 2027 antwortet der Grundbetrag mit `nichtGeregelt`, der geltende Wert mit
`geltenderWertNichtGelesen`). -/
theorem stmk_andere_jahre (jahr : Nat) (h1 : jahr ≠ 2026) (h2 : jahr ≠ 2027) (s : Stufe) :
    (∀ k, jagdkartenabgabe .steiermark jahr s k = .geltenderWertNichtGelesen) ∧
    fischkartenabgabe .steiermark jahr s .jahreskarte = .geltenderWertNichtGelesen := by
  constructor
  · intro k
    simp only [jagdkartenabgabe]; split <;> first | rfl | contradiction
  · simp only [fischkartenabgabe]; split <;> first | rfl | contradiction

/-- **Satz (Steiermark, Jagdkartenabgabe 2026 und Grundbetrag 2027):** Für jede der vier Karten, die beide Fassungen nennen, ist der Betrag im Gesetz
für das Jagdjahr 2027/28 höher als der im Jagdjahr 2026/27 (spätere Jahre sagt der Satz nicht; § 1a erlaubt Verordnungen). Ausgenommen ist die eigene Karte für Drittstaatsangehörige (209 Euro, 2026): Die neue Fassung
unterscheidet nicht mehr nach der Staatsangehörigkeit. -/
theorem stmk_jagdkarte_2027_hoeher (k : JagdKarte) (hk : k ≠ .jahreskarteDrittstaat) :
    ∃ a b, jagdkartenabgabe .steiermark 2026 .geltend k = .cent a ∧ jagdkartenabgabe .steiermark 2027 .grundbetrag k = .cent b ∧ a < b := by
  cases k
  · exact ⟨2750, 3840, rfl, rfl, by decide⟩
  · exact absurd rfl hk
  · exact ⟨1300, 1820, rfl, rfl, by decide⟩
  · exact ⟨1650, 2310, rfl, rfl, by decide⟩
  · exact ⟨4100, 5730, rfl, rfl, by decide⟩

/-- Beispiel zu `stmk_jagdkarte_2027_hoeher`: die Gastkarten 2026 (16,50 und 41,00 Euro, in beiden Stufen) und die Beträge für das Jagdjahr 2027
(18,20; 23,10; 57,30 Euro). -/
example :
    jagdkartenabgabe .steiermark 2026 .grundbetrag .gastKurz = .cent 1650 ∧
    jagdkartenabgabe .steiermark 2026 .geltend .gastKurz = .cent 1650 ∧
    jagdkartenabgabe .steiermark 2026 .grundbetrag .gastLang = .cent 4100 ∧
    jagdkartenabgabe .steiermark 2026 .geltend .gastLang = .cent 4100 ∧
    jagdkartenabgabe .steiermark 2027 .grundbetrag .ermaessigt = .cent 1820 ∧
    jagdkartenabgabe .steiermark 2027 .grundbetrag .gastKurz = .cent 2310 ∧
    jagdkartenabgabe .steiermark 2027 .grundbetrag .gastLang = .cent 5730 := by decide

/-- Beispiele zu `noe_geltend_nach_jahr`, `stmk_andere_jahre`, `noe_nur_jahreskarte` und den beiden `nichtGefunden`-Sätzen, an den Grenzjahren. -/
example :
    jagdkartenabgabe .niederoesterreich 2023 .geltend .jahreskarte = .geltenderWertNichtGelesen ∧
    jagdkartenabgabe .niederoesterreich 2024 .geltend .jahreskarte = .cent 3790 ∧
    jagdkartenabgabe .niederoesterreich 2025 .geltend .gastKurz = .nichtGeregelt ∧
    jagdkartenabgabe .steiermark 2025 .geltend .jahreskarte = .geltenderWertNichtGelesen ∧
    jagdkartenabgabe .steiermark 2028 .grundbetrag .jahreskarte = .geltenderWertNichtGelesen ∧
    fischkartenabgabe .steiermark 2025 .geltend .jahreskarte = .geltenderWertNichtGelesen ∧
    fischkartenabgabe .steiermark 2026 .geltend .gastkarte = .nichtGeregelt ∧
    jagdkartenabgabe .wien 2026 .geltend .jahreskarte = .nichtGefunden ∧
    fischkartenabgabe .tirol 2026 .geltend .jahreskarte = .nichtGefunden := by decide

/-! ## Beispiele zu den Sätzen -/

/-- Beispiel zu `ktn_mindestjagdwert_rundung`, `ktnJagdwert_eq_pachtzins_iff`, `ktnJagdwert_unter_mindest` und `ktn_abgabe_untergrenze` (erfundene Zahlen):
500 ha, Landesdurchschnitt 8 Euro je Hektar: Mindestjagdwert 3 000 Euro. Ein Pachtzins von 2 999,99 Euro liegt darunter (Jagdwert 3 000 Euro), genau 3 000 Euro
und 3 000,01 Euro gelten selbst; die Abgabe der Gruppe mit 22 vH ist in allen drei Fällen 660 Euro. -/
example :
    ktnMindestjagdwert 800 500 = 300000 ∧
    ktnJagdwert 299999 800 500 = 300000 ∧ ktnJagdwert 300000 800 500 = 300000 ∧ ktnJagdwert 300001 800 500 = 300001 ∧
    jagdabgabe .kaernten ⟨true, true, false⟩ (ktnJagdwert 299999 800 500) = some 66000 ∧
    jagdabgabe .kaernten ⟨true, true, false⟩ (ktnJagdwert 300000 800 500) = some 66000 ∧
    jagdabgabe .kaernten ⟨true, true, false⟩ (ktnJagdwert 300001 800 500) = some 66000 ∧
    ktnMindestjagdwert 1 1 = 0 ∧ ktnMindestjagdwert 3 1 = 2 := by decide

/-- Beispiel zu `ktnJagdwert_mono`: Ein höherer Landesdurchschnitt (9 statt 8 Euro je Hektar) hebt den Mindestjagdwert bei 500 ha von 3 000 auf 3 375 Euro. -/
example : ktnMindestjagdwert 800 500 = 300000 ∧ ktnMindestjagdwert 900 500 = 337500 ∧ ktnJagdwert 200000 900 500 = 337500 := by decide

/-- Beispiel zu `jagdabgabe_mono` und `jagdabgabe_hoechstens_35_vh`: Vorarlberg, 1 000 Euro Jagdwert, andere Personen: 350 Euro (35 vH); Tirol bei 1 000,01 Euro: 200,00 Euro. -/
example : jagdabgabe .vorarlberg ⟨false, false, false⟩ 100000 = some 35000 ∧ jagdabgabe .tirol ⟨true, true, false⟩ 100001 = some 20000 := by decide

/-- Beispiel zu `ooeNeubemessung_iff` und `ooeMassgeblich_abweichung`: 1. Juni 20 000 Euro, 31. März 20 075 Euro: keine Neubemessung, maßgeblich 20 000 Euro, Abgabe
6 000 Euro statt 6 022,50 Euro (22,50 Euro Unterschied, die obere Grenze von `ooe_abgabe_abweichung`); bei 20 075,01 Euro Neubemessung, maßgeblich 20 075,01 Euro. -/
example :
    ooeMassgeblicherJagdwert 2000000 2007500 = 2000000 ∧ ooeMassgeblicherJagdwert 2000000 2007501 = 2007501 ∧
    jagdabgabe .oberoesterreich ⟨true, true, false⟩ 2000000 = some 600000 ∧
    jagdabgabe .oberoesterreich ⟨true, true, false⟩ 2007500 = some 602250 := by decide

/-- Beispiel zu `tirolFischereiabgabe_teilen`: Zwei Gewässer mit je 0,03 Euro Bemessungsgrundlage zahlen je 0 Cent, gemeinsam 1 Cent (der größte Unterschied); bei 5 Cent und
5 Cent ohne Unterschied. -/
example : tirolFischereiabgabe 3 + tirolFischereiabgabe 3 = 0 ∧ tirolFischereiabgabe (3 + 3) = 1 ∧
    tirolFischereiabgabe 5 + tirolFischereiabgabe 5 = 2 ∧ tirolFischereiabgabe (5 + 5) = 2 := by decide

/-- Beispiel zu `ooeNeubemessung_iff` nach unten: Sinkt der Jagdwert von 20 075 Euro auf 20 000 Euro, keine Neubemessung; auf 19 999,99 Euro Neubemessung. -/
example : ooeNeubemessung 2007500 2000000 = false ∧ ooeNeubemessung 2007500 1999999 = true := by decide

/-- Beispiel zu `stmkErtragLand_mono` und `stmkErtragJaegerschaft_mono`: 99 Cent geben 84 und 15, 100 Cent 85 und 15. -/
example : stmkErtragLand 99 = 84 ∧ stmkErtragJaegerschaft 99 = 15 ∧ stmkErtragLand 100 = 85 ∧ stmkErtragJaegerschaft 100 = 15 := by decide

/-- Beispiel zu `jagdabgabe_isSome_iff`: Salzburg hat keinen gefundenen Satz (`none`), Tirol einen. -/
example : jagdabgabe .salzburg ⟨true, true, false⟩ 100000 = none ∧ (jagdabgabe .tirol ⟨true, true, false⟩ 100000).isSome = true := by decide

/-- Beispiel zu `sbgFischereiabgabe_mono`: Fischereiumlage 99 Cent: 9 Cent, 100 Cent: 10 Cent. -/
example : sbgFischereiabgabe 99 = 9 ∧ sbgFischereiabgabe 100 = 10 := by decide

/-- Beispiel zu `bgld_geltend_andere_jahre`: Für das Jahr 2028 liest das Modell keinen geltenden Wert, für 2027 einen. -/
example : jagdkartenabgabe .burgenland 2028 .geltend .jahreskarte = .geltenderWertNichtGelesen ∧
    jagdkartenabgabe .burgenland 2027 .geltend .jahreskarte = .cent 7990 := by decide

end AustrianLawLean.LandesAbg.JagdFischereiAllaussagen
