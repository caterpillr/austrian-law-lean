import AustrianLawLean.BgldMindestabstaende.Pflanzabstand
import AustrianLawLean.KrntKFSchG.Genehmigung

/-!
# Fragen: Mindestabstände im Burgenland und Kulturflächenschutz in Kärnten

Beispielfragen an die Module `BgldMindestabstaende.Pflanzabstand` und `KrntKFSchG.Genehmigung`. Die Antworten gelten im Modell
(Fassung am 1. Jänner 2027; Geltungsbeginn je Land im Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeldschutzBodenKulturflaechen

open BgldMindestabstaende KrntKFSchG Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- **Frage:** Sie wollen im Burgenland einen Apfelbaum auf stark wachsender Unterlage 3 Meter neben den Acker Ihres Nachbarn
    pflanzen. Dürfen Sie das?
    **Antwort:** Nein, wenn keine Ausnahme greift. Nötig sind 4 Meter. Näher geht es etwa, wenn beide Grundstücke demselben Eigentümer
    gehören, mit einer Bewilligung oder an Böschungen, Verkehrsanlagen und Forstflächen sowie bei Grenzbäumen (§§ 1, 3 und 6 des
    Gesetzes über die Mindestabstände zu fremden Grundstücken). Daneben gilt das Zivilrecht (§§ 364, 421 und 422 ABGB): Ihr Nachbar kann
    sich gegen Überhang, Wurzeln und unzumutbaren Lichtentzug wehren. -/
theorem frage_bgld_apfel :
    BgldMindestabstaende.pflanzung ja .freistehend (.apfel .stark) 300 = .unzulaessig ∧
    BgldMindestabstaende.pflanzung ja .freistehend (.apfel .stark) 400 = .zulaessig := by
  decide

/-- **Frage:** Ihr Nachbar hat im Burgenland vor mehr als zwei Jahren einen Baum zu nah an die Grenze gepflanzt. Muss die Behörde ihn
    jetzt entfernen lassen?
    **Antwort:** Nur, wenn die Behörde innerhalb eines Jahres nach dem Pflanzen davon erfahren hat; sonst erlässt sie keinen Auftrag mehr
    (§ 8 Abs 2). Einen Anspruch auf den Auftrag haben Sie nicht. Ob Sie sich zivilrechtlich wehren können (§§ 364 und 422 ABGB), ist eine
    eigene Frage. -/
theorem frage_bgld_jahresfrist :
    BgldMindestabstaende.kenntnisInFrist ⟨2024, 3, 1⟩ ⟨2025, 2, 1⟩ = ja ∧
    BgldMindestabstaende.kenntnisInFrist ⟨2024, 3, 1⟩ ⟨2026, 6, 1⟩ = nein := by
  decide

/-- **Frage:** Sie pflanzen im Burgenland Weinstöcke in Reihen mit 2,40 Meter Abstand. Reichen 1,20 Meter Abstand zur Grenze?
    **Antwort:** Ja. Bei mehr als 2 Meter Reihenabstand genügt die halbe Reihenentfernung. Mit 1,19 Meter wäre es zu wenig, wenn
    keine Ausnahme nach § 3 oder § 6 greift (§ 2 Abs 1). -/
theorem frage_bgld_wein :
    BgldMindestabstaende.weinAbstandReicht 240 120 = true ∧ BgldMindestabstaende.weinAbstandReicht 240 119 = false := by
  decide

/-- **Frage:** Sie errichten im Burgenland in einer Grünfläche einen Zaun, 40 cm neben dem Nachbargrundstück, das für die
    Landwirtschaft gewidmet ist. Dürfen Sie das?
    **Antwort:** Nein, wenn keine Ausnahme nach § 3 vorliegt. Der Zaun muss mindestens 50 cm entfernt stehen, entlang eines
    Fahrweges sogar 3 Meter von der Fahrwegmitte (§ 5). -/
theorem frage_bgld_zaun :
    BgldMindestabstaende.zaun ja ja 40 = .unzulaessig ∧ BgldMindestabstaende.zaunFahrweg ja ja ja 299 = .unzulaessig := by
  decide

/-- **Frage:** Sie wollen in Kärnten auf Ihrer Wiese Christbäume pflanzen, 10 Meter neben dem angrenzenden Acker Ihres Nachbarn.
    Brauchen Sie dafür eine Genehmigung?
    **Antwort:** Ja, wenn die Wiese weder eine Alm im Sinn des Gesetzes noch Wald ist. Beantragen Sie die Genehmigung vor dem Pflanzen bei
    der Bezirksverwaltungsbehörde (§§ 2 bis 4 Kärntner Kulturflächenschutzgesetz). -/
theorem frage_ktn_christbaum :
    KrntKFSchG.genehmigungspflicht ja ja ja 1000 .christbaumkultur nein = ja := by
  decide

/-- **Frage:** Sie haben in Kärnten am 1. Juni 2016 ohne die nötige Genehmigung aufgeforstet. Kann Ihnen die Behörde am 1. Juni 2026
    noch einen freizuhaltenden Streifen vorschreiben?
    **Antwort:** Ja, sie muss sogar. Erst wenn zehn Jahre verstrichen sind, ist das ausgeschlossen. Wegen der Fristenhemmung im Frühjahr 2020
    ist auch einige Wochen danach noch unklar, ob die Zeit schon um ist (§§ 6 und 7). -/
theorem frage_ktn_sperre :
    KrntKFSchG.vorschreibungPflicht ja nein (KrntKFSchG.zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 6, 1⟩ nein) = ja ∧
    KrntKFSchG.zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 7, 1⟩ nein = offen ∧
    KrntKFSchG.zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 12, 1⟩ nein = nein := by
  decide

end AustrianLawLean.Fragen.FeldschutzBodenKulturflaechen
