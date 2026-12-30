import AustrianLawLean.MilStG.Strafrahmen

/-!
# Fragen: Militärstrafgesetz 1970 (Einberufung, Abwesenheit, Desertion, Verurteilung)

Beispielfragen an das Modul `MilStG.Strafrahmen` (Fassung am 30. Dezember 2026). Die Antworten gelten im Modell (Täter ab 21 Jahren, Einberufung wirksam, Vorsatz, Dauer der Einberufung 180 Tage): Eine Tat oder
Verurteilung vor dem 1. Jänner 2008 ist offen, und die Fristen (sechs Wochen des § 9 Abs 2) sind als Tatsachen eingegeben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeerStrafrecht

open AustrianLawLean.MilStG.Strafrahmen
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie sind in Österreich zum Grundwehrdienst einberufen, mindestens 21 Jahre alt und folgen der Einberufung vorsätzlich 31 Tage
    lang nicht. Kann Ihnen eine Freiheitsstrafe von bis zu einem Jahr drohen?
    **Antwort:** Ja. Wer länger als 30 Tage nicht Folge leistet, dem drohen bis zu ein Jahr; bei 30 Tagen bleibt es bei bis zu drei
    Monaten (§ 7 Abs 1 und 2 MilStG). -/
theorem frage_einberufung_31_tage :
    einberufungRahmen ⟨2026, 3, 1⟩ .grundwehr 31 180 true true false = .bisZu 12 ∧
      einberufungRahmen ⟨2026, 3, 1⟩ .grundwehr 30 180 true true false = .bisZu 3 := by
  decide

/-- **Frage:** Sie sind mindestens 21 Jahre alt und verlassen in Österreich vorsätzlich ohne Erlaubnis Ihre Truppe. Droht Ihnen schon nach 24 Stunden
    eine Freiheitsstrafe?
    **Antwort:** Nein, erst wenn Sie länger als 24 Stunden fernbleiben: dann bis zu sechs Monate, bei mehr als acht Tagen bis zu einem
    Jahr (§ 8 MilStG). -/
theorem frage_abwesenheit_stunden :
    abwesenheitRahmen ⟨2026, 3, 1⟩ true true false 24 = .keinTatbestand ∧
      abwesenheitRahmen ⟨2026, 3, 1⟩ true true false 25 = .bisZu 6 ∧
      abwesenheitRahmen ⟨2026, 3, 1⟩ true true false 193 = .bisZu 12 := by
  decide

/-- **Frage:** Sie sind mindestens 21 Jahre alt, in Österreich zum ersten Mal ohne Einsatzbezug desertiert und stellen sich nach fünf Wochen freiwillig, bereit, Ihre Dienstpflicht
    zu erfüllen. Gilt für Sie der Strafrahmen der Desertion von sechs Monaten bis zu fünf Jahren (§ 9 Abs 1 MilStG)?
    **Antwort:** Nein. Nach § 9 Abs 2 MilStG werden Sie wegen unerlaubter Abwesenheit nach § 8 bestraft, nicht nach dem Rahmen
    des Abs 1. Die Strafe richtet sich dann nach der Dauer der Abwesenheit (§ 8). -/
theorem frage_desertion_privileg :
    desertionRahmen ⟨2026, 3, 1⟩ true true true true true true false = .nachParagraph8 ∧
      desertionRahmen ⟨2026, 3, 1⟩ true true true true true false false = .vonBis 6 60 := by
  decide

/-- **Frage:** Sie sind mindestens 21 Jahre alt, Offizier im Bundesheer und werden in Österreich wegen einer vorsätzlichen Tat zu zwölf Monaten Freiheitsstrafe
    bedingt verurteilt. Verlieren Sie dadurch kraft Gesetzes Ihr Dienstverhältnis zum Bund (§ 6 Abs 1 Z 1 MilStG)?
    **Antwort:** Nein. § 6 Abs 1 verlangt für die Wirkungen mehr als zwölf Monate Freiheitsstrafe, auch bedingt. Bei dreizehn Monaten
    bedingt ist es Ja; bei einer unbedingten Strafe genügt schon mehr als sechs Monate. Sieht das Gericht die
    Rechtsfolgen bedingt nach (§ 44 Abs 2 StGB), treten sie vorerst nicht ein. -/
theorem frage_verurteilung_zwoelf_bedingt :
    (wirkungen true true ⟨⟨2026, 3, 1⟩, true, 12, false, false, false, false, false⟩).entlassung = Grundlagen.Wertung.Wertung.nein ∧
      (wirkungen true true ⟨⟨2026, 3, 1⟩, true, 13, false, false, false, false, false⟩).entlassung = Grundlagen.Wertung.Wertung.ja := by
  decide

end AustrianLawLean.Fragen.HeerStrafrecht
