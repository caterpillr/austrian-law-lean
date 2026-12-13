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

## Lesart: die Ordnung der Strenge

Das Gesetz ordnet die Verfahren nicht. Das Modul liest sie in dieser Reihenfolge von „frei“ bis
„Baubewilligung“ (`strenge`): frei, Mitteilung, Anzeige, vereinfachte Baubewilligung, Baubewilligung.
Das ist eine **Lesart** nach der Eingriffstiefe (steigender Aufwand für Bauherr und Behörde), keine
Aussage eines Gesetzes. Ob eine Mitteilung wirklich milder ist als eine Anzeige, hängt vom Land ab; die
Sätze gelten für diese Reihenfolge. Kein Gartenhaus-Zweig eines Landes mischt Mitteilung und Anzeige; die Sätze hängen deshalb nicht an deren
Rangfolge. Die Antwort `none` („das Modell weiß es nicht“) zählt in `rang`
als größter Wert; ist sie für das kleinere Häuschen `none`, muss sie es also auch für das größere sein. Wo das größere
Häuschen `none` hat (Burgenland über 20 m²), sagt `kleiner_nie_strenger` daher nichts; belastbar ist dort
`kleiner_bleibt_modelliert`.

## Befunde

* **Kleiner ist nie strenger (`kleiner_nie_strenger`), wo das Modell das größere Häuschen kennt:** Für jedes Land, jede Grundfläche, Höhe und längste
  Seite und jedes kleinere oder gleich große Häuschen mit denselben Umständen (`Lage`, Zugänglichkeit)
  ist die Antwort des Modells für das kleinere Häuschen nicht strenger als für das größere. Voraussetzung
  ist, dass die Abstandsflächen eingehalten werden (die Annahme von `Lage.hausgarten`, siehe unten).
  `Bauordnung.gartenhaus_10qm_nie_bewilligung` ist der Fall eines einzigen Häuschens; hier gilt es für alle.
* **Wo das Modell das größere Häuschen kennt, kennt es das kleinere (`kleiner_bleibt_modelliert`):**
  Hat das größere Häuschen eine Antwort (`some`), hat auch das kleinere eine. Die Lücken (`none`) der
  Länder hängen von Widmung, Schutzzone und Angebautsein ab oder liegen oberhalb einer Größe; das ändert
  sich beim Verkleinern nicht zum Nachteil.
* **Die Voraussetzung ist nur in der Steiermark nötig (`abstandsflaechen_voraussetzung`; sie steht trotzdem im
  Satz für alle Länder, weil er für alle gelten soll):** Steiermark: Ein Gartenhaus mit
  41 m² ist dort im vereinfachten Verfahren zu bewilligen; ein Häuschen mit 40 m² wäre mitteilungspflichtig,
  aber nur, wenn die Abstandsflächen eingehalten werden. Sonst weiß das Modell für das kleinere
  Häuschen keine Antwort (`none`), für das größere weiter die vereinfachte Bewilligung: Das ist keine
  Aussage des Gesetzes, sondern eine Lücke des Modells (`StmkBauG.meldung`). Ohne die Voraussetzung ist
  die Aussage also falsch.
* **Die Ordnung ist echt (`strenger_beispiel`):** An drei Grenzen (Wien, Salzburg, Kärnten) wird das
  Häuschen mit einem Quadratdezimeter (Salzburg: einem Zentimeter längste Seite) mehr strenger; im Burgenland
  wird es über 20 m² nicht strenger, sondern `none`: Wien 12 m² frei, 12 m² und 1 dm² bewilligungspflichtig;
  Salzburg 10 m² und 4 m längste Seite frei, 4,01 m bewilligungspflichtig;
  Kärnten 25 m² und 3,50 m mitteilungspflichtig, 25 m² und 1 dm² bewilligungspflichtig.

## Nicht modelliert

* Alles, was die Querschnitte nicht modellieren (Wohnnutzung, mehrere Vorhaben je Wohnung,
  Schutzzone: `Lage.schutzzone = true` ergibt in einigen Ländern `none`, hier ist die Lage dieselbe).
* Eine Änderung der Lage mit der Größe (etwa wenn ein größeres Häuschen den Nachbarabstand
  verändert): `Lage` ist in beiden Seiten des Satzes dieselbe.
* Andere Vorhaben (Schwimmbecken, Carport, Einfriedung, Photovoltaik): Dieselbe Frage hat dort andere
  Größen; nicht untersucht.

Keine Rechtsauskunft. Siehe README.
-/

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

/-- Rang einer Antwort des Modells: `none` („das Modell weiß es nicht“) zählt als Wert 5, über jeder
    Strenge. Dient nur dazu, „nicht strenger und nicht unbekannter“ in einer Ungleichung zu sagen; `none`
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
    Die Strenge ist die Lesart `strenge`; `rang` zählt `none` als größten Wert. -/
theorem kleiner_nie_strenger (land : Bundesland) (f h s f' h' s' : Nat) (d : Bool) (l : Lage)
    (hf : f' ≤ f) (hh : h' ≤ h) (hs : s' ≤ s) (habst : l.abstandsflaechenEingehalten = true) :
    rang (verfahren land (.gartenhaus f' h' s' d) l) ≤ rang (verfahren land (.gartenhaus f h s d) l) := by
  cases land <;>
  simp only [verfahren, BgldBauG.verfahren, KBO.verfahren, NOeBO.verfahren, OoeBauO.verfahren,
    SbgBauPolG.verfahren, StmkBauG.verfahren, TBO.verfahren, VbgBauG.verfahren, WrBO.verfahren,
    rang_ite, rang_none, rang_some, strenge_ite] <;>
  (iterate 5 (all_goals (try simp only [rang_ite, rang_none, rang_some]); all_goals (try split))) <;>
  (try simp only [BgldBauG.widmungOk, NOeBO.gartenhuetteFrei, OoeBauO.kleinbauFrei,
    SbgBauPolG.nebenanlageFrei, WrBO.gartenhausFrei, TBO.schuppenFrei, StmkBauG.meldung] at *) <;>
  (iterate 3 (all_goals (try simp only [rang_ite, rang_none, rang_some]); all_goals (try split))) <;>
  (try simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, Bool.not_eq_true', bne_iff_ne,
    beq_iff_eq, ne_eq, Bool.not_eq_true] at *) <;>
  (try simp only [qm, meter, strenge] at *) <;>
  grind

/-- Folgerung: Wo das Modell für das größere Gartenhaus eine Antwort hat, hat es auch eine für das kleinere
    (gleiche Voraussetzungen wie `kleiner_nie_strenger`). -/
theorem kleiner_bleibt_modelliert (land : Bundesland) (f h s f' h' s' : Nat) (d : Bool) (l : Lage)
    (hf : f' ≤ f) (hh : h' ≤ h) (hs : s' ≤ s) (habst : l.abstandsflaechenEingehalten = true)
    (r : Verfahren) (hr : verfahren land (.gartenhaus f h s d) l = some r) :
    ∃ r', verfahren land (.gartenhaus f' h' s' d) l = some r' ∧ strenge r' ≤ strenge r := by
  have h1 := kleiner_nie_strenger land f h s f' h' s' d l hf hh hs habst
  rw [hr, rang_some] at h1
  cases h2 : verfahren land (.gartenhaus f' h' s' d) l with
  | none =>
    rw [h2, rang_none] at h1
    cases r <;> simp only [strenge] at h1 <;> omega
  | some r' => rw [h2, rang_some] at h1; exact ⟨r', rfl, h1⟩

/-- Beispiel zu `kleiner_nie_strenger`: Gegenüber `gartenhaus10` (10 m², 2,50 m hoch, 3 m längste Seite) ist
    ein Häuschen mit 6 m², 2,20 m und 2,50 m längster Seite in allen neun Ländern nicht strenger und
    ist nicht strenger. Dass jedes eine Antwort hat, zeigt das nächste Beispiel. -/
example (land : Bundesland) :
    rang (verfahren land (.gartenhaus (qm 6) 220 250 true) Lage.hausgarten) ≤
      rang (verfahren land gartenhaus10 Lage.hausgarten) :=
  kleiner_nie_strenger land (qm 10) 250 300 (qm 6) 220 250 true Lage.hausgarten
    (by simp [qm]) (by omega) (by omega) rfl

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
      hf hh hs rfl r h10
    simp [hr]

/-- Die Voraussetzung `habst` ist nötig: Steiermark, Gartenhaus im Hausgarten ohne eingehaltene
    Abstandsflächen. Das größere Häuschen (41 m²) hat die vereinfachte Bewilligung, für das kleinere
    (40 m²) kennt das Modell keine Antwort (`StmkBauG.meldung`: nur bei eingehaltenen Abstandsflächen).
    Das ist eine Lücke des Modells (`none`), keine Aussage des Gesetzes. -/
theorem abstandsflaechen_voraussetzung :
    verfahren .steiermark (.gartenhaus (qm 41) 250 300 true)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligungVereinfacht ∧
    verfahren .steiermark (.gartenhaus (qm 40) 250 300 true)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none := by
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
