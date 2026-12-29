import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburg: Wettunternehmergesetz, Strafrahmen des § 34 Abs 2

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001086, geltende Fassung am 29. Dezember 2026.
Dokumentnummer: § 34 LSB40027235 (ab 1. Mai 2023). Die Fassung davor (2. August 2019 bis 30. April 2023) ist nicht
Wortlaut-geprüft; für Taten davor gibt das Modell `offen` aus.

Zitate (wörtlich, gekürzt mit …):
* **§ 34 Abs 2 Z 1** (LSB40027235): „in den Fällen des Abs 1 Z 1 bis 7, 9 bis 12 mit einer Geldstrafe von mindestens 5.000 € und
  höchstens 25.000 € und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu fünf Wochen;“
* **§ 34 Abs 2 Z 2** (LSB40027235): „im Fall des Abs 1 Z 8 mit einer Geldstrafe von mindestens 500 € und höchstens 25.000 €“
* **§ 34 Abs 2 Z 3** (LSB40027235): „in den Fällen des Abs 1 Z 13, 14, 15 und 16 a) mit einer Geldstrafe von mindestens 20.000 € und
  höchstens 50.000 € … oder b) im Fall besonders schwerwiegender, wiederholter oder systematischer Verstöße oder einer Kombination davon
  gegen die Bestimmungen der §§ 24c bis 24h und die §§ 24l, 24n sowie 24o mit einer Geldstrafe von mindestens 500.000 € und höchstens
  in der zweifachen Höhe der infolge des Verstoßes erzielten Gewinne, soweit sich diese beziffern lassen, ansonsten höchstens 1 Million Euro“
* **§ 34 Abs 2 Z 4** (LSB40027235): „im Fall des Abs 1 Z 17 mit einer Geldstrafe bis zu 5.000 €“
* **§ 34 Abs 1 Z 15** (LSB40027235): „es unterlässt, gemäß § 24i Abs 1 oder § 24m Abs 2 mit der Geldwäschemeldestelle zusammenzuarbeiten;“

## Lesarten

* **Z 3 lit b, Liste der Bestimmungen.** Die Höchstgrenze der Lit b gilt nur für Verstöße gegen §§ 24c bis 24h, 24l, 24n und 24o.
  § 24i und § 24m (Z 15) stehen nicht darin. Für sie gilt lit a, auch bei schwerem Verstoß. Das Modell nimmt die Eingabe
  `inListe` (Verstoß gegen eine der genannten Bestimmungen) an.
* **Z 3 lit b, Gewinne.** „höchstens in der zweifachen Höhe der … Gewinne, soweit sich diese beziffern lassen“ und „mindestens
  500.000 €“ ergeben bei einem bezifferten Gewinn unter 250.000 Euro keinen Rahmen. Das Modell gibt dann `widerspruch` aus und
  rechnet nicht zu Gunsten einer Seite. Ist der Gewinn nicht beziffert, gilt die Obergrenze von 1 Million Euro.
* **Z 3 lit a und b, „oder“.** Lit b gilt nur, wenn die Voraussetzungen von lit b vorliegen; sonst gilt lit a.
* **Z 1 bis 4, Geldstrafe bis zur Obergrenze.** Die Ersatzfreiheitsstrafe nach dem VStG ist nicht Teil des Rahmens.
* **Tatzeit.** Die Grenzen gelten für Taten ab 1. Mai 2023; für frühere Taten gibt das Modell `offen` aus.

## Geltungsbeginn

§ 34 Abs 2 gilt in der Fassung ab 1. Mai 2023 (LSB40027235). Für Taten vor diesem Tag hat das Modell den früheren Wortlaut
nicht geprüft, auch wenn die Beträge gleich geblieben sein könnten.

## Befunde

* **Eine Geldstrafe von 500 000 Euro wegen Geldwäsche gibt es nur bei Verstößen gegen die genannten Bestimmungen und bei besonderer
  Schwere.** Ein Verstoß gegen § 24i oder § 24m (Z 15) ist mit 20 000 bis 50 000 Euro zu bestrafen, auch bei systematischem
  Vorgehen (Z 3 lit a; diese Bestimmungen stehen nicht in der Liste der lit b).
* **Die Obergrenze nach dem Gewinn ist ein Deckel, kein Mindestbetrag.** Bei einem Gewinn von 300 000 Euro ist der Rahmen
  500 000 bis 600 000 Euro. Bei 200 000 Euro gibt es keinen Rahmen, der dem Wortlaut gerecht wird.

## Rechtsprechung

* VwGH, Ra 2024/02/0017, ECLI:AT:VWGH:2025:RA2024020017.L02 (8. Oktober 2025, § 18 und § 34 Abs 1 Z 12 in der Fassung 2019/047):
  Die Bestellung einer verantwortlichen Person bewirkt mangels anderer gesetzlicher Anordnung keinen Wechsel der verwaltungsstrafrechtlichen
  Verantwortlichkeit; der Wettunternehmer trägt die Kontroll- und Überwachungspflichten weiter. Das Modell verlangt daher für Z 12 keine
  Eingabe zur Bestellung. Diese Auslegung ist eine Rechtsprechung zu § 18, nicht zu § 34 Abs 2 selbst.
* VwGH, Ra 2024/02/0240, ECLI:AT:VWGH:2025:RA2024020240.L04 (27. November 2025): Z 9 (Meldung der Inbetriebnahme eines
  Wettterminals) und Z 12 in Verbindung mit § 20 Abs 2 Z 1 (Wettterminal, das ohne Wettkundenkarte oder biometrisches Verfahren
  in Betrieb genommen werden kann) sind zwei verschiedene Übertretungen, die jeweils andere Verhaltensweisen bestrafen. Der Rechtssatz sagt nichts über die Höhe; beide liegen im Rahmen des § 34 Abs 2 Z 1.
  Daraus folgt nur, dass Z 9 und Z 12 nicht zusammengefasst werden dürfen.
* Suche im Zwischenspeicher (Stand 29. Dezember 2026, 5 Vwgh-Treffer zu ‚WettunternehmerG Slbg 2017‘, 1 Lvwg): keine Entscheidung zur
  Höhe der Geldstrafen nach Z 3 lit b.

## Nicht modelliert

* § 34 Abs 1 (die einzelnen Verwaltungsübertretungen): nur ihre Einordnung in die Strafrahmen (`Tat`), nicht ihre Tatbestände.
* § 34 Abs 2 Z 3 lit b, „besonders schwerwiegender, wiederholter oder systematischer Verstöße“: Eingabe `schwer`, nicht geprüft.
* § 34 Abs 3 (Versuch ist strafbar): der Strafrahmen gilt auch für den Versuch; nicht gesondert modelliert.
* § 34 Abs 4 und 5 (Einziehung von Wettterminals, Verfall): nicht modelliert.
* § 34a bis § 34e (Sonderbestimmungen für das Strafverfahren, Verbandsverantwortlichkeit, Schadenersatz): nicht modelliert.
* Ersatzfreiheitsstrafen (Dauer nach Z 1 bis 3): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 34 Abs 2 S.WuG | `slbg_strafe_b_nur_fuer_liste`, `slbg_strafe_z3_lit_b_widerspruch`

namespace AustrianLawLean.SlbgWettUG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

/-- Fassung des § 34 seit 1. Mai 2023 (LSB40027235). Taten davor sind nicht Wortlaut-geprüft. -/
def fassung34Beginn : Datum := ⟨2023, 5, 1⟩

/-- Tatbestandsgruppen des § 34 Abs 2 (Einordnung in die Strafrahmen). -/
inductive Tat where
  /-- Abs 1 Z 1 bis 7, 9 bis 12 (Strafrahmen Z 1). -/
  | grundtat
  /-- Abs 1 Z 8 (nicht auf seine Person ausgestellte Wettkundenkarte; Strafrahmen Z 2). -/
  | kartenFremd
  /-- Abs 1 Z 13 bis 16 (Geldwäsche und Terrorismusfinanzierung; Strafrahmen Z 3). -/
  | geldwaesche
  /-- Abs 1 Z 17 (sonstige Gebote und Verbote; Strafrahmen Z 4). -/
  | sonstigesGebot

/-- Antwort auf die Frage nach dem Strafrahmen. `rahmen` gibt Mindest- und Höchstbetrag in Euro, `hoechstens` nur den
Höchstbetrag. `offen`: die Eingaben lassen den Rahmen nicht fest. `widerspruch`: Deckel und Mindestbetrag schließen einander aus. -/
inductive Antwort where
  | rahmen (mindestEuro hoechstEuro : Nat)
  | hoechstens (hoechstEuro : Nat)
  | offen
  | widerspruch
  deriving DecidableEq, Repr

/-- Rahmen der Lit b nach § 34 Abs 2 Z 3 (Mindestbetrag 500 000 Euro, Obergrenze das Zweifache des bezifferten Gewinns,
sonst 1 Million Euro). Ein bezifferter Gewinn, dessen Doppeltes unter dem Mindestbetrag liegt, ergibt `widerspruch`. -/
def bRahmen (gewinnEuro : Option Nat) : Antwort :=
  match gewinnEuro with
  | none => .rahmen 500000 1000000
  | some g => if 500000 ≤ 2 * g then .rahmen 500000 (2 * g) else .widerspruch

/-- Geldwäsche nach § 34 Abs 2 Z 3: lit b nur, wenn der Verstoß gegen eine der genannten Bestimmungen geht (`inListe`)
und er besonders schwer ist (`schwer`). Sonst lit a. Unbekannt bleibt der Rahmen, wenn eine der beiden Eingaben offen ist
und lit b dadurch möglich bleibt. -/
def geldwaescheRahmen (inListe schwer : Wertung) (gewinnEuro : Option Nat) : Antwort :=
  match inListe, schwer with
  | _, .nein => .rahmen 20000 50000
  | .nein, _ => .rahmen 20000 50000
  | .ja, .ja => bRahmen gewinnEuro
  | _, _ => .offen

/-- Strafrahmen nach § 34 Abs 2 für eine Tat zu einem Zeitpunkt. Vor dem Geltungsbeginn der Fassung: `offen`. -/
def strafrahmen (stichtag : Datum) (tat : Tat) (inListe schwer : Wertung) (gewinnEuro : Option Nat) : Antwort :=
  if Datum.lt stichtag fassung34Beginn then .offen
  else match tat with
    | .grundtat => .rahmen 5000 25000
    | .kartenFremd => .rahmen 500 25000
    | .geldwaesche => geldwaescheRahmen inListe schwer gewinnEuro
    | .sonstigesGebot => .hoechstens 5000

/-- Grundtatbestände (Z 1 bis 7, 9 bis 12) haben 5 000 bis 25 000 Euro, unabhängig von den Geldwäsche-Eingaben. -/
theorem slbg_strafe_grundtat_rahmen :
    strafrahmen ⟨2024, 1, 1⟩ .grundtat .nein .nein none = .rahmen 5000 25000 := by
  decide

/-- Vor dem 1. Mai 2023 begangene Taten: `offen`, auch wenn die übrigen Eingaben feststehen. -/
theorem slbg_strafe_vor_fassung_offen :
    strafrahmen ⟨2023, 4, 30⟩ .grundtat .nein .nein none = .offen := by
  decide

/-- Lit b gilt nicht für Verstöße gegen eine Bestimmung außerhalb der Liste (etwa § 24i, Z 15), auch bei besonderer
Schwere: dort gilt lit a. -/
theorem slbg_strafe_b_nur_fuer_liste :
    strafrahmen ⟨2024, 1, 1⟩ .geldwaesche .nein .ja (some 300000) = .rahmen 20000 50000 := by
  decide

/-- Lit b: der Rahmen ist 500 000 bis zum Doppelten des bezifferten Gewinns (300 000 Euro: 600 000 Euro). Bei einem Gewinn
von 200 000 Euro ist der Rahmen widersprüchlich (das Doppelte läge unter dem Mindestbetrag). -/
theorem slbg_strafe_z3_lit_b_widerspruch :
    strafrahmen ⟨2024, 1, 1⟩ .geldwaesche .ja .ja (some 300000) = .rahmen 500000 600000 ∧
    strafrahmen ⟨2024, 1, 1⟩ .geldwaesche .ja .ja (some 200000) = .widerspruch := by
  decide

/-- Ohne bezifferten Gewinn gilt die Obergrenze von 1 Million Euro. -/
example : strafrahmen ⟨2024, 1, 1⟩ .geldwaesche .ja .ja none = .rahmen 500000 1000000 := by
  decide

/-- Ob lit b greift, ist offen, solange die Liste offen ist: der Rahmen bleibt offen. -/
example : strafrahmen ⟨2024, 1, 1⟩ .geldwaesche .offen .ja (some 300000) = .offen := by
  decide

end AustrianLawLean.SlbgWettUG
