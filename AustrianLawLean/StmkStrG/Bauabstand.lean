import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964 (LStVG): Bauliche Anlagen und Einfriedungen an Straßen (§ 24 Abs 1)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000068,
Stammfassung LGBl. Nr. 154/1964, zuletzt geändert durch LGBl. Nr. 68/2025. Dokumentnummern der geltenden Fassung:
§ 24 `LST40000930` (gültig ab 5. 7. 2008), § 7 `LST40028092` (gültig ab 17. 7. 2021; Abkürzung „LStVG. 1964“).

Zitate:
* **§ 24 Abs 1 Z 2 (Tabelle):** „Innerhalb der angeführten Grenzen dürfen folgende Maßnahmen nicht vorgenommen werden:“ Für
  „Errichtung von und Zubau an baulichen Anlagen sowie Veränderungen des natürlichen Geländes“: Grenze bei Landesstraßen 15 m,
  bei Gemeindestraßen 5 m; für „Errichtung und Änderung von Einfriedungen, ausgenommen Zäune, welche die Ablagerung von Schnee
  nicht behindern“: bei Landesstraßen 5 m, bei Gemeindestraßen 2 m.
* **§ 24 Abs 1 Z 3:** „Die zuständige Straßenverwaltung hat auf Antrag Ausnahmen von den in Z 1 und 2 enthaltenen Vorschriften zuzustimmen,
  soweit dadurch Rücksichten auf den Bestand der Straßenanlagen, die Verkehrssicherheit und Rücksichten auf die künftige
  Verkehrsentwicklung nicht beeinträchtigt werden.“
* **§ 24 Abs 1 Z 4:** „Wird die Zustimmung nicht binnen sechs Wochen nach Einlagen des Antrages erteilt, so entscheidet auf Antrag die
  Landesregierung bzw. die Gemeinde über die Ausnahmebewilligung.“
* **§ 24 Abs 2:** „Die Entfernung der im Abs. 1 genannten Zonen ist zu messen: 1. vom äußeren Rand des Straßengrabens, 2. bei
  aufgedämmten Straßen vom Böschungsfuß, 3. bei im Gelände eingeschnittenen Straßen von der oberen Einschnittböschungskante,
  4. in Ermangelung von Gräben und Böschungen von der äußeren Begrenzungslinie der Straßenbankette.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Steiermark.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 16. 12. 2026 (Leser r1216-2, VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuchen `LStVG Straßengrenze` (5 Treffer)
und `Landes-Straßenverwaltungsgesetz Baufluchtlinie` (2 Treffer, andere Länder). Keine Entscheidung zu § 24 LStVG gefunden;
VwGH 2006/06/0230 betrifft die Straßengrenze, nennt aber § 24 nicht. Alles Folgende stützt sich allein auf den Wortlaut.

## Befunde

* **Bei Landesstraßen ist die Zone tiefer als bei Gemeindestraßen (`bauten_landes_15`):** Für Bauten und
  Geländeveränderungen 15 m gegenüber 5 m (dreimal so tief); für Einfriedungen 5 m gegenüber 2 m (zweieinhalbmal so tief). Die Grenze gehört zur Zone (Lesart:
  „innerhalb der angeführten Grenzen“ als Abstand ≤ Grenze).
* **Zäune, die den Schnee nicht stauen, fallen aus der Einfriedungsregel (`schneezaun_frei`):** Für sie gibt der Wortlaut keine
  Grenze; das Modell sagt „nicht geregelt“ und nicht „zulässig“.
* **Die Ausnahme hängt an einer Wertung (`ausnahme_offen`):** Die Straßenverwaltung stimmt zu, soweit die Rücksichten nicht
  beeinträchtigt werden; ob das so ist, rechnet das Modell nicht aus.
* **Das Messen ist nicht überall gleich (`messpunkt_nicht_vergleichbar`):** § 24 Abs 2 misst vom Grabenrand, Böschungsfuß,
  Einschnittkante oder Bankettrand. Die Zahlen der Steiermark und der anderen Länder sind deshalb nicht ohne Blick auf den
  Messpunkt vergleichbar; das Modell nimmt die Zahl als Abstand vom gemessenen Punkt.

## Nicht modelliert

* **Baufluchtlinie (§ 24 Abs 1 Z 1):** Sie gilt nur an Durchzugsstrecken und nur, soweit sie festgesetzt ist; das Modell kennt keine
  Festsetzung.
* **Straßenbegriffe (§ 7 Abs 1):** welche Straße Landesstraße oder Gemeindestraße ist, ist eine Tatsachenfrage; das Modell nimmt die
  Art der Straße als Eingabe.
* **§ 24 Abs 3 (Beseitigung auf Kosten des Verursachers)** und **§ 24 Abs 1 Z 5** (straßenpolizeiliche Vorschriften bleiben unberührt).
* **Die Bauordnung der Steiermark:** nicht berührt; das Modell sagt nichts über die Baubewilligung.
-/

namespace AustrianLawLean.StmkStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art der Straße nach § 24 Abs 1 Z 2: Landesstraße oder Gemeindestraße. -/
inductive Strasse where
  | landesstrasse
  | gemeindestrasse
  deriving DecidableEq, Repr

/-- Art der Anlage nach § 24 Abs 1 Z 2. `schneezaun` ist ein Zaun, der die Ablagerung von Schnee nicht behindert. -/
inductive Anlage where
  /-- Errichtung von und Zubau an baulichen Anlagen sowie Veränderung des natürlichen Geländes. -/
  | bauwerk
  /-- Einfriedungen, ohne Zäune, die die Ablagerung von Schnee nicht behindern. -/
  | einfriedung
  /-- Zaun, der die Ablagerung von Schnee nicht behindert (von der Tabelle nicht erfasst). -/
  | schneezaun
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Z 2: Grenze in Metern. `none`: die Tabelle nennt für diese Kombination keine Grenze. -/
def grenze : Strasse → Anlage → Option Nat
  | .landesstrasse, .bauwerk => some 15
  | .gemeindestrasse, .bauwerk => some 5
  | .landesstrasse, .einfriedung => some 5
  | .gemeindestrasse, .einfriedung => some 2
  | _, .schneezaun => none

/-- Ergebnis für eine Anlage nach § 24 Abs 1 Z 1 und 2. -/
inductive Ergebnis where
  /-- Außerhalb der Grenze: die Tabelle verbietet die Maßnahme nicht. -/
  | ausserhalbGrenze
  /-- Innerhalb der Grenze; die Straßenverwaltung kann die Ausnahme erteilen (Wertung ja, Ermessen). -/
  | ausnahmeZuzustimmen
  /-- Innerhalb der Grenze, ohne Ausnahme: nicht vorzunehmen (Wertung nein). -/
  | nichtVorzunehmen
  /-- Innerhalb der Grenze, Ausnahme offen. -/
  | offen
  /-- Die Tabelle nennt für diese Anlage keine Grenze: nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Z 2 und Z 3. `ausnahme` ist die Wertung, ob die Straßenverwaltung zustimmt (Rücksichten auf Bestand,
    Verkehrssicherheit und künftige Verkehrsentwicklung nicht beeinträchtigt). -/
def pruefe (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (ausnahme : Wertung) : Ergebnis :=
  match grenze strasse anlage with
  | none => .nichtGeregelt
  | some g =>
    if decide (abstand ≤ g) then
      match ausnahme with
      | ja => .ausnahmeZuzustimmen
      | nein => .nichtVorzunehmen
      | offen => .offen
    else .ausserhalbGrenze

/-! ## Sätze -/

/-- **Satz (Grenzen bei Landesstraßen, § 24 Abs 1 Z 2):** Für Bauten gilt bei Landesstraßen 15 m, bei Gemeindestraßen 5 m; für
    Einfriedungen 5 m bei Landesstraßen und 2 m bei Gemeindestraßen. Die Grenze gehört zur Zone. -/
theorem bauten_landes_15 :
    pruefe .landesstrasse .bauwerk 15 nein = .nichtVorzunehmen ∧ pruefe .landesstrasse .bauwerk 16 nein = .ausserhalbGrenze ∧
      pruefe .gemeindestrasse .bauwerk 5 nein = .nichtVorzunehmen ∧ pruefe .gemeindestrasse .bauwerk 6 nein = .ausserhalbGrenze ∧
      pruefe .landesstrasse .einfriedung 5 nein = .nichtVorzunehmen ∧ pruefe .landesstrasse .einfriedung 6 nein = .ausserhalbGrenze := by
  decide

/-- **Satz (Schneezaun, § 24 Abs 1 Z 2):** Ein Zaun, der die Ablagerung von Schnee nicht behindert, fällt aus der Einfriedungsregel;
    die Tabelle nennt für ihn keine Grenze, das Ergebnis ist „nicht geregelt“, nie „zulässig“. -/
theorem schneezaun_frei : pruefe .landesstrasse .schneezaun 0 nein = .nichtGeregelt ∧
    pruefe .gemeindestrasse .schneezaun 1 ja = .nichtGeregelt := by
  decide

/-- **Satz (Zone nach innen):** Liegt eine Baute in der Zone, liegt jede nähere ebenfalls in der Zone (bei gleicher Wertung der
    Ausnahme). -/
theorem zone_nach_innen (s : Strasse) (a b : Nat) (h : a ≤ b) (w : Wertung)
    (hz : pruefe s .bauwerk b w ≠ .ausserhalbGrenze) :
    pruefe s .bauwerk a w ≠ .ausserhalbGrenze := by
  cases s <;> cases w <;> simp only [pruefe, grenze, ne_eq] at hz ⊢ <;> split at hz <;> split <;> simp_all <;> omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Eine Garage an einer Landesstraße in 12 m Abstand braucht ohne Ausnahme nicht vorgenommen werden. -/
example : pruefe .landesstrasse .bauwerk 12 nein = .nichtVorzunehmen := by decide

/-- Beispiel: Ein Carport an einer Gemeindestraße in 6 m Abstand liegt außerhalb der Grenze. -/
example : pruefe .gemeindestrasse .bauwerk 6 ja = .ausserhalbGrenze := by decide

/-- Beispiel: Eine Einfriedung an einer Gemeindestraße in 2 m Abstand liegt innerhalb der Grenze; die Ausnahme ist offen. -/
example : pruefe .gemeindestrasse .einfriedung 2 offen = .offen := by decide

/-- Beispiel: Eine Ausnahme ist zuzustimmen, wenn die Straßenverwaltung die Rücksichten als nicht beeinträchtigt sieht. -/
example : pruefe .landesstrasse .bauwerk 10 ja = .ausnahmeZuzustimmen := by decide

end AustrianLawLean.StmkStrG.Bauabstand
