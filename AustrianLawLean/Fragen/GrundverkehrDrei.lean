import AustrianLawLean.SbgGVG.Genehmigung
import AustrianLawLean.StmkGVG.Genehmigung
import AustrianLawLean.VGVG.Genehmigung

/-!
# Fragen: Grundverkehr in Salzburg, der Steiermark und Vorarlberg

Beispielfragen an die Module `SbgGVG/Genehmigung`, `StmkGVG/Genehmigung` und `VGVG/Genehmigung`. Die Antworten gelten im
Modell (siehe Dateikopf der Module); sie sind keine Rechtsauskunft. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundverkehrDrei

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Grundverkehr: Salzburg, Steiermark, Vorarlberg -/

open AustrianLawLean.SbgGVG.Genehmigung in
/-- **Frage:** Ich übertrage meinem Ehemann einen landwirtschaftlichen Acker von 6 000 m² (Salzburg). Brauche ich dafür die
    Zustimmung der Grundverkehrsbehörde?
    **Antwort:** Nein, zwischen Ehegatten (§ 7 Abs 2 Z 1 lit a S.GVG) ist keine Zustimmung nötig. -/
theorem frage_sbg_ehegatten : zustimmungspflicht beispielEhegatten = false := by decide

open AustrianLawLean.SbgGVG.Genehmigung in
/-- **Frage:** Ich verpachte eine Bestandfläche von 5 000 m² ohne Gebäude an einen Fremden (Salzburg). Ist dafür die Zustimmung nötig?
    **Antwort:** Nein. Die Bestandgabe von Nutzungsrechten braucht die Zustimmung erst über 0,5 ha oder bei Gebäuden (§ 7 Abs 1 Z 4). Bei 5 001 m² ist sie nötig. -/
theorem frage_sbg_flaeche : zustimmungspflicht beispielBestandGrenzeUnten = false ∧
    zustimmungspflicht beispielBestandGrenzeOben = true := by decide

open AustrianLawLean.SbgGVG.Genehmigung in
/-- **Frage:** Die Behörde hat über die Zustimmung zu meinem Kauf des Ackers in Salzburg noch nicht entschieden. Ist der Kauf schon wirksam?
    **Antwort:** Offen. Solange die Behörde die Zustimmung nicht erteilt hat, ist das Geschäft weder wirksam noch unwirksam (§ 7 Abs 1). -/
theorem frage_sbg_offen : wirksam beispielEigentum offen = offen := by decide

open AustrianLawLean.StmkGVG.Genehmigung in
/-- Pachtvertrag über 3 Hektar für 21 Jahre (Fragenbeispiel). -/
def pacht21Jahre : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 30000, pachtdauerMonate := 252 }

open AustrianLawLean.StmkGVG.Genehmigung in
/-- **Frage:** Ich verpachte in der Steiermark 3 Hektar Ackerland für 21 Jahre. Brauche ich eine Genehmigung?
    **Antwort:** Ja, bei mehr als 2 ha und mehr als 20 Jahren (§ 5 Abs 1 Z 4 StGVG). -/
theorem frage_stmk_pacht : genehmigungspflichtTatbestand pacht21Jahre = true := by decide

open AustrianLawLean.StmkGVG.Genehmigung in
/-- **Frage:** Ich verpachte in der Steiermark genau 2 Hektar für genau 20 Jahre. Brauche ich eine Genehmigung?
    **Antwort:** Nein. „Mehr als“ heißt, dass genau 20 000 m² und genau 240 Monate die Pflicht nicht auslösen (§ 5 Abs 1 Z 4 StGVG). -/
theorem frage_stmk_pacht_grenze : genehmigungspflichtTatbestand beispielPachtGrenze = false := by decide

open AustrianLawLean.StmkGVG.Genehmigung in
/-- **Frage:** Ich habe in der Steiermark am 10. März 2027 einen Kaufvertrag geschlossen. Reicht ein Antrag am 9. April 2027 noch rechtzeitig?
    **Antwort:** Ja. Der Antrag ist binnen eines Monats zu stellen (§ 7 Abs 1 StGVG); der rechnerische Tag 10. April 2027 fällt auf einen
    Samstag, der Antrag am Freitag ist also rechtzeitig. -/
theorem frage_stmk_antrag : antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 9 } = ja := by
  decide

open AustrianLawLean.VGVG.Genehmigung in
/-- **Frage:** Mein Nachbar, der kein Landwirt ist, kauft einen landwirtschaftlich gewidmeten Acker in Vorarlberg. Braucht er eine
    Genehmigung?
    **Antwort:** Ja, der Verkehr mit land- oder forstwirtschaftlichen Grundstücken braucht sie bei Eigentum und den anderen Rechten
    des § 4 Abs 1 VGVG. -/
theorem frage_vbg_nachbar : genehmigungspflichtLandwirt true = true := by decide

open AustrianLawLean.VGVG.Genehmigung in
/-- **Frage:** Eine Person ohne österreichische Staatsbürgerschaft will in Vorarlberg eine Wohnung zum eigenen Wohnbedarf mieten.
    Braucht sie eine Genehmigung?
    **Antwort:** Nein, das Bestandrecht an Räumlichkeiten für den ständigen ganzjährigen Wohnbedarf ist nach § 7 Abs 1 lit c ausgenommen. -/
theorem frage_vbg_wohnbedarf : auslaenderPflicht wohnungMiete = false := by decide

open AustrianLawLean.VGVG.Genehmigung in
/-- **Frage:** Eine Bank lässt sich an meinem Grundstück in Vorarlberg ein Pfandrecht nicht nur vormerken, sondern einverleiben.
    Braucht ein Ausländer-Pfandrecht dafür eine Genehmigung?
    **Antwort:** Offen. Der Satz des § 7 Abs 1 lit f („oder nicht nur die Vormerkung …“) lässt zwei Lesarten zu; nach Lesart A
    braucht es die Genehmigung, nach Lesart B nicht. -/
theorem frage_vbg_pfand : auslaenderPflicht pfandBeispiel = true ∧ pfandrechtPflichtLesartB true false = false := by decide

end AustrianLawLean.Fragen.GrundverkehrDrei
