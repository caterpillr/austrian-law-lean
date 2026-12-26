import AustrianLawLean.StVO.Abschleppen
import AustrianLawLean.StVO.Anrainerpflichten
import AustrianLawLean.StVO.Beschlagnahme
import AustrianLawLean.StVO.Kameraueberwachung
import AustrianLawLean.StVO.SpielUndWintersport
import AustrianLawLean.StVO.Strafkatalog
import AustrianLawLean.StVO.Strafverfahren
import AustrianLawLean.StVO.Strassenaufsicht
import AustrianLawLean.StVO.WerbungUndVerkauf

/-!
# Fragen: Abschleppen, Schneeräumen, Spielen auf der Straße, Kontrolle und Strafen

Beispielfragen zu den §§ 82 bis 101 StVO. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrasseUndStrafe

open AustrianLawLean.Grundlagen.Wertung.Wertung

open StVO.Abschleppen in
/-- **Frage:** Ein fremdes Auto blockiert Ihre Einfahrt. Dürfen Sie es nach der Straßenverkehrsordnung selbst abschleppen lassen? **Antwort:** Nein. In Österreich darf das die Behörde und in unaufschiebbaren Fällen etwa die Polizei. Rufen Sie also die Polizei; es genügt die begründete Sorge, dass Sie am Zu- oder Wegfahren gehindert sind. Ob Sie wegen einer Besitzstörung selbst vorgehen dürfen, richtet sich nach dem Zivilrecht. -/
theorem frage_abschleppen_einfahrt :
    entfernungErlaubt (.beeintraechtigung (.andererLenkerOderEinfahrt ja)) .privater ja = nein ∧ entfernungErlaubt (.beeintraechtigung (.andererLenkerOderEinfahrt ja)) .anderesOrgan ja = ja ∧ entfernungErlaubt (.beeintraechtigung (.andererLenkerOderEinfahrt ja)) .anderesOrgan nein = nein ∧ entfernungErlaubt (.beeintraechtigung (.andererLenkerOderEinfahrt ja)) .behoerde nein = ja := by decide

open StVO.Abschleppen in
/-- **Frage:** Sie haben erlaubt geparkt, dann wurde eine Halteverbotstafel aufgestellt und Ihr Auto abgeschleppt. Müssen Sie zahlen? **Antwort:** Nein, wenn Sie vom kommenden Verbot nichts wussten und es auch nicht voraussehen konnten. Dann trägt in Österreich die öffentliche Stelle die Kosten, die abschleppen ließ. Wussten Sie davon, etwa durch eine Ankündigung, zahlen Sie. Konnten Sie es voraussehen, ist es offen; nach der Rechtsprechung müssen Sie auch belegen, dass beim Parken noch alles in Ordnung war. -/
theorem frage_abschleppen_tafel_spaeter :
    zahler ja ⟨nein, nein, nein, nein⟩ false = .rechtstraeger ∧ zahler ja ⟨nein, ja, ja, nein⟩ false = .inhaberOderZulassungsbesitzer ∧ zahler ja ⟨nein, nein, ja, nein⟩ false = .offen := by decide

open StVO.Anrainerpflichten in
/-- **Frage:** Müssen Sie vor Ihrem Haus Schnee räumen? **Antwort:** Ja, im Ortsgebiet müssen Sie als Eigentümer in Österreich den Gehsteig in höchstens 3 m Entfernung zwischen 6 und 22 Uhr räumen und streuen, soweit das zumutbar ist. Gibt es keinen Gehsteig, ist es ein Streifen von 1 m am Straßenrand. Übernimmt ein Winterdienst die ganze Pflicht mit Vertrag, trifft sie diesen. Ist der Gehsteig breiter als 3 m, sind sich die Höchstgerichte über den Rest nicht einig. -/
theorem frage_schnee_raeumen :
    pflichtiger ⟨true, false, false, false⟩ .keine = .eigentuemer ∧ pflichtiger ⟨true, false, false, false⟩ .ganz = .uebernehmer ∧ pflichtiger ⟨false, false, false, false⟩ .keine = .niemand ∧ zeitErfasst 359 false = false ∧ zeitErfasst 360 false = true ∧ zeitErfasst 1320 false = true ∧ zeitErfasst 1321 false = false ∧
    zuRaeumen (.gehsteig 0 200) 200 = ja ∧ zuRaeumen (.gehsteig 301 100) 301 = nein ∧ zuRaeumen .strassenrand 100 = ja ∧ zuRaeumen .strassenrand 101 = nein ∧ zuRaeumen (.gehsteig 0 400) 350 = offen ∧ verletzt .schnee true false ja = ja ∧ verletzt .schnee true true ja = nein := by decide

open StVO.Anrainerpflichten in
/-- **Frage:** Müssen Sie den Hundekot Ihres Hundes wegräumen? **Antwort:** Ja. In Österreich dürfen Sie Ihren Hund Gehsteig, Gehweg, Geh- und Radweg, Fußgängerzone, Wohnstraße und Begegnungszone nicht verschmutzen lassen. Sonst drohen bis zu 72 Euro Strafe, und die Behörde kann die Kosten der Reinigung verlangen. Für andere Orte kann die Gemeinde eigene Regeln haben. -/
theorem frage_hundekot :
    verschmutzungVerboten (.hund true) = ja ∧ strafrahmenVerschmutzung (.hund true) = some ⟨0, 7200, 0, 48⟩ := by decide

open StVO.SpielUndWintersport in
/-- **Frage:** Darf Ihr achtjähriges Kind allein mit dem Tretroller am Gehsteig fahren? **Antwort:** Ja, ab dem achten Geburtstag, wenn der Roller keinen Motor hat. Es muss in Österreich im Schritttempo fahren und darf niemanden gefährden oder behindern. Mit einem ähnlichen Gerät mit Motor oder mit Rollschuhen braucht es unter 12 eine Aufsicht ab 16 Jahren, außer es hat einen Radfahrausweis. Für E-Scooter gelten eigene Regeln. -/
theorem frage_kind_tretroller :
    aufsichtNoetig .muskelkraft .gehsteig 8 false = some false ∧ aufsichtNoetig .muskelkraft .gehsteig 7 false = some true ∧ aufsichtNoetig .motor .gehsteig 8 false = some true ∧ aufsichtNoetig .rollschuhe .gehsteig 11 false = some true ∧ aufsichtNoetig .rollschuhe .gehsteig 12 false = some false ∧ aufsichtNoetig .rollschuhe .gehsteig 9 true = some false ∧
    erlaubt .gehsteig .geraetFahren ⟨nein, ja, nein⟩ = ja ∧ erlaubt .gehsteig .geraetFahren ⟨nein, nein, nein⟩ = nein ∧ erlaubt .gehsteig .geraetFahren ⟨nein, ja, ja⟩ = nein := by decide

open StVO.SpielUndWintersport in
/-- **Frage:** Dürfen Kinder auf der Straße Ball spielen? **Antwort:** Nein, auf der gewöhnlichen Fahrbahn ist Spielen in Österreich verboten. In der Wohnstraße ist es erlaubt, ebenso auf Fahrbahnen, die die Behörde zum Spielen freigegeben hat. Am Gehsteig geht es, solange niemand gefährdet oder behindert wird. -/
theorem frage_ball_spielen :
    erlaubt .fahrbahn .spielen ⟨ja, ja, nein⟩ = nein ∧ erlaubt .wohnstrasse .spielen ⟨ja, ja, nein⟩ = ja ∧ erlaubt .freigegebeneFahrbahn .spielen ⟨ja, ja, nein⟩ = ja ∧ erlaubt .gehsteig .spielen ⟨ja, ja, nein⟩ = ja ∧ erlaubt .gehsteig .spielen ⟨ja, ja, ja⟩ = nein := by decide

open StVO.WerbungUndVerkauf in
/-- **Frage:** Dürfen Sie Ihr abgemeldetes Auto auf der Straße stehen lassen? **Antwort:** Nein, nicht ohne Bewilligung der Behörde. Das gilt in Österreich für jedes Auto und jeden Anhänger ohne Kennzeichentafeln. Die Behörde darf das Auto abschleppen lassen, auch wenn es niemanden behindert. -/
theorem frage_auto_ohne_kennzeichen :
    bewilligungNoetig .ohneKennzeichen = true ∧ StVO.Abschleppen.entfernungErlaubt .weggeworfenOderOhneKennzeichen .behoerde nein = ja := by decide

open StVO.WerbungUndVerkauf in
/-- **Frage:** Dürfen Sie einen Parkplatz auf der Straße mit einer Kiste freihalten? **Antwort:** Nein, das ist in Österreich ausdrücklich verboten, auch mit Brettern oder Tafeln. -/
theorem frage_parkplatz_freihalten : gegenstandErlaubt true true = false := by decide

open StVO.Strassenaufsicht in
/-- **Frage:** Darf die Polizei Sie im Auto ohne Verdacht anhalten? **Antwort:** Ja, zur Kontrolle von Lenker und Fahrzeug darf sie das in Österreich jederzeit. Auf ein deutliches Zeichen müssen Sie stehen bleiben. Ein Beamter in Zivil muss erklären, dass er im Dienst ist. -/
theorem frage_polizei_anhalten :
    mussAnhalten .organ .kontrolle ja = ja ∧ mussAnhalten .organ .kontrolle nein = nein ∧ mussAnhalten .zivilOhneErklaerung .kontrolle ja = nein := by decide

open StVO.Strassenaufsicht in
/-- **Frage:** Müssen Sie für einen Schülerlotsen anhalten? **Antwort:** Ja, wenn er Ihnen auf dem Schulweg nahe der Schule oder des Kindergartens ein deutliches Zeichen gibt. Das gilt in Österreich auch, wenn er eine geschlossene Kindergruppe begleitet. An einer Kreuzung mit eingeschalteter Ampel darf er den Verkehr nicht regeln. -/
theorem frage_schuelerlotse :
    lotseBefolgen true true false ja false = ja ∧ lotseBefolgen true true false nein true = ja ∧ lotseBefolgen true true true ja false = nein := by decide

open StVO.Strafverfahren in
/-- **Frage:** Sie sind auf einer Freilandstraße gemessen 31 km/h zu schnell. Können Sie die Strafe gleich bei der Polizei bezahlen? **Antwort:** Ja, das ist möglich: Die Polizei kann in Österreich 70 Euro sofort einheben. Sie muss es nicht. Zeigt sie Sie an, drohen mindestens 200 Euro. Waren die Verhältnisse besonders gefährlich oder waren Sie mehr als 50 km/h zu schnell, gibt es immer eine Anzeige. -/
theorem frage_strafe_sofort_zahlen :
    organstrafe .freilandstrasse false true 31 nein = .fest 70 ∧ organstrafe .freilandstrasse false true 51 nein = .ausgeschlossen ∧ organstrafe .freilandstrasse false true 50 nein = .fest 70 ∧ organstrafe .freilandstrasse false true 31 ja = .ausgeschlossen ∧
    (StVO.Geschwindigkeit.strafrahmen (StVO.Geschwindigkeit.strafstufe .freilandstrasse 31)).1 = 200 := by decide

open StVO.Strafverfahren in
/-- **Frage:** Können Sie nach der Straßenverkehrsordnung schon beim ersten Mal eine Haftstrafe bekommen? **Antwort:** Nein, beim ersten Mal droht nur eine Geldstrafe; Haft gibt es in Österreich dann nur, wenn die Geldstrafe nicht hereinzubringen ist. Beim zweiten gleichen Verstoß kann Haft an die Stelle der Geldstrafe treten, ab dem dritten ist beides zugleich möglich. Beides setzt voraus, dass die Haft nötig ist, um Sie von weiteren solchen Taten abzuhalten. Werden bei einem Unfall Menschen verletzt, kann auch das Strafgesetzbuch gelten. -/
theorem frage_haft_erste_uebertretung :
    haft 0 ja = .keine ∧ haft 1 ja = .stattGeldstrafe ∧ haft 2 ja = .auchNebenGeldstrafe ∧ haft 2 nein = .keine := by decide

open StVO.Beschlagnahme in
/-- **Frage:** Kann Ihnen die Polizei wegen Raserei das Auto wegnehmen? **Antwort:** Ja. Wer in Österreich im Ortsgebiet mehr als 60 km/h oder außerhalb mehr als 70 km/h zu schnell gemessen und dabei angehalten wird, verliert das Auto vorläufig. Endgültig verfallen kann es ab mehr als 80 oder 90 km/h, nach einem Führerscheinentzug wegen eines schweren Verkehrsdelikts in den letzten vier Jahren schon ab mehr als 60 oder 70 km/h. Wurde mit einem geliehenen oder geleasten Auto bis 30. September 2027 gerast, bekommt es der Eigentümer zurück; bei so schweren Fällen dürfen Sie es dann nicht mehr lenken. -/
theorem frage_auto_beschlagnahmt :
    vorlaeufig .ortsgebiet 61 .gemessenMitAnhaltung = true ∧ vorlaeufig .ortsgebiet 60 .gemessenMitAnhaltung = false ∧ vorlaeufig .freilandstrasse 71 .gemessenMitAnhaltung = true ∧ schwerGenug .ortsgebiet 81 none ⟨2026, 12, 26⟩ = ja ∧ schwerGenug .ortsgebiet 61 none ⟨2026, 12, 26⟩ = nein ∧
    schwerGenug .ortsgebiet 61 (some ⟨2024, 5, 1⟩) ⟨2026, 12, 26⟩ = ja ∧ beschlagnahme .gemessenMitAnhaltung ja ja .fremdesUeberlassen ⟨2027, 9, 30⟩ = nein ∧ beschlagnahme .gemessenMitAnhaltung ja ja .fremdesUeberlassen ⟨2027, 10, 1⟩ = ja ∧ folgeFremd ja .fremdesUeberlassen ⟨2027, 9, 30⟩ = .herausgabeUndLenkverbot := by decide

open StVO.Strafkatalog in
/-- **Frage:** Sie haben bei einem Unfall ein Verkehrszeichen umgefahren. Müssen Sie das melden? **Antwort:** Ja. Melden Sie es ohne unnötigen Aufschub mit Ihren Daten der Polizei oder dem Straßenerhalter. Dann sind Sie in Österreich wegen der Beschädigung nach der Straßenverkehrsordnung nicht strafbar. Den Schaden müssen Sie oder Ihre Haftpflichtversicherung unabhängig davon regeln. -/
theorem frage_verkehrszeichen_umgefahren :
    beschaedigungStrafbar true true ja = nein ∧ beschaedigungStrafbar true false ja = ja ∧ beschaedigungStrafbar true true nein = ja := by decide

open StVO.Kameraueberwachung in
/-- **Frage:** Darf eine Kamera bestrafen, wer unerlaubt in eine Schulstraße einfährt? **Antwort:** Ja, seit 1. Mai 2026 ist die automatische Zufahrtskontrolle in Österreich dort möglich. Sie erfasst nur mehrspurige Fahrzeuge, also keine Fahrräder und Motorräder. In einer einzelnen Fußgängerzone oder Busspur ist sie nur als Teil eines größeren überwachten Bereichs erlaubt. -/
theorem frage_kamera_schulstrasse :
    zufahrtUeberwachbar .schulstrasse true false = true ∧ zufahrtUeberwachbar .schulstrasse false false = false ∧ zufahrtUeberwachbar .fussgaengerzone true false = false ∧ zufahrtUeberwachbar .fussgaengerzone true true = true ∧ zufahrtUeberwachbar .busspur true false = false := by decide

end AustrianLawLean.Fragen.StrasseUndStrafe
