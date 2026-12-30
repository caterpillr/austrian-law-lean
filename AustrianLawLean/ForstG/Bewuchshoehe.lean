import AustrianLawLean.ForstG.Wald

/-!
# Abweichende Bewuchshöhen bei Neubewaldung durch Naturverjüngung (Verordnung zu § 4 Abs 1a ForstG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Verordnung über die abweichende Bewuchshöhe bei Neubewaldung durch Naturverjüngung (BGBl. II Nr. 25/2003, Gesetzesnummer `20002487`), Art. 1
(`NOR40276469`, seit 3. März 2026); frühere Fassung 25. 1. 2003 bis 2. 3. 2026 (`NOR40039001`), ebenfalls gelesen. Forstgesetz 1975 § 4 Abs 1 Z 2 und Abs 1a (`NOR40054054`) und Anhang.

## Geltungsbeginn

Die Verordnung gilt seit dem 25. Jänner 2003. `bewuchshoeheCm` gibt für frühere Stichtage `none` (ob davor eine andere Verordnung galt, wurde nicht geprüft).
Geändert am 3. März 2026: Der Götterbaum (Ailanthus, bis dahin 6 m) steht nicht mehr in der Liste.

Zitate:
* **§ 4 Abs 1a ForstG:** „kann nach Maßgabe forstfachlicher Erfordernisse für bestimmte Baumarten eine von Abs. 1 Z 2 abweichende Bewuchshöhe festlegen.“
* **Art. 1 der Verordnung:** „1. 8 m für Alnus incana [Weiß-(Grau-)Erle] und Robinia pseudacacia (Robinie);“ „2. 6 m für Betula pendula (Birke), Corylus avellana (Hasel), Populus alba (Silberpappel), Populus canescens
  (Graupappel), Populus tremula (Zitterpappel), Salix alba (Silberweide), Salix caprea (Salweide) und Alnus glutinosa (Schwarzerle);“ „3. 1 m für Alnus viridis (Grünerle), Betula pubescens (Moorbirke), Pinus cembra
  (Zirbe), Pinus mugo (Bergkiefer, Latsche) und Quercus pubescens (Flaumeiche).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 30. Dezember 2026: Rechtssätze zum Titel der Verordnung (`Vwgh`, `Lvwg`, `Vfgh`: keiner). VwGH 2. 9. 2008, 2003/10/0278 (ECLI:AT:VWGH:2008:2003100278.X00, Entscheidungstext, kein Rechtssatz) betrifft eine
Waldfeststellung, in der die Verordnung auf einen vorwiegend mit Schwarzerlen bestockten Bewuchs angewandt wurde; zum gemischten Bewuchs folgt daraus im Modell nichts (Annahme 4). Zum Waldbegriff siehe `ForstG.Wald`.

## Modellannahmen

1. „Birke“ ist Betula pendula, die Moorbirke eine eigene Art; die Verordnung nennt sie mit den lateinischen Namen.
2. Für andere forstliche Arten (§ 1a Abs 1) gilt die Höhe von 3 m aus § 4 Abs 1 Z 2; für nicht forstlichen Bewuchs gibt das Modell `none`.
3. Der Götterbaum steht nicht im Anhang des Forstgesetzes in der geltenden Fassung. Ab dem 3. März 2026 gibt das Modell für ihn `none`: Ob sein Bewuchs forstlich ist (§ 1a Abs 1), wird nicht entschieden.
4. Gemischter Bewuchs: Welche Höhe gilt, wenn Arten mit verschiedenen Höhen zusammen stehen, sagt die Verordnung nicht. Eine Höhe gibt es nur, wenn alle genannten Arten dieselbe haben.
5. Eine Fläche, die nach einer früheren Höhe schon Wald geworden ist, bleibt außerhalb dieses Moduls; `neubewaldungNachArt` rechnet nur, ob die Voraussetzungen am Stichtag mit der dann geltenden Höhe erfüllt
   sind.

6. Gerechnet wird nur § 4 Abs 1 Z 2 (Überschirmung und Höhe). Wald ist die Fläche erst, wenn auch § 1a erfüllt ist (Mindestfläche 1 000 m², Breite 10 m, keine Ausnahme; `ForstG.Wald`).

## Befunde

* **Hängebirken zählen später, Zirben und Moorbirken früher (`birke_und_zirbe`):** Bei halber Überschirmung reichen 4 m hohe Hängebirken (Betula pendula) noch nicht, 1 m hohe Zirben und Moorbirken schon.
* **Die Höhe liegt immer zwischen 1 und 8 m (`hoehe_schranken`).**
* **Seit März 2026 ist der Götterbaum nicht mehr genannt (`goetterbaum_stichtag`).**

## Nicht modelliert

* Der Anhang des Forstgesetzes selbst, die Verordnung nach § 1a Abs 1a und die Bestimmungen, die schon ab dem Vorhandensein des Bewuchses gelten (§ 4 Abs 1 letzter Satz).

Zuordnung der übrigen Stellen:

* @nicht-modelliert 10010371/p4/abs1/satz1: Aufforstung (Saat oder Pflanzung) nach zehn Jahren: nicht Gegenstand der Verordnung.
* @nicht-modelliert 10010371/p4/abs1/z1: Aufforstung (Saat oder Pflanzung) nach zehn Jahren: nicht Gegenstand der Verordnung.
* @nicht-modelliert 10010371/p4/abs1/s1: Bestimmungen, die schon ab dem Vorhandensein des Bewuchses gelten: nicht Gegenstand der Verordnung.
* @nicht-modelliert 10010371/p4/abs2: Ersatzaufforstung und geförderte Aufforstung: nicht Gegenstand der Verordnung.
* @nicht-modelliert 10010371/p4/abs3: Ersatzaufforstung und geförderte Aufforstung: nicht Gegenstand der Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verordnung zu § 4 Abs 1a ForstG (Bewuchshöhen bei Naturverjüngung) | `birke_und_zirbe`, `hoehe_schranken`, `goetterbaum_stichtag`, `hoehere_bestockung_bleibt`

namespace AustrianLawLean.ForstG.Bewuchshoehe

open AustrianLawLean.Grundlagen

/-- Die Arten, die die Verordnung in einer der beiden Fassungen nennt, und alle übrigen. -/
inductive Baumart where
  | grauerle
  | robinie
  | goetterbaum
  | birke
  | hasel
  | silberpappel
  | graupappel
  | zitterpappel
  | silberweide
  | salweide
  | schwarzerle
  | gruenerle
  | moorbirke
  | zirbe
  | bergkiefer
  | flaumeiche
  /-- Jede in der Verordnung nicht genannte Art; `forstlich`: im Anhang oder in der Verordnung nach § 1a Abs 1a genannt. -/
  | andere (forstlich : Bool)
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Z 2 und Abs 1a ForstG mit Art. 1 der Verordnung: die maßgebliche Höhe in Zentimetern am Tag `stichtag`. `none`: vor dem 25. Jänner 2003, Götterbaum ab dem 3. März 2026 (Annahme 3) oder eine andere, nicht forstliche Art (Annahme 2).

@key 10010371/p4/abs1a
@key 20002487/art1 -/
def bewuchshoeheCm (art : Baumart) (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2003, 1, 25⟩ then none else
  match art with
  | .grauerle | .robinie => some 800
  | .birke | .hasel | .silberpappel | .graupappel | .zitterpappel | .silberweide | .salweide | .schwarzerle => some 600
  | .gruenerle | .moorbirke | .zirbe | .bergkiefer | .flaumeiche => some 100
  | .goetterbaum => if Datum.lt stichtag ⟨2026, 3, 3⟩ then some 600 else none
  | .andere forstlich => if forstlich then some 300 else none

/-- § 4 Abs 1 Z 2: Unterliegt eine Naturverjüngung der Art dem Gesetz (Überschirmung in Prozent, Höhe in Zentimetern)?

@key 10010371/p4/abs1/z2 -/
def neubewaldungNachArt (art : Baumart) (ueberschirmungProzent hoeheCm : Nat) (stichtag : Datum) : Option Bool :=
  (bewuchshoeheCm art stichtag).bind fun m => Wald.neubewaldungUnterliegt (.naturverjuengung ueberschirmungProzent hoeheCm) m stichtag

/-- Annahme 4: die Höhe für gemischten Bewuchs: nur wenn die erste und alle weiteren Arten dieselbe haben. -/
def gemischteHoeheCm (erste : Baumart) (weitere : List Baumart) (stichtag : Datum) : Option Nat :=
  (bewuchshoeheCm erste stichtag).bind fun m =>
    if weitere.all (fun a => decide (bewuchshoeheCm a stichtag = some m)) then some m else none

/-- Ab dem 25. Jänner 2003 liegt jede Höhe zwischen 1 und 8 m. -/
theorem hoehe_schranken (art : Baumart) (d : Datum) (m : Nat) (h : bewuchshoeheCm art d = some m) : 100 ≤ m ∧ m ≤ 800 := by
  unfold bewuchshoeheCm at h
  split at h
  · cases h
  · cases art <;> simp at h <;> omega

/-- Ist eine Naturverjüngung erfasst, so ist sie es auch mit höherem und dichterem Bewuchs. -/
theorem hoehere_bestockung_bleibt (art : Baumart) (u u' h h' : Nat) (d : Datum) (hu : u ≤ u') (hh : h ≤ h')
    (e : neubewaldungNachArt art u h d = some true) : neubewaldungNachArt art u' h' d = some true := by
  unfold neubewaldungNachArt at *
  cases hb : bewuchshoeheCm art d with
  | none => simp [hb] at e
  | some m =>
    simp only [hb, Option.bind_some, Wald.neubewaldungUnterliegt] at e ⊢
    split at e
    · cases e
    · rename_i hd
      simp only [Option.some.injEq, Bool.and_eq_true, decide_eq_true_eq] at e
      rw [ite_eq_right hd]
      simp only [Option.some.injEq, Bool.and_eq_true, decide_eq_true_eq]
      exact ⟨Nat.le_trans e.1 hu, Nat.le_trans e.2 hh⟩

/-- Die Gruppen der geltenden Fassung. -/
theorem hoehen_tabelle :
    [Baumart.grauerle, .robinie, .birke, .hasel, .silberpappel, .graupappel, .zitterpappel, .silberweide, .salweide, .schwarzerle,
      .gruenerle, .moorbirke, .zirbe, .bergkiefer, .flaumeiche, .andere true].map (fun a => bewuchshoeheCm a ⟨2026, 12, 30⟩) =
    [some 800, some 800, some 600, some 600, some 600, some 600, some 600, some 600, some 600, some 600,
      some 100, some 100, some 100, some 100, some 100, some 300] := by decide

/-- Birken mit 4 m sind bei halber Überschirmung noch nicht erfasst, mit 6 m schon; Zirben mit 1 m sind erfasst, mit 99 cm nicht; bei 49 % auch die Zirbe nicht. -/
theorem birke_und_zirbe :
    neubewaldungNachArt .birke 50 400 ⟨2026, 12, 30⟩ = some false ∧ neubewaldungNachArt .birke 50 600 ⟨2026, 12, 30⟩ = some true ∧
    neubewaldungNachArt .birke 50 599 ⟨2026, 12, 30⟩ = some false ∧
    neubewaldungNachArt .zirbe 50 100 ⟨2026, 12, 30⟩ = some true ∧ neubewaldungNachArt .zirbe 50 99 ⟨2026, 12, 30⟩ = some false ∧
    neubewaldungNachArt .zirbe 49 100 ⟨2026, 12, 30⟩ = some false ∧
    neubewaldungNachArt .robinie 80 799 ⟨2026, 12, 30⟩ = some false ∧ neubewaldungNachArt .robinie 80 800 ⟨2026, 12, 30⟩ = some true ∧
    neubewaldungNachArt (.andere true) 50 300 ⟨2026, 12, 30⟩ = some true ∧ neubewaldungNachArt (.andere false) 50 300 ⟨2026, 12, 30⟩ = none ∧
    neubewaldungNachArt .moorbirke 50 400 ⟨2026, 12, 30⟩ = some true := by decide

/-- Der Götterbaum hat bis 2. März 2026 die Höhe von 6 m, ab 3. März 2026 gibt das Modell keine; vor dem 25. Jänner 2003 rechnet es nicht (allgemein: `vor_verordnung_keine_hoehe`). -/
theorem goetterbaum_stichtag :
    bewuchshoeheCm .goetterbaum ⟨2026, 3, 2⟩ = some 600 ∧ bewuchshoeheCm .goetterbaum ⟨2026, 3, 3⟩ = none ∧
    bewuchshoeheCm .birke ⟨2003, 1, 25⟩ = some 600 ∧ bewuchshoeheCm .birke ⟨2003, 1, 24⟩ = none ∧
    neubewaldungNachArt .goetterbaum 80 900 ⟨2026, 12, 30⟩ = none := by decide

/-- Vor dem 25. Jänner 2003 gibt das Modell für keine Art eine Höhe. -/
theorem vor_verordnung_keine_hoehe (art : Baumart) (d : Datum) (h : Datum.lt d ⟨2003, 1, 25⟩ = true) :
    bewuchshoeheCm art d = none := by
  simp [bewuchshoeheCm, h]

/-- Gemischter Bewuchs: Birke und Hasel haben dieselbe Höhe, Birke und Zirbe nicht. -/
theorem gemischt_beispiele :
    gemischteHoeheCm .birke [.hasel, .salweide] ⟨2026, 12, 30⟩ = some 600 ∧
    gemischteHoeheCm .birke [.zirbe] ⟨2026, 12, 30⟩ = none ∧
    gemischteHoeheCm .zirbe [] ⟨2026, 12, 30⟩ = some 100 := by decide

end AustrianLawLean.ForstG.Bewuchshoehe
