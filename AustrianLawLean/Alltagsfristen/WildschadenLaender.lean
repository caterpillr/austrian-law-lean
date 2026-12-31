import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldJagdG.Wildschaden
import AustrianLawLean.KtnJG.Wildschaden
import AustrianLawLean.NOeJagdG.Grund
import AustrianLawLean.OoeJagdG.Grund
import AustrianLawLean.SbgJagdG.Wildschaden
import AustrianLawLean.StmkJagdG.Wildschaden
import AustrianLawLean.VbgJagdG.Wildschaden

/-!
# Wildschaden melden: die erste Frist (Länder)

Je Land eine Zeile der Fristen-Seite: bis wann ein Wildschaden bei der Jagd zu melden ist. Tirol und Wien haben keine Zeile, weil ihr
Jagdgesetz dafür keine Tagesfrist nennt. Der Wortlaut steht in den Fachmodulen. Die Spalte „Dauer“ nennt die Frist für Schäden am Feld, der
Text der Zeile die längere im Wald. Die Fristen danach (Schlichtung, Behörde, Kommission, Gericht) und die Höchstfristen ab dem Schaden stehen auf
der Seite zum Wildschaden.

Alle Fristen sind am 31. Dezember 2026 in der Fassung dieses Tages und in der für Jänner 2027 gelesen, sie sind gleich. **Freie Tage:** Kein
Jagdgesetz sagt, ob die Frist am Wochenende länger läuft. Die Fachmodule mit Kalender rechnen nach dem Zivilrecht (eine Lesart); die Seite rät deshalb
zum früheren Tag (`frei`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Wildschaden bei der Jagd melden (Jagdgesetze von sieben Ländern) | `wildschaden_in_tagen`, `wildschaden_feld`, `wildschaden_wald`, `wildschaden_sorgfalt`, `wildschaden_vbg_schlichtung`, `wildschaden_hoechstfrist`

namespace AustrianLawLean.Alltagsfristen.WildschadenLaender

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen, je Land eine. -/
inductive Zeile where
  /-- § 112 Abs 1 Bgld. JagdG 2017. -/
  | bgld
  /-- § 76 K-JG 2000: Die Frist läuft schon ab dem Tag, an dem der Schaden bei gehöriger Sorgfalt erkennbar war. -/
  | ktn
  /-- § 107 NÖ JG 1974. -/
  | noe
  /-- § 67 Abs 2 Oö. JagdG 2024. -/
  | ooe
  /-- § 94 Abs 2 und 3 Sbg. JagdG 1993. -/
  | sbg
  /-- § 71 Abs 1 Stmk. JagdG 1986. -/
  | stmk
  /-- § 60 Abs 1 Vbg. JagdG. -/
  | vbg
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bgld => .wochen 2
  | .ktn => .tage 14
  | .noe => .wochen 2
  | .ooe => .wochen 3
  | .sbg => .wochen 1
  | .stmk => .wochen 2
  | .vbg => .monate 3

def beginn : Zeile → Beginn
  | .bgld => .kenntnisVomSchaden
  | .ktn => .kenntnisTatsachen
  | .noe => .kenntnisVomSchaden
  | .ooe => .kenntnisVomSchaden
  | .sbg => .kenntnisVomSchaden
  | .stmk => .kenntnisVomSchaden
  | .vbg => .kenntnisVomSchaden

def frei : Zeile → Frei
  | .bgld => .offen
  | .ktn => .offen
  | .noe => .offen
  | .ooe => .offen
  | .sbg => .offen
  | .stmk => .offen
  | .vbg => .offen

/-- Der letzte Tag der Zeile bei Kenntnis am Dienstag, 1. Juni 2027. -/
def letzter (z : Zeile) : Datum := (dauer z).ab ⟨2027, 6, 1⟩

/-- Der Tag nach `letzter`. -/
def danach (z : Zeile) : Datum := Datum.ofTag ((letzter z).toTag + 1)

/-- Wo das Fachmodul die Frist in Tagen nennt: Feld und Wald. -/
theorem wildschaden_in_tagen :
    BgldJagdG.Wildschaden.meldefristTage false = 7 * (dauer .bgld).zahl ∧ BgldJagdG.Wildschaden.meldefristTage true = 7 * 4 ∧
    NOeJagdG.Grund.meldefristTage false = 7 * (dauer .noe).zahl ∧ NOeJagdG.Grund.meldefristTage true = 7 * 4 ∧
    OoeJagdG.Grund.meldefristTage = 7 * (dauer .ooe).zahl := by decide

/-- Kenntnis am 1. Juni 2027, Schaden am Feld: Der letzte Tag der Zeile ist rechtzeitig, der Tag danach nicht. -/
theorem wildschaden_feld :
    KtnJG.Wildschaden.anmeldungRechtzeitig false ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ (letzter .ktn) = some .ja ∧
    KtnJG.Wildschaden.anmeldungRechtzeitig false ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ (danach .ktn) = some .nein ∧
    SbgJagdG.Wildschaden.anmeldungRechtzeitig .feld ⟨2027, 6, 1⟩ (letzter .sbg) true = some .ja ∧
    SbgJagdG.Wildschaden.anmeldungRechtzeitig .feld ⟨2027, 6, 1⟩ (danach .sbg) true = some .nein ∧
    StmkJagdG.Wildschaden.gewahrt { StmkJagdG.Wildschaden.musterMeldung with
      schadenstag := ⟨2027, 6, 1⟩, kenntnis := ⟨2027, 6, 1⟩, gemeldet := letzter .stmk } = some .ja ∧
    StmkJagdG.Wildschaden.gewahrt { StmkJagdG.Wildschaden.musterMeldung with
      schadenstag := ⟨2027, 6, 1⟩, kenntnis := ⟨2027, 6, 1⟩, gemeldet := danach .stmk } = some .nein ∧
    VbgJagdG.Wildschaden.meldungRechtzeitig ⟨2027, 6, 1⟩ (letzter .vbg) true = some .ja ∧
    VbgJagdG.Wildschaden.meldungRechtzeitig ⟨2027, 6, 1⟩ (danach .vbg) true = some .nein := by decide +kernel

/-- Wald in Kärnten und Salzburg, Kenntnis am 1. Juni 2027: sechs Monate, bis 1. Dezember 2027. -/
theorem wildschaden_wald :
    KtnJG.Wildschaden.anmeldungRechtzeitig true ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 1⟩ = some .ja ∧
    KtnJG.Wildschaden.anmeldungRechtzeitig true ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 2⟩ = some .nein ∧
    SbgJagdG.Wildschaden.anmeldungRechtzeitig .wald ⟨2027, 6, 1⟩ ⟨2027, 12, 1⟩ true = some .ja ∧
    SbgJagdG.Wildschaden.anmeldungRechtzeitig .wald ⟨2027, 6, 1⟩ ⟨2027, 12, 2⟩ true = some .nein := by decide +kernel

/-- Kärnten: War der Schaden schon am 1. Juni erkennbar und wird erst am 14. Juni bemerkt, ist die Meldung am 16. Juni zu spät. -/
theorem wildschaden_sorgfalt :
    KtnJG.Wildschaden.anmeldungRechtzeitig false ⟨2027, 6, 14⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = some .ja ∧
    KtnJG.Wildschaden.anmeldungRechtzeitig false ⟨2027, 6, 14⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ = some .nein := by decide +kernel

/-- Vorarlberg: Schlichtung binnen vier Monaten ab Kenntnis, hier bis Freitag, 1. Oktober 2027. -/
theorem wildschaden_vbg_schlichtung :
    VbgJagdG.Wildschaden.antragRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 10, 1⟩ = some .ja ∧
    VbgJagdG.Wildschaden.antragRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 10, 2⟩ = some .nein := by decide +kernel

/-- Höchstfristen ab dem Schaden: Burgenland sechs Monate (Wald zwölf); Salzburg am Feld sechs Monate, hier bis 1. Dezember 2027. -/
theorem wildschaden_hoechstfrist :
    BgldJagdG.Wildschaden.hoechstfristMonate false = 6 ∧ BgldJagdG.Wildschaden.hoechstfristMonate true = 12 ∧
    SbgJagdG.Wildschaden.hoechstfrist .feld ⟨2027, 6, 1⟩ ⟨2027, 12, 1⟩ false .nein = some .ja ∧
    SbgJagdG.Wildschaden.hoechstfrist .feld ⟨2027, 6, 1⟩ ⟨2027, 12, 2⟩ false .nein = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.WildschadenLaender
