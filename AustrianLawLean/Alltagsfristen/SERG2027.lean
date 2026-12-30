import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgSERG.Nutzung
import AustrianLawLean.SbgSERG.Verfahren

/-!
# Fristen aus dem Salzburger Einforstungsrechtegesetz 2027 für die Übersicht (§§ 3 Abs 3, 7 Abs 4 und 49 Abs 1 S.ERG 2027)

Drei Zeilen der Fristen-Seite (in Kraft ab 1. Jänner 2027): die Meldung eines Elementarschadens binnen eines Monats und der Antrag auf
Übertragung eines Teils nicht verbücherter Rechte auf Trennstücke binnen zehn Jahren, dazu die Wiederherstellung verfallener Baulichkeiten binnen 20 Jahren ab
Sperrung der Gebühr (ohne Aufschub). Die Dauern sind dieselben, mit denen
`SbgSERG.Verfahren.meldungRechtzeitig`, `SbgSERG.Nutzung.verfallsfrist` und `SbgSERG.Bestand.trennstueckAnspruch` rechnen.

Mutationstest (31. 12. 2026): 9 Mutanten, 6 gültig, alle getötet; `beginn` und `frei` haben keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Elementarschaden melden und Übertragung auf Trennstücke, verfallene Baulichkeit (S.ERG 2027) | `serg_fristen`

namespace AustrianLawLean.Alltagsfristen.SERG2027

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 49 Abs 1: Meldung des Elementarschadens. -/
  | elementarMeldung
  /-- § 3 Abs 3: Antrag auf Übertragung auf Trennstücke. -/
  | trennstueckAntrag
  /-- § 7 Abs 4: Wiederherstellung nach Sperrung der Gebühr. -/
  | wiederherstellung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .elementarMeldung => .monate 1
  | .trennstueckAntrag => .jahre 10
  | .wiederherstellung => .jahre 20

def beginn : Zeile → Beginn
  | .elementarMeldung => .kenntnisEintritt
  | .trennstueckAntrag => .eintrittEreignis
  | .wiederherstellung => .eintrittEreignis

def frei : Zeile → Frei
  | .elementarMeldung => .offen
  | .trennstueckAntrag => .offen
  | .wiederherstellung => .offen

/-- Meldung binnen eines Monats ab Kenntnis (Beispiel: Kenntnis 1. Juni 2027, letzter Tag 1. Juli) und Antrag binnen zehn Jahren ab
Eintragung (Beispiel: 3. Mai 2027 bis 4. Mai 2037, der 3. Mai 2037 ist ein Sonntag); Wiederherstellung binnen 20 Jahren (Sperrung 1. Februar 2027, Tag 1. Februar 2047). -/
theorem serg_fristen :
    dauer .elementarMeldung = .monate 1 ∧ dauer .trennstueckAntrag = .jahre 10 ∧ dauer .wiederherstellung = .jahre 20 ∧
    AustrianLawLean.SbgSERG.Nutzung.verfallsfrist ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 0 = some ⟨2047, 2, 1⟩ ∧
    AustrianLawLean.SbgSERG.Verfahren.meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    AustrianLawLean.SbgSERG.Verfahren.meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 7, 2⟩ = some .nein ∧
    AustrianLawLean.SbgSERG.Bestand.trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2037, 5, 4⟩ 20000 = some .ja ∧
    AustrianLawLean.SbgSERG.Bestand.trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2037, 5, 5⟩ 20000 = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SERG2027
