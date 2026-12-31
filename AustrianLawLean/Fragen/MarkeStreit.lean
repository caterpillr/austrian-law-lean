import AustrianLawLean.MarkSchG.Loeschung
import AustrianLawLean.MarkSchG.Verfall
import AustrianLawLean.MarkSchG.Widerspruch
import AustrianLawLean.MarkSchG.Verfahren

/-!
# Fragen: Streit um eine Marke, Widerspruch und Löschung

Fragen kleiner Betriebe und von Privatpersonen: was man gegen eine neu eingetragene ähnliche Marke tun kann und bis wann, was der
Widerspruch kostet, ob die eigene Marke bei Nichtbenutzung gelöscht werden kann und was nach langem Zuwarten gilt (MSchG 1970,
Patentamtsgebührengesetz, Gebührengesetz 1957). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `MarkSchG/`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MarkeStreit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.MarkSchG.Widerspruch AustrianLawLean.MarkSchG.Loeschung AustrianLawLean.MarkSchG.Verfall
  AustrianLawLean.MarkSchG.Verfahren

/-- **Frage:** Jemand hat in Österreich eine Marke eintragen lassen, die meiner älteren Marke ähnelt. Kann ich Widerspruch
    erheben, und bis wann? **Antwort:** Ja, binnen drei Monaten ab der Veröffentlichung der Eintragung, begründet und mit
    rechtzeitig veranlasster Gebühr (§ 29a MSchG). Bei internationalen Marken zählt die Frist anders. Zuständig für einen
    Löschungsantrag ist daneben die Nichtigkeitsabteilung. -/
theorem frage_aehnliche_marke_widerspruch :
    rechtTaugt .aeltereMarke .ja = .ja ∧
    widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 20⟩ = .fristgerecht ∧ widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 21⟩ = .verspaetet ∧
    widerspruchEingebracht .fristgerecht .ja .ja = .ja ∧ widerspruchEingebracht .fristgerecht .ja .nein = .nein ∧
    zustaendig .loeschung = .nichtigkeitsabteilung := by decide +kernel

/-- **Frage:** Kann ich einen Widerspruch gegen eine Marke in Österreich auf meinen Firmennamen stützen? **Antwort:** Nein,
    auf Name oder Firma allein lässt sich kein Widerspruch stützen (§ 29a Abs 1 MSchG). Ein Unternehmen kann stattdessen die
    Löschung beantragen, wenn die Marke ohne seine Zustimmung registriert wurde, Verwechslungsgefahr besteht und kein Einwand
    greift (§ 32). -/
theorem frage_widerspruch_mit_firmenname :
    rechtTaugt .unternehmenskennzeichen .ja = .nein ∧ rechtTaugt .unregistriertesZeichen .ja = .nein ∧
    loeschung32 .ja .ja .ja .nein .nein = .ja := by decide

/-- **Frage:** Was kostet ein Widerspruch gegen eine österreichische Marke? **Antwort:** Offen, soweit es um die Kosten Ihrer
    Vertretung geht; an das Patentamt sind es 230 Euro, mit mündlicher Verhandlung zusätzlich 219 Euro. Ihre Kosten tragen
    Sie auch bei Erfolg selbst (§ 29b Abs 7 MSchG). Vor der Nichtigkeitsabteilung zahlt dagegen grundsätzlich die
    unterliegende Seite (§ 35 Abs 5), dort kostet ein Antrag gegen eine Marke 661 Euro Gebühren. -/
theorem frage_kosten_widerspruch :
    widerspruchsgebuehrCent = 23000 ∧ muendlicheVerhandlungCent = 21900 ∧ nichtigkeitsantragCent 1 = 66100 ∧
    kosten .widerspruch = .jedeSelbst ∧ kosten .nichtigkeit = .nachErfolg := by decide

/-- **Frage:** Kann meine österreichische Marke gelöscht werden, weil ich sie nicht benutze? **Antwort:** Ja, auf Antrag von
    jedermann, wenn sie in den letzten fünf Jahren vor dem Antrag nicht ernsthaft in Österreich benutzt wurde und Sie das
    nicht rechtfertigen können (§ 33a MSchG). Die ersten fünf Jahre nach Ende der Widerspruchsfrist oder des
    Widerspruchsverfahrens sind geschützt. -/
theorem frage_loeschung_wegen_nichtbenutzung :
    let beginn := schonfristBeginn ⟨2019, 3, 20⟩ none
    verfallWegenNichtbenutzung beginn ⟨2027, 1, 11⟩ .nein (.rechtfertigung .nein) = .ja ∧
    verfallWegenNichtbenutzung beginn ⟨2027, 1, 11⟩ .ja (.rechtfertigung .nein) = .nein ∧
    verfallWegenNichtbenutzung beginn ⟨2027, 1, 11⟩ .nein (.rechtfertigung .ja) = .nein ∧
    verfallWegenNichtbenutzung beginn ⟨2024, 6, 19⟩ .nein (.rechtfertigung .nein) = .nein := by decide

/-- **Frage:** Ich dulde seit Jahren die ähnliche österreichische Marke eines anderen. Kann ich sie noch löschen lassen? **Antwort:** Nein,
    nicht aus Ihrer älteren Marke, wenn Sie die Benutzung fünf Jahre in Kenntnis hingenommen haben und der Inhaber das
    rechtzeitig einwendet (§ 30 Abs 3 MSchG). Das gilt nur für die benutzten Waren und nicht, wenn die jüngere Marke
    bösgläubig angemeldet wurde. -/
theorem frage_nach_fuenf_jahren_duldung :
    duldungsEinwand (some ⟨2021, 1, 4⟩) ⟨2027, 1, 4⟩ .nein = .ja ∧ duldungsEinwand (some ⟨2021, 1, 4⟩) ⟨2027, 1, 4⟩ .ja = .nein ∧
    ausgang30
      { antrag := ⟨2027, 1, 4⟩
        frueherAngemeldet := .ja
        doppelteIdentitaet := .ja
        verwechslungsgefahr := .nein
        bekannt := .nein
        unlautereAusnutzung := .nein
        duldung := duldungsEinwand (some ⟨2021, 1, 4⟩) ⟨2027, 1, 4⟩ .nein
        schwacheAeltereMarke := .nein
        unbenutzt := .nein
        einwaendeRechtzeitig := true
        zugestimmt := .nein
        nurAnmeldung := false }
      = .abweisen := by decide

/-- **Frage:** Kann ich in Österreich die Widerspruchsfrist nachholen, wenn ich sie versäumt habe? **Antwort:** Nein, eine Wiedereinsetzung
    in die Widerspruchsfrist gibt es nicht (§ 29a Abs 5 MSchG). Ein Löschungsantrag an die Nichtigkeitsabteilung bleibt
    möglich (§ 29a Abs 6). -/
theorem frage_widerspruchsfrist_versaeumt :
    widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 6, 1⟩ = .verspaetet ∧ widerspruchEingebracht .verspaetet .ja .ja = .nein ∧
    zustaendig .loeschung = .nichtigkeitsabteilung := by decide +kernel

end AustrianLawLean.Fragen.MarkeStreit
