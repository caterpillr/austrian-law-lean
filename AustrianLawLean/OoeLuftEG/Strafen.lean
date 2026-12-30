import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Strafrahmen und Verfall (§ 47)

Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20000208), § 47 `LOO40026803` (seit 1. Mai 2026).
Die Vorfassung `LOO40024990` (abgerufen mit Stand 30. April 2026) wurde für die Strafrahmen verglichen.

Zitate (wörtlich, gekürzt mit […]):
* **§ 47 Abs 2** (`LOO40026803`, gekürzt): „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 3.000 Euro zu bestrafen, wer“
* **§ 47 Abs 3** (`LOO40026803`, gekürzt): „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 10.000 Euro zu bestrafen, wer“ und Z 4: „eine Verwaltungsübertretung nach Abs. 2 begeht, die im Zusammenhang mit einer Feuerungsanlage oder einer sonstigen Gasanlage mit einer Brennstoffwärmeleistung von mindestens 1 MW steht.“
* **§ 47 Abs 4** (`LOO40026803`): „Die Strafe des Verfalls von Brennstoffen, Feuerstätten oder wesentlichen Bauteilen von Feuerstätten kann ausgesprochen werden, wenn diese Gegenstände mit einer Verwaltungsübertretung nach Abs. 2 Z 1, 2 oder 4 im Zusammenhang stehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung vom 1. Mai 2026. Taten davor liefern `none`: Die Vorfassung hatte dieselben Rahmen von 3.000 und 10.000 Euro, aber andere Ziffern (§ 1 Abs 2 VStG; das Günstigkeitsprinzip ist nicht modelliert). Die Novelle LGBl. Nr. 30/2026 tritt nach ihrem Art II Abs 1 (Ende der Gesamtfassung) am zweitfolgenden Monatsersten nach der Kundmachung in Kraft, wirkt also nicht zurück; Art II Abs 3 bis 6 betreffen Datenblätter und das spätere Entfallen von Sätzen (Abs 5: § 29a Abs 7 nach sechs Jahren).

## Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)

* **Erste verspätete Registrierung.** Die Registerpflicht des § 18a trifft nur Anlagen ab 1 MW. Abs 3 Z 4 hebt jede Abs-2-Übertretung mit Zusammenhang zu einer solchen Anlage auf 10.000 Euro, also schon die erste; Abs 3 Z 1 nennt 10.000 Euro aber erst für den Wiederholungsfall. Das Modell gibt für die erste Unterlassung keinen Höchstbetrag an (`register_wiederholung`).
* **Verweise ins Leere oder auf die falsche Stelle.** Abs 2 Z 23b straft, wer Inspektionen „entgegen der Bestimmung des § 29 Abs. 5“ nicht oder nicht zeitgerecht veranlasst. § 29 hat nur drei Absätze; die Veranlassung steht in § 29a Abs 5. Z 6 nennt die Bewilligung nach § 41 Abs 1 für Lagerstätten; § 41 ist entfallen. Ob Z 23b den § 29a Abs 5 meint, ist eine Auslegungsfrage; weil es um eine Strafnorm geht, sagt das Modell hier nicht „strafbar“, sondern `offen` (`inspektion_nicht_veranlasst_offen`).

## Rechtsprechung

Am 30. Dezember 2026 abgefragt mit `ris.py judikatur` (‚LuftREnTG OÖ 2002‘ und § 47, Gerichte Vwgh und Lvwg, und Entscheidungstexte): 0 Treffer. Keine Rechtsprechungsaussage.

## Befunde

* **Ab 1 MW wird aus 3.000 Euro 10.000 Euro** (Abs 3 Z 4), für die Übertretungen nach Abs 2, die mit der Anlage zusammenhängen; ausgenommen sind hier Z 23b (Verweis ins Leere) und die erste verspätete Registrierung, für die das Modell keinen Betrag nennt (`ab_1MW_hoeher`).
* **Verfall nur bei Brennstoff- und Prüfbericht-Übertretungen** (Abs 2 Z 1, 2 und 4).

## Nicht modelliert

* Die übrigen Ziffern des Abs 2 (Aufzählung mit mehr als dreißig Tatbeständen); modelliert sind nur die hier benannten.
* Die Strafbemessung im Einzelfall, VStG § 16 (Ersatzfreiheitsstrafe), § 22 und § 31 (Verjährung), § 45 (Ermahnung).
* Ob eine Tat mit Absicht oder fahrlässig begangen wurde (§ 5 VStG).
* Annahme: Die Anlage unterliegt nicht der Industrieemissionsrichtlinie 2010/75/EU; für solche Anlagen gilt dieses Gesetz nicht (§ 2 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 47 Abs 2 bis 4 Oö. LuftEG 2002 (Strafrahmen, Verfall) | `ab_1MW_hoeher`, `inspektion_nicht_veranlasst_offen`

namespace AustrianLawLean.OoeLuftEG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ausgewählte Tatbestände des § 47 Abs 2 und 3. -/
inductive Tat where
  | brennstoffe47Z1
  | brennstoffVerbot47Z2
  | pruefberichtNichtUebermittelt47Z4
  | registerNichtEingetragen (wiederholung : Bool)
  | ohneBewilligung47Z6
  | ohneAnzeige47Z7
  | ohneUeberpruefungBetrieben47Z8
  | ohneWiederkehrendeUeberpruefung47Z15
  | maengelNichtBehoben47Z23
  | inspektionNichtVeranlasst47Z23b
  | datenNichtAufbewahrt47Abs3Z2
  | keineKontinuierlicheUeberwachung47Abs3Z3
  deriving DecidableEq, Repr

/-- § 47 Abs 3: Nennt die Tat schon selbst den höheren Rahmen? (Z 1 wiederholte Registerpflicht, Z 2 Datenaufbewahrung, Z 3 Überwachung). -/
def abs3Tat : Tat → Bool
  | .registerNichtEingetragen w => w
  | .datenNichtAufbewahrt47Abs3Z2 => true
  | .keineKontinuierlicheUeberwachung47Abs3Z3 => true
  | _ => false

/-- Inkrafttreten der geprüften Fassung. -/
def inkraft47 : Datum := ⟨2026, 5, 1⟩

/-- § 47 Abs 2 und 3: Höchstbetrag der Geldstrafe in Cent. `anlageAb1MW`: die Tat steht im Zusammenhang mit einer Feuerungs- oder sonstigen Gasanlage von mindestens 1 MW Brennstoffwärmeleistung. `none` für Taten vor dem 1. Mai 2026, für Z 23b, wo der Verweis ins Leere geht (siehe `strafbar`), und für die erste verspätete Registrierung. -/
def hoechststrafeCent (tattag : Datum) (tat : Tat) (anlageAb1MW : Bool) : Option Nat :=
  if Datum.lt tattag inkraft47 then none
  else match tat with
    | .inspektionNichtVeranlasst47Z23b => none
    | .registerNichtEingetragen false => none
    | t => some (if abs3Tat t || anlageAb1MW then 1000000 else 300000)

/-- Ist die Tat nach § 47 strafbar (soweit der Tatbestand feststeht)? Z 23b: offen, weil die Strafbestimmung auf § 29 Abs 5 verweist, den es nicht gibt. -/
def strafbar (tattag : Datum) : Tat → Option Wertung
  | t => if Datum.lt tattag inkraft47 then none else some (match t with
    | .inspektionNichtVeranlasst47Z23b => .offen
    | _ => .ja)

/-- § 47 Abs 3 Z 4: Bei einer Anlage ab 1 MW gilt für jede modellierte Tat der höhere Rahmen, außer für Z 23b (Verweis ins Leere) und die erste verspätete Registrierung. -/
theorem ab_1MW_hoeher (t : Tat) (h1 : t ≠ .inspektionNichtVeranlasst47Z23b) (h2 : t ≠ .registerNichtEingetragen false) :
    hoechststrafeCent ⟨2026, 12, 30⟩ t true = some 1000000 := by
  cases t with
  | registerNichtEingetragen w => cases w <;> first | exact absurd rfl h2 | decide
  | inspektionNichtVeranlasst47Z23b => exact absurd rfl h1
  | _ => decide

example : hoechststrafeCent ⟨2026, 12, 30⟩ .brennstoffe47Z1 false = some 300000 ∧
    hoechststrafeCent ⟨2026, 12, 30⟩ .brennstoffe47Z1 true = some 1000000 :=
  ⟨by decide, ab_1MW_hoeher _ (by decide) (by decide)⟩

/-- § 47 Abs 3 Z 1 und Z 4: Im Wiederholungsfall bis 10.000 Euro; für die erste Unterlassung ist der Rahmen offen (siehe Wortlautfragen). -/
theorem register_wiederholung (ab1 : Bool) :
    hoechststrafeCent ⟨2026, 12, 30⟩ (.registerNichtEingetragen false) ab1 = none ∧
    hoechststrafeCent ⟨2026, 12, 30⟩ (.registerNichtEingetragen true) ab1 = some 1000000 := by
  cases ab1 <;> decide

/-- Für jede Tat gilt: Bei einer großen Anlage liegt der Höchstbetrag nie unter dem sonstigen. -/
theorem gross_nie_niedriger (tag : Datum) (t : Tat) (a b : Nat)
    (ha : hoechststrafeCent tag t false = some a) (hb : hoechststrafeCent tag t true = some b) : a ≤ b := by
  unfold hoechststrafeCent at ha hb
  split at ha
  · contradiction
  · rename_i h
    simp only [h] at hb
    cases t with
    | registerNichtEingetragen w => cases w <;> simp [abs3Tat] at ha hb <;> omega
    | _ => simp [abs3Tat] at ha hb <;> omega

example : (300000 : Nat) ≤ 1000000 :=
  gross_nie_niedriger ⟨2026, 12, 30⟩ .ohneAnzeige47Z7 _ _ (by decide) (by decide)

/-- § 47 Abs 2 Z 23b: Die Nichtveranlassung der Inspektion ist nach dem Wortlaut nicht sicher strafbar. -/
theorem inspektion_nicht_veranlasst_offen :
    strafbar ⟨2026, 12, 30⟩ .inspektionNichtVeranlasst47Z23b = some .offen ∧
    hoechststrafeCent ⟨2026, 12, 30⟩ .inspektionNichtVeranlasst47Z23b false = none ∧
    strafbar ⟨2026, 12, 30⟩ .ohneAnzeige47Z7 = some .ja := by
  decide

example : hoechststrafeCent ⟨2026, 4, 30⟩ .brennstoffe47Z1 false = none := by decide

/-- § 47 Abs 4: Verfall von Brennstoffen, Feuerstätten oder wesentlichen Bauteilen ist möglich, wenn die Gegenstände mit einer Übertretung nach Abs 2 Z 1, 2 oder 4 zusammenhängen (Befugnis: „kann“). -/
def verfallMoeglich (tattag : Datum) (tat : Tat) (gegenstandZusammenhang : Bool) : Option Bool :=
  if Datum.lt tattag inkraft47 then none
  else some (gegenstandZusammenhang && match tat with
    | .brennstoffe47Z1 => true
    | .brennstoffVerbot47Z2 => true
    | .pruefberichtNichtUebermittelt47Z4 => true
    | _ => false)

/-- § 47 Abs 4: Für die unbewilligte Errichtung gibt es keinen Verfall, für verbotene Brennstoffe schon. -/
theorem ooelufteg_verfall_beispiele :
    verfallMoeglich ⟨2026, 12, 30⟩ .brennstoffVerbot47Z2 true = some true ∧
    verfallMoeglich ⟨2026, 12, 30⟩ .brennstoffe47Z1 true = some true ∧
    verfallMoeglich ⟨2026, 12, 30⟩ .pruefberichtNichtUebermittelt47Z4 true = some true ∧
    verfallMoeglich ⟨2026, 12, 30⟩ .brennstoffe47Z1 false = some false ∧
    verfallMoeglich ⟨2026, 12, 30⟩ .ohneBewilligung47Z6 true = some false := by
  decide

end AustrianLawLean.OoeLuftEG.Strafen
