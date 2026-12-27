import AustrianLawLean.AZG.EinsatzUndKontrolle16
import AustrianLawLean.AZG.UnionsLenkzeiten13a

/-!
# Fragen: Arbeiten am Steuer

Beispielfragen zum Arbeitszeitgesetz für Lenkerinnen und Lenker ab 18 Jahren im Arbeitsverhältnis. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.AmSteuerArbeiten

open AZG.Fahrzeuge13 AZG.SonstigeFahrzeuge14a in
/-- **Frage:** Sie fahren nur in Österreich mit einem Lieferwagen bis 3,5 Tonnen samt Anhänger. Dürfen Sie neun Stunden am Tag lenken?
    **Antwort:** Nicht unbedingt. Ohne Zulassung durch Kollektivvertrag oder, wenn keiner gilt, Betriebsvereinbarung sind es höchstens
    acht Stunden Lenkzeit am Tag. Mit Zulassung sind es neun und zweimal in der Woche zehn Stunden. Wer zwischen 0 und 4 Uhr arbeitet,
    darf an diesem Tag insgesamt meist höchstens zehn Stunden arbeiten. -/
theorem lieferwagen_neun_stunden :
    einordnung ⟨2026, 12, 27⟩ (musterGueter 3500 false) = .sonstiges ∧
    tagLenkzeit 540 0 .nein = .nein ∧ tagLenkzeit 540 0 .ja = .ja ∧ tagLenkzeit 600 1 .ja = .ja ∧ tagLenkzeit 600 2 .ja = .nein ∧
    AZG.LenkerArbeitszeit13b.tagHoechstLenker ⟨2026, 12, 27⟩ true .nein .nein = .hoechstens 600 := by
  decide

open AZG.UnionsLenkzeiten13a in
/-- **Frage:** Darf Ihr Arbeitgeber Sie beim Fahren nach Paketen oder Kilometern bezahlen?
    **Antwort:** Nicht unbedingt. Es ist verboten, wenn diese Bezahlung die Verkehrssicherheit beeinträchtigen oder Verstöße
    begünstigen kann, auch als Prämie oder Zuschlag. Ist sie dazu nicht geeignet, ist sie erlaubt. Das gilt für kleine und große
    Fahrzeuge. -/
theorem nach_paketen_bezahlt :
    entgeltVerbot .sonstiges .menge .ja = .ja ∧ entgeltVerbot .sonstiges .menge .nein = .nein ∧
    entgeltVerbot .voFahrzeug .strecke .ja = .ja ∧ entgeltVerbot .voFahrzeug .strecke .nein = .nein := by
  decide

open AZG.SonstigeFahrzeuge14a AZG.LenkerArbeitszeit13b in
/-- **Frage:** Sie warten beim Kunden, bis Ihr Lieferwagen beladen ist, und helfen dabei. Ist das Ihre Lenkpause?
    **Antwort:** Nein. Wer andere Arbeit leistet, macht keine Lenkpause. Auch wer sich nur bereithalten muss, arbeitet. Beim kleinen
    Lieferwagen im Inland ist die Pause in der Regel nach höchstens vier Stunden Lenken gesondert einzulegen. -/
theorem warten_beim_beladen :
    lenkpausen .grundfall [.lenken 240, .andereArbeit 30, .lenken 1] = .nein ∧
    lenkpausen .grundfall [.lenken 240, .pause 30, .lenken 1] = .ja ∧
    arbeitszeit [(.bereitschaft, 45), (.ruhepause, 30)] = 45 := by
  decide

open AZG.EinsatzUndKontrolle16 in
/-- **Frage:** Sie waren übermüdet und haben mit dem Firmenwagen einen Unfall verursacht. Müssen Sie den Schaden allein zahlen?
    **Antwort:** Nicht unbedingt. Verstöße Ihres Arbeitgebers gegen bestimmte Arbeitszeitvorschriften können den Ersatz mindern oder
    ausschließen, wenn sie etwas am Schaden ändern konnten. Ob das auch für die EU-Lenkzeiten gilt, ist wegen eines veralteten
    Verweises offen. Ein Mitverschulden Ihres Arbeitgebers kann den Ersatz trotzdem mindern. -/
theorem uebermuedet_unfall :
    grund15fImDHG .dienstnehmer false true (.abs3 4) false = .ja ∧ grund15fImDHG .dienstnehmer false true (.abs3 4) true = .nein ∧
    grund15fImDHG .dienstnehmer false true .voVerstoss false = .offen := by
  decide

open AZG.EinsatzUndKontrolle16 in
/-- **Frage:** Ihr Kleintransporter hat keinen Fahrtenschreiber. Müssen Sie Aufzeichnungen mitführen?
    **Antwort:** Ja. Fällt er nicht unter die EU-Regeln, führen Sie ein Lenkprotokoll. Mitzuführen sind das aktuelle und die der letzten
    56 Tage. Den Kontrollorganen zeigen Sie sie auf Verlangen. -/
theorem protokoll_ohne_fahrtenschreiber :
    kontrolle .sonstiges false false false = .lenkprotokoll ∧ mitzufuehrendeTage ⟨2026, 12, 27⟩ = some 56 ∧
    vorzuweisen true = .ja := by
  decide

end AustrianLawLean.Fragen.AmSteuerArbeiten
