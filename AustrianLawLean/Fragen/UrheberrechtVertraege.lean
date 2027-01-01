import AustrianLawLean.UrhG.Lizenzen
import AustrianLawLean.UrhG.Werknutzungsrechte
import AustrianLawLean.UrhG.Auslegungsregeln
import AustrianLawLean.UrhG.FaireVerguetung
import AustrianLawLean.UrhG.Computerprogramme

/-!
# Fragen: Nutzungsrechte, Vergütung und Software

Beispielfragen zu Bewilligung, Werknutzungsrecht, fairer Vergütung, Zweitverwertung und Computerprogrammen (§§ 24 bis 40e UrhG). Die Antworten gelten unter den genannten Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtVertraege

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-! ## Rechte an bestellten Werken und Software -/

open UrhG.Computerprogramme in
/-- **Frage:** Ich programmiere als Angestellte in Österreich. Gehört die Software meinem Arbeitgeber?
    **Antwort:** Ja, das unbeschränkte Werknutzungsrecht steht dem Dienstgeber zu, wenn Sie das Programm in Erfüllung Ihrer Dienstpflichten schreiben und nichts anderes vereinbart ist (§ 40b UrhG). Urheberin bleiben Sie und dürfen die Urheberschaft für sich in Anspruch nehmen. Für Organe ohne Weisungsbindung, etwa einen beteiligten Geschäftsführer, gilt die Regel nicht (RS0133442). Für vor dem 1. März 1993 geschaffene Programme gilt sie ebenfalls nicht. -/
theorem urhg_software_als_angestellte :
    dienstgeberRecht ⟨2027, 1, 1⟩ ja ja nein = .besteht ∧ dienstgeberUebtAus .urheberschaft .besteht = nein ∧ dienstgeberRecht ⟨2027, 1, 1⟩ nein ja nein = .nichtAusDieser ∧
    dienstgeberRecht ⟨1993, 2, 28⟩ ja ja nein = .nichtAusDieser := by decide

open UrhG.Lizenzen in
/-- **Frage:** Ich habe in Österreich ein Logo bei einer Grafikerin bestellt und bezahlt. Darf ich es für alles verwenden?
    **Antwort:** Nein, nicht ohne Weiteres. Aus dem Auftrag dürfen Sie das Logo jedenfalls zu dem Zweck verwenden, für den Sie es bestellt haben (RS0077654). Was nicht einzeln ausdrücklich vereinbart ist, reicht im Zweifel nur so weit wie der Vertragszweck (§ 24c Abs 1 UrhG, RS0077666). Bei Arbeitnehmerinnen und nachrangigen Beiträgen gilt diese Regel in Verträgen ab 2022 nicht. -/
theorem urhg_logo_fuer_alles :
    rechtAusAuftrag ja nein = .nutzungZumZweck ∧ rechtAusAuftrag nein nein = .nichtAusDemAuftrag ∧ umfasst ⟨2027, 1, 1⟩ nein nein nein nein = nein ∧
    umfasst ⟨2027, 1, 1⟩ ja nein nein nein = ja := by decide

open UrhG.Werknutzungsrechte in
/-- **Frage:** Darf mein Verlag oder Auftraggeber in Österreich sein Werknutzungsrecht an meinem Werk einfach an jemand anderen weitergeben?
    **Antwort:** Nein, an einen Sondernachfolger grundsätzlich nur mit Ihrer Einwilligung, die Sie nur aus wichtigem Grund verweigern dürfen (§ 27 Abs 2 UrhG). Ohne Einwilligung geht es, wenn Sie das vorher anders vereinbart haben oder das Recht mit dem Unternehmen übergeht (§§ 27, 28 UrhG). Auf eine schriftliche Aufforderung mit Hinweis auf die Wirkung sollten Sie binnen zwei Monaten antworten, sonst gilt Ihre Einwilligung als erteilt. Für Filme und Computerprogramme gelten andere Regeln. -/
theorem urhg_lizenz_weitergeben :
    einwilligungNoetig .sondernachfolge nein nein = ja ∧ einwilligungNoetig .mitUnternehmen nein nein = nein ∧ einwilligungNoetig .sondernachfolge ja nein = nein ∧
    einwilligungNachAufforderung ja ja ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 11⟩ = .gilt := by decide

open UrhG.Werknutzungsrechte in
/-- **Frage:** Mein Verlag in Österreich bringt mein Buch nicht heraus. Kann ich den Vertrag über das Werknutzungsrecht lösen?
    **Antwort:** Ja, wenn der Nichtgebrauch wichtige Interessen beeinträchtigt, Sie daran kein Verschulden trifft und eine gesetzte Nachfrist fruchtlos abgelaufen oder ausnahmsweise nicht nötig ist (§ 29 UrhG). Für Computerprogramme und gewerbsmäßige Filme gilt das nicht, bei bestimmten Auftragswerken nur mit Ausübungspflicht. Der Verlag kann Ihre Erklärung nur binnen 14 Tagen nach dem Empfang zurückweisen. Auf das Recht können Sie im Voraus höchstens für drei Jahre verzichten. -/
theorem urhg_buch_wird_nicht_gedruckt :
    unbestreitbar ⟨2027, 3, 1⟩ none ⟨2027, 3, 16⟩ = ja ∧
    aufloesbar ja ja ja nein nachfristGesetzt sonderfallFrei = .besteht ∧ aufloesbar ja ja ja nein nachfristGesetzt ⟨nein, nein, ja, nein⟩ = .nichtAusDieser := by decide

/-! ## Vergütung und Zweitverwertung -/

open UrhG.FaireVerguetung in
/-- **Frage:** Ich habe für mein Werk in Österreich pauschal wenig bekommen und es ist ein großer Erfolg. Kann ich mehr verlangen?
    **Antwort:** Ja, wenn die vereinbarte Vergütung im Vergleich zu allen späteren Einnahmen eindeutig unverhältnismäßig niedrig ist (§ 37c UrhG). Keinen Anspruch gibt es bei Computerprogrammen und wenn eine anwendbare Vergütungsregel oder ein Kollektivvertrag ausdrücklich eine weitere Vergütung vorsieht. Für Nutzungen ab 2022 gilt das auch bei älteren Verträgen. Auskunft über die Einnahmen schuldet Ihr Vertragspartner grundsätzlich einmal jährlich (§ 37d UrhG). -/
theorem urhg_mehr_verlangen :
    nachverguetung ⟨2027, 1, 1⟩ ja ja nein nein = .besteht ∧ nachverguetung ⟨2027, 1, 1⟩ ja ja ja nein = .ausgeschlossen ∧
    nachverguetung ⟨2027, 1, 1⟩ ja ja nein ja = .ausgeschlossen ∧ auskunftGeschuldet ⟨2027, 1, 1⟩ ja nein nein nein nein = .besteht := by decide

open UrhG.Auslegungsregeln in
/-- **Frage:** Darf ich meinen wissenschaftlichen Artikel nach einem Jahr frei ins Netz stellen, obwohl der Verlag in Österreich die Rechte hat?
    **Antwort:** Ja, wenn Sie ihn als wissenschaftliches Personal einer mindestens zur Hälfte öffentlich finanzierten Forschungseinrichtung geschrieben haben, er in einer mindestens zweimal jährlich erscheinenden Sammlung erschienen ist und zwölf Monate vergangen sind (§ 37a UrhG). Erlaubt ist nur die akzeptierte Manuskriptfassung, nicht zu gewerblichen Zwecken und mit Quellenangabe. Eine Vereinbarung zu Ihrem Nachteil ist unwirksam. Bei Beiträgen von vor Oktober 2015 ist das offen. -/
theorem urhg_artikel_frei_ins_netz :
    zweitverwertung passend erlaubteNutzung ⟨2028, 1, 2⟩ ja = .besteht ∧ zweitverwertung passend { erlaubteNutzung with akzeptierteManuskriptversion := nein } ⟨2028, 1, 2⟩ nein = .nichtAusDieser ∧
    zweitverwertung { passend with erstveroeffentlichung := ⟨2015, 9, 30⟩ } erlaubteNutzung ⟨2027, 1, 1⟩ nein = .offen := by decide

/-! ## Software selbst benutzen -/

open UrhG.Computerprogramme in
/-- **Frage:** Darf ich in Österreich eine Sicherungskopie meiner gekauften Software machen?
    **Antwort:** Ja, soweit die Kopie für die Benutzung nötig ist und Sie zur Benutzung berechtigt sind (§ 40d Abs 3 Z 1 UrhG). Darauf kann nicht wirksam verzichtet werden (§ 40d Abs 4 UrhG). Eine private Kopie wie bei anderen Werken gibt es bei Programmen nicht (§ 40d Abs 1 UrhG). -/
theorem urhg_sicherungskopie :
    freieNutzung ja (.sicherungskopie ja) = .besteht ∧ freieNutzung ja .privatkopie = .ausgeschlossen ∧ freieNutzung nein (.sicherungskopie ja) = .nichtAusDieser ∧
    klauselUnwirksam ja nein = ja := by decide

open UrhG.Computerprogramme in
/-- **Frage:** Darf ich eine heruntergeladene Software, die ich in Österreich unbefristet gekauft habe, weiterverkaufen?
    **Antwort:** Ja, wenn der Rechtsinhaber zugestimmt und gegen Entgelt ein unbefristetes Nutzungsrecht eingeräumt hat (EuGH C-128/11). Ihre eigene Kopie müssen Sie beim Verkauf unbrauchbar machen. Eine Lizenz für mehrere Nutzer dürfen Sie nicht aufteilen. Für E-Books gilt anderes. -/
theorem urhg_software_weiterverkaufen :
    gebrauchtverkauf unbefristetGekauft = .besteht ∧ gebrauchtverkauf { unbefristetGekauft with eigeneKopieUnbrauchbarGemacht := nein } = .nichtAusDieser ∧
    gebrauchtverkauf { unbefristetGekauft with lizenzAufgespalten := ja } = .nichtAusDieser := by decide

end AustrianLawLean.Fragen.UrheberrechtVertraege
