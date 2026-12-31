import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: Strafbestimmungen (§ 56)

Fassung: RIS, Landesrecht Steiermark, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068. Geltendes Dokument: § 56 `LST40000960`
(gültig ab 5. 7. 2008, LGBl. Nr. 60/2008).
Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 56 Abs 1:** „Die Übertretungen der §§ 5, 24 bis 26, 52, 54 und 55 sind als Verwaltungsübertretungen von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu EUR 2.180,–, im Falle der Uneinbringlichkeit mit Arrest bis zu 6 Wochen, zu bestrafen.“
* **§ 56 Abs 2:** „Die Strafbarkeit nach § 55 ist jedoch nur dann gegeben, wenn der Schaden vorsätzlich oder in einem erheblichen Ausmaß verursacht wurde.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStVwG Stmk 1964 §56`): 6 Treffer, alle gesehen. OGH, VfGH und Entscheidungstexte nicht abgefragt.
* VwGH 1376/77, ECLI:AT:VWGH:1978:1977001376.X02: »Fehlt zu einem Straftatbestand ein erforderliches Merkmal (hier: Öffentlichkeit der Straße nach Stmk LStVG)«, so ist das Strafverfahren einzustellen. Zum Begriff der Öffentlichkeit nach § 2 siehe VwGH Ra 2014/06/0010. Das Modell setzt die öffentliche Straße voraus und prüft sie nicht.
* Die übrigen Treffer (VwGH Ra 2023/06/0168, Ra 2025/06/0084) betreffen die Bestrafung nach § 54 Abs 1 mit § 56 Abs 1 und ändern den Strafrahmen nicht.

## Geltungsbeginn

`strafbarkeit` sagt `none` für eine Tat vor dem 5. 7. 2008. Frühere Fassungen: ab 16. 7. 1964, 27. 11. 1969 (Höchststrafe 30 000 S, Arrest bis
6 Wochen) und 1. 1. 2002 (EUR 2 180). Die Fassungen 1969 und 2002 nennen ‚§§ 5, 24, 25, 26, 52, 54 und 55‘ (§ 25a gilt erst ab
20. 8. 2002 und steht dort nicht ausdrücklich) und haben nur den Abs 1; nicht modelliert.

## Befunde

* **Eine leichte fahrlässige Beschädigung ist nicht strafbar (`fahrlaessig_unerheblich_straflos`):** § 55 verbietet sie, § 56 Abs 2 bestraft sie aber nur bei Vorsatz oder erheblichem Ausmaß.

## Nicht modelliert

* Der Vorrang der Gerichte (§ 22 Abs 1 VStG): Vorausgesetzt ist, dass die Tat keine gerichtlich strafbare Handlung bildet; eine
  vorsätzliche Sachbeschädigung kann nach dem StGB strafbar sein, was die Funktionen nicht prüfen.
* Die Öffentlichkeit der Straße als Voraussetzung jeder Übertretung (siehe Rechtsprechung).
* § 25a liegt im Bereich „24 bis 26“ der geltenden Fassung, hat aber keine eigene Nummer in `erfassterParagraph`: Für eine Übertretung
  des § 25a ist 25 einzugeben.
* Der Strafrahmen „Arrest bis zu 6 Wochen“ ist wie er im Text steht; sein Verhältnis zu §§ 11, 16 VStG ist nicht geprüft. Verschulden, Verjährung und die Verwendung der Strafgelder.
-/

-- Modultabelle: § 56 Stmk. Landes-Straßenverwaltungsgesetz 1964 (Geldstrafe bis 2 180 Euro, Arrest bis 6 Wochen, Beschädigung nur vorsätzlich oder erheblich) | `fahrlaessig_unerheblich_straflos`, `erfasste_paragraphen`

namespace AustrianLawLean.StmkStrG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Tag gilt die modellierte Fassung (5. 7. 2008, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2008, 7, 5⟩

/-- Der Strafrahmen: Geldstrafe bis zu (Cent) und Arrest bis zu (Wochen) für den Fall der Uneinbringlichkeit. -/
structure Rahmen where
  /-- Höchste Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Höchster Arrest in Wochen. -/
  arrestWochen : Nat
  deriving DecidableEq, Repr

/-- Die in § 56 Abs 1 genannten Paragraphen. -/
def erfassterParagraph (p : Nat) : Bool := p == 5 || (24 ≤ p && p ≤ 26) || p == 52 || p == 54 || p == 55

/-- Die Ergebnisse der Prüfung. -/
inductive Ergebnis where
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Nach § 56 nicht strafbar. -/
  | nichtStrafbar
  /-- Offen, ob das Ausmaß erheblich ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Rahmen des § 56 Abs 1. -/
def rahmen : Rahmen := ⟨218000, 6⟩

/-- **§ 56**: Übertretung des Paragraphen `p`. Für § 55 (Beschädigung) nur bei Vorsatz oder erheblichem Ausmaß (`erheblich` ist die
    Wertung); feststehender Vorsatz genügt ohne Wertung. § 55 setzt Verschulden voraus: Vorsatz oder
    mangelnde pflichtgemäße Aufmerksamkeit (`mangelAufmerksamkeit`); fehlt beides, liegt keine Übertretung vor. `none` für eine Tat vor dem Geltungsbeginn der Fassung.
    @key 20000068/p56@LST40000960/abs1
    @key 20000068/p56@LST40000960/abs2 -/
def strafbarkeit (tatTag : Datum) (p : Nat) (vorsaetzlich mangelAufmerksamkeit : Bool) (erheblich : Wertung) : Option Ergebnis :=
  if tatTag.lt giltAb then none
  else some <|
    if !erfassterParagraph p then .nichtStrafbar
    else if p != 55 || vorsaetzlich then .strafbar rahmen
    else if !mangelAufmerksamkeit then .nichtStrafbar
    else match erheblich with
      | .ja => .strafbar rahmen
      | .nein => .nichtStrafbar
      | .offen => .offen

/-- **Fahrlässige, unerhebliche Beschädigung ist straflos.** -/
theorem fahrlaessig_unerheblich_straflos (d : Datum) (m : Bool) (h : d.lt giltAb = false) :
    strafbarkeit d 55 false m .nein = some .nichtStrafbar := by
  cases m <;> simp [strafbarkeit, h, erfassterParagraph]

/-- **Genau die genannten Paragraphen** sind unter 100 erfasst. -/
theorem erfasste_paragraphen :
    (List.range 100).filter erfassterParagraph = [5, 24, 25, 26, 52, 54, 55] := by decide

example : strafbarkeit ⟨2008, 7, 4⟩ 25 false true .nein = none ∧ strafbarkeit ⟨2008, 7, 5⟩ 25 false true .nein = some (.strafbar rahmen) ∧
    strafbarkeit ⟨2025, 1, 1⟩ 23 false true .ja = some .nichtStrafbar ∧ strafbarkeit ⟨2025, 1, 1⟩ 27 false true .ja = some .nichtStrafbar ∧
    strafbarkeit ⟨2025, 1, 1⟩ 55 true true .nein = some (.strafbar rahmen) ∧ strafbarkeit ⟨2025, 1, 1⟩ 55 false true .ja = some (.strafbar rahmen) ∧
    strafbarkeit ⟨2025, 1, 1⟩ 55 false true .offen = some .offen ∧
    strafbarkeit ⟨2025, 1, 1⟩ 55 false false .ja = some .nichtStrafbar ∧ rahmen.geldCent = 218000 ∧ rahmen.arrestWochen = 6 := by decide
example : strafbarkeit ⟨2025, 1, 1⟩ 55 false true .nein = some .nichtStrafbar := fahrlaessig_unerheblich_straflos ⟨2025, 1, 1⟩ true (by decide)

end AustrianLawLean.StmkStrG.Strafen
