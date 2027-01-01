import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Dienstrechtsgesetz 1994: Ausmaß des Erholungsurlaubes der Beamten (§§ 70 bis 72, 77)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000360, geltende Fassung am 1. Jänner 2027: § 70 (`LKT40020605`, seit 1. Dezember 2025),
§ 71 (`LKT40013454`), § 72 (`LKT40013455`), § 77 (`LKT40015357`, seit 1. März 2021). Frühere Fassungen des § 70: `LKT40018558`
(1. Dezember 2023 bis 30. November 2025; anders nur Abs 6 zum Dienstalter) und `LKT40013453` (bis 30. November 2023; Abs 3
nannte § 82 noch nicht). § 77 bis 28. Februar 2021 (`LKT40013461`) hatte dieselben Stunden und nannte in Abs 1 Z 1 das
Heeresversorgungsgesetz statt des Heeresentschädigungsgesetzes. Das Modell rechnet Urlaubsjahre ab 2024; für frühere
liefern die Funktionen mit Urlaubsjahr `none`. Art. II Abs 6 des Gesetzes zu LGBl. Nr. 65/2025 (Anhang) ordnet die
Neuberechnung des Dienstalters ab dem Kalenderjahr 2026 an, sofern das Urlaubsausmaß dadurch nicht sinkt; § 305b Abs 1
setzt § 70 Abs 1 und 6 für seit 1. Juni 1985 Aufgenommene rückwirkend in Kraft. Beides betrifft das Dienstalter, das hier
Eingabe ist.

## Quellen

§ 70 Abs 1: „Das Urlaubsausmaß beträgt in jedem Kalenderjahr: 1. 224 Stunden bei einem Dienstalter von weniger als 28 Jahren; 2. 264 Stunden a) bei einem Dienstalter von 28 Jahren, b) für den Beamten der Allgemeinen Verwaltung der Dienstklasse VIII oder IX.“
§ 70 Abs 2: „… beträgt das Urlaubsausmaß für jeden begonnenen Monat des Dienstverhältnisses ein Zwölftel des jährlichen Ausmaßes.“
§ 70 Abs 3: „… so gebührt ein Erholungsurlaub, soweit er noch nicht verbraucht worden ist, in dem Ausmaß, das dem um die Dauer dieser Zeiten verkürzten Kalenderjahr entspricht.“
§ 70 Abs 4: „Ergeben sich bei der Ermittlung des Urlaubsausmaßes gemäß Abs. 2 und 3 Teile von Stunden, so sind sie auf ganze Stunden aufzurunden.“
§ 70 Abs 5: „Stichtag für die Ermittlung des Urlaubsausmaßes ist jeweils der 1. Juli. Das für das höhere Urlaubsausmaß maßgebende Dienstalter gilt auch dann als am 1. Juli erreicht, wenn es vor Ablauf des dem Stichtag folgenden 30. September vollendet wird.“
§ 77 Abs 2: „Das im Abs. 1 genannte Ausmaß von 16 Stunden erhöht sich bei einer Minderung der Erwerbsfähigkeit von mindestens 40 v.H. auf 32 Stunden, 50 v.H. auf 40 Stunden, 60 v.H. auf 48 Stunden.“
§ 77 Abs 3: „Der blinde Beamte hat jedenfalls Anspruch auf Erhöhung des Urlaubsausmaßes um 48 Stunden.“

## Lesarten

* **Dienstalter von 28 Jahren** heißt ‚mindestens 28 Jahre‘, weil Z 1 ‚weniger als 28 Jahre‘ nennt.
* **Vor Ablauf des 30. September** schließt den 30. September ein.
* **Erhöhung nach § 77 Abs 2** setzt eine Voraussetzung nach Abs 1 voraus (‚Das im Abs. 1 genannte Ausmaß … erhöht sich‘); Blindheit
  wirkt ohne sie (‚jedenfalls‘).
* **Monate** (§ 70 Abs 2) sind eine Eingabe. Ob die begonnenen Monate vom Tag des Dienstbeginns an oder als Kalendermonate
  zählen, sagt der Text nicht.
* Ob die Erhöhung nach § 77 in das Ausmaß nach § 70 Abs 2 oder 3 einfließt, sagt der Text nicht: `zwoelftel` und `verkuerzt`
  nehmen das jährliche Ausmaß als Eingabe.
* Zwölftel, Verkürzung, Änderung und § 77 hängen nicht vom Jahr ab: § 70 Abs 2 bis 4 lauten seit 1. Dezember 2023 gleich
  (Abs 3 kam um § 82 erweitert), §§ 71 und 72 haben keine frühere Fassung.
* Der Verbrauch, auf den § 70 Abs 3 verweist (‚soweit er noch nicht verbraucht worden ist‘), ist nicht abgezogen.

## Befunde

* Das jährliche Ausmaß nach § 70 Abs 1 ist nur 224 oder 264 Stunden (`grundAusmass_werte`).
* Zwölf begonnene Monate geben das volle Ausmaß, und die Aufrundung kürzt nie (`zwoelftel_voll`, `zwoelftel_nie_weniger`).
* Wer das 28. Jahr des Dienstalters am 30. September vollendet, hat die 264 Stunden schon in diesem Jahr, wer es am 1. Oktober
  vollendet, erst im nächsten (Beispiele).

## Rechtsprechung

RIS-Suche am 1. Jänner 2027 (VwGH, Rechtssätze zu § 70 und § 77 K-DRG 1994): kein Treffer.

## Nicht modelliert

@nicht-modelliert 20000360/p70/abs6: Bestimmung des Dienstalters nach den Vorrückungsregeln (§§ 143 ff.); hier Eingabe.
@nicht-modelliert 20000360/p70/abs7: Anrechnung der Dienstplanstunden als verbraucht; Stunden sind Eingabe.
@nicht-modelliert 20000360/p72/abs2: Verfall eines Guthabens nach dem Recht des Vertragsdienstverhältnisses.

* § 70 Abs 6 und 7 (was zum Dienstalter zählt; Anrechnung der Stunden nach Dienstplan): Dienstalter und Stunden sind Eingaben.
* § 70 Abs 2 und 3 im selben Jahr (Dienstbeginn und Karenz): der Text ordnet keine Reihenfolge, keine Funktion dafür.
* § 72 Abs 2 (Urlaubsguthaben aus dem Vertragsdienstverhältnis): Verfall nach dem Recht des Vertragsdienstes.
-/
-- Modultabelle: §§ 70 bis 72, 77 K-DRG 1994: Urlaubsausmaß | `zwoelftel_voll`, `gesamt_hoechstens`

namespace AustrianLawLean.KtnDRG.Urlaub

open AustrianLawLean.Grundlagen

/-- Das erste Urlaubsjahr, für das das Modell rechnet (siehe Geltungsbeginn). -/
def geltungsbeginnUrlaubsjahr : Nat := 2024

/-- § 70 Abs 5 zweiter Satz: ob das 28. Jahr des Dienstalters, vollendet am Tag `vollendet28`, für das Urlaubsjahr `jahr`
schon zählt, also vor Ablauf des 30. September. @key 20000360/p70/abs5 -/
def dienstalterErreicht (jahr : Nat) (vollendet28 : Datum) : Bool :=
  Datum.le vollendet28 ⟨jahr, 9, 30⟩

/-- § 70 Abs 1: das Ausmaß in Stunden im Urlaubsjahr `jahr`. `vollendet28` ist der Tag, an dem das Dienstalter 28 Jahre
erreicht, `klasseVIIIoderIX` die Dienstklasse VIII oder IX der Allgemeinen Verwaltung. Vor 2024 `none`.
@key 20000360/p70/abs1 -/
def grundAusmass (jahr : Nat) (vollendet28 : Datum) (klasseVIIIoderIX : Bool) : Option Nat :=
  if jahr < geltungsbeginnUrlaubsjahr then none
  else if dienstalterErreicht jahr vollendet28 || klasseVIIIoderIX then some 264 else some 224

/-- § 70 Abs 2 und 4: im Jahr des Beginns, des Endes vor Jahresablauf oder des Ruhestandes ein Zwölftel je begonnenen
Monat, auf ganze Stunden aufgerundet. Mehr als zwölf Monate gibt es nicht: `none`.
@key 20000360/p70/abs2
@key 20000360/p70/abs4 -/
def zwoelftel (jahresausmass monate : Nat) : Option Nat :=
  if monate > 12 then none else some ((jahresausmass * monate + 11) / 12)

/-- § 70 Abs 3 und 4: das Ausmaß für ein um `ausfallTage` verkürztes Kalenderjahr mit `jahresTage` Tagen, auf ganze
Stunden aufgerundet. Unmögliche Eingaben: `none`.
@key 20000360/p70/abs3 -/
def verkuerzt (jahresausmass jahresTage ausfallTage : Nat) : Option Nat :=
  if (jahresTage ≠ 365 ∧ jahresTage ≠ 366) ∨ ausfallTage > jahresTage then none
  else some ((jahresausmass * (jahresTage - ausfallTage) + (jahresTage - 1)) / jahresTage)

/-- § 72 Abs 1: wer unmittelbar vor der Ernennung Vertragsbediensteter des Landes war, hat im ersten Jahr das volle
Ausmaß, vermindert um den für dasselbe Jahr schon verbrauchten Urlaub. @key 20000360/p72/abs1 -/
def nachVertragsdienst (jahresausmass schonVerbraucht : Nat) : Nat :=
  jahresausmass - schonVerbraucht

/-- § 77 Abs 1 bis 3: die Erhöhung in Stunden, beurteilt am 1. Juli. `grund` heißt: eine der Voraussetzungen des Abs 1
Z 1 bis 4 liegt vor; `mde` ist die Minderung der Erwerbsfähigkeit in Prozent. @key 20000360/p77/abs1
@key 20000360/p77/abs2
@key 20000360/p77/abs3 -/
def zuschlag (grund : Bool) (mde : Nat) (blind : Bool) : Option Nat :=
  if mde > 100 then none
  else if blind then some 48
  else if !grund then some 0
  else if 60 ≤ mde then some 48
  else if 50 ≤ mde then some 40
  else if 40 ≤ mde then some 32
  else some 16

/-- § 70 Abs 1 und § 77: das jährliche Ausmaß samt Erhöhung. -/
def gesamtAusmass (jahr : Nat) (vollendet28 : Datum) (klasse grund : Bool) (mde : Nat) (blind : Bool) : Option Nat :=
  match grundAusmass jahr vollendet28 klasse, zuschlag grund mde blind with
  | some a, some z => some (a + z)
  | _, _ => none

/-- § 71 Abs 1: bei herabgesetzter Wochendienstzeit, Dienstfreistellung, Außerdienststellung, Teilzeit nach
Elternschutzrecht oder verlängertem Dienstplan ändert sich das Ausmaß (samt § 77) entsprechend dem über das ganze
Kalenderjahr gemessenen durchschnittlichen Beschäftigungsausmaß `anteil` (1 = volle Wochendienstzeit; § 71 Abs 2).
Eine Dienstfreistellung nach dem Landes-Personalvertretungsgesetz ändert nichts (Z 2 lit a): dann ist `anteil` 1. Keine
Rundung angeordnet. Ein Anteil von null oder weniger: `none`.
@key 20000360/p71/abs1
@key 20000360/p71/abs2 -/
def geaendert (ausmass : Nat) (anteil : Rat) : Option Rat :=
  if anteil ≤ 0 then none else some ((ausmass : Rat) * anteil)

/-! ## Sätze -/

theorem grundAusmass_werte (jahr : Nat) (d : Datum) (k : Bool) (h : 2024 ≤ jahr) :
    grundAusmass jahr d k = some 224 ∨ grundAusmass jahr d k = some 264 := by
  unfold grundAusmass geltungsbeginnUrlaubsjahr
  rw [ite_eq_right (by omega)]
  split <;> simp

/-- Wer zu Dienstklasse VIII oder IX gehört, hat unabhängig vom Dienstalter 264 Stunden. -/
theorem klasse_immer_hoeher (jahr : Nat) (d : Datum) (h : 2024 ≤ jahr) : grundAusmass jahr d true = some 264 := by
  unfold grundAusmass geltungsbeginnUrlaubsjahr
  rw [ite_eq_right (by omega)]
  simp

theorem zwoelftel_voll (a : Nat) : zwoelftel a 12 = some a := by
  unfold zwoelftel
  rw [ite_eq_right (by omega)]
  congr 1
  omega

theorem zwoelftel_nie_weniger (a m h : Nat) (hz : zwoelftel a m = some h) : a * m ≤ 12 * h := by
  unfold zwoelftel at hz
  split at hz
  · cases hz
  · cases hz; omega

/-- Die Erhöhung nach § 77 ist nie mehr als 48 Stunden. -/
theorem zuschlag_hoechstens (g b : Bool) (m z : Nat) (h : zuschlag g m b = some z) : z ≤ 48 := by
  revert h
  unfold zuschlag
  repeat' split
  all_goals intro h; cases h <;> omega

theorem gesamt_hoechstens (jahr : Nat) (d : Datum) (k g b : Bool) (m s : Nat)
    (h : gesamtAusmass jahr d k g m b = some s) : s ≤ 312 := by
  unfold gesamtAusmass at h
  split at h
  · rename_i a z ha hz
    cases h
    have h2 := zuschlag_hoechstens g b m z hz
    have h1 : a ≤ 264 := by
      unfold grundAusmass at ha
      split at ha
      · cases ha
      · split at ha <;> cases ha <;> omega
    omega
  · cases h

/-! ## Beispiele an den Grenzen -/

example : grundAusmass 2027 ⟨2027, 9, 30⟩ false = some 264 := by decide +kernel
example : grundAusmass 2027 ⟨2027, 10, 1⟩ false = some 224 := by decide +kernel
example : grundAusmass 2023 ⟨2010, 1, 1⟩ false = none := by decide +kernel
example : grundAusmass 2024 ⟨2010, 1, 1⟩ false = some 264 := by decide +kernel
example : zwoelftel 224 1 = some 19 := by decide
example : zwoelftel 224 3 = some 56 := by decide
example : zwoelftel 264 7 = some 154 := by decide
example : zwoelftel 224 13 = none := by decide
example : zwoelftel 224 0 = some 0 := by decide
example : verkuerzt 224 365 0 = some 224 := by decide
example : verkuerzt 224 365 183 = some 112 := by decide
example : verkuerzt 224 365 365 = some 0 := by decide
example : verkuerzt 224 365 366 = none := by decide
example : verkuerzt 224 364 0 = none := by decide
example : verkuerzt 224 366 183 = some 112 := by decide
example : nachVertragsdienst 224 80 = 144 := by decide
example : zuschlag true 39 false = some 16 := by decide
example : zuschlag true 40 false = some 32 := by decide
example : zuschlag true 50 false = some 40 := by decide
example : zuschlag true 60 false = some 48 := by decide
example : zuschlag false 60 false = some 0 := by decide
example : zuschlag false 0 true = some 48 := by decide
example : zuschlag true 101 false = none := by decide
example : gesamtAusmass 2027 ⟨2040, 1, 1⟩ false true 55 false = some 264 := by decide +kernel
example : geaendert 224 (1/2) = some 112 := by decide +kernel
example : geaendert 224 0 = none := by decide +kernel
example : grundAusmass 2027 ⟨2050, 1, 1⟩ true = some 264 := klasse_immer_hoeher 2027 _ (by omega)
example : zwoelftel 224 12 = some 224 := zwoelftel_voll 224

end AustrianLawLean.KtnDRG.Urlaub
