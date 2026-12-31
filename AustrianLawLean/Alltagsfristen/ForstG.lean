import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ForstG.Faellung
import AustrianLawLean.ForstG.Feststellung
import AustrianLawLean.ForstG.Fristen
import AustrianLawLean.ForstG.Rodungsanmeldung
import AustrianLawLean.ForstG.Waldbrandkosten

/-!
# Fristen im Forstrecht (§§ 17a, 31, 41a, 53, 55, 64, 92 ForstG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Fristen im Forstrecht (§§ 17a, 31, 41a, 53, 55, 64, 92 ForstG) | `forstg_uebersichtsfristen`, `forstg_uebersichtsfristen_verfahren`

namespace AustrianLawLean.Alltagsfristen.ForstG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei Zusatz)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 92 Abs 1. -/
  | faellungsbewilligung
  /-- § 17a Abs 3. -/
  | angemeldeteRodung
  /-- § 41a Abs 9. -/
  | waldbrandAntrag
  /-- § 64 Abs 1. -/
  | forststrasseMeldung
  /-- § 31 Abs 8. -/
  | bannwaldGericht
  /-- § 53 Abs 5. -/
  | waldschadenAnzeige
  /-- § 55 Abs 1. -/
  | waldschadenVerjaehrung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .faellungsbewilligung => .jahre 5
  | .angemeldeteRodung => .jahre 1
  | .waldbrandAntrag => .monate 6
  | .forststrasseMeldung => .wochen 6
  | .bannwaldGericht => .jahre 1
  | .waldschadenAnzeige => .monate 3
  | .waldschadenVerjaehrung => .jahre 3

def zusatz : Zeile → Zusatz
  | .waldschadenVerjaehrung => .hoechstens (.jahre 30)
  | _ => .keiner

def beginn : Zeile → Beginn
  | .faellungsbewilligung => .rechtskraft
  | .angemeldeteRodung => .einlangenAnsuchen
  | .waldbrandAntrag => .eintrittEreignis
  | .forststrasseMeldung => .rueckwaertsGewollterBeginn
  | .bannwaldGericht => .rechtskraft
  | .waldschadenAnzeige => .kenntnisSchaden
  | .waldschadenVerjaehrung => .kenntnisSchaden

def frei : Zeile → Frei
  | .faellungsbewilligung => .keine
  | .angemeldeteRodung => .offen
  | .waldbrandAntrag => .offen
  | .forststrasseMeldung => .offen
  | .bannwaldGericht => .ohneHeiligabend
  | .waldschadenAnzeige => .ohneHeiligabend
  | .waldschadenVerjaehrung => .ohneHeiligabend

/-- Letzter Tag gültig, Tag danach nicht mehr. -/
theorem forstg_uebersichtsfristen :
    dauer .faellungsbewilligung = .jahre 5 ∧ dauer .angemeldeteRodung = .jahre 1 ∧
    AustrianLawLean.ForstG.Faellung.bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩ .keiner = some true ∧
    AustrianLawLean.ForstG.Faellung.bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2031, 3, 3⟩ .keiner = some false ∧
    AustrianLawLean.ForstG.Rodungsanmeldung.anmeldung AustrianLawLean.ForstG.Rodungsanmeldung.beispiel ⟨2027, 3, 2⟩ =
      some .ohneBewilligung ∧
    AustrianLawLean.ForstG.Rodungsanmeldung.anmeldung AustrianLawLean.ForstG.Rodungsanmeldung.beispiel ⟨2027, 3, 3⟩ =
      some .erloschen := by decide +kernel

/-- Fristen der §§ 31, 41a, 53, 55 und 64: letzter Tag rechtzeitig, der Tag danach nicht. -/
theorem forstg_uebersichtsfristen_verfahren :
    dauer .waldbrandAntrag = .monate 6 ∧ dauer .forststrasseMeldung = .wochen 6 ∧ dauer .bannwaldGericht = .jahre 1 ∧
    dauer .waldschadenAnzeige = .monate 3 ∧ dauer .waldschadenVerjaehrung = .jahre 3 ∧
    zusatz .waldschadenVerjaehrung = .hoechstens (.jahre 30) ∧
    AustrianLawLean.ForstG.Waldbrandkosten.antragRechtzeitig ⟨2026, 7, 10⟩ ⟨2026, 7, 12⟩ ⟨2027, 1, 12⟩ = some .ja ∧
    AustrianLawLean.ForstG.Waldbrandkosten.antragRechtzeitig ⟨2026, 7, 10⟩ ⟨2026, 7, 12⟩ ⟨2027, 1, 13⟩ = some .nein ∧
    AustrianLawLean.ForstG.Feststellung.meldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    AustrianLawLean.ForstG.Feststellung.meldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 13⟩ = some .nein ∧
    AustrianLawLean.ForstG.Fristen.antragGerichtRechtzeitig ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja ∧
    AustrianLawLean.ForstG.Fristen.antragGerichtRechtzeitig ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = some .nein ∧
    AustrianLawLean.ForstG.Fristen.nichtVerlorenUndUnverjaehrt false AustrianLawLean.ForstG.Fristen.beispielSpaet none
      ⟨2027, 1, 4⟩ .nein = some .nein ∧
    AustrianLawLean.ForstG.Fristen.nichtVerlorenUndUnverjaehrt false AustrianLawLean.ForstG.Fristen.beispielRechtzeitig none
      ⟨2027, 1, 4⟩ .nein = some .ja ∧
    AustrianLawLean.ForstG.Fristen.unverjaehrt (some ⟨2026, 3, 10⟩) none ⟨2029, 3, 12⟩ .nein = .ja ∧
    AustrianLawLean.ForstG.Fristen.unverjaehrt (some ⟨2026, 3, 10⟩) none ⟨2029, 3, 13⟩ .nein = .nein ∧
    AustrianLawLean.ForstG.Fristen.unverjaehrt none (some ⟨2021, 3, 9⟩) ⟨2051, 3, 9⟩ .nein = .ja ∧
    AustrianLawLean.ForstG.Fristen.unverjaehrt none (some ⟨2021, 3, 9⟩) ⟨2051, 3, 10⟩ .nein = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.ForstG
