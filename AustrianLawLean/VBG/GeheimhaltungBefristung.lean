import AustrianLawLean.BDG.Dienstpflichten
import AustrianLawLean.VBG.Dienstvertrag
import AustrianLawLean.VBG.Karenz

/-!
# Vertragsbedienstete des Bundes: Geheimhaltung sonstiger Organe, Vertretungszeiten vor 1999, Verjährung und Karenzurlaub (§§ 79, 80, 81, 83 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 79 (`NOR40270968`), § 80 (`NOR40034713`), § 81 (`NOR12116854`), § 83 (`NOR40019881`).

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG, Gesetzesnummer `10008470`), ergänzend gelesen:
§ 46 (`NOR40270940`), § 219 (`NOR40212020`).

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948, ergänzend gelesen:
§ 29c (`NOR40145416`).

Personenkreis: § 80 und § 83 Vertragsbedienstete des Bundes; § 79 Organe mit Aufgaben der Bundesverwaltung ohne eigene dienstrechtliche Regelung über die
Geheimhaltung (also gerade nicht die Vertragsbediensteten selbst, für die § 5 Abs 1 VBG gilt, und nicht Beamtinnen und Beamte).

Zitate:
* **§ 79 VBG:** „Für Organe, die mit Aufgaben der Bundesverwaltung betraut sind und für die keine dienstrechtliche Regelung über die Geheimhaltung besteht, gilt § 46 Abs. 1 bis 4 und 6 BDG 1979.“
* **§ 80 VBG:** „gilt § 4a Abs. 4 mit der Maßgabe, daß Zeiten, die vor dem Beginn des Jahres 1999 liegen, nur bis zum Höchstausmaß von einem Jahr auf die Fünfjahresfrist anzurechnen sind.“
* **§ 83 Abs 3 VBG:** „§ 219 Abs. 5b und 5c BDG 1979 ist auf Vertragslehrer mit der Maßgabe anzuwenden, dass im Fall des Abs. 5c an die Stelle der Bezugnahme auf § 75a Abs. 2 Z 2 lit. a BDG 1979 die Bezugnahme auf § 29c Abs. 4 Z 2 lit. a tritt.“
* **§ 219 Abs 5c BDG:** „Verwendungen als Lehrer in Vollbeschäftigung im Ausland im Rahmen eines Lehrervermittlungs- und -austauschprogrammes auf Grund einer zwischenstaatlichen Vereinbarung sind Fällen des § 75a Abs. 2 Z 2 lit. a gleichzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: RIS Justiz, Rechtssätze zu §§ 79, 80, 81 und 83 VBG, je 0 Treffer. VwGH und VfGH nicht abgefragt, keine Volltextsuche.

## Annahmen

* § 80: Wer Zeiten vor 1999 in einem Bundesdienstverhältnis hat, fällt immer unter Z 1 oder Z 2; die Begrenzung wirkt daher für jede solche Zeit, eine eigene Eingabe braucht es nicht.
* § 80: Vor und nach 1999 liegende angebrochene Monate werden nicht zu vollen Monaten zusammengerechnet; kommt es darauf an (59 volle Monate und zwei Reste), bleibt das Ergebnis offen.
* § 83 Abs 3: Gleichgehalten wird der Fall, dass für die Auslandsverwendung ein Karenzurlaub gewährt ist (§ 29c Abs 4 Z 2 lit a: höchstens drei Jahre). § 219 Abs 5b BDG ist mit Ablauf des 31. August 2007 außer Kraft.

## Mutation

Überlebende sind gleichwertig: die Beendigung ändert die Pflicht nach § 46 Abs 2 nicht, und bei der Ausbildung liest die Karenzrechnung die Anlassmonate nicht.

## Nicht modelliert

@nicht-modelliert 10008115/p81: Übergang 1997: § 18a gilt für Forderungen, über die am 1. Juli 1997 noch nicht rechtskräftig entschieden war und die nicht gerichtsanhängig waren; Forderungen aus der Zeit davor sind heute längst verjährt oder entschieden
@nicht-modelliert 10008115/p83/abs1: Karenzurlaube vor dem 1. Mai 1995: alte Fassung des § 29b Abs 6 (nicht gelesen); die Urlaube sind beendet
@nicht-modelliert 10008115/p83/abs2: Karenzurlaube nach der bis 30. Juni 1997 geltenden Fassung des § 29b (nicht gelesen); die Urlaube sind beendet
@nicht-modelliert 10008115/p83/abs4: Übergang 2001: nicht für Karenzurlaube, die beim Inkrafttreten des § 29c Abs 4 Z 2 schon beendet waren
@nicht-modelliert 10008115/p83/abs5: Antragsfrist bis 30. Juni 2002, abgelaufen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 80, 83 Abs 3 VBG (Geheimhaltung, Vertretungszeiten vor 1999, Lehreraustausch) | `vbg_vertretung_vor_1999_hoechstens_ein_jahr`

namespace AustrianLawLean.VBG.GeheimhaltungBefristung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BDG.Dienstpflichten (Tatsache Geheimhaltung Aussagevorgehen)
open AustrianLawLean.VBG.Dienstvertrag (Befristung Stand befristungsstand befristungMuster)

/-! ## Geheimhaltung sonstiger Organe (§ 79) -/

/-- § 79: Geheimhaltungspflicht nach § 46 Abs 1, 2 und 6 BDG für Organe mit Aufgaben der Bundesverwaltung ohne eigene dienstrechtliche Regelung.
    `none`: § 79 erfasst die Person nicht (dann gilt, was sonst gilt; nicht „keine Pflicht“).
    @key 10008115/p79/t1 -/
def geheimhaltung79 (aufgabenDerBundesverwaltung dienstrechtlicheRegelung : Bool) (t : Tatsache) (beendet : Bool) : Option Geheimhaltung :=
  if aufgabenDerBundesverwaltung && !dienstrechtlicheRegelung then some (BDG.Dienstpflichten.geheimhaltung t beendet) else none

/-- § 79 mit § 46 Abs 3 und 4 BDG: Vorgehen bei einer Aussage vor Gericht oder Verwaltungsbehörde, für dieselben Organe.
    @key 10008115/p79/t1 -/
def aussage79 (aufgabenDerBundesverwaltung dienstrechtlicheRegelung unterliegtGeheimhaltung ausLadungErkennbar : Bool) : Option Aussagevorgehen :=
  if aufgabenDerBundesverwaltung && !dienstrechtlicheRegelung then
    some (BDG.Dienstpflichten.aussagevorgehen unterliegtGeheimhaltung ausLadungErkennbar) else none

/-- Muster: eine Tatsache aus der Akte, deren Geheimhaltung zur Vorbereitung einer Entscheidung erforderlich ist. -/
def tatsacheMuster : Tatsache := ⟨true, false, [.entscheidungsvorbereitung], true, false⟩

example : geheimhaltung79 true false tatsacheMuster true = some .geheimzuhalten ∧
    geheimhaltung79 true false { tatsacheMuster with amtlicheMitteilungAnEmpfaenger := true } false = some .keinGebotNachParagraph46 ∧
    geheimhaltung79 true true tatsacheMuster false = none ∧ geheimhaltung79 false false tatsacheMuster false = none ∧
    aussage79 true false true true = some .meldenUndEntbindungAbwarten ∧ aussage79 true false true false = some .weitereFragenVerweigern ∧
    aussage79 true false false false = some .keineBesonderePflicht ∧ aussage79 true true true true = none ∧ aussage79 false false true true = none := by decide

/-! ## Vertretungszeiten vor 1999 (§ 80) -/

/-- § 80: Die Dienstzeit befristeter Vertretungsverhältnisse für die Fünfjahresgrenze (volle Monate, Rest über die vollen Monate hinaus):
    Zeiten vor dem 1. Jänner 1999 zählen höchstens zwölf Monate. `vorMonate`, `vorRest`: Zeit vor 1999; `nachMonate`, `nachRest`: Zeit ab 1999.
    `none`: Ob zwei angebrochene Monate zusammen den 60. Monat füllen, ist offen.
    @key 10008115/p80/t1/satz1 @key 10008115/p80/z1 @key 10008115/p80/z2 @key 10008115/p80/s1 -/
def vertretungszeit80 (vorMonate : Nat) (vorRest : Bool) (nachMonate : Nat) (nachRest : Bool) : Option (Nat × Bool) :=
  let vor := if 12 ≤ vorMonate then (12, false) else (vorMonate, vorRest)
  if vor.2 && nachRest && vor.1 + nachMonate == 59 then none else some (vor.1 + nachMonate, vor.2 || nachRest)

/-- § 80 mit § 4a Abs 4: Stand eines befristeten Dienstverhältnisses, wenn Vertretungszeiten vor 1999 liegen. Die Felder der Dienstzeit in `b` werden
    durch die gekürzte Zeit ersetzt.
    @key 10008115/p80/s1 -/
def befristungsstand80 (b : Befristung) (vorMonate : Nat) (vorRest : Bool) (nachMonate : Nat) (nachRest : Bool) (stichtag : Datum) : Stand :=
  match vertretungszeit80 vorMonate vorRest nachMonate nachRest with
  | some (m, r) => befristungsstand { b with vertretungsMonate := m, vertretungsResttage := r } stichtag
  | none =>
    if b.ausnahme == some .vertretung || b.ausnahme == some .lehrlingWeiterverwendungVertretung then .offen
    else befristungsstand b stichtag

/-- Befund: Vor 1999 liegende Vertretungszeit zählt höchstens ein Jahr: 20 Jahre davor zählen wie genau ein Jahr. -/
theorem vbg_vertretung_vor_1999_hoechstens_ein_jahr (n : Nat) (r : Bool) :
    vertretungszeit80 240 true n r = vertretungszeit80 12 false n r := by
  simp [vertretungszeit80]

example : vertretungszeit80 11 false 48 false = some (59, false) ∧ vertretungszeit80 13 true 48 false = some (60, false) ∧
    vertretungszeit80 12 true 48 true = some (60, true) ∧ vertretungszeit80 11 true 48 true = none ∧
    vertretungszeit80 11 true 47 true = some (58, true) ∧ vertretungszeit80 11 true 49 true = some (60, true) ∧
    vertretungszeit80 11 true 48 false = some (59, true) ∧ vertretungszeit80 11 false 48 true = some (59, true) ∧
    vertretungszeit80 0 false 61 false = some (61, false) ∧ vertretungszeit80 12 true 48 false = some (60, false) := by decide

/-- Zehn Jahre Vertretung vor 1999 und vier Jahre ab 1999 sind zusammen genau fünf anrechenbare Jahre (noch befristet); mit einem Tag mehr unbefristet. -/
example :
    befristungsstand80 { befristungMuster with ausnahme := some .vertretung } 120 false 48 false ⟨2027, 3, 31⟩ = .befristetOhneKettenregel ∧
    befristungsstand80 { befristungMuster with ausnahme := some .vertretung } 120 false 48 true ⟨2027, 3, 31⟩ = .unbefristetAbFuenfJahren ∧
    befristungsstand80 { befristungMuster with ausnahme := some .vertretung } 11 true 48 true ⟨2027, 3, 31⟩ = .offen ∧
    befristungsstand80 { befristungMuster with ausnahme := some .lehrlingWeiterverwendungVertretung } 11 true 48 true ⟨2027, 3, 31⟩ = .offen ∧
    befristungsstand80 befristungMuster 11 true 48 true ⟨2027, 3, 31⟩ = .befristet := by decide +kernel

/-! ## Lehreraustausch (§ 83 Abs 3) -/

/-- § 83 Abs 3 mit § 219 Abs 5c BDG und § 29c Abs 4 Z 2 lit a und Abs 6: Monate, die ein für die Auslandsverwendung eines Vertragslehrers in einem
    Lehrervermittlungs- und -austauschprogramm auf Grund zwischenstaatlicher Vereinbarung gewährter Karenzurlaub für zeitabhängige Rechte zählt
    (wie Ausbildung, höchstens 36, frühere Zeiten angerechnet). `none`: Der Absatz erfasst den Fall nicht.
    @key 10008115/p83/abs3 -/
def austauschMonate (vertragslehrer vollbeschaeftigt imAusland programmZwischenstaatlich karenzurlaub : Bool) (dauer : Nat)
    (frueher : List (Nat × Bool)) : Option Nat :=
  if vertragslehrer && vollbeschaeftigt && imAusland && programmZwischenstaatlich && karenzurlaub then
    some (VBG.Karenz.beruecksichtigteMonate .ausbildung dauer 0 frueher) else none

example : austauschMonate true true true true true 48 [] = some 36 ∧ austauschMonate true true true true true 24 [(20, false)] = some 16 ∧
    austauschMonate false true true true true 48 [] = none ∧ austauschMonate true false true true true 48 [] = none ∧
    austauschMonate true true false true true 48 [] = none ∧ austauschMonate true true true false true 48 [] = none ∧
    austauschMonate true true true true false 48 [] = none := by decide

end AustrianLawLean.VBG.GeheimhaltungBefristung
