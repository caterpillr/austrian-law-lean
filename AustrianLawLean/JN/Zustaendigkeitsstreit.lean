import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Instanzenzug

/-!
# Streit zwischen Gerichten erster Instanz (§ 47 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 47 (`NOR12020825`).

§ 47 gilt seit 1. Mai 1983.

Zitate:
* **§ 47 JN:**
  * § 47 Abs 1: „Streitigkeiten zwischen verschiedenen Gerichten erster Instanz über die Zuständigkeit für eine bestimmte Rechtssache sind von dem diesen Gerichten zunächst übergeordneten gemeinsamen höheren Gerichte zu entscheiden.“
  * § 47 Abs 2 Satz 1: „Die Entscheidung erfolgt auf Antrag einer Partei, auf Anzeige eines der beteiligten Gerichte oder aus Anlaß der Entscheidung über einen Rekurs gegen eine Zuständigkeitsentscheidung mit Beschluß.“
  * § 47 Abs 2 Satz 2: „Die Entscheidung ist ohne vorhergehende mündliche Verhandlung zu erlassen; es kann jedoch das Gericht vor der Entscheidung den Gerichten, welche sich in der Rechtssache für zuständig oder für nichtzuständig erklärten, sowie den Parteien die zur Aufklärung erforderlichen Äußerungen unter Anberaumung einer Frist abfordern.“
  * § 47 Abs 3: „Die Entscheidung, welche durch ein Rechtsmittel nicht angefochten werden kann, ist den Parteien durch das als zuständig bestimmte Gericht mitzutheilen.“
  * § 47 Abs 4: „Das zur Entscheidung berufene höhere Gericht kann alle Verfügungen treffen, welche sich in der Zwischenzeit zur Wahrung öffentlicher Interessen oder zur Sicherung der Parteien oder des Zweckes des Verfahrens nöthig erweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

1. ‚Zunächst übergeordnetes gemeinsames höheres Gericht‘ ist organisatorisch zu verstehen (RS0046343). Ein Bezirksgericht und sein
   Landesgericht haben als gemeinsames höheres Gericht das Oberlandesgericht.
2. Ein Streit setzt voraus, dass beide Gerichte rechtskräftig entschieden haben (RS0046354, RS0046374). Beim verneinenden Streit verlangt
   RS0046374 außerdem, dass kein weiteres Gericht zuständig sein kann.

## Rechtsprechung

Abfrage ‚JN §47‘ (47 Treffer), Justiz mit Text, 23. Dezember 2026; die ersten dreißig gelesen. VwGH und VfGH: nicht abgefragt.
* OGH **RS0046343**: »jenes, das organisatorisch unmittelbar über den vom Zuständigkeitsstreit betroffenen Gerichten erster Instanz
  steht«. Im Modell `gemeinsamesHoeheres`.
* OGH **RS0046354**: der Streit ist erst gegeben, »wenn rechtskräftige, die Zuständigkeit verneinende Beschlüsse« vorliegen.
* OGH **RS0046374**: »Ein Zuständigkeitsstreit im Sinne des § 47 JN liegt nur vor, wenn mehrere Gerichte ihre Zuständigkeit bejaht oder in einer Weise verneint haben, dass die Möglichkeit einer Zuständigkeit eines weiteren Gerichtes ausgeschlossen wäre, und diese Entscheidungen in Rechtskraft erwachsen sind.« Im Modell `streitLage`.
* OGH **RS0046391**: »auf eine allfällige Bindungswirkung des ersten Beschlusses, auch wenn dieser vielleicht unrichtig war, Bedacht
  zu nehmen«. Im Modell `bindungDesErsten`.
* OGH **RS0118458**: § 47 Abs 1 »setzt die Existenz beider über die Zuständigkeit streitenden Gerichte voraus.«
* OGH **RS0130467**: Abs 4 deckt nur Maßnahmen »in der Zwischenzeit«.

## Annahmen

Sprengel sind als Nummern eingegeben; welche Gerichte zusammengehören, ergibt das Gerichtsorganisationsrecht und ist nicht modelliert.

## Nicht modelliert

Die Form der Mitteilung (Abs 3) und die Möglichkeit, Äußerungen mit Fristsetzung abzufordern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 47 JN, OGH RS0046343, RS0046354, RS0046374, RS0046391, RS0118458, RS0130467 | `jn47_gemeinsames_hoeheres`, `jn47_streit_braucht_rechtskraft`

namespace AustrianLawLean.JN.Zustaendigkeitsstreit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.JN.Instanzenzug (Gericht)

/-- Ein Gericht erster Instanz mit den Gerichtsbezirken, die darüber stehen. -/
structure Ort where
  gericht : Gericht
  nummer : Nat
  lgSprengel : Nat
  hgSprengel : Nat
  olgSprengel : Nat
  deriving DecidableEq, Repr

/-- Ein höheres Gericht. -/
inductive Knoten where
  | landesgericht (sprengel : Nat)
  | handelsgericht (sprengel : Nat)
  | oberlandesgericht (sprengel : Nat)
  | obersterGerichtshof
  deriving DecidableEq, Repr

/-- Die höheren Gerichte über einem Gericht erster Instanz, vom nächsten an. Für andere Gerichte gibt es keine Kette. -/
def uebergeordnete (o : Ort) : Option (List Knoten) :=
  match o.gericht with
  | .bezirksgericht => some [.landesgericht o.lgSprengel, .oberlandesgericht o.olgSprengel, .obersterGerichtshof]
  | .bezirksgerichtHandelssachen => some [.handelsgericht o.hgSprengel, .oberlandesgericht o.olgSprengel, .obersterGerichtshof]
  | .landesgericht | .handelsgericht => some [.oberlandesgericht o.olgSprengel, .obersterGerichtshof]
  | .oberlandesgericht | .obersterGerichtshof => none

/-- § 47 Abs 1: Das nächste gemeinsame höhere Gericht (RS0046343). Die Kette eines Gerichtshofs beginnt über ihm, er ist also nie selbst
    das gemeinsame höhere Gericht.
    @key p47/abs1 -/
def gemeinsamesHoeheres (a b : Ort) : Option Knoten :=
  match uebergeordnete a, uebergeordnete b with
  | some ka, some kb => ka.find? fun k => kb.contains k
  | _, _ => none

/-- Wie ein Gericht über seine Zuständigkeit entschieden hat. -/
inductive Haltung where
  | bejaht
  | verneint
  | nochNichtEntschieden
  deriving DecidableEq, Repr

structure Stand where
  haltung : Haltung
  rechtskraeftig : Bool
  deriving DecidableEq, Repr

inductive StreitLage where
  | negativ
  | positiv
  | keiner
  /-- Ob ein weiteres Gericht zuständig sein kann, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 47 Abs 1: Streit nur bei zwei rechtskräftigen Entscheidungen gleicher Richtung (RS0046354, RS0046374). Beim verneinenden Streit muss
    außerdem ausgeschlossen sein, dass ein weiteres Gericht zuständig ist (`weiteresAusgeschlossen`, RS0046374). -/
def streitLage (a b : Stand) (weiteresAusgeschlossen : Wertung) : StreitLage :=
  if a.rechtskraeftig && b.rechtskraeftig then
    match a.haltung, b.haltung with
    | .verneint, .verneint => match weiteresAusgeschlossen with
      | .ja => .negativ
      | .nein => .keiner
      | .offen => .offen
    | .bejaht, .bejaht => .positiv
    | _, _ => .keiner
  else .keiner

/-- RS0046391: Ist der erste Beschluss bindend, darf die Entscheidung des Streits ihm nicht widersprechen. -/
def bindungDesErsten (ersterBindet : Wertung) (widersprichtIhm : Bool) : Wertung :=
  if widersprichtIhm then ersterBindet.nicht else .ja

/-- § 47 Abs 2: Antrag einer Partei, Anzeige eines beteiligten Gerichts oder der Rekurs gegen eine Zuständigkeitsentscheidung; jeder
    Anlass genügt.
    @key p47/abs2/satz1
    @nicht-modelliert p47/abs2/satz2: Die mündliche Verhandlung entfällt und die Äußerungen sind im Ermessen; keine Rechtsfolge zu berechnen. -/
def anlassZurEntscheidung (antragEinerPartei anzeigeEinesGerichts rekursGegenZustaendigkeit : Bool) : Bool :=
  antragEinerPartei || anzeigeEinesGerichts || rekursGegenZustaendigkeit

/-- § 47 Abs 3: Gegen die Entscheidung über den Streit gibt es kein Rechtsmittel. Die Mitteilung durch das bestimmte Gericht hat keine
    weitere Folge im Modell.
    @key p47/abs3 -/
def rechtsmittelGegenStreitentscheidung : Bool := false

/-- § 47 Abs 4: Zwischenverfügungen, solange nicht entschieden ist, und nur wenn nötig (RS0130467).
    @key p47/abs4 -/
def zwischenverfuegungZulaessig (entschieden noetigZurSicherung : Bool) : Bool := !entschieden && noetigZurSicherung

/-! ## Sätze -/

private def bh (n hg olg : Nat) : Ort := ⟨.bezirksgerichtHandelssachen, n, 0, hg, olg⟩
private def hg (n olg : Nat) : Ort := ⟨.handelsgericht, n, 0, n, olg⟩
private def bg (n lg olg : Nat) : Ort := ⟨.bezirksgericht, n, lg, 0, olg⟩
private def lg (n olg : Nat) : Ort := ⟨.landesgericht, n, n, 0, olg⟩

/-- Zwei Bezirksgerichte desselben Landesgerichts: das Landesgericht; verschiedener Landesgerichte im selben Oberlandesgericht: dieses;
    sonst der OGH. Ein Bezirksgericht und sein Landesgericht: das Oberlandesgericht. -/
theorem jn47_gemeinsames_hoeheres :
    gemeinsamesHoeheres (bg 1 5 1) (bg 2 5 1) = some (.landesgericht 5) ∧
      gemeinsamesHoeheres (bg 1 5 1) (bg 2 6 1) = some (.oberlandesgericht 1) ∧
      gemeinsamesHoeheres (bg 1 5 1) (bg 2 6 2) = some .obersterGerichtshof ∧
      gemeinsamesHoeheres (bg 1 5 1) (lg 5 1) = some (.oberlandesgericht 1) ∧
      gemeinsamesHoeheres (lg 5 1) (lg 6 1) = some (.oberlandesgericht 1) ∧
      gemeinsamesHoeheres (lg 5 1) ⟨.oberlandesgericht, 1, 0, 0, 1⟩ = none := by decide

/-- Bei den Bezirksgerichten für Handelssachen steht das Handelsgericht darüber; über zwei Gerichtshöfen das Oberlandesgericht, sonst
    der OGH. -/
theorem jn47_handelssachen :
    gemeinsamesHoeheres (bh 1 3 1) (bh 2 3 1) = some (.handelsgericht 3) ∧
      gemeinsamesHoeheres (bh 1 3 1) (bh 2 4 1) = some (.oberlandesgericht 1) ∧
      gemeinsamesHoeheres (bh 1 3 1) (bh 2 4 2) = some .obersterGerichtshof ∧
      gemeinsamesHoeheres (bh 1 3 1) (hg 3 1) = some (.oberlandesgericht 1) ∧
      gemeinsamesHoeheres (hg 3 1) (hg 4 2) = some .obersterGerichtshof ∧
      gemeinsamesHoeheres (lg 5 1) (lg 6 2) = some .obersterGerichtshof := by decide

/-- Ohne beiderseitige Rechtskraft gibt es keinen Streit; einer bejaht, einer verneint ist keiner. -/
theorem jn47_streit_braucht_rechtskraft :
    streitLage ⟨.verneint, true⟩ ⟨.verneint, true⟩ .ja = .negativ ∧ streitLage ⟨.bejaht, true⟩ ⟨.bejaht, true⟩ .nein = .positiv ∧
      streitLage ⟨.verneint, true⟩ ⟨.verneint, false⟩ .ja = .keiner ∧ streitLage ⟨.bejaht, true⟩ ⟨.verneint, true⟩ .ja = .keiner ∧
      streitLage ⟨.nochNichtEntschieden, true⟩ ⟨.nochNichtEntschieden, true⟩ .ja = .keiner := by decide

/-- Beim verneinenden Streit muss ein weiteres zuständiges Gericht ausgeschlossen sein (RS0046374); beim bejahenden nicht. Gegen die
    Entscheidung gibt es kein Rechtsmittel (Abs 3). -/
theorem jn47_weiteres_gericht :
    streitLage ⟨.verneint, true⟩ ⟨.verneint, true⟩ .nein = .keiner ∧ streitLage ⟨.verneint, true⟩ ⟨.verneint, true⟩ .offen = .offen ∧
      streitLage ⟨.bejaht, true⟩ ⟨.bejaht, true⟩ .offen = .positiv ∧ rechtsmittelGegenStreitentscheidung = false := by decide

/-- Gegen den bindenden ersten Beschluss wird nicht entschieden; Zwischenverfügungen nur vor der Entscheidung. -/
theorem jn47_bindung_und_zwischenzeit :
    bindungDesErsten .ja true = .nein ∧ bindungDesErsten .nein true = .ja ∧ bindungDesErsten .offen true = .offen ∧
      bindungDesErsten .ja false = .ja ∧ zwischenverfuegungZulaessig false true = true ∧
      zwischenverfuegungZulaessig true true = false ∧ zwischenverfuegungZulaessig false false = false := by decide

/-- Jeder der drei Anlässe genügt; ohne Anlass entscheidet niemand. -/
theorem jn47_anlass :
    anlassZurEntscheidung true false false = true ∧ anlassZurEntscheidung false true false = true ∧
      anlassZurEntscheidung false false true = true ∧ anlassZurEntscheidung false false false = false := by decide

end AustrianLawLean.JN.Zustaendigkeitsstreit
