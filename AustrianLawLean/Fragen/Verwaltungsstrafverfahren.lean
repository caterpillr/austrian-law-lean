import AustrianLawLean.VStG.AbaenderungVonAmtsWegen52
import AustrianLawLean.VStG.VollzugFreiheitsstrafen53
import AustrianLawLean.VStG.GeldstrafenKosten54b
import AustrianLawLean.VStG.TilgungAnsprueche55
import AustrianLawLean.VStG.Jugendliche58

/-!
# Fragen: Verwaltungsstrafe bezahlen, verbüßen, löschen

Beispielfragen an die Module zu §§ 52a bis 62 und 64 VStG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verwaltungsstrafverfahren

open AustrianLawLean.Grundlagen (Datum)

/-! ## Geldstrafe -/

open VStG.GeldstrafenKosten54b AVG.Fristen in
/-- **Frage:** Ihre Geldstrafe wurde am Montag, dem 1. Juni 2026, rechtskräftig. Bis wann müssen Sie zahlen, und was
    passiert danach?
    **Antwort:** Bis Montag, den 15. Juni 2026. Danach kann die Behörde Sie mahnen, mit einer Frist von höchstens zwei
    Wochen. Die Mahnung kostet fünf Euro. Ist anzunehmen, dass Sie nicht zahlen wollen oder können, wird ohne Mahnung
    vollstreckt. -/
theorem frage_vstg_zahlungsfrist :
    zahlungsfristEnde kalender2026 (tagNr 2026 6 1) = tagNr 2026 6 15 ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 16) false .nein none = .mahnbar ∧
    mahnkostenCent ⟨2026, 6, 16⟩ = some 500 ∧ mahnfristHoechstensZweiWochen 15 = false ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 16) false .ja none = .sofortVollstreckenOhneMahnung := by
  decide

open VStG.GeldstrafenKosten54b in
/-- **Frage:** Sie können Ihre Strafe nicht auf einmal zahlen. Haben Sie ein Recht auf Raten?
    **Antwort:** Ja, wenn Ihnen die sofortige Zahlung aus wirtschaftlichen Gründen nicht zumutbar ist und Sie einen
    Antrag stellen. Dann muss die Behörde Aufschub oder Teilzahlung bewilligen. Sind Sie mit zwei Raten in Verzug,
    wird der gesamte Rest sofort fällig. -/
theorem frage_vstg_raten :
    zahlungserleichterungGeschuldet true .ja = .ja ∧ zahlungserleichterungGeschuldet false .ja = .nein ∧
    terminsverlust 2 = true ∧ terminsverlust 1 = false := by
  decide

open VStG.GeldstrafenKosten54b in
/-- **Frage:** Was kostet Sie das Verfahren zusätzlich zu einer Geldstrafe von 50 Euro oder von 300 Euro?
    **Antwort:** Bei 50 Euro kostet es 10 Euro, bei 300 Euro 30 Euro. Der Beitrag ist ein Zehntel der Strafe,
    mindestens aber 10 Euro. Barauslagen wie Sachverständige können dazukommen. -/
theorem frage_vstg_verfahrenskosten :
    kostenbeitragCent 50 0 = 1000 ∧ kostenbeitragCent 300 0 = 3000 ∧ barauslagenErsatz false .nein = .ja := by
  decide

/-! ## Freiheitsstrafe und Jugendliche -/

open VStG.VollzugFreiheitsstrafen53 in
/-- **Frage:** Sie sollen eine Verwaltungsfreiheitsstrafe antreten, verlieren dadurch aber Ihre Arbeit. Kann der Vollzug
    aufgeschoben werden?
    **Antwort:** Ja, die Behörde kann aufschieben, wenn Sie einen Antrag stellen und Ihr Erwerb gefährdet wäre. Ein
    Anspruch darauf besteht dadurch nicht. Fürchtet die Behörde eine Flucht, ist der Aufschub ausgeschlossen. Waren
    Sie in den letzten sechs Monaten schon sechs Wochen ununterbrochen in Verwaltungshaft, muss aufgeschoben werden,
    außer Sie stimmen zu. -/
theorem frage_vstg_aufschub :
    aufschubErlaubt true .ja .nein .nein .nein = .ja ∧ aufschubErlaubt true .ja .nein .nein .ja = .nein ∧
    zwingenderAufschub 42 false = true ∧ zwingenderAufschub 42 true = false := by
  decide

open VStG.Jugendliche58 in
/-- **Frage:** Ihr 15-jähriges Kind hat eine Verwaltungsübertretung begangen. Kann es dafür eingesperrt werden?
    **Antwort:** Nein. Über Jugendliche, die zur Tatzeit noch nicht 16 sind, darf keine Freiheitsstrafe verhängt
    werden. Ab 16 sind aus besonderen Gründen höchstens zwei Wochen möglich. -/
theorem frage_vstg_jugendliche :
    freiheitsstrafeZulaessig (stufe ⟨2010, 6, 15⟩ ⟨2026, 3, 1⟩) 1 .ja = some .nein ∧
    freiheitsstrafeZulaessig .ab16 14 .ja = some .ja ∧ freiheitsstrafeZulaessig .ab16 15 .ja = some .nein := by
  decide

/-! ## Nach der Strafe -/

open VStG.TilgungAnsprueche55 in
/-- **Frage:** Ihre Verwaltungsstrafe ist seit dem 2. März 2021 rechtskräftig. Darf die Behörde sie 2026 noch bei der
    Strafhöhe berücksichtigen?
    **Antwort:** Ab dem 3. März 2026 nicht mehr, denn dann sind fünf Jahre abgelaufen und die Strafe ist getilgt. Am
    2. März 2026 ist sie noch nicht getilgt. Bei der Frage, ob Sie vorsätzlich gehandelt haben, darf sie nach dem VwGH noch eine
    Rolle spielen. -/
theorem frage_vstg_tilgung :
    getilgt ⟨2021, 3, 2⟩ ⟨2026, 3, 2⟩ = false ∧ getilgt ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ = true ∧
    verwendbar true .strafbemessung = .nein ∧ verwendbar true .subjektiveTatseite = .ja := by
  decide

open VStG.AbaenderungVonAmtsWegen52 in
/-- **Frage:** Ein rechtskräftiger Strafbescheid ist offenkundig falsch. Können Sie verlangen, dass die Behörde ihn
    aufhebt?
    **Antwort:** Nein, ein Anspruch darauf besteht nicht. Die Behörde kann aber von sich aus aufheben, wenn das Gesetz
    offenkundig zu Ihrem Nachteil verletzt wurde und keine Beschwerde mehr möglich ist. -/
theorem frage_vstg_aufhebung :
    anspruchAufAufhebung = false ∧ aufhebungErlaubt .behoerde false .ja .ja = .ja := by
  decide

end AustrianLawLean.Fragen.Verwaltungsstrafverfahren
