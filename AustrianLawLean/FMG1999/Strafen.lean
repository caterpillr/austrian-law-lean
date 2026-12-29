import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Futtermittelgesetz 1999: Verwaltungsstrafe nach § 21 und Verfolgungsfrist

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Futtermittelgesetz 1999 (Gesetzesnummer 10011183), § 21 in den Fassungen
* `NOR40224915` (ab 25. 7. 2020, Gesamttext in Kraft 29. 12. 2026): Abs 1 Strafrahmen, Abs 2 Beschwerdebefugnis des Bundesamts;
* `NOR40152546` (1. 1. 2014 bis 24. 7. 2020): Abs 1 Strafrahmen, Abs 2 „Die Frist für die Verfolgungsverjährung beträgt ein Jahr.“

Wortlaut des § 21 Abs 1 (ab 2014 und ab 2020 gleich, nur die Nummern 1 bis 12 sind eingangs aufgezählt): wer die Taten Z 1 bis 12 begeht,
„sofern die Tat nicht nach anderen Bestimmungen einer strengeren Strafe unterliegt“, begeht eine Verwaltungsübertretung und ist von der
Bezirksverwaltungsbehörde „mit einer Geldstrafe bis zu 7 270 €“ zu bestrafen.

## Geltungsbeginn und Stände

* Der Strafrahmen 7 270 € ist in den beiden gelesenen Fassungen gleich (ab 1. 1. 2014 und ab 25. 7. 2020). Vor dem 1. 1. 2014 ist
  die Fassung des § 21 nicht gelesen (`nichtGelesen`): Die Fassung 20. 7. 2002 bis 31. 12. 2013 und die Fassung 21. 6.
  bis 31. 12. 2013 stehen noch aus (`RIS-WANT.md`). § 24 Abs 3 des Gesetzes nennt den 1. 1. 2002 für die Fassung
  des § 21 Abs 1 nach BGBl. I Nr. 108/2001; ob der Rahmen vorher gleich war, ist nicht gelesen.
* Die Verfolgungsfrist des § 21 Abs 2 gilt nur in der Fassung 1. 1. 2014 bis 24. 7. 2020 ausdrücklich. Die Fassung ab 25. 7. 2020 enthält
  keine Frist mehr; das Modell sagt dann „im Gesetz nicht geregelt“ (nicht „nein“). Es verweist auf das VStG (§ 31), das nicht modelliert ist.

## Was modelliert ist

* Der Höchstbetrag 727 000 Cent (7 270 €) für die Taten des § 21 Abs 1 (`hoechstbetragCent`).
* Der Vorrang einer strengeren Strafe („sofern … nicht … einer strengeren Strafe unterliegt“): eine Eingabe `strengere : Wertung`.
  `ja` nimmt die Tat aus § 21 heraus (eine andere Bestimmung greift), `offen` bleibt offen.
* Die Verfolgungsfrist von einem Jahr (`verfolgungsfrist`), ausdrücklich nur für die Taten, die in der Fassung 2014 bis 2020 begangen
  wurden. Die Eingabe ist der Tag der Tat; die Frist selbst (Lauf, Beginn) rechnet das Modell nicht.

## Lesarten und Annahmen

* **Tat zwischen den Fassungen:** Die Fassung gilt für Taten, die in ihre Zeit fallen. Für eine Tat, die vor dem 1. 1. 2014 begangen wurde,
  ist nichts gesagt (Tatzeit ist Eingabe `stichtag`).
* **Beginn der Verfolgungsfrist:** Der Wortlaut nennt nur die Länge („ein Jahr“), nicht den Beginn. Das Modell rechnet keinen Endtag.
* **Zuständigkeit:** Die Bezirksverwaltungsbehörde steht im Wortlaut; das Modell prüft sie nicht.
* **Tatbestand:** Ob eine Tat Z 1 bis 12 erfüllt, ist Tatsache des Falls und nicht berechnet.

## Nicht modelliert

* Das Verwaltungsstrafgesetz 1991 (§ 19 Strafbemessung, § 22 Kumulation, § 31 Verfolgungsverjährung) gilt für § 21 ergänzend und ist
  hier nicht formalisiert.
* Der Ort der Tat (Tatort). Das Landesverwaltungsgericht Niederösterreich hat am 6. 8. 2025 (LVwG-S-604/001-2025,
  ECLI:AT:LVWGNI:2025:LVwG.S.604.001.2025) als Rechtssatz festgehalten, das Futtermittelgesetz kenne für Übertretungen nach § 21 Abs 1
  Z 4 keine Tatortregel; daraus ist hier nichts abgeleitet. Ein Landesverwaltungsgericht bindet andere Gerichte nicht.
* § 21 Abs 2 (Beschwerde- und Revisionsbefugnis des Bundesamts für Ernährungssicherheit) und die Parteistellung der Fassung 2014 bis 2020.
* Die Fassungen des § 21 vor dem 1. 1. 2014 (nicht gelesen).

## Beispiele und Sätze

* Die Beispiele zeigen beide Seiten des Grenzdatums 1. 1. 2014 und 24. 7. 2020 und den Vorrang der strengeren Strafe.
-/
-- Modultabelle: § 21 Futtermittelgesetz 1999 (Strafrahmen 7 270 €, Verfolgungsfrist 2014 bis 2020, Vorrang strengerer Strafe) | `strafe_grenze_2014`, `verfolgung_grenze_2020`

namespace AustrianLawLean.FMG1999.Strafen

open AustrianLawLean.Grundlagen

/-- Beginn der gelesenen Fassung des § 21 (BGBl. I Nr. 189/2013, in Kraft 1. 1. 2014, `NOR40152546`). Davor ist die Fassung nicht gelesen. -/
def fassungBeginn : Datum := ⟨2014, 1, 1⟩

/-- Letzter Tag der Fassung mit der Verfolgungsfrist von einem Jahr (`NOR40152546`, außer Kraft 24. 7. 2020). -/
def fristFassungEnde : Datum := ⟨2020, 7, 24⟩

/-- Höchstbetrag der Geldstrafe „bis zu 7 270 €“ in Cent (§ 21 Abs 1, Fassungen `NOR40152546` und `NOR40224915`). -/
def hoechstbetragCent : Nat := 727000

/-- Ausgang des § 21 für eine Tat an einem Tag. -/
inductive Ausgang where
  /-- Verwaltungsübertretung, Geldstrafe bis zum angegebenen Höchstbetrag (Cent). -/
  | verwaltungsuebertretung (hoechstCent : Nat)
  /-- Nach anderen Bestimmungen strenger strafbar: § 21 greift nicht. -/
  | strengerGeregelt
  /-- Nicht entschieden. -/
  | offen
  /-- Vor dem 1. 1. 2014: die Fassung des § 21 ist nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- Die Verfolgungsfrist, die der Wortlaut ausdrücklich nennt. -/
inductive Verfolgungsfrist where
  /-- Ein Jahr (§ 21 Abs 2 in der Fassung 1. 1. 2014 bis 24. 7. 2020). -/
  | einJahr
  /-- Im Gesetz nicht geregelt (Fassung ab 25. 7. 2020; es gilt das VStG, nicht modelliert). -/
  | nichtGeregelt
  /-- Vor dem 1. 1. 2014: nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- § 21 Abs 1 am Tag `stichtag` für eine Tat, die `strengere` (Wertung: nach anderen Bestimmungen strenger strafbar) sein kann. -/
def strafeAm (stichtag : Datum) (strengere : Wertung.Wertung) : Ausgang :=
  if stichtag.lt fassungBeginn then .nichtGelesen
  else match strengere with
    | .ja => .strengerGeregelt
    | .offen => .offen
    | .nein => .verwaltungsuebertretung hoechstbetragCent

/-- § 21 Abs 2 (Fassung 2014 bis 2020) für eine Tat am Tag `tat`: die Verfolgungsfrist. -/
def verfolgungsfrist (tat : Datum) : Verfolgungsfrist :=
  if tat.lt fassungBeginn then .nichtGelesen
  else if tat.le fristFassungEnde then .einJahr
  else .nichtGeregelt

/-- Ausgewiesen (wertet die Definitionen aus). Grenze 1. 1. 2014: am Vortag nicht gelesen, am Tag selbst der Rahmen von 7 270 €. -/
theorem strafe_grenze_2014 :
    strafeAm ⟨2013, 12, 31⟩ .nein = .nichtGelesen ∧
    strafeAm ⟨2014, 1, 1⟩ .nein = .verwaltungsuebertretung 727000 := by
  decide

/-- Ausgewiesen (wertet die Definitionen aus). Grenze der Verfolgungsfrist: am 24. 7. 2020 gilt die Frist von einem Jahr, am 25. 7. 2020 ist sie im Gesetz nicht mehr geregelt. -/
theorem verfolgung_grenze_2020 :
    verfolgungsfrist ⟨2020, 7, 24⟩ = .einJahr ∧
    verfolgungsfrist ⟨2020, 7, 25⟩ = .nichtGeregelt := by
  decide

/-- Nicht-Trivial: Eine Tat, die nach anderen Bestimmungen strenger strafbar ist, fällt aus § 21 heraus, für jeden Tag nach dem 1. 1. 2014. -/
theorem strenger_nicht_vu (d : Datum) (h : d.lt fassungBeginn = false) :
    strafeAm d .ja = .strengerGeregelt := by
  simp [strafeAm, h]

/-- Beispiel (Vorrang einer strengeren Strafe): Ist nicht festgestellt, ob eine andere Bestimmung strenger ist, bleibt der Ausgang offen. -/
theorem fmg_strafe_beispiel_offen : strafeAm ⟨2026, 12, 29⟩ .offen = .offen := by
  rfl

/-- Beispiel: Das Inverkehrbringen am 29. 12. 2026 ist, ohne strengere Bestimmung, eine Verwaltungsübertretung bis 7 270 €. -/
theorem fmg_beispiel_heute : strafeAm ⟨2026, 12, 29⟩ .nein = .verwaltungsuebertretung 727000 := by
  rfl

end AustrianLawLean.FMG1999.Strafen
