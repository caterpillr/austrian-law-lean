import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärnten: Strafen und Verjährung beim Spiel- und Glücksspielautomatengesetz (§§ 34, 34a und 34c K-SGAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000248, geltende Fassung am 29. Dezember 2026. Dokumentnummern:
§ 34 `LKT40019979` (seit 10. Dezember 2024), § 34a `LKT40014426` und § 34c `LKT40014428` (seit 17. Dezember 2019).

Zitate (wörtlich, gekürzt mit …):
* **§ 34 Abs 2** (LKT40019979): „Verwaltungsübertretungen gemäß Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 10 000 Euro und im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu drei Wochen zu bestrafen.“
* **§ 34 Abs 4** (LKT40019979): „Verwaltungsübertretungen gemäß Abs. 3 lit. a bis f sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 2000 Euro bis zu 21 950 Euro und im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu sechs Wochen zu bestrafen.“
* **§ 34 Abs 4a** (LKT40019979): „Verwaltungsübertretungen gemäß Abs. 3 lit. g sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 10 000 Euro und im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu drei Wochen zu bestrafen.“
* **§ 34a Abs 1** (LKT40014426): „Wer eine der Pflichten der Geldwäscheprävention gemäß § 19 Abs. 1, 2 oder 4 verletzt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 22.000 Euro zu bestrafen.“
* **§ 34a Abs 2** (LKT40014426): „… beträgt die Geldstrafe bis zu 1.000.000 Euro oder bis zu dem zweifachen des aus der Pflichtverletzung gezogenen Nutzens, soweit sich dieser beziffern lässt.“
* **§ 34c** (LKT40014428): „Bei Verwaltungsübertretungen gemäß § 34a und § 34b gilt anstelle der Frist für die Verfolgungs-verjährung (§ 31 Abs. 1 VStG) eine Frist von drei Jahren. Die Frist für die Strafbarkeitsverjährung (§ 31 Abs. 2 VStG) beträgt in diesen Fällen fünf Jahre.“

## Geltungsbeginn

Die Strafrahmen antworten `none` für Taten bis 9. Dezember 2024 (§ 34) bzw. bis 16. Dezember 2019 (§ 34a, § 34c).
Die früheren Fassungen des § 34 (seit 6. Dezember 2012) sind nicht modelliert.

## Lesarten

* **Strafrahmen:** Über der Höchststrafe ist eine Geldstrafe unzulässig. Unter der Mindeststrafe von 2 000 Euro ist `offen`: § 20
  VStG (außerordentliche Milderung) und § 45 VStG (Ermahnung) sind nicht modelliert.
* **Subsidiarität** (§ 34 Abs 1 und 3): Die Tat ist keine Übertretung nach diesem Gesetz, wenn sie ein gerichtlich strafbarer
  Tatbestand ist, anderweitig strenger bedroht ist oder eine Verwaltungsübertretung nach dem Glücksspielrecht des Bundes ist.
* **§ 34a Abs 2, „bis zu 1.000.000 Euro oder bis zu dem zweifachen … Nutzens“:** Der Text sagt nicht, ob der höhere oder der
  niedrigere Rahmen gilt. Bis zum niedrigeren Betrag `ja`, über dem höheren `nein`, dazwischen `offen`. Ist der Nutzen nicht
  bezifferbar, gilt 1 000 000 Euro.
* **Verjährung:** Fristbeginn ist der Abschluss der strafbaren Tätigkeit (§ 31 Abs 1 VStG), Ende am Jahrestag. Fällt der
  Jahrestag auf einen freien Tag, ist offen, ob er sich verschiebt (materielle Frist). Endete die Tätigkeit vor dem 1. Mai
  2020, kann die Zeit des COVID-19-VwBG nicht eingerechnet werden; nach dem rechnerischen Ende ist dann `offen`.
* **Strafbarkeitsverjährung:** Zeiten nach § 31 Abs 2 VStG, die nicht eingerechnet werden, sind eine Eingabe (`hemmung`).

## Befunde

* **Für Pflichtverletzungen nach § 34a gilt eine längere Verjährung:** drei statt ein Jahr Verfolgungs- und fünf statt drei
  Jahre Strafbarkeitsverjährung (§ 34c).
* **Ohne Nutzen reicht der Rahmen des § 34a Abs 2 bis 1 000 000 Euro, mit beziffertem Nutzen kann er strittig sein**
  (`krnt_geldwaesche_rahmen_nutzen`).

## Rechtsprechung

Zu §§ 34 bis 34c K-SGAG ist noch keine Entscheidung herangezogen; die Lesarten sind Lesarten des Wortlauts.

## Nicht modelliert

* § 34 Abs 1 lit a bis g und Abs 3 lit a bis g als Tatbestände (welches Verhalten); Abs 5 (Versuch).
* § 34a Abs 2: welche Verstöße ‚schwerwiegend, wiederholt oder systematisch‘ sind (Eingabe) und die Liste der Bestimmungen
  des FM-GwG; Abs 3 (Veröffentlichung).
* § 34b (juristische Personen), § 34d (Ahndung), § 34e (Geldstrafen an das Land).
* § 20 und § 45 VStG, Kumulation nach § 22 VStG, Tilgung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 34a und 34c K-SGAG: Strafrahmen, Geldwäsche, Verjährung | `krnt_geldwaesche_rahmen_nutzen`, `krnt_strafrahmen_hoechst`

namespace AustrianLawLean.KrntSpAG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 34 gilt in der modellierten Fassung seit diesem Tag. -/
def giltAb34 : Datum := ⟨2024, 12, 10⟩

/-- § 34a und § 34c gelten seit diesem Tag. -/
def giltAb34a : Datum := ⟨2019, 12, 17⟩

/-! ## § 34: Strafrahmen -/

/-- Welche Gruppe von Übertretungen. -/
inductive Uebertretung where
  /-- § 34 Abs 1: Spielautomaten. -/
  | spielautomaten
  /-- § 34 Abs 3 lit a bis f: Glücksspielautomaten. -/
  | gluecksspielautomaten
  /-- § 34 Abs 3 lit g: Spielerkarte einem anderen überlassen oder fremde benützt. -/
  | spielerkarte
  deriving DecidableEq, Repr

/-- Geldstrafe in Cent (Mindest und Höchst) und Ersatzfreiheitsstrafe in Wochen. -/
structure Rahmen where
  mindestCent : Nat
  hoechstCent : Nat
  ersatzWochen : Nat
  deriving DecidableEq, Repr

/-- Der Strafrahmen nach § 34 Abs 2, 4 und 4a für eine Tat am `tattag`. -/
def rahmen (tattag : Datum) (u : Uebertretung) : Option Rahmen :=
  if Datum.le giltAb34 tattag then
    some (match u with
      | .spielautomaten => ⟨0, 1000000, 3⟩
      | .gluecksspielautomaten => ⟨200000, 2195000, 6⟩
      | .spielerkarte => ⟨0, 1000000, 3⟩)
  else none

/-- Gründe, aus denen die Tat keine Übertretung nach diesem Gesetz ist (§ 34 Abs 1 und 3 Einleitung). -/
structure Vorrang where
  gerichtlichStrafbar : Wertung
  anderswoStrenger : Wertung
  bundesgluecksspielUebertretung : Wertung

/-- Bleibt die Tat eine Übertretung nach diesem Gesetz? -/
def Vorrang.landesstrafe (v : Vorrang) : Wertung :=
  Wertung.nicht (Wertung.oder v.gerichtlichStrafbar (Wertung.oder v.anderswoStrenger v.bundesgluecksspielUebertretung))

/-- Ist ein gerichtlich strafbarer Tatbestand erfüllt, gilt das Landesgesetz nicht. -/
theorem krnt_gericht_hat_vorrang (v : Vorrang) (h : v.gerichtlichStrafbar = .ja) : v.landesstrafe = .nein := by
  cases hb : v.anderswoStrenger <;> cases hc : v.bundesgluecksspielUebertretung <;>
    simp [Vorrang.landesstrafe, h, hb, hc, Wertung.oder, Wertung.nicht]

example : (Vorrang.mk .ja .nein .offen).landesstrafe = .nein := krnt_gericht_hat_vorrang _ rfl

example : (Vorrang.mk .nein .nein .nein).landesstrafe = .ja ∧ (Vorrang.mk .nein .offen .nein).landesstrafe = .offen := by
  decide

/-- Ist eine Geldstrafe von `cent` für die Übertretung zulässig? Unter der Mindeststrafe `offen`, siehe Lesarten. -/
def geldstrafeZulaessig (tattag : Datum) (u : Uebertretung) (cent : Nat) : Option Wertung :=
  (rahmen tattag u).map fun r =>
    if r.hoechstCent < cent then .nein else if cent < r.mindestCent then .offen else .ja

/-- Kein Rahmen des § 34 reicht über 21 950 Euro. -/
theorem krnt_strafrahmen_hoechst (tattag : Datum) (u : Uebertretung) (cent : Nat) (h : 2195000 < cent) :
    geldstrafeZulaessig tattag u cent ≠ some .ja := by
  have h1 : 1000000 < cent := by omega
  unfold geldstrafeZulaessig rahmen
  split
  · cases u <;> simp [h, h1]
  · simp

example : geldstrafeZulaessig ⟨2025, 1, 1⟩ .gluecksspielautomaten 2195001 ≠ some .ja :=
  krnt_strafrahmen_hoechst _ _ _ (by decide)

/-- Grenzen: 2 000 und 21 950 Euro bei Glücksspielautomaten, 10 000 Euro bei Spielautomaten und Spielerkarte. -/
example :
    geldstrafeZulaessig ⟨2025, 1, 1⟩ .gluecksspielautomaten 2195000 = some .ja ∧
    geldstrafeZulaessig ⟨2025, 1, 1⟩ .gluecksspielautomaten 2195001 = some .nein ∧
    geldstrafeZulaessig ⟨2025, 1, 1⟩ .gluecksspielautomaten 200000 = some .ja ∧
    geldstrafeZulaessig ⟨2025, 1, 1⟩ .gluecksspielautomaten 199999 = some .offen ∧
    geldstrafeZulaessig ⟨2025, 1, 1⟩ .spielautomaten 1000000 = some .ja ∧
    geldstrafeZulaessig ⟨2025, 1, 1⟩ .spielautomaten 1000001 = some .nein ∧
    geldstrafeZulaessig ⟨2025, 1, 1⟩ .spielerkarte 1000001 = some .nein ∧
    geldstrafeZulaessig ⟨2024, 12, 9⟩ .spielautomaten 100 = none := by
  decide +kernel

/-! ## § 34a: Geldwäschepflichten -/

/-- Höchststrafe nach § 34a Abs 1 und der Fixbetrag nach Abs 2, in Cent. -/
def geldwaescheEinfachCent : Nat := 2200000
def geldwaescheSchwerCent : Nat := 100000000

/-- Ist eine Geldstrafe von `cent` nach § 34a zulässig? `schwer`: schwerwiegender, wiederholter oder systematischer Verstoß gegen
die in Abs 2 genannten Bestimmungen; `nutzenCent`: bezifferter Nutzen, sonst `none`. -/
def geldwaescheStrafeZulaessig (tattag : Datum) (schwer : Bool) (nutzenCent : Option Nat) (cent : Nat) : Option Wertung :=
  if Datum.le giltAb34a tattag then
    some (if !schwer then Wertung.ofBool (decide (cent ≤ geldwaescheEinfachCent))
      else match nutzenCent with
        | none => Wertung.ofBool (decide (cent ≤ geldwaescheSchwerCent))
        | some n =>
          if cent ≤ min geldwaescheSchwerCent (2 * n) then .ja
          else if max geldwaescheSchwerCent (2 * n) < cent then .nein
          else .offen)
  else none

/-- Bei beziffertem Nutzen entscheidet das Modell zwischen dem niedrigeren und dem höheren Rahmen nicht. -/
theorem krnt_geldwaesche_rahmen_nutzen (tattag : Datum) (ht : Datum.le giltAb34a tattag = true) (n cent : Nat)
    (hu : min geldwaescheSchwerCent (2 * n) < cent) (ho : cent ≤ max geldwaescheSchwerCent (2 * n)) :
    geldwaescheStrafeZulaessig tattag true (some n) cent = some .offen := by
  have h1 : ¬ cent ≤ min geldwaescheSchwerCent (2 * n) := by omega
  have h2 : ¬ max geldwaescheSchwerCent (2 * n) < cent := by omega
  simp [geldwaescheStrafeZulaessig, ht, h1, h2]

example : geldwaescheStrafeZulaessig ⟨2025, 1, 1⟩ true (some 100000000) 150000000 = some .offen :=
  krnt_geldwaesche_rahmen_nutzen _ (by decide +kernel) _ _ (by decide) (by decide)

/-- Grenzen: 22 000 Euro ohne Schwere; 1 000 000 Euro oder das Zweifache des Nutzens. -/
example :
    geldwaescheStrafeZulaessig ⟨2025, 1, 1⟩ false none 2200000 = some .ja ∧
    geldwaescheStrafeZulaessig ⟨2025, 1, 1⟩ false none 2200001 = some .nein ∧
    geldwaescheStrafeZulaessig ⟨2025, 1, 1⟩ true none 100000000 = some .ja ∧
    geldwaescheStrafeZulaessig ⟨2025, 1, 1⟩ true none 100000001 = some .nein ∧
    geldwaescheStrafeZulaessig ⟨2025, 1, 1⟩ true (some 80000000) 160000000 = some .offen ∧
    geldwaescheStrafeZulaessig ⟨2025, 1, 1⟩ true (some 80000000) 160000001 = some .nein ∧
    geldwaescheStrafeZulaessig ⟨2025, 1, 1⟩ true (some 80000000) 100000000 = some .ja ∧
    geldwaescheStrafeZulaessig ⟨2019, 12, 16⟩ false none 100 = none := by
  decide +kernel

/-! ## § 34c: Verjährung -/

/-- Endete die Tätigkeit vor dem 1. Mai 2020, kann die Zeit des COVID-19-VwBG nicht eingerechnet worden sein. -/
def vorMai2020 (abschluss : Datum) : Bool := Datum.lt abschluss ⟨2020, 5, 1⟩

/-- Ist am Tag `tag` Verfolgungsverjährung eingetreten? `verfolgt`: eine Verfolgungshandlung wurde innerhalb der drei Jahre
vorgenommen. -/
def verfolgungsverjaehrt (k : Fristkalender) (abschluss tag : Datum) (verfolgt : Wertung) : Option Wertung :=
  if Datum.le giltAb34a abschluss then
    let rechnerisch := (Datum.plusJahre abschluss 3).toTag
    let abgelaufen :=
      if tag.toTag ≤ rechnerisch then Wertung.nein
      else if vorMai2020 abschluss then .offen
      else Wertung.nicht ((Ende.aus rechnerisch (Regel.avg33.ende k rechnerisch).spaet).rechtzeitig tag.toTag)
    some (Wertung.und (Wertung.nicht verfolgt) abgelaufen)
  else none

/-- Mit einer rechtzeitigen Verfolgungshandlung tritt keine Verfolgungsverjährung ein. -/
theorem krnt_verfolgung_hindert_verjaehrung (k : Fristkalender) (abschluss tag : Datum)
    (h : Datum.le giltAb34a abschluss = true) : verfolgungsverjaehrt k abschluss tag .ja = some .nein := by
  unfold verfolgungsverjaehrt
  simp only [h, ite_true]
  generalize (if tag.toTag ≤ (Datum.plusJahre abschluss 3).toTag then Wertung.nein
    else if vorMai2020 abschluss then .offen
    else Wertung.nicht ((Ende.aus (Datum.plusJahre abschluss 3).toTag
      (Regel.avg33.ende k (Datum.plusJahre abschluss 3).toTag).spaet).rechtzeitig tag.toTag)) = a
  cases a <;> rfl

example : verfolgungsverjaehrt (argKalender .offen) ⟨2022, 3, 1⟩ ⟨2030, 1, 1⟩ .ja = some .nein :=
  krnt_verfolgung_hindert_verjaehrung _ _ _ (by decide +kernel)

/-- Abschluss am 1. März 2022: am 1. März 2025 (Samstag) nicht, bis Montag, 3. März `offen`, ab 4. März verjährt. -/
example :
    verfolgungsverjaehrt (argKalender .offen) ⟨2022, 3, 1⟩ ⟨2025, 3, 1⟩ .nein = some .nein ∧
    verfolgungsverjaehrt (argKalender .offen) ⟨2022, 3, 1⟩ ⟨2025, 3, 3⟩ .nein = some .offen ∧
    verfolgungsverjaehrt (argKalender .offen) ⟨2022, 3, 1⟩ ⟨2025, 3, 4⟩ .nein = some .ja ∧
    verfolgungsverjaehrt (argKalender .offen) ⟨2020, 1, 10⟩ ⟨2023, 1, 11⟩ .nein = some .offen ∧
    verfolgungsverjaehrt (argKalender .offen) ⟨2019, 12, 16⟩ ⟨2025, 1, 1⟩ .nein = none := by
  decide +kernel

/-- Ist am Tag `tag` Strafbarkeitsverjährung eingetreten? `hemmung`: Zeiten nach § 31 Abs 2 VStG sind nicht einzurechnen. -/
def strafbarkeitVerjaehrt (abschluss tag : Datum) (hemmung : Wertung) : Option Wertung :=
  if Datum.le giltAb34a abschluss then
    some (if Datum.le tag (Datum.plusJahre abschluss 5) then .nein
      else if vorMai2020 abschluss then .offen
      else if hemmung = .nein then .ja else .offen)
  else none

/-- Innerhalb der fünf Jahre ist nie verjährt. -/
theorem krnt_fuenf_jahre_strafbar (abschluss tag : Datum) (h : Datum.le giltAb34a abschluss = true)
    (ht : Datum.le tag (Datum.plusJahre abschluss 5) = true) (hemmung : Wertung) :
    strafbarkeitVerjaehrt abschluss tag hemmung = some .nein := by
  simp [strafbarkeitVerjaehrt, h, ht]

example : strafbarkeitVerjaehrt ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ .offen = some .nein :=
  krnt_fuenf_jahre_strafbar _ _ (by decide +kernel) (by decide +kernel) _

example : strafbarkeitVerjaehrt ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ .nein = some .ja ∧
    strafbarkeitVerjaehrt ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ .ja = some .offen ∧
    strafbarkeitVerjaehrt ⟨2020, 3, 1⟩ ⟨2025, 3, 2⟩ .nein = some .offen ∧
    strafbarkeitVerjaehrt ⟨2019, 1, 1⟩ ⟨2025, 3, 2⟩ .nein = none := by
  decide +kernel

end AustrianLawLean.KrntSpAG.Strafen
