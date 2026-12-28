import AustrianLawLean.Grundlagen.Datum

/-!
# Benzin und Diesel: Qualität und Proben an der Tankstelle (§ 11 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 11 (`NOR40277002`).

* **Qualität:** Kraftstoff an der Tankstelle darf Blei, Benzol, Schwefel und ähnliche Stoffe nicht oder nur in unschädlicher Menge enthalten. Die Grenzwerte stehen in einer Verordnung.
* **Proben:** Die Behörde darf Kraftstoff an Tankstellen und bei Fahrzeugkontrollen untersuchen. Betreiber und Lenker müssen das dulden, sonst kann sie es erzwingen.
* **Kein Geld:** Für die entnommene Menge gibt es keine Entschädigung.
* **Zweite Probe:** Fällt die Probe schlecht aus, kann der Betroffene drei Monate lang eine Vergleichsmenge für eine eigene Untersuchung verlangen.
* **Seit wann:** Diese Fassung gilt seit 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): `KFG 1967 §11` VwGH 0, OGH 0, VfGH 2 Treffer, beide gelesen.

* **VfGH V43/2024 ua, 12. 12. 2024** (`ECLI:AT:VFGH:2024:V43.2024`): Das KFG ist eine ausreichende Grundlage für die Regeln der Kraftstoffverordnung, nach denen Klimaschutz bei der Ölförderung auf die Pflicht zur Senkung der Treibhausgase angerechnet wird.

## Zweifel

* **Probe außerhalb der Betriebszeit:** Sie ist nur bei Gefahr im Verzug und bei Kontrollen von Lenkern und Fahrzeugen erlaubt. Für Kraftstoff unter Aufsicht des Zolls gelten eigene Regeln, die das Modell nicht rechnet.

## Nicht modelliert

* @nicht-modelliert 10011384/p11/abs1: Sichere Tanks und Leitungen.
* @nicht-modelliert 10011384/p11/abs2: Anlagen für Kraftgas.
* @nicht-modelliert 10011384/p11/abs5: Beimischung von Ersatzstoffen nach einer Verordnung.
* @nicht-modelliert 10011384/p11/abs6/satz1: Wer Proben nehmen darf.
* @nicht-modelliert 10011384/p11/abs6/satz4: Kraftstoff unter Aufsicht des Zolls.
* @nicht-modelliert 10011384/p11/abs7/satz2: Der Betreiber informiert seine Mitarbeiter.
* @nicht-modelliert 10011384/p11/abs7/satz4: Hilfe der Polizei.
* @nicht-modelliert 10011384/p11/abs8: Untersuchung der Proben.
* @nicht-modelliert 10011384/p11/abs10/satz2: Bescheid über die Ausgleichsbeträge.
* @nicht-modelliert 10011384/p11/abs10/satz3: Höhe der Ausgleichsbeträge; sie steht in einer Verordnung.
* @nicht-modelliert 10011384/p11/abs10/satz4: Verwendung der Ausgleichsbeträge.
* @nicht-modelliert 10011384/p11/abs10/satz5: Verwendung älterer Ausgleichsbeträge.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 11 KFG: Kraftstoffe (Reinheit, Proben an Tankstelle und Fahrzeug, Vergleichsprobe drei Monate, Ausgleichsbeträge) | `kraftstoff_reinheit`, `kraftstoff_probe`, `vergleichsprobe`

namespace AustrianLawLean.KFG.Kraftstoffe

open Grundlagen (Datum)

/-! ### Qualität -/

/-- Woher der Kraftstoff kommt und wohin er geht. -/
inductive Weg where
  /-- Im Inland zum Verkauf angeboten. -/
  | verkauf
  /-- Zum Verkauf angeboten, wird aber ausgeführt. -/
  | ausfuhr
  /-- Nach Österreich gebracht, im Tank des Fahrzeugs. -/
  | einfuhrImTank
  /-- Nach Österreich gebracht, auf andere Weise, zum Beispiel im Tankwagen. -/
  | einfuhrSonst
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Gelten die österreichischen Grenzwerte für den Kraftstoff?
    * @key 10011384/p11/abs3 -/
def reinheitGilt : Weg → Bool
  | .verkauf | .einfuhrSonst => true
  | .ausfuhr | .einfuhrImTank => false

/-! ### Proben -/

/-- Ort der Probe. -/
inductive Ort where
  /-- Tankstelle oder Betrieb von Erzeuger, Importeur oder Beförderer. -/
  | betrieb
  /-- Kontrolle eines Fahrzeugs oder Lenkers unterwegs. -/
  | fahrzeugkontrolle
  | privathaus
  deriving DecidableEq, Repr

/-- § 11 Abs 6 Satz 2 und 3: Darf die Behörde hier und jetzt eine Probe nehmen? Im Betrieb zu den Betriebszeiten, außer bei Gefahr im Verzug.
    * @key 10011384/p11/abs6/satz2
    * @key 10011384/p11/abs6/satz3 -/
def probeErlaubt (o : Ort) (betriebszeit gefahrImVerzug : Bool) : Bool :=
  match o with
  | .betrieb => betriebszeit || gefahrImVerzug
  | .fahrzeugkontrolle => true
  | .privathaus => false

/-- Was eine Probe für den Betroffenen bedeutet. -/
inductive Folge where
  /-- Er muss sie dulden und Auskunft geben. -/
  | dulden
  /-- Er hat sich geweigert: Die Probe kann erzwungen werden. -/
  | erzwingbar
  /-- Die Probe ist nicht erlaubt. -/
  | keine
  deriving DecidableEq, Repr

/-- § 11 Abs 7 Satz 1 und 3: Was folgt für den Betreiber? Den Zwang nennt Satz 3 nur für den Betrieb, nicht für den Lenker eines Fahrzeugs.
    * @key 10011384/p11/abs7/satz1
    * @key 10011384/p11/abs7/satz3 -/
def folge (o : Ort) (betriebszeit gefahrImVerzug verweigert : Bool) : Folge :=
  if !probeErlaubt o betriebszeit gefahrImVerzug then .keine else if verweigert && o == .betrieb then .erzwingbar else .dulden

/-- § 11 Abs 9 Satz 1: Gibt es Geld für die entnommene Menge? Nein.
    * @key 10011384/p11/abs9/satz1 -/
def entschaedigungFuerProbe : Bool := false

/-- § 11 Abs 9 Satz 2: Bis wann bekommt der Betroffene die Vergleichsmenge? Drei Monate nach der Verständigung, dass die Probe nicht entspricht. Entspricht sie, gibt es keine.
    * @key 10011384/p11/abs9/satz2 -/
def vergleichsmengeBis (entspricht : Bool) (verstaendigt : Datum) : Option Datum := if entspricht then none else some (verstaendigt.plusMonate 3)

/-- § 11 Abs 10 Satz 1: Muss ein Mineralölunternehmen einen Ausgleichsbetrag zahlen? Wenn es nach der Verordnung zu Biokraftstoff oder weniger Treibhausgasen verpflichtet ist und das nicht erfüllt.
    * @key 10011384/p11/abs10/satz1 -/
def ausgleichsbetragFaellig (verpflichtet erfuellt : Bool) : Bool := verpflichtet && !erfuellt

/-! ### Sätze -/

/-- **Qualität:** Die Grenzwerte gelten für Kraftstoff, der hier verkauft oder im Tankwagen eingeführt wird. Was im eigenen Tank über die Grenze kommt, fällt nicht darunter. -/
theorem kraftstoff_reinheit :
    reinheitGilt .verkauf = true ∧ reinheitGilt .einfuhrSonst = true ∧ reinheitGilt .einfuhrImTank = false ∧ reinheitGilt .ausfuhr = false := by decide

/-- **Proben:** im Betrieb zur Betriebszeit, beim Fahrzeug jederzeit. Weigert sich der Betreiber, kann die Behörde die Probe erzwingen. -/
theorem kraftstoff_probe :
    probeErlaubt .betrieb true false = true ∧ probeErlaubt .betrieb false false = false ∧ probeErlaubt .betrieb false true = true ∧ probeErlaubt .fahrzeugkontrolle false false = true ∧ probeErlaubt .privathaus true true = false ∧
    folge .betrieb true false true = .erzwingbar ∧ folge .betrieb true false false = .dulden ∧ folge .betrieb false false true = .keine ∧ folge .fahrzeugkontrolle false false true = .dulden ∧ entschaedigungFuerProbe = false := by decide

/-- **Vergleichsprobe:** Nach einem schlechten Ergebnis vom 10. März steht sie bis 10. Juni bereit. -/
theorem vergleichsprobe :
    vergleichsmengeBis false ⟨2027, 3, 10⟩ = some ⟨2027, 6, 10⟩ ∧ vergleichsmengeBis true ⟨2027, 3, 10⟩ = none ∧ ausgleichsbetragFaellig true false = true ∧ ausgleichsbetragFaellig true true = false ∧ ausgleichsbetragFaellig false false = false := by decide +kernel

end AustrianLawLean.KFG.Kraftstoffe
