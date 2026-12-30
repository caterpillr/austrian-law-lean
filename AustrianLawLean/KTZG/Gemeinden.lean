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

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG Ktn 2020‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Eine Wortsuche nach ‚Vatertierhaltung‘ (VwGH, LVwG, VfGH, Justiz; 30. Dezember 2026) fand keinen Treffer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 K-TZG 2020 (Beitrag je Samenportion 5 bzw. 4,50 Euro, Jahresbeitrag 12 Euro, Stutenbeitrag höchstens 72 Euro) | `samenBeitrag_pferd_nie`

namespace AustrianLawLean.KTZG.Gemeinden

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tierart, für die besamt oder gedeckt wird. -/
inductive Tier where
  | rind
  | pferd
  | schweinSchafZiege
  /-- Ein Esel (Equide). Ob seine Zucht zur ‚Pferdezucht‘ zählt, sagt der Text nicht. -/
  | esel
  /-- Ein Tier außerhalb des Geltungsbereichs (§ 1 Abs 2 verweist auf Art. 2 Z 1 der Verordnung (EU) 2016/1012: Rinder,
      Schweine, Schafe, Ziegen, Equiden). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 21 Abs 1: seit diesem Tag gilt das Gesetz. -/
def inkraft : Datum := ⟨2020, 7, 29⟩

/-- Der Beitrag, den § 14 verlangt: ein Betrag in Cent, keine Pflicht oder offen (vor dem Inkrafttreten; Esel). -/
inductive Beitrag where
  | cent (betrag : Nat)
  | keinePflicht
  | offen
  deriving DecidableEq, Repr

/-- § 14 Abs 1: Muss die Gemeinde am `stichtag` dafür sorgen, dass männliche Zuchttiere zum Decken zur Verfügung stehen?
    Nicht in der Pferdezucht.
    @key p14@LKT40014846/abs1 -/
def vatertierPflicht (stichtag : Datum) (tier : Tier) : Wertung :=
  if Datum.lt stichtag inkraft then .offen
  else match tier with
    | .rind | .schweinSchafZiege => .ja
    | .pferd | .sonstiges => .nein
    | .esel => .offen

/-- § 14 Abs 2: Der Beitrag zu den Samenkosten je Samenportion bei einer Besamung am `stichtag`: 500 Cent bei Rindern, 450
    bei Schweinen, Schafen und Ziegen, keine Pflicht in der Pferdezucht, bei Eseln offen. Die Pflicht besteht gegenüber
    landwirtschaftlichen Betrieben (`betrieb`). `jahresbeitrag`: Die Gemeinde leistet stattdessen den Beitrag je Rind und Jahr
    (`alternativeCent`); dann schuldet sie für Rinder keinen Betrag je Portion (Lesart: Die Alternative ersetzt nur den
    Beitrag für Rinder).
    @key p14@LKT40014846/abs2 -/
def samenBeitrag (stichtag : Datum) (betrieb jahresbeitrag : Bool) (tier : Tier) : Beitrag :=
  if Datum.lt stichtag inkraft then .offen
  else if !betrieb then .keinePflicht
  else match tier with
    | .rind => if jahresbeitrag then .keinePflicht else .cent 500
    | .schweinSchafZiege => .cent 450
    | .pferd => .keinePflicht
    | .sonstiges => .keinePflicht
    | .esel => .offen

/-- § 14 Abs 2 Satz 3: Der alternative Beitrag: 1 200 Cent je Kalenderjahr für jedes deckfähige weibliche Rind ab dem 18.
    Lebensmonat. Zählt das Rind mit dem Geburtsdatum `geburt` im Jahr `jahr`? Das Jahr 2020 und frühere: offen (das Gesetz
    gilt erst seit 29. Juli 2020).
    @key p14@LKT40014846/abs2 -/
def rindZaehlt (deckfaehig : Bool) (geburt : Datum) (jahr : Nat) : Wertung :=
  if jahr ≤ 2020 then .offen
  else if !deckfaehig then .nein
  else if Datum.le (Datum.plusMonate geburt 17) ⟨jahr, 1, 1⟩ then .ja
  else if Datum.lt ⟨jahr, 12, 31⟩ (Datum.plusMonate geburt 17) then .nein
  else .offen

/-- § 14 Abs 5: Die Gemeinden dürfen höhere Beiträge zu den Samenkosten leisten. Genügt `betrag` Cent je Portion? Ohne
    gesetzliche Pflicht ist nichts zu prüfen (`none`), ebenso vor dem Inkrafttreten.
    @key p14@LKT40014846/abs5 -/
def samenBeitragReicht (stichtag : Datum) (betrieb jahresbeitrag : Bool) (tier : Tier) (betrag : Nat) : Option Bool :=
  match samenBeitrag stichtag betrieb jahresbeitrag tier with
  | .cent c => some (c ≤ betrag)
  | _ => none

/-- Die Alternative: Jahresbeitrag in Cent für `rinder` zählende Rinder.
    @key p14@LKT40014846/abs2 -/
def alternativeCent (rinder : Nat) : Nat := 1200 * rinder

/-- § 14 Abs 4 lit b: Der Beitrag je Stute an die Landwirtschaftskammer, den die Verordnung festsetzt, darf 72 Euro nicht
    übersteigen.
    @key p14@LKT40014846/abs4/litb -/
def stutenBeitragZulaessig (cent : Nat) : Bool := cent ≤ 7200

/-- Für die Pferdezucht verlangt § 14 Abs 2 zu keinem Tag und gegenüber niemandem einen Betrag je Samenportion. -/
theorem samenBeitrag_pferd_nie (t : Datum) (b j : Bool) (c : Nat) : samenBeitrag t b j .pferd ≠ .cent c := by
  unfold samenBeitrag
  split
  · simp
  · split <;> simp

example : samenBeitrag ⟨2026, 6, 1⟩ true false .rind = .cent 500 ∧ samenBeitrag ⟨2026, 6, 1⟩ true false .schweinSchafZiege = .cent 450 ∧
    samenBeitrag ⟨2026, 6, 1⟩ true false .pferd = .keinePflicht ∧ samenBeitrag ⟨2020, 7, 28⟩ true false .rind = .offen ∧
    vatertierPflicht ⟨2026, 6, 1⟩ .pferd = .nein ∧ vatertierPflicht ⟨2026, 6, 1⟩ .rind = .ja ∧
    samenBeitragReicht ⟨2026, 6, 1⟩ true false .rind 499 = some false ∧ samenBeitragReicht ⟨2026, 6, 1⟩ true false .rind 500 = some true ∧
    samenBeitragReicht ⟨2026, 6, 1⟩ true false .pferd 0 = none ∧ stutenBeitragZulaessig 7200 = true ∧ stutenBeitragZulaessig 7201 = false := by
  decide +kernel

example : rindZaehlt true ⟨2024, 8, 1⟩ 2026 = .ja ∧ rindZaehlt true ⟨2024, 9, 1⟩ 2026 = .offen ∧
    rindZaehlt true ⟨2025, 7, 31⟩ 2026 = .offen ∧ rindZaehlt true ⟨2025, 8, 1⟩ 2026 = .nein ∧
    rindZaehlt false ⟨2020, 1, 1⟩ 2026 = .nein ∧ rindZaehlt true ⟨2018, 1, 1⟩ 2020 = .offen := by
  decide +kernel

example : samenBeitrag ⟨2026, 6, 1⟩ false false .rind = .keinePflicht ∧ samenBeitrag ⟨2026, 6, 1⟩ true false .sonstiges = .keinePflicht ∧
    vatertierPflicht ⟨2026, 6, 1⟩ .sonstiges = .nein ∧ samenBeitrag ⟨2026, 6, 1⟩ true false .esel = .offen ∧
    vatertierPflicht ⟨2026, 6, 1⟩ .esel = .offen ∧ samenBeitrag ⟨2026, 6, 1⟩ true true .rind = .keinePflicht ∧
    samenBeitrag ⟨2026, 6, 1⟩ true true .schweinSchafZiege = .cent 450 ∧
    samenBeitragReicht ⟨2026, 6, 1⟩ true true .rind 499 = none := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p14@LKT40014846/abs3: Beitrag je Stute, dessen Höhe die Verordnung festsetzt; der Höchstbetrag ist bei Abs 4 lit b modelliert.
@nicht-modelliert p14@LKT40014846/abs4/satz1: Verordnungsermächtigung der Landesregierung; die Verordnung ist nicht gelesen.
@nicht-modelliert p14@LKT40014846/abs4/lita: Verhältniszahl, die erst die Verordnung festsetzt.
@nicht-modelliert p14@LKT40014846/abs4/litc: Förderungsvoraussetzungen, die erst die Verordnung festsetzt.
@nicht-modelliert p14@LKT40014846/abs4/litd: Förderungsvoraussetzungen, die erst die Verordnung festsetzt.
@nicht-modelliert p14@LKT40014846/abs4/lite: Nachweise, die erst die Verordnung festsetzt.
@nicht-modelliert p14@LKT40014846/abs4/litf: Aufgaben der Landwirtschaftskammer, die erst die Verordnung festsetzt.
@nicht-modelliert p14@LKT40014846/abs6: Ermächtigung zu Umlagen nach dem Finanz-Verfassungsgesetz ohne Betrag.
-/

end AustrianLawLean.KTZG.Gemeinden
