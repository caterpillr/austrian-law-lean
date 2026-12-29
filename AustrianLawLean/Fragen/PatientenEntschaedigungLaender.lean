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

/-- **Frage (Steiermark):** Sie erkannten den Schaden nach einer Operation am 15. Juni 2023 und haben weder geklagt noch die
Schlichtungsstelle angerufen. Können Sie den Antrag bei der Patienten-Entschädigungskommission noch am 16. Juni 2026 einbringen?
**Antwort:** Nein. Die Frist endet drei Jahre nach dem Kenntnistag, am Montag, 15. Juni 2026 (§ 5 Abs 1); an diesem Tag wäre der
Antrag noch rechtzeitig. Die Nachfrist des § 5 Abs 2 setzt eine abschließende Entscheidung voraus. -/
theorem frage_stmk_antragsfrist :
    StmkPatEG.Entschaedigung.antragRechtzeitig ⟨2026, 12, 29⟩ ⟨2023, 6, 15⟩ none ⟨2026, 6, 15⟩ .nein = .ja ∧
      StmkPatEG.Entschaedigung.antragRechtzeitig ⟨2026, 12, 29⟩ ⟨2023, 6, 15⟩ none ⟨2026, 6, 16⟩ .nein = .nein := by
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

/-- **Frage (Salzburg):** Ihr Schaden wurde am 15. Juni 2020 bekannt. Ein Zivilverfahren zum selben Schadensfall lief vom
1. Jänner 2021 bis zum 1. Jänner 2022. Ist der Antrag am 13. Juni 2024 noch rechtzeitig?
**Antwort:** Ja. Die Zeit des Verfahrens zählt nicht in die Frist von drei Jahren (§ 3 Abs 2 Z 2; Lesart in ganzen Tagen). Ohne
Verfahren wäre die Frist schon am 15. Juni 2023 abgelaufen: Der Antrag wäre dann nicht rechtzeitig. -/
theorem frage_sbg_hemmung :
    SbgPatEG.Entschaedigung.fristZ2 ⟨2026, 12, 29⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 13⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) = .ja ∧
      SbgPatEG.Entschaedigung.fristZ2 ⟨2026, 12, 29⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 16⟩ none = .nein := by
  decide +kernel

/-- **Frage (Tirol):** Ein Schaden in einer Tiroler Fondskrankenanstalt ist am 31. Dezember 2000 eingetreten. Kann der Fonds ihn entschädigen?
**Antwort:** Nein. Nur Schäden, die nach dem 31. Dezember 2000 eingetreten sind, können entschädigt werden (§ 17 Abs 2). -/
theorem frage_tir_stichtag :
    TirPatEG.Entschaedigung.schadenNachStichtag ⟨2026, 12, 29⟩ ⟨2000, 12, 31⟩ = .nein ∧
      TirPatEG.Entschaedigung.schadenNachStichtag ⟨2026, 12, 29⟩ ⟨2001, 1, 1⟩ = .ja := by
  decide +kernel

/-- **Frage (Tirol):** Die Behandlung war in einer Tiroler Fondskrankenanstalt, die Haftung des Rechtsträgers ist eindeutig gegeben,
es war keine seltene Komplikation. Fällt der Fall in die Aufgabe des Fonds?
**Antwort:** Nein. Der Fonds ist zuständig, wenn der Schaden durch die Behandlung entstand und die Haftung nicht eindeutig ist, oder wenn die Haftung nicht gegeben ist, eine seltene, schwerwiegende Komplikation vorliegt und daraus ein erheblicher Schaden folgt (§ 2 Abs 1). -/
theorem frage_tir_aufgabe :
    TirPatEG.Entschaedigung.voraussetzung ⟨2026, 12, 29⟩ true .ja .nein .nein .nein = .nein := by
  decide +kernel

/-- **Frage (Tirol):** Der Vorsitz der Entschädigungskommission leitet einen dringenden Antrag den zwei übrigen Mitgliedern zu.
Eines stimmt schriftlich und rechtzeitig zu, eines schweigt. Ist der Antrag angenommen?
**Antwort:** Nein, wenn der Vorsitz nicht zustimmt: Schweigen gilt als Ablehnung (§ 9 Abs 4). Stimmt er zu, ist es offen, weil
der Text nicht sagt, ob seine Stimme im Umlauf zählt. -/
theorem frage_tir_umlauf :
    let stimmen : List TirPatEG.Entschaedigung.Stimme := [⟨true, some ⟨2026, 12, 3⟩, true⟩, ⟨false, none, false⟩]
    TirPatEG.Entschaedigung.umlaufAngenommen ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ .ja .nein stimmen = .nein
    ∧ TirPatEG.Entschaedigung.umlaufAngenommen ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ .ja .ja stimmen = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.PatientenEntschaedigungLaender
