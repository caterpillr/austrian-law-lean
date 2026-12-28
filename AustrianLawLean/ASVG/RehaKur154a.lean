import AustrianLawLean.ASVG.Rehabilitationsgeld143a
import AustrianLawLean.Grundlagen.Wertung

/-!
# Rehabilitation, Gesundheitsförderung und Kur in der Krankenversicherung (§§ 154a bis 156 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 154a (`NOR40264346`), § 154b
(`NOR40150944`), § 155 (`NOR40264347`), § 156 (`NOR40150953`). Zuzahlungsbeträge rechnet das Modell für 2020 bis 2027 (bis 2026 im RIS in den
Anmerkungen, 2027 nach BGBl II Nr 386/2026), die Einkommensgrenzen nur für die Jahre, für die der Richtsatz belegt ist (2025 bis 2027); andere Jahre `none`.

Zitate:
* **§ 154a Abs 1 ASVG:** „im Anschluß an die Krankenbehandlung nach pflichtgemäßem Ermessen und nach Maßgabe des § 133 Abs. 2
  medizinische Maßnahmen der Rehabilitation“
* **§ 154a Abs 7 Satz 1 ASVG:** „so haben diese eine Zuzahlung zu leisten.“
* **§ 154a Abs 7 Z 1 und 2 ASVG:** „wenn das Erwerbseinkommen oder die Pension monatlich den Betrag nach § 293 Abs. 1 lit. a sublit. bb
  zuzüglich 581,38 € nicht übersteigt;“ „nicht aber den Betrag nach § 293 Abs. 1 lit. a sublit. bb zuzüglich 1 162,77 € übersteigt;“
* **§ 154a Abs 7 letzter Satz ASVG:** „darf für jede versicherte (pensionsbeziehende, angehörige) Person für höchstens 28 Tage pro
  Kalenderjahr eingehoben werden.“
* **§ 155 Abs 1 ASVG:** „Maßnahmen zur Festigung der Gesundheit gewähren.“
* **§ 155 Abs 3 Satz 1 ASVG:** „deren Höhe sich nach § 154a Abs. 7 zweiter bis vierter Satz richtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §154a‘: 4 Treffer, ‚§155‘: 2 Treffer, alle gelesen; ‚§154b‘ und ‚§156‘: 0 Treffer
unter der Norm). VwGH und VfGH nicht abgefragt.
* **OGH RS0128669** (`ECLI:AT:OGH0002:2013:RS0128669`): »Zwischen der Krankenbehandlung und medizinischen Maßnahmen der Rehabilitation muss ein entsprechender zeitlicher Konnex bestehen.«
* **OGH RS0117386** (`ECLI:AT:OGH0002:2003:RS0117386`): »Bei Pflichtleistungen ohne individuellen Rechtsanspruch kann in Ansehung dieser Leistungen gegen eine Ermessensentscheidung des Versicherungsträgers beim Arbeits- und Sozialgericht Klage wegen gesetzwidriger Ermessensübung erhoben werden«
* **OGH RS0084234** (`ECLI:AT:OGH0002:1987:RS0084234`): »Die Erbringung von Leistungen im Rahmen von vorbeugenden Maßnahmen nach dieser Gesetzesstelle ist in das Ermessen des Versicherungsträgers gestellt.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **28-Tage-Grenze bei der Kur:** § 155 Abs 3 Satz 1 verweist für die Höhe der Zuzahlung auf § 154a Abs 7 zweiter bis vierter Satz; die
  Grenze von 28 Tagen steht im fünften (letzten) Satz. Satz 2 des § 155 Abs 3 wiederholt von diesem Satz nur die Vorauszahlung. Nach dem
  Wortlaut gilt die Grenze für die Rehabilitation; für die Kur sagt der Verweis nichts. Das Modell führt für die Kur beide Lesarten.

## Befunde

* **Reha-Anspruch (`asvg_reha_nie_ja`):** Die Rehabilitation wird nach pflichtgemäßem Ermessen gewährt; kein individueller
  Anspruch, aber eine Klage wegen gesetzwidriger Ermessensübung (RS0117386).
* **Zuzahlung (`asvg_zuzahlung_2026`):** 2026 je nach Einkommen 11,06, 18,96 oder 26,87 Euro je Verpflegstag,
  2027 11,57, 19,83 oder 28,11 Euro (`asvg_zuzahlung_reihen`).

## Annahmen und Lesarten

* Die Stufen werden am monatlichen Erwerbseinkommen oder an der Pension gemessen; Zuschläge (581,38 und 1162,77 Euro) stehen fest im Text
  und werden nicht aufgewertet (Abs 7 wertet nach seinem Wortlaut nur die Zuzahlungsbeträge auf).
* Die Sonderregel bei besonderer sozialer Schutzbedürftigkeit (Absehen oder Herabsetzen nach Richtlinien des Dachverbandes) ist Eingabe.
* Die 28 Tage gelten je Kalenderjahr: Ein Aufenthalt über den Jahreswechsel wird nach Jahren getrennt gezählt.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p154a/abs2/satz1: Aufzählung der Maßnahmen ohne eigene Voraussetzung.
* @nicht-modelliert 10008147/p154a/abs2/z1: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p154a/abs2/z2: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p154a/abs2/z3/satz1: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p154a/abs2/z3/satz2: Anmerkung über die aufgehobene Z 4.
* @nicht-modelliert 10008147/p154a/abs2/s1: Kann-Regel über Reisekosten nach der Satzung.
* @nicht-modelliert 10008147/p154a/abs3: Antragsweg über Pensions- und Unfallversicherung; Verfahren zwischen Trägern.
* @nicht-modelliert 10008147/p154a/abs4/satz1: Übertragung an einen Pensionsversicherungsträger; Organisation.
* @nicht-modelliert 10008147/p154a/abs4/satz2: Kostenersatz zwischen Trägern.
* @nicht-modelliert 10008147/p154a/abs4/satz3: Pauschalbeträge zwischen Trägern.
* @nicht-modelliert 10008147/p154a/abs5: Koordination der Träger.
* @nicht-modelliert 10008147/p154a/abs6: Abgrenzung der Aufgaben.
* @nicht-modelliert 10008147/p154b/abs1/satz1: Programmsatz zu Gesundheitsförderung und Prävention.
* @nicht-modelliert 10008147/p154b/abs1/satz2: Programme.
* @nicht-modelliert 10008147/p154b/abs2: Vereinbarungen mit anderen Einrichtungen.
* @nicht-modelliert 10008147/p154b/abs3: Beteiligung an Einrichtungen.
* @nicht-modelliert 10008147/p155/abs2/satz1: ‚insbesondere‘: Beispiele ohne eigene Voraussetzung.
* @nicht-modelliert 10008147/p155/abs2/z1: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p155/abs2/z2/satz1: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p155/abs2/z2/lita: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p155/abs2/z2/litb: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p155/abs2/z3: Kann-Regel über Reisekosten.
* @nicht-modelliert 10008147/p155/abs3/satz2: Zeitpunkt der Vorauszahlung; keine prüfbare Rechtsfolge im Modell.
* @nicht-modelliert 10008147/p155/abs4/satz1: Zuschüsse nach Richtlinien des Dachverbandes; Kann-Regel.
* @nicht-modelliert 10008147/p155/abs4/satz2: Anmerkung über den aufgehobenen Abs 5.
* @nicht-modelliert 10008147/p156/abs1/satz1: Freiwillige Leistungen.
* @nicht-modelliert 10008147/p156/abs1/z1: Katalog freiwilliger Leistungen.
* @nicht-modelliert 10008147/p156/abs1/z2: Katalog freiwilliger Leistungen.
* @nicht-modelliert 10008147/p156/abs1/z3: Katalog freiwilliger Leistungen.
* @nicht-modelliert 10008147/p156/abs1/z4: Kann-Regel über Reisekosten.
* @nicht-modelliert 10008147/p156/abs2: Vereinbarungen mit anderen Einrichtungen.
* @nicht-modelliert 10008147/p156/abs3: Beteiligung an Einrichtungen.
-/

-- Modultabelle: §§ 154a bis 156 ASVG (Rehabilitation, Kur, Zuzahlung), OGH RS0117386, RS0128669 | `asvg_reha_nie_ja`, `asvg_zuzahlung_2026`, `asvg_kur_grenze_lesarten`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.RehaKur154a

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 154a Abs 1: Rehabilitation im Anschluss an die Krankenbehandlung nach pflichtgemäßem Ermessen; ohne zeitlichen Konnex
    (RS0128669) nicht. Nie `ja`: kein individueller Anspruch.
    @key 10008147/p154a/abs1 -/
def reha (zeitlicherKonnex : Wertung) : Wertung := if zeitlicherKonnex = nein then nein else offen

theorem asvg_reha_nie_ja (w : Wertung) : reha w ≠ ja := by cases w <;> decide

theorem asvg_reha_ohne_konnex : reha nein = nein ∧ reha ja = offen := by decide

/-- Zuzahlung je Verpflegstag in Cent je Stufe (1 bis 3): die jährlich aufgewerteten Beträge (bis 2026 RIS-Anmerkungen,
    2027: BGBl II Nr 386/2026).
    @key 10008147/p154a/abs7/z3/satz2
    @key 10008147/p154a/abs7/z3/satz5 -/
def zuzahlungTag : Nat → Nat → Option Nat
  | 2020, 1 => some 862 | 2020, 2 => some 1477 | 2020, 3 => some 2094
  | 2021, 1 => some 890 | 2021, 2 => some 1526 | 2021, 3 => some 2163
  | 2022, 1 => some 909 | 2022, 2 => some 1558 | 2022, 3 => some 2208
  | 2023, 1 => some 937 | 2023, 2 => some 1606 | 2023, 3 => some 2276
  | 2024, 1 => some 970 | 2024, 2 => some 1662 | 2024, 3 => some 2356
  | 2025, 1 => some 1031 | 2025, 2 => some 1767 | 2025, 3 => some 2504
  | 2026, 1 => some 1106 | 2026, 2 => some 1896 | 2026, 3 => some 2687
  | 2027, 1 => some 1157 | 2027, 2 => some 1983 | 2027, 3 => some 2811
  | _, _ => none

/-- § 154a Abs 7 Satz 2 und Z 1 bis 3: Stufe nach dem monatlichen Erwerbseinkommen oder der Pension (Cent): bis Richtsatz plus
    581,38 Euro Stufe 1, bis Richtsatz plus 1162,77 Euro Stufe 2, darüber 3. Der Richtsatz ist der des Jahres (§ 293 Abs 1 lit a
    sublit bb).
    @key 10008147/p154a/abs7/satz2
    @key 10008147/p154a/abs7/z1
    @key 10008147/p154a/abs7/z2
    @key 10008147/p154a/abs7/z3/satz1 -/
def stufe (jahr einkommenMonat : Nat) : Option Nat :=
  (Rehabilitationsgeld143a.richtsatz jahr).map (fun r =>
    if einkommenMonat ≤ r + 58138 then 1 else if einkommenMonat ≤ r + 116277 then 2 else 3)

theorem asvg_stufen_2026 :
    stufe 2026 188977 = some 1 ∧ stufe 2026 188978 = some 2 ∧ stufe 2026 247116 = some 2 ∧ stufe 2026 247117 = some 3 ∧
    stufe 2024 100000 = none := by decide

/-- § 154a Abs 7 Satz 1 und 2 und Satz 3 nach den Ziffern: Die Zuzahlung eines Verpflegstags: Versicherte, Pensionsbezieher und
    Angehörige, die auf Rechnung der Kasse in einer Reha-Einrichtung sind; bei besonderer sozialer Schutzbedürftigkeit nach Richtlinien
    weniger oder keine (`none`: nicht berechnet).
    @key 10008147/p154a/abs7/satz1
    @key 10008147/p154a/abs7/z3/satz3 -/
def zuzahlung (jahr einkommenMonat : Nat) (aufKassenrechnung sozialSchutzbeduerftig : Bool) : Option Nat :=
  if !aufKassenrechnung then some 0
  else if sozialSchutzbeduerftig then none
  else (stufe jahr einkommenMonat).bind (zuzahlungTag jahr)

theorem asvg_zuzahlung_2026 :
    zuzahlung 2026 150000 true false = some 1106 ∧ zuzahlung 2026 200000 true false = some 1896 ∧
    zuzahlung 2026 300000 true false = some 2687 ∧ zuzahlung 2026 150000 true true = none ∧ zuzahlung 2026 150000 false false = some 0 := by
  decide

/-- § 154a Abs 7 letzter Satz: Für höchstens 28 Tage je Kalenderjahr und Person wird die Zuzahlung eingehoben. `bisherImJahr`: in
    diesem Kalenderjahr schon eingehobene Tage; `neu`: Tage des Aufenthalts in diesem Jahr.
    @key 10008147/p154a/abs7/z3/satz4 -/
def zuzahlungspflichtigeTage (bisherImJahr neu : Nat) : Nat := min neu (28 - bisherImJahr)

theorem asvg_hoechstens_28_tage :
    zuzahlungspflichtigeTage 0 35 = 28 ∧ zuzahlungspflichtigeTage 21 14 = 7 ∧ zuzahlungspflichtigeTage 28 5 = 0 := by decide

/-- Aufenthalt über den Jahreswechsel: die beiden Jahresteile werden getrennt begrenzt. -/
def ueberJahreswechsel (bisherAltesJahr tageAlt tageNeu : Nat) : Nat × Nat :=
  (zuzahlungspflichtigeTage bisherAltesJahr tageAlt, zuzahlungspflichtigeTage 0 tageNeu)

theorem asvg_jahreswechsel_getrennt : ueberJahreswechsel 20 15 10 = (8, 10) := by decide

/-- Lesarten zur 28-Tage-Grenze bei der Kur. -/
inductive KurLesart where
  /-- § 155 Abs 3 verweist nur auf Satz 2 bis 4 des § 154a Abs 7. -/
  | wortlaut
  /-- Die Grenze gilt entsprechend. -/
  | entsprechend
  deriving DecidableEq, Repr

/-- § 155 Abs 3 Satz 1: Zuzahlungspflichtige Kurtage (Kur in einer Einrichtung nach Abs 2 Z 1 oder 2 auf Kassenrechnung, nicht bei
    bloßem Zuschuss); Höhe je Tag wie `zuzahlung`.
    @key 10008147/p155/abs3/satz1 -/
def kurTage (l : KurLesart) (bisherImJahr neu : Nat) (nurZuschuss : Bool) : Nat :=
  if nurZuschuss then 0
  else match l with
    | .wortlaut => neu
    | .entsprechend => zuzahlungspflichtigeTage bisherImJahr neu

theorem asvg_kur_grenze_lesarten :
    kurTage .wortlaut 20 22 false = 22 ∧ kurTage .entsprechend 20 22 false = 8 ∧ kurTage .wortlaut 0 22 true = 0 := by decide

/-- § 155 Abs 1: Maßnahmen zur Festigung der Gesundheit ‚können‘ gewährt werden: nie ein Anspruch.
    @key 10008147/p155/abs1 -/
def kur (finanziellVertretbar : Wertung) : Wertung := if finanziellVertretbar = nein then nein else offen

theorem asvg_kur_nie_ja (w : Wertung) : kur w ≠ ja := by cases w <;> decide

/-- Alle Zuzahlungsbeträge 2020 bis 2027 (Cent, Stufe 1 bis 3); sonst nicht belegt. -/
theorem asvg_zuzahlung_reihen :
    ([2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026, 2027, 2028].map (fun j => (zuzahlungTag j 1, zuzahlungTag j 2, zuzahlungTag j 3))) =
      [(none, none, none), (some 862, some 1477, some 2094), (some 890, some 1526, some 2163), (some 909, some 1558, some 2208),
        (some 937, some 1606, some 2276), (some 970, some 1662, some 2356), (some 1031, some 1767, some 2504),
        (some 1106, some 1896, some 2687), (some 1157, some 1983, some 2811), (none, none, none)] ∧
    zuzahlungTag 2026 0 = none ∧ zuzahlungTag 2026 4 = none := by
  decide

/-- Die Kur ist nie `ja`, und im neuen Jahr zählt die 28-Tage-Grenze von vorn. -/
theorem asvg_kur_und_jahreswechsel :
    kur ja = offen ∧ kur offen = offen ∧ kur nein = nein ∧ ueberJahreswechsel 28 10 40 = (0, 28) := by
  decide

end AustrianLawLean.ASVG.RehaKur154a
