import AustrianLawLean.SbgLehrerPVWO.Wahl

/-!
# Fragen: Salzburger Landeslehrer-Personalvertretungswahl

Beispielfragen an das Modul `SbgLehrerPVWO.Wahl` (Wahlausschuss, Monatsfrist, Wahlzahl, Fristende). Die Antworten gelten im Modell: Sie beziehen sich
nur auf die Verordnung in der Fassung vom 30. Dezember 2026 und lassen das Bundes-Personalvertretungsgesetz aus. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgLehrerPVWO

open AustrianLawLean.SbgLehrerPVWO.Wahl
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich unterrichte in Salzburg an einer Landesschule mit 350 Landeslehrerinnen und Landeslehrern. Wie viele Mitglieder hat der Wahlausschuss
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
/-- **Frage:** In Salzburg fällt die letzte Frist auf den Karfreitag 2027, den 26. März. Ist sie an diesem Tag schon vorbei?
**Antwort:** Nein. Der Karfreitag gilt nach § 45 Abs 4 der Wahlordnung wie ein Sonntag: Die Frist endet am nächsten Arbeitstag, am Dienstag,
30. März 2027 (Ostermontag ist Feiertag). -/
theorem frage_frist_karfreitag : fristende ⟨2027, 3, 26⟩ = some ⟨2027, 3, 30⟩ := by
  decide

/-- **Frage:** Bei einer Wahl zur Salzburger Lehrer-Personalvertretung haben zwei Listen gleich viele Stimmen bekommen, und nur ein Sitz ist noch frei. Wer bekommt ihn?
**Antwort:** Das Los entscheidet (§ 25 Abs 1 lit c der Wahlordnung). Das Modell zeigt, dass es in so einem Fall mehr Mandate als Sitze gibt
(`gleichstand_beispiel`); wie das Los gezogen wird, regelt der Text nicht und das Modell auch nicht. -/
theorem sbg_frage_gleichstand : istWahlzahl [400, 200, 200] 3 200 1 = true ∧
    mandate 400 200 1 + mandate 200 200 1 + mandate 200 200 1 = 4 := by
  decide

end AustrianLawLean.Fragen.SbgLehrerPVWO
