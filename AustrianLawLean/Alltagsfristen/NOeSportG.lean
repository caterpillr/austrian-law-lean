import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeSportG.Fortbetrieb

/-!
# NÖ Sportgesetz: Schischule (Fortbetrieb, Anzeigen, neuer Geschäftsführer, §§ 18 und 20)

Zeilen der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Niederösterreich, Fortbetrieb einer Schischule (§§ 18 und 20 NÖ Sportgesetz) | `noe_sport_fortbetrieb_zwei_monate`, `noe_sport_betrieb_zwei_wochen`, `noe_sport_geschaeftsfuehrer_ein_monat`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.NOeSportG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anzeige des Fortbetriebs nach dem Tod des Schischulbetreibers. -/
  | fortbetriebAnzeigen
  /-- Anzeige von Aufnahme, Einstellung, Wiederaufnahme und Änderungen des Schischulbetriebs. -/
  | betriebAnzeigen
  /-- Neuen Geschäftsführer bestellen. -/
  | geschaeftsfuehrerBestellen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .fortbetriebAnzeigen => .monate 2
  | .betriebAnzeigen => .wochen 2
  | .geschaeftsfuehrerBestellen => .monate 1

def beginn : Zeile → Beginn
  | .fortbetriebAnzeigen => .todVersicherten
  | .betriebAnzeigen => .eintrittEreignis
  | .geschaeftsfuehrerBestellen => .ausscheidenGeschaeftsfuehrer

def frei : Zeile → Frei
  | .fortbetriebAnzeigen => .offen
  | .betriebAnzeigen => .offen
  | .geschaeftsfuehrerBestellen => .offen

/-- Zwei Monate ab dem Tod (3. März 2026, der 3. Mai ist ein Sonntag): am 4. Mai rechtzeitig, am 5. Mai nicht.
    @key 20000652/p20@LNO40005853/abs1/satz1 -/
theorem noe_sport_fortbetrieb_zwei_monate :
    dauer .fortbetriebAnzeigen = .monate 2 ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.fortbetriebsanzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 4⟩ = .ja ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.fortbetriebsanzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide +kernel

/-- § 18 Abs 1: zwei Wochen ab Dienstag, 2. Juni 2026. -/
theorem noe_sport_betrieb_zwei_wochen :
    dauer .betriebAnzeigen = .wochen 2 ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.anzeigeBetriebRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 16⟩ = .ja ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.anzeigeBetriebRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 17⟩ = .nein ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.hoechststrafeCent = 220000 := by
  decide +kernel

/-- § 20 Abs 4: ein Monat, bei Ausscheiden von Mai bis Oktober (im Juni eindeutig) bis 1. Dezember. -/
theorem noe_sport_geschaeftsfuehrer_ein_monat :
    dauer .geschaeftsfuehrerBestellen = .monate 1 ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.ohneGeschaeftsfuehrer ⟨2026, 6, 15⟩ ⟨2026, 12, 1⟩ false = .ja ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.ohneGeschaeftsfuehrer ⟨2026, 1, 15⟩ ⟨2026, 2, 17⟩ false = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NOeSportG
