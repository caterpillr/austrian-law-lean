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
    Je 1 Stück bieten Sie der Parlamentsbibliothek und der Bibliothek des Bundeskanzleramts an. -/
theorem frage_selbstverlag :
    selbstverlegerIstMedieninhaber true true .ja .ja = .ja ∧
    pflicht musterBuch =
      .pflicht .medieninhaber [(.nationalbibliothek, 2), (.wienbibliothek, 1), (.universitaetWien, 2)] angebote := by
  decide

/-- **Frage:** Unser Verein gibt viermal im Jahr eine Zeitung heraus. Muss er sie abgeben?
    **Antwort:** Ja, an die Nationalbibliothek immer. Ist die Zeitung nur ein Hilfsmittel im Vereinsleben, sind es 2 Stück dorthin und sonst
    nichts. Ist sie eine eigene Zeitschrift, liefern Sie 7 Stück an drei Stellen und bieten dem Parlament und dem Bundeskanzleramt an. -/
theorem frage_vereinszeitung :
    periodisch true true 4 .ja = .ja ∧
    pflicht { musterBuch with art := .periodischesDruckwerk, klein := some .vereinsOderKulturHilfsmittel, land := .tirol } =
      .pflicht .medieninhaber [(.nationalbibliothek, 2)] [] ∧
    summe (abzuliefern .periodischesDruckwerk .tirol) = 7 := by
  decide

/-- **Frage:** Ich verschicke nur einen kostenlosen Newsletter im Internet. Muss ich etwas abliefern?
    **Antwort:** Nicht von selbst. Die Pflicht entsteht erst, wenn Ihnen die Nationalbibliothek schriftlich schreibt und das Gesetz sie
    erlaubt, etwa bei kostenloser Anmeldung. Ohne meinungsbildenden Inhalt oder bei überwiegend Ton und Video liefern Sie nichts. -/
theorem frage_newsletter :
    ablieferung musterNewsletter = .erstMitAufforderung ∧
    ablieferung { musterNewsletter with aufgefordert := true } = .pflicht ∧
    ablieferung { musterNewsletter with ohneMeinungsbildung := true, aufgefordert := true } = .keine ∧
    ablieferung { musterNewsletter with ueberwiegendTonOderBild := true, aufgefordert := true } = .keine := by
  decide

/-- **Frage:** Mein Bildband kostet 200 Euro. Bekomme ich für die Pflichtexemplare etwas?
    **Antwort:** Die Stelle zahlt die Hälfte des Ladenpreises, also 100 Euro je Stück, wenn sie das Stück nicht binnen sechs Wochen
    zurückstellt. Die Grenze sind 145 Euro Ladenpreis. Bei 145 Euro oder weniger bekommen Sie nichts. -/
theorem frage_teures_buch :
    verguetung .druckwerk 20000 0 false = .haelfte 20000 ∧ verguetung .druckwerk 20000 0 true = .keine ∧
    verguetung .druckwerk 14500 0 false = .keine := by
  decide

end AustrianLawLean.Fragen.Pflichtexemplare
