import AustrianLawLean.UWG.Irrefuehrung
import AustrianLawLean.UWG.VergleichUndMedien
import AustrianLawLean.UWG.HaftungUndFristen
import AustrianLawLean.UWG.VerfahrenUndVeroeffentlichung
import AustrianLawLean.UWG.Strafbestimmungen

/-!
# Fragen: Unlauterer Wettbewerb

Beispielfragen an die Module zum UWG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UnlautererWettbewerb

/-! ## Werbung und unlauterer Wettbewerb -/

open UWG.Irrefuehrung in
/-- **Frage:** Eine Firma wirbt mit ‚klimaneutral bis 2035‘. Einen Plan gibt es, aber niemand von außen prüft ihn. Ist das erlaubt? **Antwort:** Nein, wenn die Werbung Kunden beeinflussen kann (§ 2 Abs 3 Z 4 UWG). Seit 27. September 2026 braucht so ein Versprechen klare, öffentliche und überprüfbare Zusagen und einen realistischen Plan mit messbaren Zielen. Unabhängige Fachleute müssen ihn regelmäßig prüfen, und die Kunden müssen das Ergebnis sehen können. -/
theorem frage_klimaneutral :
    (Fall.zukunft klimaneutral2035).irrefuehrend .ja ⟨2026, 12, 1⟩ = some .ja ∧ (Fall.zukunft klimaneutral2035).irrefuehrend .nein ⟨2026, 12, 1⟩ = some .nein := by
  decide

open UWG.VergleichUndMedien in
/-- **Frage:** Dürfen Sie in der Werbung schreiben, dass Ihr Kaffee zwei Euro weniger kostet als der von Firma M? **Antwort:** Ja, wenn es stimmt und man es nachprüfen kann (§ 2a UWG). Der Vergleich darf nicht irreführen oder die andere Firma schlechtmachen. Ein Vergleich, der nur auf Ihrem Geschmacksurteil beruht wie ‚schmeckt besser als der von M‘, ist in der Werbung in der Regel verboten. -/
theorem frage_preisvergleich :
    preisvergleich.zulaessig = .besteht ∧ { preisvergleich with objektiv := .nein }.zulaessig = .ausgeschlossen ∧ { preisvergleich with verstoss := .ja }.zulaessig = .ausgeschlossen := by
  decide

open UWG.HaftungUndFristen in
/-- **Frage:** Ein Verkäufer in Ihrem Geschäft hat Kunden Falsches über ein Produkt erzählt. Sie haben nichts davon gewusst. Können Sie als Inhaberin geklagt werden? **Antwort:** Ja, auf Unterlassung, auch wenn Sie nichts davon wussten (§ 18 UWG). Schadenersatz schulden Sie nach § 18 nur, wenn Sie davon wussten oder wissen mussten. -/
theorem frage_verkaeufer :
    inhaberHaftet .unterlassung .unlautereWerbung .arbeitnehmer .ja .nein = .besteht ∧ inhaberHaftet .schadenersatz .unlautereWerbung .arbeitnehmer .ja .nein = .nichtGeregelt ∧ inhaberHaftet .schadenersatz .unlautereWerbung .arbeitnehmer .ja .ja = .besteht := by
  decide

open UWG.HaftungUndFristen in
/-- **Frage:** Am 4. März 2026 erschien ein irreführendes Zeitungsinserat eines Konkurrenten, am 12. März haben Sie es gesehen. Können Sie im Oktober noch auf Unterlassung klagen? **Antwort:** Nein, nicht wegen dieses Inserats in der Zeitung. Ab Kenntnis haben Sie sechs Monate, hier bis Montag, 14. September 2026 (§ 20 Abs 1 UWG). Steht die Werbung aber noch auf der Website, läuft die Frist nicht, solange der Konkurrent sie entfernen kann (§ 20 Abs 2). -/
theorem frage_zu_spaet :
    let v : Grundlagen.Datum := ⟨2026, 3, 4⟩; let k := some (⟨2026, 3, 12⟩ : Grundlagen.Datum)
    unterlassungRechtzeitig v k .einmalig false ⟨2026, 9, 14⟩ = some .ja ∧ unterlassungRechtzeitig v k .einmalig false ⟨2026, 10, 1⟩ = some .nein ∧ unterlassungRechtzeitig v k (.dauertAn .ja) false ⟨2026, 10, 1⟩ = some .ja := by
  decide

open UWG.HaftungUndFristen in
/-- **Frage:** Sie bekommen aggressive Werbeanrufe von einer geheimen Nummer. Muss Ihnen der Telefonanbieter sagen, wem sie gehört? **Antwort:** Nein, nach dem UWG haben Sie als Verbraucher diesen Anspruch nicht. Bestimmte Stellen können die Auskunft aber verlangen, zum Beispiel der Verein für Konsumenteninformation, die Arbeiterkammer oder der Schutzverband gegen unlauteren Wettbewerb (§ 14a UWG). Sie müssen das schriftlich tun und ihren Verdacht begründen. -/
theorem frage_geheime_nummer :
    { geheimeNummer with werber := .andere }.auskunft = .nichtGeregelt ∧ geheimeNummer.auskunft = .besteht ∧ { geheimeNummer with werber := .kammerOderOegb }.auskunft = .besteht ∧ { geheimeNummer with werber := .schutzverband }.auskunft = .besteht ∧ { geheimeNummer with begruendet := false }.auskunft = .ausgeschlossen := by
  decide

open UWG.VerfahrenUndVeroeffentlichung in
/-- **Frage:** Sie haben den Prozess gegen die falsche Werbung eines Konkurrenten gewonnen. Muss er bezahlen, dass das Urteil in der Zeitung steht? **Antwort:** Ja, wenn Sie auf Unterlassung geklagt haben, es im Prozess beantragen und die Öffentlichkeit aufgeklärt werden soll (§ 25 Abs 3 UWG). Zuerst zahlen Sie und verlangen das Geld dann zurück. Auf Ihren Antrag kann das Gericht dem Gegner auftragen, die Kosten vorauszuzahlen, außer er kann das derzeit nicht. Haben Sie sich verglichen, spricht das Gericht keine Veröffentlichung zu. -/
theorem frage_urteil_in_der_zeitung :
    Prozessende.urteil.veroeffentlichung true true .ja = .besteht ∧ Prozessende.urteil.veroeffentlichung true false .ja = .nichtGeregelt ∧ Prozessende.vergleich.veroeffentlichung true true .ja = .nichtGeregelt ∧ vorauszahlung false .nein = .nichtGeregelt ∧ vorauszahlung true .nein = .besteht ∧ vorauszahlung true .ja = .ausgeschlossen := by
  decide

open UWG.Strafbestimmungen StGB.Korruption in
/-- **Frage:** Ein Hersteller zahlt den Verkäufern im Elektromarkt heimlich Prämien, damit sie seine Geräte empfehlen. Ist das strafbar? **Antwort:** Ja, wenn die Verkäufer die Kunden dafür unsachlich beraten sollen (§ 10 UWG). Das gilt für den Hersteller und für die Verkäufer. Ein bloßer Verkaufswettbewerb oder übliches Trinkgeld reicht nicht. Bestraft wird nur, wenn ein Mitbewerber oder ein Unternehmerverband es verlangt. Geht es um eine pflichtwidrige Rechtshandlung, gilt statt § 10 UWG der strengere § 309 StGB. -/
theorem frage_heimliche_praemie :
    heimlichePraemie.strafbar = .ja ∧ { heimlichePraemie with unlautereBevorzugung := .nein }.strafbar = .nein ∧ { heimlichePraemie with sozialUeblich := .ja }.strafbar = .nein ∧ { heimlichePraemie with nach309 := muster309 }.strafbar = .nein ∧ Tat.bestechung.verfolgung ⟨2026, 12, 25⟩ = some .verlangenMitbewerber := by
  decide

end AustrianLawLean.Fragen.UnlautererWettbewerb
