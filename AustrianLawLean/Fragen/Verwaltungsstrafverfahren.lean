import AustrianLawLean.VStG.AbaenderungVonAmtsWegen52
import AustrianLawLean.VStG.VollzugFreiheitsstrafen53
import AustrianLawLean.VStG.GeldstrafenKosten54b
import AustrianLawLean.VStG.TilgungAnsprueche55
import AustrianLawLean.VStG.Jugendliche58
import AustrianLawLean.VStG.Festnahme34b
import AustrianLawLean.VwGVG.Kosten

/-!
# Fragen: Verwaltungsstrafe bezahlen, verbüßen, löschen

Beispielfragen an die Module zu §§ 52a bis 62 und 64 VStG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verwaltungsstrafverfahren

open AustrianLawLean.Grundlagen (Datum)

/-! ## Geldstrafe -/

open VStG.GeldstrafenKosten54b AVG.Fristen in
/-- **Frage:** Ihre Geldstrafe wurde am Montag, dem 1. Juni 2026, rechtskräftig. Reicht eine Zahlung am 15. Juni?
    **Antwort:** Ja, die Frist von zwei Wochen endet an diesem Tag. Danach kann die Behörde Sie mit einer Frist von
    höchstens zwei Wochen mahnen. Die Mahnung kostet fünf Euro. Ist anzunehmen, dass Sie nicht zahlen wollen oder
    können, wird ohne Mahnung vollstreckt. -/
theorem frage_vstg_zahlungsfrist :
    zahlungsfristEnde kalender2026 (tagNr 2026 6 1) = some (tagNr 2026 6 15) ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 16) false false .nein none = .mahnbar ∧
    mahnkostenCent ⟨2026, 6, 16⟩ = some 500 ∧ mahnfristHoechstensZweiWochen 15 = false ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 16) false false .ja none
      = .sofortVollstreckenOhneMahnung := by
  decide

open VStG.GeldstrafenKosten54b in
/-- **Frage:** Sie können Ihre Strafe nicht auf einmal zahlen. Haben Sie ein Recht auf Raten?
    **Antwort:** Nein, nicht unbedingt auf Raten. Ist Ihnen die sofortige Zahlung wirtschaftlich nicht zumutbar, muss
    die Behörde auf Antrag Aufschub oder Teilzahlung bewilligen. Ist die Strafe uneinbringlich, gibt es beides nicht.
    Bei bewilligten Raten wird der Rest sofort fällig, wenn Sie mit zwei Raten in Verzug sind. -/
theorem frage_vstg_raten :
    zahlungserleichterungGeschuldet true .nein .ja = .ja ∧ zahlungserleichterungGeschuldet false .nein .ja = .nein ∧
    zahlungserleichterungGeschuldet true .ja .ja = .nein ∧ terminsverlust 2 = true ∧ terminsverlust 1 = false := by
  decide

open VStG.GeldstrafenKosten54b in
/-- **Frage:** Sie bekommen ein Straferkenntnis über 50 Euro. Kommen Kosten dazu?
    **Antwort:** Ja, ein Beitrag von 10 Euro. Er ist ein Zehntel der Strafe, mindestens aber 10 Euro. Bei einer
    Strafverfügung kommt er nicht dazu. Weist das Verwaltungsgericht Ihre Beschwerde ab, kommen noch 20 Prozent,
    mindestens 10 Euro, hinzu. Auch Barauslagen wie für Sachverständige können anfallen. -/
theorem frage_vstg_verfahrenskosten :
    kostenbeitragCent .ordentlich 50 0 = 1000 ∧ kostenbeitragCent .ordentlich 300 0 = 3000 ∧
    kostenbeitragCent .strafverfuegung 50 0 = 0 ∧ VwGVG.Kosten.beitragCent ⟨5000, 0⟩ = 1000 ∧
    barauslagenErsatz false .nein = .ja := by
  decide

/-! ## Freiheitsstrafe und Jugendliche -/

open VStG.VollzugFreiheitsstrafen53 in
/-- **Frage:** Sie sollen eine Verwaltungsfreiheitsstrafe antreten, verlieren dadurch aber Ihre Arbeit. Kann der Vollzug
    aufgeschoben werden?
    **Antwort:** Ja, die Behörde kann auf Antrag aufschieben, wenn Ihr Erwerb gefährdet wäre. Ein Anspruch darauf
    besteht dadurch nicht. Waren Sie in den letzten sechs Monaten sechs Wochen ununterbrochen in Verwaltungshaft, muss
    aufgeschoben werden, außer Sie stimmen zu. Bei Fluchtgefahr ist jeder Aufschub ausgeschlossen. -/
theorem frage_vstg_aufschub :
    aufschubErlaubt true .ja .nein .nein .nein = .ja ∧ aufschubErlaubt true .ja .nein .nein .ja = .nein ∧
    zwingenderAufschub 42 false .nein = .ja ∧ zwingenderAufschub 42 true .nein = .nein ∧
    zwingenderAufschub 42 false .ja = .nein := by
  decide

open VStG.Jugendliche58 in
/-- **Frage:** Ihr 15-jähriges Kind hat eine Verwaltungsübertretung begangen. Darf als Strafe eine Freiheitsstrafe
    verhängt werden?
    **Antwort:** Nein, nicht, wenn das Kind zur Tatzeit noch nicht 16 war. Ob eine Ersatzfreiheitsstrafe festgesetzt
    werden darf, sagt das Gesetz nicht klar; vollzogen wird sie an unter 16-Jährigen nicht. Eine Festnahme bleibt
    möglich. -/
theorem frage_vstg_jugendliche :
    freiheitsstrafeZulaessig (stufe ⟨2010, 6, 15⟩ ⟨2026, 3, 1⟩) 1 .ja .ja .ja = some .nein ∧
    ersatzfreiheitsstrafeImRahmen (stufe ⟨2010, 6, 15⟩ ⟨2026, 3, 1⟩) 1 = none ∧
    VStG.VollzugFreiheitsstrafen53.vollzugUnzulaessig ⟨2010, 6, 15⟩ ⟨2026, 3, 1⟩ .nein .nein = .ja ∧
    VStG.Festnahme34b.festnahmeErlaubt ⟨true, .ja, .ja, .ja, .ja, .ja, .nein, .nein, .nein⟩ = .ja := by
  decide

/-! ## Nach der Strafe -/

open VStG.TilgungAnsprueche55 in
/-- **Frage:** Ihre Verwaltungsstrafe ist seit dem 2. März 2021 rechtskräftig. Darf die Behörde sie ab dem 3. März 2026
    noch bei der Strafhöhe berücksichtigen?
    **Antwort:** Nein, dann sind fünf Jahre abgelaufen und die Strafe ist getilgt. Am 2. März 2026 ist sie es noch
    nicht. Bei der Frage, ob Sie vorsätzlich gehandelt haben, darf sie nach dem Verwaltungsgerichtshof noch eine Rolle
    spielen. -/
theorem frage_vstg_tilgung :
    getilgt ⟨2021, 3, 2⟩ ⟨2026, 3, 2⟩ = some false ∧ getilgt ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ = some true ∧
    verwendbar true .strafbemessung = some .nein ∧ verwendbar true .subjektiveTatseite = some .ja := by
  decide

open VStG.AbaenderungVonAmtsWegen52 in
/-- **Frage:** Ein rechtskräftiger Strafbescheid ist offenkundig falsch. Können Sie verlangen, dass die Behörde ihn
    aufhebt?
    **Antwort:** Nein, ein Anspruch darauf besteht nicht. Die Behörde kann aber von sich aus aufheben, wenn das Gesetz
    offenkundig zu Ihrem Nachteil verletzt wurde und keine Beschwerde mehr möglich ist. -/
theorem frage_vstg_aufhebung :
    aufhebungErlaubt .behoerde false .ja .ja = .ja ∧ aufhebungErlaubt .behoerde true .ja .ja = .nein := by
  decide

end AustrianLawLean.Fragen.Verwaltungsstrafverfahren
