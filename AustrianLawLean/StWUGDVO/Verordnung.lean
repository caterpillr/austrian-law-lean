import AustrianLawLean.StWUG.Wohnunterstuetzung

/-!
# Stmk. Wohnunterstützungsgesetz-Durchführungsverordnung (StWUG-DVO): Grenzen und Höchstbetrag

Fassung: RIS, Landesrecht Steiermark, StWUG-DVO (Gesetzesnummer `20001326`), Fassung vom 28. Dezember 2026. Stammfassung
LGBl. Nr. 108/2016; zuletzt geändert durch LGBl. Nr. 28/2026. Dokumentnummern (RIS, Fassung vom 28. Dezember 2026): § 4 `LST40035431` (ab 1. Jänner 2026), § 5 `LST40033410` (ab 1. Jänner
2025), § 2 `LST40032602` (ab 1. Mai 2024), § 6 `LST40020294` (ab 1. September 2016), § 8 `LST40035909` (ab 1. April 2026).

Zitate (wörtlich, RIS, CC BY 4.0):

* **§ 4 Abs 1:** „Eine Förderung kann nur gewährt werden, wenn das Haushaltseinkommen gemäß § 4 Abs. 4 StWUG 1.680,00 Euro nicht
  übersteigt (Obergrenze).“
* **§ 4 Abs 2:** „Der Höchstbetrag der Förderung kann nur gewährt werden, wenn das Haushaltseinkommen gemäß § 4 Abs. 4 StWUG
  1.308,39 Euro nicht übersteigt (Untergrenze).“
* **§ 5:** „Der Höchstbetrag der Förderung beträgt 1. für eine Person 196,91 Euro; […] 8. ab acht Personen 324,89 Euro.“
* **§ 8 Abs 12 und 13:** „In der Fassung der Verordnung LGBl. Nr. 135/2024 treten § 4, § 5 und § 6h mit 1. Jänner 2025 in
  Kraft.“ und „In der Fassung der Verordnung LGBl. Nr. 102/2025 treten § 1 Z 13, § 4 und § 6i mit 1. Jänner 2026 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Der Höchstbetrag des § 5 gilt ab dem 1. Jänner 2025, die Grenzen nach § 4 Abs 1 und 2 ab dem 1. Jänner 2026. Die Grenzen sind
nach § 4 Abs 10 Z 2 und 3 StWUG zu Beginn jedes Kalenderjahres zu ändern, Verordnungen können nach § 8c StWUG rückwirkend in
Kraft gesetzt werden. `grenzenAm` antwortet deshalb nur für das Jahr 2026 und liefert `none` davor und ab dem 1. Jänner 2027
(am 28. Dezember 2026 zeigte die Fassung zum 2. Jänner 2027 noch keine neuen Beträge). Vor 2026 (Verordnungsfassungen 2017 bis 2024 nicht
modelliert, siehe § 8 der Verordnung). Übergangsbestimmungen (§ 6b bis § 6i) sind im Modul nicht geregelt.

## Stand der Beträge

Der Höchstbetrag in § 5 gilt seit dem 1. Jänner 2025 (LGBl. Nr. 135/2024). Untergrenze und Obergrenze in § 4 gelten seit
dem 1. Jänner 2026 (LGBl. Nr. 102/2025). Die Verordnung setzt für diese beiden Grenzen die Anpassung nach § 4 Abs 10 Z 2 und 3
StWUG um; der Höchstbetrag ist dort nicht als Gegenstand der Verordnung genannt. Die Beträge des Gesetzes (§ 4 Abs 6 bis 8)
weichen davon ab. Für die Grenzen gelten die Beträge der Verordnung; welcher Höchstbetrag gilt, bleibt eine offene Frage
(`StWUG/Wohnunterstuetzung.lean`, „Befunde“).

## Befunde

* **Spannung Gesetz gegen Verordnung beim Höchstbetrag** (die Grenzen selbst sind durch die Verordnung angepasst). § 4 Abs 6 StWUG und § 5 StWUG-DVO nennen für jede Personenzahl
  verschiedene Beträge (eine Person: 188,25 gegen 196,91 Euro). § 4 Abs 10 StWUG ermächtigt die Verordnung zur Anpassung von Untergrenze und
  Obergrenze (Z 2, 3), daneben zu näheren Bestimmungen (Z 1); den Höchstbetrag nennt er nicht. Die Modelle führen beide Fassungen nebeneinander; `hoechstbetrag` der Verordnung ist nicht die Lesart des Gesetzes.
  Eine Entscheidung darüber trifft das Modell nicht.
* **Fassung nach dem Datum.** Das Modell kennt nur die Fassung vom 28. Dezember 2026. Die Grenzen vor dem 1. Jänner 2026 (§ 8 Abs 13)
  und die Regel für Verfahren, die am 31. Dezember 2025 anhängig waren (§ 6i), sind nicht modelliert.

## Nicht modelliert

* § 1 (Einkommensbegriffe, Z 1 bis 13), § 2 Abs 1 bis 9 (Einkommensermittlung, Gewinnermittlung in der Land- und
  Forstwirtschaft, Nachweise): Eingabe des bereits ermittelten Einkommens. Der Freibetrag des § 2 Abs 2a ist im Gesetzesmodell
  enthalten.
* § 3 (Vermögen, Freibetrag von 10.000 Euro pro Haushalt): nicht modelliert.
* § 6 (Berechnung der Höhe im Einzelfall): die Formel steht in `StWUG/Wohnunterstuetzung.lean` (`foerderungFloor`); die
  Prozentrechnung nach Z 3 wird dort exakt vorgenommen, die Rundung ist nicht geregelt.
* § 6a (Nachweis von Deutschkenntnissen, Integrationsprüfung, Schulabschlüsse): Tatsache außerhalb des Modells.
* § 6b bis § 6i (Übergangsbestimmungen zu den Novellen 2017 bis 2025): nicht modelliert. Nach § 8 Abs 14 treten § 6b bis § 6h mit
  1. April 2026 außer Kraft; § 6i (Verfahren, die am 31. Dezember 2025 anhängig sind, nach der Fassung LGBl. Nr. 135/2024) bleibt.
* § 7 (Inkrafttreten) und § 8 (Inkrafttreten der Novellen): nur die Daten sind oben zitiert; die Fassungsgeschichte der
  Beträge vor 2025 ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 4 Abs 1 und 2, § 5 StWUG-DVO (Grenzen und Höchstbetrag seit 2025/2026) | `verordnung`, Spannung zum Gesetz

namespace AustrianLawLean.StWUGDVO.Verordnung

open AustrianLawLean.StWUG.Wohnunterstuetzung
open AustrianLawLean.Grundlagen (Datum)

/-- Grenzen und Höchstbeträge nach der Verordnung (in Cent): Untergrenze 1.308,39 Euro und Obergrenze 1.680,00 Euro nach § 4
Abs 1 und 2 (seit 1. Jänner 2026), Höchstbetrag nach § 5 (seit 1. Jänner 2025). -/
def verordnung : Grenzen where
  untergrenze := 130839
  obergrenze := 168000
  hoechstbetrag := tabelle fun
    | 1 => 19691
    | 2 => 24613
    | 3 => 26582
    | 4 => 28552
    | 5 => 29536
    | 6 => 30520
    | 7 => 31504
    | _ => 32489

/-- Grenzen der Verordnung am Stichtag: im Jahr 2026 die Fassung von LGBl. Nr. 102/2025, davor und danach `none` (jährliche
Änderung nach § 4 Abs 10 Z 2 und 3 StWUG). -/
def grenzenAm (stichtag : Datum) : Option Grenzen :=
  if Datum.le ⟨2026, 1, 1⟩ stichtag && Datum.le stichtag ⟨2026, 12, 31⟩ then some verordnung else none

example : (grenzenAm ⟨2025, 12, 31⟩).isNone = true := by decide
example : (grenzenAm ⟨2026, 1, 1⟩).isSome = true := by decide
example : (grenzenAm ⟨2026, 12, 31⟩).isSome = true := by decide
example : (grenzenAm ⟨2027, 1, 1⟩).isNone = true := by decide

/-! ## Beispiele -/

/-- Die Verordnung hebt die Grenzen an: die Untergrenze liegt höher als im Gesetz, auch die Obergrenze. -/
example : verordnung.untergrenze > gesetz.untergrenze ∧ verordnung.obergrenze > gesetz.obergrenze := by decide

/-- Ein Haushalt mit 1.300 Euro Einkommen (eine Person) ist nach den Grenzen der Verordnung im vollen Bereich (unter 1.308,39 Euro);
nach den Grenzen des Gesetzes läge er im anteiligen Bereich. Maßgeblich sind die Grenzen der Verordnung (§ 4 Abs 10 StWUG). -/
example : lage verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 = .volleFoerderung ∧
    lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 = .anteilig := by decide

/-- Der Höchstbetrag der Verordnung für eine Person (19.691 Cent) weicht vom Gesetz (18.825 Cent) ab. -/
example : verordnung.hoechstbetrag 1 ≠ gesetz.hoechstbetrag 1 := by decide

/-- Der Höchstbetrag ab acht Personen wird wie in § 5 gedeckelt (Verordnung: 32.489 Cent). -/
example : verordnung.hoechstbetrag 9 = 32489 ∧ verordnung.hoechstbetrag 8 = 32489 := by decide

/-- Förderung der Verordnung für eine Person mit 1.300 Euro: der volle Höchstbetrag (Lesart nach der Verordnung). -/
example : foerderungFloor verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 = 19691 := by decide

/-- Förderung nach dem Gesetz für denselben Haushalt: anteilig, unter dem vollen Höchstbetrag (18.825 Cent). -/
example : foerderungFloor gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 < 18825 := by decide
