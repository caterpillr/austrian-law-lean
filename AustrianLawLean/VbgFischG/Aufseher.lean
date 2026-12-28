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

## Geltungsbeginn

§ 21 Abs 1 Satz 3 (Nachweise) steht seit 1. Jänner 2022 im Gesetz; § 21 Abs 2 bis 4 sind seit 4. September 2019
im gerechneten Teil gleich, nur Abs 3 Satz 2 sagt erst seit 20. Februar 2026 ‚sofern dieser physisch ausgestellt wurde‘ (davor war
der Dienstausweis immer zurückzustellen). §§ 22 und 27 Abs 2: gelesene Fassung ab 20. Februar 2026, davor `none`.

## Lesarten

* **Durchsuchen (§ 22 Abs 3 lit c):** Die Befugnis nennt Geräte, Behältnisse und Transportmittel angehaltener Personen; die Person
  selbst nennt sie nicht.
* **Größter Teil (§ 27 Abs 2):** Der Bezirk mit dem größten Anteil (mehrere Revierteile im selben Bezirk zählen zusammen); bei
  Gleichstand `none`.
* **Angehaltene Personen (§ 22 Abs 3 lit c):** gemeint sind die nach lit b Angehaltenen; war das Anhalten nicht zulässig, ist es die
  Durchsuchung auch nicht.
* **Selbstaufsicht (§ 20 Abs 2 Satz 2):** Die sinngemäße Geltung des § 21 erfasst nach dieser Lesart auch die Bewilligung.

## Rechtsprechung

Keine Entscheidung zu §§ 21, 22 oder 27 gefunden (Abfragen am 28. Dezember 2026: VwGH und Landesverwaltungsgerichte zur Norm
‚Vlbg FischereiG‘, Landesverwaltungsgerichte Volltext ‚Fischereigesetz‘, Justiz Volltext ‚Vorarlberg Fischereigesetz‘; VfGH nicht
abgefragt).

## Befunde

* **Keine Durchsuchung der Person (`koerper_nie_durchsuchen`):** § 22 Abs 3 lit c gibt Fischereiaufsehern keine Befugnis dazu.

## Nicht modelliert

* § 21 Abs 3 Satz 1 (Angelobung, Ausfolgung), Abs 4 (Anzeige des Widerrufs), Abs 5 (Verordnung), § 27 Abs 1 und 3 (Behörde,
  Befugnisse ihrer Organe).
* § 20 Abs 3 und 4 (wer bestellt werden kann): `VbgFischG.Aufsicht`; § 22 Abs 4 (Aufforderung zur Behörde): ebenfalls dort.
-/

-- Modultabelle: Fischereigesetz §§ 21, 22, 27 (Bewilligung und Befugnisse der Fischereiaufseher, Zuständigkeit) | `zuWiderrufen`, `darfDurchsuchen`, `zustaendigerBezirk`

namespace AustrianLawLean.VbgFischG.Aufseher

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Fassung von § 21 nach LGBl Nr 67/2019 (Abs 2 bis 4, soweit hier gerechnet). -/
def standBestellung : Datum := ⟨2019, 9, 4⟩

/-! ## Bewilligung und Widerruf (§ 21 Abs 1 und 2, § 20 Abs 2) -/

/-- § 21 Abs 1 Satz 1: Die Bestellung ist nur mit Bewilligung der Behörde rechtswirksam. `bestellt`: der Bewirtschafter hat die Person
bestellt. `true` heißt nur, dass Satz 1 nicht entgegensteht. -/
def bestellungWirksam (bestellt bewilligt : Bool) : Bool := bestellt && bewilligt

/-- § 21 Abs 1 Satz 2 mit § 20 Abs 3: Die Bewilligung darf nur erteilt werden, wenn die Person die Voraussetzungen erfüllt. `ja` heißt
nur, dass diese Bestimmung nicht entgegensteht. `none` vor dem 1. Jänner 2022 (wie `Aufsicht.bestellbar`).

@key 20000571/p21/abs1 -/
def bewilligungZulaessig (stichtag : Datum) (b : Aufsicht.Bewerber) : Option Wertung := Aufsicht.bestellbar stichtag b

/-- Wer nicht Inländer ist, bekommt keine Bewilligung. (Ausgewiesen: folgt aus `Aufsicht.bestellbar_kein_inlaender`.) -/
theorem bewilligung_kein_inlaender (t : Datum) (b : Aufsicht.Bewerber) (h : b.inlaender = false)
    (hs : Datum.lt t Aufsicht.standAufseher = false) : bewilligungZulaessig t b = some nein :=
  Aufsicht.bestellbar_kein_inlaender t b h hs

example : bewilligungZulaessig ⟨2026, 3, 1⟩ Aufsicht.musterBewerber = some ja ∧ bestellungWirksam true false = false ∧
    bestellungWirksam true true = true ∧ bestellungWirksam false true = false := by decide

example : bewilligungZulaessig ⟨2026, 3, 1⟩ { Aufsicht.musterBewerber with inlaender := false } = some nein :=
  bewilligung_kein_inlaender _ _ rfl (by decide)

/-- § 20 Abs 2 Satz 2: Wer die Aufsicht selbst ausübt, braucht dafür nach der Lesart des Modells ebenfalls die Bewilligung
(§ 21 sinngemäß).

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
def nachweisFuer (stichtag : Datum) (litA : Bool) : Option Nachweis :=
  if Datum.lt stichtag Aufsicht.standAufseher then none else
    some (if litA then .strafregisterauskunft else .bescheinigungBehoerde)

example : nachweisFuer ⟨2026, 3, 1⟩ true = some .strafregisterauskunft ∧
    nachweisFuer ⟨2022, 1, 1⟩ false = some .bescheinigungBehoerde ∧ nachweisFuer ⟨2021, 12, 31⟩ true = none := by decide

/-! ## Ausweis und Abzeichen (§ 21 Abs 3 und 4, § 22 Abs 2) -/

/-- § 21 Abs 3 Satz 2: Was ist am Ende der Tätigkeit zurückzustellen (Abzeichen, Ausweis)? Das Abzeichen immer; der Dienstausweis
seit 20. Februar 2026 nur, wenn er physisch ausgestellt wurde, davor nach dem Wortlaut jeder. `stichtag`: Ende der Tätigkeit.

@key 20000571/p21/abs3/satz2
@nicht-modelliert 20000571/p21/abs3/satz1: Angelobung und Ausfolgung durch die Behörde ohne eigene Voraussetzung.
@nicht-modelliert 20000571/p21/abs4: Anzeigepflicht ohne Frist außer „unverzüglich“.
@nicht-modelliert 20000571/p21/abs5: Verordnungsermächtigung zu Dienstausweis und Abzeichen.
@nicht-modelliert 20000571/p27/t1: Fußnote zur Fassung der Abschnittsüberschrift, kein Normtext.
@nicht-modelliert 20000571/p27/abs1: Zuständigkeit der Bezirkshauptmannschaft als Regel der Organisation.
@nicht-modelliert 20000571/p27/abs3: Betretungs- und Untersuchungsbefugnis der Behördenorgane. -/
def zurueckzustellen (stichtag : Datum) (taetigkeitBeendet ausweisPhysisch : Bool) : Option (Bool × Bool) :=
  if Datum.lt stichtag standBestellung then none else
    some (taetigkeitBeendet, taetigkeitBeendet && (ausweisPhysisch || Datum.lt stichtag Aufsicht.standStrafen))

example : zurueckzustellen ⟨2026, 3, 1⟩ true true = some (true, true) ∧
    zurueckzustellen ⟨2026, 2, 20⟩ true false = some (true, false) ∧
    zurueckzustellen ⟨2026, 2, 19⟩ true false = some (true, true) ∧
    zurueckzustellen ⟨2026, 3, 1⟩ false true = some (false, false) ∧
    zurueckzustellen ⟨2019, 9, 3⟩ true true = none := by decide

/-- § 22 Abs 2: Tritt der Aufseher vorschriftsmäßig auf? Abzeichen sichtbar, Ausweis mitgeführt oder abrufbar, und bei einer
Amtshandlung auf Verlangen vorgewiesen.

@key 20000571/p22/abs2 -/
def aufsehervorschriftsmaessig (stichtag : Datum) (abzeichenSichtbar ausweisDabei amtshandlungMitVerlangen vorgewiesen : Bool) :
    Option Bool :=
  if Datum.lt stichtag Aufsicht.standStrafen then none else
    some (abzeichenSichtbar && ausweisDabei && (!amtshandlungMitVerlangen || vorgewiesen))

example : aufsehervorschriftsmaessig ⟨2026, 3, 1⟩ true true false false = some true ∧
    aufsehervorschriftsmaessig ⟨2026, 3, 1⟩ false true false false = some false ∧
    aufsehervorschriftsmaessig ⟨2026, 3, 1⟩ true false false false = some false ∧
    aufsehervorschriftsmaessig ⟨2026, 3, 1⟩ true true true false = some false ∧
    aufsehervorschriftsmaessig ⟨2026, 2, 20⟩ true true true true = some true ∧
    aufsehervorschriftsmaessig ⟨2026, 2, 19⟩ true true true true = none := by decide

/-! ## Befugnisse (§ 22 Abs 3) -/

/-- Wen der Aufseher vor sich hat. -/
structure Person where
  uebtFischfangAus : Bool
  verdaechtig30 : Wertung
  angehalten : Bool

/-- § 22 Abs 3 lit b: Darf der Aufseher die Person anhalten, zum Nachweis von Identität und Berechtigung verhalten und ihr Gerät
prüfen? In Ausübung des Dienstes, wenn sie den Fischfang ausübt oder verdächtig ist, eine Übertretung nach § 30 begangen zu haben.

@key 20000571/p22/abs3 -/
def darfAnhalten (stichtag : Datum) (inAusuebungDesDienstes : Bool) (p : Person) : Option Wertung :=
  if Datum.lt stichtag Aufsicht.standStrafen then none else
    some (und (ofBool inAusuebungDesDienstes) (oder (ofBool p.uebtFischfangAus) p.verdaechtig30))

/-- § 22 Abs 3 lit c: Durchsucht werden dürfen Fischereigeräte, Behältnisse und Transportmittel, die eine angehaltene Person mit sich
führt (nicht die Person selbst und nichts, was sie nicht mitführt). -/
inductive Gegenstand where
  | fischereigeraet | behaeltnis | transportmittel | koerper | wohnung
  deriving DecidableEq, Repr

/-- § 22 Abs 3 lit c: Nur bei einer Person, die nach lit b angehalten werden durfte und angehalten wurde.

@key 20000571/p22/abs3 -/
def darfDurchsuchen (stichtag : Datum) (inAusuebungDesDienstes : Bool) (p : Person) (g : Gegenstand) (mitgefuehrt : Bool) :
    Option Wertung :=
  (darfAnhalten stichtag inAusuebungDesDienstes p).map fun a =>
    und a (ofBool (p.angehalten && mitgefuehrt && (g == .fischereigeraet || g == .behaeltnis || g == .transportmittel)))

/-- § 22 Abs 3 lit a: Fremde Grundstücke und Anlagen im notwendigen Ausmaß betreten.

@key 20000571/p22/abs3 -/
def aufseherDarfBetreten (stichtag : Datum) (inAusuebungDesDienstes : Bool) (imNotwendigenAusmass : Wertung) : Option Wertung :=
  if Datum.lt stichtag Aufsicht.standStrafen then none else some (und (ofBool inAusuebungDesDienstes) imNotwendigenAusmass)

def musterAngler : Person := ⟨true, nein, true⟩

example : darfAnhalten ⟨2026, 6, 1⟩ true musterAngler = some ja ∧
    darfAnhalten ⟨2026, 6, 1⟩ false musterAngler = some nein ∧
    darfAnhalten ⟨2026, 6, 1⟩ true ⟨false, nein, false⟩ = some nein ∧
    darfAnhalten ⟨2026, 6, 1⟩ true ⟨false, offen, false⟩ = some offen ∧
    darfAnhalten ⟨2026, 6, 1⟩ true ⟨false, ja, false⟩ = some ja ∧
    darfAnhalten ⟨2026, 2, 19⟩ true musterAngler = none ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ true musterAngler .transportmittel true = some ja ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ true musterAngler .behaeltnis true = some ja ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ true musterAngler .fischereigeraet false = some nein ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ true musterAngler .koerper true = some nein ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ true musterAngler .wohnung true = some nein ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ true { musterAngler with angehalten := false } .behaeltnis true = some nein ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ true ⟨false, nein, true⟩ .behaeltnis true = some nein ∧
    darfDurchsuchen ⟨2026, 6, 1⟩ false musterAngler .behaeltnis true = some nein ∧
    aufseherDarfBetreten ⟨2026, 3, 1⟩ true ja = some ja ∧ aufseherDarfBetreten ⟨2026, 3, 1⟩ false ja = some nein ∧
    aufseherDarfBetreten ⟨2026, 2, 19⟩ true ja = none := by decide

/-- Die Person selbst darf der Fischereiaufseher nach lit c nie durchsuchen. -/
theorem koerper_nie_durchsuchen (t : Datum) (d : Bool) (p : Person) (m : Bool) (r : Wertung)
    (e : darfDurchsuchen t d p .koerper m = some r) : r = nein := by
  unfold darfDurchsuchen at e
  cases h : darfAnhalten t d p with
  | none => simp [h] at e
  | some a =>
    have hk : (p.angehalten && m && ((Gegenstand.koerper == Gegenstand.fischereigeraet) ||
        (Gegenstand.koerper == Gegenstand.behaeltnis) || (Gegenstand.koerper == Gegenstand.transportmittel))) = false := by
      cases p.angehalten <;> cases m <;> rfl
    simp only [h, Option.map_some, hk, Option.some.injEq] at e
    subst e
    cases a <;> rfl

example : ∀ r, darfDurchsuchen ⟨2027, 1, 1⟩ true musterAngler .koerper true = some r → r = nein :=
  fun r e => koerper_nie_durchsuchen _ _ _ _ r e

/-! ## Anzeigen und Meldungen (§ 22 Abs 1) -/

/-- Wahrnehmungen eines Aufsehers. -/
inductive Wahrnehmung where
  | uebertretung30 | tierschutzgesetz | jagdgesetz | abfallgesetz | naturschutzgesetz
  | fischkrankheit | fischsterben | wasserverunreinigung
  | baurecht
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Muss der Aufseher das unverzüglich der Behörde anzeigen oder melden? `nein` heißt nur: § 22 Abs 1 verlangt es nicht.

@key 20000571/p22/abs1 -/
def unverzueglichAnzuzeigen (stichtag : Datum) (w : Wahrnehmung) : Option Bool :=
  if Datum.lt stichtag Aufsicht.standStrafen then none else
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
def anteil (teile : List (String × Nat)) (b : String) : Nat := ((teile.filter (·.1 == b)).map (·.2)).sum

def groessterBezirk (teile : List (String × Nat)) : Option String :=
  (teile.find? fun t => teile.all fun u => u.1 == t.1 || decide (anteil teile u.1 < anteil teile t.1)).map (·.1)

/-- § 27 Abs 2 Satz 1 für ein Verfahren am Tag `tag`; `none` auch vor dem 20. Februar 2026 (Vorfassung nicht gelesen).

@key 20000571/p27/abs2/satz1 -/
def zustaendigerBezirk (stichtag : Datum) (teile : List (String × Nat)) : Option String :=
  if Datum.lt stichtag Aufsicht.standStrafen then none else groessterBezirk teile

example : groessterBezirk [("Bludenz", 30), ("Feldkirch", 70)] = some "Feldkirch" ∧
    groessterBezirk [("Bludenz", 50), ("Feldkirch", 50)] = none ∧
    groessterBezirk [("Dornbirn", 1)] = some "Dornbirn" ∧ groessterBezirk [] = none ∧
    groessterBezirk [("Bludenz", 40), ("Feldkirch", 35), ("Dornbirn", 25)] = some "Bludenz" ∧
    groessterBezirk [("Bludenz", 30), ("Feldkirch", 20), ("Feldkirch", 20)] = some "Feldkirch" ∧
    zustaendigerBezirk ⟨2026, 2, 20⟩ [("Dornbirn", 1)] = some "Dornbirn" ∧
    zustaendigerBezirk ⟨2026, 2, 19⟩ [("Dornbirn", 1)] = none := by decide

/-- Die gewählte Bezirkshauptmannschaft hat keinen Konkurrenten mit gleich großem oder größerem Anteil. -/
theorem zustaendiger_bezirk_ist_groesster (teile : List (String × Nat)) (b : String)
    (h : groessterBezirk teile = some b) : ∀ u ∈ teile, u.1 ≠ b → anteil teile u.1 < anteil teile b := by
  intro u hu hne
  unfold groessterBezirk at h
  cases hf : teile.find? (fun t => teile.all fun v => v.1 == t.1 || decide (anteil teile v.1 < anteil teile t.1)) with
  | none => simp [hf] at h
  | some t =>
    simp only [hf, Option.map_some, Option.some.injEq] at h
    have hp := List.find?_some hf
    have := List.all_eq_true.mp hp u hu
    simp only [Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at this
    rcases this with h1 | h2
    · exact absurd (h1.trans h) hne
    · rwa [h] at h2

example : ∀ u ∈ [("Bludenz", 30), ("Feldkirch", 70)], u.1 ≠ "Feldkirch" →
    anteil [("Bludenz", 30), ("Feldkirch", 70)] u.1 < anteil [("Bludenz", 30), ("Feldkirch", 70)] "Feldkirch" :=
  zustaendiger_bezirk_ist_groesster _ _ (by decide)

end AustrianLawLean.VbgFischG.Aufseher
