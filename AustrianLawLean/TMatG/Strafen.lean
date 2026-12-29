import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiermaterialiengesetz: Verwaltungsstrafe nach § 14

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiermaterialiengesetz (Gesetzesnummer 20003102), § 14 in der Fassung `NOR40146589` (in Kraft 12. 1. 2013, BGBl. I Nr. 23/2013).
Wortlaut (Auszug): wer die Taten Z 1 bis 14 begeht, „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
strafbaren Handlung erfüllt oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung
und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 15 000 Euro zu bestrafen.“

Die Fassung 1. 1. 2004 bis 11. 1. 2013 (`NOR40048335`) nennt denselben Rahmen und denselben Vorrang.

## Geltungsbeginn und Stände

* Der Rahmen 15 000 Euro gilt ab 1. 1. 2004 (`fassungBeginn`). Vorher gibt es keine Antwort (`nichtGelesen`). Die Tatbestände haben sich
  geändert; das Modell rechnet nur den Rahmen und den Vorrang.

## Was modelliert ist

* Ein Höchstbetrag von 1 500 000 Cent (15 000 €), „bis zu“: eine Obergrenze, keine feste Strafe (`hoechstbetragCent`).
* Zwei Vorrangregeln des Schlussteils, beide als Eingabe mit Wertung: die gerichtlich strafbare Handlung (`gerichtlich`) und die strengere
  andere Verwaltungsstrafbestimmung (`strengere`). Ist eine von beiden erfüllt, fällt die Tat aus § 14 heraus. Das Modell verknüpft sie
  mit `oder` der Wertungen.
* Die Tatbestände Z 1 bis Z 14 sind nicht einzeln unterschieden: sie tragen alle denselben Rahmen. Ob eine Tat einen dieser Tatbestände
  erfüllt, ist Tatsache des Falls (nicht berechnet).

## Lesarten und Annahmen

* **Zwei Vorrangregeln:** „sofern … nicht … oder …“ nennt beide Ausnahmen. Die Tat ist nur dann eine Verwaltungsübertretung, wenn keine
  der beiden gilt. Ist eine der beiden `ja`, entfällt § 14; ist keine `ja`, aber eine `offen`, bleibt es offen.
* **Tatzeit:** Der Rahmen gilt für Taten, die am oder nach dem 1. 1. 2004 begangen werden (Eingabe `stichtag`).

## Nicht modelliert

* Die Tatbestände einzeln (etwa Z 1 Registrierung, Z 9 Ablieferung tierischer Nebenprodukte): Sie stehen als Rahmen für alle Taten
  nebeneinander. Die Pflichten selbst (§§ 3 bis 13) sind nicht formalisiert.
* Das Verwaltungsstrafgesetz 1991 (Strafbemessung, Verfolgung, Kumulation) und die Schuldform.
* Die Aufbewahrungspflicht nach § 4 (mindestens zwei Jahre).

## Beispiele und Sätze

* Die Grenze 1. 1. 2004: am Vortag nicht gelesen, am Tag selbst die Verwaltungsübertretung bis 15 000 €.
* Eine Tat, die einen gerichtlichen Tatbestand erfüllt, fällt aus § 14 heraus.
-/
-- Modultabelle: § 14 Tiermaterialiengesetz (Strafrahmen 15 000 €, zwei Vorrangregeln des Schlussteils) | `strafe_grenze_2004`, `tmatg_gerichtlich_nicht_vu`

namespace AustrianLawLean.TMatG.Strafen

open AustrianLawLean.Grundlagen

/-- Beginn der gelesenen Fassung des § 14 (`NOR40048335`, in Kraft 1. 1. 2004). -/
def fassungBeginn : Datum := ⟨2004, 1, 1⟩

/-- Höchstbetrag „bis zu 15 000 Euro“ in Cent. -/
def hoechstbetragCent : Nat := 1500000

/-- Ausgang des § 14 für eine Tat an einem Tag. -/
inductive Ausgang where
  /-- Verwaltungsübertretung, Geldstrafe bis zum angegebenen Höchstbetrag (Cent). -/
  | verwaltungsuebertretung (hoechstCent : Nat)
  /-- Gerichtlich strafbar oder nach anderen Bestimmungen strenger: § 14 greift nicht. -/
  | vorrangig
  /-- Nicht entschieden. -/
  | offen
  /-- Vor dem 1. 1. 2004: die Fassung des § 14 ist nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- § 14 am Tag `stichtag`: `gerichtlich` (Tatbestand einer gerichtlich strafbaren Handlung) und `strengere` (andere Verwaltungsstrafbestimmung
mit strengerer Strafe) sind Wertungen; eine `ja` schließt § 14 aus, sonst bleibt `offen` offen.

    @key 20003102/p14/t1, 20003102/p14/z1, 20003102/p14/z2, 20003102/p14/z3, 20003102/p14/z4, 20003102/p14/z5, 20003102/p14/z6, 20003102/p14/z7, 20003102/p14/z8, 20003102/p14/z9, 20003102/p14/z10, 20003102/p14/z11, 20003102/p14/z12, 20003102/p14/z13, 20003102/p14/z14, 20003102/p14/s1 -/
def strafeAm (stichtag : Datum) (gerichtlich strengere : Wertung.Wertung) : Ausgang :=
  if stichtag.lt fassungBeginn then .nichtGelesen
  else match AustrianLawLean.Grundlagen.Wertung.Wertung.oder gerichtlich strengere with
    | .ja => .vorrangig
    | .offen => .offen
    | .nein => .verwaltungsuebertretung hoechstbetragCent

/-- Ausgewiesen (wertet die Definition aus). Grenze 1. 1. 2004: am Vortag nicht gelesen, am Tag selbst 15 000 €. -/
theorem strafe_grenze_2004 :
    strafeAm ⟨2003, 12, 31⟩ .nein .nein = .nichtGelesen ∧
    strafeAm ⟨2004, 1, 1⟩ .nein .nein = .verwaltungsuebertretung 1500000 := by
  decide

/-- Die gerichtlich strafbare Handlung schließt § 14 aus, für jede Wertung der anderen Vorrangregel. -/
theorem tmatg_gerichtlich_nicht_vu (d : Datum) (h : d.lt fassungBeginn = false) (s : Wertung.Wertung) :
    strafeAm d .ja s = .vorrangig := by
  cases s <;> simp [strafeAm, h, AustrianLawLean.Grundlagen.Wertung.Wertung.oder]

/-- Beispiel: Eine strengere andere Verwaltungsstrafe (Wertung `ja`) schließt § 14 aus, auch wenn die gerichtliche Frage offen ist. -/
theorem tmatg_strenger_beispiel : strafeAm ⟨2026, 12, 29⟩ .offen .ja = .vorrangig := by
  decide

/-- Beispiel: Ist keine Vorrangregel erfüllt und keine offen, beträgt die Obergrenze 15 000 € (Wortlaut „bis zu“). -/
theorem tmatg_beispiel_heute : strafeAm ⟨2026, 12, 29⟩ .nein .nein = .verwaltungsuebertretung 1500000 := by
  decide

/-- Beispiel: Eine offene Vorrangfrage bleibt offen; sie wird nicht stillschweigend als „nein“ gewertet. -/
theorem tmatg_offen_bleibt : strafeAm ⟨2026, 12, 29⟩ .offen .nein = .offen := by
  decide

end AustrianLawLean.TMatG.Strafen
