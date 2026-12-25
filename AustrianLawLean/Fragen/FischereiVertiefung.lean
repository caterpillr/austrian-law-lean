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
/-- **Frage:** Ich habe in Tirol eine Gastfischerkarte, die ab 1. Juni 2026 gilt. Darf ich damit auch am 15. Juni noch
fischen? **Antwort:** Nein. Nach § 31 Abs 5 gilt sie 14 Tage, beginnend mit dem bezeichneten Tag; der letzte Tag ist der
14. Juni. (Die Fanglizenz nach § 28 Abs 1 braucht es zusätzlich.) -/
theorem frage_tirol_gastkarte_fuenfzehnter_tag :
    gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ true = some true ∧
    gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ true = some false := by
  decide +kernel

open AustrianLawLean.TirFischG in
/-- **Frage:** Meine Tochter ist 9 und soll in Tirol an einem Fischwasser (kein Angelteich) ohne eigene Fischerkarte mit mir fischen. Geht das? **Antwort:** Ja,
wenn der Fischereiausübungsberechtigte schriftlich zustimmt und ich selbst rechtmäßig fische (§ 28 Abs 2 lit a); ich bin als
Begleitperson für die Weidgerechtigkeit mitverantwortlich. Ohne schriftliche Zustimmung: Nein. Im Angelteich gilt § 35
Abs 4. -/
theorem frage_tirol_kind_begleitet :
    begleitfischen ⟨2017, 3, 1⟩ ⟨2026, 6, 1⟩ nein true true = ja ∧
    begleitfischen ⟨2017, 3, 1⟩ ⟨2026, 6, 1⟩ nein false true = nein := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KtnFischG in
/-- **Frage:** Kostet die Kärntner Jahresfischerkartenabgabe 2026 noch die 39 Euro aus dem Gesetz? **Antwort:** Nein, in
Kärnten sind es 43 Euro: Die Kärntner Fischerkartenabgabeverordnung 2024 hat den Betrag neu festgesetzt (Stand 25. Dezember 2026). -/
theorem frage_kaernten_abgabe : jahresabgabeCent 2026 = some 4300 := by decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Ich habe 2017, 2018 und 2019 eine Kärntner Jahresfischerkarte gehabt und beantrage 2026 wieder eine. Muss ich
die achtstündige Unterweisung neu machen? **Antwort:** Nein, der Nachweis gilt nach § 26 Abs 5 lit b als erbracht, wenn man
in drei der letzten zehn Jahre eine Kärntner Karte hatte. Die Verlässlichkeit (§ 26 Abs 3) und die Verweigerungsgründe (§ 27)
sind eigens zu prüfen. -/
theorem frage_kaernten_drei_jahre :
    eignung { AustrianLawLean.KtnFischG.musterNachweis with kaerntnerJahre := [2017, 2018, 2019] } ⟨2026, 5, 1⟩ = ja := by
  decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Reicht es, wenn die drei Jahre 2016, 2017 und 2018 waren und ich 2026 in Kärnten beantrage? **Antwort:** Offen. Das Jahr
2016 liegt nur zum Teil in den letzten zehn Jahren vor der Antragstellung; das Gesetz sagt nicht, wie ein angebrochenes Jahr
zählt. Ob nach früheren Karten überhaupt ein Nachweis verlangt ist (Abs 4: ‚erstmalige Antragstellung‘), ist ebenfalls
offen. -/
theorem frage_kaernten_randjahr : litB [2016, 2017, 2018] 2026 = offen := by decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Ich wurde wegen Fischens in der Schonzeit bestraft und habe damit gegen die Weidgerechtigkeit verstoßen. Kann
ich in Kärnten trotzdem als verlässlich gelten? **Antwort:** Nein, nach § 26 Abs 3 lit b ist man dann „keinesfalls“
verlässlich, solange die Strafe nicht getilgt ist. Nach fünf Jahren ab Rechtskraft gilt sie als getilgt (§ 55 Abs 1
VStG); ob sie dann noch zählt, ist offen. -/
theorem frage_kaernten_bestraft :
    keinesfallsVerlaesslich { AustrianLawLean.KtnFischG.musterVorleben with bestraftGegenWeidgerechtigkeit := true } = ja := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgFischG in
/-- **Frage:** Meine Salzburger Tageskarte beginnt heute um 18 Uhr. Gilt sie morgen um 17 Uhr noch? **Antwort:** Ja, die
Tageskarte gilt 24 Stunden ab Geltungsbeginn (§ 16 Abs 1 Z 2). Anders die Karte für Angelteiche: Sie gilt nur für den
Kalendertag. -/
theorem frage_salzburg_tageskarte :
    tageskarteGueltig 1080 2460 = true ∧ teichkarteGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = nein := by
  decide

open AustrianLawLean.SbgFischG in
/-- **Frage:** Mein Sohn ist 11. Darf er die Salzburger Fischerprüfung ablegen und gleich eine Gastfischerkarte bekommen?
**Antwort:** Nein, die Prüfung darf er ab dem 11. Geburtstag ablegen (§ 18 Abs 4), eine Gastfischerkarte bekommt man erst ab
dem 12. (§ 16 Abs 5). -/
theorem frage_salzburg_elf :
    pruefungsalterErfuellt ⟨2015, 5, 15⟩ ⟨2026, 5, 15⟩ = true ∧
    gastAlterErfuellt ⟨2015, 5, 15⟩ ⟨2026, 5, 15⟩ = false := by
  decide

open AustrianLawLean.SbgFischG in
/-- **Frage:** Meine Salzburger Jahresfischerkarte wurde entzogen. Bekomme ich schon nach einem Jahr eine neue?
**Antwort:** Nein, die Entziehung darf zwei Kalenderjahre nicht unterschreiten (§ 20 Abs 1); wie lange sie dauert, legt die
Behörde fest. -/
theorem frage_salzburg_entziehung : entziehungsdauerAusreichend 1 = nein := by decide

end AustrianLawLean.Fragen.FischereiVertiefung
