import AustrianLawLean.KtnStrG.Benuetzung

/-!
# Kärntner Straßengesetz 2017: Bausperre, Einfriedungen, Kulturpflanzen, Lagerungen, Notfälle und Strafverfahren (§§ 41, 45, 50, 51, 54, 72)

Fassung: RIS, Landesrecht Kärnten, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 41 `LKT40011374`, § 50
`LKT40011383`, § 51 `LKT40011384`, § 54 `LKT40011387` und § 72 `LKT40011405` (gültig ab 10. 3. 2017), § 45 `LKT40018193`
(ab 1. 7. 2023).
Zitate (RIS, Landesrecht Kärnten):
* **§ 41 Abs 2:** „Eine Verordnung gemäß Abs. 1 darf nur erlassen werden, wenn nach dem Stand der Planungs- und Bauvorbereitungsarbeiten die Genehmigung des Straßenverlaufs (§ 13 Abs. 1) in absehbarer Zeit zu erwarten ist und zu befürchten ist, dass durch bauliche Veränderungen in diesem Gelände der geplante Straßenbau erheblich erschwert oder wesentlich verteuert wird.“ „Eine Verordnung gemäß Abs. 1 ist vor Ablauf ihrer Geltungsdauer aufzuheben, sobald der Grund für ihre Erlassung weggefallen ist.“
* **§ 41 Abs 6:** „Die Straßenbehörde (§ 63) hat auf Antrag der Straßenverwaltung die Beseitigung eines dem Abs. 1 widersprechenden Zustands auf Kosten des Grundeigentümers anzuordnen.“
* **§ 45 Abs 3:** „Bei Landes- und Eisenbahnzufahrtsstraßen ist der Bürgermeister auf Verlangen der Landesstraßenverwaltung unter den im Abs. 1 angeführten Voraussetzungen zu den in den Abs. 1 und 2 vorgesehenen Aufforderungen verpflichtet.“
* **§ 50 Satz 1:** „Längs einer Straße bestehende Einfriedungen oder sonstige Anlagen sind in einer die Straße nicht gefährdenden und das Straßenbild nicht störenden Ausführung herzustellen und zu erhalten.“
* **§ 51 Abs 1 Satz 3:** „Die Straßenverwaltung kann, ohne dass dadurch ein Entschädigungsanspruch entsteht, verlangen, dass hochwüchsige Kulturpflanzen, die die Sicht behindern würden, nur in einer Entfernung von mindestens 4 m vom Straßenrand (§ 7 Abs. 3) angepflanzt werden.“
* **§ 51 Abs 4:** „Die Bestimmungen der Abs. 1 bis 3 gelten nicht für überregionale Radverkehrswege.“
* **§ 54 Abs 2:** „Materialien jeder Art dürfen auf den einer öffentlichen Straße benachbarten Grundstücken nur in einem solchen Abstand gelagert werden, dass dadurch der Bestand oder die Erhaltung der Straße oder der Verkehr auf der Straße nicht beeinträchtigt wird.“
* **§ 72 Abs 3:** „Die Bezirksverwaltungsbehörde hat im Straferkenntnis auch über die aus einer Verwaltungsübertretung nach diesem Gesetz abgeleiteten privatrechtlichen Ansprüche der Straßen-erhaltungspflichtigen zu entscheiden.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 27. 12. 2026: `LStG Krnt 2017` §§ 41, 45, 50, 51 und 54 je 0 Treffer; § 72 nicht erneut abgefragt
(am 24. 12. 2026 0 Treffer). OGH, VfGH und Entscheidungstexte zu diesen Bestimmungen nicht abgefragt.

## Geltungsbeginn

Die Funktionen nehmen den Tag (`tag`) und sagen davor `none`: §§ 41, 50, 51, 54 und 72 ab 10. 3. 2017, § 45 ab 1. 7. 2023. Frühere
Fassungen sind nicht ausgewertet.

## Befunde

* **Für überregionale Radverkehrswege kann der Sichtabstand für Kulturpflanzen nicht verlangt werden (`radweg_kein_sichtabstand`).** § 50
  dagegen gilt nach seinem Satz 3 auch für sie; `einfriedungEntspricht` unterscheidet nicht.
* **Gemeindestraßen kennen keine Pflicht des Bürgermeisters zur Aufforderung auf Verlangen (`gemeindestrasse_keine_aufforderungspflicht`).**

## Nicht modelliert

* § 41 Abs 3 und 4 (Auflage, Kundmachung), § 45 Abs 1 Satz 2 (Arbeitsverhältnis zur Straßenverwaltung) und die Vergütungen.
* § 50 Sätze 2 und 3 (Stacheldraht: `KtnStrG.Anrainer.stacheldraht`).
* § 51 Abs 2 Satz 5 (fachgemäßer Beschnitt) und Abs 3 Satz 2 (Forstrecht) ohne eigene Rechtsfolge; Abs 3 Satz 3 (§§ 37 und 38).
* § 72 Abs 2 steht in `KtnStrG.Strafen`.
-/

-- Modultabelle: §§ 41, 45, 50, 51, 54, 72 Kärntner Straßengesetz (Bausperre erlassen und aufheben, Einfriedungen, Kulturpflanzen, Lagerungen) | `gemeindestrasse_keine_aufforderungspflicht`, `radweg_kein_sichtabstand`

namespace AustrianLawLean.KtnStrG.Schutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnStrG.Benuetzung (Gruppe seit)

/-- Inkrafttreten des K-StrG 2017 (§§ 41, 50, 51, 54, 72). -/
def ab2017 : Datum := ⟨2017, 3, 10⟩
/-- Inkrafttreten der Fassung des § 45. -/
def ab2023 : Datum := ⟨2023, 7, 1⟩

/-! ## Bausperre (§ 41) -/

/-- **§ 41 Abs 2 Satz 1**: Darf die Verordnung erlassen werden? „nur … wenn“: Die Genehmigung des Straßenverlaufs ist in absehbarer
    Zeit zu erwarten **und** bauliche Veränderungen drohen den Bau erheblich zu erschweren oder wesentlich zu verteuern. `ja` heißt: Abs 2
    steht nicht entgegen.
    @key 20000303/p41/abs2/satz1 -/
def verordnungNichtAusgeschlossen (tag : Datum) (genehmigungAbsehbar erschwerungBefuerchtet : Wertung) : Option Wertung :=
  seit ab2017 tag (Wertung.und genehmigungAbsehbar erschwerungBefuerchtet)

/-- **§ 41 Abs 2 Satz 2**: Ist die Verordnung vor Ablauf aufzuheben? Sobald der Grund für ihre Erlassung weggefallen ist.
    @key 20000303/p41/abs2/satz2 -/
def aufzuheben (tag : Datum) (grundWeggefallen : Wertung) : Option Wertung := seit ab2017 tag grundWeggefallen

/-- **§ 41 Abs 6**: Hat die Straßenbehörde die Beseitigung anzuordnen? Bei einem Abs 1 widersprechenden Zustand und auf Antrag der
    Straßenverwaltung. `false` heißt: Abs 6 verpflichtet nicht.
    @key 20000303/p41/abs6 -/
def beseitigungAnzuordnen (tag : Datum) (widerspricht antragVerwaltung : Bool) : Option Bool :=
  seit ab2017 tag (widerspricht && antragVerwaltung)

/-! ## Notfälle (§ 45) -/

/-- **§ 45 Abs 3**: Muss der Bürgermeister zur Hilfe auffordern? Bei Landes- und Eisenbahnzufahrtsstraßen auf Verlangen der
    Landesstraßenverwaltung, wenn die Voraussetzungen des Abs 1 vorliegen (`notfall`). Für andere Straßen sagt Abs 3 nichts
    (`some none`).
    @key 20000303/p45/abs3 -/
def aufforderungsPflicht (tag : Datum) (g : Gruppe) (verlangt notfall : Bool) : Option (Option Bool) :=
  seit ab2023 tag (
    if g == .landesstrasse || g == .eisenbahnzufahrtsstrasse then some (verlangt && notfall) else none)

/-! ## Nachbargrundstücke (§§ 50, 51, 54) -/

/-- **§ 50 Satz 1**: Entspricht die Ausführung einer Einfriedung oder Anlage längs der Straße dem Gebot? Weder gefährdend noch das
    Straßenbild störend.
    @key 20000303/p50/t1/satz1 -/
def einfriedungEntspricht (tag : Datum) (gefaehrdend stoerend : Wertung) : Option Wertung :=
  seit ab2017 tag (Wertung.und (Wertung.nicht gefaehrdend) (Wertung.nicht stoerend))

/-- **§ 51 Abs 1 Satz 3 und Abs 4**: Kann die Straßenverwaltung verlangen, dass hochwüchsige Kulturpflanzen erst ab 4 m vom Straßenrand
    gepflanzt werden? `abstandCm` ist der geplante Abstand. Nur wenn sie die Sicht behindern würden und näher als 4 m; nicht an
    überregionalen Radwegen. Ohne Entschädigung.
    @key 20000303/p51/abs1/satz3 -/
def abstandVerlangbar (tag : Datum) (ueberregionalerRadweg hochwuechsig : Bool) (abstandCm : Nat) (sichtBehindern : Wertung) :
    Option Wertung :=
  seit ab2017 tag (if !ueberregionalerRadweg && hochwuechsig && decide (abstandCm < 400) then sichtBehindern else .nein)

/-- **§ 54 Abs 2**: Darf Material in diesem Abstand gelagert werden? Nur wenn weder Bestand noch Erhaltung der Straße noch der Verkehr
    beeinträchtigt werden. `ja` heißt: Abs 2 steht nicht entgegen.
    @key 20000303/p54/abs2 -/
def lagerungNichtAusgeschlossen (tag : Datum) (bestand erhaltung verkehr : Wertung) : Option Wertung :=
  seit ab2017 tag (Wertung.nicht (Wertung.oder bestand (Wertung.oder erhaltung verkehr)))

/-! ## Privatrechtliche Ansprüche (§ 72) -/

/-- **§ 72 Abs 3**: Entscheidet die Bezirksverwaltungsbehörde im Straferkenntnis über den Anspruch? Wenn er aus einer Übertretung nach
    diesem Gesetz abgeleitet wird und einem Straßenerhaltungspflichtigen zusteht. Für andere Ansprüche sagt der Absatz nichts
    (`some none`).
    @key 20000303/p72/abs3 -/
def imStraferkenntnisZuEntscheiden (tag : Datum) (straferkenntnis ausUebertretung erhaltungspflichtiger : Bool) : Option (Option Bool) :=
  seit ab2017 tag (if ausUebertretung && erhaltungspflichtiger then some straferkenntnis else none)

/-! ## Sätze -/

/-- **An Gemeinde- und Verbindungsstraßen begründet Abs 3 keine Pflicht des Bürgermeisters**, gleich was verlangt wird. -/
theorem gemeindestrasse_keine_aufforderungspflicht (tag : Datum) (h : tag.lt ab2023 = false) (v n : Bool) :
    aufforderungsPflicht tag .gemeindestrasse v n = some none ∧ aufforderungsPflicht tag .verbindungsstrasse v n = some none := by
  simp [aufforderungsPflicht, seit, h]

/-- **An überregionalen Radwegen kann der Sichtabstand nie verlangt werden.** -/
theorem radweg_kein_sichtabstand (tag : Datum) (h : tag.lt ab2017 = false) (ho : Bool) (a : Nat) (w : Wertung) :
    abstandVerlangbar tag true ho a w = some .nein := by
  simp [abstandVerlangbar, seit, h]

example : verordnungNichtAusgeschlossen ⟨2026, 1, 1⟩ .ja .ja = some .ja ∧ verordnungNichtAusgeschlossen ⟨2026, 1, 1⟩ .ja .nein = some .nein ∧
    verordnungNichtAusgeschlossen ⟨2026, 1, 1⟩ .offen .ja = some .offen ∧ aufzuheben ⟨2026, 1, 1⟩ .ja = some .ja ∧
    verordnungNichtAusgeschlossen ⟨2017, 3, 9⟩ .ja .ja = none ∧
    beseitigungAnzuordnen ⟨2026, 1, 1⟩ true true = some true ∧ beseitigungAnzuordnen ⟨2026, 1, 1⟩ true false = some false ∧
    beseitigungAnzuordnen ⟨2026, 1, 1⟩ false true = some false := by decide
example : aufforderungsPflicht ⟨2026, 1, 1⟩ .landesstrasse true true = some (some true) ∧
    aufforderungsPflicht ⟨2026, 1, 1⟩ .eisenbahnzufahrtsstrasse false true = some (some false) ∧
    aufforderungsPflicht ⟨2023, 6, 30⟩ .landesstrasse true true = none := by decide
example : einfriedungEntspricht ⟨2026, 1, 1⟩ .nein .nein = some .ja ∧ einfriedungEntspricht ⟨2026, 1, 1⟩ .nein .ja = some .nein ∧
    einfriedungEntspricht ⟨2026, 1, 1⟩ .offen .nein = some .offen := by decide
example : abstandVerlangbar ⟨2026, 1, 1⟩ false true 399 .ja = some .ja ∧ abstandVerlangbar ⟨2026, 1, 1⟩ false true 400 .ja = some .nein ∧
    abstandVerlangbar ⟨2026, 1, 1⟩ false false 100 .ja = some .nein ∧ abstandVerlangbar ⟨2026, 1, 1⟩ false true 100 .nein = some .nein := by decide
example : lagerungNichtAusgeschlossen ⟨2026, 1, 1⟩ .nein .nein .nein = some .ja ∧
    lagerungNichtAusgeschlossen ⟨2026, 1, 1⟩ .nein .ja .nein = some .nein ∧
    lagerungNichtAusgeschlossen ⟨2026, 1, 1⟩ .offen .nein .nein = some .offen ∧
    imStraferkenntnisZuEntscheiden ⟨2026, 1, 1⟩ true true true = some (some true) ∧
    imStraferkenntnisZuEntscheiden ⟨2026, 1, 1⟩ false true true = some (some false) ∧
    imStraferkenntnisZuEntscheiden ⟨2026, 1, 1⟩ true true false = some none ∧
    imStraferkenntnisZuEntscheiden ⟨2026, 1, 1⟩ true false true = some none := by decide
example : aufforderungsPflicht ⟨2026, 3, 1⟩ .gemeindestrasse true true = some none :=
  (gemeindestrasse_keine_aufforderungspflicht _ (by decide) true true).1
example : abstandVerlangbar ⟨2026, 3, 1⟩ true true 100 .ja = some .nein := radweg_kein_sichtabstand _ (by decide) _ _ _

end AustrianLawLean.KtnStrG.Schutz
