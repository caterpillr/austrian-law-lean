import AustrianLawLean.StmkAWG.Anschluss
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Abfallwirtschaftsgesetz 2004: Die Abfallgebühr (§ 13)

Fassung: RIS, Landesrecht Steiermark, abgefragt am 25. Dezember 2026, CC BY 4.0. § 13: `LST40032762`, ab 1. Jänner 2024 (LGBl. Nr. 61/2024).
Frühere Fassungen: `LST40020577` (ab 1. Jänner 2017, LGBl. Nr. 149/2016), `LST40014023` (davor).

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 13 Abs 2 Steiermärkisches AWG 2004:** „Die Verpflichtung zur Entrichtung der Gebühren entsteht mit dem Zeitpunkt, an dem die Abfallsammelbehälter beigestellt werden.“
* **§ 13 Abs 5 Satz 1 Steiermärkisches AWG 2004:** „Die Gebühr, die sich aus der Grundgebühr und der variablen Gebühr zusammensetzt, kann bis zu einem Ausmaß festgelegt werden, bei dem der voraussichtliche Jahresertrag der Gebühr das doppelte Jahreserfordernis für den Betrieb und Erhaltung der Einrichtungen und Anlagen gemäß Abs. 1 nicht übersteigt.“
* **§ 13 Abs 6 Steiermärkisches AWG 2004 (historisch, 2017 bis 2023):** „Gegen die Zahlungsaufforderung kann die/der Gebührenpflichtige innerhalb von zwei Wochen nach Zustellung mit der Wirkung Einspruch erheben, dass die Zahlungsaufforderung außer Kraft tritt und die Gebühr mit Bescheid festzusetzen ist.“

## Rechtsprechung

* **VwGH Ra 2021/13/0116 (8. März 2022), ECLI:AT:VWGH:2022:RA2021130116.L02:** »Damit hängt die Verpflichtung zur Entrichtung der Gebühren vom Bestehen der Anschlusspflicht ab.«

Abgefragt am 25. Dezember 2026: Norm ‚AWG Stmk 2004 §13‘ beim VwGH 5, beim LVwG 3 Treffer, beim VfGH 0; die VwGH-Rechtssätze sind gelesen.

## Geltungsbeginn

Das Kostendeckungsgebot in der Fassung mit der Grundgebühr und der variablen Gebühr gilt ab dem 1. Jänner 2017 (§ 22a Abs 3); davor bezog sich die Grenze auf die
„Benützungsgebühr“ und wird nicht gerechnet. Den Einspruch gegen die Zahlungsaufforderung gab es vom 1. Jänner 2017 an bis Ende 2023; seit dem 1. Jänner 2024
(§ 22a Abs 4) enthält § 13 Abs 6 ihn nicht mehr. Stichtag: Tag der Festsetzung bzw. der Zustellung der Zahlungsaufforderung.

## Befunde

* **Das Doppelte ist erlaubt, ein Cent darüber nicht (`doppelt_grenze`).**
* **Ohne Anschlusspflicht keine Gebührenpflicht (`gebuehr_nur_bei_anschluss`):** Auch wer einen Behälter hat, ohne anschlusspflichtig zu sein, schuldet nach § 13 nicht.
* **Zwei Wochen Einspruch nur bis 2023 (`einspruch_entfallen`).**

**Annahmen (Lesarten):** (0) Außerhalb des Abfuhrbereichs ohne beigestellten Behälter ist die Gebührenpflicht nach § 13 Abs 2 offen.
(1) Der Einspruch folgt der Fristenrechnung des § 108 BAO (Gemeindeabgaben). (2) Ob eine vor 2024 zugestellte Zahlungsaufforderung nach dem 31. Dezember 2023 noch beeinsprucht werden konnte, ist nicht geregelt; das Modell rechnet den Stichtag nach der Zustellung.

## Nicht modelliert

Die Schuld der Miteigentümer zur ungeteilten Hand und der Nutzungsberechtigten (§ 13 Abs 3 Satz 2 bis 4), die Trennung in Grundgebühr und variable Gebühr (§ 13 Abs 4), die Zusatzleistungen, die Bestandteile des Jahreserfordernisses (§ 13 Abs 5 Satz 2) und die Festgeltung der Gebühr bis zur Neufestsetzung (§ 13 Abs 6 letzter Satz).
-/

-- Modultabelle: § 13 Abs 2, 5 und 6 Steiermärkisches AWG 2004 | `ertragZulaessig`, `gebuehrPflicht`, `einspruch`

namespace AustrianLawLean.StmkAWG.Gebuehr

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 13 Abs 5: Die Grenze mit Grundgebühr und variabler Gebühr gilt ab dem 1. Jänner 2017. -/
def grenzeGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2017, 1, 1⟩ stichtag

/-- § 13 Abs 5 Satz 1: Übersteigt der voraussichtliche Jahresertrag (Cent) das Doppelte des Jahreserfordernisses (Cent) nicht? `none` vor 2017. -/
def ertragZulaessig (stichtag : Datum) (ertragCent erfordernisCent : Nat) : Option Bool :=
  if grenzeGilt stichtag then some (decide (ertragCent ≤ 2 * erfordernisCent)) else none

/-- § 13 Abs 2 und 3: Gebührenpflicht am `tag`: `nein` ohne Anschlusspflicht (VwGH Ra 2021/13/0116), `ja` mit Anschlusspflicht ab der Beistellung der
    Behälter; anschlusspflichtig ohne beigestellten Behälter (außerhalb des Abfuhrbereichs) ist offen, weil Abs 2 nur an die Beistellung knüpft.
    `none` vor dem 1. November 2004. -/
def gebuehrPflicht (tag : Datum) (l : Anschluss.Liegenschaft) : Option Wertung :=
  (Anschluss.anschlusspflichtBesteht tag l).map fun p =>
    if !p then .nein
    else if (match l.bereitstellung with | some b => Datum.le b tag | none => false) then .ja
    else .offen

/-- Was eine Zahlungsaufforderung zulässt. -/
inductive Einspruch where
  | rechtzeitig
  | verspaetet
  /-- Seit 1. Jänner 2024 sieht § 13 Abs 6 keinen Einspruch gegen eine Zahlungsaufforderung vor. -/
  | entfallen
  deriving DecidableEq, Repr

/-- § 13 Abs 6 in der Fassung 2017 bis 2023: Einspruch binnen zwei Wochen nach Zustellung (§ 108 BAO); `tag`: Aufgabe des Einspruchs. `none` vor 2017. -/
def einspruch (k : AustrianLawLean.AVG.Fristen.Kalender) (zustellung tag : Datum) : Option Einspruch :=
  if Datum.le ⟨2024, 1, 1⟩ zustellung then some .entfallen
  else if !grenzeGilt zustellung then none
  else if Datum.lt tag zustellung then none
  else some (if tag.toTag ≤ BAO.Fristen.fristEnde k (.wochen 2) zustellung then .rechtzeitig else .verspaetet)

/-! ## Sätze -/

theorem doppelt_grenze :
    ertragZulaessig ⟨2026, 1, 1⟩ 2000000 1000000 = some true ∧ ertragZulaessig ⟨2026, 1, 1⟩ 2000001 1000000 = some false ∧
      ertragZulaessig ⟨2016, 12, 31⟩ 1 1000000 = none ∧ ertragZulaessig ⟨2017, 1, 1⟩ 1 1000000 = some true := by
  decide

/-- Ein Ertrag bis zum Erfordernis selbst ist immer zulässig. -/
theorem kostendeckend_zulaessig (d : Datum) (e x : Nat) (h : x ≤ e) (hd : grenzeGilt d = true) : ertragZulaessig d x e = some true := by
  have : x ≤ 2 * e := by omega
  simp [ertragZulaessig, hd, this]

example : ertragZulaessig ⟨2026, 1, 1⟩ 500 500 = some true := kostendeckend_zulaessig _ _ _ (Nat.le_refl _) (by decide)

/-- Ohne Anschlusspflicht keine Gebühr. -/
theorem gebuehr_nur_bei_anschluss (tag : Datum) (l : Anschluss.Liegenschaft) (h : Anschluss.anschlusspflichtBesteht tag l = some false) :
    gebuehrPflicht tag l = some .nein := by
  simp [gebuehrPflicht, h]

example : gebuehrPflicht ⟨2026, 3, 9⟩ ⟨true, some ⟨2026, 3, 10⟩, none, true, false, false⟩ = some .nein :=
  gebuehr_nur_bei_anschluss _ _ (by decide)

theorem gebuehr_beispiele :
    gebuehrPflicht ⟨2026, 3, 10⟩ ⟨true, some ⟨2026, 3, 10⟩, none, false, false, false⟩ = some .ja ∧
      gebuehrPflicht ⟨2026, 3, 10⟩ ⟨false, none, some ⟨2026, 1, 1⟩, true, false, false⟩ = some .offen ∧
      gebuehrPflicht ⟨2026, 3, 10⟩ ⟨false, some ⟨2026, 4, 1⟩, some ⟨2026, 1, 1⟩, true, false, false⟩ = some .offen ∧
      gebuehrPflicht ⟨2025, 12, 31⟩ ⟨false, none, some ⟨2026, 1, 1⟩, true, false, false⟩ = some .nein := by
  decide

/-- Zustellung am 1. März 2023: Ende am Mittwoch, dem 15. März; ab 2024 gibt es keinen Einspruch. -/
theorem einspruch_entfallen :
    einspruch AustrianLawLean.AVG.Fristen.kalender2026 ⟨2023, 3, 1⟩ ⟨2023, 3, 15⟩ = some .rechtzeitig ∧
      einspruch AustrianLawLean.AVG.Fristen.kalender2026 ⟨2023, 3, 1⟩ ⟨2023, 3, 16⟩ = some .verspaetet ∧
      einspruch AustrianLawLean.AVG.Fristen.kalender2026 ⟨2024, 1, 1⟩ ⟨2024, 1, 2⟩ = some .entfallen ∧
      einspruch AustrianLawLean.AVG.Fristen.kalender2026 ⟨2016, 12, 1⟩ ⟨2016, 12, 2⟩ = none := by
  decide +kernel

end AustrianLawLean.StmkAWG.Gebuehr
