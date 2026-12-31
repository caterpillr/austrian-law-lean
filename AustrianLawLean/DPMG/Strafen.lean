/-!
# Digitale Plattformen-Meldepflichtgesetz: Strafen (DPMG §§ 29 bis 32)

Gesetz: Digitale Plattformen-Meldepflichtgesetz – DPMG, Gesetzesnummer 20011970 (RIS), in Kraft seit 1. 1. 2023 (§ 35 Abs 1).
Fassung: RIS, geltende Fassung am 30. Dezember 2026. § 29 (`NOR40246148`), § 30 (`NOR40246149`), § 31 (`NOR40246150`) und
§ 32 (`NOR40246151`) stehen seit 1. 1. 2023 unverändert.

Das Modul ordnet einen Verstoß dem Tatbestand zu (§ 29 Registrierung, § 30 Meldung, § 31 Sorgfalt) und nennt das **Höchstmaß der Geldstrafe**
je Schuldform. Die Beträge stehen in Cent (Geld in ganzen Cent). Für die Schuldform gilt: Strafbar sind nur Vorsatz und grobe Fahrlässigkeit
(§ 29 Abs 1, § 30 Abs 1, § 31 Abs 1). Leichte Fahrlässigkeit ist nach diesem Gesetz nicht strafbar; das Modul sagt das ausdrücklich
(`nichtNachDiesemGesetz`) und gibt keine Zahl aus.

**Nicht gerechnet:** Ob eine Tat nach anderen Gesetzen (etwa Finanzstrafgesetz) doch geahndet wird, und die Strafbemessung im Einzelfall
(Geldstrafe ‚bis zu‘ einer Höchstgrenze, keine Mindeststrafe). Die Höchstgrenze ist eine Grenze, kein fester Betrag.

**Gerichte ahnden nie** die Finanzvergehen nach §§ 29 und 30 (§ 32). § 31 ist eine Finanzordnungswidrigkeit und fällt nicht unter diese
Regel. Das Modul gibt die Folge nicht als Funktion aus; sie steht im Kopf.

**§ 29 Abs 3 und § 30 Abs 3:** Auf die Finanzvergehen nach §§ 29 und 30 ist § 29 FinStrG nicht anzuwenden. Was § 29 FinStrG regelt, ist
nicht gelesen worden; das Modul sagt dazu nichts.

Geltung: ab 1. 1. 2023 (§ 35 Abs 1); `ahndungFuer` gibt für frühere Jahre `none` aus.

## Geltungsbeginn

Die Strafbestimmungen gelten für Verstöße ab 1. 1. 2023 (§ 35 Abs 1); `ahndungFuer` gibt für frühere Jahre `none` aus. §§ 29 bis 32
sind seit dem Inkrafttreten unverändert.

## Nicht modelliert

* Die Bemessung innerhalb der Höchstgrenze (§ 29 bis 31: ‚bis zu‘, keine Untergrenze) und die Verjährung.
* Die Subsidiarität des § 31 Abs 1 („ohne den Tatbestand des § 29 oder des § 30 zu verwirklichen“): nicht geprüft.
* Das Finanzstrafgesetz: § 29 FinStrG ist nach § 29 Abs 3 und § 30 Abs 3 nicht anzuwenden; was er regelt, ist nicht gelesen.
* Strafen nach anderen Gesetzen für dieselbe Tat.

@nicht-modelliert 20011970/p29/abs1: Tatbestand der Registrierungsverletzung; Eingabe `Verstoss`.
@nicht-modelliert 20011970/p30/abs1: Tatbestand der Meldepflichtverletzung; Eingabe `Verstoss`.
@nicht-modelliert 20011970/p31/abs1: Tatbestand der Finanzordnungswidrigkeit; Eingabe `Verstoss`.
@nicht-modelliert 20011970/p29/abs3: Keine Selbstanzeige nach § 29 FinStrG; nicht gerechnet.
@nicht-modelliert 20011970/p30/abs3: Keine Selbstanzeige nach § 29 FinStrG; nicht gerechnet.
@nicht-modelliert 20011970/p32: Zuständigkeit (nie das Gericht); im Kopf genannt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DPMG

/-- Der Tatbestand, nach dem ein Verstoß zu beurteilen ist: § 29 (Registrierung), § 30 (Meldung) oder § 31 (Sorgfaltspflicht).
    § 31 gilt nur, wenn weder § 29 noch § 30 verwirklicht ist (Subsidiarität nach § 31 Abs 1); das Modul prüft das nicht. -/
inductive Verstoss where
  /-- § 29 Abs 1: Verletzung der Registrierungspflicht (§§ 7, 8). -/
  | registrierung
  /-- § 30 Abs 1: Verletzung der Meldepflicht (§§ 13, 14). -/
  | meldung
  /-- § 31 Abs 1: Verletzung einer Sorgfaltspflicht nach dem 5. Abschnitt, eine Finanzordnungswidrigkeit. -/
  | sorgfalt
  deriving DecidableEq, Repr

/-- Die Schuldform (§ 29 Abs 1, § 30 Abs 1, § 31 Abs 1: „vorsätzlich oder grob fahrlässig“). -/
inductive Schuld where
  /-- Vorsatz. -/
  | vorsatz
  /-- Grobe Fahrlässigkeit. -/
  | grobFahrlaessig
  /-- Leichte Fahrlässigkeit: vom Gesetz nicht erfasst. -/
  | leichtFahrlaessig
  deriving DecidableEq, Repr

/-- Das Ergebnis für die Strafe: eine Höchstgrenze in Cent oder die Auskunft, dass dieses Gesetz keine Strafe vorsieht. -/
inductive Ahndung where
  /-- Die Geldstrafe bis zu diesem Betrag in Cent (Höchstmaß, keine Mindeststrafe). -/
  | hoechstens (cent : Nat)
  /-- Nach diesem Gesetz nicht strafbar (keine Zahl; andere Gesetze sind nicht geprüft). -/
  | nichtNachDiesemGesetz
  deriving DecidableEq, Repr

/-- Höchstmaß der Geldstrafe: § 29 Abs 2 und § 30 Abs 2 (Registrierung und Meldung): 200 000 Euro bei Vorsatz, 100 000 Euro bei grober
    Fahrlässigkeit. § 31 Abs 2 (Sorgfalt): 20 000 Euro bei Vorsatz, 10 000 Euro bei grober Fahrlässigkeit. Leichte Fahrlässigkeit: keine Strafe
    nach diesem Gesetz.
    @key 20011970/p29/abs2
    @key 20011970/p30/abs2
    @key 20011970/p31/abs2 -/
def hoechstmass : Verstoss → Schuld → Ahndung
  | .registrierung, .vorsatz => .hoechstens 20000000
  | .registrierung, .grobFahrlaessig => .hoechstens 10000000
  | .meldung, .vorsatz => .hoechstens 20000000
  | .meldung, .grobFahrlaessig => .hoechstens 10000000
  | .sorgfalt, .vorsatz => .hoechstens 2000000
  | .sorgfalt, .grobFahrlaessig => .hoechstens 1000000
  | _, .leichtFahrlaessig => .nichtNachDiesemGesetz

/-- Das Höchstmaß für einen Verstoß im Jahr `jahr` (§ 35 Abs 1: das Gesetz gilt ab 1. 1. 2023). Vor 2023 gibt es keine Ahndung nach diesem
    Gesetz: `none`. -/
def ahndungFuer (jahr : Nat) (v : Verstoss) (s : Schuld) : Option Ahndung :=
  if decide (2023 ≤ jahr) then some (hoechstmass v s) else none

/-! ## Sätze und Beispiele -/

/-- **Satz:** Bei leichter Fahrlässigkeit ist keiner der drei Verstöße nach diesem Gesetz strafbar. -/
theorem leichte_fahrlaessigkeit_nicht_strafbar (v : Verstoss) :
    hoechstmass v .leichtFahrlaessig = .nichtNachDiesemGesetz := by
  cases v <;> rfl

/-- **Satz:** Bei Vorsatz ist das Höchstmaß bei jedem der drei Verstöße doppelt so hoch wie bei grober Fahrlässigkeit
    (§ 29 Abs 2, § 30 Abs 2, § 31 Abs 2: 200 000 zu 100 000 Euro, 20 000 zu 10 000 Euro). -/
theorem vorsatz_doppelt (v : Verstoss) :
    ∃ d c, hoechstmass v .vorsatz = .hoechstens d ∧ hoechstmass v .grobFahrlaessig = .hoechstens c ∧ d = 2 * c := by
  cases v <;> exact ⟨_, _, rfl, rfl, rfl⟩

/-- **Beispiel:** Eine versäumte Meldung für 2026 aus Vorsatz: Höchstmaß 200 000 Euro (§ 30 Abs 2). -/
example : hoechstmass .meldung .vorsatz = .hoechstens 20000000 := rfl

/-- **Beispiel:** Eine Sorgfaltspflicht grob fahrlässig verletzt: Höchstmaß 10 000 Euro (§ 31 Abs 2). -/
example : hoechstmass .sorgfalt .grobFahrlaessig = .hoechstens 1000000 := rfl

/-- **Beispiel:** Eine Tat im Jahr 2022 wird nach diesem Gesetz nicht geahndet: `none`. -/
example : ahndungFuer 2022 .meldung .vorsatz = none := rfl

/-- **Beispiel:** Eine Registrierung mit leichter Fahrlässigkeit verletzt: nach diesem Gesetz nicht strafbar. -/
example : hoechstmass .registrierung .leichtFahrlaessig = .nichtNachDiesemGesetz := rfl

end AustrianLawLean.DPMG
