import AustrianLawLean.UrhG.Briefschutz
import AustrianLawLean.UrhG.Bildnis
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
    **Antwort:** Nein, wenn dadurch berechtigte Interessen dieser Person verletzt werden (§ 77 Abs 1 und 3 UrhG), und bei Angaben zur Gesundheit liegt das nahe. Chats sind wie Briefe geschützt. Dem Vorlegen als Beweis in einem Gerichtsverfahren steht § 77 nicht entgegen. -/
theorem chat_veroeffentlichen :
    pruefeBrief .brief ja lebenderVerletzt none nein nein nein = .verboten ∧ pruefeBrief .brief ja lebenderVerletzt none nein nein ja = .keinVerbotNach77 := by
  decide

open UrhG.Briefschutz in
/-- **Frage:** Darf ich in Österreich die Briefe meiner verstorbenen Großmutter veröffentlichen?
    **Antwort:** Offen. Hat sie die Veröffentlichung gestattet oder angeordnet, steht § 77 UrhG wegen ihrer Person nicht entgegen. Sonst kommt es auf die Interessen naher Angehöriger an: Kinder, Eltern und Ehegatte oder Lebensgefährte sind ein Leben lang geschützt, andere Verwandte in gerader Linie bis zehn Jahre nach Ablauf des Todesjahres. Bei Briefen zählen auch die Empfänger. Das Urheberrecht an den Briefen ist gesondert zu prüfen (§ 77 Abs 4). -/
theorem briefe_der_grossmutter :
    pruefeBrief .brief ja ⟨false, true, true, ja⟩ none nein nein nein = .keinVerbotNach77 ∧ pruefeBrief .brief ja ⟨false, false, true, ja⟩ none nein nein nein = .verboten ∧
    pruefeBrief .brief ja ⟨false, true, true, ja⟩ (some lebenderVerletzt) nein nein nein = .verboten ∧
    angehoerigerGeschuetzt .ersterGrad 1990 2027 = true ∧ angehoerigerGeschuetzt .weitereGeradeLinie 2016 2027 = false ∧ angehoerigerGeschuetzt .weitereGeradeLinie 2017 2027 = true := by
  decide

open UrhG.Briefschutz UrhG.Bildnis in
/-- **Frage:** Darf ich in Österreich ein Foto oder einen Chat, auf dem eine andere Person zu sehen ist oder der von ihr stammt, der Polizei oder dem Gericht geben?
    **Antwort:** Ja, §§ 77 und 78 UrhG stehen dem nicht entgegen, wenn es der öffentlichen Sicherheit oder einem Verfahren dient (§ 41). Ob Datenschutzrecht oder andere Regeln etwas anderes verlangen, ist hier offen. -/
theorem vorlegen_bei_polizei_und_gericht :
    verfahrensverwendungFrei nein ja = ja ∧ pruefe { werbefoto with verfahrensverwendung := ja } = .frei41 ∧ pruefeBrief .brief ja lebenderVerletzt none nein ja nein = .keinVerbotNach77 := by
  decide

/-! ## Aufnahmen im Konzert -/

open UrhG.DarbietungenFrei UrhG.Darbietungen UrhG.VeranstalterUndSendung in
/-- **Frage:** Darf ich in Österreich ein Konzert mit dem Handy für mich privat aufnehmen?
    **Antwort:** Nein, nicht ohne Einwilligung. Das Aufnehmen behält das Gesetz den Künstlern und dem Veranstalter vor (§§ 68, 72 UrhG). Die Ausnahme für die private Kopie gilt für Sendungen, abrufbare Darbietungen und Wiedergaben von Trägern, nicht für das Live-Konzert. -/
theorem konzert_privat_aufnehmen :
    kuenstlerVorbehalt .festhalten .keiner true nein ja = ja ∧ veranstalterVorbehalt ja .festhalten .keiner true nein ja = ja ∧
    privateAufnahmeGreift .liveImSaal true true false true nein = nein ∧ privateAufnahmeGreift .rundfunk true true false true nein = ja := by
  decide

/-! ## Fotos -/

open UrhG.Lichtbild in
/-- **Frage:** Eine Fotografin in Österreich hat mein Porträt auf Bestellung gemacht. Gehört mir das Foto?
    **Antwort:** Nein, das Schutzrecht am Bild hat die Fotografin, bei gewerbsmäßigen Bildern ihr Unternehmen (§ 74 Abs 1 UrhG); vertraglich kann es übertragen werden. Wenn nichts anderes vereinbart ist, dürfen Sie als abgebildete Person einzelne Vervielfältigungen machen oder machen lassen (§ 75), in einem fotografischen Verfahren nur, wenn Sie solche vom Berechtigten überhaupt nicht oder nur mit unverhältnismäßig großen Schwierigkeiten bekommen. Das Hochladen ins Netz erlaubt § 75 nicht. Daneben kann die Ausnahme für die private Kopie greifen (§ 74 Abs 7 mit § 42); sie ist hier nicht gerechnet. -/
theorem portraet_gehoert :
    hersteller false = .aufnehmende ∧ hersteller true = .unternehmensinhaber ∧ lichtbildnisAbzugGreift .abgebildeter false ja ja nein ja ja = ja ∧
    lichtbildnisAbzugGreift .abgebildeter false ja ja nein ja nein = nein ∧ lichtbildnisAbzugGreift .abgebildeter false ja ja nein nein nein = ja := by
  decide

open UrhG.Schutzdauer in
/-- **Frage:** Darf ich in Österreich ein unveröffentlichtes Foto von 1960 verwenden, dessen Fotograf unbekannt ist?
    **Antwort:** Offen. Als einfaches Lichtbild lief die österreichische Frist von dreißig Jahren 1990 ab; nur wenn das Bild am 1. Juli 1995 in einem EWR-Staat geschützt war, dauerte der Schutz bis Ende 2010. Ist es ein Lichtbildwerk mit eigener Gestaltung, endet das Urheberrecht als anonymes Werk mit Ablauf des Jahres 2030, bei rechtzeitig offenbartem Urheber siebzig Jahre nach dessen Tod (§ 61). Die Rechte abgebildeter Personen (§ 78) bleiben davon unberührt. -/
theorem altes_foto :
    lichtbildEndeMitUebergang 1960 none Wertung.offen = ⟨1990, 2010⟩ ∧ fristende61 { schaffung := 1960, imRegisterBekanntgemacht := false } = .jahr 2030 := by
  decide

/-! ## Die alte Platte -/

open UrhG.SchalltraegerHersteller in
/-- **Frage:** Meine Aufnahme ist 1971 in Österreich als Platte erschienen, das Label bietet sie weder zum Kauf noch im Netz an. Kann ich den Vertrag lösen?
    **Antwort:** Ja, wenn Sie dem Label ausschließliche Rechte eingeräumt haben und mehr als fünfzig Jahre seit Beginn der Schutzfrist vergangen sind. Wirksam wird die Auflösung, wenn das Label nicht binnen eines Jahres beides nachholt (§ 76 Abs 7 UrhG). Ein Mitglied eines Chors oder Orchesters handelt über den gemeinsamen Vertreter. -/
theorem alte_platte :
    aufloesungsrechtBesteht 1971 (some 1971) none 2027 ja nein nein = ja ∧ aufloesungWirksam ja ⟨2027, 3, 8⟩ ⟨2028, 3, 9⟩ none = ja := by
  decide +kernel

open UrhG.SchalltraegerHersteller in
/-- **Frage:** Wie lange ist in Österreich eine Tonaufnahme von 1970 für den Hersteller geschützt?
    **Antwort:** Kommt darauf an, was damit geschehen ist. Ist sie 1971 als Tonträger erschienen, bis Ende 2041. Wurde sie bis 2020 weder veröffentlicht noch öffentlich wiedergegeben, ist die Frist von fünfzig Jahren Ende 2020 abgelaufen (§ 76 Abs 5 UrhG). Die Rechte von Urhebern und Künstlern sind gesondert zu prüfen. -/
theorem wie_lange_alte_aufnahme :
    schutzEnde 1970 (some 1971) none = some ⟨2041, 2041⟩ ∧ schutzEnde 1970 none none = some ⟨2020, 2020⟩ := by
  decide +kernel

/-! ## Links und Titel -/

open UrhG.Presseveroeffentlichung in
/-- **Frage:** Braucht ein Online-Dienst in Österreich für einen bloßen Link auf einen Zeitungsartikel eine Erlaubnis des Verlags nach dessen Leistungsschutzrecht?
    **Antwort:** Nein, das Recht des Herstellers einer Presseveröffentlichung besteht nicht für das Setzen von Hyperlinks (§ 76f Abs 5 UrhG). Rechte an Texten und Bildern sind damit nicht beantwortet. -/
theorem link_auf_artikel :
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja nein .hyperlink nein nein = nein ∧ erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja nein .groessererTeil nein nein = ja := by
  decide +kernel

open UrhG.NachrichtenUndTitel in
/-- **Frage:** Darf ich in Österreich mein neues Buch so nennen wie einen alten Roman, der nicht mehr geschützt ist?
    **Antwort:** Offen. Der Titelschutz gilt auch für gemeinfreie Werke (§ 80 Abs 2 UrhG). Verboten ist es im geschäftlichen Verkehr, wenn der alte Titel unterscheidungskräftig ist oder Verkehrsgeltung hat und Verwechslungen drohen; ob das zutrifft, ist eine Wertung. -/
theorem buchtitel :
    titelVerboten .titelOderBezeichnung ja ja Wertung.offen ja nein = Wertung.offen ∧ titelVerboten .titelOderBezeichnung ja ja ja ja nein = ja ∧ titelVerboten .titelOderBezeichnung ja ja ja nein nein = nein ∧ titelVerboten .titelOderBezeichnung ja ja ja nein ja = ja := by
  decide

end AustrianLawLean.Fragen.FotosBriefeUndAufnahmen
