import AustrianLawLean.UrhG.Werk
import AustrianLawLean.UrhG.FreieWerke
import AustrianLawLean.UrhG.Urheber
import AustrianLawLean.UrhG.GeistigeInteressen

/-!
# Fragen: Was ist geschützt, wem gehört es?

Beispielfragen zu Werk, Urheber und geistigen Interessen (§§ 1 bis 13, 19 bis 23 UrhG). Die Antworten gelten unter den genannten Annahmen. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtWerkUndUrheber

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-! ## Werk und Urheber -/

open UrhG.Werk in
/-- **Frage:** Muss ich meinen Text oder mein Logo in Österreich anmelden oder mit © versehen, damit er oder es geschützt ist?
    **Antwort:** Nein. Urheber ist, wer das Werk geschaffen hat (§ 10 Abs 1 UrhG); eine Anmeldung oder einen Vermerk verlangt das Gesetz dafür nicht. Geschützt ist aber nur eine eigentümliche geistige Schöpfung, also etwas Eigenes, das sich vom Alltäglichen abhebt (§ 1 Abs 1 UrhG, RS0115496); ob Ihr Text oder Logo das ist, ist eine Frage des Einzelfalls. Bei Fotos braucht es dafür kein besonderes Maß an Originalität (RS0115740). -/
theorem urhg_text_oder_logo :
    pruefe { gebiet := .literatur, gestaltenderMensch := ja, eigentuemlich := ja } = .werk ∧
    pruefe { gebiet := .bildendeKuenste, gestaltenderMensch := ja, eigentuemlich := offen } = .offen ∧
    pruefe { gebiet := .bildendeKuenste, gestaltenderMensch := ja, eigentuemlich := nein } = .keinWerkNichtEigentuemlich := by decide

open UrhG.Werk in
/-- **Frage:** Ein Programm mit künstlicher Intelligenz hat für mich in Österreich ein Bild erzeugt. Ist die KI die Urheberin?
    **Antwort:** Nein. Urheberin kann nach der Rechtsprechung nur eine physische Person sein (§ 10 Abs 1 UrhG, RS0076658). Ist das Bild ohne Eingreifen eines gestaltenden Menschen entstanden, ist es nach dem Obersten Gerichtshof gar kein geschütztes Werk (4 Ob 105/11m). Haben Sie es selbst gestaltet und die KI nur als Werkzeug benützt, kann es ein Werk sein; wie viel eigenes Gestalten genügt, hängt vom Einzelfall ab. -/
theorem urhg_ki_ist_nicht_urheber :
    kannOriginaerUrheberSein .maschine = false ∧ kannOriginaerUrheberSein .mensch = true ∧
    pruefe { gebiet := .bildendeKuenste, gestaltenderMensch := nein, eigentuemlich := ja } = .keinWerkOhneGestaltendenMenschen ∧
    pruefe { gebiet := .bildendeKuenste, gestaltenderMensch := offen, eigentuemlich := ja } = .offen := by decide

open UrhG.FreieWerke in
/-- **Frage:** Darf ich Gesetze und Gerichtsurteile in Österreich kopieren und ins Internet stellen?
    **Antwort:** Ja, an Gesetzen, Verordnungen, amtlichen Erlässen, Bekanntmachungen und Entscheidungen besteht kein urheberrechtlicher Schutz (§ 7 Abs 1 UrhG). Vorsicht bei Beiwerk wie Kommentaren oder Datenbanken: dafür können eigene Rechte bestehen. Nennt eine Entscheidung Personen, kann außerdem der Datenschutz entgegenstehen. Landkarten des Bundesamts für Eich- und Vermessungswesen, die zur Verbreitung bestimmt sind, sind nicht frei. -/
theorem urhg_gesetze_kopieren :
    freiesWerk .normOderEntscheidung = ja ∧ freiesWerk (.bevLandkarte ja ja ja) = nein := by decide

open UrhG.Urheber in
/-- **Frage:** Wir haben in Österreich zu zweit ein Lied geschrieben. Darf ich es allein veröffentlichen?
    **Antwort:** Nein, das ganze Lied nicht ohne die andere Person, wenn Text und Musik geschützte Werke sind: Haben Sie den Text und die andere Person die Musik geschrieben, ist die Musik deren Werk (§ 11 Abs 3 UrhG, 4 Ob 64/17s). Ihren eigenen Teil dürfen Sie grundsätzlich allein veröffentlichen, soweit zwischen Ihnen nichts anderes gilt. Bilden Ihre Beiträge dagegen eine untrennbare Einheit, braucht jede Verwertung das Einverständnis aller Miturheber (§ 11 Abs 2 UrhG). Verweigert ein Miturheber ohne ausreichenden Grund, können Sie auf Erteilung klagen. -/
theorem urhg_lied_zu_zweit :
    erlaubnisDerAnderenNoetig (zusammenwirken ja nein ja) .ganzes nein = ja ∧
    erlaubnisDerAnderenNoetig (zusammenwirken ja nein ja) .eigenerTeil nein = nein ∧
    zusammenwirken ja ja ja = .miturheberschaft ∧ darfMiturheber .verwerten ja nein = nein ∧ klageAufEinwilligung ja ja ja ja = .besteht := by decide

open UrhG.Urheber UrhG.Werk in
/-- **Frage:** Jemand hat gegen Bezahlung oder als meine Arbeitnehmerin in Österreich ein Werk für mich geschaffen. Gehört das Urheberrecht mir?
    **Antwort:** Nein. Urheber ist, wer das Werk geschaffen hat (§ 10 Abs 1 UrhG), und das Urheberrecht lässt sich unter Lebenden nicht übertragen (§ 23 Abs 3 UrhG). Ob Sie das Werk nutzen dürfen, ist eine eigene Frage der Vereinbarung. Eigene Regeln gibt es für Computerprogramme und Datenbankwerke im Dienstverhältnis zugunsten des Dienstgebers (§§ 40b, 40f Abs 3 UrhG) und für die Mitwirkung an Filmen zugunsten des Filmherstellers (§ 38 UrhG). -/
theorem urhg_werk_fuer_mich :
    kannOriginaerUrheberSein .juristischePerson = false ∧ kannOriginaerUrheberSein .mensch = true ∧ uebergang .unterLebenden = .keinUebergang := by decide

/-! ## Persönlichkeitsrechte und Übertragung -/

open UrhG.GeistigeInteressen in
/-- **Frage:** Kann ich in Österreich darauf bestehen, dass mein Name bei meinem Foto steht?
    **Antwort:** Ja, wenn Ihr Foto ein geschütztes Werk ist und Sie weder wirksam verzichtet noch etwas anderes vereinbart haben (§ 20 Abs 1 UrhG). Auf die Nennung kann man verzichten, auch durch Vereinbarung (RS0116163). Ob Sie eine Vereinbarung einseitig ändern können, entscheidet eine Interessenabwägung (RS0116597). Bei einem einfachen Lichtbild ohne Werkcharakter gelten eigene Regeln (§ 74 UrhG). -/
theorem urhg_name_beim_foto :
    bezeichnungVerlangbar ja nein nein nein = ja ∧ bezeichnungVerlangbar ja ja nein nein = nein ∧ bezeichnungVerlangbar ja nein ja offen = offen ∧
    verzichtWirksam .anerkennungDerUrheberschaft = nein ∧ verzichtWirksam .namensnennung = ja := by decide

open UrhG.Urheber in
/-- **Frage:** Kann ich mein Urheberrecht an einem Werk in Österreich verkaufen?
    **Antwort:** Nein. Das Urheberrecht ist vererblich und kann in Erfüllung einer letztwilligen Anordnung an Sondernachfolger gehen, sonst ist es unübertragbar (§ 23 UrhG). Erlaubnisse zur Nutzung des Werks sind etwas anderes und in anderen Bestimmungen geregelt. -/
theorem urhg_urheberrecht_verkaufen :
    uebergang .unterLebenden = .keinUebergang ∧ uebergang .erbfolge = .gehtUeber ∧ uebergang .sondernachfolgeVonTodesWegen = .gehtUeber := by decide

open UrhG.GeistigeInteressen in
/-- **Frage:** Ich habe in Österreich ein Bild gekauft und will daran etwas verändern, bevor ich es im Lokal aufhänge. Darf ich das?
    **Antwort:** Nein, grundsätzlich nicht, wenn das Bild ein noch geschütztes Urstück ist: Das Änderungsverbot gilt dann auch ohne öffentliche Nutzung, und der Kauf allein berechtigt nicht zu Änderungen (§ 21 Abs 1 und 2 UrhG). Anders ist es, wenn die Künstlerin einwilligt oder das Gesetz die Änderung zulässt. Ob die Kunst- oder Meinungsfreiheit eine Änderung deckt, ist eine Abwägung (RS0132625). -/
theorem urhg_bild_veraendern :
    aenderungsverbotGilt nein nein ja = ja ∧ aenderungZulaessig nein nein nein nein nein nein = nein ∧ aenderungZulaessig nein nein ja nein nein nein = ja ∧
    aenderungZulaessig nein ja nein nein nein nein = ja := by decide

end AustrianLawLean.Fragen.UrheberrechtWerkUndUrheber
