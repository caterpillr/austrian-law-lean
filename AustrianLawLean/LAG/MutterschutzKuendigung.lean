import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.MSchG.BefristungEntgelt10
import AustrianLawLean.LAG.Elternkarenz

/-!
# Landarbeitsgesetz 2021: Stillzeit, Kündigungs- und Entlassungsschutz, Befristung und Entgelt (§§ 176 bis 180 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 176 (`NOR40232795`), § 177 (`NOR40232796`), § 178 (`NOR40232797`), § 179 (`NOR40232798`), § 180 (`NOR40262525`).

Zitate:
* **§ 177 Abs 3 Satz 1 LAG** (gekürzt): unwirksam, wenn die Schwangerschaft „binnen fünf Arbeitstagen nach Ausspruch der Kündigung“, bei schriftlicher nach Zustellung, bekanntgegeben wird.
* **§ 179 Satz 1 LAG** (gekürzt): Entlassung nur aus den „im § 109 Abs. 2 ausdrücklich angeführten Gründen nach Zustimmung des Gerichtes“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt. Entscheidungen zum MSchG sind Entscheidungen zu einem anderen Gesetz.

## Vergleich mit dem MSchG

| LAG | MSchG | Ergebnis |
|---|---|---|
| § 176 | § 9 | Die 45 Minuten nur für Arbeitnehmerinnen, die nicht in Hausgemeinschaft mit dem Arbeitgeber leben: **abweichend** |
| § 177 | § 10 | Das LAG kennt **keine** Zustimmung des Gerichts zur Kündigung (§ 10 Abs 3 MSchG): `lag_kuendigung`, **abweichend** |
| § 178 | § 10a | gleich in Wortlaut der Gründe; vorübergehende Mehrarbeit nur aus MSchG-Rechtsprechung: offen |
| § 179 | § 12 | nur Gründe des § 109 Abs 2, Zustimmung nur vorher |
| § 180 | § 14 | gleich im Aufbau (13 Wochen, Wochengeld, aliquote Sonderbezüge) |

Während einer Karenz gilt nach Ende des Schutzes der §§ 177 und 179 der Schutz des § 40 (`LAG.Elternkarenz.lag_karenzSchutz`).

## Annahmen und Lesarten

1. Arbeitstage sind eine Eingabe.
2. § 177 Abs 3 Satz 3: Ob eine fristgerechte Bekanntgabe ohne gleichzeitigen Nachweis unwirksam ist, sagt der Wortlaut nicht: offen.
3. § 180 Abs 3 und 4 gelten in der Fassung BGBl. I Nr. 64/2024 seit 5. Juli 2024 (§ 430 Abs 12); früher offen.
4. § 176 Abs 1 Satz 2: Die Beschränkung auf Arbeitnehmerinnen, die nicht in Hausgemeinschaft leben, wird auch auf den Halbsatz ab acht Stunden bezogen; in der Hausgemeinschaft ist nichts beziffert.

## Nicht modelliert

* `@nicht-modelliert 20011524/p177/abs2/satz2: Ärztliche Bescheinigung über die Fehlgeburt auf Verlangen, Folge nicht genannt.`
* `@nicht-modelliert 20011524/p180/abs3/satz2: Ein Zuschuss zum Krankengeld bleibt unberührt.`
* `@nicht-modelliert 20011524/p177/abs5: Verweis auf § 55 (Dienstwohnung).`
* `@nicht-modelliert 20011524/p179/t1/satz2: Berücksichtigung des Gemütszustands ist eine Wertung.`
* `@nicht-modelliert 20011524/p179/t1/satz3: Verweis auf § 55.`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 176 bis 180 LAG (Stillzeit, Kündigungsschutz, Entlassungsschutz, befristete Verhältnisse) | `lag_keine_zustimmung_zur_kuendigung`, `lag_bekanntgabe_grenzen`, `lag_stillzeit_grenzen`

namespace AustrianLawLean.LAG.MutterschutzKuendigung

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.MSchG

/-- § 176 Abs 1: Die Dauern der Stillzeit in Minuten je Tag. `none`: Das Gesetz beziffert nichts (erforderliche Zeit).
    @key 20011524/p176/abs1/satz1, 20011524/p176/abs1/satz2 -/
def lag_stillzeit (verlangt hausgemeinschaft stillgelegenheit zweimalVerlangt : Bool) (arbeitsMinuten : Nat) : Option (List Nat) :=
  if !verlangt then some []
  else if hausgemeinschaft || arbeitsMinuten ≤ 270 then none
  else if 480 ≤ arbeitsMinuten && zweimalVerlangt then
    (if stillgelegenheit then some [45, 45] else some [90])
  else some [45]

/-- § 176 Abs 2: Ist die Stillzeit korrekt gewährt? Kein Verdienstausfall, kein Vor- oder Nacharbeiten, keine Anrechnung auf Pausen.
    @key 20011524/p176/abs2/satz1, 20011524/p176/abs2/satz2 -/
def lag_stillzeitGewaehrtOk (verdienstausfall nachgearbeitet aufPausenAngerechnet : Bool) : Bool :=
  !verdienstausfall && !nachgearbeitet && !aufPausenAngerechnet

/-- Die Folge einer Kündigung durch den Arbeitgeber. -/
inductive Folge
  | keinSchutz
  | wirksam
  | rechtsunwirksam
  deriving DecidableEq, Repr

/-- § 177 Abs 1 bis 3: Kündigung bei Schwangerschaft, nach Entbindung (vier Monate) oder Fehlgeburt (vier Wochen). `kenntnis` betrifft Abs 1, `bekanntgegeben` die rechtzeitige Nachmeldung nach Abs 3. Bei der Fehlgeburt kommt es nicht auf die Kenntnis an (Abs 2).
    @key 20011524/p177/abs1, 20011524/p177/abs2/satz1, 20011524/p177/abs3/satz1 -/
def lag_kuendigung (lage : Mutterschutz.Lage) (kenntnis bekanntgegeben : Bool) : Folge :=
  if !Mutterschutz.inSchutzfrist lage then .keinSchutz
  else
    let fehlgeburt := match lage with | .nachFehlgeburt _ => true | _ => false
    if fehlgeburt || kenntnis || bekanntgegeben then .rechtsunwirksam else .wirksam

/-- § 177 Abs 3: Ist die Bekanntgabe rechtzeitig? Binnen fünf Arbeitstagen nach dem Ausspruch, bei schriftlicher Kündigung nach der Zustellung, oder unmittelbar nach Wegfall eines nicht zu vertretenden Hindernisses. Bei einer schriftlichen Bekanntgabe zählt `arbeitstage` bis zur Aufgabe bei der Post, bei einer mündlichen bis zu dem Tag, an dem der Arbeitgeber davon erfährt.
    @key 20011524/p177/abs3/satz2, 20011524/p177/abs3/satz4 -/
def lag_bekanntgabeRechtzeitig (arbeitstage : Nat) (verhindertUnverschuldet unmittelbarNachgeholt : Bool) : Bool :=
  decide (arbeitstage ≤ 5) || (verhindertUnverschuldet && unmittelbarNachgeholt)

/-- § 177 Abs 3 Satz 3: Mit der Einwendung ist ein Nachweis zu erbringen. Fehlt er, ist die Folge offen.
    @key 20011524/p177/abs3/satz3 -/
def lag_nachweisFolge (nachweisBeigelegt : Bool) : Wertung := if nachweisBeigelegt then .ja else .offen

/-- § 177 Abs 4: Ist die einvernehmliche Auflösung wirksam? Schriftform, bei Minderjährigen zusätzlich die Bescheinigung über die Belehrung.
    @key 20011524/p177/abs4/satz1, 20011524/p177/abs4/satz2 -/
def lag_einvernehmlichFormOk (schriftlich minderjaehrig bescheinigung : Bool) : Bool :=
  schriftlich && (!minderjaehrig || bescheinigung)

/-- § 178 Abs 2: Ist die Befristung sachlich gerechtfertigt? Vorübergehende Mehrarbeit nennt Abs 2 nicht: offen.
    @key 20011524/p178/abs2 -/
def lag_befristungGerechtfertigt (g : BefristungEntgelt10.Grund) : Wertung :=
  match g with
  | .voruebergehendeMehrarbeit => .offen
  | g => BefristungEntgelt10.gerechtfertigt g

/-- § 178 Abs 1: Wird der Ablauf des befristeten Verhältnisses gehemmt? Nur wenn der Ablauf zwischen der Meldung und dem Beginn des Verbots liegt und die Befristung nicht gerechtfertigt ist. Ergebnis: `.ja` gehemmt bis zum Verbotsbeginn, `.nein` endet wie vereinbart, `.offen`.
    @key 20011524/p178/abs1 -/
def lag_ablaufGehemmt (g : BefristungEntgelt10.Grund) (ablauf meldung verbot : Datum) : Wertung :=
  if Datum.lt ablauf verbot && Datum.le meldung ablauf then Wertung.nicht (lag_befristungGerechtfertigt g) else .nein

/-- § 178 Abs 3: Bei Hemmung und Verbot nach § 171 Abs 1, 2 oder § 174 Abs 1 besteht Anspruch auf Wochengeld nach dem ASVG.
    @key 20011524/p178/abs3 -/
def lag_wochengeldBeiHemmung (gehemmt verbot : Bool) : Bool := gehemmt && verbot

/-- § 179 Satz 1: Ist die Entlassung wirksam? In der Schutzzeit nur aus einem in § 109 Abs 2 angeführten Grund und mit vorheriger Zustimmung des Gerichts. Außerhalb der Schutzzeit sagt § 179 nichts.
    @key 20011524/p179/t1/satz1 -/
def lag_entlassung (lage : Mutterschutz.Lage) (grundNach109Abs2 zustimmungVorher : Bool) : Folge :=
  if !Mutterschutz.inSchutzfrist lage then .keinSchutz
  else if grundNach109Abs2 && zustimmungVorher then .wirksam else .rechtsunwirksam

/-- § 180 Abs 1: Tage des Beobachtungszeitraums: 13 Wochen, verlängert um Zeiten mit Krankheit oder Kurzarbeit.
    @key 20011524/p180/abs1/satz1, 20011524/p180/abs1/satz2, 20011524/p180/abs1/satz3 -/
def lag_durchschnittszeitraumTage (ausfallTage : Nat) : Nat := BefristungEntgelt10.zeitraumTage ausfallTage

/-- § 180 Abs 1 Satz 4: Welche Arbeitszeit ist zugrunde zu legen, wenn die Änderung die Zeit verkürzt? Die ohne Änderung geltende.
    @key 20011524/p180/abs1/satz4 -/
def lag_basisStunden (verkuerzung : Bool) (stundenOhne stundenMit : Nat) : Nat :=
  BefristungEntgelt10.basisStunden verkuerzung stundenOhne stundenMit

/-- § 180 Abs 1 Satz 5: Saisonarbeit mit Akkord oder Prämie: der Durchschnitt nur, solange solche Arbeiten im Betrieb laufen, sonst das Entgelt ohne Schwangerschaft.
    @key 20011524/p180/abs1/satz5 -/
def lag_saisonEntgeltCent (solcheArbeitenLaufen : Bool) (durchschnittCent ohneSchwangerschaftCent : Nat) : Nat :=
  if solcheArbeitenLaufen then durchschnittCent else ohneSchwangerschaftCent

/-- § 180 Abs 2: Besteht ein Anspruch auf Entgelt ohne Beschäftigung? Bei Verbot nach § 170 Abs 2 oder wenn es keine Beschäftigungsmöglichkeit gibt.
    @key 20011524/p180/abs2 -/
def lag_entgeltOhneBeschaeftigung (verbotNach1702 keineMoeglichkeit : Bool) : Bool := verbotNach1702 || keineMoeglichkeit

/-- § 180 Abs 3: Besteht der Anspruch auf Entgelt? Nur wenn er nach Abs 1 oder 2 entstanden ist (`anspruchNachAbs1Oder2`) und weder Wochengeld noch Sonderwochengeld oder Krankengeld bezogen werden kann. Vor dem 5. Juli 2024 offen.
    @key 20011524/p180/abs3/satz1 -/
def lag_entgeltNach180 (tag : Datum) (anspruchNachAbs1Oder2 ersatzleistungBeziehbar : Bool) : Wertung :=
  if Datum.lt tag ⟨2024, 7, 5⟩ then .offen else Wertung.ofBool (anspruchNachAbs1Oder2 && !ersatzleistungBeziehbar)

/-- § 180 Abs 4: Anteil der sonstigen Bezüge als Bruch (Zähler, Nenner): die Tage ohne Wochengeld im Jahr.
    @key 20011524/p180/abs4 -/
def lag_sonderbezuegeAnteil (jahresTage wochengeldTage : Nat) : Nat × Nat := (jahresTage - wochengeldTage, jahresTage)

/-- **Abweichung vom MSchG:** Auch die Zustimmung des Gerichts hilft nicht, denn § 177 sieht keine vor. Nach § 10 Abs 3 MSchG wäre sie wirksam. -/
theorem lag_keine_zustimmung_zur_kuendigung :
    lag_kuendigung .schwanger true false = .rechtsunwirksam ∧
      Mutterschutz.kuendigung .schwanger true false true = .wirksamMitGerichtszustimmung := by decide

/-- **Schutzzeiten:** vier Monate nach Entbindung, vier Wochen nach Fehlgeburt, Kenntnis nur bei Abs 1 nötig. -/
theorem lag_kuendigung_grenzen :
    lag_kuendigung (.nachEntbindung 3) true false = .rechtsunwirksam ∧ lag_kuendigung (.nachEntbindung 4) true true = .keinSchutz ∧
      lag_kuendigung (.nachFehlgeburt 3) false false = .rechtsunwirksam ∧ lag_kuendigung (.nachFehlgeburt 4) true false = .keinSchutz ∧
      lag_kuendigung .schwanger false false = .wirksam ∧ lag_kuendigung .schwanger false true = .rechtsunwirksam ∧
      lag_entlassung .schwanger true true = .wirksam ∧ lag_entlassung .schwanger true false = .rechtsunwirksam ∧
      lag_entlassung .schwanger false true = .rechtsunwirksam ∧ lag_entlassung .sonst false false = .keinSchutz := by decide

/-- **Bekanntgabe und Auflösung:** der fünfte Arbeitstag genügt, der sechste nur nach einem Hindernis; Minderjährige brauchen die Bescheinigung. -/
theorem lag_bekanntgabe_grenzen :
    lag_bekanntgabeRechtzeitig 5 false false = true ∧ lag_bekanntgabeRechtzeitig 6 false false = false ∧
      lag_bekanntgabeRechtzeitig 6 true true = true ∧ lag_bekanntgabeRechtzeitig 6 true false = false ∧
      lag_nachweisFolge false = .offen ∧ lag_einvernehmlichFormOk true false false = true ∧
      lag_einvernehmlichFormOk true true false = false ∧ lag_einvernehmlichFormOk false false true = false := by decide

/-- **Befristung:** gehemmt nur, wenn das Ende zwischen Meldung und Beginn des Verbots liegt und ein Grund fehlt. -/
theorem lag_befristung_grenzen :
    lag_ablaufGehemmt .keiner ⟨2026, 5, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 15⟩ = .ja ∧
      lag_ablaufGehemmt .saison ⟨2026, 5, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 15⟩ = .nein ∧
      lag_ablaufGehemmt .voruebergehendeMehrarbeit ⟨2026, 5, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 15⟩ = .offen ∧
      lag_ablaufGehemmt .keiner ⟨2026, 6, 15⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 15⟩ = .nein ∧
      lag_ablaufGehemmt .keiner ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 15⟩ = .nein ∧
      lag_entgeltNach180 ⟨2024, 7, 4⟩ true false = .offen ∧ lag_entgeltNach180 ⟨2024, 7, 5⟩ true false = .ja ∧
      lag_entgeltNach180 ⟨2026, 1, 1⟩ true true = .nein ∧ lag_entgeltNach180 ⟨2026, 1, 1⟩ false false = .nein ∧
      lag_sonderbezuegeAnteil 365 100 = (265, 365) ∧
      lag_durchschnittszeitraumTage 10 = 101 ∧ lag_wochengeldBeiHemmung true false = false := by decide +kernel

/-- **Stillzeit:** erst über viereinhalb Stunden 45 Minuten, ab acht Stunden auf Verlangen zweimal oder einmal 90. -/
theorem lag_stillzeit_grenzen :
    lag_stillzeit true false true false 270 = none ∧ lag_stillzeit true false true false 271 = some [45] ∧
      lag_stillzeit true false true true 480 = some [45, 45] ∧ lag_stillzeit true false false true 480 = some [90] ∧
      lag_stillzeit true false true true 479 = some [45] ∧ lag_stillzeit true true true true 480 = none ∧
      lag_stillzeit false false true true 480 = some [] ∧ lag_stillzeitGewaehrtOk false false false = true ∧
      lag_stillzeitGewaehrtOk false true false = false := by decide

/-- Nachweise, Hemmung am letzten Tag, Basisstunden und Entgelt ohne Beschäftigung an Fällen. -/
theorem lag_kuendigungsschutz_faelle :
    lag_nachweisFolge true = .ja ∧ lag_nachweisFolge false = .offen ∧
      lag_ablaufGehemmt .voruebergehendeMehrarbeit ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ = .offen ∧
      lag_wochengeldBeiHemmung true true = true ∧ lag_wochengeldBeiHemmung false true = false ∧
      lag_basisStunden true 40 20 = 40 ∧ lag_basisStunden false 40 20 = 20 ∧
      lag_saisonEntgeltCent true 250000 200000 = 250000 ∧ lag_saisonEntgeltCent false 250000 200000 = 200000 ∧
      lag_entgeltOhneBeschaeftigung true false = true ∧ lag_entgeltOhneBeschaeftigung false true = true ∧
      lag_entgeltOhneBeschaeftigung false false = false := by decide

end AustrianLawLean.LAG.MutterschutzKuendigung
