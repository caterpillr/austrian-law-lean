import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landes-Tierzuchtgesetze Wien, Tirol und Salzburg: gemeinsame Bausteine für Samen, Embryonen und Besamung

Die Gesetze von Wien (§§ 7 bis 12 Wr. TZG 2021), Tirol (§§ 6 bis 12 Tir. TZG 2019) und Salzburg (§§ 10 bis 15 Sbg. TZG 2021) führen
dieselbe Verordnung (EU) 2016/1012 aus und stimmen in mehreren Regeln im Wortlaut überein. Hier stehen nur diese gleichen Teile: die
Prüfungsanforderungen an Spendertiere von Samen, die Fünfjahresfristen und der Rückblick von fünf Jahren für die Verlässlichkeit. Was in
den Ländern verschieden ist, steht in den Modulen `WrTZG.Besamung`, `TirTZG.Besamung` und `SlbgTZG.Besamung`.

§ 8 Z 2 Wr. TZG 2021 (LWI40015609), § 7 lit. c Tir. TZG 2019 (LTI40042363) und § 11 Z 3 Sbg. TZG 2021 (LSB40025161) nennen für Samen:
Zuchtrinder brauchen eine Zuchtwertschätzung; Zuchtschweine, -schafe und -ziegen eine Leistungsprüfung oder Zuchtwertschätzung;
Zuchtequiden und Hybridzuchtschweine nur, sofern dies im genehmigten Zuchtprogramm gefordert wird; ungeprüfte Tiere nur für den
Prüfeinsatz.

Die Wörter zum Rückblick und zum Alter eines Nachweises stehen in § 12 Abs 3 und 5 Wr. TZG 2021 (LWI40015613).

## Lesarten

* Der Prüfeinsatz (lit. d bzw. Z 4) nennt männliche reinrassige Zuchtrinder, -schweine, -schafe und -ziegen. Für ungeprüfte Zuchtequiden
  gibt es ihn nicht; bei ihnen kommt es ohnehin nur auf das Zuchtprogramm an.
* „in den vorangegangenen fünf Jahren“: Der Tag genau fünf Jahre nach der Rechtskraft ist `offen`.

## Nicht modelliert

* Der Inhalt der Leistungsprüfung und Zuchtwertschätzung nach Art. 21 und 24 der Verordnung (EU) 2016/1012.
* Die veterinärrechtlichen Vorschriften, die die Gesetze unberührt lassen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Tierzucht.Besamung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer die künstliche Besamung durchführt (§ 9 Abs 2 Wr., § 8 Abs 2 Tir., § 12 Abs 2 Sbg.). -/
inductive Besamer where
  /-- Zur Berufsausübung berechtigte Tierärztin oder berechtigter Tierarzt. -/
  | tierarzt
  /-- Besamungstechnikerin oder Besamungstechniker. -/
  | techniker
  /-- Eigentümer, Halter oder Betriebsangehörige (Eigenbestandsbesamer). -/
  | eigenbestand
  deriving DecidableEq, Repr

/-- Das Spendertier: reinrassiges Zuchttier oder Hybridzuchtschwein. -/
inductive Spender where
  | rind
  | schwein
  | schaf
  | ziege
  | equide
  | hybridschwein
  deriving DecidableEq, Repr

/-- Was über die Prüfung des Spendertieres bekannt ist. -/
structure Pruefstand where
  /-- Es wurde einer Leistungsprüfung unterzogen. -/
  leistungsgeprueft : Bool
  /-- Es wurde einer Zuchtwertschätzung unterzogen. -/
  zuchtwertgeschaetzt : Bool
  /-- Der Samen wird ausschließlich zum Zweck der Prüfung männlicher Zuchttiere (bzw. von Hybridzuchtebern) verwendet. -/
  nurPruefeinsatz : Bool
  /-- Das genehmigte Zuchtprogramm fordert die Prüfung. -/
  programmFordert : Bool
  deriving DecidableEq, Repr

/-- Die Prüfungsanforderung an Samen (§ 8 Z 2 Wr. TZG 2021, § 7 lit. c Tir. TZG 2019, § 11 Z 3 Sbg. TZG 2021). Sie ist eine von mehreren
    notwendigen Voraussetzungen der Abgabe. -/
def samenPruefungErfuellt : Spender → Pruefstand → Bool
  | .rind, p => p.zuchtwertgeschaetzt || (!p.leistungsgeprueft && !p.zuchtwertgeschaetzt && p.nurPruefeinsatz)
  | .schwein, p | .schaf, p | .ziege, p =>
      p.leistungsgeprueft || p.zuchtwertgeschaetzt || p.nurPruefeinsatz
  | .equide, p => !p.programmFordert || p.leistungsgeprueft || p.zuchtwertgeschaetzt
  | .hybridschwein, p =>
      !p.programmFordert || p.leistungsgeprueft || p.zuchtwertgeschaetzt || p.nurPruefeinsatz

/-- Ein Zuchtstier, der nur eine Leistungsprüfung hat, erfüllt die Anforderung nie: Für Rinder zählt allein die Zuchtwertschätzung, und
    der Prüfeinsatz steht nur ungeprüften Tieren offen. -/
theorem rind_nur_leistungsgeprueft (f e : Bool) :
    samenPruefungErfuellt .rind ⟨true, false, e, f⟩ = false := by
  cases f <;> cases e <;> rfl

/-- Bei Zuchtschwein, -schaf und -ziege genügt die Leistungsprüfung allein. -/
theorem schwein_leistungsgeprueft (z e f : Bool) :
    samenPruefungErfuellt .schwein ⟨true, z, e, f⟩ = true ∧ samenPruefungErfuellt .schaf ⟨true, z, e, f⟩ = true
      ∧ samenPruefungErfuellt .ziege ⟨true, z, e, f⟩ = true := by
  cases z <;> cases e <;> cases f <;> exact ⟨rfl, rfl, rfl⟩

/-- Für Zuchtequiden kommt es auf das Zuchtprogramm an: Fordert es nichts, ist die Anforderung erfüllt, auch ohne jede Prüfung. -/
theorem equide_ohne_forderung (l z e : Bool) : samenPruefungErfuellt .equide ⟨l, z, e, false⟩ = true := by
  cases l <;> cases z <;> cases e <;> rfl

/-- Fordert das Programm eine Prüfung, hilft bei Zuchtequiden der Prüfeinsatz nicht. -/
theorem equide_kein_pruefeinsatz (e : Bool) : samenPruefungErfuellt .equide ⟨false, false, e, true⟩ = false := by
  cases e <;> rfl

example : samenPruefungErfuellt .rind ⟨false, false, true, false⟩ = true
    ∧ samenPruefungErfuellt .rind ⟨true, false, false, false⟩ = false
    ∧ samenPruefungErfuellt .schwein ⟨true, false, false, false⟩ = true
    ∧ samenPruefungErfuellt .equide ⟨false, false, false, true⟩ = false
    ∧ samenPruefungErfuellt .hybridschwein ⟨false, false, false, true⟩ = false := by
  decide

/-- Fünf Jahre Aufbewahrung ab dem Beginn (Belegung, Verwendung, Übertragung, Einstellung des Zuchtbuchs): Am Tag `tag` besteht die
    Pflicht noch. Der Ablauf ist ein bloßer Zeitablauf ohne Handlung und wird nicht auf den nächsten Werktag verschoben (Lesart; Gegenlesart:
    Er rückt nach § 33 Abs 2 AVG). Ein Beginn am 29. Februar endet am 28. Februar. -/
def fuenfJahreLaufen (beginn tag : Datum) : Bool :=
  Datum.le tag (Datum.plusJahre beginn 5)

example : fuenfJahreLaufen ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = true ∧ fuenfJahreLaufen ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = false
    ∧ fuenfJahreLaufen ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = true ∧ fuenfJahreLaufen ⟨2028, 2, 29⟩ ⟨2033, 3, 1⟩ = false := by
  decide +kernel

/-- Liegt eine am Tag `rechtskraft` rechtskräftige Verurteilung am Tag `tag` „in den vorangegangenen fünf Jahren“? Der Tag genau fünf Jahre
    danach ist `offen`; eine Rechtskraft nach dem Stichtag zählt nicht. -/
def innerhalbFuenfJahren (rechtskraft tag : Datum) : Wertung :=
  if Datum.lt tag rechtskraft then .nein
  else if Datum.lt tag (Datum.plusJahre rechtskraft 5) then .ja
  else if Datum.le tag (Datum.plusJahre rechtskraft 5) then .offen
  else .nein

example : innerhalbFuenfJahren ⟨2021, 6, 15⟩ ⟨2026, 6, 14⟩ = .ja
    ∧ innerhalbFuenfJahren ⟨2021, 6, 15⟩ ⟨2026, 6, 15⟩ = .offen
    ∧ innerhalbFuenfJahren ⟨2021, 6, 15⟩ ⟨2026, 6, 16⟩ = .nein
    ∧ innerhalbFuenfJahren ⟨2027, 1, 1⟩ ⟨2026, 6, 16⟩ = .nein := by
  decide +kernel

/-- Ein Nachweis darf „zum Zeitpunkt der Vorlage nicht älter als drei Monate sein“ (§ 12 Abs 5 Wr. TZG 2021, § 12 Abs 5 Tir. TZG 2019;
    ähnlich § 15 Abs 5 Sbg. TZG 2021). `none`, wenn die Vorlage vor der Ausstellung läge. -/
def hoechstensDreiMonateAlt (ausgestellt vorgelegt : Datum) : Option Bool :=
  if Datum.lt vorgelegt ausgestellt then none
  else some (Datum.le vorgelegt (Datum.plusMonate ausgestellt 3))

example : hoechstensDreiMonateAlt ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = some true
    ∧ hoechstensDreiMonateAlt ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some false
    ∧ hoechstensDreiMonateAlt ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = some true
    ∧ hoechstensDreiMonateAlt ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = some false
    ∧ hoechstensDreiMonateAlt ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = none := by
  decide +kernel

end AustrianLawLean.Tierzucht.Besamung
