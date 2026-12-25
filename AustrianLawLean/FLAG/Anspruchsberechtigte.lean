import AustrianLawLean.Grundlagen.Datum

/-!
# Vorrang bei gemeinsamem Haushalt und Verzicht (§ 2a FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 2a FLAG 1967 (`NOR12095458`, ab 1. Juli 1995; Gesetzesnummer 10008220).

Zitate:
* **§ 2a Abs 1:** „Gehört ein Kind zum gemeinsamen Haushalt der Eltern, so geht der Anspruch des Elternteiles, der den Haushalt
  überwiegend führt, dem Anspruch des anderen Elternteiles vor. Bis zum Nachweis des Gegenteils wird vermutet, daß die Mutter den
  Haushalt überwiegend führt.“
* **§ 2a Abs 2:** „In den Fällen des Abs. 1 kann der Elternteil, der einen vorrangigen Anspruch hat, zugunsten des anderen
  Elternteiles verzichten. Der Verzicht kann auch rückwirkend abgegeben werden, allerdings nur für Zeiträume, für die die
  Familienbeihilfe noch nicht bezogen wurde. Der Verzicht kann widerrufen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`vorrang` rechnet ab dem 1. Juli 1995 (RIS-Fassung des § 2a, `NOR12095458`); davor `none`. Übergangsbestimmungen zu § 2a wurden
in § 55 gesucht und keine gefunden.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamLAG 1967 §2a" --gericht Vwgh` (15 Treffer, 10 gezeigt).
**VwGH Ra 2023/16/0018, 12. 6. 2026** (`ECLI:AT:VWGH:2026:RA2023160018.L02`): § 2a regelt den Fall, dass das Kind dem
gemeinsamen Haushalt beider Elternteile angehört; auf den Wechsel des Haushalts innerhalb eines Monats wird die Wertung nach dem
Rechtssatz per Analogie angewendet (nicht modelliert). **VwGH 2011/16/0195, 29. 4. 2013**
(`ECLI:AT:VWGH:2013:2011160195.X02`): Ein gemeinsamer Haushalt wird durch nicht allzu lange, durch die Lebensumstände bedingte
Unterbrechungen nicht beseitigt. Ob ein gemeinsamer Haushalt besteht, ist deshalb eine Eingabe.

## Befunde

* **Vermutung zugunsten der Mutter (`ohne_nachweis_mutter`):** Ohne Nachweis geht der Anspruch der Mutter vor, auch wenn der
  Vater den Haushalt führt, solange das nicht nachgewiesen ist.
* **Verzicht dreht den Vorrang (`verzicht_dreht`):** Ein Verzicht gibt den Vorrang dem anderen Elternteil, der Widerruf stellt
  ihn wieder her. Ob für den Monat noch verzichtet werden konnte (§ 2a Abs 2 Satz 2), prüft `verzichtZulaessig` getrennt; der
  Aufrufer setzt `verzichtet` nur, wenn das zutrifft.

## Nicht modelliert

* @nicht-modelliert 10008220/p2a/abs2/satz4: Anmerkung des RIS zum aufgehobenen Abs 3, ohne Regelung.
* Eltern, von denen keiner die Mutter ist (die Vermutung nennt nur die Mutter): Der Typ `Elternteil` stellt diesen Fall nicht dar.
* Der Wechsel des Haushalts innerhalb eines Monats (VwGH Ra 2023/16/0018, Analogie), die Frage, ob eine Erklärung ein Verzicht ist
  (VwGH 2012/16/0047), und Unionsrecht (Verordnung (EG) 883/2004), das eine andere Rangfolge ergeben kann.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 2a FLAG 1967: Vorrang bei gemeinsamem Haushalt, Verzicht | `ohne_nachweis_mutter`, `verzicht_dreht`

namespace AustrianLawLean.FLAG.Anspruchsberechtigte

open AustrianLawLean.Grundlagen

/-- Die Rolle des Elternteils. -/
inductive Elternteil where
  | mutter
  | vater
  deriving DecidableEq, Repr

/-- Der andere Elternteil. -/
def Elternteil.anderer : Elternteil → Elternteil
  | .mutter => .vater
  | .vater => .mutter

/-- § 2a ab 1. Juli 1995 (frühere Fassungen nicht gelesen). -/
def abFassung : Datum := ⟨1995, 7, 1⟩

/-- Die Lage eines Kindes im gemeinsamen Haushalt der Eltern. `nachgewiesen`: Wer den Haushalt nachweislich überwiegend führt
    (`none`: kein Nachweis). `verzichtet`: Hat der Vorrangige zugunsten des anderen verzichtet (und nicht widerrufen)? -/
structure Haushalt where
  gemeinsam : Bool
  nachgewiesen : Option Elternteil
  verzichtet : Bool

/-- § 2a Abs 1 Satz 2: Wer den Haushalt überwiegend führt, nach der Vermutung. -/
def fuehrt (h : Haushalt) : Elternteil := h.nachgewiesen.getD .mutter

/-- § 2a Abs 1 und 2: Wessen Anspruch geht vor? `none`: vor dem 1. Juli 1995 oder ohne gemeinsamen Haushalt (§ 2a gilt nicht,
    dort entscheidet die Haushaltszugehörigkeit nach § 2 Abs 2).

    @key 10008220/p2a/abs1
    @key 10008220/p2a/abs2/satz1 -/
def vorrang (stichtag : Datum) (h : Haushalt) : Option Elternteil :=
  if Datum.lt stichtag abFassung || !h.gemeinsam then none
  else some (if h.verzichtet then (fuehrt h).anderer else fuehrt h)

/-- § 2a Abs 2 Satz 2 und 3: Kann für einen Monat (noch) verzichtet werden? Nicht für Zeiträume, für die schon bezogen wurde.

    @key 10008220/p2a/abs2/satz2 -/
def verzichtZulaessig (schonBezogen : Bool) : Bool := !schonBezogen

/-- Ohne Nachweis geht der Anspruch der Mutter vor (`Vermutung`). -/
theorem ohne_nachweis_mutter (s : Datum) (hs : Datum.lt s abFassung = false) :
    vorrang s ⟨true, none, false⟩ = some .mutter := by
  simp [vorrang, hs, fuehrt]

/-- Der Verzicht dreht den Vorrang um, der Widerruf (`verzichtet := false`) stellt ihn wieder her.

    @key 10008220/p2a/abs2/satz3 -/
theorem verzicht_dreht (s : Datum) (n : Option Elternteil) (hs : Datum.lt s abFassung = false) :
    vorrang s ⟨true, n, true⟩ = (vorrang s ⟨true, n, false⟩).map Elternteil.anderer := by
  simp [vorrang, hs, fuehrt]

/-- Ausgewiesen (entfaltet nur `verzichtZulaessig`): kein Verzicht für schon bezogene Monate. -/
theorem verzicht_nie_fuer_bezogene : verzichtZulaessig true = false ∧ verzichtZulaessig false = true := ⟨rfl, rfl⟩

example : vorrang ⟨2026, 12, 25⟩ ⟨true, none, false⟩ = some .mutter :=
  ohne_nachweis_mutter _ (by decide)
example : vorrang ⟨2026, 12, 25⟩ ⟨true, some .vater, false⟩ = some .vater := by decide
example : vorrang ⟨2026, 12, 25⟩ ⟨true, some .vater, true⟩ = some .mutter := by decide
example : vorrang ⟨2026, 12, 25⟩ ⟨false, none, false⟩ = none := by decide
example : vorrang ⟨1995, 6, 30⟩ ⟨true, none, false⟩ = none := by decide
example : vorrang ⟨1995, 7, 1⟩ ⟨true, none, false⟩ = some .mutter := by decide

end AustrianLawLean.FLAG.Anspruchsberechtigte
