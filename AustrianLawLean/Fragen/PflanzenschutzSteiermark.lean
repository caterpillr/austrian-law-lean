import AustrianLawLean.StmkPSMG.Bescheinigung
import AustrianLawLean.StmkPSMG.Aufbrauchsfrist
import AustrianLawLean.StmkPSMG.Aufzeichnungen
import AustrianLawLean.StmkPSMG.Geraete

/-!
# Fragen: Pflanzenschutzmittel in der Steiermark (Bescheinigung, Aufzeichnungen, Geräte, alte Mittel)

Beispielfragen zum Steiermärkischen Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer 20000061) in der Fassung, die das Modell nennt.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflanzenschutzSteiermark

open AustrianLawLean.StmkPSMG
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind beruflich in der Steiermark tätig und haben Ihr Spritzgerät zuletzt am 30. Dezember 2023 überprüfen lassen.
    Reicht diese Überprüfung noch am 31. Dezember 2026?
    **Antwort:** Nein. Seit 2021 dürfen zwischen zwei Überprüfungen höchstens drei Jahre liegen, die Frist endete am 30. Dezember 2026.
    Anderes gilt nur, wenn eine Verordnung der Landesregierung das Gerät davon ausnimmt (§ 5 Abs 1 und 2 Stmk. PSMG 2012). -/
theorem frage_stmk_geraet_drei_jahre :
    (⟨.inGebrauch2012, some ⟨2023, 12, 30⟩, .nein, .nein⟩ : Geraete.Geraet).ordnungsgemaess ⟨2026, 12, 31⟩ = .nein := by decide +kernel

/-- **Frage:** Sie haben in der Steiermark am Dienstag, dem 16. Juni 2026, beruflich gespritzt und tragen die Verwendung erst am
    19. Juni ein. Ist das rechtzeitig?
    **Antwort:** Nein. Die Aufzeichnung muss innerhalb von zwei Tagen nach der Verwendung gemacht werden, hier bis 18. Juni
    (§ 3 Abs 8 Stmk. PSMG 2012). -/
theorem frage_stmk_aufzeichnung_zwei_tage :
    Aufzeichnungen.aufgezeichnetRechtzeitig ⟨2026, 6, 16⟩ ⟨2026, 6, 19⟩ = .nein := by decide +kernel

/-- **Frage:** Sie haben in der Steiermark im Herbst 2026 beruflich gespritzt und die Verwendung auf Papier festgehalten. Müssen Sie
    diese Aufzeichnung noch in das elektronische Format übertragen?
    **Antwort:** Nein. Für Verwendungen im Jahr 2026 entfällt die Umwandlung; aufbewahren müssen Sie die Aufzeichnung trotzdem
    mindestens drei Jahre (§ 3 Abs 8 und § 22b Abs 1 Stmk. PSMG 2012). -/
theorem frage_stmk_papier_2026 :
    Aufzeichnungen.umgewandeltRechtzeitig false ⟨2026, 9, 17⟩ ⟨2028, 1, 1⟩ = .ja ∧
    Aufzeichnungen.aufzubewahren ⟨2026, 9, 17⟩ ⟨2028, 1, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Sie sind in der Steiermark in den letzten fünf Jahren zweimal wegen Übertretungen der Pflanzenschutzvorschriften
    bestraft worden. Bekommen Sie noch eine Ausbildungsbescheinigung?
    **Antwort:** Nein. Wer mehr als einmal bestraft wurde, gilt nicht als verlässlich. Eine einzige Verwaltungsstrafe schadet nicht, eine einschlägige Verurteilung durch ein
    Strafgericht dagegen schon
    (§ 6 Abs 1 und 7 Stmk. PSMG 2012). -/
theorem frage_stmk_zwei_strafen :
    Bescheinigung.verlaesslich ⟨[], [⟨2023, 5, 2⟩, ⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 30⟩ = .nein ∧
    Bescheinigung.verlaesslich ⟨[], [⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 30⟩ = .ja := by decide

/-- **Frage:** Ihre steirische Ausbildungsbescheinigung läuft am 15. Juni 2027 ab. Können Sie die Verlängerung noch nach diesem Tag
    beantragen?
    **Antwort:** Nein. Der Antrag muss vor Ablauf der Gültigkeit und frühestens zwei Jahre davor gestellt werden, mit dem Nachweis
    eines Fortbildungskurses aus der Gültigkeitsdauer (§ 6 Abs 9 Stmk. PSMG 2012). -/
theorem frage_stmk_verlaengerung_zu_spaet :
    ({ Bescheinigung.musterVerlaengerung with antragstag := ⟨2027, 6, 16⟩ } : Bescheinigung.Verlaengerung).ergebnis = .nein := by
  decide

/-- **Frage:** In Ihrem steirischen Betrieb steht noch ein Pflanzenschutzmittel, dessen Aufbrauchsfrist abgelaufen ist. Dürfen Sie
    es dort lagern, wenn Sie es nicht mehr verwenden?
    **Antwort:** Nein. Nach Ablauf der Aufbrauchsfrist darf es im Betrieb auch nicht gelagert werden (§ 3 Abs 6 Stmk. PSMG 2012). -/
theorem frage_stmk_lagern_nach_aufbrauchsfrist :
    Aufbrauchsfrist.musterMittel.lagern true ⟨2027, 2, 2⟩ = .unzulaessig := by decide +kernel

end AustrianLawLean.Fragen.PflanzenschutzSteiermark
