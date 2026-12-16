import AustrianLawLean.TEG.VerschollenheitAllaussagen

/-!
# Fragen: Fristen der Todeserklärung für alle Fälle

Beispielfragen an `TEG/VerschollenheitAllaussagen.lean`. Die Antworten gelten im Modell (Lesarten der Fristrechnung im
Dateikopf von `TEG/Verschollenheit.lean`). Neben der Frist verlangt jede Todeserklärung, dass der Mensch verschollen ist
(§ 1 TEG); das entscheidet das Gericht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verschollenheitsfristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.TEG.Verschollenheit
open AustrianLawLean.TEG.VerschollenheitAllaussagen

/-- **Frage:** Eine Frau, geboren 1990, hat sich 2010 zuletzt gemeldet. Kann sie im Jahr 2015, also fünf Jahre danach,
    nach der allgemeinen Regel für tot erklärt werden? **Antwort:** Nein, in keinem Fall. Nach § 3 Abs 1 TEG müssen
    mindestens fünf volle Jahre seit dem Ende des Jahres der letzten Nachricht verstrichen sein, und fünf gelten nur für
    jemanden, der am Tag der Todeserklärung 80 wäre; für alle anderen zehn. Im Jahr 2015 gilt das für jeden
    Verschollenen (`frist3_nie_vor_sechs_jahren`); ab 2021 ist sie hier sicher abgelaufen
    (`frist3_spaetestens_nach_elf_jahren`). -/
theorem frage_fuenf_jahre_nie :
    frist3 ⟨1990, 3, 12⟩ 2010 ⟨2015, 12, 31⟩ = false ∧ frist3 ⟨1990, 3, 12⟩ 2010 ⟨2021, 1, 1⟩ = true :=
  ⟨frist3_nie_vor_sechs_jahren _ _ _ (by decide), frist3_spaetestens_nach_elf_jahren _ _ _ (by decide) (by decide)⟩

/-- **Frage:** Ein Soldat wurde am 3. Mai 2025 während des Krieges unter Umständen vermisst, die eine hohe
    Wahrscheinlichkeit seines Todes begründen; der Krieg endete 2025. Ab wann ist die Frist des § 4 TEG abgelaufen?
    **Antwort:** Nein, kein Nachteil gegenüber dem Kriegsende als Beginn: Weil Abs 2 gilt (hohe Wahrscheinlichkeit
    des Todes, Wertung des Gerichts), beginnt die Jahresfrist mit dem Vermisstwerden und ist am 4. Mai 2026 abgelaufen,
    statt erst am 1. Jänner 2027 nach Abs 1. Wurde er während des Krieges vermisst, ist der Rechenwert des Abs 2 an jedem
    Tag abgelaufen, an dem der des Abs 1 es ist (`frist4_abs2_nie_spaeter`, hier an einem Tag gezeigt). Ohne die hohe
    Wahrscheinlichkeit gilt nur Abs 1. -/
theorem frage_soldat_vermisst :
    frist4Abs2 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2026, 5, 4⟩ = true ∧ frist4Abs1 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2026, 5, 4⟩ = false := by
  decide

/-- **Frage:** Bei einem Schiffsunglück ist der Untergang nicht feststellbar; das Gericht hat den Vorlauf von einem Jahr
    auf drei Monate verkürzt. Kann die Todeserklärung dadurch später möglich werden als beim vollen Jahr? **Antwort:**
    Nein. Für jeden zulässigen Vorlauf (drei bis zwölf Monate) endet die Frist nie später als mit dem vollen Jahr
    (`frist5_kuerzerer_vorlauf_als_zwoelf`). Letzter intakter Tag 10. 1. 2025: mit drei Monaten Vorlauf ist die Frist am
    11. 10. 2025 abgelaufen, mit zwölf erst am 11. 7. 2026. -/
theorem frage_vorlauf_verkuerzt :
    frist5 ⟨none, ⟨2025, 1, 10⟩, 3, ⟨2025, 1, 20⟩⟩ ⟨2025, 10, 11⟩ = true ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 12, ⟨2025, 1, 20⟩⟩ ⟨2025, 10, 11⟩ = false ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 12, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 11⟩ = true ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 3, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 11⟩ = true := by
  decide

end AustrianLawLean.Fragen.Verschollenheitsfristen
