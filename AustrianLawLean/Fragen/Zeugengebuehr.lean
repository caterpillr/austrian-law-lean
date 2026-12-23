import AustrianLawLean.GebAG.Zeuge
import AustrianLawLean.GebAG.Frist

/-!
# Fragen: Gebühren der Zeugen

Beispielfragen an die Module `GebAG.Zeuge` und `GebAG.Frist` (Gebührenanspruchsgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Zeugengebuehr

/-! ## Was bekomme ich als Zeuge? -/

open AustrianLawLean.GebAG.Zeuge in
/-- **Frage:** Ich war am 11. Dezember 2026 als Zeugin bei Gericht, 3 Stunden und 1 Minute von Zuhause weg, und habe den Vermögensnachteil bescheinigt. Wie viel Entschädigung für die Zeitversäumnis gibt es mit der Pauschale?
    **Antwort:** 82,40 Euro, sofern der Zeuge sonst Anspruch hat: Jede, wenn auch nur begonnene Stunde zählt (§ 18 Abs 1 Z 1 GebAG), das sind vier Stunden zu 20,60 Euro; bei genau drei Stunden (180 Minuten) wären es 61,80 Euro. -/
theorem frage_begonnene_stunde :
    zeit .ab2024 ⟨181, true, false, none, .pauschale⟩ = .pauschale 8240 ∧
    zeit .ab2024 ⟨180, true, false, none, .pauschale⟩ = .pauschale 6180 := by
  decide

open AustrianLawLean.GebAG.Zeuge in
/-- **Frage:** Ich war um 6:30 Uhr aufgebrochen und kam um 20:00 Uhr heim. Bekomme ich auch Geld fürs Essen?
    **Antwort:** Ja, 30,40 Euro (Stufe ab 1. 1. 2024), wenn die Reise Sie zwingt, auswärts zu essen (§ 13 Z 1): Frühstück (Aufbruch vor 7 Uhr), Mittagessen (Aufbruch vor 11 Uhr, Rückkehr nach 14 Uhr) und Abendessen (Rückkehr nach 19 Uhr, § 14 Abs 2 GebAG). Wäre ich erst um 7:00 Uhr
    aufgebrochen, gäbe es kein Frühstück (Lesart: „vor 7 Uhr“ ist strenger Vergleich). -/
theorem frage_verpflegung :
    verpflegung .ab2024 (6 * 60 + 30) (20 * 60) = 3040 ∧
    verpflegung .ab2024 (7 * 60) (20 * 60) = 2460 := by
  decide

open AustrianLawLean.GebAG.Zeuge in
/-- **Frage:** Ich musste übernachten, weil ich sonst erst nach 22 Uhr heimgekommen wäre, und habe eine Rechnung über 60 Euro. Bekomme ich sie ersetzt?
    **Antwort:** Nein, nur bis zum Dreifachen des Pauschbetrags von 18 Euro, also 54 Euro (§ 15 Abs 2 GebAG, Stufe ab 1. 1. 2024); die Nächtigung gilt wegen der Nachtzeit als unvermeidlich (§ 15 Abs 1 Satz 2),
    und der Pauschbetrag von 18 Euro steht auch ohne Rechnung zu, außer bei Anspruch auf Schlafwagen oder Kabine. -/
theorem frage_naechtigung :
    unvermeidlich [AustrianLawLean.Grundlagen.Uhrzeit.um 22 30] .offen = .ja ∧
    nachtigung .ab2024 .ja false (some 6000) = (5400, 5400) ∧ nachtigung .ab2024 .ja false none = (1800, 1800) ∧
    nachtigung .ab2024 .ja true none = (0, 0) := by
  decide

open AustrianLawLean.GebAG.Zeuge in
/-- **Frage:** Ich bin selbständig und habe 300 Euro Einkommen verloren. Kann ich den tatsächlichen Verlust statt der Pauschale verlangen?
    **Antwort:** Ja, wenn du den Verlust bescheinigst und er höher ist als die Pauschale: Dann gebühren dir die 300 Euro statt der Pauschale (§ 18 Abs 1 Z 2 lit b GebAG; VwGH Ra 2019/16/0081 nennt ein Wahlrecht, das einen »(höheren)« konkreten Vermögensschaden voraussetzt); ohne Bescheinigung des Betrags bleibt es bei der Pauschale. Liegt der Verlust unter der Pauschale, lässt das Modell die Wahl offen. -/
theorem frage_konkreter_schaden :
    zeit .ab2024 ⟨240, true, false, some 30000, .konkret⟩ = .konkret 30000 ∧
    zeit .ab2024 ⟨240, true, false, none, .konkret⟩ = .pauschale 8240 ∧
    zeit .ab2024 ⟨240, true, false, some 5000, .konkret⟩ = .offen 5000 8240 := by
  decide

/-! ## Die Frist -/

open AustrianLawLean.AVG.Fristen (tagNr) in
open AustrianLawLean.GebAG.Frist in
/-- **Frage:** Ich wurde am Montag, 7. Dezember 2026, vernommen. Genügt es, wenn ich meine Gebühr am 21. Dezember zur Post gebe?
    **Antwort:** Ja: Die Frist läuft bis Montag, 21. Dezember 2026 (14 Tage nach der Vernehmung, § 19 Abs 1 GebAG, bei sonstigem Verlust), und die Tage des
    Postlaufs zählen nicht (§ 67), auch wenn der Brief erst später einlangt. Wer den Antrag erst am 22. Dezember aufgibt oder überreicht, ist zu spät. Wer
    aus dem Ausland geladen wurde und die Beträge des § 16 verlangt, hat vier Wochen, also bis Montag, 4. Jänner 2027. -/
theorem frage_frist :
    rechtzeitig kal (tagNr 2026 12 7) false (.post (tagNr 2026 12 21) (tagNr 2026 12 23)) = some .ja ∧
    rechtzeitig kal (tagNr 2026 12 7) false (.post (tagNr 2026 12 22) (tagNr 2026 12 23)) = some .nein ∧
    rechtzeitig kal (tagNr 2026 12 7) false (.ueberreicht (tagNr 2026 12 22)) = some .nein ∧
    rechtzeitig kal (tagNr 2026 12 7) true (.ueberreicht (tagNr 2027 1 4)) = some .ja := by
  decide

end AustrianLawLean.Fragen.Zeugengebuehr
