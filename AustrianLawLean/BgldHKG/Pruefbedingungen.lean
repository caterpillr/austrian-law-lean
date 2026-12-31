import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Prüfbedingungen für Feuerungsanlagen (§ 8 Bgld. Heizungs- und Klimaanlagengesetz)

§ 8 Abs 2 bis 5. Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20001217): § 8 `LBG40023939` (seit
29. September 2021), davor `LBG40020897` (1. Juli 2019 bis 28. September 2021).

Zitate (wörtlich, gekürzt mit […]):
* **§ 8 Abs 2** (`LBG40023939`): „Das Einhalten der Emissionsgrenzwerte für feste und flüssige Brennstoffe muss bei Nennlast und bei kleinster von der Herstellerin oder dem Hersteller angegebener Teillast des Wärmeleistungsbereichs nachgewiesen werden. Bei handbeschickten Feuerungsanlagen mit einer Nennwärmeleistung unter 8 kW ist der Nachweis nur bei Nennlast zu erbringen.“
* **§ 8 Abs 3** (`LBG40023939`): „ist bei händisch beschickten Feuerungsanlagen bei höchstens 50% der Nennwärmeleistung, bei automatisch beschickten Feuerungsanlagen bei höchstens 30% der Nennwärmeleistung und bei Einzelraumheizgeräten und Raumheizgeräten für Holzpellets mit einer Nennwärmeleistung unter 8 kW bei einer Wärmeleistung von 2,5 kW zu erbringen.“
* **§ 8 Abs 3** (`LBG40023939`): „Für Raumheizgeräte unter 10 kW Nennwärmeleistung in Kombination mit einem Pufferspeicher ist der Nachweis zur Einhaltung der Emissionsgrenzwerte und der Wirkungsgrade nur bei Nennlast zu erbringen.“
* **§ 8 Abs 4** (`LBG40023939`): „um 0,06 mg/MJ höher anzusetzen, jedoch höchstens mit 130 mg/MJ.“
* **§ 8 Abs 5** (`LBG40023939`): „sind mit dem Prüfgas G 31, alle übrigen Feuerungsanlagen, die mit Gas betrieben werden, mit dem Prüfgas G 20 zu prüfen.“
* **§ 8 Abs 3 alte Fassung** (`LBG40020897`): „Für Zentralheizgeräte unter 10 kW Nennwärmeleistung in Kombination mit einem Pufferspeicher ist der Nachweis zur Einhaltung der Emissionsgrenzwerte und der Wirkungsgrade nur bei Nennlast zu erbringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 8 regelt die Prüfbedingungen für das Inverkehrbringen (2. Abschnitt, Anlagen bis 400 kW), nicht die wiederkehrende
Überprüfung eingebauter Heizungen.

Seit 29. September 2021 die geltende Fassung für Feuerungsanlagen. Vom 1. Juli 2019 bis 28. September 2021 galt § 8 für
‚Kleinfeuerungen‘; ob eine Anlage eine solche war, ist dort Eingabe. Für frühere Tage geben `teillastNoetig` und
`teillastPunktZulaessig` `none`; `noxGrenzwert` und `pruefgas` prüfen keinen Stichtag.

## Rechtsprechung

Am 28. Dezember 2026 nach dem Titel des Gesetzes abgefragt (Verwaltungsgerichtshof, Verfassungsgerichtshof,
Landesverwaltungsgerichte): kein Rechtssatz unter diesem Gesetz. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Pufferspeicher: neuer Begriff.** Die Ausnahme vom Teillastnachweis mit Pufferspeicher nannte bis 28. September 2021
  Zentralheizgeräte, seither Raumheizgeräte. Das sind nach § 3 Z 46 die Geräte, die eine wasserbetriebene
  Zentralheizungsanlage mit Wärme versorgen; die Bauart `zentralheizgeraet` fällt daher weiter darunter
  (`puffer_begriffswechsel`).
* **Deckel beim Stickstoffzuschlag.** Ob die 130 mg/MJ den erhöhten Grenzwert deckeln oder den Zuschlag, sagt der Satz
  nicht eindeutig. Wo die beiden Lesarten auseinandergehen, gibt das Modell keinen Wert (`nox_lesarten`).

## Nicht modelliert

* § 8 Abs 1 (Regeln der Technik, Normen), Abs 3 Z 2 und 3 (Abbrandperioden, Mittelwerte, Versuchszeit, welche Stoffe
  bei Teillast nachzuweisen sind, Kennzeichnung).
* Die Grenzwerte selbst (Verordnung nach § 4 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 Bgld. Heizungs- und Klimaanlagengesetz (Prüfbedingungen: Teillast, Stickstoffzuschlag, Prüfgas) | `handbeschickt_klein_nur_nennlast`, `puffer_begriffswechsel`, `nox_lesarten`

namespace AustrianLawLean.BgldHKG.Pruefbedingungen

open AustrianLawLean.Grundlagen

/-- Beginn der ersten Fassung.
@nicht-modelliert 20001217/p2@LBG40024973/abs1: Aufzählung der Regelungsgegenstände des Gesetzes, ohne eigene Rechtsfolge.
@nicht-modelliert 20001217/p2@LBG40024973/abs2/satz1: Betriebszweck Raumheizung oder Klimaanlage ab 12 kW ist als Annahme vorausgesetzt.
@nicht-modelliert 20001217/p2@LBG40024973/abs2/satz3: 8. Abschnitt nur für mittelgroße Anlagen; siehe BgldHKG.Registrierung.
@nicht-modelliert 20001217/p2@LBG40024973/abs3: Bundesrechtlich genehmigte Anlagen; siehe BgldHKG.Registrierung.
@nicht-modelliert 20001217/p8@LBG40023939/abs1: Regeln der Technik und vorrangige Normen für das Prüfverfahren; technischer Verweis ohne eigene Schwelle. -/
def inkraft : Datum := ⟨2019, 7, 1⟩

/-- Erster Tag der geltenden Fassung. -/
def neuFassungAb : Datum := ⟨2021, 9, 29⟩

/-- Bauart, soweit § 8 nach ihr unterscheidet. -/
inductive Bauart where
  | einzelraumheizgeraet
  | raumheizgeraet
  | zentralheizgeraet
  | sonstige
  deriving DecidableEq, Repr

/-- Die zu prüfende Anlage. `nennW` ist die Nennwärmeleistung in Watt, `kleinfeuerung` zählt nur vor dem 29. September 2021. -/
structure Anlage where
  festOderFluessig : Bool
  fest : Bool
  handbeschickt : Bool
  bauart : Bauart
  pellets : Bool
  pufferspeicher : Bool
  kleinfeuerung : Bool
  nennW : Nat

/-- Ob § 8 am Tag auf die Anlage anzuwenden ist: § 8 steht im 2. Abschnitt, und der gilt nur bis 400 kW Nennleistung
(§ 2 Abs 2 Satz 2; für die frühere Fassung ebenso angenommen).
@key 20001217/p2@LBG40024973/abs2/satz2 -/
def erfasst (tag : Datum) (a : Anlage) : Bool :=
  !Datum.lt tag inkraft && decide (a.nennW ≤ 400000) && (!Datum.lt tag neuFassungAb || a.kleinfeuerung)

/-- § 8 Abs 3 Z 3 (alt wie neu am Ende): Erspart ein Pufferspeicher bei dieser Bauart den Teillastnachweis? Bis 28. September 2021
Zentralheizgeräte, seither Raumheizgeräte im Sinn des § 3 Z 46, zu denen die Zentralheizgeräte gehören.
@key 20001217/p3@LBG40029803/z46 -/
def pufferBauart (tag : Datum) (b : Bauart) : Bool :=
  decide (b = .zentralheizgeraet) || (!Datum.lt tag neuFassungAb && decide (b = .raumheizgeraet))

/-- § 8 Abs 2 und Abs 3: Ist auch ein Nachweis bei kleinster Teillast nötig? `none`, wenn § 8 die Anlage nicht
erfasst oder der Brennstoff weder fest noch flüssig ist.
@key 20001217/p8@LBG40023939/abs2
@key 20001217/p8@LBG40023939/abs3 -/
def teillastNoetig (tag : Datum) (a : Anlage) : Option Bool :=
  if !erfasst tag a || !a.festOderFluessig then none
  else some (!(a.handbeschickt && decide (a.nennW < 8000)) &&
    !(a.fest && !a.handbeschickt && a.pufferspeicher && pufferBauart tag a.bauart && decide (a.nennW < 10000)))

/-- § 8 Abs 3 Z 1: Ist `teillastW` ein zulässiger Prüfpunkt für die kleinste Teillast bei festen Brennstoffen? Für
Pelletsgeräte der genannten Bauarten unter 8 kW ist es genau 2,5 kW, sonst höchstens die Hälfte (händisch) oder
30 Prozent (automatisch) der Nennwärmeleistung. Ob überhaupt ein Teillastnachweis nötig ist, sagt `teillastNoetig`.
@key 20001217/p8@LBG40023939/abs3/z1 -/
def teillastPunktZulaessig (tag : Datum) (a : Anlage) (teillastW : Nat) : Option Bool :=
  if !erfasst tag a || !a.fest then none
  else
    let genannt : Bool :=
      if Datum.lt tag neuFassungAb then decide (a.bauart = .raumheizgeraet ∨ a.bauart = .zentralheizgeraet)
      else decide (a.bauart = .einzelraumheizgeraet ∨ a.bauart = .raumheizgeraet ∨ a.bauart = .zentralheizgeraet)
    if a.pellets && genannt && decide (a.nennW < 8000) then some (decide (teillastW = 2500))
    else if a.handbeschickt then some (decide (teillastW * 2 ≤ a.nennW))
    else some (decide (teillastW * 10 ≤ a.nennW * 3))

/-- § 8 Abs 4, Lesart 1: Grenzwert in Hundertstel mg/MJ, die 130 mg/MJ deckeln den erhöhten Grenzwert. `basis` ist der
Grenzwert in mg/MJ beim Stickstoffgehalt 140 mg/kg, `n` der Gehalt in mg/kg. -/
def noxDeckelAmWert (basis n : Nat) : Int :=
  let wert : Int := basis * 100 + 6 * ((n : Int) - 140)
  if 140 < n then min wert 13000 else wert

/-- § 8 Abs 4, Lesart 2: die 130 mg/MJ deckeln den Zuschlag. -/
def noxDeckelAmZuschlag (basis n : Nat) : Int :=
  let zuschlag : Int := 6 * ((n : Int) - 140)
  basis * 100 + (if 140 < n then min zuschlag 13000 else zuschlag)

/-- § 8 Abs 4: der Grenzwert für NOx bei Heizöl in Hundertstel mg/MJ, soweit beide Lesarten übereinstimmen.
@key 20001217/p8@LBG40023939/abs4 -/
def noxGrenzwert (basis n : Nat) : Option Int :=
  if noxDeckelAmWert basis n = noxDeckelAmZuschlag basis n then some (noxDeckelAmWert basis n) else none

/-- Prüfgas. -/
inductive Pruefgas where
  | g20
  | g31
  deriving DecidableEq, Repr

/-- § 8 Abs 5: Prüfgas für Feuerungsanlagen, die mit Gas betrieben werden.
@key 20001217/p8@LBG40023939/abs5 -/
def pruefgas (nurFluessiggas : Bool) : Pruefgas := if nurFluessiggas then .g31 else .g20

/-- Eine händisch beschickte Anlage unter 8 kW braucht nie einen Teillastnachweis. -/
theorem handbeschickt_klein_nur_nennlast (tag : Datum) (a : Anlage) (b : Bool) (h : teillastNoetig tag a = some b)
    (hh : a.handbeschickt = true) (hk : a.nennW < 8000) : b = false := by
  unfold teillastNoetig at h
  split at h
  · simp at h
  · simp [hh, hk] at h
    exact h

/-- Ein automatisches Raumheizgerät mit 9 kW und Pufferspeicher braucht seit dem 29. September 2021 keinen
Teillastnachweis, davor schon; das Zentralheizgerät braucht ihn vorher wie nachher nicht. -/
theorem puffer_begriffswechsel :
    teillastNoetig ⟨2021, 9, 28⟩ ⟨true, true, false, .raumheizgeraet, false, true, true, 9000⟩ = some true ∧
    teillastNoetig ⟨2021, 9, 29⟩ ⟨true, true, false, .raumheizgeraet, false, true, true, 9000⟩ = some false ∧
    teillastNoetig ⟨2021, 9, 28⟩ ⟨true, true, false, .zentralheizgeraet, false, true, true, 9000⟩ = some false ∧
    teillastNoetig ⟨2021, 9, 29⟩ ⟨true, true, false, .zentralheizgeraet, false, true, true, 9000⟩ = some false := by
  decide +kernel

/-- Bei 120 mg/MJ Basiswert und 400 mg/kg Stickstoff gehen die Lesarten auseinander; bei 140 mg/kg gilt der Basiswert. -/
theorem nox_lesarten :
    noxDeckelAmWert 120 400 = 13000 ∧ noxDeckelAmZuschlag 120 400 = 13560 ∧ noxGrenzwert 120 400 = none ∧
    noxGrenzwert 120 140 = some 12000 := by decide

/-- Unter dem Basiswert gibt es keinen Deckel: Der Grenzwert sinkt je 1 mg/kg um 0,06 mg/MJ. -/
theorem nox_abschlag (basis n : Nat) (h : n ≤ 140) :
    noxGrenzwert basis n = some (basis * 100 - 6 * (140 - (n : Int))) := by
  have h' : ¬ 140 < n := by omega
  have e : noxDeckelAmWert basis n = noxDeckelAmZuschlag basis n := by
    simp [noxDeckelAmWert, noxDeckelAmZuschlag, h']
  simp only [noxGrenzwert, ite_eq_left e]
  simp only [noxDeckelAmWert, ite_eq_right h']
  congr 1
  omega

/- Nicht-Leerheit. -/
example : teillastNoetig ⟨2022, 1, 1⟩ ⟨true, true, true, .sonstige, false, false, false, 7999⟩ = some false := by
  decide +kernel
example : teillastNoetig ⟨2022, 1, 1⟩ ⟨true, true, true, .sonstige, false, false, false, 8000⟩ = some true := by
  decide +kernel
example : teillastNoetig ⟨2022, 1, 1⟩ ⟨true, true, false, .raumheizgeraet, false, true, false, 10000⟩ = some true := by
  decide +kernel
example : teillastNoetig ⟨2022, 1, 1⟩ ⟨false, false, false, .sonstige, false, false, false, 20000⟩ = none := by
  decide +kernel
/- Vor dem 29. September 2021 nur Kleinfeuerungen. -/
example : teillastNoetig ⟨2020, 1, 1⟩ ⟨true, true, false, .sonstige, false, false, false, 20000⟩ = none := by
  decide +kernel
example : teillastPunktZulaessig ⟨2022, 1, 1⟩ ⟨true, true, false, .einzelraumheizgeraet, true, false, false, 7000⟩ 2500
    = some true := by decide +kernel
example : teillastPunktZulaessig ⟨2022, 1, 1⟩ ⟨true, true, false, .einzelraumheizgeraet, true, false, false, 7000⟩ 2100
    = some false := by decide +kernel
example : teillastPunktZulaessig ⟨2022, 1, 1⟩ ⟨true, true, false, .sonstige, false, false, false, 20000⟩ 6000
    = some true := by decide +kernel
example : teillastPunktZulaessig ⟨2022, 1, 1⟩ ⟨true, true, false, .sonstige, false, false, false, 20000⟩ 6001
    = some false := by decide +kernel
example : teillastPunktZulaessig ⟨2022, 1, 1⟩ ⟨true, true, true, .sonstige, false, false, false, 20000⟩ 10000
    = some true := by decide +kernel
example : teillastNoetig ⟨2022, 1, 1⟩ ⟨true, true, false, .sonstige, false, false, false, 400000⟩ = some true := by
  decide +kernel
example : teillastNoetig ⟨2022, 1, 1⟩ ⟨true, true, false, .sonstige, false, false, false, 400001⟩ = none := by
  decide +kernel
example : pruefgas true = .g31 ∧ pruefgas false = .g20 := by decide
example : noxGrenzwert 80 150 = some 8060 := by decide
example : noxGrenzwert 140 100 = some 13760 := nox_abschlag 140 100 (by omega)

end AustrianLawLean.BgldHKG.Pruefbedingungen
