import AustrianLawLean.KAKuG.Finanzierung
import AustrianLawLean.KAKuG.Gebuehren
import AustrianLawLean.KAKuG.Kostenbeitrag
import AustrianLawLean.KAKuG.OhneWohnsitz

/-!
# Fragen: Spitalsrechnung, Zusatzkosten, Spital ohne Wohnsitz und Schließung

Fragen von Patienten, Angehörigen und Betreibern in Österreich zu Gebühr, Zusatzkosten, Vorauszahlung, Verzugszinsen, Behandlung ohne Wohnsitz, Entschädigung und Schließung eines Spitals (§§ 27 bis 36 KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `KAKuG/`. Das KAKuG ist ein Grundsatzgesetz. Im Einzelfall gilt das Krankenanstaltengesetz des Landes. Helfen kann in Österreich die Patientenanwaltschaft des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SpitalKostenUndSchliessung

/-! ## Für Patienten und Angehörige -/

open KAKuG.Gebuehren in
/-- **Frage:** Ist die Fahrt mit der Rettung in Österreich in der Spitalsgebühr enthalten? **Antwort:** In öffentlichen und gemeinnützigen Spitälern nein, auch die Fahrt vom Spital nach Hause nicht (§ 27 Abs 2 KAKuG). Das Spital darf sie Ihnen nur verrechnen, soweit das Landesgesetz es vorsieht. Ob Ihre Krankenversicherung die Fahrt bezahlt, steht in deren eigenen Gesetzen. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_fahrt_mit_der_rettung :
    [Spital.oeffentlich, .gemeinnuetzig].all (fun s => abgegolten s .transport == .nein && darfVerlangen s true .nichtAbgegolten == .ja && darfVerlangen s false .nichtAbgegolten == .nein) = true := by decide

open KAKuG.Gebuehren in
/-- **Frage:** Mir wurde in Österreich im Spital ein Bein amputiert. Ist die Prothese in der Spitalsgebühr enthalten? **Antwort:** In öffentlichen und gemeinnützigen Spitälern nur, soweit sie ein therapeutischer Behelf ist (§ 27 Abs 2 KAKuG). Sonst darf das Spital sie verrechnen, soweit das Landesgesetz es vorsieht. Ob Ihre Sozialversicherung sie bezahlt, richtet sich nach deren eigenen Gesetzen (OGH 10 ObS 97/26a). In einem Fall musste die Unfallversicherung eine im Knochen verankerte Beinprothese bezahlen (OGH 10 ObS 66/26t). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_prothese_nach_amputation :
    [Spital.oeffentlich, .gemeinnuetzig].all (fun s => abgegolten s (.orthopaedischesHilfsmittel .ja) == .ja && abgegolten s (.orthopaedischesHilfsmittel .nein) == .nein && darfVerlangen s true .nichtAbgegolten == .ja && darfVerlangen s false .nichtAbgegolten == .nein) = true := by decide

open KAKuG.Gebuehren in
/-- **Frage:** Ein Spital in Österreich will Geld von mir, damit ich früher ein Bett bekomme. Darf es das? **Antwort:** Nein, ein öffentliches oder gemeinnütziges Spital darf von Ihnen und Ihren Angehörigen nur verlangen, was das Gesetz vorsieht (§ 27 Abs 5 KAKuG). Vorgesehen sind neben der Gebühr der Kostenbeitrag und Arzthonorare in der Sonderklasse. Das Land kann außerdem Entgelte für die Sonderklasse, eine fremde Hebamme, die Ambulanz und nicht enthaltene Leistungen wie den Transport erlauben. Für andere private Spitäler sagt das KAKuG dazu nichts. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_geld_fuer_frueheres_bett :
    [Spital.oeffentlich, .gemeinnuetzig].all (fun s => darfVerlangen s true .anderes == .nein && [Entgelt.sonderklasse, .fremdeHebamme, .nichtAbgegolten, .kostenbeitrag, .ambulanz false].all (fun e => darfVerlangen s true e == .ja)) = true ∧ darfVerlangen .sonstigesPrivat true .anderes = .offen := by decide

open KAKuG.Gebuehren in
/-- **Frage:** Darf ein Spital in Österreich für den Fernseher am Bett Geld verlangen? **Antwort:** Ein öffentliches oder gemeinnütziges Spital darf es, wenn Sie den Fernseher ausdrücklich verlangt haben, er mit der Behandlung nichts zu tun hat und das Landesgesetz ein Entgelt vorsieht (§ 27 Abs 2 und 4 KAKuG). Fehlt eines davon, darf es dafür nichts extra verlangen. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_fernseher_am_bett :
    abgegolten .oeffentlich (.extra .nein true) = .nein ∧ abgegolten .oeffentlich (.extra .nein false) = .ja ∧ abgegolten .oeffentlich (.extra .ja true) = .ja ∧ darfVerlangen .oeffentlich true .nichtAbgegolten = .ja ∧ darfVerlangen .oeffentlich false .nichtAbgegolten = .nein := by decide

open KAKuG.Gebuehren in
/-- **Frage:** Ich bin in Österreich versichert. Darf mir die Spitalsambulanz einen Beitrag verrechnen? **Antwort:** Nein, wenn der Landesgesundheitsfonds Ihr öffentliches oder gemeinnütziges Spital finanziert, denn dann zahlt er die Behandlung (§ 27 Abs 4 KAKuG, VwGH Ro 2022/11/0007). Wer nicht versichert ist, muss dort einen Beitrag zahlen, wenn das Land ihn vorsieht und der Fonds die Behandlung nicht bezahlt. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_beitrag_fuer_ambulanz :
    darfVerlangen .oeffentlich true (.ambulanz true) = .nein ∧ darfVerlangen .oeffentlich true (.ambulanz false) = .ja ∧ darfVerlangen .oeffentlich false (.ambulanz false) = .nein ∧
    KAKuG.Finanzierung.abrechnung .oeffentlich ⟨false, true⟩ true true false = some .landesgesundheitsfonds := by decide

open KAKuG.Gebuehren in
/-- **Frage:** Ich bin in Österreich mit meinem Kind im Spital geblieben. Darf das Spital mir dafür etwas verrechnen? **Antwort:** In der allgemeinen Klasse eines öffentlichen oder gemeinnützigen Spitals nein, wenn Ihr Säugling nur gemeinsam mit Ihnen aufgenommen werden konnte (§ 27 Abs 6 KAKuG). Sonst, etwa bei älteren Kindern, darf es dort höchstens verlangen, was Ihre Unterbringung kostet, und nur, wenn das Landesgesetz es regelt. In der Sonderklasse ist offen, ob Sie mehr zahlen müssen. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_kosten_als_begleitperson :
    [Spital.oeffentlich, .gemeinnuetzig].all (fun s => fuerBegleitperson s true true .saeuglingNurGemeinsam 40 1 == .nein && fuerBegleitperson s true true .sonstige 40 40 == .ja && fuerBegleitperson s true true .sonstige 40 41 == .nein && fuerBegleitperson s false true .sonstige 40 40 == .nein && fuerBegleitperson s true false .sonstige 40 41 == .offen && fuerBegleitperson s true false .saeuglingNurGemeinsam 40 1 == .offen) = true := by decide

open KAKuG.Kostenbeitrag in
/-- **Frage:** Ich wurde in Österreich in ein anderes Spital verlegt. Zahle ich den Kostenbeitrag für diesen Tag doppelt? **Antwort:** Nein, den Tag der Verlegung verrechnet nur das Spital, in das Sie gekommen sind (§ 27a KAKuG). Im Kalenderjahr zahlen Sie in allen Spitälern zusammen für höchstens 28 Tage. Das gilt für öffentliche und gemeinnützige Spitäler. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_kostenbeitrag_bei_verlegung :
    tageBeiVerlegung 5 4 0 = (4, 4) ∧ tageBeiVerlegung 20 20 0 = (19, 9) := by decide

open KAKuG.Kostenbeitrag in
/-- **Frage:** Muss ich in Österreich den Kostenbeitrag zahlen, wenn ich zur Geburt im Spital bin? **Antwort:** In öffentlichen und gemeinnützigen Spitälern nein, Mutterschaft befreit davon, ebenso eine Krankheit, die damit zusammenhängt (§ 27a KAKuG). Befreit sind auch Organspender, besonders schutzbedürftige Personen und alle unter 18. Mitversicherte Angehörige und Bauern zahlen oft stattdessen einen Beitrag nach § 447f ASVG, auch er entfällt bei der Geburt. Schutzbedürftigkeit befreit von diesem Beitrag aber nicht (VwGH 2007/08/0308). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_kostenbeitrag_bei_geburt :
    [Befreiung.mutterschaft, .organspende, .andererKostenbeitrag, .sozialSchutzbeduerftig .ja].all (fun b => tagessatzImSpital .oeffentlich grundsatz false [b] erwachsene == some 0 && tagessatzImSpital .gemeinnuetzig grundsatz false [b] erwachsene == some 0) = true ∧
    tagessatzImSpital .oeffentlich grundsatz false [] erwachsene = some 581 ∧ tagessatzImSpital .oeffentlich grundsatz false [] { erwachsene with alter := 17 } = some 0 := by decide

open KAKuG.Gebuehren in
/-- **Frage:** Ab wann darf ein Spital in Österreich Verzugszinsen verlangen? **Antwort:** Nach sechs Wochen, fällig ist die Rechnung aber schon am Tag der Vorschreibung (§ 32 KAKuG). Bei einer Rechnung vom 11. Jänner 2027 sind Zinsen ab dem 23. Februar möglich. Endet die Zeit an einem Wochenende oder Feiertag, ist offen, ob Sie bis zum nächsten Werktag Zeit haben. Das gilt für öffentliche und gemeinnützige Spitäler. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_verzugszinsen_spital :
    [Spital.oeffentlich, .gemeinnuetzig].all (fun s => faellig s ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ == .ja && verzugszinsen s .abgb903 ⟨2027, 1, 11⟩ ⟨2027, 2, 22⟩ == .nein && verzugszinsen s .abgb903 ⟨2027, 1, 11⟩ ⟨2027, 2, 23⟩ == .ja && verzugszinsen s .abgb903 ⟨2027, 1, 10⟩ ⟨2027, 2, 22⟩ == .offen) = true := by decide +kernel

open KAKuG.Gebuehren in
/-- **Frage:** Darf ein Spital in Österreich im Voraus Geld verlangen? **Antwort:** Ein öffentliches Spital darf es, wenn das Landesgesetz es vorsieht und Sie zahlungsfähig sind (§ 30 Abs 2 KAKuG). Bei Gebühren je Tag geht das für jeweils höchstens 30 Tage, beim Kostenbeitrag für höchstens 28. Rechnet das Spital nach Punkten ab, nennt das Gesetz keine Grenze in Tagen. Für private Spitäler sagt das KAKuG dazu nichts. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_vorauszahlung_spital :
    vorauszahlung .oeffentlich true .ja .pflegegebuehr 30 = .ja ∧ vorauszahlung .oeffentlich true .ja .pflegegebuehr 31 = .nein ∧ vorauszahlung .oeffentlich true .ja .kostenbeitrag 28 = .ja ∧ vorauszahlung .oeffentlich true .ja .kostenbeitrag 29 = .nein ∧
    vorauszahlung .oeffentlich true .nein .pflegegebuehr 10 = .nein ∧ vorauszahlung .gemeinnuetzig true .ja .pflegegebuehr 10 = .offen := by decide

open KAKuG.OhneWohnsitz in
/-- **Frage:** Meine Mutter lebt im Ausland und wird auf Besuch in Österreich krank. Muss das Spital sie aufnehmen? **Antwort:** Ein öffentliches Spital muss es, wenn sie wegen Lebensgefahr oder drohender schwerer Gesundheitsschäden sofort dort behandelt werden muss, unmittelbar vor einer Geburt steht oder von einer Behörde eingewiesen wurde (§§ 22 und 29 KAKuG). Sonst kann das Landesgesetz erlauben, sie abzulehnen, wenn die Kosten weder bezahlt noch sichergestellt sind. Das Land kann es auch erlauben, wenn Patienten mit Wohnsitz in Österreich sonst zu lange warten müssten. Dringend nötige erste ärztliche Hilfe darf ihr kein Spital verweigern (§ 23 Abs 1). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_besuch_aus_dem_ausland :
    aufnahme ⟨true, true⟩ .ja ⟨true, false, false, true⟩ = .muss ∧ aufnahme ⟨true, false⟩ .nein ⟨true, false, false, false⟩ = .darfAblehnen ∧ aufnahme ⟨true, false⟩ .nein ⟨true, false, true, false⟩ = .keinGrundZurAblehnung ∧
    aufnahme ⟨false, true⟩ .ja ⟨true, false, true, false⟩ = .darfAblehnen ∧ KAKuG.Spitalsaufenthalt.sofortHelfen .ja = .ja := by decide

open KAKuG.OhneWohnsitz in
/-- **Frage:** Ich bin kein Österreicher. Darf ein öffentliches Spital in Österreich von mir mehr verlangen? **Antwort:** Es darf die tatsächlichen Kosten statt der üblichen Gebühr verlangen, wenn das Land das vorsieht und Sie nicht geschützt sind (§ 29 Abs 2 KAKuG). Geschützt sind EWR-Bürger, in Österreich Krankenversicherte samt Angehörigen und Personen, denen ein Abkommen oder EU-Recht die Behandlung über eine österreichische Kasse sichert. Geschützt sind Sie auch, wenn ein Notfall in Österreich eingetreten ist und das Spital Sie deshalb aufnehmen musste. Asyl schützt nach dem Asylgesetz 1997, ob auch nach dem heutigen Asylgesetz, ist offen. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_hoehere_kosten_fuer_auslaender :
    tatsaechlicheKosten true true true [] = .ja ∧ tatsaechlicheKosten true false true [] = .nein ∧ tatsaechlicheKosten true true false [] = .nein ∧ [Schutz.ewrBuerger, .krankenversichert, .zwischenstaatlich, .notfall true, .asyl true].all (fun s => tatsaechlicheKosten true true true [s] == .nein) = true ∧
    tatsaechlicheKosten true true true [.asyl false] = .offen := by decide

open KAKuG.Kostenbeitrag in
/-- **Frage:** Nach einer Operation in Österreich hatte ich eine schwere Komplikation, aber niemand hat einen Fehler gemacht. Bekomme ich Geld? **Antwort:** Möglich ist es in öffentlichen und gemeinnützigen Spitälern, aus dem Topf, in den Patienten 0,73 Euro einzahlen (§ 27a Abs 5 und 6 KAKuG). Haftet das Spital nicht, muss die Komplikation selten und schwerwiegend gewesen sein und Sie erheblich geschädigt haben. Ist nur unklar, ob es haftet, verlangt das Gesetz das nicht. Wie viel es gibt und wer entscheidet, regelt das Land. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_komplikation_ohne_fehler :
    [KAKuG.Gebuehren.Spital.oeffentlich, .gemeinnuetzig].all (fun s => entschaedigung s .keine .ja .ja == .patientenentschaedigung && entschaedigung s .keine .nein .ja == .offen && entschaedigung s .keine .ja .nein == .offen && entschaedigung s .nichtEindeutig .nein .nein == .patientenentschaedigung) = true := by decide

/-! ## Für Betreiber -/

open KAKuG.Finanzierung in
/-- **Frage:** Dürfen wir unser Spital in Österreich vorübergehend oder ganz schließen? **Antwort:** Ein öffentliches Spital müssen Sie ohne Unterbrechung offen halten (§ 35 Abs 1 KAKuG). Steht es unter wirtschaftlicher Aufsicht, brauchen Sie für Pause und Schließung die Genehmigung der Landesregierung. Ohne diese Aufsicht kann das Land verlangen, dass Sie beides vorher anzeigen, auch als privates Haus. Wollen Sie nur auf den Status als öffentliches Spital verzichten, brauchen Sie immer eine Genehmigung. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_spital_schliessen :
    [Vorhaben.unterbrechung, .schliessung].all (fun v => erfordernis true .ja false v == .genehmigung && [true, false].all (fun oeffentlich => erfordernis oeffentlich .nein true v == .anzeige && erfordernis oeffentlich .nein false v == .offen)) = true ∧
    [KAKuG.Finanzierung.Vorhaben.verzichtAufStatus].all (fun v => erfordernis true .ja false v == .genehmigung && erfordernis true .nein false v == .genehmigung) = true := by decide

open KAKuG.Finanzierung in
/-- **Frage:** Wann verliert unser Spital in Österreich den Status als öffentliches Spital? **Antwort:** Das Land muss ihn entziehen, wenn eine Voraussetzung wegfällt, etwa die Gemeinnützigkeit (§ 36 KAKuG). Dasselbe gilt, wenn sich später zeigt, dass sie von Anfang an gefehlt hat und noch immer fehlt. Verliert das Spital die Bewilligung zur Errichtung oder zum Betrieb, endet der Status von selbst. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_oeffentlichkeitsrecht_verlieren :
    status [.voraussetzungWeggefallen] = .zuEntziehen ∧ status [.vonAnfangAn true] = .zuEntziehen ∧ status [.vonAnfangAn false] = .bleibt ∧ status [.bewilligungZurueckgenommen] = .verlorenVonSelbst := by decide

end AustrianLawLean.Fragen.SpitalKostenUndSchliessung
