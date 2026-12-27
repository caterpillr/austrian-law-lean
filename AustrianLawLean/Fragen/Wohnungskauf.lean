import AustrianLawLean.ABGB.Kauf
import AustrianLawLean.ABGB.Pfandrecht
import AustrianLawLean.GBG.Bereinigung
import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.GBG.Gesuchsverbesserung
import AustrianLawLean.GBG.Loeschungsklage
import AustrianLawLean.GBG.Loeschungsverfahren
import AustrianLawLean.GBG.RangordnungWirkung
import AustrianLawLean.GBG.Streitanmerkung
import AustrianLawLean.GBG.Rechtfertigung
import AustrianLawLean.GBG.Rekursverfahren
import AustrianLawLean.GBG.Urkundennachweis
import AustrianLawLean.GBG.Vormerkung
import AustrianLawLean.GGG.Eintragungsgebuehr
import AustrianLawLean.GrEStG.Betriebsfreibetrag
import AustrianLawLean.GrEStG.Ehewohnung
import AustrianLawLean.GrEStG.Erklaerung
import AustrianLawLean.GrEStG.Rueckabwicklung
import AustrianLawLean.GrEStG.Selbstberechnung
import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GrEStG.Gegenleistung
import AustrianLawLean.GrEStG.Tarif
import AustrianLawLean.EStG.Immobilienertragsteuer
import AustrianLawLean.MaklerG.Provision
import AustrianLawLean.MaklerG.Beendigung

/-!
# Fragen: Wohnungskauf

Beispielfragen an die Module von AP 7 (Immobilienkauf, Grundbuch und Nebenkosten). Die Antworten
gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wohnungskauf

/-! ## Wohnung kaufen: Grundbuch und Nebenkosten -/

open ABGB.Kauf in
/-- **Frage:** Ich habe den Kaufvertrag über meine Wohnung unterschrieben, den Kaufpreis bezahlt
    und die Schlüssel bekommen. Im Grundbuch stehe ich aber noch nicht. Bin ich schon Eigentümerin?
    **Antwort:** Nein. Der Kaufvertrag ist ein gültiger Titel, aber das Eigentum an einer Liegenschaft
    geht erst mit der Einverleibung im Grundbuch über (§ 425 und § 431 ABGB). Bis dahin haben Sie nur
    den Anspruch darauf. -/
theorem wohnung_ohne_grundbuch :
    let k : Kaufvertrag :=
      { sachart := .unbeweglich, preis := ⟨30000000, true, true, true⟩, allgemeineGueltigkeit := true }
    stand k ⟨true, false⟩ = .nurAnspruch ∧ stand k ⟨true, false⟩ ≠ .eigentuemer := by
  decide

open GrEStG.Steuer GGG.Eintragungsgebuehr in
/-- **Frage:** Ich kaufe von einem Fremden eine Eigentumswohnung um 300 000 Euro (Grundstückswert
    250 000 Euro) und nehme einen Kredit über 240 000 Euro mit 60 000 Euro Nebengebührensicherstellung
    auf. Machen Grunderwerbsteuer und die beiden Grundbuchsgebühren (Eigentum und Hypothek) zusammen
    17 400 Euro aus?
    **Antwort:** Ja. Die Grunderwerbsteuer beträgt 3,5 Prozent des Kaufpreises, also 10 500 Euro, die
    Eintragung des Eigentums kostet 1,1 Prozent (3 300 Euro) und die der Hypothek 1,2 Prozent von
    300 000 Euro (3 600 Euro). Provision und Honorare kommen dazu. -/
theorem nebenkosten_wohnung_300000 :
    steuer { gegenleistung := 30000000, grundstueckswert := 25000000, verhaeltnis := .sonstige } ⟨2026, 3, 1⟩
      = some 1050000 ∧
    eigentum (bemessung (wertKauf 30000000 0 0) 0 false) = 330000 ∧
    pfandrecht (wertPfandrecht 24000000 6000000) = 360000 ∧
    betrag { gegenleistung := 30000000, grundstueckswert := 25000000, verhaeltnis := .sonstige }
      + eigentum (bemessung (wertKauf 30000000 0 0) 0 false)
      + pfandrecht (wertPfandrecht 24000000 6000000) = 1740000 := by
  decide

/-! ## Grundbuch: zweimal verkauft, Vormerkung, Vollmacht -/

open ABGB.Pfandrecht in
/-- **Frage:** Die Verkäuferin hat meine Wohnung auch an jemand anderen verkauft. Ich habe am 3. Tag unterschrieben, die andere
    Person erst am 8. Tag, aber sie hat das Grundbuchsgesuch am 10. Tag eingebracht und ich erst am 30. Wer bekommt die Wohnung?
    **Antwort:** In der Regel die andere Person, wenn beide Urkunden für die Einverleibung taugen und niemand vorher eine
    Vormerkung oder eine Rangordnung eingetragen hat: Es zählt nicht der frühere Vertrag, sondern wer früher die
    Einverleibung angesucht hat (§ 440 ABGB, § 29 GBG). Ausnahme nach der Rechtsprechung: Hat die andere Person die
    Verkäuferin zum Vertragsbruch verleitet oder bewusst mit ihr zu Ihrem Nachteil zusammengespielt, können Sie die
    Herausgabe der Wohnung verlangen (OGH RS0083005). -/
theorem zweimal_verkauft_erstes_gesuch :
    frueher 10 30 = some true ∧ frueher 30 10 = some false := by
  decide

open GBG.Eintragung GBG.Vormerkung GBG.Rechtfertigung in
/-- **Frage:** Im Kaufvertrag fehlt die Aufsandungserklärung der Verkäuferin. Was kann ich dann mit dem Grundbuch noch tun, und
    was bringt eine Vormerkung?
    **Antwort:** Die Einverleibung scheitert, eine Vormerkung ist aber möglich, wenn die allgemeinen Erfordernisse erfüllt
    sind und nötige Genehmigungen vorliegen, etwa nach dem Grundverkehrsrecht (§§ 35, 26, 27 GBG). Sie wirkt nur, wenn sie
    gerechtfertigt wird (§ 40): etwa durch eine nachgereichte Erklärung der Verkäuferin (§ 41 lit a) oder durch eine Klage
    binnen 14 Tagen nach Zustellung des Vormerkungsbeschlusses (§ 42). Bei Zustellung am 1. Dezember 2026 und ohne
    Verlängerung der Frist (§ 43) ist der 15. Dezember noch rechtzeitig, der 16. nicht mehr; eine spätere Klage zählt nur,
    solange die Verkäuferin noch keine Löschung beantragt hat (§ 45 Abs 3). -/
theorem vormerkung_statt_einverleibung :
    let u := { musterUrkunde with aufsandungserklaerung := false }
    einverleibbar u musterDatum = false ∧ vormerkbar35 u musterDatum true = .ja ∧ vormerkbar35 u musterDatum false = .nein ∧
      fristWahrt ⟨2026, 12, 1⟩ none ⟨2026, 12, 15⟩ = .ja ∧ fristWahrt ⟨2026, 12, 1⟩ none ⟨2026, 12, 16⟩ = .nein ∧
      loeschungBewilligen true false ⟨2026, 12, 1⟩ none (some ⟨2027, 1, 11⟩) ⟨2027, 1, 11⟩ = .nein := by
  decide

open GBG.Urkundennachweis in
/-- **Frage:** Der Bruder der Verkäuferin unterschreibt den Kaufvertrag mit einer allgemeinen Vollmacht, die sie vor vier Jahren
    ausgestellt hat. Reicht das für meine Eintragung?
    **Antwort:** Nein. Gegen die Vollmachtgeberin wird nur einverleibt, wenn die Vollmacht auf das bestimmte Geschäft lautet,
    nicht früher als drei Jahre vor dem Ansuchen ausgestellt ist oder eine Vorsorgevollmacht oder gewählte
    Erwachsenenvertretung ist (§ 31 Abs 6 GBG). Ein Ansuchen am 22. Dezember 2026 mit einer allgemeinen Vollmacht vom
    22. Dezember 2022 genügt nicht. -/
theorem vollmacht_vier_jahre_alt :
    vollmachtGenuegt true .allgemein ⟨2022, 12, 22⟩ ⟨2026, 12, 22⟩ = .nein ∧
      vollmachtGenuegt true .bestimmtesGeschaeft ⟨2022, 12, 22⟩ ⟨2026, 12, 22⟩ = .ja := by
  decide

open GBG.RangordnungWirkung GBG.RangordnungGesuch in
/-- **Frage:** Ich habe am 10. März 2026 die Rangordnung für den Verkauf meiner Wohnung bewilligt bekommen. Wie lange
    schützt sie?
    **Antwort:** Ein Jahr ab der Bewilligung (§ 55 GBG); der Beschluss nennt den letzten Kalendertag. Bis dahin muss Ihr
    Gesuch beim Grundbuchsgericht angekommen sein, die Aufgabe bei der Post genügt nicht (§ 81 Abs 2). Ein Gesuch, das am
    10. März 2027 ankommt, ist noch in der Frist, am 11. März nicht mehr. Fällt der letzte Tag auf einen Samstag, Sonntag oder
    Feiertag, reicht der nächste Werktag (nach der Rechtsprechung zu Grundbuchsfristen, für diese Frist nur nebenbei
    ausgesprochen). Zum Gesuch gehört die Ausfertigung des Beschlusses (§ 56 Abs 1); ohne sie kommt der Eintragung die
    angemerkte Rangordnung nicht zu. Ausnahme: Ist die Rangordnung zugunsten einer bestimmten Person angemerkt, braucht es
    die Ausfertigung nicht (§ 57a Abs 1). Stand: 22. Dezember 2026. -/
theorem rangordnung_ein_jahr :
    gesuchInFrist55 ⟨2026, 3, 10⟩ none ⟨2027, 3, 10⟩ = .ja ∧ gesuchInFrist55 ⟨2026, 3, 10⟩ none ⟨2027, 3, 11⟩ = .nein ∧
      gesuchInFrist55 ⟨2026, 3, 13⟩ none ⟨2027, 3, 15⟩ = .ja ∧ gesuchInFrist55 ⟨2026, 3, 13⟩ none ⟨2027, 3, 16⟩ = .nein ∧
      rangZukommend56 true false .ja .ja = .nein ∧ vorlageErforderlich57a ⟨2027, 3, 1⟩ true = .nein ∧
      rangZukommend56 true false (vorlageErforderlich57a ⟨2027, 3, 1⟩ true) .ja = .ja := by
  decide

open GBG.Gesuchsverbesserung in
/-- **Frage:** Meinem Grundbuchsgesuch liegt eine Urkunde nicht bei. Ist jetzt alles verloren?
    **Antwort:** Nicht unbedingt. Fehlt eine Urkunde, ist das ein verbesserbares Formgebrechen: Das Gericht setzt eine Frist
    von höchstens einer Woche, und wenn die Urkunde in der Frist beim Gericht ankommt, gilt Ihr Gesuch als am Tag des ersten
    Einlangens angebracht (§ 82a Abs 1 und 2 GBG). Die Urkunde muss aber damals schon in der nötigen Form bestanden haben,
    das Gesuch darf nicht auch sonst abzuweisen sein, und bei einem Antrag auf Anmerkung der Rangordnung gibt es keine
    Verbesserung. Kommt in der Frist weder die Urkunde noch die Erklärung, dass Sie eine Entscheidung in der Sache wollen,
    gilt das Gesuch als zurückgenommen. Das Beispiel ist ein Gesuch aus 2026. Stand: 22. Dezember 2026. -/
theorem urkunde_fehlt :
    verbesserungsauftrag ⟨2026, 3, 2⟩ false false (.urkundeFehlt true) = .ja ∧
      verbesserungsauftrag ⟨2026, 3, 2⟩ false false (.urkundeFehlt false) = .nein ∧
      verbesserungsauftrag ⟨2026, 3, 2⟩ true false (.urkundeFehlt true) = .nein ∧
      verbesserungsauftrag ⟨2026, 3, 2⟩ false true (.urkundeFehlt true) = .nein ∧
      folge82a ⟨2026, 3, 13⟩ ⟨2026, 3, 2⟩ (.entscheidungBegehrt ⟨2026, 3, 13⟩) = .sachentscheidung ∧
      folge82a ⟨2026, 3, 13⟩ ⟨2026, 3, 2⟩ (.verbessert ⟨2026, 3, 16⟩) = .zurueckgenommen ∧
      folge82a ⟨2026, 3, 13⟩ ⟨2026, 3, 2⟩ (.verbessert ⟨2026, 3, 13⟩) = .giltAlsAmErstenEinlangen ∧
      folgeMitHinweis ⟨2026, 3, 13⟩ ⟨2026, 3, 2⟩ true .nichts = .zurueckgenommen := by
  decide

open GBG.Loeschungsklage GBG.Streitanmerkung in
/-- **Frage:** Jemand wurde mit einem gefälschten Kaufvertrag als Eigentümer meines Hauses eingetragen. Was kann ich tun?
    **Antwort:** Auf Löschung klagen und gleichzeitig die Streitanmerkung beantragen (§ 61 GBG); was danach erworben wird,
    fällt dann mit. Gegen die Person, die unmittelbar durch die gefälschte Eintragung erworben hat, gilt keine der kurzen
    Fristen, sondern die Verjährung nach dem bürgerlichen Recht (§ 62). Kurze Fristen gibt es nur gegen Dritte, die von ihr
    weiter gutgläubig erworben haben: bei ordnungsgemäßer Verständigung muss die Anmerkung innerhalb der Rekursfrist
    beantragt und binnen weiterer 60 Tage geklagt werden (§ 63), ohne Verständigung erlischt das Klagerecht gegen sie drei
    Jahre nach dem Gesuch um die angefochtene Eintragung (§ 64). Gesuch und Klage müssen rechtzeitig beim Gericht ankommen.
    Mit einer Strafanzeige kommt die Anmerkung nach § 66 dazu. Die Rekursfrist läuft ab der Zustellung an Sie (bei Zustellung im Inland
    30 Tage, § 123); ihr Ende im Einzelfall ist hier nicht Teil der Frage. Stand: 22. Dezember 2026. Holen Sie rasch Rechtsberatung. -/
theorem faelschung_loeschen :
    streitanmerkung61 true true true true true = .ja ∧ urteilWirktGegen61 20 21 = .ja ∧
      dauerNachVerjaehrung62 true false = .ja ∧
      klagerecht63 true true ⟨2026, 3, 31⟩ (some ⟨2026, 4, 2⟩) ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ .ja = .erloschen ∧
      klagerecht63 true true ⟨2026, 3, 31⟩ (some ⟨2026, 4, 2⟩) ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ .nein = .nichtVerfristetGegenSchlechtglaeubige ∧
      klagerecht63 true false ⟨2026, 3, 31⟩ none ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ .ja = .nichtVerfristet ∧
      klagerecht63 true false ⟨2026, 3, 31⟩ none ⟨2023, 3, 1⟩ ⟨2026, 3, 3⟩ .ja = .erloschen ∧
      anmerkung66 .ja .ja true true = .ja := by
  decide

open GBG.Rekursverfahren in
/-- **Frage:** Wie lange kann ich gegen einen Grundbuchsbeschluss Rekurs erheben?
    **Antwort:** Bei Zustellung im Inland 30 Tage, im europäischen Ausland 60, außerhalb Europas sowie in Island und auf den Färöern 90 (§ 123 Abs 1 GBG). Der Tag der
    Zustellung zählt nicht; fällt das Ende auf einen Samstag, Sonn- oder Feiertag, genügt der nächste Werktag. Der Rekurs muss dann beim Gericht erster Instanz
    eingelangt sein, die Aufgabe bei der Post genügt nicht; ein verspäteter wird zurückgewiesen (§ 123 Abs 2). Neue Tatsachen und neue Urkunden sind darin nicht
    erlaubt (§ 122 Abs 2). Achtung: Eine eigene Frist hat nur, wem der Beschluss zuzustellen ist; bei einem Antrag auf Verfahrenshilfe ist das Ende hier offen.
    Das Beispiel ist eine Zustellung am 1. Februar 2024. Stand: 22. Dezember 2026. -/
theorem rekursfrist_grundbuch :
    rekursfristEnde123 .inland ⟨2024, 2, 1⟩ = ⟨2024, 3, 2⟩ ∧
      rekursRechtzeitig123 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 4⟩ false false = .ja ∧
      rekursRechtzeitig123 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 5⟩ false false = .nein ∧
      verspaeteterRekurs123 .nein = .zurueckweisenInErsterInstanz ∧ neuesVorbringenBeachtlich122 true false = .nein := by
  decide +kernel

open GBG.Bereinigung GBG.Loeschungsverfahren in
/-- **Frage:** Im Grundbuch meines Hauses steht noch ein uraltes Pfandrecht über einen kleinen Betrag. Wie werde ich so ein gegenstandsloses Recht los?
    **Antwort:** Der gewöhnliche Weg: Ist die Schuld bezahlt, lassen Sie sich vom Gläubiger eine Löschungserklärung mit beglaubigter Unterschrift geben und beantragen
    damit selbst beim Grundbuchsgericht die Löschung. Geht das nicht (etwa weil der Gläubiger nicht mehr zu finden ist), können Sie beim Grundbuchsgericht anregen, das
    Recht von Amts wegen zu löschen; ein Recht darauf haben Sie nicht, und gegen die Ablehnung gibt es kein Rechtsmittel (§§ 131 und 132 GBG). Die folgenden Aussagen
    gelten für ein Pfandrecht; als Wert zählt dabei der heutige Betrag der gesicherten Forderung.
    Gegenstandslos ist ein Recht zum Beispiel, wenn es nicht (mehr) besteht oder verjährt ist, ein Pfandrecht auch dann, wenn es
    höchstens 1 000 Euro wert ist und seit mehr als 40 Jahren eingetragen ist (§ 131 Abs 2). Ohne eindeutigen Nachweis kündigt das Gericht dem Berechtigten die
    Löschung an; widerspricht er rechtzeitig, braucht es einen rechtskräftigen Beschluss (§ 133). Ist das Grundbuch wegen einer späteren außerbücherlichen Änderung
    unrichtig, kommt außerdem ein Antrag auf Berichtigung nach § 136 in Betracht. Das Beispiel prüft ein Pfandrecht über 500 Euro, eingetragen 1975, im Jahr 2026.
    Stand: 22. Dezember 2026. -/
theorem altes_pfandrecht_loswerden :
    pfandrechtKlein131 true false .offen (.euroCent 50000) ⟨1975, 5, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
      pfandrechtKlein131 true false .offen (.euroCent 150000) ⟨1975, 5, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧
      antragsrecht130 = .nein ∧ anfechtbar132 true = .nein ∧
      loeschung133 false false .nichtZugestellt = .beschlussNoetig ∧
      loeschung133 false false (.zugestellt ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 4, 1⟩) = .beschlussNoetig ∧
      loeschung133 false false (.zugestellt ⟨2026, 3, 2⟩ none ⟨2026, 4, 1⟩) = .loeschen := by
  decide

/-! ## Schenkung in der Familie -/

open GrEStG.Steuer in
/-- **Frage:** Ich schenke meiner Tochter ein Haus mit einem Grundstückswert von 400 000 Euro. Muss
    sie dafür die üblichen 3,5 Prozent Grunderwerbsteuer (14 000 Euro) zahlen?
    **Antwort:** Nein. Die Schenkung ist ein unentgeltlicher Erwerb, dafür gilt der Stufentarif: 0,5
    Prozent für die ersten 250 000 Euro, 2 Prozent für die nächsten 150 000 Euro, zusammen 4 250
    Euro (§ 7 Abs 1 Z 2 lit a GrEStG), vorausgesetzt, die Tochter hat in den letzten fünf Jahren nichts
    von Ihnen erhalten. -/
theorem schenkung_haus_an_tochter :
    let s : Erwerb :=
      { gegenleistung := 0, grundstueckswert := 40000000, verhaeltnis := .geradeLinie }
    steuer s ⟨2026, 3, 1⟩ = some 425000 ∧ steuer s ⟨2026, 3, 1⟩ ≠ some 1400000 := by
  decide

open GrEStG.Ehewohnung GrEStG.Steuer in
/-- **Frage:** Meine Ehefrau überträgt mir die Hälfte unserer Wohnung (Wert der Hälfte 200 000 Euro). Fällt Grunderwerbsteuer an?
    **Antwort:** Offen. Eine Befreiung für Ehegatten gibt es, wenn die Übertragung unmittelbar dazu dient, die Wohnung je zur Hälfte anzuschaffen,
    und die Wohnung Ihrem gemeinsamen dringenden Wohnbedürfnis dient (§ 3 Abs 1 Z 7 GrEStG); bis 150 m² Wohnnutzfläche ist dann der ganze Wert frei,
    darüber nur der Teil, der 150 m² entspricht. Ob die Hälfte an einer schon gemeinsam bewohnten Wohnung eine Anschaffung ist, lässt der Wortlaut
    offen. Greift die Befreiung nicht, sind es nach dem Stufentarif 1 000 Euro (angenommen: keine Gegenleistung und keine anderen Erwerbe von Ihrer
    Ehefrau in den letzten fünf Jahren). Greift sie, müssen Sie die Rechte an einer bisherigen Ehewohnung aufgeben, innerhalb von drei Monaten ab
    Übergabe dort wohnen und die Wohnung fünf weitere Jahre ohne Änderung der Eigentumsverhältnisse benützen; fällt eines weg, ist das innerhalb
    eines Monats dem Finanzamt Österreich anzuzeigen, und die Steuer wird nachgehoben. Die Übertragung müssen Sie in jedem Fall erklären oder
    selbst berechnen lassen; fragen Sie ein Notariat oder eine Rechtsanwaltskanzlei. Stand: 23. Dezember 2026. -/
theorem grest_haelfte_an_ehefrau :
    z7 ⟨.ehegatte, .ja, .ja, 100, 20000000, .ja, ⟨2026, 3, 1⟩, ⟨2026, 3, 1⟩⟩ = .befreit 20000000 ∧
    z7 ⟨.ehegatte, .nein, .ja, 100, 20000000, .ja, ⟨2026, 3, 1⟩, ⟨2026, 3, 1⟩⟩ = .keine ∧
    z7 ⟨.ehegatte, .offen, .ja, 100, 20000000, .ja, ⟨2026, 3, 1⟩, ⟨2026, 3, 1⟩⟩ = .offen ∧
    steuer { gegenleistung := 0, grundstueckswert := 20000000, verhaeltnis := .ehegatte true } ⟨2026, 3, 1⟩ = some 100000 := by
  decide

open GrEStG.Betriebsfreibetrag GrEStG.Steuer in
/-- **Frage:** Ich übernehme den Betrieb meiner Mutter samt Betriebsgrundstück (Grundstückswert 1 000 000 Euro). Fällt Grunderwerbsteuer an?
    **Antwort:** Ja. Angenommen, es ist ein Gewerbebetrieb oder eine selbständige Arbeit, Sie übernehmen den ganzen Betrieb unentgeltlich und haben in
    den letzten fünf Jahren nichts von Ihrer Mutter erhalten: Ist sie 55 Jahre alt oder erwerbsunfähig, sind 900 000 Euro frei, und auf die
    100 000 Euro darüber sind es 500 Euro (§ 3 Abs 1 Z 2 GrEStG). Ist sie jünger und erwerbsfähig, sind es 25 250 Euro. Die Erwerbsunfähigkeit
    braucht ein Gutachten eines gerichtlich zertifizierten Sachverständigen oder eine Beurteilung des Sozialversicherungsträgers. Die Steuer wird
    nachgehoben, wenn Sie das Grundstück oder den Betrieb innerhalb von fünf Jahren weitergeben, betriebsfremd verwenden oder aufgeben, nicht aber
    bei einer selbst begünstigten Weitergabe oder einer Umgründung ohne einen solchen Grund beim Ersatzvermögen; einen Nacherhebungsgrund müssen Sie
    innerhalb eines Monats dem Finanzamt Österreich anzeigen. Lassen Sie die Übergabe von einem Notariat oder einer Rechtsanwaltskanzlei erklären
    oder selbst berechnen. Bei Land- und Forstwirtschaft gelten andere Beträge. Stand: 23. Dezember 2026. -/
theorem grest_betrieb_der_mutter :
    betriebsbefreiung ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden 60 .nein false, .betriebsanteil 1000,
        ⟨0, 100000000, .geradeLinie, 0⟩, some ⟨2026, 3, 1⟩, none⟩ = .befreit 90000000 ∧
    steuerBetrieb ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden 60 .nein false, .betriebsanteil 1000,
        ⟨0, 100000000, .geradeLinie, 0⟩, some ⟨2026, 3, 1⟩, none⟩ = some 50000 ∧
    betriebsbefreiung ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden 54 .nein true, .betriebsanteil 1000,
        ⟨0, 100000000, .geradeLinie, 0⟩, some ⟨2026, 3, 1⟩, none⟩ = .keine ∧
    steuer ⟨0, 100000000, .geradeLinie, 0⟩ ⟨2026, 3, 1⟩ = some 2525000 ∧
    nacherhebung AVG.Fristen.kalender2026 ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ .aufgabe = some .ja ∧
    nacherhebung AVG.Fristen.kalender2026 ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ (.uebertragung .ja .ja) = some .nein := by
  decide

/-! ## Grunderwerbsteuer: Rückabwicklung und Fristen -/

open GrEStG.Rueckabwicklung AVG.Fristen in
/-- **Frage:** Der Kauf meiner Wohnung wird rückgängig gemacht. Bekomme ich die Grunderwerbsteuer zurück?
    **Antwort:** Oft ja, aber nur auf Antrag beim Finanzamt Österreich. Lassen Sie sich dabei von Ihrem Notariat oder Ihrer Rechtsanwältin helfen; das gilt auch, wenn die Steuer
    selbst berechnet wurde (dann setzt das Finanzamt die Steuer neu fest oder entscheidet, dass keine zu zahlen ist). Ist die Steuerschuld noch nicht entstanden (etwa weil eine Genehmigung
    fehlt), fällt ohnehin keine Steuer an. Vereinbaren Sie mit derselben Verkäuferin die Aufhebung (oder üben Sie ein vorbehaltenes Rücktritts- oder Wiederkaufsrecht aus), muss das
    innerhalb von drei Jahren seit Entstehung der Steuerschuld geschehen, und die Verkäuferin muss wieder frei über die Wohnung verfügen können; wird der Vertrag nur aufgehoben, um an
    einen schon feststehenden neuen Käufer zu verkaufen, reicht das nach dem VwGH nicht (Ra 2025/16/0028). Wird rückgängig gemacht, weil die Vertragsbestimmungen nicht erfüllt werden,
    oder ist der Vertrag ungültig, gilt diese Dreijahresfrist nicht (§ 17 Abs 1 GrEStG). Den Antrag stellen Sie bis zum Ende des fünften Kalenderjahres nach dem Jahr der Rückabwicklung,
    jedenfalls aber bis ein Jahr nach der Festsetzung (§ 17 Abs 5). Das Beispiel: Steuerschuld am 2. März 2026. Stand: 23. Dezember 2026. -/
theorem grunderwerbsteuer_bei_rueckabwicklung :
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z1 (.vereinbarung true) .ja) ⟨2026, 4, 1⟩ = .ja ∧
      nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z1 (.vereinbarung true) (rueckgaengig .ja .ja)) ⟨2026, 4, 1⟩ = .nein ∧
      nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z1 (.vereinbarung true) .ja) ⟨2029, 4, 1⟩ = .nein ∧
      nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z2 .ja .ja .ja) ⟨2029, 4, 1⟩ = .ja ∧
      nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z3 .ja .ja) ⟨2029, 4, 1⟩ = .ja ∧
      nichtfestsetzung kalender2026 .nochNicht (.z3 .ja .ja) ⟨2026, 4, 1⟩ = .nein ∧
      erledigung .festgesetzt false = none ∧ erledigung .selbstberechnet true = some .festsetzungOderBescheid ∧
      antragsfrist kalender2026 ⟨2026, 4, 1⟩ none = tagNr 2031 12 31 := by
  decide

open GrEStG.Erklaerung GrEStG.Selbstberechnung GrEStG.Uebergang AVG.Fristen in
/-- **Frage:** Ich habe den Kaufvertrag am 30. November 2026 unterschrieben. Bis wann ist die Grunderwerbsteuer zu erklären?
    **Antwort:** Bei einem unbedingten Vertrag entsteht die Steuerschuld mit der Unterschrift; die Abgabenerklärung ist bis zum 15. des zweitfolgenden Monats fällig,
    hier also bis 15. Jänner 2027. Wenden Sie sich an ein Notariat oder eine Rechtsanwältin: Sie übermitteln die Erklärung elektronisch (selbst dürfen Sie das nur bei den
    Befreiungen des § 3 Abs 1 Z 4 und 5). Berechnen sie die Steuer selbst, muss das bis zum selben Tag geschehen, dann entfällt die Erklärung, sofern Ihre Angaben stimmen
    (§§ 10, 11 GrEStG). Ist der Vertrag genehmigungspflichtig oder bedingt, zählt erst die Genehmigung oder der Eintritt der Bedingung (§ 8). Erklärt oder berechnet wird ab
    1. Jänner 2027 nach der neuen Fassung der §§ 10 bis 16 (nach der Rechtsprechung des VwGH zum Verfahrensrecht); der letzte Tag bleibt derselbe. Stand: 23. Dezember 2026. -/
theorem grunderwerbsteuer_bis_wann :
    erklaerungsFrist kalender2026 (.steuerschuld (.unbedingt ⟨2026, 11, 30⟩)) = .bis (tagNr 2027 1 15) ∧
      selbstberechnungRechtzeitig kalender2026 (.steuerschuld (.unbedingt ⟨2026, 11, 30⟩)) ⟨2027, 1, 15⟩ = .ja ∧
      erklaerungsFrist kalender2026 (.steuerschuld (.genehmigungspflichtig none)) = .laeuftNicht ∧
      erklaerungPflicht false true .ja = .nein ∧ erklaerungPflicht false true .nein = .ja ∧
      darfUebermitteln .steuerschuldnerin false false = false ∧ darfUebermitteln .andere true false = true ∧
      verfahrensfassung ⟨2026, 12, 31⟩ = .alt ∧ verfahrensfassung ⟨2027, 1, 4⟩ = .neuAb2027 := by
  decide

/-! ## Verkauf der eigenen Wohnung: Immobilienertragsteuer -/

open EStG.Immobilienertragsteuer in
/-- **Frage:** Ich habe meine Eigentumswohnung 2023 um 300 000 Euro gekauft, seither dort durchgehend
    mit Hauptwohnsitz gewohnt und ziehe nun aus. Verkaufe ich sie um 380 000 Euro, muss ich
    Immobilienertragsteuer auf den Gewinn von 80 000 Euro zahlen?
    **Antwort:** Nein. Wer die Wohnung ab der Anschaffung mindestens zwei Jahre durchgehend als
    Hauptwohnsitz hatte und den Hauptwohnsitz aufgibt, ist von der Besteuerung ausgenommen (§ 30
    Abs 2 Z 1 lit a EStG), gleich wie hoch der Gewinn ist. -/
theorem immoest_hauptwohnsitz_drei_jahre :
    beurteile (wohnung hwDreiJahre) = .befreit := by
  decide

open EStG.Immobilienertragsteuer in
/-- **Frage:** Und wenn ich in der Wohnung nur ein Jahr mit Hauptwohnsitz gewohnt habe und sie dann
    mit demselben Gewinn von 80 000 Euro verkaufe: Muss ich 24 000 Euro Immobilienertragsteuer zahlen?
    **Antwort:** Ja. Bei weniger als zwei Jahren Hauptwohnsitz (und auch nicht fünf der letzten zehn
    Jahre) gilt die Befreiung nicht; der besondere Steuersatz von 30 Prozent ergibt 24 000 Euro
    (§ 30 Abs 3, § 30a Abs 1 EStG). -/
theorem immoest_hauptwohnsitz_ein_jahr :
    beurteile (wohnung hwEinJahr) = .steuerpflichtig 8000000 2400000 := by
  decide

/-! ## Makler bei der Mietwohnung -/

open MaklerG.Provision in
/-- **Frage:** Der Vermieter hat einen Makler beauftragt, eine Wohnung zu vermieten und zu
    inserieren. Darf mir der Makler als Wohnungssuchendem eine Provision verrechnen?
    **Antwort:** Nein. Hat der Vermieter den Makler als Erster beauftragt, kann der Makler nur mit dem
    Vermieter eine Provision vereinbaren (§ 17a Abs 1 MaklerG); eine Vereinbarung mit dem
    Wohnungssuchenden ist unwirksam (Erstauftraggeberprinzip). Das gilt für Maklerverträge ab dem
    1. 7. 2023; für ältere gilt § 17a noch nicht. -/
theorem makler_mietwohnung_vermieter_beauftragt :
    vomWohnungssuchenden { musterMiete with erster := some .vermieter, inseriertMitEinverstaendnis := some true }
      = .ausgeschlossen .vermieterWarErster := by
  decide

open MaklerG.Provision in
/-- **Frage:** Ich habe als Erste den Makler mit der Suche nach einer Mietwohnung beauftragt. Er hat die
    Wohnung, die ich nehme, aber mit Einverständnis des Vermieters inseriert. Muss ich Provision zahlen?
    **Antwort:** Nein. Wer die Wohnung mit Einverständnis des Vermieters inseriert oder bewirbt, darf mit
    der Wohnungssuchenden keine Provision vereinbaren (§ 17a Abs 3 Z 3 MaklerG). Das gilt für
    Maklerverträge ab dem 1. 7. 2023. -/
theorem makler_mietwohnung_inserat :
    vomWohnungssuchenden { musterMiete with inseriertMitEinverstaendnis := some true }
      = .ausgeschlossen .inseriertMitEinverstaendnis ∧
    vomWohnungssuchenden { musterMiete with maklervertrag := some ⟨2023, 6, 30⟩, inseriertMitEinverstaendnis := some true }
      = .altesRecht := by
  decide

open MaklerG.Provision in
/-- **Frage:** Ich hätte die Wohnung auch ohne den Makler gefunden. Muss ich ihm trotzdem Provision zahlen?
    **Antwort:** Die Provision setzt voraus, dass das Geschäft durch die verdienstliche Tätigkeit des Maklers
    zustande gekommen ist (§ 6 Abs 1 MaklerG). Steht fest, dass seine Tätigkeit nichts bewirkt hat, gibt es
    keine; bloß, dass Sie die Wohnung vermutlich auch selbst gefunden hätten, beantwortet das nicht. Bei
    Vereinbarungen über Leistungen ohne Vermittlungserfolg (§ 15 MaklerG) kann anderes gelten. -/
theorem makler_ohne_beitrag :
    anspruch { muster with verdienstlichUndUrsaechlich := .nein } = .bestehtNicht .nichtVerdienstlich ∧
    anspruch { muster with verdienstlichUndUrsaechlich := .offen } = .offen := by
  decide

open MaklerG.Beendigung in
/-- **Frage:** Was kostet es mich, wenn ich einen Alleinvermittlungsauftrag vorzeitig und ohne wichtigen Grund
    löse?
    **Antwort:** Aus § 15 Abs 2 Z 1 MaklerG nur dann etwas, wenn es vereinbart ist (mit Verbrauchern
    ausdrücklich und schriftlich, § 31 Abs 1 Z 3 KSchG; das Beispiel ist ein Verbrauchervertrag aus 2026). Die Vereinbarung wirkt höchstens bis zur
    vereinbarten, sonst ortsüblichen Provision, und das Gericht kann mäßigen (§ 15 Abs 3 MaklerG). Haben
    Sie einen wichtigen Grund, ist dieser Fall nicht erfüllt. -/
theorem makler_alleinauftrag_vorzeitig :
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some true) (some ⟨true, true, .ja⟩) (.vorzeitigeAufloesung .ja .ja) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some true) (some ⟨true, true, .ja⟩) (.vorzeitigeAufloesung .ja .nein) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some true) (some ⟨false, false, .ja⟩) (.vorzeitigeAufloesung .ja .ja) = .nein ∧
    obergrenze (some 1080000) none = some 1080000 ∧
    wirksamerBetrag 2000000 (obergrenze (some 1080000) none) = some 1080000 := by
  decide

open GrEStG.Bemessungsgrundlage GrEStG.Tarif in
/-- **Frage:** Wir tauschen Wohnungen: Ich gebe meine (gemeiner Wert 300 000 Euro) und bekomme eine mit einem Grundstückswert von 220 000 Euro,
    ohne Aufzahlung. Wovon zahle ich die Grunderwerbsteuer?
    **Antwort:** Angenommen, Sie tauschen mit einer fremden Person: Ihre Gegenleistung ist, was Sie hingeben, hier 300 000 Euro, mindestens der
    Grundstückswert Ihrer neuen Wohnung (§ 4 Abs 1 und 5, § 5 Abs 1 Z 2 GrEStG). Die Steuer für Ihren Erwerb beträgt 3,5 Prozent von 300 000 Euro,
    also 10 500 Euro. Die andere Person wird für ihren Erwerb gesondert besteuert: auf den Wert, den sie hingibt, mindestens den Grundstückswert
    Ihrer alten Wohnung. Zwischen Angehörigen (etwa Eltern und Kindern) zählt stattdessen der Grundstückswert mit dem Stufentarif. Lassen Sie die
    Steuer von einem Notariat oder einer Rechtsanwaltskanzlei berechnen; liegt der gemeine Wert unter dem Grundstückswert, braucht der Nachweis in
    der Regel ein Schätzungsgutachten. Stand: 23. Dezember 2026. -/
theorem grest_tausch_zweier_wohnungen :
    let s : Sachverhalt :=
      { vorgang := .erwerb .unterLebenden, luf := false, angehoerig := false, gegenleistung := .bekannt 30000000, wert := 22000000,
        gemeinerWert := 0, immobiliengesellschaft := .nein, alleGesellschafterAngehoerig := false, verwirklicht := some ⟨2026, 3, 1⟩,
        steuerschuld := ⟨2026, 3, 1⟩, todDesErblassers := none, gewaehlt2016 := false }
    tausch s s = (some 30000000, some 30000000) ∧ steuer s 0 = some 1050000 := by
  decide

open GrEStG.Gegenleistung GrEStG.Bemessungsgrundlage GrEStG.Tarif in
/-- **Frage:** Ich kaufe von einer fremden Person eine Wohnung um 200 000 Euro und übernehme dazu den Wohnbaukredit von 100 000 Euro, der auf der
    Wohnung im Grundbuch steht. Zählt der Kredit mit?
    **Antwort:** Ja, wenn Sie den Kredit übernehmen: die Schuld mit Zustimmung der Bank an Stelle der bisherigen Schuldnerseite, oder die
    Verpflichtung ihr gegenüber, für sie zu zahlen (Erfüllungsübernahme, Schad- und Klagloshaltung). Dann gehört er zur Gegenleistung (§ 5 Abs 1
    Z 1 GrEStG; VwGH 23. 4. 2025, Ra 2023/16/0081), und die Steuer rechnet von 300 000 Euro, sofern der Grundstückswert nicht höher ist:
    10 500 Euro. Übernehmen Sie nichts davon, zahlt also die verkaufende Partei den Kredit selbst (etwa aus dem Kaufpreis) zurück, zählt er nicht:
    7 000 Euro (bei einem Grundstückswert bis 200 000 Euro). Das bloße Pfandrecht im Grundbuch macht den Kredit nicht zur Gegenleistung. Ob der
    Vertrag eine solche Verpflichtung enthält, lassen Sie prüfen. Stand: 23. Dezember 2026. -/
theorem grest_kauf_mit_kredituebernahme :
    let s (g : Nat) : Sachverhalt :=
      { vorgang := .erwerb .unterLebenden, luf := false, angehoerig := false, gegenleistung := .bekannt g, wert := 20000000,
        gemeinerWert := 0, immobiliengesellschaft := .nein, alleGesellschafterAngehoerig := false, verwirklicht := some ⟨2026, 3, 1⟩,
        steuerschuld := ⟨2026, 3, 1⟩, todDesErblassers := none, gewaehlt2016 := false }
    uebernommeneHypothek 10000000 .ja = some 10000000 ∧ uebernommeneHypothek 10000000 .nein = some 0 ∧
    uebernommeneHypothek 10000000 .offen = none ∧ beimKauf ⟨20000000, 0, 10000000, 0, 0⟩ = 30000000 ∧
    steuer (s (beimKauf ⟨20000000, 0, 10000000, 0, 0⟩)) 0 = some 1050000 ∧ steuer (s 20000000) 0 = some 700000 := by
  decide

end AustrianLawLean.Fragen.Wohnungskauf
