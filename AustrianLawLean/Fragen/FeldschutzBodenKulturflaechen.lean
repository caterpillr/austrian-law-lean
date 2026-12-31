import AustrianLawLean.BgldMindestabstaende.Pflanzabstand
import AustrianLawLean.KrntKFSchG.Genehmigung

/-!
# Fragen: Mindestabstände im Burgenland und Kulturflächenschutz in Kärnten

Beispielfragen an die Module `BgldMindestabstaende.Pflanzabstand` und `KrntKFSchG.Genehmigung`. Die Antworten gelten im Modell
(Fassung am 1. Jänner 2027; Geltungsbeginn je Land im Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeldschutzBodenKulturflaechen

open BgldMindestabstaende KrntKFSchG Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- **Frage:** Im Burgenland möchte ich einen Apfelbaum auf stark wachsender Unterlage 3 Meter von der Grenze zum Acker meines
    Nachbarn pflanzen. Ist das erlaubt?
    **Antwort:** Nein, wenn keine Ausnahme nach § 3 vorliegt (kein gleicher Eigentümer, keine Bewilligung). Der Mindestabstand für
    Äpfel auf stark wachsender Unterlage ist 4 Meter (§ 1 Abs 1 Z 2 des Burgenländischen Gesetzes über die Mindestabstände zu fremden
    Grundstücken). Bei 4 Meter wäre es erlaubt. -/
theorem frage_bgld_apfel :
    BgldMindestabstaende.pflanzung ja .freistehend (.apfel .stark) 300 = .unzulaessig ∧
    BgldMindestabstaende.pflanzung ja .freistehend (.apfel .stark) 400 = .zulaessig := by
  decide

/-- **Frage:** Im Burgenland pflanze ich Weinstöcke in Reihen mit 2,40 Meter Abstand. Reichen 1,20 Meter Abstand zur Grenze?
    **Antwort:** Ja. Bei mehr als 2 Meter Reihenabstand genügt die halbe Reihenentfernung zur Grenze (§ 2 Abs 1 zweiter Satz). Bei
    1,19 Meter wäre es zu wenig. Das gilt ohne Ausnahme nach § 3. -/
theorem frage_bgld_wein :
    BgldMindestabstaende.weinAbstandReicht 240 120 = true ∧ BgldMindestabstaende.weinAbstandReicht 240 119 = false := by
  decide

/-- **Frage:** Im Burgenland errichte ich einen Zaun in einer Grünfläche außerhalb des Baulands, 40 cm von der Grenze zu einem
    landwirtschaftlich genutzten Nachbargrundstück. Ist das erlaubt?
    **Antwort:** Nein, wenn keine Ausnahme nach § 3 vorliegt. Ein solcher Zaun muss mindestens 50 cm von der Grenze entfernt stehen
    (§ 5 Abs 1). Ist das Nachbargrundstück nicht landwirtschaftlich genutzt, regelt dieses Gesetz den Zaun nicht. -/
theorem frage_bgld_zaun :
    BgldMindestabstaende.zaun ja ja 40 = .unzulaessig ∧ BgldMindestabstaende.zaun ja nein 40 = .nichtGeregelt := by
  decide

/-- **Frage:** In Kärnten möchte ich auf meiner Wiese Christbäume pflanzen, 10 Meter von der Grenze zum Acker meines Nachbarn. Brauche
    ich dafür eine Genehmigung?
    **Antwort:** Ja. Die Christbaumkultur ist eine Kulturumwandlung (§ 2 Abs 2 lit b Kärntner Kulturflächenschutzgesetz), und sie liegt
    im 30 Meter breiten Streifen an der Grenze zu einer landwirtschaftlichen Kulturfläche (§ 2 Abs 1). Die Genehmigung ist vor der
    Pflanzung einzuholen (§ 4 Abs 2 lit a). -/
theorem frage_ktn_christbaum :
    KrntKFSchG.genehmigungspflicht ja ja ja 10 .christbaumkultur nein = ja := by
  decide

/-- **Frage:** Darf die Bezirksverwaltungsbehörde in Kärnten eine Vorschreibung nach einer Aufforstung am Jahrestag der Aufforstung
    noch vornehmen?
    **Antwort:** Ja. Die Vorschreibung ist nach zehn Jahren gesperrt (§ 7); der Jahrestag ist noch rechnerisch innerhalb der Frist.
    Weil die zehn Jahre die Zeit im Frühjahr 2020 umfassen, verschiebt sich nach der Lesart der Hemmung das Ende; am 1. Dezember 2026
    ist sie gesperrt. -/
theorem frage_ktn_sperre :
    KrntKFSchG.zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 6, 1⟩ nein = ja ∧
    KrntKFSchG.zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 12, 1⟩ nein = nein := by
  decide

end AustrianLawLean.Fragen.FeldschutzBodenKulturflaechen
