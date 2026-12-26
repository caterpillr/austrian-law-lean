import AustrianLawLean.SchBG.Einkommen
import AustrianLawLean.SchBG.Unterrichtsmonate

/-!
# Fragen zur Schülerbeihilfe: Einkommen und Unterrichtsmonate (§§ 3 bis 6, 9, 23a SchBG)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchuelerbeihilfeEinkommen

open AustrianLawLean.SchBG.Einkommen AustrianLawLean.SchBG.Unterrichtsmonate

/-- **Frage:** Sie haben in Österreich im Sommer 2025 bei einem Ferialjob 4 000 Euro verdient. Zählt das bei Ihrer
    Schulbeihilfe im Schuljahr 2026/27 mit?
    **Antwort:** Nein. In Österreich bleiben bei Ferialarbeit bis zu 7 005 Euro im Jahr außer Betracht. Stipendien ohne
    Gegenleistung zählen dabei mit. -/
theorem schbg_frage_ferialjob : ausserBetracht 2026 ⟨true, 400000, 0, 0⟩ = some 400000
    ∧ ausserBetracht 2026 ⟨true, 500000, 300000, 0⟩ = some 700500 := by decide

/-- **Frage:** Ihr Sommerjob in Österreich lag überwiegend in den Sommerferien, aber drei Wochen davon außerhalb. Ist er
    noch Ferialarbeit für die Schulbeihilfe?
    **Antwort:** Nein. In Österreich dürfen höchstens zwei Wochen außerhalb der Sommerferien liegen. -/
theorem schbg_frage_ferialjob_zu_lang : istFerialarbeit false true 21 = false
    ∧ istFerialarbeit false true 14 = true := by decide

/-- **Frage:** Das Einkommen Ihres Vaters in Österreich sinkt heuer von 30 000 auf 24 000 Euro, voraussichtlich für 18
    Monate. Wird für Ihre Schulbeihilfe mit dem neuen Einkommen gerechnet?
    **Antwort:** Ja. In Österreich wird geschätzt, wenn das Einkommen um mindestens ein Zehntel und mindestens ein Jahr
    lang sinkt. Kommt der Rückgang nur von Sonderzahlungen, Zulagen oder der Saison, wird nicht geschätzt. -/
theorem schbg_frage_einkommen_gesunken : schaetzungPflicht 2026 3000000 2400000 18 .andere = some true
    ∧ schaetzungPflicht 2026 3000000 2400000 18 .zahlungen67und68 = some false
    ∧ schaetzungPflicht 2026 3000000 2400000 18 .saisonal = some false := by decide

/-- **Frage:** Sie verdienen in Österreich im Winter beim Skilift gut und im Sommer viel weniger. Wird deshalb Ihr
    Einkommen für die Schulbeihilfe geschätzt?
    **Antwort:** Nein. In Österreich führen saisonale Schwankungen nicht zu einer Schätzung. -/
theorem schbg_frage_saison : schaetzungPflicht 2026 1500000 500000 24 .saisonal = some false := by decide

/-- **Frage:** Sie bekommen in Österreich ein 13. und 14. Gehalt von zusammen 3 000 Euro. Zählt das bei Ihrer
    Schulbeihilfe als Einkommen?
    **Antwort:** Ja, bis auf 620 Euro. In Österreich zählen 620 Euro der Sonderzahlungen nicht als Einkommen. -/
theorem schbg_frage_sonderzahlungen : keineEinkuenfte 2026 300000 0 = some 62000 := by decide

/-- **Frage:** Ihre Eltern führen in Österreich eine pauschalierte Landwirtschaft ohne Veranlagung mit 20 000 Euro
    Einheitswert. Wird für Ihre Schulbeihilfe mehr Einkommen angerechnet als im Steuerrecht?
    **Antwort:** Ja. In Österreich kommen 4 000 Euro dazu, nämlich zweimal zehn Prozent des Einheitswerts. -/
theorem schbg_frage_pauschalierte_landwirtschaft :
    ausgleich 2026 true (.landForst 2000000 false) = some 400000 := by decide

/-- **Frage:** Ihre Schule in Österreich hat nur neun Monate Unterricht, jeden davon mindestens zur Hälfte. Bekommen Sie
    weniger Schulbeihilfe?
    **Antwort:** Ja. In Österreich gibt es dann neun Zehntel. Nicht gekürzt wird, wenn das Jahr nur wegen einer Matura,
    Abschlussprüfung oder Ferialpraxis kürzer ist. -/
theorem schbg_frage_neun_monate : zehntel 2026 (List.replicate 9 ⟨30, 30⟩) false = some 9
    ∧ zehntel 2026 (List.replicate 9 ⟨30, 30⟩) true = some 10 := by decide

/-- **Frage:** Ihr Unterricht in Österreich läuft von September bis Juni, im September aber nur eine Woche. Wird Ihre
    Schulbeihilfe gekürzt?
    **Antwort:** Nein. In Österreich kommt es nach dem Bundesverwaltungsgericht auf einen kurzen Monat nicht an, wenn in
    zehn Monaten unterrichtet wird. -/
theorem schbg_frage_kurzer_september :
    zehntel 2026 (⟨30, 7⟩ :: List.replicate 9 ⟨30, 30⟩) false = some 10 := by decide

end AustrianLawLean.Fragen.SchuelerbeihilfeEinkommen
