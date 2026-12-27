import AustrianLawLean.SPG.AggressivesVerhalten
import AustrianLawLean.SPG.Beschwerde
import AustrianLawLean.SPG.Kostenersatz
import AustrianLawLean.SPG.Rechtsschutzbeauftragter
import AustrianLawLean.SPG.Richtlinienbeschwerde
import AustrianLawLean.SPG.Schlussbestimmungen
import AustrianLawLean.SPG.Verwaltungsstrafen

/-!
# Fragen: Strafen, Beschwerden und Kosten rund um die Polizei

Beispielfragen zu den §§ 81 bis 98 SPG. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PolizeiStrafenBeschwerden

open AustrianLawLean.Grundlagen.Wertung.Wertung

open SPG.AggressivesVerhalten in
/-- **Frage:** Ist es strafbar, einen Polizisten anzuschreien? **Antwort:** Ja, das kann es in Österreich sein, wenn Sie sich trotz Abmahnung weiter aggressiv verhalten, während er seine Aufgaben erfüllt, und damit seine Amtshandlung behindern: Es droht eine Geldstrafe bis 750 Euro, bei erschwerenden Umständen bis zu einer Woche Haft, im Wiederholungsfall bis zu zwei. Ohne Abmahnung gibt es diese Strafe nicht. Behindern Sie nichts, ist die Rechtslage strittig: Das Gesetz verlangt seit 2016 keine Behinderung mehr, der Verwaltungsgerichtshof schon. Für Lärm und Beschimpfungen kann es Strafen nach Landesgesetzen geben, bei Drohung oder Gewalt droht ein gerichtliches Verfahren. -/
theorem frage_polizei_anschreien :
    beispielVorfall.strafbar = ja ∧ { beispielVorfall with abgemahnt := false }.strafbar = nein ∧ { beispielVorfall with behindertAmtshandlung := nein }.strafbar = offen ∧
    SPG.Ordnungsstoerung.geldstrafeBis ⟨2026, 12, 27⟩ = some 750 ∧ beispielVorfall.haftBisTage ja false = some 7 ∧ beispielVorfall.haftBisTage ja true = some 14 ∧ beispielVorfall.haftBisTage nein false = some 0 ∧
    { beispielVorfall with gerichtlichStrafbar := ja }.strafbar = nein := by
  decide

open SPG.Ordnungsstoerung in
/-- **Frage:** Kann man Sie strafen, weil Sie in der Öffentlichkeit laut fluchen? **Antwort:** Nein, nicht allein deswegen nach dem Sicherheitspolizeigesetz. Die Strafe für Ordnungsstörung, bis 750 Euro, setzt voraus, dass Ihr Verhalten Ärgernis erregen kann und die öffentliche Ordnung stört, etwa wenn Sie Passanten den Weg verstellen; ob auch wirklich jemand Anstoß nehmen muss, ist nicht sicher. Für Lärm und Verletzung des Anstands gibt es in Österreich aber eigene Strafen in Landesgesetzen. Wer sein Recht auf Versammlung oder freie Meinung ausübt, ist nach dem Sicherheitspolizeigesetz gerechtfertigt, solange er dessen Grenzen einhält. -/
theorem frage_laut_fluchen :
    Verhalten.strafbar ⟨ja, ja, nein, nein, nein⟩ = nein ∧ Verhalten.strafbar ⟨ja, ja, ja, nein, nein⟩ = ja ∧ Verhalten.strafbar ⟨ja, ja, ja, ja, nein⟩ = nein ∧ Verhalten.strafbar ⟨ja, nein, ja, nein, nein⟩ = offen ∧ Verhalten.strafbar ⟨nein, ja, ja, nein, nein⟩ = nein ∧ geldstrafeBis ⟨2026, 12, 27⟩ = some 750 := by
  decide

open SPG.Ordnungsstoerung in
/-- **Frage:** Ist es strafbar, bei einem Unfall zu gaffen oder zu fotografieren? **Antwort:** Ja, in Österreich, wenn Sie trotz Abmahnung Helfer behindern oder die Privatsphäre der Betroffenen unzumutbar beeinträchtigen; es droht eine Geldstrafe bis 750 Euro. Bei erschwerenden Umständen ist auch Haft bis zu einer Woche möglich, im Wiederholungsfall bis zu zwei. Ohne Abmahnung gibt es diese Strafe nicht. Bilder von Verletzten oder Toten zu verbreiten, kann daneben nach anderen Gesetzen verboten oder strafbar sein. -/
theorem frage_gaffen :
    AmUnfallort.strafbar ⟨ja, true, ja, nein, nein⟩ = ja ∧ AmUnfallort.strafbar ⟨ja, true, nein, ja, nein⟩ = ja ∧ AmUnfallort.strafbar ⟨ja, false, ja, ja, nein⟩ = nein ∧
    geldstrafeBis ⟨2026, 12, 27⟩ = some 750 ∧ haftBisTage ja false = some 7 ∧ haftBisTage ja true = some 14 ∧ haftBisTage nein false = some 0 := by
  decide

open SPG.AggressivesVerhalten in
/-- **Frage:** Sie waren so betrunken, dass Sie nicht mehr wussten, was Sie tun. Können Sie trotzdem gestraft werden? **Antwort:** Ja, in Österreich dafür, dass Sie sich schuldhaft in diesen Zustand versetzt und dann etwas getan haben, das sonst eine Verwaltungsübertretung wäre. Es drohen bis 750 Euro, aber nie mehr, als auf die Tat selbst steht. Haft bis zu zwei Wochen gibt es nur bei erschwerenden Umständen und nur, wenn sie auch für die Tat droht. Waren Sie betrunken, aber noch zurechnungsfähig, werden Sie für die Tat selbst bestraft. Den Führerschein können Sie nach einer Alkoholfahrt auch dann verlieren. -/
theorem frage_vollrausch :
    Rauschtat.strafbar ⟨ja, ja, ja, nein⟩ = ja ∧ Rauschtat.strafbar ⟨ja, nein, ja, nein⟩ = nein ∧ Rauschtat.strafbar ⟨nein, ja, ja, nein⟩ = nein ∧ rauschGeldstrafeBis ⟨2026, 12, 27⟩ 5900 = some 750 ∧ rauschGeldstrafeBis ⟨2026, 12, 27⟩ 90 = some 90 ∧
    rauschHaftBisTage ja 42 = some 14 ∧ rauschHaftBisTage ja 0 = some 0 ∧ rauschHaftBisTage nein 42 = some 0 := by
  decide

open SPG.Verwaltungsstrafen in
/-- **Frage:** Dürfen Sie als Polizist verkleidet auf die Straße gehen? **Antwort:** Nein, in Österreich nicht mit einer echten oder täuschend ähnlichen Polizeiuniform; auch einzelne Uniformteile sind geschützt. Es droht eine Geldstrafe bis 750 Euro. Erlaubt ist es für szenische Zwecke, etwa bei Theater oder Film; ob ein Faschingsumzug dazu zählt, sagt das Gesetz nicht. Ein Kostüm, das niemand für echt hält, ist nicht verboten. Wer als falscher Polizist auftritt und amtlich handelt, kann gerichtlich strafbar sein. -/
theorem frage_polizeikostuem :
    Uniform.strafbar ⟨ja, nein, true, nein, nein⟩ nein = ja ∧ Uniform.strafbar ⟨nein, ja, true, nein, nein⟩ nein = ja ∧ Uniform.strafbar ⟨nein, nein, true, nein, nein⟩ nein = nein ∧ Uniform.strafbar ⟨ja, nein, true, ja, nein⟩ nein = nein ∧
    Uniform.strafbar ⟨ja, nein, true, offen, nein⟩ nein = offen ∧ SPG.Ordnungsstoerung.geldstrafeBis ⟨2026, 12, 27⟩ = some 750 := by
  decide

open SPG.Verwaltungsstrafen in
/-- **Frage:** Was droht, wenn jemand trotz Betretungsverbots in die Wohnung zurückkommt? **Antwort:** In Österreich eine Geldstrafe bis 2 500 Euro, im Wiederholungsfall bis 5 000, und wer nicht zahlen kann, muss bis zu sechs Wochen in Ersatzhaft. Dasselbe droht, wenn er sich dem gefährdeten Menschen verbotenerweise nähert oder die vorgeschriebene Beratung nicht macht. Hört er trotz Abmahnung nicht auf und reicht das Wegweisen nicht, darf ihn die Polizei festnehmen. Bei einer einstweiligen Verfügung des Gerichts und bei Drohung oder Gewalt gelten eigene Regeln. -/
theorem frage_betretungsverbot_missachtet :
    (Verstoss.rueckkehr ja ja).tatbestand = ja ∧ (Verstoss.rueckkehr ja ja).rahmen = ⟨2500, 5000, 6⟩ ∧ (Verstoss.annaeherung ja ja).tatbestand = ja ∧ (Verstoss.annaeherung ja ja).rahmen = ⟨2500, 5000, 6⟩ ∧
    (Verstoss.beratung ja nein nein).tatbestand = ja ∧ (Verstoss.beratung ja nein nein).rahmen = ⟨2500, 5000, 6⟩ ∧
    (Verstoss.rueckkehr ja ja).darfFestnehmen SPG.Ordnungsstoerung.beispielStoerer nein = ja ∧ (Verstoss.rueckkehr ja ja).darfFestnehmen SPG.Ordnungsstoerung.beispielStoerer ja = nein := by
  decide

open SPG.Beschwerde in
/-- **Frage:** Die Polizei hat Sie zu Unrecht festgenommen. Wo und bis wann können Sie sich beschweren? **Antwort:** In Österreich beim Landesverwaltungsgericht, binnen sechs Wochen ab dem Tag, an dem Sie von der Rechtsverletzung wissen. Konnten Sie sich wegen der Haft nicht beschweren, beginnt die Frist erst, wenn dieses Hindernis wegfällt. Solange Sie festgehalten werden, können Sie die Beschwerde auch der Behörde geben, wenn sich die Festnahme auf das Sicherheitspolizeigesetz stützt. Beruht die Festnahme auf einer Anordnung der Staatsanwaltschaft, gilt das alles nicht: Gegen die gerichtliche Bewilligung haben Sie nur 14 Tage für eine Beschwerde, einzubringen bei der Staatsanwaltschaft. -/
theorem frage_beschwerde_festnahme :
    Gegenstand.zwang.rechtsweg = .landesverwaltungsgericht ∧ fristende AVG.Fristen.kalender2026 (some (AVG.Fristen.tagNr 2026 12 4)) .keine = some (AVG.Fristen.tagNr 2027 1 15) ∧
    fristende AVG.Fristen.kalender2026 (some (AVG.Fristen.tagNr 2026 12 4)) (.weggefallen (AVG.Fristen.tagNr 2026 12 7)) = some (AVG.Fristen.tagNr 2027 1 18) ∧
    einbringen true true = [.landesverwaltungsgericht, .anhaltendeBehoerde] ∧ einbringen false true = [.landesverwaltungsgericht] ∧ (Gegenstand.anordnungStaatsanwaltschaft true).rechtsweg = .beschwerdeGegenBewilligung ∧
    Rechtsweg.beschwerdeGegenBewilligung.letzterTag AVG.Fristen.kalender2026 Grundlagen.Fristende.argKalender (AVG.Fristen.tagNr 2026 12 4) = some (AVG.Fristen.tagNr 2026 12 18) := by
  decide +kernel

open SPG.Richtlinienbeschwerde in
/-- **Frage:** Ein Polizist war unhöflich zu Ihnen. Was können Sie tun? **Antwort:** Beschweren Sie sich binnen sechs Wochen bei der Dienstaufsicht, bei der Bundespolizei ist das die Landespolizeidirektion; rechnen Sie sicherheitshalber ab dem Vorfall. Sie muss Ihnen in Österreich mitteilen, was sie festgestellt hat und ob eine Richtlinie verletzt wurde. Sie kann auch ein Gespräch mit dem Polizisten anbieten. Seit September 2025 steht nicht mehr im Gesetz, wie Sie die Antwort vor Gericht bringen; zwei Landesverwaltungsgerichte haben solche Fälle zurückgewiesen, ein Höchstgericht hat noch nicht entschieden. Hat der Polizist Sie beschimpft oder sonst Ihre Rechte verletzt, können Sie sich binnen sechs Wochen direkt beim Landesverwaltungsgericht beschweren. -/
theorem frage_unhoeflicher_polizist :
    Aufsichtsbeschwerde.anspruchAufMitteilung ⟨⟨2026, 10, 5⟩, ⟨2026, 10, 5⟩, ⟨2026, 11, 16⟩, ja, true⟩ = ja ∧ Aufsichtsbeschwerde.anspruchAufMitteilung ⟨⟨2026, 10, 5⟩, ⟨2026, 10, 5⟩, ⟨2026, 11, 17⟩, ja, true⟩ = nein ∧
    darfAusspracheErmoeglichen ja true = ja ∧ Antwort.nichtVerletzt.gericht ⟨2025, 8, 31⟩ true nein = ja ∧ Antwort.nichtVerletzt.gericht ⟨2026, 12, 1⟩ true nein = offen ∧ Antwort.nichtVerletzt.gericht ⟨2026, 12, 1⟩ true ja = ja ∧
    SPG.Beschwerde.Gegenstand.anderesVerhalten.rechtsweg = .landesverwaltungsgericht := by
  decide +kernel

open SPG.Kostenersatz in
/-- **Frage:** Müssen Sie zahlen, wenn Ihre Alarmanlage grundlos die Polizei ruft? **Antwort:** Ja, in Österreich auch bei einem technischen Defekt, sobald die Polizei deswegen nachsieht. Es sind 87 Euro, bei einer Anlage mit direkter Verbindung zur Polizei oder mit Telefonwählgerät 218 Euro. Haben Sie eine solche Anlage gemeldet und einer verlangten Datenverarbeitung zugestimmt, sind es 131 Euro. War wirklich ein Einbrecher am Werk, zahlen Sie nichts, auch wenn er geflohen ist. -/
theorem frage_fehlalarm :
    Alarm.kostet ⟨true, nein, false⟩ = ja ∧ Alarm.kostet ⟨false, nein, false⟩ = nein ∧ Alarm.kostet ⟨true, ja, false⟩ = nein ∧ Anlage.betrag ⟨false, false, false, false⟩ = 87 ∧ Anlage.betrag ⟨true, false, false, false⟩ = 218 ∧
    Anlage.betrag ⟨true, true, true, true⟩ = 131 ∧ Anlage.betrag ⟨true, true, true, false⟩ = 218 := by
  decide

open SPG.Kostenersatz in
/-- **Frage:** Müssen Sie zahlen, wenn Sie der Polizeihubschrauber vom Berg holt? **Antwort:** Ja, in Österreich, wenn Sie sich grob fahrlässig in Gefahr gebracht haben, also auffallend und ungewöhnlich sorglos waren. Dann kostet der Hubschrauber 53 Euro je Minute und jeder weitere Polizist 34 Euro je angefangener Stunde; eine Stunde Flug macht 3 180 Euro. Werden mehrere gerettet, ist der Betrag aufzuteilen, soweit das geht. Bei leichter Unachtsamkeit verlangt die Polizei nichts, aber Bergrettung und private Flugrettung verrechnen ihre Kosten nach eigenen Regeln. -/
theorem frage_hubschrauber :
    (Einsatzgrund.selbstInGefahr ja).kostet true = ja ∧ (Einsatzgrund.selbstInGefahr nein).kostet true = nein ∧ einsatzbetrag [] 1 = 53 ∧ einsatzbetrag [1] 0 = 34 ∧ einsatzbetrag [61] 0 = 68 ∧ einsatzbetrag [] 60 = 3180 := by
  decide

open SPG.Kostenersatz in
/-- **Frage:** Sie haben den Polizeinotruf gewählt, und dann war gar nichts. Müssen Sie den Einsatz zahlen? **Antwort:** Nein, wenn Sie wirklich an eine Gefahr geglaubt haben. Für den Notruf selbst zahlt in Österreich nur, wer absichtlich falsch meldet: 34 Euro je Polizist und angefangener Stunde, 53 Euro je Hubschrauberminute. Wer sich grob fahrlässig in Gefahr gebracht hat, zahlt aus diesem Grund. Für den absichtlichen Missbrauch kann es daneben Strafen nach anderen Gesetzen geben. -/
theorem frage_notruf_irrtum :
    (Einsatzgrund.notmeldung ja nein).kostet true = nein ∧ (Einsatzgrund.notmeldung ja ja).kostet true = ja ∧ einsatzbetrag [30] 0 = 34 ∧ einsatzbetrag [30, 61] 0 = 102 ∧ einsatzbetrag [] 1 = 53 ∧ (Einsatzgrund.selbstInGefahr ja).kostet true = ja := by
  decide

open SPG.Rechtsschutzbeauftragter in
/-- **Frage:** Erfahren Sie, wenn die Polizei Sie heimlich beobachtet hat? **Antwort:** Nicht immer, aber die Polizei muss in Österreich jede Observation und jede verdeckte Ermittlung nach dem Sicherheitspolizeigesetz einem unabhängigen Rechtsschutzbeauftragten melden. Stellt er fest, dass beim Verarbeiten Ihrer Daten Ihre Rechte verletzt wurden und Sie davon nichts wissen, muss er Sie informieren. Geht das nicht, etwa weil es Ermittlungen gefährden würde, muss er für Sie Beschwerde bei der Datenschutzbehörde erheben. Für Überwachung in einem Strafverfahren gelten andere Regeln. -/
theorem frage_heimlich_beobachtet :
    Massnahme.observation.einbindung = .inKenntnis ∧ Massnahme.verdeckteErmittlung.einbindung = .inKenntnis ∧ pflichtBeiVerletzung true false true = .betroffenenInformieren ∧ pflichtBeiVerletzung true false false = .beschwerdeAnDatenschutzbehoerde ∧
    pflichtBeiVerletzung false false true = .keine ∧ weisungBindet true = nein := by
  decide

end AustrianLawLean.Fragen.PolizeiStrafenBeschwerden
