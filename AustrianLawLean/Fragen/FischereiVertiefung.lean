import AustrianLawLean.TirFischG.Gastkarte
import AustrianLawLean.KtnFischG.Eignung
import AustrianLawLean.SbgFischG.Eignung

/-!
# Fragen: Gastkarte, Prüfung und Karte in Tirol, Kärnten und Salzburg

Beispielfragen an `TirFischG.Gastkarte`, `KtnFischG.Eignung` und `SbgFischG.Eignung`. Die Antworten gelten im Modell (siehe
Dateiköpfe der Module), Stand 25. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FischereiVertiefung

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Tirol -/

open AustrianLawLean.TirFischG in
/-- **Frage:** Ihre Tiroler Gastfischerkarte gilt ab 1. Juni 2026. Dürfen Sie damit noch am 15. Juni fischen?
**Antwort:** Nein. Die Karte gilt 14 Tage, beginnend mit dem bezeichneten Tag. Der letzte Tag ist der 14. Juni. -/
theorem frage_tirol_gastkarte_fuenfzehnter_tag :
    gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ true = some true ∧
    gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ true = some false := by
  decide +kernel

open AustrianLawLean.TirFischG in
/-- **Frage:** Ihre Tochter ist 9 und soll in Tirol an einem Fischwasser, das kein Angelteich ist, ohne eigene Fischerkarte mit Ihnen fischen. Geht das, wenn der Fischereiberechtigte schriftlich zustimmt?
**Antwort:** Ja, wenn Sie selbst rechtmäßig fischen. Ohne die schriftliche Zustimmung geht es nicht. -/
theorem frage_tirol_kind_begleitet :
    begleitfischen ⟨2017, 3, 1⟩ ⟨2026, 6, 1⟩ nein true true = ja ∧
    begleitfischen ⟨2017, 3, 1⟩ ⟨2026, 6, 1⟩ nein false true = nein := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KtnFischG in
/-- **Frage:** Kostet die Abgabe für die Kärntner Jahresfischerkarte 2026 noch die 39 Euro aus dem Gesetz?
**Antwort:** Nein, es sind 43 Euro. Eine Verordnung aus 2024 hat den Betrag neu festgesetzt. -/
theorem frage_kaernten_abgabe : jahresabgabeCent 2026 = some 4300 := by decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Kostet in Kärnten die Abgabe für die Jahresfischerkarte 2027 noch 43 Euro wie 2026?
**Antwort:** Nein, 2027 sind es 47 Euro. Die Abgabe für Gastkarten beträgt 9 Euro für eine Woche und 19 Euro für vier Wochen (Fischerkartenabgabeverordnung 2027). -/
theorem frage_kaernten_abgabe_2027 :
    jahresabgabeCent 2026 = some 4300 ∧ jahresabgabeCent 2027 = some 4700 ∧ gastabgabeCent .eineWoche 2027 = some 900 ∧
    gastabgabeCent .vierWochen 2027 = some 1900 := by decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Sie hatten 2017, 2018 und 2019 eine Kärntner Jahresfischerkarte und beantragen 2026 wieder eine. Müssen Sie die achtstündige Unterweisung neu machen?
**Antwort:** Nein. Wer in drei der letzten zehn Jahre eine Kärntner Karte hatte, hat den Nachweis erbracht. Ihre Verlässlichkeit und mögliche Verweigerungsgründe werden eigens geprüft. -/
theorem frage_kaernten_drei_jahre :
    eignung { AustrianLawLean.KtnFischG.musterNachweis with kaerntnerJahre := [2017, 2018, 2019] } ⟨2026, 5, 1⟩ = ja := by
  decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Ihre drei Kärntner Jahreskarten stammen aus 2016, 2017 und 2018, und Sie beantragen 2026 eine neue. Reicht das als Nachweis?
**Antwort:** Offen. Das Jahr 2016 liegt nur zum Teil in den letzten zehn Jahren, und das Gesetz sagt nicht, wie ein angebrochenes Jahr zählt. Ebenso offen ist, ob nach früheren Karten überhaupt ein Nachweis nötig ist. -/
theorem frage_kaernten_randjahr : litB [2016, 2017, 2018] 2026 = offen := by decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Sie wurden wegen Fischens in der Schonzeit bestraft und haben damit gegen die Weidgerechtigkeit verstoßen. Können Sie in Kärnten trotzdem als verlässlich gelten?
**Antwort:** Nein, solange die Strafe nicht getilgt ist. Nach fünf Jahren ab Rechtskraft gilt sie als getilgt. Ob sie dann noch zählt, ist offen. -/
theorem frage_kaernten_bestraft :
    keinesfallsVerlaesslich { AustrianLawLean.KtnFischG.musterVorleben with bestraftGegenWeidgerechtigkeit := true } = ja ∧
    keinesfallsVerlaesslich { AustrianLawLean.KtnFischG.musterVorleben with
      bestraftGegenWeidgerechtigkeit := true, verwaltungsstrafeGetilgt := true } = offen := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgFischG in
/-- **Frage:** Ihre Salzburger Tageskarte beginnt heute um 18 Uhr. Gilt sie morgen um 17 Uhr noch?
**Antwort:** Ja. Die Tageskarte gilt 24 Stunden ab Geltungsbeginn. Die Karte für Angelteiche gilt dagegen nur für den Kalendertag. -/
theorem frage_salzburg_tageskarte :
    tageskarteGueltig 1080 2460 = true ∧ teichkarteGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = nein := by
  decide

open AustrianLawLean.SbgFischG in
/-- **Frage:** Ihr Sohn ist 11. Darf er die Salzburger Fischerprüfung ablegen und gleich eine Gastfischerkarte bekommen?
**Antwort:** Nein, nicht beides. Die Prüfung darf er schon ab dem 11. Geburtstag ablegen. Die Gastfischerkarte bekommt er erst ab 12. -/
theorem frage_salzburg_elf :
    pruefungsalterErfuellt ⟨2015, 5, 15⟩ ⟨2026, 5, 15⟩ = true ∧
    gastAlterErfuellt ⟨2015, 5, 15⟩ ⟨2026, 5, 15⟩ = false := by
  decide

open AustrianLawLean.SbgFischG in
/-- **Frage:** Ihre Salzburger Jahresfischerkarte wurde entzogen. Kann die Entziehung schon nach einem Jahr enden?
**Antwort:** Nein. Sie muss mindestens zwei Kalenderjahre dauern. Wie lange sie dauert, legt die Behörde fest. -/
theorem frage_salzburg_entziehung : entziehungsdauerAusreichend 1 = nein := by decide

end AustrianLawLean.Fragen.FischereiVertiefung
