import AustrianLawLean.Grundlagen.Datum

/-!
# Erneuerbare-Wärme-Gesetz: neue Baulichkeiten, fossile Brennstoffe, zentrale und dezentrale Anlagen (§ 2 Abs 1 Z 1 bis 11 EWG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Erneuerbare-Wärme-Gesetz (EWG, BGBl. I Nr. 8/2024,
Gesetzesnummer 20012541): Langtitel `NOR40260603`, § 2 (`NOR40260598`), § 3 (`NOR40260599`, nur für die Wendung „die mit fossilen
Brennstoffen betrieben werden können“), § 6 (`NOR40260602`, Inkrafttreten). In Kraft seit 29. Februar 2024 (Angabe des RIS zum
Inkrafttreten; § 6 Abs 2: „mit dem der Kundmachung folgenden Tag“). Eine kundgemachte spätere Fassung gibt es nicht (abgefragt mit
`--datum 2028-01-01`: dieselben Dokumentnummern wie am 9. Dezember 2026).

Zitate:
* **§ 2 Abs 1 Z 1 EWG:** „neue Baulichkeiten die Errichtung von neuen Gebäuden und von Gebäuden, bei denen nach Abtragung
  bestehender baulicher Anlagen alte Fundamente oder die bestehenden tragenden Außenbauteile ganz oder teilweise wieder
  benützt werden;“
* **§ 2 Abs 1 Z 2 und 3 EWG:** „Anlage bzw. Anlage zur Wärmebereitstellung eine Anlage zum Zwecke der Raumheizung oder der
  Warmwasserbereitung oder einer Kombination davon für ein oder mehrere Gebäude, Gebäudeteile, Nutzungseinheiten oder Räume
  unter Einsatz von Energie; Einrichtungen gemäß Z 12 sind von dieser Definition ausgenommen; 3. Errichtung einer oder
  mehrerer Anlagen den Einbau oder die Aufstellung von einer oder mehreren Anlagen zur Wärmebereitstellung;“
* **§ 2 Abs 1 Z 4 bis 8 EWG:** „fossile Brennstoffe sind die in den Z 5 bis Z 8 angeführten Brennstoffe; Abwärme aus fossilen
  Brennstoffen, die für die Gewinnung von Prozesswärme verwendet werden, ist nicht umfasst; 5. feste fossile Brennstoffe
  insbesondere Stückkohle (Braunkohle, Steinkohle), Briketts, Torf und Koks, die für die Wärmebereitstellung eingesetzt werden
  können; 6. flüssige fossile Brennstoffe insbesondere Heizöl, Diesel und Petroleum, die für die Wärmebereitstellung
  eingesetzt werden können; 7. fossiles Flüssiggas insbesondere Propan, Propen, Butan, Buten und deren Gemische, die für die
  Wärmebereitstellung eingesetzt werden können; 8. gasförmige fossile Brennstoffe insbesondere Erdgas, das für die
  Wärmebereitstellung eingesetzt werden kann;“
* **§ 2 Abs 1 Z 9 bis 11 EWG:** „zentrale Anlage eine Anlage gemäß Z 2, über die mehrere oder alle Nutzungseinheiten eines
  oder mehrerer Gebäude mit Wärme versorgt werden; 10. dezentrale Anlage eine Anlage gemäß Z 2, über die lediglich einzelne
  Räume oder eine von mehreren Nutzungseinheiten eines Gebäudes mit Wärme versorgt werden; 11. Nutzungseinheit ein baulich
  abgeschlossener, nach der Verkehrsauffassung selbstständiger Teil eines Gebäudes, der nach seiner Art und Größe geeignet ist,
  der Befriedigung individueller Wohnbedürfnisse von Menschen oder anderen Zwecken zu dienen;“
* **§ 2 Abs 2 EWG:** „Verweist dieses Bundesgesetz auf andere Bundesgesetze, so sind diese – soweit nicht ausdrücklich anderes
  angeordnet wird – in ihrer jeweils geltenden Fassung anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EWG §2"` und `"EWG §3"` (Justiz und Verwaltungsgerichtshof): kein Treffer zum Erneuerbare-Wärme-Gesetz
(der einzige Treffer betrifft die Europäische Wirtschaftsgemeinschaft, „EWG“ im Sinn der Zollvorschriften). Keine Entscheidung
zu den Begriffen.

## Befunde

* **Das Gesetz kennt vier Brennstoffgruppen (`istFossil`, `fossilGruppen`):** feste, flüssige, fossiles Flüssiggas und gasförmige
  fossile Brennstoffe. Fossiles Flüssiggas (Z 7) ist **nicht** unter den gasförmigen fossilen Brennstoffen (Z 8) genannt; das
  wirkt in `EWG.Verbot` bei der Ausnahme für zentrale Anlagen.
* **Wiederverwendete Fundamente machen den Umbau zur neuen Baulichkeit (`baulichkeit_beispiele`):** Wer ein Gebäude abträgt und die
  alten Fundamente oder tragende Außenbauteile ganz oder teilweise weiterbenützt, errichtet eine neue Baulichkeit, nicht bloß
  ein Gebäude „bestehend“.
* **Eine einzelne Wohnung heizt dezentral, das ganze Haus zentral (`anlagenart_beispiele`):** Eine Gastherme für eine von mehreren
  Nutzungseinheiten ist eine dezentrale Anlage, die Heizung für alle oder mehrere Nutzungseinheiten eine zentrale. Die Heizung für
  den einzigen Nutzungsbereich eines Einfamilienhauses versorgt „alle“ Nutzungseinheiten: zentral.

**Annahmen:** Eine Anlage versorgt mindestens eine Nutzungseinheit oder einzelne Räume. Was als Nutzungseinheit zählt (Z 11), ist
eine Wertung des Aufrufers; das Modell rechnet mit den Zahlen. Bei einer Anlage, die mehrere Brennstoffe nutzen kann, zählt jeder
Brennstoff, mit dem sie betrieben werden kann (§ 3 Abs 1: „die mit fossilen Brennstoffen betrieben werden können“).

## Nicht modelliert

* Die Grenzen zwischen den Brennstoffgruppen im Einzelfall (die Aufzählung nennt „insbesondere“ Beispiele); Biomasse, Strom,
  Umgebungswärme, Wasserstoff und andere nicht fossile Quellen sind im Modell `nichtFossil`.
* Abwärme aus fossilen Brennstoffen, die für Prozesswärme verwendet wird (Z 4 zweiter Halbsatz).
* Der Begriff „Fernwärme“ und die qualitätsgesicherte Fernwärme (Z 12 bis 14): siehe `EWG.Fernwaerme`.
* Der Begriff „Gebäude“ (das EWG definiert ihn nicht; maßgeblich ist das jeweilige Bau- und Raumordnungsrecht der Länder).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EWG.Begriffe

open Grundlagen

/-- Der 29. Februar 2024: Tag des Inkrafttretens des Erneuerbare-Wärme-Gesetzes (Angabe des RIS, § 6 Abs 2 EWG). -/
def inkrafttreten : Datum := ⟨2024, 2, 29⟩

/-- Ob ein Bauvorhaben eine „neue Baulichkeit“ ist (§ 2 Abs 1 Z 1 EWG). -/
inductive Baulichkeit where
  /-- Errichtung eines neuen Gebäudes. -/
  | neuesGebaeude
  /-- Gebäude, bei dem nach Abtragung bestehender baulicher Anlagen alte Fundamente oder die bestehenden tragenden
      Außenbauteile ganz oder teilweise wieder benützt werden. -/
  | wiederverwendungVonFundamentenOderAussenbauteilen
  /-- Ein bestehendes Gebäude, das nicht abgetragen wird (Umbau, Sanierung, Heizungstausch): keine neue Baulichkeit. -/
  | bestehendesGebaeude
  deriving DecidableEq, Repr

/-- Ist es eine „neue Baulichkeit“ (§ 2 Abs 1 Z 1 EWG)? -/
def istNeueBaulichkeit : Baulichkeit → Bool
  | .neuesGebaeude => true
  | .wiederverwendungVonFundamentenOderAussenbauteilen => true
  | .bestehendesGebaeude => false

/-- Die Energieträger, nach denen das Gesetz unterscheidet (§ 2 Abs 1 Z 4 bis 8 EWG). -/
inductive Energietraeger where
  /-- Feste fossile Brennstoffe (Z 5): Kohle, Briketts, Torf, Koks. -/
  | festFossil
  /-- Flüssige fossile Brennstoffe (Z 6): Heizöl, Diesel, Petroleum. -/
  | fluessigFossil
  /-- Fossiles Flüssiggas (Z 7): Propan, Butan und ihre Gemische. -/
  | fluessiggasFossil
  /-- Gasförmige fossile Brennstoffe (Z 8): Erdgas. -/
  | gasfoermigFossil
  /-- Jeder andere Energieträger (erneuerbar, Strom, Fernwärme und so weiter). -/
  | nichtFossil
  deriving DecidableEq, Repr

/-- Ist der Energieträger ein „fossiler Brennstoff“ im Sinn von § 2 Abs 1 Z 4 EWG (die in Z 5 bis 8 angeführten)? -/
def istFossil : Energietraeger → Bool
  | .festFossil => true
  | .fluessigFossil => true
  | .fluessiggasFossil => true
  | .gasfoermigFossil => true
  | .nichtFossil => false

/-- Kann die Anlage mit mindestens einem fossilen Brennstoff betrieben werden? -/
def kannFossilBetreiben (l : List Energietraeger) : Bool := l.any istFossil

/-- Zentrale oder dezentrale Anlage (§ 2 Abs 1 Z 9 und 10 EWG). -/
inductive Anlagenart where
  /-- Zentral: versorgt mehrere oder alle Nutzungseinheiten eines oder mehrerer Gebäude. -/
  | zentral
  /-- Dezentral: versorgt lediglich einzelne Räume oder eine von mehreren Nutzungseinheiten eines Gebäudes. -/
  | dezentral
  deriving DecidableEq, Repr

/-- Zentral oder dezentral nach Z 9 und 10: `versorgt` Nutzungseinheiten (mindestens eine) werden beheizt, im Gebäude gibt es
    `gesamt` Nutzungseinheiten, nurEinzelneRaeume heißt, die Anlage versorgt nur einzelne Räume. Dezentral ist sie, wenn sie nur
    einzelne Räume oder genau eine von mehreren Nutzungseinheiten versorgt; sonst zentral (mehrere oder alle). -/
def anlagenart (versorgt gesamt : Nat) (nurEinzelneRaeume : Bool) : Anlagenart :=
  if nurEinzelneRaeume || (versorgt = 1 && 2 ≤ gesamt) then .dezentral else .zentral

/-- Befund (ausgewiesen: er entfaltet die Definition `istFossil`): Von den fünf Energieträgern sind genau vier fossil. -/
theorem fossilGruppen :
    istFossil .festFossil = true ∧ istFossil .fluessigFossil = true ∧ istFossil .fluessiggasFossil = true ∧
    istFossil .gasfoermigFossil = true ∧ istFossil .nichtFossil = false := by
  decide

/-- Beispiele: Neubau und Wiederverwendung der Fundamente sind neue Baulichkeiten, ein bestehendes Gebäude nicht. -/
theorem baulichkeit_beispiele :
    istNeueBaulichkeit .neuesGebaeude = true ∧
    istNeueBaulichkeit .wiederverwendungVonFundamentenOderAussenbauteilen = true ∧
    istNeueBaulichkeit .bestehendesGebaeude = false := by
  decide

/-- Beispiele: Eine Gastherme für eine von zwölf Wohnungen ist dezentral, eine Heizung für alle zwölf zentral, die für ein
    Einfamilienhaus (eine von einer Nutzungseinheit) ebenfalls zentral; ein Heizstrahler in einem Raum ist dezentral. -/
theorem anlagenart_beispiele :
    anlagenart 1 12 false = .dezentral ∧ anlagenart 12 12 false = .zentral ∧ anlagenart 1 1 false = .zentral ∧
    anlagenart 1 1 true = .dezentral ∧ anlagenart 4 12 false = .zentral := by
  decide

/-- Befund: Eine Anlage, die mehrere Nutzungseinheiten versorgt und nicht nur einzelne Räume, ist nie dezentral
    (Z 9: „mehrere oder alle“), gleich in welchem Haus. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem mehrere_einheiten_zentral (v g : Nat) (h : 2 ≤ v) : anlagenart v g false = .zentral := by
  unfold anlagenart
  have : ¬ (v = 1 ∧ 2 ≤ g) := by omega
  simp [this]

/-- Befund: Eine Anlage kann nur dann fossil betrieben werden, wenn der Katalog mindestens einen fossilen Brennstoff
    enthält; eine reine Wärmepumpe (nur `nichtFossil`) nie. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem waermepumpe_nicht_fossil : kannFossilBetreiben [.nichtFossil] = false := by
  decide

end AustrianLawLean.EWG.Begriffe
