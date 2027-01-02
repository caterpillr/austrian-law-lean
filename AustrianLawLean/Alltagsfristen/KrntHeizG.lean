import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntHeizG.Sanierung

/-!
# Sanierung von Heizungsanlagen in Kärnten für die Übersicht (§ 21 Abs 1 und 6 K-HeizVO)

Die zwei Zeilen der Fristen-Seite. Die acht Wochen gelten, wenn eine Wartung oder Reparatur den Mangel beheben kann; sonst verlängert
sich die Frist (§ 21 Abs 2 und 3). Fällt das rechnerische Ende auf einen freien Tag, ist die Verschiebung offen.

## Geltungsbeginn

§ 21 K-HeizVO gilt in der gelesenen Fassung seit 1. Dezember 2019. Für einen früher festgestellten Mangel antworten die Fachfunktionen
(`KrntHeizG.Sanierung.rechtzeitig`, `KrntHeizG.Sanierung.nachpruefungEnde`) `none` (`ktn_heizung_vor_2019`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Heizung sanieren und neu überprüfen lassen (§ 21 K-HeizVO) | `ktn_heizung_acht_wochen`, `ktn_heizung_nachpruefung`

namespace AustrianLawLean.Alltagsfristen.KrntHeizG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Sanierung nach festgestelltem Mangel (§ 21 Abs 1). -/
  | sanieren
  /-- Neuerliche Überprüfung nach der Sanierung (§ 21 Abs 6). -/
  | nachpruefung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .sanieren => .wochen 8
  | .nachpruefung => .wochen 4

def beginn : Zeile → Beginn
  | .sanieren => .eintrittEreignis
  | .nachpruefung => .abschlussTaetigkeit

def frei : Zeile → Frei
  | .sanieren => .offen
  | .nachpruefung => .offen

open AustrianLawLean.KrntHeizG.Sanierung in
/-- Mangel am 3. März 2027, durch Wartung behebbar: am 28. April rechtzeitig, am 29. April verspätet. -/
theorem ktn_heizung_acht_wochen :
    dauer .sanieren = .wochen 8 ∧
    rechtzeitig { musterFall with wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 4, 28⟩ = some .ja ∧
    rechtzeitig { musterFall with wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 4, 29⟩ = some .nein := by decide +kernel

open AustrianLawLean.KrntHeizG.Sanierung in
/-- Abschluss der Sanierung am 5. Februar 2027: Die vier Wochen enden am 5. März 2027. -/
theorem ktn_heizung_nachpruefung :
    dauer .nachpruefung = .wochen 4 ∧
    (nachpruefungEnde false ⟨2027, 2, 5⟩).map (fun e => (e.frueh, e.spaet)) =
      some ((⟨2027, 3, 5⟩ : AustrianLawLean.Grundlagen.Datum).toTag, (⟨2027, 3, 5⟩ : AustrianLawLean.Grundlagen.Datum).toTag) := by
  decide +kernel

/-- Die Zeile ist am Tag `stichtag` anwendbar: Fassung ab 1. Dezember 2019. -/
def giltAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Bool :=
  !AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2019, 12, 1⟩

open AustrianLawLean.KrntHeizG.Sanierung in
/-- Mangel am 30. November 2019: Das Modell sagt dazu nichts. -/
theorem ktn_heizung_vor_2019 :
    giltAm ⟨2019, 11, 30⟩ = false ∧ giltAm ⟨2019, 12, 1⟩ = true ∧
    rechtzeitig { musterFall with festgestellt := ⟨2019, 11, 30⟩ } ⟨2019, 12, 5⟩ = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.KrntHeizG
