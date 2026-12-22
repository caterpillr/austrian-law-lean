import AustrianLawLean.EStG.LohnkontoEinbehaltungAllaussagen

/-!
# Fragen: Einbehaltung der Lohnsteuer, Abrechnung und Bezüge für das Vorjahr (§§ 77, 78 EStG 1988)

Beispielfragen an das Modul `EStG.LohnkontoEinbehaltungAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `EStG.LohnkontoEinbehaltung`; Fassung vom
15. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LohnkontoEinbehaltungAllaussagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.EStG.LohnkontoEinbehaltung

/-- **Frage:** Mein Arbeitgeber zahlt mir den Lohn im Lauf des Monats in ungefähren Teilbeträgen und rechnet erst im Folgemonat genau ab. Darf er die Lohnsteuer dann erst bei der Abrechnung
einbehalten, wenn er am 16. des Folgemonats abrechnet und der 15. ein Werktag ist?
**Antwort:** Nein. Die Abrechnung muss bis zum 15. Tag des folgenden Kalendermonats erfolgen (§ 78 Abs 2 Satz 2), am 15. genügt es, am 16. nicht; im Dezember ist es der 15. Jänner des Folgejahres.
Das Modell ist hier ohne Verschiebung gerechnet; nach § 108 Abs 3 BAO rückt ein Fristende an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember auf den nächsten anderen Tag. Ist der 15. ein solcher Tag (wie
der 15. 11. 2026, ein Sonntag), ist daher auch die Abrechnung am 16. noch rechtzeitig, obwohl `einbehaltungszeitpunkt` sie als zu spät ausgibt (`einbehaltungszeitpunkt_15_sonntag`). -/
theorem frage_abrechnung_am_16 :
    (∀ (j m : Nat), 1 ≤ m → m ≤ 12 →
      einbehaltungszeitpunkt j m true ⟨j + m / 12, m % 12 + 1, 15⟩ false = .beiLohnabrechnungErlaubt ∧
      einbehaltungszeitpunkt j m true ⟨j + m / 12, m % 12 + 1, 16⟩ false = .beiJederZahlung) ∧
    einbehaltungszeitpunkt 2026 12 true ⟨2027, 1, 15⟩ false = .beiLohnabrechnungErlaubt := by
  refine ⟨fun j m h1 h2 => ⟨?_, ?_⟩, by decide⟩
  · rw [einbehaltungszeitpunkt_15 j m _ (by simp <;> omega) (by simp <;> omega)]
    simp; omega
  · cases h : einbehaltungszeitpunkt j m true ⟨j + m / 12, m % 12 + 1, 16⟩ false with
    | beiJederZahlung => rfl
    | beiLohnabrechnungErlaubt =>
      have := (einbehaltungszeitpunkt_15 j m _ (by simp <;> omega) (by simp <;> omega)).1 h
      simp at this
      omega

/-- **Frage:** Mein Lohn besteht zum großen Teil aus einem geldwerten Vorteil, der Barlohn reicht nicht für die Lohnsteuer. Kann dann im Modell ein Teil der Lohnsteuer ungedeckt bleiben?
**Antwort:** Nein, im Modell nicht, aber nur unter der Annahme, dass der Arbeitgeber den fehlenden Teil zurückbehalten kann und das auch tut: § 78 Abs 4 Satz 2 ist eine Pflicht, keine Gewähr. Dass Barlohn,
Zahlung des Arbeitnehmers und Rückbehalt zusammen reichen, folgt aus der Definition des Rückbehalts als Rest (`lohnsteuer_gedeckt`, ausgewiesen).
Beispiel: Lohnsteuer 500 Euro, Barlohn 300 Euro, ohne Zahlung des Arbeitnehmers sind 200 Euro zurückzubehalten. Ob ein Sachbezug in diesem Wert zurückbehalten werden kann, ist nicht modelliert. -/
theorem frage_sachbezug_gedeckt :
    (∀ l b g : Nat, l ≤ b + g + zurueckzubehaltenCent (fehlbetragCent l b) g) ∧
    zurueckzubehaltenCent (fehlbetragCent 50000 30000) 0 = 20000 :=
  ⟨lohnsteuer_gedeckt, by decide⟩

/-- **Frage:** Ich bekomme am 20. Februar 2027 einen Bonus, der noch zum Jahr 2026 gehört. Wird er im Modell dem Dezember 2026 zugeordnet, wenn mein Arbeitgeber nicht aufrollt?
**Antwort:** Offen im Modell. § 77 Abs 5 regelt die Zuordnung nur für Bezüge, die bis zum 15. Februar ausgezahlt werden (Lesart: Satz 2 gilt nur im Rahmen des Satzes 1); für spätere Auszahlungen sagt § 77 Abs 5 nichts, andere Regeln (Zufluss, Abs 1) sind nicht modelliert, das Modell antwortet `nichtGeregelt`,
gleich ob aufgerollt wird oder nicht (`vorjahresbezug_nach_frist_unabhaengig`). Bis zum 15. Februar 2027 wäre es dagegen der Dezember 2026. -/
theorem frage_bonus_nach_15_februar :
    (vorjahresbezug 2026 ⟨2027, 2, 20⟩ true = .nichtGeregelt ∧ vorjahresbezug 2026 ⟨2027, 2, 20⟩ false = .nichtGeregelt) ∧
    vorjahresbezug 2026 ⟨2027, 2, 15⟩ false = .dezemberVorjahr := by
  decide

end AustrianLawLean.Fragen.LohnkontoEinbehaltungAllaussagen
