import AustrianLawLean.BAO.Aufhebung299
import AustrianLawLean.BAO.Abaenderung300
import AustrianLawLean.BAO.Wiedereinsetzung308
import AustrianLawLean.BAO.Kosten312
import AustrianLawLean.BAO.Coronarecht323c
import AustrianLawLean.BAO.Uebergang323
import AustrianLawLean.BAO.Saeumnis
import AustrianLawLean.BAO.AufzeichnungenUndKasse

/-!
# Fragen: Steuerbescheid aufheben, Frist versäumt, Kosten

Beispielfragen an die Module zur Bundesabgabenordnung. Die Antworten gelten im Modell, mit den dort genannten Annahmen. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SteuerbescheidAufheben

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen

/-- **Frage:** Das Finanzamt hat Ihnen den Bescheid am 5. Jänner 2026 zugestellt und will ihn jetzt von sich aus wegen
eines Fehlers aufheben. Darf es das noch am 7. Jänner 2027?
**Antwort:** Nein. Die Frist von einem Jahr für diese Aufhebung endete am 5. Jänner 2027. Ein vorher eingebrachter Antrag
von Ihnen würde sie offenhalten. Auf anderem Weg kann der Bescheid länger geändert werden, etwa nach einer Wiederaufnahme,
bei übernommenen Fehlern aus Ihrer Erklärung oder wegen eines späteren Ereignisses. -/
theorem frage_aufhebung_nach_jahr :
    AustrianLawLean.BAO.Aufhebung299.frist302 kalender2026 .aufhebung299
      { handlungAm := tagNr 2027 1 7, bekanntgabe := ⟨2026, 1, 5⟩, rechtskraft := none, antragAm := none,
        verjaehrungEnde := none, antrag209a := none, andereAusnahme := .nein, anderesBestimmt := false } = .verfristet ∧
    AustrianLawLean.BAO.Aufhebung299.frist302 kalender2026 .aufhebung299
      { handlungAm := tagNr 2027 1 7, bekanntgabe := ⟨2026, 1, 5⟩, rechtskraft := none,
        antragAm := some (tagNr 2027 1 5), verjaehrungEnde := none, antrag209a := none, andereAusnahme := .nein,
        anderesBestimmt := false } = .zulaessig := by decide

/-- **Frage:** Ihre Beschwerde liegt schon beim Gericht. Darf das Finanzamt den Bescheid ohne Ihre Zustimmung aufheben?
**Antwort:** Nein. Die Aufhebung wäre dann nichtig. -/
theorem frage_aufhebung_ohne_zustimmung :
    AustrianLawLean.BAO.Abaenderung300.akt300 ⟨10, some 20, none, false, none⟩ false ⟨.ja, none, some 60, .ja⟩ .aufheben 30
      = .nichtig := by decide

/-- **Frage:** Sie haben die Beschwerdefrist aus einem kleinen Versehen versäumt, das Ereignis war unvorhergesehen, und Sie
holen die Beschwerde mit dem Antrag nach. Bekommen Sie die Wiedereinsetzung?
**Antwort:** Ja, wenn Sie das Ereignis glaubhaft machen und den Antrag binnen drei Monaten stellen. Ein nur minderes
Versehen schadet nicht. -/
theorem frage_wiedereinsetzung_abgaben :
    AustrianLawLean.BAO.Wiedereinsetzung308.pruefe308 kalender2026 AustrianLawLean.BAO.Wiedereinsetzung308.muster
      = .zuBewilligen ∧
    AustrianLawLean.BAO.Wiedereinsetzung308.pruefe308 kalender2026
      { AustrianLawLean.BAO.Wiedereinsetzung308.muster with verhindertGlaubhaft := .nein } ≠ .zuBewilligen := by decide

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
    AustrianLawLean.BAO.Saeumnis.ohneZuschlagCovid true (tagNr 2020 6 1) = true := by decide

/-- **Frage:** Ihre Beschwerdefrist von einem Monat begann am 17. Februar 2020. Endete sie erst im Juni?
**Antwort:** Ja. Sie wurde unterbrochen und lief ab 1. Mai neu, bis 2. Juni. -/
theorem frage_frist_fruehjahr_2020 :
    AustrianLawLean.BAO.Coronarecht323c.rechtzeitig323c
      { behoerdlichAnhaengig := true, rechtsmittelfrist := true, ereignis := ⟨2020, 2, 17⟩, dauer := .monate 1 }
      none (tagNr 2020 6 2) = .ja := by decide +kernel

/-- **Frage:** Ihr Warenautomat läuft seit 2015 und erfüllt die neuen Aufzeichnungsregeln nicht. Müssen Sie ihn Anfang 2027
umgestellt haben?
**Antwort:** Nein, die Frist ist auf 1. Jänner 2029 verschoben. Ab dann müssen Sie bei Barzahlung einen Beleg ausstellen.
Eine Registrierkasse brauchen Sie erst ab 15 000 Euro Jahresumsatz und mehr als 7 500 Euro Barumsätzen. -/
theorem frage_automaten_2029 :
    AustrianLawLean.BAO.Uebergang323.automatenregelGilt ⟨2027, 1, 1⟩ ⟨2015, 6, 1⟩ false = false ∧
    AustrianLawLean.BAO.Uebergang323.automatenregelGilt ⟨2029, 1, 1⟩ ⟨2015, 6, 1⟩ false = true ∧
    AustrianLawLean.BAO.AufzeichnungenUndKasse.erstmalig 2026 (.monat 6) 1500000 800000 .altautomatVor2016 =
      .pflichten ⟨.abMonat 2029 1, .abMonat 2029 1⟩ ∧
    AustrianLawLean.BAO.AufzeichnungenUndKasse.erstmalig 2026 (.monat 6) 1500000 700000 .altautomatVor2016 =
      .pflichten ⟨.keine, .abMonat 2029 1⟩ := by decide

end AustrianLawLean.Fragen.SteuerbescheidAufheben
