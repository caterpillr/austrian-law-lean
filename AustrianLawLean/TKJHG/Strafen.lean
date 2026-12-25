import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.TKJHG.Pflege
import AustrianLawLean.StKJHG.Strafen

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): Verwaltungsübertretungen (§ 48)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Gesetzesnummer 20000550. Dokumentnummer § 48 `LTI40045553` (ab 1. 2. 2021).
Zum Zusammentreffen mit Gerichtsdelikten § 22 Abs 1 VStG (`NOR40147707`). Quelle: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

## Wortlaut

§ 48 Abs 1 lit c: „ein Pflegekind unter 14 Jahren ohne die nach § 31 Abs. 1 erforderliche Bewilligung aufnimmt,“

§ 48 Abs 2: „Der Versuch ist strafbar.“

§ 22 Abs 1 VStG: „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann
strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“

## Rechtsprechung

* Abfrage `TKJHG §48` (Vwgh, Lvwg): 0 Treffer in den Rechtssätzen (25. 12. 2026).

## Lesarten

* **Versuch.** ‚Der Versuch ist strafbar‘ gilt für alle Tatbestände des Abs 1. Versuch setzt Vorsatz voraus (§ 8 Abs 1 VStG);
  wer aus freien Stücken aufgibt, wird nicht wegen Versuchs bestraft (§ 8 Abs 2 VStG). Dass dieselbe Drohung gilt, ist eine
  **Lesart**. Vorsatz und Rücktritt prüft das Modell nicht.

## Befunde

* In Tirol und in der Steiermark begeht mit der Aufnahme eines Kindes eines nahen Angehörigen keine Übertretung, wer es nicht im
  Rahmen der vollen Erziehung betreut: Es ist kein Pflegekind (`tkjhg_stkjhg_angehoerige_keine_uebertretung`).

## Geltungsbeginn

§ 48 in dieser Fassung seit 1. 2. 2021 (RIS); frühere Fassungen wurden nicht gelesen: Davor `none`.

## Nicht modelliert

* Verschulden, Bemessung, Ersatzfreiheitsstrafe und Verjährung (VStG §§ 16, 19, 31); § 48 Abs 4 (Zweckwidmung der Strafen).
* Die Tatsachen der Tatbestände außer lit c: Der Anwender wählt den Tatbestand.
-/

-- Modultabelle: § 48 TKJHG | `tkjhg_hoechststrafe`, `tkjhg_stkjhg_angehoerige_keine_uebertretung`

namespace AustrianLawLean.TKJHG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die acht Tatbestände des § 48 Abs 1 lit a bis h. -/
inductive Tatbestand where
  /-- a: Verschwiegenheit nach § 13 verletzt. -/
  | verschwiegenheit
  /-- b: unbefugt Pflegeplätze vermittelt, entgeltlich oder unentgeltlich. -/
  | pflegeplatzVermittlung
  /-- c: Pflegekind unter 14 ohne Bewilligung aufgenommen. -/
  | ohnePflegebewilligung
  /-- d: unbefugt eine Adoption vermittelt. -/
  | adoptionsVermittlung
  /-- e: Einrichtung ohne Bewilligung betrieben. -/
  | einrichtungOhneBewilligung
  /-- f: vorläufiger Betrieb ohne Kenntnisnahme. -/
  | vorlaeufigOhneKenntnisnahme
  /-- g: Wohnung ohne Kenntnisnahme in Betrieb genommen. -/
  | wohnungOhneKenntnisnahme
  /-- h: Duldungspflichten bei der Aufsicht verletzt. -/
  | aufsichtVerletzt
  deriving DecidableEq, Repr

/-- § 48 Abs 3: Höchstbetrag der Geldstrafe in Cent. -/
def hoechstbetragCent : Tatbestand → Nat
  | .adoptionsVermittlung => 3650000
  | _ => 150000

/-- Strafbarkeit nach § 48. -/
inductive Ergebnis where
  | verwaltungsuebertretung (geldBisCent : Nat)
  /-- Die Tat ist ein Gerichtsdelikt (§ 22 Abs 1 VStG). -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 1 und 3 mit § 22 Abs 1 VStG: Strafe für die vollendete oder versuchte Tat (Abs 2). `none` vor dem 1. 2. 2021. -/
def strafe (stichtag : Datum) (t : Tatbestand) (gerichtlichStrafbar : Wertung) : Option Ergebnis :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then none
  else some (match gerichtlichStrafbar with
    | .ja => .keine
    | .nein => .verwaltungsuebertretung (hoechstbetragCent t)
    | .offen => .offen)

/-- lit c: Nimmt die Pflegeperson am Tag `aufnahme` ein Pflegekind unter 14 ohne die nach § 31 Abs 1 erforderliche Bewilligung
auf? -/
def aufnahmeOhneBewilligung (l : Pflege.PflegeLage) (aufnahme : Datum) (bewilligt : Bool) : Wertung :=
  if bewilligt then .nein else Pflege.bewilligungNoetig aufnahme l

/-! ## Sätze und Beispiele -/

/-- Entfaltet die Tabelle `hoechstbetragCent`. Keine Drohung unter 1 500 Euro und keine über 36 500 Euro. -/
theorem tkjhg_hoechststrafe (t : Tatbestand) : 150000 ≤ hoechstbetragCent t ∧ hoechstbetragCent t ≤ 3650000 := by
  cases t <;> decide

/-- **Vergleich:** Bei nahen Angehörigen ohne volle Erziehung ist die Aufnahme ohne Bewilligung in beiden Ländern keine
Übertretung (§ 2 Abs 10 TKJHG, § 3 Z 6 StKJHG; Kind geboren 15. 6. 2015, Aufnahme am 2. 3. 2026). -/
theorem tkjhg_stkjhg_angehoerige_keine_uebertretung :
    aufnahmeOhneBewilligung ⟨⟨2015, 6, 15⟩, .ja, false, false, true, false⟩ ⟨2026, 3, 2⟩ false = .nein ∧
    AustrianLawLean.StKJHG.Strafen.aufnahmeOhneBewilligung ⟨⟨2015, 6, 15⟩, .ja, false, false, true⟩ ⟨2026, 3, 2⟩ false .nein
      = .nein := by decide +kernel

example :
    let l : Pflege.PflegeLage := ⟨⟨2015, 6, 15⟩, .ja, false, false, false, false⟩
    aufnahmeOhneBewilligung l ⟨2026, 3, 2⟩ false = .ja ∧
    aufnahmeOhneBewilligung l ⟨2026, 3, 2⟩ true = .nein ∧
    aufnahmeOhneBewilligung l ⟨2029, 6, 15⟩ false = .nein ∧
    aufnahmeOhneBewilligung { l with obsorgeUebertragen := true } ⟨2026, 3, 2⟩ false = .nein ∧
    strafe ⟨2026, 1, 1⟩ .adoptionsVermittlung .nein = some (.verwaltungsuebertretung 3650000) ∧
    strafe ⟨2026, 1, 1⟩ .aufsichtVerletzt .nein = some (.verwaltungsuebertretung 150000) ∧
    strafe ⟨2026, 1, 1⟩ .ohnePflegebewilligung .ja = some .keine ∧
    strafe ⟨2026, 1, 1⟩ .ohnePflegebewilligung .offen = some .offen ∧
    strafe ⟨2021, 1, 31⟩ .verschwiegenheit .nein = none := by decide +kernel

end AustrianLawLean.TKJHG.Strafen
