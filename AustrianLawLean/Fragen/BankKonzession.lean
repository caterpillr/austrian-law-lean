import AustrianLawLean.BWG.Kreditinstitut
import AustrianLawLean.BWG.Voraussetzungen
import AustrianLawLean.BWG.Erloeschen
import AustrianLawLean.BWG.Niederlassung

/-!
# Fragen: Bankgeschäfte und Bankkonzession

Beispielfragen an die Module zu §§ 1 bis 9 BWG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Beträge, Daten und
Personen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: sechs Fragen zu Privatdarlehen, Anlegergeld, Bezeichnung im Firmenbuch, Ende der Konzession, EU-Onlinebank | `frage_privatdarlehen_zinsen`, `frage_firma_darlehen_von_privaten`, `frage_bank_im_firmenbuch`, `frage_zuruecklegung_konto`, `frage_auslandsbank_ohne_filiale`, `frage_ruhende_konzession`

namespace AustrianLawLean.Fragen.BankKonzession

open Grundlagen AustrianLawLean.BWG

/-- **Frage:** Ich wohne als Privatperson in Österreich. Darf ich einem Freund 5 000 Euro leihen und dafür Zinsen verlangen?
    **Antwort:** Ja, bei einem einmaligen Darlehen ohne Wiederholungsabsicht: Das Kreditgeschäft ist nur gewerblich betrieben ein
    Bankgeschäft (§ 1 Abs 1 Satz 2 und Z 3 BWG). Nein ohne Konzession, wenn Sie das mit Einnahmen mehrmals in innerem Zusammenhang
    oder auf Wiederholung angelegt tun (OGH RS0121134). Dann braucht es eine Konzession der FMA (§ 4 Abs 1 BWG). Verbraucherschutz-
    und Zinsregeln bleiben daneben zu prüfen. -/
theorem frage_privatdarlehen_zinsen :
    Kreditinstitut.istBankgeschaeft .stand2026 ⟨true, false, false, false⟩ .kredit = false ∧
    Kreditinstitut.istBankgeschaeft .stand2026 ⟨true, true, true, false⟩ .kredit = true ∧
    Kreditinstitut.istBankgeschaeft .stand2026 ⟨true, false, false, true⟩ .kredit = true := by
  decide

/-- **Frage:** Ich führe eine Firma in Österreich, die nicht Bank ist. Wir wollen von Privaten laufend rückzahlbare Gelder gegen Zinsen annehmen. Ist das ein Bankgeschäft?
    **Antwort:** Ja, wenn die Gelder rückzahlbar sind, vom Publikum kommen, der Anlage dienen und nicht bloß gelegentlich
    angenommen werden: Das ist das Einlagengeschäft (§ 1 Abs 1 Z 1 BWG, VwGH Ro 2017/02/0020), gewerblich betrieben braucht es eine
    Konzession der FMA (§ 4 Abs 1 BWG). Was ein Nachrang im Vertrag ändert, und ob ein Betrieb nach § 3 BWG ausgenommen ist,
    muss gesondert geprüft werden. -/
theorem frage_firma_darlehen_von_privaten :
    Kreditinstitut.einlagenUmstaende (.alsEinlage true true true true) = true ∧
    Kreditinstitut.einlagenUmstaende (.alsEinlage true true true false) = false ∧
    Kreditinstitut.istBankgeschaeft .stand2026 ⟨true, true, true, false⟩ .einlagen = true := by
  decide

/-- **Frage:** Ich will in Österreich Geld anlegen und prüfe einen Anbieter: Eine Firma steht mit dem Geschäftszweig „Kreditinstitut“ im Firmenbuch. Hat sie eine Konzession?
    **Antwort:** Offen. Eintragen darf das Gericht einen solchen Zweck nur mit den rechtskräftigen Bescheiden; ohne Bescheid ist die
    Eintragung aber für Betriebe nach § 9, § 11, § 13 oder § 103 Z 5 BWG zulässig (§ 5 Abs 2 BWG). Nachsehen können Sie den Umfang der
    Konzession in der Datenbank der FMA im Internet (§ 4 Abs 8 BWG). -/
theorem frage_bank_im_firmenbuch :
    Voraussetzungen.eintragungZulaessig true true false = true ∧ Voraussetzungen.eintragungZulaessig true false true = true ∧
    Voraussetzungen.eintragungZulaessig true false false = false := by
  decide

/-- **Frage:** Ich bin Kreditnehmer einer Bank in Österreich. Meine Bank will ihre Konzession zurücklegen. Kann sie das, solange mein Kredit noch läuft?
    **Antwort:** Nein. Die Zurücklegung ist nur schriftlich und erst zulässig, wenn sämtliche Bankgeschäfte abgewickelt sind
    (§ 7 Abs 3 BWG). Was mit Ihrem Vertrag geschieht, etwa die Übertragung auf eine andere Bank, regelt das Gesetz an dieser Stelle
    nicht. -/
theorem frage_zuruecklegung_konto :
    Erloeschen.zuruecklegungZulaessig true false = false ∧ Erloeschen.zuruecklegungZulaessig true true = true := by
  decide

/-- **Frage:** Ich wohne in Österreich. Eine Bank aus einem anderen EU-Staat hat in Österreich keine Filiale und bietet mir online ein Konto an. Darf sie
    das?
    **Antwort:** Ja, wenn sie dort als CRR-Kreditinstitut zugelassen ist, die Zulassung das Geschäft deckt und ihre Heimataufsicht
    der FMA die Tätigkeit mitgeteilt hat (§ 9 Abs 1 und 6 BWG). Dann gelten unter anderem die Verbraucherschutzvorschriften der
    §§ 31 bis 39a BWG. Ob die Mitteilung vorliegt, ist bei der FMA zu erfragen. -/
theorem frage_auslandsbank_ohne_filiale :
    Niederlassung.dienstleistungZulaessig (Niederlassung.passberechtigt true true true true) true = true ∧
    Niederlassung.dienstleistungZulaessig (Niederlassung.passberechtigt true true true true) false = false ∧
    Niederlassung.gilt .dienstleistung .paragraphen31bis39a = true := by
  decide

/-- **Frage:** Ich bin Kunde einer Bank in Österreich. Sie hat seit sieben Monaten keine Geschäfte mehr betrieben. Kann die FMA die Konzession zurücknehmen?
    **Antwort:** Ja. Wurde der Geschäftsbetrieb mehr als sechs Monate lang nicht ausgeübt, kann die FMA die Konzession
    zurücknehmen (§ 6 Abs 1 Z 2 BWG). Sie muss das nicht. -/
theorem frage_ruhende_konzession :
    Erloeschen.langeRuhend ⟨2027, 1, 4⟩ ⟨2027, 8, 4⟩ = .ja ∧ Erloeschen.langeRuhend ⟨2027, 1, 4⟩ ⟨2027, 7, 4⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.BankKonzession
