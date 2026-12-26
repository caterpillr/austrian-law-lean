import AustrianLawLean.WrGarG.Lage
import AustrianLawLean.WrGarG.Parkeinrichtungen
import AustrianLawLean.WrGarG.Lagerung
import AustrianLawLean.WrGarG.Tankstellen
import AustrianLawLean.WrGarG.AbgabeVerfahren

/-!
# Fragen: Wiener Garagengesetz 2008 (Lage, Parkeinrichtungen, Tankstellen, Ausgleichsabgabe)

Beispielfragen an die Module `WrGarG/Lage`, `WrGarG/Parkeinrichtungen`, `WrGarG/Lagerung`, `WrGarG/Tankstellen` und
`WrGarG/AbgabeVerfahren`. Die Antworten gelten im Modell (siehe Dateikopf der Module), in der heute geltenden Fassung, für
Vorhaben, für die kein bei einer Novelle anhängiges Verfahren läuft. Bestandsschutz für Altbewilligungen (§ 62) und andere
Vorschriften, etwa die Bauordnung für Wien, sind nicht geprüft. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GaragenTechnik

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.WrGarG.Lage in
/-- **Frage:** Sie wollen in Wien im Wohngebiet (Bauklasse I) ein 30 m² großes Carport auf der gärtnerisch zu
gestaltenden seitlichen Abstandsfläche errichten. Erlaubt das die Ausnahme für kleine Anlagen?
**Antwort:** Nein. In Wien reicht die Ausnahme seit 14. Dezember 2023 nur bis 25 m² Nutzfläche. Vorher waren 50 m² möglich. -/
theorem frage_carport_dreissig_quadratmeter :
    ausnahmeAm ⟨2026, 12, 25⟩ false (musterKlein 30 .seitlicheAbstandsflaeche .offen .offen) = some .nein := by decide

open AustrianLawLean.WrGarG.Lage in
/-- **Frage:** Sie bauen in Wien ein Haus mit mehr als zwei Wohnungen, das kein Reihenhaus ist. Durch Ihre Ein- und
Ausfahrten gehen zwei öffentliche Parkplätze verloren. Müssen Sie mindestens sechs Stellplätze schaffen, wenn der Bebauungsplan
nichts anderes festlegt?
**Antwort:** Ja. In Wien sind es dreimal so viele Stellplätze, wie verloren gehen. -/
theorem frage_verlorene_parkplaetze :
    mindestStellplaetze false none 2 = 6 := by decide

open AustrianLawLean.WrGarG.Parkeinrichtungen in
/-- **Frage:** Sie arbeiten in Wien als Ziviltechniker oder Ziviltechnikerin. Dürfen Sie in dieser Funktion die Vorprüfung
eines automatischen Parksystems machen?
**Antwort:** Nein. In Wien macht die Vorprüfung nur, wer Aufzugsprüfer oder Aufzugsprüferin ist. -/
theorem frage_ziviltechniker_vorpruefung :
    darfPruefen .automatisch .vorpruefung .ziviltechnikerOderTechnischesBuero = false := by decide

open AustrianLawLean.WrGarG.Parkeinrichtungen in
/-- **Frage:** Sie tauschen in Wien bei Ihrem Parklift gleichartige Bauteile aus. Brauchen Sie dafür eine neue Anzeige?
**Antwort:** Nein. In Wien ist der Austausch gleichartiger Bauteile von der Anzeige ausgenommen. -/
theorem frage_bauteiltausch :
    (schritte .nichtAutomatisch false true true).anzeige = false ∧
    (schritte .nichtAutomatisch false true false).anzeige = true := by decide

open AustrianLawLean.WrGarG.Lagerung in
/-- **Frage:** Sie betreiben in Wien eine Tankstelle und stellen 50 Liter Heizöl in Kanistern zu 20 Litern in den Keller.
Brauchen Sie dafür einen eigenen Lagerraum?
**Antwort:** Nein. In Wien sind bis 60 Liter in Behältern von höchstens 20 Litern davon ausgenommen. -/
theorem frage_kanister_keller :
    innenNichtAusgeschlossen ⟨50, false, true, 20, false⟩ = .ja := by decide

open AustrianLawLean.WrGarG.Tankstellen in
/-- **Frage:** Müssen Sie in Wien beim Tanken an der Zapfsäule den Motor abstellen?
**Antwort:** Ja. In Wien muss auch die Fremdheizung abgestellt sein. -/
theorem frage_motor_beim_tanken :
    betankungAnforderungErfuellt false true = false ∧ betankungAnforderungErfuellt true false = false := by decide

open AustrianLawLean.WrGarG.AbgabeVerfahren in
/-- **Frage:** Sie bekommen in Wien am 24. November 2026 den Bescheid über die Ausgleichsabgabe für Stellplätze. Ist Ihre
Zahlung am 28. Dezember 2026 noch rechtzeitig?
**Antwort:** Ja. In Wien haben Sie einen Monat Zeit. Weil dieser am 24. Dezember endet, haben Sie bis Montag, den 28. Dezember, Zeit. -/
theorem frage_abgabe_weihnachten :
    entrichtetRechtzeitig ⟨2026, 11, 24⟩ ⟨2026, 11, 24⟩ ⟨2026, 12, 28⟩ = some true := by decide +kernel

open AustrianLawLean.WrGarG.AbgabeVerfahren in
/-- **Frage:** Ihre Wiener Baubewilligung ist am 15. Mai 2026 erloschen. Können Sie die Ausgleichsabgabe am 1. Jänner 2029
noch zurückverlangen?
**Antwort:** Offen. In Wien haben Sie dafür drei Kalenderjahre. Das Gesetz sagt nicht eindeutig, ob 2026 mitzählt. -/
theorem frage_erstattung_frist :
    geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 15⟩ ⟨2029, 1, 1⟩ = some .offen := by decide +kernel

end AustrianLawLean.Fragen.GaragenTechnik
