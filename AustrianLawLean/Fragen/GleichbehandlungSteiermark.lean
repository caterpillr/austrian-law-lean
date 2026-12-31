import AustrianLawLean.StmkLGlBG.Foerderung
import AustrianLawLean.StmkLGlBG.Organe
import AustrianLawLean.StmkLGlBG.Berichte

/-!
# Fragen: Gleichbehandlung in der Steiermark: Ausschreibung, Auswahl, Stellen, und Berichte

Beispielfragen an `StmkLGlBG.Foerderung`, `StmkLGlBG.Organe` und `StmkLGlBG.Berichte`. Die Antworten gelten
in der Fassung vom 31. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GleichbehandlungSteiermark

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Eine Gemeinde in der Steiermark schreibt eine Stelle aus, ohne das Mindestentgelt zu nennen. Genügt das?
    **Antwort:** Nein. Die Ausschreibung muss das für die Stelle gebührende Mindestentgelt bekannt geben (§ 7 Abs 3 StLGBG 2023). -/
theorem frage_ausschreibung_mindestentgelt :
    AustrianLawLean.StmkLGlBG.Foerderung.Mangel.keinMindestentgelt ∈
      AustrianLawLean.StmkLGlBG.Foerderung.feststehendeMaengel ⟨.nein, .nein, true, .nein, false⟩ := by
  decide

/-- **Frage:** Sie haben in der Steiermark eine Ausschreibung an die Gleichbehandlungsbeauftragte geschickt. Seit zehn Arbeitstagen
kam kein Einwand. Dürfen Sie die Stelle jetzt ausschreiben?
    **Antwort:** Ja, nach zehn Arbeitstagen ohne Einwände kann die Ausschreibung kundgemacht werden (§ 7 Abs 4 StLGBG 2023). -/
theorem frage_ausschreibung_zehn_tage :
    AustrianLawLean.StmkLGlBG.Foerderung.kundmachung true 10 none = .darfKundgemacht := by decide

/-- **Frage:** Sie führen eine Dienststelle beim Land Steiermark. Wollen Sie sich als Kontaktperson für Gleichbehandlung bestellen
lassen: Geht das?
    **Antwort:** Nein. Vertreterinnen und Vertreter des Dienstgebers, auch Dienststellenleitungen, dürfen nicht bestellt werden
    (§ 47 Abs 6 mit § 3 Z 3 StLGBG 2023). -/
theorem frage_kontaktperson_leitung :
    AustrianLawLean.StmkLGlBG.Organe.bestellbar ⟨true, false, .nein⟩ = .nein := by decide

/-- **Frage:** Ihre Gemeinde in der Steiermark hat 16 Bedienstete. Muss sie eine Kontaktperson für Gleichbehandlung bestellen?
    **Antwort:** Ja. Ab fünfzehn Bediensteten hat der Gemeinderat eine Kontaktperson auf fünf Jahre zu bestellen (§ 47 Abs 4 StLGBG
    2023). -/
theorem frage_kontaktperson_gemeinde :
    AustrianLawLean.StmkLGlBG.Organe.kontaktpersonPflicht 16 = .ja := by decide

/-- **Frage:** Ihre Gemeinde in der Steiermark hat 120 Bedienstete. Muss sie 2027 einen Bericht über das Entgeltgefälle zwischen den
Geschlechtern erstellen?
    **Antwort:** Nein, erstmals 2031. Gemeinden mit 100 bis 149 Bediensteten berichten ab 2031 alle drei Jahre, jeweils bis zum
    7. Juni (§§ 51a, 57b Abs 2 StLGBG 2023). -/
theorem frage_einkommensbericht_klein :
    AustrianLawLean.StmkLGlBG.Berichte.berichtPflicht 120 2027 = .keiner ∧
    AustrianLawLean.StmkLGlBG.Berichte.berichtPflicht 120 2031 = .faellig ⟨2031, 6, 7⟩ := by decide

/-- **Frage:** Sie sind Bedienstete beim Land Steiermark und verlangen Auskunft über Ihr Entgelt und den Durchschnitt Ihrer Gruppe
nach Geschlecht. Am 3. März 2027 haben Sie gefragt. Muss die Gleichbehandlungsbeauftragte bis zum 3. Mai 2027 schriftlich antworten?
    **Antwort:** Ja, innerhalb von zwei Monaten, soweit der Dienstgeber die Angaben nicht schon anders geliefert hat (§ 44 Abs 1 Z 15
    StLGBG 2023). -/
theorem frage_entgeltauskunft :
    AustrianLawLean.StmkLGlBG.Berichte.entgeltAuskunftRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 5, 3⟩ = some .ja ∧
    AustrianLawLean.StmkLGlBG.Berichte.entgeltAuskunftRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.GleichbehandlungSteiermark
