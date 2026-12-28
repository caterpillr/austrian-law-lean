import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WrWettG.Spielerschutz

/-!
# Wiener Wettengesetz: Verbotene Ereignisse und wer dafür bestraft wird (§§ 24 Abs 1 Z 16 bis 18, 25)

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000511): § 24 (`LWI40014291`), § 25
(`LWI40012683`). Zum Geltungsbeginn verglichen: § 25 am 1. Jänner 2017 (`LWI40011150`).

Kernzitate (wörtlich):

* **§ 25 Abs 1 Z 2 und 3:** „Verboten ist die Ausübung der Tätigkeit als Wettunternehmerin und Wettunternehmer […] auf Ereignisse,
  die die Tötung oder Verletzung von Menschen oder Tieren zum Inhalt haben“ und „auf Ereignisse, durch die Menschen insbesondere
  auf Grund ihres Geschlechts, ihrer ethnischen Zugehörigkeit, ihrer Religion sowie Weltanschauung, ihrer sexuellen Orientierung
  oder einer Behinderung herabgesetzt werden“.
* **§ 25 Abs 2:** „Wetten auf Hunderennen und Wetten im Zusammenhang mit sport-ähnlichen Veranstaltungen, die offenkundig
  vornehmlich zum Abschluss von Wetten ausgetragen werden, sind nicht als Wetten aus Anlass sportlicher Veranstaltungen zu
  qualifizieren und somit unzulässig.“
* **§ 24 Abs 1 Z 18:** „der Wettunternehmerin oder dem Wettunternehmer Wettterminals oder sonstige technische Hilfsmittel, mit denen
  gegen die Bestimmungen dieses Gesetzes verstoßen wird, zur Verfügung stellt, obwohl diese Person von der rechtswidrigen
  Verwendung dieser Geräte wusste oder hätte wissen müssen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 25 gilt in dieser Gliederung seit dem 7. Juli 2018; die Stammfassung hatte als Z 1 „ohne Bewilligung“ und zählte danach weiter
(heutige Z 2 war Z 3). Die Funktionen geben davor `none`. Abs 2 stand schon in der Stammfassung; für die einheitliche Schwelle
gilt auch dort `none`. Die Strafziffern des § 24 Abs 1 sind seit dem 7. August 2019 verglichen; davor `none`.

## Rechtsprechung

Abgefragt (nur VwGH): `ris.py judikatur "WettenG Wr §25" --gericht Vwgh` (32 Treffer, 10 gezeigt, alle zu Livewetten; diese
rechnet `Spielerschutz.Livewette`). Keine Entscheidung unter den gezeigten zu Abs 1 Z 2 und 3 oder Abs 2.

## Befunde

* **Ein Boxkampf ist nicht schon deshalb verboten.** Der Wortlaut fragt, ob die Tötung oder Verletzung der „Inhalt“ des Ereignisses
  ist, und entscheidet damit nicht über Sportarten, bei denen Verletzungen nur vorkommen: Die Einordnung ist eine Wertung.
* **Hunderennen sind unzulässig, ohne jede Wertung** (§ 25 Abs 2, `hunderennen_verboten`); bei „sport-ähnlichen“ Veranstaltungen
  entscheidet, ob sie offenkundig vornehmlich zum Wetten ausgetragen werden.
* **Wer nur das Gerät liefert, haftet bei Kenntnis oder Kennenmüssen** (§ 24 Abs 1 Z 18), ohne Mindeststrafe; wer den Abschluss
  verbotener Wetten in seinem Lokal duldet (Z 17), hat die Mindeststrafe von 2 200 Euro (§ 24 Abs 3, `Spielerschutz.mindeststrafeCent`).

## Nicht modelliert

* § 25 Abs 1 Z 1 und 4 (Minderjährige, Livewetten): in `Spielerschutz`.
* Die Frage, ob eine Wette auf ein Ereignis, das nicht sportlich ist, unter dieses Gesetz fällt (§ 2 Z 6 nennt nur sportliche
  Ereignisse; dazu das Glücksspielgesetz).
* Die Strafbemessung und § 24 Abs 1 Z 1 bis 15 (Ziffern anderer Module).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24 Abs 1 Z 16 bis 18, 25 Wiener Wettengesetz | `hunderennen_verboten`, `duldung_hat_mindeststrafe`

namespace AustrianLawLean.WrWettG.Verbote

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ein Ereignis, auf das gewettet werden soll. -/
structure Ereignis where
  hunderennen : Bool
  /-- § 25 Abs 2: sport-ähnliche Veranstaltung. -/
  sportaehnlich : Bool
  /-- § 25 Abs 2: „offenkundig vornehmlich zum Abschluss von Wetten ausgetragen“. -/
  vornehmlichZumWetten : Wertung
  /-- § 25 Abs 1 Z 2: die Tötung oder Verletzung von Menschen oder Tieren ist Inhalt des Ereignisses. -/
  toetungOderVerletzungInhalt : Wertung
  /-- § 25 Abs 1 Z 3: Menschen werden durch das Ereignis herabgesetzt. -/
  herabsetzend : Wertung

/-- Ein gewöhnliches Sportereignis. -/
def musterEreignis : Ereignis :=
  { hunderennen := false, sportaehnlich := false, vornehmlichZumWetten := .nein, toetungOderVerletzungInhalt := .nein,
    herabsetzend := .nein }

/-- § 25 Abs 1 Z 2 und 3 und Abs 2: Ist die Wette auf dieses Ereignis verboten? `nein` heißt nur: nicht nach diesen
    Bestimmungen (Alter, Livewetten und Bewilligung sind eigene Regeln). `none` vor dem 7. Juli 2018. -/
def verboten (stichtag : Datum) (e : Ereignis) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 7⟩ then none
  else some (Wertung.oder (Wertung.ofBool e.hunderennen)
    (Wertung.oder (Wertung.und (Wertung.ofBool e.sportaehnlich) e.vornehmlichZumWetten)
      (Wertung.oder e.toetungOderVerletzungInhalt e.herabsetzend)))

/-- Befund: Ein Hunderennen ist verboten, gleich wie die übrigen Merkmale liegen. -/
theorem hunderennen_verboten (s : Datum) (hs : Datum.lt s ⟨2018, 7, 7⟩ = false) (e : Ereignis) (h : e.hunderennen = true) :
    verboten s e = some .ja := by
  unfold verboten
  simp only [hs, h, Bool.false_eq_true, ↓reduceIte, Wertung.ofBool, Option.some.injEq]
  cases Wertung.oder (Wertung.und (Wertung.ofBool e.sportaehnlich) e.vornehmlichZumWetten)
    (Wertung.oder e.toetungOderVerletzungInhalt e.herabsetzend) <;> rfl

example : verboten ⟨2026, 3, 1⟩ { musterEreignis with hunderennen := true } = some .ja :=
  hunderennen_verboten _ (by decide) _ rfl

/-- Beispiele: gewöhnliches Sportereignis nicht verboten; Kampf mit offener Einordnung offen; sport-ähnliche Veranstaltung nur
    wenn sie vornehmlich zum Wetten ausgetragen wird; vor dem 7. Juli 2018 keine Antwort. -/
example : verboten ⟨2018, 7, 7⟩ musterEreignis = some .nein ∧
    verboten ⟨2026, 3, 1⟩ { musterEreignis with toetungOderVerletzungInhalt := .offen } = some .offen ∧
    verboten ⟨2026, 3, 1⟩ { musterEreignis with sportaehnlich := true } = some .nein ∧
    verboten ⟨2026, 3, 1⟩ { musterEreignis with sportaehnlich := true, vornehmlichZumWetten := .ja } = some .ja ∧
    verboten ⟨2026, 3, 1⟩ { musterEreignis with vornehmlichZumWetten := .ja } = some .nein ∧
    verboten ⟨2026, 3, 1⟩ { musterEreignis with herabsetzend := .ja } = some .ja ∧
    verboten ⟨2018, 7, 6⟩ { musterEreignis with hunderennen := true } = none := by decide

/-! ## § 24 Abs 1 Z 16 bis 18: Wer begeht die Übertretung? -/

/-- In welcher Rolle jemand beteiligt ist. -/
inductive Rolle where
  /-- Z 16: Wettunternehmerin oder Wettunternehmer, die gegen § 25 verstößt oder die Teilnahme ermöglicht. -/
  | wettunternehmer
  /-- Z 17: duldet in einem allgemein zugänglichen Betriebsraum oder als Inhaberin einer Betriebsstätte. -/
  | duldetImLokal
  /-- Z 18: stellt Geräte zur Verfügung. -/
  | geraetelieferant
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Z 16 bis 18: Ziffer der Übertretung, `none` wenn die Merkmale dieser Rolle nicht erfüllt sind. `verstossOderDuldung`:
    die Handlung der Rolle (verstoßen oder ermöglichen, dulden, zur Verfügung stellen) liegt vor; `wussteOderMusste` und `geraeteVerstossen`
    („mit denen gegen die Bestimmungen dieses Gesetzes verstoßen wird“): nur für Z 18. `none` heißt ‚Merkmale dieser Rolle nicht
    erfüllt‘ oder ‚vor dem 7. August 2019‘. -/
def ziffer (stichtag : Datum) (rolle : Rolle) (verstossOderDuldung wussteOderMusste geraeteVerstossen : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2019, 8, 7⟩ || !verstossOderDuldung then none
  else match rolle with
    | .wettunternehmer => some 16
    | .duldetImLokal => some 17
    | .geraetelieferant => if wussteOderMusste && geraeteVerstossen then some 18 else none

/-- Befund: Wer im Lokal duldet, hat die Mindeststrafe von 2 200 Euro, wer nur Geräte liefert, keine. -/
theorem duldung_hat_mindeststrafe (s : Datum) (w : Bool) (z : Nat) (g : Bool) (h : ziffer s .duldetImLokal true w g = some z) :
    Spielerschutz.mindeststrafeCent z = 220000 := by
  unfold ziffer at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    subst h
    rfl

example : Spielerschutz.mindeststrafeCent 17 = 220000 :=
  duldung_hat_mindeststrafe ⟨2026, 3, 1⟩ false 17 false (by decide)

example : ziffer ⟨2026, 3, 1⟩ .wettunternehmer true false false = some 16 ∧ ziffer ⟨2026, 3, 1⟩ .geraetelieferant true true true = some 18 ∧
    ziffer ⟨2026, 3, 1⟩ .geraetelieferant true true false = none ∧ ziffer ⟨2026, 3, 1⟩ .geraetelieferant true false true = none ∧
    ziffer ⟨2026, 3, 1⟩ .duldetImLokal false true true = none ∧
    Spielerschutz.mindeststrafeCent 18 = 0 ∧ ziffer ⟨2019, 8, 6⟩ .wettunternehmer true true true = none := by decide

end AustrianLawLean.WrWettG.Verbote
