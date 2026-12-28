import AustrianLawLean.ASVG.Lohnabzug60
import AustrianLawLean.ASVG.Eintreibung64
import AustrianLawLean.ASVG.Beitragshaftung67
import AustrianLawLean.ASVG.Auftraggeberhaftung67a
import AustrianLawLean.ASVG.Verjaehrung68
import AustrianLawLean.ASVG.Rueckforderung69

/-!
# Fragen: Beitragsschulden, Haftung und Erstattung

Beispielfragen an die Module zu §§ 60 bis 70a ASVG. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BeitragsschuldenUndHaftung

open AustrianLawLean.ASVG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- **Frage:** Mein Chef in Österreich hat vergessen, mir die Sozialversicherung abzuziehen. Darf er sie Monate später nachholen?
    **Antwort:** Nur wenn ihn an der verspäteten Zahlung kein Verschulden trifft. Sonst verliert er das Recht mit der
    nächstfolgenden Gehaltszahlung. Auch ohne Verschulden darf er je Zahlung höchstens Beiträge für zwei Lohnzeiträume abziehen,
    den laufenden mitgerechnet. -/
theorem frage_nachtraeglicher_abzug :
    Lohnabzug60.nachzahlungAbzug .ja 1 1 2 = .ja ∧ Lohnabzug60.nachzahlungAbzug .ja 2 1 2 = .nein ∧
    Lohnabzug60.nachzahlungAbzug .nein 1 1 2 = .nein := by decide

/-- **Frage:** Ich habe in Österreich zwei Jobs und zusammen über der Höchstbeitragsgrundlage verdient. Bekomme ich Beiträge
    zurück?
    **Antwort:** Ja. In der Pensionsversicherung bekommen Sie 45 % der Beiträge zurück, die auf den Betrag über der Grenze
    entfallen, in der Krankenversicherung Ihren eigenen Anteil daran. Erledigt werden soll das bis 30. Juni des Jahres, nach dem
    die Beiträge zur Gänze bezahlt wurden. -/
theorem frage_zwei_jobs :
    Rueckforderung69.ueberschreitung 2026 1700000 [1, 2] = some 83000 ∧ Rueckforderung69.pvErstattung 10000 = some 4500 ∧
    Rueckforderung69.kvErstattung 2026 1700000 [1, 2] 400 = some 3320 ∧
    Rueckforderung69.erstattungsfrist 2027 = some ⟨2028, 6, 30⟩ := by decide +kernel

/-- **Frage:** Ich übernehme in Österreich einen Betrieb. Hafte ich für alte Beitragsschulden des Vorbesitzers?
    **Antwort:** Ja, beim Kauf oder einer anderen Übernahme durch Vertrag für Beiträge aus den letzten zwölf Monaten vor der
    Übernahme. Fragen Sie vorher bei der Kasse den Rückstand ab, dann haften Sie höchstens für den ausgewiesenen Betrag. Beim
    Erwerb aus einer Insolvenzmasse gilt diese Haftung nicht. -/
theorem frage_betriebsuebernahme :
    Beitragshaftung67.erwerberHaftungsbetrag .rechtsgeschaeft 500000 none = 500000 ∧
    Beitragshaftung67.erwerberHaftungsbetrag .rechtsgeschaeft 500000 (some 100000) = 100000 ∧
    Beitragshaftung67.erwerberHaftungsbetrag .insolvenzmasse 500000 none = 0 ∧
    Beitragshaftung67.imHaftungszeitraum ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = .ja ∧
    Beitragshaftung67.imHaftungszeitraum ⟨2025, 3, 1⟩ ⟨2026, 6, 1⟩ = .nein := by decide

/-- **Frage:** Ich bin in Österreich Geschäftsführerin einer GmbH und die Beiträge sind offen. Muss ich privat zahlen?
    **Antwort:** Nicht schon wegen des Rückstands. Sie haften, wenn die Beiträge bei der Gesellschaft nicht einbringlich sind und
    Sie eine Pflicht schuldhaft verletzt haben, die den Ausfall verursacht hat. -/
theorem frage_geschaeftsfuehrerhaftung :
    Beitragshaftung67.vertreterHaftet .juristischePerson true .ja .ja .ja .ja = .ja ∧
    Beitragshaftung67.vertreterHaftet .juristischePerson true .ja .nein .ja .ja = .nein ∧
    Beitragshaftung67.vertreterHaftet .juristischePerson true .ja .offen .offen .offen = .offen := by decide

/-- **Frage:** Ich beauftrage in Österreich eine Baufirma. Hafte ich für deren Sozialversicherungsbeiträge?
    **Antwort:** Als Unternehmen, das Bauleistungen weitergibt, bis zu 20 % des bezahlten Werklohns. Keine Haftung besteht, wenn
    die Firma zum Zeitpunkt der Zahlung auf der Liste der haftungsfreistellenden Unternehmen steht oder Sie 20 % an das
    Dienstleistungszentrum überweisen. Für überlassene Arbeitskräfte sind es seit 2026 32 %. -/
theorem frage_auftraggeberhaftung :
    Auftraggeberhaftung67a.haftungshoechstbetrag ⟨2027, 1, 1⟩ false 100000 = some 20000 ∧
    Auftraggeberhaftung67a.haftungshoechstbetrag ⟨2027, 1, 1⟩ true 100000 = some 32000 ∧
    Auftraggeberhaftung67a.haftungEntfaellt ⟨2027, 1, 1⟩ ⟨true, 0, 100000, false, false⟩ = some true ∧
    Auftraggeberhaftung67a.haftungEntfaellt ⟨2027, 1, 1⟩ ⟨false, 20000, 100000, true, false⟩ = some true ∧
    Auftraggeberhaftung67a.haftungEntfaellt ⟨2027, 1, 1⟩ ⟨false, 0, 100000, false, false⟩ = some false := by decide

/-- **Frage:** Wie lange kann die Kasse in Österreich alte Beiträge noch nachfordern?
    **Antwort:** Grundsätzlich drei Jahre ab Fälligkeit. Fünf Jahre sind es, wenn die Angaben des Betriebs falsch waren und er das
    bei gehöriger Sorgfalt erkennen hätte müssen. Wurde verspätet gemeldet, läuft die Frist erst ab der Meldung, ohne Meldung gar
    nicht. -/
theorem frage_wie_lange_nachfordern :
    Verjaehrung68.feststellungsJahre false .nein = some 3 ∧ Verjaehrung68.feststellungsJahre true .ja = some 5 ∧
    Verjaehrung68.feststellungsJahre true .nein = some 3 ∧
    Verjaehrung68.fristbeginn ⟨2026, 1, 31⟩ (.verspaetet ⟨2027, 5, 1⟩) = some ⟨2027, 5, 1⟩ ∧
    Verjaehrung68.fristbeginn ⟨2026, 1, 31⟩ .nie = none := by decide

/-- **Frage:** Die Kasse in Österreich schickt eine Mahnung wegen offener Beiträge. Wie viel Zeit habe ich?
    **Antwort:** Zwei Wochen ab Zustellung. Kommt die Mahnung mit der Post, gilt sie am dritten Tag nach der Aufgabe als
    zugestellt. Danach kann die Kasse vollstrecken, und es kommt ein Kostenersatz von 0,5 %, mindestens 1,45 € dazu. -/
theorem frage_mahnung :
    Eintreibung64.zustelltag ⟨2027, 3, 1⟩ none = ⟨2027, 3, 4⟩ ∧
    Eintreibung64.mahnfristEnde ⟨2027, 3, 4⟩ = ⟨2027, 3, 18⟩ ∧
    Eintreibung64.kostenersatz 10000 = some 145 ∧ Eintreibung64.kostenersatz 100000 = some 500 := by decide +kernel

/-- **Frage:** Ich habe in Österreich zu viel Sozialversicherung bezahlt. Wie lange kann ich das zurückfordern?
    **Antwort:** Fünf Jahre ab der Zahlung. Ausgeschlossen kann es sein, wenn Sie in dieser Zeit eine Leistung aus der
    Versicherung bekommen haben. -/
theorem frage_zurueckfordern :
    Rueckforderung69.rueckforderungOffen argKalender ⟨2027, 3, 1⟩ none ⟨2032, 2, 27⟩ = .ja ∧
    Rueckforderung69.rueckforderungOffen argKalender ⟨2027, 3, 1⟩ none ⟨2032, 3, 10⟩ = .nein ∧
    Rueckforderung69.rueckforderungAusgeschlossen ⟨false, true, false, false, false, .nein⟩ = .ja ∧
    Rueckforderung69.rueckforderungAusgeschlossen ⟨false, false, false, false, false, .nein⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.BeitragsschuldenUndHaftung
