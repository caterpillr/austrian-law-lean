import AustrianLawLean.KliBG.Anspruch
import AustrianLawLean.KliBG.Hoehe
import AustrianLawLean.WHKZG.Zuschuss
import AustrianLawLean.GebBremseG.Zuschuss

/-!
# Fragen: Teuerungszuschüsse des Bundes 2022 bis 2024

Beispielfragen an die Module von `KliBG` (Klimabonus), `WHKZG` (Wohn- und Heizkostenzuschuss) und
`GebBremseG` (Gebührenbremse). Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den
Eingaben, die im Modell angegeben sind. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Teuerungszuschuesse

/-! ## Klimabonus -/

open AustrianLawLean.KliBG.Hoehe in
/-- **Frage:** Bekommt eine erwachsene Person mit Hauptwohnsitz in Kategorie 2 für das Jahr 2024 mehr als
190 Euro Klimabonus?
    **Antwort:** Ja, 192,85 Euro (145 Euro Sockelbetrag und 33 Prozent davon als Regionalausgleich). -/
theorem frage_klimabonus_kategorie2 :
    auszahlung2024 (erwachsen .kat2) > euro 190 := by decide

open AustrianLawLean.KliBG.Hoehe in
/-- **Frage:** Bekommt eine 17-jährige Person in Kategorie 4 für das Jahr 2024 den vollen Betrag von 290 Euro?
    **Antwort:** Nein, sie bekommt 145 Euro: Sockelbetrag und Regionalausgleich werden für Minderjährige je
    halbiert. Ausnahme ist nur die Mobilitätseinschränkung nach § 3 Abs 3. -/
theorem frage_klimabonus_minderjaehrig_halbiert :
    auszahlung2024 (minderjaehrig17 .kat4) = euro 145 := by decide

open AustrianLawLean.KliBG.Anspruch in
/-- **Frage:** Entsteht ein Anspruch auf den Klimabonus für 2024, wenn der Hauptwohnsitz nur an 182 Tagen
gemeldet war und kein Nachweis nach § 19a Meldegesetz vorliegt?
    **Antwort:** Nein, 183 Tage sind die Grenze; mit 183 Tagen entsteht der Anspruch. -/
theorem frage_klimabonus_182_tage :
    anspruch 2024 { muster with hauptwohnsitzTage := 182 } = false := by decide

open AustrianLawLean.KliBG.Anspruch in
/-- **Frage:** Kann ein nicht ausgezahlter Klimabonus für 2024 noch im Jahr 2028 nachträglich geltend gemacht
werden?
    **Antwort:** Nein, die Geltendmachung ist bis zum 31. Dezember 2027 möglich, danach erlischt der Anspruch. -/
theorem frage_klimabonus_2028 :
    geltendmachungMoeglich 2024 2028 = false := by decide

/-! ## Wohn- und Heizkostenzuschuss -/

open AustrianLawLean.WHKZG.Zuschuss in
/-- **Frage:** Erhält Wien vom Zweckzuschuss des Bundes von 450 Millionen Euro (2023) mehr als 96 Millionen Euro?
    **Antwort:** Ja, 96 588 000 Euro (21,464 Prozent nach § 2). -/
theorem frage_heizkostenzuschuss_wien :
    zuschuss 450000000 .wien > 96000000 := by decide

open AustrianLawLean.WHKZG.Zuschuss in
/-- **Frage:** Bekommt ein Land die Mittel auch dann, wenn es Mindestsicherungsbezieher vom Zuschuss
ausschließt?
    **Antwort:** Nein, nach § 1 Abs 3 gilt der Zweckzuschuss nur unter beiden Voraussetzungen, und der
    Ausschluss der Bezieher ist eine davon. -/
theorem frage_heizkostenzuschuss_ausschluss :
    zweckzuschussZulaessig ⟨false, true⟩ = false := by decide

/-! ## Gebührenbremse -/

open AustrianLawLean.GebBremseG.Zuschuss in
/-- **Frage:** Bleiben bei gleichen Volkszahlen aller neun Länder von den 150 Millionen Euro der
Gebührenbremse etwas übrig?
    **Antwort:** Ja, sechs Euro, weil die ganzzahlige Teilung 149 999 994 Euro ergibt. Das Gesetz sagt nicht,
    wer diesen Rest bekommt. -/
theorem frage_gebuehrenbremse_rest :
    summe (anteil (fun _ => 1)) = 149999994 := by decide

end AustrianLawLean.Fragen.Teuerungszuschuesse
