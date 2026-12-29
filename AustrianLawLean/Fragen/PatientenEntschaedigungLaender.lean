import AustrianLawLean.StmkPatEG.Entschaedigung
import AustrianLawLean.SbgPatEG.Entschaedigung
import AustrianLawLean.TirPatEG.Entschaedigung

/-!
# Fragen: Patientenentschädigung in der Steiermark, in Salzburg und in Tirol

Beispielfragen an die Module zu den Patientenentschädigungsgesetzen dreier Länder. Die Antworten gelten im Modell und für den
Stand der Texte vom 29. Dezember 2026 (geltende Fassungen, Stichtage wie in den Modulköpfen).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PatientenEntschaedigungLaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage (Steiermark):** Sie erkannten den Schaden nach einer Operation am 15. Juni 2023. Können Sie den Antrag bei der
Patienten-Entschädigungskommission noch am 16. Juni 2026 einbringen?
**Antwort:** Nein. Am 15. Juni 2026 (Montag) wäre er noch rechtzeitig, ja. Die Frist des § 5 Abs 1 endet drei Jahre nach dem Kenntnistag (Montag, 15. Juni 2026). -/
theorem frage_stmk_antragsfrist :
    StmkPatEG.Entschaedigung.antragAbs1 ⟨2026, 12, 29⟩ ⟨2023, 6, 15⟩ ⟨2026, 6, 15⟩ = .ja ∧
      StmkPatEG.Entschaedigung.antragAbs1 ⟨2026, 12, 29⟩ ⟨2023, 6, 15⟩ ⟨2026, 6, 16⟩ = .nein := by
  decide +kernel

/-- **Frage (Steiermark):** Der Schaden ist 50 000 Euro wert, und ein Härtefall liegt nicht vor. Kann die Kommission diesen Betrag zuerkennen?
**Antwort:** Nein. Die Obergrenze von 35 000 Euro gilt, und nur ein besonders gelagerter Härtefall erlaubt es, sie zu überschreiten (§ 3 Abs 2). -/
theorem frage_stmk_hoechstbetrag :
    StmkPatEG.Entschaedigung.hoechstbetragSteht ⟨2026, 12, 29⟩ 5000000 .nein = .nein ∧
      StmkPatEG.Entschaedigung.hoechstbetragSteht ⟨2026, 12, 29⟩ 3500000 .nein = .ja := by
  decide +kernel

/-- **Frage (Salzburg):** Während eines Zivilprozesses wegen desselben Schadens am 1. Juni 2021 stellen Sie einen Antrag auf
Entschädigung nach dem Salzburger Gesetz. Ist das zulässig?
**Antwort:** Nein. Solange das Zivilverfahren anhängig ist, können keine Begehren gestellt werden (§ 3 Abs 2 Z 1). Der Prozess lief vom 1. Jänner 2021 bis 1. Jänner 2022. -/
theorem frage_sbg_sperre :
    SbgPatEG.Entschaedigung.zivilverfahrenFrei ⟨2026, 12, 29⟩
      (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) ⟨2021, 6, 1⟩ = .nein := by
  decide +kernel

/-- **Frage (Salzburg):** Ihr Schaden wurde am 15. Juni 2020 bekannt. Ein Zivilverfahren lief 365 Tage. Können Sie den Antrag am
14. Juni 2024 noch stellen?
**Antwort:** Ja, mit dem Verfahren: die Zeit des Verfahrens wird nicht eingerechnet (§ 3 Abs 2 Z 2; Lesart in ganzen Tagen). Ohne Verfahren wäre die Frist schon am 15. Juni 2023 abgelaufen, der Antrag also nein. -/
theorem frage_sbg_hemmung :
    SbgPatEG.Entschaedigung.fristZ2 ⟨2026, 12, 29⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 14⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) = .ja ∧
      SbgPatEG.Entschaedigung.fristZ2 ⟨2026, 12, 29⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 14⟩ none = .nein := by
  decide +kernel

/-- **Frage (Tirol):** Ein Schaden in einer Tiroler Fondskrankenanstalt ist am 31. Dezember 2000 eingetreten. Kann der Fonds ihn entschädigen?
**Antwort:** Nein. Nur Schäden, die nach dem 31. Dezember 2000 eingetreten sind, können entschädigt werden (§ 17 Abs 2). -/
theorem frage_tir_stichtag :
    TirPatEG.Entschaedigung.schadenNachStichtag ⟨2026, 12, 29⟩ ⟨2000, 12, 31⟩ = .nein ∧
      TirPatEG.Entschaedigung.schadenNachStichtag ⟨2026, 12, 29⟩ ⟨2001, 1, 1⟩ = .ja := by
  decide +kernel

/-- **Frage (Tirol):** Die Behandlung war in einer Tiroler Fondskrankenanstalt, die Haftung des Rechtsträgers ist eindeutig gegeben,
es war keine seltene Komplikation. Fällt der Fall in die Aufgabe des Fonds?
**Antwort:** Nein. Der Fonds entschädigt, wenn die Haftung nicht eindeutig ist, oder wenn die Haftung nicht gegeben ist, eine seltene, schwerwiegende Komplikation vorliegt und daraus ein erheblicher Schaden folgt (§ 2 Abs 1). -/
theorem frage_tir_aufgabe :
    TirPatEG.Entschaedigung.voraussetzung ⟨2026, 12, 29⟩ true .nein .nein .nein = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.PatientenEntschaedigungLaender
