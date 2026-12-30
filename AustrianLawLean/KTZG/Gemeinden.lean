import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Tierzuchtgesetz 2020: Pflichten der Gemeinden (§ 14)

Gesetzesnummer `20000373`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 14 (`LKT40014846`). Seit dem 29. Juli 2020.

§ 14 Abs 2 K-TZG 2020 (Auszug): „in der Höhe von 5,00 Euro je Samenportion bei Rindern, in der Höhe von 4,50 Euro je Samenportion bei allen anderen Tieren zu den Samenkosten für die künstliche Besamung zu leisten.“

Geld in Cent. Alle Pflichten stehen „im Rahmen“ des Unionsrechts über De-minimis-Beihilfen im Agrarsektor; das prüft das Modell
nicht. Für die Pferdezucht gelten Abs 1 und 2 nicht.

Lesarten: „Ab dem 18. Lebensmonat“ beginnt mit 17 vollendeten Lebensmonaten (`Datum.plusMonate`). Erreicht ein Rind diesen
Tag erst im Lauf des Kalenderjahres, sagt der Text nicht, ob der Jahresbeitrag ganz, anteilig oder gar nicht zusteht (offen).

## Geltungsbeginn

Seit 29. Juli 2020 (§ 21 Abs 1). Das RIS führt für § 14 keine frühere Fassung.

## Nicht modelliert

* Die De-minimis-Grenzen.
* § 14 Abs 4 (Verordnung der Landesregierung, außer dem Höchstbetrag je Stute), Abs 6 (Deck- und Stutenumlagen).
* Ob die Gemeinde ein männliches Zuchttier tatsächlich braucht (Verhältniszahlen nach Abs 4 lit a).

## Rechtsprechung

Keine: Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).

Eine Wortsuche nach ‚Vatertierhaltung‘ (VwGH, LVwG, VfGH, Justiz; 30. Dezember 2026) fand keinen Treffer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 K-TZG 2020 (Beitrag je Samenportion 5 bzw. 4,50 Euro, Jahresbeitrag 12 Euro, Stutenbeitrag höchstens 72 Euro) | `alternative_hoechstens_zwoelf`

namespace AustrianLawLean.KTZG.Gemeinden

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tierart, für die besamt oder gedeckt wird. -/
inductive Tier where
  | rind
  | pferd
  | schweinSchafZiege
  /-- Ein Tier außerhalb des Geltungsbereichs (§ 1 Abs 2: Rinder, Schweine, Schafe, Ziegen, Equiden). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 21 Abs 1: seit diesem Tag gilt das Gesetz. -/
def inkraft : Datum := ⟨2020, 7, 29⟩

/-- Der Beitrag, den § 14 verlangt: ein Betrag in Cent, keine Pflicht (Pferdezucht) oder offen (vor dem Inkrafttreten). -/
inductive Beitrag where
  | cent (betrag : Nat)
  | keinePflicht
  | offen
  deriving DecidableEq, Repr

/-- § 14 Abs 1: Muss die Gemeinde am `stichtag` dafür sorgen, dass männliche Zuchttiere zum Decken zur Verfügung stehen?
    Nicht in der Pferdezucht.
    @key p14/abs1 -/
def vatertierPflicht (stichtag : Datum) (tier : Tier) : Wertung :=
  if Datum.lt stichtag inkraft then .offen else if tier = .pferd || tier = .sonstiges then .nein else .ja

/-- § 14 Abs 2: Der Beitrag zu den Samenkosten je Samenportion bei einer Besamung am `stichtag`: 500 Cent bei Rindern, 450
    bei Schweinen, Schafen und Ziegen, keine Pflicht in der Pferdezucht. Die Pflicht besteht gegenüber landwirtschaftlichen
    Betrieben (`betrieb`); ob die Gemeinde stattdessen den Jahresbeitrag wählt, ist ihre Sache (`alternativeCent`).
    @key p14/abs2 -/
def samenBeitrag (stichtag : Datum) (betrieb : Bool) (tier : Tier) : Beitrag :=
  if Datum.lt stichtag inkraft then .offen
  else if !betrieb then .keinePflicht
  else match tier with
    | .rind => .cent 500
    | .schweinSchafZiege => .cent 450
    | .pferd => .keinePflicht
    | .sonstiges => .keinePflicht

/-- § 14 Abs 2 Satz 3: Der alternative Beitrag: 1 200 Cent je Kalenderjahr für jedes deckfähige weibliche Rind ab dem 18.
    Lebensmonat. Zählt das Rind mit dem Geburtsdatum `geburt` im Jahr `jahr`? Das Jahr 2020 und frühere: offen (das Gesetz
    gilt erst seit 29. Juli 2020).
    @key p14/abs2 -/
def rindZaehlt (deckfaehig : Bool) (geburt : Datum) (jahr : Nat) : Wertung :=
  if jahr ≤ 2020 then .offen
  else if !deckfaehig then .nein
  else if Datum.le (Datum.plusMonate geburt 17) ⟨jahr, 1, 1⟩ then .ja
  else if Datum.lt ⟨jahr, 12, 31⟩ (Datum.plusMonate geburt 17) then .nein
  else .offen

/-- § 14 Abs 5: Die Gemeinden dürfen höhere Beiträge zu den Samenkosten leisten. Genügt `betrag` Cent je Portion? Ohne
    gesetzliche Pflicht ist nichts zu prüfen (`none`), ebenso vor dem Inkrafttreten.
    @key p14/abs5 -/
def samenBeitragReicht (stichtag : Datum) (betrieb : Bool) (tier : Tier) (betrag : Nat) : Option Bool :=
  match samenBeitrag stichtag betrieb tier with
  | .cent c => some (c ≤ betrag)
  | _ => none

/-- Die Alternative: Jahresbeitrag in Cent für `rinder` zählende Rinder.
    @key p14/abs2 -/
def alternativeCent (rinder : Nat) : Nat := 1200 * rinder

/-- § 14 Abs 4 lit b: Der Beitrag je Stute an die Landwirtschaftskammer, den die Verordnung festsetzt, darf 72 Euro nicht
    übersteigen.
    @key p14/abs4/litb -/
def stutenBeitragZulaessig (cent : Nat) : Bool := cent ≤ 7200

/-- Die Alternative ist bei genau einem Samen je Rind und Jahr höher als der Beitrag je Portion, ab drei Portionen niedriger:
    Zwölf Euro sind weniger als drei Portionen zu fünf Euro. -/
theorem alternative_hoechstens_zwoelf :
    alternativeCent 1 = 1200 ∧ 2 * 500 < alternativeCent 1 ∧ alternativeCent 1 < 3 * 500 := by
  decide

example : samenBeitrag ⟨2026, 6, 1⟩ true .rind = .cent 500 ∧ samenBeitrag ⟨2026, 6, 1⟩ true .schweinSchafZiege = .cent 450 ∧
    samenBeitrag ⟨2026, 6, 1⟩ true .pferd = .keinePflicht ∧ samenBeitrag ⟨2020, 7, 28⟩ true .rind = .offen ∧
    vatertierPflicht ⟨2026, 6, 1⟩ .pferd = .nein ∧ vatertierPflicht ⟨2026, 6, 1⟩ .rind = .ja ∧
    samenBeitragReicht ⟨2026, 6, 1⟩ true .rind 499 = some false ∧ samenBeitragReicht ⟨2026, 6, 1⟩ true .rind 500 = some true ∧
    samenBeitragReicht ⟨2026, 6, 1⟩ true .pferd 0 = none ∧ stutenBeitragZulaessig 7200 = true ∧ stutenBeitragZulaessig 7201 = false := by
  decide +kernel

example : rindZaehlt true ⟨2024, 8, 1⟩ 2026 = .ja ∧ rindZaehlt true ⟨2024, 9, 1⟩ 2026 = .offen ∧
    rindZaehlt true ⟨2025, 7, 31⟩ 2026 = .offen ∧ rindZaehlt true ⟨2025, 8, 1⟩ 2026 = .nein ∧
    rindZaehlt false ⟨2020, 1, 1⟩ 2026 = .nein ∧ rindZaehlt true ⟨2018, 1, 1⟩ 2020 = .offen := by
  decide +kernel

example : samenBeitrag ⟨2026, 6, 1⟩ false .rind = .keinePflicht ∧ samenBeitrag ⟨2026, 6, 1⟩ true .sonstiges = .keinePflicht ∧
    vatertierPflicht ⟨2026, 6, 1⟩ .sonstiges = .nein := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p14/abs3: Beitrag je Stute, dessen Höhe die Verordnung festsetzt; der Höchstbetrag ist bei Abs 4 lit b modelliert.
@nicht-modelliert p14/abs6: Ermächtigung zu Umlagen nach dem Finanz-Verfassungsgesetz ohne Betrag.
-/

end AustrianLawLean.KTZG.Gemeinden
