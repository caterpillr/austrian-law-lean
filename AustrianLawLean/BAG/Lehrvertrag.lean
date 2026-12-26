import AustrianLawLean.Grundlagen.Datum

/-!
# Form des Lehrvertrags (§ 12 Abs 1 und 7 BAG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Berufsausbildungsgesetz (Gesetzesnummer `10006276`): § 12 (`NOR40221623`).

Zitate:
* **§ 12 Abs 1 BAG:** „Der Lehrvertrag ist unter Bedachtnahme auf den Zweck der Ausbildung in einem in der Lehrberufsliste angeführten Lehrberuf zwischen dem Lehrberechtigten und dem Lehrling schriftlich abzuschließen. Der Abschluß des Lehrvertrages eines minderjährigen Lehrlings bedarf der Zustimmung des gesetzlichen Vertreters des Lehrlings.“
* **§ 12 Abs 7 BAG:** „Durch die Nichteinhaltung der Schriftform und der Bestimmungen der Abs. 3 und 4 wird keine Nichtigkeit des Lehrvertrages bewirkt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

Die Folge der fehlenden Zustimmung des gesetzlichen Vertreters steht nicht in § 12; das Modell sagt dazu nichts.
Keine Rechtsprechung abgefragt. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Abs 1 und 7 BAG (Lehrvertrag schriftlich; ohne Schriftform nicht nichtig) | `formmangel_nicht_nichtig`, `zustimmung_nur_minderjaehrig`

/-! @nicht-modelliert 10006276/p12/abs1/satz1: Begründung des Lehrverhältnisses durch den Eintritt.
    @nicht-modelliert 10006276/p12/abs2: Ausbildungen außerhalb der Lehrberufsliste.
    @nicht-modelliert 10006276/p12/abs3: Inhalt des Lehrvertrags.
    @nicht-modelliert 10006276/p12/abs4: Ausbildungsverbund.
    @nicht-modelliert 10006276/p12/abs5: Weitere Vereinbarungen.
    @nicht-modelliert 10006276/p12/abs6: Gebührenfreiheit. -/

namespace AustrianLawLean.BAG.Lehrvertrag

/-- Wie der Lehrvertrag geschlossen wird. -/
inductive Abschluss where
  | schriftlich
  | muendlich
  deriving DecidableEq, Repr

/-- Das Alter des Lehrlings. -/
inductive Lehrling where
  | minderjaehrig
  | volljaehrig
  deriving DecidableEq, Repr

/-- § 12 Abs 1 Satz 2: Der Lehrvertrag ist schriftlich abzuschließen.
    @key 10006276/p12/abs1/satz2 -/
def schriftformEingehalten : Abschluss → Bool
  | .schriftlich => true
  | .muendlich => false

/-- § 12 Abs 1 Satz 3: Bei Minderjährigen braucht es die Zustimmung des gesetzlichen Vertreters.
    @key 10006276/p12/abs1/satz3 -/
def zustimmungErforderlich : Lehrling → Bool
  | .minderjaehrig => true
  | .volljaehrig => false

/-- Was der Mangel der Schriftform bewirkt. -/
inductive Formmangel where
  | keineNichtigkeit
  | nichtigkeit
  deriving DecidableEq, Repr

/-- § 12 Abs 7: Die Nichteinhaltung der Schriftform bewirkt keine Nichtigkeit.
    @key 10006276/p12/abs7 -/
def formmangelFolge : Formmangel := .keineNichtigkeit

/-- Auch der mündliche Lehrvertrag ist nicht wegen der Form nichtig, obwohl die Schriftform verlangt ist. -/
theorem formmangel_nicht_nichtig :
    schriftformEingehalten .muendlich = false ∧ schriftformEingehalten .schriftlich = true ∧
    formmangelFolge = .keineNichtigkeit := by decide

/-- Nur Minderjährige brauchen die Zustimmung des gesetzlichen Vertreters. -/
theorem zustimmung_nur_minderjaehrig :
    zustimmungErforderlich .minderjaehrig = true ∧ zustimmungErforderlich .volljaehrig = false := by decide

end AustrianLawLean.BAG.Lehrvertrag
