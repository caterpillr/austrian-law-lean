import AustrianLawLean.Grundlagen.Wertung

/-!
# Unterrichtsfreiheit, häuslicher Unterricht, Religionsunterricht, Staatsaufsicht (Art 17 Satz 2 bis 5 StGG)

Art 17 StGG regelt neben der Freiheit der Wissenschaft (Satz 1, `StGG/Meinung.lean`) das Unterrichtswesen: das Recht, Unterrichts- und
Erziehungsanstalten zu gründen (Satz 2), den häuslichen Unterricht (Satz 3), die Sorge für den Religionsunterricht (Satz 4) und die oberste
Leitung und Aufsicht des Staates (Satz 5). Das Modul rechnet das, was die gelesenen Rechtssätze tragen, mit **eigenen Ergebnistypen**,
die „nicht gewährleistet“ nicht als „verboten“ lesen lassen.

Zählung: Der RIS-Wortlaut von Art 17 StGG ist nicht in Absätze gegliedert; das Modul nennt „Satz n“ und schreibt in Klammern die Zählung des
VfGH dazu (E1993/2014 nennt für Art 17 die „Abs2, Abs3 und Abs5“; Satz 2 = Abs 2, Satz 3 = Abs 3, Satz 5 = Abs 5; Satz 4 = Abs 4 folgt daraus
nur durch Ausschluss, ein Rechtssatz zu Abs 4 wurde nicht gelesen).

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der Staatsbürger, RGBl. Nr. 142/1867, Art 17
(`NOR12000056`).

Zitate:
* **Art 17 StGG Satz 2:** „Unterrichts- und Erziehungsanstalten zu gründen und an solchen Unterricht zu ertheilen, ist jeder Staatsbürger
  berechtigt, der seine Befähigung hiezu in gesetzlicher Weise nachgewiesen hat.“
* **Art 17 StGG Satz 3:** „Der häusliche Unterricht unterliegt keiner solchen Beschränkung.“
* **Art 17 StGG Satz 4:** „Für den Religionsunterricht in den Schulen ist von der betreffenden Kirche oder Religionsgesellschaft Sorge zu
  tragen.“
* **Art 17 StGG Satz 5:** „Dem Staate steht rücksichtlich des gesammten Unterrichts- und Erziehungswesens das Recht der obersten Leitung
  und Aufsicht zu.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen (Abfrage `ris.py judikatur "StGG Art17" --gericht Vfgh`).

* **Häuslicher Unterricht und Schulpflicht.** VfGH G377/2018 (6. 3. 2019, ECLI:AT:VFGH:2019:G377.2018): „Die Freiheit des häuslichen Unterrichts beschränkt nicht
  die in Art14 Abs7a B-VG verankerte Schulpflicht und kann daher entsprechenden Regelungen, die der Sicherung des Ausbildungserfolges von
  schulpflichtigen Schülerinnen und Schülern dienen, nicht entgegengehalten werden. Art17 Abs3 StGG garantiert also nicht die Möglichkeit, die
  Schulpflicht durch häuslichen Unterricht zu erfüllen.“ Ebenso VfGH E2766/2022 (29. 11. 2022, ECLI:AT:VFGH:2022:E2766.2022): „Art17 Abs3 StGG garantiert nicht
  die Möglichkeit, die Schulpflicht durch häuslichen Unterricht zu erfüllen.“
* **Schulen und häuslicher Unterricht sind nicht gleich.** VfGH E1993/2014 (10. 3. 2015, ECLI:AT:VFGH:2015:E1993.2014): „Eine grundlegende
  Unterscheidung zwischen diesen Arten der Ausbildung ist schon durch Art17 StGG gegeben, der in den Abs2, Abs3 und Abs5 Schulen und
  häuslichen Unterricht gerade nicht gleich regelt.“
* **Öffentlichkeitsrecht.** VfGH B178/64 (27. 9. 1965, ECLI:AT:VFGH:1965:B178.1965): „Das Öffentlichkeitsrecht einer Privatschule läßt sich nicht aus Art. 17 StGG ableiten.“

## Befunde

* **Satz 2 (`satz2`):** Berechtigt ist, wer **Staatsbürger** ist und seine Befähigung „in gesetzlicher Weise nachgewiesen“ hat; ob das der Fall ist, ist
  eine Wertung (Voreinstellung `offen`). Das ist die Berechtigung nach Art 17, keine Aussage über sonstige Voraussetzungen (Privatschulgesetz).
  `nichtBerechtigt` heißt nur, dass Satz 2 sie nicht gibt, nicht, dass die Gründung verboten ist.
* **Satz 3 (`art17Satz3`):** Der häusliche Unterricht unterliegt nach dem Wortlaut „keiner solchen Beschränkung“ (gemeint ist nach der Lesart des Modells
  der Befähigungsnachweis nach Satz 2: **Auslegung**). Die Freiheit des häuslichen Unterrichts erfüllt aber **nicht** die Schulpflicht
  (`nichtGewaehrleistet`; G377/2018, E2766/2022). Auch ein gleicher Maßstab wie bei Privatschulen ist nicht gewährleistet (E1993/2014).
  `nichtGewaehrleistet` heißt: Art 17 Abs 3 garantiert es nicht; es heißt nicht, dass es verboten ist (die Regelung steht im Schulpflichtgesetz,
  `SchPflG/Schulpflicht.lean`).
* **Satz 4 und 5 (`zustaendig`):** Die Sorge für den Religionsunterricht in den Schulen liegt nach dem Wortlaut bei der betreffenden Kirche oder
  Religionsgesellschaft, die oberste Leitung und Aufsicht über das gesamte Unterrichts- und Erziehungswesen beim Staat. Das ist eine Setzung nach dem
  Wortlaut, nicht gerechnet.
* **Öffentlichkeitsrecht (`oeffentlichkeitsrechtAusArt17`):** Nach B178/64 nicht aus Art 17 ableitbar (Setzung nach dem Rechtssatz, aus 1965).

## Nicht modelliert

* Der Inhalt des Befähigungsnachweises und das Privatschulgesetz, das Öffentlichkeitsrecht, die Anerkennung von Prüfungen, die Untersagung des häuslichen
  Unterrichts nach § 11 SchPflG (Verweis: `SchPflG/Schulpflicht.lean`; in den gelesenen Rechtssätzen zu Art 17 nicht entschieden), das Verhältnis
  von Elternrecht und Staatsaufsicht (1. ZP Art 2: `EMRK/Bildung.lean`), die Abmeldung vom Religionsunterricht (`RUG/Religionsunterricht.lean`).
* Satz 1 (Freiheit der Wissenschaft und ihrer Lehre) steht in `StGG/Meinung.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Unterricht

open Grundlagen.Wertung

/-! ## Satz 2: Recht zur Gründung von Unterrichtsanstalten -/

/-- Ergebnis zu Art 17 Satz 2. -/
inductive Berechtigung where
  /-- Art 17 Satz 2 berechtigt: Staatsbürger mit nachgewiesener Befähigung. -/
  | berechtigt
  /-- Art 17 Satz 2 berechtigt nicht (kein Staatsbürger oder Befähigung nicht nachgewiesen). Das heißt nicht „verboten“. -/
  | nichtBerechtigt
  /-- Nicht entschieden: Ob die Befähigung in gesetzlicher Weise nachgewiesen ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 17 Satz 2 StGG: Zur Gründung von Unterrichts- und Erziehungsanstalten und zum Unterricht an ihnen ist jeder Staatsbürger berechtigt, der
    seine Befähigung hiezu in gesetzlicher Weise nachgewiesen hat (`befaehigung`: Wertung, Voreinstellung `offen`). -/
def satz2 (staatsbuerger : Bool) (befaehigung : Wertung := .offen) : Berechtigung :=
  match Wertung.und (Wertung.ofBool staatsbuerger) befaehigung with
  | .ja => .berechtigt
  | .nein => .nichtBerechtigt
  | .offen => .offen

/-- Alle drei Ausgänge am Beispiel (Nicht-Leerheit). -/
theorem satz2_ausgaenge :
    satz2 true .ja = .berechtigt ∧ satz2 false .ja = .nichtBerechtigt ∧ satz2 true .nein = .nichtBerechtigt ∧
    satz2 true = .offen := by
  decide

/-- Ein Nicht-Staatsbürger ist nach Satz 2 nie berechtigt, gleich wie die Befähigung steht (der Personenkreis steht im Wortlaut fest). -/
theorem satz2_nur_staatsbuerger (b : Wertung) : satz2 false b = .nichtBerechtigt := by
  cases b <;> rfl

/-- Offen ist nicht berechtigt: Ohne Entscheidung zur Befähigung ist das Ergebnis nie `berechtigt`. -/
theorem satz2_offen_nie_berechtigt : satz2 true .offen ≠ .berechtigt := by decide

/-- Das Öffentlichkeitsrecht einer Privatschule lässt sich nach VfGH B178/64 nicht aus Art 17 StGG ableiten (Setzung nach dem Rechtssatz von 1965,
    Aktualität nicht geprüft). -/
def oeffentlichkeitsrechtAusArt17 : Wertung := .nein

/-! ## Satz 3: Häuslicher Unterricht -/

/-- Was Art 17 Satz 3 StGG im Hinblick auf den häuslichen Unterricht gewährleistet, soweit die gelesenen Rechtssätze es tragen. -/
inductive Gegenstand where
  /-- Der häusliche Unterricht ohne den Befähigungsnachweis nach Satz 2 (Wortlaut Satz 3, in der Lesart des Modells). -/
  | hausunterrichtOhneBefaehigungsnachweis
  /-- Die Erfüllung der Schulpflicht durch häuslichen Unterricht (G377/2018, E2766/2022). -/
  | erfuellungDerSchulpflicht
  /-- Die Gleichbehandlung des häuslichen Unterrichts mit dem Unterricht in Privatschulen (E1993/2014). -/
  | gleichbehandlungMitPrivatschulen
  /-- Die staatliche Kontrolle des häuslichen Unterrichts (die gelesenen Rechtssätze entscheiden das für Art 17 Abs 3 nicht). -/
  | staatlicheKontrolle
  deriving DecidableEq, Repr

/-- Ergebnis: Garantiert Art 17 Satz 3 das? -/
inductive Gewaehr where
  /-- Art 17 Satz 3 gewährleistet es. -/
  | gewaehrleistet
  /-- Art 17 Satz 3 garantiert es nicht. Das heißt nicht, dass es verboten ist. -/
  | nichtGewaehrleistet
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 17 Satz 3 StGG (VfGH: Abs 3): Was gewährleistet er für den häuslichen Unterricht? Der Wortlaut „keiner solchen Beschränkung“ trägt den
    Wegfall des Befähigungsnachweises (Auslegung); die Rechtsprechung sagt: keine Garantie der Schulpflichterfüllung und kein Anspruch auf
    Gleichbehandlung mit Privatschulen; zur staatlichen Kontrolle: `offen`. -/
def art17Satz3 : Gegenstand → Gewaehr
  | .hausunterrichtOhneBefaehigungsnachweis => .gewaehrleistet
  | .erfuellungDerSchulpflicht => .nichtGewaehrleistet
  | .gleichbehandlungMitPrivatschulen => .nichtGewaehrleistet
  | .staatlicheKontrolle => .offen

/-- Alle drei Ausgänge am Beispiel (Nicht-Leerheit). -/
theorem satz3_ausgaenge :
    art17Satz3 .hausunterrichtOhneBefaehigungsnachweis = .gewaehrleistet ∧
    art17Satz3 .erfuellungDerSchulpflicht = .nichtGewaehrleistet ∧ art17Satz3 .staatlicheKontrolle = .offen := by
  decide

/-- Die Schulpflicht ist durch Art 17 Satz 3 nicht als erfüllbar gewährleistet (G377/2018, E2766/2022). Ausgewiesen als Setzung. -/
theorem schulpflicht_nicht_gewaehrleistet : art17Satz3 .erfuellungDerSchulpflicht ≠ .gewaehrleistet := by decide

/-! ## Satz 4 und 5: Wer ist zuständig? -/

/-- Die Aufgaben, die Satz 4 und 5 zuweisen. -/
inductive Aufgabe where
  /-- Sorge für den Religionsunterricht in den Schulen (Satz 4). -/
  | sorgeReligionsunterricht
  /-- Oberste Leitung und Aufsicht über das gesamte Unterrichts- und Erziehungswesen (Satz 5). -/
  | obersteLeitungUndAufsicht
  deriving DecidableEq, Repr

/-- Wer eine Aufgabe nach Art 17 StGG trägt. -/
inductive Stelle where
  /-- Die betreffende Kirche oder Religionsgesellschaft. -/
  | kircheOderReligionsgesellschaft
  /-- Der Staat. -/
  | staat
  deriving DecidableEq, Repr

/-- Art 17 Satz 4 und 5 StGG: Die Sorge für den Religionsunterricht liegt bei der betreffenden Kirche oder Religionsgesellschaft, die oberste
    Leitung und Aufsicht beim Staat (Setzung nach dem Wortlaut). -/
def zustaendig : Aufgabe → Stelle
  | .sorgeReligionsunterricht => .kircheOderReligionsgesellschaft
  | .obersteLeitungUndAufsicht => .staat

/-- Die beiden Aufgaben liegen bei verschiedenen Stellen (Satz 4 und Satz 5). -/
theorem zustaendig_verschieden :
    zustaendig .sorgeReligionsunterricht = .kircheOderReligionsgesellschaft ∧ zustaendig .obersteLeitungUndAufsicht = .staat := by
  decide

end AustrianLawLean.StGG.Unterricht
