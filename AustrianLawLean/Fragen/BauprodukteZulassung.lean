import AustrianLawLean.BgldBauprodG.Zulassung
import AustrianLawLean.NOeBauprodG.Zulassung
import AustrianLawLean.StmkBauprodG.Zulassung
import AustrianLawLean.VbgBauprodG.Zulassung
import AustrianLawLean.WrBauprodG.Zulassung

/-!
# Fragen: Verwendung, Bereitstellung und Zulassung von Bauprodukten in fünf Ländern

Beispielfragen an die Module `BgldBauprodG.Zulassung`, `NOeBauprodG.Zulassung`, `StmkBauprodG.Zulassung`,
`VbgBauprodG.Zulassung` und `WrBauprodG.Zulassung`. Was in den
Baustofflisten steht und ob ein Produkt ihnen entspricht, gibt der Aufrufer an; hier jeweils so, wie die Frage es
beschreibt. Stand: Landesrecht laut RIS am 30. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BauprodukteZulassung

open AustrianLawLean.NOeBauprodG.Zulassung in
/-- **Frage:** Sie wollen in Niederösterreich ein serienmäßig hergestelltes Bauprodukt der Baustoffliste ÖA verkaufen, das eine Bautechnische Zulassung hat, vom Regelwerk aber wesentlich abweicht und kein Einbauzeichen trägt. Dürfen Sie das?
**Antwort:** Nein, dafür fehlt das Einbauzeichen. Für zugelassene Produkte verlangt der Text die Zulassung und das Zeichen. Klären Sie zuerst die Registrierung, denn nur sie berechtigt zum Anbringen (§§ 4 Abs 1 und 9 Abs 1 NÖ Bauprodukte- und Marktüberwachungsgesetz 2013). -/
theorem frage_noe_ohne_zeichen_markt :
    bereitstellungOeA ⟨2026, 3, 1⟩ ⟨true, .nein, true, false⟩ = .nichtErfuellt := by
  decide

open AustrianLawLean.BgldBauprodG.Zulassung in
/-- **Frage:** Sie möchten im Burgenland ein Serienprodukt einbauen, das der Baustoffliste ÖA entspricht, aber kein Einbauzeichen ÜA trägt. Darf es verwendet werden?
**Antwort:** Das ist offen. Strafbar ist das Verwenden ohne das erforderliche Zeichen. Der Satzteil über das Einbauzeichen steht in der Ziffer zur Bautechnischen Zulassung, und ob er auch für Produkte gilt, die dem Regelwerk entsprechen, sagt der Text nicht eindeutig. Verwenden Sie zur Sicherheit ein Produkt mit Zeichen oder fragen Sie die Baubehörde (§§ 6 und 26 Abs 1 Z 5 Burgenländisches Bauprodukte- und Marktüberwachungsgesetz 2016). -/
theorem frage_bgld_ohne_zeichen :
    verwendungOeA ⟨2026, 3, 1⟩ ⟨true, .ja, false, false⟩ = .offen := by
  decide

open AustrianLawLean.StmkBauprodG.Zulassung in
/-- **Frage:** Sie verbauen in der Steiermark ein Serienprodukt der Baustoffliste ÖA, das dem Regelwerk entspricht und das Einbauzeichen trägt. Erfüllt es die Voraussetzungen für die Verwendung?
**Antwort:** Ja, die Voraussetzungen dieser Bestimmung sind erfüllt. Andere Vorschriften, etwa des Baugesetzes, bleiben daneben zu beachten (§ 5 Steiermärkisches Bauprodukte- und Marktüberwachungsgesetz 2013). -/
theorem frage_stmk_zeichen :
    verwendungOeA ⟨2026, 3, 1⟩ ⟨true, .ja, false, true⟩ = .erfuellt := by
  decide

open AustrianLawLean.StmkBauprodG.Zulassung in
/-- **Frage:** Sie haben in der Steiermark am 2. März 2026 die Registrierung eines Bauprodukts mit mängelfreien Unterlagen beantragt. Ist die Behörde am 5. Mai 2026 noch innerhalb ihrer Entscheidungsfrist?
**Antwort:** Nein. Die Behörde muss unverzüglich entscheiden, spätestens zwei Monate nach Einlangen; der 2. Mai 2026 ist ein Samstag, und die Frist endet spätestens mit Ablauf des Montags, 4. Mai. Ob sie erst an diesem Montag oder schon am Samstag endet, ist offen (§ 8 Abs 4 Steiermärkisches Bauprodukte- und Marktüberwachungsgesetz 2013). -/
theorem frage_stmk_registrierung_frist :
    registrierungsfristLaeuft ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = some .nein := by
  decide +kernel

open AustrianLawLean.VbgBauprodG.Zulassung in
/-- **Frage:** Sie bekommen in Vorarlberg am 1. März 2026 eine Bautechnische Zulassung. Kann sie bis 1. März 2032 befristet werden?
**Antwort:** Nein. Die Zulassung ist auf höchstens fünf Jahre zu befristen, hier also längstens bis 1. März 2031; eine Verlängerung müssen Sie vor Ablauf beantragen (§ 14 Abs 4 Vorarlberger Bauproduktegesetz). -/
theorem frage_vbg_zulassung_sechs_jahre :
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2032, 3, 1⟩ = some false := by
  decide

open AustrianLawLean.VbgBauprodG.Zulassung in
/-- **Frage:** Ihre Vorarlberger Zulassung wurde am 28. Februar 2022 erteilt und läuft am Freitag, 27. Februar 2026, ab. Ist Ihr Verlängerungsantrag rechtzeitig, wenn Sie ihn erst am Samstag, 28. Februar, persönlich bei der Behörde abgeben?
**Antwort:** Nein. Der Antrag muss vor Ablauf gestellt werden, und der letzte Tag war der Freitag (§ 14 Abs 4 Vorarlberger Bauproduktegesetz). -/
theorem frage_vbg_verlaengerung :
    verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein := by
  decide +kernel

open AustrianLawLean.WrBauprodG.Zulassung in
/-- **Frage:** Sie lassen in Wien ein einzelnes Bauteil nach Maß fertigen, nicht in Serie. Gilt dafür die Verwendungsregel für Produkte der Baustoffliste ÖA samt Einbauzeichen?
**Antwort:** Nein, dieser Abschnitt gilt nur für Produkte, die in Serie oder serienähnlich hergestellt werden. Ob das Bauteil eingebaut werden darf, richtet sich dann nach anderen Vorschriften (§ 1 Abs 2 und § 5 Wiener Bauproduktegesetz 2013). -/
theorem frage_wr_einzelstueck :
    verwendungOeA ⟨2026, 3, 1⟩ ⟨false, .ja, false, false⟩ = .nichtGeregelt := by
  decide

open AustrianLawLean.WrBauprodG.Zulassung in
/-- **Frage:** Sie vertreten einen Hersteller und haben Ihren Geschäftssitz außerhalb des Europäischen Wirtschaftsraums. Können Sie in Wien für ihn eine Bautechnische Zulassung beantragen?
**Antwort:** Nein. Die Vertretung braucht einen Geschäftssitz in einem Mitgliedstaat des EWR (§ 14 Abs 1 Wiener Bauproduktegesetz 2013). -/
theorem frage_wr_zulassung_vertreter :
    antragVoraussetzungen ⟨2026, 3, 1⟩ false false true false .ja .nein .nein = .nichtErfuellt := by
  decide

open AustrianLawLean.BgldBauprodG.Zulassung in
/-- **Frage:** Sie führen aus einem anderen EU-Staat ein rechtmäßig in Serie hergestelltes Bauprodukt ein, das von der Baustoffliste ÖA wesentlich abweicht und keine Zulassung hat und für das es keine harmonisierte europäische Vorschrift gibt. Akkreditierte Stellen bestätigen gleichwertige Normen, und das Bauwerk erfüllt damit die wesentlichen Anforderungen. Kann es im Burgenland registriert werden?
**Antwort:** Ja, wenn die Baustoffliste ÖA für dieses Produkt eine Registrierung vorsieht; dann braucht es keine Bautechnische Zulassung (§ 8 Abs 2 und 5 Burgenländisches Bauprodukte- und Marktüberwachungsgesetz 2016). -/
theorem frage_bgld_eu_ware :
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true true true ⟨true, .nein, false, false⟩ .ja .ja = .erfuellt := by
  decide

open AustrianLawLean.NOeBauprodG.Zulassung in
/-- **Frage:** Sie wollen in Niederösterreich ein Produkt verbauen, für das eine harmonisierte Norm aus der Baustoffliste ÖE gilt, das aber keine CE-Kennzeichnung trägt. Die Norm ist nach dem EU-Recht weiter anzuwenden. Darf es verwendet werden?
**Antwort:** Nein. Solche Produkte dürfen nur mit CE-Kennzeichnung und entsprechend den in der Baustoffliste ÖE kundgemachten Anforderungen verwendet werden (§ 10 NÖ Bauprodukte- und Marktüberwachungsgesetz 2013). -/
theorem frage_noe_ce_fehlt :
    verwendungOeE ⟨2026, 3, 1⟩ ⟨false, .ja, false⟩ = .nichtErfuellt := by
  decide

end AustrianLawLean.Fragen.BauprodukteZulassung
