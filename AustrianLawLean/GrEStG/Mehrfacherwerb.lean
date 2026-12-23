import AustrianLawLean.GrEStG.Anteile

/-!
# Grunderwerbsteuer: mehrere Rechtsvorgänge nacheinander (GrEStG § 1 Abs 4 und 5)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 1 (`NOR40269926`), § 18
(`NOR40273550`). Ältere Fassungen des § 1: bis 31. Dezember 2015 (`NOR12049297`, ohne Abs 5), 1. Jänner 2016 bis 14. August 2018 (`NOR40173902`),
15. August 2018 bis 30. Juni 2025 (`NOR40205216`).

Zitate:
* **§ 1 Abs 4 Satz 1 und 2 GrEStG:** „Ein in Abs. 1 bezeichneter Rechtsvorgang unterliegt der Steuer auch dann, wenn ihm einer der in den Abs. 2 und
  3 bezeichneten Rechtsvorgänge vorausgegangen ist. Ein in Abs. 2 bezeichneter Rechtsvorgang unterliegt der Steuer auch dann, wenn ihm einer der in
  Abs. 1 bezeichneten Rechtsvorgänge vorausgegangen ist.“
* **§ 1 Abs 4 Satz 3 GrEStG:** „Die Steuer wird jedoch nur insoweit erhoben, als die Bemessungsgrundlage für den späteren Rechtsvorgang den Betrag
  übersteigt, von dem beim vorausgegangenen Rechtsvorgang die Steuer berechnet worden ist.“
* **§ 1 Abs 4 Satz 3 GrEStG, Fassung bis 31. Dezember 2015:** „Die Steuer wird jedoch nur insoweit erhoben, als beim späteren Rechtsvorgang eine
  Gegenleistung vereinbart wird, deren Wert den Betrag übersteigt, von dem beim vorausgegangenen Rechtsvorgang die Steuer berechnet worden ist.“
* **§ 1 Abs 5 GrEStG:** „Ein in Abs. 3 bezeichneter Rechtsvorgang unterliegt der Steuer auch dann, wenn ein in Abs. 3 bezeichneter Rechtsvorgang
  vorausgegangen ist. Sofern die Rechtsvorgänge nach Abs. 3 durch denselben Erwerber oder dieselbe Erwerbergruppe verwirklicht werden, wird die
  Steuer nur insoweit erhoben, als die Bemessungsgrundlage für den späteren Rechtsvorgang den Betrag übersteigt, von dem beim vorausgegangenen
  Rechtsvorgang die Steuer berechnet worden ist.“
* **§ 1 Abs 5 Satz 2 GrEStG, Fassung 1. Jänner 2016 bis 14. August 2018** (gekürzt): „Sofern die Rechtsvorgänge nach Abs. 3 in der gleichen
  Unternehmensgruppe verwirklicht werden, wird die Steuer nur insoweit erhoben, […]“
* **§ 1 Abs 5 GrEStG, Fassung 15. August 2018 bis 30. Juni 2025:** „Ein im Abs. 2a bezeichneter Rechtsvorgang unterliegt der Steuer auch dann, wenn
  ein in Abs. 2a oder Abs. 3 bezeichneter Rechtsvorgang vorausgegangen ist. Ein im Abs. 3 bezeichneter Rechtsvorgang unterliegt der Steuer auch
  dann, wenn ein in Abs. 2a oder Abs. 3 bezeichneter Rechtsvorgang vorausgegangen ist. Sofern die Rechtsvorgänge nach Abs. 2a oder Abs. 3 in der
  gleichen Unternehmensgruppe verwirklicht werden, wird die Steuer nur insoweit erhoben, als die Bemessungsgrundlage für den späteren
  Rechtsvorgang den Betrag übersteigt, von dem beim vorausgegangenen Rechtsvorgang die Steuer berechnet worden ist.“
* **§ 18 Abs 2w GrEStG** (letzter Satz): „Erwerbsvorgänge im Sinne des § 1 Abs. 2a in der Fassung des Bundesgesetzes vor Inkrafttreten des
  Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025 gelten für Zwecke des § 1 Abs. 5 als Vorgänge im Sinne des § 1 Abs. 3 Z 1, jeweils in der
  Fassung des Budgetbegleitgesetzes 2025, BGBI. I Nr. 25/2025.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: die VwGH-Rechtssätze zu „GrEStG 1987 §1 Abs4“ (6 Treffer) und alle 324 zu „GrEStG 1987 §1“ geholt.
* VwGH 27. 5. 1999, 98/16/0304, und 20. 2. 2003, 2001/16/0477 (ECLI:AT:VWGH:2003:2001160477.X03): »Die Anwendung des § 1 Abs. 4 GrEStG setzt auch
  voraus, dass die einzelnen Erwerbsvorgänge zwischen den gleichen Vertragspartnern stattfinden.«
* VwGH 9. 8. 2001, 98/16/0377 (ECLI:AT:VWGH:2001:1998160377.X01): Die Kürzung setzt dieselben Personen voraus; auf den Erwerb der Verwertungsbefugnis durch den
  Treugeber ist sie nicht anwendbar.
* VfGH 23. 6. 2022, E 3691/2021 (ECLI:AT:VFGH:2022:E3691.2021): Gegen die Anrechnung des Abs 5 nur für inländische Vorgänge bestehen keine
  Bedenken.

## Spannungen

### Anrechnung bei der Treuhand
**Art:** Rechtsprechung gegen Rechtsprechung
**Wortlaut:** § 1 Abs 4 Satz 3 knüpft an den späteren Rechtsvorgang an und nennt keine Personengleichheit.
**Rechtsprechung:** VwGH 98/16/0377 verlangt dieselben Personen und wendet die Kürzung auf den Treugeber nicht an; ein älterer Rechtssatz
(ECLI:AT:VWGH:1989:1988160220.X05) rechnet dort an.
**Modell:** Die Personengleichheit ist Eingabe, wie es die jüngere Rechtsprechung verlangt (`treuhand_keine_kuerzung`).

## Befunde

* **Nie negativ und nie mehr als der spätere Betrag (`anrechnung_nie_mehr_als_spaeter`).**
* **Nur die genannten Paare werden angerechnet (`nur_genannte_paare`):** Abs 2 oder 3 vor Abs 1 und Abs 1 vor Abs 2 (Abs 4), in Abs 5 je nach
  Fassung Abs 3 vor Abs 3 (2016 und ab Juli 2025) und zusätzlich Abs 2a (August 2018 bis Juni 2025). Für
  die übrigen Paare (etwa Abs 1 vor Abs 1 oder Abs 1 vor Abs 3) enthält § 1 keine Anrechnung; das Modell sagt dann »nicht geregelt« und nicht,
  dass keine Anrechnung zusteht.
* **Seit 2016 zählt die Bemessungsgrundlage, davor die Gegenleistung (`vergleichsmass_seit_2016`), auch bei Tod ab 2016.**
* **Drei Fassungen des Abs 5 (`abs5_drei_fassungen`):** Abs 2a wird erst seit dem 15. August 2018 mitgerechnet, der Einzelerwerber ohne
  Unternehmensgruppe zählt erst seit Juli 2025 (bis dahin offen, außer weder Gruppe noch derselbe Erwerber).

**Annahmen:** Die Beträge in Cent. Ob derselbe Erwerber, dieselbe Erwerbergruppe, dieselbe Gesellschaftsgruppe, dieselben Vertragspartner und
dasselbe Grundstück vorliegen, sind Eingaben. Für die Fassung 2016 bis Juni 2025 nennt Abs 5 nur die Unternehmensgruppe; ein Einzelerwerber ohne
Gruppe ist dort offen. Welche Fassung gilt, richtet sich beim Abs 5 von 2016 nach Verwirklichung oder Tod (§ 18 Abs 2p), ab 1. Juli 2025 nach der
Steuerschuld (Abs 2w). Die Fassung 2018 (§ 18 Abs 2r) hat keine Anwendungsregel; das Modell knüpft an die Entstehung der Steuerschuld an (Lesart;
Gegenlesart: die Verwirklichung; das bloße Inkrafttreten verwirklicht keinen Vorgang).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026: siehe Paketbericht `reviews/2026-12-23-grestg-paket-2.md`.

## Nicht modelliert

* Die Bemessungsgrundlagen selbst (§§ 4, 5, 6) und die Steuer auf den verbleibenden Betrag (§ 7).
* Die Vorschriften über die Nichtfestsetzung bei Rückabwicklung (§ 17, `GrEStG/Rueckabwicklung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 4 und 5 GrEStG (Anrechnung bei mehreren Rechtsvorgängen), § 18 Abs 2p, 2r, 2w | `anrechnung_nie_mehr_als_spaeter`, `nur_genannte_paare`, `vergleichsmass_seit_2016`, `abs5_drei_fassungen`, `treuhand_keine_kuerzung`

namespace AustrianLawLean.GrEStG.Mehrfacherwerb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GrEStG.Uebergang (stichtag)

/-- Welcher Absatz des § 1 einen Vorgang erfasst. -/
inductive Art where
  /-- Abs 1. -/
  | abs1
  /-- Abs 2. -/
  | abs2
  /-- Abs 3. -/
  | abs3
  /-- Ein Vorgang nach § 1 Abs 2a in der Fassung vor dem 1. Juli 2025. -/
  | abs2aAlt
  deriving DecidableEq, Repr

/-- Was § 1 zur Anrechnung sagt. -/
inductive Anrechnung where
  /-- § 1 Abs 4 und 5 nennen für dieses Paar keine Anrechnung. -/
  | nichtGeregelt
  /-- Ob angerechnet wird, hängt an einer offenen Voraussetzung. -/
  | offen
  /-- Die verbleibende Bemessungsgrundlage (Cent). -/
  | bemessung (cent : Nat)
  deriving DecidableEq, Repr

/-- Die in § 1 Abs 4 Satz 1 und 2 genannten Paare (früherer, späterer Vorgang). Der alte Abs 2a zählt bei Abs 4 nicht mit. -/
def paarAbs4 : Art → Art → Bool
  | .abs2, .abs1 => true
  | .abs3, .abs1 => true
  | .abs1, .abs2 => true
  | _, _ => false

/-- § 18 Abs 2w Satz 8: Ein früherer Vorgang nach dem alten Abs 2a zählt für Abs 5 wie ein Vorgang nach Abs 3 Z 1, wenn der spätere ab
    1. Juli 2025 entsteht.
    @key 10004531/p18/abs2w/satz8 -/
def fruehereArtFuerAbs5 (frueher : Art) (steuerschuld : Datum) : Art :=
  if frueher = .abs2aAlt && !Datum.lt steuerschuld (stichtag .budgetbegleitgesetz2025) then .abs3 else frueher

/-- § 18 Abs 2p Satz 1: Gelten §§ 1 Abs 3 bis 5 in der Fassung BGBl. I Nr. 118/2015, weil der Vorgang ab 1. Jänner 2016 verwirklicht wird oder der
    Erblasser ab diesem Tag gestorben ist? `tod := none`: kein Erwerb von Todes wegen. -/
def ab2016 (verwirklicht : Datum) (tod : Option Datum) : Bool :=
  Uebergang.neu .reform2016 ⟨some verwirklicht, none, none, tod, none⟩ == some true

/-- Das Maß, das beim späteren Vorgang mit dem früheren Betrag verglichen wird: ab 1. Jänner 2016 (Verwirklichung oder Tod) die
    Bemessungsgrundlage, davor die vereinbarte Gegenleistung. -/
def vergleichsmass (verwirklicht : Datum) (tod : Option Datum) (bemessungSpaeter gegenleistungSpaeter : Nat) : Nat :=
  if ab2016 verwirklicht tod then bemessungSpaeter else gegenleistungSpaeter

/-- § 1 Abs 4: Der spätere Vorgang unterliegt der Steuer; erhoben wird sie nur, insoweit sein Maß den Betrag übersteigt, von dem beim früheren die
    Steuer berechnet wurde. Vorausgesetzt sind dieselben Vertragspartner und dasselbe Grundstück (VwGH 2001/16/0477, 98/16/0377).
    @key 10004531/p1/abs4/satz1, 10004531/p1/abs4/satz2, 10004531/p1/abs4/satz3 -/
def abs4 (frueher spaeter : Art) (gleicheVertragspartner gleichesGrundstueck : Wertung) (verwirklicht : Datum) (tod : Option Datum)
    (fruehererBetrag bemessungSpaeter gegenleistungSpaeter : Nat) : Anrechnung :=
  if !paarAbs4 frueher spaeter then .nichtGeregelt
  else
    let mass := vergleichsmass verwirklicht tod bemessungSpaeter gegenleistungSpaeter
    match Wertung.und gleicheVertragspartner gleichesGrundstueck with
    | .ja => .bemessung (Anteile.nachtrag fruehererBetrag mass)
    | .nein => .bemessung mass
    | .offen => .offen

/-- Die Fassungen des § 1 Abs 5. -/
inductive Fassung5 where
  /-- Vor 2016 gab es keinen Abs 5. -/
  | vor2016
  /-- 1. Jänner 2016 bis 14. August 2018: nur Abs 3 vor Abs 3. -/
  | reform2016
  /-- 15. August 2018 bis 30. Juni 2025: Abs 2a und Abs 3 in allen Kombinationen. -/
  | ab2018
  /-- Ab 1. Juli 2025: Abs 3 vor Abs 3, alter Abs 2a als Abs 3 Z 1 (§ 18 Abs 2w). -/
  | ab2025
  deriving DecidableEq, Repr

/-- § 18 Abs 2p, 2r, 2w: die Fassung für den späteren Vorgang. -/
def fassungAbs5 (verwirklicht : Datum) (tod : Option Datum) (steuerschuld : Datum) : Fassung5 :=
  if !Datum.lt steuerschuld (stichtag .budgetbegleitgesetz2025) then .ab2025
  else if !ab2016 verwirklicht tod then .vor2016
  else if !Datum.lt steuerschuld (stichtag .jahressteuergesetz2018) then .ab2018
  else .reform2016

/-- Die Paare (früherer, späterer Vorgang), die Abs 5 je Fassung nennt. -/
def paarAbs5 (fassung : Fassung5) (frueher spaeter : Art) : Bool :=
  match fassung with
  | .vor2016 => false
  | .reform2016 => frueher == .abs3 && spaeter == .abs3
  | .ab2018 => (frueher == .abs3 || frueher == .abs2aAlt) && (spaeter == .abs3 || spaeter == .abs2aAlt)
  | .ab2025 => frueher == .abs3 && spaeter == .abs3

/-- § 1 Abs 5: Für Vorgänge nach Abs 3 (bis Juni 2025 auch Abs 2a) nacheinander. Ab 1. Juli 2025 zählt derselbe Erwerber oder dieselbe
    Erwerbergruppe, davor die gleiche Unternehmensgruppe; steht weder Gruppe noch derselbe Erwerber fest (beides nein), wird nicht gekürzt, ein
    Einzelerwerber ohne Gruppe ist offen.
    @key 10004531/p1/abs5/satz1, 10004531/p1/abs5/satz2 -/
def abs5 (frueher spaeter : Art) (derselbeErwerberOderGruppe gleicheUnternehmensgruppe : Wertung) (verwirklicht : Datum) (tod : Option Datum)
    (steuerschuld : Datum) (fruehererBetrag bemessungSpaeter : Nat) : Anrechnung :=
  let fassung := fassungAbs5 verwirklicht tod steuerschuld
  if !paarAbs5 fassung (fruehereArtFuerAbs5 frueher steuerschuld) spaeter then .nichtGeregelt
  else
    let identisch :=
      if fassung = .ab2025 then derselbeErwerberOderGruppe
      else if gleicheUnternehmensgruppe = .ja then .ja
      else if gleicheUnternehmensgruppe = .nein ∧ derselbeErwerberOderGruppe = .nein then .nein
      else .offen
    match identisch with
    | .ja => .bemessung (Anteile.nachtrag fruehererBetrag bemessungSpaeter)
    | .nein => .bemessung bemessungSpaeter
    | .offen => .offen

/-- Befund: Die verbleibende Bemessungsgrundlage ist nie negativ und nie höher als das Maß des späteren Vorgangs. -/
theorem anrechnung_nie_mehr_als_spaeter (f s : Art) (p g : Wertung) (d : Datum) (t : Option Datum) (b bs gs n : Nat)
    (h : abs4 f s p g d t b bs gs = .bemessung n) : n ≤ vergleichsmass d t bs gs := by
  unfold abs4 at h
  split at h
  · cases h
  · dsimp only at h
    split at h
    · injection h with h; subst h; exact (Anteile.nachtrag_hoechstens_spaeter _ _).1
    · injection h with h; subst h; exact Nat.le_refl _
    · cases h

/-- Befund: Abs 4 rechnet nur bei den drei genannten Paaren; Abs 1 vor Abs 1 und Abs 1 vor Abs 3 nennt § 1 Abs 4 nicht. -/
theorem nur_genannte_paare :
    paarAbs4 .abs2 .abs1 = true ∧ paarAbs4 .abs3 .abs1 = true ∧ paarAbs4 .abs1 .abs2 = true ∧
    paarAbs4 .abs1 .abs1 = false ∧ paarAbs4 .abs1 .abs3 = false ∧ paarAbs4 .abs2 .abs2 = false ∧ paarAbs4 .abs3 .abs2 = false ∧
    paarAbs4 .abs2aAlt .abs1 = false := by
  decide

/-- Befund (Grenztage 31. Dezember 2015 / 1. Jänner 2016): davor wird die Gegenleistung verglichen, ab 2016 die Bemessungsgrundlage, auch wenn nur
    der Tod ab 2016 liegt (Schenkung auf den Todesfall). -/
theorem vergleichsmass_seit_2016 :
    vergleichsmass ⟨2015, 12, 31⟩ none 100 70 = 70 ∧ vergleichsmass ⟨2016, 1, 1⟩ none 100 70 = 100 ∧
    vergleichsmass ⟨2015, 6, 1⟩ (some ⟨2016, 1, 1⟩) 100 70 = 100 ∧ vergleichsmass ⟨2015, 6, 1⟩ (some ⟨2015, 12, 31⟩) 100 70 = 70 ∧
    abs4 .abs1 .abs2 .ja .ja ⟨2015, 12, 31⟩ none 50 100 70 = .bemessung 20 ∧
    abs4 .abs1 .abs2 .ja .ja ⟨2016, 1, 1⟩ none 50 100 70 = .bemessung 50 ∧
    abs4 .abs2 .abs1 .ja .ja ⟨2026, 1, 1⟩ none 300 250 0 = .bemessung 0 := by
  decide

/-- Befund (VwGH 98/16/0377): Kauft der Treuhänder vom Dritten und erhält der Treugeber die Verwertungsbefugnis vom Treuhänder, sind es nicht
    dieselben Vertragspartner: Die Bemessung des zweiten Vorgangs wird nicht gekürzt. Ohne Wissen bleibt es offen. -/
theorem treuhand_keine_kuerzung :
    abs4 .abs1 .abs2 .nein .ja ⟨2026, 3, 1⟩ none 30000000 30000000 30000000 = .bemessung 30000000 ∧
    abs4 .abs1 .abs2 .ja .ja ⟨2026, 3, 1⟩ none 30000000 30000000 30000000 = .bemessung 0 ∧
    abs4 .abs1 .abs2 .offen .ja ⟨2026, 3, 1⟩ none 30000000 30000000 30000000 = .offen ∧
    abs4 .abs1 .abs2 .ja .nein ⟨2026, 3, 1⟩ none 30000000 30000000 30000000 = .bemessung 30000000 := by
  decide

/-- Befund (Abs 5, Grenztage je Stichtag): vor 2016 nicht geregelt; 2016 bis 14. August 2018 nur Abs 3 vor Abs 3; vom 15. August 2018 bis 30. Juni
    2025 auch Abs 2a; ab 1. Juli 2025 der alte Abs 2a nur noch als früherer Vorgang. -/
theorem abs5_drei_fassungen :
    abs5 .abs3 .abs3 .ja .ja ⟨2015, 12, 31⟩ none ⟨2015, 12, 31⟩ 100 300 = .nichtGeregelt ∧
    abs5 .abs3 .abs3 .ja .ja ⟨2016, 1, 1⟩ none ⟨2016, 1, 1⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs3 .abs3 .ja .ja ⟨2015, 12, 31⟩ (some ⟨2016, 1, 1⟩) ⟨2016, 1, 1⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs2aAlt .abs3 .ja .ja ⟨2018, 8, 14⟩ none ⟨2018, 8, 14⟩ 100 300 = .nichtGeregelt ∧
    abs5 .abs2aAlt .abs3 .ja .ja ⟨2018, 8, 14⟩ none ⟨2018, 8, 15⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs3 .abs2aAlt .ja .ja ⟨2018, 8, 14⟩ none ⟨2018, 8, 14⟩ 100 300 = .nichtGeregelt ∧
    abs5 .abs3 .abs2aAlt .ja .ja ⟨2019, 1, 1⟩ none ⟨2019, 1, 1⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs2aAlt .abs2aAlt .ja .ja ⟨2025, 6, 30⟩ none ⟨2025, 6, 30⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs2aAlt .abs3 .ja .ja ⟨2025, 6, 30⟩ none ⟨2025, 6, 30⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs2aAlt .abs3 .ja .ja ⟨2025, 7, 1⟩ none ⟨2025, 7, 1⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs2aAlt .abs2aAlt .ja .ja ⟨2025, 7, 1⟩ none ⟨2025, 7, 1⟩ 100 300 = .nichtGeregelt ∧
    abs5 .abs1 .abs3 .ja .ja ⟨2026, 1, 1⟩ none ⟨2026, 1, 1⟩ 100 300 = .nichtGeregelt ∧
    abs5 .abs3 .abs1 .ja .ja ⟨2026, 1, 1⟩ none ⟨2026, 1, 1⟩ 100 300 = .nichtGeregelt ∧
    abs5 .abs3 .abs1 .ja .ja ⟨2019, 1, 1⟩ none ⟨2019, 1, 1⟩ 100 300 = .nichtGeregelt ∧
    abs5 .abs1 .abs2aAlt .ja .ja ⟨2019, 1, 1⟩ none ⟨2019, 1, 1⟩ 100 300 = .nichtGeregelt := by
  decide

/-- Befund (Abs 5, wer zählt): Bis Juni 2025 kürzt die Unternehmensgruppe; ohne sie bleibt der Einzelerwerber offen, und weder Gruppe noch derselbe
    Erwerber kürzt nicht. Seit Juli 2025 zählt auch der einzelne Erwerber. -/
theorem abs5_wer_zaehlt :
    abs5 .abs3 .abs3 .ja .nein ⟨2025, 6, 30⟩ none ⟨2025, 6, 30⟩ 100 300 = .offen ∧
    abs5 .abs3 .abs3 .nein .nein ⟨2025, 6, 30⟩ none ⟨2025, 6, 30⟩ 100 300 = .bemessung 300 ∧
    abs5 .abs3 .abs3 .nein .ja ⟨2025, 6, 30⟩ none ⟨2025, 6, 30⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs3 .abs3 .nein .offen ⟨2025, 6, 30⟩ none ⟨2025, 6, 30⟩ 100 300 = .offen ∧
    abs5 .abs3 .abs3 .nein .ja ⟨2025, 7, 1⟩ none ⟨2025, 7, 1⟩ 100 300 = .bemessung 300 ∧
    abs5 .abs3 .abs3 .ja .nein ⟨2025, 7, 1⟩ none ⟨2025, 7, 1⟩ 100 300 = .bemessung 200 ∧
    abs5 .abs3 .abs3 .offen .ja ⟨2025, 7, 1⟩ none ⟨2025, 7, 1⟩ 100 300 = .offen := by
  decide

/-- Befund: Ein Kauf nach einer Anteilsvereinigung wird angerechnet (Abs 3 vor Abs 1); zwei Käufe nacheinander nennt Abs 4 nicht. -/
theorem grestg_mehrfach_paare :
    abs4 .abs3 .abs1 .ja .ja ⟨2026, 1, 1⟩ none 100 300 0 = .bemessung 200 ∧
    abs4 .abs1 .abs1 .ja .ja ⟨2026, 1, 1⟩ none 100 300 0 = .nichtGeregelt ∧
    abs4 .abs1 .abs3 .ja .ja ⟨2026, 1, 1⟩ none 100 300 0 = .nichtGeregelt := by
  decide

end AustrianLawLean.GrEStG.Mehrfacherwerb
