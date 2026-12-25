import AustrianLawLean.GewO.Koerper
import AustrianLawLean.PyroTG.Altersgrenzen
import AustrianLawLean.StVO.Alter

/-!
# Fragen: Alltag und Alter

Beispielfragen zu Radfahren, Feuerwerk, Tätowieren und Solarium. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AlltagAlter

/-- **Frage:** Darf mein Kind mit 11 Jahren ohne Aufsicht mit dem Rad zur Schule fahren?
    **Antwort:** Nur mit Radfahrausweis. Ohne Ausweis braucht es bis 12 die Aufsicht einer Person ab 16. -/
theorem frage_rad_elf :
    StVO.Alter.alleinErlaubt 11 false = false ∧ StVO.Alter.alleinErlaubt 11 true = true ∧
    StVO.Alter.alleinErlaubt 12 false = true ∧
    StVO.Alter.aufsichtGenuegt 15 = false ∧ StVO.Alter.aufsichtGenuegt 16 = true := by decide

/-- **Frage:** Ab wann darf man Raketen und andere Feuerwerkskörper der Kategorie F2 zünden?
    **Antwort:** Ab 16 Jahren, aber im Ortsgebiet ist das Zünden grundsätzlich verboten. Für F1 gilt 12, für F3 und F4 gilt 18,
    dort braucht es zusätzlich Fachkenntnis und eine behördliche Bewilligung. -/
theorem frage_feuerwerk_f2 :
    PyroTG.Altersgrenzen.alterGenuegt .f2 15 = false ∧ PyroTG.Altersgrenzen.alterGenuegt .f2 16 = true ∧
    PyroTG.Altersgrenzen.mindestalter .f1 = 12 ∧ PyroTG.Altersgrenzen.mindestalter .f3 = 18 ∧
    PyroTG.Altersgrenzen.mindestalter .f4 = 18 ∧
    PyroTG.Altersgrenzen.verwendungImOrtsgebietVerboten .f2 false false = true := by decide

/-- **Frage:** Ich bin 17 und will mich in einem Studio tätowieren lassen. Geht das?
    **Antwort:** Ja, wenn Sie selbst und zusätzlich Ihre Eltern (die mit Pflege und Erziehung betraute Person) schriftlich
    zustimmen. Unter 16 ist es verboten. -/
theorem frage_tattoo_siebzehn :
    GewO.Koerper.taetowierenZulaessig 17 false true = false ∧ GewO.Koerper.taetowierenZulaessig 17 true true = true ∧
    GewO.Koerper.taetowierenZulaessig 15 true true = false := by decide

end AustrianLawLean.Fragen.AlltagAlter
