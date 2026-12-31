/-!
# Gemeindebedienstetengesetz 1971 (Burgenland): Einmalzahlung Februar 2014 (§ 45)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `10000095` (Landesrecht Burgenland). § 45 (`LBG40016130`, in Kraft 1. Jänner 2014 nach § 47 Abs 5). Die Einmalzahlung
war im Februar 2014 fällig und gilt nach dem IV. Teil auch für die Freistädte Eisenstadt und Rust. Die Vorschrift ist ohne Wirkung für Zahlungen, die heute noch zu leisten wären; sie ist hier gerechnet, damit
der Anspruch 2014 nachvollziehbar bleibt.

## Geltungsbeginn

Das Modell kennt nur die Zahlung im Februar 2014; ein Datum ist keine Eingabe. Die Ansprüche hängen an den Stichtagen 1. Dezember 2013
und 1. Februar 2014, die als Eingaben (Wahrheitswerte) übergeben werden.

## Lesarten

* **Aliquotierung (Abs 2):** „entsprechend dem Beschäftigungsausmaß“ rechnet das Modell mit ganzen Prozentpunkten. 250 Euro sind 25.000
  Cent; bei ganzen Prozent gibt es keinen Rundungsrest. Ein Ausmaß mit Nachkommastellen (etwa 62,5 Prozent) lässt sich nicht eingeben.
* **Beschäftigungsverbot (Abs 2 Satz 2):** Ist die Bedienstete am 1. Februar 2014 nach dem MVKG nicht beschäftigt, ist das Ausmaß vor dem
  Verbot anzusetzen. Das Modell nimmt den Prozentsatz als Eingabe und prüft die Ausnahme nicht.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Vertragsbedienstete brauchen einen zusätzlichen Punkt** (`bgld_vertrag_sondervertrag`): Ein Sondervertrag, der die Einmalzahlung schon
  regelt, schließt den Anspruch aus (Abs 1 Z 2 lit c).

## Nicht modelliert

* § 45 Abs 3: Kranken- oder Wochengeld gilt als Monatsentgelt; die Frage, ob die Bedienstete am 1. Februar 2014 Anspruch auf Entgelt hatte,
  ist als Eingabe `entgelt` vorausgesetzt.
* § 45 Abs 4: Die Einmalzahlung ist kein Bestandteil des Gehalts; eine Rechenregel gibt es daraus nicht.
-/
-- Modultabelle: § 45 GBedG Bgld (Einmalzahlung Februar 2014) | `bgld_beamter_beispiel`, `bgld_vertrag_sondervertrag`

namespace AustrianLawLean.BgldGBedG.Einmalzahlung

/-- Einmalzahlung im Februar 2014 in Cent, aliquot nach dem Beschäftigungsausmaß in ganzen Prozent (§ 45 Abs 1 und 2). 250 Euro sind
25.000 Cent; `none`, wenn das Ausmaß über 100 Prozent liegt.
@key 10000095/p45@LBG40016130/abs2
@nicht-modelliert 10000095/p45@LBG40016130/abs3: Kranken- oder Wochengeld gilt als Monatsentgelt; als Eingabe vorausgesetzt.
@nicht-modelliert 10000095/p45@LBG40016130/abs4: Die Zahlung ist kein Bestandteil des Gehalts; keine Rechenregel. -/
def betragCent (beschaeftigungsProzent : Nat) : Option Nat :=
  if beschaeftigungsProzent ≤ 100 then some (250 * beschaeftigungsProzent) else none

/-- Anspruch einer Beamtin oder eines Beamten des Dienststandes (§ 45 Abs 1 Z 1): Gehalt am 1. Februar 2014 und Dienststand am 1. Dezember 2013.
@key 10000095/p45@LBG40016130/abs1 -/
def anspruchBeamter (dienststandDez2013 gehaltFeb2014 : Bool) : Bool :=
  dienststandDez2013 && gehaltFeb2014

/-- Anspruch einer Vertragsbedienstete oder eines Vertragsbediensteten (§ 45 Abs 1 Z 2): Monatsentgelt am 1. Februar 2014, Dienststand am
1. Dezember 2013 und kein Sondervertrag, der die Zahlung schon regelt.
@key 10000095/p45@LBG40016130/abs1 -/
def anspruchVertrag (dienststandDez2013 entgeltFeb2014 sondervertrag : Bool) : Bool :=
  dienststandDez2013 && entgeltFeb2014 && !sondervertrag

/-- Beispiel: Beamtin mit 50 Prozent Beschäftigung erhält 125 Euro (12.500 Cent), wenn die Voraussetzungen erfüllt sind.
@key 10000095/p45@LBG40016130/abs2 -/
theorem bgld_beamter_beispiel :
    anspruchBeamter true true = true ∧ betragCent 50 = some 12500 := by
  decide

/-- Ein Sondervertrag schließt den Anspruch der Vertragsbediensteten aus, auch wenn alle anderen Voraussetzungen erfüllt sind.
@key 10000095/p45@LBG40016130/abs1 -/
theorem bgld_vertrag_sondervertrag :
    anspruchVertrag true true true = false ∧ anspruchVertrag true true false = true := by
  decide

end AustrianLawLean.BgldGBedG.Einmalzahlung
