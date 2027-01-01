import AustrianLawLean.KtnDRG.Urlaub
import AustrianLawLean.KtnDRG.Verbrauch
import AustrianLawLean.KtnDRG.Pflegefreistellung
import AustrianLawLean.KtnDRG.Sabbatical

/-!
# Fragen: Urlaub, Pflegefreistellung und Sabbatical der Kärntner Landesbeamten

Beispielfragen an die Module zum Kärntner Dienstrechtsgesetz 1994 (Fassung am 1. Jänner 2027; Geltungsbeginn und
Übergangsrecht im Kopf der Module). Die Antworten gelten für Beamtinnen und Beamte des Landes Kärnten, nicht für
Vertragsbedienstete und nicht für Landeslehrer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnLandesdienstUrlaub

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnDRG

/-- **Frage:** Sie sind Beamtin des Landes Kärnten und vollenden am 1. Oktober 2027 das 28. Jahr Ihres Dienstalters. Haben Sie
    schon 2027 die 264 Stunden Urlaub?
    **Antwort:** Nein. 2027 sind es bei voller Dienstzeit und ohne Erhöhung für Behinderte 224 Stunden, außer Sie gehören zur Dienstklasse VIII oder IX der Allgemeinen Verwaltung; die
    264 Stunden gäbe es schon 2027, wenn die 28 Jahre spätestens am 30. September voll wären (§ 70 Abs 1 und 5 K-DRG 1994). -/
theorem frage_hoeheres_ausmass :
    Urlaub.grundAusmass 2027 ⟨2027, 10, 1⟩ false = some 224 ∧ Urlaub.grundAusmass 2027 ⟨2027, 9, 30⟩ false = some 264 := by
  decide +kernel

/-- **Frage:** Sie sind Beamter des Landes Kärnten, Ihr Urlaub aus 2026 ist noch nicht verbraucht. Ist er am 1. Jänner 2028
    weg?
    **Antwort:** Das ist offen, solange nicht feststeht, ob Sie Ihr Vorgesetzter oder die Dienstbehörde rechtzeitig, klar und
    nachweislich zum Verbrauch angehalten hat. Ohne das verfällt er nicht; mit Krankheit oder dienstlichen Gründen, die den
    Verbrauch bis Ende 2027 verhindert haben, erst mit Ende 2028, und eine Elternkarenz schiebt den Termin hinaus (§ 74 Abs 1 und 2 K-DRG 1994). -/
theorem frage_ktnlandesdiensturlaub_verfall :
    Verbrauch.verfallen 2026 .keine 0 .offen ⟨2028, 1, 1⟩ = some .offen ∧
    Verbrauch.verfallen 2026 .keine 0 .nein ⟨2028, 1, 1⟩ = some .nein ∧
    Verbrauch.verfallen 2026 .krankheit 0 .ja ⟨2028, 1, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie sind Kärntner Landesbeamtin und waren im Urlaub drei Tage krank. Bekommen Sie diese Urlaubsstunden zurück?
    **Antwort:** Nein. Die Krankheit muss länger als drei Kalendertage gedauert haben (§ 76 Abs 1 K-DRG 1994). -/
theorem frage_drei_tage_krank :
    Verbrauch.gutschrift ⟨2027, 8, 1⟩ { Verbrauch.musterKrankheit with kalendertage := 3 } = some (.stunden 0) ∧
    Verbrauch.gutschrift ⟨2027, 8, 1⟩ Verbrauch.musterKrankheit = some (.stunden 32) := by
  decide +kernel

/-- **Frage:** Sie sind Kärntner Landesbeamter und wurden entlassen. Bekommen Sie den offenen Urlaub ausbezahlt?
    **Antwort:** Das ist offen. Das Gesetz sagt Nein. Der Gerichtshof der Europäischen Union hat aber beim unberechtigten
    vorzeitigen Austritt entschieden, dass die Abgeltung deswegen nicht entfallen darf; über die Entlassung eines Beamten
    hat er damit nicht entschieden (§ 170a Abs 2 K-DRG 1994). -/
theorem frage_ktnlandesdiensturlaub_entlassung :
    Verbrauch.anspruch ⟨2027, 1, 1⟩ .entlassung false = some .offen ∧
    Verbrauch.anspruchNachWortlaut .entlassung false = false := by
  decide +kernel

/-- **Frage:** Sie arbeiten als Kärntner Landesbeamtin 40 Wochenstunden, Ihre Pflegefreistellung ist aufgebraucht, und Ihr
    siebenjähriges Kind, das bei Ihnen lebt, ist wieder krank. Gibt es noch etwas?
    **Antwort:** Ja, bis zu einer weiteren Woche, also 40 Stunden (§ 80 Abs 2a K-DRG 1994). -/
theorem frage_zweite_pflegewoche :
    Pflegefreistellung.alterFuerZweiteWoche ⟨2027, 2, 1⟩ ⟨2020, 1, 1⟩ = .ja ∧
    Pflegefreistellung.kindFuerZweiteWoche .eigenesKind true = true ∧
    Pflegefreistellung.anspruchStunden 40 40 .ja = some 40 := by
  decide +kernel

/-- **Frage:** Ihr zwölfjähriges Kind liegt im Spital, und Sie sind Kärntner Landesbeamter. Können Sie zur Begleitung
    Pflegefreistellung nehmen?
    **Antwort:** Nein, nicht nach diesem Grund: Er gilt nur, solange das Kind das zwölfte Lebensjahr noch nicht vollendet
    hat, also bis zum Tag vor dem zwölften Geburtstag. Andere Gründe, etwa die Pflege eines kranken Angehörigen, prüft diese
    Regel nicht (§ 80 Abs 1 K-DRG 1994). -/
theorem frage_begleitung_spital :
    Pflegefreistellung.anspruchLitC ⟨2027, 3, 10⟩ ⟨2015, 3, 10⟩ .eigenesKind true true .ja = some .nein ∧
    Pflegefreistellung.anspruchLitC ⟨2027, 3, 9⟩ ⟨2015, 3, 10⟩ .eigenesKind true true .ja = some .ja := by
  decide +kernel

/-- **Frage:** Sie wollen als Kärntner Landesbeamtin ein Sabbatical mit fünfjähriger Rahmenzeit ab 1. Jänner 2027. Dürfen Sie
    die freie Zeit schon 2028 antreten?
    **Antwort:** Nein. Bei vier oder fünf Jahren Rahmenzeit geht das erst nach zwei Jahren Dienst, also ab 1. Jänner 2029
    (§ 82 Abs 3 K-DRG 1994). Anderes gilt, wenn Sie mit Korridorpension ausscheiden und vor dem 31. März 1966 geboren sind. -/
theorem frage_ktnlandesdiensturlaub_sabbatical :
    Sabbatical.voraussetzungen { Sabbatical.musterAntrag with freiBeginn := ⟨2028, 12, 31⟩ } = some .nein ∧
    Sabbatical.voraussetzungen Sabbatical.musterAntrag = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.KtnLandesdienstUrlaub
