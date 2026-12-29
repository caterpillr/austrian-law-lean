import AustrianLawLean.MilStG.Strafrahmen

/-!
# Fragen: Militärstrafgesetz 1970 (Einberufung, Abwesenheit, Desertion, Verurteilung)

Beispielfragen an das Modul `MilStG.Strafrahmen` (Fassung am 30. Dezember 2026). Die Antworten gelten im Modell (Einberufung zugestellt, Vorsatz, Dauer der Einberufung 180 Tage): Eine Tat oder
Verurteilung vor dem 1. Jänner 2008 ist offen, und die Fristen (sechs Wochen des § 9 Abs 2) sind als Tatsachen eingegeben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeerStrafrecht

open AustrianLawLean.MilStG.Strafrahmen
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie sind im Grundwehrdienst in Österreich und bleiben 31 Tage einer Einberufung fern, ohne dass Sie einen Grund haben, der
    die Einberufung aufhebt. Kann Ihnen eine Freiheitsstrafe von bis zu einem Jahr drohen? (§ 7 Abs 2 MilStG, Tat am 1. März 2026)
    **Antwort:** Ja. Nach § 7 Abs 2 MilStG beträgt die Strafe bis zu einem Jahr, wenn Sie länger als 30 Tage nicht Folge leisten.
    Bei 30 Tagen bleibt es bei bis zu drei Monaten (§ 7 Abs 1). -/
theorem frage_einberufung_31_tage :
    einberufungRahmen ⟨2026, 3, 1⟩ .grundwehr 31 180 true true = .bisZu 12 ∧
      einberufungRahmen ⟨2026, 3, 1⟩ .grundwehr 30 180 true true = .bisZu 3 := by
  decide

/-- **Frage:** Sie verlassen Ihre Truppe in Österreich ohne Erlaubnis. Wie lange muss die Abwesenheit dauern, damit Ihnen nach § 8 MilStG
    eine Freiheitsstrafe droht, und wie hoch ist sie bei mehr als 24 Stunden?
    **Antwort:** Erst nach mehr als 24 Stunden. Bis 24 Stunden erfasst § 8 die Tat nicht; ab 25 Stunden drohen bis zu sechs Monate,
    ab 193 Stunden (mehr als acht Tage) bis zu einem Jahr. Ein Tag wird hier mit 24 Stunden gerechnet. -/
theorem frage_abwesenheit_stunden :
    abwesenheitRahmen ⟨2026, 3, 1⟩ true 24 = .keinTatbestand ∧
      abwesenheitRahmen ⟨2026, 3, 1⟩ true 25 = .bisZu 6 ∧
      abwesenheitRahmen ⟨2026, 3, 1⟩ true 193 = .bisZu 12 := by
  decide

/-- **Frage:** Sie sind in Österreich zum ersten Mal ohne Einsatzbezug desertiert und stellen sich nach fünf Wochen freiwillig, bereit, Ihre Dienstpflicht
    zu erfüllen. Gilt für Sie der Strafrahmen der Desertion von sechs Monaten bis zu fünf Jahren (§ 9 Abs 1 MilStG)?
    **Antwort:** Nein. Nach § 9 Abs 2 MilStG werden Sie wegen unerlaubter Abwesenheit nach § 8 bestraft, nicht nach dem Rahmen
    des Abs 1. Die Strafe richtet sich dann nach der Dauer der Abwesenheit (§ 8). -/
theorem frage_desertion_privileg :
    desertionRahmen ⟨2026, 3, 1⟩ true true true true true = .nachParagraph8 ∧
      desertionRahmen ⟨2026, 3, 1⟩ true true true true false = .vonBis 6 60 := by
  decide

/-- **Frage:** Sie sind Offizier im Bundesheer und werden in Österreich wegen einer vorsätzlichen Tat zu zwölf Monaten Freiheitsstrafe
    bedingt verurteilt. Verlieren Sie dadurch kraft Gesetzes Ihr Dienstverhältnis zum Bund (§ 6 Abs 1 Z 1 MilStG)?
    **Antwort:** Nein. § 6 Abs 1 verlangt für die Wirkungen mehr als zwölf Monate Freiheitsstrafe, auch bedingt. Bei dreizehn Monaten
    bedingt ist es Ja; bei einer unbedingten Strafe genügt schon mehr als sechs Monate. -/
theorem frage_verurteilung_zwoelf_bedingt :
    (wirkungen true true ⟨⟨2026, 3, 1⟩, true, 12, false, false⟩).entlassung = Grundlagen.Wertung.Wertung.nein ∧
      (wirkungen true true ⟨⟨2026, 3, 1⟩, true, 13, false, false⟩).entlassung = Grundlagen.Wertung.Wertung.ja := by
  decide

end AustrianLawLean.Fragen.HeerStrafrecht
