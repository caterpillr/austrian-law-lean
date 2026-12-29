import AustrianLawLean.Tierzucht.Strafrahmen
import AustrianLawLean.KTZG.Strafen
import AustrianLawLean.NOeTZG.Strafen
import AustrianLawLean.OoeTZG.Strafen
import AustrianLawLean.SlbgTZG.Strafen
import AustrianLawLean.TirTZG.Strafen
import AustrianLawLean.VlbgTZG.Strafen
import AustrianLawLean.WrTZG.Strafen

/-!
# Landes-Tierzuchtgesetze: Vergleich der Strafparagraphen

Die sieben Strafparagraphen nebeneinander, mit den Sätzen, die die Länder unterscheiden. Die Zahlen und Wörter
kommen aus den Dateien `<Land>/Strafen.lean`; hier wird nur gezählt und verglichen.

Ergebnis im Modell: Der Höchstbetrag der Geldstrafe ist überall 7.300 Euro. Die Ersatzfreiheitsstrafe nennen nur
Niederösterreich (3 Wochen) und Salzburg (2 Wochen); in den übrigen fünf Ländern schweigt der Paragraph. Der Versuch
ist in Salzburg, Vorarlberg und Wien strafbar, in den übrigen nicht gesagt. Der Verfall steht in Kärnten und Tirol,
die Subsidiarität nur in Niederösterreich.

## Geltungsbeginn

Die Fassungen gelten je Land ab dem Tag `inkraft` des Paragraphen (`Strafrahmen`). Die Prüfungen hier rechnen mit dem
Stichtag `fassungsstand` (29. Dezember 2026) als Tag der Tat; für eine frühere Tat gibt `pruefeGeldstrafe` und
`pruefeErsatzfreiheit` `nichtGeregelt` (Grenzfall: `kaernten_fassungsbeginn`).

Annahme: „schweigt“ heißt nur, dass der Strafparagraph nichts sagt. Ob das Landes-Verwaltungsstrafrecht etwas
bestimmt, ist nicht gelesen; daraus folgt im Modell nichts („nicht geregelt“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 K-TZG 2020, § 22 NÖ TZG 2020, § 20 Oö. TZG 2019, § 25 Sbg. TZG 2021, § 19 Tir. TZG 2019, § 26 Vlbg. TZG, § 19 Wr. TZG 2021 (Vergleich der Strafrahmen) | `hoechstbetrag_ueberall`, `ersatzfreiheit_genannt`, `versuch_genannt`

namespace AustrianLawLean.Tierzucht

open AustrianLawLean.Grundlagen

/-- Die sieben Strafparagraphen der Länder, in alphabetischer Reihenfolge der Länder. -/
def alle : List Strafparagraph :=
  [KTZG.strafparagraph, NOeTZG.strafparagraph, OoeTZG.strafparagraph, SlbgTZG.strafparagraph,
    TirTZG.strafparagraph, VlbgTZG.strafparagraph, WrTZG.strafparagraph]

/-- Die Namen der Gesetze, die die Angabe nennen. -/
def nennenden (angabe : Strafparagraph → Bool) : List String :=
  (alle.filter angabe).map (·.gesetz)

/-- Die Prüfung einer Geldstrafe in Euro für eine Tat am Stichtag, in allen sieben Ländern (Reihenfolge wie `alle`). -/
def geldstrafeAlle (stichtag : Datum) (euro : Nat) : List Hoechstgrenze :=
  alle.map (fun r => pruefeGeldstrafe r stichtag euro)

/-- Sieben Gesetze, sieben Paragraphen. -/
theorem sieben : alle.length = 7 := by
  decide

/-- In allen sieben Ländern nennt der Paragraph den Höchstbetrag 7.300 Euro (Gesetzeswortlaut, nicht ausgelegt). -/
theorem hoechstbetrag_ueberall : ∀ r ∈ alle, r.hoechstbetragEuro = .wert 7300 := by
  decide

/-- Eine Geldstrafe von 7.300 Euro ist für eine Tat am Stichtag überall zulässig, 7.301 Euro überall zu hoch. -/
theorem geldstrafe_alle_stichtag :
    geldstrafeAlle fassungsstand 7300 = List.replicate 7 .zulaessig ∧
    geldstrafeAlle fassungsstand 7301 = List.replicate 7 .ueberschritten := by
  decide

/-- Eine Geldstrafe von 7.300 Euro ist überall zulässig, 7.301 Euro überall zu hoch. -/
theorem geldstrafe_grenze : ∀ r ∈ alle, pruefeGeldstrafe r fassungsstand 7300 = .zulaessig ∧ pruefeGeldstrafe r fassungsstand 7301 = .ueberschritten := by
  decide

/-- Eine Ersatzfreiheitsstrafe ist nur in Niederösterreich und Salzburg genannt. -/
theorem ersatzfreiheit_genannt : nennenden (fun r => nenntWert r.ersatzfreiheitWochen) = ["NÖ TZG 2020", "Sbg. TZG 2021"] := by
  decide

/-- Bei einem Land ohne Ersatzfreiheitsstrafe ist eine Dauer weder zulässig noch unzulässig: das Modell sagt nichts dazu. -/
theorem ersatzfreiheit_schweigen : pruefeErsatzfreiheit KTZG.strafparagraph fassungsstand 1 = .nichtGeregelt ∧
    pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand 4 = .ueberschritten ∧
    pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand 3 = .zulaessig := by
  decide

/-- Der Versuch ist in Salzburg, Vorarlberg und Wien strafbar. -/
theorem versuch_genannt : nennenden (fun r => r.versuchStrafbar == .wert true) = ["Sbg. TZG 2021", "Vlbg. TZG", "Wr. TZG 2021"] := by
  decide

/-- Der Verfall steht in Kärnten und Tirol. -/
theorem verfall_genannt : nennenden (fun r => r.verfall == .wert true) = ["K-TZG 2020", "Tir. TZG 2019"] := by
  decide

/-- Die Subsidiarität nennt nur Niederösterreich. -/
theorem subsidiaritaet_genannt : nennenden (fun r => r.subsidiaer == .wert true) = ["NÖ TZG 2020"] := by
  decide

/-- Eine Behörde nennt jeder Paragraph außer Salzburg; die Behörde ist dort im Strafparagraphen nicht genannt. -/
theorem behoerde_genannt : nennenden (fun r => nenntWert r.behoerde) =
    ["K-TZG 2020", "NÖ TZG 2020", "Oö. TZG 2019", "Tir. TZG 2019", "Vlbg. TZG", "Wr. TZG 2021"] := by
  decide

/-- Beispiel: Ein Paragraph, der eine Grenze nennt, ist beim Wert darüber nicht zulässig (Schweigen wird nie „nein“). -/
example : pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand 3 = .zulaessig ∧
    pruefeErsatzfreiheit SlbgTZG.strafparagraph fassungsstand 3 = .ueberschritten := by
  decide

/-- Grenzfall: Am ersten Tag der Fassung gilt die Grenze, am Tag davor nicht (Kärnten, § 19; Fassung seit 29. Juli 2020). -/
theorem kaernten_fassungsbeginn :
    pruefeGeldstrafe KTZG.strafparagraph { jahr := 2020, monat := 7, tag := 28 } 7300 = .nichtGeregelt ∧
    pruefeGeldstrafe KTZG.strafparagraph { jahr := 2020, monat := 7, tag := 29 } 7300 = .zulaessig := by
  decide

end AustrianLawLean.Tierzucht
