import AustrianLawLean.SbgFischG.Pacht
import AustrianLawLean.SbgFischG.Bewirtschaftung
import AustrianLawLean.SbgFischG.Verbote
import AustrianLawLean.SbgFischG.Eignung

/-!
# Fragen: Was in Salzburg ab 1. Jänner 2027 neu gilt

Beispielfragen zum Landesgesetzblatt Nr. 133/2026 (Fischereigesetz). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SalzburgNovellen2027

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Salzburg ab 2027 -/

/-- **Frage:** Sie haben seit 2026 eine Salzburger Jahresfischerkarte und die Fischereiumlage für 2026 bezahlt. Dürfen Sie
damit am 1. Jänner 2027 noch fischen?
**Antwort:** Das ist offen, solange Sie die Umlage für 2027 nicht bezahlt haben, denn eine Übergangsregel fehlt. Mit
bezahlter Umlage für 2027 gilt die Karte am 1. Jänner, außer sie ist entzogen oder ungültig. Zahlen Sie also vor dem
Fischen und nehmen Sie bei einer Karte auf Papier die Zahlungsbestätigung mit. Außerdem brauchen Sie die Erlaubnis des
Bewirtschafters (§§ 15, 16 und 19 Salzburger Fischereigesetz). -/
theorem frage_jahreswechsel :
    AustrianLawLean.SbgFischG.jahreskarteGueltig AustrianLawLean.SbgFischG.musterKarte ⟨2027, 1, 1⟩ = some offen ∧
    AustrianLawLean.SbgFischG.jahreskarteGueltig
      { AustrianLawLean.SbgFischG.musterKarte with umlagen := [(2026, ⟨2025, 12, 10⟩), (2027, ⟨2026, 12, 20⟩)] }
      ⟨2027, 1, 1⟩ = some ja := by decide

/-- **Frage:** Sie haben in Salzburg die Fischereiumlage für 2027 bezahlt. Dürfen Sie mit Ihrer Jahresfischerkarte auch noch
am 31. Jänner 2028 fischen, ohne schon für 2028 bezahlt zu haben?
**Antwort:** Ja, ab 2027 gilt die Karte auch im Jänner des Folgejahres, am 1. Februar aber nicht mehr. Die Karte darf nicht
entzogen oder ungültig sein, und zum Fischen brauchen Sie weiter die Erlaubnis des Bewirtschafters (§§ 16 und 19 Salzburger
Fischereigesetz). -/
theorem frage_jaenner :
    AustrianLawLean.SbgFischG.jahreskarteGueltig AustrianLawLean.SbgFischG.musterKarte ⟨2028, 1, 31⟩ = some ja ∧
    AustrianLawLean.SbgFischG.jahreskarteGueltig AustrianLawLean.SbgFischG.musterKarte ⟨2028, 2, 1⟩ = some nein := by decide

/-- **Frage:** Sie pachten in Salzburg ein Fischwasser und brauchen seit dem 2. März 2027 einen Bewirtschafter. Reicht es,
ihn am 31. März 2027 zu bestellen?
**Antwort:** Nein. Sie haben vier Wochen, also bis 30. März 2027 (§ 8 Abs 2 Salzburger Fischereigesetz). -/
theorem frage_bewirtschafter :
    AustrianLawLean.SbgFischG.Pacht.bestellungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = some nein ∧
    AustrianLawLean.SbgFischG.Pacht.bestellungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = some ja := by decide +kernel

/-- **Frage:** Sie wollen in Salzburg im März 2027 einen Mühlbach räumen und sagen dem Bewirtschafter des Fischwassers
drei Wochen vorher nur mündlich Bescheid. Genügt das?
**Antwort:** Nein, ab 2027 müssen Sie ihn schriftlich und nachweislich verständigen (§ 14 Abs 1 Salzburger
Fischereigesetz). -/
theorem frage_salzburgnovellen2027_muendlich :
    AustrianLawLean.SbgFischG.Bewirtschaftung.verstaendigungRechtzeitig2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ false offen ja
      false true = some nein := by decide +kernel

/-- **Frage:** Sie müssen als Bewirtschafter in Salzburg am 7. Juni 2027 zur Vermeidung ernster Schäden mit Strom abfischen.
Dürfen Sie den Landesfischereiverband noch am selben Tag informieren?
**Antwort:** Ja, bei dieser Notabfischung genügt ab 2027 die Information am selben Tag (§ 24 Abs 6 Salzburger
Fischereigesetz). -/
theorem frage_notabfischung :
    AustrianLawLean.SbgFischG.Verbote.spaetestensAmTagSelbst ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ = some ja := by decide

end AustrianLawLean.Fragen.SalzburgNovellen2027
