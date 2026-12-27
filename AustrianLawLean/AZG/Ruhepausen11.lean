import AustrianLawLean.AZG.Ruhezeiten
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kurzpausen und Sonderregeln zur Ruhezeit (§§ 11, 12 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 11 (`NOR40196082`), § 12
(`NOR40206203`). § 12 Abs 2a gilt in dieser Fassung ab 1. September 2018 (§ 34 Abs 37). Die allgemeine Ruhepause und die Verkürzung
durch Kollektivvertrag stehen in `AZG.Ruhezeiten`.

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

## Befunde

* **Kurzpausen zählen zur Arbeitszeit (`azg_kurzpause_ist_arbeitszeit`).**
* **Acht Stunden im Gastgewerbe nur bei geteiltem Dienst (`azg_ruhezeit_gast`):** Die Tagesarbeitszeit muss durch mindestens drei Stunden
  Pause unterbrochen sein, und nur für Küche und Service.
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

open Grundlagen.Wertung (Wertung)
open Ruhezeiten (Ruhezeit)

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

/-- § 11 Abs 6: Kurzpausen der Abs 3 und 4 gelten als Arbeitszeit; die gewöhnliche Ruhepause nicht (RS0051930).
    @key p11/abs6/satz1 -/
def arbeitszeitMinuten (anwesenheit ruhepausen kurzpausenMinuten : Nat) : Nat := anwesenheit - ruhepausen + kurzpausenMinuten

/-! ## § 12 Abs 2a und 2b -/

/-- § 12 Abs 2a Satz 2: geteilter Dienst: eine Pause von mindestens drei Stunden.
    @key p12/abs2a/satz2 -/
def geteilterDienst (pausenMinuten : Nat) : Bool := decide (180 ≤ pausenMinuten)

/-- § 12 Abs 2a Satz 1: Ruhezeit (in Minuten) im Gast-, Schank- und Beherbergungsgewerbe für Küche und Service bei geteilten Diensten.
    Sonst gilt § 12 Abs 1 und 2 (`Ruhezeiten.taeglicheRuhezeit`).
    @key p12/abs2a/satz1 -/
def ruhezeitGastOk (gewerbe kuecheOderService : Bool) (pausenMinuten ruheMinuten : Nat) : Bool :=
  if gewerbe && kuecheOderService && geteilterDienst pausenMinuten then decide (480 ≤ ruheMinuten) else decide (660 ≤ ruheMinuten)

/-- § 12 Abs 2b: Saisonbetrieb: nur zu bestimmten Zeiten offen, oder höchstens ein- oder zweimal im Jahr deutlich verstärkte Tätigkeit
    mit nötiger zusätzlicher Aufnahme.
    @key p12/abs2b/satz1
    @key p12/abs2b/z1
    @key p12/abs2b/z2 -/
def saisonbetrieb (nurBestimmteZeitenOffen : Bool) (spitzenImJahr : Nat) (zusaetzlichePersonalaufnahme : Bool) : Bool :=
  nurBestimmteZeitenOffen || (decide (1 ≤ spitzenImJahr) && decide (spitzenImJahr ≤ 2) && zusaetzlichePersonalaufnahme)

/-- § 12 Abs 2a Satz 3: Ausgleich rechtzeitig? Außerhalb eines Saisonbetriebs binnen vier Wochen (28 Tage); im Saisonbetrieb nach
    Möglichkeit während der Saison, spätestens im Anschluss: bis zum Saisonende `ja`, danach `offen`, weil ‚im Anschluss‘ keinen Tag
    nennt.
    @key p12/abs2a/satz3 -/
def ausgleichRechtzeitig2a (saison : Bool) (verkuerzungTag ausgleichTag saisonEndeTag : Nat) : Wertung :=
  if saison then (if ausgleichTag ≤ saisonEndeTag then .ja else .offen)
  else .ofBool (decide (ausgleichTag ≤ verkuerzungTag + 28))

/-- § 12 Abs 2a Satz 4: Ist der Ausgleich bis zum Ende des Arbeitsverhältnisses nicht erfolgt, gebührt Geld in Höhe des Normallohns und
    der Zuschläge für die während der Ruhezeit geleistete Tätigkeit (Cent).
    @key p12/abs2a/satz4 -/
def ausgleichGeld (ausgeglichen : Bool) (normallohnCent zuschlaegeCent : Nat) : Nat :=
  if ausgeglichen then 0 else normallohnCent + zuschlaegeCent

/-! ## § 12 Abs 2c, 2d und 4 -/

/-- § 12 Abs 2c Satz 1: Bei durchlaufendem Schichtwechsel darf die Ruhezeit einmal je Schichtturnus beim Wechsel auf eine Schichtlänge
    verkürzt werden, nicht unter acht Stunden (in Stunden).
    @key p12/abs2c/satz1 -/
def schichtwechselVerkuerzung (ununterbrochenerFortgang : Bool) (bisherimTurnus schichtlaenge neueRuhe : Nat) : Bool :=
  ununterbrochenerFortgang && decide (bisherimTurnus = 0) && decide (neueRuhe = schichtlaenge) && decide (8 ≤ neueRuhe)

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

/-- Befund (§ 11 Abs 6): Kurzpausen erhöhen die Arbeitszeit, Ruhepausen nicht. -/
theorem azg_kurzpause_ist_arbeitszeit :
    arbeitszeitMinuten 510 30 0 = 480 ∧ arbeitszeitMinuten 510 30 10 = 490 ∧
    kurzpausen true true false = .geschuldet ∧ kurzpausen true false false = .nicht ∧
    kurzpausen false true true = .zulaessig ∧ kurzpausen false true false = .nicht ∧
    nachtschwerPauseOk [10] [] = true ∧ nachtschwerPauseOk [9] [] = false ∧ nachtschwerPauseOk [] [15] = true ∧
    nachtschwerPauseOk [5, 5] [9] = false := by
  decide

/-- Befund (§ 12 Abs 2a): Acht Stunden reichen nur bei geteiltem Dienst in Küche oder Service des Gastgewerbes, sonst elf. -/
theorem azg_ruhezeit_gast :
    ruhezeitGastOk true true 180 480 = true ∧ ruhezeitGastOk true true 179 480 = false ∧
    ruhezeitGastOk true false 180 480 = false ∧ ruhezeitGastOk false true 180 480 = false ∧
    ruhezeitGastOk true true 180 479 = false ∧ ruhezeitGastOk false false 0 660 = true ∧
    ausgleichRechtzeitig2a false 100 128 0 = .ja ∧ ausgleichRechtzeitig2a false 100 129 0 = .nein ∧
    ausgleichRechtzeitig2a true 100 200 200 = .ja ∧ ausgleichRechtzeitig2a true 100 201 200 = .offen ∧
    ausgleichGeld true 4000 1000 = 0 ∧ ausgleichGeld false 4000 1000 = 5000 := by
  decide

/-- Befund (§ 12 Abs 2d): Über zwölf Stunden Normalarbeitszeit nach § 5a verlangen 23 Stunden Ruhe. -/
theorem azg_ruhe_nach_erholungsschicht :
    mindestRuheNach5a 13 = 23 ∧ mindestRuheNach5a 24 = 23 ∧ mindestRuheNach5a 12 = 11 := by
  decide

/-- Beispiele zu § 12 Abs 2b, 2c und 4. -/
theorem azg_saison_und_schicht :
    saisonbetrieb true 0 false = true ∧ saisonbetrieb false 1 true = true ∧ saisonbetrieb false 2 true = true ∧
    saisonbetrieb false 3 true = false ∧ saisonbetrieb false 0 true = false ∧ saisonbetrieb false 1 false = false ∧
    schichtwechselVerkuerzung true 0 8 8 = true ∧ schichtwechselVerkuerzung true 0 7 7 = false ∧
    schichtwechselVerkuerzung true 1 8 8 = false ∧ schichtwechselVerkuerzung false 0 8 8 = false ∧
    schichtwechselVerkuerzung true 0 8 9 = false ∧ schichtAusgleich 8 = 3 ∧ schichtAusgleich 10 = 1 ∧
    ausnahmeVonWochenruhe .ja true false = .ja ∧ ausnahmeVonWochenruhe .ja false true = .ja ∧
    ausnahmeVonWochenruhe .ja false false = .nein ∧ ausnahmeVonWochenruhe .nein true true = .nein := by
  decide

/-- § 12 Abs 1: Ohne geteilten Dienst reichen 659 Minuten nicht. -/
theorem azg_ruhezeit_elf_grenze : ruhezeitGastOk false false 0 659 = false := by decide

end AustrianLawLean.AZG.Ruhepausen11
