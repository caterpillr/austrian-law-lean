import AustrianLawLean.BVG.VolksanwaltschaftOrganisationAllaussagen

/-!
# Fragen: Volksanwaltschaft (Allaussagen)

Beispielfragen zu `BVG/VolksanwaltschaftOrganisationAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VolksanwaltschaftAllaussagen

open AustrianLawLean.BVG.VolksanwaltschaftOrganisation in
/-- **Frage:** Der Hauptausschuss des Nationalrates hat 31 Mitglieder. Ist der Gesamtvorschlag für die Volksanwaltschaft bei 15 Anwesenden beschlussfähig?
    **Antwort:** Nein: Mindestens die Hälfte der Mitglieder muss anwesend sein (Art 148g Abs 2 Satz 2 B-VG), bei 31 Mitgliedern also 16 (aufgerundet); bei 30
    Mitgliedern genügen 15. Allgemein ist es bei höchstens allen Mitgliedern genau ab `(n + 1) / 2` Anwesenden so (`beschlussfaehig_gdw`). -/
theorem frage_hauptausschuss_31 :
    gesamtvorschlagBeschlussfaehig 31 15 = false ∧ gesamtvorschlagBeschlussfaehig 31 16 = true ∧
    gesamtvorschlagBeschlussfaehig 30 15 = true := by
  decide

open AustrianLawLean.BVG.VolksanwaltschaftOrganisation in
/-- **Frage:** Kann dieselbe Person zwei Jahre hintereinander den Vorsitz der Volksanwaltschaft haben?
    **Antwort:** Innerhalb einer Funktionsperiode nein, im Modell; über den Wechsel der Periode sagt der Satz nichts (Annahme: drei Mitglieder und unveränderte Reihenfolge nach Art 148g Abs 3 B-VG; der Rang steht für das Mitglied): Der Vorsitz wechselt jedes Jahr, in drei
    Jahren kommt jeder der drei Ränge einmal dran (`vorsitz_wechselt_jaehrlich`, `vorsitz_drei_jahre_verschieden`). -/
theorem frage_vorsitz_zwei_jahre :
    vorsitzRang 0 ≠ vorsitzRang 1 ∧ vorsitzRang 1 ≠ vorsitzRang 2 ∧ vorsitzRang 2 ≠ vorsitzRang 3 := by
  decide

open AustrianLawLean.BVG.VolksanwaltschaftOrganisation in
/-- **Frage:** Ein Mitglied scheidet vorzeitig aus, eine Ersatzperson wird neu gewählt. Beginnt dadurch eine neue Periode von sechs Jahren?
    **Antwort:** Nein: Die Neuwahl gilt für den Rest der Funktionsperiode (Art 148g Abs 4 Satz 2 B-VG). Liegt der Neuwahltag nicht nach dem Jahrestag des Beginns, ergeben Neuwahltag und Restdauer genau diesen Jahrestag, gleich wann in der Periode gewählt wird (`neuwahl_verlaengert_nicht`, ausgewiesen: entfaltet `restdauerTage`). Beispiel: Beginn 24. 10. 2024, Neuwahl am 24. 10. 2027: 1096 Tage Rest. -/
theorem frage_neuwahl_rest :
    restdauerTage ⟨2024, 10, 24⟩ ⟨2027, 10, 24⟩ = 1096 := by
  decide +kernel

end AustrianLawLean.Fragen.VolksanwaltschaftAllaussagen
