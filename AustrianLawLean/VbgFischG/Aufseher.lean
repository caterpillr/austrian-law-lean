import AustrianLawLean.VbgFischG.Aufsicht

/-!
# Vorarlberger Fischereigesetz: Bewilligung, Ausrüstung und Befugnisse der Fischereiaufseher, örtliche Zuständigkeit

Keine Rechtsauskunft. Siehe README.

Fassung: Gesetzesnummer 20000571, ‚Gesetz über die Fischerei in Binnengewässern‘, LGBl Nr 47/2000; RIS, geltende Fassung und, wo genannt,
Vorfassungen, abgerufen am 28. Dezember 2026. § 20 (`LVB40041922`), § 21 (`LVB40045595`, ab 20. Februar 2026), § 22 (`LVB40045596`, ab 20. Februar 2026),
§ 27 (`LVB40045597`, ab 20. Februar 2026).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 21 Abs 1 Satz 1:** „Die Bestellung einer Person als Fischereiaufseher bedarf zu ihrer Rechtswirksamkeit der Bewilligung der
  Behörde.“
* **§ 21 Abs 3 Satz 2:** „Bei Beendigung der Tätigkeit des Fischereiaufsehers sind der Dienstausweis, sofern dieser physisch
  ausgestellt wurde, und das Dienstabzeichen unverzüglich der Behörde zurückzustellen.“
* **§ 22 Abs 3 lit c:** „die von den angehaltenen Personen mitgeführten Fischereigeräte, Behältnisse und Transportmittel zu
  durchsuchen.“
* **§ 27 Abs 2 Satz 1:** „jene Bezirkshauptmannschaft örtlich zuständig, in deren Verwaltungsbezirk der größte Teil des betreffenden
  Fischereireviers liegt.“

**Geltungsbeginn.** § 21 Abs 1 Satz 3 (Nachweise) steht seit 1. Jänner 2022 im Gesetz; § 21 Abs 2 bis 4 sind seit 4. September 2019
im gerechneten Teil gleich, nur Abs 3 Satz 2 sagt erst seit 20. Februar 2026 ‚sofern dieser physisch ausgestellt wurde‘ (davor war
der Dienstausweis immer zurückzustellen). §§ 22 und 27 Abs 2: gelesene Fassung ab 20. Februar 2026, davor `none`.

**Lesarten.**
* **Durchsuchen (§ 22 Abs 3 lit c):** Die Befugnis nennt Geräte, Behältnisse und Transportmittel angehaltener Personen; die Person
  selbst nennt sie nicht.
* **Größter Teil (§ 27 Abs 2):** Der Bezirk mit dem größten Anteil; bei Gleichstand `none`.

## Rechtsprechung

Keine Entscheidung zu §§ 21, 22 oder 27 gefunden (Abfragen am 28. Dezember 2026: VwGH und Landesverwaltungsgerichte zur Norm
‚Vlbg FischereiG‘, Landesverwaltungsgerichte Volltext ‚Fischereigesetz‘, Justiz Volltext ‚Vorarlberg Fischereigesetz‘; VfGH nicht
abgefragt).

## Befunde

* **Keine Durchsuchung der Person (`koerper_nie_durchsuchen`):** § 22 Abs 3 lit c gibt Fischereiaufsehern keine Befugnis dazu.

## Nicht modelliert

* § 21 Abs 5 (Verordnung zu Dienstausweis und Abzeichen), § 27 Abs 1 und 3 (Behörde, Befugnisse ihrer Organe).
* § 20 Abs 3 und 4 (wer bestellt werden kann): `VbgFischG.Aufsicht`; § 22 Abs 4 (Aufforderung zur Behörde): ebenfalls dort.
-/

-- Modultabelle: Fischereigesetz §§ 21, 22, 27 (Bewilligung und Befugnisse der Fischereiaufseher, Zuständigkeit) | `zuWiderrufen`, `darfDurchsuchen`, `zustaendigerBezirk`

namespace AustrianLawLean.VbgFischG.Aufseher

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Fassung von § 21 nach LGBl Nr 67/2019 (Abs 2 bis 4, soweit hier gerechnet). -/
def standBestellung : Datum := ⟨2019, 9, 4⟩

/-! ## Bewilligung und Widerruf (§ 21 Abs 1 und 2, § 20 Abs 2) -/

/-- § 21 Abs 1 Satz 1: Die Bestellung ist nur mit Bewilligung der Behörde rechtswirksam. `bestellt`: der Bewirtschafter hat die Person
bestellt. -/
def bestellungWirksam (bestellt bewilligt : Bool) : Bool := bestellt && bewilligt

/-- § 21 Abs 1 Satz 2 mit § 20 Abs 3: Die Bewilligung darf nur erteilt werden, wenn die Person die Voraussetzungen erfüllt. `ja` heißt:
sie darf erteilt werden. `none` vor dem 1. Jänner 2022 (wie `Aufsicht.bestellbar`).

@key 20000571/p21/abs1 -/
def bewilligungZulaessig (tag : Datum) (b : Aufsicht.Bewerber) : Option Wertung := Aufsicht.bestellbar tag b

/-- Wer nicht Inländer ist, bekommt keine Bewilligung. (Ausgewiesen: folgt aus `Aufsicht.bestellbar_kein_inlaender`.) -/
theorem bewilligung_kein_inlaender (t : Datum) (b : Aufsicht.Bewerber) (h : b.inlaender = false)
    (hs : Datum.lt t Aufsicht.standAufseher = false) : bewilligungZulaessig t b = some nein :=
  Aufsicht.bestellbar_kein_inlaender t b h hs

example : bewilligungZulaessig ⟨2026, 3, 1⟩ Aufsicht.musterBewerber = some ja ∧ bestellungWirksam true false = false ∧
    bestellungWirksam true true = true ∧ bestellungWirksam false true = false := by decide

example : bewilligungZulaessig ⟨2026, 3, 1⟩ { Aufsicht.musterBewerber with inlaender := false } = some nein :=
  bewilligung_kein_inlaender _ _ rfl (by decide)

/-- § 20 Abs 2 Satz 2: Wer die Aufsicht selbst ausübt, braucht dafür ebenfalls die Bewilligung (§ 21 sinngemäß).

@key 20000571/p20/abs2/satz2 -/
def selbstaufsichtWirksam (abs3Erfuellt : Wertung) (bewilligt : Bool) : Wertung := und abs3Erfuellt (ofBool bewilligt)

example : selbstaufsichtWirksam ja false = nein ∧ selbstaufsichtWirksam ja true = ja ∧ selbstaufsichtWirksam nein true = nein ∧
    selbstaufsichtWirksam offen true = offen := by decide

/-- § 21 Abs 2: Die Behörde hat die Bewilligung zu widerrufen, wenn Umstände eintreten oder nachträglich bekannt werden, die ihr
entgegengestanden wären. `entgegengestanden`: die Wertung, ob der Umstand die Bewilligung verhindert hätte. Ob eine erst nach der
Bestellung verhängte Strafe nach § 20 Abs 4 lit b („vor der Bestellung“) dazuzählt, entscheidet das Modell nicht: Der Aufrufer
bewertet das.

@key 20000571/p21/abs2 -/
def zuWiderrufen (eingetretenOderBekannt : Bool) (entgegengestanden : Wertung) : Wertung :=
  und (ofBool eingetretenOderBekannt) entgegengestanden

example : zuWiderrufen true ja = ja ∧ zuWiderrufen false ja = nein ∧ zuWiderrufen true nein = nein ∧
    zuWiderrufen true offen = offen := by decide

/-- Die Nachweise, die die Behörde nach § 21 Abs 1 Satz 3 einzuholen hat. -/
inductive Nachweis where
  | strafregisterauskunft
  | bescheinigungBehoerde
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Satz 3: Womit wird geprüft, ob ein Grund nach § 20 Abs 4 lit a (`litA = true`) bzw. lit b vorliegt? Der Satz kam mit
LGBl Nr 74/2021; davor `none`.

@key 20000571/p21/abs1/satz3 -/
def nachweisFuer (tag : Datum) (litA : Bool) : Option Nachweis :=
  if Datum.lt tag Aufsicht.standAufseher then none else
    some (if litA then .strafregisterauskunft else .bescheinigungBehoerde)

example : nachweisFuer ⟨2026, 3, 1⟩ true = some .strafregisterauskunft ∧
    nachweisFuer ⟨2022, 1, 1⟩ false = some .bescheinigungBehoerde ∧ nachweisFuer ⟨2021, 12, 31⟩ true = none := by decide

/-! ## Ausweis und Abzeichen (§ 21 Abs 3 und 4, § 22 Abs 2) -/

/-- § 21 Abs 3 Satz 2: Was ist am Ende der Tätigkeit zurückzustellen (Abzeichen, Ausweis)? Das Abzeichen immer; der Dienstausweis
seit 20. Februar 2026 nur, wenn er physisch ausgestellt wurde, davor nach dem Wortlaut jeder. `tag`: Ende der Tätigkeit.

@key 20000571/p21/abs3 -/
def zurueckzustellen (tag : Datum) (taetigkeitBeendet ausweisPhysisch : Bool) : Option (Bool × Bool) :=
  if Datum.lt tag standBestellung then none else
    some (taetigkeitBeendet, taetigkeitBeendet && (ausweisPhysisch || Datum.lt tag Aufsicht.standStrafen))

example : zurueckzustellen ⟨2026, 3, 1⟩ true true = some (true, true) ∧
    zurueckzustellen ⟨2026, 2, 20⟩ true false = some (true, false) ∧
    zurueckzustellen ⟨2026, 2, 19⟩ true false = some (true, true) ∧
    zurueckzustellen ⟨2026, 3, 1⟩ false true = some (false, false) ∧
    zurueckzustellen ⟨2019, 9, 3⟩ true true = none := by decide

/-- § 21 Abs 4: Den Widerruf der Bestellung hat der Bewirtschafter der Behörde unverzüglich anzuzeigen.

@key 20000571/p21/abs4 -/
def widerrufAnzuzeigen (bestellungWiderrufen : Bool) : Bool := bestellungWiderrufen

/-- § 22 Abs 2: Tritt der Aufseher vorschriftsmäßig auf? Abzeichen sichtbar, Ausweis mitgeführt oder abrufbar, und bei einer
Amtshandlung auf Verlangen vorgewiesen.

@key 20000571/p22/abs2 -/
def aufsehervorschriftsmaessig (tag : Datum) (abzeichenSichtbar ausweisDabei amtshandlungMitVerlangen vorgewiesen : Bool) :
    Option Bool :=
  if Datum.lt tag Aufsicht.standStrafen then none else
    some (abzeichenSichtbar && ausweisDabei && (!amtshandlungMitVerlangen || vorgewiesen))

example : aufsehervorschriftsmaessig ⟨2026, 3, 1⟩ true true false false = some true ∧
    aufsehervorschriftsmaessig ⟨2026, 3, 1⟩ false true false false = some false ∧
    aufsehervorschriftsmaessig ⟨2026, 3, 1⟩ true false false false = some false ∧
    aufsehervorschriftsmaessig ⟨2026, 3, 1⟩ true true true false = some false ∧
    aufsehervorschriftsmaessig ⟨2026, 2, 20⟩ true true true true = some true ∧
    aufsehervorschriftsmaessig ⟨2026, 2, 19⟩ true true true true = none ∧ widerrufAnzuzeigen true = true := by decide

/-! ## Befugnisse (§ 22 Abs 3) -/

/-- Wen der Aufseher vor sich hat. -/
structure Person where
  uebtFischfangAus : Bool
  verdaechtig30 : Wertung
  angehalten : Bool

/-- § 22 Abs 3 lit b: Darf die Person angehalten, zum Nachweis von Identität und Berechtigung verhalten und ihr Gerät geprüft werden?
Wer den Fischfang ausübt oder verdächtig ist, eine Übertretung nach § 30 begangen zu haben.

@key 20000571/p22/abs3 -/
def darfAnhalten (tag : Datum) (p : Person) : Option Wertung :=
  if Datum.lt tag Aufsicht.standStrafen then none else some (oder (ofBool p.uebtFischfangAus) p.verdaechtig30)

/-- § 22 Abs 3 lit c: Durchsucht werden dürfen Fischereigeräte, Behältnisse und Transportmittel, die eine angehaltene Person mit sich
führt (nicht die Person selbst und nichts, was sie nicht mitführt). -/
inductive Gegenstand where
  | fischereigeraet | behaeltnis | transportmittel | koerper | wohnung
  deriving DecidableEq, Repr

def darfDurchsuchen (tag : Datum) (p : Person) (g : Gegenstand) (mitgefuehrt : Bool) : Option Bool :=
  if Datum.lt tag Aufsicht.standStrafen then none else
    some (p.angehalten && mitgefuehrt && (g == .fischereigeraet || g == .behaeltnis || g == .transportmittel))

/-- § 22 Abs 3 lit a: Fremde Grundstücke und Anlagen im notwendigen Ausmaß betreten.

@key 20000571/p22/abs3 -/
def aufseherDarfBetreten (tag : Datum) (inAusuebungDesDienstes : Bool) (imNotwendigenAusmass : Wertung) : Option Wertung :=
  if Datum.lt tag Aufsicht.standStrafen then none else some (und (ofBool inAusuebungDesDienstes) imNotwendigenAusmass)

def musterAngler : Person := ⟨true, nein, true⟩

example : darfAnhalten ⟨2026, 6, 1⟩ musterAngler = some ja ∧
    darfAnhalten ⟨2026, 6, 1⟩ ⟨false, nein, false⟩ = some nein ∧
    darfAnhalten ⟨2026, 6, 1⟩ ⟨false, offen, false⟩ = some offen ∧
    darfAnhalten ⟨2026, 6, 1⟩ ⟨false, ja, false⟩ = some ja ∧
    darfAnhalten ⟨2026, 2, 19⟩ musterAngler = none ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ musterAngler .transportmittel true = some true ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ musterAngler .behaeltnis true = some true ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ musterAngler .fischereigeraet false = some false ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ musterAngler .koerper true = some false ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ musterAngler .wohnung true = some false ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ { musterAngler with angehalten := false } .behaeltnis true = some false ∧
    aufseherDarfBetreten ⟨2026, 3, 1⟩ true ja = some ja ∧ aufseherDarfBetreten ⟨2026, 3, 1⟩ false ja = some nein ∧
    aufseherDarfBetreten ⟨2026, 2, 19⟩ true ja = none := by decide

/-- Die Person selbst darf der Fischereiaufseher nach lit c nie durchsuchen. -/
theorem koerper_nie_durchsuchen (t : Datum) (p : Person) (m r : Bool) (e : darfDurchsuchen t p .koerper m = some r) : r = false := by
  unfold darfDurchsuchen at e
  split at e
  · simp at e
  · simpa [show (Gegenstand.koerper == Gegenstand.fischereigeraet) = false from rfl,
      show (Gegenstand.koerper == Gegenstand.behaeltnis) = false from rfl,
      show (Gegenstand.koerper == Gegenstand.transportmittel) = false from rfl, eq_comm] using e

example : ∀ r, darfDurchsuchen ⟨2027, 1, 1⟩ musterAngler .koerper true = some r → r = false :=
  fun r e => koerper_nie_durchsuchen _ _ _ r e

/-! ## Anzeigen und Meldungen (§ 22 Abs 1) -/

/-- Wahrnehmungen eines Aufsehers. -/
inductive Wahrnehmung where
  | uebertretung30 | tierschutzgesetz | jagdgesetz | abfallgesetz | naturschutzgesetz
  | fischkrankheit | fischsterben | wasserverunreinigung
  | baurecht
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Muss der Aufseher das unverzüglich der Behörde anzeigen oder melden? `nein` heißt nur: § 22 Abs 1 verlangt es nicht.

@key 20000571/p22/abs1 -/
def unverzueglichAnzuzeigen (tag : Datum) (w : Wahrnehmung) : Option Bool :=
  if Datum.lt tag Aufsicht.standStrafen then none else
    some <| match w with
    | .baurecht => false
    | _ => true

example : unverzueglichAnzuzeigen ⟨2026, 3, 1⟩ .jagdgesetz = some true ∧
    unverzueglichAnzuzeigen ⟨2026, 3, 1⟩ .wasserverunreinigung = some true ∧
    unverzueglichAnzuzeigen ⟨2026, 3, 1⟩ .baurecht = some false ∧ unverzueglichAnzuzeigen ⟨2026, 2, 19⟩ .jagdgesetz = none := by
  decide

/-! ## Welche Bezirkshauptmannschaft? (§ 27 Abs 2 Satz 1) -/

/-- § 27 Abs 2 Satz 1: Zuständig für die §§ 8 bis 10, 12, 16 bis 18 und 20 bis 23 ist die Bezirkshauptmannschaft, in deren Bezirk der
größte Teil des Reviers liegt. `teile` sind (Bezirk, Größe des Revierteils); `none` bei leerer Liste oder wenn kein Teil größer ist als
alle anderen. -/
def groessterBezirk (teile : List (String × Nat)) : Option String :=
  (teile.find? fun t => teile.all fun u => u.1 == t.1 || decide (u.2 < t.2)).map (·.1)

/-- § 27 Abs 2 Satz 1 für ein Verfahren am Tag `tag`; `none` auch vor dem 20. Februar 2026 (Vorfassung nicht gelesen).

@key 20000571/p27/abs2/satz1 -/
def zustaendigerBezirk (tag : Datum) (teile : List (String × Nat)) : Option String :=
  if Datum.lt tag Aufsicht.standStrafen then none else groessterBezirk teile

example : groessterBezirk [("Bludenz", 30), ("Feldkirch", 70)] = some "Feldkirch" ∧
    groessterBezirk [("Bludenz", 50), ("Feldkirch", 50)] = none ∧
    groessterBezirk [("Dornbirn", 1)] = some "Dornbirn" ∧ groessterBezirk [] = none ∧
    groessterBezirk [("Bludenz", 40), ("Feldkirch", 35), ("Dornbirn", 25)] = some "Bludenz" ∧
    zustaendigerBezirk ⟨2026, 2, 20⟩ [("Dornbirn", 1)] = some "Dornbirn" ∧
    zustaendigerBezirk ⟨2026, 2, 19⟩ [("Dornbirn", 1)] = none := by decide

/-- Die gewählte Bezirkshauptmannschaft hat keinen größeren oder gleich großen Konkurrenten. -/
theorem zustaendiger_bezirk_ist_groesster (teile : List (String × Nat)) (b : String)
    (h : groessterBezirk teile = some b) : ∃ t ∈ teile, t.1 = b ∧ ∀ u ∈ teile, u.1 ≠ b → u.2 < t.2 := by
  unfold groessterBezirk at h
  cases hf : teile.find? (fun t => teile.all fun u => u.1 == t.1 || decide (u.2 < t.2)) with
  | none => simp [hf] at h
  | some t =>
    simp only [hf, Option.map_some, Option.some.injEq] at h
    refine ⟨t, List.mem_of_find?_eq_some hf, h, fun u hu hne => ?_⟩
    have hp := List.find?_some hf
    have := List.all_eq_true.mp hp u hu
    simp only [Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at this
    rcases this with h1 | h2
    · exact absurd (h1.trans h) hne
    · exact h2

example : ∃ t ∈ [("Bludenz", 30), ("Feldkirch", 70)], t.1 = "Feldkirch" ∧
    ∀ u ∈ [("Bludenz", 30), ("Feldkirch", 70)], u.1 ≠ "Feldkirch" → u.2 < t.2 :=
  zustaendiger_bezirk_ist_groesster _ _ (by decide)

end AustrianLawLean.VbgFischG.Aufseher
