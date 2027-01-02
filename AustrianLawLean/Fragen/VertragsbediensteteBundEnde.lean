import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.VBG.Aufloesung
import AustrianLawLean.VBG.Ausbildungskosten
import AustrianLawLean.VBG.Abfertigung
import AustrianLawLean.VBG.Verwaltungspraktikum

/-!
# Fragen: Vertragsbedienstete des Bundes (Kündigung, Entlassung, Abfertigung, Ausbildungskosten, Praktikum)

Beispielfragen an die Module `VBG.Beendigung`, `VBG.Aufloesung`, `VBG.Ausbildungskosten`, `VBG.Abfertigung` und `VBG.Verwaltungspraktikum`.
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBundEnde

/-! ## Kündigung -/

open AustrianLawLean.VBG.Beendigung in
/-- **Frage:** Ich arbeite seit drei Jahren als Vertragsbedienstete beim Bund in Österreich und will selbst kündigen. Wie lange ist meine
Kündigungsfrist und wann endet sie, wenn die Kündigung am 10. März zugeht?
**Antwort:** Die Frist beträgt zwei Monate und endet mit einem Monatsletzten. Nach der hier verwendeten Lesart endet sie bei Zugang am
10. März 2027 mit Ablauf des 31. Mai 2027. -/
theorem frage_vbgbund_eigenkuendigung :
    kuendigungsfrist 36 = .monate 2 ∧ kuendigungsende ⟨2027, 3, 10⟩ (.monate 2) = ⟨2027, 5, 31⟩ := by
  decide +kernel

open AustrianLawLean.VBG.Aufloesung in
/-- **Frage:** Der Bund in Österreich hat mir gekündigt, und ich möchte mich während der Kündigungsfrist um eine neue Stelle kümmern.
Steht mir dafür freie Zeit zu?
**Antwort:** Ja, auf Ihr Ansuchen mindestens ein Fünftel Ihrer Wochendienstzeit, bei 40 Stunden also mindestens 8 Stunden je Woche. Das gilt
nicht, wenn Sie Anspruch auf eine gesetzliche Pension haben und die Bescheinigung über die vorläufige Krankenversicherung schon ausgestellt ist. -/
theorem frage_vbgbund_sonderurlaub :
    sonderurlaubMindestMinuten true true false false 2400 = some 480 ∧ sonderurlaubMindestMinuten true true true true 2400 = none := by
  decide

/-! ## Entlassung -/

open AustrianLawLean.VBG.Aufloesung in
/-- **Frage:** Ich wurde als Vertragsbediensteter des Bundes in Österreich fristlos entlassen, aber der Grund reicht dafür nicht. Bin ich dann
noch angestellt?
**Antwort:** Das hängt davon ab, ob der genannte Grund wenigstens ein Kündigungsgrund ist. Ist er es, gilt die Entlassung bei einem
unbefristeten Vertrag als Kündigung, sonst ist sie unwirksam. Bei einem befristeten Vertrag ohne vereinbarte Kündigung ist sie unwirksam. -/
theorem frage_vbgbund_entlassung :
    pruefeEntlassung false false false .nein .ja = .giltAlsKuendigung ∧ pruefeEntlassung false false false .nein .nein = .unwirksam ∧
    pruefeEntlassung true false false .nein .ja = .unwirksam := by
  decide

/-! ## Abfertigung -/

open AustrianLawLean.VBG.Abfertigung in
/-- **Frage:** Ich bin seit 1998 beim Bund in Österreich angestellt und kündige selbst. Bekomme ich die alte Abfertigung?
**Antwort:** In der Regel nein. Anders ist es zum Beispiel, wenn Sie wegen einer gesetzlichen Pension kündigen oder innerhalb von sechs
Monaten nach der Geburt Ihres Kindes. -/
theorem frage_vbgbund_abfertigung_selbst :
    system ⟨1998, 4, 1⟩ false false = .abfertigungAlt ∧ anspruch .kuendigungBedienstete selbstkuendigungMuster = false ∧
    anspruch .kuendigungBedienstete { selbstkuendigungMuster with wegenPension := true } = true ∧
    anlassWahrt (.kind ⟨2027, 1, 10⟩ true false true) ⟨2027, 5, 1⟩ false false = true := by
  decide

/-! ## Ausbildungskosten -/

open AustrianLawLean.VBG.Ausbildungskosten in
/-- **Frage:** Der Bund in Österreich hat mir eine Ausbildung um 50 000 Euro bezahlt, und ich kündige ein Jahr nach deren Ende. Muss ich die
Kosten zurückzahlen?
**Antwort:** Ja, zum Teil: Bei einem Referenzbetrag von 3 522,35 Euro sind nach zwölf vollen Monaten drei Viertel, also 37 500 Euro, zu
ersetzen. Das gilt, wenn die 50 000 Euro ohne Grundausbildung, Vertretungskosten und Bezüge gerechnet sind. Nach vier Jahren ist nichts
mehr offen. -/
theorem frage_vbgbund_ausbildungskosten :
    ersatz .kuendigungBedienstete 5000000 0 0 0 352235 12 false = some 3750000 ∧
    ersatz .kuendigungBedienstete 5000000 0 0 0 352235 48 false = some 0 := by
  decide

/-! ## Verwaltungspraktikum -/

open AustrianLawLean.VBG.Verwaltungspraktikum in
/-- **Frage:** Mein Verwaltungspraktikum beim Bund in Österreich ist mit sechs Monaten vereinbart, Vollzeit. Wie viel Freistellung steht mir zu?
**Antwort:** Insgesamt 100 Stunden. In den ersten sechs Monaten wächst der Anspruch je begonnenem Monat, im ersten Monat sind es 17 Stunden. -/
theorem frage_vbgbund_praktikum_freistellung :
    gesamtanspruch 40 6 = 100 ∧ anspruchNach 40 6 1 false = 17 := by
  decide

end AustrianLawLean.Fragen.VertragsbediensteteBundEnde
