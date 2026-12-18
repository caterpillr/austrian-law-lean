/-!
# Steiermärkisches Ortsbildgesetz 1977: Strafbestimmungen (§ 18)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000161, Abruf am 16. Dezember 2026; § 18 mit der
Dokumentnummer `LST40013485` (Anmerkung im RIS: Fassung LGBl. Nr. 73/1998, 71/2001, 87/2013).

Zitat § 18 Abs 1 (Auszug, wörtlich): „Zuwiderhandlungen gegen die in § 3 Abs. 1 und 2 und den §§ 5, 6, 7 und
8 Abs. 2 enthaltenen Bestimmungen sowie Zuwiderhandlungen gegen auf Grund dieses Gesetzes erlassene
Verordnungen, Bescheide und Erkenntnisse und in Bescheiden und Erkenntnissen enthaltene Anordnungen und
erteilte Auflagen stellen eine Verwaltungsübertretung dar und sind von der Bezirksverwaltungsbehörde mit
Geldstrafen bis zu 7 267 Euro zu bestrafen.“

Zitat § 18 Abs 2 (wörtlich): „Wer den in den § 4 Abs. 2, § 11 Abs. 5 und § 12 Abs. 4 aufgestellten Geboten
zuwiderhandelt, begeht eine Verwaltungsübertretung und ist hierfür mit Geldstrafe bis zu 727 Euro zu
bestrafen.“

Zitat § 18 Abs 3 (wörtlich): „Die Geldstrafen fließen der Gemeinde zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Modell:** Zwei Arten von Verstößen: die Zuwiderhandlung gegen ein Verbot oder eine Anordnung (Abs 1, bis
7 267 Euro) und die Nichtbefolgung eines Gebots aus § 4 Abs 2, § 11 Abs 5 oder § 12 Abs 4 (Abs 2, bis 727 Euro).
Abs 1 nennt die Behörde (Bezirksverwaltungsbehörde), Abs 2 nicht ausdrücklich. Eine Ersatzfreiheitsstrafe
nennt das Gesetz nicht; das Gesetz sagt dazu nichts (das VStG ist nicht gelesen und nicht modelliert) (`none`).
Abs 1 verlangt, dass die Höhe nach der Schwere festgesetzt wird; das Modell gibt nur die Obergrenze an.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Ortsbild" --gericht Vwgh` und `--gericht Lvwg` (je 0 Treffer). Keine Rechtssätze
zitiert.

## Befunde

* **Ein Gebot ohne Bescheid ist geringer bedroht als die Zuwiderhandlung (`gebot_geringer`):** Die Obergrenze
  von 727 Euro liegt unter der von 7 267 Euro. Das gilt für das Gebot des § 4 Abs 2, § 11 Abs 5 oder § 12 Abs 4
  als solches. Wird dasselbe Gebot in einem Bescheid angeordnet und nicht befolgt, kommt Abs 1 („in Bescheiden und Erkenntnissen
  enthaltene Anordnungen“) in Betracht; das Gesetz regelt das Verhältnis beider Absätze nicht ausdrücklich. Das
  Modell nennt diese Konkurrenz nicht; `gebot_geringer` ist eine Aussage über den Verstoß ohne Bescheid.
  Es ist eine Aussage über die Strafdrohung, nicht über die verhängte Strafe.

## Nicht modelliert

* Die Bemessung der Strafe nach Schwere und Beeinträchtigung (§ 18 Abs 1 Satz 2).
* Die Pflichten der §§ 3, 4, 5, 6, 7, 8, 11 und 12, gegen die verstoßen wird: sie werden benannt, nicht geprüft.
* Die Konkurrenz von Abs 1 und Abs 2 bei einem Gebot in einem Bescheid (siehe oben).
* § 18 Abs 3 (Die Geldstrafen fließen der Gemeinde zu).
-/

-- Modultabelle: § 18 Ortsbildgesetz 1977 (Steiermark) | `gebot_geringer`, `obergrenzen_wortlaut`, `ersatz_nicht_geregelt`

namespace AustrianLawLean.StmkOBG.Strafen

/-- Die beiden Arten von Verstößen des § 18. -/
inductive Verstoss where
  /-- Abs 1: Zuwiderhandlung gegen §§ 3 Abs 1 und 2, 5, 6, 7, 8 Abs 2, gegen Verordnungen, Bescheide, Erkenntnisse
      und die darin enthaltenen Anordnungen und Auflagen. -/
  | zuwiderhandlung
  /-- Abs 2: Zuwiderhandlung gegen ein Gebot nach § 4 Abs 2, § 11 Abs 5 oder § 12 Abs 4. -/
  | gebot
  deriving DecidableEq, Repr

/-- Geldstrafe in Euro (Obergrenze): Abs 1 „bis zu 7 267 Euro“, Abs 2 „bis zu 727 Euro“. -/
def geldstrafeBis : Verstoss → Nat
  | .zuwiderhandlung => 7267
  | .gebot => 727

/-- Ersatzfreiheitsstrafe: nicht im Landesgesetz genannt (`none`). -/
def ersatzfreiheitsstrafe : Verstoss → Option Nat
  | _ => none

/-- **Satz:** Ein Gebot ohne Bescheid ist geringer bedroht als eine Zuwiderhandlung. -/
theorem gebot_geringer : geldstrafeBis .gebot < geldstrafeBis .zuwiderhandlung := by
  decide

/-- **Satz:** Die Obergrenzen sind genau die im Gesetz genannten Beträge. -/
theorem obergrenzen_wortlaut :
    geldstrafeBis .zuwiderhandlung = 7267 ∧ geldstrafeBis .gebot = 727 := by
  decide

/-- **Satz:** Für keinen Verstoß nennt das Landesgesetz eine Ersatzfreiheitsstrafe. -/
theorem ersatz_nicht_geregelt (v : Verstoss) : ersatzfreiheitsstrafe v = none := by
  cases v <;> rfl

/-- Beispiel: Ein Bescheid mit Auflage, der nicht befolgt wird, ist eine Zuwiderhandlung (bis 7 267 Euro). -/
example : geldstrafeBis .zuwiderhandlung = 7267 := rfl

/-- Beispiel: Wer das Gebot des § 4 Abs 2 ohne Bescheid nicht befolgt, ist mit bis zu 727 Euro bedroht. -/
example : geldstrafeBis .gebot = 727 := rfl

end AustrianLawLean.StmkOBG.Strafen
