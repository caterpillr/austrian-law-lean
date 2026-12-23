import AustrianLawLean.Bauordnung

/-!
# Gartenhaus in allen neun Bauordnungen: die Grenzen je Land für jede Grundfläche

`Bauordnung.lean` rechnet einzelne Gartenhäuser nach, `Bauordnung.GartenhausMonoton` beweist, dass ein
kleineres Häuschen nie strenger behandelt wird. Dieses Modul beweist die **scharfen Grenzen**: Für ein
Gartenhaus im Hausgarten des Modells (`Lage.hausgarten`) mit 2,50 m Höhe, 3 m längster Seite und
dreiseitiger Zugänglichkeit steht für **jede** Grundfläche in Quadratdezimetern fest, welches Verfahren
jedes der neun Länder verlangt (je Land ein Satz der Form ‚wenn Grundfläche höchstens …, dann …, sonst …‘).
Daraus folgen zwei Aussagen für alle Grundflächen: Über 40 m² verlangt kein Land mit Antwort mehr eine bloße Mitteilung,
Anzeige oder Freistellung (`ueber_40_qm_immer_bewilligung`; für das Burgenland weiß das Modell es dort nicht, `none`), und zwischen 10 m² und 12 m² liegt ein
Streifen, in dem Wien, Salzburg, Oberösterreich und Tirol frei sind, Niederösterreich aber nicht
(`streifen_10_bis_12`).

Dieses Modul zitiert keinen neuen Gesetzestext. Die Wortlaute, Fassungen und Dokumentnummern stehen in den
Köpfen der neun Querschnitte (`WrBO.Querschnitt`, `NOeBO.Querschnitt`, `OoeBauO.Querschnitt`,
`SbgBauPolG.Querschnitt`, `StmkBauG.Querschnitt`, `TBO.Querschnitt`, `VbgBauG.Querschnitt`,
`KBO.Querschnitt`, `BgldBauG.Querschnitt`); bewiesen wird eine Eigenschaft ihrer Modelle, nicht des
Gesetzes selbst. Die Grenzwerte selbst sind in den Querschnitten belegt; hier werden sie als
genau-dann-wenn-Sätze über alle Grundflächen ausgewiesen (Ausweis der Querschnitt-Definitionen: die
Sätze entfalten sie und zeigen die Grenze, ohne Neues zu behaupten).

Fassung: wie in den neun Querschnitten (RIS, Landesrecht, geltende Fassung am 4. Dezember 2026; Steiermark und Burgenland am 23. Dezember 2026).

## Befunde

* **Die Grenzen je Land (`grenze_wien` bis `grenze_burgenland`, ausgewiesen: sie entfalten die Querschnitte):** Im Hausgarten mit 2,50 m Höhe, 3 m
  längster Seite, dreiseitiger Zugänglichkeit und eingehaltenen Abstandsflächen gilt für jede Grundfläche
  `f` (in dm²; 100 dm² sind 1 m²): Wien frei bis 12 m², darüber Baubewilligung; Niederösterreich frei bis
  10 m², darüber Baubewilligung (das vereinfachte Verfahren gibt es nur bis 10 m² und 3 m und tritt dort
  nur bei Schutzzone, vorderem Bauwich u. Ä. ein, siehe `NOeBO.Querschnitt`); Oberösterreich frei bis 15 m²,
  Anzeige bis 35 m², darüber Baubewilligung; Salzburg frei bis 12 m², darüber Baubewilligung; Steiermark
  Mitteilung bis 40 m², darüber Baubewilligung (kein Nebengebäude mehr, § 4 Z 47 Stmk. BauG); Tirol frei bis 15 m², darüber Baubewilligung;
  Vorarlberg Anzeige bis 25 m², darüber Baubewilligung; Kärnten Mitteilung bis 25 m², darüber
  Baubewilligung; Burgenland Mitteilung bis 20 m², darüber `none` (das Modell antwortet dort nicht; das ist kein ‚nein‘ des Rechts und kein ‚frei‘).
* **Über 40 m² verlangt kein Land mit Antwort etwas Milderes als die Bewilligung (`ueber_40_qm_immer_bewilligung`):**
  Für jede Grundfläche über 40 m² antwortet jedes Land mit Baubewilligung (auch im vereinfachten
  Verfahren) oder, im Burgenland, mit `none`; nie mit frei, Mitteilung oder Anzeige. Die Aussage gilt
  für die Annahmen des Modells (Hausgarten, 2,50 m, 3 m, freistehend), nicht für jedes Gartenhaus.
* **Der Streifen zwischen 10 und 12 m² (`streifen_10_bis_12`):** Jedes Häuschen mit mehr als 10 m² und
  höchstens 12 m² ist in Wien, Salzburg, Oberösterreich und Tirol frei, in Niederösterreich dagegen
  bewilligungspflichtig. Das verallgemeinert `Bauordnung.gartenhaus_wien_12_noe_10` (nur 11 m², dort mit 2,40 m Höhe) auf jeden
  Wert des Streifens bei 2,50 m Höhe.
* **Die Grenzen sind scharf, im Modell der Querschnitte (`frei_obergrenzen`):** Im Modell ist das Häuschen genau in diesen
  fünf Ländern frei und genau bis zu diesen Grundflächen; die größte freie Grundfläche ist 15 m² (Oberösterreich und Tirol),
  Niederösterreich ist mit 10 m² das strengste der fünf.
* **Die übrigen vier Länder liefern nie ‚frei‘; im Burgenland über 20 m² antwortet das Modell nicht
  (`nie_frei_in_drei_laendern_burgenland_schweigt`):** Steiermark, Vorarlberg und Kärnten liefern für das Häuschen der Sätze
  bei keiner Grundfläche ‚frei‘, das Burgenland bis 20 m² die Mitteilung und darüber `none`. Das ist dort kein ‚nein‘ des
  Rechts, sondern eine Lücke des Modells (`BgldBauG.verfahren` kennt für größere Bauten keine Antwort).
* **Außer im Burgenland hat jedes Land für jede Grundfläche eine Antwort (`ausser_burgenland_antwort`):** Das Burgenland
  über 20 m² ist die einzige Lücke der neun Länder; die Frage nach 45 m² (`Fragen.BauenGrenzen`) stützt sich darauf.

**Annahmen:** (1) Alle Sätze gelten nur für das Gartenhaus mit den genannten Maßen (Höhe 2,50 m, längste
Seite 3 m, dreiseitig zugänglich, freistehend) in `Lage.hausgarten` (Bauland, geländegleich, Abstandsflächen
eingehalten, keine Schutzzone, Freistellung noch nicht genutzt; in der Steiermark gilt die Grenze von 40 m² für alle
Nebengebäude zusammen, hier ist das Häuschen das einzige Nebengebäude); bei anderen Höhen oder Seitenlängen verschieben
sich Grenzen in Wien (Höhe), Niederösterreich (Höhe 3 m), Salzburg (Höhe 2,50 m, Seite 4 m), Tirol (Höhe 2,80 m),
Vorarlberg und Kärnten (Höhe 3,50 m). (2) Die Lesart der Strenge steht in `GartenhausMonoton`; hier wird nur
nach Verfahren unterschieden.

## Nicht modelliert

* Andere Höhen, Seitenlängen, Widmungen, Schutzzonen und angebaute Häuschen (siehe die Querschnitte).
* Die Gartenhaus-Grenzen als Aussage über das Gesetz: sie gelten im Modell der Querschnitte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gartenhaus in den neun Bauordnungen, Querschnitte der Länder (nach Grundfläche) | `nie_frei_in_drei_laendern_burgenland_schweigt`, `ueber_40_qm_immer_bewilligung`, `streifen_10_bis_12`, `frei_obergrenzen`

namespace AustrianLawLean.Bauordnung.GartenhausGrenzen

open Grundlagen Grundlagen.Bauen

/-- Das Gartenhaus der Sätze: Grundfläche `f` (dm²), Höhe 2,50 m, längste Seite 3 m, dreiseitig zugänglich. Die Maße sind die
    größten, bei denen alle neun Länder noch nach der Grundfläche antworten: Niedrigere Höhen und kürzere Seiten ändern nichts
    (`hoehe_seite_ohne_einfluss`, darum überleben Mutanten mit 2,49 m Höhe oder 2,99 m Seite), 2,51 m Höhe verschiebt dagegen die Grenze in Wien
    (Beispiel nach `hoehe_seite_ohne_einfluss`). -/
def haus (f : Nat) : Vorhaben := .gartenhaus f 250 300 true

/-- Wien (§ 62a Abs 1 Z 5 BO für Wien): frei bis 12 m², sonst Baubewilligung (ausgewiesen: entfaltet
    `WrBO.verfahren`). -/
theorem grenze_wien (f : Nat) :
    Bauordnung.verfahren .wien (haus f) Lage.hausgarten =
      some (if f ≤ qm 12 then .frei else .bewilligung) := by
  simp only [haus, Bauordnung.verfahren, WrBO.verfahren, WrBO.gartenhausFrei, Lage.hausgarten, qm, meter]
  by_cases h1200 : f ≤ 1200
  all_goals simp [*]

/-- Niederösterreich (§ 17 Z 8 NÖ BO): frei bis 10 m², sonst Baubewilligung (im Hausgarten ohne
    Schutzzone, vorderen Bauwich und genutzte Erleichterung; ausgewiesen). -/
theorem grenze_niederoesterreich (f : Nat) :
    Bauordnung.verfahren .niederoesterreich (haus f) Lage.hausgarten =
      some (if f ≤ qm 10 then .frei else .bewilligung) := by
  simp only [haus, Bauordnung.verfahren, NOeBO.verfahren, NOeBO.gartenhuetteFrei, Lage.hausgarten, qm, meter]
  by_cases h1000 : f ≤ 1000
  all_goals simp [*]

/-- Oberösterreich (§ 26 Z 11, § 25 Abs 1 Z 9 Oö. BauO, siehe `OoeBauO.Querschnitt`): frei bis 15 m², Anzeige bis 35 m², darüber
    Baubewilligung (ausgewiesen). -/
theorem grenze_oberoesterreich (f : Nat) :
    Bauordnung.verfahren .oberoesterreich (haus f) Lage.hausgarten =
      some (if f ≤ qm 15 then .frei else if f ≤ qm 35 then .anzeige else .bewilligung) := by
  simp only [haus, Bauordnung.verfahren, OoeBauO.verfahren, OoeBauO.kleinbauFrei, Lage.hausgarten, qm, meter, Widmung.istBauland]
  by_cases h1500 : f ≤ 1500 <;> by_cases h3500 : f ≤ 3500
  all_goals simp [*]

/-- Salzburg (§ 2 Abs 2 Z 1 Sbg. BauPolG): frei bis 12 m², sonst Baubewilligung (ausgewiesen). -/
theorem grenze_salzburg (f : Nat) :
    Bauordnung.verfahren .salzburg (haus f) Lage.hausgarten =
      some (if f ≤ qm 12 then .frei else .bewilligung) := by
  simp only [haus, Bauordnung.verfahren, SbgBauPolG.verfahren, SbgBauPolG.nebenanlageFrei, Lage.hausgarten, qm, meter, Widmung.istBauland]
  by_cases h1200 : f ≤ 1200
  all_goals simp [*]

/-- Steiermark (§ 21 Abs 1 Z 2 Stmk. BauG, siehe `StmkBauG.Querschnitt`): Mitteilung bis 40 m², darüber Baubewilligung (kein Nebengebäude mehr, § 4 Z 47)
    (ausgewiesen; die Mitteilung setzt eingehaltene Abstandsflächen voraus, `Lage.hausgarten` tut das). -/
theorem grenze_steiermark (f : Nat) :
    Bauordnung.verfahren .steiermark (haus f) Lage.hausgarten =
      some (if f ≤ qm 40 then .mitteilung else .bewilligung) := by
  simp only [haus, Bauordnung.verfahren, StmkBauG.verfahren, StmkBauG.meldung, Lage.hausgarten, qm, meter, Widmung.istBauland]
  by_cases h4000 : f ≤ 4000
  all_goals simp [*]

/-- Tirol (§ 28 Abs 3 lit f TBO 2022): frei bis 15 m² (2,80 m Höhe, dreiseitig zugänglich), sonst
    Baubewilligung (ausgewiesen). -/
theorem grenze_tirol (f : Nat) :
    Bauordnung.verfahren .tirol (haus f) Lage.hausgarten =
      some (if f ≤ qm 15 then .frei else .bewilligung) := by
  simp only [haus, Bauordnung.verfahren, TBO.verfahren, TBO.schuppenFrei, Lage.hausgarten, qm, meter]
  by_cases h1500 : f ≤ 1500
  all_goals simp [*]

/-- Vorarlberg (§§ 18 bis 20 Vbg. BauG, siehe `VbgBauG.Querschnitt`): Anzeige bis 25 m² (3,50 m Höhe), sonst Baubewilligung
    (ausgewiesen). -/
theorem grenze_vorarlberg (f : Nat) :
    Bauordnung.verfahren .vorarlberg (haus f) Lage.hausgarten =
      some (if f ≤ qm 25 then .anzeige else .bewilligung) := by
  simp only [haus, Bauordnung.verfahren, VbgBauG.verfahren, Lage.hausgarten, qm, meter, Widmung.istBauland]
  by_cases h2500 : f ≤ 2500
  all_goals simp [*]

/-- Kärnten (§ 7 Abs 1 lit a K-BO): Mitteilung bis 25 m² (3,50 m Höhe), sonst Baubewilligung (ausgewiesen). -/
theorem grenze_kaernten (f : Nat) :
    Bauordnung.verfahren .kaernten (haus f) Lage.hausgarten =
      some (if f ≤ qm 25 then .mitteilung else .bewilligung) := by
  simp only [haus, Bauordnung.verfahren, KBO.verfahren, Lage.hausgarten, qm, meter]
  by_cases h2500 : f ≤ 2500
  all_goals simp [*]

/-- Burgenland (§ 16 Abs 3 Bgld. BauG): Mitteilung bis 20 m², darüber `none` (das Modell weiß es nicht;
    ausgewiesen). -/
theorem grenze_burgenland (f : Nat) :
    Bauordnung.verfahren .burgenland (haus f) Lage.hausgarten =
      if f ≤ qm 20 then some .mitteilung else none := by
  simp only [haus, Bauordnung.verfahren, BgldBauG.verfahren, BgldBauG.widmungOk, Lage.hausgarten, qm, meter, Widmung.istBauland]
  by_cases h2000 : f ≤ 2000
  all_goals simp [*]

/-- Über 40 m² ist die Antwort in jedem Land Baubewilligung (auch vereinfacht) oder `none`, nie frei,
    Mitteilung oder Anzeige (für das Häuschen der Sätze im Hausgarten). -/
theorem ueber_40_qm_immer_bewilligung (land : Bundesland) (f : Nat) (h : qm 40 < f) :
    ∀ v, Bauordnung.verfahren land (haus f) Lage.hausgarten = some v →
      v = .bewilligung ∨ v = .bewilligungVereinfacht := by
  intro v hv
  have n12 : ¬ f ≤ qm 12 := by unfold qm at *; omega
  have n10 : ¬ f ≤ qm 10 := by unfold qm at *; omega
  have n15 : ¬ f ≤ qm 15 := by unfold qm at *; omega
  have n20 : ¬ f ≤ qm 20 := by unfold qm at *; omega
  have n25 : ¬ f ≤ qm 25 := by unfold qm at *; omega
  have n35 : ¬ f ≤ qm 35 := by unfold qm at *; omega
  have n40 : ¬ f ≤ qm 40 := by unfold qm at *; omega
  cases land
  · rw [grenze_burgenland] at hv; simp [n20] at hv
  · rw [grenze_kaernten] at hv; simp [n25] at hv; simp [← hv]
  · rw [grenze_niederoesterreich] at hv; simp [n10] at hv; simp [← hv]
  · rw [grenze_oberoesterreich] at hv; simp [n15, n35] at hv; simp [← hv]
  · rw [grenze_salzburg] at hv; simp [n12] at hv; simp [← hv]
  · rw [grenze_steiermark] at hv; simp [n40] at hv; simp [← hv]
  · rw [grenze_tirol] at hv; simp [n15] at hv; simp [← hv]
  · rw [grenze_vorarlberg] at hv; simp [n25] at hv; simp [← hv]
  · rw [grenze_wien] at hv; simp [n12] at hv; simp [← hv]

/-- Der Streifen über 10 m² bis 12 m²: frei in Wien, Salzburg, Oberösterreich und Tirol,
    bewilligungspflichtig in Niederösterreich (für jede Grundfläche darin). -/
theorem streifen_10_bis_12 (f : Nat) (h1 : qm 10 < f) (h2 : f ≤ qm 12) :
    Bauordnung.verfahren .wien (haus f) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .salzburg (haus f) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .oberoesterreich (haus f) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .tirol (haus f) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .niederoesterreich (haus f) Lage.hausgarten = some .bewilligung := by
  have a : f ≤ qm 12 := h2
  have b : ¬ f ≤ qm 10 := by omega
  have c : f ≤ qm 15 := by simp [qm] at *; omega
  rw [grenze_wien, grenze_salzburg, grenze_oberoesterreich, grenze_tirol, grenze_niederoesterreich]
  simp [a, b, c]

/-- Im Modell ist das Häuschen der Sätze in Niederösterreich genau bis 10 m², in Wien und Salzburg genau bis 12 m² und in
    Oberösterreich und Tirol genau bis 15 m² frei (für jede Grundfläche; die vier übrigen Länder: siehe
    `nie_frei_in_drei_laendern_burgenland_schweigt`). -/
theorem frei_obergrenzen (f : Nat) :
    (Bauordnung.verfahren .niederoesterreich (haus f) Lage.hausgarten = some .frei ↔ f ≤ qm 10) ∧
    (Bauordnung.verfahren .wien (haus f) Lage.hausgarten = some .frei ↔ f ≤ qm 12) ∧
    (Bauordnung.verfahren .salzburg (haus f) Lage.hausgarten = some .frei ↔ f ≤ qm 12) ∧
    (Bauordnung.verfahren .oberoesterreich (haus f) Lage.hausgarten = some .frei ↔ f ≤ qm 15) ∧
    (Bauordnung.verfahren .tirol (haus f) Lage.hausgarten = some .frei ↔ f ≤ qm 15) := by
  rw [grenze_wien, grenze_salzburg, grenze_oberoesterreich, grenze_tirol, grenze_niederoesterreich]
  unfold qm
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> split <;> simp_all <;> (try split) <;> simp_all <;> omega

/-- Steiermark, Vorarlberg und Kärnten liefern für das Häuschen der Sätze bei keiner Grundfläche ‚frei‘. Das Burgenland liefert
    bis 20 m² die Mitteilung und darüber `none`: Das Modell antwortet dort nicht, das ist kein ‚nein‘ des Rechts. -/
theorem nie_frei_in_drei_laendern_burgenland_schweigt (f : Nat) :
    Bauordnung.verfahren .steiermark (haus f) Lage.hausgarten ≠ some .frei ∧
    Bauordnung.verfahren .vorarlberg (haus f) Lage.hausgarten ≠ some .frei ∧
    Bauordnung.verfahren .kaernten (haus f) Lage.hausgarten ≠ some .frei ∧
    (f ≤ qm 20 → Bauordnung.verfahren .burgenland (haus f) Lage.hausgarten = some .mitteilung) ∧
    (qm 20 < f → Bauordnung.verfahren .burgenland (haus f) Lage.hausgarten = none) := by
  rw [grenze_steiermark, grenze_vorarlberg, grenze_kaernten, grenze_burgenland]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · split <;> simp
  · split <;> simp
  · split <;> simp
  · intro h; simp [h]
  · intro h; have : ¬ f ≤ qm 20 := by omega
    simp [this]

/-- Außer im Burgenland hat jedes Land für jede Grundfläche eine Antwort (für das Häuschen der Sätze im Hausgarten);
    im Burgenland ist `none` über 20 m² die einzige Lücke (`nie_frei_in_drei_laendern_burgenland_schweigt`). -/
theorem ausser_burgenland_antwort (land : Bundesland) (f : Nat) (h : land ≠ .burgenland) :
    ∃ v, Bauordnung.verfahren land (haus f) Lage.hausgarten = some v := by
  cases land
  · exact absurd rfl h
  · rw [grenze_kaernten]; exact ⟨_, rfl⟩
  · rw [grenze_niederoesterreich]; exact ⟨_, rfl⟩
  · rw [grenze_oberoesterreich]; exact ⟨_, rfl⟩
  · rw [grenze_salzburg]; exact ⟨_, rfl⟩
  · rw [grenze_steiermark]; exact ⟨_, rfl⟩
  · rw [grenze_tirol]; exact ⟨_, rfl⟩
  · rw [grenze_vorarlberg]; exact ⟨_, rfl⟩
  · rw [grenze_wien]; exact ⟨_, rfl⟩

/-- Die Grenzen hängen für Höhen bis 2,50 m und längste Seiten bis 3 m nicht von diesen Maßen ab: Jedes dreiseitig zugängliche Gartenhaus
    mit derselben Grundfläche, höchstens 2,50 m Höhe und höchstens 3 m längster Seite hat in jedem Land
    dieselbe Antwort wie `haus f` (die Höhengrenzen der Länder liegen bei 2,50 m bis 3,50 m, die der Seitenlänge
    bei 4 m). *Ausgewiesen:* entfaltet die neun Querschnitt-Definitionen; steht darum nicht in der Modultabelle. -/
theorem hoehe_seite_ohne_einfluss (land : Bundesland) (f h s : Nat) (hh : h ≤ 250) (hs : s ≤ 300) :
    Bauordnung.verfahren land (.gartenhaus f h s true) Lage.hausgarten =
      Bauordnung.verfahren land (haus f) Lage.hausgarten := by
  cases land <;>
  simp [haus, Bauordnung.verfahren, WrBO.verfahren, WrBO.gartenhausFrei, NOeBO.verfahren,
    NOeBO.gartenhuetteFrei, OoeBauO.verfahren, OoeBauO.kleinbauFrei, SbgBauPolG.verfahren,
    SbgBauPolG.nebenanlageFrei, StmkBauG.verfahren, StmkBauG.meldung, TBO.verfahren, TBO.schuppenFrei,
    VbgBauG.verfahren, KBO.verfahren, BgldBauG.verfahren, BgldBauG.widmungOk, Lage.hausgarten, qm, meter,
    hh, Nat.le_trans hh (by decide : 250 ≤ 280), Nat.le_trans hh (by decide : 250 ≤ 300),
    Nat.le_trans hh (by decide : 250 ≤ 350), Nat.le_trans hs (by decide : 300 ≤ 400), Nat.le_trans hh (by decide : 250 ≤ 500)]

/-- Anwendung: Ein Häuschen mit 12 m², 2,00 m Höhe und 2,50 m längster Seite hat in Wien dieselbe Antwort wie `haus`. -/
example : Bauordnung.verfahren .wien (.gartenhaus 1200 200 250 true) Lage.hausgarten =
    Bauordnung.verfahren .wien (haus 1200) Lage.hausgarten :=
  hoehe_seite_ohne_einfluss .wien 1200 200 250 (by decide) (by decide)

/-- Die Höhe von 2,50 m ist in Wien eine echte Grenze: Mit 2,51 m ist das Häuschen von 12 m² nicht mehr frei. -/
example : Bauordnung.verfahren .wien (.gartenhaus 1200 251 300 true) Lage.hausgarten ≠ some .frei := by decide

/-- Beispiele (Nicht-Leerheit der Sätze): 11 m² (1 100 dm²) liegt im Streifen; 41 m² über der 40-m²-Grenze;
    genau an den Grenzen und einen Quadratdezimeter darüber. -/
example :
    Bauordnung.verfahren .wien (haus 1100) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .niederoesterreich (haus 1100) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .steiermark (haus 4000) Lage.hausgarten = some .mitteilung ∧
    Bauordnung.verfahren .steiermark (haus 4001) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .oberoesterreich (haus 3500) Lage.hausgarten = some .anzeige ∧
    Bauordnung.verfahren .oberoesterreich (haus 3501) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .burgenland (haus 2001) Lage.hausgarten = none := by
  decide

/-- Beispiele an den Grenzen jedes Landes (Grenze und ein Quadratdezimeter darüber). -/
example :
    Bauordnung.verfahren .wien (haus 1200) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .wien (haus 1201) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .niederoesterreich (haus 1000) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .niederoesterreich (haus 1001) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .oberoesterreich (haus 1500) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .oberoesterreich (haus 1501) Lage.hausgarten = some .anzeige ∧
    Bauordnung.verfahren .salzburg (haus 1200) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .salzburg (haus 1201) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .tirol (haus 1500) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .tirol (haus 1501) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .vorarlberg (haus 2500) Lage.hausgarten = some .anzeige ∧
    Bauordnung.verfahren .vorarlberg (haus 2501) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .kaernten (haus 2500) Lage.hausgarten = some .mitteilung ∧
    Bauordnung.verfahren .kaernten (haus 2501) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .burgenland (haus 2000) Lage.hausgarten = some .mitteilung := by
  decide

/-- Beispiele für beide Ausgänge von `ueber_40_qm_immer_bewilligung`: Baubewilligung in der Steiermark,
    `none` im Burgenland. -/
example :
    Bauordnung.verfahren .steiermark (haus 4100) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .burgenland (haus 4100) Lage.hausgarten = none := by
  decide

/-- Anwendung von `ueber_40_qm_immer_bewilligung` auf 41 m² in Wien: Baubewilligung oder vereinfachtes Verfahren. -/
example : ∀ v, Bauordnung.verfahren .wien (haus 4100) Lage.hausgarten = some v →
    v = .bewilligung ∨ v = .bewilligungVereinfacht :=
  ueber_40_qm_immer_bewilligung .wien 4100 (by decide)

end AustrianLawLean.Bauordnung.GartenhausGrenzen
