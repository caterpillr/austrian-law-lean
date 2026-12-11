import AustrianLawLean.Fischerei
import AustrianLawLean.NOeJagdG.Jagdkarte
import AustrianLawLean.NOeJagdG.Wild
import AustrianLawLean.OoeJagdG.Jagdkarte
import AustrianLawLean.OoeJagdG.Wild

/-!
# Jagd nach Bundesland (Niederösterreich und Oberösterreich im Vergleich)

Das Jagdrecht ist Landessache (Art 15 Abs 1 B-VG): Jagdkarte, Jagdgastkarte, Schonzeiten und Wildschaden regeln die neun
Jagdgesetze der Länder. Von den neun Ländern sind zwei ausgeführt, dieselben wie bei der Fischerei (`Fischerei`):
**Niederösterreich** (NÖ Jagdgesetz 1974, Modul `NOeJagdG`) und **Oberösterreich** (Oö. Jagdgesetz 2024, Modul
`OoeJagdG`). Für die übrigen sieben Länder antworten die Funktionen mit `none`.

**Ehrlichkeit:** `none` heißt „das Modell weiß es nicht“, nicht „gibt es nicht“. `some` gilt nur im Rahmen der Dateiköpfe der
Module. Die Schonzeiten selbst stehen in Verordnungen und sind Parameter.

## Befunde über die beiden Länder

* **Beide Länder 16 Jahre (`mindestalter_gleich`):** Die Jagdkarte gibt es erst nach vollendetem 16. Lebensjahr (NÖ § 61 Abs 1 Z 3,
  OÖ § 33 Abs 3 Z 2). Die Jugendlichen zwischen 16 und 18 behandeln die Länder verschieden (`minderjaehrigenRegel`): in NÖ braucht
  das Ansuchen die Zustimmung des gesetzlichen Vertreters oder eine waffenrechtliche Ausnahmebewilligung, in OÖ gibt es die Karte, aber
  bis 18 darf man nur in Begleitung jagen.
* **Jagd später als Fischerei (`jagdkarte_nach_fischerkarte_ooe`):** In Oberösterreich bekommt man die Jahresfischerkarte mit 12, die
  Jagdkarte erst mit 16. Auch die Gastkarte gilt für die Jagd länger als für die Fischerei (28 gegen 21 Tage;
  `jagdgastkarte_laenger_als_fischgastkarte_ooe`).
* **Gastkarte 14 oder 28 Tage (`gastkarte_vergleich`):** Die längste Jagdgastkarte gilt in Niederösterreich 14 Tage, in Oberösterreich
  vier Wochen (28 Tage).
* **Waffenverbot sperrt beide (`waffenverbot_sperrt_beide`):** Ein Waffenverbot verhindert die Jagdkarte in beiden Ländern, gleich
  wie die übrigen Angaben lauten.
* **Ganzjährig geschontes Wild (`ganzjaehrig_geschont_vergleich`):** In Oberösterreich ist der Ersatz für Schäden durch ganzjährig
  geschontes Wild ausdrücklich ausgeschlossen (§ 63 Abs 6); im Wortlaut des niederösterreichischen § 101 steht keine solche
  Ausnahme. Ob andere Bestimmungen des NÖ JG sie bringen, ist nicht geprüft.

## Nicht modelliert

Burgenland, Kärnten, Salzburg, Steiermark, Tirol, Vorarlberg und Wien. Alles, was die Moduldateien als nicht modelliert nennen
(Jagdprüfung, Jagdgebiete und Pacht, Jagdschutz, Abschussplan, Strafen, Verfahren, Verordnungen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Jagd

open Grundlagen

/-- Wie ein Land die Jugendlichen zwischen 16 und 18 Jahren behandelt. -/
inductive MinderjaehrigenRegel where
  /-- NÖ § 61 Abs 1 Z 4: Verweigerung, wenn der gesetzliche Vertreter nicht zustimmt und keine waffenrechtliche
      Ausnahmebewilligung vorliegt. -/
  | zustimmungOderAusnahme
  /-- OÖ § 30 Abs 5: Jagd nur in Begleitung einer voll geschäftsfähigen Person mit Jagdkarte und Berechtigung. -/
  | nurInBegleitung
  deriving DecidableEq, Repr

/-- Ob und wie ein Land den Ersatz für Schäden durch ganzjährig geschontes Wild regelt. -/
inductive GeschontesWild where
  /-- OÖ § 63 Abs 6 Satz 1: ausdrücklich kein Ersatz. -/
  | keinErsatz
  /-- NÖ § 101: im Wortlaut keine Ausnahme; andere Bestimmungen nicht geprüft. -/
  | keineAusnahmeImWortlaut
  deriving DecidableEq, Repr

/-- Mindestalter für die Jagdkarte (vollendete Lebensjahre): NÖ § 61 Abs 1 Z 3, OÖ § 33 Abs 3 Z 2; sonst `none`. -/
def mindestalterJagdkarte (land : Bundesland) : Option Nat :=
  match land with
  | .niederoesterreich => some NOeJagdG.Jagdkarte.mindestalter
  | .oberoesterreich => some OoeJagdG.Jagdkarte.mindestalter
  | _ => none

/-- Regel für 16- bis 17-Jährige: NÖ § 61 Abs 1 Z 4, OÖ § 30 Abs 5; sonst `none`. -/
def minderjaehrigenRegel (land : Bundesland) : Option MinderjaehrigenRegel :=
  match land with
  | .niederoesterreich => some .zustimmungOderAusnahme
  | .oberoesterreich => some .nurInBegleitung
  | _ => none

/-- Dauer der längsten Jagdgastkarte in Tagen: NÖ § 59 Abs 3 (14 Tage), OÖ § 31 Abs 3 (vier Wochen); sonst `none`. -/
def laengsteGastkarteTage (land : Bundesland) : Option Nat :=
  match land with
  | .niederoesterreich => some NOeJagdG.Jagdkarte.Dauer.vierzehnTage.tage
  | .oberoesterreich => some OoeJagdG.Jagdkarte.gastkarteTage
  | _ => none

/-- Wird die Jagdkarte einer unauffälligen Bewerberin oder eines Bewerbers (Geburtsdatum `geb`, am `stichtag`, mit oder ohne
    Waffenverbot, ohne Verurteilung) ausgestellt? NÖ §§ 58, 61, OÖ §§ 32, 33; sonst `none`. Ohne Verurteilung ist die
    Wertung der NÖ Z 11 ohne Wirkung (`NOeJagdG.Jagdkarte.grundW_feststehend_schlaegt_offen`), die Antwort also immer
    entschieden; `ja` heißt ausgestellt. -/
def jagdkarteAusstellbar (land : Bundesland) (geb stichtag : Datum) (waffenverbot : Bool) : Option Bool :=
  match land with
  | .niederoesterreich => some (decide (NOeJagdG.Jagdkarte.ausstellbarW { geb := geb, waffenverbot := waffenverbot } stichtag = .ja))
  | .oberoesterreich => some (OoeJagdG.Jagdkarte.ausstellbar { geb := geb, waffenverbot := waffenverbot } stichtag)
  | _ => none

/-- Ersetzt die oder der Jagdausübungsberechtigte einen Wildschaden an Grund und Boden im Jagdgebiet, den ganzjährig
    geschontes Wild (`ganzjaehrigGeschont`) verursacht hat, wenn sonst kein Ausschluss vorliegt? NÖ § 101, OÖ § 63; sonst `none`. -/
def wildschadenErsetzt (land : Bundesland) (ganzjaehrigGeschont : Bool) : Option Bool :=
  match land with
  | .niederoesterreich => some (decide (NOeJagdG.Wild.ersatz { art := .wildschaden } = .jagdausuebungsberechtigter))
  | .oberoesterreich =>
      some (decide (OoeJagdG.Wild.ersatz { art := .wildschaden, ganzjaehrigGeschont := ganzjaehrigGeschont }
        = .jagdausuebungsberechtigter))
  | _ => none

/-- Wie die Länder das ganzjährig geschonte Wild beim Wildschaden behandeln: NÖ § 101, OÖ § 63 Abs 6; sonst `none`. -/
def ganzjaehrigGeschontesWild (land : Bundesland) : Option GeschontesWild :=
  match land with
  | .niederoesterreich => some .keineAusnahmeImWortlaut
  | .oberoesterreich => some .keinErsatz
  | _ => none

/-- Beispiele: Beide Länder modelliert, alle anderen `none`. -/
example :
    mindestalterJagdkarte .niederoesterreich = some 16 ∧ mindestalterJagdkarte .oberoesterreich = some 16 ∧
    mindestalterJagdkarte .tirol = none ∧
    minderjaehrigenRegel .niederoesterreich = some .zustimmungOderAusnahme ∧
    minderjaehrigenRegel .oberoesterreich = some .nurInBegleitung ∧ minderjaehrigenRegel .wien = none ∧
    laengsteGastkarteTage .niederoesterreich = some 14 ∧ laengsteGastkarteTage .oberoesterreich = some 28 ∧
    laengsteGastkarteTage .steiermark = none ∧
    jagdkarteAusstellbar .niederoesterreich ⟨2000, 1, 1⟩ ⟨2026, 12, 5⟩ false = some true ∧
    jagdkarteAusstellbar .oberoesterreich ⟨2000, 1, 1⟩ ⟨2026, 12, 5⟩ true = some false ∧
    jagdkarteAusstellbar .kaernten ⟨2000, 1, 1⟩ ⟨2026, 12, 5⟩ false = none ∧
    wildschadenErsetzt .niederoesterreich true = some true ∧ wildschadenErsetzt .oberoesterreich true = some false ∧
    wildschadenErsetzt .oberoesterreich false = some true ∧ wildschadenErsetzt .salzburg false = none ∧
    ganzjaehrigGeschontesWild .oberoesterreich = some .keinErsatz := by
  decide

/-- Befund: Beide Länder verlangen für die Jagdkarte dasselbe Mindestalter von 16 Jahren. -/
theorem mindestalter_gleich :
    mindestalterJagdkarte .niederoesterreich = mindestalterJagdkarte .oberoesterreich := by
  decide

/-- Befund: Ein Waffenverbot verhindert die Jagdkarte in beiden Ländern, gleich wie Geburtsdatum und Stichtag lauten. -/
theorem waffenverbot_sperrt_beide (geb stichtag : Datum) :
    jagdkarteAusstellbar .niederoesterreich geb stichtag true = some false ∧
    jagdkarteAusstellbar .oberoesterreich geb stichtag true = some false := by
  refine ⟨?_, ?_⟩
  · have := (NOeJagdG.Jagdkarte.waffenverbot_entzieht_immer { geb := geb, waffenverbot := true } stichtag rfl).1
    simp [jagdkarteAusstellbar, this]
  · have := (OoeJagdG.Jagdkarte.waffenverbot_verweigert_immer { geb := geb, waffenverbot := true } stichtag rfl).1
    simp [jagdkarteAusstellbar, this]

/-- Befund: Die längste Jagdgastkarte gilt in Oberösterreich länger als in Niederösterreich. -/
theorem gastkarte_vergleich :
    ∃ n o, laengsteGastkarteTage .niederoesterreich = some n ∧ laengsteGastkarteTage .oberoesterreich = some o ∧ n < o := by
  exact ⟨_, _, rfl, rfl, by decide⟩

/-- Befund: Die Länder regeln die 16- bis 17-Jährigen verschieden. -/
theorem minderjaehrigenRegel_verschieden :
    minderjaehrigenRegel .niederoesterreich ≠ minderjaehrigenRegel .oberoesterreich := by
  decide

/-- Befund: Bei Schäden durch ganzjährig geschontes Wild ersetzt in Oberösterreich niemand aus der Jagdausübung, in
    Niederösterreich (nach dem Wortlaut des § 101) schon; bei nicht ganzjährig geschontem Wild ersetzen beide. -/
theorem ganzjaehrig_geschont_vergleich :
    wildschadenErsetzt .niederoesterreich true = some true ∧ wildschadenErsetzt .oberoesterreich true = some false ∧
    wildschadenErsetzt .niederoesterreich false = wildschadenErsetzt .oberoesterreich false := by
  decide

/-- Befund: In Oberösterreich bekommt man die Jahresfischerkarte früher als die Jagdkarte (12 gegen 16 Jahre). -/
theorem jagdkarte_nach_fischerkarte_ooe :
    ∃ f j, Fischerei.mindestalterKarte .oberoesterreich = some (.ab f) ∧
      mindestalterJagdkarte .oberoesterreich = some j ∧ f < j := by
  exact ⟨_, _, rfl, rfl, by decide⟩

/-- Befund: In Oberösterreich gilt die Jagdgastkarte länger als die Gastfischerkarte (28 gegen 21 Tage). -/
theorem jagdgastkarte_laenger_als_fischgastkarte_ooe :
    OoeFischG.Legitimation.gastkarteTage < OoeJagdG.Jagdkarte.gastkarteTage := by
  decide

end AustrianLawLean.Jagd
