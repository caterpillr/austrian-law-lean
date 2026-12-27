/-!
# Mutterschutzgesetz 1979: Dienst- und Werkswohnung (§ 16)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 16 (`NOR40052570`). § 25 (`NOR40192221`) nimmt die in die Hausgemeinschaft aufgenommenen Hausangestellten aus. § 17 ist
seit 1. 7. 2017 aufgehoben (§ 40 Abs 27).

Zitate:
* **§ 16 MSchG 1979:**
  * § 16: „Vereinbarungen, durch die der Anspruch der Dienstnehmerin auf eine beigestellte Dienst(Werks)wohnung oder sonstige Unterkunft berührt wird, müssen während der Dauer des Kündigungs- und Entlassungsschutzes gemäß §§ 10, 12, 15 Abs. 4, 15a Abs. 4 und 5, 15c Abs. 4, 15d Abs. 5, 15n Abs. 1, um rechtswirksam zu sein, vor Gericht (§ 92 ASGG) nach Rechtsbelehrung der Dienstnehmerin getroffen werden.“
* **§ 25 Satz 1 MSchG:** „Die §§ 7 (Verbot der Sonn- und Feiertagsarbeit) und 16 (Dienst/Werkswohnung) sind nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Annahme:** geltendes Recht. Für vor dem 1. 7. 2004 geborene Kinder gilt die frühere Fassung (§ 40 Abs 16), deren
Schutzzeiten längst abgelaufen sind.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `Justiz` `MuttSchG §16` und `MSchG 1979 §16` (je 0 Treffer), Suchworte
`Mutterschutzgesetz Dienstwohnung` (0 Treffer, Rechtssätze); `VwGH` `MSchG 1979 §16` (0 Treffer).

## Befunde

* **Nur vor Gericht (`mschg_wohnung`):** Eine außergerichtliche Vereinbarung, die die Wohnung betrifft, ist in der
  Schutzzeit unwirksam, auch wenn sie schriftlich ist und die Dienstnehmerin beraten war.

## Nicht modelliert

* Ob und wann der Anspruch auf die Wohnung nach Arbeitsvertrag oder Gesetz sonst endet (§ 16 betrifft Vereinbarungen).
* Welche Zeiten zum Kündigungs- und Entlassungsschutz zählen: Eingabe (§§ 10, 12, 15 Abs 4, 15a Abs 4 und 5, 15c
  Abs 4, 15d Abs 5, 15n Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 MSchG 1979 (Dienstwohnung) | `mschg_wohnung`

set_option autoImplicit false

namespace AustrianLawLean.MSchG.Dienstwohnung16

/-- Was § 16 zu einer Vereinbarung sagt. -/
inductive Wohnung where
  /-- § 25: Hausangestellte in der Hausgemeinschaft; § 16 gilt nicht. -/
  | nichtAnwendbar
  /-- Außerhalb der Schutzzeit oder ohne Einfluss auf den Wohnungsanspruch: § 16 regelt nichts. -/
  | nichtGeregelt
  /-- Rechtsunwirksam. -/
  | unwirksam
  /-- Die Form des § 16 ist erfüllt; über weitere Voraussetzungen sagt § 16 nichts. -/
  | formErfuellt
  deriving DecidableEq, Repr

/-- § 16: Vereinbarungen, die den Anspruch auf die Dienst(Werks)wohnung berühren, brauchen während des
    Schutzes das Gericht (§ 92 ASGG) und die Rechtsbelehrung. -/
def vereinbarungWohnung (inHausgemeinschaft beruehrtAnspruch imSchutz vorGericht belehrt : Bool) : Wohnung :=
  if inHausgemeinschaft then .nichtAnwendbar
  else if !(beruehrtAnspruch && imSchutz) then .nichtGeregelt
  else if vorGericht && belehrt then .formErfuellt
  else .unwirksam

/-- @key 10008464/p16/t1
    Ohne Gericht oder ohne Belehrung unwirksam, außerhalb der Schutzzeit nicht geregelt, im Haushalt nicht
    anwendbar. -/
theorem mschg_wohnung :
    vereinbarungWohnung false true true false true = .unwirksam ∧
    vereinbarungWohnung false true true true false = .unwirksam ∧
    vereinbarungWohnung false true true true true = .formErfuellt ∧
    vereinbarungWohnung false true false false false = .nichtGeregelt ∧
    vereinbarungWohnung false false true false false = .nichtGeregelt ∧
    vereinbarungWohnung true true true false false = .nichtAnwendbar := by decide

end AustrianLawLean.MSchG.Dienstwohnung16
