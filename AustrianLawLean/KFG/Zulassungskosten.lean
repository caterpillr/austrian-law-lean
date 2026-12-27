import AustrianLawLean.Grundlagen.Datum

/-!
# Kostenersatz für die Zulassung eines Autos (§ 40b Abs 7 und 8 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 40b (`NOR40277023`).

* **Kostenersatz:** Die Zulassungsstelle darf seit 7. April 2025 höchstens 65,60 Euro verlangen.
* **Damit abgegolten:** alles, was mit der Zulassung zusammenhängt, auch die Abmeldung und Eintragungen.
* **Extra zu zahlen:** Kennzeichentafeln, Pickerl und der Zulassungsschein als Scheckkarte.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (`KFG 1967 §40b`, nur Rechtssätze): 3 Treffer beim VwGH, beim OGH, VfGH und BVwG keine. Zum Kostenersatz sagt keiner etwas.

## Zweifel

* **Neuer Zulassungsschein nach Verlust und Ähnliches:** Abs 7 nennt für solche Vorgänge keinen eigenen Kostenersatz. Ausdrücklich abgegolten sind nur Abmeldung und Eintragungen. Ergebnis `none`.
* **Vor 2. Mai 2018:** nicht gerechnet, Ergebnis `none`.

## Nicht modelliert

* @nicht-modelliert 10011384/p40b/abs8: Anpassung an den Verbraucherpreisindex. Gerechnet sind die kundgemachten Beträge.
* Andere Kosten, etwa Gebühren nach dem Gebührengesetz oder die Normverbrauchsabgabe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 40b Abs 7 und 8 KFG: höchster Kostenersatz der Zulassungsstelle | `kostenersatz_stufen`, `abmeldung_ohne_kostenersatz`

namespace AustrianLawLean.KFG.Zulassungskosten

open AustrianLawLean.Grundlagen (Datum)

/-- Was die Zulassungsstelle macht. -/
inductive Vorgang where
  | zulassung
  /-- Zulassungsschein bei einer eingeschränkten Zulassung. -/
  | scheinBeiEingeschraenkterZulassung
  | ueberstellungsfahrt
  | probekennzeichen
  /-- Mit dem Kostenersatz für die Zulassung schon abgegolten. -/
  | abmeldung
  /-- Eintragungen, ebenfalls schon abgegolten. -/
  | eintragung
  /-- Anderer Vorgang ohne Zulassung, etwa ein neuer Zulassungsschein nach Verlust. -/
  | andererVorgang
  deriving DecidableEq, Repr

/-- § 40b Abs 7 Satz 2 und 3: Der höchste Kostenersatz in Cent am Tag `tag`, nach den Kundmachungen BGBl. II Nr. 89/2018, 119/2022, 78/2023 und 56/2025. `none`: vor dem 2. Mai 2018, hier nicht gerechnet.
    * @key 10011384/p40b/abs7/satz2
    * @key 10011384/p40b/abs7/satz3
    * @key 10011384/p40b/abs10/satz2 -/
def hoechsterSatzCent (tag : Datum) : Option Nat :=
  if Datum.le ⟨2025, 4, 7⟩ tag then some 6560
  else if Datum.le ⟨2023, 4, 3⟩ tag then some 6080
  else if Datum.le ⟨2022, 4, 4⟩ tag then some 5470
  else if Datum.le ⟨2018, 5, 2⟩ tag then some 4970
  else none

/-- § 40b Abs 7: Wie viel Cent Kostenersatz darf die Zulassungsstelle für diesen Vorgang höchstens verlangen? Eine Verwaltungsabgabe gibt es nicht. `none`: nicht gerechnet oder ungeklärt.
    * @key 10011384/p40b/abs7/satz1
    * @key 10011384/p40b/abs7/satz4 -/
def kostenersatzCent (v : Vorgang) (tag : Datum) : Option Nat :=
  match v with
  | .abmeldung | .eintragung => some 0
  | .andererVorgang => none
  | _ => hoechsterSatzCent tag

/-- Was man dazu bekommt. -/
inductive Beigabe where
  | kennzeichentafeln
  /-- Begutachtungsplakette, also das Pickerl. -/
  | plakette
  /-- Zulassungsschein als Scheckkarte. -/
  | scheckkarte
  | papierschein
  deriving DecidableEq, Repr

/-- § 40b Abs 7 Satz 5: Wird das gesondert verrechnet?
    * @key 10011384/p40b/abs7/satz5 -/
def gesondertVerrechnet : Beigabe → Bool
  | .papierschein => false
  | _ => true

/-! ### Sätze -/

/-- **Höchstbetrag:** 65,60 Euro seit 7. April 2025, davor 60,80, 54,70 und 49,70 Euro. -/
theorem kostenersatz_stufen :
    kostenersatzCent .zulassung ⟨2026, 12, 27⟩ = some 6560 ∧ kostenersatzCent .zulassung ⟨2025, 4, 7⟩ = some 6560 ∧ kostenersatzCent .zulassung ⟨2025, 4, 6⟩ = some 6080 ∧ kostenersatzCent .zulassung ⟨2023, 4, 3⟩ = some 6080 ∧
    kostenersatzCent .zulassung ⟨2023, 4, 2⟩ = some 5470 ∧ kostenersatzCent .zulassung ⟨2022, 4, 4⟩ = some 5470 ∧ kostenersatzCent .zulassung ⟨2022, 4, 3⟩ = some 4970 ∧ kostenersatzCent .zulassung ⟨2018, 5, 2⟩ = some 4970 ∧
    kostenersatzCent .zulassung ⟨2018, 5, 1⟩ = none := by decide

/-- **Abmelden kostet nichts extra,** an keinem Tag. Für Überstellungs- und Probekennzeichen gilt derselbe Höchstbetrag wie für die Zulassung. -/
theorem abmeldung_ohne_kostenersatz (t : Datum) :
    kostenersatzCent .abmeldung t = some 0 ∧ kostenersatzCent .eintragung t = some 0 ∧ kostenersatzCent .ueberstellungsfahrt t = kostenersatzCent .zulassung t ∧
    kostenersatzCent .probekennzeichen t = kostenersatzCent .zulassung t ∧ kostenersatzCent .scheinBeiEingeschraenkterZulassung t = kostenersatzCent .zulassung t ∧ kostenersatzCent .andererVorgang t = none := ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Extra zu zahlen:** Tafeln, Pickerl und Scheckkarte, nicht der Zulassungsschein auf Papier. -/
theorem gesondert_verrechnet : gesondertVerrechnet .kennzeichentafeln = true ∧ gesondertVerrechnet .plakette = true ∧ gesondertVerrechnet .scheckkarte = true ∧ gesondertVerrechnet .papierschein = false := by decide

end AustrianLawLean.KFG.Zulassungskosten
