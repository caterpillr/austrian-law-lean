import AustrianLawLean.AVG.Fristen

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Verwaltungsstrafen (§ 32 BUAG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. BUAG (Gesetzesnummer 10008275), § 32 (`NOR40279658`, seit 1. August 2026); Vorfassung `NOR40232201` (Fassung am 1. Jänner 2025).

Zitate:
* **§ 32 Abs 1 BUAG:** „ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 1 000 Euro bis 10 000 Euro, im Wiederholungsfall von 2 000 Euro bis 20 000 Euro zu bestrafen. Zuwiderhandlungen gegen die durch Z 1 und 3 erfassten Verpflichtungen sind hinsichtlich jedes davon betroffenen Arbeitnehmers gesondert als Verwaltungsübertretung zu bestrafen.“
* **§ 32 Abs 4 BUAG:** „Verwaltungsübertretungen nach Abs. 1 und 2 sind nur dann strafbar, sofern die jeweilige Tat nicht den Tatbestand einer Verwaltungsübertretung nach den §§ 26 bis 29 LSD-BG bildet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Beträge und die Zählung je Arbeitnehmer in der modellierten Form gelten seit 1. Jänner 2017 (§ 40 Abs 32), davor `none`. Die 2026 erweiterte Z 2 des Abs 2 (Ablichtungen und weitere Unterlagen nach § 23a) ist nur auf Sachverhalte nach dem 1. September 2026 anzuwenden (§ 40 Abs 51); für frühere Tattage gibt `strafrahmen` bei `.weitereUnterlagen` `none`. Abs 4 nennt die §§ 26 bis 29 LSD-BG seit 1. April 2021; davor verwies er auf § 7b Abs 8 und § 7i AVRAG (`NOR40185933`), was das Modell nicht abbildet.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "BUAG §32" --gericht Vwgh` (13 Treffer). Die gelesenen Rechtssätze betreffen die Vertretung juristischer Personen (§ 9 VStG, VwGH 20. 4. 2005, 2003/08/0277, ECLI:AT:VWGH:2005:2003080277.X01: »§ 9 VStG führt zu einem Wechsel des Adressatenkreises der Verwaltungsstrafnormen«), die Haftung nach § 25a Abs 7 und die
Revision der Kasse (VwGH 10. 9. 2014, Ra 2014/08/0010, zur Fassung davor); keine ändert den Strafrahmen. Sie gehen in das Modell nicht ein.

## Annahmen (Lesart)

* **Wiederholungsfall:** Eingabe; das Gesetz definiert ihn nicht.
* **Subsidiarität:** Eine gerichtlich strafbare Handlung (Abs 1 und 2) und eine Übertretung nach §§ 26 bis 29 LSD-BG (Abs 4) schließen die Strafbarkeit nach § 32 aus; beides ist Eingabe.
* **VStG:** Die Milderung nach § 20 VStG (bis zur Hälfte des Mindestmaßes) und die Verjährung stehen im VStG, nicht hier; der Strafrahmen ist der des § 32.

## Befunde

* Eine Verletzung der Meldepflichten (Abs 1 Z 1 und 3) oder der Einsicht in Lohnaufzeichnungen (Abs 2 Z 1) zählt je betroffenem Arbeitnehmer: Die Obergrenze wächst mit der Zahl der Arbeitnehmer (`je_arbeitnehmer`), die übrigen Fälle zählen einmal (`sonst_einmal`).

## Nicht modelliert

* § 32 Abs 3 (Auslandstaten gelten als dort begangen, wo sie festgestellt werden), Abs 5 (Parteistellung der Kasse), die Strafbemessung.
* Welche Pflicht im Einzelnen verletzt ist (§§ 22, 23, 23a, 23b, 33g): Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 32 BUAG (Strafrahmen, Wiederholung, Zählung je Arbeitnehmer, Subsidiarität) | `je_arbeitnehmer`, `sonst_einmal`, `wiederholung_doppelt`

namespace AustrianLawLean.BUAG.Strafen

open AustrianLawLean.AVG.Fristen (Datum)

/-- Die Tatbestände des § 32 Abs 1 und 2. -/
inductive Tat where
  /-- Abs 1 Z 1: Meldepflichten nach § 22. -/
  | meldung22
  /-- Abs 1 Z 2: Auskunftspflichten nach § 23b. -/
  | auskunft23b
  /-- Abs 1 Z 3: Meldepflichten nach § 33g. -/
  | meldung33g
  /-- Abs 1 Z 4: Abfuhr der Zuschläge nach § 21a. -/
  | zuschlaegeNichtAbgefuehrt
  /-- Abs 2 Z 1: Einsicht in die Lohnaufzeichnungen nach § 23. -/
  | einsicht23
  /-- Abs 2 Z 2: Auskunft und Einsicht nach § 23a. -/
  | auskunft23a
  /-- Abs 2 Z 2 (seit 2026): Ablichtungen und weitere Unterlagen nach § 23a. -/
  | weitereUnterlagen
  /-- Abs 2 Z 3: Betreten der Baustelle verweigert oder Kontrolle behindert. -/
  | kontrolleBehindert
  deriving DecidableEq, Repr

/-- § 32 Abs 1 Satz 2, Abs 2 Satz 2: Wird die Tat je betroffenem Arbeitnehmer gesondert bestraft? -/
def jeArbeitnehmer : Tat → Bool
  | .meldung22 | .meldung33g | .einsicht23 => true
  | _ => false

/-- Der Strafrahmen in Euro und die Zahl der Übertretungen. -/
structure Rahmen where
  /-- Mindeststrafe je Übertretung in Euro. -/
  min : Nat
  /-- Höchststrafe je Übertretung in Euro. -/
  max : Nat
  /-- Zahl der gesondert zu bestrafenden Übertretungen. -/
  uebertretungen : Nat
  deriving DecidableEq, Repr

/-- Der erste Tattag, für den das Modell antwortet. -/
def giltAb : Datum := ⟨2017, 1, 1⟩

/-- § 32 Abs 1, 2 und 4: Der Rahmen für `tat` am Tattag `tag` mit `arbeitnehmer` betroffenen Arbeitnehmern. `none`, wenn die modellierte Fassung nicht gilt (auch: `lsdbg` vor dem 1. April 2021, als Abs 4 noch auf §§ 7b Abs 8 und 7i AVRAG verwies), oder `some ⟨0, 0, 0⟩`, wenn die Tat wegen einer gerichtlichen Strafbarkeit oder §§ 26 bis 29 LSD-BG nicht nach § 32 strafbar ist. -/
def strafrahmen (tag : Datum) (tat : Tat) (wiederholung gerichtlich lsdbg : Bool) (arbeitnehmer : Nat) : Option Rahmen :=
  if AustrianLawLean.Grundlagen.Datum.lt tag giltAb then none
  else if tat = .weitereUnterlagen ∧ AustrianLawLean.Grundlagen.Datum.le tag ⟨2026, 9, 1⟩ then none
  else if lsdbg && AustrianLawLean.Grundlagen.Datum.lt tag ⟨2021, 4, 1⟩ then none
  else if gerichtlich || lsdbg then some ⟨0, 0, 0⟩
  else some ⟨if wiederholung then 2000 else 1000, if wiederholung then 20000 else 10000, if jeArbeitnehmer tat then arbeitnehmer else 1⟩

/-- § 32 Abs 1: Im Wiederholungsfall sind Mindest- und Höchststrafe doppelt so hoch. -/
theorem wiederholung_doppelt (tag : Datum) (t : Tat) (g l : Bool) (n : Nat) (a b : Rahmen)
    (ha : strafrahmen tag t false g l n = some a) (hb : strafrahmen tag t true g l n = some b) : b.min = 2 * a.min ∧ b.max = 2 * a.max := by
  unfold strafrahmen at ha hb
  repeat' split at ha
  all_goals simp_all
  all_goals (subst_vars; simp)

/-- § 32 Abs 1 Satz 2: Bei Meldepflichten und Lohnaufzeichnungen wird je Arbeitnehmer bestraft. -/
theorem je_arbeitnehmer (n : Nat) : (strafrahmen ⟨2026, 10, 1⟩ .meldung22 false false false n).map (·.uebertretungen) = some n := by
  simp [strafrahmen, jeArbeitnehmer, giltAb, AustrianLawLean.Grundlagen.Datum.lt]

/-- Die übrigen Tatbestände zählen einmal. -/
theorem sonst_einmal (t : Tat) (h : jeArbeitnehmer t = false) (n : Nat) :
    (strafrahmen ⟨2026, 10, 1⟩ t false false false n).map (·.uebertretungen) = some 1 := by
  cases t <;> simp [strafrahmen, jeArbeitnehmer, giltAb, AustrianLawLean.Grundlagen.Datum.le, AustrianLawLean.Grundlagen.Datum.lt] at h ⊢

/-- Beispiele (Nicht-Leerheit und Grenzen): Fünf nicht gemeldete Arbeitnehmer sind fünf Übertretungen mit je 1 000 bis 10 000 Euro; vor 2017 keine Antwort; die neue Z 2 gilt erst für Tattage nach dem 1. September 2026; neben einer LSD-BG-Übertretung oder einer gerichtlich strafbaren Handlung entfällt die Strafe nach § 32. -/
theorem beispiel_strafen_buag :
    strafrahmen ⟨2026, 10, 1⟩ .meldung22 false false false 5 = some ⟨1000, 10000, 5⟩ ∧
    strafrahmen ⟨2026, 10, 1⟩ .zuschlaegeNichtAbgefuehrt true false false 5 = some ⟨2000, 20000, 1⟩ ∧
    strafrahmen ⟨2016, 12, 31⟩ .meldung22 false false false 1 = none ∧
    strafrahmen ⟨2017, 1, 1⟩ .meldung22 false false false 1 = some ⟨1000, 10000, 1⟩ ∧
    strafrahmen ⟨2026, 9, 1⟩ .weitereUnterlagen false false false 1 = none ∧
    strafrahmen ⟨2026, 9, 2⟩ .weitereUnterlagen false false false 1 = some ⟨1000, 10000, 1⟩ ∧
    strafrahmen ⟨2026, 10, 1⟩ .meldung22 false false true 1 = some ⟨0, 0, 0⟩ ∧
    strafrahmen ⟨2026, 10, 1⟩ .meldung22 false true false 1 = some ⟨0, 0, 0⟩ := by
  decide

end AustrianLawLean.BUAG.Strafen
