import AustrianLawLean.BPraesWG.Wahlwerbung
import AustrianLawLean.BPraesWG.Kosten
import AustrianLawLean.BPraesWG.Unterstuetzung
import AustrianLawLean.BPraesWG.Stimmabgabe

/-!
# Fragen: Bundespräsidentenwahl, Unterstützen, Wählen und Spenden

Beispielfragen an `BPraesWG/Unterstuetzung.lean`, `BPraesWG/Stimmabgabe.lean`, `BPraesWG/Wahlwerbung.lean` und
`BPraesWG/Kosten.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BPraesStimmabgabe

open AustrianLawLean.Grundlagen.Wertung

/-! ## Unterstützen -/

open BPraesWG.Unterstuetzung in
/-- **Frage:** Können Sie in Österreich schon vor dem Stichtag für eine Kandidatur zum Bundespräsidenten unterschreiben?
    **Antwort:** Ja. In Österreich können Sie ab der Ausschreibung vor der Gemeinde unterschreiben. Bestätigt wird erst
    ab dem Stichtag. -/
theorem bpraes_frage_vor_dem_stichtag :
    unterschreibenAm ⟨2028, 2, 1⟩ ⟨2028, 2, 10⟩ = .ja ∧ bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 10⟩ musterInland = some false ∧
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 22⟩ musterInland = some true := by
  decide

open BPraesWG.Unterstuetzung in
/-- **Frage:** Können Sie Ihre Unterstützungserklärung zur Bundespräsidentenwahl in Österreich per Post an die Gemeinde
    schicken?
    **Antwort:** Nein. In Österreich müssen Sie persönlich zur Gemeinde kommen und dort unterschreiben. Wer im Ausland
    lebt, geht persönlich zur österreichischen Vertretung. -/
theorem bpraes_frage_per_post :
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with persoenlich := false } = some false ∧
    auslandZaehlt { musterAusland with persoenlich := false } = .nein := by
  decide

open BPraesWG.Unterstuetzung in
/-- **Frage:** Dürfen Sie in Österreich zwei Kandidaturen für das Amt des Bundespräsidenten unterstützen?
    **Antwort:** Nein. In Österreich gibt es je Person und Wahl nur eine Bestätigung. -/
theorem bpraes_frage_zwei_unterstuetzen :
    bestaetigung ⟨2028, 2, 22⟩ ⟨2028, 2, 23⟩ { musterInland with schonBestaetigt := true } = some false ∧
    gezaehlt [7, 7] = 1 := by
  decide

/-! ## Im Wahllokal -/

open BPraesWG.Stimmabgabe in
/-- **Frage:** Sie haben bei der Bundespräsidentenwahl in Österreich keinen Ausweis und keine Wahlkarte dabei, die
    Wahlbehörde kennt Sie aber. Dürfen Sie wählen?
    **Antwort:** Ja. In Österreich genügt es, wenn die Mehrheit der Wahlbehörde Sie persönlich kennt und niemand
    Einspruch erhebt. -/
theorem bpraes_frage_ohne_ausweis :
    ausgewiesen ⟨false, true, false, false⟩ = .ja ∧ ausgewiesen ⟨false, false, false, false⟩ = .nein := by
  decide

open BPraesWG.Stimmabgabe in
/-- **Frage:** Sie haben sich bei der Bundespräsidentenwahl in Österreich auf dem Stimmzettel verschrieben. Bekommen Sie
    einen neuen?
    **Antwort:** Ja. In Österreich bekommen Sie auf Ihr Verlangen einen neuen. -/
theorem bpraes_frage_verschrieben : ersatzStimmzettel true true 0 = .ja := by
  decide

open BPraesWG.Stimmabgabe in
/-- **Frage:** Sie kommen in Österreich mit der Wahlkarte ins Wahllokal, haben aber den Stimmzettel zu Hause gelassen.
    Bekommen Sie einen neuen?
    **Antwort:** Ja. In Österreich bekommen Sie bei der Bundespräsidentenwahl dann einen neuen. -/
theorem bpraes_frage_stimmzettel_vergessen :
    (ausgabe ⟨2028, 4, 23⟩ true false true).map (·.neuerStimmzettel) = some true := by
  decide

/-! ## Spenden und Kosten -/

open BPraesWG.Wahlwerbung in
/-- **Frage:** Sie kandidieren 2028 in Österreich als Bundespräsidentin, mit Stichtag 22. Februar und Wahltag 23. April.
    Dürfen Sie am 1. März eine anonyme Spende von 200 Euro annehmen?
    **Antwort:** Nein. In Österreich sind vom Stichtag bis zur Wahl anonyme Spenden über 150 Euro verboten. Bei der Wahl
    2022 lag die Grenze noch bei 1 000 Euro. -/
theorem bpraes_frage_anonyme_spende :
    annahmeVerboten beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ { musterSpende 20000 with anonymerSpender := true } =
      some .ja ∧
    annahmeVerboten ⟨2022, 8, 9⟩ ⟨2022, 10, 9⟩ ⟨2022, 9, 1⟩ { musterSpende 20000 with anonymerSpender := true } =
      some .nein := by
  decide

open BPraesWG.Wahlwerbung in
/-- **Frage:** Sie kandidieren 2028 in Österreich als Bundespräsidentin, mit Stichtag 22. Februar und Wahltag 23. April.
    Müssen Sie eine Spende von 600 Euro vom 1. März mit Namen und Anschrift ausweisen?
    **Antwort:** Ja. Schon diese eine Spende liegt in Österreich über 500 Euro. Weitere Spenden derselben Person zählen
    dazu. -/
theorem bpraes_frage_ausweisen_600 : ausweispflichtig beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ 60000 = some .ja ∧
    ∀ weitere, ausweispflichtig beispielStichtag beispielWahltag ⟨2028, 3, 1⟩ (60000 + weitere) = some .ja := by
  refine ⟨by decide, fun x => ?_⟩
  have h : 50000 < 60000 + x := by omega
  simp [ausweispflichtig, schwellen, beispielStichtag, beispielWahltag, nachAbs8, imZeitraum, schwellenNeu, h,
    AustrianLawLean.Grundlagen.Datum.lt, Wertung.ofBool]

open BPraesWG.Kosten in
/-- **Frage:** Sie führen eine Gemeinde in Österreich mit 4 000 Wahlberechtigten. Bekommt sie für die
    Bundespräsidentenwahl 2028 ohne zweiten Wahlgang 6 680 Euro?
    **Antwort:** Ja, nach den heutigen Sätzen. Der Bund zahlt in Österreich dafür 1,67 Euro je Wahlberechtigtem. Ändert
    sich der Verbraucherpreisindex um mehr als zehn Prozent, ändert sich der Satz. -/
theorem bpraes_frage_gemeinde_entschaedigung : entschaedigung ⟨2028, 4, 23⟩ false 4000 = some 668000
    ∧ neuerSatz 167 1000 1101 = some 184 ∧ neuerSatz 167 1000 899 = some 150 ∧ neuerSatz 167 1000 1100 = some 167 := by
  decide

end AustrianLawLean.Fragen.BPraesStimmabgabe
