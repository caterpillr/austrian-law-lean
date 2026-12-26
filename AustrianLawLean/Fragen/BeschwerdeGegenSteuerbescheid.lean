import AustrianLawLean.BAO.Beschwerdewirkung254
import AustrianLawLean.BAO.Verhandlung274
import AustrianLawLean.BAO.Entscheidung278
import AustrianLawLean.BAO.Saeumnisbeschwerde283
import AustrianLawLean.BAO.Berichtigung293

/-!
# Fragen: Beschwerde gegen den Steuerbescheid

Beispielfragen an die Module zum Beschwerdeverfahren nach der Bundesabgabenordnung. Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BeschwerdeGegenSteuerbescheid

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

open BAO.Beschwerdewirkung254 in
/-- **Frage:** Ich habe gegen den Steuerbescheid Beschwerde erhoben. Muss ich trotzdem zahlen?
    **Antwort:** Ja. Die Beschwerde allein verschiebt die Zahlung nicht. Beantragen Sie eine Aussetzung der
    Einhebung oder eine Zahlungserleichterung. Solange Ihr Aussetzungsantrag offen ist, darf das Finanzamt diese
    Abgabe nicht zwangsweise eintreiben. -/
theorem frage_bao_zahlen_trotz_beschwerde :
    einbringungsmassnahmenGesperrt ⟨false, false, .nein, false⟩ = .nein ∧
    einbringungsmassnahmenGesperrt ⟨true, false, .nein, false⟩ = .ja := by decide

open BAO.Entscheidung278 in
/-- **Frage:** Kann mich das Gericht schlechter stellen als der angefochtene Bescheid? **Antwort:** Ja, im Rahmen
    derselben Sache. Das Gericht darf den Bescheid in jede Richtung ändern, auch zu Ihren Lasten. Andere Abgaben
    oder andere Zeiträume darf es dabei nicht hineinnehmen. Es kann den Bescheid auch aufheben oder Ihre Beschwerde
    abweisen. -/
theorem frage_bao_verboeserung :
    erkenntnisMoeglich .abaendernZuLasten = true ∧ erkenntnisMoeglich .aufheben = true ∧
    erkenntnisMoeglich .abweisen = true := by decide

open BAO.Beschwerdewirkung254 in
/-- **Frage:** Ich will meine Beschwerde zurückziehen, bevor das Gericht entschieden hat. Geht das?
    **Antwort:** Ja, solange die Entscheidung noch nicht bekanntgegeben ist. Erklären Sie das schriftlich oder
    mündlich und eindeutig. Ist jemand Ihrer Beschwerde beigetreten, muss diese Person zustimmen. Am Tag der
    Bekanntgabe selbst ist die Frage offen. -/
theorem frage_bao_zuruecknehmen :
    zuruecknehmen ⟨.schriftlich, tagNr 2027 3 9, some (tagNr 2027 3 10), [true], .ja⟩ = .wirksam ∧
    zuruecknehmen ⟨.schriftlich, tagNr 2027 3 11, some (tagNr 2027 3 10), [true], .ja⟩ = .zuSpaet ∧
    zuruecknehmen ⟨.schriftlich, tagNr 2027 3 10, some (tagNr 2027 3 10), [true], .ja⟩ = .offenGleicherTag ∧
    zuruecknehmen ⟨.schriftlich, tagNr 2027 3 9, none, [false], .ja⟩ = .ohneZustimmung := by decide

open BAO.Verhandlung274 in
/-- **Frage:** Ich habe in der Beschwerde keine mündliche Verhandlung verlangt. Kann ich sie in einer späteren
    Stellungnahme noch verlangen? **Antwort:** Nein. Der Antrag zählt nur in der Beschwerde, im Vorlageantrag, in
    der Beitrittserklärung, im Vorlagebericht oder nach einem Ersatzbescheid. Das Gericht kann die Verhandlung
    trotzdem von sich aus ansetzen. -/
theorem frage_bao_verhandlung_spaeter :
    antragZaehlt kalender2026 .spaeter (tagNr 2027 3 1) = .nein ∧
    antragZaehlt kalender2026 .beschwerde (tagNr 2027 3 1) = .ja ∧
    pflicht .nein true false false false = .ja := by decide

/-- **Frage:** Die Beschwerdevorentscheidung wurde mir am 4. Dezember 2026 bekanntgegeben. Kann ich am
    5. Jänner 2027 noch die Vorlage an das Gericht beantragen? **Antwort:** Nein. Sie haben dafür einen Monat Zeit,
    hier bis 4. Jänner 2027. -/
theorem frage_bao_vorlageantrag_frist :
    BAO.Beschwerde.vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 4 ∧
    BAO.Beschwerde.vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) < tagNr 2027 1 5 := by decide

open BAO.Saeumnisbeschwerde283 in
/-- **Frage:** Mein Antrag liegt seit dem 2. März 2027 beim Finanzamt und nichts ist passiert. Kann ich mich
    am 3. September 2027 beschweren? **Antwort:** Ja, nach sechs Monaten können Sie eine Säumnisbeschwerde
    erheben. Das Gericht gibt der Behörde dann noch bis zu drei Monate. Hat die Behörde die Verspätung nicht
    überwiegend verschuldet, wird Ihre Beschwerde abgewiesen. -/
theorem frage_bao_saeumnis :
    saeumnisZulaessig kalender2026 true ⟨2027, 3, 2⟩ (tagNr 2027 9 3) false = true ∧
    ersteNachfristZulaessig kalender2026 ⟨2027, 9, 3⟩ (tagNr 2027 12 3) = true ∧
    saeumnisAbweisen .nein = .ja := by decide +kernel

open BAO.Berichtigung293 in
/-- **Frage:** Mein Einkommensteuerbescheid ist rechtskräftig. Kann er noch geändert werden, wenn sich der
    Feststellungsbescheid ändert, auf dem er beruht? **Antwort:** Ja, grundsätzlich bis zur Verjährung. Das
    Finanzamt muss Ihren Bescheid dann ersetzen oder aufheben, auch wenn er schon rechtskräftig ist. Es darf damit
    warten, bis der neue Feststellungsbescheid rechtskräftig ist. Nach der Verjährung geht das nur in
    Ausnahmefällen. -/
theorem frage_bao_abgeleiteter_bescheid :
    folge295 .feststellungsbescheid true true (zeitgrenze302 ⟨100, some 100, none, .nein⟩) = .ersetzenOderAufheben ∧
    folge295 .feststellungsbescheid true true (zeitgrenze302 ⟨101, some 100, none, .nein⟩) = .verfristet ∧
    folge295 .feststellungsbescheid true true (zeitgrenze302 ⟨101, some 100, some 100, .nein⟩) =
      .ersetzenOderAufheben ∧ wartenErlaubt .feststellungsbescheid = true := by decide

open BAO.Saeumnisbeschwerde283 in
/-- **Frage:** Ich habe wenig Geld, die Rechtsfrage in meinem Fall ist aber einfach. Bekomme ich
    Verfahrenshilfe? **Antwort:** Nicht unbedingt, es geht nicht nur um die Rechtsfrage. Auch Schwierigkeiten beim
    Sachverhalt und Ihre Fähigkeit, sich selbst zu vertreten, zählen. Außerdem müssen die Kosten Ihren notwendigen
    Unterhalt gefährden. -/
theorem frage_bao_verfahrenshilfe_einfach :
    verfahrenshilfe .natuerlichePerson true .nein .nein .ja .ja .nein = .offen ∧
    verfahrenshilfe .natuerlichePerson true .nein .nein .nein .ja .nein = .nein ∧
    verfahrenshilfe .natuerlichePerson true .ja .nein .nein .ja .nein = .ja := by decide

end AustrianLawLean.Fragen.BeschwerdeGegenSteuerbescheid
