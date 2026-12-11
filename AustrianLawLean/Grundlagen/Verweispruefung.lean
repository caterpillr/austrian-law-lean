import AustrianLawLean.Grundlagen.Befund
import AustrianLawLean.Grundlagen.Datum

/-!
# Verweisprüfung über Bestandsfunktionen (reine Logik, Vorarbeit RIS-Verweisprüfung)

Dieses Modul zitiert keine Norm im Wortlaut (die Verweisprüfung selbst ist reine Logik; das Beispiel unten greift
auf den in `EPG.Begruendung`, `EPG.Nichtigkeit` und `Befunde.Register` bereits aus dem RIS belegten Fall des
§ 19 Abs 2 Z 4 und § 45 Abs 5 Z 2 EPG zurück). Es verbindet die Funktionsform eines Bestands (Vorbild:
lean-hungarian-law, HuLaw/Basic.lean, dort refOkAt) mit den Befundarten `Grundlagen.Befund.VerweisInsLeere` und
`Grundlagen.Befund.TeilweiseLeer`.

## Was modelliert ist

* **Bestand als zweistufige Funktion (`Gesetzesbestand`, `Bestand`):** Ein `Bestand` ordnet jedem Gesetz `none`
  zu, wenn das Gesetz nicht im Bestand enthalten ist, oder `some g`, wobei `g : Nat → Option String` jedem Index
  die dort stehende Stelle zuordnet. Erwartung gegenüber einer großen globalen Array-Tabelle: Bei der Auswertung
  eines einzelnen Verweises muss der Lean-Kernel nicht alle übrigen Bestimmungen mit aufklappen (noch nicht an
  einem großen RIS-Gesamtbestand gemessen).
* **Ehrlicher Ergebnistyp (`Ergebnis`, AGENTS.md 3.2):** `pruefeVerweis` unterscheidet vier Ausgänge:
  * `Ergebnis.trifft`: Das Gesetz ist im Bestand, und am angegebenen Index steht genau die erwartete Zielstelle.
  * `Ergebnis.stelleFehlt`: Das Gesetz ist im Bestand, aber am angegebenen Index existiert keine Stelle (`none`).
  * `Ergebnis.indexWeichtAb`: Das Gesetz ist im Bestand, am angegebenen Index steht jedoch eine andere Stelle
    (der Index des Verweises passt nicht; ob die Zielstelle anderswo im Gesetz steht, ist damit nicht verneint).
  * `Ergebnis.gesetzNichtImBestand`: Das Zielgesetz ist im Bestand nicht enthalten (`none`); das ist **kein**
    Befund „Verweis ins Leere“, sondern „nicht im Modell/Bestand“ (`gesetz_nicht_im_bestand_nie_fehler`).
* **Brücke zu `Grundlagen.Befund`:** `stelleFehlt_gdw_verweisInsLeere` und `verweis_teilweise_leer` verknüpfen
  `Ergebnis.stelleFehlt` (und nur diesen Ausgang) mit `Grundlagen.Befund.VerweisInsLeere` und
  `Grundlagen.Befund.TeilweiseLeer`.

## Befunde

* **Listen-Äquivalenz (`alleTreffen_gdw_nichtTreffende_leer`):** Alle Verweise einer Liste treffen genau dann,
  wenn die Liste der nicht treffenden Verweise leer ist.
* **Wachsender Bestand erhält Treffer (`trifft_monoton`):** Kommen in einem Bestand nur Gesetze oder Stellen hinzu
  (ohne bestehende Einträge zu verändern), bleibt jeder zuvor treffende Verweis ein Treffer.
* **Unbekanntes Gesetz ist kein Fehler (`gesetz_nicht_im_bestand_nie_fehler`):** Ein Verweis in ein nicht im
  Bestand geführtes Gesetz liefert `Ergebnis.gesetzNichtImBestand`, nie `Ergebnis.stelleFehlt`.
* **Beispiel Übergangsrecht mit Begründungstag (`epg_verweis_alt_trifft`, `epg_verweis_neu_fehlt`,
  `epg_verweis_teilweise_leer`):** Am Fall des § 19 Abs 2 Z 4 EPG (Verweis auf „§ 5 Abs 1 Z 3“) mit dem
  Begründungstag (`Grundlagen.Datum.Datum`) als Stichtag und der Übergangsregel des § 45 Abs 5 Z 2 EPG
  (Stichtag 1. August 2025) gilt im Kernel: Für Partnerschaften vor dem 1. August 2025 trifft der Verweis, für
  Partnerschaften ab dem 1. August 2025 fehlt die Stelle (`VerweisInsLeere`); über die Begründungstage hinweg ist
  der Verweis `TeilweiseLeer`. Ein Verweis ins nicht enthaltene ABGB liefert dagegen `gesetzNichtImBestand`
  (`abgb_nicht_im_epg_bestand`), ein unpassender Index liefert `indexWeichtAb` (`epg_falscher_index_weicht_ab`).

## Nicht modelliert

* Das automatische Einlesen der Bestände und Verweise aus dem RIS (geplantes Werkzeug, siehe `site/verwandte.md`).
* Eine Leistungsmessung an großen Beständen (tausende Gesetze); die Speicherersparnis durch Funktionsform ist
  bisher eine Entwurfserwartung, kein gemessener Benchmark.
* Die inhaltliche Bewertung, ob eine fehlende Stelle ein Redaktionsversehen des Gesetzgebers, eine gewollte
  Übergangsregel oder ein Parser-Irrtum ist; das bleibt menschliche Prüfung am Gesetzestext.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Verweispruefung

open AustrianLawLean.Grundlagen.Befund
open AustrianLawLean.Grundlagen.Datum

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

/-- Die Stellen eines einzelnen im Bestand erfassten Gesetzes als Indexfunktion (`none`: am Index steht keine
    Stelle). -/
abbrev Gesetzesbestand : Type := Nat → Option String

/-- Ein Normbestand über mehrere Gesetze: `none`, wenn das Gesetz nicht im Bestand geführt wird; `some g`, wenn
    das Gesetz erfasst ist. So wird „nicht im Bestand“ ehrlich von „Stelle fehlt im Gesetz“ getrennt. -/
abbrev Bestand : Type := String → Option Gesetzesbestand

/-- Ehrlicher Ausgang einer Verweisprüfung (AGENTS.md 3.2): Nur `stelleFehlt` belegt eine fehlende Stelle im
    erfassten Gesetz; `gesetzNichtImBestand` und `indexWeichtAb` werden davon sauber getrennt. -/
inductive Ergebnis where
  /-- Gesetz erfasst, am Index steht genau die erwartete Zielstelle. -/
  | trifft
  /-- Gesetz erfasst, am Index existiert keine Stelle. -/
  | stelleFehlt
  /-- Gesetz erfasst, am Index steht eine andere Stelle (`gefunden`); der Index passt nicht zur Zielstelle. -/
  | indexWeichtAb (gefunden : String)
  /-- Das Zielgesetz ist im betrachteten Bestand nicht enthalten (keine Aussage über das Gesetz). -/
  | gesetzNichtImBestand
  deriving DecidableEq, Repr

/-- Prüft den Verweis `v` gegen den Bestand `b`. -/
def pruefeVerweis (b : Bestand) (v : Verweis) : Ergebnis :=
  match b v.zielGesetz with
  | none => .gesetzNichtImBestand
  | some gesetz =>
    match gesetz v.index with
    | none => .stelleFehlt
    | some stelle => if stelle == v.zielStelle then .trifft else .indexWeichtAb stelle

/-- Alle Verweise aus `vs`, die im Bestand `b` nicht `Ergebnis.trifft` liefern. -/
def nichtTreffende (b : Bestand) (vs : List Verweis) : List Verweis :=
  vs.filter (fun v => decide (pruefeVerweis b v ≠ .trifft))

/-- Liefern alle Verweise in `vs` im Bestand `b` das Ergebnis `Ergebnis.trifft`? -/
def alleTreffen (b : Bestand) (vs : List Verweis) : Bool :=
  vs.all (fun v => decide (pruefeVerweis b v = .trifft))

/-- Zu einem stichtagsabhängigen Bestand `bestandAm`: Prädikat „die Stelle fehlt am Stichtag `t` nicht“ für die
    Befundarten in `Grundlagen.Befund`. Nur `Ergebnis.stelleFehlt` gilt als Verweis ins Leere; nicht erfasste
    Gesetze (`gesetzNichtImBestand`) und abweichende Indizes (`indexWeichtAb`) werden nicht als fehlende Stelle
    gewertet. -/
def stelleBestehtAmStichtag {T : Type} (bestandAm : T → Bestand) (t : T) (v : Verweis) : Prop :=
  pruefeVerweis (bestandAm t) v ≠ .stelleFehlt

/-! ## Allgemeine Sätze -/

/-- **Satz (Äquivalenz von `alleTreffen` und leerer Abweichungsliste):** Alle Verweise einer Liste treffen im
    Bestand `b` genau dann, wenn `nichtTreffende b vs` leer ist. -/
theorem alleTreffen_gdw_nichtTreffende_leer (b : Bestand) (vs : List Verweis) :
    alleTreffen b vs = true ↔ nichtTreffende b vs = [] := by
  induction vs with
  | nil =>
    simp [alleTreffen, nichtTreffende]
  | cons v rest ih =>
    unfold alleTreffen nichtTreffende at ih ⊢
    cases h : pruefeVerweis b v <;> simp [h, ih]

/-- **Satz (Monotonie bei wachsendem Bestand):** Enthält ein größerer Bestand `b'` jedes bereits in `b` erfasste
    Gesetz mit denselben vorhandenen Stellen an denselben Indizes, bleibt jeder in `b` treffende Verweis auch in
    `b'` ein Treffer. -/
theorem trifft_monoton {b b' : Bestand}
    (h : ∀ g gb, b g = some gb → ∃ gb', b' g = some gb' ∧ ∀ i s, gb i = some s → gb' i = some s)
    {v : Verweis} (ht : pruefeVerweis b v = .trifft) :
    pruefeVerweis b' v = .trifft := by
  unfold pruefeVerweis at ht ⊢
  cases hbg : b v.zielGesetz with
  | none => simp [hbg] at ht
  | some gb =>
    simp only [hbg] at ht
    obtain ⟨gb', hbg', hst⟩ := h v.zielGesetz gb hbg
    simp only [hbg']
    cases hi : gb v.index with
    | none => simp [hi] at ht
    | some s =>
      simp only [hi] at ht
      simp only [hst v.index s hi]
      exact ht

/-- **Satz (ehrliche Abgrenzung):** Ist das Zielgesetz im Bestand nicht enthalten (`b v.zielGesetz = none`),
    liefert `pruefeVerweis` `Ergebnis.gesetzNichtImBestand` und nie `Ergebnis.stelleFehlt`. -/
theorem gesetz_nicht_im_bestand_nie_fehler (b : Bestand) (v : Verweis) (h : b v.zielGesetz = none) :
    pruefeVerweis b v = .gesetzNichtImBestand ∧ pruefeVerweis b v ≠ .stelleFehlt := by
  simp [pruefeVerweis, h]

/-- **Satz (Brücke zu `Grundlagen.Befund.VerweisInsLeere`):** *Ausgewiesen:* entfaltet die Definition von
    `VerweisInsLeere` und `stelleBestehtAmStichtag`. Ein Verweis liefert am Stichtag `t` genau dann
    `Ergebnis.stelleFehlt`, wenn er im Sinn von `Grundlagen.Befund.VerweisInsLeere` ins Leere geht. -/
theorem stelleFehlt_gdw_verweisInsLeere {T : Type} (bestandAm : T → Bestand) (t : T) (v : Verweis) :
    pruefeVerweis (bestandAm t) v = .stelleFehlt ↔ VerweisInsLeere (stelleBestehtAmStichtag bestandAm) t v := by
  unfold VerweisInsLeere stelleBestehtAmStichtag
  simp

/-- **Satz (Übergangsrecht, `Grundlagen.Befund.TeilweiseLeer`):** *Ausgewiesen:* entfaltet die Definition von
    `TeilweiseLeer`. Trifft ein Verweis an einem Stichtag `tAlt` und liefert an einem anderen Stichtag `tNeu`
    `Ergebnis.stelleFehlt`, ist er über die Stichtage hinweg teilweise leer. -/
theorem verweis_teilweise_leer {T : Type} (bestandAm : T → Bestand) (tAlt tNeu : T) (v : Verweis)
    (hAlt : pruefeVerweis (bestandAm tAlt) v = .trifft)
    (hNeu : pruefeVerweis (bestandAm tNeu) v = .stelleFehlt) :
    TeilweiseLeer (stelleBestehtAmStichtag bestandAm) v := by
  refine ⟨⟨tNeu, ?_⟩, ⟨tAlt, ?_⟩⟩
  · exact (stelleFehlt_gdw_verweisInsLeere bestandAm tNeu v).mp hNeu
  · unfold stelleBestehtAmStichtag
    rw [hAlt]
    decide

/-! ## Beispiel: EPG § 19 Abs 2 Z 4 mit Übergangsrecht (§ 45 Abs 5 Z 2 EPG) -/

/-- Stichtag des EPaRÄG 2025: 1. August 2025 (§ 45 Abs 5 Z 1 und 2 EPG; Wortlaut und Quellen in `EPG.Begruendung`,
    `EPG.Nichtigkeit` und `Befunde.Register`). -/
def stichtagEPaRAeG2025 : Datum := ⟨2025, 8, 1⟩

/-- Ausschnitt des Bestands von § 5 Abs 1 EPG, abhängig vom Begründungstag der eingetragenen Partnerschaft nach
    der Übergangsregel § 45 Abs 5 Z 2 EPG: vor dem 1. August 2025 gilt die alte Fassung (Z 2 Doppelbindung,
    Z 3 Verwandte; Z 1 aufgehoben, NOR40199482), ab dem 1. August 2025 die neue Fassung (Z 1 Doppelbindung,
    Z 2 Verwandte, NOR40270619). Andere Gesetze (etwa ABGB) sind in diesem Ausschnitt nicht enthalten (`none`). -/
def epgBestandAmTag (begruendungstag : Datum) : Bestand :=
  fun gesetz =>
    if gesetz == "EPG" then
      some fun idx =>
        if begruendungstag.toTag < stichtagEPaRAeG2025.toTag then
          match idx with
          | 1 => some "§ 5 Abs 1 Z 2"
          | 2 => some "§ 5 Abs 1 Z 3"
          | _ => none
        else
          match idx with
          | 0 => some "§ 5 Abs 1 Z 1"
          | 1 => some "§ 5 Abs 1 Z 2"
          | _ => none
    else
      none

/-- Der Verweis in § 19 Abs 2 Z 4 EPG auf „§ 5 Abs 1 Z 3“ (Index 2 im Ausschnitt `epgBestandAmTag`). -/
def verweisEPG19Abs2Z4 : Verweis :=
  { quelle := "EPG § 19 Abs 2 Z 4", zielGesetz := "EPG", zielStelle := "§ 5 Abs 1 Z 3", index := 2 }

/-- **Beispiel (Übergangsrecht, Begründung vor dem 1. 8. 2025):** Für eine am 31. Juli 2025 begründete
    Partnerschaft gilt nach § 45 Abs 5 Z 2 EPG die alte Fassung; der Verweis trifft (reines Kernel-decide). -/
theorem epg_verweis_alt_trifft :
    pruefeVerweis (epgBestandAmTag ⟨2025, 7, 31⟩) verweisEPG19Abs2Z4 = .trifft ∧
    nichtTreffende (epgBestandAmTag ⟨2025, 7, 31⟩) [verweisEPG19Abs2Z4] = [] := by
  decide

/-- **Beispiel (Neufassung, Begründung ab dem 1. 8. 2025):** Für eine am 1. August 2025 begründete Partnerschaft
    fehlt § 5 Abs 1 Z 3 (`Ergebnis.stelleFehlt`, `Grundlagen.Befund.VerweisInsLeere`). -/
theorem epg_verweis_neu_fehlt :
    VerweisInsLeere (stelleBestehtAmStichtag epgBestandAmTag) ⟨2025, 8, 1⟩ verweisEPG19Abs2Z4 ∧
    nichtTreffende (epgBestandAmTag ⟨2025, 8, 1⟩) [verweisEPG19Abs2Z4] = [verweisEPG19Abs2Z4] := by
  refine ⟨?_, by decide⟩
  exact (stelleFehlt_gdw_verweisInsLeere epgBestandAmTag ⟨2025, 8, 1⟩ verweisEPG19Abs2Z4).mp (by decide)

/-- **Beispiel (Übergangsrecht über Begründungstage, `Grundlagen.Befund.TeilweiseLeer`):** Über die
    Begründungstage (`Grundlagen.Datum.Datum`) hinweg ist der Verweis in § 19 Abs 2 Z 4 EPG teilweise leer. -/
theorem epg_verweis_teilweise_leer :
    TeilweiseLeer (stelleBestehtAmStichtag epgBestandAmTag) verweisEPG19Abs2Z4 :=
  verweis_teilweise_leer epgBestandAmTag ⟨2025, 7, 31⟩ ⟨2025, 8, 1⟩ verweisEPG19Abs2Z4 (by decide) (by decide)

/-- **Gegenbeispiel (nicht im Bestand):** Ein Verweis ins nicht in `epgBestandAmTag` enthaltene ABGB liefert
    `Ergebnis.gesetzNichtImBestand`, nicht `Ergebnis.stelleFehlt`. -/
theorem abgb_nicht_im_epg_bestand :
    pruefeVerweis (epgBestandAmTag ⟨2025, 8, 1⟩)
      { quelle := "Beispiel", zielGesetz := "ABGB", zielStelle := "§ 1", index := 0 } = .gesetzNichtImBestand := by
  decide

/-- **Gegenbeispiel (unpassender Index):** Steht am angegebenen Index eine andere Stelle, liefert `pruefeVerweis`
    `Ergebnis.indexWeichtAb` und nicht `Ergebnis.stelleFehlt`. -/
theorem epg_falscher_index_weicht_ab :
    pruefeVerweis (epgBestandAmTag ⟨2025, 8, 1⟩)
      { quelle := "Beispiel", zielGesetz := "EPG", zielStelle := "§ 5 Abs 1 Z 2", index := 0 } =
      .indexWeichtAb "§ 5 Abs 1 Z 1" := by
  decide

end AustrianLawLean.Grundlagen.Verweispruefung
