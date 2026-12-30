import AustrianLawLean.MusThG.Ausbildung
import AustrianLawLean.MusThG.Eintragung
import AustrianLawLean.MusThG.Pflichten
import AustrianLawLean.MusThG.Strafen

/-!
# Fragen: Pflichten in der Musiktherapie

Beispielfragen zu Ausbildung, Eintragung, Berufspflichten, Versicherung und Strafen nach dem Musiktherapiegesetz. Die Antworten
gelten für die in den Modulköpfen genannten Fassungen; sie sind keine Auskunft über den Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MusiktherapiePflichten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Behandlung und Rechnung -/

open AustrianLawLean.MusThG.Pflichten in
/-- **Frage:** Ich bin in Österreich in Musiktherapie und bezahle selbst. Muss ich nach der Stunde eine Rechnung bekommen?
    **Antwort:** Ja. Nach erbrachter Leistung ist eine Rechnung auszustellen, außer es wird direkt mit der Sozialversicherung oder
    Krankenfürsorge abgerechnet (§ 29 Abs 2 MusThG). -/
theorem frage_musiktherapie_rechnung : rechnungspflicht true false = true := by decide

open AustrianLawLean.MusThG.Pflichten in
/-- **Frage:** Darf meine Musiktherapeutin in Österreich die Therapie nur per Telefon abhalten, wenn es anders schwer geht?
    **Antwort:** Offen. Die Regel über Online-Musiktherapie nennt die fernmündliche Leistung, verlangt aber im selben Satz Ton und
    Bild zugleich; ob das Telefon allein darunter fällt, ist nicht sicher (§ 27a Abs 1 MusThG). -/
theorem frage_musiktherapie_telefon : onlineVonParagraph27aGedecktW ⟨ja, true, false, true, ja⟩ ⟨2026, 12, 29⟩ = offen := by decide

open AustrianLawLean.MusThG.Pflichten in
/-- **Frage:** Darf meine Mutter, die mich in Österreich gesetzlich vertritt, alles über meine Musiktherapie erfahren?
    **Antwort:** Offen, es kommt darauf an, was sie verlangt. Auskünfte bekommt sie nur, soweit das Ihr Vertrauensverhältnis zur
    Therapeutin nicht gefährdet (§ 31 Abs 2 MusThG). Für die Einsicht in die Dokumentation, die ihr erforderlichenfalls zusteht, nennt das Gesetz diese
    Einschränkung nicht (§ 30 Abs 2 MusThG). -/
theorem frage_musiktherapie_auskunft_vertretung : auskunftW .vertretung ja = nein ∧ einsichtW .vertretung true = ja := by decide

/-! ## Berufsausübung -/

open AustrianLawLean.MusThG.Pflichten in
/-- **Frage:** Ich arbeite in Österreich eigenverantwortlich als Musiktherapeut und bin nur auf 300 000 Euro versichert. Reicht das?
    **Antwort:** Nein. Die Haftpflichtversicherung muss mindestens 400 000 Euro je Versicherungsfall betragen (§ 34 Abs 2 MusThG). -/
theorem frage_musiktherapie_versicherung : versicherungErfuellt ⟨2026, 12, 29⟩ true (some ⟨30000000, false, true, true⟩) = some false := by decide

open AustrianLawLean.MusThG.Pflichten in
/-- **Frage:** Ich wohne seit dem 10. März 2027 in Österreich an einer neuen Adresse und bin Musiktherapeutin. Reicht meine Meldung am 9.
    April 2027?
    **Antwort:** Ja. Sie haben dafür einen Monat Zeit (§ 24 Abs 1 MusThG). -/
theorem frage_musiktherapie_wohnsitz : meldungRechtzeitigW .wohnsitz ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ ⟨2027, 4, 9⟩ = some ja := by decide +kernel

open AustrianLawLean.MusThG.Eintragung in
/-- **Frage:** Ich will mich in Österreich als Musiktherapeutin eintragen lassen. Ist ein vier Monate altes ärztliches Zeugnis noch gut
    genug?
    **Antwort:** Nein. Es darf bei der Anmeldung nicht älter als drei Monate sein (§ 20 Abs 3 MusThG). -/
theorem frage_musiktherapie_zeugnis : zeugnisGenuegtW ⟨2026, 8, 29⟩ ⟨2026, 12, 29⟩ nein = nein := by decide

/-! ## Strafen -/

open AustrianLawLean.MusThG.Strafen in
/-- **Frage:** Kann es in Österreich mehr als 4 000 Euro kosten, ohne Berechtigung als Musiktherapeutin zu arbeiten, wenn daraus keine
    schwerwiegende Gefahr für jemanden entstanden ist und ich noch nie dafür bestraft wurde?
    **Antwort:** Nein, höchstens 4 000 Euro Geldstrafe als Verwaltungsübertretung. Das gilt nicht, wenn die Tat eine gerichtlich strafbare
    Handlung ist (§ 35 Abs 1 MusThG). -/
theorem frage_musiktherapie_strafe :
    strafrahmen .unbefugteAusuebung musterUmstaende ⟨2026, 12, 29⟩ = .bis 400000 := by decide

end AustrianLawLean.Fragen.MusiktherapiePflichten
