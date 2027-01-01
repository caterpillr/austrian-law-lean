import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldForstAusfG.Windschutz

/-!
# Fällung in Windschutzanlagen für die Übersicht (§ 9 Abs 5 Bgld. Forstausführungsgesetz)

Die Zeile der Fristen-Seite zur Anmeldung einer Fällung in einer Windschutzanlage. Fällt der 42. Tag vor dem Beginn auf ein
Wochenende oder einen Feiertag, ist die Rechtzeitigkeit danach offen (`BgldForstAusfG.Windschutz`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Burgenland, Fällung in einer Windschutzanlage anmelden (§ 9 Abs 5 Bgld. Forstausführungsgesetz) | `bgld_windschutz_sechs_wochen`, `bgld_windschutz_wiederbewalden_folgejahr`

namespace AustrianLawLean.Alltagsfristen.BgldForstAusfG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anmeldung der Fällung vor dem geplanten Beginn (§ 9 Abs 5). -/
  | faellungAnmelden
  /-- Wiederbewaldung nach der Fällung (§ 10). -/
  | wiederbewalden
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .faellungAnmelden => .wochen 6
  | .wiederbewalden => .jahre 1

def beginn : Zeile → Beginn
  | .faellungAnmelden => .rueckwaertsGewollterBeginn
  | .wiederbewalden => .jahresende

def frei : Zeile → Frei
  | .faellungAnmelden => .offen
  | .wiederbewalden => .offen

open AustrianLawLean.BgldForstAusfG.Windschutz in
/-- Beginn 12. Februar 2027: Anmeldung am 31. Dezember 2026 rechtzeitig, am 2. Jänner 2027 verspätet. -/
theorem bgld_windschutz_sechs_wochen :
    dauer .faellungAnmelden = .wochen 6 ∧
    anmeldungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 2, 12⟩ false = some .ja ∧
    anmeldungRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 12⟩ false = some .nein := by decide +kernel

open AustrianLawLean.BgldForstAusfG.Windschutz in
/-- Fällung 2029: Wiederbewaldung bis 31. Dezember 2030 (Dienstag) rechtzeitig, am 1. Jänner 2031 nicht mehr. -/
theorem bgld_windschutz_wiederbewalden_folgejahr :
    dauer .wiederbewalden = .jahre 1 ∧
    wiederbewaldungRechtzeitig 2029 ⟨2030, 12, 31⟩ = some .ja ∧
    wiederbewaldungRechtzeitig 2029 ⟨2031, 1, 1⟩ = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BgldForstAusfG
