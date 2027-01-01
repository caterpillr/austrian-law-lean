import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BDG.UrlaubVerbrauch
import AustrianLawLean.BDG.Karenzurlaub
import AustrianLawLean.BDG.Freistellung
import AustrianLawLean.BDG.Leistungsfeststellung

/-!
# Fristen der Bundesbeamten für die Übersicht (§§ 68, 69, 75c, 75d, 78f, 87 BDG)

Die Zeilen der Fristen-Seite: Verfall des Urlaubs, persönlicher Feiertag, Antrag auf Pflegekarenz, Meldung der Frühkarenz, Vorlage der
Reha-Bewilligung und Antrag bei der Leistungsfeststellungskommission.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Urlaubsverfall, persönlicher Feiertag, Pflegekarenz, Frühkarenz, Reha-Begleitung, Leistungsfeststellung (§§ 68, 69, 75c, 75d, 78f, 87 BDG) | `bdg_frist_urlaub_verfall`, `bdg_frist_persoenlicher_feiertag`, `bdg_frist_kommission_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.BDG3

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.BDG

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erholungsurlaub verbrauchen (§ 69 Abs 1). -/
  | beamtenUrlaubVerfall
  /-- Persönlichen Feiertag bekannt geben (§ 68 Abs 3). -/
  | beamtenPersoenlicherFeiertag
  /-- Antrag auf Pflegekarenz bei mehr als drei Monaten (§ 75c Abs 3). -/
  | beamtenPflegekarenzAntrag
  /-- Frühkarenz melden (§ 75d Abs 4). -/
  | beamtenFruehkarenzMeldung
  /-- Bewilligung der Rehabilitation vorlegen (§ 78f Abs 3). -/
  | beamtenRehaBewilligung
  /-- Leistungsfeststellungskommission anrufen (§ 87 Abs 3). -/
  | beamtenKommission
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamtenUrlaubVerfall => .jahre 1
  | .beamtenPersoenlicherFeiertag => .monate 3
  | .beamtenPflegekarenzAntrag => .monate 2
  | .beamtenFruehkarenzMeldung => .wochen 1
  | .beamtenRehaBewilligung => .wochen 1
  | .beamtenKommission => .wochen 2

def beginn : Zeile → Beginn
  | .beamtenUrlaubVerfall => .urlaubsjahrEnde
  | .beamtenPersoenlicherFeiertag => .rueckwaertsGewollterBeginn
  | .beamtenPflegekarenzAntrag => .rueckwaertsGewollterBeginn
  | .beamtenFruehkarenzMeldung => .rueckwaertsGewollterBeginn
  | .beamtenRehaBewilligung => .bekanntgabe
  | .beamtenKommission => .zustellung

def frei : Zeile → Frei
  | .beamtenUrlaubVerfall => .keine
  | .beamtenPersoenlicherFeiertag | .beamtenPflegekarenzAntrag | .beamtenFruehkarenzMeldung => .offen
  | .beamtenRehaBewilligung | .beamtenKommission => .auchHeiligabend

/-- Ein Urlaub aus 2027 ist bis Ende 2028 zu verbrauchen. -/
theorem bdg_frist_urlaub_verfall :
    dauer .beamtenUrlaubVerfall = .jahre 1 ∧ UrlaubVerbrauch.verfallstermin 2027 false 0 = ⟨2028, 12, 31⟩ := by decide +kernel

/-- Bekanntgabe spätestens drei Monate vor dem Tag. -/
theorem bdg_frist_persoenlicher_feiertag :
    dauer .beamtenPersoenlicherFeiertag = .monate 3 ∧
    UrlaubVerbrauch.persoenlicherFeiertagMoeglich false ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = true ∧
    UrlaubVerbrauch.persoenlicherFeiertagMoeglich false ⟨2027, 1, 2⟩ ⟨2027, 4, 1⟩ = false := by decide +kernel

/-- Pflegekarenz über drei Monate: Antrag zwei Monate vorher. -/
theorem bdg_frist_pflegekarenz_antrag :
    dauer .beamtenPflegekarenzAntrag = .monate 2 ∧ Karenzurlaub.antragRechtzeitig75c true 4 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = true ∧
    Karenzurlaub.antragRechtzeitig75c true 4 ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ = false := by decide +kernel

/-- Frühkarenz: eine Woche vorher melden. -/
theorem bdg_frist_fruehkarenz_meldung :
    dauer .beamtenFruehkarenzMeldung = .wochen 1 ∧ Karenzurlaub.meldungRechtzeitig75d false ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = true ∧
    Karenzurlaub.meldungRechtzeitig75d false ⟨2027, 3, 2⟩ ⟨2027, 3, 8⟩ = false := by decide +kernel

/-- Reha-Bewilligung eine Woche nach Zugang vorlegen, mit Verschiebung vom Wochenende. -/
theorem bdg_frist_reha_bewilligung :
    dauer .beamtenRehaBewilligung = .wochen 1 ∧ Freistellung.bewilligungVorlagefrist ⟨2027, 3, 6⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-- Kommission binnen zwei Wochen ab Zustellung anrufen. -/
theorem bdg_frist_kommission_zwei_wochen :
    dauer .beamtenKommission = .wochen 2 ∧ Leistungsfeststellung.antragKommissionBis ⟨2027, 2, 27⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.BDG3
