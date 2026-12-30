import AustrianLawLean.SbgLehrerPVWO.Wahl

/-!
# Fragen: Salzburger Landeslehrer-Personalvertretungswahl

Beispielfragen an das Modul `SbgLehrerPVWO.Wahl` (Wahlausschuss, Monatsfrist, Wahlzahl, Fristende). Die Antworten gelten im Modell: Sie beziehen sich
nur auf die Verordnung in der Fassung vom 30. Dezember 2026 und lassen das Bundes-Personalvertretungsgesetz aus. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgLehrerPVWO

open AustrianLawLean.SbgLehrerPVWO.Wahl
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Zu meiner Dienststelle im Sinn der Personalvertretung gehören in Salzburg 350 Landeslehrerinnen und Landeslehrer. Wie viele Mitglieder hat der Wahlausschuss
für die Wahl der Personalvertretung?
**Antwort:** Fünf Mitglieder, weil die Dienststelle mehr als 300 bis 1 000 Landeslehrer hat (§ 2 der Wahlordnung). -/
theorem frage_wahlausschuss_350 : wahlausschussGroesse ⟨2026, 12, 30⟩ 350 = some 5 := by
  decide

/-- **Frage:** Ich habe am 1. März 2026 an einer Salzburger Schule zu unterrichten begonnen. Darf ich bei einer Wahl mitstimmen, die am 31. März
2026 ausgeschrieben wird?
**Antwort:** Nein, nach der Monatsfrist des § 8 Abs 1 der Wahlordnung noch nicht: Ein Landeslehrer muss am Tag der Ausschreibung schon einen Monat im
Dienststand sein. Ob Sie sonst wahlberechtigt sind, richtet sich nach § 15 des Bundes-Personalvertretungsgesetzes und ist hier nicht geprüft. -/
theorem frage_monatsfrist_maerz : monatsfristErfuellt ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide

set_option maxRecDepth 100000 in
/-- **Frage:** Bei einer Wahl der Salzburger Lehrer-Personalvertretung fällt der letzte Tag einer Frist auf den Karfreitag 2027, den 26. März. Endet sie schon an diesem Tag?
**Antwort:** Nein. Der Karfreitag gilt nach § 45 Abs 4 der Wahlordnung wie ein Sonntag: Die Frist endet am nächsten Arbeitstag, am Dienstag,
30. März 2027 (Ostermontag ist Feiertag). -/
theorem frage_frist_karfreitag : fristende ⟨2027, 3, 26⟩ = some ⟨2027, 3, 30⟩ := by
  decide

/-- **Frage:** Bei einer Wahl der Salzburger Lehrer-Personalvertretung sind drei Sitze zu vergeben. Liste A hat 400 Stimmen, die Listen B und C je 200.
Wer bekommt die Sitze?
**Antwort:** Das ist offen, soweit es um zwei der drei Sitze geht: Sicher ist nur ein Sitz für Liste A. Um die beiden anderen gibt es drei gleich
gute Ansprüche (je 200, auch den zweiten von Liste A), darüber entscheidet das Los (§ 25 Abs 1 lit c der Wahlordnung). -/
theorem sbg_frage_gleichstand : anzahlQuotienten [400, 200, 200] 3 200 1 false = 4 ∧ anzahlQuotienten [400, 200, 200] 3 200 1 true = 1 := by
  decide

end AustrianLawLean.Fragen.SbgLehrerPVWO
