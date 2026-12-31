import AustrianLawLean.BSVG.Grundlage
import AustrianLawLean.BSVG.Faelligkeit
import AustrianLawLean.BSVG.Eintreibung

/-!
# Fragen: Fälligkeit und Rückstände bei den Bauernbeiträgen

Beispielfragen an `BSVG.Grundlage`, `BSVG.Faelligkeit` und `BSVG.Eintreibung`. Die Antworten gelten im Modell (siehe
Dateikopf der Module), Stand 31. 12. 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernrueckstaende

open AustrianLawLean.Grundlagen (Datum)

/-! ## Fälligkeit und Option -/

open BSVG.Faelligkeit in
/-- **Frage:** Ich führe in Österreich einen Hof. Bis wann muss ich die Beiträge für Jänner bis März 2026 zahlen?
    **Antwort:** Bis 30. April 2026. Die Beiträge werden je Quartal vorgeschrieben und sind mit Ablauf des Monats nach dem
    Quartal fällig (§ 33 Abs 1 BSVG). Bei der nachträglichen Feststellung durch das Finanzamt gilt ein anderer Termin. -/
theorem frage_quartal : quartalsFaellig 2026 1 = ⟨2026, 4, 30⟩ := by
  decide

open BSVG.Grundlage in
/-- **Frage:** Wir wollen in Österreich die Beiträge ab 2026 nach dem Einkommensteuerbescheid bemessen lassen. Bis wann
    stellen wir den Antrag?
    **Antwort:** Bis 30. April 2027, also bis 30. April des Jahres nach dem ersten Beitragsjahr (§ 23 Abs 1a BSVG). Führen
    mehrere den Betrieb gemeinsam, müssen alle zustimmen. -/
theorem frage_option_frist : optionAntragRechtzeitig 2026 ⟨2027, 4, 30⟩ = .ja := by
  decide

/-! ## Nicht bezahlt, zu viel bezahlt -/

open BSVG.Eintreibung in
/-- **Frage:** Ich habe in Österreich trotz Mahnung meine Bauernbeiträge von 1 000 Euro nicht bezahlt. Kommt ein Zuschlag?
    **Antwort:** Ja: mindestens 50 Euro (5 Prozent), er kann bis zu 1 000 Euro erhöht werden (§ 34 Abs 3 BSVG). -/
theorem frage_mahnzuschlag :
    mahnzuschlagZulaessig true 100000 5000 = true ∧ mahnzuschlagZulaessig true 100000 4999 = false ∧
    mahnzuschlagZulaessig true 100000 100000 = true ∧ mahnzuschlagZulaessig true 100000 100001 = false := by
  decide

open BSVG.Eintreibung in
/-- **Frage:** Ich habe in Österreich am 1. Juni 2021 zu viel Bauernbeiträge bezahlt. Kann ich sie am 1. Juni 2026 noch
    zurückverlangen?
    **Antwort:** Ja, die fünf Jahre ab der Zahlung sind noch nicht vorbei (§ 40 Abs 1 BSVG). Das gilt nicht, solange eine
    rechtskräftige Vorschreibung besteht oder eine Leistung aus der Versicherung die Rückforderung sperrt. -/
theorem frage_bauern_rueckforderung :
    rueckforderbar .ja .nein ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2021, 6, 1⟩ none ⟨2026, 6, 1⟩ = .ja ∧
    rueckforderbar .ja .ja ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2021, 6, 1⟩ none ⟨2026, 6, 1⟩ = .nein := by
  decide

open BSVG.Eintreibung in
/-- **Frage:** Ich übernehme in Österreich den Hof meiner Eltern. Hafte ich für ihre offenen Beiträge?
    **Antwort:** Ja, für höchstens zwölf Monate vor der Übernahme. Geht der Hof in Ihr Eigentum über, haften Sie wie jeder
    Erwerber; haben Sie vorher beim Versicherungsträger angefragt, nur bis zu dem Rückstand, den er Ihnen genannt hat (§ 38
    Abs 2 BSVG). Übernehmen Sie ihn ohne Übereignung, etwa als Pacht, haften Sie als Kind ebenso, außer Sie beweisen, dass
    Sie die Schulden nicht kannten und nicht kennen konnten (§ 38 Abs 4 BSVG). -/
theorem frage_hofuebernahme :
    erwerberHaftungsbetrag .rechtsgeschaeft 300000 none = 300000 ∧
    erwerberHaftungsbetrag .rechtsgeschaeft 300000 (some 100000) = 100000 ∧
    istAngehoerig .geradeLinie = true ∧ nachfolgerHaftet .rechtsgeschaeft true false false .nein = .ja ∧
    nachfolgerHaftet .rechtsgeschaeft true false false .ja = .nein ∧
    imHaftungszeitraum ⟨2025, 5, 31⟩ ⟨2026, 6, 1⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.Bauernrueckstaende
