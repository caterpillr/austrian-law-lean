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

/-- **Frage:** Sie verwenden beruflich in der Steiermark eine Feldspritze. Die Überprüfung war am 30. April 2024 fällig, Sie haben
sie am 30. Dezember 2023 machen lassen. Bis wann muss die nächste sein?
**Antwort:** Bis 30. April 2027, denn wer höchstens vier Monate vor dem Termin prüfen lässt, behält den Termin. Haben Sie früher
geprüft, zählen drei Jahre ab dem Prüftag (29. Dezember 2023: bis 29. Dezember 2026). Nicht prüfen müssen Sie Sprühflaschen,
Druckspeicherspritzen, Rückenspritzen und privat genutzte Geräte. Versäumen Sie die Frist, droht eine Verwaltungsstrafe; gehen Sie
zu einer anerkannten Werkstätte (§ 5 Abs 1 Stmk. PSMG 2012, §§ 2 und 3 Stmk. Pflanzenschutzgeräte-Überprüfungsverordnung). -/
theorem frage_stmk_geraet_drei_jahre :
    (⟨.inGebrauch2012, some ⟨⟨2023, 12, 30⟩, .faellig ⟨2024, 4, 30⟩⟩, .anderes, true⟩ : Geraete.Geraet).ordnungsgemaess
      ⟨2027, 4, 30⟩ = .ja ∧
    (⟨.inGebrauch2012, some ⟨⟨2023, 12, 30⟩, .faellig ⟨2024, 4, 30⟩⟩, .anderes, true⟩ : Geraete.Geraet).ordnungsgemaess
      ⟨2027, 5, 3⟩ = .nein ∧
    (⟨.inGebrauch2012, some ⟨⟨2023, 12, 29⟩, .faellig ⟨2024, 4, 30⟩⟩, .anderes, true⟩ : Geraete.Geraet).ordnungsgemaess
      ⟨2026, 12, 29⟩ = .ja ∧
    (⟨.inGebrauch2012, some ⟨⟨2023, 12, 29⟩, .faellig ⟨2024, 4, 30⟩⟩, .anderes, true⟩ : Geraete.Geraet).ordnungsgemaess
      ⟨2026, 12, 30⟩ = .nein ∧
    (⟨.inGebrauch2012, none, .rueckenspritzeHand, true⟩ : Geraete.Geraet).ordnungsgemaess ⟨2026, 12, 31⟩ = .ja ∧
    (⟨.inGebrauch2012, none, .anderes, false⟩ : Geraete.Geraet).ordnungsgemaess ⟨2026, 12, 31⟩ = .ja := by decide +kernel

/-- **Frage:** Sie haben in der Steiermark am Dienstag, dem 16. Juni 2026, beruflich gespritzt und tragen die Verwendung erst am
    19. Juni ein. Ist das rechtzeitig?
    **Antwort:** Nein. Die Aufzeichnung muss innerhalb von zwei Tagen nach der Verwendung gemacht werden, hier bis 18. Juni.
    Versäumen Sie das, droht eine Verwaltungsstrafe bis 3 500 Euro, im Wiederholungsfall bis 7 000 Euro. Tragen Sie Verwendungen am
    besten gleich ein (§ 3 Abs 8 und § 20 Abs 1 Z 8 Stmk. PSMG 2012). -/
theorem frage_stmk_aufzeichnung_zwei_tage :
    Aufzeichnungen.aufgezeichnetRechtzeitig ⟨2026, 6, 16⟩ ⟨2026, 6, 19⟩ = .nein ∧
    Strafen.hoechstbetrag .z8 false = 350000 ∧ Strafen.hoechstbetrag .z8 true = 700000 := by decide +kernel

/-- **Frage:** Sie haben in der Steiermark im Herbst 2026 beruflich gespritzt und die Verwendung auf Papier festgehalten. Müssen Sie
    diese Aufzeichnung noch in das elektronische Format übertragen?
    **Antwort:** Nein. Für Verwendungen im Jahr 2026 entfällt die Umwandlung. Bewahren Sie die Aufzeichnung trotzdem bis zum
    dritten Jahrestag der Verwendung auf (§ 3 Abs 8 und § 22b Abs 1 Stmk. PSMG 2012). -/
theorem frage_stmk_papier_2026 :
    Aufzeichnungen.umgewandeltRechtzeitig false ⟨2026, 9, 17⟩ ⟨2028, 1, 1⟩ = .ja ∧
    Aufzeichnungen.aufzubewahren ⟨2026, 9, 17⟩ ⟨2028, 1, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Sie sind in der Steiermark in den letzten fünf Jahren zweimal wegen Übertretungen der Pflanzenschutzvorschriften
    bestraft worden. Bekommen Sie noch eine Ausbildungsbescheinigung?
    **Antwort:** Nein. Wer mehr als einmal bestraft wurde, gilt nicht als verlässlich. Eine einzige Verwaltungsstrafe schadet
    nicht, eine einschlägige Verurteilung durch ein Strafgericht dagegen schon. Prüfen Sie die Daten Ihrer Strafen (§ 6 Abs 1 und 7
    Stmk. PSMG 2012). -/
theorem frage_stmk_zwei_strafen :
    Bescheinigung.verlaesslich ⟨[], [⟨2023, 5, 2⟩, ⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 30⟩ = .nein ∧
    Bescheinigung.verlaesslich ⟨[], [⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 30⟩ = .ja := by decide

/-- **Frage:** Ihre steirische Ausbildungsbescheinigung läuft am 15. Juni 2027 ab. Können Sie die Verlängerung noch nach diesem Tag
    beantragen?
    **Antwort:** Nein. Der Antrag muss vor Ablauf der Gültigkeit und frühestens zwei Jahre davor gestellt werden, mit dem Nachweis
    eines Fortbildungskurses aus der Gültigkeitsdauer. Ist die Frist vorbei, stellen Sie einen neuen Antrag auf Ausstellung; die
    Voraussetzungen werden dann neu geprüft (§ 6 Abs 1 und 9 Stmk. PSMG 2012). -/
theorem frage_stmk_verlaengerung_zu_spaet :
    ({ Bescheinigung.musterVerlaengerung with antragstag := ⟨2027, 6, 16⟩ } : Bescheinigung.Verlaengerung).ergebnis = .nein := by
  decide

/-- **Frage:** In Ihrem steirischen Betrieb steht noch ein Pflanzenschutzmittel, dessen Aufbrauchsfrist abgelaufen ist. Dürfen Sie
    es dort lagern, wenn Sie es nicht mehr verwenden?
    **Antwort:** Nein. Nach Ablauf der Aufbrauchsfrist darf es im Betrieb auch nicht gelagert werden, außer das
    Pflanzenschutzmittelgesetz 2011 sieht einen anderen letzten Tag vor. Sonst droht eine Verwaltungsstrafe bis 3 500 Euro, im
    Wiederholungsfall bis 7 000 Euro. Schaffen Sie das Mittel aus dem Betrieb (§ 3 Abs 5 und 6, § 20 Abs 1 Z 6 Stmk. PSMG 2012). -/
theorem frage_stmk_lagern_nach_aufbrauchsfrist :
    Aufbrauchsfrist.musterMittel.lagern true ⟨2027, 2, 2⟩ = .unzulaessig ∧
    ({ Aufbrauchsfrist.musterMittel with abweichung := .bis ⟨2027, 6, 30⟩ } : Aufbrauchsfrist.Mittel).lagern true ⟨2027, 2, 2⟩
      = .keinVerbotNachAbs6 ∧
    Strafen.hoechstbetrag .z6 false = 350000 ∧ Strafen.hoechstbetrag .z6 true = 700000 := by decide +kernel

end AustrianLawLean.Fragen.PflanzenschutzSteiermark
