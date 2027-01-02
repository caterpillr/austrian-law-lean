import AustrianLawLean.VBG.Einstufung

/-!
# GehG 1956 §§ 12b, 12h, 12i: Ergänzungszulagen und Betrauung

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 12b (`NOR40137655`), § 12h (`NOR40133998`), § 12i (`NOR40206469`).

Zitate:
* **§ 12b GehG** (`p12b/abs1`): „Ist nach einer Überstellung das jeweilige Gehalt in der neuen Verwendungsgruppe niedriger als das Gehalt, das dem Beamten jeweils in seiner bisherigen Verwendungsgruppe zukommen würde, so gebührt dem Beamten eine ruhegenußfähige Ergänzungszulage auf dieses Gehalt.“
* **§ 12b GehG** (`p12b/abs4`): „Ist jedoch in der neuen Verwendungsgruppe die Summe aus Gehalt und ruhegenußfähigen Zulagen unter Einschluß der Ergänzungszulage nach Abs. 3 und der im Abs. 3 Z 1 bis 4 genannten Zulagen höher als der sich aus den Abs. 1 und 2 ergebende Vergleichsbezug unter Einschluß allfälliger im Abs. 3 Z 1 bis 4 genannten Zulagen, so vermindert sich die Ergänzungszulage um den Differenzbetrag zwischen diesen beiden Vergleichsbezügen.“
* **§ 12b GehG** (`p12b/abs5`): „Nach einer Überstellung von Amts wegen ist die Beamtin oder der Beamte zumindest so zu stellen, als wäre eine von ihr oder ihm nicht selbst zu vertretende Verwendungsänderung innerhalb ihrer oder seiner Verwendungsgruppe erfolgt.“
* **§ 12h GehG** (`p12h/t1/satz1`): „Wird der Beamtin oder dem Beamten gemäß § 14 Abs. 5 BDG 1979 dauernd ein neuer Arbeitsplatz zugewiesen, so gebührt ihr oder ihm, wenn der Monatsbezug in der bisherigen Verwendung höher ist als in der neuen Verwendung, eine ruhegenussfähige Ergänzungszulage.“
* **§ 12i GehG** (`p12i/abs1`): „Der Beamtin oder dem Beamten gebührt für die Dauer einer Betrauung gemäß § 141 Abs. 2 Z 1 bis Z 1b oder gemäß § 141a Abs. 9 BDG 1979 an Stelle des für ihre oder seine Besoldungs- und Verwendungsgruppe vorgesehenen Monatsbezugs jener Monatsbezug, der ihr oder ihm bei Ernennung und dauernder Betrauung mit einem entsprechenden Arbeitsplatz des Allgemeinen Verwaltungsdienstes gebührt hätte.“
* **§ 12i GehG** (`p12i/abs2/satz1`): „Wenn die Beamtin oder der Beamte die für die Verwendungsgruppe des entsprechenden Arbeitsplatzes des Allgemeinen Verwaltungsdienstes vorgeschriebenen Ernennungserfordernisse nicht nachweist, gebühren ihr oder ihm an Stelle des Gehalts nach Abs. 1 das Gehalt der höchsten Verwendungsgruppe des Allgemeinen Verwaltungsdienstes, deren Ernennungserfordernisse sie oder er erfüllt, und eine Verwendungszulage.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §12b" --gericht Vwgh` (2 Treffer, nur Kopfdaten, beide zu früheren Fassungen; nicht angewandt). §§ 12h, 12i: nicht abgefragt.

## Spannungen

**Wortlaut:** § 12b Abs 5 nennt eine Mindeststellung, ohne sie zu beziffern; das Modell führt sie als Eingabe und antwortet ohne sie nicht.

## Befunde

* Höhere Funktions- oder Dienstzulagen in der neuen Gruppe vermindern die Ergänzungszulage (`gehg_ergaenzungszulage_ueberstellung`).

## Annahmen

Beträge in ganzen Cent; welche Zulagen ruhegenussfähig sind, steckt in den Eingaben. Personenkreis: Beamtinnen und Beamte des Bundes (Dienststand).

## Nicht modelliert

* Die Höhe der Verwendungszulage bei § 12i Abs 2 (§ 34).
@nicht-modelliert p12i/abs3: die Stellung nach Ende der Betrauung bleibt unberührt, ohne eigene Rechnung
* Die Einziehung der Höhe nach rechnet `VBG.Einstufung.eingezogeneZulage`.

Mutation: 17 von 18 gültigen Mutanten getötet. Der Überlebende vertauscht die Argumente eines `||` und ist gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12b, 12h, 12i GehG 1956 | `gehg_ergaenzungszulage_ueberstellung`

namespace AustrianLawLean.GehG.Ueberstellung

open AustrianLawLean.Grundlagen

/-! ## Ergänzungszulage aus Anlass einer Überstellung (§ 12b) -/

/-- Angaben nach einer Überstellung, Beträge in Cent. -/
structure Ueberstellungsfall where
  /-- Bundesbeamtin oder Bundesbeamter des Dienststandes. -/
  beamter : Bool
  /-- Gehalt in der bisherigen Verwendungsgruppe, wie es jeweils gebühren würde, samt ruhegenussfähigen Zulagen ohne die Zulagen des Abs 3 Z 1 bis 4. -/
  vergleich : Nat
  /-- Gehalt in der neuen Verwendungsgruppe samt ruhegenussfähigen Zulagen, ebenso ohne die des Abs 3 Z 1 bis 4. -/
  neu : Nat
  /-- Verwendungs-, Funktions- und Dienstzulagen des Abs 3 Z 1 bis 4 beim Vergleichsbezug. -/
  vergleichZulagen : Nat
  /-- Dieselben Zulagen in der neuen Verwendungsgruppe. -/
  neuZulagen : Nat
  /-- Überstellung von Amts wegen. -/
  vonAmtsWegen : Bool
  /-- Abs 5: Bezug in Cent, der bei einer nicht selbst zu vertretenden Verwendungsänderung innerhalb der Verwendungsgruppe gebührte; `none`: nicht bekannt. -/
  mindestStellung : Option Nat

/-- § 12b Abs 1, 3, 4 und 5 GehG: Die Ergänzungszulage zum neuen Gehalt in Cent: Unterschied zum Vergleichsbezug, wenn das neue Gehalt niedriger ist;
    Zulagen der Z 1 bis 4 nicht zugerechnet, aber nach Abs 4 von der Zulage abgezogen, soweit sie den Vergleich übersteigen
    (`VBG.Einstufung.ergaenzungszulage`, gleiche Rechnung wie bei § 15a VBG). Bei Überstellung von Amts wegen ist die Beamtin oder der Beamte nach Abs 5
    mindestens so zu stellen wie bei einer Verwendungsänderung: ohne diesen Wert keine Antwort.
    @key p12b/abs1 @key p12b/abs3/satz1 @key p12b/abs3/satz2 @key p12b/abs3/z1 @key p12b/abs3/z2 @key p12b/abs3/z3 @key p12b/abs3/z4
    @key p12b/abs4 @key p12b/abs5 -/
def ergaenzungszulage (f : Ueberstellungsfall) : Option Nat :=
  if !f.beamter then none
  else
    let z := VBG.Einstufung.ergaenzungszulage f.vergleich f.neu f.vergleichZulagen f.neuZulagen
    if f.vonAmtsWegen then
      match f.mindestStellung with
      | none => none
      | some m => some (max z (m - (f.neu + f.neuZulagen)))
    else some z

/-- Muster: 3 000 Euro bisher, 2 800 Euro neu, keine Zulagen, auf eigenen Antrag. -/
def musterUeberstellung : Ueberstellungsfall :=
  { beamter := true, vergleich := 300000, neu := 280000, vergleichZulagen := 0, neuZulagen := 0, vonAmtsWegen := false, mindestStellung := none }

/-- Befund: Ohne Zulagen gebührt die Differenz; eine höhere Funktionszulage in der neuen Gruppe zehrt sie auf; von Amts wegen hebt die Mindeststellung sie
    an, und ohne diese Angabe bleibt die Antwort offen. -/
theorem gehg_ergaenzungszulage_ueberstellung :
    ergaenzungszulage musterUeberstellung = some 20000 ∧ ergaenzungszulage { musterUeberstellung with neuZulagen := 5000 } = some 15000 ∧
    ergaenzungszulage { musterUeberstellung with neuZulagen := 30000 } = some 0 ∧
    ergaenzungszulage { musterUeberstellung with neu := 310000 } = some 0 ∧
    ergaenzungszulage { musterUeberstellung with vonAmtsWegen := true } = none ∧
    ergaenzungszulage { musterUeberstellung with vonAmtsWegen := true, mindestStellung := some 306000 } = some 26000 ∧
    ergaenzungszulage { musterUeberstellung with vonAmtsWegen := true, mindestStellung := some 290000 } = some 20000 ∧
    ergaenzungszulage { musterUeberstellung with beamter := false } = none ∧
    ergaenzungszulage { musterUeberstellung with neuZulagen := 5000, vonAmtsWegen := true, mindestStellung := some 306000 } = some 21000 := by decide

/-- § 12b Abs 2 GehG: Nach Maßgabe späterer Erhöhungen einzuziehen, wenn in eine andere Besoldungsgruppe oder in eine niedrigere Verwendungsgruppe überstellt
    wird. Die eingezogene Höhe rechnet `VBG.Einstufung.eingezogeneZulage`.
    @key p12b/abs2/satz1 @key p12b/abs2/z1 @key p12b/abs2/z2 -/
def einzuziehen (andereBesoldungsgruppe niedrigereVerwendungsgruppe : Bool) : Bool :=
  VBG.Einstufung.einzuziehen andereBesoldungsgruppe niedrigereVerwendungsgruppe

example : einzuziehen false false = false ∧ einzuziehen true false = true ∧ einzuziehen false true = true := by decide

/-! ## Ergänzungszulage bei neuem Arbeitsplatz nach § 14 Abs 5 BDG (§ 12h) -/

/-- § 12h Abs 1 und 2 GehG: Wird dauernd ein neuer Arbeitsplatz nach § 14 Abs 5 BDG zugewiesen und ist der bisherige Monatsbezug höher, gebührt eine
    ruhegenussfähige Ergänzungszulage in Höhe des Unterschieds. Beide Bezüge enthalten spätere Vorrückungen (Schlussteil). Ohne diese Zuweisung sagt § 12h
    nichts (`none`).
    @key p12h/t1/satz1 @key p12h/abs2/satz1 @key p12h/abs2/z1 @key p12h/abs2/z2 @key p12h/abs2/s1 -/
def ergaenzungszulageArbeitsplatz (zuweisungNach14Abs5 : Bool) (bisherigerMonatsbezug neuerMonatsbezug : Nat) : Option Nat :=
  if !zuweisungNach14Abs5 then none else some (bisherigerMonatsbezug - neuerMonatsbezug)

/-- Beispiele: 420 000 Cent bisher, 390 000 neu: 30 000 Cent; ist der neue Bezug höher, 0. -/
example : ergaenzungszulageArbeitsplatz true 420000 390000 = some 30000 ∧ ergaenzungszulageArbeitsplatz true 390000 420000 = some 0 ∧
    ergaenzungszulageArbeitsplatz false 420000 390000 = none := by decide

/-! ## Betrauung nach § 141 oder § 141a BDG (§ 12i) -/

/-- Der Monatsbezug während einer Betrauung. -/
inductive Betrauungsbezug where
  /-- Abs 1: der Monatsbezug des entsprechenden Arbeitsplatzes des Allgemeinen Verwaltungsdienstes. -/
  | arbeitsplatzAllgVerwaltung (cent : Nat)
  /-- Abs 2: Gehalt der höchsten Verwendungsgruppe, deren Erfordernisse erfüllt sind, und eine Verwendungszulage (deren Höhe § 34 regelt). -/
  | gehaltHoechsteErfuellteGruppe (gehaltCent : Nat) (verwendungszulage : Bool)
  deriving DecidableEq, Repr

/-- § 12i Abs 1 und 2 GehG: Während einer Betrauung nach § 141 Abs 2 Z 1 bis 1b oder § 141a Abs 9 BDG. `erfordernisse`: Die Ernennungserfordernisse der
    Gruppe des Arbeitsplatzes sind erfüllt; die Grundausbildung für A 3 bleibt außer Betracht (Abs 2 Satz 2).
    @key p12i/abs1 @key p12i/abs2/satz1 @key p12i/abs2/satz2 -/
def bezugBeiBetrauung (betraut erfordernisse : Bool) (bezugArbeitsplatz gehaltErfuellteGruppe : Nat) : Option Betrauungsbezug :=
  if !betraut then none
  else if erfordernisse then some (.arbeitsplatzAllgVerwaltung bezugArbeitsplatz)
  else some (.gehaltHoechsteErfuellteGruppe gehaltErfuellteGruppe true)

example : bezugBeiBetrauung true true 500000 430000 = some (.arbeitsplatzAllgVerwaltung 500000) ∧
    bezugBeiBetrauung true false 500000 430000 = some (.gehaltHoechsteErfuellteGruppe 430000 true) ∧ bezugBeiBetrauung false true 1 2 = none := by decide

end AustrianLawLean.GehG.Ueberstellung
