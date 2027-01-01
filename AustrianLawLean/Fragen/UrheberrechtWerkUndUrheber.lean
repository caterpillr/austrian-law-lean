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
/-- **Frage:** Ist mein Text oder mein Logo in Österreich automatisch urheberrechtlich geschützt?
    **Antwort:** Nur, wenn es eine eigentümliche geistige Schöpfung ist, also etwas Eigenes, das sich vom Alltäglichen abhebt (§ 1 Abs 1 UrhG). Ob Ihr Text oder Logo diese Eigenart hat, ist eine Frage des Einzelfalls. Ohne Werk kann trotzdem ein anderes Schutzrecht bestehen, etwa an einem Foto. -/
theorem urhg_text_oder_logo :
    pruefe { gebiet := .literatur, eigentuemlich := ja } = .werk ∧ pruefe { gebiet := .bildendeKuenste, eigentuemlich := offen } = .offen ∧
    pruefe { gebiet := .bildendeKuenste, eigentuemlich := nein } = .keinWerkNichtEigentuemlich := by decide

open UrhG.Werk in
/-- **Frage:** Ein Programm mit künstlicher Intelligenz hat für mich in Österreich ein Bild erzeugt. Ist die KI die Urheberin?
    **Antwort:** Nein. Urheberin kann nach der Rechtsprechung nur eine physische Person sein (§ 10 Abs 1 UrhG, RS0076658). Ob Sie als Urheberin gelten und ob das Bild überhaupt ein geschütztes Werk ist, hängt davon ab, was Sie selbst schöpferisch beigetragen haben; dazu ist hier nichts entschieden. -/
theorem urhg_ki_ist_nicht_urheber :
    kannOriginaerUrheberSein .maschine = false ∧ kannOriginaerUrheberSein .mensch = true := by decide

open UrhG.FreieWerke in
/-- **Frage:** Darf ich Gesetze und Gerichtsurteile in Österreich kopieren und ins Internet stellen?
    **Antwort:** Ja, an Gesetzen, Verordnungen, amtlichen Erlässen, Bekanntmachungen und Entscheidungen besteht kein urheberrechtlicher Schutz (§ 7 Abs 1 UrhG). Vorsicht bei Beiwerk wie Kommentaren oder Datenbanken: dafür können eigene Rechte bestehen. Landkarten des Bundesamts für Eich- und Vermessungswesen, die zur Verbreitung bestimmt sind, sind nicht frei. -/
theorem urhg_gesetze_kopieren :
    freiesWerk .normOderEntscheidung = ja ∧ freiesWerk (.bevLandkarte ja ja ja) = nein := by decide

open UrhG.Urheber in
/-- **Frage:** Wir haben in Österreich zu zweit ein Lied geschrieben. Darf ich es allein veröffentlichen?
    **Antwort:** Nein, wenn das Lied ein geschütztes Werk ist und Ihre Beiträge eine untrennbare Einheit bilden: Zur Verwertung braucht es das Einverständnis aller Miturheber (§ 11 Abs 2 UrhG). Verletzungen des Rechts dürfen Sie dagegen allein verfolgen. Verweigert die andere Person ohne ausreichenden Grund, können Sie auf Erteilung klagen. Sind Text und Musik nur verbunden und für sich verwertbar, ist das keine Miturheberschaft (§ 11 Abs 3 UrhG). -/
theorem urhg_lied_zu_zweit :
    darfMiturheber .verwerten ja nein = nein ∧ darfMiturheber .verletzungVerfolgen ja nein = ja ∧ klageAufEinwilligung ja ja ja ja = .besteht ∧
    miturheberBeiWerken true ja ja = nein := by decide

/-! ## Persönlichkeitsrechte und Übertragung -/

open UrhG.GeistigeInteressen in
/-- **Frage:** Kann ich in Österreich darauf bestehen, dass mein Name bei meinem Foto steht?
    **Antwort:** Ja, wenn Ihr Foto ein geschütztes Werk ist: Sie bestimmen, ob und mit welcher Bezeichnung das Werk versehen wird (§ 20 Abs 1 UrhG). Auf die Nennung können Sie aber verzichten, auch durch Vereinbarung, und danach kommt es auf eine Abwägung an (RS0116163, RS0116597). Auf das Recht, die Urheberschaft für sich zu beanspruchen, kann man nicht wirksam verzichten. Bei einem einfachen Lichtbild ohne Werkcharakter gelten eigene Regeln (§ 74 UrhG). -/
theorem urhg_name_beim_foto :
    bezeichnungVerlangbar ja nein = ja ∧ bezeichnungVerlangbar ja ja = offen ∧ verzichtWirksam .anerkennungDerUrheberschaft = nein ∧
    verzichtWirksam .namensnennung = ja := by decide

open UrhG.Urheber in
/-- **Frage:** Kann ich mein Urheberrecht an einem Werk in Österreich verkaufen?
    **Antwort:** Nein. Das Urheberrecht ist vererblich und kann in Erfüllung einer letztwilligen Anordnung an Sondernachfolger gehen, sonst ist es unübertragbar (§ 23 UrhG). Erlaubnisse zur Nutzung des Werks sind etwas anderes und in anderen Bestimmungen geregelt. -/
theorem urhg_urheberrecht_verkaufen :
    uebergang .unterLebenden = .keinUebergang ∧ uebergang .erbfolge = .gehtUeber ∧ uebergang .sondernachfolgeVonTodesWegen = .gehtUeber := by decide

open UrhG.GeistigeInteressen in
/-- **Frage:** Ich habe in Österreich ein Bild gekauft und will daran etwas verändern, bevor ich es im Lokal aufhänge. Darf ich das?
    **Antwort:** Offen. Ist das Bild noch geschützt, gilt bei Urstücken der bildenden Kunst das Änderungsverbot auch ohne öffentliche Nutzung (§ 21 Abs 2 UrhG), und ändern darf man nur mit Einwilligung der Künstlerin, wenn das Gesetz es zulässt oder, als Nutzungsberechtigter, wenn es sich nach den Gebräuchen nicht untersagen lässt. Ob der Kauf allein dazu berechtigt, entscheidet der Einzelfall. -/
theorem urhg_bild_veraendern :
    aenderungsverbotGilt nein nein ja = ja ∧ aenderungZulaessig nein nein nein nein nein offen = nein ∧ aenderungZulaessig ja nein nein nein offen nein = offen := by decide

end AustrianLawLean.Fragen.UrheberrechtWerkUndUrheber
