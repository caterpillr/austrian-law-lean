import AustrianLawLean.UrhG.Verwertungsrechte
import AustrianLawLean.UrhG.Folgerecht
import AustrianLawLean.UrhG.Wiedergabe
import AustrianLawLean.UrhG.FreieWerke

/-!
# Fragen: Kopieren, weitergeben, vorführen, online stellen

Beispielfragen zu den Verwertungsrechten (§§ 14 bis 18c UrhG). Die Antworten gelten unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtVerwerten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-! ## Weitergeben -/

open UrhG.Verwertungsrechte in
/-- **Frage:** Darf ich ein gebrauchtes Buch, das ich in Österreich gekauft habe, weiterverkaufen?
    **Antwort:** Ja, wenn es mit Einwilligung der Berechtigten durch Übertragung des Eigentums im EWR in Verkehr gebracht worden ist: Dann ist das Verbreitungsrecht an diesem Stück erschöpft (§ 16 Abs 3 UrhG). Kommt es aus einem Drittstaat, hilft diese Regel nicht. Ein heruntergeladenes E-Book ist kein solches Stück: Daran tritt nach dem Gerichtshof der EU keine Erschöpfung ein. -/
theorem urhg_gebrauchtes_buch :
    erschoepft .werkstueck ja ja .ewr = ja ∧ erschoepft .werkstueck ja ja .drittstaat = nein ∧ erschoepft .eBookDownload ja ja .ewr = nein := by decide

open UrhG.Verwertungsrechte in
/-- **Frage:** Darf ich ein gekauftes Buch in Österreich vermieten?
    **Antwort:** Nein, solange das Buch geschützt ist, genügt der Kauf allein nicht: Die Erschöpfung gilt nicht für das Vermieten zu Erwerbszwecken (§ 16a Abs 1 UrhG). Anders ist es bei Werken des Kunstgewerbes oder beim Vermieten zum Zweck der Sendung oder öffentlichen Wiedergabe. Das bloße Verleihen an Freunde ist kein Vermieten. -/
theorem urhg_buch_vermieten :
    weitergabe (ueberlassungsart true true false) .keine ja = .erschoepfungHilftNicht ∧
    weitergabe .vermieten .angewandteKunst ja = .durchErschoepfungFrei ∧ weitergabe (ueberlassungsart true false false) .keine ja = .durchErschoepfungFrei := by decide

open UrhG.Verwertungsrechte in
/-- **Frage:** Unsere öffentliche Bibliothek in Österreich verleiht gekaufte Bücher. Braucht sie die Zustimmung der Autoren?
    **Antwort:** Nein, wenn die geschützten Bücher mit Einwilligung im EWR durch Verkauf in Verkehr gekommen sind; der Urheber hat aber Anspruch auf eine angemessene Vergütung (§ 16a Abs 2 UrhG). Geltend machen kann ihn nur eine Verwertungsgesellschaft. -/
theorem urhg_bibliothek :
    weitergabe (ueberlassungsart true false true) .keine ja = .freiGegenVerguetung ∧ verleihanspruchGeltendmachbar .urheber = false ∧
    verleihanspruchGeltendmachbar .verwertungsgesellschaft = true := by decide

/-! ## Kunst weiterverkaufen -/

open UrhG.Folgerecht in
/-- **Frage:** Mein Gemälde wird in Österreich über eine Galerie um 100 000 € weiterverkauft. Bekomme ich als Künstlerin etwas?
    **Antwort:** Ja, 3 500 € Folgerechtsvergütung, wenn es ein Original ist, der Verkauf nach Ihrer ersten Veräußerung liegt und der Schutz läuft (§ 16b UrhG). Im Voraus kann man darauf nicht verzichten. Unter 2 500 € Verkaufspreis oder ohne Beteiligung des Kunsthandels gibt es nichts. -/
theorem urhg_gemaelde_weiterverkauft :
    verguetung (galerieverkauf 10000000) = .betrag 350000 ∧ verzichtWirksam true = nein ∧ anspruch (galerieverkauf 249999) = .ausgeschlossen ∧
    anspruch { galerieverkauf 10000000 with kunstmarktBeteiligt := nein } = .ausgeschlossen := by decide +kernel

/-! ## Öffentlich wiedergeben und ins Netz stellen -/

open UrhG.Wiedergabe in
/-- **Frage:** Wir lassen in unserem Lokal in Österreich das Radio für die Gäste laufen. Ist das frei?
    **Antwort:** Nein, nicht allein deshalb: Wird eine Sendung mit geschützten Werken durch Lautsprecher öffentlich wiedergegeben, ist das eine öffentliche Aufführung, die dem Urheber vorbehalten ist (§ 18 Abs 3 UrhG). Ob der Kreis öffentlich ist, hängt davon ab, wer zuhören kann. Eine freie Werknutzung kann im Einzelfall helfen. -/
theorem urhg_frage_radio_im_lokal :
    rechtBeiWiedergabe ⟨2027, 1, 1⟩ .sendungOderAbrufWiedergeben ja = .vortragsAuffuehrungsVorfuehrungsrecht ∧
    rechtBeiWiedergabe ⟨2027, 1, 1⟩ .sendungOderAbrufWiedergeben nein = .keinsDieserRechte := by decide +kernel

open UrhG.Wiedergabe in
/-- **Frage:** Darf ich auf meiner österreichischen Website auf fremde Inhalte verlinken?
    **Antwort:** Ja, ein Link auf rechtmäßig ins Internet gestellte Inhalte greift nach dem Obersten Gerichtshof nicht in das Zurverfügungstellungsrecht ein, wenn er keine Schutzmaßnahmen gegen den öffentlichen Zugang umgeht (RS0127295). Bei rechtswidrig eingestellten Inhalten, umgangenen Sperren oder beim Einbetten ist die Frage damit nicht beantwortet. -/
theorem urhg_verlinken :
    linkGreiftEin ja nein = nein ∧ linkGreiftEin nein nein = offen ∧ linkGreiftEin ja ja = offen := by decide

open UrhG.Verwertungsrechte UrhG.FreieWerke in
/-- **Frage:** Darf ich in Österreich eine eigene Übersetzung oder Fan-Fiction zu einem fremden Buch veröffentlichen?
    **Antwort:** Offen. Ist das Buch noch geschützt und greift keine freie Werknutzung, dürfen Sie eine Übersetzung oder andere Bearbeitung nur mit Erlaubnis des Urhebers des Originals veröffentlichen (§ 14 Abs 2 UrhG). Ist Ihr Text dagegen ein selbständiges neues Werk, in dem das Vorbild in den Hintergrund tritt, ist er keine Bearbeitung (§ 5 Abs 2 UrhG). Eine Übersetzung ist eine Bearbeitung; bei Fan-Fiction kommt es auf den Einzelfall an. -/
theorem urhg_uebersetzung_oder_fanfiction :
    bearbeiterGesperrt nein = .ausgeschlossen ∧ einordnen ja ja nein = .selbstaendigesWerk ∧ einordnen ja offen ja = .offen := by decide

end AustrianLawLean.Fragen.UrheberrechtVerwerten
