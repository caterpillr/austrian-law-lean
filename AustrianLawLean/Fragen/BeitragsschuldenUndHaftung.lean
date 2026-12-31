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
    **Antwort:** Auf Lohn, den er Ihnen gerade erst nachzahlt, darf er den Beitrag darauf ohne Grenze abziehen. Bei schon
    ausgezahltem Lohn darf er ihn bei der nächsten Zahlung nach der Fälligkeit immer abziehen, später nur, wenn ihn an der
    verspäteten Zahlung der Beiträge kein Verschulden trifft. Dann darf er nach der Rechtsprechung höchstens einen weiteren
    Beitrag zusätzlich zum laufenden abziehen. -/
theorem frage_nachtraeglicher_abzug :
    Lohnabzug60.nachzahlungAbzug true ⟨2027, 6, 30⟩ ⟨2027, 1, 31⟩ .nein 120000 10000 20000 = .ja ∧
    Lohnabzug60.nachzahlungAbzug false ⟨2027, 6, 30⟩ ⟨2027, 1, 31⟩ .nein 10000 10000 20000 = .nein ∧
    Lohnabzug60.nachzahlungAbzug false ⟨2027, 1, 31⟩ ⟨2027, 1, 31⟩ .nein 10000 10000 20000 = .ja ∧
    Lohnabzug60.nachzahlungAbzug false ⟨2027, 6, 30⟩ ⟨2027, 1, 31⟩ .ja 10000 10000 20000 = .ja ∧
    Lohnabzug60.nachzahlungAbzug false ⟨2027, 6, 30⟩ ⟨2027, 1, 31⟩ .ja 20000 10000 20000 = .nein := by decide

/-- **Frage:** Ich habe in Österreich zwei Jobs und zusammen über der Höchstbeitragsgrundlage verdient. Bekomme ich Beiträge
    zurück?
    **Antwort:** Ja. In der Pensionsversicherung bekommen Sie 45 % der Beiträge zurück, die auf den Betrag über der Grenze
    entfallen, in der Krankenversicherung Ihren eigenen Anteil daran. Waren Sie nicht das ganze Jahr versichert, beantragen Sie,
    dass die Grenze nach den Monaten gebildet wird, sonst gilt bei der Pension die volle Jahresgrenze. Erledigt werden soll das
    bis 30. Juni des Jahres, nach dem die Beiträge zur Gänze bezahlt wurden. -/
theorem frage_zwei_jobs_erstattung :
    Rueckforderung69.pvUeberschreitung true false true 2026 1700000 [1, 2] = some 83000 ∧
    Rueckforderung69.pvUeberschreitung true false false 2026 1700000 [1, 2] = some 0 ∧
    Rueckforderung69.pvErstattung 10000 = some 4500 ∧ Rueckforderung69.kvErstattung 2026 1700000 [1, 2] 400 = some 3320 ∧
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
    **Antwort:** Nach dieser Regel nur, wenn Sie als Unternehmen eine Bauleistung weitergeben; eine private Bauherrschaft, die
    nichts weitergibt, haftet so nicht. Dann haften Sie bis zu 20 % des bezahlten Werklohns, bei überlassenen Arbeitskräften seit
    2026 bis zu 32 %. Zugreifen kann die Kasse erst, wenn die Firma erfolglos gepfändet wurde oder insolvent ist. Sie haften
    nicht, wenn die Firma bei der Zahlung auf der Liste der haftungsfreistellenden Unternehmen steht oder Sie diesen Anteil
    gleichzeitig mit der Zahlung an das Dienstleistungszentrum überweisen. -/
theorem frage_auftraggeberhaftung :
    Auftraggeberhaftung67a.haftungshoechstbetrag ⟨2027, 1, 1⟩ false 100000 = some 20000 ∧
    Auftraggeberhaftung67a.haftungshoechstbetrag ⟨2027, 1, 1⟩ true 100000 = some 32000 ∧
    Auftraggeberhaftung67a.haftungGeltendMachbar false false = false ∧
    Auftraggeberhaftung67a.haftungEntfaellt ⟨2027, 1, 1⟩ ⟨true, 0, 100000, false, false⟩ = some true ∧
    Auftraggeberhaftung67a.haftungEntfaellt ⟨2027, 1, 1⟩ ⟨false, 20000, 100000, true, false⟩ = some true ∧
    Auftraggeberhaftung67a.haftungEntfaellt ⟨2027, 1, 1⟩ ⟨false, 20000, 100000, false, false⟩ = some false ∧
    Auftraggeberhaftung67a.haftungEntfaellt ⟨2027, 1, 1⟩ ⟨false, 0, 100000, false, false⟩ = some false := by decide

/-- **Frage:** Wie lange kann die Kasse in Österreich alte Beiträge noch nachfordern?
    **Antwort:** Grundsätzlich drei Jahre ab Fälligkeit, fünf, wenn die Angaben des Betriebs erkennbar falsch waren. Wurde
    verspätet gemeldet, läuft die Frist erst ab der Meldung, ohne Meldung gar nicht. Jede Maßnahme der Kasse zur Feststellung,
    von der Sie erfahren, lässt die Frist neu laufen, und während eines Verfahrens ruht sie. Ist die Schuld festgestellt, hat die
    Kasse zum Einfordern zwei Jahre ab der Verständigung. -/
theorem frage_wie_lange_nachfordern :
    Verjaehrung68.feststellungsJahre false .nein = some 3 ∧ Verjaehrung68.feststellungsJahre true .ja = some 5 ∧
    Verjaehrung68.feststellungsJahre true .nein = some 3 ∧
    Verjaehrung68.fristbeginn ⟨2026, 1, 31⟩ (.verspaetet ⟨2027, 5, 1⟩) = some ⟨2027, 5, 1⟩ ∧
    Verjaehrung68.fristbeginn ⟨2026, 1, 31⟩ .nie = none ∧
    Verjaehrung68.fristende ⟨2023, 3, 31⟩ 3 (some ⟨2025, 1, 15⟩) none = some ⟨2028, 1, 15⟩ ∧
    Verjaehrung68.fristende ⟨2023, 3, 31⟩ 3 none (some (⟨2024, 1, 1⟩, none)) = none ∧
    Verjaehrung68.einforderungNochMoeglich (Grundlagen.Fristende.argKalender .offen) ⟨2024, 7, 1⟩ none none false ⟨2026, 7, 2⟩ =
      .nein := by decide +kernel

/-- **Frage:** Die Kasse in Österreich schickt eine Mahnung wegen offener Beiträge. Wie viel Zeit habe ich?
    **Antwort:** Zwei Wochen ab Zustellung. Kommt die Mahnung mit der Post, gilt sie am dritten Tag nach der Aufgabe als
    zugestellt. Danach kann die Kasse vollstrecken, und es kommt ein Kostenersatz von 0,5 %, mindestens 1,45 € dazu. -/
theorem frage_mahnung_beitraege :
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
