import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Wettgesetz: Strafen nach § 28 (Verwaltungsübertretungen)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20001287, geltende Fassung am 29. Dezember 2026.
Das Landesverwaltungsgericht Niederösterreich hat 2024 (LVwG-S-2542/001-2023, ECLI:AT:LVWGNI:2024:LVwG.S.2542.001.2023)
eine Geldstrafe von 1 000 Euro nach § 28 Abs 2 auf 250 Euro herabgesetzt (Strafbemessung, keine Auslegung von Abs 3).

Zitate (wörtlich, gekürzt mit …):
* **§ 28 Abs 1 Z 1**: „die Tätigkeit einer Wettunternehmerin oder eines Wettunternehmers ohne die entsprechende Bewilligung ausübt (§ 4 Abs. 1) …“
* **§ 28 Abs 2** (Höchstbetrag 20 000 Euro): „… mit Ersatzfreiheitsstrafe bis zu vier Wochen zu bestrafen.“
* **§ 28 Abs 3**: „Wenn es sich bei Übertretungen nach Abs. 1 Z 15 bis 18 um schwerwiegende, wiederholte oder systematische Übertretungen oder eine Kombination davon handelt, beträgt die Geldstrafe bis zum Zweifachen der infolge der Übertretung erzielten Gewinne, soweit sich diese beziffern lassen. Lassen sich diese nicht beziffern, beträgt die Geldstrafe bis zu € 1.000.000,- …“
* **§ 28 Abs 10**: „Der Versuch ist strafbar.“

## Lesarten

* **Ersetzung.** § 28 Abs 3 sagt „beträgt die Geldstrafe bis …“ und setzt damit einen eigenen Höchstbetrag für die Übertretungen
  Z 15 bis 18. Lesart A (im Modell `schwerGeldstrafeLesartA`): dieser Betrag ersetzt den Höchstbetrag des Abs 2. Dann ist bei einem Gewinn
  von 1 000 Euro die Höchststrafe 2 000 Euro, und bei einem Gewinn von 50 000 Euro sind es 100 000 Euro. Lesart B: der Höchstbetrag des
  Abs 2 (20 000 Euro) bleibt daneben als Obergrenze, dann wären es bei 50 000 Euro Gewinn nur 20 000 Euro. Bei beziffertem Gewinn unterscheiden sich
  A und B erst ab mehr als 10 000 Euro (ohne bezifferbaren Gewinn immer: 1 000 000 gegen 20 000 Euro). Lesart B würde den Betrag von einer Million Euro
  wirkungslos machen (der Höchstbetrag des Abs 2 ist immer niedriger), das spricht für A, beweist es aber nicht. Das Gesetz
  entscheidet die Frage nicht; deshalb `offen`. Das Modell rechnet nur mit Lesart A.
* **Schwere.** Ob eine Übertretung ‚schwerwiegend, wiederholt oder systematisch‘ ist, ist eine Wertung und keine Tatsache.
  Das Modell nimmt sie nicht als Bool, sondern trennt die Höchstbeträge nach den Fällen (`schwerGeldstrafeLesartA`), die Wertung
  bleibt beim Aufrufer.
* **Gewinn.** ‚Erzielte Gewinne, soweit sich diese beziffern lassen‘: Das Modell nimmt den Gewinn als `Option Nat` an (`none`: nicht bezifferbar).

## Geltungsbeginn

Die Fassung des § 28 gilt nach dem RIS-Fassungsdatum seit dem 1. August 2020 (LNO40049333). Vorher galt der Vorläufer, das Gesetz über die Tätigkeit der Totalisateure und Buchmacher (LGBl. 7030); seine Strafen sind nicht geprüft.
Die Übergangsbestimmung des § 31 (18 Monate für Berechtigungen nach dem Totalisatorengesetz, Verfahren ab Inkrafttreten) ist nicht modelliert;
für Verfahren aus der Übergangszeit macht das Modell keine Aussage. `schwerGeldstrafeLesartAAm` gibt vor dem Stichtag `none`.

## Befunde

* **Lesart A ergibt bei 100 Euro Gewinn 200 Euro Höchstbetrag, bei 50 000 Euro Gewinn 100 000 Euro.** Bei beziffertem
  Gewinn unterscheiden sich A und B erst oberhalb von 10 000 Euro. Die Entscheidung zwischen ihnen ist im Code nicht getroffen: die Funktion
  heißt `schwerGeldstrafeLesartA` und zeigt Lesart A, der Kopf nennt B.
* **Lesart C** (nicht im Code): die Höchststrafe ist das Größere aus 20 000 Euro und dem Zweifachen des Gewinns. Auch sie ist `offen`; sie weicht nur unter 10 000 Euro von A ab.
* Die datierte Funktion `schwerGeldstrafeLesartAAm` und `schwerGeldstrafeLesartA` setzen Lesart A; Lesart C ist nur im Text genannt.
* Ohne schwere Übertretung gilt nur der Betrag des Abs 2 (20 000 Euro).

## Nicht modelliert

* § 28 Abs 1 Z 2 bis 14 und 19 bis 23 (Anzeigepflichten, Wettbuch, Wettterminals, Geldwäsche-Pflichten): Tatbestände, deren Ausgang
  in die Bewilligungs- und Sorgfaltsmodule gehört; hier nur der Höchstbetrag.
* § 28 Abs 4 und 5 (Verantwortung juristischer Personen, Überwachungspflicht): Zurechnung, nicht modelliert.
* § 28 Abs 6 (Mitteilung an das Landesabgabenamt): Verwaltungsregel, nicht modelliert.
* § 28 Abs 7 und 8 (Untersagung, Veröffentlichung für fünf Jahre): Rechtsfolgen neben der Strafe; nicht modelliert.
* § 28 Abs 11 (Verfall von Wettterminals nach § 17 VStG): nicht modelliert.
* Ersatzfreiheitsstrafen (vier Wochen, sechs Wochen bei Abs 3): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 NÖ Wettgesetz | `lesarten_AB_verschieden`

namespace AustrianLawLean.NOeWettG

open AustrianLawLean.Grundlagen

/-- Höchstbetrag der Geldstrafe nach § 28 Abs 2 in Euro (allgemein). -/
def geldstrafeAllgemein : Nat := 20000

/-- Höchstbetrag nach § 28 Abs 3 in Euro für Übertretungen Z 15 bis 18 bei schwerer Begehung: das Zweifache des beziffert
    erzielten Gewinns, sonst eine Million Euro. Die Ersetzung des Abs 2 ist eine Lesart (siehe Kopf). -/
def schwerGeldstrafeLesartA (gewinn : Option Nat) : Nat :=
  match gewinn with
  | some g => 2 * g
  | none => 1000000

/-- Lesart B: Der Höchstbetrag des Abs 2 (20 000 Euro) bleibt daneben als Obergrenze. -/
def schwerGeldstrafeLesartB (gewinn : Option Nat) : Nat :=
  min (schwerGeldstrafeLesartA gewinn) geldstrafeAllgemein

/-- Die Lesarten A und B ergeben bei 50 000 Euro Gewinn verschiedene Höchstbeträge. -/
theorem lesarten_AB_verschieden :
    schwerGeldstrafeLesartA (some 50000) = 100000 ∧ schwerGeldstrafeLesartB (some 50000) = 20000 := by decide

/-- § 28 gilt nach dem RIS-Fassungsdatum ab dem 1. August 2020 (LNO40049333). Vor diesem Tag gilt dieses Gesetz nicht
    (der Vorläufer, LGBl. 7030, ist nicht geprüft); das Modell gibt dann keinen Höchstbetrag an. -/
def fassungAb : Datum := { jahr := 2020, monat := 8, tag := 1 }

/-- Höchstbetrag nach § 28 Abs 3 in Lesart A am Tag `stichtag`; `none` vor dem 1. August 2020. -/
def schwerGeldstrafeLesartAAm (stichtag : Datum) (gewinn : Option Nat) : Option Nat :=
  if Datum.lt stichtag fassungAb then none else some (schwerGeldstrafeLesartA gewinn)

/-- Höchstbetrag nach § 28 Abs 2 am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung. -/
def geldstrafeAllgemeinAm (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag fassungAb then none else some geldstrafeAllgemein

example : geldstrafeAllgemeinAm ⟨2020, 7, 31⟩ = none ∧ geldstrafeAllgemeinAm ⟨2020, 8, 1⟩ = some 20000 := by decide

/-! ## Sätze und Beispiele -/

/-- Beispiel Stichtag: vor dem 1. August 2020 keine Aussage, danach Lesart A. -/
example : schwerGeldstrafeLesartAAm { jahr := 2020, monat := 7, tag := 31 } (some 100) = none := by decide
example : schwerGeldstrafeLesartAAm { jahr := 2020, monat := 8, tag := 1 } (some 100) = some 200 := by decide

/-- Beispiel: Allgemeiner Höchstbetrag 20 000 Euro. -/
example : geldstrafeAllgemein = 20000 := by decide

/-- Beispiel Lesart A: bei einem Gewinn von 100 Euro beträgt die Höchststrafe nach Abs 3 200 Euro. Bei einem Gewinn
    von 50 000 Euro (Lesart A) 100 000 Euro, über dem Betrag des Abs 2. -/
example : schwerGeldstrafeLesartA (some 50000) = 100000 := by decide
example : schwerGeldstrafeLesartA (some 100) = 200 := by decide
example : schwerGeldstrafeLesartA (some 100) < geldstrafeAllgemein := by decide

/-- Beispiel: nicht bezifferbarer Gewinn, schwere Übertretung: eine Million Euro. -/
example : schwerGeldstrafeLesartA none = 1000000 := by decide

end AustrianLawLean.NOeWettG
