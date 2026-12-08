/-!
# Beitrag von land- und forstwirtschaftlichen Betrieben (§ 44 FLAG 1967)

Fassung: RIS, geltende Fassung vom 8. Dezember 2026 (Stichtag des Pakets 7. Dezember 2026), CC BY 4.0. Familienlastenausgleichsgesetz 1967
(FLAG 1967, Gesetzesnummer 10008220) § 44 (`NOR40217822`) und § 39 (`NOR40176589`, Aufbringung der Mittel); die Fassung ab 1. Jänner 2027 hat für § 44 dieselbe
Dokumentnummer (keine Änderung).

Zitate:
* **§ 39 Abs 2 lit d und Abs 3 FLAG 1967:** Die Mittel des Ausgleichsfonds für Familienbeihilfen werden aufgebracht „durch Beiträge von land- und
  forstwirtschaftlichen Betrieben“; „Die im Abs. 2 lit. a und lit. d angeführten Beiträge sind ausschließliche Bundesabgaben im Sinne des § 6 Abs. 1 Z 1 des
  Finanz-Verfassungsgesetzes 1948.“
* **§ 44 Abs 1 FLAG 1967:** „Der Beitrag von land- und forstwirtschaftlichen Betrieben ist a) von allen land- und forstwirtschaftlichen Betrieben
  im Sinne des § 1 Abs. 2 Z. 1 des Grundsteuergesetzes 1955, BGBl. Nr. 149, b) von Grundstücken im Sinne des § 1 Abs. 2 Z. 2 des
  Grundsteuergesetzes 1955, soweit es sich um unbebaute Grundstücke handelt, die nachhaltig land- und forstwirtschaftlich genutzt werden, im
  Ausmaß von 125 v. H. der Beitragsgrundlage zu entrichten.“ „Die Beitragsgrundlage hinsichtlich der in lit. a angeführten Betriebe ist der für
  Zwecke der Grundsteuer ermittelte Meßbetrag.“ „Hinsichtlich der in lit. b angeführten Grundstücke bildet die Beitragsgrundlage ein besonderer
  Meßbetrag, der sich nach den Vorschriften des Grundsteuergesetzes 1955 ergeben würde, wenn das Grundstück als land- und forstwirtschaftliches
  Vermögen im Sinne des Bewertungsgesetzes bewertet worden wäre.“
* **§ 44 Abs 2 FLAG 1967:** „Für die Erhebung des Beitrages gemäß Abs. 1 ist das Finanzamt Österreich zuständig; die Bestimmungen des
  Grundsteuergesetzes 1955 finden sinngemäß Anwendung. Die Beiträge sind von dem Grundstückeigentümer zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: beim VwGH `ris.py judikatur "FLAG 1967 §44"` ohne Treffer, beim VfGH ebenso; die Freitextsuche „FLAG 1967 § 44“ beim VwGH findet nur
Rechtssätze zu anderen Normen (§ 44 ASVG und anderes). Zu § 44 FLAG gibt es im RIS keine Rechtsprechung (Stand 8. Dezember 2026).

## Befunde

* **Der Beitrag ist 125 % des Grundsteuermessbetrags (`beitrag_ist_125`, `beitrag_monoton`):** Anders als bei der Grundsteuer wird er nicht mit
  einem Hebesatz der Gemeinde vervielfacht; Beitragsgrundlage ist der Messbetrag selbst (lit a) oder ein besonderer, fiktiv ermittelter Messbetrag (lit b).
* **Zwei Gruppen von Beitragspflichtigen (`ergebnis`):** Land- und forstwirtschaftliche Betriebe im Sinn des Grundsteuergesetzes und unbebaute
  Grundstücke, die nachhaltig land- und forstwirtschaftlich genutzt werden. Ein bebautes Grundstück oder ein nicht nachhaltig genutztes ist nicht
  erfasst; das Ergebnis sagt `nichtErfasst`, nicht null Euro.
* **Schuldner ist der Grundstückseigentümer, nicht der Bewirtschafter (Abs 2).**

**Annahmen:** Beträge in Cent. Der Messbetrag ist eine Eingabe (die Ermittlung nach dem Grundsteuergesetz 1955 und dem Bewertungsgesetz ist nicht
modelliert). Der Beitrag wird nach § 204 Abs 2 BAO kaufmännisch auf Cent gerundet; ob der Messbetrag selbst auf Cent oder auf Euro gerundet
vorliegt, sagt § 44 nicht.

## Nicht modelliert

* Die Ermittlung des Messbetrags (Grundsteuergesetz 1955, Bewertungsgesetz), die Abgrenzung land- und forstwirtschaftlicher Betriebe, die
  Fälligkeit und Festsetzung nach dem Grundsteuergesetz, die Ausnahme von der Beitragspflicht, die Aufteilung des Aufkommens und der Dienstgeberbeitrag
  (§ 41, siehe `AustrianLawLean.FLAG.Dienstgeberbeitrag`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FLAG.BeitragLandwirtschaft

/-- § 204 Abs 1 und 2 BAO: kaufmännische Rundung eines Bruchs `z / n` auf ganze Einheiten: `(2 z + n) / (2 n)`. -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- Das Beitragsobjekt (§ 44 Abs 1 lit a und b). -/
inductive Objekt where
  /-- lit a: ein land- und forstwirtschaftlicher Betrieb im Sinn von § 1 Abs 2 Z 1 Grundsteuergesetz 1955. -/
  | betrieb
  /-- lit b: ein Grundstück im Sinn von § 1 Abs 2 Z 2 Grundsteuergesetz 1955, unbebaut und nachhaltig land- und forstwirtschaftlich genutzt. -/
  | unbebautesGrundstueck
  /-- Ein anderes Grundstück (bebaut, oder nicht nachhaltig land- und forstwirtschaftlich genutzt). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Der Ausgang. -/
inductive Ergebnis where
  /-- Nicht beitragspflichtig (nicht: null Euro Beitrag). -/
  | nichtErfasst
  /-- Der Beitrag in Cent. -/
  | beitrag (cent : Nat)
  deriving DecidableEq, Repr

/-- § 44 Abs 1: 125 v. H. der Beitragsgrundlage, auf Cent gerundet. -/
def beitragBetrag (messbetrag : Nat) : Nat := rundeKaufm (messbetrag * 125) 100

/-- § 44 Abs 1: Beitragspflichtig sind Betriebe (lit a) und unbebaute, nachhaltig land- und forstwirtschaftlich genutzte Grundstücke (lit b); die
    Beitragsgrundlage `messbetrag` ist der (bei lit b besondere) Messbetrag in Cent. -/
def ergebnis (o : Objekt) (messbetrag : Nat) : Ergebnis :=
  match o with
  | .betrieb => .beitrag (beitragBetrag messbetrag)
  | .unbebautesGrundstueck => .beitrag (beitragBetrag messbetrag)
  | .sonstiges => .nichtErfasst

/-! ## Beispiele (jeder Ausgang) -/

/-- Ein Messbetrag von 100 Euro (10 000 Cent) ergibt einen Beitrag von 125 Euro; ein sonstiges Grundstück ist nicht erfasst. -/
example :
    ergebnis .betrieb 10000 = .beitrag 12500 ∧ ergebnis .unbebautesGrundstueck 10000 = .beitrag 12500 ∧
    ergebnis .sonstiges 10000 = .nichtErfasst := by decide

/-- Rundung: Ein Messbetrag von 3 Cent ergibt 3,75 Cent, gerundet 4 Cent. -/
example : beitragBetrag 3 = 4 ∧ beitragBetrag 0 = 0 := by decide

/-! ## Sätze -/

/-- Befund: Der Beitrag ist 125 % des Messbetrags, bis auf höchstens einen halben Cent Rundung. -/
theorem beitrag_ist_125 (m : Nat) : 200 * beitragBetrag m ≤ 250 * m + 100 := by
  unfold beitragBetrag rundeKaufm
  have := Nat.div_mul_le_self (2 * (m * 125) + 100) (2 * 100)
  omega

/-- Befund: Mit dem Messbetrag steigt der Beitrag (schwach). -/
theorem beitrag_monoton {a b : Nat} (h : a ≤ b) : beitragBetrag a ≤ beitragBetrag b := by
  unfold beitragBetrag rundeKaufm
  exact Nat.div_le_div_right (by omega)

/-- Befund: Beide Beitragsobjekte tragen denselben Satz; der Unterschied liegt nur in der Beitragsgrundlage. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem gleicher_satz (m : Nat) : ergebnis .betrieb m = ergebnis .unbebautesGrundstueck m := rfl

end AustrianLawLean.FLAG.BeitragLandwirtschaft
