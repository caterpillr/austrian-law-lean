import AustrianLawLean.UbG.Voraussetzungen

/-!
# Aufhebung der Unterbringung durch den Abteilungsleiter (§ 32 UbG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Unterbringungsgesetz (UbG, Gesetzesnummer 10002936): § 32 (`NOR40245868`). Der Paragraph lautet auch in der Fassung vom
1. Jänner 2030 gleich (`--datum 2030-01-01`); eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 32 Abs 1 UbG:** „Der behandelnde Arzt hat das weitere Vorliegen der Unterbringungsvoraussetzungen in der Krankengeschichte zumindest wöchentlich, sollte aber die Unterbringung bereits über sechs
  Monate andauern, zumindest monatlich zu dokumentieren.“
* **§ 32 Abs 2 UbG:** „Unbeschadet der Fälle, in denen das Gericht die Unterbringung des Patienten für nicht oder für nicht mehr zulässig erklärt, hat der Abteilungsleiter die Unterbringung jederzeit
  aufzuheben, wenn deren Voraussetzungen nicht mehr vorliegen.“
* **§ 32 Abs 3 UbG:** „Der Abteilungsleiter hat die Unterbringung außerdem aufzuheben, wenn 1. ein ohne Verlangen untergebrachter Patient der Abteilung eigenmächtig ferngeblieben ist und seit Bekanntwerden
  dieses Umstandes 24 Stunden vergangen sind, 2. ein Patient länger als 24 Stunden außerhalb der psychiatrischen Abteilung behandelt wurde, oder 3. in den Fällen der Z 1 und 2 zwar noch nicht 24 Stunden
  vergangen sind, eine rechtzeitige Rückführung bis zur gerichtlichen Entscheidung nach den §§ 20 oder 26 Abs. 1 aber nicht möglich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UbG §3" --gericht Justiz --text` (die ersten zehn Rechtssätze) und `"UbG §30"` (4 Treffer); zu § 32 selbst wurde nicht gesondert abgefragt, Rechtssätze zu den 24 Stunden wurden nicht gefunden.

## Befunde

* **Die Grenze von 24 Stunden bei der Behandlung außerhalb ist im Wortlaut eine Lücke (`grenze_24_stunden_behandlung`):** Bei einem Patienten, der außerhalb der Abteilung behandelt wird, verlangt Z 2 „länger als 24 Stunden“ und Z 3 „noch nicht
  24 Stunden“. Genau 24 Stunden (der Augenblick, in dem die 24 Stunden ablaufen) fallen nach dem Wortlaut in keine der beiden Ziffern. Bei einem eigenmächtig ferngebliebenen Patienten ist es anders: Z 1 verlangt, dass „24 Stunden vergangen sind“, dort greift die Aufhebungspflicht schon bei
  genau 24 Stunden (`fernbleiben_24_stunden`). Das Modell folgt dem Wortlaut; ob die Lücke gewollt ist, ist offen. Sie ist ein Augenblick, praktisch ohne Gewicht (schon eine Minute später gilt „länger als 24 Stunden“), und im Modell nur wegen der Rechnung in ganzen Stunden ein eigener Wert: Die Pflicht ist deshalb in der Zahl der Stunden nicht monoton (`behandlung_nicht_monoton`): Sie besteht bei 23 Stunden ohne rechtzeitige
  Rückführung, entfällt bei genau 24 und besteht wieder ab 25.
* **Fernbleiben gilt nur ohne Verlangen (`fernbleiben_nur_ohne_verlangen`):** Z 1 nennt ausdrücklich „ein ohne Verlangen untergebrachter Patient“; ein auf Verlangen Untergebrachter, der fernbleibt, löst Abs 3 Z 1 nicht aus (die Unterbringung auf Verlangen endet mit dem Widerruf, siehe `UbG.Voraussetzungen`).
* **Wegfall der Voraussetzungen hebt jederzeit auf (`wegfall_hebt_auf`):** Liegen die Voraussetzungen des § 3 nicht mehr vor, hat der Abteilungsleiter die Unterbringung aufzuheben, ohne eine gerichtliche Entscheidung abzuwarten (Abs 2).

**Annahmen und Lesarten:** `stunden` ist die Zeit seit Bekanntwerden des Fernbleibens beziehungsweise seit Beginn der Behandlung außerhalb, in ganzen Stunden gezählt: 24 heißt genau 24 Stunden (Zwischenwerte hat das Modell nicht: alles über 24 Stunden zählt wie 25, alles unter 24 Stunden wie 23). „Über sechs Monate andauern“ heißt: Die Unterbringung dauert länger als sechs Monate ab Beginn (derselbe Tag sechs Monate später als Ende der Sechs-Monats-Zeit,
Klemmregel nach § 125 Abs 2 ZPO analog, Lesart). Die Dokumentationsfrist „wöchentlich“ ist sieben Tage nach der letzten Dokumentation, „monatlich“ ein Monat danach, ohne Verschiebung (eine Dokumentationspflicht, keine Frist für ein Vorbringen). Für die „rechtzeitige Rückführung bis zur gerichtlichen
Entscheidung“ ist ein Parameter nötig (Wertung).

## Nicht modelliert

* Die Abwägung der Dauer und Intensität (§ 32a UbG), die Entlassungsgespräche, der Behandlungsplan und die Verständigung nach der Aufhebung (§ 32b UbG), das Verfahren bei Aufhebung durch das Gericht (§§ 20, 26, 29), die Folge der Aufhebung für einen Patienten, der nach § 37a UbG außerhalb der Abteilung behandelt wird (`UbG.GefahrImVerzug.ausserhalbBehandlung`)
  (Fortbestand der Unterbringung „nach Maßgabe des § 32 Abs. 3 Z 2 und 3“).
* Wer der behandelnde Arzt oder der Abteilungsleiter ist (§ 2 Abs 3 UbG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 32 UbG (Aufhebung bei Wegfall, Fernbleiben, 24 Stunden) | `wegfall_hebt_auf`, `fernbleiben_24_stunden`, `grenze_24_stunden_behandlung`, `behandlung_nicht_monoton`, `fernbleiben_nur_ohne_verlangen`, `laenger_als_24_stunden_hebt_auf`

namespace AustrianLawLean.UbG.Entlassung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.UbG.Voraussetzungen (Sachverhalt pruefe Aufnahmeart)

/-! ## Dokumentation (§ 32 Abs 1) -/

/-- § 32 Abs 1: Die Unterbringung dauert „über sechs Monate“, wenn der heutige Tag nach dem Ende der Sechs-Monats-Zeit liegt, die am Tag `beginn` begann. -/
def ueberSechsMonate (beginn : Datum) (heute : Nat) : Bool :=
  decide ((Datum.plusMonate beginn 6).toTag < heute)

/-- § 32 Abs 1 UbG: Spätestens an diesem Tag ist das weitere Vorliegen der Unterbringungsvoraussetzungen in der Krankengeschichte wieder zu dokumentieren: wöchentlich (sieben Tage nach der letzten
    Dokumentation), bei einer Unterbringung über sechs Monate monatlich (ein Monat nach der letzten Dokumentation, mit Klemmung am Monatsende). -/
def naechsteDokumentation (beginn : Datum) (letzte : Datum) (heute : Nat) : Nat :=
  if ueberSechsMonate beginn heute = true then (Datum.plusMonate letzte 1).toTag else letzte.toTag + 7

/-! ## Aufhebung (§ 32 Abs 2 und 3) -/

/-- Ob die Pflicht zur Aufhebung nach § 32 Abs 2 oder 3 besteht. -/
inductive Aufhebung where
  /-- Der Abteilungsleiter hat die Unterbringung aufzuheben. -/
  | mussAufheben
  /-- Nach der geprüften Bestimmung besteht keine Pflicht zur Aufhebung (das heißt nicht, dass die Unterbringung rechtmäßig ist: Das prüft das Gericht und der Abteilungsleiter laufend). -/
  | keinePflicht
  deriving DecidableEq, Repr

/-- § 32 Abs 2 UbG: Die Aufhebung jederzeit, wenn die Voraussetzungen der Unterbringung (§ 3) nicht mehr vorliegen. -/
def aufhebungNachAbs2 (s : Sachverhalt) : Aufhebung :=
  if pruefe s = .erfuellt then .keinePflicht else .mussAufheben

/-- § 32 Abs 2: Wegfall der Voraussetzungen führt zur Pflicht, die Unterbringung aufzuheben (ausgewiesen: entfaltet `aufhebungNachAbs2`). -/
theorem wegfall_hebt_auf (s : Sachverhalt) (h : pruefe s ≠ .erfuellt) : aufhebungNachAbs2 s = .mussAufheben := by
  simp [aufhebungNachAbs2, h]

/-- Ob ein Patient eigenmächtig der Abteilung ferngeblieben ist oder außerhalb der psychiatrischen Abteilung behandelt wurde. -/
inductive Abwesenheit where
  /-- Eigenmächtiges Fernbleiben (§ 32 Abs 3 Z 1). -/
  | eigenmaechtigFerngeblieben
  /-- Behandlung außerhalb der psychiatrischen Abteilung (§ 32 Abs 3 Z 2). -/
  | ausserhalbBehandelt
  deriving DecidableEq, Repr

/-- § 32 Abs 3 UbG: Aufhebungspflicht bei Abwesenheit. `stunden` sind die Stunden seit Bekanntwerden des Fernbleibens beziehungsweise der Behandlung außerhalb;
    rueckfuehrungRechtzeitigMoeglich heißt, dass die Person bis zur gerichtlichen Entscheidung nach § 20 oder § 26 Abs 1 rechtzeitig zurückgeführt werden kann. Z 1: nur bei Unterbringung ohne Verlangen, 24 Stunden vergangen (ab 24). Z 2: länger als 24 Stunden (ab 25).
    Z 3: in den Fällen der Z 1 und 2 noch nicht 24 Stunden vergangen (unter 24) und die Rückführung ist nicht rechtzeitig möglich. -/
def aufhebungNachAbs3 (art : Aufnahmeart) (a : Abwesenheit) (stunden : Nat) (rueckfuehrungRechtzeitigMoeglich : Bool) : Aufhebung :=
  if (a = .eigenmaechtigFerngeblieben ∧ art = .ohneVerlangen ∧ 24 ≤ stunden) ∨ (a = .ausserhalbBehandelt ∧ 24 < stunden) then .mussAufheben
  else if ((a = .eigenmaechtigFerngeblieben ∧ art = .ohneVerlangen) ∨ a = .ausserhalbBehandelt) ∧ stunden < 24 ∧ rueckfuehrungRechtzeitigMoeglich = false then .mussAufheben
  else .keinePflicht

/-- § 32 Abs 3 Z 1: Bei Fernbleiben und genau 24 Stunden seit Bekanntwerden besteht die Aufhebungspflicht (ohne Verlangen untergebracht). -/
theorem fernbleiben_24_stunden (r : Bool) :
    aufhebungNachAbs3 .ohneVerlangen .eigenmaechtigFerngeblieben 24 r = .mussAufheben := by
  simp [aufhebungNachAbs3]

/-- § 32 Abs 3 Z 2 und 3: Bei einer Behandlung außerhalb besteht bei genau 24 Stunden keine Aufhebungspflicht, gleichgültig ob die Rückführung rechtzeitig möglich ist: „länger als 24 Stunden“ (Z 2) greift noch nicht, „noch nicht 24 Stunden“
    (Z 3) greift nicht mehr. Das ist eine Lücke im Wortlaut. -/
theorem grenze_24_stunden_behandlung (art : Aufnahmeart) (r : Bool) :
    aufhebungNachAbs3 art .ausserhalbBehandelt 24 r = .keinePflicht := by
  simp [aufhebungNachAbs3]

/-- Die Pflicht ist bei der Behandlung außerhalb in der Stundenzahl nicht monoton: Sie besteht bei 23 Stunden ohne rechtzeitige Rückführung, entfällt bei 24 und besteht bei 25 wieder. -/
theorem behandlung_nicht_monoton (art : Aufnahmeart) :
    aufhebungNachAbs3 art .ausserhalbBehandelt 23 false = .mussAufheben ∧
    aufhebungNachAbs3 art .ausserhalbBehandelt 24 false = .keinePflicht ∧
    aufhebungNachAbs3 art .ausserhalbBehandelt 25 false = .mussAufheben := by
  simp [aufhebungNachAbs3]

/-- § 32 Abs 3 Z 1 gilt nur für einen ohne Verlangen Untergebrachten: Bleibt ein auf Verlangen Untergebrachter fern, besteht nach Abs 3 keine Aufhebungspflicht, wie viele Stunden auch vergangen sind (ausgewiesen: entfaltet `aufhebungNachAbs3`). -/
theorem fernbleiben_nur_ohne_verlangen (stunden : Nat) (r : Bool) :
    aufhebungNachAbs3 .aufVerlangen .eigenmaechtigFerngeblieben stunden r = .keinePflicht := by
  simp [aufhebungNachAbs3]

/-- Wer länger als 24 Stunden außerhalb der Abteilung behandelt wurde, bei dem besteht die Aufhebungspflicht in jeder Art der Unterbringung (ausgewiesen: entfaltet `aufhebungNachAbs3`). -/
theorem laenger_als_24_stunden_hebt_auf (art : Aufnahmeart) (stunden : Nat) (h : 24 < stunden) (r : Bool) :
    aufhebungNachAbs3 art .ausserhalbBehandelt stunden r = .mussAufheben := by
  simp [aufhebungNachAbs3, h]

/-! ## Beispiele (jeder Ausgang) -/

/-- Beide Ausgänge nach Abs 2. -/
theorem abs2_beispiele :
    aufhebungNachAbs2 ⟨true, true, false⟩ = .keinePflicht ∧ aufhebungNachAbs2 ⟨true, true, true⟩ = .mussAufheben := by
  decide

/-- Beide Ausgänge nach Abs 3 (Z 1, Z 3, keine Pflicht). -/
theorem abs3_beispiele :
    aufhebungNachAbs3 .ohneVerlangen .eigenmaechtigFerngeblieben 30 true = .mussAufheben ∧
    aufhebungNachAbs3 .ohneVerlangen .eigenmaechtigFerngeblieben 10 false = .mussAufheben ∧
    aufhebungNachAbs3 .ohneVerlangen .eigenmaechtigFerngeblieben 10 true = .keinePflicht := by
  decide

/-- Unterbringung seit Montag 11. Jänner 2027: Die Sechs-Monats-Zeit endet am 11. Juli 2027 (Sonntag). Am 11. Juli ist die Unterbringung noch nicht „über sechs Monate“, am 12. Juli ja. Letzte Dokumentation am 20. Juni 2027: Die nächste ist spätestens am 27. Juni
    (wöchentlich); bei einer Unterbringung über sechs Monate (am 12. Juli) mit letzter Dokumentation am 12. Juli: am 12. August 2027. -/
theorem dokumentation_beispiele :
    ueberSechsMonate ⟨2027, 1, 11⟩ (tagNr 2027 7 11) = false ∧
    ueberSechsMonate ⟨2027, 1, 11⟩ (tagNr 2027 7 12) = true ∧
    naechsteDokumentation ⟨2027, 1, 11⟩ ⟨2027, 6, 20⟩ (tagNr 2027 6 20) = tagNr 2027 6 27 ∧
    naechsteDokumentation ⟨2027, 1, 11⟩ ⟨2027, 7, 12⟩ (tagNr 2027 7 12) = tagNr 2027 8 12 := by
  decide

end AustrianLawLean.UbG.Entlassung
