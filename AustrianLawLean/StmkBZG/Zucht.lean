import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Steiermärkisches Bienenzuchtgesetz (StmkBZG): Belegstellen, Schutzgebiet und Schutz vor Pflanzenschutzmitteln (§ 20, § 21, § 23)

Fassung: RIS, Landesrecht Steiermark, Fassung vom 25. Dezember 2026, CC BY 4.0. Steiermärkisches Bienenzuchtgesetz
(Gesetzesnummer `20000846`, LGBl. Nr. 18/1998). Dokumentnummern: § 20 `LST40012027`, § 21 `LST40012028`, § 23
`LST40012030`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 21 Abs 1:** „Das Schutzgebiet umfaßt das Gelände im Umkreis von 4 km Halbmesser um die Belegstelle.“
* **§ 21 Abs 3 Satz 1:** „Standvölker sind innerhalb eines Jahres nach der Festlegung des Schutzgebietes (§ 20 Abs.4) aus
  diesem zu verbringen oder auf den Stamm umweiseln zu lassen, der auf der anerkannten Belegstelle gezüchtet wird.“
* **§ 23 Abs 1 Z 3:** „Pflanzen, die in einem Abstand bis zu 30 m von Bienenstöcken stehen, dürfen auch kurz vor und kurz
  nach der Blüte nur außerhalb der Flugzeit der Bienen mit bienenschädlichen Mitteln behandelt werden.“
* **§ 23 Abs 1 Z 4 Satz 2:** „Die Verständigung der Imker hat bei Großbekämpfungsaktionen mindestens vier Tage vorher zu
  erfolgen.“
* **§ 23 Abs 2 Satz 1:** „Die Bestimmungen des Abs. 1 Z 1 gelten nicht für die Behandlung von Reben und Kartoffeln und für die
  wissenschaftlichen Versuche der für Pflanzenschutzaufgaben zuständigen Versuchsanstalten.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Norm ‚Stmk BienenzuchtG‘ beim Vwgh): zu §§ 20, 21 und 23 nichts gefunden.
Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘: die Treffer zum Stmk. Bienenzuchtgesetz betreffen §§ 22 und 24
(siehe `StmkBZG/Strafen.lean`).

**Annahmen (Lesarten):** (1) Entfernungen an der Grenze (4 km, 30 m, 3 km) liegen darin. (2) Ob eine Pflanze ‚kurz vor‘ oder
‚kurz nach‘ der Blüte steht und ob Flugzeit ist, sind Tatsachen. (3) ‚Bienenschädlich‘, ‚bienengefährlich‘ und ‚minder
bienengefährlich‘ stellt der Aufrufer fest. (4) Die Verständigung mindestens vier Tage vorher ist ein Vorlauf
(`Bienenfrist.vorlaufW`). (5) Die Jahresfrist beginnt mit der Festlegung; ob ihr Ende auf einem freien Tag rückt, ist offen.

## Geltungsbeginn

§§ 20, 21 und 23 gelten seit 17. März 1998. Die Fristrechnungen antworten für frühere Tage `none`; die übrigen Rechnungen
haben keinen Tag als Eingabe und beschreiben die Fassung vom 25. Dezember 2026. Fristrechnungen antworten erst für Tage ab 2000 (`Grundlagen.Bienenfrist`),
auch wenn die Bestimmung länger gilt.

## Nicht modelliert

§ 20 (Anerkennung, Lage, Gewähr, Aufsicht; Abs 6 ist eine Soll-Vorschrift), § 21 Abs 4 (Verfahren vor der Bezirksverwaltungsbehörde
über `zulassung` hinaus) und Abs 5 (Kontrolle), § 23 Abs 1 Z 5 (Bienentränke) und die Bewilligung weiterer Ausnahmen durch die
Landesregierung (als Eingabe `ausnahmeBewilligt`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 21, 23 Stmk. Bienenzuchtgesetz (Schutzgebiet, Spritzen) | `stmk_schutzgebiet`, `stmk_erweiterung_und_umweiselung`, `stmk_spritzverbot`

namespace AustrianLawLean.StmkBZG.Zucht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn. -/
def geltungsbeginn : Datum := ⟨1998, 3, 17⟩

/-- § 21 Abs 1: Liegt ein Ort `meter` von der Belegstelle im Schutzgebiet? -/
def imSchutzgebiet (meter : Nat) : Bool := decide (meter ≤ 4000)

/-- § 23 Abs 1 Z 2: die Einstufung des Mittels. -/
inductive Mittel where
  | bienengefaehrlich
  | minderBienengefaehrlich
  | sonstiges
  deriving DecidableEq, Repr

/-- § 21 Abs 2 bis 4: Was für ein Volk im Schutzgebiet gilt. -/
inductive Anordnung where
  | keine
  /-- Wandervolk, das bei der Erklärung da war (Abs 2 Satz 1). -/
  | nachTrachtAbziehen
  /-- Neue Wanderung (Abs 2 Satz 2). -/
  | wanderungUnzulaessig
  /-- Standvolk (Abs 3): verbringen oder umweiseln binnen eines Jahres. -/
  | verbringenOderUmweiseln
  /-- Neu aufgestelltes Standvolk (Abs 4): braucht die Zustimmung des Belegstelleninhabers (`zulassung`). -/
  | zustimmungNoetig
  deriving DecidableEq, Repr

/-- § 21 Abs 2 bis 4. `schonDa`: Das Volk war bei der Erklärung schon im Gebiet. -/
def anordnung (im wandervolk schonDa : Bool) : Anordnung :=
  if !im then .keine
  else if wandervolk then (if schonDa then .nachTrachtAbziehen else .wanderungUnzulaessig)
  else if schonDa then .verbringenOderUmweiseln
  else .zustimmungNoetig

/-- § 21 Abs 4 Satz 1: „Jede Neuaufstellung von Standvölkern und jede Erweiterung bestehender Bestände im Schutzgebiete“ bedarf
der Zustimmung des Belegstelleninhabers, also auch bei einem schon bestehenden Stand. -/
def zustimmungPflichtig (im neuaufstellung erweiterung : Bool) : Bool := im && (neuaufstellung || erweiterung)

/-- § 21 Abs 3 Satz 3: „Auch jede nachträgliche Umweiselung bedarf der Zustimmung der Belegstelle.“ Ohne sie `nein`; mit ihr
sagt der Satz nicht, dass nichts weiter nötig ist (`offen`). -/
def nachtraeglicheUmweiselungZulaessig (zustimmung : Bool) : Wertung := if zustimmung then .offen else .nein

/-- § 21 Abs 3 Satz 3 und Abs 4: Erweitern und nachträgliches Umweiseln brauchen die Zustimmung. -/
theorem stmk_erweiterung_und_umweiselung :
    zustimmungPflichtig true false true = true ∧ zustimmungPflichtig true true false = true ∧
    zustimmungPflichtig true false false = false ∧ zustimmungPflichtig false true true = false ∧
    nachtraeglicheUmweiselungZulaessig false = .nein ∧ nachtraeglicheUmweiselungZulaessig true = .offen := by decide

/-- § 21 Abs 3 Satz 1: Ist am Tag `umgesetzt` verbracht oder umgeweiselt rechtzeitig? -/
def umsetzungRechtzeitig (festlegung umgesetzt : Datum) : Option Wertung :=
  if le geltungsbeginn festlegung then bisW (plusJahre festlegung 1) umgesetzt else none

/-- § 21 Abs 4: Neuaufstellung oder Erweiterung im Schutzgebiet: zulässig mit Zustimmung; sonst entscheidet die
Bezirksverwaltungsbehörde endgültig, und die Zulassung „ist auszusprechen“, wenn verbürgt ist, dass die Völker dem gezüchteten
Stamm angehören. Das ist ein hinreichender Grund; was sonst gilt, sagt Abs 4 nicht (`offen`). `stammVerbuergt`: Wertung der
Behörde. -/
def zulassung (zustimmung : Bool) (stammVerbuergt : Wertung) : Wertung :=
  if zustimmung || stammVerbuergt == .ja then .ja else .offen

/-- § 23 Abs 1 Z 1 und Abs 2 (`wissenschaftlicherVersuch`: ein wissenschaftlicher Versuch der für Pflanzenschutzaufgaben
zuständigen Versuchsanstalt): Ist das Ausbringen eines bienenschädlichen Mittels auf blühenden Pflanzen verboten? -/
def blueteVerboten (rebenOderKartoffeln wissenschaftlicherVersuch ausnahmeBewilligt : Bool) : Bool :=
  !(rebenOderKartoffeln || wissenschaftlicherVersuch || ausnahmeBewilligt)

/-- § 23 Abs 1 Z 2: Unter- und Zwischenkulturen mit beflogenen blühenden Pflanzen: bienengefährliche Mittel nie, minder
bienengefährliche nur außerhalb der Hauptflugzeit; über andere Mittel sagt Z 2 nichts. `true`: nach Z 2 nicht verboten. -/
def unterkulturZulaessig : Mittel → Bool → Bool
  | .bienengefaehrlich, _ => false
  | .minderBienengefaehrlich, hauptflugzeit => !hauptflugzeit
  | .sonstiges, _ => true

/-- § 23 Abs 1 Z 3: Pflanzen bis 30 m von Bienenstöcken kurz vor oder nach der Blüte: bienenschädliche Mittel nur außerhalb der
Flugzeit. `true`: zulässig nach Z 3 (Z 1 gilt daneben für die Blüte selbst). -/
def nahStockZulaessig (meter : Nat) (kurzVorOderNachBluete flugzeit : Bool) : Bool :=
  !(decide (meter ≤ 30) && kurzVorOderNachBluete && flugzeit)

/-- § 23 Abs 1 Z 4: Sind die Imker rechtzeitig verständigt (mindestens vier Tage vorher)? -/
def verstaendigungRechtzeitig (verstaendigt aktion : Datum) : Option Wertung :=
  if le geltungsbeginn verstaendigt then vorlaufW 4 verstaendigt aktion else none

/-- § 21 Abs 1 bis 4: 4 km, Anordnungen je Volk, Zulassung. -/
theorem stmk_schutzgebiet :
    imSchutzgebiet 4000 = true ∧ imSchutzgebiet 4001 = false ∧
    anordnung false true true = .keine ∧ anordnung true true true = .nachTrachtAbziehen ∧
    anordnung true true false = .wanderungUnzulaessig ∧ anordnung true false true = .verbringenOderUmweiseln ∧ anordnung true false false = .zustimmungNoetig ∧
    zulassung true .nein = .ja ∧ zulassung false .ja = .ja ∧ zulassung false .nein = .offen ∧ zulassung false .offen = .offen := by
  decide

/-- § 21 Abs 3: ein Jahr ab Festlegung. -/
theorem stmk_umsetzung_ein_jahr :
    umsetzungRechtzeitig ⟨2027, 4, 1⟩ ⟨2028, 4, 1⟩ = some .ja ∧
    umsetzungRechtzeitig ⟨2027, 4, 1⟩ ⟨2028, 4, 4⟩ = some .nein := by decide +kernel

/-- § 23 Abs 1 und 2: Reben, Kartoffeln, Versuche und bewilligte Ausnahmen sind vom Blüteverbot ausgenommen; 30 m und Flugzeit
binden zusammen. -/
theorem stmk_spritzverbot :
    blueteVerboten false false false = true ∧ blueteVerboten true false false = false ∧
    blueteVerboten false true false = false ∧ blueteVerboten false false true = false ∧
    unterkulturZulaessig .minderBienengefaehrlich false = true ∧ unterkulturZulaessig .bienengefaehrlich false = false ∧
    unterkulturZulaessig .minderBienengefaehrlich true = false ∧ unterkulturZulaessig .sonstiges true = true ∧ nahStockZulaessig 30 true true = false ∧
    nahStockZulaessig 31 true true = true ∧ nahStockZulaessig 30 false true = true ∧ nahStockZulaessig 30 true false = true := by
  decide

/-- § 23 Abs 1 Z 4: vier Tage Vorlauf. -/
theorem stmk_verstaendigung_vier_tage :
    verstaendigungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 7⟩ = some .ja ∧
    verstaendigungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 6⟩ = some .nein := by decide +kernel

end AustrianLawLean.StmkBZG.Zucht
