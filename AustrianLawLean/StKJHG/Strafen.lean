import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StKJHG.Pflege

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Verwaltungsübertretungen (§ 48)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Gesetzesnummer 20001012. Dokumentnummer § 48 `LST40022785` (ab
10. 7. 2018). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 48 Abs 1 Z 7: „ein Pflegekind unter 14 Jahren ohne die erforderliche Pflegebewilligung gemäß § 35 aufnimmt;“

§ 48 Abs 3: „Bei Verwaltungsübertretungen nach Abs. 1 Z 5 und 9 ist neben der Geldstrafe auch eine Wertersatzstrafe bis zur Höhe
des empfangenen Entgeltes zu verhängen.“

§ 48 Abs 4: „Eine Verwaltungsübertretung nach den vorstehenden Bestimmungen liegt nicht vor, wenn die Handlung oder Unterlassung
den Tatbestand einer in die Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet oder nach einer anderen
Verwaltungsstrafbestimmung mit strengerer Strafe bedroht ist.“

## Rechtsprechung

* Abfragen `StKJHG §48` (Vwgh, Lvwg): 0 Treffer in den Rechtssätzen (25. 12. 2026).

## Lesarten

* **Z 7 bei Übernahme aus Kindeswohlgründen.** § 35 Abs 5 erlaubt die Übernahme vor der Rechtskraft, wenn das Kindeswohl es
  erfordert. Ob dann die „erforderliche“ Bewilligung im Zeitpunkt der Aufnahme fehlen darf und was ein verspäteter Antrag daran
  ändert, sagt § 48 nicht: Die Antwort ist `offen`.

## Befunde

* Die höchste Strafdrohung trifft die Einrichtung ohne Eignungsfeststellung (20 000 Euro), die niedrigste Gruppe (750 Euro)
  umfasst die unerlaubte Pflege eines Kindes unter 14 und die Verletzung der Verschwiegenheit (Tabelle `hoechstbetragCent`; die
  Schranken beweist `stkjhg_hoechststrafe`).

## Geltungsbeginn

§ 48 in dieser Fassung seit 10. 7. 2018 (§ 51a Abs 3, LGBl. Nr. 63/2018, Abs 1 Z 3). Die frühere Fassung wurde nicht gelesen:
Vor diesem Tag gibt `strafe` `none`.

## Nicht modelliert

* Verschulden, Strafbemessung, Ersatzfreiheitsstrafe und Verjährung (VStG, §§ 16, 19, 31).
* Ob die einzelnen Tatbestände vorliegen (Z 2, 3, 6, 10): Der Anwender wählt den Tatbestand.
-/

-- Modultabelle: § 48 StKJHG | `stkjhg_hoechststrafe`, `stkjhg_gerichtliche_straftat`

namespace AustrianLawLean.StKJHG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die zehn Tatbestände des § 48 Abs 1. -/
inductive Tatbestand where
  /-- Z 1: private Einrichtung ohne Eignungsfeststellung. -/
  | ohneEignungsfeststellung
  /-- Z 2: Aufsicht über private Einrichtungen behindert. -/
  | aufsichtBehindert
  /-- Z 3: Daten nicht oder nicht wahrheitsgemäß übermittelt. -/
  | datenNichtUebermittelt
  /-- Z 4: Verschwiegenheit verletzt. -/
  | verschwiegenheit
  /-- Z 5: unbefugte oder entgeltliche Vermittlung eines Pflegeverhältnisses. -/
  | pflegeVermittlung
  /-- Z 6: Zutritt zur Pflegeaufsicht verweigert. -/
  | pflegeaufsichtBehindert
  /-- Z 7: Pflegekind unter 14 ohne Bewilligung aufgenommen. -/
  | ohnePflegebewilligung
  /-- Z 8: unbefugte oder entgeltliche Vermittlung einer Adoption. -/
  | adoptionsVermittlung
  /-- Z 9: gegen § 33 Abs 6 oder § 36 Abs 5 verstoßen (Werbeverbote). -/
  | werbeverbot
  /-- Z 10: gegen § 38 Abs 2 verstoßen. -/
  | grenzueberschreitendeAdoption
  deriving DecidableEq, Repr

/-- § 48 Abs 2: Höchstbetrag der Geldstrafe in Cent. -/
def hoechstbetragCent : Tatbestand → Nat
  | .verschwiegenheit | .pflegeVermittlung | .pflegeaufsichtBehindert | .ohnePflegebewilligung | .adoptionsVermittlung => 75000
  | .werbeverbot => 150000
  | .grenzueberschreitendeAdoption => 220000
  | .aufsichtBehindert | .datenNichtUebermittelt => 1000000
  | .ohneEignungsfeststellung => 2000000

/-- § 48 Abs 3: Neben der Geldstrafe eine Wertersatzstrafe bis zur Höhe des empfangenen Entgelts? -/
def wertersatzTatbestand : Tatbestand → Bool
  | .pflegeVermittlung | .werbeverbot => true
  | _ => false

/-- Die Strafdrohung. -/
structure Drohung where
  /-- Geldstrafe bis zu diesem Betrag (Cent). -/
  geldBisCent : Nat
  /-- Wertersatzstrafe bis zum empfangenen Entgelt (Cent); 0, wenn keine vorgesehen ist. -/
  wertersatzBisCent : Nat
  deriving DecidableEq, Repr

/-- Strafbarkeit nach § 48. -/
inductive Ergebnis where
  | verwaltungsuebertretung (d : Drohung)
  /-- § 48 Abs 4: Gerichtsdelikt oder strengere Verwaltungsstrafdrohung. -/
  | keine
  /-- Ob die Ausnahme des Abs 4 greift, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 1 bis 4. `none` vor dem 10. 7. 2018. -/
def strafe (stichtag : Datum) (t : Tatbestand) (entgeltCent : Nat) (gerichtlichStrafbar strengereDrohung : Wertung) :
    Option Ergebnis :=
  if Datum.lt stichtag ⟨2018, 7, 10⟩ then none
  else some (match Wertung.oder gerichtlichStrafbar strengereDrohung with
    | .ja => .keine
    | .nein => .verwaltungsuebertretung ⟨hoechstbetragCent t, if wertersatzTatbestand t then entgeltCent else 0⟩
    | .offen => .offen)

/-- § 48 Abs 1 Z 7 mit § 3 Z 6, § 35 Abs 1 und 5: Nimmt die Pflegeperson ein Pflegekind am Tag `aufnahme` ohne die erforderliche
Bewilligung auf? Erfordert das Kindeswohl die Übernahme, ist die Antwort `offen` (siehe Lesarten). -/
def aufnahmeOhneBewilligung (l : Pflege.PflegeLage) (aufnahme : Datum) (bewilligt : Bool) (kindeswohlErfordert : Wertung) :
    Wertung :=
  if bewilligt then .nein
  else Wertung.und (Pflege.bewilligungNoetig aufnahme l) (if kindeswohlErfordert = .nein then .ja else .offen)

/-! ## Sätze und Beispiele -/

/-- Entfaltet die Tabelle `hoechstbetragCent`. Höchstbeträge: keine Drohung liegt über 20 000 Euro, und unter 750 Euro gibt es keine. -/
theorem stkjhg_hoechststrafe (t : Tatbestand) : 75000 ≤ hoechstbetragCent t ∧ hoechstbetragCent t ≤ 2000000 := by
  cases t <;> decide

/-- Ist die Tat ein Gerichtsdelikt, liegt keine Verwaltungsübertretung vor (Abs 4). -/
theorem stkjhg_gerichtliche_straftat (tag : Datum) (h : Datum.lt tag ⟨2018, 7, 10⟩ = false) (t : Tatbestand) (e : Nat)
    (s : Wertung) : strafe tag t e .ja s = some .keine := by
  simp [strafe, h, Wertung.oder]

example :
    strafe ⟨2026, 1, 1⟩ .ohneEignungsfeststellung 0 .nein .nein = some (.verwaltungsuebertretung ⟨2000000, 0⟩) ∧
    strafe ⟨2026, 1, 1⟩ .pflegeVermittlung 30000 .nein .nein = some (.verwaltungsuebertretung ⟨75000, 30000⟩) ∧
    strafe ⟨2026, 1, 1⟩ .werbeverbot 30000 .nein .nein = some (.verwaltungsuebertretung ⟨150000, 30000⟩) ∧
    strafe ⟨2026, 1, 1⟩ .grenzueberschreitendeAdoption 30000 .nein .nein = some (.verwaltungsuebertretung ⟨220000, 0⟩) ∧
    strafe ⟨2026, 1, 1⟩ .aufsichtBehindert 0 .nein .nein = some (.verwaltungsuebertretung ⟨1000000, 0⟩) ∧
    strafe ⟨2026, 1, 1⟩ .verschwiegenheit 0 .nein .ja = some .keine ∧
    strafe ⟨2026, 1, 1⟩ .verschwiegenheit 0 .offen .nein = some .offen ∧
    strafe ⟨2018, 7, 9⟩ .verschwiegenheit 0 .nein .nein = none ∧
    strafe ⟨2018, 7, 10⟩ .verschwiegenheit 0 .nein .nein = some (.verwaltungsuebertretung ⟨75000, 0⟩) := by decide +kernel

/-- Kind (geboren 15. 6. 2015), Aufnahme am 2. 3. 2026 ohne Bewilligung: ohne Kindeswohlgrund erfüllt Z 7; mit Grund `offen`;
mit Bewilligung, ab 14 oder bei nahen Angehörigen nicht. -/
example :
    let l : Pflege.PflegeLage := ⟨⟨2015, 6, 15⟩, .ja, false, false, false⟩
    aufnahmeOhneBewilligung l ⟨2026, 3, 2⟩ false .nein = .ja ∧
    aufnahmeOhneBewilligung l ⟨2026, 3, 2⟩ false .ja = .offen ∧
    aufnahmeOhneBewilligung l ⟨2026, 3, 2⟩ false .offen = .offen ∧
    aufnahmeOhneBewilligung l ⟨2026, 3, 2⟩ true .nein = .nein ∧
    aufnahmeOhneBewilligung l ⟨2029, 6, 15⟩ false .nein = .nein ∧
    aufnahmeOhneBewilligung { l with naheAngehoerige := true } ⟨2026, 3, 2⟩ false .nein = .nein := by decide +kernel

end AustrianLawLean.StKJHG.Strafen
