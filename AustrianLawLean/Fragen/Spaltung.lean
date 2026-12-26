import AustrianLawLean.SpaltG.Barabfindung
import AustrianLawLean.SpaltG.Beschluss
import AustrianLawLean.SpaltG.Eintragung
import AustrianLawLean.SpaltG.Glaeubiger
import AustrianLawLean.SpaltG.Aufnahme

/-!
# Fragen: Spaltung einer Gesellschaft

Beispielfragen an die Module zum Spaltungsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Spaltung

open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.ZPO.UebergangRegel (kt)

open AustrianLawLean.SpaltG.Eintragung in
/-- **Frage:** Mein Vermieter, eine GmbH, hat sich aufgespalten. Ich weiß nicht, wem das Haus jetzt gehört. Wohin zahle ich die Miete? **Antwort:** An jede der beteiligten Gesellschaften, solange Sie die Aufteilung nicht kennen
    (§ 14 Abs 4 SpaltG). Ihre Schuld ist damit getilgt. Auch eine Kündigung können Sie an jede schicken. Jede muss Ihnen auf Verlangen sagen, wem das Haus zugeordnet ist (§ 16 SpaltG). -/
theorem frage_spaltung_miete :
    wirksamGegenueber false .nein = .besteht ∧ wirksamGegenueber false .ja = .ausgeschlossen ∧ auskunft true .ja = .besteht := by
  decide

open AustrianLawLean.SpaltG.Glaeubiger in
/-- **Frage:** Eine Firma schuldet mir 50.000 Euro. Bei der Spaltung hat sie die Schuld einer neuen Gesellschaft gegeben, die kaum Geld hat. Haftet die alte noch? **Antwort:** Ja, aber nur bis zum Wert ihres Vermögens nach Abzug der Schulden
    (§ 15 Abs 1 SpaltG). Sind das 30.000 Euro, haftet sie mit 30.000 Euro, bleibt nichts übrig, mit nichts. Ist Ihr Geld gefährdet und noch nicht fällig, können Sie in sechs Monaten ab der Eintragung auf Sicherheit klagen.
    Dann haften alle unbeschränkt, bis Sie die Sicherheit haben oder den Prozess verlieren. -/
theorem frage_spaltung_alte_schuld :
    haftung ⟨false, 10000000, 7000000, 0⟩ 5000000 false false = 3000000 ∧ haftung ⟨false, 10000000, 7000000, 0⟩ 5000000 false true = 5000000 ∧ haftung ⟨false, 7000000, 7000000, 0⟩ 5000000 false false = 0 ∧
    sicherheit (argKalender .offen) (some (kt 2026 1 2)) (kt 2026 3 2) none (kt 2026 9 2) false .ja .nein = some .besteht ∧ sicherheit (argKalender .offen) (some (kt 2026 1 2)) (kt 2026 3 2) none (kt 2026 9 2) false .nein .nein = some .ausgeschlossen ∧
    sicherheit (argKalender .offen) (some (kt 2026 1 2)) (kt 2026 3 2) none (kt 2026 9 2) false .ja .ja = some .ausgeschlossen ∧
    unbeschraenkt (argKalender .offen) (some (kt 2026 1 2)) (kt 2026 3 2) none (kt 2026 9 2) none (kt 2026 9 2) = some .ja ∧ unbeschraenkt (argKalender .offen) (some (kt 2026 1 2)) (kt 2026 3 2) none (kt 2026 9 3) none (kt 2026 9 3) = some .nein ∧
    unbeschraenkt (argKalender .offen) (some (kt 2026 1 2)) (kt 2026 3 2) none (kt 2026 9 2) (some (kt 2026 12 1)) (kt 2026 12 1) = some .nein := by
  decide +kernel

open AustrianLawLean.SpaltG.Barabfindung in
/-- **Frage:** Unsere GmbH wurde gegen meine Stimme gespalten, und die Anteile sind jetzt anders verteilt. Kann ich aussteigen? **Antwort:** Ja, meistens: gegen Geld, außer Sie sind überall gleich beteiligt wie bisher (§ 9 Abs 1 SpaltG).
    Sie müssen seit dem Beschluss durchgehend Gesellschafter sein; ein Widerspruch zu Protokoll ist sicherer, aber nicht nötig. Bei Eintragung am 2. Februar 2026 geht die Annahme bis 2. April 2026. Ist das Angebot zu niedrig, müssen Sie es trotzdem annehmen und bis 2. März 2026
    das Gericht anrufen. Beantragt ein anderer die Überprüfung, verlängern sich beide Fristen. -/
theorem frage_spaltung_aussteigen :
    austrittsrecht ⟨2026, 1, 2⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ = some .besteht ∧ austrittsrecht ⟨2026, 1, 2⟩ ⟨true, false⟩ ⟨false, false, true, .ja⟩ = some .ausgeschlossen ∧
    austrittsrecht ⟨2026, 1, 2⟩ ⟨true, false⟩ ⟨false, false, false, .nein⟩ = some .ausgeschlossen ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 2 2) none .laeuft (kt 2026 4 3) = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 2 2) none (some (kt 2026 2 27)) true (kt 2026 3 3) (kt 2026 3 3) true = some .ja ∧
    annahmeRechtzeitig (argKalender .offen) (kt 2026 2 2) none .keines (kt 2026 4 2) = some .ja ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 2 2) none .keines (kt 2026 4 3) = some .nein ∧
    ueberpruefungBeantragen ⟨2026, 1, 2⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ none (kt 2026 3 2) = some .ausgeschlossen ∧
    ueberpruefungBeantragen ⟨2026, 1, 2⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ (some (kt 2026 3 2)) (kt 2026 3 2) = some .besteht ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 2 2) none none true (kt 2026 3 2) (kt 2026 3 2) true = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 2 2) none none true (kt 2026 3 3) (kt 2026 3 3) true = some .nein := by
  decide +kernel

open AustrianLawLean.SpaltG.Beschluss in
/-- **Frage:** Ich halte 8 Prozent an einer GmbH. Die anderen wollen mich allein mit einer kleinen neuen Gesellschaft abspalten. Geht das gegen meinen Willen? **Antwort:** Nein, dafür müssen alle Gesellschafter zustimmen, auch Sie (§ 8 Abs 3 Z 1 SpaltG).
    Neun Zehntel des Kapitals genügen nur, wenn die Zustimmenden dort zumindest die Hälfte bekommen. -/
theorem frage_spaltung_hinausdraengen :
    verteilung false [⟨8, 100, 100, 100, false⟩] = .alle ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .alle 0 100 92 = some false ∧
    verteilung false [⟨8, 100, 50, 100, false⟩] = .neunZehntel ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .neunZehntel 0 100 92 = some true := by
  decide

open AustrianLawLean.SpaltG.Eintragung in
/-- **Frage:** Die Spaltung ist schon im Firmenbuch eingetragen, aber der Beschluss war fehlerhaft. Kann das Gericht sie rückgängig machen? **Antwort:** Nein, nach der Eintragung bleibt sie bestehen (§ 14 Abs 3 SpaltG). Eine laufende Klage gegen den Beschluss können Sie
    auf Schadenersatz umstellen. Nach einer Abspaltung richtet sie sich gegen alle beteiligten Gesellschaften, nach einer Aufspaltung nur gegen die neuen. -/
theorem frage_spaltung_rueckgaengig :
    rueckgaengig true = .ausgeschlossen ∧ umstellen true true = .besteht ∧ zuKlagen .abspaltung true .uebertragende = .besteht ∧ zuKlagen .abspaltung true .neue = .besteht ∧
    zuKlagen .aufspaltung true .uebertragende = .ausgeschlossen ∧ zuKlagen .aufspaltung true .neue = .besteht := by
  decide

end AustrianLawLean.Fragen.Spaltung
