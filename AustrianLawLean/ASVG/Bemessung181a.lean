import AustrianLawLean.ASVG.BemessungUnfall
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bemessungsgrundlage in sonstigen Fällen und Monatsbetrag der Rente (§§ 181a, 182a ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 181a (`NOR12093669`), § 182a (`NOR12093672`).

Zitate:
* **§ 181a ASVG:**
  * § 181a Abs 1: „Für die gemäß § 8 Abs. 1 Z 3 lit. e, g und k in der Unfallversicherung Teilversicherten ist die Bemessungsgrundlage unter Bedachtnahme auf § 178 nach den §§ 179 bis 181 zu ermitteln.“
  * § 181a Abs 2 Satz 1: „Abs. 1 gilt entsprechend für die Ermittlung der Bemessungsgrundlage in den Fällen des § 176, wenn der Verletzte oder Getötete zur Zeit des Eintrittes des Versicherungsfalles in der Unfallversicherung versichert war.“
  * § 181a Abs 2 Satz 2: „Wenn der Versicherungsfall in Ausübung der den Mitgliedern der im § 176 Abs. 1 Z. 7 genannten Körperschaften (Vereinigungen) obliegenden Pflichten eingetreten ist, gilt im Falle einer zu diesem Zeitpunkt bestehenden Zusatzversicherung gemäß § 22a als Bemessungsgrundlage das 1½-fache des sich nach § 181 Abs. 1 jeweils ergebenden Betrages, sofern sich nicht aus der Anwendung der §§ 178 bis 181 eine höhere Bemessungsgrundlage ergibt.“
* **§ 182a ASVG:**
  * § 182a: „Die nach den Bestimmungen der §§ 205, 205a, 207, 215, 218 und 219 ermittelten Renten (Kinderzuschüsse) gebühren monatlich in der Höhe eines Vierzehntels des Jahresbetrages.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, OGH (Justiz): § 181a (2 Treffer, RS0110094 und RS0110072, beide zur Bemessung allgemein und schon in `ASVG/BemessungUnfall` verwendet), § 182a (0 Treffer unter dieser Norm). VwGH und VfGH nicht abgefragt.

## Spannungen

Keine festgestellt.

## Befunde

* Wer als Mitglied etwa einer freiwilligen Feuerwehr im Dienst verunglückt und eine Zusatzversicherung nach § 22a hat, bekommt mindestens das Eineinhalbfache des Betrags nach § 181 Abs 1 als Bemessungsgrundlage.

## Nicht modelliert

* Welcher Jahresbetrag nach § 181 Abs 1 gilt, ist Eingabe (die Beträge 2026 stehen in `ASVG/BemessungUnfall`).

**Annahmen:** (1) Geht das Eineinhalbfache nicht auf ganze Cent auf, gibt das Modell kein Ergebnis (der Text nennt keine Rundung). (2) Die Fassung des § 181a gilt ab 1. 8. 1996, die des § 182a ab 1. 6. 1981; davor keine Antwort.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 181a, 182a ASVG, OGH RS0110094, RS0110072 | `asvg_feuerwehr_anderthalb`, `asvg_vierzehntel`

namespace AustrianLawLean.ASVG.Bemessung181a

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Teilversicherte nach § 8 Abs 1 Z 3 und Fälle des § 176, soweit § 181a sie nennt. -/
inductive Fall where
  /-- § 8 Abs 1 Z 3 lit e, g oder k. -/
  | teilversichertEGK
  /-- Fall des § 176 (gleichgestellter Unfall); `versichert`: in der Unfallversicherung versichert zur
      Zeit des Eintritts des Versicherungsfalles. -/
  | fall176 (versichert : Bool)
  | sonst
  deriving DecidableEq, Repr

/-- § 181a Abs 1 und Abs 2 Satz 1: Ist die Bemessungsgrundlage unter Bedachtnahme auf § 178 nach den
    §§ 179 bis 181 zu ermitteln? `some true` in den genannten Fällen, sonst `none` (§ 181a sagt dazu
    nichts).
    @key 10008147/p181a/abs1
    @key 10008147/p181a/abs2/satz1 -/
def nach179bis181 : Fall → Datum → Option Bool
  | f, stichtag =>
    if Datum.lt stichtag ⟨1996, 8, 1⟩ then none else
    match f with
    | .teilversichertEGK => some true
    | .fall176 true => some true
    | .fall176 false => none
    | .sonst => none

theorem asvg_181a_gruppen :
    nach179bis181 .teilversichertEGK ⟨2026, 1, 1⟩ = some true ∧
    nach179bis181 (.fall176 true) ⟨2026, 1, 1⟩ = some true ∧
    nach179bis181 (.fall176 false) ⟨2026, 1, 1⟩ = none ∧
    nach179bis181 .sonst ⟨2026, 1, 1⟩ = none ∧
    nach179bis181 .teilversichertEGK ⟨1996, 7, 31⟩ = none ∧
    nach179bis181 .teilversichertEGK ⟨1996, 8, 1⟩ = some true := by decide

/-- § 181a Abs 2 Satz 2: Versicherungsfall in Ausübung der Pflichten der Mitglieder der in
    § 176 Abs 1 Z 7 genannten Körperschaften (`inPflicht`) und bestehende Zusatzversicherung nach
    § 22a (`zusatz`): Bemessungsgrundlage ist das 1½-fache des Betrags nach § 181 Abs 1 (`abs1`, Cent
    je Jahr), sofern sich nicht aus §§ 178 bis 181 eine höhere ergibt (`regulaer`; unbekannt
    `none`). Sonst gibt diese Regel nichts her (`none`).
    @key 10008147/p181a/abs2/satz2 -/
def bgZusatzversichert (stichtag : Datum) (inPflicht zusatz : Bool) (abs1 : Nat)
    (regulaer : Option Nat) : Option Nat :=
  if Datum.lt stichtag ⟨1996, 8, 1⟩ then none
  else if inPflicht && zusatz then
    match regulaer with
    | some r => if abs1 % 2 = 0 then some (max (3 * abs1 / 2) r) else none
    | none => none
  else none

theorem asvg_feuerwehr_anderthalb :
    bgZusatzversichert ⟨2026, 5, 1⟩ true true 2685014 (some 3000000) = some 4027521 ∧
    bgZusatzversichert ⟨2026, 5, 1⟩ true true 2685014 (some 5000000) = some 5000000 ∧
    bgZusatzversichert ⟨2026, 5, 1⟩ true true 2685014 none = none ∧
    bgZusatzversichert ⟨2026, 5, 1⟩ false true 2685014 (some 3000000) = none ∧
    bgZusatzversichert ⟨2026, 5, 1⟩ true false 2685014 (some 3000000) = none ∧
    bgZusatzversichert ⟨2026, 5, 1⟩ true true 3 (some 0) = none ∧
    bgZusatzversichert ⟨1996, 7, 31⟩ true true 2685014 (some 3000000) = none ∧
    bgZusatzversichert ⟨1996, 8, 1⟩ true true 2685014 (some 3000000) = some 4027521 := by decide

/-- § 182a: Renten nach §§ 205, 205a, 207, 215, 218 und 219 (samt Kinderzuschüssen) gebühren
    monatlich in der Höhe eines Vierzehntels des Jahresbetrags. Ergebnis: untere und obere Schranke
    in Cent (der Text nennt keine Rundung). Vor dem 1. 6. 1981 keine Antwort.
    @key 10008147/p182a/t1 -/
def monatsrente (stichtag : Datum) (jahr : Nat) : Option (Nat × Nat) :=
  if Datum.lt stichtag ⟨1981, 6, 1⟩ then none
  else some (jahr / 14, (jahr + 13) / 14)

theorem asvg_vierzehntel :
    monatsrente ⟨2026, 1, 1⟩ 1400000 = some (100000, 100000) ∧
    monatsrente ⟨2026, 1, 1⟩ 1400001 = some (100000, 100001) ∧
    monatsrente ⟨1981, 5, 31⟩ 1400000 = none ∧
    monatsrente ⟨1981, 6, 1⟩ 1400000 = some (100000, 100000) := by decide

/-- Vierzehn Monatsbeträge umschließen den Jahresbetrag. -/
theorem asvg_vierzehntel_schranken (jahr lo hi : Nat) (d : Datum)
    (h : monatsrente d jahr = some (lo, hi)) : 14 * lo ≤ jahr ∧ jahr ≤ 14 * hi := by
  unfold monatsrente at h
  split at h
  · simp at h
  · simp at h
    omega

end AustrianLawLean.ASVG.Bemessung181a
