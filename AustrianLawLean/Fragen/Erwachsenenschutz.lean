import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.ABGB.ErwachsenenschutzBehandlung
import AustrianLawLean.PatVG.Patientenverfuegung
import AustrianLawLean.NO.Vertretungsverzeichnis

/-!
# Fragen: Erwachsenenschutz und Patientenverfügung

Beispielfragen an die Module von AP 27. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Erwachsenenschutz

/-! ## Vertretung durch Angehörige -/

open ABGB.Erwachsenenschutz Grundlagen.Fristende in
/-- **Frage:** Meine Mutter hat Demenz, kann keinen Vertreter mehr wählen, hat keine Vorsorgevollmacht
    und nie einer Vertretung widersprochen. Ich bin ihre volljährige Tochter. Kann ich sie vertreten,
    ohne dass das Gericht jemanden bestellt?
    **Antwort:** Ja, als nächste Angehörige kommt für Sie die gesetzliche Erwachsenenvertretung in
    Betracht (§ 268 ABGB). Das Gericht wäre nur zuständig, wenn eine gesetzliche Vertretung nicht in
    Betracht kommt (§ 271 Z 4). Die Vertretung entsteht erst mit der Eintragung im Zentralen
    Vertretungsverzeichnis (§ 245 Abs 2) und endet nach drei Jahren, wenn sie nicht erneut eingetragen
    wird (§ 246 Abs 1 Z 5). Lassen Sie die Erneuerung vor dem letzten Tag eintragen: Fällt er auf ein Wochenende oder einen Feiertag, ist
    nicht geklärt, ob der nächste Werktag noch reicht (im Beispiel: Eintragung am 1. 12. 2026, letzter Tag Samstag, 1. 12. 2029). -/
theorem tochter_gesetzlich :
    welcheArt { naechsterAngehoeriger := true } = some .gesetzlich ∧
    entstanden .gesetzlich false false = false ∧
    abgelaufen (argKalender .offen) .gesetzlich abDezember2026 ⟨2029, 12, 1⟩ = .nein ∧
    abgelaufen (argKalender .offen) .gesetzlich abDezember2026 ⟨2029, 12, 3⟩ = .offen ∧
    abgelaufen (argKalender .offen) .gesetzlich abDezember2026 ⟨2029, 12, 4⟩ = .ja := by
  decide +kernel

open ABGB.Erwachsenenschutz in
/-- **Frage:** Mein Vater hat mich im Notariat zur Vertreterin per Vorsorgevollmacht bestimmt, aber er
    ist erst seit kurzem verwirrt, und eingetragen ist bisher nur die Vollmacht. Darf ich schon in
    seinem Namen handeln?
    **Antwort:** Nein, die Vorsorgevollmacht ist erst wirksam, wenn der Eintritt des Vorsorgefalls im
    Zentralen Vertretungsverzeichnis eingetragen ist (§ 245 Abs 1 ABGB). -/
theorem vorsorgefall_nicht_eingetragen :
    entstanden .vorsorgevollmacht false false = false := by
  decide

open ABGB.Erwachsenenschutz NO.Vertretungsverzeichnis in
/-- **Frage:** Gilt meine Vorsorgevollmacht auch ohne Eintrag im Vertretungsverzeichnis?
    **Antwort:** Nein, sie wirkt erst, wenn der Eintritt des Vorsorgefalls im Österreichischen Zentralen Vertretungsverzeichnis eingetragen ist (§ 245 Abs 1 ABGB). Auch die Vollmacht selbst ist dort einzutragen, und zwar von einem Notar, Rechtsanwalt oder Erwachsenenschutzverein (§ 263 Abs 1 ABGB, § 140h Abs 3 NO). Einsicht in das Verzeichnis bekommen auf Anfrage Sie, Ihr Vorsorgebevollmächtigter, die Gerichte und einige andere Stellen; Angehörige nennt das Gesetz dafür nicht (§ 140h Abs 8 NO). Stand: 24. Dezember 2026.
    **Was Sie tun können:** Fragen Sie den Notar, ob Ihre Vollmacht eingetragen ist, und lassen Sie sich die Bestätigung geben. -/
theorem vorsorgevollmacht_ohne_eintrag :
    entstanden .vorsorgevollmacht false false = false ∧
    eintragendeStellen140h ⟨2026, 12, 24⟩ .vorsorgevollmacht = some [.notar, .rechtsanwalt, .verein] ∧
    einsicht140h ⟨2026, 12, 24⟩ .vertretene true false = some .besteht ∧
    einsicht140h ⟨2026, 12, 24⟩ .andere true false = some .nichtGeregelt := by
  decide

/-! ## Rechtsgeschäfte und Behandlung -/

open ABGB.Erwachsenenschutz in
/-- **Frage:** Meine Oma (demenzkrank, keine Vertretung) kauft beim Bäcker täglich Semmeln und zahlt
    sie. Ist so ein Kauf gültig?
    **Antwort:** Ja, ein Rechtsgeschäft des täglichen Lebens, das die Lebensverhältnisse nicht
    übersteigt, wird auch bei fehlender Entscheidungsfähigkeit mit der Erfüllung rückwirkend wirksam
    (§ 242 Abs 3 ABGB), außer das Gericht hat dafür einen Genehmigungsvorbehalt angeordnet. -/
theorem semmeln_beim_baecker :
    ({ entscheidungsfaehig := false, alltagsgeschaeft := true, erfuellt := true } : Handeln).wirkung
      = .wirksam := by
  decide

open ABGB.ErwachsenenschutzBehandlung PatVG.Patientenverfuegung in
/-- **Frage:** Mein Vater (dement, nicht entscheidungsfähig) hat vor sechs Jahren (72 Monate) beim Notar
    nach ärztlicher Aufklärung die künstliche Beatmung in einer Patientenverfügung abgelehnt. Seine
    Vorsorgebevollmächtigte (für medizinische Behandlung) würde zustimmen. Darf beatmet werden?
    **Antwort:** Nein, eine verbindliche Patientenverfügung ist nach acht Jahren (96 Monaten) nicht
    mehr verbindlich, hier sind es erst 72. Die Behandlung muss ohne Befassung des Vertreters
    unterbleiben (§ 253 Abs 4 ABGB, § 7 Abs 1 PatVG), wenn es keine Hinweise auf ihre Unwirksamkeit
    gibt. **Annahme:** Die medizinische Wissenschaft hat sich im Hinblick auf den Inhalt nicht wesentlich geändert
    (§ 10 Abs 1 Z 3 PatVG, `wissenschaftWesentlichGeaendert := .nein`); bei offener Wertung wäre der Status
    `unwirksamkeitOffen`, den `Behandlung.mitVerfuegung` nach der Modellannahme zu „Hinweise“ (§ 253 Abs 4 ABGB)
    als Hinweis auf die Unwirksamkeit ansetzt. -/
theorem beatmung_nach_sechs_jahren :
    (({ entscheidungsfaehig := false, vertreterBereiche := [.medizin] } : Behandlung).mitVerfuegung
      (status vollstaendig 72)).zustimmung = .unterbleibt ∧
    (({ entscheidungsfaehig := false, vertreterBereiche := [.medizin] } : Behandlung).mitVerfuegung
      (status { vollstaendig with wissenschaftWesentlichGeaendert := .offen } 72)).zustimmung = .vertreter := by
  decide

open PatVG.Patientenverfuegung in
/-- **Frage:** Ich habe vor zehn Jahren (120 Monate) eine Patientenverfügung beim Notar errichtet und
    nie erneuert, bin aber heute noch voll entscheidungsfähig. Ist sie noch verbindlich?
    **Antwort:** Nein, nach Ablauf von acht Jahren verliert sie die Verbindlichkeit (§ 7 Abs 1 PatVG),
    sie ist aber der Ermittlung Ihres Willens weiter zu Grunde zu legen (§ 8 PatVG). Nach der
    Erneuerung mit ärztlicher Aufklärung läuft die Frist neu. (Annahme: Die medizinische Wissenschaft hat sich nicht
    wesentlich geändert, § 10 Abs 1 Z 3 PatVG, `.nein`; bei offener Wertung wäre der Status `unwirksamkeitOffen`.) -/
theorem zehn_jahre_alt :
    status vollstaendig 120 = .beachtlich := by
  decide

open PatVG.Patientenverfuegung in
/-- **Frage:** Ich habe meine Patientenverfügung beim Rechtsanwalt unterschrieben, aber keine
    ärztliche Aufklärung gehabt. Ist sie verbindlich?
    **Antwort:** Nein, die ärztliche Aufklärung gehört zur verbindlichen Patientenverfügung (§ 5 PatVG).
    Sie bleibt als Willensäußerung beachtlich (§ 8 PatVG). (Annahme: Die medizinische Wissenschaft hat sich nicht
    wesentlich geändert, § 10 Abs 1 Z 3 PatVG, `.nein`.) -/
theorem ohne_aufklaerung :
    status { vollstaendig with aufklaerungDokumentiert := false } 1 = .beachtlich := by
  decide

end AustrianLawLean.Fragen.Erwachsenenschutz
