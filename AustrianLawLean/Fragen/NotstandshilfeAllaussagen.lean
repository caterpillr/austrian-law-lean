import AustrianLawLean.AlVG.NotstandshilfeEinkommenAllaussagen

/-!
# Fragen: Notstandshilfe, Zeitraum, Einkommen und Fortbezug (§§ 35, 36a, 37 AlVG)

Beispielfragen an `AlVG.NotstandshilfeEinkommenAllaussagen` und `AlVG.NotstandshilfeEinkommen`. Die Antworten gelten im Modell (Beträge in Cent, Wertungen
und Tatsachen als Eingaben; siehe die Dateiköpfe dort). Stand 20. 12. 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NotstandshilfeAllaussagen

open AustrianLawLean.AlVG.NotstandshilfeEinkommen
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Die Notstandshilfe soll mir ab 1. 3. 2026 bis einschließlich 28. 2. 2027 gewährt werden. Geht das in einem Zuge?
    **Antwort:** Nein nach der Zählung des Modells: Der Zeitraum darf 52 Wochen nicht übersteigen (§ 35 AlVG); das Modell zählt 364 Tage einschließlich des Beginntags, also bis 27. 2. 2027. Zählt man
    den Beginntag nicht mit, wäre der 28. 2. 2027 der letzte Tag; der Text sagt es nicht (Lesart). Das Modell-Ergebnis gilt für jeden Beginn ab 2000 (`zeitraum_letztes_ende`). Ein kürzerer Zeitraum geht immer. -/
theorem frage_zeitraum_52_wochen :
    gewaehrungszeitraumZulaessig ⟨2026, 3, 1⟩ ⟨2027, 2, 27⟩ = true ∧ gewaehrungszeitraumZulaessig ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = false ∧
    (∀ beginn : Datum, beginn.gueltig = true → 2000 ≤ beginn.jahr →
      gewaehrungszeitraumZulaessig beginn (Datum.plusTage beginn 364) = false) :=
  ⟨by decide +kernel, by decide +kernel, fun b hb h2 => (zeitraum_letztes_ende b hb h2).2⟩

/-- **Frage:** Ich habe den Bezug der Notstandshilfe am 10. 3. 2024 beendet. Am 1. 1. 2030 möchte ich wieder beziehen; ob ich die sonstigen Bedingungen erfülle, ist nicht
    geklärt. Ist das Ergebnis „offen“?
    **Antwort:** Nein, wenn der 10. 3. 2024 der Tag des letzten Bezugs war und keine Zeiträume nach § 15 oder § 81 Abs 10 AlVG die Frist verlängern (Eingabe `0`; sonst kann sie länger laufen, mit 100 Tagen
    etwa bis 18. 6. 2029): Die Frist von fünf Jahren (bis 10. 3. 2029) ist dann abgelaufen, das steht fest und geht den offenen Bedingungen vor (§ 37 AlVG, Feststehend schlägt offen). Für jeden
    Stichtag nach dem Fristende gilt das, gleich wie die Bedingungen ausfallen (`fortbezug_ausserhalb_hat_vorrang`). Innerhalb der Frist wäre es dagegen `offen`. -/
theorem frage_fortbezug_nach_der_frist :
    fortbezug ⟨2024, 3, 10⟩ ⟨2030, 1, 1⟩ 0 .offen = .ausserhalbDerFrist ∧
    fortbezug ⟨2024, 3, 10⟩ ⟨2027, 1, 1⟩ 0 .offen = .offen ∧
    (∀ b s v w, Datum.lt (fristEndeFortbezug b v) s = true → fortbezug b s v w = .ausserhalbDerFrist) :=
  ⟨by decide +kernel, by decide +kernel, fun b s v w h => fortbezug_ausserhalb_hat_vorrang b s v h w⟩

/-- **Frage:** Ich bekomme eine Unfallrente aus der gesetzlichen Unfallversicherung von 1 000 € im Jahr, sie steckt im Einkommen laut Steuerbescheid. Erhöht sie mein Einkommen für die
    Notstandshilfe um 1 000 €?
    **Antwort:** Nein, wenn der Bezug im Einkommen nach § 2 Abs 2 EStG enthalten ist (Annahme des Modells, der Text sagt es nicht): Bezüge aus der gesetzlichen Unfallversorgung sind nur zur Hälfte zu berücksichtigen
    (§ 36a Abs 2 Satz 4 AlVG); das Modell erhöht damit das Einkommen um 500 € (Cent: 50 000), für jeden Betrag um `betrag / 2`, bei ungeradem Centbetrag abgerundet (Lesart: `einkommen_unfall_haelfte_einzeln`). -/
theorem frage_unfallrente_haelfte :
    einkommen { einkommenEStG := 1000000 + 100000, hinzurechnungen := 0, pauschalierungsausgleich := 0, festerSatzBezuege := 0,
                winterfeiertagsverguetung := 0, unfallversorgungBezuege := 100000 } =
    einkommen { einkommenEStG := 1000000, hinzurechnungen := 0, pauschalierungsausgleich := 0, festerSatzBezuege := 0,
                winterfeiertagsverguetung := 0, unfallversorgungBezuege := 0 } + 50000 := by
  decide

end AustrianLawLean.Fragen.NotstandshilfeAllaussagen
