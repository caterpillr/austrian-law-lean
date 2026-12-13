import AustrianLawLean.StVO.HaltenParken

/-!
# Allaussagen zu Halten und Parken (Ergänzung zu `StVO/HaltenParken.lean`)

Fassung: wie `StVO/HaltenParken.lean` (RIS, geltende Fassung vom 10. Dezember 2026; StVO 1960, Gesetzesnummer 10011336; § 2 Abs 1 Z 26 bis 28 `NOR40276985`,
§ 23 `NOR40245674`, § 24 `NOR40261448`). Wortlaut und Rechtsprechung stehen im Kopf von `StVO/HaltenParken.lean`; dieses Modul fügt **nur Sätze** hinzu und ändert
keine Definition. Die Befunde in `StVO/HaltenParken.lean` (`art_grenzen`, `schutzweg_grenze`, `kreuzung_grenze`, `fahrstreifen_grenze`, `hineinragen_grenze`,
`gehsteig_beispiele`) prüfen einzelne Werte mit `decide`; hier stehen die Aussagen **für jede Eingabe** (jede Dauer, jeden Abstand, jede Restbreite, jedes Gewicht).

Es ist keine eigene Rechtsprechung nötig: Jeder Satz sagt nur, wo die Zahl des Wortlauts (10 Minuten, 5 m, 15 m, 1,5 m, 3 500 kg) und die Lesart des Moduls
(Randpunkt „genau 5 m“ vor dem Schutzweg und „genau 15 m“ an der Haltestelle offen; 2,50 m je Fahrstreifen nach VwGH 93/02/0042) den Ausgang ändern, und zwar
auf beiden Seiten und für alle Werte.

## Was bewiesen ist (Aussagen mit `∀`)

* **Halten oder Parken (§ 2 Abs 1 Z 26 bis 28):** Ohne erzwungenes Anhalten ist es Halten genau dann, wenn eine Ladetätigkeit läuft oder die Dauer höchstens 600 Sekunden
  beträgt (`art_halten_gdw`), und Parken genau sonst (`art_parken_gdw`). Vollständigkeit: ohne erzwungenes Anhalten tritt immer Halten oder Parken ein (`art_halten_oder_parken`); erzwungenes Anhalten bleibt für jede Dauer Anhalten (`art_anhalten`).
* **Kreuzung (Abs 1 lit d):** `kreuzungsBereich d = ja` genau dann, wenn `d < 500` (`kreuzung_gdw`), sonst `nein` (`kreuzung_nein_gdw`); wer näher steht, steht
  ebenfalls im Verbotsbereich (`kreuzung_monoton`); in der Prüfung `pruefe` (`kreuzung_pruefe`) ist das Ergebnis das Verbot lit d genau unter 500 cm.
* **Schutzweg (Abs 1 lit c):** Ohne Lichtzeichen und mit Abstand `d > 0` gilt: `ja` genau für `d < 500`, `offen` genau für `d = 500`, `nein` genau für `d > 500`
  (`schutzweg_ohne_licht`); mit Lichtzeichen nie (`schutzweg_mit_licht`); auf dem Schutzweg immer (`schutzweg_auf`). Durch `pruefe` gereicht: `schutzweg_pruefe`.
* **Haltestelle (Abs 1 lit e):** In der Betriebszeit `ja` genau für `d < 1500`, `offen` genau für `d = 1500`, `nein` genau darüber (`haltestelle_betrieb`);
  außerhalb der Betriebszeit nie (`haltestelle_ohne_betrieb`); durch `pruefe` gereicht in `haltestelle_pruefe`; wer näher steht, steht ebenfalls im Verbotsbereich
  (`schutzweg_monoton`, `haltestelle_monoton`).
* **Fahrstreifen (Abs 3 lit d und e):** Bei geradem Verlauf bleiben `restbreite / 250` Fahrstreifen frei (`fahrstreifen_gdw`, nicht kleiner bei größerer Restbreite:
  `fahrstreifen_monoton`); bei Gegenverkehr trifft das Verbot genau unter 500 cm Restbreite zu, die Grenze ist scharf (`gegenverkehr_gdw`, `gegenverkehr_nein_gdw`), auf der
  linken Seite einer Einbahnstraße genau unter 250 cm (`einbahn_gdw`, `einbahn_nein_gdw`); bei nicht geradem Verlauf bleibt es für beide offen (`kurvig_offen`), auf der
  rechten Seite einer Einbahnstraße trifft es nie zu (`andere_nie`). Durch `pruefe` gereicht: Gegenverkehr ist ein reines Parkverbot (`gegenverkehr_pruefe`).
* **Hineinragen (§ 23 Abs 1):** Auf Radverkehrsflächen nie erlaubt (`rad_nie`); auf Fußgängerflächen unter 150 cm Querschnitt nie (`fuss_unter`), ab 150 cm hängt das
  Ergebnis nicht mehr vom Querschnitt ab (`fuss_quer_egal`) und ist `ja` genau dann, wenn die Ausnahme (geringfügig oder Ladetätigkeit bis 600 Sekunden) feststeht
  (`fuss_ja_gdw`).
* **Gehsteig (§ 8 Abs 4, § 23 Abs 2 Satz 4):** Mit Bodenmarkierung ist es genau bis 3 500 kg zulässig (`gehsteig_gewicht`, Lesart des Moduls: siehe dort die Spannung)
  und genau darüber verboten (`gehsteig_verbot_gewicht`); ohne Markierung nie zulässig, für jedes Gewicht (`gehsteig_ohne`); offen bleibt offen (`gehsteig_offen`).

`beispiele_allaussagen` (unten) gibt Zahlenbeispiele zu den Sätzen mit Zahlengrenzen (auf beiden Seiten der Grenze, wo es zwei Seiten gibt) und zu `schutzweg_mit_licht`,
`schutzweg_auf`, `haltestelle_ohne_betrieb`, `rad_nie`, `andere_nie`, `gehsteig_offen`; die reinen Monotonie- und Unabhängigkeitssätze (`kreuzung_monoton`,
`fahrstreifen_monoton`, `fuss_quer_egal`) haben kein eigenes Beispiel. Die Sätze sind Aussagen über die **Definitionen des Moduls**; ob diese den Gesetzestext
treffen, zeigen die Zitate in `StVO/HaltenParken.lean`.

## Nicht modelliert

Wie in `StVO/HaltenParken.lean`; die Grenzen messen alle den Abstand des nächsten Fahrzeugteils in Zentimetern, wie dort angenommen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVO.HaltenParken

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 2 Abs 1 Z 27, 28: Halten und Parken -/

/-- **Satz (Halten, für jede Dauer):** Nicht erzwungen ist es Halten genau dann, wenn eine Ladetätigkeit läuft oder die Dauer höchstens zehn Minuten (600 Sekunden)
    beträgt (§ 2 Abs 1 Z 27). -/
theorem art_halten_gdw (d : Nat) (l : Bool) : art nein d l = .halten ↔ (l = true ∨ d ≤ 600) := by
  unfold art
  cases l <;> simp <;> split <;> simp_all <;> omega

/-- **Satz (Parken, für jede Dauer):** Nicht erzwungen ist es Parken genau dann, wenn keine Ladetätigkeit läuft und die Dauer über 600 Sekunden liegt
    (§ 2 Abs 1 Z 28: „längere als die in Z 27 angeführte Zeitdauer“). -/
theorem art_parken_gdw (d : Nat) (l : Bool) : art nein d l = .parken ↔ (l = false ∧ 600 < d) := by
  unfold art
  cases l <;> simp <;> split <;> simp_all <;> omega

/-- **Satz:** Wer nicht erzwungen steht, hält oder parkt, für jede Dauer und jede Ladetätigkeit: kein `anhalten`, kein `offen`. -/
theorem art_halten_oder_parken (d : Nat) (l : Bool) : art nein d l = .halten ∨ art nein d l = .parken := by
  unfold art
  cases l <;> by_cases h : d ≤ 600 <;> simp [h]

/-- **Satz (erzwungenes Anhalten):** Ist das Stehenbleiben durch Verkehrslage oder sonstige wichtige Umstände erzwungen (§ 2 Abs 1 Z 26), ist es für jede Dauer und
    jede Ladetätigkeit Anhalten, weder Halten noch Parken. -/
theorem art_anhalten (d : Nat) (l : Bool) : art ja d l = .anhalten := by simp [art]

/-! ## Abstände: Kreuzung, Schutzweg, Haltestelle -/

/-- **Satz (Kreuzung, scharf):** § 24 Abs 1 lit d („weniger als 5 m“) verbietet genau unter 500 cm. -/
theorem kreuzung_gdw (d : Nat) : kreuzungsBereich d = ja ↔ d < 500 := by
  unfold kreuzungsBereich; split <;> simp_all

/-- **Satz (Kreuzung, Gegenseite):** Ab 500 cm trifft das Verbot sicher nicht zu (`nein`, nie `offen`). -/
theorem kreuzung_nein_gdw (d : Nat) : kreuzungsBereich d = nein ↔ 500 ≤ d := by
  unfold kreuzungsBereich; split <;> simp_all <;> omega

/-- **Satz (Monotonie):** Wer näher an der Kreuzung steht als jemand, für den das Verbot zutrifft, steht ebenfalls im Verbotsbereich. -/
theorem kreuzung_monoton (d d' : Nat) (h : d ≤ d') (h' : kreuzungsBereich d' = ja) : kreuzungsBereich d = ja := by
  rw [kreuzung_gdw] at *; omega

/-- **Satz (Kreuzung in der Prüfung):** Steht an der Kreuzung nur das Verbot lit d in Frage, ist der Ausgang von `pruefe` für Halten für jeden Abstand: unter 500 cm
    verboten nach lit d, sonst kein Verbot der Abs 1 und 3. -/
theorem kreuzung_pruefe (d : Nat) :
    (pruefe .halten (lageNur .abs1d (kreuzungsBereich d)) = .verboten .abs1d ↔ d < 500) ∧
    (pruefe .halten (lageNur .abs1d (kreuzungsBereich d)) = .keinVerbotNachAbs1Und3 ↔ 500 ≤ d) := by
  by_cases h : d < 500
  · have : kreuzungsBereich d = ja := (kreuzung_gdw d).2 h
    have e : pruefe .halten (lageNur .abs1d ja) = .verboten .abs1d := by decide
    rw [this, e]; simp [h]
  · have : kreuzungsBereich d = nein := (kreuzung_nein_gdw d).2 (by omega)
    have e : pruefe .halten (lageNur .abs1d nein) = .keinVerbotNachAbs1Und3 := by decide
    rw [this, e]; simp [h]; omega

/-- **Satz (Schutzweg ohne Lichtzeichen, jeder Abstand `d > 0`):** `ja` genau unter 500 cm, `offen` genau bei 500 cm (Randpunkt nicht zugeordnet: Lesart des Moduls),
    `nein` genau darüber (§ 24 Abs 1 lit c, „5 m davor“). -/
theorem schutzweg_ohne_licht (d : Nat) (hd : 0 < d) :
    (schutzwegBereich (some d) false = ja ↔ d < 500) ∧ (schutzwegBereich (some d) false = offen ↔ d = 500) ∧
    (schutzwegBereich (some d) false = nein ↔ 500 < d) := by
  cases d with
  | zero => omega
  | succ n => unfold schutzwegBereich; by_cases h1 : n + 1 < 500 <;> by_cases h2 : n + 1 = 500 <;> simp [h1, h2] <;> omega

/-- **Satz (Lichtzeichen):** Ist die Benützung des Schutzwegs durch Lichtzeichen geregelt, gilt der Bereich davor für keinen Abstand `d > 0`. -/
theorem schutzweg_mit_licht (d : Nat) (hd : 0 < d) : schutzwegBereich (some d) true = nein := by
  cases d with
  | zero => omega
  | succ n => simp [schutzwegBereich]

/-- **Satz (auf dem Schutzweg):** Steht das Fahrzeug auf dem Schutzweg oder ragt hinein (`some 0`), ist es verboten, mit und ohne Lichtzeichen (VwGH 86/02/0056). -/
theorem schutzweg_auf (l : Bool) : schutzwegBereich (some 0) l = ja := by simp [schutzwegBereich]

/-- **Satz (Schutzweg in der Prüfung):** Für Halten (lit c verbietet Halten und Parken), nur lit c in Frage, und jeden Abstand `d > 0` ohne Lichtzeichen: verboten nach lit c genau unter 500 cm, kein Verbot genau über 500 cm; bei genau
    500 cm bleibt das Ergebnis `offen`. -/
theorem schutzweg_pruefe (d : Nat) (hd : 0 < d) :
    (pruefe .halten (lageNur .abs1c (schutzwegBereich (some d) false)) = .verboten .abs1c ↔ d < 500) ∧
    (pruefe .halten (lageNur .abs1c (schutzwegBereich (some d) false)) = .offen ↔ d = 500) ∧
    (pruefe .halten (lageNur .abs1c (schutzwegBereich (some d) false)) = .keinVerbotNachAbs1Und3 ↔ 500 < d) := by
  obtain ⟨h1, h2, h3⟩ := schutzweg_ohne_licht d hd
  by_cases a : d < 500
  · have e : pruefe .halten (lageNur .abs1c ja) = .verboten .abs1c := by decide
    rw [h1.2 a, e]; simp [a]; omega
  · by_cases b : d = 500
    · have e : pruefe .halten (lageNur .abs1c offen) = .offen := by decide
      rw [h2.2 b, e]; simp [b]
    · have c : 500 < d := by omega
      have e : pruefe .halten (lageNur .abs1c nein) = .keinVerbotNachAbs1Und3 := by decide
      rw [h3.2 c, e]; simp [a, b, c]

/-- **Satz (Haltestelle):** In der Betriebszeit `ja` genau unter 1500 cm, `offen` genau bei 1500 cm (Randpunkt: Lesart des Moduls), `nein` genau darüber
    (§ 24 Abs 1 lit e, „innerhalb von 15 m“). -/
theorem haltestelle_betrieb (d : Nat) :
    (haltestellenBereich d true = ja ↔ d < 1500) ∧ (haltestellenBereich d true = offen ↔ d = 1500) ∧
    (haltestellenBereich d true = nein ↔ 1500 < d) := by
  unfold haltestellenBereich
  by_cases h1 : d < 1500 <;> by_cases h2 : d = 1500 <;> simp [h1, h2] <;> omega

/-- **Satz (außerhalb der Betriebszeit):** Für jeden Abstand trifft lit e nicht zu. -/
theorem haltestelle_ohne_betrieb (d : Nat) : haltestellenBereich d false = nein := by
  simp [haltestellenBereich]

/-- **Satz (Monotonie, Schutzweg):** Ohne Lichtzeichen steht ebenfalls im Verbotsbereich, wer näher steht (`0 < d ≤ d'`) als jemand, für den das Verbot zutrifft. -/
theorem schutzweg_monoton (d d' : Nat) (hd : 0 < d) (h : d ≤ d') (h' : schutzwegBereich (some d') false = ja) :
    schutzwegBereich (some d) false = ja := by
  have := ((schutzweg_ohne_licht d' (by omega)).1).1 h'
  exact ((schutzweg_ohne_licht d hd).1).2 (by omega)

/-- **Satz (Monotonie, Haltestelle):** In der Betriebszeit steht ebenfalls im Verbotsbereich, wer näher an der Haltestellentafel steht. -/
theorem haltestelle_monoton (d d' : Nat) (h : d ≤ d') (h' : haltestellenBereich d' true = ja) : haltestellenBereich d true = ja := by
  have := ((haltestelle_betrieb d').1).1 h'
  exact ((haltestelle_betrieb d).1).2 (by omega)

/-- **Satz (Haltestelle in der Prüfung):** In der Betriebszeit und nur lit e in Frage: Halten ist für jeden Abstand unter 1500 cm nach lit e verboten, ab 1501 cm gilt kein
    Verbot der Abs 1 und 3; bei genau 1500 cm bleibt das Ergebnis `offen`. -/
theorem haltestelle_pruefe (d : Nat) :
    (pruefe .halten (lageNur .abs1e (haltestellenBereich d true)) = .verboten .abs1e ↔ d < 1500) ∧
    (pruefe .halten (lageNur .abs1e (haltestellenBereich d true)) = .offen ↔ d = 1500) ∧
    (pruefe .halten (lageNur .abs1e (haltestellenBereich d true)) = .keinVerbotNachAbs1Und3 ↔ 1500 < d) := by
  obtain ⟨h1, h2, h3⟩ := haltestelle_betrieb d
  by_cases a : d < 1500
  · have e : pruefe .halten (lageNur .abs1e ja) = .verboten .abs1e := by decide
    rw [h1.2 a, e]; simp [a]; omega
  · by_cases b : d = 1500
    · have e : pruefe .halten (lageNur .abs1e offen) = .offen := by decide
      rw [h2.2 b, e]; simp [b]
    · have c : 1500 < d := by omega
      have e : pruefe .halten (lageNur .abs1e nein) = .keinVerbotNachAbs1Und3 := by decide
      rw [h3.2 c, e]; simp [a, b, c]

/-! ## § 24 Abs 3 lit d und e: freibleibende Fahrstreifen -/

/-- **Satz (Fahrstreifen):** Bei geradem Verlauf bleiben genau `restbreite / 250` Fahrstreifen frei (VwGH 93/02/0042: Mindestbreite 2,50 m). -/
theorem fahrstreifen_gdw (r n : Nat) : freibleibendeFahrstreifen true r = some n ↔ n = r / 250 := by
  simp [freibleibendeFahrstreifen]; omega

/-- **Satz (Monotonie):** Mehr Restbreite lässt nie weniger Fahrstreifen frei. -/
theorem fahrstreifen_monoton (r r' : Nat) (h : r ≤ r') :
    ∃ a b, freibleibendeFahrstreifen true r = some a ∧ freibleibendeFahrstreifen true r' = some b ∧ a ≤ b :=
  ⟨r / 250, r' / 250, by simp [freibleibendeFahrstreifen], by simp [freibleibendeFahrstreifen], Nat.div_le_div_right h⟩

/-- **Satz (Gegenverkehr, scharf):** Bei geradem Verlauf trifft das Verbot des Abs 3 lit d genau bei einer Restbreite unter 500 cm zu (zwei Fahrstreifen zu 250 cm). -/
theorem gegenverkehr_gdw (r : Nat) : zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true r) = ja ↔ r < 500 := by
  simp [freibleibendeFahrstreifen, zuWenigFahrstreifen]
  omega

/-- **Satz (Gegenverkehr, Gegenseite):** Ab 500 cm Restbreite trifft es sicher nicht zu (`nein`, nie `offen`). -/
theorem gegenverkehr_nein_gdw (r : Nat) : zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true r) = nein ↔ 500 ≤ r := by
  simp [freibleibendeFahrstreifen, zuWenigFahrstreifen]
  try omega

/-- **Satz (linke Seite einer Einbahnstraße):** Das Verbot des Abs 3 lit e trifft bei geradem Verlauf genau bei einer Restbreite unter 250 cm zu. -/
theorem einbahn_gdw (r : Nat) : zuWenigFahrstreifen .einbahnLinks (freibleibendeFahrstreifen true r) = ja ↔ r < 250 := by
  simp [freibleibendeFahrstreifen, zuWenigFahrstreifen]
  try omega

/-- **Satz (nicht gerader Verlauf):** Für jede Restbreite bleibt lit d und lit e offen (der Rechtssatz gibt für Kurven nichts her); für die rechte Seite einer
    Einbahnstraße (`andere`) gilt der Satz nicht, dort siehe `andere_nie`. -/
theorem kurvig_offen (f : Fahrbahn) (h : f ≠ .andere) (r : Nat) :
    zuWenigFahrstreifen f (freibleibendeFahrstreifen false r) = offen := by
  cases f <;> simp_all [freibleibendeFahrstreifen, zuWenigFahrstreifen]

/-- **Satz (Gegenseite, linke Seite einer Einbahnstraße):** Ab 250 cm Restbreite trifft lit e sicher nicht zu (`nein`, nie `offen`). -/
theorem einbahn_nein_gdw (r : Nat) : zuWenigFahrstreifen .einbahnLinks (freibleibendeFahrstreifen true r) = nein ↔ 250 ≤ r := by
  simp [freibleibendeFahrstreifen, zuWenigFahrstreifen]
  try omega

/-- **Satz (rechte Seite einer Einbahnstraße):** Für jeden Verlauf und jede Restbreite treffen lit d und lit e nicht zu (`nein`, auch nicht `offen`). -/
theorem andere_nie (g : Bool) (r : Nat) : zuWenigFahrstreifen .andere (freibleibendeFahrstreifen g r) = nein := by
  simp [zuWenigFahrstreifen]

/-- **Satz (Gegenverkehr in der Prüfung, Parken gegen Halten):** Bei geradem Verlauf und nur lit d in Frage ist Parken für jede Restbreite unter 500 cm nach Abs 3 lit d
    verboten, ab 500 cm gilt kein Verbot der Abs 1 und 3; **Halten** trifft lit d nie (Abs 3 verbietet nur das Parken), für jede Restbreite. -/
theorem gegenverkehr_pruefe (r : Nat) :
    (pruefe .parken (lageNur .abs3d (zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true r))) = .verboten .abs3d ↔ r < 500) ∧
    (pruefe .parken (lageNur .abs3d (zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true r))) = .keinVerbotNachAbs1Und3 ↔ 500 ≤ r) ∧
    pruefe .halten (lageNur .abs3d (zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true r))) = .keinVerbotNachAbs1Und3 := by
  have hh : ∀ w, pruefe .halten (lageNur .abs3d w) = .keinVerbotNachAbs1Und3 := by
    intro w; cases w <;> decide
  refine ⟨?_, ?_, hh _⟩
  · by_cases h : r < 500
    · have e : pruefe .parken (lageNur .abs3d ja) = .verboten .abs3d := by decide
      rw [(gegenverkehr_gdw r).2 h, e]; simp [h]
    · have e : pruefe .parken (lageNur .abs3d nein) = .keinVerbotNachAbs1Und3 := by decide
      rw [(gegenverkehr_nein_gdw r).2 (by omega), e]; simp [h]
  · by_cases h : r < 500
    · have e : pruefe .parken (lageNur .abs3d ja) = .verboten .abs3d := by decide
      rw [(gegenverkehr_gdw r).2 h, e]; simp; omega
    · have e : pruefe .parken (lageNur .abs3d nein) = .keinVerbotNachAbs1Und3 := by decide
      rw [(gegenverkehr_nein_gdw r).2 (by omega), e]; simp; omega

/-! ## § 23 Abs 1 Satz 2 bis 4: Hineinragen -/

/-- **Satz (Radverkehr):** Das Hineinragen in Flächen des Fahrradverkehrs ist für jede Wertung, jede Ladedauer und jeden Querschnitt nicht ausgenommen (`nein`). -/
theorem rad_nie (g : Wertung) (s : Option Nat) (c : Nat) : hineinragenErlaubt .fahrrad g s c = nein := by
  simp [hineinragenErlaubt]

/-- **Satz (Mindestquerschnitt „in jedem Fall“):** Unter 150 cm freibleibendem Querschnitt ist das Hineinragen in Fußgängerflächen nie ausgenommen, auch nicht
    geringfügig und nicht bei kurzer Ladetätigkeit. -/
theorem fuss_unter (g : Wertung) (s : Option Nat) (q : Nat) (h : q < 150) : hineinragenErlaubt .fussgaenger g s q = nein := by
  simp [hineinragenErlaubt, h]

/-- **Satz (kein weiterer Einfluss des Querschnitts):** Ab 150 cm hängt das Ergebnis nur noch von der Ausnahme ab, nicht vom Querschnitt. -/
theorem fuss_quer_egal (g : Wertung) (s : Option Nat) (q q' : Nat) (h : 150 ≤ q) (h' : 150 ≤ q') :
    hineinragenErlaubt .fussgaenger g s q = hineinragenErlaubt .fussgaenger g s q' := by
  have a : ¬ q < 150 := by omega
  have b : ¬ q' < 150 := by omega
  simp [hineinragenErlaubt, a, b]

/-- **Satz (Ausnahme sicher erfüllt):** Auf Fußgängerflächen ist das Hineinragen ausgenommen (`ja`) genau dann, wenn der Querschnitt mindestens 150 cm beträgt und das
    Hineinragen geringfügig ist oder eine Ladetätigkeit von höchstens 600 Sekunden vorliegt. -/
theorem fuss_ja_gdw (g : Wertung) (s : Option Nat) (q : Nat) :
    hineinragenErlaubt .fussgaenger g s q = ja ↔ 150 ≤ q ∧ (g = ja ∨ ∃ t, s = some t ∧ t ≤ 600) := by
  unfold hineinragenErlaubt
  by_cases h : q < 150
  · simp [h]; omega
  · have h' : 150 ≤ q := by omega
    simp only [h, ↓reduceIte]
    cases g <;> rcases s with _ | t <;> simp [oder, ofBool, h'] <;> by_cases ht : t ≤ 600 <;> simp [ht]

/-! ## § 8 Abs 4, § 23 Abs 2 Satz 4: Gehsteig -/

/-- **Satz (3 500 kg, jedes Gewicht):** Sieht eine Bodenmarkierung das Aufstellen vor, ist es nach der Lesart des Moduls genau bis 3 500 kg zulässig
    (§ 23 Abs 2 Satz 4: „nicht mehr als 3 500 kg“). -/
theorem gehsteig_gewicht (kg : Nat) : gehsteigAufstellen ja kg = .zulaessigNachAbs2Satz4 ↔ kg ≤ 3500 := by
  unfold gehsteigAufstellen; split <;> simp_all <;> omega

/-- **Satz (3 500 kg, Gegenseite):** Mit Bodenmarkierung ist es genau über 3 500 kg verboten. -/
theorem gehsteig_verbot_gewicht (kg : Nat) : gehsteigAufstellen ja kg = .verbotenGewicht ↔ 3500 < kg := by
  unfold gehsteigAufstellen; split <;> simp_all <;> omega

/-- **Satz (ohne Bodenmarkierung):** Für jedes Gewicht verboten nach § 8 Abs 4. -/
theorem gehsteig_ohne (kg : Nat) : gehsteigAufstellen nein kg = .verbotenAbs8Abs4 := by simp [gehsteigAufstellen]

/-- **Satz (offene Markierung):** Für jedes Gewicht bleibt das Ergebnis offen. -/
theorem gehsteig_offen (kg : Nat) : gehsteigAufstellen offen kg = .offen := by simp [gehsteigAufstellen]

/-! ## Beispiele mit Zahlen -/

/-- Beispiele zu den Sätzen: Ein Pkw steht 20 Minuten (1200 Sekunden) ohne Ladetätigkeit (parkt), 10 Minuten (hält), 20 Minuten beim Ausladen (hält);
    4,99 m, 5 m und 5,01 m vor dem Schutzweg; 4,99 m und 5 m von der Kreuzung; 14,99 m, 15 m, 15,01 m von der Haltestellentafel; Restbreite 4,60 m, 5,10 m
    (Gegenverkehr) und 2,40 m, 2,60 m (Einbahnstraße links); Querschnitt 1,45 m und 1,60 m; Gewicht 3 501 kg. -/
theorem beispiele_allaussagen :
    art nein 1200 false = .parken ∧ art nein 600 false = .halten ∧ art nein 1200 true = .halten ∧
    pruefe .halten (lageNur .abs1d (kreuzungsBereich 499)) = .verboten .abs1d ∧
    pruefe .halten (lageNur .abs1d (kreuzungsBereich 500)) = .keinVerbotNachAbs1Und3 ∧
    pruefe .halten (lageNur .abs1c (schutzwegBereich (some 499) false)) = .verboten .abs1c ∧
    pruefe .halten (lageNur .abs1c (schutzwegBereich (some 500) false)) = .offen ∧
    pruefe .halten (lageNur .abs1c (schutzwegBereich (some 501) false)) = .keinVerbotNachAbs1Und3 ∧
    haltestellenBereich 1499 true = ja ∧ haltestellenBereich 1500 true = offen ∧ haltestellenBereich 1501 true = nein ∧
    zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true 460) = ja ∧
    zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true 510) = nein ∧
    zuWenigFahrstreifen .einbahnLinks (freibleibendeFahrstreifen true 240) = ja ∧
    zuWenigFahrstreifen .einbahnLinks (freibleibendeFahrstreifen true 260) = nein ∧
    zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen false 700) = offen ∧
    hineinragenErlaubt .fussgaenger ja none 145 = nein ∧ hineinragenErlaubt .fussgaenger ja none 160 = ja ∧
    hineinragenErlaubt .fussgaenger ja none 400 = ja ∧
    gehsteigAufstellen ja 3501 = .verbotenGewicht ∧ gehsteigAufstellen ja 3500 = .zulaessigNachAbs2Satz4 ∧
    gehsteigAufstellen nein 100 = .verbotenAbs8Abs4 ∧ gehsteigAufstellen offen 100 = .offen ∧
    art ja 1200 false = .anhalten ∧ schutzwegBereich (some 100) true = nein ∧ schutzwegBereich (some 0) true = ja ∧
    haltestellenBereich 100 false = nein ∧ hineinragenErlaubt .fahrrad ja none 400 = nein ∧
    zuWenigFahrstreifen .einbahnLinks (freibleibendeFahrstreifen true 250) = nein ∧
    zuWenigFahrstreifen .andere (freibleibendeFahrstreifen true 100) = nein ∧
    pruefe .halten (lageNur .abs3d (zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true 460))) = .keinVerbotNachAbs1Und3 ∧
    pruefe .parken (lageNur .abs3d (zuWenigFahrstreifen .gegenverkehr (freibleibendeFahrstreifen true 460))) = .verboten .abs3d ∧
    pruefe .halten (lageNur .abs1e (haltestellenBereich 1499 true)) = .verboten .abs1e ∧
    pruefe .halten (lageNur .abs1e (haltestellenBereich 1500 true)) = .offen := by
  decide

end AustrianLawLean.StVO.HaltenParken
