import AustrianLawLean.Bauordnung.GartenhausMonoton

/-!
# Schwimmbecken und Carport in allen neun Bauordnungen: ein kleineres Vorhaben ist nie strenger behandelt

`Bauordnung.GartenhausMonoton` beweist für das Gartenhaus, dass ein kleineres Häuschen in keinem Land strenger
behandelt wird als ein größeres, und nennt Schwimmbecken und Carport als „nicht untersucht“. Dieses Modul holt
beides nach: Für **jedes** Schwimmbecken (Rauminhalt, Wasserfläche, Tiefe, Höhe über dem Gelände) und **jeden**
Carport (überdeckte Fläche, Höhe) gilt in allen neun Ländern, dass ein in allen Maßen kleineres oder gleich großes
Vorhaben bei sonst gleichen Umständen (`Lage` auf beiden Seiten dieselbe, Abstandsflächen eingehalten) nicht strenger behandelt
wird.

Dieses Modul zitiert keinen neuen Gesetzestext. Wortlaute, Fassungen und Dokumentnummern stehen in den Köpfen der
neun Querschnitte (`WrBO.Querschnitt`, `NOeBO.Querschnitt`, `OoeBauO.Querschnitt`, `SbgBauPolG.Querschnitt`,
`StmkBauG.Querschnitt`, `TBO.Querschnitt`, `VbgBauG.Querschnitt`, `KBO.Querschnitt`, `BgldBauG.Querschnitt`);
bewiesen wird eine Eigenschaft ihrer Modelle, nicht des Gesetzes selbst. Die Ordnung der Strenge (`strenge`,
`rang`) ist die **Lesart** aus `GartenhausMonoton` (frei, Mitteilung, Anzeige, vereinfachte Bewilligung,
Bewilligung; `none` zählt als größter Wert) und keine Aussage eines Gesetzes.

## Befunde

* **Schwimmbecken (`schwimmbecken_kleiner_nie_strenger`):** In jedem Land, für jeden Rauminhalt, jede Wasserfläche,
  Tiefe und Höhe über dem Gelände und jede `Lage` mit eingehaltenen Abstandsflächen ist ein Becken, das in allen
  vier Maßen kleiner oder gleich ist, nicht strenger behandelt (`rang`). Salzburg und Tirol liefern für jedes Becken
  `none`, Vorarlberg bei eingehaltenen Abstandsflächen und ohne Schutzzone immer die Anzeige
  (`laender_ohne_groessenabhaengigkeit`).
* **Carport (`carport_kleiner_nie_strenger`):** Dasselbe für überdeckte Fläche und Höhe. Niederösterreich,
  Salzburg und Vorarlberg liefern für jeden Carport `none` (`laender_ohne_groessenabhaengigkeit`; Vorarlberg
  bei Abstandsflächen-Verstoß: Bewilligung).
* **Wo das Modell das größere Vorhaben kennt, kennt es das kleinere (`schwimmbecken_bleibt_modelliert`,
  `carport_bleibt_modelliert`).**
* **Die Voraussetzung eingehaltener Abstandsflächen ist in der Steiermark nötig
  (`abstandsflaechen_voraussetzung_pool_carport`):** Ein Becken mit 101 m³ braucht dort die Baubewilligung; ein Becken
  mit 100 m³ wäre mitteilungspflichtig, aber nur bei eingehaltenen Abstandsflächen (`StmkBauG.meldung`), sonst
  kennt das Modell keine Antwort. Ebenso beim Carport: 41 m² haben die vereinfachte Baubewilligung, 40 m² keine Antwort. Das ist eine Lücke des Modells,
  keine Aussage des Gesetzes. Ob die Voraussetzung in den übrigen Ländern entbehrlich wäre, beweist das Modul nicht.
* **Die Ordnung ist echt (`strenger_beispiel_pool_carport`):** Wien (Becken 60 m³ frei, 60 m³ und ein Liter
  baubewilligungspflichtig), Oberösterreich (Becken mit 1,50 m Tiefe frei, mit 1,51 m anzeigepflichtig), Kärnten
  (Carport mit 40 m² und 3,50 m Höhe mitteilungspflichtig, mit 3,51 m bewilligungspflichtig).

## Nicht modelliert

* Alles, was die Querschnitte nicht modellieren (Schutzzone: `Lage.schutzzone = true` ergibt in einigen Ländern
  `none`, hier ist die Lage auf beiden Seiten dieselbe).
* Eine Änderung der Lage mit der Größe (etwa ein größeres Becken, das den Nachbarabstand verändert): `Lage` ist
  auf beiden Seiten des Satzes dieselbe.
* Einfriedung und Photovoltaik: Dort gibt es keine allgemeine Größenordnung (Einfriedung: Höhe, Sockel,
  mauerartig; Photovoltaik: Leistung, Höhe, Dachparallelität); nicht untersucht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Bauordnung.SchwimmbeckenCarportMonoton

open Grundlagen Grundlagen.Bauen
open GartenhausMonoton (strenge rang rang_none rang_some strenge_ite rang_ite)

/-- **Befund (alle neun Bauordnungen, Allaussage):** Ein Schwimmbecken mit kleinerem oder gleichem Rauminhalt,
    kleinerer oder gleicher Wasserfläche, Tiefe und Höhe über dem Gelände wird bei derselben `Lage`
    (Abstandsflächen eingehalten) in keinem Land strenger behandelt als das größere (`rang`, Lesart
    `GartenhausMonoton.strenge`). -/
theorem schwimmbecken_kleiner_nie_strenger (land : Bundesland) (v w t h v' w' t' h' : Nat) (l : Lage)
    (hv : v' ≤ v) (hw : w' ≤ w) (ht : t' ≤ t) (hh : h' ≤ h)
    (habst : l.abstandsflaechenEingehalten = true) :
    rang (verfahren land (.schwimmbecken v' w' t' h') l) ≤
      rang (verfahren land (.schwimmbecken v w t h) l) := by
  cases land <;>
  simp only [verfahren, BgldBauG.verfahren, KBO.verfahren, NOeBO.verfahren, OoeBauO.verfahren,
    SbgBauPolG.verfahren, StmkBauG.verfahren, TBO.verfahren, VbgBauG.verfahren, WrBO.verfahren,
    rang_ite, rang_none, rang_some, strenge_ite] <;>
  (iterate 4 (all_goals (try simp only [rang_ite, rang_none, rang_some]); all_goals (try split))) <;>
  (try simp only [OoeBauO.beckenFrei, WrBO.beckenFrei, StmkBauG.meldung] at *) <;>
  (try simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true', bne_iff_ne,
    beq_iff_eq, ne_eq, Bool.not_eq_true] at *) <;>
  (try simp only [habst, ↓reduceIte, rang_some, strenge] at *) <;>
  (try simp only [qm, kubikmeter] at *) <;>
  grind

/-- **Befund (alle neun Bauordnungen, Allaussage):** Ein Carport mit kleinerer oder gleicher überdeckter Fläche
    und Höhe wird bei derselben `Lage` (Abstandsflächen eingehalten) in keinem Land strenger behandelt als der
    größere. -/
theorem carport_kleiner_nie_strenger (land : Bundesland) (f h f' h' : Nat) (l : Lage)
    (hf : f' ≤ f) (hh : h' ≤ h) (habst : l.abstandsflaechenEingehalten = true) :
    rang (verfahren land (.carport f' h') l) ≤ rang (verfahren land (.carport f h) l) := by
  cases land <;>
  simp only [verfahren, BgldBauG.verfahren, KBO.verfahren, NOeBO.verfahren, OoeBauO.verfahren,
    SbgBauPolG.verfahren, StmkBauG.verfahren, TBO.verfahren, VbgBauG.verfahren, WrBO.verfahren,
    rang_ite, rang_none, rang_some, strenge_ite] <;>
  (iterate 4 (all_goals (try simp only [rang_ite, rang_none, rang_some]); all_goals (try split))) <;>
  (try simp only [OoeBauO.kleinbauFrei, WrBO.flugdachFrei, BgldBauG.widmungOk, StmkBauG.meldung] at *) <;>
  (try simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, Bool.not_eq_true',
    beq_iff_eq, Bool.not_eq_true] at *) <;>
  (try simp only [habst, ↓reduceIte, rang_some, strenge] at *) <;>
  (try simp only [qm] at *) <;>
  grind

/-- Folgerung (bei eingehaltenen Abstandsflächen, `habst`): Wo das Modell für das größere Schwimmbecken eine
    Antwort hat, hat es auch eine für das kleinere, und sie ist nicht strenger. -/
theorem schwimmbecken_bleibt_modelliert (land : Bundesland) (v w t h v' w' t' h' : Nat) (l : Lage)
    (hv : v' ≤ v) (hw : w' ≤ w) (ht : t' ≤ t) (hh : h' ≤ h)
    (habst : l.abstandsflaechenEingehalten = true) (r : Verfahren)
    (hr : verfahren land (.schwimmbecken v w t h) l = some r) :
    ∃ r', verfahren land (.schwimmbecken v' w' t' h') l = some r' ∧ strenge r' ≤ strenge r := by
  have h1 := schwimmbecken_kleiner_nie_strenger land v w t h v' w' t' h' l hv hw ht hh habst
  rw [hr, rang_some] at h1
  cases h2 : verfahren land (.schwimmbecken v' w' t' h') l with
  | none =>
    rw [h2, rang_none] at h1
    cases r <;> simp only [strenge] at h1 <;> omega
  | some r' => rw [h2, rang_some] at h1; exact ⟨r', rfl, h1⟩

/-- Folgerung (bei eingehaltenen Abstandsflächen, `habst`): Dasselbe für den Carport. -/
theorem carport_bleibt_modelliert (land : Bundesland) (f h f' h' : Nat) (l : Lage)
    (hf : f' ≤ f) (hh : h' ≤ h) (habst : l.abstandsflaechenEingehalten = true) (r : Verfahren)
    (hr : verfahren land (.carport f h) l = some r) :
    ∃ r', verfahren land (.carport f' h') l = some r' ∧ strenge r' ≤ strenge r := by
  have h1 := carport_kleiner_nie_strenger land f h f' h' l hf hh habst
  rw [hr, rang_some] at h1
  cases h2 : verfahren land (.carport f' h') l with
  | none =>
    rw [h2, rang_none] at h1
    cases r <;> simp only [strenge] at h1 <;> omega
  | some r' => rw [h2, rang_some] at h1; exact ⟨r', rfl, h1⟩

/-- Beispiel zu `schwimmbecken_kleiner_nie_strenger`: Gegenüber dem 40-m³-Becken (`Bauordnung.pool40`: 20 m²
    Wasserfläche, 1,40 m tief) ist ein Becken mit 30 m³, 15 m² und 1,20 m Tiefe in allen neun Ländern nicht
    strenger behandelt. -/
example (land : Bundesland) :
    rang (verfahren land (.schwimmbecken (kubikmeter 30) (qm 15) 120 0) Lage.hausgarten) ≤
      rang (verfahren land pool40 Lage.hausgarten) :=
  schwimmbecken_kleiner_nie_strenger land (kubikmeter 40) (qm 20) 140 0 (kubikmeter 30) (qm 15) 120 0
    Lage.hausgarten (by simp [kubikmeter]) (by simp [qm]) (by omega) (by omega) rfl

/-- Beispiel zu `carport_kleiner_nie_strenger`: Gegenüber `Bauordnung.carport20` (20 m², 2,50 m) ist ein Carport
    mit 12 m² und 2,30 m in allen neun Ländern nicht strenger behandelt. -/
example (land : Bundesland) :
    rang (verfahren land (.carport (qm 12) 230) Lage.hausgarten) ≤
      rang (verfahren land carport20 Lage.hausgarten) :=
  carport_kleiner_nie_strenger land (qm 20) 250 (qm 12) 230 Lage.hausgarten
    (by simp [qm]) (by omega) rfl

/-- Die Voraussetzung eingehaltener Abstandsflächen ist nötig (Steiermark, Hausgarten ohne eingehaltene
    Abstandsflächen): Das größere Vorhaben hat die Baubewilligung (Becken 101 m³) bzw. die vereinfachte
    Baubewilligung (Carport 41 m²), für das kleinere (100 m³, 40 m²) kennt das Modell keine Antwort (`StmkBauG.meldung`). Das ist eine Lücke des Modells
    (`none`), keine Aussage des Gesetzes. -/
theorem abstandsflaechen_voraussetzung_pool_carport :
    verfahren .steiermark (.schwimmbecken (kubikmeter 101) (qm 40) 150 0)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligung ∧
    verfahren .steiermark (.schwimmbecken (kubikmeter 100) (qm 40) 150 0)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none ∧
    verfahren .steiermark (.carport (qm 41) 250)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligungVereinfacht ∧
    verfahren .steiermark (.carport (qm 40) 250)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none := by
  decide

/-- Die Ordnung ist echt: Wien, Becken 60 m³ frei, ein Liter mehr baubewilligungspflichtig; Oberösterreich, Becken
    mit 1,50 m Tiefe frei, mit 1,51 m anzeigepflichtig; Kärnten, Carport mit 3,50 m Höhe mitteilungspflichtig,
    mit 3,51 m baubewilligungspflichtig. Die Verfahren stehen im Satz, nicht nur die Rangfolge. -/
theorem strenger_beispiel_pool_carport :
    verfahren .wien (.schwimmbecken (kubikmeter 60) (qm 30) 140 150) Lage.hausgarten = some .frei ∧
    verfahren .wien (.schwimmbecken (kubikmeter 60 + 1) (qm 30) 140 150) Lage.hausgarten = some .bewilligung ∧
    verfahren .oberoesterreich (.schwimmbecken (kubikmeter 40) (qm 20) 150 0) Lage.hausgarten = some .frei ∧
    verfahren .oberoesterreich (.schwimmbecken (kubikmeter 40) (qm 20) 151 0) Lage.hausgarten = some .anzeige ∧
    verfahren .kaernten (.carport (qm 40) 350) Lage.hausgarten = some .mitteilung ∧
    verfahren .kaernten (.carport (qm 40) 351) Lage.hausgarten = some .bewilligung ∧
    rang (verfahren .wien (.schwimmbecken (kubikmeter 60) (qm 30) 140 150) Lage.hausgarten) <
      rang (verfahren .wien (.schwimmbecken (kubikmeter 60 + 1) (qm 30) 140 150) Lage.hausgarten) ∧
    rang (verfahren .oberoesterreich (.schwimmbecken (kubikmeter 40) (qm 20) 150 0) Lage.hausgarten) <
      rang (verfahren .oberoesterreich (.schwimmbecken (kubikmeter 40) (qm 20) 151 0) Lage.hausgarten) ∧
    rang (verfahren .kaernten (.carport (qm 40) 350) Lage.hausgarten) <
      rang (verfahren .kaernten (.carport (qm 40) 351) Lage.hausgarten) := by
  decide

/-- Länder, in denen die Größe nichts ändert (für jede `Lage`, jedes Maß): Salzburg und Tirol kennen für kein
    Schwimmbecken eine Antwort, Salzburg, Niederösterreich und Vorarlberg für keinen Carport; Vorarlberg gibt für
    jedes Becken bei Schutzzone `none`, bei Abstandsflächen-Verstoß die Bewilligung, sonst die Anzeige (Carport in
    Vorarlberg: bei Schutzzone `none`, bei Verstoß die Bewilligung, sonst `none`). -/
theorem laender_ohne_groessenabhaengigkeit (a b c d f h : Nat) (l : Lage) :
    verfahren .salzburg (.schwimmbecken a b c d) l = none ∧ verfahren .tirol (.schwimmbecken a b c d) l = none ∧
    verfahren .salzburg (.carport f h) l = none ∧ verfahren .niederoesterreich (.carport f h) l = none ∧
    (l.schutzzone = false → l.abstandsflaechenEingehalten = true →
      verfahren .vorarlberg (.schwimmbecken a b c d) l = some .anzeige ∧ verfahren .vorarlberg (.carport f h) l = none) ∧
    (l.schutzzone = false → l.abstandsflaechenEingehalten = false →
      verfahren .vorarlberg (.schwimmbecken a b c d) l = some .bewilligung ∧
      verfahren .vorarlberg (.carport f h) l = some .bewilligung) ∧
    (l.schutzzone = true → verfahren .vorarlberg (.schwimmbecken a b c d) l = none ∧
      verfahren .vorarlberg (.carport f h) l = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rfl
  · simp [verfahren, TBO.verfahren]
  · rfl
  · rfl
  all_goals intro h1 <;> simp [verfahren, VbgBauG.verfahren, h1] <;> intro h2 <;> simp [h2]

end AustrianLawLean.Bauordnung.SchwimmbeckenCarportMonoton
