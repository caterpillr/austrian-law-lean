import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Bautechnikgesetz 2013: Einfriedungen und Lärmschutzwände (§ 49)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Fassung am 31. Dezember 2026 (Gesetzesnummer 20000726). § 49 (`LOO40022299`, seit
1. September 2021, Anm. LGBl. Nr. 56/2021). Vorfassung `LOO40013739` (1. Juli 2013 bis 31. August 2021): 2 m über dem Erdboden, und
zwar über dem jeweils höher gelegenen natürlichen Gelände, ohne das Verbot der Überschreitung für Sichtschutz. Vor dem 1. Juli 2013
`offen`.

Zitate (wörtlich):
* **§ 49 Abs 2:** „Soweit in anderen Rechtsvorschriften oder im Bebauungsplan nichts anderes festgelegt ist, dürfen Einfriedungen eine
  Höhe von 2 m über dem natürlichen Gelände nicht überschreiten, außer der Verwendungszweck erfordert eine größere Höhe. Eine
  Überschreitung der Höhe für Zwecke des Sichtschutzes ist jedoch nicht zulässig.“
* **§ 49 Abs 3:** „dass die im Abs. 2 festgelegte Höhenbeschränkung nur überschritten werden darf, soweit dies zur Erreichung eines
  ausreichenden Lärmschutzes erforderlich ist.“
* **§ 49 Abs 4:** „Stützmauern einschließlich allfälliger Absturzsicherungen gelten nicht als Einfriedungen oder Lärm- und
  Schallschutzwände im Sinn dieses Landesgesetzes.“

## Annahmen und Lesarten

1. Höhe in cm über dem natürlichen Gelände; 2 m sind genau 200 cm (200 erlaubt, 201 nicht ohne Grund).
2. **Sichtschutz.** Satz 2 schließt die Überschreitung „für Zwecke des Sichtschutzes“ aus, auch wenn sonst ein Zweck vorliegt. Dient
   die Höhe über 2 m dem Sichtschutz **und** ist zugleich für den Verwendungszweck erforderlich, ist das Ergebnis `offen` (der Wortlaut
   sagt nicht, ob dann der erforderliche Teil genügt).
3. „nur … soweit erforderlich“ (Lärmschutz, Abs 3) ist eine Wertung; die erforderliche Höhe ist keine Zahl des Gesetzes.
4. Ein anderes Maß aus anderen Rechtsvorschriften oder dem Bebauungsplan ist nicht bekannt: Eingabe `andereRegel`, Ergebnis `offen`.

## Geltungsbereich

Vorausgesetzt ist, dass für das Vorhaben auch die Oö. Bauordnung 1994 gilt (§ 1 Abs 3).

## Geltungsbeginn

§ 49 gilt in der geltenden Fassung seit 1. September 2021, in der Vorfassung seit 1. Juli 2013. Die Höhe ist in der Vorfassung über dem
höher gelegenen Gelände zu messen; die Eingabe `hoeheCm` ist jeweils nach der am Stichtag geltenden Messweise anzugeben. Übergangsrecht: Beim Inkrafttreten der Novelle LGBl. Nr. 56/2021 (1. September 2021) anhängige individuelle Verwaltungsverfahren sind nach den bisherigen Vorschriften weiterzuführen (Art II Abs 2); das Modell rechnet nach dem Stichtag und bildet das nicht ab.

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach ‚Bautechnikgesetz Einfriedung‘ (VwGH: 19 Treffer, die zehn jüngsten gelesen) und ‚Bautechnikgesetz‘ (LVwG
Oberösterreich: 5 Treffer, alle gelesen) gesucht. Die Normensuche zu § 49 (VwGH, LVwG) ergab keine Treffer. VwGH Ra 2026/05/0042 (22. April
2026) und 2023/05/0191 (27. September 2023) sind Zurückweisungsbeschlüsse, die die Einordnung durch das Landesverwaltungsgericht
(Lärmschutzwand bzw. Stützmauer) wiedergeben; die Einordnung der Anlage ist darum eine Eingabe (`Art`). Keine Entscheidung ist im
Modell verwertet.

## Befunde

* Seit September 2021 sagt das Modell bei einer Einfriedung über 2 m, die dem Sichtschutz dient, nie, die Höhenregel stehe nicht
  entgegen: ohne andere Erforderlichkeit ist sie zu hoch, sonst offen (`sichtschutz_nie_hoeher`).
* Vor dem 1. September 2021 kannte § 49 das Sichtschutzverbot nicht: ein höherer Sichtschutz konnte, wenn der Verwendungszweck ihn
  erforderte, zulässig sein (`sichtschutz_erst_seit_2021`).

## Nicht modelliert

* § 53 Abs 3 Satz 2 (weitere Ausnahmen der Baubehörde im Einzelfall bei Änderungen an am 1. Juli 2013 bestehenden Anlagen):
  `zuHoch` gilt vorbehaltlich eines solchen Bescheids.
* § 49 Abs 1 (allgemeine Erfordernisse des § 3); Bewilligungs- und Anzeigepflicht nach der Oö. Bauordnung 1994; Abstände.

## Stellen ohne Modell

@nicht-modelliert 20000726/p49/abs1: Verweis auf die allgemeinen Erfordernisse des § 3, die nicht modelliert sind
-/

-- Modultabelle: Oö. BauTG § 49 (Höhe von Einfriedungen und Lärmschutzwänden, Sichtschutz, Stützmauern) | `sichtschutz_nie_hoeher`, `bis_zwei_meter`

namespace AustrianLawLean.OoeBauTG.Einfriedung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn des Gesetzes. -/
def beginn : Datum := ⟨2013, 7, 1⟩

/-- Beginn der Fassung mit dem Sichtschutzverbot. -/
def beginnSichtschutzverbot : Datum := ⟨2021, 9, 1⟩

/-- Art der Anlage. -/
inductive Art where
  /-- Einfriedung (Zaun, Mauer als Abgrenzung). -/
  | einfriedung
  /-- Lärm- oder Schallschutzwand. -/
  | laermschutzwand
  /-- Stützmauer samt Absturzsicherung. -/
  | stuetzmauer
  deriving DecidableEq, Repr

/-- Sachverhalt. -/
structure Anlage where
  /-- Art. -/
  art : Art
  /-- Höhe über dem natürlichen Gelände in cm. -/
  hoeheCm : Nat
  /-- Andere Rechtsvorschrift oder Bebauungsplan legt ein anderes Maß fest. -/
  andereRegel : Bool
  /-- Die Überhöhe dient dem Sichtschutz. -/
  sichtschutz : Bool
  /-- Der Verwendungszweck (bei Lärmschutzwänden: ausreichender Lärmschutz) erfordert die Höhe. -/
  erforderlich : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis der Höhenprüfung. -/
inductive Ergebnis where
  /-- Die Höhe des § 49 ist eingehalten oder überschritten aus zugelassenem Grund. -/
  | hoehenmassSteht
  /-- Höher als erlaubt. -/
  | zuHoch
  /-- § 49 Abs 2 gilt für die Anlage nicht. -/
  | nichtErfasst
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Höhenprüfung. `hoehenmassSteht` heißt nur: diese Höhenregel steht nicht entgegen.
    @key 20000726/p49/abs2
    @key 20000726/p49/abs3
    @key 20000726/p49/abs4 -/
def hoehe (stichtag : Datum) (a : Anlage) : Ergebnis :=
  if stichtag.lt beginn then .offen
  else match a.art with
    | .stuetzmauer => .nichtErfasst
    | art =>
      if a.andereRegel then .offen
      else if a.hoeheCm ≤ 200 then .hoehenmassSteht
      else match art, a.sichtschutz && !stichtag.lt beginnSichtschutzverbot, a.erforderlich with
        | .einfriedung, true, .nein => .zuHoch
        | .einfriedung, true, _ => .offen
        | _, _, .ja => .hoehenmassSteht
        | _, _, .nein => .zuHoch
        | _, _, .offen => .offen

/-! ## Sätze und Beispiele -/

/-- Beispiel: ein Zaun. -/
def muster : Anlage := { art := .einfriedung, hoeheCm := 200, andereRegel := false, sichtschutz := false, erforderlich := .nein }

/-- Bis einschließlich 2 m steht diese Höhenregel nicht entgegen. -/
theorem bis_zwei_meter (s : Datum) (hs : s.lt beginn = false) (a : Anlage) (h1 : a.art ≠ .stuetzmauer) (h2 : a.andereRegel = false)
    (h3 : a.hoeheCm ≤ 200) : hoehe s a = .hoehenmassSteht := by
  unfold hoehe
  cases ha : a.art <;> simp_all

/-- Befund: Für eine Einfriedung über 2 m, die dem Sichtschutz dient, ist das Ergebnis seit September 2021 nie `hoehenmassSteht`
    (zu hoch oder offen). -/
theorem sichtschutz_nie_hoeher (s : Datum) (hn : s.lt beginnSichtschutzverbot = false) (a : Anlage) (ha : a.art = .einfriedung)
    (hs : a.sichtschutz = true) (h : 200 < a.hoeheCm) : hoehe s a ≠ .hoehenmassSteht := by
  unfold hoehe
  split
  · simp
  · rw [ha]
    simp only []
    have h1 : ¬ a.hoeheCm ≤ 200 := by omega
    by_cases hr : a.andereRegel = true
    · simp [hr]
    · simp [hr, h1, hs, hn]
      split <;> simp

/-- Befund: Ein höherer, erforderlicher Sichtschutz stand bis 31. August 2021 nicht entgegen, seit 1. September 2021 ist er `offen`,
    und ohne Erforderlichkeit war er immer zu hoch. -/
theorem sichtschutz_erst_seit_2021 :
    hoehe ⟨2021, 8, 31⟩ { muster with hoeheCm := 230, sichtschutz := true, erforderlich := .ja } = .hoehenmassSteht ∧
    hoehe ⟨2021, 9, 1⟩ { muster with hoeheCm := 230, sichtschutz := true, erforderlich := .ja } = .offen ∧
    hoehe ⟨2021, 8, 31⟩ { muster with hoeheCm := 230, sichtschutz := true } = .zuHoch := by decide

/-- Stützmauern sind von § 49 Abs 2 nicht erfasst (ausgewiesen: entfaltet die Definition). -/
theorem stuetzmauer_nicht_erfasst (s : Datum) (hs : s.lt beginn = false) (a : Anlage) (ha : a.art = .stuetzmauer) :
    hoehe s a = .nichtErfasst := by
  unfold hoehe
  rw [hs, ha]
  rfl

example : hoehe ⟨2026, 1, 1⟩ muster = .hoehenmassSteht ∧
    hoehe ⟨2026, 1, 1⟩ { muster with hoeheCm := 201 } = .zuHoch ∧
    hoehe ⟨2026, 1, 1⟩ { muster with hoeheCm := 201, erforderlich := .ja } = .hoehenmassSteht ∧
    hoehe ⟨2026, 1, 1⟩ { muster with hoeheCm := 201, sichtschutz := true, erforderlich := .ja } = .offen ∧
    hoehe ⟨2026, 1, 1⟩ { muster with hoeheCm := 250, sichtschutz := true } = .zuHoch ∧
    hoehe ⟨2026, 1, 1⟩ { muster with art := .laermschutzwand, hoeheCm := 300, sichtschutz := true, erforderlich := .ja }
      = .hoehenmassSteht ∧
    hoehe ⟨2026, 1, 1⟩ { muster with art := .stuetzmauer, hoeheCm := 900 } = .nichtErfasst ∧
    hoehe ⟨2026, 1, 1⟩ { muster with andereRegel := true } = .offen ∧
    hoehe ⟨2013, 6, 30⟩ muster = .offen := by decide

/-- Nichtleerheit der allgemeinen Sätze. -/
example : hoehe ⟨2026, 1, 1⟩ { muster with hoeheCm := 210, sichtschutz := true } ≠ .hoehenmassSteht :=
  sichtschutz_nie_hoeher _ (by decide) _ rfl rfl (by decide)

example : hoehe ⟨2026, 1, 1⟩ muster = .hoehenmassSteht :=
  bis_zwei_meter _ (by decide) _ (by decide) rfl (by decide)

example : hoehe ⟨2026, 1, 1⟩ { muster with art := .stuetzmauer } = .nichtErfasst :=
  stuetzmauer_nicht_erfasst _ (by decide) _ rfl

end AustrianLawLean.OoeBauTG.Einfriedung
