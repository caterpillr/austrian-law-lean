import AustrianLawLean.BKJHG.Mitteilung
import AustrianLawLean.BKJHG.Verfahren
import AustrianLawLean.SchUG.Verstaendigung

/-!
# Fragen: Mitteilung bei Verdacht der Kindeswohlgefährdung

Beispielfragen an die Module `BKJHG/Mitteilung.lean` und `BKJHG/Verfahren.lean`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). Die Funktionen entscheiden nur, ob eine Pflicht besteht, nicht, was ratsam oder erlaubt ist. Hinweise, die als solche
gekennzeichnet sind, sind keine Modellaussagen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderschutz

/-! ## Mitteilung an den Kinder- und Jugendhilfeträger -/

open BKJHG.Mitteilung in
/-- **Frage:** Ich bin Kindergartenpädagogin und habe den begründeten Verdacht, dass ein bestimmtes Kind in meiner Gruppe
    misshandelt wird; ein Gespräch mit den Eltern würde die Gefahr nicht beseitigen. Muss die Einrichtung den Kinder- und
    Jugendhilfeträger verständigen? **Antwort:** Ja. Der Kindergarten ist eine Einrichtung zur Betreuung oder zum Unterricht von
    Kindern und Jugendlichen; nach § 37 Abs 1 B-KJHG 2013 ist unverzüglich schriftlich Mitteilung an den örtlich zuständigen Kinder- und
    Jugendhilfeträger zu erstatten, wenn der begründete Verdacht besteht und die Gefährdung anders nicht verhindert werden kann
    (Annahme: beides ist so entschieden). Hinweis (keine Modellaussage): Bei solchen Anzeichen nicht zuwarten, im Zweifel an den
    Kinder- und Jugendhilfeträger wenden; bei akuter Gefahr Polizei 133. -/
theorem frage_kindergarten :
    pflicht { rolle := .betreuungUnterricht, beruflicheTaetigkeit := true, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .ja } = .ja := by decide

open BKJHG.Mitteilung in
/-- **Frage:** Ich bin Nachbarin und habe durch die Wand Schläge und Kinderschreie gehört. Verpflichtet mich § 37 B-KJHG 2013 zu
    einer Mitteilung? **Antwort:** Nein. § 37 verpflichtet nur die genannten Einrichtungen und Personen bei Verdacht in Ausübung
    einer beruflichen Tätigkeit; eine Privatperson ist nicht genannt. Das Modell entscheidet nur die Pflicht, nicht, was ratsam oder
    erlaubt ist. Hinweis (keine Modellaussage): Jede Person kann sich an den örtlich zuständigen Kinder- und Jugendhilfeträger wenden.
    Bei solchen Anzeichen nicht zuwarten, im Zweifel dorthin wenden; bei akuter Gefahr Polizei 133. -/
theorem frage_nachbarin :
    pflicht { rolle := .sonstige, beruflicheTaetigkeit := false, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .ja } = .nein := by decide

open BKJHG.Mitteilung in
/-- **Frage:** Ich bin Hausärztin mit eigener Ordination und habe den begründeten Verdacht auf sexuellen Missbrauch eines bestimmten
    Kindes. Gilt die Mitteilungspflicht auch für mich, obwohl ich nicht in einer Krankenanstalt arbeite? **Antwort:** Ja. Nach § 37
    Abs 3 Z 3 B-KJHG 2013 trifft sie auch Angehörige gesetzlich geregelter Gesundheitsberufe, die ihre Tätigkeit nicht in einer
    Einrichtung des Abs 1 ausüben; die Mitteilung geht an den örtlich zuständigen Kinder- und Jugendhilfeträger (Annahme: Verdacht und
    ‚anders nicht verhinderbar‘ sind so entschieden). Daneben kann die Anzeigepflicht nach § 54 Abs 4 Z 2 ÄrzteG gegenüber
    Kriminalpolizei oder Staatsanwaltschaft bestehen, mit den Ausnahmen der Abs 5 und 6, etwa wenn sich der Verdacht gegen Angehörige
    richtet, das Wohl des Kindes es erfordert und die Mitteilung an den Träger erfolgt (siehe `AerzteG/Verschwiegenheit`). Hinweis
    (keine Modellaussage): Bei solchen Anzeichen nicht zuwarten, im Zweifel an den Kinder- und Jugendhilfeträger wenden; bei akuter
    Gefahr Polizei 133. -/
theorem frage_hausaerztin :
    pflicht { rolle := .gesundheitsberufAusserhalb, beruflicheTaetigkeit := true, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .ja } = .ja := by decide

open BKJHG.Mitteilung in
/-- **Frage:** An unserer Schule berichtet ein Kind von Schlägen zu Hause, den Verdacht halten wir für begründet; ob die Gefährdung
    anders verhindert werden kann, haben wir noch nicht entschieden. Müssen wir nach § 37 B-KJHG 2013 mitteilen? **Antwort:** Offen
    nach § 37: Die Pflicht hängt an der Wertung, ob die Gefährdung ‚anders nicht verhindert werden kann‘, und das Modell entscheidet sie
    nicht. ‚Offen‘ ist kein Grund zu warten: Bei solchen Anzeichen nicht zuwarten, im Zweifel an den Kinder- und Jugendhilfeträger wenden; das
    Modell entscheidet nur die Pflicht, nicht, was ratsam oder erlaubt ist. Daneben ist § 48 Abs 2 SchUG zu prüfen (nächste Frage).
    Bei akuter Gefahr Polizei 133. -/
theorem frage_elterngespraech :
    pflicht { rolle := .betreuungUnterricht, beruflicheTaetigkeit := true, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .offen } = .offen := by decide

open SchUG.Verstaendigung in
/-- **Frage:** Die Schulleitung nimmt an, dass die Eltern des Kindes ihre Pflichten offenbar nicht erfüllen. Muss sie den Kinder- und
    Jugendhilfeträger verständigen? **Antwort:** Ja, wenn man ‚gemäß § 37‘ in § 48 Abs 2 SchUG nur auf Empfänger und Art der
    Mitteilung bezieht. Ob der Verweis auch die Voraussetzungen des § 37 mitbringt (etwa ‚anders nicht verhindert werden‘), sagt der
    Wortlaut nicht; liest man ihn so und ist diese Wertung noch offen, ist auch das Ergebnis offen. Die Mitteilung obliegt der
    Schulleitung (Annahme: die Schule fällt unter das SchUG). Hinweis (keine Modellaussage): Bei solchen Anzeichen nicht zuwarten, im
    Zweifel an den Kinder- und Jugendhilfeträger wenden; bei akuter Gefahr Polizei 133. -/
theorem frage_schulleitung :
    pflichtSchUG { beispielSchule with verweisUebernimmtVoraussetzungen := .nein } = .ja ∧
    pflichtSchUG { beispielSchule with verweisUebernimmtVoraussetzungen := .ja } = .offen := by decide

open BKJHG.Mitteilung in
/-- **Frage:** Ich betreue als selbständige Tagesmutter Kinder und habe den begründeten Verdacht, dass eines von ihnen misshandelt
    wird. Trifft die Mitteilungspflicht auch mich? **Antwort:** Ja. § 37 Abs 3 Z 1 B-KJHG 2013 nennt Personen, die freiberuflich die
    Betreuung oder den Unterricht von Kindern und Jugendlichen übernehmen (Annahme: die Tätigkeit ist freiberuflich, und Verdacht und
    ‚anders nicht verhinderbar‘ sind so entschieden). Arbeitet die Tagesmutter für eine Einrichtung, ist die Einrichtung nach Abs 1
    zu prüfen. -/
theorem frage_tagesmutter :
    pflicht { rolle := .freiberuflichBetreuungUnterricht, beruflicheTaetigkeit := true, kindOderJugendlicher := true, bestimmtesKind := true, begruendeterVerdacht := .ja, andersNichtVerhinderbar := .ja } = .ja := by decide

open BKJHG.Verfahren in
/-- **Frage:** Der Kinder- und Jugendhilfeträger ersucht den Arbeitgeber eines Vaters, der nicht mitwirkt, um Auskunft über
    dessen Gehalt (Annahme: die Mitwirkung ist als „nicht ausreichend“ gewertet). Muss der Arbeitgeber das Gehalt nennen? **Antwort:** Offen. § 39 B-KJHG 2013 nennt das Versicherungs- und
    Beschäftigungsverhältnis und Geldleistungen aufgrund von Arbeitslosigkeit, nicht ausdrücklich die Höhe des Gehalts; ob sie zum
    Beschäftigungsverhältnis zählt, sagt der Wortlaut nicht, und das Modell entscheidet es nicht. -/
theorem frage_gehalt :
    auskunft { geber := .arbeitgeber, gegenstand := .einkommenshoehe, vomTraegerErsucht := true, imEinzelfall := true, unterhaltspflichtigePerson := true, mitwirkungFehlt := .ja } = .offen := by decide

end AustrianLawLean.Fragen.Kinderschutz
