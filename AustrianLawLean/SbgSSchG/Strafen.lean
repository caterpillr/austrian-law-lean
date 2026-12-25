import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Schischulgesetz: Verwaltungsstrafen (§ 33)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10001085, § 33 `LSB40017789`
(ab 19. 11. 2015); in Z 4 genannt und hier zitiert: § 15b `LSB12013323`, § 26 `LSB40021509`.

* **§ 33 Abs 1 SSchG:** Die Übertretungen der Z 1 und 2 sind „mit Geldstrafe bis 10.000 €“, die der Z 3 und 4 „mit Geldstrafe bis 5.000 € zu bestrafen“; „Für den Fall der Uneinbringlichkeit ist eine Ersatzfreiheitsstrafe bis zu einer Woche zu verhängen.“
* **§ 33 Abs 1 Z 4 SSchG:** Strafbar ist, wer „gegen die Bestimmungen der §§ 10 Abs 1 bis 3, 11, 12 Abs 1, 2 und 4, 13 Abs 1, 3 und 4, 14 Abs 1 und 2, 15b, 21, 24, 25, 26 Abs 3, 27 Abs 2, 3 und 5 oder 32 Abs 5 verstößt“.
* **§ 33 Abs 2 SSchG:** Neben der Geldstrafe ist das vorübergehende Verbot der Tätigkeit „für die Dauer von höchstens zwei Jahren auszusprechen“, wenn die weitere Tätigkeit die schisportlichen Belange oder die Interessen des Tourismus erwartbar schädigt.

## Geltungsbeginn

`strafrahmen` gibt für eine Tat vor dem 19. November 2015 `none` aus (§ 1 Abs 2 VStG: es gilt das zur Zeit der Tat geltende
Recht). Die früheren Fassungen sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche ‚SchischulG Slbg‘ bei Vwgh, Lvwg und Justiz): keine Entscheidung zu den hier
modellierten Bestimmungen in der geltenden Fassung.

## Befunde

* **Einige Pflichten stehen nicht in der Strafliste (`sbg_nicht_in_z4`):** Die Aufsichtsquote (§ 12 Abs 3), die
  Betriebspflicht der Schischulen (§ 13 Abs 2; bei Snowboardschulen kann § 15b greifen, der in Z 4 steht) und die jährliche Zeugnispflicht der Schulleiter (§ 15 Abs 4) sind in Z 4 nicht genannt, ebenso etwa der Antrag für eine Filiale (§ 10 Abs 5). Für
  Schibegleiter ist die Zeugnispflicht (§ 26 Abs 3) dagegen genannt. Ob ein anderer Tatbestand greift, ist damit nicht gesagt;
  ein wiederholter Verstoß kann zur Entziehung führen (§ 15 Abs 3 lit g, `SbgSSchG.Erloeschen.entziehen`).

## Nicht modelliert

* § 33 Abs 4 (Bezeichnungen: Verweis auf das Salzburger Landes-Polizeistrafgesetz), Abs 5 (Widmung der Strafgelder).
* § 27 Abs 3 und 5 sind seit LGBl Nr 76/2018 entfallen; § 33 Abs 1 Z 4 nennt sie weiter. § 32 Abs 4 und 5 (Befugnisse der
  Kontrollorgane).
* Verjährung nach § 31 VStG (ein Jahr ab Abschluss der strafbaren Tätigkeit), Strafbemessung, Versuch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 33 Salzburger Schischulgesetz (Strafrahmen, Liste der strafbaren Pflichten, Tätigkeitsverbot) | `sbg_strafe_hoehe`, `sbg_nicht_in_z4`, `sbg_verbot_grenze`

namespace AustrianLawLean.SbgSSchG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eine Bestimmung, gegen die verstoßen wurde (Paragraph und Absatz; Absatz 0 für den ganzen Paragraphen). -/
structure Bestimmung where
  paragraph : Nat
  /-- Zusatzbuchstabe: `true` für § 15b. -/
  zusatzB : Bool
  absatz : Nat
  deriving DecidableEq, Repr

/-- Die Tatbestände des § 33 Abs 1. -/
inductive Tat where
  /-- Z 1: ohne Bewilligung unterrichten, anbieten, leiten oder begleiten. -/
  | ohneBewilligung
  /-- Z 2: trotz behördlicher Untersagung. -/
  | trotzUntersagung
  /-- Z 3: ohne vollständige Anzeige nach § 3 Abs 3 oder ohne die erforderliche Qualifikation. -/
  | ohneAnzeigeOderQualifikation
  /-- Z 4: Verstoß gegen eine Bestimmung. -/
  | verstoss (b : Bestimmung)
  deriving DecidableEq, Repr

/-- § 33 Abs 1 Z 4: die genannten Bestimmungen. -/
def inZ4 (b : Bestimmung) : Bool :=
  match b.paragraph, b.zusatzB, b.absatz with
  | 10, false, a => a == 1 || a == 2 || a == 3
  | 11, false, _ => true
  | 12, false, a => a == 1 || a == 2 || a == 4
  | 13, false, a => a == 1 || a == 3 || a == 4
  | 14, false, a => a == 1 || a == 2
  | 15, true, _ => true
  | 21, false, _ => true
  | 24, false, _ => true
  | 25, false, _ => true
  | 26, false, a => a == 3
  | 27, false, a => a == 2 || a == 3 || a == 5
  | 32, false, a => a == 5
  | _, _, _ => false

/-- Strafrahmen in Cent. -/
structure Rahmen where
  /-- Höchste Geldstrafe in Cent. -/
  geldstrafeBis : Nat
  /-- Höchste Ersatzfreiheitsstrafe in Tagen. -/
  ersatzfreiheitTageBis : Nat
  deriving DecidableEq, Repr

/-- Inkrafttreten der modellierten Fassung des § 33. -/
def inkraft : Datum := ⟨2015, 11, 19⟩

/-- Der Rahmen der Übertretung am Tattag `tat`; `none`: vor dem 19. 11. 2015 oder keine Strafbestimmung des § 33 (Z 4). -/
def strafrahmen (tat : Datum) (t : Tat) : Option Rahmen :=
  if Datum.lt tat inkraft then none
  else match t with
  | .ohneBewilligung | .trotzUntersagung => some ⟨1000000, 7⟩
  | .ohneAnzeigeOderQualifikation => some ⟨500000, 7⟩
  | .verstoss b => if inZ4 b then some ⟨500000, 7⟩ else none

/-- § 33 Abs 2: Ist neben der Geldstrafe das vorübergehende Tätigkeitsverbot auszusprechen? Nur bei einer Lehrkraft oder einem
    Begleiter, neben einer Geldstrafe und wenn die Schädigung zu erwarten ist. `none` vor dem 19. 11. 2015. -/
def verbotAuszusprechen (tat : Datum) (lehrkraftOderBegleiter geldstrafe : Bool) (schaedigungZuErwarten : Wertung) :
    Option Wertung :=
  if Datum.lt tat inkraft then none
  else some (und (ofBool (lehrkraftOderBegleiter && geldstrafe)) schaedigungZuErwarten)

/-- § 33 Abs 2: Ein Verbot von `monate` Monaten hält den Höchstrahmen ein (höchstens zwei Jahre). `none` vor dem
    19. 11. 2015. -/
def verbotsdauerZulaessig (tat : Datum) (monate : Nat) : Option Bool :=
  if Datum.lt tat inkraft then none else some (decide (0 < monate) && decide (monate ≤ 24))

/-! ## Sätze und Beispiele -/

/-- Ohne Bewilligung bis 10.000 Euro, sonst bis 5.000 Euro; vor dem 19. November 2015 keine Aussage. -/
theorem sbg_strafe_hoehe :
    strafrahmen ⟨2026, 1, 1⟩ .ohneBewilligung = some ⟨1000000, 7⟩ ∧
    strafrahmen ⟨2026, 1, 1⟩ .trotzUntersagung = some ⟨1000000, 7⟩ ∧
    strafrahmen ⟨2026, 1, 1⟩ .ohneAnzeigeOderQualifikation = some ⟨500000, 7⟩ ∧
    strafrahmen ⟨2015, 11, 18⟩ .ohneBewilligung = none ∧
    strafrahmen ⟨2015, 11, 19⟩ .ohneBewilligung = some ⟨1000000, 7⟩ := by
  decide

/-- § 12 Abs 3, § 13 Abs 2 und § 15 Abs 4 stehen nicht in Z 4, § 26 Abs 3 und die Nachbarabsätze schon. -/
theorem sbg_nicht_in_z4 :
    strafrahmen ⟨2026, 1, 1⟩ (.verstoss ⟨12, false, 3⟩) = none ∧
    strafrahmen ⟨2026, 1, 1⟩ (.verstoss ⟨13, false, 2⟩) = none ∧
    strafrahmen ⟨2026, 1, 1⟩ (.verstoss ⟨15, false, 4⟩) = none ∧
    strafrahmen ⟨2026, 1, 1⟩ (.verstoss ⟨26, false, 3⟩) = some ⟨500000, 7⟩ ∧
    strafrahmen ⟨2026, 1, 1⟩ (.verstoss ⟨12, false, 2⟩) = some ⟨500000, 7⟩ ∧
    strafrahmen ⟨2026, 1, 1⟩ (.verstoss ⟨13, false, 3⟩) = some ⟨500000, 7⟩ ∧
    strafrahmen ⟨2026, 1, 1⟩ (.verstoss ⟨15, true, 3⟩) = some ⟨500000, 7⟩ := by
  decide

/-- § 33 Abs 2: Ohne Geldstrafe gibt es das Verbot nicht, gleich wie die Prognose ausfällt; mit Geldstrafe folgt es der
    Prognose (auch `offen`). Vor dem 19. November 2015 keine Aussage. -/
theorem sbg_verbot_grenze (s : Wertung) :
    verbotAuszusprechen ⟨2026, 1, 1⟩ true false s = some nein ∧
    verbotAuszusprechen ⟨2026, 1, 1⟩ false true s = some nein ∧
    verbotAuszusprechen ⟨2026, 1, 1⟩ true true s = some s ∧
    verbotAuszusprechen ⟨2015, 11, 18⟩ true true s = none ∧
    verbotAuszusprechen ⟨2015, 11, 19⟩ true true s = some s := by
  cases s <;> decide

/-- Das Verbot darf höchstens zwei Jahre dauern. -/
example : verbotsdauerZulaessig ⟨2026, 1, 1⟩ 24 = some true ∧ verbotsdauerZulaessig ⟨2026, 1, 1⟩ 25 = some false ∧
    verbotsdauerZulaessig ⟨2026, 1, 1⟩ 0 = some false ∧ verbotsdauerZulaessig ⟨2015, 11, 18⟩ 1 = none := by
  decide

end AustrianLawLean.SbgSSchG.Strafen
