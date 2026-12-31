import AustrianLawLean.UrhG.Briefschutz
import AustrianLawLean.UrhG.DarbietungenFrei
import AustrianLawLean.UrhG.Darbietungen
import AustrianLawLean.UrhG.VeranstalterUndSendung
import AustrianLawLean.UrhG.Lichtbild
import AustrianLawLean.UrhG.Schutzdauer
import AustrianLawLean.UrhG.SchalltraegerHersteller
import AustrianLawLean.UrhG.Presseveroeffentlichung
import AustrianLawLean.UrhG.NachrichtenUndTitel

/-!
# Fragen: Fotos, Briefe, Aufnahmen und Titel

Beispielfragen an die Module zum zweiten Teil des Urheberrechtsgesetzes. Die Antworten gelten unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FotosBriefeUndAufnahmen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Briefe und Chats -/

open UrhG.Briefschutz in
/-- **Frage:** Ich will in Österreich einen privaten Chat veröffentlichen, in dem eine andere Person über ihre Krankheit schreibt. Darf ich das?
    **Antwort:** Nein, wenn dadurch berechtigte Interessen dieser Person verletzt werden (§ 77 Abs 1 und 3 UrhG), und bei Angaben zur Gesundheit liegt das nahe. Chats sind wie Briefe geschützt. Als Beweis in einem Gerichtsverfahren dürfen Sie den Chat vorlegen. -/
theorem chat_veroeffentlichen :
    pruefeBrief .brief ja ja nein nein nein = .verboten ∧ pruefeBrief .brief ja ja nein nein ja = .keinVerbotNach77 := by
  decide

/-! ## Aufnahmen im Konzert -/

open UrhG.DarbietungenFrei UrhG.Darbietungen UrhG.VeranstalterUndSendung in
/-- **Frage:** Darf ich in Österreich ein Konzert mit dem Handy für mich privat aufnehmen?
    **Antwort:** Nein, nicht ohne Einwilligung. Das Aufnehmen behalten das Gesetz den Künstlern und dem Veranstalter vor (§§ 68, 72 UrhG). Die Ausnahme für die private Kopie gilt für Sendungen, abrufbare Darbietungen und Wiedergaben von Trägern, nicht für das Live-Konzert. -/
theorem konzert_privat_aufnehmen :
    einwilligungNoetig .festhaltenOderAbrufbar .keiner true = true ∧ veranstalterEinwilligungNoetig ja .festhaltenOderAbrufbar .keiner true = ja ∧
    privateAufnahmeGreift .liveImSaal true true false true nein = nein ∧ privateAufnahmeGreift .rundfunk true true false true nein = ja := by
  decide

/-! ## Fotos -/

open UrhG.Lichtbild in
/-- **Frage:** Eine Fotografin in Österreich hat mein Porträt auf Bestellung gemacht. Gehört mir das Foto?
    **Antwort:** Nein, das Schutzrecht am Bild hat die Fotografin, bei gewerbsmäßigen Bildern ihr Unternehmen (§ 74 Abs 1 UrhG); vertraglich kann es übertragen werden. Sie dürfen aber einzelne Abzüge machen lassen, wenn man keine mehr von ihr bekommt und nichts anderes vereinbart ist (§ 75). -/
theorem portraet_gehoert :
    hersteller false = .aufnehmende ∧ hersteller true = .unternehmensinhaber ∧ lichtbildnisAbzugGreift .abgebildeter false ja ja nein ja ja = ja ∧
    lichtbildnisAbzugGreift .abgebildeter false ja ja nein ja nein = nein := by
  decide

open UrhG.Schutzdauer in
/-- **Frage:** Darf ich in Österreich ein unveröffentlichtes Foto von 1960 verwenden, dessen Fotograf unbekannt ist?
    **Antwort:** Offen. Als einfaches Lichtbild ist es seit Ende 2010 frei (§ 74 Abs 6 UrhG). Ist es ein Lichtbildwerk mit eigener Gestaltung, endet das Urheberrecht als anonymes Werk erst mit Ablauf des Jahres 2030 (§ 61). -/
theorem altes_foto :
    endeLichtbild 1960 none = 2010 ∧ fristende61 { schaffung := 1960 } = .jahr 2030 := by
  decide

/-! ## Die alte Platte -/

open UrhG.SchalltraegerHersteller in
/-- **Frage:** Meine Aufnahme ist 1971 in Österreich als Platte erschienen, das Label bietet sie weder zum Kauf noch im Netz an. Kann ich den Vertrag lösen?
    **Antwort:** Ja, wenn Sie dem Label ausschließliche Rechte eingeräumt haben und mehr als fünfzig Jahre seit Beginn der Schutzfrist vergangen sind. Wirksam wird die Auflösung, wenn das Label nicht binnen eines Jahres beides nachholt (§ 76 Abs 7 UrhG). Ein Mitglied eines Chors oder Orchesters handelt über den gemeinsamen Vertreter. -/
theorem alte_platte :
    aufloesungsrechtBesteht 1971 2027 ja nein nein = ja ∧ aufloesungWirksam ⟨2027, 3, 8⟩ ⟨2028, 3, 9⟩ none = ja ∧ schutzEnde 1970 (some 1971) none = some 2041 := by
  decide +kernel

/-! ## Links und Titel -/

open UrhG.Presseveroeffentlichung in
/-- **Frage:** Braucht ein Online-Dienst in Österreich für einen bloßen Link auf einen Zeitungsartikel eine Erlaubnis des Verlags nach dessen Leistungsschutzrecht?
    **Antwort:** Nein, das Recht des Herstellers einer Presseveröffentlichung besteht nicht für das Setzen von Hyperlinks (§ 76f Abs 5 UrhG). Rechte an Texten und Bildern sind damit nicht beantwortet. -/
theorem link_auf_artikel :
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja nein .hyperlink nein nein = nein ∧ erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja nein .groessererTeil nein nein = ja := by
  decide +kernel

open UrhG.NachrichtenUndTitel in
/-- **Frage:** Darf ich in Österreich mein neues Buch so nennen wie einen alten Roman, der nicht mehr geschützt ist?
    **Antwort:** Offen. Der Titelschutz gilt auch für gemeinfreie Werke (§ 80 Abs 2 UrhG). Verboten ist es, wenn der alte Titel unterscheidungskräftig ist und beim Verkauf Verwechslungen drohen; ob beides zutrifft, ist eine Wertung. -/
theorem buchtitel :
    titelVerboten .titelOderBezeichnung ja ja Wertung.offen ja = Wertung.offen ∧ titelVerboten .titelOderBezeichnung ja ja ja ja = ja ∧ titelVerboten .titelOderBezeichnung ja ja ja nein = nein := by
  decide

end AustrianLawLean.Fragen.FotosBriefeUndAufnahmen
