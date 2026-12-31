import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Pflanzenschutzgesetz: Strafbestimmungen (§ 32 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Pflanzenschutzgesetz (Gesetzesnummer `20001630`), LGBl. Nr. 11/2021, in Kraft
seit 1. April 2021 (§ 33 Abs 1). Dokumentnummer des § 32 `LVB40041475` (Fassung vom 1. 4. 2021; in der geltenden
Fassung unverändert). Die Novelle LGBl. Nr. 4/2022 hat § 32 nicht geändert.

Zitate (wörtlich, Fassung vom 1. 4. 2021):
* **§ 32 Abs 1 lit g:** „ohne Pflanzenschutzmittelausweis oder Bescheinigung nach § 16 Abs. 1 Pflanzenschutzmittel beruflich verwendet oder im Rahmen einer beruflichen Tätigkeit beratend tätig ist (§ 20);“
* **§ 32 Abs 2:** „Übertretungen nach Abs. 1 lit. a, d, g bis k sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu Euro 30.000, im Wiederholungsfall bis zu Euro 60.000, zu bestrafen. Übertretungen nach Abs. 1 lit. b, c, e und f sind mit einer Geldstrafe bis zu Euro 10.000 zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

In Kraft seit 1. April 2021 (§ 33 Abs 1). Nach § 33 Abs 8 sind anhängige
Verwaltungsstrafverfahren nach dem bisherigen Recht weiterzuführen. Für Taten vor dem 1. 4. 2021 gilt das alte
Gesetz LGBl. Nr. 58/2007 (nicht modelliert); `hoechstbetragAm` gibt dafür nichts aus (`none`), statt die neuen Beträge zu nennen.

Zählweise: Beträge in Cent (Euro × 100). Die Übertretungen werden mit den Buchstaben des Gesetzes benannt.

## Rechtsprechung

Abgefragt am 29. 12. 2026 im RIS (Norm ‚Pflanzenschutzgesetz Vlbg‘ beim Lvwg, ‚Pflanzenschutzgesetz‘ beim Vwgh) mit je 0 Treffern. Es gibt also keine Entscheidung, die § 32 auslegt.

## Befunde

* **Zwei Höchstgrenzen (`gruppe`, `hoechstbetrag`):** Die Übertretungen lit a, d, g, h, i, j und k haben eine Obergrenze
  von 30.000 Euro, lit b, c, e und f von 10.000 Euro. Die Gruppe ist genau die aus dem Wortlaut (Satz strafe_gruppe_hoch_genau).
* **Nur die hohe Gruppe kennt den Wiederholungsfall (`wiederholung_nur_hoch`):** Der Wiederholungsfall erhöht die Obergrenze
  nur bei lit a, d, g bis k auf 60.000 Euro. Bei lit b, c, e und f bleibt es bei 10.000 Euro, auch im Wiederholungsfall.
  Der Satz sagt das für die zweite Gruppe ausdrücklich.
* **Was ein Wiederholungsfall ist, sagt dieses Gesetz nicht.** Das Modell nimmt ihn als Tatsache des Aufrufers (Feld wiederholt) und entscheidet ihn nicht.
* **Höchstbetrag ist eine Grenze, kein fester Betrag (strafe_hoechstens_60000):** „bis zu“ nennt die oberste Grenze.
  Eine Mindeststrafe nennt das Gesetz nicht; das Modell setzt keine.

## Nicht modelliert

* **Anwendungsbereich (§ 1 Abs 2 bis 4):** Ob das Gesetz für die Verwendung gilt, wird vorausgesetzt.
* **Versuch und Verfall (§ 32 Abs 3 bis 5):** nicht modelliert.
* **Die Tatbestände des § 32 Abs 1 lit a bis k** (Verweise auf die EU-Pflanzenschädlingsverordnung, auf § 11 Abs 1, auf § 15, § 16, § 18, § 19 Abs 1 und § 23 Abs 3). Ob eine Tat darunter fällt, ist Sache der Tatbestandsprüfung in den
  Abschnitten davor.
* **Verfolgungsverjährung:** Es gilt das Verwaltungsstrafgesetz 1991 (§ 31 Abs 1 VStG: Verfolgung nur, wenn binnen eines
  Jahres eine Verfolgungshandlung vorgenommen wird). Die Frist wird hier nicht gerechnet.
* **Strafbemessung und Ersatzfreiheitsstrafe** (§§ 19 ff VStG): nicht im Gesetz selbst; nicht modelliert.
* **Die Bezirkshauptmannschaft als Behörde** (§ 32 Abs 2) ist nur im Wortlaut genannt; die Zuständigkeitsübertragung nach
  § 21 Abs 2 wird nicht geprüft.

-/

namespace AustrianLawLean.VlbgPflSchG.Strafen

open AustrianLawLean.Grundlagen

/-- Die Übertretungen des § 32 Abs 1 lit a bis k (Vorarlberger Pflanzenschutzgesetz). -/
inductive Uebertretung where
  | a | b | c | d | e | f | g | h | i | j | k
  deriving DecidableEq, Repr

/-- Die beiden Höchstgruppen des § 32 Abs 2. -/
inductive Gruppe where
  | hoch
  | niedrig
  deriving DecidableEq, Repr

namespace Uebertretung

/-- Zuordnung nach § 32 Abs 2: „lit. a, d, g bis k“ mit 30.000 Euro, „lit. b, c, e und f“ mit 10.000 Euro. -/
def gruppe : Uebertretung → Gruppe
  | a | d | g | h | i | j | k => .hoch
  | b | c | e | f => .niedrig

end Uebertretung

/-- Höchstbetrag der Geldstrafe in Cent (§ 32 Abs 2). `wiederholt` ist eine Tatsache des Aufrufers: ob ein
    Wiederholungsfall vorliegt, sagt dieses Gesetz nicht. Nur die hohe Gruppe steigt im Wiederholungsfall auf 60.000 Euro.

@key 20001630/p32/abs1
@key 20001630/p32/abs2
@nicht-modelliert 20001630/p32/abs3: Verfall kann erklärt werden: Ermessen der Strafbehörde
@nicht-modelliert 20001630/p32/abs4: Sicherung des Verfalls und Anzeige durch Kontrollorgane: Behördenpflichten
@nicht-modelliert 20001630/p32/abs5: Versuch ist strafbar; ein eigener Strafrahmen steht nicht da -/
def hoechstbetrag (u : Uebertretung) (wiederholt : Bool) : Nat :=
  match u.gruppe with
  | .hoch => if wiederholt then 6000000 else 3000000
  | .niedrig => 1000000

/-- Geltungsbeginn des Gesetzes (§ 33 Abs 1). -/
def geltungsbeginn : Datum := ⟨2021, 4, 1⟩

/-- Höchstbetrag für eine Tat am Tag `stichtag`. Vor dem Geltungsbeginn ist nichts modelliert (`none`). -/
def hoechstbetragAm (stichtag : Datum) (u : Uebertretung) (wiederholt : Bool) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some (hoechstbetrag u wiederholt) else none

/-- Am 31. 3. 2021, dem Tag vor dem Inkrafttreten, gibt das Modell keinen Betrag aus (das alte Gesetz ist nicht modelliert). -/
theorem strafe_vor_geltungsbeginn (u : Uebertretung) (w : Bool) :
    hoechstbetragAm ⟨2021, 3, 31⟩ u w = none := by
  cases u <;> cases w <;> decide

/-- Die hohe Gruppe ist genau lit a, d, g bis k (entfaltet die Zuordnung des Wortlauts). -/
theorem strafe_gruppe_hoch_genau (u : Uebertretung) :
    u.gruppe = .hoch ↔ u ∈ [.a, .d, .g, .h, .i, .j, .k] := by
  cases u <;> decide

/-- Der Wiederholungsfall erhöht die Obergrenze der niedrigen Gruppe nicht. -/
theorem strafe_wiederholung_nur_hoch (u : Uebertretung) (h : u.gruppe = .niedrig) :
    hoechstbetrag u true = hoechstbetrag u false := by
  cases u <;> first | rfl | exact absurd h (by decide)

/-- Die Wiederholung hebt die hohe Gruppe echt an. -/
theorem strafe_wiederholung_hoch_echt (u : Uebertretung) (h : u.gruppe = .hoch) :
    hoechstbetrag u false < hoechstbetrag u true := by
  cases u <;> first | decide | exact absurd h (by decide)

/-- Keine Übertretung nach § 32 Abs 2 kostet mehr als 60.000 Euro (in Cent 6.000.000). -/
theorem strafe_hoechstens_60000 (u : Uebertretung) (w : Bool) :
    hoechstbetrag u w ≤ 6000000 := by
  cases u <;> cases w <;> decide

/-- Beispiel: lit a ohne Wiederholungsfall, 30.000 Euro. -/
example : hoechstbetrag .a false = 3000000 := rfl

/-- Beispiel: lit a im Wiederholungsfall, 60.000 Euro. -/
example : hoechstbetrag .a true = 6000000 := rfl

/-- Beispiel: lit b, auch im Wiederholungsfall nur 10.000 Euro. -/
example : hoechstbetrag .b true = 1000000 := rfl

/-- Beispiel: am 1. 4. 2021 gilt das neue Gesetz, lit a ohne Wiederholung: 30.000 Euro. -/
example : hoechstbetragAm ⟨2021, 4, 1⟩ .a false = some 3000000 := by decide

/-- Beispiel: lit k gehört zur hohen Gruppe. -/
example : Uebertretung.gruppe .k = .hoch := rfl

end AustrianLawLean.VlbgPflSchG.Strafen
