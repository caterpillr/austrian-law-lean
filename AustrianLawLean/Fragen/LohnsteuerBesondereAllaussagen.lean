import AustrianLawLean.EStG.LohnsteuerBesondereAllaussagen

/-!
# Fragen: Lohnsteuer in besonderen Fällen (§§ 69, 70, 75 EStG 1988)

Beispielfragen an das Modul `EStG.LohnsteuerBesondereAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `EStG.LohnsteuerBesondere`; Fassung vom 15. Dezember 2026);
das Abrunden auf ganze Cent ist dort eine Annahme. Die RIS-Dokumente der §§ 71 und 75 tragen den Vermerk ‚Ende des Bezugszeitraums: bis 31.12.1993‘ (§ 127 Abs 1 idF BGBl. Nr. 818/1993; § 127 selbst nicht gelesen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LohnsteuerBesondereAllaussagen

open EStG.LohnsteuerBesondere
open Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich bin Arbeitnehmer mit einer einzigen Auszahlung von 30 000 Euro, in der EU ansässig, beschränkt steuerpflichtig und übe eine Tätigkeit nach § 99 Abs 1 Z 1 EStG aus (§ 70 Abs 2 Z 2 EStG).
Wenn ich dem Arbeitgeber vor dem Zufließen 100 Euro Werbungskosten schriftlich mitteile und er sie abzieht, zahle ich dann weniger Lohnsteuer als ohne Abzug?
**Antwort:** Im Modell nein, sogar mehr: Ohne Abzug 20 % von 30 000 Euro, also 6 000 Euro; mit Abzug 20 % bis 20 000 Euro und 25 % auf den Rest (9 900 Euro), zusammen 6 475 Euro. Allgemein ist die Steuer
mit Abzug höher, wenn die Bezüge das Fünffache der (positiven) Werbungskosten plus 20 000 Euro um mehr als 15 Cent übersteigen, und nie höher, wenn sie es nicht übersteigen (bei 2 000 Euro Werbungskosten sind es 6 000 Euro
gegen 6 000 Euro). Annahmen (Lesart): Einkünfte sind Bezüge minus Werbungskosten, Vorbezüge im Kalenderjahr null; der Vergleich stellt den Abzug dem Zustand nach Satz 1 gegenüber. Ob der Arbeitgeber den
Abzug ablehnen darf, sagt der Wortlaut nicht. -/
theorem frage_werbungskosten_beschraenkt :
    steuerZ2Cent 3000000 = 600000 ∧ steuerZ2MitWerbungskostenCent 0 3000000 10000 = 647500 ∧
    steuerZ2MitWerbungskostenCent 0 3000000 200000 = 600000 ∧
    (∀ b w, 0 < w → 5 * w + 2000016 ≤ b → steuerZ2Cent b < steuerZ2MitWerbungskostenCent 0 b w) ∧
    (∀ b w, b ≤ 5 * w + 2000000 → steuerZ2MitWerbungskostenCent 0 b w ≤ steuerZ2Cent b) :=
  ⟨by decide, by decide, by decide, fun b w hw h => werbungskosten_nachteil b w hw h, fun b w h => werbungskosten_vorteil b w h⟩

/-- **Frage:** Ich bekomme Krankengeld aus der gesetzlichen Krankenversicherung, 10 Tage lang je genau 30 Euro (verteilt auf die Tage gleichmäßig, Annahme des Modells). Wird davon Lohnsteuer einbehalten (§ 69 Abs 2 EStG)?
**Antwort:** Nein. Einbehalten wird nur auf den Teil über 30 Euro täglich; bei genau 30 Euro täglich (300 Euro) ist der Einbehalt null, und er bleibt es bis zu 300,04 Euro (Abrunden der 20 %, Annahme);
bei 300,05 Euro ist es ein Cent. Für jede Zahl von Tagen gilt: null Einbehalt genau bis 30 Euro je Tag plus 4 Cent. -/
theorem frage_krankengeld_einbehalt :
    einbehaltKrankenCent 30000 10 = 0 ∧ einbehaltKrankenCent 30005 10 = 1 ∧
    (∀ t : Nat, einbehaltKrankenCent (3000 * t) t = 0) ∧
    (∀ b t : Nat, einbehaltKrankenCent b t = 0 ↔ b ≤ 3000 * t + 4) :=
  ⟨by decide, by decide, fun t => (einbehaltKranken_null_gdw (3000 * t) t).2 (by omega), einbehaltKranken_null_gdw⟩

/-- **Frage:** Ich habe 1992 meine Lohnsteuerkarte meinem Arbeitgeber nicht vorgelegt, und für mich war nach den §§ 69, 70 oder 92 EStG keine Lohnsteuerkarte auszuschreiben (Annahme der Frage). Durfte mir
nach § 75 Abs 1 EStG etwas hinzugerechnet werden, wenn offen ist, ob ich schuldhaft gehandelt habe?
**Antwort:** Nein, nach altem Recht (Bezugszeitraum bis 31. 12. 1993; was heute an dessen Stelle gilt, ist hier nicht belegt). Für Arbeitnehmer, für die nach den §§ 69, 70 und 92 keine Lohnsteuerkarten auszuschreiben sind, ist Abs 1 nach Abs 2 nicht anzuwenden, gleich ob das Verschulden feststeht oder offen ist
und gleich welcher Lohnzahlungszeitraum vorliegt. Anders ist es bei einem Arbeitnehmer, für den eine Karte auszuschreiben wäre, und dessen Verschulden offen ist: Dann ist das Ergebnis offen. -/
theorem frage_hinzurechnung_ausgenommen :
    (∀ (s : Wertung) (z : Zeitraum), hinzurechnung true s z = .nichtAnzuwenden) ∧
    hinzurechnung false .offen .monat = .offen :=
  ⟨fun s z => hinzurechnung_ausgenommen s z, by decide⟩

end AustrianLawLean.Fragen.LohnsteuerBesondereAllaussagen
