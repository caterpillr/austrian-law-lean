import AustrianLawLean.BAO.Aufhebung299
import AustrianLawLean.BAO.Abaenderung300
import AustrianLawLean.BAO.Wiedereinsetzung308
import AustrianLawLean.BAO.Kosten312
import AustrianLawLean.BAO.Coronarecht323c
import AustrianLawLean.BAO.Uebergang323

/-!
# Fragen: Steuerbescheid aufheben, Frist versäumt, Kosten

Beispielfragen an die Module zur Bundesabgabenordnung. Die Antworten gelten im Modell, mit den dort genannten Annahmen. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SteuerbescheidAufheben

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen

/-- **Frage:** Das Finanzamt hat Ihnen den Bescheid am 4. Jänner 2026 zugestellt und will ihn jetzt von sich aus wegen eines
Fehlers aufheben. Darf es das noch am 5. Jänner 2027?
**Antwort:** Nein. Die Frist von einem Jahr endete am 4. Jänner 2027. Ein vorher eingebrachter Antrag von Ihnen würde sie offenhalten. -/
theorem frage_aufhebung_nach_jahr :
    AustrianLawLean.BAO.Aufhebung299.frist302 kalender2026 .aufhebung299
      { handlungAm := tagNr 2027 1 5, bekanntgabe := ⟨2026, 1, 4⟩, rechtskraft := none, antragAm := none,
        verjaehrungEnde := none, anderesBestimmt := false } = .verfristet ∧
    AustrianLawLean.BAO.Aufhebung299.frist302 kalender2026 .aufhebung299
      { handlungAm := tagNr 2027 1 5, bekanntgabe := ⟨2026, 1, 4⟩, rechtskraft := none,
        antragAm := some (tagNr 2027 1 4), verjaehrungEnde := none, anderesBestimmt := false } = .zulaessig := by decide

/-- **Frage:** Ihre Beschwerde liegt schon beim Gericht. Darf das Finanzamt den Bescheid ohne Ihre Zustimmung aufheben?
**Antwort:** Nein. Die Aufhebung wäre dann nichtig. -/
theorem frage_aufhebung_ohne_zustimmung :
    AustrianLawLean.BAO.Abaenderung300.akt300 ⟨10, some 20, none, false⟩ false ⟨.ja, none, some 60, .ja⟩ .aufheben 30
      = .nichtig := by decide

/-- **Frage:** Sie haben die Beschwerdefrist aus einem kleinen Versehen versäumt, das Ereignis war unvorhergesehen, und Sie
holen die Beschwerde mit dem Antrag nach. Bekommen Sie die Wiedereinsetzung?
**Antwort:** Ja. Ein nur minderes Versehen schadet nicht, wenn Sie auch die Frist von drei Monaten einhalten. -/
theorem frage_wiedereinsetzung :
    AustrianLawLean.BAO.Wiedereinsetzung308.pruefe308 kalender2026 AustrianLawLean.BAO.Wiedereinsetzung308.muster
      = .zuBewilligen := by decide

/-- **Frage:** Die versäumte Frist endete am 2. März 2021. Können Sie am 3. März 2026 noch Wiedereinsetzung beantragen?
**Antwort:** Nein. Nach fünf Jahren ist der Antrag nicht mehr zulässig. -/
theorem frage_wiedereinsetzung_nach_fuenf_jahren :
    AustrianLawLean.BAO.Wiedereinsetzung308.fuenfJahre kalender2026 (.frist ⟨2021, 3, 2⟩ false) (tagNr 2026 3 3)
      = .abgelaufen := by decide

/-- **Frage:** Sie haben Ihre Beschwerde gewonnen. Ersetzt Ihnen das Finanzamt die Kosten Ihres Steuerberaters?
**Antwort:** Nein. Jede Partei trägt ihre Kosten im Abgabenverfahren selbst. -/
theorem frage_kosten_bei_erfolg :
    AustrianLawLean.BAO.Kosten312.kostenDerPartei = .partei := by decide

/-- **Frage:** Eine Abgabe des Bundes war am 1. Juni 2020 fällig. Schulden Sie dafür Säumniszuschläge?
**Antwort:** Nein. Für Fälligkeiten vom 15. März 2020 bis 30. Juni 2021 gab es keine. -/
theorem frage_saeumnis_2020 :
    AustrianLawLean.BAO.Coronarecht323c.keinSaeumniszuschlag ⟨2020, 6, 1⟩ false = true := by decide

/-- **Frage:** Ihre Beschwerdefrist von einem Monat begann am 17. Februar 2020. Endete sie erst im Juni?
**Antwort:** Ja. Sie wurde unterbrochen und lief ab 1. Mai neu, bis 2. Juni. -/
theorem frage_frist_fruehjahr_2020 :
    AustrianLawLean.BAO.Coronarecht323c.rechtzeitig323c
      { behoerdlichAnhaengig := true, rechtsmittelfrist := true, ereignis := ⟨2020, 2, 17⟩, dauer := .monate 1 }
      none (tagNr 2020 6 2) = .ja := by decide +kernel

/-- **Frage:** Ihr Warenautomat läuft seit 2015 und erfüllt die neuen Aufzeichnungsregeln nicht. Müssen Sie ihn Anfang 2027
umgestellt haben?
**Antwort:** Ja. Für solche Altgeräte gelten die Regeln ab 1. Jänner 2027. -/
theorem frage_automaten_2027 :
    AustrianLawLean.BAO.Uebergang323.automatenregelGilt ⟨2027, 1, 1⟩ ⟨2015, 6, 1⟩ false = true ∧
    AustrianLawLean.BAO.Uebergang323.automatenregelGilt ⟨2026, 12, 31⟩ ⟨2015, 6, 1⟩ false = false := by decide

end AustrianLawLean.Fragen.SteuerbescheidAufheben
