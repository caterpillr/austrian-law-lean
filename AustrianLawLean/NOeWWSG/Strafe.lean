import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Wald- und Weideservituten-Landesgesetz 1980: Verwaltungsübertretungen (§ 50)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Wald- und Weideservituten-Landesgesetz 1980 – NÖ WWSG,
Gesetzesnummer `20000590`: § 50 (`LNO40029798`), seit 6. Juni 2018 (vorher § 50 in einer Fassung vom 1. Jänner 2015 bis
5. Juni 2018; diese Fassung ist nicht gelesen).

## Geltungsbeginn

`strafrahmen` gibt vor dem 6. Juni 2018 `none` (der Betrag der früheren Fassung ist nicht gelesen). `uebertretung` hängt nicht
vom Datum ab; die Tat muss in die Zeit der Fassung fallen (Eingabe, siehe Annahmen).

Zitate:
* **§ 50 Abs 1 NÖ WWSG:** „Wer 1. Entscheidungen oder Anordnungen in Regulierungsurkunden zuwiderhandelt; oder 2. Sicht-, Merk- oder
  Grenzzeichen oder sonstige Gegenstände, die bei den nach diesem Gesetze durchzuführenden technischen Arbeiten verwendet werden,
  beschädigt, zerstört, versetzt, entfernt oder unkenntlich macht; oder 3. den ihm obliegenden Verpflichtungen zur Erhaltung der
  eingeforsteten Objekte und Zäune (§ 4 Abs. 1) nicht nachkommt, begeht, sofern die Tat nicht den Tatbestand einer in die
  Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis € 2.150,–, im Falle der Uneinbringlichkeit der Geldstrafe mit Freiheitsstrafe bis zwei Wochen
  zu bestrafen.“
* **§ 50 Abs 2 NÖ WWSG:** „Im Straferkenntnis ist auch über die aus der Verwaltungsübertretung abgeleiteten privatrechtlichen
  Ansprüche zu entscheiden.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche nach dem Gesetzestitel „Wald- und Weideservituten-Landesgesetz“ in Vwgh, Lvwg und Vfgh: kein Rechtssatz gefunden (Stand
1. Jänner 2027). Zu § 50 nicht abgefragt: das ist offen.

## Annahmen

* Die drei Tatbestände (Z 1 bis 3) sind Tatsachen der Eingabe. Ob eine Tat einem gerichtlich strafbaren Tatbestand entspricht, ist
  eine Eingabe (`gerichtlichStrafbar`); der Text sagt nur, dass dann keine Verwaltungsübertretung vorliegt.
* Der Betrag in Euro ist der Wortlaut der RIS-Fassung vom 2. Jänner 2027; die Umrechnung aus früheren Beträgen ist nicht geprüft.

## Lesarten

1. Die Tatbestände der Nummern 1 bis 3 sind Alternativen („oder“). Ist keiner erfüllt, ist die Tat keine Verwaltungsübertretung
   nach diesem Gesetz (`nein`); ist einer offen und keiner erfüllt, bleibt es `offen`.
2. „Sofern die Tat nicht …“ ist eine Subsidiaritätsklausel: Bildet die Tat einen gerichtlich strafbaren Tatbestand, scheidet die
   Verwaltungsübertretung aus (`nein`).
3. Der Höchstbetrag ist eine Obergrenze („bis zu“), kein fester Betrag: das Modell rechnet ihn als Obergrenze.

## Nicht modelliert

* § 50 Abs 2 (Entscheidung über privatrechtliche Ansprüche im Straferkenntnis).
* Die Verfolgungsverjährung und die Strafbarkeit nach VStG (§ 22 und § 31 VStG): nicht geprüft; das Modell rechnet keine Frist.
* Die Bemessung der Strafe innerhalb des Rahmens (§ 19 VStG): eine Wertung der Behörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 50 NÖ WWSG (Verwaltungsübertretungen, Geldstrafe bis 2 150 Euro, gerichtliche Tat) | `uebertretung_nur_ohne_gericht`, `strafrahmen_vor_2018`, `strafe_bis_2150`

namespace AustrianLawLean.NOeWWSG.Strafe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Tat nach § 50 Abs 1. Jeder Tatbestand ist eine Tatsache (Eingabe), ohne Voreinstellung. -/
structure Tat where
  /-- Z 1: Entscheidungen oder Anordnungen in Regulierungsurkunden zuwidergehandelt. -/
  zuwiderhandlung : Wertung
  /-- Z 2: Sicht-, Merk- oder Grenzzeichen oder sonstige Gegenstände, die bei den nach diesem Gesetz durchzuführenden technischen
      Arbeiten verwendet werden, beschädigt, zerstört, versetzt, entfernt oder unkenntlich gemacht (Eingabe: ob das Zeichen dabei
      verwendet wurde, ist eine Tatsache; ein privat gesetzter Grenzstein ohne solche Arbeiten fällt nicht darunter). -/
  beschaedigung : Wertung
  /-- Z 3: Verpflichtung zur Erhaltung der eingeforsteten Objekte und Zäune (§ 4 Abs 1) nicht erfüllt. -/
  erhaltung : Wertung
  /-- Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung (Subsidiarität). -/
  gerichtlichStrafbar : Wertung

/-- Verwaltungsübertretung nach § 50 Abs 1: (Z 1 oder Z 2 oder Z 3) und nicht gerichtlich strafbar. @key p50/abs1
    Die Ersatzfreiheitsstrafe (zwei Wochen, § 50 Abs 1 letzter Teil) ist nicht gerechnet.
    @nicht-modelliert p50/abs2: privatrechtliche Ansprüche aus der Verwaltungsübertretung im Straferkenntnis; keine Rechnung. -/
def uebertretung (t : Tat) : Wertung :=
  Wertung.und (Wertung.nicht t.gerichtlichStrafbar)
    (Wertung.oder (Wertung.oder t.zuwiderhandlung t.beschaedigung) t.erhaltung)

/-- Höchstbetrag der Geldstrafe in Cent (§ 50 Abs 1: „bis € 2.150,–“). `none` vor dem 6. Juni 2018 (frühere Fassung nicht gelesen). -/
def strafrahmen (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2018, 6, 6⟩ then none else some 215000

/-- Gerichtlich strafbar: die Verwaltungsübertretung scheidet aus. -/
theorem uebertretung_nur_ohne_gericht (t : Tat) (h : t.gerichtlichStrafbar = .ja) : uebertretung t = .nein := by
  unfold uebertretung
  rw [h]
  rfl

/-- Vor dem 6. Juni 2018 ist der Höchstbetrag nicht bekannt; ab dem Tag 2 150 Euro. -/
theorem strafrahmen_vor_2018 :
    strafrahmen ⟨2018, 6, 5⟩ = none ∧ strafrahmen ⟨2018, 6, 6⟩ = some 215000 := by
  decide

/-- Der Höchstbetrag sind 2 150 Euro = 215 000 Cent (beidseitig geprüft mit dem Tag davor). -/
theorem strafe_bis_2150 : strafrahmen ⟨2027, 1, 2⟩ = some 215000 := by
  decide

/-- Beispiel: Zuwiderhandlung gegen eine Entscheidung (Z 1), nicht gerichtlich: Verwaltungsübertretung. -/
example : uebertretung ⟨.ja, .nein, .nein, .nein⟩ = .ja := by decide

/-- Beispiel: Gerichtlich strafbar, auch wenn Z 2 erfüllt ist: keine Verwaltungsübertretung. -/
example : uebertretung ⟨.nein, .ja, .nein, .ja⟩ = .nein := by decide

/-- Beispiel: Kein Tatbestand erfüllt, aber einer offen: das Ergebnis ist `offen`. -/
example : uebertretung ⟨.nein, .nein, .offen, .nein⟩ = .offen := by decide

end AustrianLawLean.NOeWWSG.Strafe
