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
    **Antwort:** Nein, solange das Buch geschützt ist, erlaubt der Kauf allein das Vermieten nicht: Die Erschöpfung gilt nicht für das Vermieten zu Erwerbszwecken (§ 16a Abs 1 UrhG). Der Oberste Gerichtshof beschreibt nicht einheitlich, worauf das Vermietrecht beruht (4 Ob 61/16y, 4 Ob 319/99m). Anders ist es bei Werken der angewandten Kunst oder beim Vermieten zum Zweck der Sendung oder öffentlichen Wiedergabe. Wer das Buch bloß privat an Freunde verleiht, verbreitet es nicht. -/
theorem urhg_buch_vermieten :
    weitergabe (ueberlassungsart true true false) .keine ja = .erschoepfungHilftNicht ∧
    weitergabe .vermieten .angewandteKunst ja = .durchErschoepfungFrei ∧ weitergabe (ueberlassungsart true false false) .keine ja = .keinVerbreiten := by decide

open UrhG.Verwertungsrechte in
/-- **Frage:** Unsere öffentliche Bibliothek in Österreich verleiht gekaufte Bücher. Braucht sie die Zustimmung der Autoren?
    **Antwort:** Nein, wenn die geschützten Bücher mit Einwilligung im EWR durch Verkauf in Verkehr gekommen sind; der Urheber hat aber Anspruch auf eine angemessene Vergütung (§ 16a Abs 2 UrhG). Geltend machen kann ihn nur eine Verwertungsgesellschaft. Ob das auch für die befristete Leihe von E-Books gilt, die der Gerichtshof der EU zum Verleihen zählt (C-174/15), ist offen. -/
theorem urhg_bibliothek :
    weitergabe (ueberlassungsart true false true) .keine ja = .freiGegenVerguetung ∧ verleihanspruchGeltendmachbar .urheber = false ∧
    verleihanspruchGeltendmachbar .verwertungsgesellschaft = true := by decide

/-! ## Kunst weiterverkaufen -/

open UrhG.Folgerecht in
/-- **Frage:** Mein Gemälde wird in Österreich über eine Galerie um 100 000 € weiterverkauft. Bekomme ich als Künstlerin etwas?
    **Antwort:** Ja, 3 500 € Folgerechtsvergütung vom Preis ohne Steuern, wenn es ein Original ist, der Verkauf nach Ihrer ersten Veräußerung liegt und der Schutz läuft (§ 16b UrhG). Zahlen muss die Verkäuferin oder der Verkäufer; der beteiligte Kunsthandel haftet als Bürge und Zahler. Unter 2 500 € oder ohne Beteiligung des Kunsthandels gibt es nichts, und im Voraus kann man nicht verzichten. Bei ausländischen Künstlern hängt der Schutz von weiteren Voraussetzungen ab (§§ 94 ff UrhG). -/
theorem urhg_gemaelde_weiterverkauft :
    verguetung (galerieverkauf 10000000) = .betrag 350000 ∧ haftetAlsBuerge (anspruch (galerieverkauf 10000000)) ja nein = ja ∧ verzichtWirksam true = nein ∧
    anspruch (galerieverkauf 249999) = .ausgeschlossen ∧ anspruch { galerieverkauf 10000000 with kunstmarktBeteiligt := nein } = .ausgeschlossen := by decide +kernel

/-! ## Öffentlich wiedergeben und ins Netz stellen -/

open UrhG.Wiedergabe in
/-- **Frage:** Wir lassen in unserem Lokal in Österreich das Radio für die Gäste laufen. Ist das frei?
    **Antwort:** Nein, nicht ohne Erlaubnis, wenn die Gäste eine Öffentlichkeit sind und geschützte Werke gesendet werden: Die Wiedergabe durch Lautsprecher ist eine dem Urheber vorbehaltene öffentliche Aufführung (§ 18 Abs 3 UrhG). Solche Erlaubnisse werden meist über Verwertungsgesellschaften erteilt. Eine freie Werknutzung kann im Einzelfall helfen. -/
theorem urhg_frage_radio_im_lokal :
    rechtBeiWiedergabe ⟨2027, 1, 1⟩ .sendungOderAbrufWiedergeben ja = .vortragsAuffuehrungsVorfuehrungsrecht ∧
    rechtBeiWiedergabe ⟨2027, 1, 1⟩ .sendungOderAbrufWiedergeben nein = .keinsDieserRechte := by decide +kernel

open UrhG.Wiedergabe in
/-- **Frage:** Darf ich auf meiner österreichischen Website auf fremde Inhalte verlinken oder sie einbetten?
    **Antwort:** Ja, auf Inhalte, die mit Erlaubnis frei im Internet stehen, wenn Sie keine Sperre gegen den Zugang oder das Einbetten umgehen (RS0127295, EuGH C-392/19). Wer eine solche Sperre umgeht, braucht die Erlaubnis. Stehen die Inhalte ohne Erlaubnis dort, greifen Sie ein, wenn Sie das wussten oder wissen mussten. Wer mit Gewinnabsicht verlinkt, muss diese Vermutung der Kenntnis widerlegen (EuGH C-160/15). -/
theorem urhg_verlinken :
    linkGreiftEin ja nein offen offen offen = nein ∧ linkGreiftEin ja ja nein nein nein = ja ∧ linkGreiftEin nein nein ja nein nein = ja ∧
    linkGreiftEin nein nein nein ja nein = ja ∧ linkGreiftEin nein nein nein nein nein = nein := by decide

open UrhG.Wiedergabe in
/-- **Frage:** Darf ich ein Foto, das frei im Internet steht, herunterladen und auf meiner eigenen österreichischen Website neu hochladen?
    **Antwort:** Nein, nicht ohne Erlaubnis, solange das Foto geschützt ist: Das Hochladen auf Ihre Seite stellt es neu öffentlich zur Verfügung, auch wenn es mit Zustimmung ohne Sperre auf der anderen Seite steht (§ 18a UrhG, EuGH C-161/17). Ein Link auf die andere Seite ist etwas anderes. Eine freie Werknutzung kann im Einzelfall helfen. -/
theorem urhg_foto_neu_hochladen :
    zurverfuegungstellungVorbehalten ja ja ja ja = ja ∧ linkGreiftEin ja nein offen offen offen = nein := by decide

open UrhG.Verwertungsrechte UrhG.FreieWerke in
/-- **Frage:** Darf ich in Österreich eine eigene Übersetzung eines fremden Buches veröffentlichen?
    **Antwort:** Nein, nicht ohne Erlaubnis, solange das Original geschützt ist und keine freie Werknutzung greift: Eine Übersetzung ist eine Bearbeitung und darf nur mit Erlaubnis des Urhebers des Originals verwertet werden (§ 14 Abs 2 UrhG). -/
theorem urhg_uebersetzung :
    bearbeiterGesperrt nein = .ausgeschlossen ∧ einordnen ja nein ja = .bearbeitungGeschuetzt ∧ nutzungDerBearbeitungErlaubt nein ja = nein := by decide

open UrhG.FreieWerke in
/-- **Frage:** Darf ich in Österreich Fan-Fiction zu einem fremden Buch veröffentlichen?
    **Antwort:** Offen. Ist Ihr Text eine Bearbeitung des Buches, brauchen Sie die Erlaubnis des Urhebers (§ 14 Abs 2 UrhG). Ist er ein selbständiges neues Werk, in dem das Vorbild in den Hintergrund tritt, ist er keine Bearbeitung (§ 5 Abs 2 UrhG). Welches von beidem vorliegt, ist eine Frage des Einzelfalls. -/
theorem urhg_fanfiction :
    einordnen ja offen ja = .offen ∧ einordnen ja ja ja = .selbstaendigesWerk ∧ einordnen ja nein ja = .bearbeitungGeschuetzt := by decide

end AustrianLawLean.Fragen.UrheberrechtVerwerten
