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
    **Antwort:** Ja. Die Beschwerde hält die Einhebung nicht auf (§ 254 BAO). Aufschieben kann sie nur eine
    Aussetzung der Einhebung nach § 212a. -/
theorem frage_bao_zahlen_trotz_beschwerde :
    einhebungAufgehalten true false = false ∧ einhebungAufgehalten true true = true := by decide

open BAO.Entscheidung278 in
/-- **Frage:** Kann mich das Gericht schlechter stellen als der angefochtene Bescheid? **Antwort:** Ja. Das
    Verwaltungsgericht kann den Bescheid nach jeder Richtung abändern, auch zu Ihren Lasten (§ 279 Abs 1 BAO).
    Es kann ihn auch aufheben oder Ihre Beschwerde abweisen. -/
theorem frage_bao_verboeserung :
    erkenntnisMoeglich .abaendernZuLasten = true ∧ erkenntnisMoeglich .aufheben = true ∧
    erkenntnisMoeglich .abweisen = true := by decide

open BAO.Beschwerdewirkung254 in
/-- **Frage:** Ich will meine Beschwerde zurückziehen, bevor das Gericht entschieden hat. Geht das?
    **Antwort:** Ja, bis zur Bekanntgabe der Entscheidung. Sie brauchen eine schriftliche oder mündliche,
    zweifelsfreie Erklärung. Ist jemand Ihrer Beschwerde beigetreten, braucht es dessen Zustimmung (§ 256
    BAO). Am Tag der Bekanntgabe selbst bleibt es offen. -/
theorem frage_bao_zuruecknehmen :
    zuruecknehmen ⟨.schriftlich, tagNr 2027 3 9, some (tagNr 2027 3 10), [true], .ja⟩ = .wirksam ∧
    zuruecknehmen ⟨.schriftlich, tagNr 2027 3 11, some (tagNr 2027 3 10), [true], .ja⟩ = .zuSpaet ∧
    zuruecknehmen ⟨.schriftlich, tagNr 2027 3 10, some (tagNr 2027 3 10), [true], .ja⟩ = .offenGleicherTag ∧
    zuruecknehmen ⟨.schriftlich, tagNr 2027 3 9, none, [false], .ja⟩ = .ohneZustimmung := by decide

open BAO.Verhandlung274 in
/-- **Frage:** Ich habe in der Beschwerde keine mündliche Verhandlung verlangt. Kann ich sie in einer späteren
    Stellungnahme noch verlangen? **Antwort:** Nein. Der Antrag zählt nur in der Beschwerde, im
    Vorlageantrag, in der Beitrittserklärung, im Vorlagebericht (seit 2026) oder nach einem Ersatzbescheid
    (§ 274 Abs 1 BAO). Das Gericht kann die Verhandlung trotzdem von sich aus ansetzen. -/
theorem frage_bao_verhandlung_spaeter :
    antragZaehlt kalender2026 .spaeter (tagNr 2027 3 1) = .nein ∧
    antragZaehlt kalender2026 .beschwerde (tagNr 2027 3 1) = .ja ∧
    pflicht .nein true false false false = .ja := by decide

/-- **Frage:** Die Beschwerdevorentscheidung wurde mir am 4. Dezember 2026 bekanntgegeben. Kann ich am
    5. Jänner 2027 noch die Vorlage an das Gericht beantragen? **Antwort:** Nein. Der Vorlageantrag ist binnen
    eines Monats einzubringen (§ 264 Abs 1 BAO), hier bis 4. Jänner 2027. -/
theorem frage_bao_vorlageantrag_frist :
    BAO.Beschwerde.vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 4 ∧
    BAO.Beschwerde.vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) < tagNr 2027 1 5 := by decide

open BAO.Saeumnisbeschwerde283 in
/-- **Frage:** Mein Antrag liegt seit dem 2. März 2027 beim Finanzamt und nichts ist passiert. Kann ich mich
    am 3. September 2027 beschweren? **Antwort:** Ja, mit der Säumnisbeschwerde nach sechs Monaten (§ 284
    Abs 1 BAO). Das Gericht gibt der Behörde dann noch bis zu drei Monate. Hat die Behörde die Verspätung nicht
    überwiegend verschuldet, wird die Beschwerde abgewiesen (Abs 4). -/
theorem frage_bao_saeumnis :
    saeumnisZulaessig kalender2026 true ⟨2027, 3, 2⟩ (tagNr 2027 9 3) false = true ∧
    nachfristZulaessig kalender2026 ⟨2027, 9, 3⟩ (tagNr 2027 12 3) = true ∧
    saeumnisAbweisen .nein = .ja := by decide +kernel

open BAO.Berichtigung293 in
/-- **Frage:** Mein Einkommensteuerbescheid ist rechtskräftig. Kann er noch geändert werden, wenn sich der
    Feststellungsbescheid ändert, auf dem er beruht? **Antwort:** Ja. Der abgeleitete Bescheid ist von Amts
    wegen zu ersetzen oder aufzuheben, auch nach Rechtskraft (§ 295 Abs 1 BAO). Die Behörde darf damit
    warten, bis der neue Feststellungsbescheid rechtskräftig ist. Ob eine Verjährung das hindert, lässt das
    Modell offen. -/
theorem frage_bao_abgeleiteter_bescheid :
    folge295 .feststellungsbescheid true false true = .ersetzenOderAufheben ∧
    wartenErlaubt .feststellungsbescheid = true ∧
    folge295 .feststellungsbescheid true true true = .offen := by decide

open BAO.Saeumnisbeschwerde283 in
/-- **Frage:** Ich habe wenig Geld, die Rechtsfrage in meinem Fall ist aber einfach. Bekomme ich
    Verfahrenshilfe? **Antwort:** Nein. Bei Menschen verlangt § 292 Abs 1 BAO besondere rechtliche
    Schwierigkeiten und zusätzlich, dass die Kosten den notwendigen Unterhalt gefährden. -/
theorem frage_bao_verfahrenshilfe_einfach :
    verfahrenshilfe .natuerlichePerson true .nein .ja false = .nein ∧
    verfahrenshilfe .natuerlichePerson true .ja .ja false = .ja := by decide

end AustrianLawLean.Fragen.BeschwerdeGegenSteuerbescheid
