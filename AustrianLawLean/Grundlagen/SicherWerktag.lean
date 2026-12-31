import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Datum

/-!
# Sicherer Werktag: ein Fristende, das sicher nicht auf einen Samstag, Sonntag oder Feiertag fällt

Keine Rechtsauskunft. Siehe README.

Hilfsfunktion für Landesrecht ohne eigene Verschiebungsregel (Lesart): Nur ein Tag, der sicher ein Werktag ist (Montag bis Freitag,
kein gesetzlicher Feiertag nach § 7 Abs 2 ARG), gilt als Ende ohne Verschiebung. Vor dem 1. 1. 2000 rechnet die Wochentagsfunktion
nicht (`Datum.toTag` zählt ab 2000), dort ist nie „sicher“.
-/

namespace AustrianLawLean.Grundlagen.SicherWerktag

open AustrianLawLean.Grundlagen

/-- Montag bis Freitag und kein Feiertag; ab 1. 1. 2000. -/
def sicherWerktag (ende : Datum) : Bool :=
  Datum.le ⟨2000, 1, 1⟩ ende &&
    decide (AustrianLawLean.AVG.Fristen.wtNr ende.toTag < 5) &&
    !AustrianLawLean.ARG.Feiertage.istFeiertag ende

-- Ausgewiesen: Donnerstag 26. 2. 2026 ist sicher ein Werktag; Sonntag 1. 3. 2026 nicht.
example : sicherWerktag ⟨2026, 2, 26⟩ = true := by decide +kernel

example : sicherWerktag ⟨2026, 3, 1⟩ = false := by decide +kernel

end AustrianLawLean.Grundlagen.SicherWerktag
