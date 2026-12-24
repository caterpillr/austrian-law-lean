import AustrianLawLean.FinStrG.Beschwerdeverfahren
import AustrianLawLean.FinStrG.Wiederaufnahme

/-!
# Fragen: Finanzstrafrecht, Strafverfügung und Rechtsmittel

Beispielfragen zu §§ 143 bis 170 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`) und nur für das Verfahren vor der Finanzstrafbehörde und dem Bundesfinanzgericht, nicht vor den Strafgerichten. Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtRechtsmittel

open FinStrG

/-- **Frage:** Am 30. November 2026 wurde mir eine Strafverfügung des Finanzstrafamts zugestellt. Wie wehre ich mich, und was riskiere ich?
    **Antwort:** Erheben Sie bis 30. Dezember 2026 schriftlich Einspruch bei der Behörde, die die Strafverfügung erlassen hat (§ 145 Finanzstrafgesetz). Geben Sie ihn an diesem Tag zur Post, genügt das: Die Tage des Postlaufs zählen nicht mit (§ 108 Abs 4 BAO). Heben Sie den Aufgabeschein auf. Eine Begründung ist nicht nötig, Beweismittel dürfen Sie gleich nennen. Bringen Sie ihn nicht beim Bundesfinanzgericht ein:
    Dort ist er falsch, und Sie riskieren, dass er zu spät zur Behörde kommt.
    Die Strafverfügung tritt außer Kraft, und das ordentliche Verfahren folgt. Bedenken Sie: Die Strafe kann dabei auch höher werden. Ohne Einspruch wirkt die Strafverfügung nach der Frist wie ein rechtskräftiges Erkenntnis. Fehlt darin die Belehrung über den Einspruch, läuft die Frist nicht. Haben Sie die Frist unverschuldet oder nur durch ein kleines Versehen versäumt,
    kommt die Wiedereinsetzung in Frage (§ 167). -/
theorem frage_einspruch_strafverfuegung :
    let ende := Erkenntnis.beschwerdefristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 30⟩ (.nenntFrist (.monate 1))
    let e : Strafverfuegung.Einspruch := ⟨.beschuldigter, ⟨2026, 12, 30⟩, .finanzstrafbehoerde, false⟩
    ende = some ⟨2026, 12, 30⟩ ∧ Strafverfuegung.folge ende [e] .niemand ⟨2026, 12, 30⟩ = .ausserKraft ∧ Strafverfuegung.folge ende [{ e with stelle := .andere false }] .niemand ⟨2026, 12, 31⟩ = .rechtskraeftig ∧ Strafverfuegung.folge ende [] .niemand ⟨2026, 12, 31⟩ = .rechtskraeftig ∧
    Wiederaufnahme.strengerErlaubt .einspruch = .ja ∧ Erkenntnis.beschwerdefristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 30⟩ .fehlt = none := by
  decide +kernel

/-- **Frage:** Meine Frau hat eine Strafverfügung der Finanz bekommen und ist auf Reisen. Kann ich für sie Einspruch erheben?
    **Antwort:** Nein, nicht als Ehepartner. Vertreten dürfen einen Beschuldigten nur zugelassene Verteidiger, vor allem Rechtsanwälte und Steuerberater; ein Einspruch von jemand anderem ist unwirksam und wird zurückgewiesen (§§ 77, 145 Finanzstrafgesetz). Ihre Frau kann ihn selbst schreiben und unterschreiben oder einen
    Verteidiger beauftragen. War sie ohne größeres Verschulden an der Einhaltung der Frist verhindert, kann sie binnen eines Monats nach dem Ende des Hindernisses die Wiedereinsetzung beantragen und muss den Einspruch gleichzeitig nachholen. -/
theorem frage_einspruch_fuer_ehefrau :
    Strafverfuegung.einspruchWirksam (some ⟨2026, 12, 30⟩) ⟨.unbefugter, ⟨2026, 12, 23⟩, .finanzstrafbehoerde, false⟩ = false ∧ Strafverfuegung.einspruchWirksam (some ⟨2026, 12, 30⟩) ⟨.beschuldigter, ⟨2026, 12, 23⟩, .finanzstrafbehoerde, false⟩ = true := by
  decide +kernel

/-- **Frage:** Der Zoll hat bei mir am Flughafen Zigaretten gefunden, 400 Euro Abgaben, und will 300 Euro Strafe. Ich soll zustimmen und auf den Einspruch verzichten. Kann ich es mir später anders überlegen?
    **Antwort:** Darauf sollten Sie sich nicht verlassen. Das Zollamt darf bei solchen Beträgen eine vereinfachte Strafverfügung erlassen, aber nur, wenn es Ihnen die Strafe vorher nennt, Sie einverstanden sind und schriftlich verzichten (§ 146 Finanzstrafgesetz). Verfahrenskosten zahlen Sie dann keine. Von 20. Juli 2022 bis 19. Juli 2024 konnte man den Verzicht
    binnen drei Tagen widerrufen, davor war schon der Einspruch ausgeschlossen. Der Satz wurde gestrichen, und ob die allgemeine Regel des § 145 Abs 3 noch hilft, ist nicht geklärt. Sie müssen nicht zustimmen: Dann führt die Behörde ein ordentliches Verfahren, in dem Sie sich verteidigen können. Haben Sie schon ohne Anwalt oder Steuerberater unterschrieben, widerrufen Sie vorsichtshalber binnen drei Tagen, schriftlich oder zur Niederschrift bei der Behörde, und lassen Sie sich beraten. -/
theorem frage_vereinfachte_strafverfuegung :
    let z := Strafverfuegung.musterZollfall
    let v := Strafverfuegung.vereinfachteErlaubt ⟨2026, 12, 23⟩
    v z = .ja ∧ v { z with einverstanden := false } = .nein ∧ v { z with verzichtSchriftlich := false } = .nein ∧ Strafverfuegung.zollVerzichtWiderrufbar ⟨2024, 7, 19⟩ false true = .ja ∧ Strafverfuegung.zollVerzichtWiderrufbar ⟨2026, 12, 23⟩ false true = .offen := by
  decide +kernel

/-- **Frage:** Ich will gegen das Straferkenntnis der Finanzstrafbehörde Beschwerde erheben. Muss ich trotzdem gleich zahlen, und kann die Strafe höher werden?
    **Antwort:** Die Frist beträgt einen Monat ab Zustellung; wurde das Erkenntnis mündlich verkündet, müssen Sie die Beschwerde schon binnen einer Woche danach anmelden, wenn Sie in der Verhandlung anwesend oder vertreten waren (§ 150). Bringen Sie sie schriftlich bei der Behörde ein, die das Erkenntnis erlassen hat; auch beim Bundesfinanzgericht ist sie rechtzeitig, wenn Sie die Frist einhalten. Zahlen müssen Sie vorerst nicht: Die rechtzeitige Beschwerde schiebt das Erkenntnis auf (§ 151 Abs 2 Finanzstrafgesetz); ausgenommen ist nur eine wegen Fluchtgefahr verhängte Haft. Höher werden darf die Strafe nur, wenn auch der Amtsbeauftragte Beschwerde erhebt, und das kann er nur gegen Erkenntnisse eines Spruchsenates. Eine Ausnahme macht der Verwaltungsgerichtshof, wenn die falsche Behörde entschieden hatte und das Erkenntnis deshalb aufgehoben wurde.
    Hat nur der Beschuldigte angefochten, darf auch die Ersatzfreiheitsstrafe nicht steigen. In die Beschwerde gehören das Erkenntnis, das Sie bekämpfen, die bekämpften Punkte, die gewünschten Änderungen, die Begründung und neue Beweise. Über eine Beschwerde wird in der Regel mündlich verhandelt. Bekämpfen Sie aber nur die rechtliche Beurteilung oder nur die Höhe der Strafe oder beträgt sie höchstens 500 Euro, kann das Gericht davon absehen, wenn niemand die Verhandlung in der Beschwerde beantragt hat (§ 160 Abs 2). Beantragen Sie sie dort, wenn Sie eine wollen. Fehlt etwas, muss die Behörde Ihnen Zeit zum Verbessern geben; lassen Sie diese Frist verstreichen, gilt die Beschwerde als
    zurückgenommen. -/
theorem frage_beschwerde_folgen :
    Beschwerde.aufschub .erkenntnis false .nein .nein = .kraftGesetzes ∧ Beschwerde.aufschub .haftNachErkenntnis false .nein .nein = .nichtGeregelt ∧ Erkenntnis.stelleRichtig .bundesfinanzgericht = true ∧
    (let a : Beschwerdeverfahren.Strafe := ⟨500000, 10, 0, false, 0⟩
     let s := fun g b => Beschwerdeverfahren.strafeErlaubt g false a b
     s .ohneAmtsbeauftragten { a with geldCent := 600000 } = .nein ∧ s .ohneAmtsbeauftragten { a with ersatzTage := 12 } = .nein ∧ s .amtsbeauftragter { a with geldCent := 600000, ersatzTage := 12 } = .ja ∧ s .nachUnzustaendigkeit { a with geldCent := 600000 } = .ja) ∧
    Beschwerde.darfErkenntnisAnfechten false false .amtsbeauftragter = false ∧ Beschwerde.fehlend (.gegenEntscheidung true) [.angefochteneEntscheidung] = [.anfechtungspunkte, .beantragteAenderungen, .begruendung, .neueTatsachenUndBeweise] ∧ Beschwerde.erledigung true true .ohneAuftrag = .maengelauftrag ∧ Beschwerde.erledigung true true .nichtBehoben = .giltAlsZurueckgenommen ∧
    (let b := { Beschwerdeverfahren.musterLage with nurStrafhoehe := true }
     Beschwerdeverfahren.bfgVerhandlung ⟨2026, 12, 23⟩ b = some .kannAbsehen ∧ Beschwerdeverfahren.bfgVerhandlung ⟨2026, 12, 23⟩ { b with beantragt := true } = some .noetig) := by
  decide +kernel

/-- **Frage:** Nach der Verkündung am 21. Dezember 2026 habe ich noch im Saal auf die Beschwerde verzichtet. Ich hatte keinen Verteidiger dabei. Ist das endgültig?
    **Antwort:** Noch nicht. Ohne Rechtsanwalt, Steuerberater oder anderen berufsmäßigen Parteienvertreter können Sie den Verzicht binnen drei Tagen schriftlich oder zur Niederschrift bei der Behörde widerrufen, die das Erkenntnis erlassen hat (§ 154 Finanzstrafgesetz). Weil der 24. Dezember und die Tage danach frei sind, endet die Frist hier am Montag, 28. Dezember 2026. Bis dahin müssen Sie auch die Beschwerde anmelden, denn dafür haben Sie nur eine Woche ab der Verkündung. War Ihr
    berufsmäßiger Parteienvertreter dabei, ist kein Widerruf vorgesehen. -/
theorem frage_verzicht_im_saal :
    let k := AVG.Fristen.kalender2026
    let v : Strafverfuegung.Verzicht := ⟨true, false, ⟨2026, 12, 21⟩, some ⟨2026, 12, 28⟩⟩
    Strafverfuegung.widerrufBis k ⟨2026, 12, 21⟩ = some ⟨2026, 12, 28⟩ ∧ Beschwerde.beschwerdeVerzichtet k v true = .nein ∧ Beschwerde.beschwerdeVerzichtet k { v with widerruf := some ⟨2026, 12, 29⟩ } true = .ja ∧ Beschwerde.beschwerdeVerzichtet k { v with mitVertreter := true } true = .ja ∧ Erkenntnis.anmeldefristEnde k ⟨2026, 12, 21⟩ = ⟨2026, 12, 28⟩ := by
  decide +kernel

/-- **Frage:** Ich war nach einem Unfall bis 30. November 2026 im Koma und habe die Beschwerdefrist gegen mein Straferkenntnis versäumt, sie endete am 16. November. Ist alles verloren?
    **Antwort:** Nein. Beantragen Sie bis 30. Dezember 2026 die Wiedereinsetzung bei der Finanzstrafbehörde, legen Sie Belege aus dem Spital bei und schicken Sie die Beschwerde gleich mit (§ 167 Finanzstrafgesetz). Ein kleines Versehen schadet nicht, grobe Nachlässigkeit schon. Später als ein Jahr nach dem Ende der versäumten Frist geht
    es nicht mehr. Der Antrag stoppt die Vollstreckung nicht von selbst; die Behörde kann das aber anordnen, ersuchen Sie darum. Lehnt sie die Wiedereinsetzung ab, können Sie dagegen binnen eines Monats Beschwerde erheben. -/
theorem frage_frist_im_spital_versaeumt :
    let a : Wiederaufnahme.Antrag := ⟨true, .frist ⟨2026, 11, 16⟩ true .ja, .ja, .ja, .keines, false, ⟨2026, 11, 30⟩, ⟨2026, 12, 30⟩⟩
    let w := Wiederaufnahme.wiedereinsetzung AVG.Fristen.kalender2026
    w a = .zuBewilligen ∧ w { a with gestellt := ⟨2026, 12, 31⟩ } = .verspaetet ∧ w { a with versaeumt := .frist ⟨2026, 11, 16⟩ false .ja } = .abzulehnen ∧ w { a with verschulden := .schwerer } = .abzulehnen ∧ w { a with verschulden := .minder } = .zuBewilligen ∧ Beschwerde.anfechtbar (.bescheid .keine) false = .sofort := by
  decide +kernel

/-- **Frage:** Ich wurde 2024 wegen Abgabenhinterziehung bestraft, das Erkenntnis ist seit 9. Dezember 2024 rechtskräftig. Am 28. September 2026 habe ich einen Zeugen gefunden, der mich entlastet. Kann ich das Verfahren noch einmal aufrollen?
    **Antwort:** Ja, wenn Sie den Zeugen im ersten Verfahren nicht nennen konnten und seine Aussage voraussichtlich zu einem anderen Ergebnis geführt hätte (§ 165 Finanzstrafgesetz). Beantragen Sie die Wiederaufnahme binnen drei Monaten, seit Sie von ihm wissen, hier bis 28. Dezember 2026, und zwar bei der Behörde, die entschieden hat, oder beim
    Bundesfinanzgericht, wenn dieses zuletzt entschieden hat. Fünf Jahre nach der Rechtskraft ist es bei der Abgabenhinterziehung zu spät. Schlechter als früher darf es für Sie auf Ihren Antrag hin nicht ausgehen. Kannten Sie den Zeugen schon damals oder hätten Sie ihn bei gehöriger Aufmerksamkeit kennen müssen, genügt das nicht, außer Sie konnten nicht wissen, dass er etwas Entlastendes sagen kann. -/
theorem frage_neuer_zeuge :
    let l : Wiederaufnahme.Lage := ⟨.beschuldigter, .neueTatsachen .ja, .ja, false, false, .uebrige, ⟨2024, 12, 9⟩, ⟨2026, 9, 28⟩, ⟨2026, 12, 28⟩⟩
    let p := Wiederaufnahme.pruefe AVG.Fristen.kalender2026
    p l = .zuVerfuegen ∧ p { l with tag := ⟨2026, 12, 29⟩ } = .antragVerspaetet ∧ p { l with grund := .neueTatsachen .nein } = .grundGenuegtNicht ∧ Wiederaufnahme.fristOffen .uebrige ⟨2024, 12, 9⟩ ⟨2029, 12, 7⟩ = .ja ∧ Wiederaufnahme.fristOffen .uebrige ⟨2024, 12, 9⟩ ⟨2029, 12, 12⟩ = .nein ∧ Wiederaufnahme.strengerErlaubt (.wiederaufnahmeAufAntrag false) = .nein := by
  decide +kernel

/-- **Frage:** Gegen mich läuft seit Herbst 2025 ein Finanzstrafverfahren. Am 1. Juni 2026 habe ich bei der Finanzstrafbehörde die Einstellung beantragt und keine Antwort bekommen. Was kann ich tun?
    **Antwort:** Seit 2. Dezember 2026 können Sie Säumnisbeschwerde an das Bundesfinanzgericht erheben, weil über einen Antrag, den das Gesetz vorsieht, sechs Monate lang nicht entschieden wurde (§ 152 Abs 3 Finanzstrafgesetz). Bringen Sie sie bei der säumigen Behörde ein und legen Sie dar, wann der Antrag dort einlangte. Den Antrag auf Einstellung sieht das Gesetz erst vor, wenn seit der Einleitung oder seit der rechtskräftigen Entscheidung über Ihren letzten solchen Antrag sechs Monate vergangen sind (§ 124 Abs 1); das ist hier erfüllt. Das Gericht setzt der Behörde eine
    Frist von höchstens drei Monaten, die es einmal verlängern kann. Entscheidet sie auch dann nicht, entscheidet das Gericht über Ihren Antrag. Liegt die Verspätung nicht überwiegend an der Behörde, wird Ihre Beschwerde abgewiesen. Ist das Untersuchungsverfahren inzwischen abgeschlossen, ist Ihr Antrag auf Einstellung gegenstandslos (§ 124 Abs 1). -/
theorem frage_behoerde_antwortet_nicht :
    let s := Beschwerde.saeumnisbeschwerde AVG.Fristen.kalender2026 true ⟨2026, 6, 1⟩
    s ⟨2026, 12, 1⟩ = .nein ∧ s ⟨2026, 12, 2⟩ = .ja ∧ Beschwerde.saeumnisende false .ja = .gerichtEntscheidet ∧ Beschwerde.saeumnisende false .nein = .abweisung ∧ Beschwerde.verlaengerungErlaubt true .ja = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtRechtsmittel
