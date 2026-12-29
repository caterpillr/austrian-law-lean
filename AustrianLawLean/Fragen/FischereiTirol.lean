import AustrianLawLean.TirFischG.Anlagen
import AustrianLawLean.TirFischG.Aufsicht
import AustrianLawLean.TirFischG.Karte
import AustrianLawLean.TirFischG.Lizenz
import AustrianLawLean.TirFischG.Schutz
import AustrianLawLean.TirFischG.Verband

/-!
# Fragen: Fischen in Tirol

Beispielfragen an die Module `TirFischG.Karte`, `TirFischG.Lizenz`, `TirFischG.Schutz`, `TirFischG.Anlagen`, `TirFischG.Aufsicht`
und `TirFischG.Verband`. Die Antworten gelten im Modell (siehe Dateiköpfe der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FischereiTirol

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirFischG

/-- **Frage:** Sie hatten 2025 eine Tiroler Fischerkarte und fischen am 2. Jänner 2026 in Tirol, ohne den neuen Mitgliedsbeitrag
bezahlt zu haben. Gilt die alte Karte noch?
**Antwort:** Nein. Die alte Karte gilt für das neue Jahr erst, wenn Sie den Beitrag bezahlt haben und er bis 30. April
eingelangt ist (§ 15 Abs 2). -/
theorem frage_tirol_karte_vor_einzahlung :
    verlaengertGueltig musterVerlaengerung ⟨2026, 1, 2⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie haben nur eine Gastfischerkarte. Können Sie in Tirol eine Jahreslizenz bekommen?
**Antwort:** Nein. Eine Jahreslizenz bekommt nur, wer eine gültige Tiroler Fischerkarte hat (§ 30 Abs 2). Eine Tageslizenz
ist mit der Gastkarte möglich (Abs 3). -/
theorem frage_tirol_jahreslizenz_gast : lizenzAn .jahr .gast = false ∧ lizenzAn .tag .gast = true := by
  decide

/-- **Frage:** In Ihrem Tiroler Revier sind 10 Fanglizenzeinheiten festgelegt. Sie fischen selbst, und eine Jahres- und vier
Tageslizenzen sind vergeben. Dürfen Sie noch eine Tageslizenz erteilen?
**Antwort:** Nein. Eine Tageslizenz zählt zwei Einheiten, Ihr eigenes Fischen zählt wie eine Jahreslizenz (§ 30 Abs 1). Damit
sind die 10 Einheiten schon vergeben. -/
theorem frage_tirol_lizenzeinheiten : erteilbar .tag 10 1 4 true = false := by
  decide

/-- **Frage:** Sie haben in Tirol am 2. März 2026 das Aussetzen einer anzeigepflichtigen Fischart vollständig angezeigt und nichts
gehört. Dürfen Sie im April aussetzen?
**Antwort:** Ja, nach vier Wochen ohne Untersagung darf ausgesetzt werden (§ 21 Abs 2 Tir. Fischereigesetz). Das gilt nur,
wenn die Art nicht invasiv ist und die Fische das Brittelmaß noch nicht erreicht haben (Abs 4 und 6). Vorausgesetzt ist, dass
Sie im Revier fischen dürfen und kein Bescheid nach § 23 entgegensteht. Andere Gesetze sind damit nicht geprüft. -/
theorem frage_tirol_besatz_schweigen : aussetzenErlaubt musterBesatz ⟨2026, 4, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Dürfen Sie in Tirol ohne Bewilligung mit elektrischem Strom abfischen, wenn die Beauftragten des
Revierausschusses das erst am selben Tag anzeigen?
**Antwort:** Nein. Ohne Bewilligung geht es nur, wenn das Vorhaben der Behörde spätestens am Vortag angezeigt wird (§ 33 Abs 7). -/
theorem frage_tirol_elektro_ohne_vortag :
    weidgerecht { musterFang with mittel := .elektrofischen, ausschussAbfischung := true } = .verboten ∧
    vortagsAnzeige ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ = false := by
  decide

/-- **Frage:** Ihre Tochter ist 13 und möchte in einem Tiroler Angelteich fischen, Sie bleiben dabei. Darf sie?
**Antwort:** Ja. Wer jünger ist, darf mit einer Begleitperson fischen, die mindestens 14 Jahre alt ist (§ 35 Abs 4). Während
der Betriebszeiten muss außerdem der Betreiber oder sein Beauftragter mit gültiger Fischerkarte anwesend sein (Abs 3). -/
theorem frage_tirol_angelteich_kind :
    teichfischenErlaubt { musterKind with begleitung := some ⟨1985, 1, 1⟩ } ⟨2026, 3, 1⟩ = some true := by
  decide +kernel

/-- **Frage:** Sie züchten in Tirol 100 kg Forellen im Jahr. Brauchen Sie eine Bewilligung?
**Antwort:** Nein, eine Bewilligung nach dem Fischereigesetz braucht es erst bei mehr als 100 kg im Jahr. Bis dahin genügt die
Anzeige (§ 34 Abs 1). Beginnen dürfen Sie erst, wenn die Behörde zugestimmt oder binnen acht Wochen nicht untersagt hat
(Abs 10). Ob andere Gesetze, etwa das Wasserrecht, eine Bewilligung verlangen, ist nicht geprüft. -/
theorem frage_tirol_forellen_hundert : zuchtZulassung 100 = .anzeige := by
  decide

/-- **Frage:** Sie sind EU-Bürgerin ohne österreichische Staatsbürgerschaft. Können Sie in Tirol Fischereiaufsichtsorgan werden?
**Antwort:** Nein, nach dem Wortlaut verlangt das Tiroler Fischereigesetz die österreichische Staatsbürgerschaft (§ 39 Abs 2
lit b). Ob das Unionsrecht etwas anderes verlangt, ist nicht geprüft. -/
theorem frage_tirol_aufsicht_staatsbuergerschaft :
    aufsichtVoraussetzungen { musterOrgan with oesterreicher := false } ⟨2026, 6, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Bei der ordnungsgemäß kundgemachten Bezirksversammlung des Tiroler Fischereiverbandes sind eine Stunde nach
Beginn nur 3 von 100 Mitgliedern da. Ist die Versammlung beschlussfähig?
**Antwort:** Offen. Sie ist ab einer Viertelstunde nach Beginn unabhängig von der Zahl beschlussfähig, aber nur, wenn die
Einladung ausdrücklich darauf hingewiesen hat (§ 51 Abs 5). Das geht aus Ihren Angaben nicht hervor. -/
theorem frage_tirol_quorum_viertelstunde :
    versammlungBeschlussfaehig true 3 100 60 true = true ∧ versammlungBeschlussfaehig true 3 100 60 false = false := by
  decide

end AustrianLawLean.Fragen.FischereiTirol
