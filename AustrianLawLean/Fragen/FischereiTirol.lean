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

/-- **Frage:** Ich hatte 2025 eine Tiroler Fischerkarte und fische am 2. Jänner 2026 in Tirol, bevor ich den neuen Mitgliedsbeitrag
eingezahlt habe. Gilt die alte Karte noch? **Antwort:** Nein. Die Karte des abgelaufenen Jahres gilt für das neue erst ab der
Einzahlung des Beitrags, wenn dieser bis 30. April einlangt (§ 15 Abs 2). -/
theorem frage_tirol_karte_vor_einzahlung :
    verlaengertGueltig musterVerlaengerung ⟨2026, 1, 2⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ich habe nur eine Gastfischerkarte. Kann ich in Tirol eine Jahreslizenz bekommen? **Antwort:** Nein. Jahreslizenzen
dürfen nur Personen mit gültiger Tiroler Fischerkarte erteilt werden (§ 30 Abs 2); eine Tageslizenz ist mit der Gastkarte möglich
(Abs 3). -/
theorem frage_tirol_jahreslizenz_gast : lizenzAn .jahr .gast = false ∧ lizenzAn .tag .gast = true := by
  decide

/-- **Frage:** In meinem Tiroler Revier sind 10 Fanglizenzeinheiten festgelegt, ich fische selbst, eine Jahres- und vier Tageslizenzen sind
vergeben. Darf ich noch eine Tageslizenz erteilen? **Antwort:** Nein. Die Tageslizenz zählt zwei Einheiten und mein eigenes
Fischen wie eine Jahreslizenz (§ 30 Abs 1), das sind schon 10. -/
theorem frage_tirol_lizenzeinheiten : erteilbar .tag 10 1 4 true = false := by
  decide

/-- **Frage:** Ich habe in Tirol am 2. März 2026 das Aussetzen einer anzeigepflichtigen Art vollständig angezeigt und nichts gehört. Darf
ich im April aussetzen? **Antwort:** Ja, § 21 steht nicht mehr entgegen: Nach vier Wochen ohne Untersagung darf ausgesetzt werden (Abs 2),
sofern die Art nicht invasiv ist und die Fische das Brittelmaß nicht erreicht haben (Abs 4 und 6). Angenommen ist, dass Sie im
Revier fischereiausübungsberechtigt sind und kein Bescheid nach § 23 entgegensteht; andere Gesetze prüft das Modell nicht. -/
theorem frage_tirol_besatz_schweigen : aussetzenErlaubt musterBesatz ⟨2026, 4, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Darf ich in Tirol ohne Bewilligung mit elektrischem Strom abfischen, wenn die Beauftragten des Revierausschusses das am selben
Tag anzeigen? **Antwort:** Nein. Ohne Bewilligung geht es nur, wenn das Vorhaben der Behörde spätestens am Vortag angezeigt wird
(§ 33 Abs 7). -/
theorem frage_tirol_elektro_ohne_vortag :
    weidgerecht { musterFang with mittel := .elektrofischen, ausschussAbfischung := true } = .verboten ∧
    vortagsAnzeige ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ = false := by
  decide

/-- **Frage:** Meine Tochter ist 13 und möchte in einem Tiroler Angelteich fischen; ich bin erwachsen und bleibe dabei. Darf sie?
**Antwort:** Ja. Jüngere dürfen mit einer Begleitperson fischen, die das 14. Lebensjahr vollendet hat (§ 35 Abs 4). Der Betreiber
oder dessen Beauftragter mit gültiger Fischerkarte muss während der Betriebszeiten anwesend sein (Abs 3); das prüft diese Frage
nicht. -/
theorem frage_tirol_angelteich_kind :
    teichfischenErlaubt { musterKind with begleitung := some ⟨1985, 1, 1⟩ } ⟨2026, 3, 1⟩ = some true := by
  decide +kernel

/-- **Frage:** Ich züchte in Tirol 100 kg Forellen im Jahr. Brauche ich eine Bewilligung? **Antwort:** Nein. Erst bei mehr als 100 kg
jährlich; bis dahin genügt die Anzeige (§ 34 Abs 1). Mit der Zucht darf man dann erst beginnen, wenn die Behörde zugestimmt oder
binnen acht Wochen nicht untersagt hat (Abs 10). Gemeint ist nur die Bewilligung nach dem Fischereigesetz; ob andere Gesetze (etwa
das Wasserrecht) eine verlangen, prüft das Modell nicht. -/
theorem frage_tirol_forellen_hundert : zuchtZulassung 100 = .anzeige := by
  decide

/-- **Frage:** Ich bin EU-Bürger ohne österreichische Staatsbürgerschaft. Kann ich Fischereiaufsichtsorgan in Tirol werden?
**Antwort:** Nein, nach dem Wortlaut verlangt § 39 Abs 2 lit b die österreichische Staatsbürgerschaft. Ob Unionsrecht etwas anderes
gebietet, prüft das Modell nicht. -/
theorem frage_tirol_aufsicht_staatsbuergerschaft :
    aufsichtVoraussetzungen { musterOrgan with oesterreicher := false } ⟨2026, 6, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Bei der ordnungsgemäß bekanntgemachten Bezirksversammlung des Tiroler Fischereiverbandes sind nur 3 von 100 Mitgliedern da, eine Stunde nach Beginn. Sind sie beschlussfähig?
**Antwort:** Offen. Nur wenn die Einladung ausdrücklich darauf hingewiesen hat, ist die Versammlung ab einer Viertelstunde nach
Beginn unabhängig von der Zahl beschlussfähig (§ 51 Abs 5); das sagt die Frage nicht. -/
theorem frage_tirol_quorum_viertelstunde :
    versammlungBeschlussfaehig true 3 100 60 true = true ∧ versammlungBeschlussfaehig true 3 100 60 false = false := by
  decide

end AustrianLawLean.Fragen.FischereiTirol
