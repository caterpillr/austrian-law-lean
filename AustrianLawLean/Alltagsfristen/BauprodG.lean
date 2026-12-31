import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldBauprodG.Zulassung
import AustrianLawLean.NOeBauprodG.Zulassung
import AustrianLawLean.StmkBauprodG.Zulassung
import AustrianLawLean.VbgBauprodG.Zulassung
import AustrianLawLean.WrBauprodG.Zulassung

/-!
# Fristen für die Übersichtsseiten: Verlängerung der Bautechnischen Zulassung

Die Zeile der Seite site/fristen.md steht in site/beitraege/fristen/BauprodG.md. Die Dauer ist die Höchstbefristung; maßgeblich
ist der Ablauf, der in der Zulassung steht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übersichtsseite Fristen: Verlängerung der Bautechnischen Zulassung vor Ablauf in fünf Ländern | `bauprodg_verlaengerung_vor_ablauf`

namespace AustrianLawLean.Alltagsfristen.BauprodG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen. -/
inductive Zeile where
  /-- Antrag auf Verlängerung. -/
  | zulassungVerlaengerung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .zulassungVerlaengerung => .jahre 5

def beginn : Zeile → Beginn
  | .zulassungVerlaengerung => .erteilung

def frei : Zeile → Frei
  | .zulassungVerlaengerung => .offen

/-- Ablauf Freitag, 27. Februar 2026: an diesem Tag rechtzeitig, am Samstag nicht, in allen fünf Ländern. -/
theorem bauprodg_verlaengerung_vor_ablauf :
    dauer .zulassungVerlaengerung = .jahre 5 ∧
    BgldBauprodG.Zulassung.verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 27⟩ none = some .ja ∧
    BgldBauprodG.Zulassung.verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein ∧
    NOeBauprodG.Zulassung.verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein ∧
    StmkBauprodG.Zulassung.verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein ∧
    VbgBauprodG.Zulassung.verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein ∧
    WrBauprodG.Zulassung.verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BauprodG
