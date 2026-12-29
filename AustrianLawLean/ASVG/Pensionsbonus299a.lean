import AustrianLawLean.ASVG.AusgleichszulageFeststellung

/-!
# Ausgleichszulagenbonus und Pensionsbonus (§ 299a ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 299a (`NOR40270823`). Die Beträge
2026 stehen in der RIS-Anmerkung (BGBl. II Nr. 263/2025), die für 2027 im BGBl. II Nr. 386/2026; andere Jahre `none`.

Zitate:
* **§ 299a Abs 1 ASVG:** „ein Bonus (Ausgleichszulagenbonus/Pensionsbonus)“ „mindestens 360 Beitragsmonate der Pflichtversicherung auf Grund einer Erwerbstätigkeit erworben haben“
* **§ 299a Abs 3 ASVG:** „mindestens 480 Beitragsmonate der Pflichtversicherung auf Grund einer Erwerbstätigkeit erworben haben“
* **§ 299a Abs 6 Satz 2 ASVG:** „so gebührt er zu jener Pension, die früher entstanden ist.“
* **§ 299a Abs 7 ASVG:** „bis zu zwölf Versicherungsmonate für Zeiten eines Präsenz- oder Zivildienstes“ „bis zu 60 Versicherungsmonate für Zeiten der Kindererziehung“
* **§ 299a Abs 8 Z 1 ASVG:** „der Pension samt einer allfälligen Ausgleichszulage, mit Ausnahme des auf die Richtsatzerhöhung nach § 293 Abs. 1 letzter Satz entfallenden Teiles,“
* **§ 299a Abs 10 ASVG:** „Der Bonus hat die Rechtswirkungen der Ausgleichszulage; die Befreiung nach § 3 Abs. 1 Z 4 lit. f EStG 1988 gilt nicht für den Bonus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz), ‚ASVG §299a‘ abgefragt am 29. Dezember 2026 (5 Treffer, alle gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0133765** (`ECLI:AT:OGH0002:2021:RS0133765`): »Nach dem Übergangsrecht (§ 726 Abs 3 ASVG) kann einem Versicherten aufgrund eines Günstigkeitsvergleichs ein die Ausgleichszulage ergänzender Ausgleichszulagenbonus oder ein eine geringe Pensionsleistung verbessernder Pensionsbonus zustehen, selbst wenn die Berechnung nach § 299a ASVG keinen Bonusanspruch ergäbe.« Das Übergangsrecht ist hier nicht modelliert.
* **OGH RS0119617** (`ECLI:AT:OGH0002:2005:RS0119617`): »Es bestehen keine Bedenken gegen die Verfassungsmäßigkeit des § 299a ASVG.« (Frühere Fassung.)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Paare und die Abs 1 und 3:** Die Abs 1 und 3 verlangen keinen Alleinstehenden und erlauben den Bonus ‚zur Pension‘; ihr
  Verweis auf sublit bb spricht für Alleinstehende. Bei Paaren im Haushalt, wo nur Abs 1 oder 3 mehr gäbe als Abs 5, ist das Ergebnis
  offen.

## Befunde

* **Lange Beitragszeit (`asvg_bonus_40_jahre_hoeher`):** Mit 480 Beitragsmonaten sind Grenze und Höchstbetrag des Bonus höher als mit 360.
* **Anrechnung (`asvg_bonus_monate_deckel`):** Präsenz- und Zivildienst zählen bis 12, Kindererziehung bis 60 Monate mit.
* **Keine Steuerbefreiung (`asvg_bonus_nicht_steuerfrei`):** Die Befreiung des § 3 Abs 1 Z 4 lit f EStG 1988 gilt für den Bonus nicht.

## Annahmen und Lesarten

* Die Monate aus Präsenz-, Zivildienst und Kindererziehung sind die, die sich nicht mit Pflichtmonaten aus Erwerbstätigkeit decken (Abs 7 Schlussteil).
* Ein Bonus, keine Summe aus Abs 1 und Abs 3: Es zählt der höhere Betrag.
* Beträge in Cent je Monat.

## Mutation

Überlebende sind gleichwertig: ‚nicht übersteigt‘ gegen ‚kleiner als‘ und die Summe gegen die Differenz in der Bedingung des
Paarbonus ändern nichts, weil der Betrag an und über der Grenze ohnehin 0 ist; vertauschte Einkommen im Paarbonus zählen
nur als Summe.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p299a/abs10/satz1: Sinngemäße Anwendung der Bestimmungen über die Ausgleichszulage; gerechnet in `AusgleichszulageAnspruch` und `AusgleichszulageFeststellung`.
* @nicht-modelliert 10008147/p299a/abs10/satz3: Anmerkung mit den Beträgen der Jahre.
-/

-- Modultabelle: § 299a ASVG, OGH RS0133765 | `asvg_bonus_40_jahre_hoeher`, `asvg_bonus_monate_deckel`, `asvg_bonus_paar`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Pensionsbonus299a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die sechs Beträge eines Jahres: Grenzen und Höchstbeträge der Abs 1/2, 3/4 und 5/6. -/
structure Betraege where
  grenze30 : Nat
  hoechst30 : Nat
  grenze40 : Nat
  hoechst40 : Nat
  grenzePaar : Nat
  hoechstPaar : Nat
  deriving DecidableEq, Repr

/-- § 299a Abs 9: Die Beträge des Jahres, aufgewertet mit dem Anpassungsfaktor (2027: BGBl. II Nr. 386/2026).
    @key 10008147/p299a/abs9 -/
def betraege : Nat → Option Betraege
  | 2026 => some ⟨142363, 19369, 170076, 49399, 229569, 49346⟩
  | 2027 => some ⟨146563, 19940, 175093, 50856, 236341, 50802⟩
  | _ => none

theorem asvg_bonus_betraege :
    betraege 2026 = some ⟨142363, 19369, 170076, 49399, 229569, 49346⟩ ∧
    betraege 2027 = some ⟨146563, 19940, 175093, 50856, 236341, 50802⟩ ∧
    betraege 2025 = none ∧ betraege 2028 = none := by decide

/-- § 299a Abs 7: Beitragsmonate auf Grund einer Erwerbstätigkeit: dazu bis zu 12 Monate Präsenz- oder Zivildienst und bis zu 60
    Monate Kindererziehung, soweit sie sich nicht mit Erwerbsmonaten decken.
    @key 10008147/p299a/abs7 -/
def beitragsmonate (erwerb praesenz kindererziehung : Nat) : Nat := erwerb + min 12 praesenz + min 60 kindererziehung

theorem asvg_bonus_monate_deckel :
    beitragsmonate 300 24 90 = 372 ∧ beitragsmonate 300 12 60 = 372 ∧ beitragsmonate 300 11 59 = 370 ∧
    beitragsmonate 360 0 0 = 360 := by decide

/-- § 299a Abs 8: Gesamteinkommen (Cent je Monat): Pension samt Zulage ohne den Kinderanteil, sonstiges Nettoeinkommen und
    Unterhalt nach § 294 Abs 1 bis 3.
    @key 10008147/p299a/abs8 -/
def gesamteinkommen (pension zulage zulageKindAnteil sonstiges unterhalt : Nat) : Nat :=
  pension + (zulage - zulageKindAnteil) + sonstiges + unterhalt

theorem asvg_bonus_gesamteinkommen : gesamteinkommen 90000 45157 20854 5000 1000 = 120303 := by decide

/-- § 299a Abs 1 bis 4: Bonus zur eigenen Pension: Unterschied zur Grenze, höchstens der Höchstbetrag, ab 360 oder 480 Monaten;
    das Gesamteinkommen darf die Grenze nicht übersteigen. Es zählt der höhere der beiden Wege.
    @key 10008147/p299a/abs1
    @key 10008147/p299a/abs2
    @key 10008147/p299a/abs3
    @key 10008147/p299a/abs4 -/
def bonusEigen (b : Betraege) (monate ge : Nat) : Nat :=
  max (if 360 ≤ monate ∧ ge ≤ b.grenze30 then min (b.grenze30 - ge) b.hoechst30 else 0)
    (if 480 ≤ monate ∧ ge ≤ b.grenze40 then min (b.grenze40 - ge) b.hoechst40 else 0)

/-- § 299a Abs 5 und 6 Satz 1: Bonus für Paare: ab 480 Monaten, wenn Gesamteinkommen samt Partnereinkommen und Beträgen nach
    § 294 Abs 4 die Grenze nicht übersteigt.
    @key 10008147/p299a/abs5
    @key 10008147/p299a/abs6/satz1 -/
def bonusPaar (b : Betraege) (monate ge partner : Nat) : Nat :=
  if 480 ≤ monate ∧ ge + partner ≤ b.grenzePaar then min (b.grenzePaar - (ge + partner)) b.hoechstPaar else 0

/-- Ergebnis eines Bonus. -/
inductive Bonus where
  | keiner
  | hoehe (cent : Nat)
  /-- Aufenthalt nicht beurteilt, oder Lesarten zu Paaren führen auseinander. -/
  | offen
  deriving DecidableEq, Repr

/-- Betrag als Ergebnis. -/
def ausBetrag (n : Nat) : Bonus := if n = 0 then .keiner else .hoehe n

/-- § 299a Abs 1, 3 und 5: Der Bonus gebührt nur zur Pension aus eigener Pensionsversicherung (oder zur Ausgleichszulage nach
    § 293 Abs 1 lit a, die eine solche Pension voraussetzt); `eigenePension` ist auch wahr, wenn daneben eine
    Hinterbliebenenpension läuft. Er gebührt, solange der rechtmäßige, gewöhnliche Aufenthalt im Inland besteht. Bei Paaren im
    gemeinsamen Haushalt (Partner rechtmäßig im Inland) zählt Abs 5; gäben die Abs 1 und 3 mehr, ist es offen.
    @key 10008147/p299a/abs1
    @key 10008147/p299a/abs5 -/
def bonus (b : Betraege) (aufenthalt : Wertung) (eigenePension paarImHaushalt : Bool) (monate ge partner : Nat) : Bonus :=
  match aufenthalt with
  | nein => .keiner
  | w =>
    if !eigenePension then .keiner else
    let eigen := bonusEigen b monate ge
    let paar := bonusPaar b monate ge partner
    let ergebnis : Bonus :=
      if paarImHaushalt then (if eigen ≤ paar then ausBetrag paar else .offen) else ausBetrag eigen
    if w = Wertung.offen ∧ ergebnis ≠ .keiner then .offen else ergebnis

/-- Die Beträge 2027. -/
def b2027 : Betraege := ⟨146563, 19940, 175093, 50856, 236341, 50802⟩

/-- Befund: Mit 40 Jahren Beitragszeit ist der Bonus höher als mit 30; die Grenze gilt ‚nicht übersteigt‘. -/
theorem asvg_bonus_40_jahre_hoeher :
    bonus b2027 ja true false 480 120000 0 = .hoehe 50856 ∧ bonus b2027 ja true false 479 120000 0 = .hoehe 19940 ∧
    bonus b2027 ja true false 359 120000 0 = .keiner ∧ bonus b2027 ja true false 360 146562 0 = .hoehe 1 ∧
    bonus b2027 ja true false 360 146563 0 = .keiner ∧ bonus b2027 ja true false 480 175092 0 = .hoehe 1 ∧
    bonus b2027 nein true false 480 120000 0 = .keiner ∧ bonus b2027 offen true false 480 120000 0 = .offen ∧
    bonus b2027 offen true false 480 200000 0 = .keiner := by decide +kernel

/-- Befund: Bei Paaren zählt das Einkommen beider; gäbe die Einzelregel mehr, bleibt es offen. -/
theorem asvg_bonus_paar :
    bonus b2027 ja true true 480 180000 40000 = .hoehe 16341 ∧ bonus b2027 ja true true 480 120000 0 = .offen ∧
    bonus b2027 ja true true 480 180000 0 = .hoehe 50802 ∧ bonus b2027 ja true true 360 180000 500000 = .keiner ∧
    bonus b2027 ja true true 360 120000 500000 = .offen ∧ bonus b2027 ja true true 479 180000 0 = .keiner := by decide +kernel

/-- Befund: Ohne eigene Pension, etwa nur mit Witwenpension, gibt es keinen Bonus. -/
theorem asvg_bonus_nur_eigene_pension :
    bonus b2027 ja false false 480 120000 0 = .keiner ∧ bonus b2027 ja true false 480 120000 0 = .hoehe 50856 ∧
    bonus b2027 ja false true 480 180000 40000 = .keiner ∧ bonus b2027 offen false false 480 120000 0 = .keiner := by
  decide +kernel

/-- § 299a Abs 6 Satz 2: Haben beide den Anspruch nach Abs 5, gebührt der Bonus zu der früher entstandenen Pension; `none`
    bei gleichem Tag.
    @key 10008147/p299a/abs6/satz2 -/
def zuPension (ersteEntstanden zweiteEntstanden : Datum) : Option Bool :=
  if Datum.lt ersteEntstanden zweiteEntstanden then some true
  else if Datum.lt zweiteEntstanden ersteEntstanden then some false
  else none

theorem asvg_bonus_frueherer_pension :
    zuPension ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ = some true ∧ zuPension ⟨2021, 1, 1⟩ ⟨2020, 1, 1⟩ = some false ∧
    zuPension ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ = none := by decide +kernel

/-- Die Leistung, die nach § 3 Abs 1 Z 4 lit f EStG 1988 befreit sein kann. -/
inductive Zulagenart where
  | ausgleichszulage
  | bonus
  deriving DecidableEq, Repr

/-- § 299a Abs 10 Satz 2: Die Befreiung gilt nicht für den Bonus; über die Ausgleichszulage sagt der Satz nichts.
    @key 10008147/p299a/abs10/satz2 -/
def steuerbefreit : Zulagenart → Wertung
  | .bonus => nein
  | .ausgleichszulage => offen

theorem asvg_bonus_nicht_steuerfrei : steuerbefreit .bonus = nein ∧ steuerbefreit .ausgleichszulage = offen := by decide

end AustrianLawLean.ASVG.Pensionsbonus299a
