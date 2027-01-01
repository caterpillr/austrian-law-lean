import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Basisausbildung, Beginn und Übergang (§§ 6a, 6b, 254b, 256)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 6a (`NOR40279695`), § 6b (`NOR40260691`),
§ 254b (`NOR40279721`), § 256 (`NOR40260718`). Ergänzend § 254c (`NOR40279723`), alle in der am 1. Jänner 2027 geltenden Fassung. Geltung: § 6a Abs 1 (sechs
Monate) und § 254b Abs 2 bis 6 seit 1. August 2026 (§ 254c Abs 4); die Fassung davor (neun Monate) ist nur für die
Vergleichszahl gelesen. Eine kundgemachte spätere Fassung gibt es nach der Abfrage zum 30. Juni 2030 für § 12 und § 12a
(§ 254c Abs 3), nicht für § 6a.

Zitate:
* **§ 6a Abs 1 ÄrzteG** (Auszug): „haben zuvor eine im Rahmen eines Arbeitsverhältnisses mindestens sechsmonatige
  praktische Ausbildung (Basisausbildung) zur Vermittlung klinischer Basiskompetenzen in chirurgischen und konservativen
  Fachgebieten zu absolvieren.“
* **§ 6a Abs 6:** „entfällt für jene Sonderfächer, die in der Verordnung gemäß § 24 Abs. 1 festgelegt worden sind.“
* **§ 254b Abs 3:** „Absolvierte Zeiten der Basisausbildung können nicht auf die Dauer der allgemeinmedizinischen
  Ausbildung, der Sonderfach-Grundausbildung oder der Sonderfach-Schwerpunktausbildung angerechnet werden.“
* **§ 256** (Auszug): „darf, beginnend mit der Basisausbildung gemäß § 6a, erst ab 1. Juni 2026 begonnen werden.“

## Rechtsprechung

Justiz (Rechtssätze, 1. Jänner 2027; auch unter „ÄrzteG §N“ gesucht, dort nur Treffer zu älteren Ärztegesetzen mit anderer
Zählung): zu §§ 6a und 6b je 0 Treffer. VwGH zu § 6a: 0 Treffer. VfGH nicht abgefragt.

## Spannungen

### Wer in § 254b Abs 2 nicht genannt ist

**Art:** Wortlaut. **Wortlaut:** § 6a Abs 1 verlangt seit 1. August 2026 „mindestens sechsmonatige“ Basisausbildung;
§ 254b Abs 2 zählt auf, wer sie „in der Dauer von zumindest sechs Monaten zu absolvieren“ hat (Doktorat zwischen
29. März 2024 und 31. Juli 2026, Beginn zwischen 1. September 2025 und 31. Juli 2026, alter Antrag, Beginn ab 1. August
2026). Für eine vorher begonnene Ausbildung ohne diese Merkmale sagt das Gesetz nichts. **Modell:** Das Ergebnis ist
offen (`basisMonate`).

## Annahmen

* Die Dauer wird in Monaten eingegeben; ein Beginn vor dem 1. Juni 2026 oder ohne diese Merkmale führt nicht zu den
  sechs Monaten.
* Dass die frühere Fassung neun Monate verlangte, ist nur für die Gegenüberstellung belegt; für welche Personen sie noch
  gilt, rechnet das Modell nicht.

## Nicht modelliert

* Die Kommission für die ärztliche Ausbildung (§ 6b), ihre Zusammensetzung und Aufgaben.
* Der Anteil der Anerkennung nach § 254b Abs 6 („in einem aliquoten Anerkennungsausmaß“), dessen Maß das Gesetz nicht
  nennt.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p254b/abs1: Meldepflicht über Hausapotheken-Bewilligungen, nicht Teil der Ausbildungsregeln; folgt bei den Schlussbestimmungen`
* `@nicht-modelliert 10011138/p254b/abs4: Rückziehung alter Anrechnungsanträge; folgt bei den Schlussbestimmungen`
* `@nicht-modelliert 10011138/p254b/abs7: Erlassung und Inkrafttreten von Verordnungen`
* `@nicht-modelliert 10011138/p254c/abs1: Inkrafttreten der Novelle BGBl. I Nr. 65/2026`
* `@nicht-modelliert 10011138/p254c/abs2: Inkrafttreten weiterer Bestimmungen nach der Kundmachung`
* `@nicht-modelliert 10011138/p254c/abs4: Inkrafttreten der sechs Monate; die Personengruppen rechnet sechsMonateNachAbs2`
* `@nicht-modelliert 10011138/p6b: Beratungskommission des Ministers (Zusammensetzung, Sitze, Aufgaben); sie ordnet keine Rechtsfolge für die Ausbildung eines Turnusarztes an`
-/

-- Modultabelle: §§ 6a, 254b, 256 ÄrzteG (Basisausbildung sechs Monate, Ausbildungsstätten, Entfall, Anrechnung) | `aerzteg_basis_sechs_monate_uebergang`, `aerzteg_basis_nicht_anrechenbar`, `aerzteg_sonderkrankenanstalt_nur_mit_bescheid`

namespace AustrianLawLean.AerzteG.Basisausbildung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p256
    § 256: Die neue Ausbildung für Allgemeinmedizin und Familienmedizin darf, mit der Basisausbildung, erst ab 1. Juni
    2026 begonnen werden. -/
def neueAllgemeinmedizinBeginnZulaessig (beginn : Datum) : Bool :=
  Datum.le ⟨2026, 6, 1⟩ beginn

/-- Die Angaben zu § 254b Abs 2. -/
structure BasisLage where
  /-- Erwerb des Doktorats oder der Nostrifikation, falls vorhanden. -/
  doktorat : Option Datum
  /-- Beginn der Basisausbildung. -/
  beginn : Datum
  /-- Z 3: Antrag nach § 14 Abs 1 Z 6 in der Fassung BGBl. I Nr. 21/2024. -/
  alterAntragZ6 : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p254b/abs2
    § 254b Abs 2: Muss die Basisausbildung zumindest sechs Monate dauern? -/
def sechsMonateNachAbs2 (l : BasisLage) : Bool :=
  (match l.doktorat with
    | some d => Datum.le ⟨2024, 3, 29⟩ d && Datum.le d ⟨2026, 7, 31⟩
    | none => false) ||
  -- Beginn zwischen 1. September 2025 und 31. Juli 2026 oder ab 1. August 2026: zusammen ab 1. September 2025
  Datum.le ⟨2025, 9, 1⟩ l.beginn ||
  l.alterAntragZ6

/-- @key 10011138/p6a/abs1
    § 6a Abs 1 mit § 254b Abs 2: Mindestdauer der Basisausbildung in Monaten. `none`: für diesen Fall offen. -/
def basisMonate (l : BasisLage) : Option Nat :=
  if sechsMonateNachAbs2 l then some 6 else none

/-- @key 10011138/p6a/abs1
    § 6a Abs 1: Ist die Basisausbildung absolviert? Im Rahmen eines Arbeitsverhältnisses und mit mindestens der Dauer.
    Ist offen, ob sechs Monate genügen, so reichen weniger als sechs nach keiner Fassung und neun nach jeder (die Fassung
    vor dem 1. August 2026 verlangte neun). -/
def basisausbildungErfuellt (l : BasisLage) (monate : Nat) (imArbeitsverhaeltnis : Bool) : Wertung :=
  if !imArbeitsverhaeltnis then .nein
  else match basisMonate l with
    | some m => Wertung.ofBool (decide (m ≤ monate))
    | none => if monate < 6 then .nein else if 9 ≤ monate then .ja else .offen

/-- @key 10011138/p6a/abs6
    § 6a Abs 6: Muss vor dieser Facharztausbildung die Basisausbildung absolviert werden? Bei Allgemeinmedizin und
    Familienmedizin immer (§ 6a Abs 1); bei den anderen Sonderfächern entfällt sie, wenn die Verordnung nach § 24
    Abs 1 das Fach befreit (Eingabe). -/
def basisausbildungVerlangt (allgemeinmedizin sonderfachLautVerordnungBefreit : Bool) : Bool :=
  allgemeinmedizin || !sonderfachLautVerordnungBefreit

/-- Die Art der Stätte der Basisausbildung. -/
inductive Staette where
  /-- Allgemeine Krankenanstalt nach § 2a KAKuG. -/
  | allgemeineKrankenanstalt
  /-- Sonderkrankenanstalt nach § 2 Abs 1 Z 2 KAKuG; `bescheidAnerkannt`: mit Bescheid ganz oder zum Teil anerkannt. -/
  | sonderkrankenanstalt (bescheidAnerkannt : Bool)
  /-- Andere Einrichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p6a/abs2, 10011138/p6a/abs3
    § 6a Abs 2 und 3: Ist die Basisausbildung dort zu absolvieren möglich? -/
def basisStaetteAnerkannt : Staette → Bool
  | .allgemeineKrankenanstalt => true
  | .sonderkrankenanstalt b => b
  | .andere => false

/-- @key 10011138/p6a/abs4
    § 6a Abs 4: Eine (Teil-)Anerkennung ist nur für Sonderkrankenanstalten vorgesehen, und nur wenn die Voraussetzungen
    für die Vermittlung der klinischen Basiskompetenzen gegeben sind. -/
def teilanerkennungMoeglich (sonderkrankenanstalt : Bool) (voraussetzungenGegeben : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool sonderkrankenanstalt) voraussetzungenGegeben

/-- @key 10011138/p6a/abs5
    § 6a Abs 5: Die Anerkennung ist zurückzunehmen oder einzuschränken, wenn sich maßgebliche Umstände geändert haben
    oder eine Voraussetzung schon ursprünglich fehlte. -/
def ruecknahmeGeboten (umstaendeGeaendert ursprungsmangel : Bool) : Bool :=
  umstaendeGeaendert || ursprungsmangel

/-- @key 10011138/p254b/abs3
    § 254b Abs 3: Kann diese Zeit auf die allgemeinmedizinische Ausbildung oder die Sonderfach-Grund- oder
    Schwerpunktausbildung angerechnet werden? Basisausbildungszeiten nicht; über andere Zeiten sagt die Stelle nichts. -/
def anrechnungAufSpaetereAusbildung (basisausbildungszeit : Bool) : Wertung :=
  if basisausbildungszeit then .nein else .offen

/-- @key 10011138/p254b/abs5, 10011138/p254b/abs6
    § 254b Abs 5 und 6: Bestehende Anerkennungen von Sonderkrankenanstalten gelten weiter: die für die gesamte
    Basisausbildung allgemein, die für einen Teil für Personen mit der sechsmonatigen Dauer, aber nur in einem aliquoten
    Ausmaß, das die Funktion nicht rechnet. -/
def alteAnerkennungGilt (fuerGesamte personMitSechsMonaten : Bool) : Wertung :=
  if fuerGesamte || personMitSechsMonaten then .ja else .offen

/-- Ein Beginn ab 1. August 2026 oder zwischen 1. September 2025 und 31. Juli 2026 verlangt sechs Monate; ein
    früherer Beginn ohne die übrigen Merkmale ist offen. Die Zeilen mit einem Doktorat nach dem Beginn sind nur
    Rechenproben für die Grenztage der Z 1. -/
theorem aerzteg_basis_sechs_monate_uebergang :
    basisMonate { doktorat := none, beginn := ⟨2026, 8, 1⟩, alterAntragZ6 := false } = some 6 ∧
    basisMonate { doktorat := none, beginn := ⟨2025, 9, 1⟩, alterAntragZ6 := false } = some 6 ∧
    basisMonate { doktorat := none, beginn := ⟨2025, 8, 31⟩, alterAntragZ6 := false } = none ∧
    basisMonate { doktorat := some ⟨2024, 3, 29⟩, beginn := ⟨2025, 1, 2⟩, alterAntragZ6 := false } = some 6 ∧
    basisMonate { doktorat := some ⟨2024, 3, 28⟩, beginn := ⟨2025, 1, 2⟩, alterAntragZ6 := false } = none ∧
    basisMonate { doktorat := some ⟨2026, 7, 31⟩, beginn := ⟨2025, 1, 2⟩, alterAntragZ6 := false } = some 6 ∧
    basisMonate { doktorat := some ⟨2026, 8, 1⟩, beginn := ⟨2025, 1, 2⟩, alterAntragZ6 := false } = none ∧
    basisMonate { doktorat := none, beginn := ⟨2025, 1, 2⟩, alterAntragZ6 := true } = some 6 := by
  decide

/-- Basisausbildungszeiten werden auf keinen späteren Teil angerechnet. -/
theorem aerzteg_basis_nicht_anrechenbar :
    anrechnungAufSpaetereAusbildung true = .nein ∧ anrechnungAufSpaetereAusbildung false = .offen := by
  decide

/-- Eine Sonderkrankenanstalt zählt nur mit Anerkennungsbescheid, eine allgemeine Krankenanstalt ohne. -/
theorem aerzteg_sonderkrankenanstalt_nur_mit_bescheid :
    basisStaetteAnerkannt (.sonderkrankenanstalt false) = false ∧
    basisStaetteAnerkannt (.sonderkrankenanstalt true) = true ∧
    basisStaetteAnerkannt .allgemeineKrankenanstalt = true ∧ basisStaetteAnerkannt .andere = false := by
  decide

example :
    neueAllgemeinmedizinBeginnZulaessig ⟨2026, 5, 31⟩ = false ∧
    neueAllgemeinmedizinBeginnZulaessig ⟨2026, 6, 1⟩ = true ∧
    (let l : BasisLage := { doktorat := none, beginn := ⟨2026, 8, 1⟩, alterAntragZ6 := false }
     basisausbildungErfuellt l 6 true = .ja ∧ basisausbildungErfuellt l 5 true = .nein ∧
     basisausbildungErfuellt l 6 false = .nein) ∧
    (let l : BasisLage := { doktorat := none, beginn := ⟨2025, 8, 31⟩, alterAntragZ6 := false }
     basisausbildungErfuellt l 5 true = .nein ∧ basisausbildungErfuellt l 6 true = .offen ∧
     basisausbildungErfuellt l 8 true = .offen ∧ basisausbildungErfuellt l 9 true = .ja ∧
     basisausbildungErfuellt l 9 false = .nein) ∧
    basisausbildungVerlangt false true = false ∧ basisausbildungVerlangt false false = true ∧
    basisausbildungVerlangt true true = true ∧ teilanerkennungMoeglich true .ja = .ja ∧
    teilanerkennungMoeglich true .nein = .nein ∧ teilanerkennungMoeglich false .ja = .nein ∧ ruecknahmeGeboten false false = false ∧
    ruecknahmeGeboten true false = true ∧ ruecknahmeGeboten false true = true ∧
    alteAnerkennungGilt true false = .ja ∧ alteAnerkennungGilt false true = .ja ∧
    alteAnerkennungGilt false false = .offen := by
  decide

end AustrianLawLean.AerzteG.Basisausbildung
