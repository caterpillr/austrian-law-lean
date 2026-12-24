import AustrianLawLean.LandesAbg.Verwaltungsabgaben

/-!
# Allaussagen zu den Verwaltungsabgaben der Länder (Ergänzung zu `LandesAbg/Verwaltungsabgaben.lean`)

Fassung: wie `LandesAbg/Verwaltungsabgaben.lean` (RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0; Wortlaut,
Dokumentnummern und Fassungsdaten stehen im Kopf dieses Moduls). Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition.
Dort prüfen die Sätze einzelne Beträge, Länder und Monate (`decide`); hier stehen Aussagen für **jede Liste von Ansätzen** (Burgenland
und Salzburg) und für **jedes Land, jede Ebene, jeden Gegenstand und jede Monatszahl** (Befreiung bei Geburt).

Wortlaut, auf den sich die Sätze beziehen (Zitate im Kopf von `Verwaltungsabgaben`):
* **Burgenland, Verordnung § 1 Abs 3 (`LBG40013532`):** „Treffen bei einer Amtshandlung mehrere Ansätze des Tarifes zu, ist die
  Verwaltungsabgabe nur einmal, und zwar mit dem höchsten Satz einzuheben.“
* **Salzburg, § 5 Abs 2 (`LSB12002025`):** „Macht die Behandlung eines Geschäftsfalles mehrere Amtshandlungen erforderlich, so sind
  alle in Betracht kommenden Verwaltungsabgaben nebeneinander zu entrichten.“
* **Befreiung bei Geburt:** Kärnten § 1 Abs 5 Z 1 (`LKT40016143`), Burgenland § 2 Abs 4 (`LBG40022449`), Oberösterreich § 1 Abs 2 lit e
  (`LOO40021239`), Salzburg § 2 Abs 1 Z 8 (`LSB40024865`), Steiermark § 1 Abs 5a (`LST40036614`): jeweils „innerhalb von zwei Jahren ab
  der Geburt“ (Steiermark: „innerhalb von zwei Jahren nach der Geburt“).

## Was bewiesen ist (Aussagen mit `∀`; Beispiele mit konkreten Beträgen stehen bei den Sätzen)

* **Burgenland, ein Satz je Amtshandlung:** für **jede** Liste von Ansätzen ist der eingehobene Satz nie niedriger als ein
  zutreffender Ansatz (`bgldHoechsterSatz_ge`), ist null oder selbst einer der Ansätze (`bgldHoechsterSatz_null_oder_ansatz`) und ändert
  sich nicht, wenn ein Ansatz hinzukommt, der nicht höher ist (`bgldHoechsterSatz_cons_le`).
* **Salzburg, nebeneinander:** die Summe wächst mit jeder weiteren Amtshandlung genau um deren Abgabe (`sbgNebeneinander_cons`) und
  ist nie niedriger als eine einzelne Abgabe (`sbgNebeneinander_ge`). Der Unterschied zum Burgenland zeigt sich so: dort bleibt ein
  niedrigerer Ansatz ohne Wirkung, hier zählt jeder (Beispiel `ansatz_burgenland_salzburg_beispiel`). Das vergleicht **nicht** die beiden Rechtslagen
  (eine Amtshandlung mit mehreren Ansätzen gegenüber mehreren Amtshandlungen, siehe `Verwaltungsabgaben`), sondern zeigt, was die zwei
  Rechenregeln des Modells bei derselben Liste von Zahlen tun.
* **Befreiung bei Geburt, jedes Land, jede Ebene, jeder Gegenstand, jede Monatszahl:** befreit ist nur, wer innerhalb von 24 Monaten ist
  (`geburt_befreit_hoechstens_24_monate`); wer mit `m` Monaten befreit ist, ist es mit jeder kleineren Zahl (`geburt_befreit_monoton`);
  die Grenze ist scharf (`geburt_grenze_scharf`: ist eine Amtshandlung mit 24 Monaten befreit, ist sie es mit 25 nicht mehr; je Land ein Beispiel in `geburt_grenze_je_land`). Die Verleihung der Staatsbürgerschaft ist im
  Modell in keinem Land `befreit` (`verleihung_nie_befreit`), ebenso wenig die Erstreckung der Verleihung (`erstreckung_nie_befreit`); ein
  Staatsbürgerschaftsnachweis im Zusammenhang mit Verleihung oder Erstreckung ist im Modell nur in der Steiermark bei den
  Landesverwaltungsabgaben befreit (`nachweis_zur_verleihung_nur_steiermark_land`, Lesart). Befreiungen kennen im gelesenen Wortlaut nur Burgenland, Kärnten, Oberösterreich,
  Salzburg und Steiermark (`geburt_befreit_nur_fuenf_laender`), die Gemeindeverwaltungsabgabe nur Kärnten, Oberösterreich und Salzburg
  (`geburt_gemeinde_befreit_nur_drei_laender`, obere Schranke; in Burgenland und Steiermark liefert das Modell auf Gemeindeebene `nichtGeregelt`). In den vier übrigen Ländern liefert das Modell für **jede** Eingabe „nicht gefunden“
  (`geburt_nicht_gefunden_genau_vier_laender`), das ist nicht „nicht befreit“.
* **Höchstbetrag und Tarif (Modellkonsistenz, Fallunterscheidung über alle Länder, Ebenen, Fassungen und Tarifposten):** wo Grundbetrag und geltender Höchstbetrag beide gelesen
  sind, liegt der geltende nie unter dem Grundbetrag (`geltend_nie_unter_grundbetrag`); die zwei allgemeinen Tarifposten liegen, wo beide Beträge gelesen sind (nicht in Salzburg: dort nennt das Gesetz keinen Höchstbetrag), schon im Grundbetrag des Gesetzes (`allgemeine_posten_im_grundbetrag`). Der Befund aus `Verwaltungsabgaben` für Kärnten betrifft
  einen anderen Tarifposten (946,00 Euro), der im Modell nicht steht.

## Rechtsprechung

Keine. Die Abfragen stehen im Kopf von `LandesAbg/Verwaltungsabgaben.lean` (VfGH 11. 3. 1987, V77/86 zum Wesen der Verwaltungsabgabe; sonst
kein Rechtssatz zu den Landes-Verwaltungsabgabengesetzen). Die Sätze dieses Moduls sind Aussagen über das Modell, keine Rechtsprechungssätze.

## Befunde

* **Das Burgenland hebt nie mehr als einen der Ansätze ein, Salzburg die Summe (verschiedene Fälle: Ansätze bei einer Amtshandlung gegenüber mehreren Amtshandlungen; kein Vergleich der Rechtslagen).** Für jede Liste von Ansätzen ist das Ergebnis der
  burgenländischen Regel null oder einer der Ansätze (`bgldHoechsterSatz_null_oder_ansatz`); die Salzburger Regel bildet die Summe
  (`sbgNebeneinander_cons`). Annahme: Beträge in Cent, die Liste enthält die zutreffenden Ansätze (Modell, nicht der Tarif).
* **Die Befreiung bei Geburt endet bei 24 Monaten, in jedem der fünf Länder** (`geburt_grenze_scharf`, `geburt_grenze_je_land`); `monate` zählt ganze Monate, die Tagesgrenze ist nicht modelliert. Annahme: Lesart „innerhalb von zwei
  Jahren ab der Geburt“ als bis einschließlich 24 Monate (Annahme 5 in `Verwaltungsabgaben`); die Rechnung nach Tagen steht nicht im Modell.
* **Im Modell ist die Verleihung der Staatsbürgerschaft nie `befreit`** (`verleihung_nie_befreit`). In Kärnten ist sie ausdrücklich
  ausgenommen (Wortlaut zitiert), ebenso Oberösterreich (§ 1 Abs 2 lit e Oö. VerwAbgG, im Kopf von `Verwaltungsabgaben` zitiert; das Modell setzt dort `nichtBefreit`); in Burgenland, Salzburg und Steiermark nennt der gelesene Wortlaut sie nicht (Ergebnis
  `nichtGeregelt`; weite Klauseln wie „alle damit im Zusammenhang stehenden Amtshandlungen“ in der Steiermark und eine entsprechende in Burgenland), in den übrigen Ländern wurde keine Befreiung gefunden (`nichtGefunden`).

## Nicht modelliert

* Alles, was in `LandesAbg/Verwaltungsabgaben.lean` unter „Nicht modelliert“ steht, dazu die Prüfung, ob ein Zusammenhang mit der Verleihung oder dem Nachweis besteht (Eingabe über `Gegenstand`).
* Eine Aussage über die Tarifposten des Besonderen Teils, Sonderhöchstbeträge und die Valorisierung für 2027 (Wert nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Allaussagen zu `LandesAbg/Verwaltungsabgaben.lean`: Burgenland höchster Satz und Salzburg Summe für jede Liste von Ansätzen, Befreiung bei Geburt für jedes Land, jede Ebene, jeden Gegenstand und jede Monatszahl (Grenze 24/25 Monate scharf, Verleihung nie befreit, Befreiung nur in fünf Ländern) | `bgldHoechsterSatz_null_oder_ansatz`, `bgldHoechsterSatz_cons_le`, `sbgNebeneinander_cons`, `geburt_grenze_scharf`, `geburt_befreit_monoton`, `verleihung_nie_befreit`, `geburt_befreit_nur_fuenf_laender`, `geburt_nicht_gefunden_genau_vier_laender`

namespace AustrianLawLean.LandesAbg.VerwaltungsabgabenAllaussagen

open Wohnsitzabgaben (Land Fassung Stufe)
open Verwaltungsabgaben

/-! ## Burgenland: höchster Satz, Salzburg: Summe -/

/-- Hilfssatz: das Ergebnis von `foldl max` ist nie unter dem Anfangswert. -/
theorem foldl_max_ge_start (l : List Nat) (a : Nat) : a ≤ l.foldl max a := by
  induction l generalizing a with
  | nil => exact Nat.le_refl a
  | cons x xs ih => exact Nat.le_trans (Nat.le_max_left a x) (ih (max a x))

/-- Hilfssatz: das Ergebnis von `foldl max` ist nie unter einem Element der Liste. -/
theorem foldl_max_ge_mem (l : List Nat) (a x : Nat) (hx : x ∈ l) : x ≤ l.foldl max a := by
  induction l generalizing a with
  | nil => cases hx
  | cons y ys ih =>
    cases hx with
    | head => exact Nat.le_trans (Nat.le_max_right a x) (foldl_max_ge_start ys (max a x))
    | tail _ h => exact ih (max a y) h

/-- Burgenland, Verordnung § 1 Abs 3: Für **jede** Liste von zutreffenden Ansätzen ist der eingehobene Satz nie niedriger als einer
    der Ansätze (der Satz ist der höchste). -/
theorem bgldHoechsterSatz_ge (ansaetze : List Nat) (x : Nat) (hx : x ∈ ansaetze) : x ≤ bgldHoechsterSatz ansaetze :=
  foldl_max_ge_mem ansaetze 0 x hx

/-- Hilfssatz: `foldl max` liefert den Anfangswert oder ein Element der Liste. -/
theorem foldl_max_start_oder_mem (l : List Nat) (a : Nat) : l.foldl max a = a ∨ l.foldl max a ∈ l := by
  induction l generalizing a with
  | nil => exact Or.inl rfl
  | cons y ys ih =>
    rcases ih (max a y) with h | h
    · simp only [List.foldl_cons, h]
      rcases Nat.le_total a y with hay | hya
      · right
        have : max a y = y := Nat.max_eq_right hay
        rw [this]
        exact List.mem_cons_self
      · left
        exact Nat.max_eq_left hya
    · right
      simp only [List.foldl_cons]
      exact List.mem_cons_of_mem _ h

/-- Burgenland: Der eingehobene Satz ist null (keine Ansätze) oder einer der zutreffenden Ansätze; es wird kein Betrag eingehoben,
    der in keinem Ansatz steht. -/
theorem bgldHoechsterSatz_null_oder_ansatz (ansaetze : List Nat) :
    bgldHoechsterSatz ansaetze = 0 ∨ bgldHoechsterSatz ansaetze ∈ ansaetze :=
  foldl_max_start_oder_mem ansaetze 0

/-- Hilfssatz: `foldl max` ist in jedem Anfangswert gleich `max` des Anfangswerts mit `foldl max 0`. -/
theorem foldl_max_eq (l : List Nat) (a : Nat) : l.foldl max a = max a (l.foldl max 0) := by
  induction l generalizing a with
  | nil => simp
  | cons y ys ih =>
    simp only [List.foldl_cons]
    rw [ih (max a y), ih (max 0 y)]
    simp only [Nat.zero_max]
    omega

/-- Burgenland: Kommt zu den Ansätzen einer Amtshandlung einer hinzu, der nicht höher ist als der bisher höchste Satz, ändert sich die
    Abgabe nicht; ein höherer Ansatz wird zum eingehobenen Satz. -/
theorem bgldHoechsterSatz_cons (x : Nat) (ansaetze : List Nat) :
    bgldHoechsterSatz (x :: ansaetze) = max x (bgldHoechsterSatz ansaetze) := by
  simp only [bgldHoechsterSatz, List.foldl_cons, Nat.zero_max]
  rw [foldl_max_eq ansaetze x]

/-- Folgerung: ein nicht höherer Ansatz ändert nichts (jede Liste, jeder Ansatz `x ≤` bisheriger Satz). -/
theorem bgldHoechsterSatz_cons_le (x : Nat) (ansaetze : List Nat) (h : x ≤ bgldHoechsterSatz ansaetze) :
    bgldHoechsterSatz (x :: ansaetze) = bgldHoechsterSatz ansaetze := by
  rw [bgldHoechsterSatz_cons]
  exact Nat.max_eq_right h

/-- Salzburg § 5 Abs 2: Mit jeder weiteren Amtshandlung wächst die Summe genau um deren Abgabe. -/
theorem sbgNebeneinander_cons (x : Nat) (betraege : List Nat) :
    sbgNebeneinander (x :: betraege) = x + sbgNebeneinander betraege := by
  have h : ∀ (l : List Nat) (a : Nat), l.foldl (· + ·) a = a + l.foldl (· + ·) 0 := by
    intro l
    induction l with
    | nil => intro a; simp
    | cons y ys ih =>
      intro a
      simp only [List.foldl_cons]
      rw [ih (a + y), ih (0 + y)]
      omega
  simp only [sbgNebeneinander, List.foldl_cons, Nat.zero_add]
  rw [h betraege x]

/-- Salzburg: Die Summe ist nie niedriger als eine einzelne Abgabe der Liste. -/
theorem sbgNebeneinander_ge (betraege : List Nat) (x : Nat) (hx : x ∈ betraege) : x ≤ sbgNebeneinander betraege := by
  induction betraege with
  | nil => cases hx
  | cons y ys ih =>
    rw [sbgNebeneinander_cons]
    cases hx with
    | head => omega
    | tail _ h => have := ih h; omega

/-- Beispiel (Cent): Ein zusätzlicher Ansatz von 4,40 Euro zu 8,90 Euro ändert die burgenländische Abgabe nicht (`8,90 Euro`),
    die Salzburger Summe aus 46,00 Euro und 24,00 Euro erhöht ein weiterer Betrag von 24,00 Euro auf 94,00 Euro; ein höherer Ansatz von
    12,00 Euro im Burgenland wird der Satz. Die Zahlen sind Eingaben der Rechnung, keine Tarifposten desselben Falls. -/
theorem ansatz_burgenland_salzburg_beispiel :
    bgldHoechsterSatz [440, 890] = 890 ∧ bgldHoechsterSatz [1200, 440, 890] = 1200 ∧
    sbgNebeneinander [2400, 4600, 2400] = 9400 ∧ sbgNebeneinander [4600, 2400] = 7000 := by decide

/-- Anwendung von `bgldHoechsterSatz_cons_le` auf Daten: Zum Ansatz von 8,90 Euro kommt ein Ansatz von 4,40 Euro (nicht höher), der
    eingehobene Satz bleibt 8,90 Euro. -/
example : bgldHoechsterSatz (440 :: [890]) = bgldHoechsterSatz [890] :=
  bgldHoechsterSatz_cons_le 440 [890] (by decide)

/-! ## Befreiung bei Geburt für jede Eingabe -/

/-- Befreit ist nur, wer innerhalb von 24 Monaten ist, für jedes Land, jede Ebene, jeden Gegenstand. -/
theorem geburt_befreit_hoechstens_24_monate (l : Land) (e : Ebene) (g : Gegenstand) (m : Nat)
    (h : geburtBefreit l e g m = .befreit) : m ≤ 24 := by
  rcases Nat.lt_or_ge 24 m with hm | hm
  · have hf : decide (m ≤ 24) = false := by simpa using hm
    cases l <;> cases e <;> cases g <;> simp [geburtBefreit, hf] at h
  · exact hm

/-- Wer mit `m` Monaten befreit ist, ist es auch mit jeder kleineren Monatszahl (innerhalb derselben Befreiung). -/
theorem geburt_befreit_monoton (l : Land) (e : Ebene) (g : Gegenstand) (m m' : Nat)
    (h : geburtBefreit l e g m = .befreit) (hm : m' ≤ m) : geburtBefreit l e g m' = .befreit := by
  have h24 := geburt_befreit_hoechstens_24_monate l e g m h
  have hf : decide (m ≤ 24) = true := by simpa using h24
  have hf' : decide (m' ≤ 24) = true := by simpa using (Nat.le_trans hm h24)
  cases l <;> cases e <;> cases g <;> simp_all [geburtBefreit]

/-- Die Grenze ist scharf: Ist eine Amtshandlung mit 24 Monaten befreit, so ist sie es mit 25 Monaten nicht mehr (`nichtBefreit`),
    für jedes Land, jede Ebene und jeden Gegenstand. -/
theorem geburt_grenze_scharf (l : Land) (e : Ebene) (g : Gegenstand)
    (h : geburtBefreit l e g 24 = .befreit) : geburtBefreit l e g 25 = .nichtBefreit := by
  cases l <;> cases e <;> cases g <;> simp_all [geburtBefreit]

/-- Die Verleihung der Staatsbürgerschaft ist im gelesenen Wortlaut in keinem Land, auf keiner Ebene und nach keiner Monatszahl
    befreit (Kärnten nimmt sie ausdrücklich aus; Oberösterreich nimmt sie ebenso ausdrücklich aus; sonst steht sie nicht im Wortlaut). -/
theorem verleihung_nie_befreit (l : Land) (e : Ebene) (m : Nat) : geburtBefreit l e .verleihung m ≠ .befreit := by
  cases l <;> cases e <;> simp [geburtBefreit]

/-- Die Erstreckung der Verleihung ist im Modell ebenso nirgends `befreit` (Kärnten und Oberösterreich nehmen sie ausdrücklich
    aus; sonst nennt sie der gelesene Wortlaut nicht). -/
theorem erstreckung_nie_befreit (l : Land) (e : Ebene) (m : Nat) : geburtBefreit l e .erstreckungVerleihung m ≠ .befreit := by
  cases l <;> cases e <;> simp [geburtBefreit]

example : geburtBefreit .oberoesterreich .gemeinde .erstreckungVerleihung 1 ≠ .befreit :=
  erstreckung_nie_befreit _ _ _

/-- Ein Nachweis, der mit einer Verleihung oder Erstreckung zusammenhängt, kann im Modell nur in der Steiermark und nur bei den
    Landesverwaltungsabgaben befreit sein (Lesart: § 1 Abs 5a Z 1 kennt keine Ausnahme nach der Art des Erwerbs). -/
theorem nachweis_zur_verleihung_nur_steiermark_land (l : Land) (e : Ebene) (m : Nat)
    (h : geburtBefreit l e .nachweisZurVerleihung m = .befreit) : l = .steiermark ∧ e = .land := by
  cases l <;> cases e <;> simp only [geburtBefreit] at h <;> (try split at h) <;> simp_all

example : geburtBefreit .steiermark .land .nachweisZurVerleihung 3 = .befreit := by decide
example : geburtBefreit .burgenland .land .nachweisZurVerleihung 3 ≠ .befreit := fun h =>
  absurd (nachweis_zur_verleihung_nur_steiermark_land _ _ _ h).1 (by decide)

/-- Befreit sein kann nur ein Land der fünf, deren gelesener Wortlaut eine Befreiung bei Geburt nennt. -/
theorem geburt_befreit_nur_fuenf_laender (l : Land) (e : Ebene) (g : Gegenstand) (m : Nat)
    (h : geburtBefreit l e g m = .befreit) :
    l = .burgenland ∨ l = .kaernten ∨ l = .oberoesterreich ∨ l = .salzburg ∨ l = .steiermark := by
  cases l <;> simp_all [geburtBefreit]

/-- Obere Schranke: Auf Gemeindeebene kann das Modell nur in Kärnten, Oberösterreich und Salzburg `befreit` liefern (Burgenland und
    Steiermark: `nichtGeregelt`; Beispiele `geburt_grenze_je_land`). -/
theorem geburt_gemeinde_befreit_nur_drei_laender (l : Land) (g : Gegenstand) (m : Nat)
    (h : geburtBefreit l .gemeinde g m = .befreit) :
    l = .kaernten ∨ l = .oberoesterreich ∨ l = .salzburg := by
  cases l <;> cases g <;> simp_all [geburtBefreit]

/-- Genau in Niederösterreich, Tirol, Vorarlberg und Wien liefert das Modell für jede Eingabe „nicht gefunden“ (nicht „nicht befreit“). -/
theorem geburt_nicht_gefunden_genau_vier_laender (l : Land) (e : Ebene) (g : Gegenstand) (m : Nat) :
    geburtBefreit l e g m = .nichtGefunden ↔
      (l = .niederoesterreich ∨ l = .tirol ∨ l = .vorarlberg ∨ l = .wien) := by
  cases l <;> cases e <;> cases g <;> simp [geburtBefreit] <;> split <;> simp

/-- Je Land, in dem das Modell eine Befreiung kennt, ein Fall mit 24 Monaten befreit und 25 Monaten nicht (auch Gemeindeebene in
    Oberösterreich und Salzburg). -/
theorem geburt_grenze_je_land :
    (geburtBefreit .burgenland .land .nachweis 24 = .befreit ∧ geburtBefreit .burgenland .land .nachweis 25 = .nichtBefreit) ∧
    (geburtBefreit .kaernten .land .nachweis 24 = .befreit ∧ geburtBefreit .kaernten .land .nachweis 25 = .nichtBefreit) ∧
    (geburtBefreit .oberoesterreich .gemeinde .nachweis 24 = .befreit ∧ geburtBefreit .oberoesterreich .gemeinde .nachweis 25 = .nichtBefreit) ∧
    (geburtBefreit .salzburg .gemeinde .bestaetigung 24 = .befreit ∧ geburtBefreit .salzburg .gemeinde .bestaetigung 25 = .nichtBefreit) ∧
    (geburtBefreit .steiermark .land .nachweis 24 = .befreit ∧ geburtBefreit .steiermark .land .nachweis 25 = .nichtBefreit) := by decide

/-- Beispiele für die Allsätze: Kärnten, Landesverwaltungsabgabe, Staatsbürgerschaftsnachweis: mit 24 Monaten befreit, mit 25 nicht,
    mit 6 Monaten ebenso; die Verleihung nie; Steiermark Gemeindeebene nicht geregelt; Tirol nicht gefunden. -/
theorem geburt_allsatz_beispiele :
    geburtBefreit .kaernten .land .nachweis 24 = .befreit ∧
    geburtBefreit .kaernten .land .nachweis 25 = .nichtBefreit ∧
    geburtBefreit .kaernten .land .nachweis 6 = .befreit ∧
    geburtBefreit .kaernten .land .verleihung 6 = .nichtBefreit ∧
    geburtBefreit .steiermark .gemeinde .nachweis 6 = .nichtGeregelt ∧
    geburtBefreit .tirol .land .nachweis 6 = .nichtGefunden := by decide

/-- Beispiele zur Reichweite der Befreiung (Review), je Land, das nur einen Teil der Gegenstände befreit: Salzburg befreit Bestätigungen, über den Staatsbürgerschaftsnachweis sagt der gelesene Wortlaut nichts
    (`nichtGeregelt`); das Burgenland befreit Schriften (im Modell Bestätigungen) auf Landesebene mit 24, nicht mit 25 Monaten; zu sonstigen Bestätigungen ohne Zusammenhang mit dem Nachweis sagt die Steiermark nichts (`nichtGeregelt`). -/
theorem geburt_reichweite_beispiele :
    geburtBefreit .salzburg .land .nachweis 6 = .nichtGeregelt ∧
    geburtBefreit .burgenland .land .bestaetigung 24 = .befreit ∧ geburtBefreit .burgenland .land .bestaetigung 25 = .nichtBefreit ∧
    geburtBefreit .steiermark .land .bestaetigung 6 = .nichtGeregelt := by decide

/-! ## Höchstbetrag und Tarif (Modellkonsistenz) -/

/-- Wo Grundbetrag und geltender Höchstbetrag beide gelesen sind, liegt der geltende nie unter dem Grundbetrag. Aussage über die
    endlich vielen Werte des Modells (Prüfung durch Berechnung), keine Aussage des Gesetzes. -/
theorem geltend_nie_unter_grundbetrag (l : Land) (f : Fassung) (g h : Nat)
    (hg : hoechstbetrag l f .grundbetrag = .cent g) (hh : hoechstbetrag l f .geltend = .cent h) : g ≤ h := by
  cases l <;> cases f <;> simp_all [hoechstbetrag] <;> omega

/-- Die zwei allgemeinen Tarifposten des Modells liegen in jedem Land schon im Grundbetrag des Gesetzes (wo beide gelesen sind).
    Ausgewiesen: Prüfung durch Berechnung über die Werte des Modells. -/
theorem allgemeine_posten_im_grundbetrag (l : Land) (e : Ebene) (f : Fassung) (t : Tarifpost) (b g : Nat)
    (hb : tarifbetrag l e f t = .cent b) (hg : hoechstbetrag l f .grundbetrag = .cent g) : b ≤ g := by
  cases l <;> cases e <;> cases f <;> cases t <;> simp_all [tarifbetrag, hoechstbetrag] <;> omega

/-- Beispiele zu `geltend_nie_unter_grundbetrag`: Die Zahlen, gegen die der Satz prüft (Wortlaut im Kopf von `Verwaltungsabgaben`): Höchstbetrag Wien 4.000 Euro, Oberösterreich 1.200 Euro,
    Kärnten im Gesetz 872 Euro und geltend 1.567 Euro; Salzburg nennt im Gesetz keinen Höchstbetrag. -/
theorem hoechstbetrag_beispiele :
    hoechstbetrag .wien .stichtag2026 .grundbetrag = .cent 400000 ∧ hoechstbetrag .oberoesterreich .stichtag2026 .grundbetrag = .cent 120000 ∧
    hoechstbetrag .kaernten .stichtag2026 .grundbetrag = .cent 87200 ∧ hoechstbetrag .kaernten .stichtag2026 .geltend = .cent 156700 ∧
    hoechstbetrag .salzburg .stichtag2026 .grundbetrag = .nichtGeregelt := by decide

end AustrianLawLean.LandesAbg.VerwaltungsabgabenAllaussagen
