import AustrianLawLean.Grundlagen.Fristende

/-!
# Fernabsatz und Auswärtsgeschäfte: bis wann ist der Rücktritt möglich (§§ 11 bis 13 FAGG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. FAGG (Gesetzesnummer `20008847`): § 11 (`NOR40162337`),
§ 12 (`NOR40162338`), § 13 (`NOR40162339`).

Zitate:
* **§ 11 Abs 1 FAGG:** „Der Verbraucher kann von einem Fernabsatzvertrag oder einem außerhalb von Geschäftsräumen geschlossenen Vertrag
  binnen 14 Tagen ohne Angabe von Gründen zurücktreten.“
* **§ 11 Abs 2 FAGG:** „Die Frist zum Rücktritt beginnt 1. bei Dienstleistungsverträgen mit dem Tag des Vertragsabschlusses, 2. bei
  Kaufverträgen und sonstigen auf den entgeltlichen Erwerb einer Ware gerichteten Verträgen a) mit dem Tag, an dem der Verbraucher oder ein
  vom Verbraucher benannter, nicht als Beförderer tätiger Dritter den Besitz an der Ware erlangt“.
* **§ 12 Abs 1 FAGG:** „Ist der Unternehmer seiner Informationspflicht nach § 4 Abs. 1 Z 8 nicht nachgekommen, so verlängert sich die in
  § 11 vorgesehene Rücktrittsfrist um zwölf Monate.“
* **§ 12 Abs 2 FAGG:** „Holt der Unternehmer die Informationserteilung innerhalb von zwölf Monaten ab dem gemäß § 11 Abs. 2 für den
  Fristbeginn maßgeblichen Tag nach, so endet die Rücktrittsfrist 14 Tage nach dem Zeitpunkt, zu dem der Verbraucher diese Information
  erhält.“
* **§ 13 Abs 1 FAGG:** „Die Rücktrittsfrist ist gewahrt, wenn die Rücktrittserklärung innerhalb der Frist abgesendet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Ein freier letzter Tag rückt nach Art 5 EuFrÜb auf den nächsten Werktag (`Grundlagen.Fristende.Regel.zivilrecht`), der 24. Dezember nicht
  (`heiligabend_bleibt`).

**Annahmen:** Zeiten sind ganze Tage; der Tag des Beginns zählt nicht mit (§ 902 Abs 1 ABGB). Die Verlängerung um zwölf Monate (§ 12 Abs 1)
wird in zwei Lesarten gerechnet (zuerst die 14 Tage, dann die Monate, und umgekehrt); weichen sie ab, ist das Ende offen. Holt der Unternehmer
die Information innerhalb von zwölf Monaten nach, endet die Frist 14 Tage nach ihrem Erhalt (auch wenn das vor den 14 Tagen ab Beginn läge,
was nur bei Erhalt vor dem Beginn möglich ist: dann gilt das spätere Ende). Ob ein Rücktrittsrecht besteht (§ 18 und die Ausnahmen), ist nicht
Teil dieses Moduls.

## Nicht modelliert

* Bestellungen mit mehreren Waren oder Teilsendungen (§ 11 Abs 2 Z 2 lit b bis d: der Tag des maßgeblichen Besitzes ist die Eingabe),
  Wasser, Gas, Strom, Fernwärme und digitale Inhalte (Z 3), die Rücktrittsfunktion (§ 13a, `FAGG.OnlineRuecktritt`), die Folgen (§§ 14 bis 16).

@nicht-modelliert 20008847/p11/abs2/z2/litb: Mehrere getrennt gelieferte Waren einer Bestellung; die Funktion nimmt den Tag des maßgeblichen Besitzes als Eingabe.
@nicht-modelliert 20008847/p11/abs2/z2/litc: Teilsendungen; die Funktion nimmt den Tag des maßgeblichen Besitzes als Eingabe.
@nicht-modelliert 20008847/p11/abs2/z2/litd: Regelmäßige Warenlieferungen; die Funktion nimmt den Tag des maßgeblichen Besitzes als Eingabe.
@nicht-modelliert 20008847/p11/abs2/z3: Verträge über Wasser, Gas, Strom, Fernwärme und digitale Inhalte; die Funktion kennt nur Dienstleistung und Ware.
@nicht-modelliert 20008847/p13/abs1/satz1: Form der Erklärung.
@nicht-modelliert 20008847/p13/abs1/satz2: Muster-Widerrufsformular.
@nicht-modelliert 20008847/p13/abs2/satz1: Rücktrittsformular auf der Website.
@nicht-modelliert 20008847/p13/abs2/satz2: Bestätigung des Unternehmers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 bis 13 FAGG: Ende der Rücktrittsfrist beim Online- und Haustürkauf | `heiligabend_bleibt`, `ohne_belehrung_zwoelf_monate`, `grenztage_belehrung`

namespace AustrianLawLean.FAGG.Ruecktrittsfrist

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (tagNr)

/-- § 11 Abs 2: Dienstleistung (Beginn am Tag des Vertrags) oder Ware (Beginn mit dem Besitz; `none`: noch nicht erhalten). -/
inductive Gegenstand where
  /-- Dienstleistungsvertrag. -/
  | dienstleistung
  /-- Warenkauf mit dem Tag der Besitzerlangung. -/
  | ware (besitz : Option Datum)
  deriving DecidableEq, Repr

/-- § 11 Abs 2: der Tag, mit dem die Frist beginnt. `none`: Die Ware ist noch nicht da, es läuft keine Frist.
    @key p11/abs2/satz1
    @key p11/abs2/z1
    @key p11/abs2/z2/satz1
    @key p11/abs2/z2/lita -/
def beginn (vertrag : Datum) : Gegenstand → Option Datum
  | .dienstleistung => some vertrag
  | .ware b => b

/-- § 12: Wann hat der Verbraucher die Belehrung über das Rücktrittsrecht erhalten? -/
inductive Information where
  /-- Rechtzeitig (§ 4 Abs 1 Z 8 erfüllt). -/
  | rechtzeitig
  /-- Nachgeholt am Tag `tag`. -/
  | nachgeholt (tag : Datum)
  /-- Nie. -/
  | nie
  deriving DecidableEq, Repr

/-- § 12 Abs 1: das rechnerische Ende ohne Belehrung, in den beiden Lesarten (14 Tage, dann zwölf Monate; zwölf Monate, dann 14 Tage). -/
def langesEnde (b : Datum) : Nat × Nat :=
  ((Datum.plusMonate (Datum.ofTag (b.toTag + 14)) 12).toTag, (Datum.plusMonate b 12).toTag + 14)

/-- § 11 Abs 1, § 12: die rechnerischen letzten Tage der Frist (frühester und spätester).
    @key p11/abs1
    @key p12/abs1
    @key p12/abs2 -/
def rechnerisch (b : Datum) : Information → Nat × Nat
  | .rechtzeitig => (b.toTag + 14, b.toTag + 14)
  | .nachgeholt u =>
    if u.toTag ≤ (Datum.plusMonate b 12).toTag then (max (u.toTag + 14) (b.toTag + 14), max (u.toTag + 14) (b.toTag + 14))
    else (min (langesEnde b).1 (langesEnde b).2, max (langesEnde b).1 (langesEnde b).2)
  | .nie => (min (langesEnde b).1 (langesEnde b).2, max (langesEnde b).1 (langesEnde b).2)

/-- Das Ende der Rücktrittsfrist: freie Tage rücken nach der Regel `r` (Voreinstellung Art 5 EuFrÜb). `none`: Es läuft noch keine Frist. -/
def fristende (k : Fristkalender) (vertrag : Datum) (g : Gegenstand) (i : Information) (r : Regel := Regel.zivilrecht) : Option Ende :=
  (beginn vertrag g).map fun b =>
    Ende.aus (r.ende k (rechnerisch b i).1).frueh (r.ende k (rechnerisch b i).2).spaet

/-- § 13 Abs 1: Ist eine am Tag `absendung` abgesendete Erklärung rechtzeitig? `ja`, solange die Frist nicht läuft.
    @key p13/abs1/satz3 -/
def rechtzeitig (k : Fristkalender) (vertrag : Datum) (g : Gegenstand) (i : Information) (absendung : Datum) :
    Grundlagen.Wertung.Wertung :=
  match fristende k vertrag g i with
  | none => .ja
  | some e => e.rechtzeitig absendung.toTag

/-- Befund: Ohne Belehrung läuft die Frist zwölf Monate länger; Bestellung und Erhalt 2027: Ende am 1. Februar 2028 statt am 1. Februar 2027. -/
theorem ohne_belehrung_zwoelf_monate :
    fristende argKalender ⟨2027, 1, 18⟩ .dienstleistung .rechtzeitig = some (.am (tagNr 2027 2 1)) ∧
    fristende argKalender ⟨2027, 1, 18⟩ .dienstleistung .nie = some (.am (tagNr 2028 2 1)) := by decide +kernel

/-- Befund: Ein Ende am 24. Dezember 2026 (Donnerstag) bleibt, eines am 25. Dezember rückt auf den 28.; nachgeholte Information: 14 Tage ab
    Erhalt; ohne Ware keine Frist. -/
theorem heiligabend_bleibt :
    fristende argKalender ⟨2026, 12, 10⟩ .dienstleistung .rechtzeitig = some (.am (tagNr 2026 12 24)) ∧
    fristende argKalender ⟨2026, 12, 11⟩ .dienstleistung .rechtzeitig = some (.am (tagNr 2026 12 28)) ∧
    fristende argKalender ⟨2027, 3, 1⟩ (.ware (some ⟨2027, 3, 8⟩)) (.nachgeholt ⟨2027, 6, 1⟩) = some (.am (tagNr 2027 6 15)) ∧
    fristende argKalender ⟨2027, 3, 1⟩ (.ware none) .rechtzeitig = none ∧
    rechtzeitig argKalender ⟨2026, 12, 10⟩ .dienstleistung .rechtzeitig ⟨2026, 12, 25⟩ = .nein := by decide +kernel

/-- § 12: Grenztage. Beginn 15. Februar 2027: Ohne Belehrung endet die Frist am 29. Februar oder am 1. März 2028, je nachdem, ob zuerst die 14
    Tage oder zuerst die zwölf Monate gezählt werden. Eine Nachholung am letzten Tag der zwölf Monate zählt noch, einen Tag später nicht mehr. Eine
    Belehrung vor dem Erhalt der Ware verkürzt nichts; ohne Ware ist jede Erklärung rechtzeitig. -/
theorem grenztage_belehrung :
    rechnerisch ⟨2027, 2, 15⟩ .nie = (tagNr 2028 2 29, tagNr 2028 3 1) ∧
    rechnerisch ⟨2027, 2, 15⟩ (.nachgeholt ⟨2028, 2, 15⟩) = (tagNr 2028 2 29, tagNr 2028 2 29) ∧
    rechnerisch ⟨2027, 2, 15⟩ (.nachgeholt ⟨2028, 2, 16⟩) = (tagNr 2028 2 29, tagNr 2028 3 1) ∧
    rechnerisch ⟨2027, 3, 8⟩ (.nachgeholt ⟨2027, 3, 1⟩) = (tagNr 2027 3 22, tagNr 2027 3 22) ∧
    rechtzeitig argKalender ⟨2027, 3, 1⟩ (.ware none) .rechtzeitig ⟨2027, 6, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.FAGG.Ruecktrittsfrist
