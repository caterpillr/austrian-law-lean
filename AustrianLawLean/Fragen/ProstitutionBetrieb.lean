import AustrianLawLean.OoeProstG.Betrieb
import AustrianLawLean.StmkProstG.Betrieb
import AustrianLawLean.WrProstG.Betrieb
import AustrianLawLean.KtnProstG.Betrieb

/-!
# Fragen: Prostitutionsgesetze von Wien, Oberösterreich, Steiermark und Kärnten (Betrieb und Verbote)

Beispielfragen an die Betriebsmodule. Die Antworten gelten im Modell (siehe die Dateiköpfe) für die dort genannten Fassungen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ProstitutionBetrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie üben in Wien die Prostitution aus, und Ihr Lokal hat keinen eigenen Zugang von der Straße. Dürfen Sie dort in Ihren Räumen Kundschaft empfangen?
    **Antwort:** Nein. In Wien braucht ein solches Lokal einen eigenen Zugang von der Straße. Ohne ihn dürfen Sie in dem Gebäude nur in den Räumen der Kundschaft arbeiten. -/
theorem frage_wr_ohne_eingang :
    AustrianLawLean.WrProstG.Betrieb.ausuebungNach6 ⟨2026, 12, 26⟩
      { AustrianLawLean.WrProstG.Betrieb.beispielLokal with eigenerZugang := false } false = some .nein := by decide

/-- **Frage:** Ihr Prostitutionslokal in Wien steht seit dem 2. März 2026 still. Gilt die Kenntnisnahme der Behörde am 3. März 2027 noch?
    **Antwort:** Nein. In Wien erlischt sie, wenn das Lokal mehr als ein Jahr nicht betrieben wird. Das gilt auch, wenn Sie die Stilllegung nie angezeigt haben. -/
theorem frage_wr_ein_jahr_still :
    AustrianLawLean.WrProstG.Betrieb.kenntnisnahmeErloschen ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .ja := by decide +kernel

/-- **Frage:** Dürfen Sie in Wien als Kunde eine Person anrufen, die Prostitution anbietet?
    **Antwort:** Ja. Das Wiener Kontaktverbot gilt nicht für Telefon, E-Mail oder andere Medien. -/
theorem frage_wr_telefon :
    AustrianLawLean.WrProstG.Betrieb.kontaktVerboten ⟨2026, 12, 26⟩ .medium = some .nein := by decide

/-- **Frage:** Sie haben in Oberösterreich kein gültiges Gesundheitsbuch. Dürfen Sie in einem bewilligten Bordell arbeiten?
    **Antwort:** Nein. In Oberösterreich dürfen Sie ohne gültiges Gesundheitsbuch keine Sexualdienstleistungen ausüben. -/
theorem frage_ooe_gesundheitsbuch :
    AustrianLawLean.OoeProstG.Betrieb.personVerboten ⟨2026, 12, 26⟩
      { AustrianLawLean.OoeProstG.Betrieb.beispielPerson with gesundheitsbuch := false } = some true := by decide +kernel

/-- **Frage:** Sie wollen in Oberösterreich eine Peep-Show neben einer Schule eröffnen. Kann sie bewilligt werden?
    **Antwort:** Offen. In Oberösterreich gilt der Abstand von 150 Metern für Peep-Shows nicht. Ob Sie die Bewilligung bekommen, hängt von den übrigen Voraussetzungen ab. -/
theorem frage_ooe_peep_schule :
    AustrianLawLean.OoeProstG.Betrieb.peepShowZuErteilen ⟨2026, 12, 26⟩
      { AustrianLawLean.OoeProstG.Betrieb.beispielPeepShow with persoenlich := .offen } = some .offen := by decide

/-- **Frage:** Dürfen Sie in Oberösterreich bei einem Hausbesuch arbeiten, wenn sich in der Wohnung ein Kind aufhält?
    **Antwort:** Nein. In Oberösterreich ist ein Hausbesuch nur zulässig, wenn sich in der Wohnung keine Minderjährigen aufhalten. -/
theorem frage_ooe_hausbesuch :
    AustrianLawLean.OoeProstG.Betrieb.ausuebungVerboten ⟨2026, 12, 26⟩ (.wohnung true true) = some true := by decide

/-- **Frage:** Dürfen Sie in der Steiermark auf einer Plakatwand mit dem Satz ‚Wir stellen ein!!!‘ Mitarbeiterinnen für Ihr Bordell suchen?
    **Antwort:** Nein. In der Steiermark ist Werbung für Bordelle auf Plakatflächen verboten. Das Landesverwaltungsgericht hat ein solches Plakat als Werbung und nicht als Stellenanzeige gewertet. -/
theorem frage_stmk_plakat :
    AustrianLawLean.StmkProstG.Betrieb.werbungVerboten ⟨2026, 12, 26⟩ .plakatOderWerbeflaeche = some .ja := by decide

/-- **Frage:** Sie führen eine GmbH. Kann diese in der Steiermark eine Bordellbewilligung bekommen?
    **Antwort:** Nein. In der Steiermark bekommen nur natürliche Personen eine Bordellbewilligung. -/
theorem frage_stmk_gmbh :
    AustrianLawLean.StmkProstG.Betrieb.persoenlichGeeignet ⟨2026, 12, 26⟩ false true true .ja = some .nein := by decide

/-- **Frage:** Sie sind volljährig, wirken aber sehr jung und haben keinen Ausweis dabei. Dürfen Sie in Kärnten ein Bordell betreten?
    **Antwort:** Nein. In Kärnten müssen Sie im Zweifel Ihre Volljährigkeit nachweisen. Gelingt das nicht, ist Ihnen der Zutritt zu verweigern. -/
theorem frage_ktn_ohne_ausweis :
    AustrianLawLean.KtnProstG.Betrieb.zutrittZuUntersagen ⟨2000, 1, 1⟩ ⟨2026, 12, 26⟩ true false = some true := by
  decide +kernel

/-- **Frage:** Können Sie in Kärnten eine befristete Bordellbewilligung verlängern lassen, ohne dass die Voraussetzungen neu geprüft werden?
    **Antwort:** Nein. In Kärnten kennt das Gesetz keine Verlängerung. Nach einer Entscheidung des Landesverwaltungsgerichts ist das ein neuer Antrag. Dabei wird auch der Mindestabstand von 300 Metern neu geprüft. -/
theorem frage_ktn_verlaengerung :
    AustrianLawLean.KtnProstG.Betrieb.antragsart ⟨2026, 12, 26⟩ .verlaengerung = some .neueBewilligung ∧
    AustrianLawLean.KtnProstG.Betrieb.abstandBeiVorhabenZuPruefen .neueBewilligung = some true := by decide

end AustrianLawLean.Fragen.ProstitutionBetrieb
