/-!
# Kärntner Ortsbildpflegegesetz 1990 (K-OBG): Strafbestimmungen (§ 15)

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000128, Abruf am 16. Dezember 2026; § 15 mit der
Dokumentnummer `LKT40009806` (Abruf vom 16. Dezember 2026; das Datum der Fassung von § 15 ist nicht gesondert
geprüft).

Zitat § 15 Abs 1 (Auszug, wörtlich): „Eine Verwaltungsübertretung begeht, wer a) die Bestimmungen des § 4
Abs. 1 übertritt; b) bewilligungspflichtige Maßnahmen gemäß § 6 Abs. 1 ohne Bewilligung oder abweichend von
dieser errichtet oder ändert; c) gemäß § 6 Abs. 1 bewilligte Anlagen nach Ablauf der Berechtigungsdauer
nicht beseitigt; d) Ankündigungen gemäß § 4 Abs. 3 nicht innerhalb der festgelegten Frist beseitigt; e)
Geschäfts- und Betriebsstättenbezeichnungen (§ 8) anbringt, die das Ortsbild stören oder verunstalten, oder
Aufträge der Behörde gemäß § 8 Abs. 3 nicht erfüllt; f) Einfriedungen (§ 9) oder anzeigepflichtige
Maßnahmen gemäß § 5 Abs. 1 abweichend von der Anzeige oder vor Wirksamkeit der Anzeige ausführt oder
Anordnungen in Bescheiden gemäß § 9 Abs. 7 nicht erfüllt; g) einer Verordnung gemäß § 5 Abs. 3
zuwiderhandelt; h) den Bestimmungen des § 14 Abs. 1 und 3 zuwiderhandelt; i) nicht ortsfeste Plakatständer
gemäß § 7a 1. ohne Anzeige, 2. vor Ablauf der Frist gemäß § 7a Abs. 4 oder ohne die Feststellung der
Behörde, dass der Aufstellung keine Untersagungsgründe entgegenstehen, oder 3. abweichend von der Anzeige
aufstellt.“

Zitat § 15 Abs 2 (wörtlich): „Verwaltungsübertretungen gemäß Abs. 1 sind von der Bezirksverwaltungsbehörde
mit einer Geldstrafe bis zu 5.500 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Modell:** Neun Verstöße (a bis i), alle mit derselben Obergrenze von 5 500 Euro. Eine Ersatzfreiheitsstrafe
nennt das Gesetz nicht (VStG nicht gelesen, nicht modelliert). Anders als in Salzburg gibt es keine Stufen nach Schwere.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Ortsbildpflegegesetz" --gericht Vwgh` (0 Treffer). Keine Rechtssätze zitiert.

## Befunde

* **Eine Obergrenze für alle neun Verstöße (`kaerntenHoechststrafe_einheitlich`):** Anders als bei den
  Stufen in Salzburg macht das Gesetz keinen Unterschied zwischen einer unerlaubten Anlage (lit. b) und einem
  Plakatständer ohne Anzeige (lit. i).

## Nicht modelliert

* § 15 Abs 3 (keine Übertretung des § 14 Abs 3, wenn sich der zur Auskunft Verpflichtete entschlägt, um sich
  nicht selbst zu beschuldigen oder nahe Angehörige nicht zu gefährden): eine Schutzklausel mit
  Tatsachenfragen, nicht modelliert.
* § 15 Abs 4 (Dauer der Verwaltungsübertretung bis zur Beseitigung der Anlage oder Rechtskraft einer
  nachträglichen Bewilligung).
* Übergangsbestimmung Art II Abs 4 des Gesetzes LGBl. Nr. 11/2014: Für vor dem Inkrafttreten verwirklichte
  Straftatbestände nach § 15 Abs 1 lit. b (Plakatständer) bleiben die bisher geltenden Bestimmungen anwendbar. Das
  Modell wendet den heutigen Text auf alle Sachverhalte an; für Altfälle gilt `geldstrafeBis` nicht ohne Weiteres.
* Die Tatbestände selbst (§§ 4, 5, 6, 7a, 8, 9, 14): nur benannt.
-/

-- Modultabelle: § 15 K-OBG (Kärnten) | `kaerntenHoechststrafe_einheitlich`, `kaerntenErsatz_nicht_geregelt`

namespace AustrianLawLean.KtnOBG.Strafen

/-- Die neun Verstöße des § 15 Abs 1 lit. a bis i. -/
inductive Verstoss where
  /-- lit. a: § 4 Abs 1 übertreten. -/
  | a
  /-- lit. b: bewilligungspflichtige Maßnahme nach § 6 Abs 1 ohne oder abweichend von der Bewilligung. -/
  | b
  /-- lit. c: bewilligte Anlage nach Ablauf der Berechtigungsdauer nicht beseitigt. -/
  | c
  /-- lit. d: Ankündigung nach § 4 Abs 3 nicht fristgerecht beseitigt. -/
  | d
  /-- lit. e: Geschäfts- oder Betriebsstättenbezeichnung nach § 8 anbringen, die das Ortsbild stört oder verunstaltet,
      oder Auftrag nach § 8 Abs 3 nicht erfüllen. -/
  | e
  /-- lit. f: Einfriedung (§ 9) oder anzeigepflichtige Maßnahme (§ 5 Abs 1) abweichend von der Anzeige oder vor deren
      Wirksamkeit ausführen, oder Anordnung nach § 9 Abs 7 nicht erfüllen. -/
  | f
  /-- lit. g: Verordnung nach § 5 Abs 3 nicht befolgt. -/
  | g
  /-- lit. h: § 14 Abs 1 oder 3 nicht befolgt. -/
  | h
  /-- lit. i: nicht ortsfester Plakatständer nach § 7a ohne Anzeige, vor Fristablauf ohne die Feststellung, dass keine
      Untersagungsgründe entgegenstehen, oder abweichend von der Anzeige aufstellen. -/
  | i
  deriving DecidableEq, Repr

/-- Geldstrafe in Euro (Obergrenze nach § 15 Abs 2): 5 500 Euro für jeden Verstoß. -/
def geldstrafeBis : Verstoss → Nat
  | _ => 5500

/-- Ersatzfreiheitsstrafe: nicht im Landesgesetz genannt (`none`). -/
def ersatzfreiheitsstrafe : Verstoss → Option Nat
  | _ => none

/-- **Satz:** Alle neun Verstöße haben dieselbe Obergrenze von 5 500 Euro. -/
theorem kaerntenHoechststrafe_einheitlich (v : Verstoss) : geldstrafeBis v = 5500 := by
  cases v <;> rfl

/-- **Satz:** Keine Ersatzfreiheitsstrafe im Landesgesetz. -/
theorem kaerntenErsatz_nicht_geregelt (v : Verstoss) : ersatzfreiheitsstrafe v = none := by
  cases v <;> rfl

/-- Beispiel: Ein Plakatständer ohne Anzeige (lit. i) ist mit bis zu 5 500 Euro bedroht. -/
example : geldstrafeBis .i = 5500 := rfl

/-- Beispiel: Eine Anlage ohne Bewilligung (lit. b) ist mit bis zu 5 500 Euro bedroht. -/
example : geldstrafeBis .b = 5500 := rfl

end AustrianLawLean.KtnOBG.Strafen
