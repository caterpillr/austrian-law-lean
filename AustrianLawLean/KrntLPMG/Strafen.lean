import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Landes-Pflanzenschutzmittelgesetz: Strafbestimmungen (§ 13 Abs 1, 2, 2a und 2b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, K-LPG (Gesetzesnummer `10000134`). Dokumentnummer des § 13 `LKT40013314` (Fassung seit
18. Oktober 2019). § 12d (Umwelthaftung, auf die Abs 2a verweist) gilt in der Fassung seit 1. Jänner 2026 (`LKT40020560`);
ob diese Änderung den Verweis berührt, ist nicht geprüft.

Zitate (wörtlich):
* **§ 13 Abs 1 lit b:** „entgegen § 5 Abs. 1 Pflanzenschutzmittel verwendet, gegen die Verpflichtungen nach §§ 12 Abs. 2 und 12b verstößt oder Maßnahmen nicht duldet oder Maßnahmen nach § 12a nicht oder nicht fristgerecht nachkommt;“
* **§ 13 Abs 1 lit e, Schlussteil:** „soweit sich diese auf die Verwendung von Pflanzenschutzmitteln in den Angelegenheiten der Gesetzgebung des Landes beziehen, verstößt.“
* **§ 13 Abs 2:** „Verwaltungsübertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde im Falle der lit. b mit einer Geldstrafe bis zu 3500,- Euro, im Wiederholungsfall bis 7000,- Euro, in den sonstigen Fällen mit einer Geldstrafe bis 2500,- Euro zu bestrafen.“
* **§ 13 Abs 2b:** „Verwaltungsübertretungen gemäß Abs. 2a sind von der Bezirksverwaltungsbehörde im Falle der lit. a mit einer Geldstrafe bis zu 15.000,– Euro und in den Fällen der lit. b bis e mit einer Geldstrafe bis zu 35.000,– Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung seit 18. Oktober 2019 (`LKT40013314`) enthält die Beträge. Für Taten vor diesem Tag gilt eine frühere Fassung
(nicht modelliert); `hoechstbetrag1Am` gibt dafür `none` aus.

## Rechtsprechung

Abgefragt am 29. 12. 2026 im RIS (Norm ‚Kärntner Landes-Pflanzenschutzmittelgesetz‘): keine Entscheidung mit Rechtssatz.

## Befunde

* **Schlussteil für alle Punkte (`Tat1`):** Der Satz am Ende des Abs 1 nennt die Zuständigkeitsgrenze der Landesgesetzgebung
  („soweit … in den Angelegenheiten der Gesetzgebung des Landes“). Er gilt für alle Punkte a bis e, nicht nur für lit e. Das Modell
  führt die Grenze als Wertung `landesgesetzgebung` für jede Tat und gibt sie unverändert weiter.
* **Der Wiederholungsfall nur bei lit b (`strafe_wiederholung_nur_b`):** Abs 2 nennt ihn nur für den Fall der lit b; die Beträge der
  übrigen Punkte bleiben gleich.
* **Was ein Wiederholungsfall ist, sagt das Gesetz nicht.** Die Tatsache ist Eingabe des Aufrufers.
* **Beträge sind Obergrenzen („bis zu“).** Eine Mindeststrafe nennt das Gesetz nicht.
* **Umwelthaftung (Abs 2a und 2b):** lit a höchstens 15.000 Euro, lit b bis e höchstens 35.000 Euro. Hier gibt es keinen
  Wiederholungsfall.

## Nicht modelliert

* **Die Tatbestände des Abs 1 lit a bis e** im Einzelnen (etwa lit a aa: Verstoß gegen §§ 5, 6 Abs 1 und 10 und §§ 7 bis 10;
  lit a cc: unrichtige Erklärung nach § 6 Abs 5). Ob eine Tat darunter fällt, ist Sache der Abschnitte davor.
* **Versuch (Abs 3):** strafbar bei §§ 5 Abs 1 und 2, § 6 Abs 1 und § 12b; nicht modelliert.
* **Verfall (Abs 6):** Pflanzenschutzmittel nach § 17 VStG; nicht modelliert.
* **Mitteilungspflicht der Bezirksverwaltungsbehörde (Abs 7):** nicht modelliert.
* **Verfolgungsverjährung:** Es gilt das Verwaltungsstrafgesetz 1991 (§ 31 Abs 1 VStG: Verfolgung nur, wenn binnen eines Jahres eine
  Verfolgungshandlung vorgenommen wird). Die Frist wird hier nicht gerechnet.
* **Strafbemessung und Ersatzfreiheitsstrafe** (VStG): nicht im Gesetz selbst; nicht modelliert.

## Ausprobieren

Die Beispiele zeigen die Beträge in Cent und die drei Ausgänge (keine Landesstrafe, offen, Höchstbetrag).
-/

namespace AustrianLawLean.KrntLPMG.Strafen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Die Punkte des § 13 Abs 1 lit a bis e. -/
inductive Punkt where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Die Punkte des § 13 Abs 2a lit a bis e (Umwelthaftung nach dem B-UHG). -/
inductive Umwelt where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent nach § 13 Abs 2. Nur lit b kennt den Wiederholungsfall (3.500 auf 7.000 Euro). -/
def hoechstbetrag1 (p : Punkt) (wiederholt : Bool) : Nat :=
  match p with
  | .b => if wiederholt then 700000 else 350000
  | _ => 250000

/-- Höchstbetrag der Geldstrafe in Cent nach § 13 Abs 2b: lit a 15.000 Euro, lit b bis e 35.000 Euro. -/
def hoechstbetragUmwelt : Umwelt → Nat
  | .a => 1500000
  | _ => 3500000

/-- Geltungsbeginn der Fassung von § 13 (RIS `LKT40013314`, seit 18. 10. 2019). -/
def geltungsbeginn : Datum := ⟨2019, 10, 18⟩

/-- Höchstbetrag am Tag `stichtag`: vor dem Geltungsbeginn nichts (`none`). -/
def hoechstbetrag1Am (stichtag : Datum) (p : Punkt) (wiederholt : Bool) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some (hoechstbetrag1 p wiederholt) else none

/-- Ausgang einer Tat nach § 13 Abs 1: keine Landesstrafe, offen, oder ein Höchstbetrag in Cent. -/
inductive Ausgang where
  | keinLandesrecht
  | offen
  | hoechstens (cent : Nat)
  deriving DecidableEq, Repr

/-- Tatsachen zu einer Tat nach § 13 Abs 1. Die Landeszuständigkeit (Schlussteil) ist eine Wertung. -/
structure Tat1 where
  /-- Der Punkt des Abs 1 (lit a bis e). -/
  punkt : Punkt
  /-- Die Verwendung betrifft die Angelegenheiten der Landesgesetzgebung (Schlussteil für alle Punkte). -/
  landesgesetzgebung : Wertung
  /-- Wiederholungsfall (Tatsache, Eingabe; das Gesetz definiert ihn nicht). -/
  wiederholt : Bool

/-- Der Ausgang: `ja` gibt den Höchstbetrag des Punktes, `nein` heißt: dieses Gesetz strafft die Tat nicht, `offen` bleibt offen. -/
def Tat1.ausgang (t : Tat1) : Ausgang :=
  match t.landesgesetzgebung with
  | .nein => .keinLandesrecht
  | .offen => .offen
  | .ja => .hoechstens (hoechstbetrag1 t.punkt t.wiederholt)

/-- Die Wiederholung erhöht nur den Betrag des lit b. -/
theorem strafe_wiederholung_nur_b (p : Punkt) (h : p ≠ .b) :
    hoechstbetrag1 p true = hoechstbetrag1 p false := by
  cases p <;> first | rfl | exact absurd rfl h

/-- Keine Tat nach § 13 Abs 2 kostet mehr als 7.000 Euro (in Cent 700.000). -/
theorem strafe_hoechstens_7000 (p : Punkt) (w : Bool) :
    hoechstbetrag1 p w ≤ 700000 := by
  cases p <;> cases w <;> decide

/-- Der niedrigste Betrag der Umwelthaftung ist lit a. -/
theorem umwelt_a_niedrigster (u : Umwelt) :
    hoechstbetragUmwelt .a ≤ hoechstbetragUmwelt u := by
  cases u <;> decide

/-- Vor dem Geltungsbeginn gibt das Modell keinen Betrag aus. -/
theorem strafe_vor_geltungsbeginn (p : Punkt) (w : Bool) :
    hoechstbetrag1Am ⟨2019, 10, 17⟩ p w = none := by
  unfold hoechstbetrag1Am geltungsbeginn
  rfl

/-- Beispiel: lit b ohne Wiederholung 3.500 Euro. -/
example : hoechstbetrag1 .b false = 350000 := rfl

/-- Beispiel: lit b im Wiederholungsfall 7.000 Euro. -/
example : hoechstbetrag1 .b true = 700000 := rfl

/-- Beispiel: lit a ohne Wiederholung 2.500 Euro (Wiederholung ändert nichts). -/
example : hoechstbetrag1 .a true = 250000 := rfl

/-- Beispiel: Umwelthaftung lit a 15.000 Euro, lit e 35.000 Euro. -/
example : hoechstbetragUmwelt .a = 1500000 ∧ hoechstbetragUmwelt .e = 3500000 := by
  decide

/-- Beispiel: die Landeszuständigkeit ist gegeben: lit b, höchstens 3.500 Euro. -/
example : Tat1.ausgang ⟨.b, .ja, false⟩ = .hoechstens 350000 := rfl

/-- Beispiel: die Tat betrifft keine Landesgesetzgebung: keine Landesstrafe. -/
example : Tat1.ausgang ⟨.c, .nein, false⟩ = .keinLandesrecht := rfl

/-- Beispiel: die Zuständigkeit ist offen: kein Betrag wird genannt. -/
example : Tat1.ausgang ⟨.d, .offen, true⟩ = .offen := rfl

end AustrianLawLean.KrntLPMG.Strafen
