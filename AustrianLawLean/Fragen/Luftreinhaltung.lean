import AustrianLawLean.IGL2027.Massnahmen
import AustrianLawLean.IGL2027.Strafen
import AustrianLawLean.IGL2027.Rechtsschutz
import AustrianLawLean.VStG.Strafverfahren

/-!
# Fragen: Luftreinhaltung

Beispielfragen an die Module zum Immissionsschutzgesetz – Luft 2027 (in Kraft seit 29. Dezember 2026): Tempolimit und Fahrverbot wegen der Luft,
Antrag auf einen Luftqualitätsplan, Schadenersatz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Luftreinhaltung

open AustrianLawLean.Grundlagen

/-! ## Tempolimit und Fahrverbot -/

open IGL2027.Strafen IGL2027.Massnahmen VStG.Strafverfahren in
/-- **Frage:** Ich fahre im Jänner 2027 auf einer Autobahn in Österreich 20 km/h zu schnell, wo ein Tempolimit mit der Zusatztafel „IG-L“ steht. Was droht mir?
    **Antwort:** Halten Sie das Limit ein. Stammt die Verordnung noch aus der Zeit vor dem neuen Gesetz, ist offen, ob die neue Strafbestimmung den Verstoß erfasst und ob ein Organmandat möglich ist.
    Ausgenommen sind unter anderem Einsatzfahrzeuge; bei einer Verordnung nach dem neuen Gesetz sind bis 2 180 Euro, als Organmandat höchstens 90 Euro möglich.
    Ignorieren Sie eine Strafverfügung nicht: Dagegen können Sie binnen zwei Wochen nach der Zustellung Einspruch erheben. -/
theorem frage_tempolimit_igl :
    beurteile ⟨2027, 1, 15⟩ .gegenVerkehrsanordnung .altverordnung true false = .offen ∧
    organstrafverfuegung .altverordnung (.geschwindigkeit 20) 9000 = .offen ∧
    ausgenommenTempo { privatPkw with einsatzfahrtTempo := true } = .ja ∧
    beurteile ⟨2027, 1, 15⟩ .gegenVerkehrsanordnung .verordnung25 true false = .geldstrafeBis 218000 ∧
    organstrafverfuegung .verordnung25 (.geschwindigkeit 20) 9000 = .ja ∧
    einspruchRechtzeitig AVG.Fristen.kalender2026 (Datum.toTag ⟨2027, 2, 1⟩) (Datum.toTag ⟨2027, 2, 15⟩) = true := by
  decide +kernel

open IGL2027.Massnahmen in
/-- **Frage:** Ich habe in Österreich ein Elektroauto. Gilt ein Fahrverbot oder Tempolimit wegen der Luft auch für mich?
    **Antwort:** Vom Fahrverbot sind Sie ausgenommen. Vom Tempolimit nur auf Autobahnen und Schnellstraßen, wenn Ihr Auto als Elektroauto gekennzeichnet ist und Hinweisschilder darauf aufmerksam machen;
    sonst gilt es auch für Sie. -/
theorem frage_elektroauto :
    ausgenommenFahrverbot .verordnung25 { privatPkw with elektroOderWasserstoff := true } = .ja ∧
    ausgenommenTempo { privatPkw with elektroOderWasserstoff := true, elektroKennzeichen := true, autobahn := true, hinweisschilder := true } = .ja ∧
    ausgenommenTempo { privatPkw with elektroOderWasserstoff := true, elektroKennzeichen := true } = .nein := by
  decide

/-! ## Plan und Schadenersatz -/

open IGL2027.Rechtsschutz in
/-- **Frage:** Ich wohne in Österreich in einem Gebiet mit schlechter Luft und habe dort meine Freunde und Nachbarn. Kann ich verlangen, dass ein Luftqualitätsplan erstellt wird?
    **Antwort:** Sie können das beim Landeshauptmann mit Begründung beantragen und müssen Ihre Betroffenheit glaubhaft machen; bei nur einem Untersuchungsgebiet ist der Bundesminister zuständig.
    Erstellt wird der Plan nur, wenn die gesetzlichen Voraussetzungen vorliegen; sonst stellt die Behörde mit Bescheid fest, dass sie nicht vorliegen.
    Gegen den Bescheid können Sie Beschwerde beim Landesverwaltungsgericht erheben. -/
theorem frage_luftqualitaetsplan_antrag :
    antragZulaessig .planErstellen (.person true true false) .ja .ja false none ⟨2030, 1, 7⟩ = .ja ∧
    entscheidung .ja = .beginnen ∧ entscheidung .nein = .feststellenNichtVorliegen ∧
    antragBeimBundesminister .planErstellen true false = true ∧
    beschwerdeBerechtigt (.person true true false) .ja = .ja := by
  decide

open IGL2027.Rechtsschutz in
/-- **Frage:** Die Behörde in Österreich hat keinen Luftqualitätsplan erstellt, obwohl sie musste, und ich bin davon krank geworden. Bekomme ich Schadenersatz?
    **Antwort:** Dem Grunde nach ja, nach dem Amtshaftungsgesetz, wenn der Verstoß vorsätzlich oder fahrlässig war und Ihre Gesundheit dadurch geschädigt wurde. Höhe und Beweise sind nicht geprüft.
    Hätten Sie den Schaden durch ein Rechtsmittel abwenden können, gibt es keinen Ersatz. -/
theorem frage_schadenersatz_luft :
    anspruch44 true .par16 .ja .ja .nein = .demGrundeNach ∧ anspruch44 true .par16 .ja .ja .ja = .ausgeschlossenAHG ∧
    anspruch44 true .par16 .nein .ja .nein = .nichtUeberPar44 := by
  decide

end AustrianLawLean.Fragen.Luftreinhaltung
