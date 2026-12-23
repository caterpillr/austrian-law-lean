import AustrianLawLean.UFGAE.Beguenstigte
import AustrianLawLean.UFGAE.Zuwendung

/-!
# Fragen: Unterstützungsfonds für Alleinerziehende

Beispielfragen an die Module von `UFGAE.Beguenstigte` und `UFGAE.Zuwendung` (Unterstützungsfondsgesetz –
Alleinerziehende, BGBl. I Nr. 44/2026). Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Beträge
sind Beispielbeträge, keine Richtsätze. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Alleinerziehende

/-! ## Unterstützungsfonds für Alleinerziehende -/

open AustrianLawLean.UFGAE.Beguenstigte in
/-- **Frage:** Ich bin alleinerziehend mit einem Kind (geboren 2015). Der Vater zahlt keinen Unterhalt und ist
    nachweislich nicht greifbar, Unterhaltsvorschuss bekomme ich nicht. Erfülle ich die Voraussetzungen für eine
    Zuwendung? (Annahmen: Stichtag 23. 12. 2026, ich lebe mit keiner Partnerin und keinem Partner, gemeinsamer Haushalt
    und Hauptwohnsitz in Österreich, das Kind und ich sind österreichische Staatsbürger, mein Einkommen liegt nicht
    über 2 768 Euro netto im Monat, keine Waisenpension, keine gleichzuhaltende und keine ausländische Leistung dieser
    Art, das Kind ist nicht untergebracht.)
    **Antwort:** Ja, im Modell sind die Voraussetzungen erfüllt. Gezahlt wird aber nur auf Antrag beim
    Sozialministeriumservice (§§ 8 Abs 2 und 9 Abs 1), dort ist auch glaubhaft zu machen, warum nichts gezahlt wird
    (§ 4 Abs 4), und einen Rechtsanspruch gibt es nicht (§ 5 Abs 4). -/
theorem frage_unterhalt_ausgeblieben : beguenstigt musterFall musterStichtag = .ja := by decide

open AustrianLawLean.UFGAE.Beguenstigte in
/-- **Frage:** Ich stelle den Antrag erst am 23. Dezember 2026. Bekomme ich die Zuwendung ab Juli 2026 nachgezahlt?
    **Antwort:** Nein. Gewährt werden kann frühestens ab dem Beginn des Monats der Antragstellung, also ab
    1. Dezember 2026 (§ 9 Abs 2), und nur befristet auf höchstens zwölf Monate. -/
theorem frage_antrag_rueckwirkung :
    fruehestensAb (some ⟨2026, 12, 23⟩) = some ⟨2026, 12, 1⟩ ∧ befristungZulaessig 12 = true ∧
    befristungZulaessig 13 = false := by decide

open AustrianLawLean.UFGAE.Beguenstigte in
/-- **Frage:** Der Vater zahlt nichts, ich habe Exekution geführt, ohne Erfolg. Er ist aber greifbar, und dass er nicht
    leistungsfähig ist, ist nicht nachgewiesen. Ist die Geltendmachung aussichtslos?
    **Antwort:** Offen. Dieser Fall ist nicht unter den Fällen, in denen die Aussichtslosigkeit ‚jedenfalls‘ feststeht
    (§ 2 Z 3); die Abwicklungsstelle beurteilt, ob sie glaubhaft gemacht ist (§ 4 Abs 4). -/
theorem frage_exekution_erfolglos :
    beguenstigt musterOffen musterStichtag = .offen := by decide

open AustrianLawLean.UFGAE.Beguenstigte in
/-- **Frage:** Ich wohne wegen Gewalt seit längerer Zeit im Frauenhaus, mein Kind ebenfalls, und es ist nicht klar, ob
    das noch vorübergehend ist. Verliere ich dadurch den gemeinsamen Haushalt?
    **Antwort:** Offen. Wer sich nur vorübergehend außerhalb aufhält, etwa wegen häuslicher Gewalt, gilt weiter als im
    gemeinsamen Haushalt (§ 2 Z 5); ob der Aufenthalt noch vorübergehend ist, ist zu beurteilen. -/
theorem frage_frauenhaus :
    beguenstigt { musterFall with gemeinsamerHaushalt := .offen } musterStichtag = .offen := by decide

open AustrianLawLean.UFGAE.Beguenstigte in
/-- **Frage:** Für mein Kind wird Unterhalt gezahlt, aber zu wenig. Bekomme ich eine laufende Zuwendung?
    **Antwort:** Nein. Nach § 4 Abs 2 Z 1 muss „kein Unterhalt“ geleistet werden; die ErläutRV 503 BlgNR XXVIII. GP
    sprechen von gänzlichem Ausbleiben. Eine Zuwendung in einem sozialen Härtefall abweichend von § 4 (§ 5 Abs 3)
    bleibt möglich; sie ist nicht modelliert. -/
theorem frage_unterhalt_geleistet :
    beguenstigt { musterFall with unterhaltGeleistet := true } musterStichtag = .nein := by decide

open AustrianLawLean.UFGAE.Beguenstigte in
/-- **Frage:** Meine Tochter ist 18 und in ihrer ersten Berufsausbildung, die sie zielstrebig verfolgt; die Obsorge ist
    mit der Volljährigkeit weggefallen, bis dahin hatte ich sie. Zählt sie noch als Kind im Sinn des Gesetzes?
    **Antwort:** Ja, bis zur Vollendung des 19. Lebensjahres; die Obsorge verlangt § 2 Z 2 nur für Minderjährige, danach
    besteht die Kindeseigenschaft fort. -/
theorem frage_tochter_18 : kindGilt musterKind19 ⟨2026, 12, 23⟩ = .ja := by decide

open AustrianLawLean.UFGAE.Zuwendung in
/-- **Frage:** Ich habe den Antrag im Juli 2026 gestellt, verdiene 2 800 Euro netto im Monat, meine Zuwendung läge bei
    250 Euro (Beispielbetrag, kein Richtsatz), und ich habe keine Befreiung nach § 6 Abs 6. Bleibt für August 2026
    etwas übrig, und für Juni 2026?
    **Antwort:** Ja, für August 2026 im Modell 234 Euro: Die Einkommensgrenze liegt 2026 laut Gesetzestext bei
    2 768 Euro (sie wird jährlich angepasst, § 6 Abs 3), der Überschuss von 32 Euro wird halbiert, das sind 16 Euro Abzug
    (§ 6 Abs 4). Für Juni 2026 gibt es nichts, weil das Gesetz erst seit 1. Juli 2026 gilt. -/
theorem frage_einkommen_abschmelzung :
    zuwendungImMonat (some ⟨2026, 7, 10⟩) ⟨2026, 8, 1⟩ false grenzeCent 25000 280000 = some 23400 ∧
    zuwendungImMonat (some ⟨2026, 7, 10⟩) ⟨2026, 6, 1⟩ false grenzeCent 25000 280000 = none := by decide

open AustrianLawLean.UFGAE.Zuwendung in
/-- **Frage:** Ich beziehe Sozialhilfe. Wird die laufende Zuwendung wegen meines Einkommens gekürzt, und darf ich sie
    ohne Anrechnung auf die Sozialhilfe behalten?
    **Antwort:** Nein, gekürzt wird sie nicht: Wer Sozialhilfe bezieht und das nachweist, ist von der Einkommensgrenze
    befreit (§ 6 Abs 6 Z 4). Behalten ohne Anrechnung ist aber nicht zugesagt: Als in der Sozialhilfe nicht anrechenbar
    nennt § 5 Abs 5 nur die Starthilfe; laufende Zuwendungen sind laut den Materialien (ErläutRV 503 BlgNR XXVIII. GP,
    ‚Zu § 5‘) als Einkommen auf die Sozialhilfe anrechenbar. -/
theorem frage_sozialhilfe :
    zuwendungMonat true grenzeCent 25000 (grenzeCent + 50000) = 25000 := by decide

open AustrianLawLean.UFGAE.Beguenstigte in
/-- **Frage:** Mein Sohn wird am 24. 12. 2026 neunzehn und ist noch in Ausbildung; eine Behinderung liegt nicht vor.
    Zählt er ab diesem Tag noch als Kind im Sinn des Gesetzes?
    **Antwort:** Nein, mit der Vollendung des 19. Lebensjahres endet die Verlängerung durch die Ausbildung (§ 2 Z 2). -/
theorem frage_sohn_19 : kindGilt musterKind19 ⟨2026, 12, 24⟩ = .nein := by decide

end AustrianLawLean.Fragen.Alleinerziehende
