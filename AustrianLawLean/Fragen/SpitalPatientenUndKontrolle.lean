import AustrianLawLean.KAKuG.Kuranstalten
import AustrianLawLean.KAKuG.PrivateSpitaeler
import AustrianLawLean.KAKuG.SanitaereAufsicht
import AustrianLawLean.KAKuG.SchadenersatzUndGericht
import AustrianLawLean.KAKuG.UnterrichtUndHonorar

/-!
# Fragen: Verträge im Spital, Privatspital, Uniklinik, Kur und Kontrolle

Fragen von Patienten, Angehörigen und Betreibern in Österreich zu Verträgen am Krankenbett, Rechnungen im Privatspital, Studierenden am Krankenbett, Honorar des Klinikchefs, Kuranstalten, Kontrollen und Strafen (§§ 39 bis 62c KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `KAKuG/`. Ab § 43 gilt das KAKuG unmittelbar. Davor gibt der Bund nur Grundsätze für die Landesgesetze vor. Helfen kann in Österreich die Patientenanwaltschaft des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SpitalPatientenUndKontrolle

/-! ## Für Patienten und Angehörige -/

open KAKuG.PrivateSpitaeler in
/-- **Frage:** Ein Vertreter hat mich in Österreich im Spital besucht und ich habe etwas unterschrieben. Gilt der Vertrag? **Antwort:** Er ist unwirksam, wenn die Umstände einen Rücktritt nach § 3 Konsumentenschutzgesetz rechtfertigen, etwa wenn der Vertreter von sich aus gekommen ist und mit Ihnen über den Vertrag gesprochen hat (§ 62a KAKuG). Haben Sie ihn selbst wegen dieses Vertrags bestellt, hilft der Paragraf meist nicht, außer er hat gegen die Regeln der Gewerbeordnung über das Aufsuchen von Privatpersonen oder das Sammeln von Bestellungen verstoßen. Ebenso ist es, wenn es vorher kein Gespräch gab, und bei Kleingeschäften bis 25 oder 50 Euro, die beide Seiten sofort erfüllen. Für viele Verträge gilt inzwischen aber das Fern- und Auswärtsgeschäfte-Gesetz oder bei Versicherungen das Versicherungsvertragsgesetz, dann ist offen, ob sie unwirksam sind. Treten Sie zur Sicherheit innerhalb von 14 Tagen schriftlich zurück. -/
theorem frage_vertrag_im_spital_unterschrieben :
    vertragUnwirksam true KSchG.Ruecktritt.haustuer = .ja ∧ vertragUnwirksam true { KSchG.Ruecktritt.haustuer with verbraucherAnbahnung := true } = .nein ∧ vertragUnwirksam true { KSchG.Ruecktritt.haustuer with verbraucherAnbahnung := true, gewOVerstoss := true } = .ja ∧
    vertragUnwirksam true { KSchG.Ruecktritt.haustuer with keineBesprechungen := true } = .nein ∧ vertragUnwirksam true { KSchG.Ruecktritt.haustuer with sofortigeLeistungen := true, ueblichAusserhalb := true, entgeltCent := 2500 } = .nein ∧ vertragUnwirksam true { KSchG.Ruecktritt.haustuer with sofortigeLeistungen := true, betriebOhneStaendigeRaeume := true, entgeltCent := 5000 } = .nein ∧
    vertragUnwirksam true { KSchG.Ruecktritt.haustuer with unterFaggOderVersVG := true } = .offen := by decide

open KAKuG.PrivateSpitaeler in
/-- **Frage:** Darf eine Privatklinik in Österreich ein Honorar für etwas verlangen, das die Krankenkasse bezahlen würde? **Antwort:** Nein, wenn sie ohne Bedarfsprüfung bewilligt wurde, weil sie nur Leistungen anbietet, die keine Kasse bezahlt (§ 62b KAKuG). Die Vereinbarung über das Honorar ist dann nichtig, und die Klinik muss Sie vorher nachweislich darüber aufklären. Dasselbe gilt in jedem Spital und Ambulatorium für Leistungen, die nicht bewilligt sind. Bei anders bewilligten Häusern verbietet dieser Paragraf das Honorar nicht. Bei Ambulatorien nach dem Strukturplan und bei verlegten Häusern spricht der Wortlaut für dasselbe Verbot, sicher ist es nicht. -/
theorem frage_privatklinik_kassenleistung :
    honorarNichtig .nurPrivatleistungen .ja .nein = .ja ∧ [Bewilligung.nurPrivatleistungen, .ambulatoriumLautPlan, .verlegung, .andere].all (fun b => honorarNichtig b .nein .ja == .ja) = true ∧ honorarNichtig .andere .ja .nein = .nein ∧
    [Bewilligung.ambulatoriumLautPlan, .verlegung].all (fun b => honorarNichtig b .ja .nein == .offen) = true := by decide

open KAKuG.PrivateSpitaeler in
/-- **Frage:** Muss mir ein Privatspital in Österreich eine Rechnung geben? **Antwort:** Ja, wenn weder der Landesgesundheitsfonds noch eine österreichische Kasse die Behandlung zahlt (§ 40 Abs 3 KAKuG). Die Rechnung muss die erbrachten Leistungen betreffen. Für öffentliche Spitäler steht das nicht in diesem Paragrafen. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_rechnung_vom_privatspital :
    rechnungNoetig true .andere = .ja ∧ rechnungNoetig true .landesgesundheitsfonds = .offen ∧ rechnungNoetig true .oesterreichischeKasse = .offen ∧ rechnungNoetig false .andere = .offen := by decide

open KAKuG.UnterrichtUndHonorar in
/-- **Frage:** Dürfen in Österreich Studierende dabei sein, wenn ich im Spital behandelt werde? **Antwort:** Für den Unterricht darf man Sie nur heranziehen, wenn Sie zustimmen und es Ihrer Gesundheit nicht schadet (§ 44 KAKuG). Das gilt in Universitätskliniken und anderen Spitälern mit klinischem Unterricht. Kann man Sie wegen Ihres Zustands nicht fragen, ist es verboten, wenn ein Widerspruch von Ihnen vorliegt. Ob es ohne Widerspruch erlaubt ist, sagt das Gesetz nicht ausdrücklich. -/
theorem frage_studierende_am_krankenbett :
    unterrichtErlaubt true .nein .zugestimmt = .ja ∧ unterrichtErlaubt true .nein .nichtZugestimmt = .nein ∧ unterrichtErlaubt true .ja .zugestimmt = .nein ∧ unterrichtErlaubt true .nein (.nichtBefragbar true) = .nein ∧ unterrichtErlaubt true .nein (.nichtBefragbar false) = .offen := by decide

open KAKuG.UnterrichtUndHonorar in
/-- **Frage:** Der Chef einer Uniklinik in Österreich will ein eigenes Honorar von mir. Darf er das? **Antwort:** Er darf es mit Ihnen vereinbaren, wenn Sie in der Sonderklasse liegen oder ambulant auf eigene Kosten kommen und er Sie auf Ihren Wunsch persönlich behandelt (§ 46 KAKuG). Das Land kann zusätzlich eine Vereinbarung zwischen ihm und dem Spital verlangen, so in Tirol (§ 41 Abs 4 Tiroler Krankenanstaltengesetz, OGH 9 ObA 156/09w). Die Gebühren des Spitals zahlen Sie daneben. In der allgemeinen Klasse darf er kein Honorar verlangen. Bei anderen Ärzten regelt es das Land. -/
theorem frage_honorar_vom_klinikchef :
    [Patient.sonderklasse, .ambulantAufEigeneKosten].all (fun p => honorarErlaubt .klinikvorstand p true true == .ja && honorarErlaubt .klinikvorstand p false true == .nein && honorarErlaubt .klinikvorstand p true false == .nein) = true ∧ honorarErlaubt .klinikvorstand .allgemeineKlasse true true = .nein ∧ honorarErlaubt .anderer .sonderklasse true true = .offen := by decide

open KAKuG.SchadenersatzUndGericht in
/-- **Frage:** Ich wurde in Österreich durch die Schuld eines anderen verletzt. Wer bekommt den Ersatz für die Spitalskosten? **Antwort:** Ein öffentliches Spital, soweit seine Gebühr noch offen ist (§ 48 KAKuG). Sind 3 000 Euro offen und schuldet der andere 5 000 Euro Heilungskosten, gehen 3 000 auf das Spital über. Sind Sie sozialversichert, geht der Anspruch großteils auf Ihre Kasse über (§ 332 ASVG). Schmerzengeld betrifft § 48 nicht. -/
theorem frage_unfallgegner_zahlt_spital :
    uebergang true true 500000 300000 = some 300000 ∧ uebergang true true 500000 0 = some 0 := by decide

open KAKuG.SchadenersatzUndGericht in
/-- **Frage:** Wie lange darf jemand in Österreich aus der Untersuchungshaft in der Psychiatrie untersucht werden? **Antwort:** Höchstens drei Monate, und nie länger als die Untersuchungshaft dauert (§ 50 KAKuG). Das Strafgericht muss die Einweisung anordnen, und sie darf nur der Untersuchung des Geisteszustands dienen. Danach muss die Person zurück zum Gericht. Eine vorläufige Unterbringung nach § 431 StPO ist etwas anderes, dafür gilt diese Grenze nicht. -/
theorem frage_untersuchungshaft_psychiatrie :
    nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 4, 10⟩ true true = .ja ∧ nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 4, 12⟩ true true = .nein ∧ nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ false true = .nein ∧ nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ true false = .nein := by decide

/-! ## Für Betreiber und Personal -/

open KAKuG.Kuranstalten in
/-- **Frage:** Darf eine Kuranstalt in Österreich auch andere Therapien als die Kur anbieten? **Antwort:** Ja, wenn sie die Kur ergänzen und ein Arzt sie anordnet (§ 42a KAKuG). Außerdem muss die ärztliche Aufsicht im Haus ausreichen, um Schäden für Leben und Gesundheit auszuschließen. Die Behandlung muss anerkannten Methoden der medizinischen Wissenschaft folgen. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_zusatztherapie_in_der_kur :
    zusatztherapieZulaessig .ja true .ja .ja = .ja ∧ zusatztherapieZulaessig .nein true .ja .ja = .nein ∧ zusatztherapieZulaessig .ja false .ja .ja = .nein ∧ zusatztherapieZulaessig .ja true .nein .ja = .nein ∧ zusatztherapieZulaessig .ja true .ja .nein = .nein := by decide

open KAKuG.SanitaereAufsicht in
/-- **Frage:** Darf die Behörde in Österreich ein Spital unangemeldet kontrollieren? **Antwort:** Ja, die Bezirksverwaltungsbehörde darf ein Spital mit Betten jederzeit betreten, Ambulatorien und Kuranstalten nur während der Betriebszeit (§ 60 KAKuG). Sie darf alle Unterlagen über den Betrieb einsehen und kostenlos kopieren. Ambulatorien, die sich regelmäßig von einer anerkannten Stelle nach § 60 Abs 4 prüfen lassen, sind ausgenommen. Bei Gefahr für Patienten muss die Behörde trotzdem sofort kontrollieren. -/
theorem frage_kontrolle_im_spital :
    mussGewaehren .spitalMitBetten false .nein .zutritt = .ja ∧ [Haus.ambulatorium .nein, .kuranstalt].all (fun h => mussGewaehren h true .nein .zutritt == .ja && mussGewaehren h false .nein .zutritt == .nein) = true ∧
    mussGewaehren .spitalMitBetten false .nein (.unterlagen .ja) = .ja ∧ mussGewaehren (.ambulatorium .ja) true .nein .zutritt = .nein ∧ mussGewaehren (.ambulatorium .ja) true .ja .zutritt = .ja := by decide

open KAKuG.SanitaereAufsicht in
/-- **Frage:** Kann die Behörde in Österreich ein Spital wegen schlechter Hygiene sperren? **Antwort:** Ja, der Landeshauptmann kann es ganz oder teilweise sperren, aber nur in zwei Fällen (§ 61 KAKuG). Der erste ist die Wiederholung. Der zweite sind Mängel, die anders nicht zu beheben sind und wegen derer das Haus den Anforderungen der Gesundheitspflege nicht mehr genügt. Bei jeder Verletzung der Vorschriften muss er anordnen, die Mängel so rasch wie möglich zu beseitigen. Eine rechtskräftige Bewilligung schützt nicht vor einer Anordnung (VwGH Ra 2022/11/0207). -/
theorem frage_spital_wegen_hygiene_sperren :
    schritt ⟨true, .ja, .nein, false, .nein⟩ .beseitigungAnordnen = .ja ∧ schritt ⟨true, .ja, .nein, false, .nein⟩ .betriebUntersagen = .nein ∧ schritt ⟨true, .ja, .nein, true, .nein⟩ .betriebUntersagen = .ja ∧ schritt ⟨true, .ja, .nein, false, .ja⟩ .betriebUntersagen = .ja := by decide

open KAKuG.SanitaereAufsicht in
/-- **Frage:** Was droht in Österreich, wenn ein Spital die Behörde nicht hineinlässt? **Antwort:** Eine Geldstrafe bis zu 7 000 Euro, schon der Versuch ist strafbar (§ 62 KAKuG). Strafbar ist nur, wer eine Kontrolle nach § 60 Abs 2 verhindert oder beeinträchtigt. Ist die Tat auch gerichtlich strafbar, entfällt diese Strafe. -/
theorem frage_kontrolle_verweigert :
    hoechststrafe false (.kontrolleBehindert false) = some 7000 ∧ hoechststrafe false (.kontrolleBehindert true) = some 7000 ∧ hoechststrafe true (.kontrolleBehindert false) = none := by decide

open KAKuG.SanitaereAufsicht in
/-- **Frage:** Darf ich in Österreich eine private Sammelstelle für Muttermilch eröffnen? **Antwort:** Nein, erlaubt ist sie nur in allgemeinen Spitälern mit einer Abteilung für Frauenheilkunde und Geburtshilfe und in Spezialkliniken für dieses Fach (§§ 8g und 62c KAKuG). Sonst drohen bis zu 7 000 Euro Strafe. Das Verbot betrifft Einrichtungen, die Muttermilch sammeln und abgeben. -/
theorem frage_sammelstelle_fuer_muttermilch :
    sammelstelleErlaubt .andere = false ∧ sammelstelleErlaubt (.allgemein false) = false ∧ sammelstelleErlaubt (.allgemein true) = true ∧ sammelstelleErlaubt (.sonder true) = true ∧ hoechststrafe false (.sammelstelle .andere) = some 7000 := by decide

end AustrianLawLean.Fragen.SpitalPatientenUndKontrolle
