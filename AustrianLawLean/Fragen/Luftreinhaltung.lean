import AustrianLawLean.IGL2027.Massnahmen
import AustrianLawLean.IGL2027.Strafen
import AustrianLawLean.IGL2027.Rechtsschutz

/-!
# Fragen: Luftreinhaltung

Beispielfragen an die Module zum Immissionsschutzgesetz – Luft 2027 (in Kraft seit 29. Dezember 2026): Tempolimit und Fahrverbot wegen der Luft,
Antrag auf einen Luftqualitätsplan, Schadenersatz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Luftreinhaltung

open AustrianLawLean.Grundlagen

/-! ## Tempolimit und Fahrverbot -/

open IGL2027.Strafen in
/-- **Frage:** Ich fahre im Jänner 2027 auf einer Autobahn in Österreich 20 km/h zu schnell, wo ein Tempolimit mit der Zusatztafel „IG-L“ steht. Was droht mir nach dem neuen Gesetz?
    **Antwort:** Beruht das Limit auf einer Verordnung nach dem IG-L 2027 und ist es richtig kundgemacht, droht eine Geldstrafe bis 2 180 Euro, als Organmandat höchstens 90 Euro.
    Stammt die Verordnung noch aus dem alten IG-L, ist offen, ob die neue Strafbestimmung sie erfasst. -/
theorem frage_tempolimit_igl :
    beurteile ⟨2027, 1, 15⟩ .gegenVerkehrsanordnung .verordnung25 true false = .geldstrafeBis 218000 ∧
    beurteile ⟨2027, 1, 15⟩ .gegenVerkehrsanordnung .altverordnung true false = .offen ∧
    organstrafverfuegung (.geschwindigkeit 20) 9000 = .ja := by
  decide

open IGL2027.Massnahmen in
/-- **Frage:** Ich habe in Österreich ein Elektroauto. Gilt ein Fahrverbot oder Tempolimit wegen der Luft auch für mich?
    **Antwort:** Vom Fahrverbot sind Sie ausgenommen. Vom Tempolimit nur auf Autobahnen und Schnellstraßen, wenn Ihr Auto als Elektroauto gekennzeichnet ist und Hinweisschilder darauf aufmerksam machen;
    sonst gilt es auch für Sie. -/
theorem frage_elektroauto :
    ausgenommenFahrverbot { privatPkw with elektroOderWasserstoff := true } = .ja ∧
    ausgenommenTempo { privatPkw with elektroOderWasserstoff := true, elektroKennzeichen := true, autobahn := true, hinweisschilder := true } = .ja ∧
    ausgenommenTempo { privatPkw with elektroOderWasserstoff := true, elektroKennzeichen := true } = .nein := by
  decide

/-! ## Plan und Schadenersatz -/

open IGL2027.Rechtsschutz in
/-- **Frage:** Ich wohne in Österreich in einem Gebiet mit schlechter Luft und habe dort meine Freunde und Nachbarn. Kann ich verlangen, dass ein Luftqualitätsplan erstellt wird?
    **Antwort:** Ja, Sie können beim Landeshauptmann einen begründeten Antrag stellen und müssen Ihre Betroffenheit glaubhaft machen; bei nur einem Untersuchungsgebiet ist der Bundesminister zuständig.
    Gegen den Bescheid können Sie Beschwerde beim Landesverwaltungsgericht erheben. -/
theorem frage_luftqualitaetsplan_antrag :
    antragZulaessig .planErstellen (.person true true false) .ja .ja false none ⟨2030, 1, 7⟩ = .ja ∧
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
