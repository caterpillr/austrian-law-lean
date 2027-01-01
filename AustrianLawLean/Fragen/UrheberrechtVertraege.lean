import AustrianLawLean.UrhG.Lizenzen
import AustrianLawLean.UrhG.Werknutzungsrechte
import AustrianLawLean.UrhG.Auslegungsregeln
import AustrianLawLean.UrhG.FaireVerguetung
import AustrianLawLean.UrhG.Computerprogramme
import AustrianLawLean.UrhG.Filmwerke
import AustrianLawLean.UrhG.Lichtbild
import AustrianLawLean.UrhG.PauschalUndInsolvenz

/-!
# Fragen: Nutzungsrechte, Vergütung und Software

Beispielfragen zu Bewilligung, Werknutzungsrecht, fairer Vergütung, Zweitverwertung und Computerprogrammen (§§ 24 bis 40e und 74 UrhG). Die Antworten gelten unter den genannten Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtVertraege

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-! ## Rechte an bestellten Werken und Software -/

open UrhG.Computerprogramme in
/-- **Frage:** Ich programmiere als Angestellte in Österreich. Gehört die Software meinem Arbeitgeber?
    **Antwort:** Ja, das unbeschränkte Werknutzungsrecht steht dem Dienstgeber zu, wenn Sie das Programm in Erfüllung Ihrer Dienstpflichten schreiben und nichts anderes vereinbart ist (§ 40b UrhG). Urheberin bleiben Sie und dürfen die Urheberschaft für sich in Anspruch nehmen. Für Organe ohne Weisungsbindung, etwa einen beteiligten Geschäftsführer, gilt die Regel nicht (RS0133442). Für vor dem 1. März 1993 geschaffene Programme gilt sie ebenfalls nicht. Was Sie außerhalb Ihrer Dienstpflichten programmieren, etwa in der Freizeit, fällt nicht darunter. -/
theorem urhg_software_als_angestellte :
    dienstgeberRecht ⟨2027, 1, 1⟩ ja ja nein = .besteht ∧ dienstgeberUebtAus .urheberschaft .besteht = nein ∧ dienstgeberRecht ⟨2027, 1, 1⟩ nein ja nein = .nichtAusDieser ∧
    dienstgeberRecht ⟨1993, 2, 28⟩ ja ja nein = .nichtAusDieser ∧ dienstgeberRecht ⟨2027, 1, 1⟩ ja nein nein = .nichtAusDieser := by decide

open UrhG.Lichtbild UrhG.Lizenzen in
/-- **Frage:** Ich habe als Angestellte in Österreich ein Foto, einen Text oder eine Grafik für die Firma gemacht. Gehört das automatisch dem Arbeitgeber?
    **Antwort:** Nicht automatisch wie bei Software: Das Urheberrecht bleibt bei Ihnen, und eine allgemeine Regel, dass die Verwertungsrechte an Werken von Dienstnehmern dem Dienstgeber zustehen, enthält das Gesetz nicht (RS0106667). Der Arbeitgeber kann aber Rechte durch Vereinbarung erhalten, auch schlüssig (RS0106668); wie weit, ist eine Frage des Einzelfalls, weil der Zweckübertragungsgrundsatz bei Arbeitnehmerinnen nicht gilt (§ 24c Abs 1 UrhG). Bei einem gewerbsmäßig hergestellten Lichtbild ohne Werkcharakter gehören die Rechte des Herstellers dem Unternehmen (§ 74 Abs 1 UrhG). -/
theorem urhg_werk_als_angestellte :
    hersteller true = .unternehmensinhaber ∧ umfasst ⟨2027, 1, 1⟩ nein nein ja nein = offen := by decide

open UrhG.Lizenzen UrhG.Auslegungsregeln UrhG.Werknutzungsrechte in
/-- **Frage:** Ich habe in Österreich ein Logo bei einer Grafikerin bestellt und bezahlt. Darf ich es für alles verwenden?
    **Antwort:** Nein, nicht ohne Weiteres: Aus dem Auftrag dürfen Sie das Logo jedenfalls zu dem Zweck verwenden, für den Sie es bestellt haben. Ist der Auftrag für Sie nur sinnvoll, wenn Sie allein das Ergebnis verwenden, ist ein ausschließliches Werknutzungsrecht mitvereinbart (RS0077654); dann muss sich auch die Grafikerin der Nutzung enthalten, soweit Ihr Recht reicht (§ 26 UrhG). Bei einer bloßen Bewilligung darf sie es weiter verwenden. Was nicht einzeln ausdrücklich vereinbart ist, reicht im Zweifel nur so weit wie der Vertragszweck (§ 24c Abs 1 UrhG, RS0077666). Ändern dürfen Sie das Logo ohne Vereinbarung nicht ohne Weiteres (§§ 21, 33 Abs 1 UrhG; zum Unternehmenslogo RS0112212). -/
theorem urhg_logo_fuer_alles :
    rechtAusAuftrag ja nein = .nutzungZumZweck ∧ rechtAusAuftrag ja ja = .alleinrecht ∧ rechtAusAuftrag nein nein = .nichtAusDemAuftrag ∧ umfasst ⟨2027, 1, 1⟩ nein nein nein nein = nein ∧
    umfasst ⟨2027, 1, 1⟩ ja nein nein nein = ja ∧ urheberDarfNutzen ja nein nein = nein ∧ mitgewaehrt .bearbeitung nein = nein := by decide

open UrhG.Werknutzungsrechte in
/-- **Frage:** Darf mein Verlag oder Auftraggeber in Österreich sein Werknutzungsrecht an meinem Werk einfach an jemand anderen weitergeben?
    **Antwort:** Nein, grundsätzlich nur mit Ihrer Einwilligung, die Sie nur aus wichtigem Grund verweigern dürfen (§ 27 Abs 2 UrhG). Ohne Einwilligung geht es, wenn Sie das vorher anders vereinbart haben. Ebenso, wenn Sie sich die Einwilligung nicht vorbehalten haben: wenn das Recht mit dem Unternehmen übergeht oder wenn der Berechtigte zur Ausübung nicht verpflichtet ist und es um einen Text nach seinem Plan oder eine bloße Hilfsarbeit geht, oder um Fotos oder Kunstgewerbe, die auf Bestellung oder im Dienst eines gewerblichen Unternehmens entstanden sind (§ 28 UrhG). Auf eine schriftliche Aufforderung mit Hinweis auf die Wirkung sollten Sie binnen zwei Monaten antworten, sonst gilt Ihre Einwilligung als erteilt. Für Filme, Computerprogramme und Datenbankwerke gelten andere Regeln. -/
theorem urhg_lizenz_weitergeben :
    einwilligungNoetig .sondernachfolge nein nein nein = ja ∧ einwilligungNoetig .mitUnternehmen nein nein nein = nein ∧ einwilligungNoetig .sondernachfolge ja nein nein = nein ∧
    einwilligungNoetig (.sorteDesAbs2 (.lichtbildOderKunstgewerbe ja nein)) nein nein nein = nein ∧ einwilligungNoetig (.sorteDesAbs2 (.sprachwerk ja nein)) nein nein nein = nein ∧
    einwilligungNoetig .mitUnternehmen nein ja nein = ja ∧ einwilligungNachAufforderung ja ja ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 11⟩ = .gilt := by decide

open UrhG.Werknutzungsrechte UrhG.Auslegungsregeln in
/-- **Frage:** Mein Verlag in Österreich bringt mein Buch nicht heraus. Kann ich den Vertrag über das Werknutzungsrecht lösen?
    **Antwort:** Ja, wenn der Nichtgebrauch wichtige Interessen beeinträchtigt, Sie daran kein Verschulden trifft und eine gesetzte Nachfrist fruchtlos abgelaufen oder ausnahmsweise nicht nötig ist (§ 29 UrhG). Das gilt nur für ein Werknutzungsrecht, nicht für eine bloße Bewilligung, und nicht für Computerprogramme, Datenbankwerke (ab 1. März 1993 geschaffen) und gewerbsmäßige Filme; bei bestimmten Auftragswerken nur mit Ausübungspflicht. Der Verlag kann Ihre Erklärung nur binnen 14 Tagen nach dem Empfang zurückweisen. Auf das Recht können Sie im Voraus höchstens für drei Jahre verzichten. Andere Rechte aus dem Vertrag oder Gesetz, etwa Rücktritt oder Schadenersatz, bleiben (§ 30 Abs 2 UrhG). -/
theorem urhg_buch_wird_nicht_gedruckt :
    unbestreitbar ⟨2027, 3, 1⟩ none ⟨2027, 3, 16⟩ = ja ∧
    aufloesbar ja .ueberhauptNicht ja nein nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .besteht ∧
    aufloesbar nein .ueberhauptNicht ja nein nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .ueberhauptNicht ja nein nachfristGesetzt ⟨nein, nein, nein, ja, nein, ⟨2027, 1, 1⟩⟩ keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser := by decide

open UrhG.Auslegungsregeln in
/-- **Frage:** Darf mein Verlag in Österreich aus meinem Buch eine Übersetzung oder ein Hörbuch machen?
    **Antwort:** Nein, nicht ohne Vereinbarung: Das Recht, ein Werk zu benutzen, erstreckt sich nicht auf Übersetzungen und andere Bearbeitungen, und das Recht, ein Werk der Literatur zu vervielfältigen, nicht auf Bild- oder Schallträger, wenn nichts anderes vereinbart ist (§ 33 Abs 1 UrhG). Ob eine solche Vereinbarung auch schlüssig getroffen wurde, ist eine Frage des Vertrags. -/
theorem urhg_uebersetzung_und_hoerbuch :
    mitgewaehrt .bearbeitung nein = nein ∧ mitgewaehrt (.tontraeger ja) nein = nein ∧ mitgewaehrt .bearbeitung ja = ja := by decide

/-! ## Film -/

open UrhG.Filmwerke in
/-- **Frage:** Ich habe in Österreich an einem Film mitgewirkt. Wem gehören die Rechte, und was steht mir zu?
    **Antwort:** Im Zweifel dem Filmhersteller: Wer sich zur Mitwirkung an einem gewerbsmäßig hergestellten Film verpflichtet und ein Urheberrecht am Filmwerk erwirbt, räumt ihm das ausschließliche Nutzungsrecht ein, soweit nichts anderes vereinbart ist (§ 38 Abs 1 UrhG). An den gesetzlichen Vergütungsansprüchen steht den Urhebern des Films zusammen bei Aufnahmebeginn ab 1. April 1996 die Hälfte zu, soweit sie nicht unverzichtbar sind und nichts anderes vereinbart ist; am Entgelt für die Kabelweitersendung bei Aufnahmebeginn ab 2006 ein Drittel, soweit nichts anderes vereinbart ist. Prägt Ihre Mitwirkung die Gesamtgestaltung, können Sie die Nennung als Urheber verlangen (§ 39 Abs 1 UrhG). Für ältere Filme gelten Übergangsregeln mit anderen Anteilen. -/
theorem urhg_film_mitgewirkt :
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja ja nein .filmwerk = .besteht ∧ verguetungsanteil ⟨2027, 1, 1⟩ none 2027 ja nein nein = .bruch 1 2 ∧
    kabelanteil ⟨2027, 1, 1⟩ none 2027 ja nein = .bruch 1 3 ∧ nennungVerlangbar ⟨2027, 1, 1⟩ none ja ja = .besteht ∧
    verguetungsanteil ⟨1990, 1, 1⟩ (some ⟨1991, 1, 1⟩) 2027 ja nein nein = .bruch 330 1000 := by decide

/-! ## Vergütung und Zweitverwertung -/

open UrhG.FaireVerguetung UrhG.Werknutzungsrechte in
/-- **Frage:** Ich habe für mein Werk in Österreich pauschal wenig bekommen und es ist ein großer Erfolg. Kann ich mehr verlangen?
    **Antwort:** Ja, wenn die vereinbarte Vergütung im Vergleich zu allen späteren Einnahmen eindeutig unverhältnismäßig niedrig ist; für Nutzungen ab 2022 gilt das auch bei älteren Verträgen (§ 37c UrhG). Auf den Anspruch können Sie im Voraus nicht verzichten (§ 37f UrhG), und wurde das Recht übertragen, schuldet ihn der Erwerber, nicht mehr Ihr Vertragspartner. Keinen Anspruch nach § 37c gibt es bei Computerprogrammen und wenn die Vergütung nach einer Vergütungsregel oder einem Kollektivvertrag bestimmt worden ist, der für diesen Fall ausdrücklich eine weitere Vergütung vorsieht; dann gilt diese. Auskunft über die Einnahmen schuldet Ihr Vertragspartner grundsätzlich einmal jährlich (§ 37d UrhG). -/
theorem urhg_mehr_verlangen :
    nachverguetung ⟨2027, 1, 1⟩ ja ja nein nein = .besteht ∧ nachverguetung ⟨2027, 1, 1⟩ ja ja ja nein = .ausgeschlossen ∧
    nachverguetung ⟨2027, 1, 1⟩ ja ja nein ja = .ausgeschlossen ∧ auskunftGeschuldet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ja nein nein nein nein = .besteht ∧
    verzichtWirksam ja nein = nein ∧ haftet .erwerber .zusatzverguetung ja = .besteht ∧ haftet .veraeusserer .zusatzverguetung ja = .ausgeschlossen := by decide

open UrhG.PauschalUndInsolvenz in
/-- **Frage:** Ich bin in Österreich für mein Werk pauschal abgefunden worden. Darf ich es nach fünfzehn Jahren selbst wieder verwerten?
    **Antwort:** Ja, wenn Sie ein Werknutzungsrecht gegen pauschale Vergütung in einem Vertrag ab 2022 eingeräumt haben und keine Ausnahme greift, also frühestens 2037 (§ 31a, § 116 Abs 16 UrhG). Das Recht des Vertragspartners bleibt dann als nicht ausschließliche Bewilligung. Ausnahmen sind etwa nachrangige Beiträge, Werke aus einem Arbeitsverhältnis, Marken und Design, gewerbsmäßige Filme und Computerprogramme. Die Ausschließlichkeit kann frühestens nach fünf Jahren schriftlich auf die ganze Dauer erstreckt werden. -/
theorem urhg_nach_fuenfzehn_jahren :
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme none ⟨2037, 2, 2⟩ = .besteht ∧ anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme none ⟨2037, 2, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme (some (⟨2027, 2, 2⟩, ja)) ⟨2040, 1, 1⟩ = .nichtAusDieser := by decide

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
    klauselUnwirksam ja (.sicherungskopie ja) = ja := by decide

open UrhG.Computerprogramme in
/-- **Frage:** Darf ich eine heruntergeladene Software, die ich in Österreich unbefristet gekauft habe, weiterverkaufen?
    **Antwort:** Ja, wenn der Rechtsinhaber dem Herunterladen oder Verbreiten im EWR zugestimmt und gegen Entgelt ein unbefristetes Nutzungsrecht eingeräumt hat (EuGH C-128/11). Ihre eigene Kopie müssen Sie beim Verkauf unbrauchbar machen. Eine Lizenz für mehrere Nutzer dürfen Sie nicht aufteilen. Ist der Originaldatenträger beschädigt oder verloren, dürfen Sie nicht ohne Zustimmung statt dessen die Sicherungskopie mitgeben (EuGH C-166/15). Für E-Books gilt anderes. -/
theorem urhg_software_weiterverkaufen :
    gebrauchtverkauf unbefristetGekauft = .besteht ∧ gebrauchtverkauf { unbefristetGekauft with eigeneKopieUnbrauchbarGemacht := nein } = .nichtAusDieser ∧
    gebrauchtverkauf { unbefristetGekauft with lizenzAufgespalten := ja } = .nichtAusDieser ∧
    gebrauchtverkauf { unbefristetGekauft with mitZustimmungImEwr := nein } = .nichtAusDieser ∧
    gebrauchtverkauf { unbefristetGekauft with sicherungskopieErsatzOhneZustimmung := ja } = .nichtAusDieser := by decide

end AustrianLawLean.Fragen.UrheberrechtVertraege
