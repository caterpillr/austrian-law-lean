import AustrianLawLean.MedienG.BibliotheksstueckeOnline

/-!
# Fragen: Pflichtexemplare

Beispielfragen an `MedienG/Bibliotheksstuecke` und `MedienG/BibliotheksstueckeOnline`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Pflichtexemplare

open MedienG.Bibliotheksstuecke MedienG.BibliotheksstueckeOnline

/-- **Frage:** Ich gebe mein Buch im Selbstverlag in Wien heraus. Muss ich Exemplare abgeben?
    **Antwort:** Ja, wenn das Buch für einen größeren Kreis bestimmt ist und in Massenherstellung vervielfältigt wird. Sie liefern binnen
    einem Monat ab Verbreitung 2 Stück an die Nationalbibliothek, 1 an die Wienbibliothek und 2 an die Universitätsbibliothek Wien.
    Je 1 Stück bieten Sie der Parlamentsbibliothek und der Bibliothek des Bundeskanzleramts an. Wie und wohin Sie schicken, steht auf der
    Ablieferungsseite der Österreichischen Nationalbibliothek (onb.ac.at, Pflichtablieferung). -/
theorem frage_selbstverlag :
    selbstverlegerIstMedieninhaber true true .ja .ja = .ja ∧
    pflicht musterBuch =
      .pflicht .medieninhaber [(.nationalbibliothek, 2), (.wienbibliothek, 1), (.universitaetWien, 2)] angebote ∧
    fristFuer musterBuch ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = .ende (.am (Grundlagen.Datum.toTag ⟨2027, 2, 15⟩)) := by
  decide

/-- **Frage:** Unser Verein gibt viermal im Jahr eine Zeitung heraus. Muss er sie abgeben?
    **Antwort:** Ja, an die Nationalbibliothek immer. Ist die Zeitung nur ein Hilfsmittel im Vereinsleben, sind es 2 Stück dorthin und sonst
    nichts. Ist sie eine eigene Zeitschrift, liefern Sie 7 Stück an drei Stellen und bieten dem Parlament und dem Bundeskanzleramt an.
    Wie und wohin, steht auf der Ablieferungsseite der Österreichischen Nationalbibliothek (onb.ac.at, Pflichtablieferung). -/
theorem frage_vereinszeitung :
    periodisch true true 4 .ja = .ja ∧
    pflicht { musterBuch with art := .periodischesDruckwerk, klein := some .vereinsOderKulturHilfsmittel, land := .tirol } =
      .pflicht .medieninhaber [(.nationalbibliothek, 2)] [] ∧
    summe (abzuliefern .periodischesDruckwerk .tirol) = 7 := by
  decide

/-- **Frage:** Ich verschicke nur einen kostenlosen Newsletter im Internet. Muss ich etwas abliefern?
    **Antwort:** Nicht von selbst. Erst wenn Ihnen die Österreichische Nationalbibliothek schriftlich schreibt, und nur, wenn er
    mindestens viermal im Jahr kommt, sich an die Allgemeinheit richtet und etwa eine kostenlose Anmeldung verlangt. Ein Newsletter,
    der nur als Hilfsmittel im Verein oder Betrieb dient, fällt nicht darunter. Wie Sie abliefern, klären Sie mit der
    Nationalbibliothek. -/
theorem frage_newsletter :
    ablieferung musterNewsletter = .erstMitAufforderung ∧
    ablieferung aufgeforderterNewsletter = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with typ := .wiederkehrend 2 .ja } = .keine ∧
    ablieferung { aufgeforderterNewsletter with anDieAllgemeinheit := .nein } = .keine ∧
    ablieferung { aufgeforderterNewsletter with hilfsmittel := .ja } = .keine := by
  decide

/-- **Frage:** Mein Bildband kostet 200 Euro. Bekomme ich für die Pflichtexemplare etwas?
    **Antwort:** Die Stelle zahlt die Hälfte des Ladenpreises, also 100 Euro je Stück, wenn sie das Stück nicht binnen sechs Wochen
    zurückstellt. Die Grenze sind 145 Euro Ladenpreis. Bei 145 Euro oder weniger bekommen Sie nichts. Ihr Ansprechpartner ist die
    Stelle, an die Sie geliefert haben. -/
theorem frage_teures_buch :
    verguetung .druckwerk false 20000 0 false = .haelfte 20000 ∧ verguetung .druckwerk false 20000 0 true = .keine ∧
    verguetung .druckwerk false 14500 0 false = .keine := by
  decide

end AustrianLawLean.Fragen.Pflichtexemplare
