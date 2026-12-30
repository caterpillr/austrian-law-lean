import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgGSG.Bringungsrecht

/-!
# Fristen rund um Güterwege in Salzburg (§§ 2 Abs 10, 14 Abs 4, 16 Abs 2 Güter- und Seilwegegesetz 1970)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

Die zweiwöchige Frist wird ab 28. September 1971 gerechnet, die Dreijahresfristen ab 1. Dezember 2014; davor ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Rechnung einer Salzburger Bringungsgemeinschaft zahlen oder Einspruch erheben (§ 16 S.GSG) | `slbg_bringung_rechnung`, `slbg_bringung_entschaedigung`, `slbg_bringung_beitrag`

namespace AustrianLawLean.Alltagsfristen.SbgGSG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Entschädigung für Nachteile durch ein Bringungsrecht mit Anlage (§ 2 Abs 10). -/
  | entschaedigung
  /-- Antrag auf Festsetzung eines Beitrags zu den Errichtungskosten (§ 14 Abs 4). -/
  | beitrag
  /-- Zahlung oder Einspruch (§ 16 Abs 2). -/
  | rechnung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entschaedigung => .jahre 3
  | .beitrag => .jahre 3
  | .rechnung => .wochen 2

def beginn : Zeile → Beginn
  | .entschaedigung => .inbetriebnahmeAnlage
  | .beitrag => .beschlussOderEinbeziehung
  | .rechnung => .zustellung

def frei : Zeile → Frei
  | .entschaedigung | .beitrag | .rechnung => .offen

/-- Zugang am 1. Juni 2026: am 15. Juni rechtzeitig, am 16. Juni nicht mehr. -/
theorem slbg_bringung_rechnung :
    dauer .rechnung = .wochen 2 ∧
    AustrianLawLean.SbgGSG.Bringungsrecht.zweiWochenFrist ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ja ∧
    AustrianLawLean.SbgGSG.Bringungsrecht.zweiWochenFrist ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = nein := by decide +kernel

/-- Mit Anlagenrecht läuft die Frist ab der Bewilligung der Inbetriebnahme bzw. der unbeanstandeten Überprüfung: am 14. Juni 2019
rechtzeitig, am 15. Juni 2019 nicht mehr, wenn die Inbetriebnahme am 14. Juni 2016 bewilligt wurde. -/
theorem slbg_bringung_entschaedigung :
    dauer .entschaedigung = .jahre 3 ∧
    AustrianLawLean.SbgGSG.Bringungsrecht.entschaedigungsfrist ja nein ⟨2015, 1, 10⟩ ⟨2016, 6, 14⟩ ⟨2019, 6, 14⟩ = ja ∧
    AustrianLawLean.SbgGSG.Bringungsrecht.entschaedigungsfrist ja nein ⟨2015, 1, 10⟩ ⟨2016, 6, 14⟩ ⟨2019, 6, 15⟩ = nein := by
  decide +kernel

/-- Antrag auf Beitrag bei Einbeziehung am 14. Juni 2016: am 14. Juni 2019 rechtzeitig, am 15. Juni 2019 nicht mehr. -/
theorem slbg_bringung_beitrag :
    dauer .beitrag = .jahre 3 ∧
    AustrianLawLean.SbgGSG.Bringungsrecht.dreiJahresfrist ⟨2016, 6, 14⟩ ⟨2019, 6, 14⟩ = ja ∧
    AustrianLawLean.SbgGSG.Bringungsrecht.dreiJahresfrist ⟨2016, 6, 14⟩ ⟨2019, 6, 15⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgGSG
