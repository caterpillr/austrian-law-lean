import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Bienenzuchtgesetz (NOeBZG): Strafen und Verwaltungsübertretungen (§ 12)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 31. Dezember 2026 (Gesetzesnummer `20000612`). Dokumentnummern:
§ 12 `LNO40082344` (in Kraft seit 1. Jänner 2026; Fassung bis 31. Dezember 2025: `LNO40004733`), § 14 Abs 2 `LNO40082346`.

Fassung: § 12 (`LNO40082344`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Fassung: § 14 (`LNO40082346`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Zitate (wörtlich, Fassung vom 31. Dezember 2026):
* **§ 12 Abs 1:** „Wenn die Tat nicht den Tatbestand einer strafbaren Handlung bildet, die in die Zuständigkeit der Gerichte fällt,
  begeht eine Verwaltungsübertretung, wer …“
* **§ 12 Abs 1 Z 6:** „(entfällt durch LGBl. Nr. 104/2025)“ (früher: die Wanderkarte nicht mit sich führt oder diese nicht vorweist).
* **§ 12 Abs 2:** „Übertretungen gemäß Abs. 1 werden mit Geldstrafen bis zu € 2.500,– bestraft.“
* **§ 12 Abs 3:** „Auch der Versuch einer Verwaltungsübertretung ist strafbar.“
* **§ 14 Abs 2:** „§§ 6, 8 Abs. 1, 8 Abs. 2, 12 Abs. 1 Z 8 und 13 Abs. 2 in der Fassung des Landesgesetzes LGBl. Nr. 104/2025 treten
  am 1. Jänner 2026 in Kraft. Gleichzeitig tritt § 12 Abs. 1 Z 6 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wortlaut im Zwischenspeicher:
`.ris-cache/LNO40082344.txt`, `.ris-cache/LNO40004733.txt` (Fassung bis 2025), `.ris-cache/LNO40082346.txt`.

**Annahmen (Lesarten):**
(1) Die Höchststrafe von 2 500 Euro gilt für jede Übertretung nach Abs 1 (Geldstrafe bis zu; die Betragsgrenze ist in Cent
eingegeben, 250 000 Cent). Geprüft wird nur diese Obergrenze; die Mindeststrafe nach dem VStG ist nicht modelliert.
(2) Für Taten vor dem 1. Jänner 2026 gilt die Wanderkarte-Übertretung (Z 6 alt) nur bei Einhaltung von § 1 Abs 2 VStG
(mildere spätere Rechtslage). Das Modell antwortet dafür `none` und nicht „strafbar“ und nicht „straflos“, denn die Frage hängt von
dem Zeitpunkt der Bestrafung ab, der nicht eingegeben wird.
(3) Der Versuch ist strafbar (Abs 3), aber das Modell rechnet nicht, welcher Tatbestand versucht wurde.
(4) Der Verfall nach § 12 Abs 4 („bei Vorliegen erschwerender Umstände“) ist eine Wertung und nicht modelliert.

## Geltungsbeginn

§ 12 in der Fassung des LGBl. Nr. 104/2025 gilt seit 1. Jänner 2026; Abs 2 und 3 sind gleich geblieben. Z 6 ist seit diesem Tag
aufgehoben (§ 14 Abs 2). Für Taten vor 2026 antwortet das Modell für Z 6 mit `none` (Kopf, Lesart 2); die übrigen Tatbestände
der Fassung bis 2025 sind hier nicht gerechnet.

## Rechtsprechung

Volltextsuche im RIS am 31. Dezember 2026 (LVwG, VwGH, VfGH, Justiz; Suchworte ‚Wanderbienenstand‘, ‚Bienenzuchtgesetz‘,
‚Belegstelle UND Bienen‘): zu § 12 nur LVwG NÖ 11. November 2025,
LVwG-S-235/001-2025 (§ 5 und § 12 Abs 1 Z 4; dieser Tatbestand ist nicht modelliert).

## Befunde

* Die Obergrenze von 2 500 Euro (`noe_beispiel_hoechststrafe`) stand schon in der Fassung bis 2025 (`LNO40004733`).
* Die Wanderkarte-Übertretung ist seit 2026 aufgehoben; für Taten davor bleibt die Frage offen (`noe_beispiel_wanderkarte`).

## Nicht modelliert

* § 12 Abs 1 Z 1 bis 5 und 7 bis 17: die Tatbestände sind nur als Verweise geführt; ihre Voraussetzungen stehen in den Modulen
  `NOeBZG/Abstand`, `NOeBZG/Wanderung`, `NOeBZG/Schutzgebiet`.
* § 13 (Zuständigkeit).
* § 12 Abs 4 (Verfall bei erschwerenden Umständen): Wertung.
* § 12 Abs 1 Z 8 alt: die Alternative ‚ohne im Besitz einer Wanderkarte‘ (Fassung bis 2025) ist nicht modelliert; die Fassung ab 2026 ist allein dargestellt.

@nicht-modelliert 20000612/p14@LNO40082346/abs1: Außerkrafttreten des früheren Gesetzes, ohne eigene Rechtsfolge
@nicht-modelliert 20000612/p14@LNO40082346/abs2/satz1: Inkrafttreten der geänderten Bestimmungen; die Stichtage stehen in den jeweiligen Funktionen
@nicht-modelliert 20000612/p12/abs1/satz1: Vorrang der gerichtlichen Strafbarkeit; ob die Tat eine gerichtlich strafbare Handlung bildet, ist nicht geprüft
@nicht-modelliert 20000612/p12/abs1/z1: Abstand nicht eingehalten (§§ 2 und 7); Folge Geldstrafe bis 2 500 Euro (Abs 2), Tatbestand in `NOeBZG.Abstand`
@nicht-modelliert 20000612/p12/abs1/z2-5: Kennzeichnung, Räuberei, Aufbewahrung und Transport (§§ 3 bis 5); Geldstrafe bis 2 500 Euro, Tatbestände nicht gerechnet
@nicht-modelliert 20000612/p12/abs1/z7-8: unterlassene Meldung oder Aufstellung trotz Untersagung; Geldstrafe bis 2 500 Euro, Tatbestand in `NOeBZG.Wanderung`
@nicht-modelliert 20000612/p12/abs1/z9-11: Belegstelle ohne Bewilligung, Meldung von Änderungen, zu wenige Vatervölker; Geldstrafe bis 2 500 Euro, Tatbestand teils in `NOeBZG.Schutzgebiet`
@nicht-modelliert 20000612/p12/abs1/z12-16: Verstöße gegen das Schutzgebiet (§ 10 Abs 4 bis 7); Geldstrafe bis 2 500 Euro
@nicht-modelliert 20000612/p12/abs1/z17: Verstoß gegen die Verordnung nach § 11; Geldstrafe bis 2 500 Euro, Verordnung nicht modelliert
@nicht-modelliert 20000612/p12/abs3: Versuch ist strafbar; welcher Versuch vorliegt, ist nicht eingegeben
@nicht-modelliert 20000612/p12/abs4: Verfall bei erschwerenden Umständen (‚können‘, Wertung)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 NÖ Bienenzuchtgesetz, Strafbestimmungen | `noe_beispiel_hoechststrafe`, `noe_beispiel_wanderkarte`

namespace AustrianLawLean.NOeBZG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Fassung des LGBl. Nr. 104/2025 gilt seit 1. Jänner 2026 (Stichtag für § 12 Abs 1 Z 6, § 14 Abs 2). -/
def stichtag2026 : Datum := ⟨2026, 1, 1⟩

/-- § 12 Abs 2: Die Geldstrafe ist höchstens 2 500 Euro, in Cent.

@key 20000612/p12/abs2 -/
def hoechststrafeCent : Nat := 250000

/-- § 12 Abs 2: Hält die Geldstrafe von `betragCent` Cent die Obergrenze ein? Die Mindeststrafe nach dem VStG ist nicht geprüft. -/
def strafeImHoechstmass (betragCent : Nat) : Bool :=
  decide (betragCent ≤ hoechststrafeCent)

/-- Nicht-Leerheit: 2 500 Euro sind zulässig, 2 500,01 Euro nicht. -/
theorem noe_beispiel_hoechststrafe :
    strafeImHoechstmass 250000 = true ∧ strafeImHoechstmass 250001 = false := by
  decide

/-- § 12 Abs 1 Z 6 (Wanderkarte) ist seit 1. Jänner 2026 aufgehoben (§ 14 Abs 2). Für eine Tat ab diesem Tag gibt es diese
    Übertretung nicht: `some false` (der Tatbestand fehlt). Für Taten davor `none` (Lesart Nr. 2).

@key 20000612/p12/abs1/z6
@key 20000612/p14@LNO40082346/abs2/satz2 -/
def wanderkarteUebertretung (tat : Datum) : Option Bool :=
  if tat.jahr < 2000 || tat.toTag < stichtag2026.toTag then none else some false

/-- Nicht-Leerheit: am letzten Tag des alten Rechts `none`, am ersten Tag des neuen Rechts `some false`. -/
theorem noe_beispiel_wanderkarte :
    wanderkarteUebertretung ⟨2025, 12, 31⟩ = none ∧ wanderkarteUebertretung ⟨2026, 1, 1⟩ = some false := by
  decide +kernel

end AustrianLawLean.NOeBZG.Strafen
