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
    **Antwort:** Ja, 82,40 Euro: Jede, wenn auch nur begonnene Stunde zählt (§ 18 Abs 1 Z 1 GebAG), das sind vier Stunden zu 20,60 Euro; bei genau drei Stunden (180 Minuten) wären es 61,80 Euro. -/
theorem frage_begonnene_stunde :
    zeit .ab2024 ⟨181, true, false, none, .pauschale⟩ = .pauschale 8240 ∧
    zeit .ab2024 ⟨180, true, false, none, .pauschale⟩ = .pauschale 6180 := by
  decide

open AustrianLawLean.GebAG.Zeuge in
/-- **Frage:** Ich war um 6:30 Uhr aufgebrochen und kam um 20:00 Uhr heim. Bekomme ich auch Geld fürs Essen?
    **Antwort:** Ja, 30,40 Euro (Stufe ab 1. 1. 2024): Frühstück (Aufbruch vor 7 Uhr), Mittagessen (Aufbruch vor 11 Uhr, Rückkehr nach 14 Uhr) und Abendessen (Rückkehr nach 19 Uhr, § 14 Abs 2 GebAG). Wäre ich erst um 7:00 Uhr
    aufgebrochen, gäbe es kein Frühstück (Lesart: „vor 7 Uhr“ ist strenger Vergleich). -/
theorem frage_verpflegung :
    verpflegung .ab2024 (6 * 60 + 30) (20 * 60) = 3040 ∧
    verpflegung .ab2024 (7 * 60) (20 * 60) = 2460 := by
  decide

open AustrianLawLean.GebAG.Zeuge in
/-- **Frage:** Ich musste übernachten und habe eine Rechnung über 60 Euro. Bekomme ich sie ersetzt?
    **Antwort:** Nein, nur bis zum Dreifachen des Pauschbetrags von 18 Euro, also 54 Euro (§ 15 Abs 2 GebAG); der Pauschbetrag von 18 Euro steht dir ohnehin zu, auch ohne Rechnung (§ 15 Abs 1), außer du hast Anspruch auf Schlafwagen oder Kabine. -/
theorem frage_naechtigung :
    nachtigung .ab2024 true false (some 6000) = 5400 ∧ nachtigung .ab2024 true false none = 1800 ∧
    nachtigung .ab2024 true true none = 0 := by
  decide

open AustrianLawLean.GebAG.Zeuge in
/-- **Frage:** Ich bin selbständig und habe 300 Euro Einkommen verloren. Kann ich den tatsächlichen Verlust statt der Pauschale verlangen?
    **Antwort:** Ja, wenn du den Verlust bescheinigst: Dann gebühren dir die 300 Euro statt der Pauschale (§ 18 Abs 1 Z 2 lit b GebAG; VwGH Ra 2019/16/0081 nennt ein Wahlrecht, das einen „(höheren)“ konkreten Vermögensschaden voraussetzt); ohne Bescheinigung nicht. -/
theorem frage_konkreter_schaden :
    zeit .ab2024 ⟨240, true, false, some 30000, .konkret⟩ = .konkret 30000 ∧
    zeit .ab2024 ⟨240, true, false, none, .konkret⟩ = .keine .schadenNichtBescheinigt := by
  decide

/-! ## Die Frist -/

open AustrianLawLean.AVG.Fristen (tagNr) in
open AustrianLawLean.GebAG.Frist in
/-- **Frage:** Ich wurde am Montag, 7. Dezember 2026, vernommen. Bis wann muss ich meine Gebühr verlangen?
    **Antwort:** Bis Montag, 21. Dezember 2026 (14 Tage nach der Vernehmung, § 19 Abs 1 GebAG, bei sonstigem Verlust); am 22. Dezember ist es zu spät. Wer aus dem Ausland geladen wurde und die Beträge des § 16 verlangt, hat vier Wochen, also bis Montag, 4. Jänner 2027. -/
theorem frage_frist :
    rechtzeitig kal (tagNr 2026 12 7) false (tagNr 2026 12 21) = .ja ∧
    rechtzeitig kal (tagNr 2026 12 7) false (tagNr 2026 12 22) = .nein ∧
    rechtzeitig kal (tagNr 2026 12 7) true (tagNr 2027 1 4) = .ja := by
  decide

end AustrianLawLean.Fragen.Zeugengebuehr
