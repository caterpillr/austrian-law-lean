import AustrianLawLean.SbgObjV.Auswahl
import AustrianLawLean.SbgObjG.Bewerbungsfrist
import AustrianLawLean.Vertragsschablonen.Entgelt

/-!
# Fragen: Auswahl und Verträge bei Leitungsfunktionen in den Ländern

Fragen zu Salzburg (Objektivierungsgesetz und -verordnung 2017) und zu den Vertragsschablonen in Kärnten, Oberösterreich, Steiermark
und Burgenland. Die Antworten gelten für Verfahren und Verträge im Jahr 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StellenbesetzungLaender

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Eine Führungsfunktion beim Land Salzburg wird nur in einem Medium ausgeschrieben, die Anzeige erscheint am Montag,
    1. März 2027. Genügt eine Bewerbungsfrist bis 12. März 2027?
    **Antwort:** Nein. Die Frist muss mindestens zwei Wochen ab dem Erscheinen betragen, frühestens also bis 15. März 2027. Erscheint die
    Anzeige in mehreren Medien, zählt die zuletzt veröffentlichte (§ 3 Abs 7 Salzburger Objektivierungsgesetz 2017). -/
theorem frage_sbg_bewerbungsfrist :
    SbgObjG.bewerbungsfristGenuegt [⟨2027, 3, 1⟩] ⟨2027, 3, 12⟩ = nein ∧
    SbgObjG.bewerbungsfristGenuegt [⟨2027, 3, 1⟩] ⟨2027, 3, 15⟩ = ja := by
  decide +kernel

/-- **Frage:** Bei der Vorauswahl für eine Führungsfunktion im Land Salzburg haben Sie 60 Punkte, drei andere 90, 80 und 70. Darf die
    Kommission Sie aus dem Verfahren nehmen?
    **Antwort:** Ja. Wer nicht zu den drei Besten gehört, kann ausgeschieden werden, muss es aber nicht (§ 3 Abs 2 Objektivierungsverordnung
    2017). -/
theorem frage_sbg_vorauswahl :
    SbgObjV.Auswahl.vorauswahlAusscheiden ⟨2027, 2, 1⟩ [90, 80, 70, 60] 60 = ja := by
  decide

/-- **Frage:** Sie sind eine Frau und bewerben sich beim Land Salzburg um eine Führungsfunktion. Ein Mann und Sie haben gleich viele
    Punkte, mehr als alle anderen; ein Drittel der Führungskräfte in der Dienststelle ist weiblich, das Gutachten der
    Gleichbehandlungskommission liegt vor, und nichts spricht überwiegend für ihn. Werden Sie vorgezogen?
    **Antwort:** Ja. Bis die Hälfte der Führungskräfte Frauen sind, ist bei gleicher Bestqualifikation die Frau vorzuziehen (§ 4 Abs 2
    Objektivierungsverordnung 2017). -/
theorem frage_sbg_frauenvorzug :
    SbgObjV.Auswahl.frauenVorzug ⟨2027, 2, 1⟩ true true false (SbgObjV.Auswahl.anteilUnterHaelfte 1 3) true nein = ja := by
  decide

/-- **Frage:** Sie leiten eine Anstalt des Landes Kärnten mit 25 Vollzeitstellen und 5 Millionen Euro Umsatz. Angenommen, der
    Gesamtjahresbezug des Landeshauptmanns wäre 200 000 Euro: Darf Ihr Vertrag 150 000 Euro Jahresbezug ohne Prämie vorsehen?
    **Antwort:** Nein. Bei dieser Größe sind höchstens 100 000 Euro möglich, die Hälfte des Bezugs des Landeshauptmanns. Dazu kommt: Bezug
    und Erfolgsprämien dürfen zusammen nie über dessen Bezug liegen, und die Prämien höchstens zwei Monatsgehälter betragen. Sachleistungen
    zählen zum Bezug. Für eine Gesellschaft, die überwiegend im Wettbewerb steht und nicht überwiegend aus Budgetmitteln finanziert wird, gibt es keine Obergrenze,
    wohl aber höchstens 70 % des Bezugs als Prämien (§ 3 Abs 3 Z 4 Kärntner Vertragsschablonenverordnung). -/
theorem frage_krnt_hoechstbezug :
    Vertragsschablonen.Entgelt.krntEntgeltGewahrt ⟨2027, 2, 1⟩ true offen offen 25 500000000 15000000 0 (some 20000000) = nein ∧
    Vertragsschablonen.Entgelt.krntEntgeltGewahrt ⟨2027, 2, 1⟩ true offen offen 25 500000000 10000000 0 (some 20000000) = ja := by
  decide

/-- **Frage:** Darf Ihr Vertrag als Geschäftsführerin eines Landesunternehmens in Kärnten, Oberösterreich, der Steiermark oder dem Burgenland
    40 Werktage Urlaub im Jahr vorsehen?
    **Antwort:** Nein. Höchstens 36 Werktage, vorausgesetzt, die Vorgaben des jeweiligen Landes gelten für Ihr Unternehmen. Nicht genommener
    Urlaub verfällt nach dem Vertrag zwei Jahre nach Ende des Jahres, in dem er entstanden ist (Kärnten § 3 Abs 3 Z 12, Oberösterreich und
    Steiermark § 2 Abs 3 Z 12, Burgenland § 3 Z 12 der jeweiligen Vertragsschablonen). -/
theorem frage_laender_urlaub :
    Vertragsschablonen.Schema.urlaubGewahrt .kaernten ⟨2027, 2, 1⟩ 40 = nein ∧
    Vertragsschablonen.Schema.urlaubGewahrt .oberoesterreich ⟨2027, 2, 1⟩ 40 = nein ∧
    Vertragsschablonen.Schema.urlaubGewahrt .steiermark ⟨2027, 2, 1⟩ 40 = nein ∧
    Vertragsschablonen.Schema.urlaubGewahrt .burgenland ⟨2027, 2, 1⟩ 40 = nein := by
  decide

/-- **Frage:** Ihr Vertrag als Leiterin eines Landesunternehmens in Kärnten, Oberösterreich, der Steiermark oder dem Burgenland, geschlossen
    2026, enthält die vorgesehene Kündigungsklausel. Die Kündigung aus einem wichtigen Grund ohne Ihr Verschulden kommt am 1. Juli 2027 an. Kann
    sie den Vertrag schon mit Jahresende beenden?
    **Antwort:** Nein. Die Kündigungsfrist ist ein halbes Jahr zum Ende eines Kalendervierteljahres, frühestens also zum 31. März 2028 (Kärnten § 3 Abs 3 Z 1, Oberösterreich und Steiermark § 2 Abs 3 Z 1, Burgenland § 3 Z 1 der jeweiligen
    Vertragsschablonen). -/
theorem frage_laender_kuendigung :
    Vertragsschablonen.Schema.kuendigungsEnde? .kaernten ⟨2026, 3, 2⟩ ⟨2027, 7, 1⟩ = some ⟨2028, 3, 31⟩ ∧
    Vertragsschablonen.Schema.kuendigungsEnde? .oberoesterreich ⟨2026, 3, 2⟩ ⟨2027, 7, 1⟩ = some ⟨2028, 3, 31⟩ ∧
    Vertragsschablonen.Schema.kuendigungsEnde? .steiermark ⟨2026, 3, 2⟩ ⟨2027, 7, 1⟩ = some ⟨2028, 3, 31⟩ ∧
    Vertragsschablonen.Schema.kuendigungsEnde? .burgenland ⟨2026, 3, 2⟩ ⟨2027, 7, 1⟩ = some ⟨2028, 3, 31⟩ := by
  decide

/-- **Frage:** In der Steiermark liegt Ihr Grundgehalt samt Erfolgsanteil über dem höchsten Jahresbezug nach dem Steiermärkischen
    Landes-Bezügegesetz. Darf Ihr Vertrag als Leiterin eines Landesunternehmens das vorsehen?
    **Antwort:** Nein. Das gesamte Jahresentgelt darf diesen Bezug nicht übersteigen (§ 2 Abs 3 Z 4 Steiermärkische
    Vertragsschablonenverordnung). -/
theorem frage_stellenbesetzunglaender_stmk_entgelt :
    Vertragsschablonen.Entgelt.stmkEntgeltGewahrt ⟨2027, 2, 1⟩ 30000000 (some 25000000) = nein := by
  decide

end AustrianLawLean.Fragen.StellenbesetzungLaender
