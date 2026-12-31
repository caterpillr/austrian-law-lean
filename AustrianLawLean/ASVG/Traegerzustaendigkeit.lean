import AustrianLawLean.AngG.Aufloesung19
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Träger der Sozialversicherung und ihre Zuständigkeit (§§ 23 bis 29 und § 30 Abs 1 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 23 (`NOR40211021`), § 24
(`NOR40211022`), § 25 (`NOR40211023`), § 26 (`NOR40211024`), § 27 (`NOR40264332`), § 28 (`NOR40264333`), § 29 (`NOR40211027`),
§ 30 (`NOR40211028`).

Geltung: die am 29. Dezember 2026 geltende Fassung; frühere Zuständigkeiten (Gebietskrankenkassen) sind nicht gerechnet. § 26
Abs 2 hat ein eigenes Datum für die Beschäftigung.

Zitate:
* **§ 23 Abs 1 ASVG:** „Träger der Krankenversicherung nach diesem Bundesgesetz für das ganze Bundesgebiet ist die
  Österreichische Gesundheitskasse mit dem Sitz in Wien.“
* **§ 26 Abs 1 ASVG:** „Zur Durchführung der Krankenversicherung ist die Österreichische Gesundheitskasse sachlich zuständig.“
* **§ 26 Abs 2 ASVG** (Auszug): „vorübergehend, jedoch nicht länger als drei Monate, in einer Art beschäftigt, die die
  Zugehörigkeit zu einem anderen Versicherungsträger begründen würde, so bleibt die Zuständigkeit des bisherigen
  Versicherungsträgers auch für die Dauer der vorübergehenden Beschäftigung unberührt.“
* **§ 28 Z 1 ASVG:** „die Allgemeine Unfallversicherungsanstalt, soweit nicht der unter Z 2 genannte Versicherungsträger
  zuständig ist;“
* **§ 30 Abs 1 ASVG** (Auszug): „Die in den §§ 23 bis 25 bezeichneten Versicherungsträger und die Träger der im § 2 Abs. 2
  bezeichneten Sonderversicherungen gehören dem Dachverband der Sozialversicherungsträger“

## Rechtsprechung

RIS abgefragt am 29. Dezember 2026. Justiz zu ‚ASVG §23‘, §24, §26, §29: 0 Treffer unter der Norm; §25, §27, §28: je ein
Rechtssatz (gelesen). VfGH zu ‚ASVG §23‘: 11 Treffer (davon G 95/2021 gelesen), zu §26: 1 (nur genannt). VwGH nicht abgefragt.
* **OGH RS0083755** (10ObS235/90 ua): »Ein Anspruch kann nur gegen denjenigen Versicherungsträger geltend gemacht werden, dem
  im § 28 ASVG für diesen Anspruch die Durchführung der Unfallversicherung übertragen ist.« (`klageGegenUv`)
* **OGH RS0083753** (10ObS177/93 ua): »Partei im Verfahren vor dem Arbeitsgericht und Sozialgericht ist ausschließlich der
  jeweilige Versicherungsträger, nicht aber dessen Hauptstellen oder Landesstellen.« (Verfahrensfrage, nicht gerechnet)
* **OGH RS0105519** (BMS11/70, 1970, zu § 27 Abs 1 in einer älteren Fassung): »Käsereien fallen unter den Oberbegriff
  "Molkereien".« Als **Lehre** für die Eingabe nebenbetriebDerGenossenschaft; das Landarbeitsgesetz und die damals
  zuständige Landwirtschaftskrankenkasse haben sich geändert.
* **VfGH G 95/2021** (4. 10. 2023, `ECLI:AT:VFGH:2023:G95.2021`) betrifft § 430 Abs 3a (Organe der Gesundheitskasse), nicht
  die Zuständigkeit.

## Spannungen

**Reine Wortlautfragen**

* **§ 28 Z 2 lit f, Tätigkeiten nach § 176 Abs 1 Z 7:** „jedoch nur, wenn es sich nicht um Tätigkeiten als Mitglied einer der
  dort genannten Körperschaften (Vereinigungen) handelt und diese Personen in der Zusatzversicherung nach § 22a versichert sind“.
  Lesart A verlangt beides (kein Mitglied und Zusatzversicherung), Lesart B schließt nur die Verbindung aus. Grammatisch liegt A
  näher; da § 22a aber nur Mitglieder versichert (Abs 1 Z 1 bis 3, Abs 3 Satz 2), ist A praktisch leer. Das Modell lässt die
  Fälle, in denen die Lesarten auseinandergehen, offen (`svsBeiTaetigkeit`). Entscheidungen zu lit f sind nicht gelesen.

## Befunde

* **Welche Kasse versichert ASVG-Versicherte gegen Krankheit** (`asvg_krankenkasse_oegk`): Zur Durchführung der
  Krankenversicherung nach dem ASVG ist die Österreichische Gesundheitskasse sachlich zuständig.
* **Kurzer Wechsel ändert nichts** (`asvg_drei_monate_bleibt`): Wer im selben Beschäftigungsverhältnis vorübergehend,
  höchstens drei Monate, anders beschäftigt ist, bleibt beim bisherigen Träger.

## Annahmen

* Dauer ‚nicht länger als drei Monate‘: Monate vom Beginn an, Beginn mitgezählt: der letzte Tag ist der Vortag desselben
  Monatstags drei Monate später, fehlt dieser Tag, der letzte Tag des Monats (§ 902 Abs 2 ABGB, **Lesart**;
  `AngG.Aufloesung19.monateLetzterTag`).
* vorbehalt bei § 29 Abs 1: Weiterversicherung (§ 17 Abs 3) oder Leistungszugehörigkeit (§ 245) greifen; dann rechnet das
  Modell nicht, welche Anstalt zuständig ist.
* svsNachAbisC (lit f): die Sozialversicherungsanstalt der Selbständigen ist für die Person nach § 28 Z 2 lit a bis c zur
  Unfallversicherung zuständig.
* svsKvUvPv (lit i): sie ist für die Person nach § 28 Z 2 lit a bis c in Verbindung mit § 3 SVSG zur Kranken-, Unfall- oder
  Pensionsversicherung sachlich zuständig.

## Nicht modelliert

* @nicht-modelliert 10008147/p23/abs2/satz1-2: Durchführungs- und Vorsorgeauftrag ohne Rechtsfolge im Einzelfall.
* @nicht-modelliert 10008147/p23/abs2/satz3: Ermächtigung zur Vereinbarung mit den Ländern, keine eigene Voraussetzung.
* @nicht-modelliert 10008147/p23/abs3: Ermächtigung zu Errichtung, Erwerb, Betrieb und Beteiligung an Einrichtungen (Organisation); nur die Betriebspflicht des Schlussteils Satz 2 ist gerechnet.
* @nicht-modelliert 10008147/p23/abs4: Prüfungsrechte des Trägers ohne Voraussetzung oder Folge.
* @nicht-modelliert 10008147/p24/abs1/satz1: Einleitungssatz; die Träger selbst stehen in Z 1 und 2.
* @nicht-modelliert 10008147/p24/abs2-3: Durchführungsauftrag und Ermächtigung zu Einrichtungen (Organisation).
* @nicht-modelliert 10008147/p24/abs4: Betreibergesellschaft der AUVA-Einrichtungen (Organisation).
* @nicht-modelliert 10008147/p25/abs1/satz1: Einleitungssatz; die Träger selbst stehen in Z 1 und 2.
* @nicht-modelliert 10008147/p25/abs2-3: Durchführungsauftrag und Ermächtigung zu Einrichtungen (Organisation).
* @nicht-modelliert 10008147/p27/abs2/satz1: Einleitungssatz zu den gleichgestellten Betrieben.
* @nicht-modelliert 10008147/p28/t1/satz1: Einleitungssatz.
* @nicht-modelliert 10008147/p28/z2/satz1: Einleitungssatz zur Aufzählung.
* @nicht-modelliert 10008147/p29/abs2/satz1: Einleitungssatz.

Mutationsprüfung (`tools/mutiere.py`): 108 von 109 gültigen Mutanten getötet (ein Überlebender war eine fehlende Probe und ist
ergänzt). Gleichwertig: Ziffer 1 statt 0 in den Probedaten grund (Z 1 ist nicht ausgenommen). Die nach dem Review geänderten
Funktionen erneut geprüft, alle 16 gültigen getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 30 ASVG (Träger, Zuständigkeit, Dachverband), OGH RS0083755, RS0083753 | `asvg_krankenkasse_oegk`, `asvg_drei_monate_bleibt`, `asvg_auva_ausser_z2`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Traegerzustaendigkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Träger der §§ 23 bis 25 ASVG. -/
inductive Traeger where
  /-- Österreichische Gesundheitskasse. -/
  | oegk
  /-- Allgemeine Unfallversicherungsanstalt. -/
  | auva
  /-- Sozialversicherungsanstalt der Selbständigen. -/
  | svs
  /-- Pensionsversicherungsanstalt. -/
  | pva
  /-- Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau. -/
  | bvaeb
  deriving DecidableEq, Repr

/-! ## §§ 23 und 26: Krankenversicherung -/

/-- § 26 Abs 1, § 23 Abs 1: Sachlich zuständig für die Krankenversicherung nach dem ASVG ist die Gesundheitskasse.
    @key p23/abs1
    @key p26/abs1 -/
def kvTraeger : Traeger := .oegk

/-- § 23 Abs 2 Satz 4: Übernimmt der Träger bei vertraglosem Zustand die Versorgung durch die Länder, dann höchstens im Ausmaß der
    ersparten Aufwendungen für ärztliche Hilfe im niedergelassenen Bereich. Ist `betrag` damit vereinbar?
    @key p23/abs2/satz4 -/
def uebernahmeZulaessig (betragCent ersparteAufwendungenCent : Nat) : Bool := decide (betragCent ≤ ersparteAufwendungenCent)

example : uebernahmeZulaessig 100 100 = true ∧ uebernahmeZulaessig 101 100 = false := by decide

/-- § 23 Abs 3 Schlussteil Satz 2: Wer am 30. Juni 1994 eine Krankenanstalt betrieb, ist zu deren Betrieb verpflichtet. Sonst sagt
    der Satz nichts.
    @key p23/abs3/s1/satz2 -/
def krankenanstaltBetriebspflicht (betriebAm30Juni1994 : Bool) : Wertung := if betriebAm30Juni1994 then ja else offen

example : krankenanstaltBetriebspflicht true = ja ∧ krankenanstaltBetriebspflicht false = offen := by decide

/-- Letzter Tag der drei Monate ab `beginn` (Beginn mitgezählt; fehlt der Tag im Zielmonat, dessen letzter Tag). -/
def letzterTagDreiMonate (beginn : Datum) : Datum := AngG.Aufloesung19.monateLetzterTag beginn 3

/-- § 26 Abs 2: Hält die vorübergehende andere Beschäftigung die Zuständigkeit des bisherigen Trägers? nein heißt nur, dass Abs 2
    nicht hilft; welcher Träger dann zuständig ist, sagt er nicht.
    @key p26/abs2 -/
def abs2Haelt (selbesVerhaeltnis : Bool) (voruebergehend : Wertung) (beginn ende : Datum) : Wertung :=
  und (ofBool (selbesVerhaeltnis && ende.le (letzterTagDreiMonate beginn))) voruebergehend

/-- § 26 Abs 3: Für Bezieher von Leistungen der beruflichen Ausbildung (§ 4 Abs 1 Z 8) bleibt der Träger der zuletzt vorangegangenen
    Krankenversicherung zuständig. none: nicht in dieser Gruppe, Abs 3 sagt nichts.
    @key p26/abs3 -/
def ausbildungKvTraeger (ausbildungsleistung : Bool) (zuletzt : Traeger) : Option Traeger :=
  if ausbildungsleistung then some zuletzt else none

example : abs2Haelt true ja ⟨2027, 3, 15⟩ ⟨2027, 6, 14⟩ = ja ∧ abs2Haelt true ja ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = nein ∧
    abs2Haelt false ja ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ = nein ∧ abs2Haelt true offen ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ = offen ∧
    abs2Haelt true nein ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ = nein := by decide +kernel

/- Monatsende: Beginn 30. 11. 2026 hält bis 28. 2. 2027, Beginn 31. 1. 2027 bis 30. 4. 2027. -/
example : abs2Haelt true ja ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = ja ∧ abs2Haelt true ja ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = nein ∧
    abs2Haelt true ja ⟨2027, 1, 31⟩ ⟨2027, 4, 30⟩ = ja ∧ abs2Haelt true ja ⟨2027, 1, 31⟩ ⟨2027, 5, 1⟩ = nein := by decide +kernel

example : ausbildungKvTraeger true .bvaeb = some .bvaeb ∧ ausbildungKvTraeger false .bvaeb = none := by decide

/-- **Satz:** Eine Beschäftigung, die am letzten Tag der drei Monate endet, hält den bisherigen Träger, sofern sie im selben
    Verhältnis und vorübergehend ist; ein Tag mehr nicht. -/
theorem asvg_drei_monate_bleibt (beginn : Datum) :
    abs2Haelt true ja beginn (letzterTagDreiMonate beginn) = ja := by
  have h : ∀ d : Datum, d.le d = true := by
    intro d; simp [Datum.le]
  simp [abs2Haelt, h, ofBool, und]

/-- **Satz:** Zur Krankenversicherung nach dem ASVG ist die Gesundheitskasse zuständig. -/
theorem asvg_krankenkasse_oegk : kvTraeger = .oegk ∧ kvTraeger ≠ .bvaeb := by decide

/-! ## §§ 24 und 28: Unfallversicherung -/

/-- Zu welchem Kreis des § 28 Z 2 eine Person gehört. sonstige ist niemand davon. -/
inductive UvKreis where
  /-- lit a: Pflichtversicherte nach § 3 BSVG samt teilversicherten Angehörigen; nurLitHIL: nur Teilversicherung nach § 8 Abs 1
      Z 3 lit h, i oder l. -/
  | bsvgPflicht (nurLitHIL : Bool)
  /-- lit a: teilversicherte Angehörige von Orden, Kongregationen und Anstalten (§ 8 Abs 1 Z 3 lit d). -/
  | ordensangehoerige
  /-- lit b: nach § 8 Abs 1 Z 3 lit a pflichtversicherte Selbständige. -/
  | teil8Z3a
  /-- lit c: öffentliche Verwalter land(forst)wirtschaftlicher Betriebe. -/
  | oeffentlicherVerwalter
  /-- lit d: Versicherungs-, Senioren- und Behindertenvertreter in den Verwaltungskörpern der SVS. -/
  | svsVertreter
  /-- lit e: Personen nach lit a und c bei Tätigkeiten nach § 176 Abs 1 Z 3. -/
  | z3Taetigkeit (personNachAoderC : Bool)
  /-- lit f: Tätigkeit nach § 176 Abs 1 Z ziffer (2, 4, 5, 7, 13). -/
  | taetigkeit (ziffer : Nat) (svsNachAbisC mitgliedTaetigkeit zusatz22a : Bool)
  /-- lit g: nach § 11 BSVG Selbstversicherte mit oder in einem land(forst)wirtschaftlichen Betrieb. -/
  | bsvgSelbstversichert (imLandwirtschaftsbetrieb : Bool)
  /-- lit h: Organe und Mitglieder von Kollektivorganen der Kammern und Berufsvereinigungen. -/
  | kammerorgan
  /-- lit i: nach § 8 Abs 1 Z 3 lit c Teilversicherte in einer Rehabilitations- oder Vorsorgeeinrichtung. -/
  | teil8Z3cInEinrichtung (inEinrichtung svsKvUvPv : Bool)
  /-- lit j: nach § 8 Abs 1 Z 3 lit j Teilversicherte. -/
  | teil8Z3j
  /-- lit k: nach § 19 Abs 1 Z 1 und 2 Selbstversicherte und nach § 20 Abs 1 Höherversicherte. -/
  | selbstOderHoeher
  | sonstige
  deriving DecidableEq, Repr

/-- § 28 Z 2 lit f, die Teilfrage bei § 176 Abs 1 Z 7: Lesart A verlangt „kein Mitglied“ und Zusatzversicherung, Lesart B schließt nur die
    Verbindung aus Mitgliedstätigkeit und Zusatzversicherung aus.
    @key p28/z2/litf -/
def svsBeiTaetigkeit (ziffer : Nat) (svsNachAbisC mitgliedTaetigkeit zusatz22a : Bool) : Wertung :=
  if ¬ (ziffer = 2 ∨ ziffer = 4 ∨ ziffer = 5 ∨ ziffer = 7 ∨ ziffer = 13) then nein
  else if !svsNachAbisC then nein
  else if ziffer ≠ 7 then ja
  else
    let a := !mitgliedTaetigkeit && zusatz22a
    let b := !(mitgliedTaetigkeit && zusatz22a)
    if a = b then ofBool a else offen

example : svsBeiTaetigkeit 2 true true false = ja ∧ svsBeiTaetigkeit 4 true false false = ja ∧
    svsBeiTaetigkeit 5 true false false = ja ∧ svsBeiTaetigkeit 13 true false false = ja ∧
    svsBeiTaetigkeit 3 true false false = nein ∧ svsBeiTaetigkeit 2 false false false = nein ∧
    svsBeiTaetigkeit 7 true false true = ja ∧ svsBeiTaetigkeit 7 true true true = nein ∧
    svsBeiTaetigkeit 7 true false false = offen ∧ svsBeiTaetigkeit 7 true true false = offen ∧
    svsBeiTaetigkeit 14 true false false = nein := by decide

/-- § 28 Z 2: Ist die Sozialversicherungsanstalt der Selbständigen für die Unfallversicherung sachlich zuständig?
    @key p28/z2/lita
    @key p28/z2/litb
    @key p28/z2/litc
    @key p28/z2/litd
    @key p28/z2/lite
    @key p28/z2/litg
    @key p28/z2/lith
    @key p28/z2/liti
    @key p28/z2/litj
    @key p28/z2/litk -/
def svsZustaendig : UvKreis → Wertung
  | .bsvgPflicht nurLitHIL => ofBool (!nurLitHIL)
  | .ordensangehoerige => ja
  | .teil8Z3a => ja
  | .oeffentlicherVerwalter => ja
  | .svsVertreter => ja
  | .z3Taetigkeit personNachAoderC => ofBool personNachAoderC
  | .taetigkeit ziffer svs mitglied zusatz => svsBeiTaetigkeit ziffer svs mitglied zusatz
  | .bsvgSelbstversichert betrieb => ofBool betrieb
  | .kammerorgan => ja
  | .teil8Z3cInEinrichtung inEinrichtung svs => ofBool (inEinrichtung && svs)
  | .teil8Z3j => ja
  | .selbstOderHoeher => ja
  | .sonstige => nein

/-- § 24 Abs 1, § 28: Der Träger der Unfallversicherung: die SVS, soweit § 28 Z 2 sie nennt, sonst die AUVA. none: wegen der offenen
    Lesart nicht zu entscheiden.
    @key p24/abs1/z1
    @key p24/abs1/z2
    @key p28/z1 -/
def uvTraeger (k : UvKreis) : Option Traeger :=
  match svsZustaendig k with
  | .ja => some .svs
  | .nein => some .auva
  | .offen => none

example : uvTraeger .sonstige = some .auva ∧ uvTraeger (.bsvgPflicht false) = some .svs ∧ uvTraeger (.bsvgPflicht true) = some .auva ∧
    uvTraeger .ordensangehoerige = some .svs ∧ uvTraeger .teil8Z3a = some .svs ∧ uvTraeger .oeffentlicherVerwalter = some .svs ∧
    uvTraeger .svsVertreter = some .svs ∧ uvTraeger (.z3Taetigkeit true) = some .svs ∧ uvTraeger (.z3Taetigkeit false) = some .auva ∧
    uvTraeger (.taetigkeit 7 true false false) = none ∧ uvTraeger (.bsvgSelbstversichert true) = some .svs ∧
    uvTraeger (.bsvgSelbstversichert false) = some .auva ∧ uvTraeger .kammerorgan = some .svs ∧
    uvTraeger (.teil8Z3cInEinrichtung true true) = some .svs ∧ uvTraeger (.teil8Z3cInEinrichtung false true) = some .auva ∧
    uvTraeger (.teil8Z3cInEinrichtung true false) = some .auva ∧ uvTraeger .teil8Z3j = some .svs ∧
    uvTraeger .selbstOderHoeher = some .svs := by decide

example : svsZustaendig (.taetigkeit 7 true false true) = ja ∧ svsZustaendig (.taetigkeit 7 true true false) = offen := by decide

/- Wer gewerblich nur kranken- und pensionsversichert ist (SVS nach lit i zuständig) und in einer Reha-Einrichtung liegt, gehört
   zur SVS. -/
example : uvTraeger (.teil8Z3cInEinrichtung true true) = some .svs := by decide

/-- **Satz:** Ist niemand aus § 28 Z 2 betroffen, ist die AUVA zuständig, und nie die Gesundheitskasse. -/
theorem asvg_auva_ausser_z2 :
    uvTraeger .sonstige = some .auva ∧ ∀ k, uvTraeger k ≠ some .oegk := by
  refine ⟨by decide, fun k => ?_⟩
  unfold uvTraeger
  cases svsZustaendig k <;> simp

/-- **OGH RS0083755:** Ein Anspruch aus der Unfallversicherung gegen einen anderen als den zuständigen Träger hat keine passive
    Klagelegitimation; gegen den richtigen Träger sagt der Satz über den Erfolg nichts. -/
def klageGegenUv (zustaendig gegen : Traeger) : Wertung := if zustaendig = gegen then offen else nein

example : klageGegenUv .auva .svs = nein ∧ klageGegenUv .auva .auva = offen := by decide

/-! ## §§ 25 und 29: Pensionsversicherung -/

/-- Die Merkmale für die Pensionsversicherung nach § 29. -/
structure PvPerson where
  /-- Bei der BVAEB in der Krankenversicherung pflichtversichert. -/
  bvaebKvPflicht : Bool
  /-- Ziffer des § 1 Abs 1 B-KUVG, nach der versichert wird (0: keine). -/
  bkuvgZiffer : Nat
  /-- Person nach § 1 Abs 6 B-KUVG. -/
  abs6BKUVG : Bool
  /-- Würde als Dienstnehmer der Pflichtversicherung nach § 1 Abs 1 Z 25 bis 37 B-KUVG unterliegen. -/
  alsDienstnehmerZ25bis37 : Bool
  /-- Bezieht Sonderunterstützung (§ 1 Abs 1 oder Art V Abs 7 SUG). -/
  sonderunterstuetzung : Bool
  /-- § 17 Abs 3 (Weiterversicherung) oder § 245 (Leistungszugehörigkeit) greift. -/
  vorbehalt : Bool

/-- § 29 Abs 2 Z 1: die von der BVAEB ausgenommenen Personen. -/
def ausgenommenBkuvg (p : PvPerson) : Bool :=
  decide (p.bkuvgZiffer = 17 ∨ p.bkuvgZiffer = 19 ∨ p.bkuvgZiffer = 20 ∨ p.bkuvgZiffer = 21 ∨ p.bkuvgZiffer = 23 ∨
    p.bkuvgZiffer = 24) || ((decide (p.bkuvgZiffer = 38) || p.abs6BKUVG) && p.alsDienstnehmerZ25bis37)

/-- § 29 Abs 1 und 2, § 25 Abs 1: Zuständig für die Pensionsversicherung der Arbeiter und Angestellten: die BVAEB nach Abs 2, sonst
    die PVA. none: Weiterversicherung oder Leistungszugehörigkeit können es ändern.
    @key p25/abs1/z1
    @key p25/abs1/z2
    @key p29/abs1
    @key p29/abs2/z1
    @key p29/abs2/z2 -/
def pvTraeger (p : PvPerson) : Option Traeger :=
  if p.vorbehalt then none
  else if (p.bvaebKvPflicht && !ausgenommenBkuvg p) || p.sonderunterstuetzung then some .bvaeb
  else some .pva

private def grund : PvPerson := ⟨true, 0, false, false, false, false⟩

example : pvTraeger grund = some .bvaeb ∧ pvTraeger { grund with bvaebKvPflicht := false } = some .pva ∧
    pvTraeger { grund with bkuvgZiffer := 17 } = some .pva ∧ pvTraeger { grund with bkuvgZiffer := 19 } = some .pva ∧
    pvTraeger { grund with bkuvgZiffer := 20 } = some .pva ∧ pvTraeger { grund with bkuvgZiffer := 21 } = some .pva ∧
    pvTraeger { grund with bkuvgZiffer := 23 } = some .pva ∧ pvTraeger { grund with bkuvgZiffer := 24 } = some .pva ∧
    pvTraeger { grund with bkuvgZiffer := 18 } = some .bvaeb ∧ pvTraeger { grund with bkuvgZiffer := 22 } = some .bvaeb ∧
    pvTraeger { grund with bkuvgZiffer := 38, alsDienstnehmerZ25bis37 := true } = some .pva ∧
    pvTraeger { grund with bkuvgZiffer := 38 } = some .bvaeb ∧
    pvTraeger { grund with abs6BKUVG := true, alsDienstnehmerZ25bis37 := true } = some .pva ∧
    pvTraeger { grund with abs6BKUVG := true } = some .bvaeb ∧
    pvTraeger { grund with alsDienstnehmerZ25bis37 := true } = some .bvaeb ∧
    pvTraeger { grund with bvaebKvPflicht := false, sonderunterstuetzung := true } = some .bvaeb ∧
    pvTraeger { grund with vorbehalt := true } = none := by decide

/-! ## § 27: Land- und forstwirtschaftliche Betriebe -/

/-- § 27 Abs 1: Ein Betrieb nach dem Landarbeitsgesetz 2021 ist land- und forstwirtschaftlich, ausgenommen Säge,
    Harzverarbeitung, Mühle oder Molkerei einer Erwerbs- und Wirtschaftsgenossenschaft mit dauernd mehr als fünf Dienstnehmern.
    @key p27/abs1 -/
def lufBetrieb (betriebNachLandarbeitsgesetz nebenbetriebDerGenossenschaft : Bool) (dauerndDienstnehmer : Nat) : Bool :=
  betriebNachLandarbeitsgesetz && !(nebenbetriebDerGenossenschaft && decide (5 < dauerndDienstnehmer))

example : lufBetrieb true true 5 = true ∧ lufBetrieb true true 6 = false ∧ lufBetrieb true false 60 = true ∧
    lufBetrieb false false 0 = false := by decide

/-- § 27 Abs 2: Versuchsbetriebe der land- und forstwirtschaftlichen Schulen und die Ausbildungslehrgänge der Träger und
    Vertretungen sind gleichgestellt, die Lehrgänge nur, soweit sie für Dienstnehmer und Dienstgeber der Land- und
    Forstwirtschaft in Betracht kommen. Was nicht genannt ist, regelt der Absatz nicht.
    @key p27/abs2/z1
    @key p27/abs2/z2 -/
def gleichgestellt (versuchsbetriebDerSchulen lehrgangDerTraegerOderVertretungen fuerLandUndForstwirtschaft : Bool) : Wertung :=
  if versuchsbetriebDerSchulen || (lehrgangDerTraegerOderVertretungen && fuerLandUndForstwirtschaft) then ja else offen

example : gleichgestellt true false false = ja ∧ gleichgestellt false true true = ja ∧ gleichgestellt false true false = offen ∧
    gleichgestellt false false true = offen := by decide

/-! ## § 30 Abs 1: Dachverband -/

/-- § 30 Abs 1: Dem Dachverband gehören die Träger der §§ 23 bis 25 und die Träger der Sonderversicherungen nach § 2 Abs 2 an. Über
    andere sagt der Satz nichts.
    @key p30/abs1 -/
def gehoertDemDachverband (traegerNachParagraphen23bis25 sonderversicherungNachParagraph2Abs2 : Bool) : Wertung :=
  if traegerNachParagraphen23bis25 || sonderversicherungNachParagraph2Abs2 then ja else offen

example : gehoertDemDachverband true false = ja ∧ gehoertDemDachverband false true = ja ∧
    gehoertDemDachverband false false = offen := by decide

end AustrianLawLean.ASVG.Traegerzustaendigkeit
