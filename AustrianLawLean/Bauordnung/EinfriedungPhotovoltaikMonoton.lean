import AustrianLawLean.Bauordnung.GartenhausMonoton

/-!
# Einfriedung und Photovoltaik in allen neun Bauordnungen: ein kleineres Vorhaben ist nie strenger behandelt

`Bauordnung.GartenhausMonoton` beweist für jedes Gartenhaus, dass ein kleineres Häuschen in keinem der neun Länder
strenger behandelt wird als ein größeres; Einfriedung und Photovoltaik blieben dort und in
`Bauordnung.SchwimmbeckenCarportMonoton` offen, weil es über die Bauart hinweg keine allgemeine Größenordnung gibt. Dieses Modul holt das für beide nach, jeweils für die Maße, die die
Querschnitte tatsächlich verwenden: Für **jede** Einfriedung (Höhe, Sockelhöhe, gleiche Bauart `mauerartig`) und
**jede** Photovoltaikanlage (Leistung, Gesamthöhe, gleiche Anbringung `aufBauwerk` und `dachparallel`) gilt in allen
neun Ländern, dass eine in allen Maßen kleinere oder gleich große Ausführung bei sonst gleicher `Lage` (Abstandsflächen
eingehalten) nicht strenger behandelt wird.

**Stichtag:** Die Sätze über `verfahren` betreffen für Photovoltaik die Rechtslage bis 31. Dezember 2026. Ab 2027
entscheidet das EABG (`EABG.Verfahren.verfahren`), und `Bauordnung.verfahrenAm` gibt für jede Anlage keine Antwort der
Länder; die Ordnung nach Größe gilt dort deshalb ohne Aussage (`photovoltaik_kleiner_nie_strenger_am`).

Dieses Modul zitiert keinen neuen Gesetzestext. Wortlaute, Fassungen und Dokumentnummern stehen in den Köpfen der
neun Querschnitte (`WrBO.Querschnitt`, `NOeBO.Querschnitt`, `OoeBauO.Querschnitt`, `SbgBauPolG.Querschnitt`,
`StmkBauG.Querschnitt`, `TBO.Querschnitt`, `VbgBauG.Querschnitt`, `KBO.Querschnitt`, `BgldBauG.Querschnitt`);
bewiesen wird eine Eigenschaft ihrer Modelle, nicht des Gesetzes selbst. Die Ordnung der Strenge (`strenge`, `rang`) ist die
**Lesart** aus `GartenhausMonoton` (frei, Mitteilung, Anzeige, vereinfachte Bewilligung, Bewilligung; `none` zählt als
größter Wert) und keine Aussage eines Gesetzes.

## Befunde

* **Einfriedung (`einfriedung_niedriger_nie_strenger`):** In jedem Land, für jede Höhe und Sockelhöhe, jede Bauart und
  jede `Lage` mit eingehaltenen Abstandsflächen ist eine Einfriedung, die höchstens so hoch ist und einen höchstens so hohen Sockel
  hat, nicht strenger behandelt (`rang`). Bauart und `Lage` (etwa „gegen öffentliche Verkehrsflächen“) sind auf beiden Seiten
  dieselben; der Satz sagt nichts über den Wechsel von Zaun zu Mauer. Wo das Modell für die höhere Einfriedung keine
  Antwort hat (`none`, zählt als strengster Wert), sagt der Satz nichts: in Tirol und im Burgenland über 2 m, in Kärnten
  für jede Mauer und jeden Sockel über 0,50 m (`ohne_antwort_zaun_pv`).
* **Photovoltaik (`photovoltaik_kleiner_nie_strenger`):** Ebenso für Leistung und Gesamthöhe bei gleicher Anbringung. In Tirol
  und im Burgenland kennt das Modell keine Photovoltaikanlage, in Kärnten ist sie außerhalb der Schutzzone (bis 31. Dezember 2026) immer mitteilungspflichtig
  (`pv_ohne_groessenabhaengigkeit`; in der Schutzzone `none`, `pv_schutzzone_none`); echt von der Größe abhängig ist die Antwort nur dort, wo die Querschnitte
  Schwellen für Leistung oder Höhe kennen (Beispiele unten: Wien 15 kW, Steiermark 3,50 m). Salzburg außerhalb der Schutzzone
  und Vorarlberg haben für eine Anlage, die nicht auf einem Bauwerk angebracht ist, keine Antwort; dort sagt der Satz nichts
  (`ohne_antwort_zaun_pv`).
* **Die Voraussetzung eingehaltener Abstandsflächen ist in der Steiermark nötig
  (`abstandsflaechen_voraussetzung_zaun_pv`):** Eine Einfriedung mit 1,51 m braucht dort das vereinfachte Verfahren;
  eine mit 1,50 m wäre mitteilungspflichtig, aber nur bei eingehaltenen Abstandsflächen (`StmkBauG.meldung`), sonst kennt das
  Modell keine Antwort. Ebenso bei einer Photovoltaikanlage auf dem Bauwerk mit 3,50 m gegenüber 3,51 m. Das ist eine Lücke des Modells, keine Aussage
  des Gesetzes. Ob die Voraussetzung in den übrigen Ländern entbehrlich wäre, beweist das Modul nicht (die Sätze setzen sie für alle Länder
  voraus).
* **Die Ordnung ist echt (`strenger_beispiel_zaun_pv`):** Wien (Einfriedung 2,50 m frei, 2,51 m baubewilligungspflichtig;
  Photovoltaik 15 kW frei, 15 kW und 1 W baubewilligungspflichtig), Oberösterreich (gemauerte Einfriedung 1,50 m frei, 1,51 m
  anzeigepflichtig), Kärnten (Einfriedung 2 m mitteilungspflichtig, 2,01 m baubewilligungspflichtig), Steiermark (Photovoltaik
  auf dem Bauwerk 3,50 m mitteilungspflichtig, 3,51 m vereinfachtes Verfahren).

## Nicht modelliert

* Alles, was die Querschnitte nicht modellieren (Schutzzone, Ortsbild, Grünland und die übrigen Umstände der `Lage`; die `Lage`
  ist auf beiden Seiten dieselbe).
* Eine Änderung der Lage mit der Größe (etwa eine höhere Einfriedung, die in den Sichtbereich einer Verkehrsfläche ragt).
* Der Wechsel der Bauart (Zaun zu Mauer, Anbringung auf dem Dach oder frei im Gelände): dort gibt es keine Ordnung
  nach Größe; nicht untersucht.
* Schwimmbecken und Carport: `Bauordnung.SchwimmbeckenCarportMonoton`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Einfriedung und Photovoltaik in allen neun Bauordnungen (Querschnitte, kein neuer Gesetzestext) | `einfriedung_niedriger_nie_strenger`, `photovoltaik_kleiner_nie_strenger`, `abstandsflaechen_voraussetzung_zaun_pv`

namespace AustrianLawLean.Bauordnung.EinfriedungPhotovoltaikMonoton

open Grundlagen Grundlagen.Bauen
open GartenhausMonoton (strenge rang rang_none rang_some strenge_ite rang_ite)

/-- **Befund (alle neun Bauordnungen, Allaussage):** Eine Einfriedung mit kleinerer oder gleicher Höhe und Sockelhöhe
    wird bei gleicher Bauart `m` und derselben `Lage` (Abstandsflächen eingehalten) in keinem Land strenger behandelt als
    die höhere (`rang`, Lesart `GartenhausMonoton.strenge`). -/
theorem einfriedung_niedriger_nie_strenger (land : Bundesland) (h s h' s' : Nat) (m : Bool) (l : Lage)
    (hh : h' ≤ h) (hs : s' ≤ s)
    (habst : l.abstandsflaechenEingehalten = true) :
    rang (verfahren land (.einfriedung h' s' m) l) ≤
      rang (verfahren land (.einfriedung h s m) l) := by
  cases land <;>
  simp only [verfahren, BgldBauG.verfahren, KBO.verfahren, NOeBO.verfahren, OoeBauO.verfahren,
    SbgBauPolG.verfahren, StmkBauG.verfahren, TBO.verfahren, VbgBauG.verfahren, WrBO.verfahren,
    rang_ite, rang_none, rang_some, strenge_ite] <;>
  (iterate 4 (all_goals (try simp only [rang_ite, rang_none, rang_some]); all_goals (try split))) <;>
  (try simp only [WrBO.einfriedungFrei, SbgBauPolG.einfriedungOeffentlichFrei, StmkBauG.meldung, habst,
    ↓reduceIte] at *) <;>
  (try simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, Bool.not_eq_true',
    Bool.not_eq_true] at *) <;>
  (try simp only [strenge, meter, rang_some] at *) <;>
  grind

/-- **Befund (alle neun Bauordnungen, Allaussage):** Eine Photovoltaikanlage mit kleinerer oder gleicher Leistung und
    Gesamthöhe wird bei gleicher Anbringung (`aufB`, `dach`) und derselben `Lage` (Abstandsflächen eingehalten) in keinem
    Land strenger behandelt als die größere. -/
theorem photovoltaik_kleiner_nie_strenger (land : Bundesland) (a b : Nat) (aufB dach : Bool) (a' b' : Nat)
    (l : Lage) (ha : a' ≤ a) (hb : b' ≤ b) (habst : l.abstandsflaechenEingehalten = true) :
    rang (verfahren land (.photovoltaik ⟨a', aufB, b', dach⟩) l) ≤
      rang (verfahren land (.photovoltaik ⟨a, aufB, b, dach⟩) l) := by
  cases land <;>
  simp only [verfahren, BgldBauG.verfahren, KBO.verfahren, NOeBO.verfahren, OoeBauO.verfahren,
    SbgBauPolG.verfahren, StmkBauG.verfahren, TBO.verfahren, VbgBauG.verfahren, WrBO.verfahren,
    rang_ite, rang_none, rang_some, strenge_ite] <;>
  (iterate 4 (all_goals (try simp only [rang_ite, rang_none, rang_some]); all_goals (try split))) <;>
  (try simp only [WrBO.pvBewilligungspflichtig, NOeBO.pvGruenlandGross, NOeBO.pvOrtsbild, StmkBauG.meldung,
    SbgBauPolG.solarFrei, habst, ↓reduceIte] at *) <;>
  (try simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, Bool.not_eq_true',
    Bool.not_eq_true] at *) <;>
  (try simp only [rang_some, strenge, kilowatt] at *) <;>
  grind

/-- Wo die Querschnitte keine Größenschwelle für Photovoltaik kennen, hängt die Antwort nicht von Leistung und Höhe ab:
    Tirol und Burgenland liefern für jede Anlage `none`, Kärnten außerhalb der Schutzzone die Mitteilung (so die
    Querschnitte `TBO`, `BgldBauG`, `KBO`; für die Schutzzone `pv_schutzzone_none`). -/
theorem pv_ohne_groessenabhaengigkeit (p : Photovoltaik) (l : Lage) (hs : l.schutzzone = false) :
    verfahren .tirol (.photovoltaik p) l = none ∧ verfahren .burgenland (.photovoltaik p) l = none ∧
    verfahren .kaernten (.photovoltaik p) l = some .mitteilung := by
  simp [verfahren, TBO.verfahren, BgldBauG.verfahren, KBO.verfahren, hs]

/-- In der Schutzzone ist die Antwort für Photovoltaik in Tirol, im Burgenland und in Kärnten `none` (Lage und Anlage beliebig). -/
theorem pv_schutzzone_none (p : Photovoltaik) (l : Lage) (hs : l.schutzzone = true) :
    verfahren .tirol (.photovoltaik p) l = none ∧ verfahren .burgenland (.photovoltaik p) l = none ∧
    verfahren .kaernten (.photovoltaik p) l = none := by
  simp [verfahren, TBO.verfahren, BgldBauG.verfahren, KBO.verfahren, hs]

/-- Wo der Satz nichts sagt, weil das Modell für das Vorhaben keine Antwort hat (`none`, für jede `Lage` mit den genannten Ausnahmen): Einfriedungen über 2 m in Tirol und im Burgenland, in Kärnten jede Mauer und jeder Sockel über 0,50 m
    (Querschnitte `TBO`, `BgldBauG`, `KBO`); Photovoltaik, die nicht auf einem Bauwerk angebracht ist, in Salzburg (außerhalb der
    Schutzzone) und in Vorarlberg (bei eingehaltenen Abstandsflächen; Querschnitte `SbgBauPolG`, `VbgBauG`). -/
theorem ohne_antwort_zaun_pv (h s : Nat) (m : Bool) (l : Lage) (p : Photovoltaik) :
    (200 < h → verfahren .tirol (.einfriedung h s m) l = none ∧ verfahren .burgenland (.einfriedung h s m) l = none) ∧
    ((m = true ∨ 50 < s) → verfahren .kaernten (.einfriedung h s m) l = none) ∧
    (p.aufBauwerk = false → l.schutzzone = false → verfahren .salzburg (.photovoltaik p) l = none) ∧
    (p.aufBauwerk = false → l.abstandsflaechenEingehalten = true → verfahren .vorarlberg (.photovoltaik p) l = none) := by
  refine ⟨fun hh => ⟨?_, ?_⟩, fun hm => ?_, fun ha hs => ?_, fun ha hab => ?_⟩
  · have : ¬ h ≤ 150 := by omega
    have : ¬ h ≤ 200 := by omega
    simp [verfahren, TBO.verfahren, *]
  · have : ¬ h ≤ meter 2 := by simp [meter]; omega
    simp [verfahren, BgldBauG.verfahren, this]
  · rcases hm with hm | hm <;> simp [verfahren, KBO.verfahren, hm]
  · simp [verfahren, SbgBauPolG.verfahren, ha, hs]
  · simp [verfahren, VbgBauG.verfahren, ha, hab]

/-- Beispiel zu `ohne_antwort_zaun_pv` (Hausgarten): Ein 2,01 m hoher Zaun hat in Tirol und im Burgenland keine Antwort, ein
    2 m hoher dort schon (Anzeige, Mitteilung); eine 1 m hohe Mauer in Kärnten keine; eine frei im Garten stehende 5-kW-Anlage in
    Salzburg und Vorarlberg keine. Für diese Paare sagt `einfriedung_niedriger_nie_strenger` nur „kleiner ist nicht strenger als `none`“. -/
example :
    verfahren .tirol (.einfriedung 201 30 false) Lage.hausgarten = none ∧
    verfahren .tirol (.einfriedung 200 30 false) Lage.hausgarten = some .anzeige ∧
    verfahren .burgenland (.einfriedung 201 30 false) Lage.hausgarten = none ∧
    verfahren .burgenland (.einfriedung 200 30 false) Lage.hausgarten = some .mitteilung ∧
    verfahren .kaernten (.einfriedung 100 30 true) Lage.hausgarten = none ∧
    verfahren .salzburg (.photovoltaik ⟨kilowatt 5, false, 100, false⟩) Lage.hausgarten = none ∧
    verfahren .vorarlberg (.photovoltaik ⟨kilowatt 5, false, 100, false⟩) Lage.hausgarten = none := by
  decide

/-- Beispiel zu `einfriedung_niedriger_nie_strenger`: Gegenüber dem 1,20-m-Zaun von `Bauordnung.zaun120` (Sockel 30 cm,
    Leichtbauweise) ist ein 1-m-Zaun mit 20 cm Sockel in allen neun Ländern nicht strenger behandelt. -/
example (land : Bundesland) :
    rang (verfahren land (.einfriedung 100 20 false) Lage.hausgarten) ≤
      rang (verfahren land zaun120 Lage.hausgarten) :=
  einfriedung_niedriger_nie_strenger land 120 30 100 20 false Lage.hausgarten (by omega) (by omega) rfl

/-- Mit Stichtag: An jedem Tag wird die kleinere Anlage in keinem Land strenger behandelt (ab 2027 gibt kein Land
    mehr eine Antwort). -/
theorem photovoltaik_kleiner_nie_strenger_am (d : Datum) (land : Bundesland) (a b : Nat) (aufB dach : Bool)
    (a' b' : Nat) (l : Lage) (ha : a' ≤ a) (hb : b' ≤ b) (habst : l.abstandsflaechenEingehalten = true) :
    rang (verfahrenAm d land (.photovoltaik ⟨a', aufB, b', dach⟩) l) ≤
      rang (verfahrenAm d land (.photovoltaik ⟨a, aufB, b, dach⟩) l) := by
  by_cases h : d.lt EABG.Verfahren.inkrafttreten = true
  · have key : ∀ q, verfahrenAm d land (.photovoltaik q) l = verfahren land (.photovoltaik q) l ∨
        land = .kaernten := by
      intro q; cases land <;> simp [verfahrenAm, h]
    by_cases hk : land = .kaernten
    · subst hk
      have hf : d.lt KBO.fassung2027 = true := h
      simp only [verfahrenAm, KBO.verfahrenAm, hf, ite_true]
      split
      · exact Nat.le_refl _
      · exact photovoltaik_kleiner_nie_strenger .kaernten a b aufB dach a' b' l ha hb habst
    · rw [(key _).resolve_right hk, (key _).resolve_right hk]
      exact photovoltaik_kleiner_nie_strenger land a b aufB dach a' b' l ha hb habst
  · have h' : d.lt EABG.Verfahren.inkrafttreten = false := by simpa using h
    rw [pv_ab_2027_keine_landesantwort d h', pv_ab_2027_keine_landesantwort d h']
    exact Nat.le_refl _

/-- Beispiel zu `photovoltaik_kleiner_nie_strenger`: Gegenüber der dachparallelen 8-kW-Anlage von `Bauordnung.pv8`
    (Höhe 1 m) ist eine mit 5 kW und 80 cm in allen neun Ländern nicht strenger behandelt. -/
example (land : Bundesland) :
    rang (verfahren land (.photovoltaik ⟨kilowatt 5, true, 80, true⟩) Lage.hausgarten) ≤
      rang (verfahren land pv8 Lage.hausgarten) :=
  photovoltaik_kleiner_nie_strenger land (kilowatt 8) 100 true true (kilowatt 5) 80 Lage.hausgarten
    (by simp [kilowatt]) (by omega) rfl

/-- Die Voraussetzung eingehaltener Abstandsflächen ist nötig (Steiermark, Hausgarten ohne eingehaltene
    Abstandsflächen): Die größere Einfriedung (1,51 m) hat das vereinfachte Verfahren, die kleinere (1,50 m) bei eingehaltenen
    Abstandsflächen die Mitteilung, ohne sie keine Antwort (`StmkBauG.meldung`); ebenso bei der Photovoltaikanlage auf dem Bauwerk (3,51 m gegenüber 3,50 m). Das ist eine
    Lücke des Modells (`none`), keine Aussage des Gesetzes. -/
theorem abstandsflaechen_voraussetzung_zaun_pv :
    verfahren .steiermark (.einfriedung 150 30 false) Lage.hausgarten = some .mitteilung ∧
    verfahren .steiermark (.einfriedung 151 30 false)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligungVereinfacht ∧
    verfahren .steiermark (.einfriedung 150 30 false)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none ∧
    verfahren .steiermark (.photovoltaik ⟨kilowatt 15, true, 351, true⟩)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligungVereinfacht ∧
    verfahren .steiermark (.photovoltaik ⟨kilowatt 15, true, 350, true⟩)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none := by
  decide

/-- Die Ordnung ist echt: In jedem dieser Fälle ist das kleinere Vorhaben strikt milder behandelt (Hausgarten). -/
theorem strenger_beispiel_zaun_pv :
    -- Wien: Einfriedung 2,50 m frei, 2,51 m Baubewilligung
    verfahren .wien (.einfriedung 250 30 false) Lage.hausgarten = some .frei ∧
    verfahren .wien (.einfriedung 251 30 false) Lage.hausgarten = some .bewilligung ∧
    -- Wien: Photovoltaik 15 kW frei, 15 kW und 1 W Baubewilligung
    verfahren .wien (.photovoltaik ⟨kilowatt 15, true, 100, true⟩) Lage.hausgarten = some .frei ∧
    verfahren .wien (.photovoltaik ⟨kilowatt 15 + 1, true, 100, true⟩) Lage.hausgarten = some .bewilligung ∧
    -- Oberösterreich: gemauerte Einfriedung 1,50 m frei, 1,51 m Anzeige
    verfahren .oberoesterreich (.einfriedung 150 30 true) Lage.hausgarten = some .frei ∧
    verfahren .oberoesterreich (.einfriedung 151 30 true) Lage.hausgarten = some .anzeige ∧
    -- Kärnten: Einfriedung 2 m Mitteilung, 2,01 m Baubewilligung
    verfahren .kaernten (.einfriedung 200 30 false) Lage.hausgarten = some .mitteilung ∧
    verfahren .kaernten (.einfriedung 201 30 false) Lage.hausgarten = some .bewilligung ∧
    -- Steiermark: Photovoltaik auf dem Bauwerk 3,50 m Mitteilung, 3,51 m vereinfachtes Verfahren
    verfahren .steiermark (.photovoltaik ⟨kilowatt 15, true, 350, true⟩) Lage.hausgarten = some .mitteilung ∧
    verfahren .steiermark (.photovoltaik ⟨kilowatt 15, true, 351, true⟩) Lage.hausgarten
      = some .bewilligungVereinfacht := by
  decide

end AustrianLawLean.Bauordnung.EinfriedungPhotovoltaikMonoton
