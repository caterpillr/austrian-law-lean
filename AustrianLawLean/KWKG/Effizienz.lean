import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# KWK-Gesetz: hocheffiziente KWK-Anlagen (§ 8 KWK-Gesetz)

Fassung: RIS, Gesetzesnummer 20005916, geltende Fassung am 30. Dezember 2026. § 8 in der Fassung
`NOR40164192` (seit 1. 2. 2015); § 8 Abs 3 bis 12 sind durch BGBl. I Nr. 72/2014 aufgehoben (Anm. im RIS).

Zitate:
* **§ 8 Abs 1 KWK-Gesetz:** „Die Förderung bestehender, neuer oder erneuerter KWK-Anlagen ist nur zulässig, wenn die
  Effizienzkriterien gemäß Abs. 2 erfüllt werden.“
* **§ 8 Abs 2 KWK-Gesetz:** „Eine im Vergleich zu modernen kalorischen Kraftwerksanlagen ohne Wärmenutzung wesentliche
  Einsparung des Primärenergieträgereinsatzes von KWK-Anlagen liegt dann vor, wenn im Betrachtungszeitraum folgende
  Relation für die Anlage erfüllt ist:“ und die Formel `2/3*W/B + E/B ≥ 0,6` mit W = Wärmemenge (kWh), B = gesamter
  Brennstoffeinsatz (kWh), E = elektrische Energie (kWh).
* **§ 8 Abs 2 letzter Satz KWK-Gesetz:** „Die Berechnung des Effizienzkriteriums hat auf monatlicher Basis pro Anlage oder
  pro Betreiber zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung von § 8 gilt seit 1. 2. 2015 (`NOR40164192`). Die Funktion `kriteriumAm` antwortet für einen
Stichtag davor mit `none`: die Fassung davor (2009 bis 31. 1. 2015) ist nicht gelesen.

## Rechtsprechung

Keine. Suche nach dem Gesetzestitel im RIS (Vwgh, Lvwg, Vfgh) ohne Rechtssatz (Stand 29. 12. 2026).

## Befunde

* **Der Test ist ganzzahlig (`monat_erfuellt_iff`):** Mit 15 B multipliziert wird aus `2/3·W/B + E/B ≥ 0,6` die Zahl
  `10·W + 15·E ≥ 9·B`. Bei B = 0 gibt es keine Berechnung: `none`.
* **Alle Monate erfüllt ⇒ Summe erfüllt, nicht umgekehrt (`alle_monate_gesamt`):** Die Bedingung ist linear. Ist die
  Summe nicht erfüllt, ist mindestens ein Monat mit Brennstoff nicht erfüllt (`gesamt_nein_ein_monat`); deshalb ist
  `nein` in beiden Lesarten richtig, auch wenn ein Monat ohne Brennstoff in der Liste steht.
* **Die Lesart ‚Betrachtungszeitraum‘ bleibt offen (`kriterium`):** Ob der Zeitraum ein Monat ist oder das Jahr, sagt
  der Text nicht genau („im Betrachtungszeitraum“, dann „auf monatlicher Basis“). `kriterium` gibt `ja`, wenn jeder
  Monat erfüllt ist (dann auch die Summe), `nein`, wenn die Summe nicht erfüllt ist, sonst `offen`.
* **Die Schwelle ist scharf (`kwk_beispiel_grenze`):** Brennstoff 15, Strom 9: genau 0,6 erfüllt; Strom 8 nicht.

**Annahmen:** (1) W, B und E sind Monatswerte in kWh je Anlage; die Zusammenfassung pro Betreiber ist eine Eingabe (es
werden nur Listen von Monatswerten addiert). (2) Die Formel wird so gelesen, dass ‚2/3*W/B‘ den Bruch W/B mit dem
Faktor 2/3 bildet (das ist dasselbe wie (2/3·W)/B). (3) Der Brennstoffeinsatz B ist der gesamte Einsatz der Anlage im
Zeitraum, nicht nur der für Strom.

## Nicht modelliert

* Den Vergleich mit „modernen kalorischen Kraftwerksanlagen ohne Wärmenutzung“ führt der Wortlaut nicht weiter aus;
  maßgeblich ist allein die Formel mit 0,6.
* Die Ermittlung von W, B und E (Messung, Generatorklemme) und die Zuordnung zu einer Anlage oder einem Betreiber.
* § 8 Abs 3 bis 12 (aufgehoben).
* Die Förderung selbst (§ 7 und § 10 treten am 31. 12. 2020 außer Kraft, siehe `KWKG/Foerderung`).
* § 5 Abs 1 Z 2 (Endverbraucher) und § 5 Abs 1 Z 4 (Begriff KWK-Anlage): Begriffe ohne Rechtsfolge in diesem Modul.

@nicht-modelliert 20005916/p8/abs2/satz3: Bedachtnahmegebot ohne Rechenregel.
@nicht-modelliert 20005916/p8/abs3: Aufgehoben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 1, 2 KWK-Gesetz | `monat_erfuellt_iff`, `alle_monate_gesamt`, `gesamt_nein_ein_monat`, `kwk_beispiel_grenze`

namespace AustrianLawLean.KWKG.Effizienz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Monatswerte einer Anlage (oder eines Betreibers) in kWh. -/
structure Monat where
  /-- W: Wärmemenge, die an das öffentliche Fernwärmenetz abgegeben oder als Prozesswärme wirtschaftlich genutzt wird. -/
  waerme : Nat
  /-- B: gesamter Brennstoffeinsatz. -/
  brennstoff : Nat
  /-- E: elektrische Energie, die an das öffentliche Netz abgegeben oder an der Generatorklemme gemessen wird. -/
  strom : Nat
  deriving DecidableEq, Repr

/-- Die Bedingung des § 8 Abs 2 ohne Division: 10·W + 15·E ≥ 9·B (entspricht 2/3·W/B + E/B ≥ 0,6 mit B > 0).
    @key 20005916/p8/abs2/satz1 -/
def Monat.bedingung (m : Monat) : Bool :=
  decide (9 * m.brennstoff ≤ 10 * m.waerme + 15 * m.strom)

/-- Ein Monat: `none` ohne Brennstoff (keine Berechnung möglich), sonst das Ergebnis der Bedingung. -/
def Monat.erfuellt (m : Monat) : Option Bool :=
  if m.brennstoff = 0 then none else some m.bedingung

/-- Summe von Monatswerten (dieselbe Anlage oder derselbe Betreiber, über den Zeitraum). -/
def summe : List Monat → Monat
  | [] => ⟨0, 0, 0⟩
  | m :: ms => ⟨m.waerme + (summe ms).waerme, m.brennstoff + (summe ms).brennstoff, m.strom + (summe ms).strom⟩

/-- Die Lesarten zum Betrachtungszeitraum (Monat oder Jahr) zusammen: `ja`, wenn jeder Monat erfüllt ist (dann auch die
    Summe), `nein`, wenn die Summe nicht erfüllt ist (dann ist ein Monat mit Brennstoff nicht erfüllt), sonst `offen`. Eine leere Liste ist `offen`.
    @key 20005916/p8/abs1
    @key 20005916/p8/abs2/satz2 -/
def kriterium (ms : List Monat) : Wertung :=
  if ms.isEmpty then .offen
  else if ms.all (fun m => m.brennstoff != 0 && m.bedingung) then .ja
  else if !(summe ms).bedingung then .nein
  else .offen

theorem monat_erfuellt_iff (m : Monat) (h : m.brennstoff ≠ 0) :
    m.erfuellt = some true ↔ 9 * m.brennstoff ≤ 10 * m.waerme + 15 * m.strom := by
  simp [Monat.erfuellt, Monat.bedingung, h]

/-- Sind alle Monate erfüllt, ist auch die Summe erfüllt (die Bedingung ist linear). -/
theorem alle_monate_gesamt (ms : List Monat) (h : ∀ m ∈ ms, m.bedingung = true) :
    (summe ms).bedingung = true := by
  induction ms with
  | nil => simp [summe, Monat.bedingung]
  | cons m ms ih =>
    have hm := h m (by simp)
    have hms := ih (fun x hx => h x (by simp [hx]))
    simp only [Monat.bedingung, decide_eq_true_eq] at hm hms ⊢
    simp only [summe]
    omega

/-- Ist die Summe nicht erfüllt, ist mindestens ein Monat nicht erfüllt. -/
theorem gesamt_nein_ein_monat (ms : List Monat) (h : (summe ms).bedingung = false) :
    ∃ m ∈ ms, m.bedingung = false := by
  apply Classical.byContradiction
  intro hc
  have hall : ∀ m ∈ ms, m.bedingung = true := by
    intro m hm
    apply Classical.byContradiction
    intro hne
    exact hc ⟨m, hm, by simpa using hne⟩
  have hgesamt := alle_monate_gesamt ms hall
  rw [h] at hgesamt
  simp at hgesamt

/-- Geltungsbeginn der Fassung von § 8 (§ 8 `NOR40164192`, seit 1. 2. 2015). -/
def geltungsbeginn : Datum := ⟨2015, 2, 1⟩

/-- Das Ergebnis am Stichtag `s` (Tag der Monatsmessung): vor dem Geltungsbeginn `none`. -/
def kriteriumAm (s : Datum) (ms : List Monat) : Option Wertung :=
  if s.lt geltungsbeginn then none else some (kriterium ms)

/-- Beispiel an der Grenze: Brennstoff 15, Strom 9 (genau 0,6) ist erfüllt, Strom 8 nicht. -/
theorem kwk_beispiel_grenze :
    (Monat.mk 0 15 9).erfuellt = some true ∧ (Monat.mk 0 15 8).erfuellt = some false := by
  decide

/-- Beispiel mit Wärme: Brennstoff 30, Wärme 15, Strom 0: 1/3 < 0,6, nicht erfüllt; Wärme 20, Strom 6: erfüllt. -/
theorem beispiel_waerme :
    (Monat.mk 15 30 0).erfuellt = some false ∧ (Monat.mk 20 30 6).erfuellt = some true := by
  decide

/-- Zwei Monate, der zweite ohne Wärme und Strom: Die Summe ist nicht erfüllt, beide Monate haben Brennstoff: `nein`. -/
theorem kwk_beispiel_nein :
    kriterium [Monat.mk 100 100 0, Monat.mk 0 100 0] = .nein := by
  decide

/-- Ohne Brennstoffmenge keine Berechnung: `offen`. -/
theorem kwk_beispiel_offen :
    kriterium [Monat.mk 0 0 0] = .offen ∧ kriterium [] = .offen := by
  decide

end AustrianLawLean.KWKG.Effizienz
