import AustrianLawLean.BKJHG.Mitteilung
import AustrianLawLean.BKJHG.Verfahren

/-!
# Fragen: Mitteilung bei Verdacht der Kindeswohlgefährdung

Beispielfragen an die Module `BKJHG/Mitteilung.lean` und `BKJHG/Verfahren.lean`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderschutz

/-! ## Mitteilung an den Kinder- und Jugendhilfeträger -/

open BKJHG.Mitteilung in
/-- **Frage:** Ich bin Kindergartenpädagogin und habe den begründeten Verdacht, dass ein bestimmtes Kind in meiner Gruppe
    misshandelt wird; ein Gespräch mit den Eltern würde die Gefahr nicht beseitigen. Muss die Einrichtung den Kinder- und
    Jugendhilfeträger verständigen? **Antwort:** Ja. Der Kindergarten ist eine Einrichtung zur Betreuung oder zum Unterricht von
    Kindern und Jugendlichen; nach § 37 Abs 1 B-KJHG 2013 ist unverzüglich schriftlich Mitteilung zu erstatten, wenn der
    begründete Verdacht besteht und die Gefährdung anders nicht verhindert werden kann (Annahme: beides ist so entschieden). -/
theorem frage_kindergarten :
    pflicht { rolle := .betreuungUnterricht, beruflicheTaetigkeit := true, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .ja } = .ja := by decide

open BKJHG.Mitteilung in
/-- **Frage:** Ich bin Nachbarin und habe durch die Wand Schläge und Kinderschreie gehört. Verpflichtet mich § 37 B-KJHG 2013 zu
    einer Mitteilung? **Antwort:** Nein. § 37 verpflichtet nur die genannten Einrichtungen und Personen bei Verdacht in Ausübung
    einer beruflichen Tätigkeit; eine Privatperson ist nicht genannt. Das heißt nicht, dass sie nicht melden darf. -/
theorem frage_nachbarin :
    pflicht { rolle := .sonstige, beruflicheTaetigkeit := false, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .ja } = .nein := by decide

open BKJHG.Mitteilung in
/-- **Frage:** Ich bin Hausärztin mit eigener Ordination und habe den begründeten Verdacht auf sexuellen Missbrauch eines bestimmten
    Kindes. Gilt die Mitteilungspflicht auch für mich, obwohl ich nicht in einer Krankenanstalt arbeite? **Antwort:** Ja. Nach § 37
    Abs 3 Z 3 B-KJHG 2013 trifft sie auch Angehörige gesetzlich geregelter Gesundheitsberufe, die ihre Tätigkeit nicht in einer
    Einrichtung des Abs 1 ausüben (Annahme: Verdacht und „anders nicht verhinderbar“ sind so entschieden). -/
theorem frage_hausaerztin :
    pflicht { rolle := .gesundheitsberufAusserhalb, beruflicheTaetigkeit := true, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .ja } = .ja := by decide

open BKJHG.Mitteilung in
/-- **Frage:** Die Schule überlegt, ob sie überhaupt melden muss, weil der Verdacht feststeht, aber noch nicht klar ist, ob
    ein Elterngespräch die Gefahr beseitigen kann. **Antwort:** Offen. Bei einem begründeten Verdacht hängt die Pflicht an der
    Wertung, ob die Gefährdung „anders nicht verhindert werden kann“; das Modell entscheidet sie nicht. -/
theorem frage_elterngespraech :
    pflicht { rolle := .betreuungUnterricht, beruflicheTaetigkeit := true, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .offen } = .offen := by decide

open BKJHG.Verfahren in
/-- **Frage:** Der Kinder- und Jugendhilfeträger ersucht den Arbeitgeber eines Vaters, der nicht mitwirkt, um Auskunft über
    dessen Gehalt (Annahme: die Mitwirkung ist als „nicht ausreichend“ gewertet). Muss der Arbeitgeber das Gehalt nennen? **Antwort:** Offen. § 39 B-KJHG 2013 nennt das Versicherungs- und
    Beschäftigungsverhältnis und Geldleistungen aufgrund von Arbeitslosigkeit, nicht ausdrücklich die Höhe des Gehalts; ob sie zum
    Beschäftigungsverhältnis zählt, sagt der Wortlaut nicht, und das Modell entscheidet es nicht. -/
theorem frage_gehalt :
    auskunft { geber := .arbeitgeber, gegenstand := .einkommenshoehe, vomTraegerErsucht := true, imEinzelfall := true, unterhaltspflichtigePerson := true, mitwirkungFehlt := .ja } = .offen := by decide

end AustrianLawLean.Fragen.Kinderschutz
