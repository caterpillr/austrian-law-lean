import AustrianLawLean.TKG.Vertrag
import AustrianLawLean.TKG.Entgelt
import AustrianLawLean.TKG.Wechsel

/-!
# Fragen: Telekom

Beispielfragen an die Module von AP 50. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Telekom

/-! ## Telekom: Vertrag, Rechnung, Sperre und Rufnummer -/

open TKG.Vertrag in
/-- **Frage:** Mein Internetanbieter will mich als Privatkundin 36 Monate binden. Ist das erlaubt?
    **Antwort:** Nein, nach § 135 Abs 1 TKG 2021 darf die Mindestvertragsdauer mit einem Verbraucher 24
    Monate nicht überschreiten. Mit 24 Monaten wäre es zulässig; dazu muss mir der Anbieter aber auch eine
    Variante mit höchstens zwölf Monaten anbieten. -/
theorem frage_bindung_36_monate :
    mindestdauer .sonstiger {} 36 = .unzulaessig ∧ mindestdauer .sonstiger {} 24 = .zulaessig ∧
    kurzangebotVorhanden [24] = false := by
  decide

open TKG.Vertrag in
/-- **Frage:** Mein Mobilfunkanbieter schreibt mir am 4. Dezember, die Grundgebühr steige ab 1. Februar.
    Darf er das mit dieser Frist?
    **Antwort:** Nein, im Modell nicht: Nach § 135 Abs 8 TKG 2021 muss er nicht ausschließlich
    begünstigende Änderungen mindestens drei Monate vor Inkrafttreten mitteilen; zwischen 4. Dezember und
    1. Februar liegt nur ein voller Monat. Bei drei vollen Monaten wäre die Frist gewahrt, und ich dürfte in
    beiden Fällen kündigen. -/
theorem frage_gebuehrenerhoehung_frist :
    mitteilungRechtzeitig 1 = false ∧ mitteilungRechtzeitig 3 = true ∧
    kuendigungBeiAenderung .sonstiger {} false false = true := by
  decide

open TKG.Vertrag in
/-- **Frage:** Ich habe das Handy (Verkaufspreis 800 Euro, nichts angezahlt) zu einem 24-Monats-Vertrag
    bekommen und kann nach 16 Monaten außerordentlich kündigen. Muss ich etwas zahlen, wenn ich das Handy
    zurückgebe?
    **Antwort:** Nein, nach § 135 Abs 12 TKG 2021 darf der Anbieter eine Abschlagszahlung nur verlangen,
    wenn ich das Handy behalte. Behalte ich es, sind es im Modell 240 Euro (90 vH von 800 Euro minus 16 24stel
    Abschreibung), höchstens aber die noch ausstehenden Monatsentgelte. -/
theorem frage_abschlag_handy :
    abschlag .sonstiger false ⟨80000, 0⟩ 24 16 3500 = 0 ∧
    abschlag .sonstiger true ⟨80000, 0⟩ 24 16 3500 = 24000 := by
  decide

open TKG.Entgelt in
/-- **Frage:** Mein Anbieter will mir den Anschluss sperren und hat mich einmal gemahnt, mit sieben Tagen
    Nachfrist. Darf er das?
    **Antwort:** Nein, nach § 143 TKG 2021 darf er bei Zahlungsverzug nur unterbrechen oder abschalten, wenn
    er unter Androhung eine Nachfrist von mindestens zwei Wochen gesetzt und erfolglos gemahnt hat. Mit
    14 Tagen genügt eine Mahnung; der Zugang zu Notrufen darf nie unterbrochen werden. -/
theorem frage_sperre_sieben_tage :
    mahnungGenuegt { mitAndrohung := true, nachfristTage := 7, erfolglos := true } = false ∧
    mahnungGenuegt { mitAndrohung := true, nachfristTage := 14, erfolglos := true } = true ∧
    sperreZulaessig { mitAndrohung := true, nachfristTage := 14, erfolglos := true } .notruf true
      true = false := by
  decide

open TKG.Entgelt in
/-- **Frage:** Ich bestreite eine Rechnung von 120 Euro und habe dem Regulierer den Einspruch gemeldet.
    Muss ich trotzdem zahlen?
    **Antwort:** Teilweise: Nach § 145 Abs 2 TKG 2021 wird die Fälligkeit des bestrittenen Betrags bis zur
    Schlichtung aufgeschoben, der Anbieter kann aber den Durchschnitt der letzten drei Abrechnungsperioden
    sofort fällig stellen (im Modell bei 80 Euro Durchschnitt 80 Euro). Der Aufschub endet, wenn ich nicht
    binnen drei Monaten nach der Antwort des Anbieters den Schlichtungsantrag stelle. -/
theorem frage_rechnung_bestritten :
    sofortFaelligCent true 12000 8000 = 8000 ∧
    aufschubBesteht (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 7, 12⟩ none = .nein ∧
    aufschubBesteht (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 7, 12⟩ (some ⟨2027, 6, 10⟩) = .ja := by
  decide +kernel

open TKG.Wechsel in
/-- **Frage:** Ich habe meinen Vertrag gekündigt und will meine Handynummer zu einem anderen Anbieter
    mitnehmen, beantrage das aber erst zwei Monate nach Vertragsende. Geht das noch?
    **Antwort:** Nein, im Modell nicht: Nach § 119 Abs 4 TKG 2021 ist die Nummer zu übertragen, wenn sie
    innerhalb von einem Monat nach Vertragsende beantragt wird. Bei einem Antrag nach zwei Monaten ist die
    Frist abgelaufen; die Nummer ist dann rückzuübertragen (Abs 5, Annahme des Modells: auch bei einem
    verspäteten Antrag). -/
theorem frage_nummer_mitnehmen :
    mitnahmeAnspruch (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ false = .ja ∧
    mitnahmeAnspruch (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ false = .nein ∧
    schicksal (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 10⟩) = .rueckuebertragung := by
  decide +kernel

end AustrianLawLean.Fragen.Telekom
