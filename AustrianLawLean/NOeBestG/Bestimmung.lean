import AustrianLawLean.NOeBestG.Grab

/-!
# NÖ Bestattungsgesetz 2007: Wer bestimmt die Bestattungsart, Urne außerhalb des Friedhofs

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007, Gesetzesnummer 20000968, Fassung vom 25. Dezember 2026, CC BY 4.0: § 12
(`LNO40014725`), § 16 (`LNO40014729`), § 17 (`LNO40014730`).

**§ 12 Abs 2:** „Die Bestattungsart und der Bestattungsort richten sich nach dem Willen des oder der Verstorbenen. Liegt
keine Willenserklärung vor, steht den nahen Angehörigen in der in § 11 Abs. 3 genannten Reihenfolge das Recht zu, die Art der
Bestattung zu bestimmen.“

**§ 17 Abs 2:** „Die Beisetzung oder Verwahrung einer Urne oder Aschenkapsel außerhalb eines Friedhofes oder einer
Naturbestattungsanlage bedarf, unbeschadet der zivilrechtlichen Zustimmung des Eigentümers oder Verfügungsberechtigten, einer
Bewilligung jener Gemeinde, in der die Urne oder Aschenkapsel beigesetzt oder aufbewahrt werden soll. Die Bewilligung ist zu
erteilen, wenn die beabsichtigte Beisetzung oder Aufbewahrung nicht gegen den öffentlichen Anstand verstößt.“

Das Recht des § 12 betrifft nach dem Wortlaut die Art; für den Ort sagt der Absatz ohne Willenserklärung nichts. Die
Reihenfolge ist die des § 11 Abs 3 (`NOeBestG.Grab.reihenfolge`). Derselbe Absatz: „Sind in § 11 Abs. 3 genannte
Personen nicht vorhanden, oder üben sie das Recht nicht innerhalb der in § 11 Abs. 1 und 2 genannten Frist aus, oder kann dem
Willen des oder der Verstorbenen mangels Kostendeckung nicht nachgekommen werden, ist die Leiche zu bestatten.“

**Befund:** Der Wille der verstorbenen Person geht vor, aber nur, soweit das Geld dafür reicht (`noe_wille_braucht_kostendeckung`).

## Rechtsprechung

VwGH 23. 9. 2026, Ro 2023/11/0017 (ECLI:AT:VWGH:2026:RO2023110017.J00), Rz 39: § 17 Abs 2 hat ausschließlich die
ausnahmsweise Beisetzung oder Aufbewahrung einzelner Urnen oder Aschenkapseln im Blick; `urneBewilligungW` ist nur für diesen
Fall gemeint (die Anlage selbst: `NOeBestG.Anlagen`). Für den Ort ohne Willenserklärung gilt, was der OGH in RS0009719
sagt (`Bestattung.Uebersicht`).

## Nicht modelliert

* Die Überführung (§ 18) und die Ausfolgung der Urne (§ 17 Abs 4) stehen in `NOeBestG.Ueberfuehrung`, die Ausgrabung
  (§ 19) in `NOeBestG.Grab`.
* § 16 Abs 8: „Die Entnahme einer kleinen symbolischen Menge an Leichenasche aus der Urne oder Aschenkapsel und Übergabe an
  die nahen Angehörigen gemäß § 11 Abs. 3 ist zulässig.“ Eine Rechenregel nennt der Satz nicht (keine Funktion).
* Eine Mindestzeit vor der Bestattung nennt weder das Gesetz noch eine gefundene Verordnung (Negativbefund).
-/

-- Modultabelle: §§ 12, 17 Abs 2 NÖ Bestattungsgesetz 2007 (Bestimmungsrecht, Urne außerhalb des Friedhofs) | `lebensgefaehrte_vor_kindern`

namespace AustrianLawLean.NOeBestG.Bestimmung

open AustrianLawLean.Grundlagen.Wertung Wertung NOeBestG.Grab

/-- § 12 Abs 2 mit § 11 Abs 3: die erste vorhandene Person der Reihenfolge bestimmt die Art. `none`: niemand davon da. -/
def bestimmt (vorhanden : NOeBestG.Grab.Angehoeriger → Bool) : Option NOeBestG.Grab.Angehoeriger :=
  NOeBestG.Grab.reihenfolge.find? vorhanden

/-- § 17 Abs 2: Ist die Bewilligung der Gemeinde zu erteilen? `verstoesst`: gegen den öffentlichen Anstand. Die
    Zustimmung des Eigentümers ist daneben nach Zivilrecht nötig. -/
def urneBewilligungW (verstoesst : Wertung) : Wertung := nicht verstoesst

/-- § 12 Abs 2: Ist dem Willen der verstorbenen Person zu folgen? Ohne Kostendeckung nicht. -/
def willeGiltW (willensErklaerung kostendeckung : Bool) : Bool := willensErklaerung && kostendeckung

/-- **§ 12 Abs 2:** Der Wille gilt nur mit Kostendeckung. -/
theorem noe_wille_braucht_kostendeckung :
    willeGiltW true true = true ∧ willeGiltW true false = false ∧ willeGiltW false true = false := by decide

/-- **§ 12 Abs 2:** Die Lebensgefährtin oder der Lebensgefährte geht den Kindern vor. -/
theorem lebensgefaehrte_vor_kindern :
    bestimmt (fun a => a == .lebensgefaehrte || a == .kind) = some .lebensgefaehrte := by decide

/-- **§ 17 Abs 2:** Zu erteilen, wenn kein Verstoß gegen den öffentlichen Anstand vorliegt, sonst nicht. -/
theorem noe_urne_anstand :
    urneBewilligungW .nein = .ja ∧ urneBewilligungW .ja = .nein ∧ urneBewilligungW .offen = .offen := by decide

end AustrianLawLean.NOeBestG.Bestimmung
