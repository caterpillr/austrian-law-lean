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
    Zustimmung der Grundverkehrsbehörde? (Angenommen: Wir sind Österreicher; Vertrag und Entscheidung ab dem 1. September 2025.)
    **Antwort:** Nein, zwischen Ehegatten ist keine Zustimmung nötig (§ 7 Abs 2 Z 1 lit a S.GVG). -/
theorem frage_sbg_ehegatten : zustimmungspflicht beispielEhegatten = nein := by decide

open AustrianLawLean.SbgGVG.Genehmigung in
/-- **Frage:** Ich verpachte in Salzburg ein landwirtschaftliches Grundstück von 5 000 m² ohne Gebäude an eine fremde Person,
    und keine Ausnahme des § 7 Abs 2 greift. Ist dafür die Zustimmung nötig? (Angenommen: Beide sind Österreicher; Vertrag und Entscheidung ab dem 1. September 2025.)
    **Antwort:** Nein. Die Bestandgabe braucht sie erst bei mehr als 0,5 ha oder bei Gebäuden (§ 7 Abs 1 Z 4); bei 5 001 m²
    ist sie nötig. -/
theorem frage_sbg_bestand_flaeche : zustimmungspflicht beispielBestandGrenzeUnten = nein ∧
    zustimmungspflicht beispielBestandGrenzeOben = ja := by decide

open AustrianLawLean.SbgGVG.Genehmigung in
/-- **Frage:** Ich habe in Salzburg einen Acker gekauft (ich bin Österreicherin, keine Ausnahme des § 7 Abs 2; Vertrag und
    Entscheidung ab dem 1. September 2025), und die Zustimmung ist noch nicht erteilt. Ist der Kauf schon voll wirksam?
    **Antwort:** Nein. Zur vollen Wirksamkeit bedarf er der Zustimmung der Grundverkehrsbehörde (§ 7 Abs 1 S.GVG). -/
theorem frage_sbg_wirksam : wirksamkeitGehemmt beispielEigentum false = ja := beispiel_gehemmt

open AustrianLawLean.StmkGVG.Genehmigung in
/-- Pacht über 3 Hektar für 21 Jahre. -/
def pacht21Jahre : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 30000, pachtdauer := .befristet 21 0 }

open AustrianLawLean.StmkGVG.Genehmigung in
/-- **Frage:** Ich verpachte in der Steiermark 3 Hektar Ackerland für 21 Jahre an eine fremde Person. Brauche ich eine
    Genehmigung? (Angenommen: Vertrag unter Lebenden ab dem 27. Juli 2023, die Pächterin ist Inländerin oder gleichgestellt
    (§ 4), keine ausgenommene Katastralgemeinde, kein Fall des § 6, keine weiteren zusammenhängenden Pachtverträge.)
    **Antwort:** Ja, bei mehr als 2 ha und mehr als 20 Jahren (§ 5 Abs 1 Z 4 StGVG). -/
theorem frage_stmk_pacht : genehmigungspflicht pacht21Jahre = some ja := by decide

open AustrianLawLean.StmkGVG.Genehmigung in
/-- **Frage:** Ich verpachte in der Steiermark genau 2 Hektar für genau 20 Jahre. Brauche ich eine Genehmigung nach § 5
    Abs 1 Z 4? (Angenommen: Vertrag unter Lebenden ab dem 27. Juli 2023, die Pächterin ist Inländerin oder
    gleichgestellt (§ 4), keine ausgenommene Katastralgemeinde, keine weiteren zusammenhängenden Pachtverträge (§ 5 Abs 2).)
    **Antwort:** Nein. Genau 20 000 m² und genau 20 Jahre sind nicht „mehr als“. -/
theorem frage_stmk_pacht_grenze : genehmigungspflicht beispielPachtGrenze = some nein := by decide

open AustrianLawLean.StmkGVG.Genehmigung in
/-- **Frage:** Ich habe in der Steiermark am 10. März 2027 einen genehmigungspflichtigen Kaufvertrag geschlossen. Ist ein
    Antrag rechtzeitig, den ich am 9. April 2027 persönlich einbringe?
    **Antwort:** Ja. Der Antrag ist binnen einem Monat zu stellen (§ 7 Abs 1 StGVG), und der 9. April liegt vor dem
    rechnerischen Ende am 10. April. Bei Aufgabe per Post kurz vor dem Ende kann das Ergebnis offen sein (Zählweise: siehe
    Modul). -/
theorem frage_stmk_antrag :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 9 } 0 = ja :=
  beispiel_antrag_freitag

open AustrianLawLean.VGVG.Genehmigung in
/-- **Frage:** Meine Nachbarin, die keine Landwirtin ist, kauft einen landwirtschaftlichen Acker in Vorarlberg. Braucht der
    Kauf eine grundverkehrsbehördliche Genehmigung? (Angenommen: kein Fall des § 9, also etwa keine Verwandtschaft und nicht
    höchstens 300 m²; Vertrag ab dem 1. Juli 2022.)
    **Antwort:** Ja. Der Verkehr mit land- oder forstwirtschaftlichen Grundstücken bedarf ihrer, wenn er das Eigentum zum
    Gegenstand hat (§ 4 Abs 1 lit a VGVG); ob die Erwerberin Landwirtin ist, spielt dafür keine Rolle. Ob die Genehmigung erteilt wird, ist eine zweite Frage; dabei
    ist auch das Unionsrecht zu beachten (EuGH C-452/01, Ospelt: keine Versagung nur, weil der Erwerber nicht selbst
    bewirtschaftet). -/
theorem frage_vbg_nachbar : genehmigungspflicht4 .eigentum true false keineAusnahme = ja := by decide

open AustrianLawLean.VGVG.Genehmigung in
/-- **Frage:** Eine Person, die Ausländerin im Sinne des § 2 VGVG ist, mietet in Vorarlberg eine Wohnung, die ständig ihren
    ganzjährigen Wohnbedarf und den ihrer Familie deckt (Vertrag ab dem 1. Juli 2022). Braucht sie eine Genehmigung?
    **Antwort:** Nein, dieses Bestandrecht ist ausgenommen (§ 7 Abs 1 lit c VGVG). -/
theorem frage_vbg_wohnbedarf : auslaenderPflicht wohnungMiete = nein := by decide

open AustrianLawLean.VGVG.Genehmigung in
/-- **Frage:** Eine Bank aus einem Drittstaat, die Ausländerin im Sinne des § 2 VGVG und nicht nach § 3 gleichgestellt ist, lässt ein Pfandrecht an einem Grundstück in Vorarlberg
    einverleiben (nicht bloß vormerken). Braucht das eine Genehmigung? (Angenommen: kein Fall des § 9; Vertrag ab dem 1. Juli 2022.)
    **Antwort:** Offen. Der Halbsatz in § 7 Abs 1 lit f („oder nicht nur die Vormerkung …“) lässt zwei Lesarten zu. -/
theorem frage_vbg_pfand : auslaenderPflicht pfandBank = offen := by decide

end AustrianLawLean.Fragen.GrundverkehrDrei
