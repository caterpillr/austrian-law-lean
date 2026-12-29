import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KSchG.Verzug

/-!
# Fristen aus dem KSchG für die Übersicht (§ 7a KSchG)

Die Zeile der Fristen-Seite: Lieferung der Ware ohne Vereinbarung. Dauer kommt aus `KSchG.Verzug.gesetzlicheFrist` und `rechtzeitig`; ohne unnötigen Aufschub muss der Unternehmer früher liefern.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ware ohne Vereinbarung binnen 30 Tagen (§ 7a KSchG) | `kschg_lieferung_dreissig_tage`

namespace AustrianLawLean.Alltagsfristen.KSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Lieferung ohne Vereinbarung (§ 7a). -/
  | lieferung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .lieferung => .tage 30

def beginn : Zeile → Beginn
  | .lieferung => .eintrittEreignis

def frei : Zeile → Frei
  | .lieferung => .nichtErfasst

/-- Die Dauer ist die gesetzliche Höchstfrist: am 30. Tag ohne Aufschub rechtzeitig, am 31. nicht. -/
theorem kschg_lieferung_dreissig_tage (a : Nat) :
    (dauer .lieferung).zahl = AustrianLawLean.KSchG.Verzug.gesetzlicheFrist ∧
    AustrianLawLean.KSchG.Verzug.rechtzeitig a none (a + (dauer .lieferung).zahl) .nein = .ja ∧
    AustrianLawLean.KSchG.Verzug.rechtzeitig a none (a + (dauer .lieferung).zahl + 1) .nein = .nein :=
  ⟨rfl, (AustrianLawLean.KSchG.Verzug.grenze_30_tage_beidseitig a).1, (AustrianLawLean.KSchG.Verzug.grenze_30_tage_beidseitig a).2⟩

end AustrianLawLean.Alltagsfristen.KSchG
