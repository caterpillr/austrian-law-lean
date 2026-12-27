import AustrianLawLean.AZG.Geltungsbereich1
import AustrianLawLean.AZG.Ruhezeiten
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kurzpausen und Sonderregeln zur Ruhezeit (§§ 11, 12 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 11 (`NOR40196082`), § 12
(`NOR40206203`). § 12 Abs 2a gilt in dieser Fassung ab 1. September 2018 (§ 34 Abs 37); vorher antworten `ruhezeitGastOk` (unter elf
Stunden), `ausgleichRechtzeitig2a` und `ausgleichGeld` mit `offen` bzw. `none`. Die Vorfassung ließ die Verkürzung nur durch
Kollektivvertrag für Vollzeitkräfte in Küche und Service von Saisonbetrieben zu (Begründung des Initiativantrags 303/A XXVI. GP, zu
Art 1 Z 11 und 18); sie wird nicht nachgerechnet. Die allgemeine Ruhepause und die Verkürzung durch Kollektivvertrag stehen in
`AZG.Ruhezeiten`; `ruhezeitGastOk` rechnet mit `AZG.Ruhezeiten.taeglicheRuhezeit` weiter.

Zitate:
* **§ 11 AZG:**
  * § 11 Abs 3 Satz 1: „Bei Arbeiten, die werktags und sonntags einen ununterbrochenen Fortgang erfordern, sind den in Wechselschichten beschäftigten Arbeitnehmern anstelle der Pausen im Sinne des Abs. 1 Kurzpausen von angemessener Dauer zu gewähren.“
  * § 11 Abs 3 Satz 2: „Eine derartige Pausenregelung kann auch bei sonstiger durchlaufender mehrschichtiger Arbeitsweise getroffen werden.“
  * § 11 Abs 4 Satz 1: „Arbeitnehmern, die Nachtschwerarbeit im Sinne des Art. VII Abs. 2 oder 4, einer Verordnung nach Art. VII Abs. 3 oder eines Kollektivvertrages gemäß Art. VII Abs. 6 des Nachtschwerarbeitsgesetzes (NSchG), BGBl. Nr. 354/1981, leisten, ist während jeder Nacht, in der diese Arbeit geleistet wird, jedenfalls eine Kurzpause von mindestens zehn Minuten zu gewähren.“
  * § 11 Abs 4 Satz 2: „Mit dem Arbeitsablauf üblicherweise verbundene Unterbrechungen in der Mindestdauer von zehn Minuten, die zur Erholung verwendet werden können, können auf die Kurzpausen angerechnet werden.“
  * § 11 Abs 6 Satz 1: „Kurzpausen im Sinne der Abs. 3 und 4 gelten als Arbeitszeit.“
  * § 11 Abs 6 Satz 2: „(Anm.: Abs. 7 aufgehoben durch Art. 3 Z 1, BGBl. I Nr. 126/2017) (Anm.: Abs. 8 bis 10 aufgehoben durch BGBl. I Nr. 94/2014)“
* **§ 12 AZG:**
  * § 12 Abs 2a Satz 1: „Im Gast-, Schank- und Beherbergungsgewerbe kann für Arbeitnehmerinnen und Arbeitnehmer in Küche und Service bei geteilten Diensten die tägliche Ruhezeit auf mindestens acht Stunden verkürzt werden.“
  * § 12 Abs 2a Satz 2: „Ein geteilter Dienst liegt vor, wenn die Tagesarbeitszeit durch eine Ruhepause von mindestens drei Stunden unterbrochen wird.“
  * § 12 Abs 2a Satz 3: „Solche Verkürzungen sind innerhalb von vier Wochen, in Saisonbetrieben nach Möglichkeit während der Saison, spätestens jedoch im Anschluss an die Saison, durch Verlängerung einer anderen täglichen Ruhezeit auszugleichen.“
  * § 12 Abs 2a Satz 4: „Ist dieser Ausgleich bis zum Ende des Arbeitsverhältnisses nicht erfolgt, so gebührt den Arbeitnehmerinnen und Arbeitnehmern eine geldwerte Zahlung in Höhe des Normallohns und der Zuschläge, auf welche die Arbeitnehmerinnen und Arbeitnehmer für die während der Ruhezeit geleistete Tätigkeit Anspruch hatten.“
  * § 12 Abs 2b Satz 1: „Saisonbetriebe im Sinne des Abs. 2a sind Betriebe, die aufgrund des Jahreszeitenwechsels“
  * § 12 Abs 2b Z 1: „nur zu bestimmten Zeiten im Jahr offen haben und die übrigen Zeiten geschlossen halten, oder“
  * § 12 Abs 2b Z 2: „höchstens ein- oder zweimal im Jahr eine gegenüber den übrigen Zeiten deutlich verstärkte Geschäftstätigkeit entfalten, wodurch eine zusätzliche Personalaufnahme notwendig ist.“
  * § 12 Abs 2c Satz 1: „Bei Arbeiten, die werktags und sonntags einen ununterbrochenen Fortgang mit Schichtwechsel erfordern, kann die tägliche Ruhezeit einmal im Schichtturnus bei Schichtwechsel auf eine Schichtlänge, jedoch auf nicht weniger als acht Stunden verkürzt werden.“
  * § 12 Abs 2c Satz 2: „Innerhalb des Schichtturnusses ist eine andere tägliche Ruhezeit entsprechend zu verlängern.“
  * § 12 Abs 2d: „Beträgt die tägliche Normalarbeitszeit gemäß § 5a mehr als zwölf Stunden, ist abweichend von Abs. 1 eine ununterbrochene Ruhezeit von mindestens 23 Stunden zu gewähren.“
  * § 12 Abs 3 Satz 1: „Den Arbeitnehmern gebührt wöchentlich eine ununterbrochene Wochenruhe von mindestens sechsunddreißig Stunden.“
  * § 12 Abs 3 Satz 2: „Hievon kann in den Fällen der Schichtarbeit gemäß § 11 Abs. 3 nur insoweit abgewichen werden, als dies zur Ermöglichung des Schichtwechsels erforderlich ist.“
  * § 12 Abs 4: „Wenn es aus betrieblichen Gründen notwendig ist, können durch Verordnung für bestimmte Arten oder Gruppen von Betrieben oder im Einzelfall durch Bewilligung des Arbeitsinspektorates Ausnahmen von der Bestimmung des Abs. 3 zugelassen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz: ‚AZG §11‘ 8 Treffer (gelesen), ‚§12‘ 6 Treffer (gelesen). VwGH nicht abgefragt.

* **RS0051930** (`ECLI:AT:OGH0002:1983:RS0051930`): »Bestimmt der KollV nichts Abweichendes, so gilt der allgemeine Grundsatz, dass
  Ruhepausen nicht in die Arbeitszeit einzurechnen sind. Eine Ausnahmsregelung besteht für Kurzpausen im Sinne des § 11 Abs 3 AZG.«
* **RS0102995** (`ECLI:AT:OGH0002:1996:RS0102995`): »Der Zweck der Ruhepausen ist die Erholung des Arbeitnehmers; eine solche ist nur
  dann gewährleistet, wenn diese Pausen im voraus, spätestens bei ihrem Beginn, umfangmäßig feststehen.«
* **RS0051939** (`ECLI:AT:OGH0002:1983:RS0051939`): »Eine finanzielle Abgeltung der für den Arbeitgeber mit der Verkürzung der
  Mindestnachtruhezeit eintretenden Erschwernis - etwa dadurch, daß die nach Dienstantritt am nächsten Morgen geleisteten ersten Stunden
  als "Nachtdienststunden" zu werten sind - ist im AZG nicht vorgesehen.«

## Spannungen

**Wortlautfragen.**
* § 33 Abs 2 AZG lässt die Wochenruhe des § 12 Abs 3 erst mit einer Verordnung nach Abs 4 in Kraft treten. Die Wochenend- und
  Wochenruhe regelt das Arbeitsruhegesetz (Modul `ARG.Wochenruhe`).
* § 12 Abs 2a nennt für den Ausgleich ‚innerhalb von vier Wochen‘; der erste Tag wird mitgezählt, der letzte ist der 28. Tag nach der
  Verkürzung.
* § 12 Abs 2c erlaubt die Verkürzung ‚auf eine Schichtlänge, jedoch auf nicht weniger als acht Stunden‘. Das Modell liest die
  Schichtlänge als Untergrenze, mindestens aber acht Stunden: Zulässig ist jede neue Ruhezeit ab dem größeren der beiden Werte.

## Befunde

* **Kurzpausen werden nicht abgezogen (`azg_kurzpause_ist_arbeitszeit`):** Sie liegen in der Anwesenheit und zählen als Arbeitszeit; nur
  Ruhepausen werden abgezogen.
* **Acht Stunden im Gastgewerbe ohne Kollektivvertrag nur bei geteiltem Dienst (`azg_ruhezeit_gast`):** Die Tagesarbeitszeit muss durch
  mindestens drei Stunden Pause unterbrochen sein, und nur für Küche und Service. Ein Kollektivvertrag kann auch sonst verkürzen.
* **Über zwölf Stunden Normalarbeitszeit nach § 5a: 23 Stunden Ruhe (`azg_ruhe_nach_erholungsschicht`).**

**Annahmen:** Zeiten in Minuten, Ausgleichsfristen in Kalendertagen (Tageszahlen).

## Nicht modelliert

* @nicht-modelliert p12/abs3/satz2: Abweichung bei Schichtarbeit nur soweit zum Schichtwechsel erforderlich (bloße Verhältnismäßigkeit).
* @nicht-modelliert p11/abs6/satz2: Anmerkungen zur Aufhebung der Abs 7 bis 10.
* Die Verordnung und der Bescheid nach § 12 Abs 4 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 Abs 3, 4, 6; 12 Abs 2a bis 4 AZG, OGH RS0051930, RS0102995 | `azg_kurzpause_ist_arbeitszeit`, `azg_ruhezeit_gast`, `azg_ruhe_nach_erholungsschicht`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Ruhepausen11

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Geltungsbereich1 (reformTag)

/-! ## § 11 Abs 3, 4 und 6 -/

/-- Folge der Schichtarbeit für die Pause. -/
inductive Kurzpausen where
  /-- Abs 3 Satz 1: Kurzpausen sind zu gewähren. -/
  | geschuldet
  /-- Abs 3 Satz 2: Eine solche Regelung kann getroffen werden. -/
  | zulaessig
  /-- Abs 3 gilt nicht. -/
  | nicht
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Wechselschichtarbeit mit ununterbrochenem Fortgang werktags und sonntags schuldet Kurzpausen; sonstige durchlaufende
    mehrschichtige Arbeit lässt sie zu.
    @key p11/abs3/satz1
    @key p11/abs3/satz2 -/
def kurzpausen (ununterbrochenerFortgang wechselschicht sonstDurchlaufend : Bool) : Kurzpausen :=
  if ununterbrochenerFortgang && wechselschicht then .geschuldet
  else if sonstDurchlaufend then .zulaessig else .nicht

/-- § 11 Abs 4: Nachtschwerarbeit: in jeder Nacht eine Kurzpause von mindestens zehn Minuten; übliche Unterbrechungen von mindestens zehn
    Minuten, die der Erholung dienen können, werden angerechnet. `kurzpausen` und `erholbareUnterbrechungen` in Minuten.
    @key p11/abs4/satz1
    @key p11/abs4/satz2 -/
def nachtschwerPauseOk (kurzpausen erholbareUnterbrechungen : List Nat) : Bool :=
  (kurzpausen ++ erholbareUnterbrechungen).any (fun m => decide (10 ≤ m))

/-- § 11 Abs 6 mit § 2 Abs 1 Z 1: Arbeitszeit in Minuten ist die Anwesenheit ohne die Ruhepausen. Kurzpausen der Abs 3 und 4 liegen in
    der Anwesenheit, gelten als Arbeitszeit und werden nicht abgezogen (RS0051930). `pausen`: je Pause die Dauer in Minuten und, ob sie
    eine solche Kurzpause ist.
    @key p11/abs6/satz1 -/
def arbeitszeitMinuten (anwesenheit : Nat) (pausen : List (Nat × Bool)) : Nat :=
  anwesenheit - ((pausen.filter (fun p => !p.2)).map Prod.fst).foldl (· + ·) 0

/-! ## § 12 Abs 2a und 2b -/

/-- § 12 Abs 2a Satz 2: geteilter Dienst: eine Pause von mindestens drei Stunden.
    @key p12/abs2a/satz2 -/
def geteilterDienst (pausenMinuten : Nat) : Bool := decide (180 ≤ pausenMinuten)

/-- § 12 Abs 2a Satz 1: Genügt die Ruhezeit (in Minuten) am Tag `tag`? Elf Stunden genügen immer (Abs 1). Im Gast-, Schank- und
    Beherbergungsgewerbe für Küche und Service bei geteilten Diensten genügen acht Stunden. Sonst entscheidet § 12 Abs 1 und 2 mit
    Kollektivvertrag (`Ruhezeiten.taeglicheRuhezeit`, ganze Stunden abgerundet; eine verkürzte Ruhezeit ist zulässig, aber
    auszugleichen). Vor dem 1. September 2018 ist eine kürzere Ruhezeit `offen`.
    @key p12/abs2a/satz1 -/
def ruhezeitGastOk (tag : Datum) (gewerbe kuecheOderService : Bool) (pausenMinuten ruheMinuten : Nat)
    (kvVerkuerzung kvWeitereMassnahmen : Bool) : Wertung :=
  if 660 ≤ ruheMinuten then .ja
  else if Datum.lt tag reformTag then .offen
  else if gewerbe && kuecheOderService && geteilterDienst pausenMinuten && decide (480 ≤ ruheMinuten) then .ja
  else match Ruhezeiten.taeglicheRuhezeit (ruheMinuten / 60) kvVerkuerzung kvWeitereMassnahmen with
    | .unzulaessig => .nein
    | _ => .ja

/-- § 12 Abs 2b: Saisonbetrieb ist ein Betrieb, der aufgrund des Jahreszeitenwechsels nur zu bestimmten Zeiten offen hat, oder
    höchstens ein- oder zweimal im Jahr deutlich verstärkte Tätigkeit mit nötiger zusätzlicher Aufnahme entfaltet.
    @key p12/abs2b/satz1
    @key p12/abs2b/z1
    @key p12/abs2b/z2 -/
def saisonbetrieb (wegenJahreszeitenwechsel nurBestimmteZeitenOffen : Bool) (spitzenImJahr : Nat)
    (zusaetzlichePersonalaufnahme : Bool) : Bool :=
  wegenJahreszeitenwechsel &&
    (nurBestimmteZeitenOffen || (decide (1 ≤ spitzenImJahr) && decide (spitzenImJahr ≤ 2) && zusaetzlichePersonalaufnahme))

/-- § 12 Abs 2a Satz 3: Ausgleich rechtzeitig? Außerhalb eines Saisonbetriebs binnen vier Wochen (28 Tage); im Saisonbetrieb nach
    Möglichkeit während der Saison, spätestens im Anschluss: bis zum Saisonende `ja`, danach `offen`, weil ‚im Anschluss‘ keinen Tag
    nennt. Eine Verlängerung vor der Verkürzung ist kein Ausgleich (wie `Ruhezeiten.ausgleichRechtzeitig`). Verkürzung vor dem
    1. September 2018: `offen`. Tageszahlen nach `Datum.toTag`.
    @key p12/abs2a/satz3 -/
def ausgleichRechtzeitig2a (saison : Bool) (verkuerzungTag ausgleichTag saisonEndeTag : Nat) : Wertung :=
  if verkuerzungTag < reformTag.toTag then .offen
  else if ausgleichTag < verkuerzungTag then .nein
  else if saison then (if ausgleichTag ≤ saisonEndeTag then .ja else .offen)
  else .ofBool (decide (ausgleichTag ≤ verkuerzungTag + 28))

/-- § 12 Abs 2a Satz 4: Ist der Ausgleich bis zum Ende des Arbeitsverhältnisses nicht erfolgt, gebührt Geld in Höhe des Normallohns und
    der Zuschläge für die während der Ruhezeit geleistete Tätigkeit (Cent). `none`, solange das Arbeitsverhältnis läuft (`beendet`
    ist `false`; der Satz gibt dann nichts und schließt nichts aus) und für eine Verkürzung vor dem 1. September 2018.
    @key p12/abs2a/satz4 -/
def ausgleichGeld (verkuerzung : Datum) (beendet ausgeglichen : Bool) (normallohnCent zuschlaegeCent : Nat) : Option Nat :=
  if Datum.lt verkuerzung reformTag || !beendet then none
  else some (if ausgeglichen then 0 else normallohnCent + zuschlaegeCent)

/-! ## § 12 Abs 2c, 2d und 4 -/

/-- § 12 Abs 2c Satz 1: Ist die neue Ruhezeit (in Stunden) zulässig? Ab elf Stunden liegt keine Verkürzung vor. Darunter darf bei
    durchlaufendem Schichtwechsel einmal je Schichtturnus auf eine Schichtlänge verkürzt werden, jedoch nicht unter acht Stunden.
    @key p12/abs2c/satz1 -/
def schichtwechselVerkuerzung (ununterbrochenerFortgang : Bool) (bisherimTurnus schichtlaenge neueRuhe : Nat) : Bool :=
  decide (11 ≤ neueRuhe) ||
    (ununterbrochenerFortgang && decide (bisherimTurnus = 0) && decide (max schichtlaenge 8 ≤ neueRuhe))

/-- § 12 Abs 2c Satz 2: Eine andere Ruhezeit im Turnus ist entsprechend zu verlängern: um die fehlenden Stunden auf elf.
    @key p12/abs2c/satz2 -/
def schichtAusgleich (neueRuhe : Nat) : Nat := 11 - neueRuhe

/-- § 12 Abs 2d: Beträgt die Normalarbeitszeit nach § 5a mehr als zwölf Stunden, sind mindestens 23 Stunden Ruhe zu gewähren,
    sonst die elf Stunden des Abs 1.
    @key p12/abs2d -/
def mindestRuheNach5a (normalarbeitszeitStunden : Nat) : Nat := if 12 < normalarbeitszeitStunden then 23 else 11

/-- § 12 Abs 4: Ausnahmen von der Wochenruhe des Abs 3 gibt es, wenn sie betrieblich notwendig sind, durch Verordnung für Arten oder
    Gruppen von Betrieben oder durch Bewilligung des Arbeitsinspektorats im Einzelfall.
    @key p12/abs4 -/
def ausnahmeVonWochenruhe (betrieblichNotwendig : Wertung) (verordnung bewilligung : Bool) : Wertung :=
  .und betrieblichNotwendig (.ofBool (verordnung || bewilligung))

/-! ## Sätze -/

/-- Befund (§ 11 Abs 6): Die Kurzpause wird nicht abgezogen, die Ruhepause schon. -/
theorem azg_kurzpause_ist_arbeitszeit :
    arbeitszeitMinuten 510 [(30, false)] = 480 ∧ arbeitszeitMinuten 510 [(30, false), (10, true)] = 480 ∧
    arbeitszeitMinuten 510 [(10, true)] = 510 ∧ arbeitszeitMinuten 510 [(30, false), (10, false)] = 470 ∧
    kurzpausen true true false = .geschuldet ∧ kurzpausen true false false = .nicht ∧
    kurzpausen false true true = .zulaessig ∧ kurzpausen false true false = .nicht ∧
    nachtschwerPauseOk [10] [] = true ∧ nachtschwerPauseOk [9] [] = false ∧ nachtschwerPauseOk [] [15] = true ∧
    nachtschwerPauseOk [5, 5] [9] = false := by
  decide

/-- Befund (§ 12 Abs 2a): Ohne Kollektivvertrag reichen acht Stunden nur bei geteiltem Dienst in Küche oder Service des
    Gastgewerbes; ein Kollektivvertrag kann auch sonst verkürzen, vor dem 1. September 2018 ist es offen. -/
theorem azg_ruhezeit_gast :
    ruhezeitGastOk ⟨2026, 1, 1⟩ true true 180 480 false false = .ja ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ true true 179 480 false false = .nein ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ true false 180 480 false false = .nein ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ false true 180 480 false false = .nein ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ true true 180 479 false false = .nein ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ false false 0 660 false false = .ja ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ false false 0 600 true false = .ja ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ false false 0 599 true false = .nein ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ false false 0 480 true true = .ja ∧
    ruhezeitGastOk ⟨2018, 9, 1⟩ true true 180 480 false false = .ja ∧
    ruhezeitGastOk ⟨2018, 8, 31⟩ true true 180 480 false false = .offen ∧
    ruhezeitGastOk ⟨2018, 8, 31⟩ true true 180 660 false false = .ja := by
  decide

/-- Befund (§ 12 Abs 2a): 28 Tage außerhalb des Saisonbetriebs, nie vor der Verkürzung; Geld erst nach dem Ende des
    Arbeitsverhältnisses. -/
theorem azg_ausgleich_2a :
    ausgleichRechtzeitig2a false reformTag.toTag (reformTag.toTag + 28) 0 = .ja ∧
    ausgleichRechtzeitig2a false reformTag.toTag (reformTag.toTag + 29) 0 = .nein ∧
    ausgleichRechtzeitig2a false (reformTag.toTag + 5) (reformTag.toTag + 4) 0 = .nein ∧
    ausgleichRechtzeitig2a false (reformTag.toTag + 5) (reformTag.toTag + 5) 0 = .ja ∧
    ausgleichRechtzeitig2a true (reformTag.toTag + 5) (reformTag.toTag + 4) (reformTag.toTag + 100) = .nein ∧
    ausgleichRechtzeitig2a true reformTag.toTag (reformTag.toTag + 100) (reformTag.toTag + 100) = .ja ∧
    ausgleichRechtzeitig2a true reformTag.toTag (reformTag.toTag + 101) (reformTag.toTag + 100) = .offen ∧
    ausgleichRechtzeitig2a false (reformTag.toTag - 1) reformTag.toTag 0 = .offen ∧
    ausgleichGeld ⟨2026, 1, 1⟩ true true 4000 1000 = some 0 ∧ ausgleichGeld ⟨2026, 1, 1⟩ true false 4000 1000 = some 5000 ∧
    ausgleichGeld ⟨2026, 1, 1⟩ false false 4000 1000 = none ∧ ausgleichGeld ⟨2018, 8, 31⟩ true false 4000 1000 = none ∧
    ausgleichGeld ⟨2018, 9, 1⟩ true false 4000 1000 = some 5000 := by
  decide +kernel

/-- Befund (§ 12 Abs 2d): Über zwölf Stunden Normalarbeitszeit nach § 5a verlangen 23 Stunden Ruhe. -/
theorem azg_ruhe_nach_erholungsschicht :
    mindestRuheNach5a 13 = 23 ∧ mindestRuheNach5a 24 = 23 ∧ mindestRuheNach5a 12 = 11 := by
  decide

/-- § 12 Abs 2b: Ohne Jahreszeitenwechsel ist auch ein nur zeitweise offener Betrieb kein Saisonbetrieb. -/
theorem azg_saisonbetrieb_braucht_jahreszeitenwechsel (offen : Bool) (spitzen : Nat) (aufnahme : Bool) :
    saisonbetrieb false offen spitzen aufnahme = false := rfl

/-- Beispiele zu § 12 Abs 2b, 2c und 4. -/
theorem azg_saison_und_schicht :
    saisonbetrieb true true 0 false = true ∧ saisonbetrieb true false 1 true = true ∧ saisonbetrieb true false 2 true = true ∧
    saisonbetrieb true false 3 true = false ∧ saisonbetrieb true false 0 true = false ∧ saisonbetrieb true false 1 false = false ∧
    schichtwechselVerkuerzung true 0 8 8 = true ∧ schichtwechselVerkuerzung true 0 7 7 = false ∧
    schichtwechselVerkuerzung true 0 6 8 = true ∧ schichtwechselVerkuerzung true 0 8 9 = true ∧
    schichtwechselVerkuerzung true 0 9 8 = false ∧ schichtwechselVerkuerzung true 1 8 8 = false ∧
    schichtwechselVerkuerzung false 0 8 8 = false ∧ schichtwechselVerkuerzung false 0 8 10 = false ∧ schichtwechselVerkuerzung false 0 8 11 = true ∧
    schichtAusgleich 8 = 3 ∧ schichtAusgleich 10 = 1 ∧
    ausnahmeVonWochenruhe .ja true false = .ja ∧ ausnahmeVonWochenruhe .ja false true = .ja ∧
    ausnahmeVonWochenruhe .ja false false = .nein ∧ ausnahmeVonWochenruhe .nein true true = .nein := by
  decide

/-- § 12 Abs 1: Ohne geteilten Dienst und ohne Kollektivvertrag reichen 659 Minuten nicht, mit Kollektivvertrag schon. -/
theorem azg_ruhezeit_elf_grenze :
    ruhezeitGastOk ⟨2026, 1, 1⟩ false false 0 659 false false = .nein ∧
    ruhezeitGastOk ⟨2026, 1, 1⟩ false false 0 659 true false = .ja := by decide

end AustrianLawLean.AZG.Ruhepausen11
