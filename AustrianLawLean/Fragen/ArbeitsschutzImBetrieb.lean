import AustrianLawLean.ASchG.Arbeitnehmerpflichten
import AustrianLawLean.ASchG.Arbeitsschutzausschuss
import AustrianLawLean.ASchG.Arbeitsstaettenbewilligung
import AustrianLawLean.ASchG.Ausnahmen
import AustrianLawLean.ASchG.Betreuungswahl
import AustrianLawLean.ASchG.Meldungen
import AustrianLawLean.ASchG.Praeventivfachkraefte
import AustrianLawLean.ASchG.Praeventivpflichten
import AustrianLawLean.ASchG.Uebergangsrecht

/-!
# Fragen: Arbeitsschutz im Betrieb

Fragen von Beschäftigten und kleinen Betrieben in Österreich zu Sicherheitsfachkraft, Arbeitsmediziner, Präventionszentrum, Arbeitsschutzausschuss, Meldungen und Bewilligungen (§§ 73 bis 132 ASchG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `ASchG/`. Helfen können in Österreich das Arbeitsinspektorat und die Arbeiterkammer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArbeitsschutzImBetrieb

/-! ## Betreuung kleiner Betriebe -/

open ASchG.Betreuungswahl in
/-- **Frage:** Wir sind in Österreich ein Betrieb mit 20 Leuten. Müssen wir selbst eine Sicherheitsfachkraft und einen Arbeitsmediziner suchen? **Antwort:** Nein, wenn Sie kein eigenes Fachpersonal haben, können Sie das Präventionszentrum der Unfallversicherung (meist AUVA) nutzen. Das geht bis 50 Beschäftigte in der Arbeitsstätte und 250 insgesamt (§ 78 ASchG). -/
theorem frage_praeventionszentrum :
    sicherheitstechnik (einBetrieb 20) .praeventionszentrum = .ja ∧ arbeitsmedizin (einBetrieb 20) .praeventionszentrum = .ja ∧ sicherheitstechnik (einBetrieb 51) .praeventionszentrum = .nein := by decide

open ASchG.Betreuungswahl in
/-- **Frage:** Kann ich als Chef in Österreich selbst die Sicherheitsfachkraft machen? **Antwort:** Ja, bis 25 Beschäftigte mit einem Kurs von mindestens 72 Einheiten, bis 50 mit der vollen Ausbildung (§§ 78 und 78b ASchG). Nach dem Kurs brauchen Sie spätestens alle drei Jahre eine Weiterbildung. Einen Arbeitsmediziner oder das Präventionszentrum brauchen Sie trotzdem. -/
theorem frage_chef_als_sicherheitsfachkraft :
    sicherheitstechnik (einBetrieb 25 (.bescheinigung .ja)) .unternehmermodell = .ja ∧ sicherheitstechnik (einBetrieb 40 .fachausbildung) .unternehmermodell = .ja ∧ sicherheitstechnik (einBetrieb 40 (.bescheinigung .ja)) .unternehmermodell = .nein ∧
    arbeitsmedizin (einBetrieb 25 .fachausbildung) .unternehmermodell = .nein ∧ weiterbildungBis ⟨2024, 3, 1⟩ = ⟨2027, 3, 1⟩ := by decide +kernel

open ASchG.Betreuungswahl in
/-- **Frage:** Kann ich in Österreich beim Präventionszentrum anrufen, ohne dass mein Chef davon erfährt? **Antwort:** Ja, wenn Ihr Betrieb das Zentrum nutzt und weder Betriebsrat noch Sicherheitsvertrauensperson hat. Das Zentrum darf dem Chef nicht sagen, wer angerufen hat (§ 78a Abs 3 ASchG). Gibt es solche Vertreter, haben sie dieses Recht. -/
theorem frage_beim_zentrum_anrufen :
    darfDirektFragen true ⟨false, false⟩ .beschaeftigter = .ja ∧ darfDirektFragen true ⟨false, true⟩ .betriebsrat = .ja ∧ zentrumDarfNameNennen = false := by decide

open ASchG.Praeventivpflichten in
/-- **Frage:** Wir haben in Österreich eine externe Sicherheitsfachkraft. Haftet bei einem Verstoß jetzt sie statt mir als Chef? **Antwort:** Nein, verantwortlich für den Arbeitnehmerschutz bleiben Sie. Sie können die Verantwortung auch nicht per Vertrag an die Fachkraft abgeben (§ 83 Abs 9 ASchG). -/
theorem frage_verantwortung_abgeben : entlastet .fachkraefteBestellt = false ∧ uebertragungWirksam true = .nein := by decide

/-! ## Rechte der Beschäftigten -/

open ASchG.Praeventivfachkraefte in
/-- **Frage:** Mir macht die Arbeit gesundheitlich zu schaffen. Kann ich in Österreich zum Arbeitsmediziner der Firma? **Antwort:** Ja, die Firma muss dafür sorgen, dass er Sie auf Verlangen berät. Je nach den Gefahren an Ihrem Arbeitsplatz muss sie auf Ihren Wunsch auch eine regelmäßige Überwachung Ihrer Gesundheit ermöglichen (§ 81 Abs 4 und 5 ASchG). -/
theorem frage_zum_arbeitsmediziner : auskunft .arbeitsmediziner .beschaeftigter false = .ja ∧ gesundheitUeberwachen .ja .ja = .ja := by decide

open ASchG.Praeventivpflichten in
/-- **Frage:** Darf ich in Österreich lesen, was die Sicherheitsfachkraft über unseren Betrieb schreibt? **Antwort:** Den jährlichen Bericht ja, wenn es keine Sicherheitsvertrauensperson gibt. Dann muss ihn der Betrieb zur Einsicht auflegen. Sonst bekommt ihn die Sicherheitsvertrauensperson, fragen Sie dort nach (§ 84 Abs 3 ASchG). -/
theorem frage_bericht_lesen : berichtFuer false false .beschaeftigte = true ∧ berichtFuer true false .sicherheitsvertrauensperson = true ∧ berichtFuer true false .beschaeftigte = false := by decide

open ASchG.Praeventivpflichten in
/-- **Frage:** Die Sicherheitsfachkraft findet in Österreich eine akute Gefahr. Muss sie uns Beschäftigte warnen? **Antwort:** Ja, bei ernster und unmittelbarer Gefahr sofort alle Betroffenen, dazu den Arbeitgeber und den Betriebsrat. Andere Mängel muss sie dem Arbeitgeber und dem Betriebsrat melden (§ 86 ASchG). -/
theorem frage_fachkraft_warnt : mitteilen true .betroffeneBeschaeftigte = .ja ∧ mitteilen false .arbeitgeber = .ja ∧ mitteilen false .betriebsrat = .ja := by decide

/-! ## Arbeitsschutzausschuss -/

open ASchG.Arbeitsschutzausschuss in
/-- **Frage:** Ab wie vielen Leuten braucht unser Betrieb in Österreich einen Arbeitsschutzausschuss? **Antwort:** Ab 100 regelmäßig Beschäftigten in der Arbeitsstätte. Sind mindestens drei Viertel der Arbeitsplätze im Büro oder ähnlich ungefährlich, erst ab 250 (§ 88 ASchG). Er muss mindestens einmal im Kalenderjahr tagen. -/
theorem frage_arbeitsschutzausschuss :
    pflicht ⟨100, 100, 0⟩ = true ∧ pflicht ⟨99, 99, 0⟩ = false ∧ pflicht ⟨200, 200, 150⟩ = false ∧ pflicht ⟨250, 250, 250⟩ = true ∧ mindestensEineSitzung [] 2027 = false := by decide

open ASchG.Arbeitsschutzausschuss in
/-- **Frage:** Ich habe in Österreich einen Betrieb übernommen. Bekomme ich beim Arbeitsschutz Zeit? **Antwort:** Ein wenig, zwei Jahre lang. Der Arbeitsschutzausschuss braucht in dieser Zeit nur eine Sitzung, Einladung und Protokoll sind formfrei. Auch eine neue Sicherheitsvertrauensperson müssen Sie dem Arbeitsinspektorat erst innerhalb dieser zwei Jahre melden (§ 101a ASchG). Die Schutzpflichten selbst gelten sofort. -/
theorem frage_betrieb_uebernommen :
    erleichtert ⟨2027, 3, 1⟩ ⟨2029, 2, 28⟩ = .ja ∧ sitzungNachUebergabe ⟨2027, 3, 1⟩ [⟨2028, 10, 5⟩] = .ja ∧ vertrauenspersonMeldenBis ⟨2027, 3, 1⟩ = ⟨2029, 2, 28⟩ := by decide +kernel

/-! ## Baustellen und Unfälle melden -/

open ASchG.Meldungen in
/-- **Frage:** Meine Baufirma beginnt in Österreich einen Dachausbau, der drei Wochen dauert. Muss ich das melden? **Antwort:** Ja, spätestens eine Woche vor dem Beginn über die Baustellendatenbank im Internet (§ 97 ASchG). Nicht nötig ist das bei höchstens fünf Arbeitstagen, außer es geht um schwach gebundenen Asbest. Bei dringenden Arbeiten genügt der Tag des Beginns. -/
theorem frage_baustelle_melden :
    zuMelden ⟨15, .anderes, true, .keine, .nein⟩ = .ja ∧ zuMelden ⟨5, .anderes, true, .keine, .nein⟩ = .nein ∧ zuMelden ⟨5, .anderes, true, .keine, .ja⟩ = .ja ∧
    meldenBis ⟨2027, 4, 12⟩ false = ⟨2027, 4, 5⟩ ∧ meldenBis ⟨2027, 4, 12⟩ true = ⟨2027, 4, 12⟩ ∧ wegGenuegt .andererWeg ⟨2027, 4, 5⟩ = false := by decide +kernel

open ASchG.Meldungen in
/-- **Frage:** Ich bin Maler in Österreich und male zwei Wochen lang Wohnungen aus. Muss ich die Baustelle melden? **Antwort:** Nein, Malerarbeiten im Gebäude sind ausgenommen, ebenso etwa Fliesenlegen und Installationen (§ 3 der Bauarbeiterschutzverordnung). Für die Fassade gilt das nicht. Kommen Ihre Leute mit schwach gebundenem Asbest in Kontakt oder wird Bleistaub frei, müssen Sie melden, bei Bleistaub erst über fünf Arbeitstagen. -/
theorem frage_maler_melden :
    zuMelden ⟨10, .maler, true, .keine, .nein⟩ = .nein ∧ zuMelden ⟨10, .maler, false, .keine, .nein⟩ = .ja ∧ zuMelden ⟨10, .maler, true, .keine, .ja⟩ = .ja ∧ zuMelden ⟨10, .maler, true, .bleistaub, .nein⟩ = .ja ∧ zuMelden ⟨5, .maler, true, .bleistaub, .nein⟩ = .nein := by decide

open ASchG.Meldungen ASchG.Arbeitnehmerpflichten in
/-- **Frage:** Bei uns in Österreich ist ein Mitarbeiter schwer verunglückt. Wen muss ich als Arbeitgeber verständigen? **Antwort:** Sofort das Arbeitsinspektorat, wenn nicht schon die Polizei verständigt wird (§ 98 ASchG). Dazu kommt die Meldung an die Unfallversicherung binnen fünf Tagen, wenn jemand gestorben oder mehr als drei Tage arbeitsunfähig ist (§ 363 ASVG). -/
theorem frage_schwerer_arbeitsunfall :
    unverzueglichMelden .schwererArbeitsunfall false = true ∧ unverzueglichMelden .schwererArbeitsunfall true = false ∧
    unfallVersicherungMelden false 4 = .ja ∧ unfallVersicherungMelden true 0 = .ja ∧ unfallVersicherungMelden false 2 = .nein ∧ unfallmeldungSicherBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 6⟩ := by decide +kernel

/-! ## Behörde, Bewilligung und Sperre -/

open ASchG.Arbeitsstaettenbewilligung in
/-- **Frage:** Ich eröffne in Österreich ein Büro mit fünf Angestellten. Brauche ich dafür eine Bewilligung vom Arbeitsinspektorat? **Antwort:** Nein, eine Arbeitsstättenbewilligung brauchen nur bestimmte Betriebe, etwa Krankenanstalten, und auch die nur, wenn kein anderes Genehmigungsverfahren den Schutz der Beschäftigten mitprüft (§§ 92, 93 und 117 ASchG). Zuständig ist auch dort nicht das Arbeitsinspektorat, sondern meist die Bezirksverwaltungsbehörde. Andere Bewilligungen, etwa nach Bau- oder Gewerberecht, prüft diese Antwort nicht. -/
theorem frage_buero_eroeffnen : bewilligungNoetig (.anderer false) [] false = .nein ∧ bewilligungNoetig .krankenanstalt [] false = .ja ∧ bewilligungNoetig .schlachthof [.gewerbeordnung] false = .nein ∧ zustaendig .anderer = .bezirksverwaltungsbehoerde := by decide

open ASchG.Ausnahmen in
/-- **Frage:** Die Behörde hat unsere Werkstatt in Österreich wegen Gefahr gesperrt. Dürfen wir weiterarbeiten, bis über die Beschwerde entschieden ist? **Antwort:** Nein, die Beschwerde schiebt die Sperre nicht auf. Sie gilt höchstens ein Jahr (§ 96 ASchG). Ist die Gefahr beseitigt, muss die Behörde sie auf Antrag aufheben. -/
theorem frage_werkstatt_gesperrt :
    wirkt { sperreOhneBesonderes ⟨2027, 3, 1⟩ with beschwerde := true } ⟨2027, 4, 1⟩ = .ja ∧ wirkt (sperreOhneBesonderes ⟨2027, 3, 1⟩) ⟨2028, 3, 2⟩ = .nein := by decide +kernel

open ASchG.Praeventivpflichten in
/-- **Frage:** Das Arbeitsinspektorat hat mir in Österreich geschrieben, dass unser Arbeitsmediziner seine Aufgaben nicht erfüllt. Was muss ich tun? **Antwort:** Binnen vier Wochen schriftlich Stellung nehmen. Haben Sie einen Arbeitsschutzausschuss, müssen Sie ihn stattdessen sofort einberufen (§ 87 ASchG). -/
theorem frage_brief_vom_arbeitsinspektorat : reaktion false ⟨2027, 3, 1⟩ = .stellungnahmeBis ⟨2027, 3, 29⟩ ∧ reaktion true ⟨2027, 3, 1⟩ = .ausschussEinberufen := by decide +kernel

open ASchG.Uebergangsrecht in
/-- **Frage:** Mein Staplerschein ist aus dem Jahr 1985. Gilt er in Österreich noch? **Antwort:** Ja, Zeugnisse nach der alten Verordnung gelten weiter (§ 113 Abs 4 ASchG). Er kann aber entzogen werden wie ein neuer. -/
theorem frage_alter_staplerschein : alterNachweisGenuegt .altesZeugnis = true ∧ altesZeugnisEntziehbar = true := by decide

end AustrianLawLean.Fragen.ArbeitsschutzImBetrieb
