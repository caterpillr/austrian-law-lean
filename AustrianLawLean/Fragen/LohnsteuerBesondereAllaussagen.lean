import AustrianLawLean.EStG.LohnsteuerBesondereAllaussagen

/-!
# Fragen: Lohnsteuer in besonderen Fällen (§§ 69, 70, 75 EStG 1988)

Beispielfragen an das Modul `EStG.LohnsteuerBesondereAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `EStG.LohnsteuerBesondere`; Fassung vom 15. Dezember 2026);
das Abrunden auf ganze Cent ist dort eine Annahme. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LohnsteuerBesondereAllaussagen

open EStG.LohnsteuerBesondere
open Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich bin Arbeitnehmer mit 30 000 Euro Bezügen im Jahr, ausländischer Staatsbürger und in Österreich nur beschränkt steuerpflichtig (§ 70 Abs 2 Z 2 EStG). Wenn ich meinem
Arbeitgeber 100 Euro Werbungskosten vorab mitteile, zahle ich dann weniger Lohnsteuer als ohne Mitteilung?
**Antwort:** Nein, im Modell sogar mehr: Ohne Abzug 20 % von 30 000 Euro, also 6 000 Euro; mit Abzug 20 % bis 20 000 Euro und 25 % auf den Rest (9 900 Euro), zusammen 6 475 Euro. Im Modell lohnt sich der
Abzug erst, wenn die Werbungskosten mindestens ein Fünftel der Bezüge minus 4 000 Euro erreichen (hier 2 000 Euro); darunter ist die Steuer mit Abzug höher (Lesart: der Vergleich stellt den Abzug
dem Zustand nach Satz 1 gegenüber; ob der Arbeitgeber ablehnen darf, sagt der Wortlaut nicht). -/
theorem frage_werbungskosten_beschraenkt :
    steuerZ2Cent 3000000 = 600000 ∧ steuerZ2MitWerbungskostenCent 0 3000000 10000 = 647500 ∧
    (∀ b w, 5 * w + 2000016 ≤ b → steuerZ2Cent b < steuerZ2MitWerbungskostenCent 0 b w) ∧
    (∀ b w, b ≤ 5 * w + 2000000 → steuerZ2MitWerbungskostenCent 0 b w ≤ steuerZ2Cent b) :=
  ⟨by decide, by decide, fun b w h => werbungskosten_nachteil b w h, fun b w h => werbungskosten_vorteil b w h⟩

/-- **Frage:** Ich bekomme Krankengeld aus der gesetzlichen Krankenversicherung, 10 Tage lang je genau 30 Euro. Wird davon Lohnsteuer einbehalten (§ 69 Abs 2 EStG)?
**Antwort:** Nein. Einbehalten wird nur auf den Teil über 30 Euro täglich; bei genau 30 Euro täglich (300 Euro) ist der Einbehalt null, und er bleibt es bis zu 300,04 Euro (Abrunden der 20 %, Annahme);
bei 300,05 Euro ist es ein Cent. Das gilt für jede Zahl von Tagen. -/
theorem frage_krankengeld_einbehalt :
    einbehaltKrankenCent 30000 10 = 0 ∧ einbehaltKrankenCent 30005 10 = 1 ∧
    (∀ t : Nat, einbehaltKrankenCent (3000 * t) t = 0) ∧
    (∀ b t : Nat, einbehaltKrankenCent b t = 0 ↔ b ≤ 3000 * t + 4) :=
  ⟨by decide, by decide, fun t => (einbehaltKranken_null_gdw (3000 * t) t).2 (by omega), einbehaltKranken_null_gdw⟩

/-- **Frage:** Ich habe meine Lohnsteuerkarte meinem Arbeitgeber nicht vorgelegt, bin aber als beschränkt Steuerpflichtiger nach § 70 EStG ohne Lohnsteuerkarte (keine auszuschreiben). Wird mir
nach § 75 Abs 1 EStG etwas hinzugerechnet, wenn offen ist, ob ich schuldhaft gehandelt habe?
**Antwort:** Nein. Für Arbeitnehmer, für die nach den §§ 69, 70 und 92 keine Lohnsteuerkarten auszuschreiben sind, ist Abs 1 nach Abs 2 nicht anzuwenden, gleich ob das Verschulden feststeht oder offen ist
und gleich welcher Lohnzahlungszeitraum vorliegt. Anders ist es bei einem Arbeitnehmer, für den eine Karte auszuschreiben wäre, und dessen Verschulden offen ist: Dann ist das Ergebnis offen. -/
theorem frage_hinzurechnung_ausgenommen :
    (∀ (s : Wertung) (z : Zeitraum), hinzurechnung true s z = .nichtAnzuwenden) ∧
    hinzurechnung false .offen .monat = .offen :=
  ⟨fun s z => hinzurechnung_ausgenommen s z, by decide⟩

end AustrianLawLean.Fragen.LohnsteuerBesondereAllaussagen
