import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirAWG.Strafen

/-!
# Tiroler Abfallwirtschaftsgesetz: Müllabfuhr, Pflichten der Besitzer und Eigentum am Abfall (§§ 11, 14, 15, 15a)

Fassung: RIS, Landesrecht Tirol, abgefragt am 25. Dezember 2026, CC BY 4.0. Tiroler Abfallwirtschaftsgesetz (`LTI`, Gesetzesnummer `20000390`).
§ 11: `LTI40049195`, § 14: `LTI40049196`, § 15: `LTI40049197`, je ab 22. April 2023; § 15a: `LTI40030918`, ab 13. April 2011.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 11 Abs 2 lit c Tiroler AWG:** „die biologisch verwertbaren Siedlungsabfälle in die hierzu bestimmten Biomüllbehälter eingebracht werden, soweit sie nicht auf dem Grundstück des Erzeugers fachgerecht kompostiert oder, soweit dies nach anderen bundes- und landesrechtlichen Bestimmungen zulässig ist, an Tiere verfüttert werden“
* **§ 14 Abs 3 Satz 1 Tiroler AWG:** „Von der Abholpflicht nach Abs. 2 lit. a ausgenommen sind jene Grundstücke, bei denen aufgrund ihrer Lage oder ihrer verkehrstechnischen Erschließung die Abholung nur mit einem wirtschaftlich nicht vertretbaren Aufwand möglich wäre.“
* **§ 15 Abs 2 lit d Tiroler AWG:** „die Festlegung des Systems der Abholung des Sperrmülls, wobei die Abholung mindestens einmal jährlich zu erfolgen hat, soweit nicht Sperrmüll nach § 14 Abs. 3 von der Abholpflicht ausgenommen ist“
* **§ 15a Abs 1 letzter Satz Tiroler AWG:** „Dies gilt nicht für im Abfall vorgefundene Wertgegenstände.“

## Rechtsprechung

Am 25. Dezember 2026 im RIS nach der Norm ‚AWG Tir 2008 §15‘ beim VwGH, VfGH und den Landesverwaltungsgerichten gesucht: 0 Treffer. Zu §§ 11, 14 und 15a nicht gesucht.

## Geltungsbeginn

§§ 11, 14 und 15 rechnet das Modell ab dem 22. April 2023, § 15a ab dem 13. April 2011; davor `none`.

## Befunde

* **Kompost oder Tierfutter statt Biotonne (`bio_ohne_behaelter`):** Die Fütterung zählt nur, wo sie nach anderem Recht zulässig ist. Wo nicht abgeholt wird, ist Kompost allein offen (`bio_ausgenommen`).
* **Ein Sperrmüllsystem ohne jährliche Abholung genügt nur, wo Sperrmüll ausgenommen ist (`sperrmuell_grenze`).**
* **Wertgegenstände gehen nicht über (`tir_wertsache_bleibt`).**

**Strafdrohung:** § 20 Abs 2 lit b nennt § 11 Abs 2 und 3, nicht Abs 5 (ausgenommene Gemeinde); `strafrahmenBesitzer` gibt dort `none`.

## Nicht modelliert

Die Aufstellung und Bereithaltung der Müllbehälter (§ 11 Abs 1) und das Betretungsrecht (§ 11 Abs 4) als eigene Regeln, die Einrichtung und Aufgaben der Müllabfuhr (§ 14 Abs 1 und 2), die übrigen Pflichtinhalte der Müllabfuhrordnung (§ 15 Abs 2 außer lit d) und der Haftungsausschluss des § 15a Abs 2.
-/

-- Modultabelle: §§ 11 Abs 2 und 3, 14 Abs 3, 15 Abs 2 lit d, 15a Tiroler AWG | `abholpflicht`, `bioabfallRichtig`, `sperrmuellSystem`, `eigentumGeht`

namespace AustrianLawLean.TirAWG.Sammlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- §§ 11, 14, 15 gelten in der gerechneten Fassung ab dem 22. April 2023. -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2023, 4, 22⟩ stichtag

/-- Die Abfallarten, auf die § 14 Abs 3 und 4 abstellen. -/
inductive Abfallart where
  /-- Restmüll. -/
  | rest
  /-- Getrennt zu sammelnde Abfälle (ohne biologisch verwertbare Siedlungsabfälle) oder Sperrmüll. -/
  | getrenntOderSperr
  /-- Biologisch verwertbare Siedlungsabfälle. -/
  | bio
  deriving DecidableEq, Repr

/-- § 14 Abs 3 und 4: Besteht die Abholpflicht der Gemeinde für ein Grundstück und eine Abfallart? `unvertretbarerAufwand`: Wertung zur Lage und
    Erschließung; `zurSammelstelleNachOrdnung`: die Müllabfuhrordnung verpflichtet die Besitzer, getrennt zu sammelnde Abfälle oder Sperrmüll zu
    Sammelstellen zu bringen (nur für `getrenntOderSperr` von Bedeutung); `perVerordnungAusgenommen`: die Landesregierung hat die Gemeinde
    ausgenommen (§ 14 Abs 4: nur für biologisch verwertbare Siedlungsabfälle, bei anderen Abfallarten ohne Wirkung). `none` vor 2023. -/
def abholpflicht (stichtag : Datum) (unvertretbarerAufwand : Wertung) (art : Abfallart) (zurSammelstelleNachOrdnung perVerordnungAusgenommen : Bool) :
    Option Wertung :=
  if !fassungGilt stichtag then none
  else some (if (art = .getrenntOderSperr && zurSammelstelleNachOrdnung) || (art = .bio && perVerordnungAusgenommen) then .nein
    else unvertretbarerAufwand.nicht)

/-- Ob die Abholung für den Bioabfall besteht. -/
inductive Ausnahme where
  | keine
  /-- § 11 Abs 3: das Grundstück ist von der Abholpflicht ausgenommen (§ 14 Abs 3). -/
  | grundstueck
  /-- § 11 Abs 5: die Gemeinde oder ein Teil davon ist durch Verordnung ausgenommen (§ 14 Abs 4). -/
  | gemeinde
  deriving DecidableEq, Repr

/-- § 11 Abs 2 lit c, Abs 3 und 5: Handelt der Besitzer mit biologisch verwertbarem Siedlungsabfall richtig? Besteht die Abholung (`keine` Ausnahme):
    in den Biomüllbehälter, fachgerecht kompostiert auf dem Grundstück des Erzeugers, oder verfüttert, soweit anderes Recht das zulässt. Ist das
    Grundstück bzw. die Gemeinde von der Abholung ausgenommen (Abs 3 bzw. 5), ist er zur Sammelstelle zu bringen; ob Kompostieren und Verfüttern dann
    genügen, sagen Abs 3 und 5 nicht (offen). -/
def bioabfallRichtig (ausnahme : Ausnahme) (inBiotonne zurSammelstelle fachgerechtKompostiert verfuettert fuetterungZulaessig : Bool) : Wertung :=
  let verwertet := fachgerechtKompostiert || (verfuettert && fuetterungZulaessig)
  if ausnahme = .keine then (if inBiotonne || verwertet then .ja else .nein)
  else if zurSammelstelle then .ja else if verwertet then .offen else .nein

/-- § 15 Abs 2 lit d: Ist das Abholsystem für Sperrmüll ausreichend? Mindestens eine Abholung im Jahr, außer Sperrmüll ist von der Abholpflicht
    ausgenommen. `none` vor 2023. -/
def sperrmuellSystem (stichtag : Datum) (abholungenImJahr : Nat) (ausgenommen : Bool) : Option Bool :=
  if !fassungGilt stichtag then none else some (ausgenommen || decide (1 ≤ abholungenImJahr))

/-- Wann nach § 15a Abs 1 lit a das Eigentum übergeht. -/
inductive Lage where
  | amGrundstueck
  | abgeholt
  | anSammelstelleBereitgestellt
  deriving DecidableEq, Repr

/-- § 15a Abs 1 lit a: Ist das Eigentum (bei Abfällen der öffentlichen Müllabfuhr) übergegangen? Mit der Abholung beim Grundstück bzw. der
    Bereitstellung an der Sammelstelle; Wertgegenstände nie. `none` vor dem 13. April 2011. -/
def eigentumGeht (stichtag : Datum) (l : Lage) (wertgegenstand : Bool) : Option Bool :=
  if !Datum.le ⟨2011, 4, 13⟩ stichtag then none
  else some (!wertgegenstand && decide (l ≠ .amGrundstueck))

/-- § 20 Abs 2 lit b: Die Nichtbeachtung von § 11 Abs 2 oder 3 ist eine Übertretung mit dem Rahmen bis 3 600 Euro (`Strafen.Absatz.abs2`). § 11 Abs 5
    nennt lit b nicht: In der ausgenommenen Gemeinde gibt diese Funktion `none` (ob eine andere Strafdrohung greift, ist nicht geprüft). `none` auch,
    wenn der Besitzer richtig handelt oder es offen ist, bzw. wenn die Fassung des § 20 nicht gilt, und für Taten vor dem 22. April 2023
    (§ 11 ist erst ab diesem Tag gerechnet). -/
def strafrahmenBesitzer (tatTag : Datum) (ausnahme : Ausnahme) (richtig : Wertung) : Option Strafen.Ergebnis :=
  if fassungGilt tatTag = true ∧ ausnahme ≠ .gemeinde ∧ richtig = .nein then Strafen.hoechstbetragAm tatTag .abs2 false else none

/-! ## Sätze -/

theorem abhol_beispiele :
    abholpflicht ⟨2026, 1, 1⟩ .nein .rest false false = some .ja ∧ abholpflicht ⟨2026, 1, 1⟩ .ja .rest false false = some .nein ∧
      abholpflicht ⟨2026, 1, 1⟩ .offen .rest false false = some .offen ∧ abholpflicht ⟨2026, 1, 1⟩ .nein .rest true false = some .ja ∧
      abholpflicht ⟨2026, 1, 1⟩ .nein .getrenntOderSperr true false = some .nein ∧ abholpflicht ⟨2026, 1, 1⟩ .nein .bio false true = some .nein ∧
      abholpflicht ⟨2026, 1, 1⟩ .nein .rest false true = some .ja ∧ abholpflicht ⟨2026, 1, 1⟩ .nein .bio true false = some .ja ∧
      abholpflicht ⟨2023, 4, 21⟩ .nein .rest false false = none := by
  decide

/-- Restmüll (weder getrennt zu sammelnd noch sperrig noch biologisch) bleibt trotz Sammelstellenregel und Verordnung abholpflichtig. -/
theorem sammelstelle_nur_getrennt (tag : Datum) (w : Wertung) (o b : Bool) :
    abholpflicht tag w .rest o b = abholpflicht tag w .rest false false := by
  simp [abholpflicht]

example : abholpflicht ⟨2026, 1, 1⟩ .nein .rest true true = some .ja := by
  rw [sammelstelle_nur_getrennt]; decide

theorem bio_ohne_behaelter :
    bioabfallRichtig .keine false false true false false = .ja ∧ bioabfallRichtig .keine false false false true true = .ja ∧
      bioabfallRichtig .keine false false false true false = .nein ∧ bioabfallRichtig .keine true false false false false = .ja ∧
      bioabfallRichtig .keine false false false false true = .nein := by
  decide

/-- Ohne Abholung genügt die Sammelstelle; Kompost allein ist dann offen, Nichtstun nicht richtig, die Biotonne ohne Bedeutung. -/
theorem bio_ausgenommen :
    bioabfallRichtig .grundstueck false true false false false = .ja ∧ bioabfallRichtig .grundstueck false false true false false = .offen ∧
      bioabfallRichtig .grundstueck true false false false false = .nein ∧ bioabfallRichtig .gemeinde false false true false false = .offen ∧
      bioabfallRichtig .gemeinde false false false false false = .nein := by
  decide

theorem sperrmuell_grenze :
    sperrmuellSystem ⟨2026, 1, 1⟩ 0 false = some false ∧ sperrmuellSystem ⟨2026, 1, 1⟩ 1 false = some true ∧
      sperrmuellSystem ⟨2026, 1, 1⟩ 0 true = some true ∧ sperrmuellSystem ⟨2023, 4, 21⟩ 1 false = none := by
  decide

theorem tir_wertsache_bleibt (tag : Datum) (l : Lage) (h : Datum.le ⟨2011, 4, 13⟩ tag = true) : eigentumGeht tag l true = some false := by
  simp [eigentumGeht, h]

example : eigentumGeht ⟨2026, 1, 1⟩ .abgeholt true = some false := tir_wertsache_bleibt _ _ (by decide)

theorem tir_eigentum_beispiele :
    eigentumGeht ⟨2026, 1, 1⟩ .amGrundstueck false = some false ∧ eigentumGeht ⟨2026, 1, 1⟩ .abgeholt false = some true ∧
      eigentumGeht ⟨2026, 1, 1⟩ .anSammelstelleBereitgestellt false = some true ∧ eigentumGeht ⟨2011, 4, 12⟩ .abgeholt false = none := by
  decide

theorem besitzer_strafe :
    strafrahmenBesitzer ⟨2026, 1, 1⟩ .keine .nein = some (.hoechstens 3600) ∧
      strafrahmenBesitzer ⟨2026, 1, 1⟩ .grundstueck .nein = some (.hoechstens 3600) ∧
      strafrahmenBesitzer ⟨2026, 1, 1⟩ .gemeinde .nein = none ∧ strafrahmenBesitzer ⟨2026, 1, 1⟩ .keine .ja = none ∧
      strafrahmenBesitzer ⟨2026, 1, 1⟩ .keine .offen = none ∧ strafrahmenBesitzer ⟨2019, 1, 1⟩ .keine .nein = none ∧
      strafrahmenBesitzer ⟨2023, 4, 21⟩ .keine .nein = none ∧ strafrahmenBesitzer ⟨2023, 4, 22⟩ .keine .nein = some (.hoechstens 3600) := by
  decide

end AustrianLawLean.TirAWG.Sammlung
