import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bgld. GVG 2007: Welches Grundstück ist das, und gilt das Gesetz? (§§ 1 Abs 2 und 3, 2 Abs 2, 5 und 6)

Fassung: RIS, Burgenländisches Grundverkehrsgesetz 2007 (Bgld. GVG 2007), Gesetzesnummer `20000615`, CC BY 4.0.
Dokumentnummern: § 1 (`LBG40008787`, in Kraft seit 22. Juli 2008), § 2 (`LBG40015595`, seit 1. Jänner 2014).

Zitate (wörtlich, RIS):
* **§ 1 Abs 2:** „Den Bestimmungen dieses Gesetzes unterliegt der Verkehr mit 1. land- und forstwirtschaftlichen
  Grundstücken; 2. Baugrundstücken; 3. Grundstücken, wenn ausländische Staatsangehörige Rechte erwerben.“
* **§ 1 Abs 3:** „Den Bestimmungen dieses Gesetzes unterliegen nicht Grundstücke, die 1. in das Eisenbahnbuch
  eingetragen sind oder 2. nach raumplanungsrechtlichen Vorschriften weder land- und forstwirtschaftliche Grundstücke
  gemäß § 2 Abs. 1 noch Baugrundstücke gemäß § 2 Abs. 2 sind.“
* **§ 2 Abs 2:** „Grundstücke, die ganz oder teilweise im Rahmen eines land- und forstwirtschaftlichen Betriebs für
  land- und forstwirtschaftliche Zwecke genutzt werden“, „doch in einer für die Land- und Forstwirtschaft typischen Weise
  genutzt werden“, „Keine land- und forstwirtschaftlichen Grundstücke im Sinne dieses Gesetzes sind Baugrundstücke.“
* **§ 2 Abs 5:** „Grundstücke oder Grundstücksteile, die als Bauland im Sinne des § 14 Burgenländisches
  Raumplanungsgesetz, LGBl. Nr. 18/1969, in der jeweils geltenden Fassung, gewidmet sind“ (Z 1), „alle tatsächlich mit
  Gebäuden, die für Wohnzwecke geeignet sind, bebaute Grundstücke außerhalb des Baulands, soweit es sich nicht um
  land- und forstwirtschaftliche Grundstücke handelt.“ (Z 2)
* **§ 2 Abs 6:** „Freizeitwohnsitz ist ein Wohnsitz, der ausschließlich oder überwiegend dem vorübergehenden Wohnbedarf
  für Zwecke der Erholung oder Freizeitgestaltung dient. Gastgewerbebetriebe zur Beherbergung von Gästen, Kur- und
  Erholungsheime, die von öffentlichen Einrichtungen, Betrieben oder Einrichtungen der Jugendwohlfahrt erhalten werden,
  sowie Wohnräume, die im Rahmen der Privatzimmervermietung vermietet werden, gelten nicht als Freizeitwohnsitz.“

## Geltungsbeginn

Die Funktionen mit `stichtag` sagen vor dem 1. Jänner 2014 `none` (§ 2 gilt seit diesem Tag; § 1 seit 22. Juli 2008).
Frühere Fassungen sind nicht modelliert; § 33 wendet auf Rechtsgeschäfte vor dem Inkrafttreten das Grundverkehrsgesetz
1995 an.

## Lesarten

* § 2 Abs 2 und Abs 5 verweisen aufeinander. Gelesen wird so: Gewidmetes Bauland ist immer Baugrundstück (Z 1); ein
  anderes Grundstück mit landwirtschaftlicher Nutzung ist land- und forstwirtschaftlich; nur sonst macht ein Wohngebäude
  es zum Baugrundstück (Z 2).
* § 1 Abs 2 Z 3 (Grundstücke, wenn Ausländer erwerben) steht neben der Ausnahme des Abs 3 Z 2 für Grundstücke, die weder
  land- und forstwirtschaftlich noch Baugrundstücke sind. Ob Abs 3 auch Ausländer meint, lässt der Text offen: `offen`.
* Abs 3 Z 2 nennt „§ 2 Abs. 1“ und „§ 2 Abs. 2“, die Begriffe stehen aber in Abs 2 und 5 (wie in `BglGVG.Auslaender`
  vermerkt). Das Modell folgt den Begriffen.

## Nicht modelliert

* Ob ein Grundstück in einer für die Land- und Forstwirtschaft typischen Weise genutzt wird und ob die Flächenwidmung
  Bauland ist: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 2 und 3, 2 Abs 2, 5 und 6 Bgld. GVG 2007 | `nie_beides`, `eisenbahn_nie`

namespace AustrianLawLean.BglGVG.Ausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der modellierten Fassung des § 2. -/
def abFassung : Datum := ⟨2014, 1, 1⟩

/-- Die Nutzung nach § 2 Abs 2. -/
inductive Nutzung where
  /-- Ganz oder teilweise in einem Betrieb für land- und forstwirtschaftliche Zwecke genutzt. -/
  | imBetrieb
  /-- Ohne Betrieb, aber in der für Land- und Forstwirtschaft typischen Weise genutzt. -/
  | typisch
  /-- Landwirtschaftliche Bewirtschaftung ausgesetzt, ohne andere Benutzung (beendet die Eigenschaft nicht). -/
  | ausgesetzt
  /-- Sonst. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Tatsachen zum Grundstück. -/
structure Grundstueck where
  /-- § 2 Abs 5 Z 1: als Bauland gewidmet. -/
  bauland : Bool
  /-- § 2 Abs 5 Z 2: mit einem für Wohnzwecke geeigneten Gebäude bebaut. -/
  wohnbebaut : Bool
  nutzung : Nutzung
  /-- § 1 Abs 3 Z 1: in das Eisenbahnbuch eingetragen. -/
  eisenbahnbuch : Bool
  deriving Repr

/-- § 2 Abs 2: land- und forstwirtschaftlich genutzt und nicht Bauland.

    @key p2/abs2 -/
def landForst (g : Grundstueck) : Bool := !g.bauland && g.nutzung != .andere

/-- § 2 Abs 5: Baugrundstück.

    @key p2/abs5 -/
def baugrundstueck (g : Grundstueck) : Bool := g.bauland || (g.wohnbebaut && !landForst g)

/-- Kein Grundstück ist beides zugleich (§ 2 Abs 2 letzter Satz). -/
theorem nie_beides (g : Grundstueck) : ¬(landForst g = true ∧ baugrundstueck g = true) := by
  simp only [landForst, baugrundstueck]
  cases g.bauland <;> cases g.wohnbebaut <;> cases (g.nutzung != .andere) <;> simp

/-- Ein bewohnbarer Hof außerhalb des Baulands bleibt land- und forstwirtschaftlich, solange er so genutzt wird. -/
theorem hof_ist_landwirtschaft (g : Grundstueck) (hb : g.bauland = false) (hn : g.nutzung = .imBetrieb) :
    landForst g = true ∧ baugrundstueck g = false := by
  have h : landForst g = true := by
    have e : (Nutzung.imBetrieb != Nutzung.andere) = true := by decide
    simp [landForst, hb, hn, e]
  exact ⟨h, by simp [baugrundstueck, h, hb]⟩

/-- § 1 Abs 2 und 3: Unterliegt der Verkehr mit dem Grundstück dem Gesetz? `auslaendisch`: ausländische Staatsangehörige
    erwerben Rechte. `none` vor dem 1. Jänner 2014.

    @key p1/abs2
    @key p1/abs3 -/
def unterliegt (stichtag : Datum) (g : Grundstueck) (auslaendisch : Bool) : Option Wertung :=
  if Datum.lt stichtag abFassung then none
  else some (if g.eisenbahnbuch then .nein
    else if landForst g || baugrundstueck g then .ja
    else if auslaendisch then .offen else .nein)

/-- Was im Eisenbahnbuch steht, ist nie erfasst, auch nicht beim Erwerb durch Ausländer. -/
theorem eisenbahn_nie (stichtag : Datum) (g : Grundstueck) (a : Bool) (hs : Datum.lt stichtag abFassung = false)
    (h : g.eisenbahnbuch = true) : unterliegt stichtag g a = some .nein := by
  simp [unterliegt, hs, h]

/-- Land- und forstwirtschaftliche Grundstücke und Baugrundstücke außerhalb des Eisenbahnbuchs sind immer erfasst. -/
theorem erfasst (stichtag : Datum) (g : Grundstueck) (a : Bool) (hs : Datum.lt stichtag abFassung = false)
    (h : g.eisenbahnbuch = false) (hk : (landForst g || baugrundstueck g) = true) :
    unterliegt stichtag g a = some .ja := by
  unfold unterliegt
  rw [hk]
  simp [hs, h]

/-- Musterwerte: ein unbebautes, nicht gewidmetes Grundstück ohne Nutzung. -/
def musterGrund : Grundstueck := { bauland := false, wohnbebaut := false, nutzung := .andere, eisenbahnbuch := false }

example : unterliegt ⟨2026, 1, 1⟩ musterGrund false = some .nein
    ∧ unterliegt ⟨2026, 1, 1⟩ musterGrund true = some .offen
    ∧ unterliegt ⟨2026, 1, 1⟩ { musterGrund with bauland := true } false = some .ja
    ∧ unterliegt ⟨2026, 1, 1⟩ { musterGrund with wohnbebaut := true } false = some .ja
    ∧ unterliegt ⟨2026, 1, 1⟩ { musterGrund with nutzung := .ausgesetzt } false = some .ja
    ∧ unterliegt ⟨2026, 1, 1⟩ { musterGrund with bauland := true, eisenbahnbuch := true } true = some .nein
    ∧ unterliegt ⟨2013, 12, 31⟩ musterGrund false = none
    ∧ unterliegt ⟨2014, 1, 1⟩ musterGrund false = some .nein := by decide

/-! ## § 2 Abs 6: Freizeitwohnsitz -/

/-- Die Art der Unterkunft. -/
inductive Unterkunft where
  | wohnung
  | gastgewerbe
  /-- Kur- oder Erholungsheim öffentlicher Einrichtungen, Betriebe oder der Jugendwohlfahrt. -/
  | kurheim
  | privatzimmer
  deriving DecidableEq, Repr

/-- § 2 Abs 6: `zweck` ist die Wertung, ob der Wohnsitz ausschließlich oder überwiegend dem vorübergehenden Wohnbedarf
    für Erholung oder Freizeit dient. Gastgewerbe, Kurheime und Privatzimmer sind nie Freizeitwohnsitz. `none` vor dem
    1. Jänner 2014.

    @key p2/abs6 -/
def freizeitwohnsitz (stichtag : Datum) (u : Unterkunft) (zweck : Wertung) : Option Wertung :=
  if Datum.lt stichtag abFassung then none
  else some (match u with
    | .wohnung => zweck
    | .gastgewerbe | .kurheim | .privatzimmer => .nein)

/-- Außerhalb der Wohnung entsteht kein Freizeitwohnsitz, gleich wofür man dort wohnt. -/
theorem nur_wohnung (stichtag : Datum) (u : Unterkunft) (z : Wertung) (hs : Datum.lt stichtag abFassung = false)
    (h : u ≠ .wohnung) : freizeitwohnsitz stichtag u z = some .nein := by
  cases u <;> simp_all [freizeitwohnsitz]

example : freizeitwohnsitz ⟨2026, 1, 1⟩ .wohnung .ja = some .ja
    ∧ freizeitwohnsitz ⟨2026, 1, 1⟩ .wohnung .offen = some .offen
    ∧ freizeitwohnsitz ⟨2026, 1, 1⟩ .gastgewerbe .ja = some .nein
    ∧ freizeitwohnsitz ⟨2013, 12, 31⟩ .wohnung .ja = none := by decide

end AustrianLawLean.BglGVG.Ausnahmen
