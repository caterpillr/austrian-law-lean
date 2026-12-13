import AustrianLawLean.FSGGV.SehenAllaussagen

/-!
# Fragen: Sehvermögen und Lenkberechtigung (FSG-GV §§ 7, 8)

Beispielfragen zu `AustrianLawLean.FSGGV.SehenAllaussagen` und `AustrianLawLean.FSGGV.Sehen`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sehvermoegen

open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.FSGGV.Sehen
open AustrianLawLean.FSGGV.SehenAllaussagen

/-- **Frage:** Ich habe am 31. Jänner 2026 ein Auge verloren. Darf ich am 31. Juli 2026 schon wieder eine Lenkberechtigung bekommen?
    **Antwort:** Nein, nach dem Modell: Sechs Monate nach Eintritt der Einäugigkeit darf „jedenfalls keine Lenkberechtigung erteilt oder belassen werden“ (§ 8 Abs 4 FSG-GV). Das Modell zählt wie eine
    Monatsfrist (Lesart, im Gesetz steht nichts über die Berechnung): Die Frist endet mit Ablauf des 31. Juli 2026, frühestens am 1. August 2026 kann es wieder gehen, dann zusätzlich nur mit der
    fachärztlichen Bestätigung. Je nach Beginn sind das 182 bis 185 Tage (`wartefrist_laenge`). -/
theorem frage_einaeugig_wartefrist :
    einaeugigkeitWartefristAbgelaufen ⟨2026, 1, 31⟩ ⟨2026, 7, 31⟩ = false ∧
    einaeugigkeitWartefristAbgelaufen ⟨2026, 1, 31⟩ ⟨2026, 8, 1⟩ = true := by
  decide

/-- **Frage:** Mein Gesichtsfeld misst 120 Grad horizontal, 50 Grad seitlich und 20 Grad nach oben und unten, ohne Ausfall in der Mitte. Reicht das auch für den Lkw-Führerschein?
    **Antwort:** Nein. Diese Maße sind genau das Minimum für die Gruppe 1 (zum Beispiel Pkw), für die Gruppe 2 (zum Beispiel Lkw) verlangt § 7 Abs 2 Z 2 FSG-GV 160, 70 und 30 Grad. Umgekehrt genügt
    jedes Gesichtsfeld, das für Gruppe 2 reicht, auch für Gruppe 1 (`gesichtsfeld_zwei_gibt_eins`). Bei Gruppe 2 gibt es auch keine Ausnahme: „in keinem Fall“ (§ 8 Abs 3). -/
theorem frage_gesichtsfeld_gruppen :
    gesichtsfeldGenuegt .eins ⟨120, 50, 20, false⟩ = true ∧ gesichtsfeldGenuegt .zwei ⟨120, 50, 20, false⟩ = false ∧
    gesichtsfeldTeil .zwei ⟨120, 50, 20, false⟩ .nein = .nichtErfuellt := by
  decide

/-- **Frage:** Ich habe rechts +8 und links -8 Dioptrien (sphärisch). Jedes Auge für sich liegt an der Grenze. Erfüllt die Brille die Gläserregel des § 8 Abs 2 Z 1 FSG-GV für die Gruppe 2?
    **Antwort:** Nein. Neben den ±8 Dioptrien je Auge darf der Unterschied zwischen den Augen höchstens 2 Dioptrien betragen; hier sind es 16. Das schließt nur die Alternative Z 1 aus: Eine
    fachärztliche Stellungnahme (Z 2) oder Kontaktlinsen (Z 3) können die Eignung weiter tragen (`korrekturGruppe2`), und Bedenken wegen der bisherigen Verwendung der Sehbehelfe stehen immer entgegen
    (`korrektur_bedenken`). -/
theorem frage_glaeser_differenz :
    glaeserInnerhalb ⟨32, -32, 0, 0⟩ = false ∧ glaeserInnerhalb ⟨32, 32, 0, 0⟩ = true := by
  decide

end AustrianLawLean.Fragen.Sehvermoegen
