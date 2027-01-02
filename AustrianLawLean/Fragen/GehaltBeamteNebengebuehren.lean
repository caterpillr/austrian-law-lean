import AustrianLawLean.GehG.Mehrdienste
import AustrianLawLean.GehG.Zulagen

/-!
# Fragen: Nebengebühren der Bundesbeamten

Beispielfragen an die Module zu den §§ 14 bis 22b des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete und nicht
Landes- oder Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand ist der 1. Jänner 2027. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteNebengebuehren

/-! ## Sonntag, Abwesenheit und Fahrtkosten -/

open GehG.Mehrdienste in
/-- **Frage:** Sie sind Bundesbeamtin in Österreich, machen keinen Turnusdienst und arbeiten an einem Sonntag neun Stunden. Wird die neunte Stunde höher vergütet?
    **Antwort:** Ja. Für Sonntag oder Feiertag gebührt eine Vergütung statt der Überstundenvergütung: die Grundvergütung und ein Zuschlag von 100 % bis zur achten Stunde und 200 % ab der neunten (§ 17 Gehaltsgesetz). Im Turnusdienst mit Ersatzruhezeit gilt eine andere Regel. -/
theorem gehg_frage_sonntag_neunte_stunde :
    sonntagsZuschlagProzent 8 = 100 ∧ sonntagsZuschlagProzent 9 = 200 ∧ sonntagsLeistung true false false false = .verguetung ∧
    sonntagsLeistung true false true false = .zulage := by decide

open GehG.Nebengebuehren in
/-- **Frage:** Sie sind Bundesbeamter in Österreich, beziehen eine pauschalierte Nebengebühr und sind ab 1. März wegen einer Krankheit länger als einen Monat abwesend. Läuft die Nebengebühr durchgehend weiter?
    **Antwort:** Nein. Ab dem letzten Tag der Monatsfrist, hier dem 31. März, ruht sie bis zum Ende der Abwesenheit (§ 15 Abs 5 Gehaltsgesetz). Urlaub mit Bezügen, ein Dienstunfall und eine akute psychische Belastungsreaktion aus dem Dienst zählen bei der Frist nicht mit. -/
theorem gehg_frage_pauschale_krank :
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 15⟩) ∧ ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none := by
  decide +kernel

open GehG.Zulagen in
/-- **Frage:** Sie sind Bundesbeamtin in Österreich, haben das große Pendlerpauschale bei Ihrer Dienstbehörde erklärt und fahren 50 Kilometer zum Dienst. Bekommen Sie 2027 einen Fahrtkostenzuschuss?
    **Antwort:** Ja. Für jeden vollen Kalendermonat gebühren bei mehr als 40 bis 60 Kilometern 100,30 Euro (§ 20b Gehaltsgesetz). Er ruht aber etwa während längerer Abwesenheit und entfällt, wenn Sie mit Ihrer Zustimmung eine Zuwendung für ein Öffi-Ticket erhalten. -/
theorem gehg_frage_fahrtkosten :
    monatsbetrag ⟨2027, 1, 1⟩ .litD 50 = some 10030 ∧ letzterTag none (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 31⟩ := by
  decide +kernel

/-! ## Jubiläum und Tod -/

open GehG.Zulagen in
/-- **Frage:** Sie sind seit 25 Jahren Bundesbeamter in Österreich. Steht Ihnen die Jubiläumszuwendung sicher zu?
    **Antwort:** Das ist offen. Die Zuwendung „kann“ für treue Dienste gewährt werden; nach 25 Jahren beträgt sie 200 % und nach 40 Jahren 400 % des Monatsbezugs (§ 20c Gehaltsgesetz). Welche Zeiten zur Dienstzeit zählen, regelt das Gesetz eigens. -/
theorem gehg_frage_jubilaeum :
    jubilaeumGewaehrbar 25 .ja = .offen ∧ jubilaeumProzent 25 = some 200 ∧ jubilaeumProzent 40 = some 400 := by decide

open GehG.Zulagen in
/-- **Frage:** Ein Bundesbeamter in Österreich stirbt während des Dienstverhältnisses und hinterlässt zwei Angehörige als Hinterbliebene. Bekommt jede Person den vollen Betrag?
    **Antwort:** Nein. Die Hinterbliebenen erhalten zusammen eine Zuwendung von 1,5 Referenzbeträgen, derzeit 5.283,53 Euro, zur ungeteilten Hand (§ 20c Abs 6 Gehaltsgesetz). -/
theorem gehg_frage_hinterbliebene :
    hinterbliebenenzuwendung true 2 335270 = some 528353 ∧ hinterbliebenenzuwendung true 1 335270 = some 528353 := by decide

end AustrianLawLean.Fragen.GehaltBeamteNebengebuehren
