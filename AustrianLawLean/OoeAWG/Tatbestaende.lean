import AustrianLawLean.OoeAWG.Strafen
import AustrianLawLean.OoeAWG.Veranstaltung
import AustrianLawLean.OoeAWG.Gemeinde

/-!
# Oö. Abfallwirtschaftsgesetz 2009: Die Tatbestände des § 25 und ihr Strafrahmen

Fassung: RIS, Landesrecht Oberösterreich, abgefragt am 25. Dezember 2026, CC BY 4.0. § 25: `LOO40022868`, ab 1. Jänner 2022 (Gesetzesnummer `20000574`).
Frühere Fassung: `LOO40022865`.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 25 Abs 3 Z 6 Oö AWG 2009:** „entgegen § 21 Abs. 2 die Mengen oder den Verbleib des angefallenen Abbruchmaterials nicht unverzüglich nach Beendigung des Abbruchvorhabens dem Bezirksabfallverband meldet“
* **§ 25 Abs 3a Z 2 Oö AWG 2009:** „entgegen § 4a Abs. 4 kein Abfallkonzept für Veranstaltungen erstellt oder rechtzeitig vorlegt“

## Rechtsprechung

Am 25. Dezember 2026 nicht gesondert gesucht; die Suche zu § 25 vom 24. Dezember 2026 steht im Kopf von `OoeAWG.Strafen`.

## Geltungsbeginn

Die Zuordnung gilt für Taten ab dem 1. Jänner 2022 (Fassung von § 25); davor `none`. Die Fassung davor kannte den Abs 3a (Veranstaltungen) nicht.

## Befunde

* **Die verletzte Meldepflicht setzt die Meldepflicht voraus (`abbruch_strafbar_nur_bei_pflicht`):** Bei höchstens 100 t ist die Nichtmeldung nicht nach Abs 3 Z 6 strafbar.
* **Ohne Konzeptpflicht kein Delikt nach Abs 3a Z 2 (`konzept_strafbar_nur_bei_pflicht`).**

## Nicht modelliert

Ob die Tat auch nach anderen Vorschriften strafbar ist, Versuch und Beihilfe (nicht im § 25), die Bemessung (§ 19 VStG), die Verjährung (§ 31 VStG), die Verwendung der Strafgelder (§ 25 Abs 4).
-/

-- Modultabelle: § 25 Abs 1 bis 3a Oö AWG 2009 (Tatbestände) | `absatz`, `strafrahmen`, `abbruchTat`, `konzeptTat`

namespace AustrianLawLean.OoeAWG.Tatbestaende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Ziffern des § 25. -/
inductive Tat where
  /-- Abs 1 Z 1 bis 3: fremde Abfälle beseitigen ohne Anzeige, gegen Auflagen, trotz Untersagung. -/
  | ohneAnzeige | auflagenNichtEingehalten | trotzUntersagung
  /-- Abs 2 Z 1 bis 10 (`lagerungUngeeignet`: Z 2, Lagerung und Bereitstellung). -/
  | sperrigOhneVereinbarung | lagerungUngeeignet | eigenkompostierungTrotzUntersagung | altstoffeNicht | inAltstoffbehaelter
  | fremdeBehaelter | sammeleinrichtungVerunreinigt | bereitstellungNichtGeduldet | fremdeAbfaelleInPlatzbehaelter | ueberpruefungNichtGeduldet
  /-- Abs 3 Z 1 bis 7. -/
  | ungeeigneteBehaelter | behaelterNichtZurVerfuegung | falscherAufstellungsort | behaelterEinstampfen | platzbehaelterNichtGeduldet
  | abbruchNichtGemeldet | keineAuskunft
  /-- Abs 3a Z 1 und 2. -/
  | mehrwegVerletzt | konzeptFehlt
  deriving DecidableEq, Repr

/-- Die Einteilung der Tat in den Absatz, der ihren Höchstbetrag gibt. -/
def absatz : Tat → Strafen.Absatz
  | .ohneAnzeige | .auflagenNichtEingehalten | .trotzUntersagung => .abs1
  | .sperrigOhneVereinbarung | .lagerungUngeeignet | .eigenkompostierungTrotzUntersagung | .altstoffeNicht | .inAltstoffbehaelter
  | .fremdeBehaelter | .sammeleinrichtungVerunreinigt | .bereitstellungNichtGeduldet | .fremdeAbfaelleInPlatzbehaelter
  | .ueberpruefungNichtGeduldet => .abs2
  | .ungeeigneteBehaelter | .behaelterNichtZurVerfuegung | .falscherAufstellungsort | .behaelterEinstampfen | .platzbehaelterNichtGeduldet
  | .abbruchNichtGemeldet | .keineAuskunft => .abs3
  | .mehrwegVerletzt | .konzeptFehlt => .abs3a

/-- Die Obergrenze in Euro für die Tat am `stichtag`; `none` vor dem 1. Jänner 2022. -/
def strafrahmen (stichtag : Datum) (t : Tat) : Option Nat :=
  Strafen.hoechstbetragAm stichtag (absatz t)

/-- § 25 Abs 3 Z 6: Ist die Nichtmeldung strafbar? Nur bei bestehender Meldepflicht nach § 21 Abs 2 und unterbliebener unverzüglicher Meldung. -/
def abbruchTat (beendet : Datum) (bauanzeigeOderBewilligung : Bool) (kg : Nat) (unverzueglichGemeldet : Bool) : Option Bool :=
  if !Strafen.fassungGilt beendet then none
  else (Gemeinde.abbruchMeldepflichtig beendet bauanzeigeOderBewilligung kg).map (· && !unverzueglichGemeldet)

/-- § 25 Abs 3a Z 2: Fehlt trotz Pflicht das Abfallkonzept (oder wird es nicht rechtzeitig vorgelegt)? -/
def konzeptTat (stichtag : Datum) (v : Veranstaltung.Veranstaltung) (rechtzeitigVorgelegt : Bool) : Option Wertung :=
  if !Strafen.fassungGilt stichtag then none
  else (Veranstaltung.konzeptPflicht stichtag v).map fun p => if rechtzeitigVorgelegt then .nein else p

/-! ## Sätze -/

theorem ooe_awg_strafrahmen_beispiele :
    strafrahmen ⟨2026, 1, 1⟩ .trotzUntersagung = some 36000 ∧ strafrahmen ⟨2026, 1, 1⟩ .altstoffeNicht = some 8500 ∧
      strafrahmen ⟨2026, 1, 1⟩ .abbruchNichtGemeldet = some 3500 ∧ strafrahmen ⟨2026, 1, 1⟩ .konzeptFehlt = some 18000 ∧
      strafrahmen ⟨2021, 12, 31⟩ .konzeptFehlt = none := by
  decide

/-- Für jede Tat liegt der Höchstbetrag zwischen 3 500 und 36 000 Euro. -/
theorem strafrahmen_schranken (t : Tat) : 3500 ≤ Strafen.hoechstbetrag (absatz t) ∧ Strafen.hoechstbetrag (absatz t) ≤ 36000 := by
  cases t <;> decide

example : 3500 ≤ Strafen.hoechstbetrag (absatz .keineAuskunft) := (strafrahmen_schranken _).1

/-- Bei höchstens 100 t ist die Nichtmeldung nicht strafbar (heutige Fassung). -/
theorem abbruch_strafbar_nur_bei_pflicht (b : Datum) (a g : Bool) (kg : Nat) (h : kg ≤ 100000) (hf : Strafen.fassungGilt b = true)
    (hn : Gemeinde.fassungGilt b = true) : abbruchTat b a kg g = some false := by
  have hk : ¬ 100000 < kg := Nat.not_lt.mpr h
  simp [abbruchTat, hf, Gemeinde.abbruchMeldepflichtig, hn, hk]

example : abbruchTat ⟨2026, 5, 1⟩ true 90000 false = some false :=
  abbruch_strafbar_nur_bei_pflicht _ _ _ _ (by decide) (by decide) (by decide)

theorem abbruch_tat_beispiele :
    abbruchTat ⟨2026, 5, 1⟩ true 100001 false = some true ∧ abbruchTat ⟨2026, 5, 1⟩ true 100001 true = some false ∧
      abbruchTat ⟨2021, 12, 31⟩ true 100001 false = none := by
  decide

/-- Wer kein Konzept braucht (höchstens 2 500 Personen oder Anlage mit eigenem Konzept), begeht Abs 3a Z 2 nicht. -/
theorem konzept_strafbar_nur_bei_pflicht (d : Datum) (v : Veranstaltung.Veranstaltung) (g : Bool)
    (h : v.personen ≤ 2500 ∨ v.anlageMitKonzept = true) (hf : Strafen.fassungGilt d = true) (hv : Veranstaltung.fassungGilt d = true) : konzeptTat d v g = some .nein := by
  rcases h with h | h
  · have hk : ¬ 2500 < v.personen := Nat.not_lt.mpr h
    simp [konzeptTat, hf, Veranstaltung.konzeptPflicht, hv, hk]
  · simp [konzeptTat, hf, Veranstaltung.konzeptPflicht, hv, h]

example : konzeptTat ⟨2026, 5, 1⟩ ⟨true, 1000, false⟩ false = some .nein :=
  konzept_strafbar_nur_bei_pflicht _ _ _ (Or.inl (by decide)) (by decide) (by decide)

theorem konzept_tat_beispiele :
    konzeptTat ⟨2026, 5, 1⟩ ⟨true, 3000, false⟩ false = some .ja ∧ konzeptTat ⟨2026, 5, 1⟩ ⟨true, 3000, false⟩ true = some .nein ∧
      konzeptTat ⟨2026, 5, 1⟩ ⟨false, 3000, false⟩ false = some .offen ∧ konzeptTat ⟨2021, 5, 1⟩ ⟨true, 3000, false⟩ false = none := by
  decide

end AustrianLawLean.OoeAWG.Tatbestaende
