import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.Schiedskommissionen344

/-!
# Fristen aus dem ASVG für die Übersicht (§§ 343 Abs 4, 348c Abs 3 ASVG)

Die Zeilen der Fristen-Seite zum Einspruch gegen die Kündigung eines Kassenvertrags und gegen die Teilkündigung gegenüber einem
Apotheker. Dauer und Stichtage kommen aus `ASVG.Einzelvertrag343` und `ASVG.Schiedskommissionen344`. Fällt das Ende auf einen freien Tag, ist offen, ob es rückt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einspruch gegen die Kündigung eines Kassenvertrags binnen zwei Wochen (§ 343 Abs 4 ASVG) | `asvg_einspruch_kassenvertrag_uebersicht`, `asvg_einspruch_apotheker_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.ASVG14

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Einspruch gegen die Kündigung durch die Kasse (§ 343 Abs 4 Satz 3). -/
  | einspruchKassenvertrag
  /-- Einspruch eines Apothekers gegen die Teilkündigung (§ 348c Abs 3 Satz 1). -/
  | einspruchApotheker
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einspruchKassenvertrag | .einspruchApotheker => .wochen 2

def beginn : Zeile → Beginn
  | .einspruchKassenvertrag | .einspruchApotheker => .zugangKuendigung

def frei : Zeile → Frei
  | .einspruchKassenvertrag | .einspruchApotheker => .offen

/-- Zwei Wochen ab Zugang: am 14. Tag rechtzeitig, am 15. nicht; fällt das Ende auf den 25. Dezember, ist es offen. -/
theorem asvg_einspruch_kassenvertrag_uebersicht :
    dauer .einspruchKassenvertrag = .wochen 2 ∧
    AustrianLawLean.ASVG.Einzelvertrag343.einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = ja ∧
    AustrianLawLean.ASVG.Einzelvertrag343.einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = nein ∧
    AustrianLawLean.ASVG.Einzelvertrag343.einspruchRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 25⟩ = offen := by
  decide +kernel

theorem asvg_einspruch_apotheker_uebersicht :
    dauer .einspruchApotheker = .wochen 2 ∧
    AustrianLawLean.ASVG.Schiedskommissionen344.apothekerEinspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = ja ∧
    AustrianLawLean.ASVG.Schiedskommissionen344.apothekerEinspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG14
