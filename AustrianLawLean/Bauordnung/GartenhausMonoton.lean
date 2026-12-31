import AustrianLawLean.Bauordnung

/-!
# Gartenhaus in allen neun Bauordnungen: ein kleineres Häuschen ist nie strenger behandelt

`Bauordnung.lean` rechnet für ein einziges Gartenhaus (10 m², `gartenhaus10`) in allen neun Ländern nach.
Dieses Modul beweist die Aussage für **jedes** Gartenhaus: Wer bei sonst gleichen Umständen Grundfläche,
Höhe und längste Seite verkleinert, wird in keinem Land strenger behandelt, und wo das Modell für das
größere Häuschen etwas weiß, weiß es das auch für das kleinere.

Dieses Modul zitiert keinen neuen Gesetzestext. Die Wortlaute, Fassungen und Dokumentnummern stehen in den
Köpfen der neun Querschnitte (`WrBO.Querschnitt`, `NOeBO.Querschnitt`, `OoeBauO.Querschnitt`,
`SbgBauPolG.Querschnitt`, `StmkBauG.Querschnitt`, `TBO.Querschnitt`, `VbgBauG.Querschnitt`,
`KBO.Querschnitt`, `BgldBauG.Querschnitt`); bewiesen wird eine Eigenschaft ihrer Modelle, nicht des
Gesetzes selbst.

Fassung: wie in den neun Querschnitten (RIS, Landesrecht, geltende Fassung am 4. Dezember 2026; Steiermark und Burgenland am 23. Dezember 2026). Die Dokumentnummern der Bestimmungen zum Gartenhaus
(Wien § 62a `LWI40018196`, Niederösterreich §§ 15 und 17 `LNO40085453` und `LNO40085455`, Oberösterreich §§ 25 und 26 `LOO40025038` und `LOO40025040`,
Salzburg § 2 `LSB40029650`, Steiermark § 21 `LST40035841`, Tirol § 28 `LTI40055071`, Vorarlberg § 19 `LVB40009319`, Kärnten § 7 `LKT40020954`,
Burgenland § 16 `LBG40020734`) waren am 13. Dezember 2026 unverändert.

## Lesart: die Ordnung der Strenge

Das Gesetz ordnet die Verfahren nicht. Das Modul liest sie in dieser Reihenfolge von „frei“ bis
„Baubewilligung“ (`strenge`): frei, Mitteilung, Anzeige, vereinfachte Baubewilligung, Baubewilligung.
Das ist eine **Lesart** nach der Eingriffstiefe (steigender Aufwand für Bauherr und Behörde), keine
Aussage eines Gesetzes (`strenge_ordnung` hält die Reihenfolge als Satz fest). Ob eine Mitteilung wirklich milder ist als eine Anzeige, hängt vom Land ab; die
Sätze gelten für diese Reihenfolge. Kein Gartenhaus-Zweig eines Landes mischt Mitteilung und Anzeige; die Sätze hängen deshalb nicht an deren
Rangfolge. Die Antwort `none` („das Modell weiß es nicht“) zählt in `rang`
als größter Wert; ist sie für das kleinere Häuschen `none`, muss sie es also auch für das größere sein. Wo das größere
Häuschen `none` hat (Burgenland über 20 m²), sagt `kleiner_nie_strenger` daher nichts; belastbar ist dort
`kleiner_bleibt_modelliert`.

## Befunde

* **Kleiner ist nie strenger (`kleiner_nie_strenger`), wo das Modell das größere Häuschen kennt:** Für jedes Land, jede Grundfläche, Höhe und längste
  Seite und jedes kleinere oder gleich große Häuschen mit denselben Umständen (`Lage`, Zugänglichkeit)
  ist die Antwort des Modells für das kleinere Häuschen nicht strenger als für das größere. Voraussetzung
  ist, dass die Abstandsflächen eingehalten werden (die Annahme von `Lage.hausgarten`, siehe unten). Eine zweite
  Voraussetzung gilt nur in der Steiermark im Bauland ohne Schutzzone: Ist das kleinere Häuschen höchstens 40 m²
  groß und fehlt ihm ein Merkmal des § 4 Z 47, etwa weil es über 5,0 m hoch ist (`StmkBauG.hoeheUngeklaert`), muss auch das größere höchstens 40 m² groß sein, denn
  sonst hat das größere eine Antwort (Baubewilligung) und das kleinere keine (`hoehe_voraussetzung`).
  `Bauordnung.gartenhaus_10qm_nie_bewilligung` zeigt dagegen nur, dass ein einziges Häuschen (10 m²) nirgends eine Bewilligung braucht; die Monotonie hier
  sagt nichts darüber, ob ein bestimmtes Häuschen bewilligungsfrei ist (ein 13-m²-Häuschen in Wien ist es nicht).
* **Wo das Modell das größere Häuschen kennt, kennt es das kleinere (`kleiner_bleibt_modelliert`):**
  Hat das größere Häuschen eine Antwort (`some`), hat auch das kleinere eine. Die Lücken (`none`) der
  Länder hängen von Widmung, Schutzzone und Angebautsein ab oder liegen oberhalb einer Größe; das ändert
  sich beim Verkleinern nicht zum Nachteil. Ausnahme ist die hohe kleine Hütte in der Steiermark (zweite
  Voraussetzung).
* **Die Voraussetzung ist in der Steiermark nötig (`abstandsflaechen_voraussetzung`, Gegenbeispiel dort; ob sie in den übrigen Ländern
  entbehrlich wäre, beweist das Modul nicht, sie steht im Satz für alle Länder):** Steiermark: Ein Gartenhaus mit
  41 m² ist dort kein Nebengebäude mehr und baubewilligungspflichtig; ein Häuschen mit 40 m² wäre mitteilungspflichtig,
  aber nur, wenn die Abstandsflächen eingehalten werden. Sonst weiß das Modell für das kleinere
  Häuschen keine Antwort (`none`), für das größere weiter die Bewilligung: Das ist keine
  Aussage des Gesetzes, sondern eine Lücke des Modells (`StmkBauG.meldung`). Auf die heutige Meldung übertragen
  (VwGH 2003/06/0064, Anwendung) wäre die bloß gemeldete Hütte vorschriftswidrig
  (`StmkBauG.meldungVerletztAbstandFestgestellt`); ob die Behörde einen geringeren Abstand zulassen kann und wie das
  abläuft, rechnet das Modell nicht. Ohne die Voraussetzung ist die Aussage also falsch. Das vereinfachte Verfahren
  setzt außerdem die Zustimmung der angrenzenden Grundstückseigentümer voraus (§ 33 Abs 2 Z 1 und Abs 5 Stmk. BauG).
* **Die Ordnung ist echt (`strenger_beispiel`):** An drei Grenzen (Wien, Salzburg, Kärnten) wird das
  Häuschen mit einem Quadratdezimeter (Salzburg: einem Zentimeter längste Seite) mehr strenger; im Burgenland
  wird es über 20 m² nicht strenger, sondern `none`. Die Sätze selbst vergleichen nur den Rang (`strenger_beispiel`: `rang kleiner < rang größer`); die
  Verfahrensarten stehen in den Querschnitten der Länder: Wien 12 m² frei, 12 m² und 1 dm² bewilligungspflichtig;
  Salzburg 10 m² und 4 m längste Seite frei, 4,01 m bewilligungspflichtig;
  Kärnten 25 m² und 3,50 m mitteilungspflichtig, 25 m² und 1 dm² bewilligungspflichtig.

## Nicht modelliert

* Alles, was die Querschnitte nicht modellieren (Wohnnutzung, mehrere Vorhaben je Wohnung,
  Schutzzone: `Lage.schutzzone = true` ergibt in einigen Ländern `none`, hier ist die Lage dieselbe).
* Eine Änderung der Lage mit der Größe (etwa wenn ein größeres Häuschen den Nachbarabstand
  verändert): `Lage` ist in beiden Seiten des Satzes dieselbe.
* Andere Vorhaben: Schwimmbecken und Carport untersucht `Bauordnung.SchwimmbeckenCarportMonoton`; Einfriedung und
  Photovoltaik (bei gleicher Bauart und Anbringung) untersucht `Bauordnung.EinfriedungPhotovoltaikMonoton`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gartenhaus in allen neun Bauordnungen (Querschnitte, kein neuer Gesetzestext) | `kleiner_nie_strenger`, `kleiner_bleibt_modelliert`, `abstandsflaechen_voraussetzung`

namespace AustrianLawLean.Bauordnung.GartenhausMonoton

open Grundlagen Grundlagen.Bauen

/-- Lesart: Reihenfolge der Verfahren von „frei“ (0) bis „Baubewilligung“ (4) nach der Eingriffstiefe.
    Das Gesetz selbst ordnet die Verfahren nicht (siehe Dateikopf). -/
def strenge : Verfahren → Nat
  | .frei => 0
  | .mitteilung => 1
  | .anzeige => 2
  | .bewilligungVereinfacht => 3
  | .bewilligung => 4

/-- Die Lesart als Satz festgehalten: Die fünf Verfahren sind streng aufsteigend geordnet, und `none` (Rang 5) liegt über allen.
    Die Sätze unten brauchen davon nur schwächere Vergleiche (jede grobere Ordnung, die in den neun Querschnitten die Reihenfolge der
    tatsächlich vorkommenden Verfahren beibehält, würde sie auch beweisen); dieser Satz sichert, dass die Zahlen oben wirklich die im
    Kopf genannte Reihenfolge sind. -/
theorem strenge_ordnung :
    strenge .frei < strenge .mitteilung ∧ strenge .mitteilung < strenge .anzeige ∧
    strenge .anzeige < strenge .bewilligungVereinfacht ∧ strenge .bewilligungVereinfacht < strenge .bewilligung ∧
    strenge .bewilligung < 5 := by
  decide

/-- Rang einer Antwort des Modells: `none` („das Modell weiß es nicht“) zählt als Wert 5, über jeder
    Strenge. Dient nur dazu, in einer Ungleichung zu sagen, dass die Antwort weder strenger noch unbekannter ist; `none`
    ist damit nicht als „bewilligungspflichtig“ gedeutet. -/
def rang (o : Option Verfahren) : Nat := o.elim 5 strenge

theorem rang_none : rang none = 5 := rfl

theorem rang_some (r : Verfahren) : rang (some r) = strenge r := rfl

theorem strenge_ite (c : Prop) [Decidable c] (a b : Verfahren) :
    strenge (if c then a else b) = if c then strenge a else strenge b := by
  by_cases h : c <;> simp [h]

theorem rang_ite (c : Prop) [Decidable c] (a b : Option Verfahren) :
    rang (if c then a else b) = if c then rang a else rang b := by
  by_cases h : c <;> simp [h]

/-- **Befund (alle neun Bauordnungen, Allaussage):** Ein Gartenhaus mit kleinerer oder gleicher Grundfläche
    (`f' ≤ f`), Höhe (`h' ≤ h`) und längster Seite (`s' ≤ s`) wird bei derselben `Lage` (Abstandsflächen
    eingehalten) und gleicher Zugänglichkeit `d` in keinem Land strenger behandelt als das größere; das
    Modell hat für das kleinere Häuschen mindestens dann eine Antwort, wenn es eine für das größere hat.
    Die Strenge ist die Lesart `strenge`; `rang` zählt `none` als größten Wert. `hst` ist nur in der Steiermark im
    Bauland ohne Schutzzone bei einem kleinen Häuschen nötig, dem ein Merkmal des § 4 Z 47 fehlt, etwa ein
    über 5,0 m hohes (`hoehe_voraussetzung`). -/
theorem kleiner_nie_strenger (land : Bundesland) (f h s f' h' s' : Nat) (d : Bool) (l : Lage)
    (hf : f' ≤ f) (hh : h' ≤ h) (hs : s' ≤ s) (habst : l.abstandsflaechenEingehalten = true)
    (hst : land = .steiermark → l.widmung.istBauland = true → l.schutzzone = false →
      StmkBauG.nebengebaeudeMasse h' l = false → f' ≤ qm 40 → f ≤ qm 40) :
    rang (verfahren land (.gartenhaus f' h' s' d) l) ≤ rang (verfahren land (.gartenhaus f h s d) l) := by
  cases land <;>
  simp only [verfahren, BgldBauG.verfahren, KBO.verfahren, NOeBO.verfahren, OoeBauO.verfahren,
    SbgBauPolG.verfahren, StmkBauG.verfahren, TBO.verfahren, VbgBauG.verfahren, WrBO.verfahren,
    rang_ite, rang_none, rang_some, strenge_ite] <;>
  (iterate 5 (all_goals (try simp only [rang_ite, rang_none, rang_some]); all_goals (try split))) <;>
  (try simp only [BgldBauG.widmungOk, NOeBO.gartenhuetteFrei, OoeBauO.kleinbauFrei,
    SbgBauPolG.nebenanlageFrei, WrBO.gartenhausFrei, TBO.schuppenFrei, StmkBauG.meldung,
    StmkBauG.nebengebaeudeMasse] at *) <;>
  (iterate 3 (all_goals (try simp only [rang_ite, rang_none, rang_some]); all_goals (try split))) <;>
  (try simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, Bool.not_eq_true', bne_iff_ne,
    beq_iff_eq, ne_eq, Bool.not_eq_true] at *) <;>
  (try simp only [qm, meter, strenge] at *) <;>
  grind

/-- Folgerung: Wo das Modell für das größere Gartenhaus eine Antwort hat, hat es auch eine für das kleinere
    (gleiche Voraussetzungen wie `kleiner_nie_strenger`). -/
theorem kleiner_bleibt_modelliert (land : Bundesland) (f h s f' h' s' : Nat) (d : Bool) (l : Lage)
    (hf : f' ≤ f) (hh : h' ≤ h) (hs : s' ≤ s) (habst : l.abstandsflaechenEingehalten = true)
    (hst : land = .steiermark → l.widmung.istBauland = true → l.schutzzone = false →
      StmkBauG.nebengebaeudeMasse h' l = false → f' ≤ qm 40 → f ≤ qm 40)
    (r : Verfahren) (hr : verfahren land (.gartenhaus f h s d) l = some r) :
    ∃ r', verfahren land (.gartenhaus f' h' s' d) l = some r' ∧ strenge r' ≤ strenge r := by
  have h1 := kleiner_nie_strenger land f h s f' h' s' d l hf hh hs habst hst
  rw [hr, rang_some] at h1
  cases h2 : verfahren land (.gartenhaus f' h' s' d) l with
  | none =>
    rw [h2, rang_none] at h1
    cases r <;> simp only [strenge] at h1 <;> omega
  | some r' => rw [h2, rang_some] at h1; exact ⟨r', rfl, h1⟩

/-- Beispiel zu `kleiner_nie_strenger`: Gegenüber `gartenhaus10` (10 m², 2,50 m hoch, 3 m längste Seite) ist
    ein Häuschen mit 6 m², 2,20 m und 2,50 m längster Seite in allen neun Ländern nicht strenger
    behandelt. Dass jedes eine Antwort hat, zeigt das nächste Beispiel. -/
example (land : Bundesland) :
    rang (verfahren land (.gartenhaus (qm 6) 220 250 true) Lage.hausgarten) ≤
      rang (verfahren land gartenhaus10 Lage.hausgarten) :=
  kleiner_nie_strenger land (qm 10) 250 300 (qm 6) 220 250 true Lage.hausgarten
    (by simp [qm]) (by omega) (by omega) rfl (by intros; simp [qm])

/-- Beispiel zu `kleiner_bleibt_modelliert`: Das 10-m²-Gartenhaus hat in jedem Land eine Antwort
    (`Bauordnung.gartenhaus_alle_laender_erfasst`), also auch jedes kleinere Häuschen im Hausgarten. -/
example (land : Bundesland) (f h s : Nat) (hf : f ≤ qm 10) (hh : h ≤ 250) (hs : s ≤ 300) :
    (verfahren land (.gartenhaus f h s true) Lage.hausgarten).isSome = true := by
  cases h10 : verfahren land gartenhaus10 Lage.hausgarten with
  | none =>
    have := gartenhaus_alle_laender_erfasst land
    simp [h10] at this
  | some r =>
    obtain ⟨r', hr, -⟩ := kleiner_bleibt_modelliert land (qm 10) 250 300 f h s true Lage.hausgarten
      hf hh hs rfl (by intros; simp [qm]) r h10
    simp [hr]

/-- Die Voraussetzung `habst` ist nötig: Steiermark, Gartenhaus im Hausgarten ohne eingehaltene
    Abstandsflächen. Das größere Häuschen (41 m²) braucht die Baubewilligung, für das kleinere
    (40 m²) kennt das Modell keine Antwort (`StmkBauG.meldung`: nur bei eingehaltenen Abstandsflächen).
    Das ist eine Lücke des Modells (`none`), keine Aussage des Gesetzes. -/
theorem abstandsflaechen_voraussetzung :
    verfahren .steiermark (.gartenhaus (qm 41) 250 300 true)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligung ∧
    verfahren .steiermark (.gartenhaus (qm 40) 250 300 true)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none := by
  decide

/-- Die zweite Voraussetzung ist nötig: Steiermark, Gartenhaus im Hausgarten mit 5,01 m First. 41 m² braucht die
    Baubewilligung, für 40 m² hat das Modell keine Antwort (`StmkBauG.hoeheUngeklaert`). -/
theorem hoehe_voraussetzung :
    verfahren .steiermark (.gartenhaus (qm 41) 501 300 true) Lage.hausgarten = some .bewilligung ∧
    verfahren .steiermark (.gartenhaus (qm 40) 501 300 true) Lage.hausgarten = none := by
  decide

/-- Die Ordnung ist echt: An drei Grenzen wird das Häuschen mit einem Quadratdezimeter oder Zentimeter
    mehr strenger (Wien 12 m² frei, 12 m² und 1 dm² bewilligungspflichtig; Salzburg 4 m
    längste Seite frei, 4,01 m bewilligungspflichtig; Kärnten 25 m² mitteilungspflichtig, 25 m² und 1 dm²
    bewilligungspflichtig). -/
theorem strenger_beispiel :
    rang (verfahren .wien (.gartenhaus (qm 12) 250 300 true) Lage.hausgarten) <
      rang (verfahren .wien (.gartenhaus (qm 12 + 1) 250 300 true) Lage.hausgarten) ∧
    rang (verfahren .salzburg (.gartenhaus (qm 10) 250 400 true) Lage.hausgarten) <
      rang (verfahren .salzburg (.gartenhaus (qm 10) 250 401 true) Lage.hausgarten) ∧
    rang (verfahren .kaernten (.gartenhaus (qm 25) 350 300 true) Lage.hausgarten) <
      rang (verfahren .kaernten (.gartenhaus (qm 25 + 1) 350 300 true) Lage.hausgarten) := by
  decide

end AustrianLawLean.Bauordnung.GartenhausMonoton
