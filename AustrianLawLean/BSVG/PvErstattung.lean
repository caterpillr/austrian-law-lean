import AustrianLawLean.GSVG.PvBemessung
import AustrianLawLean.GSVG.Beitragsgrundlage

/-!
# BSVG: Erstattung von Beiträgen in der Pensionsversicherung (§ 118b)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 118b (`NOR40264421`). BGBl. I Nr. 146/2026 ändert den Paragraphen nicht (§ 424 betrifft nur § 24 Abs 6).

Ergänzend gelesen: § 287 Abs 8 BSVG (Beiträge für Zeiträume vor 2005: alte Fassung), nicht gerechnet.

**Personenkreis:** Versicherte, die in einem Kalenderjahr Pflichtbeiträge nach diesem Gesetz (allein oder neben ASVG oder
GSVG/FSVG) gezahlt haben. Wer nur ASVG- oder GSVG/FSVG-Beiträge zahlte, erhält nach § 70 ASVG oder § 127b GSVG
(`GSVG.PvBemessung`).

**Verhältnis zu § 127b GSVG:** Das BSVG erfasst auch den Fall, dass nur die BSVG-Erwerbstätigkeiten die Grenze überschreiten,
und erstattet die BSVG-Beiträge nur in der Höhe, in der die versicherte Person sie trägt.

Zitate:
* **§ 118b Abs 1 BSVG:** „die Summe der monatlichen Höchstbeitragsgrundlagen nach § 48 GSVG für die im Kalenderjahr liegenden
  Beitragsmonate der Pflichtversicherung“.
* **§ 118b Abs 2 Z 3 BSVG:** „in jener Höhe, in der die Beiträge von der versicherten Person zu tragen sind,“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz, `BSVG §118b`): 0 Treffer. VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Annahmen:** (1) Beträge in Cent. (2) Die auf den Überschreitungsbetrag entfallenden Beiträge sind Eingaben, mit dem
Aufwertungsfaktor nach § 45 schon aufgewertet. (3) Die Höchstbeitragsgrundlage 2027 je Monat ist das 35fache der täglichen
Höchstbeitragsgrundlage (`GSVG.Beitragsgrundlage.hbgMonat2027`, 8 645 Euro).

## Nicht modelliert

Nichts: Alle Stellen sind zugeordnet.

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`, ein Prozess): alle gültigen Mutanten getötet.
-/

-- Modultabelle: § 118b BSVG | `nur_bsvg_erstattung`, `ohne_bsvg_keine`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvErstattung

open AustrianLawLean.Grundlagen (Datum)

/-- Welche Pflichtversicherungen im Jahr Beiträge ergaben (§ 118b Abs 1 und 4). -/
inductive Lage where
  /-- Z 1: nur nach dem BSVG. -/
  | nurBsvg
  /-- Z 2: ASVG und BSVG. -/
  | asvgUndBsvg
  /-- Z 3: GSVG oder FSVG und BSVG. -/
  | gsvgUndBsvg
  /-- Abs 4: Anrechnungsbetrag nach § 13 BBezG, sinngemäß. -/
  | anrechnungUndBsvg
  /-- Ausschließlich ASVG oder GSVG/FSVG. -/
  | ohneBsvg
  deriving DecidableEq

/-- § 118b Abs 1 und Abs 2 letzter Satz: Überschreitungsbetrag des Kalenderjahres in Cent: Summe aller Grundlagen samt
Sonderzahlungen über der Summe der monatlichen Höchstbeitragsgrundlagen (`monatsHoechstSumme`, sich deckende Monate nur
einmal). Ist das APG anzuwenden und bestand die Pflichtversicherung das ganze Jahr, statt dessen der Jahresbetrag nach § 12
Abs 1 Satz 2 APG (`jahresHoechstApg`). `none` ohne BSVG-Beiträge; `some 0`, wenn nichts überschritten ist.
    @key p118b/abs1/satz1
    @key p118b/abs1/z1
    @key p118b/abs1/z2
    @key p118b/abs1/z3
    @key p118b/abs1/s1/satz1
    @key p118b/abs1/s1/satz2
    @key p118b/abs2/s1/satz2
    @key p118b/abs4 -/
def ueberschreitung (lage : Lage) (apg ganzjaehrig : Bool) (summeGrundlagen monatsHoechstSumme jahresHoechstApg : Nat) :
    Option Nat :=
  if lage = .ohneBsvg then none
  else some (summeGrundlagen - (if apg && ganzjaehrig then jahresHoechstApg else monatsHoechstSumme))

/-- § 118b Abs 2 Z 1 bis 3: Erstattung in Hundertstelcent: 45 % der ASVG-Beiträge, die GSVG- oder FSVG-Beiträge ganz, die
BSVG-Beiträge in der Höhe, in der die Person sie trägt.
    @key p118b/abs2/satz1
    @key p118b/abs2/z1
    @key p118b/abs2/z2
    @key p118b/abs2/z3 -/
def erstattungHundertstelCent (asvgBeitraege gsvgBeitraege bsvgEigenanteil : Nat) : Nat :=
  GSVG.PvBemessung.erstattungHundertstelCent asvgBeitraege gsvgBeitraege + 100 * bsvgEigenanteil

/-- § 118b Abs 2 Schlussteil Satz 1: letzter Tag der Erstattung: 30. Juni nach dem Jahr der gänzlichen Entrichtung, erstmals
2020 für 2019.
    @key p118b/abs2/s1/satz1 -/
def erstattungBis (jahrVollEntrichtet : Nat) : Option Datum := GSVG.PvBemessung.erstattungBis jahrVollEntrichtet

/-- Die Summe der monatlichen Höchstbeitragsgrundlagen 2027 für `monate` Beitragsmonate, in Cent (§ 48 GSVG). -/
def hoechstSumme2027 (monate : Nat) : Nat :=
  monate * GSVG.Beitragsgrundlage.hbgMonat2027 ASVG.Beitragsgrundlage.aufwertungszahl2027

/-- Schon zwei BSVG-Tätigkeiten allein können einen Erstattungsbetrag ergeben, anders als nach dem GSVG, wo `none` steht. -/
theorem nur_bsvg_erstattung :
    ueberschreitung .nurBsvg false false 11000000 (hoechstSumme2027 12) 0 = some 626000 ∧
    GSVG.PvBemessung.ueberschreitung false false false false 11000000 (hoechstSumme2027 12) 0 = none ∧
    ueberschreitung .asvgUndBsvg false false 10374000 (hoechstSumme2027 12) 0 = some 0 ∧
    ueberschreitung .gsvgUndBsvg false false 10374001 (hoechstSumme2027 12) 0 = some 1 ∧
    ueberschreitung .anrechnungUndBsvg false false 100 40 0 = some 60 ∧
    ueberschreitung .asvgUndBsvg true true 100 40 70 = some 30 ∧
    ueberschreitung .asvgUndBsvg true false 100 40 70 = some 60 ∧
    ueberschreitung .asvgUndBsvg false true 100 40 70 = some 60 := by decide

theorem ohne_bsvg_keine (a g : Bool) (s m j : Nat) : ueberschreitung .ohneBsvg a g s m j = none := by
  simp [ueberschreitung]

theorem anteile_und_frist :
    erstattungHundertstelCent 1000 2000 3000 = 545000 ∧ erstattungBis 2019 = some ⟨2020, 6, 30⟩ ∧
    erstattungBis 2018 = none ∧ erstattungBis 2027 = some ⟨2028, 6, 30⟩ ∧ hoechstSumme2027 1 = 864500 := by decide

end AustrianLawLean.BSVG.PvErstattung
