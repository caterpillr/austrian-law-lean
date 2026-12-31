import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Pflanzenschutzmittelgesetz 2014: Strafbestimmungen (§ 26 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Pflanzenschutzmittelgesetz 2014 (Gesetzesnummer `20000878`). Dokumentnummer des
§ 26 in der geltenden Fassung `LSB40030288` (in Kraft seit 1. Jänner 2026, § 29 Abs 13: Fassung LGBl. Nr. 134/2025). Die frühere
Fassung (`LSB40016466`, 26. November 2015 bis 31. Dezember 2025) ist nicht modelliert; auch sie nannte bis zu 10.000 Euro.

Zitate (wörtlich, geltende Fassung):
* **§ 26 Abs 1:** „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet,
  begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 10.000 € zu bestrafen, wer …“
* **§ 26 Abs 2:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

In Kraft seit 1. Jänner 2026 (§ 29 Abs 13). Für eine Tat vor diesem Tag gibt `hoechstbetragAm` `none` aus: die frühere Fassung ist nicht
modelliert, und das Modell nennt dafür keinen Betrag.

Zählweise: Beträge in Cent (Euro × 100).

## Rechtsprechung

Abgefragt im RIS (Titel „Salzburger Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh): keine Entscheidung mit diesem Gesetz als
Fundstelle. Es gibt also keine Entscheidung, die § 26 auslegt. Keine Norm-Abfrage je Punkt.

## Befunde

* **Ein Höchstbetrag für alle 23 Punkte (`hoechstbetrag`):** Das Gesetz kennt keine Gruppen, keinen Wiederholungsfall und keine
  Schlussteil-Stufen. Jeder Punkt kostet bis 10.000 Euro, und das ist eine Obergrenze, keine Mindeststrafe.
* **Die Verwaltungsübertretung ist nachrangig (`verwaltungsuebertretung`):** Sie entsteht nur, „sofern die Tat nicht den Tatbestand
  einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet“. Ob das der Fall ist, ist eine Eingabe (Wertung);
  ist es `ja`, ist die Verwaltungsübertretung `nein`; sonst kommt es darauf an, ob der Tatbestand erfüllt ist.
* **Der Versuch ist strafbar** (Abs 2). Das Modell kennt keinen eigenen Versuchsfall, sondern nennt den Satz nur.

## Nicht modelliert

* **Die 23 Punkte des Abs 1** (Verwendungs-, Aufbewahrungs-, Ausbildungs- und Auflagenpflichten, Luftfahrzeuge, Entsorgung, Verstoß
  gegen Verordnungen): Ob eine Tat darunter fällt, ist Sache der Pflichten in §§ 3 bis 27. Die Ausbildungsbescheinigung des Punktes 13
  ist in `SbgPSMG.Verwendung` modelliert, nicht hier.
* **Verfolgungsverjährung und Strafbemessung** (§§ 31 und 19 ff VStG 1991): das Gesetz nennt keine Frist; nicht gerechnet.
* **Einziehung und Verfall** (§ 26 Abs 3): keine Geldstrafe, nicht modelliert.
* **Die frühere Fassung vor dem 1. 1. 2026**: nicht modelliert.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p26/abs2: Strafbarkeit des Versuchs: in diesem Paket nicht aufgenommen.
* @nicht-modelliert p26/abs3: Verfall und Verwertung: Ermessen der Behörde und Rechtsfolge ohne Zahl.

-/

-- Modultabelle: § 26 Abs 1 und 2 Sbg. PflSchMG 2014 (Geldstrafe 10.000 Euro, Nachrang) | `strafe_ab_geltungsbeginn`

namespace AustrianLawLean.SbgPSMG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Punkte des § 26 Abs 1 (Z 1 bis 23). Jeder kostet bis 10.000 Euro. -/
inductive Tatbestand where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z11 | z12
  | z13 | z14 | z15 | z16 | z17 | z18 | z19 | z20 | z21 | z22 | z23
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent (§ 26 Abs 1): 10.000 Euro, für jeden Punkt gleich.

@key p26/abs1 -/
def hoechstbetrag : Nat := 1000000

/-- Geltungsbeginn der geltenden Fassung des § 26 (§ 29 Abs 13: 1. Jänner 2026). -/
def geltungsbeginn : Datum := ⟨2026, 1, 1⟩

/-- Höchstbetrag für eine Tat am Tag `stichtag`. Vor dem 1. 1. 2026 ist nichts modelliert (`none`). -/
def hoechstbetragAm (stichtag : Datum) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some hoechstbetrag else none

/-- Ob die Tat eine Verwaltungsübertretung nach § 26 Abs 1 ist. `tatbestandErfuellt` (einer der 23 Punkte) und `gerichtlich` sind Eingaben: bildet die Tat den Tatbestand
    einer gerichtlich strafbaren Handlung, ist sie es nicht.

@key p26/abs1 -/
def verwaltungsuebertretung (tatbestandErfuellt gerichtlich : Wertung) : Wertung :=
  Wertung.und tatbestandErfuellt (Wertung.nicht gerichtlich)

/-- Vor dem 1. 1. 2026 gibt das Modell keinen Betrag aus. -/
theorem sbgpsmg_strafe_vor_geltungsbeginn :
    hoechstbetragAm ⟨2025, 12, 31⟩ = none := by
  decide

/-- Ab dem 1. 1. 2026 ist der Höchstbetrag 10.000 Euro, für jede Tat gleich. -/
theorem strafe_ab_geltungsbeginn :
    hoechstbetragAm ⟨2026, 1, 1⟩ = some 1000000 := by
  decide

/-- Keine Übertretung nach § 26 kostet mehr als 10.000 Euro (in Cent 1.000.000). -/
theorem hoechstens_10000 : hoechstbetrag ≤ 1000000 := by
  decide

/-- Ist die Tat gerichtlich strafbar, gibt es keine Verwaltungsübertretung (die Nachrangigkeit des Abs 1). -/
theorem nachrangig (t g : Wertung) (h : g = .ja) :
    verwaltungsuebertretung t g = .nein := by
  subst h
  cases t <;> rfl

/-- Beispiel: eine Tat, die nicht gerichtlich strafbar ist, ist Verwaltungsübertretung. -/
example : verwaltungsuebertretung .ja .nein = .ja := rfl

/-- Beispiel: eine erlaubte Tat ist keine Übertretung. -/
example : verwaltungsuebertretung .nein .nein = .nein := rfl

/-- Beispiel: ungewiss, ob die Tat gerichtlich strafbar ist: die Verwaltungsübertretung bleibt offen. -/
example : verwaltungsuebertretung .ja .offen = .offen := rfl

/-- Beispiel: am 30. 12. 2026 gilt der Höchstbetrag von 10.000 Euro. -/
example : hoechstbetragAm ⟨2026, 12, 30⟩ = some 1000000 := by decide

end AustrianLawLean.SbgPSMG.Strafen
