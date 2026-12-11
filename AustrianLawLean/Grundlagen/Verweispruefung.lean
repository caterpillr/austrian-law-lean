import AustrianLawLean.Grundlagen.Befund

/-!
# Verweisprüfung über Bestandsfunktionen (reine Logik, Vorarbeit RIS-Verweisprüfung)

Dieses Modul zitiert keine Norm im Wortlaut (die Verweisprüfung selbst ist reine Logik; das Beispiel unten greift
auf den in `EPG.Nichtigkeit` bereits aus dem RIS belegten Fall des § 19 Abs 2 Z 4 EPG zurück). Es verbindet das
speicherschonende Nachschlage-Muster aus lean-hungarian-law (HuLaw/Basic.lean, dort refOkAt) mit den Befundarten
`Grundlagen.Befund.VerweisInsLeere` und `Grundlagen.Befund.TeilweiseLeer`.

## Was modelliert ist

* **Bestand als Indexfunktion (`Bestand`):** Statt alle Bestimmungen eines Gesetzesbuchs in ein großes Array zu
  packen (was beim Ausrollen im Lean-Kernel schnell den Speicher sprengt und anderswo zum Ausweichen auf den Compiler zwang),
  ordnet `Bestand` jedem Gesetz und jedem Index unmittelbar die Stelle zu (`String → Nat → Option String`). Die
  Prüfung eines einzelnen Verweises (`verweisOk`) reduziert dadurch nur genau einen Index.
* **Verweis und Prüffunktionen (`Verweis`, `verweisOk`, `ungeloesteVerweise`, `alleVerweiseOk`):** Ein Verweis nennt
  Quellstelle, Zielgesetz, Zielstelle und den erwarteten Index. `ungeloesteVerweise` filtert genau jene Verweise
  heraus, die im gegebenen Bestand nicht auflösen.
* **Brücke zu `Grundlagen.Befund`:** `verweisOk_false_gdw_verweisInsLeere` zeigt, dass ein fehlgeschlagener
  Verweis genau `Grundlagen.Befund.VerweisInsLeere` am betrachteten Stichtag ist; `verweis_teilweise_leer` beweist
  `Grundlagen.Befund.TeilweiseLeer`, sobald ein Verweis an einem Stichtag auflöst und an einem anderen nicht
  (Übergangsrecht).

## Befunde

* **Listen-Äquivalenz (`alleVerweiseOk_gdw_ungeloeste_leer`):** Alle Verweise einer Liste lösen genau dann auf,
  wenn die Liste der ungelösten Verweise leer ist.
* **Wachsender Bestand erhält Treffer (`verweisOk_monoton`):** Kommen in einem Bestand nur Stellen hinzu (ohne
  bestehende Indizes zu verändern), bleibt jeder zuvor gelöste Verweis gelöst.
* **Beispiel Übergangsrecht (`epg_verweis_alt_ok`, `epg_verweis_neu_ins_leere`, `epg_verweis_teilweise_leer`):**
  Am konkreten Fall des § 19 Abs 2 Z 4 EPG (Verweis auf „§ 5 Abs 1 Z 3“) zeigt das Modul mit echtem Kernel-decide
  (ohne Umgehen des Kernels): In der Fassung bis 31. Juli 2025 löst der Verweis auf, in der Fassung ab 1. August 2025
  (EPaRÄG 2025) geht er ins Leere; über beide Stichtage hinweg ist er im Sinn von `Grundlagen.Befund.TeilweiseLeer`
  teilweise leer (weil nach § 45 Abs 5 Z 2 EPG für Alt-Partnerschaften die alte Fassung weiter gilt).

## Nicht modelliert

* Das automatische Einlesen der Bestände und Verweise aus dem RIS (geplantes Werkzeug, siehe `site/verwandte.md`).
* Die inhaltliche Bewertung, ob ein ungelöster Verweis ein Redaktionsversehen des Gesetzgebers, eine gewollte
  Übergangsregel oder ein Parser-Irrtum ist; das bleibt menschliche Prüfung am Gesetzestext.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Verweispruefung

open AustrianLawLean.Grundlagen.Befund

/-- Ein einzelner Verweis einer Bestimmung (`quelle`) auf eine Stelle (`zielStelle`) in einem Gesetz (`zielGesetz`)
    an dem vom Generator bzw. Index vergebenen Positionsindex (`index`). Keine stillen Voreinstellungen. -/
structure Verweis where
  /-- Verweisende Bestimmung (z. B. „EPG § 19 Abs 2 Z 4“). -/
  quelle : String
  /-- Zielgesetz (z. B. „EPG“). -/
  zielGesetz : String
  /-- Erwartete Zielstelle im Zielgesetz (z. B. „§ 5 Abs 1 Z 3“). -/
  zielStelle : String
  /-- Positionsindex der Zielstelle im Nachschlage-Bestand des Zielgesetzes. -/
  index : Nat
  deriving DecidableEq, Repr

/-- Ein Normbestand als Indexfunktion: ordnet einem Gesetzesnamen und einem Index die dort stehende Stelle zu
    (`none`, wenn das Gesetz oder der Index im Bestand nicht existiert). Durch diese Funktionsform rollt der
    Lean-Kernel beim Prüfen eines Verweises nicht die übrigen Bestimmungen des Gesetzes aus. -/
abbrev Bestand : Type := String → Nat → Option String

/-- Prüft, ob der Verweis `v` im Bestand `b` am angegebenen Index genau auf die genannte Zielstelle trifft. -/
def verweisOk (b : Bestand) (v : Verweis) : Bool :=
  b v.zielGesetz v.index == some v.zielStelle

/-- Alle Verweise aus `vs`, die im Bestand `b` nicht auflösen. -/
def ungeloesteVerweise (b : Bestand) (vs : List Verweis) : List Verweis :=
  vs.filter (fun v => !verweisOk b v)

/-- Lösen alle Verweise in `vs` im Bestand `b` auf? -/
def alleVerweiseOk (b : Bestand) (vs : List Verweis) : Bool :=
  vs.all (verweisOk b)

/-- Zu einem stichtagsabhängigen Bestand `bestandAm`: Prädikat „der Verweis `v` besteht am Stichtag `t`“ für die
    Befundarten in `Grundlagen.Befund`. -/
def bestehtAmStichtag {T : Type} (bestandAm : T → Bestand) (t : T) (v : Verweis) : Prop :=
  verweisOk (bestandAm t) v = true

/-! ## Allgemeine Sätze -/

/-- **Satz (Äquivalenz von `alleVerweiseOk` und leerer Fehlerliste):** Alle Verweise einer Liste lösen im Bestand `b`
    genau dann auf, wenn `ungeloesteVerweise b vs` leer ist. -/
theorem alleVerweiseOk_gdw_ungeloeste_leer (b : Bestand) (vs : List Verweis) :
    alleVerweiseOk b vs = true ↔ ungeloesteVerweise b vs = [] := by
  induction vs with
  | nil =>
    simp [alleVerweiseOk, ungeloesteVerweise]
  | cons v rest ih =>
    unfold alleVerweiseOk ungeloesteVerweise at ih ⊢
    cases h : verweisOk b v <;> simp [h, ih]

/-- **Satz (Monotonie bei wachsendem Bestand):** Enthält ein größerer Bestand `b'` jede bereits in `b` vorhandene
    Stelle am selben Index, bleibt jeder in `b` gelöste Verweis auch in `b'` gelöst. -/
theorem verweisOk_monoton {b b' : Bestand}
    (h : ∀ g i s, b g i = some s → b' g i = some s)
    {v : Verweis} (hok : verweisOk b v = true) :
    verweisOk b' v = true := by
  unfold verweisOk at hok ⊢
  have heq : b v.zielGesetz v.index = some v.zielStelle := by
    simpa [beq_iff_eq] using hok
  have heq' : b' v.zielGesetz v.index = some v.zielStelle := h _ _ _ heq
  simp [heq']

/-- **Satz (Brücke zu `Grundlagen.Befund.VerweisInsLeere`):** Ein Verweis liefert am Stichtag `t` genau dann
    `verweisOk = false`, wenn er im Sinn von `Grundlagen.Befund.VerweisInsLeere` ins Leere geht. -/
theorem verweisOk_false_gdw_verweisInsLeere {T : Type} (bestandAm : T → Bestand) (t : T) (v : Verweis) :
    verweisOk (bestandAm t) v = false ↔ VerweisInsLeere (bestehtAmStichtag bestandAm) t v := by
  unfold VerweisInsLeere bestehtAmStichtag
  cases verweisOk (bestandAm t) v <;> simp

/-- **Satz (Übergangsrecht, `Grundlagen.Befund.TeilweiseLeer`):** Löst ein Verweis an einem Stichtag `tAlt` auf
    und geht an einem anderen Stichtag `tNeu` ins Leere, ist er über die Stichtage hinweg teilweise leer. -/
theorem verweis_teilweise_leer {T : Type} (bestandAm : T → Bestand) (tAlt tNeu : T) (v : Verweis)
    (hAlt : verweisOk (bestandAm tAlt) v = true)
    (hNeu : verweisOk (bestandAm tNeu) v = false) :
    TeilweiseLeer (bestehtAmStichtag bestandAm) v := by
  refine ⟨⟨tNeu, ?_⟩, ⟨tAlt, hAlt⟩⟩
  exact (verweisOk_false_gdw_verweisInsLeere bestandAm tNeu v).mp hNeu

/-! ## Beispiel: EPG § 19 Abs 2 Z 4 vor und ab 1. August 2025 -/

/-- Zwei Fassungen des § 5 Abs 1 EPG: bis 31. Juli 2025 (Z 2 Doppelbindung, Z 3 Verwandte; Z 1 aufgehoben) und ab
    1. August 2025 durch das EPaRÄG 2025 (Z 1 Doppelbindung, Z 2 Verwandte; Z 3 entfallen). Die Quellen stehen in
    `EPG.Nichtigkeit`. -/
inductive FassungEPG where
  | bis2025_07_31
  | ab2025_08_01
  deriving DecidableEq, Repr

/-- Ausschnitt des Bestands von § 5 Abs 1 EPG je Fassung als Indexfunktion (`Bestand`). -/
def epgBestand : FassungEPG → Bestand
  | .bis2025_07_31, "EPG", 1 => some "§ 5 Abs 1 Z 2"
  | .bis2025_07_31, "EPG", 2 => some "§ 5 Abs 1 Z 3"
  | .ab2025_08_01,  "EPG", 0 => some "§ 5 Abs 1 Z 1"
  | .ab2025_08_01,  "EPG", 1 => some "§ 5 Abs 1 Z 2"
  | _, _, _ => none

/-- Der Verweis in § 19 Abs 2 Z 4 EPG auf „§ 5 Abs 1 Z 3“ (Index 2 in `epgBestand`). -/
def verweisEPG19Abs2Z4 : Verweis :=
  { quelle := "EPG § 19 Abs 2 Z 4", zielGesetz := "EPG", zielStelle := "§ 5 Abs 1 Z 3", index := 2 }

/-- **Beispiel (Altfassung, vor 1. 8. 2025):** Im Bestand bis 31. Juli 2025 löst der Verweis in § 19 Abs 2 Z 4 EPG
    auf; die Fehlerliste ist leer (reines Kernel-decide). -/
theorem epg_verweis_alt_ok :
    verweisOk (epgBestand .bis2025_07_31) verweisEPG19Abs2Z4 = true ∧
    ungeloesteVerweise (epgBestand .bis2025_07_31) [verweisEPG19Abs2Z4] = [] := by
  decide

/-- **Beispiel (Neufassung, ab 1. 8. 2025):** Im Bestand ab 1. August 2025 geht derselbe Verweis ins Leere
    (`Grundlagen.Befund.VerweisInsLeere`) und erscheint in `ungeloesteVerweise`. -/
theorem epg_verweis_neu_ins_leere :
    VerweisInsLeere (bestehtAmStichtag epgBestand) .ab2025_08_01 verweisEPG19Abs2Z4 ∧
    ungeloesteVerweise (epgBestand .ab2025_08_01) [verweisEPG19Abs2Z4] = [verweisEPG19Abs2Z4] := by
  refine ⟨?_, by decide⟩
  exact (verweisOk_false_gdw_verweisInsLeere epgBestand .ab2025_08_01 verweisEPG19Abs2Z4).mp (by decide)

/-- **Beispiel (Übergangsrecht, `Grundlagen.Befund.TeilweiseLeer`):** Über beide Fassungen hinweg ist der Verweis
    in § 19 Abs 2 Z 4 EPG teilweise leer — für Partnerschaften vor dem 1. August 2025 trifft er nach § 45 Abs 5 Z 2
    EPG weiterhin sein Ziel, für spätere nicht. -/
theorem epg_verweis_teilweise_leer :
    TeilweiseLeer (bestehtAmStichtag epgBestand) verweisEPG19Abs2Z4 :=
  verweis_teilweise_leer epgBestand .bis2025_07_31 .ab2025_08_01 verweisEPG19Abs2Z4 (by decide) (by decide)

end AustrianLawLean.Grundlagen.Verweispruefung
