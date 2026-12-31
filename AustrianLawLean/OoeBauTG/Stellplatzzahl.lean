import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichische Bautechnikverordnung 2013: Zahl der Stellplätze für Kraftfahrzeuge und Fahrräder (§§ 15 bis 17)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Fassung am 31. Dezember 2026 (Gesetzesnummer `20000727`). § 15 (`LOO40021336`, seit 1. September
2020), § 16 (`LOO40026411`, seit 1. Oktober 2025), § 17 (`LOO40026412`, seit 1. Oktober 2025). Frühere Fassungen sind nicht gelesen:
Davor antworten die Funktionen nicht (`none`).

Zitate (wörtlich, gekürzt mit […]):
* **§ 15 Abs 2** (`LOO40021336`): „Für Bauwerke der nachstehenden Art ist, soweit der Bebauungsplan nach § 86 Abs. 1 Z 4 Oö. Bautechnikgesetz
  2013 nichts anderes vorsieht, je ein Stellplatz nach folgenden Bezugsgrößen festzulegen: […] 1. Wohnungen 1 Wohneinheit […]“
* **§ 16 Abs 3** (`LOO40026411`): „Die ermittelte Anzahl (Summe) der Fahrrad-Stellplätze ist auf die nächsthöhere ganze Zahl aufzurunden und
  beträgt mindestens fünf.“
* **§ 17 Abs 1** (`LOO40026412`): „Von der Verpflichtung zur Errichtung von Stellplätzen ist im Einzelfall ganz oder teilweise abzusehen,
  wenn die Errichtung der Stellplätze […] unmöglich ist […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen und Lesarten

1. **Rundung bei Kraftfahrzeugen.** § 15 sagt nicht, wie ein Bruchteil gerundet wird: Die Funktionen geben beide Lesarten aus, abgerundet
   und aufgerundet (bei Wohnungen ohne abweichenden Bebauungsplan sind beide gleich).
2. **„oder“.** Wo die Verordnung zwei Bezugsgrößen nennt (etwa Fläche oder Heimplätze), sagt sie nicht, welche gilt: Jede ist eine eigene
   Bezugsgröße, der Aufrufer wählt.
3. **Kindergärten** „1 Gruppenraum + 1“ ist gelesen als: je Gruppenraum ein Stellplatz und einer dazu.
4. **Fahrräder, ab 1.000.** „ist ab einer Bezugsgröße von 1.000 nur je weitere 200 ein zusätzlicher Fahrrad-Stellplatz erforderlich“: bis
   1.000 gilt die Teilung, darüber je angefangene 200 einer (gemeinsam mit den übrigen Teilen aufgerundet). Die Regel gilt für Z 2 bis 5, nicht
   für Wohnungen.
5. **§ 17 und Fahrräder.** Ob § 17 auch Fahrradstellplätze erfasst, ist nach dem Wortlaut („Stellplätze“) unklar; er wird nur auf
   Kraftfahrzeuge angewendet.

## Befunde

* **Je Wohnung ein Stellplatz** (`je_wohnung_ein_stellplatz`), wenn der Bebauungsplan nichts anderes vorsieht; er darf für Wohnungen
  höchstens zwei verlangen.
* **Ab vier Wohnungen mindestens fünf Fahrradstellplätze** (`fahrrad_mindestens_fuenf`).

## Rechtsprechung

Am 31. Dezember 2026 im RIS zu §§ 15 bis 17 der Verordnung nicht gesucht.

## Nicht modelliert

* § 15 Abs 1 und § 16 Abs 1: Festlegung im Einzelfall durch die Baubehörde nach dem Bedarf (die Funktionen rechnen die Bezugsgrößen).
* § 15 Abs 3 (Nutzfläche ohne Nebenräume usw.): Die Eingaben sind die so ermittelte Nutzfläche.
* § 15 Abs 4 (Lastkraftwagen, Busse, Einspurige): Wertung im Einzelfall.
* Das Mobilitäts- oder Betriebskonzept (§ 17 Abs 2 Schlussteil): Die Verordnung nennt keine Folge, wenn es fehlt.

## Stellen ohne Modell

@nicht-modelliert 20000727/p15/abs1: Festlegung im Einzelfall durch die Baubehörde
@nicht-modelliert 20000727/p15/abs3: Die Eingaben sind die so ermittelte Nutzfläche
@nicht-modelliert 20000727/p15/abs4: Abstellen von Lastkraftwagen, Bussen und Einspurigen ist Wertung im Einzelfall
@nicht-modelliert 20000727/p16/abs1: Festlegung im Einzelfall durch die Baubehörde
@nicht-modelliert 20000727/p17/abs2/s1: Vorlage eines Mobilitäts- oder Betriebskonzepts; keine eigene Folge
-/

-- Modultabelle: Oö. BauTV 2013 §§ 15 bis 17 (Zahl der Stellplätze für Kraftfahrzeuge und Fahrräder) | `je_wohnung_ein_stellplatz`, `fahrrad_mindestens_fuenf`

namespace AustrianLawLean.OoeBauTG.Stellplatzzahl

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der gelesenen Fassung des § 15. -/
def beginnKfz : Datum := ⟨2020, 9, 1⟩

/-- Beginn der gelesenen Fassungen der §§ 16 und 17. -/
def beginnRad : Datum := ⟨2025, 10, 1⟩

/-- Ab- und aufgerundete Zahl `z / n`. -/
def gerundet (z n : Nat) : Nat × Nat := (z / n, (z + n - 1) / n)

/-! ## Kraftfahrzeuge -/

/-- Was der Bebauungsplan (§ 86 Abs 1 Z 4 lit a Oö. BauTG) für Wohnungen vorsieht. -/
inductive Plan where
  | keineAbweichung
  /-- Stellplätze je Wohneinheit in Zehnteln (15 = 1,5). -/
  | jeWohnungZehntel (zehntel : Nat)
  deriving DecidableEq, Repr

/-- § 15 Abs 2 Z 1: Stellplätze für `wohnungen` Wohnungen (abgerundet, aufgerundet). `none` vor dem 1. 9. 2020 und bei mehr als zwei je
Wohneinheit (§ 86 Abs 1 Z 4 lit a Oö. BauTG: so viel darf der Plan nicht verlangen).

@key 20000727/p15/abs2 -/
def stellplaetzeWohnungen (stichtag : Datum) (plan : Plan) (wohnungen : Nat) : Option (Nat × Nat) :=
  if stichtag.lt beginnKfz then none
  else match plan with
    | .keineAbweichung => some (wohnungen, wohnungen)
    | .jeWohnungZehntel z => if 20 < z then none else some (gerundet (z * wohnungen) 10)

/-- Die übrigen Bezugsgrößen des § 15 Abs 2 (Z 2 bis 15), je eine für jede Angabe der Verordnung. -/
inductive Bezug where
  | studentenheimFlaeche | studentenheimPlaetze | schuelerheimFlaeche | schuelerheimPlaetze | altenheimFlaeche | altenheimPlaetze
  | fremdenzimmer | gastgewerbeFlaeche | verabreichungsplaetze | bueroFlaeche | industrieFlaeche | industrieBeschaeftigte
  | lagerFlaeche | lagerBeschaeftigte | verkaufsFlaeche | saalFlaeche | saalPlaetze | religioesPlaetze | friedhofFlaeche
  | sportPersonen | tennisplaetze | sportPublikum | hallenbadFlaeche | hallenbadPersonen | freibadFlaeche | freibadPersonen
  | pflichtschulKlassen | mittlereKlassen | hoehereKlassen | hoersaalFlaeche | studierende
  deriving DecidableEq, Repr

/-- Die Bezugsgröße als Bruch: `zaehler` Stellplätze je `nenner` Einheiten. -/
def teilung : Bezug → Nat × Nat
  | .studentenheimFlaeche => (1, 20)
  | .studentenheimPlaetze => (1, 2)
  | .schuelerheimFlaeche => (1, 80)
  | .schuelerheimPlaetze => (1, 8)
  | .altenheimFlaeche => (1, 80)
  | .altenheimPlaetze => (1, 8)
  | .fremdenzimmer => (1, 1)
  | .gastgewerbeFlaeche => (1, 10)
  | .verabreichungsplaetze => (1, 5)
  | .bueroFlaeche => (1, 30)
  | .industrieFlaeche => (1, 60)
  | .industrieBeschaeftigte => (1, 2)
  | .lagerFlaeche => (1, 100)
  | .lagerBeschaeftigte => (1, 5)
  | .verkaufsFlaeche => (1, 30)
  | .saalFlaeche => (1, 5)
  | .saalPlaetze => (1, 5)
  | .religioesPlaetze => (1, 10)
  | .friedhofFlaeche => (1, 200)
  | .sportPersonen => (1, 3)
  | .tennisplaetze => (4, 1)
  | .sportPublikum => (1, 10)
  | .hallenbadFlaeche => (1, 10)
  | .hallenbadPersonen => (1, 5)
  | .freibadFlaeche => (1, 100)
  | .freibadPersonen => (1, 10)
  | .pflichtschulKlassen => (1, 1)
  | .mittlereKlassen => (2, 1)
  | .hoehereKlassen => (3, 1)
  | .hoersaalFlaeche => (1, 5)
  | .studierende => (1, 5)

/-- § 15 Abs 2 Z 2 bis 13: Stellplätze nach einer Bezugsgröße (abgerundet, aufgerundet), ohne Abweichung durch den Bebauungsplan. `none` vor
dem 1. 9. 2020. Die Zuschläge für Publikum (Z 12 lit c) und Gasträume (Z 3 und 4) rechnet man mit ihrer eigenen Bezugsgröße dazu.

@key 20000727/p15/abs2 -/
def stellplaetze (stichtag : Datum) (b : Bezug) (menge : Nat) : Option (Nat × Nat) :=
  if stichtag.lt beginnKfz then none else some (gerundet ((teilung b).1 * menge) (teilung b).2)

/-- § 15 Abs 2 Z 6: In Kraftfahrzeugwerkstätten und Tankstellen mit Service mindestens zwei je Waschplatz, Service- oder Reparaturstand. -/
def mindestensJeStand (staende : Nat) : Nat := 2 * staende

/-- § 15 Abs 2 Z 14: Krabbelstuben, Kindergärten und Horte (Lesart 3). -/
def stellplaetzeKindergarten (stichtag : Datum) (gruppenraeume : Nat) : Option Nat :=
  if stichtag.lt beginnKfz then none else some (gruppenraeume + 1)

/-- § 15 Abs 2 Z 15: Krankenanstalten (`akut`: je drei Betten, sonst je neun). Stellplätze für das Personal ermäßigen die Zahl, höchstens auf
die Hälfte. -/
def stellplaetzeKranken (stichtag : Datum) (akut : Bool) (betten personalStellplaetze : Nat) : Option (Nat × Nat) :=
  if stichtag.lt beginnKfz then none
  else
    let d := if akut then 3 else 9
    some (gerundet (max (2 * betten - 2 * d * personalStellplaetze) betten) (2 * d))

/-- § 17 Abs 1 und 2: Muss oder kann die Behörde von Stellplätzen ganz oder teilweise absehen? `nein`: keiner der Gründe liegt vor. Sonst
`offen`: Bei Unmöglichkeit oder unverhältnismäßigem Aufwand (Abs 1) ist abzusehen, wie weit, entscheidet sich im Einzelfall; aus den Gründen des
Abs 2 kann nur teilweise abgesehen werden.

@key 20000727/p17/abs1
@key 20000727/p17/abs2/z1
@key 20000727/p17/abs2/z2
@key 20000727/p17/abs2/satz1 -/
def stellplatzAusnahme (stichtag : Datum) (abs1Unmoeglich abs2Grund : Wertung) : Option Wertung :=
  if stichtag.lt beginnRad then none
  else some (match abs1Unmoeglich, abs2Grund with
    | .nein, .nein => .nein
    | _, _ => .offen)

/-! ## Fahrräder -/

/-- Die Bezugsgrößen des § 16 Abs 2 Z 2 bis 5. -/
inductive RadBezug where
  | schuelerheimPlaetze | studentenheimPlaetze | arbeitsplaetze | veranstaltungsPlaetze | sportPersonen | sportPublikum
  | hallenbadPersonen | freibadPersonen | geschaeftKunden | ausbildungsplaetze
  deriving DecidableEq, Repr

/-- Je wie viele Einheiten ein Fahrradstellplatz. -/
def radTeiler : RadBezug → Nat
  | .schuelerheimPlaetze => 4
  | .studentenheimPlaetze => 2
  | .arbeitsplaetze => 20
  | .veranstaltungsPlaetze => 50
  | .sportPersonen => 25
  | .sportPublikum => 50
  | .hallenbadPersonen => 50
  | .freibadPersonen => 25
  | .geschaeftKunden => 50
  | .ausbildungsplaetze => 5

/-- Anteil einer Bezugsgröße in Zweihundertsteln von Stellplätzen (Lesart 4). -/
def radAnteil (b : RadBezug) (menge : Nat) : Nat :=
  let je := 200 / radTeiler b
  if menge ≤ 1000 then menge * je else 1000 * je + (menge - 1000)

/-- Die Wohnungen eines Vorhabens: Zahl und gesamte Nutzfläche aller Wohneinheiten in m². -/
structure Wohnen where
  wohnungen : Nat
  nutzflaecheQm : Nat
  deriving DecidableEq, Repr

/-- § 16 Abs 2 und 3: Fahrradstellplätze (Z 1 Wohnungen und die weiteren Bezugsgrößen in `weitere`), Summe aufgerundet, mindestens fünf. Wohngebäude
mit höchstens drei Wohnungen zählen nicht; wird nichts gezählt, ist die Zahl 0. `none` vor dem 1. 10. 2025 und wenn Wohnungen ohne Fläche oder
Fläche ohne Wohnungen angegeben sind.

@key 20000727/p16/abs2
@key 20000727/p16/abs3 -/
def fahrradStellplaetze (stichtag : Datum) (wohnen : Option Wohnen) (weitere : List (RadBezug × Nat)) : Option Nat :=
  if stichtag.lt beginnRad then none
  else
    match wohnen with
    | some w =>
      if (w.wohnungen = 0) != (w.nutzflaecheQm = 0) then none
      else
        let a := if 3 < w.wohnungen then (w.nutzflaecheQm + 59) / 60 * 200 else 0
        some (mindestensFuenf (a + (weitere.map fun p => radAnteil p.1 p.2).sum))
    | none => some (mindestensFuenf (weitere.map fun p => radAnteil p.1 p.2).sum)
where
  /-- § 16 Abs 3 Satz 2. -/
  mindestensFuenf (zweihundertstel : Nat) : Nat :=
    if zweihundertstel = 0 then 0 else max ((zweihundertstel + 199) / 200) 5

/-! ## Sätze und Beispiele -/

/-- Ohne abweichenden Bebauungsplan je Wohnung genau ein Stellplatz, auf beide Arten gerundet. -/
theorem je_wohnung_ein_stellplatz (s : Datum) (hs : s.lt beginnKfz = false) (n : Nat) :
    stellplaetzeWohnungen s .keineAbweichung n = some (n, n) := by
  simp [stellplaetzeWohnungen, hs]

/-- Sind Fahrradstellplätze verlangt, dann mindestens fünf. -/
theorem fahrrad_mindestens_fuenf (z : Nat) (h : 0 < z) : 5 ≤ fahrradStellplaetze.mindestensFuenf z := by
  unfold fahrradStellplaetze.mindestensFuenf
  rw [ite_eq_right (by omega)]
  omega

example : stellplaetzeWohnungen ⟨2027, 1, 1⟩ .keineAbweichung 6 = some (6, 6) ∧
    stellplaetzeWohnungen ⟨2027, 1, 1⟩ (.jeWohnungZehntel 15) 3 = some (4, 5) ∧
    stellplaetzeWohnungen ⟨2027, 1, 1⟩ (.jeWohnungZehntel 20) 3 = some (6, 6) ∧
    stellplaetzeWohnungen ⟨2027, 1, 1⟩ (.jeWohnungZehntel 21) 3 = none ∧
    stellplaetzeWohnungen ⟨2020, 8, 31⟩ .keineAbweichung 6 = none ∧
    stellplaetzeWohnungen ⟨2020, 9, 1⟩ .keineAbweichung 0 = some (0, 0) := by decide +kernel

example : stellplaetze ⟨2027, 1, 1⟩ .bueroFlaeche 100 = some (3, 4) ∧ stellplaetze ⟨2027, 1, 1⟩ .bueroFlaeche 90 = some (3, 3) ∧
    stellplaetze ⟨2027, 1, 1⟩ .tennisplaetze 2 = some (8, 8) ∧ stellplaetze ⟨2027, 1, 1⟩ .hoehereKlassen 4 = some (12, 12) ∧
    stellplaetze ⟨2027, 1, 1⟩ .mittlereKlassen 4 = some (8, 8) ∧ stellplaetze ⟨2020, 8, 31⟩ .bueroFlaeche 100 = none := by
  decide +kernel

example : [Bezug.studentenheimFlaeche, .studentenheimPlaetze, .schuelerheimFlaeche, .schuelerheimPlaetze, .altenheimFlaeche,
      .altenheimPlaetze, .fremdenzimmer, .gastgewerbeFlaeche, .verabreichungsplaetze, .bueroFlaeche, .industrieFlaeche,
      .industrieBeschaeftigte, .lagerFlaeche, .lagerBeschaeftigte, .verkaufsFlaeche, .saalFlaeche, .saalPlaetze, .religioesPlaetze,
      .friedhofFlaeche, .sportPersonen, .tennisplaetze, .sportPublikum, .hallenbadFlaeche, .hallenbadPersonen, .freibadFlaeche,
      .freibadPersonen, .pflichtschulKlassen, .mittlereKlassen, .hoehereKlassen, .hoersaalFlaeche, .studierende].map
        (fun b => stellplaetze ⟨2027, 1, 1⟩ b 240) =
    [(12, 12), (120, 120), (3, 3), (30, 30), (3, 3), (30, 30), (240, 240), (24, 24), (48, 48), (8, 8), (4, 4), (120, 120),
      (2, 3), (48, 48), (8, 8), (48, 48), (48, 48), (24, 24), (1, 2), (80, 80), (960, 960), (24, 24), (24, 24), (48, 48),
      (2, 3), (24, 24), (240, 240), (480, 480), (720, 720), (48, 48), (48, 48)].map some := by decide +kernel

example : mindestensJeStand 3 = 6 ∧ stellplaetzeKindergarten ⟨2027, 1, 1⟩ 4 = some 5 ∧
    stellplaetzeKindergarten ⟨2020, 8, 31⟩ 4 = none := by decide +kernel

example : stellplaetzeKranken ⟨2027, 1, 1⟩ true 300 0 = some (100, 100) ∧
    stellplaetzeKranken ⟨2027, 1, 1⟩ true 300 30 = some (70, 70) ∧
    stellplaetzeKranken ⟨2027, 1, 1⟩ true 300 500 = some (50, 50) ∧
    stellplaetzeKranken ⟨2027, 1, 1⟩ false 300 0 = some (33, 34) ∧
    stellplaetzeKranken ⟨2020, 8, 31⟩ true 300 0 = none := by decide +kernel

example : stellplatzAusnahme ⟨2027, 1, 1⟩ .nein .nein = some .nein ∧ stellplatzAusnahme ⟨2027, 1, 1⟩ .ja .nein = some .offen ∧
    stellplatzAusnahme ⟨2027, 1, 1⟩ .nein .ja = some .offen ∧ stellplatzAusnahme ⟨2027, 1, 1⟩ .nein .offen = some .offen ∧
    stellplatzAusnahme ⟨2025, 9, 30⟩ .nein .nein = none := by decide +kernel

-- Sechs Wohnungen mit 480 m²: 8; vier Wohnungen mit 200 m²: aufgerundet 4, also 5; drei Wohnungen: keine.
example : fahrradStellplaetze ⟨2027, 1, 1⟩ (some ⟨6, 480⟩) [] = some 8 ∧ fahrradStellplaetze ⟨2027, 1, 1⟩ (some ⟨4, 200⟩) [] = some 5 ∧
    fahrradStellplaetze ⟨2027, 1, 1⟩ (some ⟨3, 480⟩) [] = some 0 ∧ fahrradStellplaetze ⟨2027, 1, 1⟩ (some ⟨6, 481⟩) [] = some 9 ∧
    fahrradStellplaetze ⟨2027, 1, 1⟩ (some ⟨6, 0⟩) [] = none ∧ fahrradStellplaetze ⟨2027, 1, 1⟩ (some ⟨0, 480⟩) [] = none ∧
    fahrradStellplaetze ⟨2025, 9, 30⟩ (some ⟨6, 480⟩) [] = none := by decide +kernel

-- 1.000 Arbeitsplätze: 50; 1.200: 51; 1.201: 52; gemischt mit Wohnungen werden die Teile addiert und erst dann aufgerundet.
example : fahrradStellplaetze ⟨2027, 1, 1⟩ none [(.arbeitsplaetze, 1000)] = some 50 ∧
    fahrradStellplaetze ⟨2027, 1, 1⟩ none [(.arbeitsplaetze, 1200)] = some 51 ∧
    fahrradStellplaetze ⟨2027, 1, 1⟩ none [(.arbeitsplaetze, 1201)] = some 52 ∧
    fahrradStellplaetze ⟨2027, 1, 1⟩ (some ⟨6, 480⟩) [(.arbeitsplaetze, 30)] = some 10 ∧
    fahrradStellplaetze ⟨2027, 1, 1⟩ none [] = some 0 := by decide +kernel

example : [RadBezug.schuelerheimPlaetze, .studentenheimPlaetze, .arbeitsplaetze, .veranstaltungsPlaetze, .sportPersonen, .sportPublikum,
      .hallenbadPersonen, .freibadPersonen, .geschaeftKunden, .ausbildungsplaetze].map
        (fun b => fahrradStellplaetze ⟨2027, 1, 1⟩ none [(b, 600)]) =
    [150, 300, 30, 12, 24, 12, 12, 24, 12, 120].map some := by decide +kernel

/-- Beginn der §§ 16, 17 und die Zeit davor, für die §§ 15 schon gilt. -/
example : fahrradStellplaetze ⟨2025, 9, 30⟩ (some ⟨10, 900⟩) [] = none ∧
    (fahrradStellplaetze ⟨2025, 10, 1⟩ (some ⟨10, 900⟩) []).isSome = true ∧
    stellplaetze ⟨2022, 1, 1⟩ .bueroFlaeche 90 = some (3, 3) ∧
    (stellplaetzeKindergarten ⟨2022, 1, 1⟩ 2) = some 3 ∧
    (stellplaetzeKranken ⟨2022, 1, 1⟩ true 60 20).isSome = true := by decide +kernel

/-- Die Teilungen bei Lager, Friedhof und Freibad; die Grenze 1 000; viele Wohnungen. -/
example : stellplaetze ⟨2027, 1, 1⟩ .lagerFlaeche 9900 = some (99, 99) ∧
    stellplaetze ⟨2027, 1, 1⟩ .friedhofFlaeche 39800 = some (199, 199) ∧
    stellplaetze ⟨2027, 1, 1⟩ .freibadFlaeche 9900 = some (99, 99) ∧
    radAnteil .arbeitsplaetze 1001 = 10001 ∧
    fahrradStellplaetze ⟨2027, 1, 1⟩ (some ⟨200, 12000⟩) [] = some 200 := by decide +kernel

end AustrianLawLean.OoeBauTG.Stellplatzzahl
