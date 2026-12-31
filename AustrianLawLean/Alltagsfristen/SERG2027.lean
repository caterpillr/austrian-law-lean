import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgSERG.Nutzung
import AustrianLawLean.SbgSERG.Verfahren

/-!
# Fristen aus dem Salzburger Einforstungsrechtegesetz 2027 für die Übersicht (§§ 3 Abs 3, 7 Abs 4, 49 Abs 1, 56 Abs 4 und 58 Abs 2 S.ERG 2027)

Fünf Zeilen der Fristen-Seite (in Kraft ab 1. Jänner 2027): die Meldung eines Elementarschadens binnen eines Monats, der Antrag auf
Übertragung eines Teils nicht verbücherter Rechte auf Trennstücke binnen zehn Jahren, die Wiederherstellung verfallener Baulichkeiten
binnen 20 Jahren ab Sperrung der Gebühr (ohne Aufschub), die Einwendung gegen eine Entlastung bis zum Ende der Kundmachung (mindestens
vier Wochen) und die Stellungnahme zur Trennung von Wald und Weide in der Auflage (mindestens sechs Wochen). Die Dauern sind dieselben,
mit denen die Module unter `SbgSERG` rechnen.

Mutationstest (31. 12. 2026): 15 Mutanten, 10 gültig, alle getötet; `beginn` und `frei` haben keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Elementarschaden melden, Übertragung auf Trennstücke, verfallene Baulichkeit, Entlastung, Trennung Wald und Weide (S.ERG 2027) | `serg_fristen`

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
  /-- § 58 Abs 2: Einwendung gegen eine Entlastung. -/
  | entlastungEinwendung
  /-- § 56 Abs 4: Stellungnahme zur Trennung von Wald und Weide. -/
  | uvpStellungnahme
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .elementarMeldung => .monate 1
  | .trennstueckAntrag => .jahre 10
  | .wiederherstellung => .jahre 20
  | .entlastungEinwendung => .wochen 4
  | .uvpStellungnahme => .wochen 6

def beginn : Zeile → Beginn
  | .elementarMeldung => .kenntnisEintritt
  | .trennstueckAntrag => .eintrittEreignis
  | .wiederherstellung => .einlangenSperre
  | .entlastungEinwendung => .anschlag
  | .uvpStellungnahme => .kundmachungGemeindeamt

def frei : Zeile → Frei
  | .elementarMeldung => .offen
  | .trennstueckAntrag => .offen
  | .wiederherstellung => .offen
  | .entlastungEinwendung => .offen
  | .uvpStellungnahme => .offen

/-- Meldung binnen eines Monats ab Kenntnis (Beispiel: Kenntnis 1. Juni 2027, letzter Tag 1. Juli), Antrag binnen zehn Jahren ab
Eintragung (Beispiel: 3. Mai 2027 bis 4. Mai 2037, der 3. Mai 2037 ist ein Sonntag), Wiederherstellung binnen 20 Jahren (Sperrung
1. Februar 2027, Tag 1. Februar 2047), Einwendung bis zum letzten Tag der Kundmachung und mindestens sechs Wochen Auflage (42 Tage). -/
theorem serg_fristen :
    dauer .elementarMeldung = .monate 1 ∧ dauer .trennstueckAntrag = .jahre 10 ∧ dauer .wiederherstellung = .jahre 20 ∧
    dauer .entlastungEinwendung = .wochen 4 ∧ dauer .uvpStellungnahme = .wochen 6 ∧
    AustrianLawLean.SbgSERG.Nutzung.verfallsfrist ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 0 = some ⟨2047, 2, 1⟩ ∧
    AustrianLawLean.SbgSERG.Verfahren.meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    AustrianLawLean.SbgSERG.Verfahren.meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 7, 2⟩ = some .nein ∧
    AustrianLawLean.SbgSERG.Bestand.trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2037, 5, 4⟩ 20000 .ja = some .ja ∧
    AustrianLawLean.SbgSERG.Bestand.trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2037, 5, 5⟩ 20000 .ja = some .nein ∧
    AustrianLawLean.SbgSERG.Verfahren.rechtsmittelVerloren ⟨2027, 2, 26⟩ ⟨2027, 2, 26⟩ .ja none = some .offen ∧
    AustrianLawLean.SbgSERG.Verfahren.rechtsmittelVerloren ⟨2027, 2, 27⟩ ⟨2027, 2, 26⟩ .ja none = some .ja ∧
    AustrianLawLean.SbgSERG.Verfahren.kundmachungMindestTage ⟨2027, 1, 1⟩ false = some 28 ∧
    AustrianLawLean.SbgSERG.Verfahren.uvpFristenTage ⟨2027, 1, 1⟩ = some (28, 42, 14) := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SERG2027
