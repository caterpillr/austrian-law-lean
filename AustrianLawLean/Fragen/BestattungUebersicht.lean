import AustrianLawLean.KtnBStG.Bestimmung
import AustrianLawLean.NOeBestG.Bestimmung
import AustrianLawLean.VbgBestG.Bestimmung
import AustrianLawLean.TirGSDG.Bestattung
import AustrianLawLean.KtnBStG.Totenbeschau

/-!
# Fragen: Urne und Bestimmungsrecht in den Ländern

Beispielfragen an die Module zur Übersicht Bestattung. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungUebersicht

/-! ## Urne und Bestimmungsrecht -/

open KtnBStG.Bestimmung KtnBStG.Totenbeschau in
/-- **Frage:** Dürfen Sie in Kärnten die Urne Ihrer Mutter im Wohnzimmer aufbewahren?
    **Antwort:** Nein, in Kärnten nicht einfach so. Die Asche darf nur in einer Bestattungsanlage sein, etwa in einer eigenen
    Familienanlage mit Bewilligung des Bürgermeisters. Eine kleine Menge zum Gedenken können Sie bekommen, wenn sie beim Füllen
    der Urne entnommen wird und Ihre Mutter sich nicht dagegen erklärt hat. -/
theorem frage_urne_kaernten :
    ortStehtNichtEntgegen .sonst = false ∧ ortStehtNichtEntgegen .sonderbestattungsanlage = true ∧
    entnahmeZulaessig ⟨2026, 3, 1⟩ false true true .ja 10 2000 false = some .ja := by decide

open NOeBestG.Bestimmung in
/-- **Frage:** Sie leben in Niederösterreich, Ihr Vater hat nichts verfügt. Er hatte eine Lebensgefährtin, Sie sind sein Kind.
    Wer bestimmt, ob er erd- oder feuerbestattet wird?
    **Antwort:** Die Lebensgefährtin, wenn keine Ehegattin und keine eingetragene Partnerin da ist (hier angenommen); so
    die Reihenfolge des § 11 Abs 3 NÖ BestG 2007, auf die § 12 verweist. -/
theorem frage_lebensgefaehrtin_noe :
    bestimmt (fun a => a == .lebensgefaehrte || a == .kind) = some .lebensgefaehrte := by decide

open VbgBestG.Bestimmung in
/-- **Frage:** Ihr Vater in Vorarlberg hat Ihnen mündlich gesagt, Sie sollen seine Urne zu Hause behalten. Muss der
    Bürgermeister das genehmigen?
    **Antwort:** Nicht aus diesem Grund. Dafür müsste er es eigenhändig geschrieben und unterschrieben haben, Sie müssten
    zustimmen, und ein Teil der Asche müsste auf einen Friedhof (§ 25 Abs 7 Vbg. BestG). Sonst geht es nur ausnahmsweise
    (die zwei anderen Fälle sind hier ausgeschlossen). -/
theorem frage_urne_muendlich :
    urneAussenW ⟨false, true, true, true, false, false⟩ = .offen ∧
    urneAussenW ⟨true, true, true, true, false, false⟩ = .ja := by decide

open TirGSDG.Bestattung in
/-- **Frage:** Dürfen Sie in Tirol die Asche Ihres Partners in den Bergen verstreuen?
    **Antwort:** Nein. Nach § 41a Abs 1 des Tiroler Gemeindesanitätsdienstgesetzes ist Verstreuen nicht zulässig. -/
theorem frage_asche_tirol : verstreuenZulaessig = false := rfl

end AustrianLawLean.Fragen.BestattungUebersicht
