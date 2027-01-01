import AustrianLawLean.StWUG.Wohnunterstuetzung

/-!
# Stmk. Wohnunterstützungsgesetz-Durchführungsverordnung (StWUG-DVO): Grenzen und Höchstbetrag

Fassung: RIS, Landesrecht Steiermark, StWUG-DVO (Gesetzesnummer `20001326`), Fassung vom 28. Dezember 2026. Stammfassung
LGBl. Nr. 108/2016; zuletzt konsolidiert durch LGBl. Nr. 28/2026; die
Novelle LGBl. Nr. 112/2026 (ausgegeben am 23. Dezember 2026, Kundmachungstext aus dem RIS) ändert § 4 und § 6b ab
1. Jänner 2027 und ist in der Gesamtfassung noch nicht eingearbeitet. Dokumentnummern (RIS, Fassung vom 28. Dezember 2026): § 4 `LST40035431` (ab 1. Jänner 2026), § 5 `LST40033410` (ab 1. Jänner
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

## Fassung LGBl. Nr. 112/2026 (nach dem Kundmachungstext, nicht wörtlich zitiert)

Z 1 und 2 ersetzen in § 4 Abs 1 die Obergrenze 1.680,00 durch 1.852,45 Euro und in § 4 Abs 2 die Untergrenze 1.308,39 durch
1.351,57 Euro. Nach dem neuen § 6b sind Förderungsverfahren, die am 31. Dezember 2026 anhängig sind, nach der Fassung LGBl.
Nr. 28/2026 zu Ende zu führen. § 8 Abs 15 setzt §§ 4 und 6b mit 1. Jänner 2027 in Kraft; §§ 6c bis 6i treten außer Kraft.

## Geltungsbeginn

Der Höchstbetrag des § 5 gilt ab dem 1. Jänner 2025, die Grenzen nach § 4 Abs 1 und 2 ab dem 1. Jänner 2026. Die Grenzen sind
nach § 4 Abs 10 Z 2 und 3 StWUG zu Beginn jedes Kalenderjahres zu ändern, Verordnungen können nach § 8c StWUG rückwirkend in
Kraft gesetzt werden. Die Grenzen für 2027 gelten ab dem 1. Jänner 2027 (§ 8 Abs 15 in der Fassung LGBl. Nr. 112/2026).
`grenzenAm` antwortet für 2026 und 2027 und liefert `none` davor und ab dem 1. Jänner 2028. Für Verfahren, die am
31. Dezember 2026 anhängig sind, gelten die Grenzen von 2026 weiter (§ 6b); ob das Verfahren anhängig war, ist Eingabe.
Frühere Fassungen der Verordnung, auch die von 2025, sind nicht modelliert.

## Stand der Beträge

Der Höchstbetrag in § 5 gilt seit dem 1. Jänner 2025 (LGBl. Nr. 135/2024), Untergrenze und Obergrenze in § 4 seit dem 1. Jänner
2026 (LGBl. Nr. 102/2025), die neuen Grenzen des § 4 seit dem 1. Jänner 2027 (LGBl. Nr. 112/2026). Für die Grenzen gelten die Beträge der Verordnung. Beim Höchstbetrag: § 4 Abs 10 Z 2 StWUG ermächtigte
bis 31. Dezember 2025 die jährliche Änderung der Höchstbeträge (§ 4 Abs 6), § 5 war also für 2025 gedeckt. Seit 1. Jänner 2026
nennt Z 2 nur mehr die Untergrenze; § 5 ist nicht aufgehoben. Welcher Betrag seit 2026 gilt, lässt das Modell offen
(`StWUG/Wohnunterstuetzung.lean`, ‚Die Beträge in zwei Fassungen‘).

## Befunde

* **Zwei Höchstbeträge.** Für jede Haushaltsgröße von einer bis acht Personen nennt § 5 StWUG-DVO einen anderen Betrag als § 4
  Abs 6 StWUG (`hoechstbetrag_weicht_ab`). Für 2025 gilt § 5 (damals von § 4 Abs 10 Z 2 gedeckt); für 2026 und 2027 führt das Modell beide
  Beträge (`hoechstbetraegeAm`).
* **Fassung nach dem Datum.** Das Modell kennt die Grenzen von 2026 und 2027. Die Grenzen vor dem 1. Jänner 2026 (§ 8 Abs 13)
  und die Regel für Verfahren, die am 31. Dezember 2025 anhängig waren (§ 6i), sind nicht modelliert.

## Nicht modelliert

* § 1 (Einkommensbegriffe, Z 1 bis 13), § 2 Abs 1 bis 9 (Einkommensermittlung, Gewinnermittlung in der Land- und
  Forstwirtschaft, Nachweise): Eingabe des bereits ermittelten Einkommens. Der Freibetrag des § 2 Abs 2a ist im Gesetzesmodell
  enthalten.
* § 3 (Vermögen, Freibetrag von 10.000 Euro pro Haushalt): nicht modelliert.
* § 6 (Berechnung der Höhe im Einzelfall): die Formel steht in `StWUG/Wohnunterstuetzung.lean` (`foerderungFloor`); die
  Höhe wird dort abgerundet angezeigt, nur die 10-Euro-Grenze wird exakt geprüft.
* § 6a (Nachweis von Deutschkenntnissen, Integrationsprüfung, Schulabschlüsse): Tatsache außerhalb des Modells.
* § 6c bis § 6i (Übergangsbestimmungen zu früheren Novellen): nicht modelliert; seit dem 1. Jänner 2027 sind sie außer Kraft
  (§ 8 Abs 15).
* § 7 (Inkrafttreten) und § 8 (Inkrafttreten der Novellen): nur die Daten sind oben zitiert; die Fassungsgeschichte der
  Grenzen vor 2026 und des Höchstbetrags vor 2025 ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 4 Abs 1 und 2, § 5 StWUG-DVO (Grenzen 2026 und 2027, Höchstbetrag seit 2025) | `verordnung`, `hoechstbetrag_weicht_ab`, `hoechstbetraegeAm`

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

/-- Die Verordnung in der Fassung LGBl. Nr. 112/2026: Untergrenze 1.351,57 Euro, Obergrenze 1.852,45 Euro, Höchstbetrag
unverändert (§ 5). -/
def verordnung2027 : Grenzen :=
  { verordnung with untergrenze := 135157, obergrenze := 185245 }

/-- Grenzen der Verordnung am Stichtag: 2026 die Fassung von LGBl. Nr. 102/2025, 2027 die von
LGBl. Nr. 112/2026, davor und danach `none` (jährliche Änderung nach § 4 Abs 10 Z 2 und 3 StWUG). Für Verfahren, die am
31. Dezember 2026 anhängig sind (`anhaengigEnde2026`), gilt ab 2027 die Fassung LGBl. Nr. 28/2026 weiter (§ 6b). -/
def grenzenAm (stichtag : Datum) (anhaengigEnde2026 : Bool) : Option Grenzen :=
  if Datum.le ⟨2026, 1, 1⟩ stichtag && Datum.le stichtag ⟨2026, 12, 31⟩ then some verordnung
  else if Datum.le ⟨2027, 1, 1⟩ stichtag && anhaengigEnde2026 then some verordnung
  else if Datum.le ⟨2027, 1, 1⟩ stichtag && Datum.le stichtag ⟨2027, 12, 31⟩ then some verordnung2027
  else none

/-- Die Grenzen am Jahreswechsel, mit und ohne anhängiges Verfahren (§ 6b). -/
example : (grenzenAm ⟨2025, 12, 31⟩ false).isNone = true ∧ (grenzenAm ⟨2025, 12, 31⟩ true).isNone = true ∧
    (grenzenAm ⟨2026, 1, 1⟩ false).map (·.obergrenze) = some 168000 ∧
    (grenzenAm ⟨2026, 12, 31⟩ false).map (·.obergrenze) = some 168000 ∧
    (grenzenAm ⟨2027, 1, 1⟩ false).map (·.obergrenze) = some 185245 ∧
    (grenzenAm ⟨2027, 1, 1⟩ false).map (·.untergrenze) = some 135157 ∧
    (grenzenAm ⟨2027, 1, 1⟩ true).map (·.obergrenze) = some 168000 ∧
    (grenzenAm ⟨2027, 12, 31⟩ false).isSome = true ∧ (grenzenAm ⟨2028, 1, 1⟩ false).isNone = true ∧
    (grenzenAm ⟨2028, 1, 1⟩ true).map (·.obergrenze) = some 168000 := by decide

/-- Die in Betracht kommenden Höchstbeträge (Cent) für n Personen am Stichtag: vom 1. Mai bis 31. Dezember 2024 der des Gesetzes
(§ 5 war außer Kraft, DVO § 8 Abs 11), 2025 der der Verordnung (von § 4 Abs 10 Z 2 gedeckt), 2026 und 2027 beide (offen). Sonst und bei
null Personen leer (nicht modelliert). -/
def hoechstbetraegeAm (stichtag : Datum) (personen : Nat) : List Nat :=
  if personen = 0 then []
  else if Datum.le ⟨2024, 5, 1⟩ stichtag && Datum.le stichtag ⟨2024, 12, 31⟩ then [gesetz.hoechstbetrag personen]
  else if Datum.le ⟨2025, 1, 1⟩ stichtag && Datum.le stichtag ⟨2025, 12, 31⟩ then [verordnung.hoechstbetrag personen]
  else if Datum.le ⟨2026, 1, 1⟩ stichtag && Datum.le stichtag ⟨2027, 12, 31⟩ then
    [verordnung.hoechstbetrag personen, gesetz.hoechstbetrag personen]
  else []

/-- Eine Person: Ende 2025 nur 196,91 Euro, 2026 und 2027 auch 188,25 Euro. -/
example : hoechstbetraegeAm ⟨2025, 12, 31⟩ 1 = [19691] ∧ hoechstbetraegeAm ⟨2026, 1, 1⟩ 1 = [19691, 18825] ∧
    hoechstbetraegeAm ⟨2024, 12, 31⟩ 1 = [18825] ∧ hoechstbetraegeAm ⟨2027, 1, 1⟩ 1 = [19691, 18825] ∧ hoechstbetraegeAm ⟨2027, 12, 31⟩ 1 = [19691, 18825] ∧
    hoechstbetraegeAm ⟨2028, 1, 1⟩ 1 = [] := by decide

/-- Die Randtage der drei Zeiträume. -/
example : hoechstbetraegeAm ⟨2024, 4, 30⟩ 1 = [] ∧ hoechstbetraegeAm ⟨2024, 5, 1⟩ 1 = [18825] ∧
    hoechstbetraegeAm ⟨2025, 1, 1⟩ 1 = [19691] ∧ hoechstbetraegeAm ⟨2026, 12, 31⟩ 1 = [19691, 18825] ∧
    hoechstbetraegeAm ⟨2026, 1, 1⟩ 0 = [] := by decide

/-- Die offene zweite Lesart für 2026: Grenzen der Verordnung, Höchstbetrag des Gesetzes (§ 4 Abs 6 StWUG). -/
def verordnungMitGesetzHoechstbetrag : Grenzen :=
  { verordnung with hoechstbetrag := gesetz.hoechstbetrag }

/-- Von einer bis acht Personen weichen die Höchstbeträge der Verordnung und des Gesetzes ab. -/
theorem hoechstbetrag_weicht_ab : ∀ n < 9, 1 ≤ n → verordnung.hoechstbetrag n ≠ gesetz.hoechstbetrag n := by decide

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
