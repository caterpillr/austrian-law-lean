import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Grundverkehrsgesetz: Baugrundstücke, Ausländer, Erwerb von Todes wegen (§§ 14, 16, 18, 23, 26, 38)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Grundverkehrsgesetz, Gesetzesnummer `20000924`, Fassung vom 30. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 14 (`LST40031130`), § 16 (`LST40031132`), § 18 (`LST40031134`), § 23 (`LST40031136`), § 26 (`LST40031137`). Die Land- und Forstwirtschaft für Inländer steht in `StmkGVG.Genehmigung`.

Zitate (wörtlich, RIS):
* **§ 14 (Einleitung):** „Die Bestimmungen dieses Abschnittes gelten in Vorbehaltsgemeinden, in denen Beschränkungszonen für Zweitwohnsitze gemäß § 30 Abs. 2 des Steiermärkischen Raumordnungsgesetzes festgelegt sind.“
* **§ 23 (Satz 1):** „Die Bestimmungen dieses Abschnittes gelten für land- und forstwirtschaftliche Grundstücke sowie für Baugrundstücke mit Ausnahme solcher Grundstücke, die in einer der im § 3 genannten Katastralgemeinden liegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Befund:** Die Erklärung für Bauland gibt es nur in Vorbehaltsgemeinden mit Beschränkungszonen für Zweitwohnsitze (§ 14).
* **Befund:** Für Ausländer zählt die Ausnahme der Katastralgemeinden nach § 3 nicht, wenn das Baugrundstück zugleich in einer Beschränkungszone liegt (§ 23 Satz 2, `auslaender23_zone`).

## Nicht modelliert

* @nicht-modelliert p16/abs2: Erwerb von Todes wegen durch nächste Angehörige.
* @nicht-modelliert p18/abs2: Bestätigung der Behörde auf Antrag.
* @nicht-modelliert p18/abs3: Frist und Beilagen dieses Antrags.
* @nicht-modelliert p26/abs3: Bestätigung der Behörde auf Antrag.
* @nicht-modelliert p26/abs4: Frist und Beilagen dieses Antrags.
* Die Liste der Vorbehaltsgemeinden und Katastralgemeinden, die Zulässigkeit der Zweitwohnsitznutzung (§ 17), die Kreise der Ausnahmen im Einzelnen (hier eine Wertung).
* Rechtsprechung: nicht abgefragt.
-/

-- Modultabelle: §§ 14, 16, 18, 23, 26 StGVG (Baugrund, Ausländer) | `erklaerungspflicht16`, `auslaender23`, `auslaender23_zone`

set_option autoImplicit false

namespace AustrianLawLean.StmkGVG.Bauland

open AustrianLawLean.Grundlagen.Wertung (Wertung)

inductive Recht where
  | eigentum
  | fruchtniessung
  | bauwerk
  /-- Miete oder Pacht: mehr als 20 Jahre oder auf unbestimmte Zeit (§ 16 Abs 1 Z 4). -/
  | bestandLang
  | bestandKurz
  /-- Dienstbarkeit der Wohnung oder eigentumsähnliche Überlassung (Z 5). -/
  | wohnrecht
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Z 1 bis 5.
    @key p16/abs1 -/
def rechtErklaerung : Recht → Bool
  | .bestandKurz => false
  | _ => true

/-- §§ 14, 16 und 18: Erklärung für ein Baugrundstück in einer Beschränkungszone. `ausnahme18` fasst § 18 Abs 1 zusammen.
    @key p14, p16/abs1, p18/abs1 -/
def erklaerungspflicht16 (baugrundstueck zone : Wertung) (recht : Recht) (ausnahme18 : Wertung) : Wertung :=
  Wertung.und (Wertung.und baugrundstueck (Wertung.und zone (Wertung.ofBool (rechtErklaerung recht)))) (Wertung.nicht ausnahme18)

/-- § 23: Gilt der Ausländer-Abschnitt für das Grundstück? Land- und Forstgrund oder Baugrund, außer in den Katastralgemeinden des § 3,
    es sei denn, ein Baugrundstück liegt in einer Beschränkungszone.
    @key p23 -/
def auslaenderAbschnitt (landForst baugrund ausgenommeneKG zone : Wertung) : Wertung :=
  Wertung.und (Wertung.oder landForst baugrund)
    (Wertung.oder (Wertung.nicht ausgenommeneKG) (Wertung.und baugrund zone))

/-- §§ 23, 25, 26: Genehmigung für Ausländer. `ausnahme26` fasst § 26 Abs 1 und 2 zusammen.
    @key p23, p26/abs1-2 -/
def auslaender23 (auslaender landForst baugrund ausgenommeneKG zone ausnahme26 : Wertung) : Wertung :=
  Wertung.und (Wertung.und auslaender (auslaenderAbschnitt landForst baugrund ausgenommeneKG zone)) (Wertung.nicht ausnahme26)

/-- **Satz:** Ein Baugrundstück in einer Beschränkungszone bleibt auch in einer ausgenommenen Katastralgemeinde erfasst.
    @key p23 -/
theorem auslaender23_zone (kg : Wertung) : auslaender23 .ja .nein .ja kg .ja .nein = .ja := by
  cases kg <;> rfl

/-- **Beispiele:** Alle Zweige. -/
example : erklaerungspflicht16 .ja .ja .eigentum .nein = .ja ∧ erklaerungspflicht16 .ja .nein .eigentum .nein = .nein
    ∧ erklaerungspflicht16 .ja .ja .fruchtniessung .nein = .ja ∧ erklaerungspflicht16 .ja .ja .bauwerk .nein = .ja
    ∧ erklaerungspflicht16 .ja .ja .bestandLang .nein = .ja ∧ erklaerungspflicht16 .ja .ja .wohnrecht .nein = .ja
    ∧ erklaerungspflicht16 .ja .ja .bestandKurz .nein = .nein ∧ erklaerungspflicht16 .ja .ja .eigentum .ja = .nein
    ∧ erklaerungspflicht16 .nein .ja .eigentum .nein = .nein ∧ erklaerungspflicht16 .ja .offen .eigentum .nein = .offen := by
  decide

example : auslaender23 .ja .ja .nein .nein .nein .nein = .ja ∧ auslaender23 .ja .ja .nein .ja .nein .nein = .nein
    ∧ auslaender23 .ja .nein .ja .nein .nein .nein = .ja ∧ auslaender23 .ja .nein .ja .ja .nein .nein = .nein
    ∧ auslaender23 .ja .nein .nein .nein .nein .nein = .nein ∧ auslaender23 .nein .ja .nein .nein .nein .nein = .nein
    ∧ auslaender23 .ja .ja .nein .nein .nein .ja = .nein ∧ auslaender23 .ja .ja .nein .offen .nein .nein = .offen := by
  decide

end AustrianLawLean.StmkGVG.Bauland
