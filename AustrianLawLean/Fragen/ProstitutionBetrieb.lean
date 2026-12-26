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

/-- **Frage:** Ein Gebäude in Wien hat keinen eigenen Eingang von der Straße. Darf dort jemand, die oder der Prostitution ausübt,
    in den eigenen Räumen Kundschaft empfangen?
    **Antwort:** Nein. Ein solches Gebäude erfüllt § 6 Abs 1 lit a WPG 2011 nicht; die Ausübung ist dort nur in den Räumen der Person
    zulässig, die die Dienstleistung in Anspruch nimmt (§ 6 Abs 2). -/
theorem frage_wr_ohne_eingang :
    AustrianLawLean.WrProstG.Betrieb.ausuebungImGebaeude ⟨2026, 12, 26⟩
      { AustrianLawLean.WrProstG.Betrieb.beispielLokal with eigenerZugang := false } false = some .nein := by decide

/-- **Frage:** Ein Wiener Lokal wurde seit dem 2. März 2026 nicht mehr betrieben. Gilt die Kenntnisnahme am 3. März 2027 noch?
    **Antwort:** Nein, sie erlischt, wenn das Lokal mehr als ein Jahr nicht betrieben wird, auch ohne Anzeige der Stilllegung
    (§ 7 Abs 3b WPG 2011). -/
theorem frage_wr_ein_jahr_still :
    AustrianLawLean.WrProstG.Betrieb.kenntnisnahmeErloschen ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .ja := by decide +kernel

/-- **Frage:** Darf ein Kunde in Wien eine Person, die Prostitution anbietet, anrufen?
    **Antwort:** Ja. Die Kontaktaufnahme über Telefon, E-Mail oder andere Kommunikationsmedien erfasst das Verbot nicht
    (§ 16 Satz 2 WPG 2011). -/
theorem frage_wr_telefon :
    AustrianLawLean.WrProstG.Betrieb.kontaktVerboten ⟨2026, 12, 26⟩ .medium = some .nein := by decide

/-- **Frage:** Eine Frau in Oberösterreich hat kein gültiges Gesundheitsbuch. Darf sie in einem bewilligten Bordell arbeiten?
    **Antwort:** Nein (§ 3 Abs 1 Z 3 Oö. SDLG). -/
theorem frage_ooe_gesundheitsbuch :
    AustrianLawLean.OoeProstG.Betrieb.personVerboten ⟨2026, 12, 26⟩
      { AustrianLawLean.OoeProstG.Betrieb.beispielPerson with gesundheitsbuch := false } = some true := by decide +kernel

/-- **Frage:** Darf in Oberösterreich eine Peep-Show neben einer Schule bewilligt werden?
    **Antwort:** Offen. Der 150-Meter-Abstand gilt nach § 12 Abs 1 Oö. SDLG für Peep-Shows nicht; ob die Bewilligung erteilt wird,
    hängt von den übrigen Voraussetzungen ab, die hier nicht festgestellt sind. -/
theorem frage_ooe_peep_schule :
    AustrianLawLean.OoeProstG.Betrieb.peepShowZuErteilen ⟨2026, 12, 26⟩
      { AustrianLawLean.OoeProstG.Betrieb.beispielPeepShow with persoenlich := .offen } = some .offen := by decide

/-- **Frage:** Darf eine Person in Oberösterreich bei einem Hausbesuch Sexualdienstleistungen ausüben, wenn sich währenddessen
    ein Kind in der Wohnung aufhält?
    **Antwort:** Nein, ein Hausbesuch ist nur zulässig, wenn sich in der Wohnung keine Minderjährigen aufhalten (§ 13 mit § 3
    Abs 3 Z 2 Oö. SDLG). -/
theorem frage_ooe_hausbesuch :
    AustrianLawLean.OoeProstG.Betrieb.ausuebungVerboten ⟨2026, 12, 26⟩ (.wohnung true true) = some true := by decide

/-- **Frage:** Darf ein steirisches Bordell auf einer Plakatwand mit „Wir stellen ein!!!“ um „LadiestesterInnen“ werben?
    **Antwort:** Nein. Das LVwG Steiermark hat genau eine solche Ankündigung als verbotene Werbung und nicht als
    Stellenausschreibung gewertet (LVwG 30.9-3918/2024, § 3 Abs 4 Z 3 Stmk ProstG). -/
theorem frage_stmk_plakat :
    AustrianLawLean.StmkProstG.Betrieb.werbungVerboten ⟨2026, 12, 26⟩ .plakatOderWerbeflaeche = some .ja := by decide

/-- **Frage:** Kann eine GmbH in der Steiermark eine Bordellbewilligung bekommen?
    **Antwort:** Nein, nur natürliche Personen (§ 6 Stmk ProstG). -/
theorem frage_stmk_gmbh :
    AustrianLawLean.StmkProstG.Betrieb.persoenlichGeeignet ⟨2026, 12, 26⟩ false true true .ja = some .nein := by decide

/-- **Frage:** Eine volljährige Besucherin eines Kärntner Bordells wirkt sehr jung und hat keinen Ausweis dabei. Darf sie hinein?
    **Antwort:** Nein. Im Zweifelsfall ist der Zutritt zu untersagen, wenn die Volljährigkeit nicht nachgewiesen wird
    (§ 8 Abs 4 K-PRG). -/
theorem frage_ktn_ohne_ausweis :
    AustrianLawLean.KtnProstG.Betrieb.zutrittZuUntersagen ⟨2000, 1, 1⟩ ⟨2026, 12, 26⟩ true false = some true := by
  decide +kernel

/-- **Frage:** Reicht es in Kärnten, eine befristete Bordellbewilligung zu verlängern, ohne die Voraussetzungen neu zu prüfen?
    **Antwort:** Nein. Eine Verlängerung kennt das Gesetz nicht; der Antrag ist ein Neuantrag (LVwG Kärnten KLVwG-1854/5/2018).
    Dass dabei auch der Umkreis von 300 m neu geprüft wird, ist die Anwendung dieses Rechtssatzes auf § 11 K-PRG. -/
theorem frage_ktn_verlaengerung :
    AustrianLawLean.KtnProstG.Betrieb.antragsart ⟨2026, 12, 26⟩ .verlaengerung = some .neueBewilligung ∧
    AustrianLawLean.KtnProstG.Betrieb.abstandBeiVorhabenZuPruefen .neueBewilligung = some true := by decide

end AustrianLawLean.Fragen.ProstitutionBetrieb
