import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Pflanzenschutzmittelgesetz: Strafbestimmungen (§ 11 Abs 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Wiener Pflanzenschutzmittelgesetz (Gesetzesnummer `20000418`). Dokumentnummer des § 11 in der
geltenden Fassung `LWI40017163` (in Kraft seit 14. Dezember 2024). Die frühere Fassung (`LWI40010731`, 12. August 2015 bis
13. Dezember 2024) ist nicht modelliert. § 11 wurde 2026 nicht geändert; geändert wurden § 5 und § 11d (10. November 2026).

Zitate (wörtlich, geltende Fassung):
* **§ 11 Abs 1 Z 1:** „mit Geldstrafen bis zu 5 000 Euro, wer a) den § 3, § 4 Abs. 1 und 2, § 5 Abs. 1 und 3, § 6, § 6a Abs. 1, 2
  und 4, § 7 Abs. 1 bis 5, § 10b, den gemäß § 10c Abs. 1 erlassenen Anordnungen oder b) den auf Grund der § 7 Abs. 8, § 7a Abs. 1 und
  § 8 erlassenen Verordnungen zuwiderhandelt, c) entgegen der behördlichen Ausübungsuntersagung (Untersagung der Anwendung von
  Pflanzenschutzmitteln, § 9e Abs. 7 und 9), Pflanzenschutzmittel im Sinne des § 3 anwendet;“
* **§ 11 Abs 1 Z 2:** „mit Geldstrafe bis zu 1000 Euro, wer a) den § 5 Abs. 2 und § 9 Abs. 1 und 2 zuwiderhandelt oder b) die mit der
  Überwachung betrauten Organe des Magistrats in Ausübung ihres Dienstes behindert oder die Erfüllung ihrer Aufgaben vereitelt oder
  c) … keine gültige Ausbildungsbescheinigung vorweisen kann (§ 4 Abs. 2) oder d) entgegen § 4 Abs. 3 keinen gültigen Lichtbildausweis
  mit sich führt und vorweisen kann.“
* **§ 11 Abs 3:** „Die Selbstgefährdung ist nicht strafbar.“
* **§ 11 Abs 4:** „Die Frist für die Verfolgungsverjährung im Sinne des § 31 Abs. 1 VStG 1991 beträgt ein Jahr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

In Kraft seit 14. Dezember 2024 (Fassung `LWI40017163`). Vor diesem Tag gibt `hoechstbetragAm` `none` aus: die frühere Fassung
ist nicht modelliert, und das Modell nennt dafür keinen Betrag.

Zählweise: Beträge in Cent (Euro × 100).

## Rechtsprechung

Abgefragt im RIS (Titel „Wiener Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh): keine Entscheidung mit diesem Gesetz als
Fundstelle. Es gibt also keine Entscheidung, die § 11 auslegt.

## Befunde

* **Zwei Gruppen (`Gruppe`):** Die Pflichten der Z 1 (bis 5.000 Euro) und die Ausübungsuntersagung kosten bis 5.000 Euro; die
  Punkte der Z 2 bis 1.000 Euro. Die Gruppe ist genau die aus dem Wortlaut (Satz `wrpsmg_gruppe_hoch_genau`).
* **Keine Wiederholung in diesem Gesetz:** Anders als in der Steiermark kennt § 11 keinen
  erhöhten Höchstbetrag für den Wiederholungsfall. Die Höchstbeträge gelten für jede Tat gleich.
* **Die Selbstgefährdung schließt die Strafe aus (`strafbar`):** Abs 3 nennt das Gesetz nicht näher. Das
  Modell nimmt Selbstgefährdung als Eingabe (Wertung); ist sie `ja`, ist die Tat nicht strafbar.
* **Nachrang (`verwaltungsuebertretung`):** Eine Verwaltungsübertretung liegt nur vor, „sofern die Tat nicht den Tatbestand einer in
  die Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet“ (§ 11 Abs 1). Das ist eine Eingabe.
* **Z 2 lit c und lit d nennen je den Absatz davor (mutmaßlicher Verweisfehler, offen):** Die Pflicht, die Bescheinigung mitzuführen und vorzuweisen,
  steht in § 4 Abs 3, lit c nennt § 4 Abs 2. Die Pflicht zum Lichtbildausweis steht in § 4 Abs 4 (nur bei einer gleichwertigen Bescheinigung ohne
  Lichtbild), lit d nennt § 4 Abs 3. Die Vorfassung (`LWI40010731`) nannte Abs 3 und 4. Das Modell übernimmt die Höchstbeträge nach dem
  Wortlaut und führt als offen, ob die Strafe trotz des Verweises greift (`verweisTrifft`). Siehe die Fehlerseite.
* **Höchstbetrag ist eine Grenze, kein fester Betrag (`hoechstens_5000`):** „bis zu“ nennt die oberste Grenze. Eine Mindeststrafe
  nennt das Gesetz nicht; das Modell setzt keine.
* **Verfolgungsverjährung** (Abs 4): ein Jahr nach § 31 Abs 1 VStG; nicht gerechnet.

## Nicht modelliert

* **Die Tatbestände selbst** (§ 3, § 4 Abs 1 und 2, § 5, § 6, § 6a, § 7, § 9, § 10b, Anordnungen und Verordnungen): Ob eine Tat darunter
  fällt, ist Sache der Prüfung der Pflichten in `WrPSMG.Verwendung` und den Paragraphen davor.
* **Der Versuch** (Abs 2 „ist strafbar“): nur benannt, nicht modelliert.
* **Strafbemessung und Ersatzfreiheitsstrafe** (§§ 19 ff VStG 1991): nicht im Gesetz selbst.
* **Die frühere Fassung vor dem 14. 12. 2024**: nicht modelliert.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p11/abs2: In diesem Paket nicht aufgenommen: Strafbarkeit des Versuchs.
* @nicht-modelliert p11/abs4: In diesem Paket nicht aufgenommen: Verfolgungsverjährung von einem Jahr.

-/

-- Modultabelle: § 11 Abs 1 bis 4 Wr. PflSchMG (Geldstrafen 5.000 und 1.000 Euro, Selbstgefährdung) | `wrpsmg_strafe_vor_geltungsbeginn`, `hoechstens_5000`, `lichtbild_verweis_offen`

namespace AustrianLawLean.WrPSMG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Taten des § 11 Abs 1, mit den Buchstaben des Gesetzes. -/
inductive Tatbestand where
  /-- Z 1 lit a: Pflichten nach § 3, § 4 Abs 1 und 2, § 5 Abs 1 und 3, § 6, § 6a Abs 1, 2 und 4, § 7 Abs 1 bis 5, § 10b und Anordnungen nach § 10c Abs 1. -/
  | pflichten5000
  /-- Z 1 lit b: Verordnungen nach § 7 Abs 8, § 7a Abs 1 und § 8. -/
  | verordnung5000
  /-- Z 1 lit c: Anwendung trotz behördlicher Ausübungsuntersagung (§ 9e Abs 7 und 9). -/
  | untersagung5000
  /-- Z 2 lit a: § 5 Abs 2 und § 9 Abs 1 und 2. -/
  | pflichten1000
  /-- Z 2 lit b: Behinderung der Überwachungsorgane. -/
  | behinderung1000
  /-- Z 2 lit c: keine gültige Ausbildungsbescheinigung vorweisen (§ 4 Abs 2). -/
  | bescheinigung1000
  /-- Z 2 lit d: kein gültiger Lichtbildausweis mit sich führen und vorweisen (§ 4 Abs 3). -/
  | lichtbild1000
  deriving DecidableEq, Repr

/-- Die beiden Gruppen des § 11 Abs 1. -/
inductive Gruppe where
  | hoch
  | niedrig
  deriving DecidableEq, Repr

namespace Tatbestand

/-- Zuordnung nach § 11 Abs 1: Z 1 mit 5.000 Euro, Z 2 mit 1.000 Euro. -/
def gruppe : Tatbestand → Gruppe
  | pflichten5000 | verordnung5000 | untersagung5000 => .hoch
  | _ => .niedrig

end Tatbestand

/-- Höchstbetrag der Geldstrafe in Cent (§ 11 Abs 1). Kein Wiederholungsfall in diesem Gesetz.

@key p11/abs1 -/
def hoechstbetrag (t : Tatbestand) : Nat :=
  match t.gruppe with
  | .hoch => 500000
  | .niedrig => 100000

/-- § 11 Abs 1 Z 2 lit c und d nennen § 4 Abs 2 und 3; die Pflichten stehen in § 4 Abs 3 und 4. Ob die Strafe trotz des
    Verweises greift, ist für diese zwei Punkte offen; die übrigen nennen ihre Pflicht richtig oder ohne Absatz. -/
def verweisTrifft : Tatbestand → Wertung
  | .bescheinigung1000 | .lichtbild1000 => .offen
  | _ => .ja

/-- Bei lit c und lit d bleibt offen, ob die Strafe trotz des falschen Verweises greift; der Höchstbetrag nach dem
    Wortlaut ist je 1.000 Euro. -/
theorem lichtbild_verweis_offen :
    verweisTrifft .lichtbild1000 = .offen ∧ verweisTrifft .bescheinigung1000 = .offen ∧
    hoechstbetrag .lichtbild1000 = 100000 ∧ hoechstbetrag .bescheinigung1000 = 100000 ∧
    verweisTrifft .behinderung1000 = .ja := by decide

/-- Geltungsbeginn der geltenden Fassung des § 11 (14. Dezember 2024). -/
def geltungsbeginn : Datum := ⟨2024, 12, 14⟩

/-- Höchstbetrag für eine Tat am Tag `stichtag`. Vor dem Geltungsbeginn ist nichts modelliert (`none`). -/
def hoechstbetragAm (stichtag : Datum) (t : Tatbestand) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some (hoechstbetrag t) else none

/-- Ob die Tat eine Verwaltungsübertretung nach § 11 Abs 1 ist. `gerichtlich` ist eine Eingabe: bildet die Tat den Tatbestand
    einer gerichtlich strafbaren Handlung, ist sie es nicht.

@key p11/abs1 -/
def verwaltungsuebertretung (tatbestandErfuellt gerichtlich : Wertung) : Wertung :=
  Wertung.und tatbestandErfuellt (Wertung.nicht gerichtlich)

/-- Ob die Tat strafbar ist: Verwaltungsübertretung nach Abs 1 und keine bloße Selbstgefährdung („Die Selbstgefährdung ist nicht
    strafbar“, Abs 3). `selbstgefaehrdung` ist eine Eingabe.

@key p11/abs3 -/
def strafbar (tatbestandErfuellt gerichtlich selbstgefaehrdung : Wertung) : Wertung :=
  Wertung.und (verwaltungsuebertretung tatbestandErfuellt gerichtlich) (Wertung.nicht selbstgefaehrdung)

/-- Vor dem 14. 12. 2024 gibt das Modell keinen Betrag aus. -/
theorem wrpsmg_strafe_vor_geltungsbeginn (t : Tatbestand) :
    hoechstbetragAm ⟨2024, 12, 13⟩ t = none := by
  cases t <;> decide

/-- Die hohe Gruppe ist genau die Z 1 (entfaltet die Zuordnung des Wortlauts). -/
theorem wrpsmg_gruppe_hoch_genau (t : Tatbestand) :
    t.gruppe = .hoch ↔ t ∈ [.pflichten5000, .verordnung5000, .untersagung5000] := by
  cases t <;> decide

/-- Keine Übertretung nach § 11 Abs 1 kostet mehr als 5.000 Euro (in Cent 500.000). -/
theorem hoechstens_5000 (t : Tatbestand) : hoechstbetrag t ≤ 500000 := by
  cases t <;> decide

/-- Ist die Selbstgefährdung festgestellt, ist die Tat nicht strafbar. -/
theorem selbst_ausschluss (t g s : Wertung) (h : s = .ja) :
    strafbar t g s = .nein := by
  subst h
  cases t <;> cases g <;> rfl

/-- Ist die Tat gerichtlich strafbar, gibt es keine Verwaltungsübertretung (Nachrang nach § 11 Abs 1). -/
theorem wien_nachrangig (t g : Wertung) (h : g = .ja) :
    verwaltungsuebertretung t g = .nein := by
  subst h
  cases t <;> rfl

/-- Beispiel: Pflicht nach § 4 Abs 1 (Z 1 lit a): bis 5.000 Euro. -/
example : hoechstbetrag .pflichten5000 = 500000 := rfl

/-- Beispiel: fehlender Lichtbildausweis (Z 2 lit d): bis 1.000 Euro. -/
example : hoechstbetrag .lichtbild1000 = 100000 := rfl

/-- Beispiel: am 30. 12. 2026 gilt für die Untersagung 5.000 Euro. -/
example : hoechstbetragAm ⟨2026, 12, 30⟩ .untersagung5000 = some 500000 := by decide

/-- Beispiel: Selbstgefährdung festgestellt: nicht strafbar; ungewiss: offen. -/
example : strafbar .ja .nein .ja = .nein ∧ strafbar .ja .nein .offen = .offen ∧ strafbar .ja .nein .nein = .ja := by decide

/-- Beispiel: keine gerichtliche Strafbarkeit: Verwaltungsübertretung. -/
example : verwaltungsuebertretung .ja .nein = .ja := rfl

/-- Beispiel: eine erlaubte Tat ist keine Übertretung. -/
example : verwaltungsuebertretung .nein .nein = .nein := rfl

end AustrianLawLean.WrPSMG.Strafen
