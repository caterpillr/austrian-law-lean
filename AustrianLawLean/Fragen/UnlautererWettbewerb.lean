import AustrianLawLean.UWG.Irrefuehrung
import AustrianLawLean.UWG.VergleichUndMedien
import AustrianLawLean.UWG.HaftungUndFristen
import AustrianLawLean.UWG.VerfahrenUndVeroeffentlichung
import AustrianLawLean.UWG.Strafbestimmungen
import AustrianLawLean.UWG.SchwarzeListe
import AustrianLawLean.UWG.VertriebUndAuszeichnungen
import AustrianLawLean.UWG.Ausverkauf
import AustrianLawLean.UWG.GeheimnisVerfuegung

/-!
# Fragen: Unlauterer Wettbewerb

Beispielfragen an die Module zum UWG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UnlautererWettbewerb

/-! ## Werbung und unlauterer Wettbewerb -/

open UWG.Irrefuehrung in
/-- **Frage:** Eine Firma wirbt mit „klimaneutral bis 2035“. Einen Plan gibt es, aber niemand von außen prüft ihn. Ist das erlaubt? **Antwort:** Nein, wenn die Werbung Kunden beeinflussen kann. Seit 27. September 2026 braucht ein solches Versprechen einen genauen, öffentlichen Plan, den unabhängige Fachleute regelmäßig prüfen (§ 2 Abs 3 Z 4 UWG). Fehlt die Prüfung, ist die Werbung irreführend. -/
theorem frage_klimaneutral :
    (Fall.zukunft klimaneutral2035).irrefuehrend .ja ⟨2026, 12, 1⟩ = some .ja ∧ (Fall.zukunft klimaneutral2035).irrefuehrend .nein ⟨2026, 12, 1⟩ = some .nein := by
  decide

open UWG.VergleichUndMedien in
/-- **Frage:** Darf ich in der Werbung schreiben, dass mein Kaffee zwei Euro weniger kostet als der von Firma M? **Antwort:** Ja, wenn es stimmt und nachprüfbar ist (§ 2a UWG). Reine Werturteile wie „schmeckt besser als der von M“ sind als Vergleich verboten. Auch irreführend oder herabsetzend darf der Vergleich nicht sein. -/
theorem frage_preisvergleich :
    preisvergleich.zulaessig = .besteht ∧ { preisvergleich with objektiv := .nein }.zulaessig = .ausgeschlossen ∧ { preisvergleich with verstoss := .ja }.zulaessig = .ausgeschlossen := by
  decide

open UWG.HaftungUndFristen in
/-- **Frage:** Ein Verkäufer in meinem Geschäft hat Kunden Falsches über ein Produkt erzählt. Ich habe nichts davon gewusst. Kann ich als Inhaberin geklagt werden? **Antwort:** Ja, auf Unterlassung, auch wenn Sie nichts davon wussten (§ 18 UWG). Schadenersatz schulden Sie nach § 18 nur, wenn Sie davon wussten oder wissen mussten. -/
theorem frage_verkaeufer :
    inhaberHaftet .unterlassung .unlautereWerbung .arbeitnehmer .ja .nein = .besteht ∧ inhaberHaftet .schadenersatz .unlautereWerbung .arbeitnehmer .ja .nein = .nichtGeregelt ∧ inhaberHaftet .schadenersatz .unlautereWerbung .arbeitnehmer .ja .ja = .besteht := by
  decide

open UWG.HaftungUndFristen in
/-- **Frage:** Am 4. März 2026 erschien ein irreführendes Zeitungsinserat eines Konkurrenten, am 12. März habe ich es gesehen. Kann ich im Oktober noch auf Unterlassung klagen? **Antwort:** Nein, nicht wegen dieses Inserats in der Zeitung. Ab Kenntnis haben Sie sechs Monate, hier bis Montag, 14. September 2026 (§ 20 Abs 1 UWG). Steht die Werbung aber noch auf der Website, läuft die Frist nicht, solange der Konkurrent sie entfernen kann (§ 20 Abs 2). -/
theorem frage_zu_spaet :
    let v : Grundlagen.Datum := ⟨2026, 3, 4⟩; let k := some (⟨2026, 3, 12⟩ : Grundlagen.Datum)
    unterlassungRechtzeitig v k .einmalig false ⟨2026, 9, 14⟩ = some .ja ∧ unterlassungRechtzeitig v k .einmalig false ⟨2026, 10, 1⟩ = some .nein ∧ unterlassungRechtzeitig v k (.dauertAn .ja) false ⟨2026, 10, 1⟩ = some .ja := by
  decide

open UWG.HaftungUndFristen in
/-- **Frage:** Ich bekomme aggressive Werbeanrufe von einer geheimen Nummer. Muss mir der Telefonanbieter sagen, wem sie gehört? **Antwort:** Nein, nach dem UWG hat ein Verbraucher diesen Anspruch nicht. Aber der Verein für Konsumenteninformation, die Arbeiterkammer oder der Schutzverband gegen unlauteren Wettbewerb können die Auskunft verlangen (§ 14a UWG). Sie müssen das schriftlich tun und ihren Verdacht begründen. -/
theorem frage_geheime_nummer :
    { geheimeNummer with werber := .andere }.auskunft = .nichtGeregelt ∧ geheimeNummer.auskunft = .besteht ∧ { geheimeNummer with werber := .kammerOderOegb }.auskunft = .besteht ∧ { geheimeNummer with werber := .schutzverband }.auskunft = .besteht ∧ { geheimeNummer with begruendet := false }.auskunft = .ausgeschlossen := by
  decide

open UWG.VerfahrenUndVeroeffentlichung in
/-- **Frage:** Ich habe den Prozess gegen die falsche Werbung eines Konkurrenten gewonnen. Muss er das Urteil in der Zeitung bezahlen? **Antwort:** Ja, wenn Sie es im Prozess beantragen und das Publikum aufgeklärt werden soll (§ 25 Abs 3 UWG). Haben Sie sich verglichen, spricht das Gericht keine Veröffentlichung zu. Die Kosten kann der Gegner auf Ihren Antrag vorauszahlen müssen, außer er weist nach, dass er das derzeit nicht kann. -/
theorem frage_urteil_in_der_zeitung :
    Prozessende.urteil.veroeffentlichung true true .ja = .besteht ∧ Prozessende.urteil.veroeffentlichung true false .ja = .nichtGeregelt ∧ Prozessende.vergleich.veroeffentlichung true true .ja = .nichtGeregelt ∧ vorauszahlung true .nein = .besteht ∧ vorauszahlung true .ja = .ausgeschlossen := by
  decide

open UWG.Strafbestimmungen StGB.Korruption in
/-- **Frage:** Ein Hersteller zahlt den Verkäufern im Elektromarkt heimlich Prämien, damit sie seine Geräte empfehlen. Ist das strafbar? **Antwort:** Ja, wenn die Verkäufer die Kunden dafür unsachlich beraten sollen: Dann ist es Bestechung nach § 10 UWG, für den Hersteller und für die Verkäufer. Ein Verkaufswettbewerb, der nur zu mehr Einsatz anspornt, reicht nicht (OGH 4 Ob 252/18i), übliches Trinkgeld auch nicht. Geht es um eine pflichtwidrige Rechtshandlung, gilt statt § 10 UWG der strengere § 309 StGB. -/
theorem frage_heimliche_praemie :
    heimlichePraemie.strafbar = .ja ∧ { heimlichePraemie with unlautereBevorzugung := .nein }.strafbar = .nein ∧ { heimlichePraemie with sozialUeblich := .ja }.strafbar = .nein ∧ { heimlichePraemie with nach309 := muster309 }.strafbar = .nein := by
  decide

/-! ## Schwarze Liste, Schneeballsystem, Ausverkauf, Geheimnisse -/

open UWG.SchwarzeListe in
/-- **Frage:** Auf einer Packung Kaffee steht „klimaneutral“. Die Firma kauft dafür echte Zertifikate für Aufforstung. Darf sie so werben? **Antwort:** Nein, seit 27. September 2026 nicht mehr gegenüber Verbrauchern (Z 4c der schwarzen Liste im Anhang zum UWG). Ein Produkt darf nicht als klimaneutral gelten, weil die Firma Emissionen ausgleicht. Dass die Zertifikate echt sind, ändert nichts. -/
theorem frage_klimaneutral_zertifikate :
    (Fall.klimaneutral .ja .ja .ja).verboten ⟨2026, 9, 27⟩ = some .ja ∧ (Fall.klimaneutral .ja .ja .ja).verboten ⟨2026, 9, 26⟩ = none ∧ (Fall.klimaneutral .ja .ja .nein).verboten ⟨2026, 9, 27⟩ = some .nein := by
  decide

open UWG.SchwarzeListe in
/-- **Frage:** Ein Geschäft wirbt groß mit „Handy gratis“. Erst im Kleingedruckten steht, dass ich dafür einen Vertrag mit monatlichen Kosten abschließen muss. Ist das erlaubt? **Antwort:** Nein, wenn die Werbung insgesamt den Eindruck macht, das Handy koste nichts (Z 20 der schwarzen Liste im Anhang zum UWG). Eine Aufklärung im Kleingedruckten reicht dann nicht (OGH RS0135297). Erlaubt ist „gratis“, wenn man gleich sieht, dass es zu einem bezahlten Vertrag gehört, oder wenn nur das Porto zu zahlen ist. -/
theorem frage_handy_gratis :
    let heute : Grundlagen.Datum := ⟨2026, 12, 25⟩
    (Fall.gratis .ja .ja .nein).verboten heute = some .ja ∧ (Fall.gratis .nein .ja .nein).verboten heute = some .nein ∧ (Fall.gratis .ja .ja .ja).verboten heute = some .nein := by
  decide

open UWG.VertriebUndAuszeichnungen in
/-- **Frage:** Ich habe 500 Euro in ein Schneeballsystem gezahlt und 120 Euro an Prämien bekommen. Bekomme ich mein Geld zurück? **Antwort:** Ja, 380 Euro, wenn Sie auf die Vorteile aus dem Vertrag verzichten oder sie zurückgeben (§ 27 UWG). Verträge, bei denen man nur etwas bekommt, wenn man neue Kunden wirbt, sind verboten. Wer solche Verträge anbietet, kann von Ihnen nichts zurückverlangen. -/
theorem frage_schneeball_geld_zurueck :
    dreiFreunde.schneeball .ja = .ja ∧ rueckforderung (dreiFreunde.schneeball .ja) .kunde .ja = .besteht ∧ rueckzahlungCent 50000 12000 = 38000 ∧ rueckforderung (dreiFreunde.schneeball .ja) .veranstalter .ja = .ausgeschlossen := by
  decide

open UWG.Ausverkauf in
/-- **Frage:** Ein Möbelhaus wirbt seit Monaten mit „Abverkauf, wir schließen!“, macht aber gar nicht zu. Ist das strafbar? **Antwort:** Ja, wenn die Behörde den Abverkauf nicht bewilligt hat (§§ 33a und 33c UWG). Schließt das Geschäft wirklich und fehlt nur die Bewilligung, ist es offen: Das österreichische Gesetz straft auch das, aber der Europäische Gerichtshof hat das bei einer früheren Fassung eingeschränkt. Ein gewöhnlicher Winterschlussverkauf braucht keine Bewilligung. -/
theorem frage_wir_schliessen :
    strafbarOhneVerfahren .schliessung false .ja = .ja ∧ strafbarOhneVerfahren .schliessung false .nein = .offen ∧ strafbarOhneVerfahren .sonstiger false .ja = .nein ∧ Grund.schliessung.verfahren = .bewilligung ∧ Grund.sonstiger.verfahren = .keines := by
  decide

open UWG.Ausverkauf in
/-- **Frage:** Mein Schuhgeschäft hatte bis 31. Jänner 2027 einen bewilligten Abverkauf wegen Schließung. Darf ich ein Jahr später im selben Ort wieder ein Schuhgeschäft aufmachen? **Antwort:** Nein, drei Jahre lang nicht, hier bis 31. Jänner 2030 (§ 33b UWG). In einer anderen Gemeinde dürfen Sie es, auch als Angestellte in einem Schuhgeschäft im selben Ort dürfen Sie arbeiten. In Härtefällen kann die Behörde eine Ausnahme machen. -/
theorem frage_wieder_aufsperren :
    let a : Ankuendigung := .bewilligt ⟨2027, 1, 31⟩
    gesperrt .inhaber .eroeffnen .ja false .schliessung a ⟨2028, 1, 31⟩ = some .ja ∧ gesperrt .inhaber .eroeffnen .ja false .schliessung a ⟨2030, 1, 31⟩ = some .ja ∧ gesperrt .inhaber .eroeffnen .ja false .schliessung a ⟨2030, 2, 1⟩ = some .nein ∧
    gesperrt .inhaber .eroeffnen .nein false .schliessung a ⟨2028, 1, 31⟩ = some .nein ∧ gesperrt .inhaber .angestellt .ja false .schliessung a ⟨2028, 1, 31⟩ = some .nein ∧ ausnahmeMoeglich .nein .nein .ja = .besteht := by
  decide

open UWG.GeheimnisVerfuegung in
/-- **Frage:** Ein früherer Mitarbeiter nutzt unsere geheime Kundenliste bei der Konkurrenz. Können wir das sofort stoppen, ohne auf das Urteil zu warten? **Antwort:** Ja, mit einer einstweiligen Verfügung, wenn Sie das Geheimnis und die Verletzung glaubhaft machen und das Verbot verhältnismäßig ist (§§ 26i und 26j UWG). Dazu gehört, dass Sie die Liste gut geschützt haben: Konnte der Mitarbeiter nach dem Ausscheiden noch monatelang darauf zugreifen, gibt es keine Verfügung (OGH 4 Ob 195/24s). Eine Sicherheit in Geld ersetzt die fehlenden Belege nicht. -/
theorem frage_kundenliste :
    kundenliste.verfuegung .unterlassung .ja .nein = .besteht ∧ { kundenliste with geheimnis := .nein }.verfuegung .unterlassung .ja .nein = .nichtGeregelt ∧ kundenliste.verfuegung .unterlassung .nein .nein = .ausgeschlossen := by
  decide

end AustrianLawLean.Fragen.UnlautererWettbewerb
