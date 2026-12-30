import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Energiearmut: schutzbedürftige und förderungswürdige Haushalte (§ 7 Energiearmuts-Definitions-Gesetz)

Fassung: RIS, Gesetzesnummer 20013067, geltende Fassung am 30. Dezember 2026. § 7 Abs 1 Z 1 und Z 2 gelten
ab 1. April 2026 (`NOR40274139`, § 14 Abs 2). Frühere Fassungen von § 7 (vom 24. 12. bis 31. 12. 2025 und vom 1. 1. bis 31. 3. 2026)
sind nicht gelesen und nicht modelliert.

Zitate:
* **§ 7 Abs 1 EnergiearmutsG:** „können bei Festlegung der unterstützungswürdigen Haushalte folgende
  Begriffsbestimmungen herangezogen werden“.
* **§ 7 Abs 1 Z 1 EnergiearmutsG:** „Schutzbedürftige Haushalte“ oder „einkommensschwache Haushalte“ bezeichnet
  Haushalte, deren Haushalts-Nettoeinkommen den für die Gewährung einer Ausgleichszulage für einen Ein- oder
  Mehrpersonenhaushalt festgesetzten Richtsatz um nicht mehr als 12% übersteigt.
* **§ 7 Abs 1 Z 2 EnergiearmutsG:** „Förderungswürdige Haushalte“ bezeichnet Haushalte, deren
  Haushalts-Nettoeinkommen den für die Gewährung einer Ausgleichszulage für einen Ein- oder Mehrpersonenhaushalt
  festgesetzten zweifachen Richtsatz um nicht mehr als 12% übersteigt.
* **§ 14 Abs 2 EnergiearmutsG** (`NOR40274136`): „Die §§ 7 bis 10 sowie § 12 mit Ausnahme des § 7 Abs. 2 und des § 10 Abs. 2 treten mit 1. April 2026 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Begriffe des § 7 Abs 1 gelten in der Fassung ab 1. 4. 2026. Die Funktionen `schutzbeduerftigAm` und `foerderungswuerdigAm` antworten
für einen Tag davor mit `none`: Für die Zeit davor ist die Fassung nicht gelesen.

## Rechtsprechung

Keine. Suche nach dem Gesetzestitel im RIS (Vwgh, Lvwg, Vfgh): kein Rechtssatz zu diesem Gesetz gefunden
(Stand 29. 12. 2026).

## Befunde

* **Eine Begriffsbestimmung, keine Pflicht:** § 7 Abs 1 sagt, dass ein Vorhaben
  diese Begriffe „herangezogen werden“ *können*. Die Funktionen sagen nur, ob ein Haushalt den Begriff erfüllt; ob
  eine Förderung ihn verwendet, entscheidet das Vorhaben und ist hier nicht modelliert.
* **Schutzbedürftig ist auch förderungswürdig (`schutz_impl_foerderung`):** Der Richtsatz für die zweifache Grenze ist
  das Doppelte; jeder Haushalt im ersten Kreis liegt im zweiten.
* **Die Grenze ist scharf (`grenze_schutz`, `grenze_foerderung`):** Bei einem Richtsatz von 1 000 Euro sind 1 120 Euro
  noch schutzbedürftig, 1 120,01 Euro nicht.

**Annahmen:** (1) Das Nettoeinkommen ist ein Monatsbetrag in Cent; der Richtsatz gilt für den Haushaltstyp
(Ein- oder Mehrpersonen), den der Anwender wählt (Eingabe). (2) Der Richtsatz für die Ausgleichszulage (§ 293 ASVG)
ändert sich jährlich und ist deshalb keine Konstante dieses Moduls. (3) ‚um nicht mehr als 12%‘ bezieht sich auf den
Richtsatz selbst: höchstens 1,12 mal Richtsatz, die Grenze gehört noch dazu.

## Nicht modelliert

* Das Nettoeinkommen: Die Ermittlung über die Transparenzdatenbank (§ 7 Abs 2, TDBG 2012) ist eine Eingabe. § 7 Abs 1a
  (Berechnung nach der Fernmeldegebührenordnung) steht nach § 14 Abs 4 mit dem 31. 12. 2025 außer Kraft; ob er im Wortlaut
  noch gilt, ist offen und nicht modelliert.
* § 7 Abs 3: Unterstützungsleistungen gelten als nicht anrechenbar (§ 7 Abs 5a SH-GG) — anderes Gesetz.
* § 8 (Nachweis der Unterstützungswürdigkeit) und § 9 bis § 10 (Verfahren vor der ORF-Beitrags Service GmbH).
* Der Richtsatz selbst (ASVG § 293): Parameter.
* Die Fassungen vor dem 1. 4. 2026 (siehe oben).

@nicht-modelliert 20013067/p7/abs1/satz1: Befugnis, die Begriffe bei Vorhaben heranzuziehen; keine Rechtsfolge zum Rechnen.
@nicht-modelliert 20013067/p7/abs1a: Berechnung des Nettoeinkommens; laut § 14 Abs 4 außer Kraft, Einkommen ist Eingabe.
@nicht-modelliert 20013067/p7/abs2: Berechnung des Nettoeinkommens; Einkommen ist Eingabe.
@nicht-modelliert 20013067/p7/abs3: Verhältnis zu anderen Leistungen; nicht gerechnet.
@nicht-modelliert 20013067/p14: Inkrafttreten; Geltungsbeginn im Kopf und in den Funktionen mit Datum.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 1 EnergiearmutsG | `schutz_impl_foerderung`, `grenze_schutz`, `foerderung_ohne_schutz`

namespace AustrianLawLean.EnergiearmutsG.Schutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Haushalt in Cent: das Nettoeinkommen je Monat und der Richtsatz für seinen Haushaltstyp (Eingaben). -/
structure Haushalt where
  /-- Haushalts-Nettoeinkommen je Monat in Cent. -/
  nettoCent : Nat
  /-- Richtsatz der Ausgleichszulage für den Haushaltstyp in Cent je Monat (Eingabe, § 293 ASVG). -/
  richtsatzCent : Nat
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Z 1: ‚schutzbedürftig‘ (einkommensschwach), Nettoeinkommen höchstens 1,12 mal Richtsatz.
    Ganzzahlig: netto ≤ 1,12 · R ⇔ 100 · netto ≤ 112 · R.
    @key 20013067/p7/abs1/z1 -/
def schutzbeduerftig (h : Haushalt) : Bool :=
  100 * h.nettoCent ≤ 112 * h.richtsatzCent

/-- § 7 Abs 1 Z 2: ‚förderungswürdig‘, Nettoeinkommen höchstens 1,12 mal zweifacher Richtsatz.
    @key 20013067/p7/abs1/z2 -/
def foerderungswuerdig (h : Haushalt) : Bool :=
  100 * h.nettoCent ≤ 112 * (2 * h.richtsatzCent)

/-- Geltungsbeginn der Fassung von § 7 Abs 1 (§ 14 Abs 2): 1. April 2026. -/
def geltungsbeginn : Datum := ⟨2026, 4, 1⟩

/-- § 7 Abs 1 Z 1 am Tag `d`: vor dem Geltungsbeginn `none` (die Fassung ist nicht gelesen), danach das Ergebnis. -/
def schutzbeduerftigAm (d : Datum) (h : Haushalt) : Option Bool :=
  if d.lt geltungsbeginn then none else some (schutzbeduerftig h)

/-- § 7 Abs 1 Z 2 am Tag `d`: vor dem Geltungsbeginn `none`, danach das Ergebnis. -/
def foerderungswuerdigAm (d : Datum) (h : Haushalt) : Option Bool :=
  if d.lt geltungsbeginn then none else some (foerderungswuerdig h)

/-- Ist ein Haushalt schutzbedürftig, ist er auch förderungswürdig (der zweifache Richtsatz ist größer). -/
theorem schutz_impl_foerderung (h : Haushalt) (hs : schutzbeduerftig h = true) :
    foerderungswuerdig h = true := by
  simp only [schutzbeduerftig, foerderungswuerdig, decide_eq_true_eq] at hs ⊢
  omega

/-- Grenze § 7 Abs 1 Z 1 (ein Richtsatz von 1 000 Euro): 1 120,00 Euro sind noch schutzbedürftig, 1 120,01 Euro nicht. -/
theorem grenze_schutz :
    schutzbeduerftig ⟨112000, 100000⟩ = true ∧ schutzbeduerftig ⟨112001, 100000⟩ = false := by
  decide

/-- Ein Haushalt über dem einfachen Richtsatz, aber noch förderungswürdig (1 500 Euro bei 1 000 Euro Richtsatz). -/
theorem foerderung_ohne_schutz :
    schutzbeduerftig ⟨150000, 100000⟩ = false ∧ foerderungswuerdig ⟨150000, 100000⟩ = true := by
  decide

/-- Grenze der Förderungswürdigkeit (zweifacher Richtsatz, 1 000 Euro): 2 240 Euro ja, 2 240,01 Euro nein. -/
theorem grenze_foerderung :
    foerderungswuerdig ⟨224000, 100000⟩ = true ∧ foerderungswuerdig ⟨224001, 100000⟩ = false := by
  decide

/-- Am 31. 3. 2026 ist die Fassung nicht gelesen: `none`, nicht `false`. -/
theorem vor_geltungsbeginn_offen :
    schutzbeduerftigAm ⟨2026, 3, 31⟩ ⟨0, 100000⟩ = none ∧
    foerderungswuerdigAm ⟨2026, 3, 31⟩ ⟨0, 100000⟩ = none ∧
    foerderungswuerdigAm ⟨2026, 4, 1⟩ ⟨224000, 100000⟩ = some true := by
  decide

end AustrianLawLean.EnergiearmutsG.Schutz
