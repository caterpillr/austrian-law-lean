import AustrianLawLean.Grundlagen.Datum

/-!
# Rechtsanwalt: Aufbewahrung der Akten (§ 12 Abs 2 RAO)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Rechtsanwaltsordnung (RAO), Gesetzesnummer `10001673`: § 12 (`NOR40221680`).

Zitate:
* **§ 12 Abs 2 Satz 1 RAO:** „Schriftenentwürfe, Briefe der Partei an den Rechtsanwalt und andere Handacten, endlich Nachweise über geleistete und
  ihm noch nicht rückersetzte Zahlungen der Partei auszufolgen, ist der Rechtsanwalt niemals verpflichtet, wohl aber gehalten, derselben auf ihr
  Verlangen und ihre Kosten Abschriften hievon auszuhändigen.“
* **§ 12 Abs 2 Satz 2 RAO:** „Diese Verpflichtungen, sowie die Verbindlichkeit zur Aufbewahrung der Acten erlöschen nach fünf Jahren, von dem
  Zeitpuncte an gerechnet, als die Vertretung aufgehört hat.“

## Befunde

* **Befund:** Die Pflicht zur Aufbewahrung der Akten endet fünf Jahre nach dem Ende der Vertretung (`akten_fuenf_jahre`).

## Nicht modelliert

* Die Sonderfristen für Unterlagen zur Verhinderung der Geldwäscherei (§ 12 Abs 3); Vereinbarungen und andere Pflichten.
* @nicht-modelliert p12/abs2/satz1: Herausgabe von Entwürfen und Handakten; der Mandant bekommt auf Verlangen Abschriften, keine Aufbewahrungsdauer.
* @nicht-modelliert p12/abs1: Ausfolgen der Urkunden und Akten beim Ende der Vertretung.
* @nicht-modelliert p12/abs3: Sonderfristen für Unterlagen zur Geldwäscherei; keine Aktenaufbewahrung für die Partei.

Lesart: Fristende ist der fünfte Jahrestag des Endes der Vertretung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Abs 2 RAO (Aktenaufbewahrung) | `akten_fuenf_jahre`

namespace AustrianLawLean.RAO.Aktenaufbewahrung

open AustrianLawLean.Grundlagen (Datum)

/-- § 12 Abs 2: Jahre der Aufbewahrung ab dem Ende der Vertretung. @key 10001673/p12/abs2/satz2 -/
def jahre : Nat := 5

/-- § 12 Abs 2 Satz 2: Besteht am Tag `heute` die Pflicht noch, die Akten aufzubewahren? (Lesart: am Jahrestag noch ja.)
    @key 10001673/p12/abs2/satz2 -/
def pflichtBesteht (vertretungEnde heute : Datum) : Bool := !Datum.lt (Datum.plusJahre vertretungEnde jahre) heute

/-- **Befund (Grenze):** Endet die Vertretung am 10. März 2026, besteht die Pflicht bis 10. März 2031, am Tag danach nicht mehr. -/
theorem akten_fuenf_jahre :
    pflichtBesteht ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = true ∧ pflichtBesteht ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = false := by
  decide

end AustrianLawLean.RAO.Aktenaufbewahrung
