import AustrianLawLean.FSG.Mindestalter6
import AustrianLawLean.FSG.Probezeit4

/-!
# Vorgezogene Lenkberechtigung für B, ‚L17‘ (§ 19 FSG)

Mit 15½ Jahren beginnt die Ausbildung, mit mindestens 3 000 km Ausbildungsfahrten, frühestens mit 17 die Prüfung.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 19 (`NOR40277409`) FSG, Gesetzesnummer `10012723`. Gerechnet ab dem 1. September 2026 (§ 43 Abs 36); davor `offen`. Die Altersgrenzen stehen auch in
`FSG/Mindestalter` und `FSG/Mindestalter6`.

§ 19 Abs 2 FSG (Satz 2): „Ist der Bewerber noch minderjährig und ist nicht wenigstens einer der Begleiter auch der Erziehungsberechtigte des Bewerbers, so ist der Fahrschule eine Zustimmungserklärung des
Erziehungsberechtigten vorzulegen.“

§ 19 Abs 3 FSG (Satz 1 und 2): „Im Zuge der Ausbildung zur vorgezogenen Lenkberechtigung für die Klasse B sind Ausbildungsfahrten im Ausmaß von mindestens 3 000 Kilometern zu absolvieren. Nach jeweils 1 000
gefahrenen Kilometern haben der Bewerber und der oder ein Begleiter eine begleitende Schulung, die eine Ausbildungsfahrt beinhaltet, in der Fahrschule zu besuchen.“

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* ‚Nach jeweils 1 000 gefahrenen Kilometern‘ und dazu ‚Nach 3 000 gefahrenen Kilometern … eine Perfektionsschulung‘: Ob auch nach 3 000 km eine begleitende Schulung nötig ist (zwei oder drei), sagt der Text nicht klar.
  Mit zwei bleibt die Zulassung `offen`.

## Nicht modelliert

* @nicht-modelliert 10012723/p19/abs2/satz1: Verweis auf § 122 KFG.
* @nicht-modelliert 10012723/p19/abs2/satz3: Aufsicht eines Begleiters.
* @nicht-modelliert 10012723/p19/abs2/satz4: Fahrtenprotokoll.
* @nicht-modelliert 10012723/p19/abs2/satz5: Kennzeichnung des Fahrzeugs.
* @nicht-modelliert 10012723/p19/abs3/satz4: gleichmäßige Verteilung der Fahrten (‚möglichst‘).
* @nicht-modelliert 10012723/p19/abs4/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p19/abs4/z1: Form der Antragstellung und Ausbildungsberechtigung.
* @nicht-modelliert 10012723/p19/abs4/z2: Ausbildungserfordernisse für die Bewilligung.
* @nicht-modelliert 10012723/p19/abs4/z3: Kennzeichnung der Fahrzeuge.
* @nicht-modelliert 10012723/p19/abs4/z4: Fahrtenprotokoll und Bestätigung.
* @nicht-modelliert 10012723/p19/abs4/z5: Inhalt und Umfang der Schulungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 FSG (L17: Zustimmung, 3 000 km, Schulungen, Prüfung ab 17, Probezeit bis 21) | `fsg_l17_faelle`, `fsg_l17_probezeit`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Vorgezogen19

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 19 Abs 1: Darf die Ausbildung mit Ausbildungsfahrten am `tag` beginnen? Sechs Monate nach dem 15. Geburtstag (Rechnung wie in `FSG/Mindestalter6`).

* @key 10012723/p19/abs1 -/
def ausbildungDarfBeginnen (geburt tag : Datum) : Wertung := Mindestalter6.ausbildungAlterErfuellt geburt tag .B { l17 := true } false

/-- § 19 Abs 2 Satz 2: Braucht die Fahrschule eine Zustimmungserklärung? Wenn der Bewerber minderjährig ist und kein Begleiter Erziehungsberechtigter ist.

* @key 10012723/p19/abs2/satz2 -/
def zustimmungNoetig (geburt tag : Datum) (begleiterIstErziehungsberechtigt : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2026, 9, 1⟩ tag (ofBool (!Datum.vollendetAmAnfang geburt tag 18 && !begleiterIstErziehungsberechtigt))

/-- Der Stand der Ausbildung. -/
structure Stand where
  kilometer : Nat
  /-- Besuchte begleitende Schulungen. -/
  schulungen : Nat
  perfektionsschulung : Bool
  /-- Die Fahrschule bestätigt die Ausbildung. -/
  bestaetigt : Bool

/-- § 19 Abs 3 Satz 5: Ist die praktische Prüfung möglich? 3 000 km, die Schulungen, die Perfektionsschulung, die Bestätigung und das 17. Lebensjahr. Ob zwei oder drei Schulungen nötig sind, ist offen.

* @key 10012723/p19/abs3/satz1
* @key 10012723/p19/abs3/satz2
* @key 10012723/p19/abs3/satz3
* @key 10012723/p19/abs3/satz5 -/
def pruefungZugelassen (geburt tag : Datum) (s : Stand) : Wertung :=
  let sonst := decide (3000 ≤ s.kilometer) && s.perfektionsschulung && s.bestaetigt && Datum.vollendetAmAnfang geburt tag 17
  FSG.Stichtag.seit ⟨2026, 9, 1⟩ tag (und (ofBool sonst) (if 3 ≤ s.schulungen then .ja else if s.schulungen = 2 then .offen else .nein))

/-- § 19 Abs 2 Satz 6 mit § 4: Läuft die Probezeit am `tag`, wenn B vor dem 18. Geburtstag erteilt wurde? Jedenfalls bis zum vollendeten 21. Lebensjahr.

* @key 10012723/p19/abs2/satz6 -/
def probezeitLaeuft (geburt erteilt tag : Datum) : Bool :=
  (Probezeit4.probezeit erteilt).enthaelt tag || (!Datum.vollendetAmAnfang geburt erteilt 18 && Datum.le erteilt tag && !Datum.vollendetAmAnfang geburt tag 21)

/-- Die Grenzfälle: 3 000 km, drei Schulungen sicher, zwei offen, eine nein; 17; Zustimmung nur bei Minderjährigen ohne erziehungsberechtigten Begleiter. -/
theorem fsg_l17_faelle :
    let g : Datum := ⟨2009, 3, 1⟩
    let t : Datum := ⟨2026, 9, 1⟩
    let s : Stand := ⟨3000, 3, true, true⟩
    pruefungZugelassen g t s = .ja ∧ pruefungZugelassen g t { s with kilometer := 2999 } = .nein ∧ pruefungZugelassen g t { s with schulungen := 2 } = .offen ∧
    pruefungZugelassen g t { s with schulungen := 1 } = .nein ∧ pruefungZugelassen g t { s with perfektionsschulung := false } = .nein ∧
    pruefungZugelassen g t { s with bestaetigt := false } = .nein ∧ pruefungZugelassen ⟨2009, 9, 2⟩ t s = .nein ∧ pruefungZugelassen ⟨2009, 9, 1⟩ t s = .ja ∧
    pruefungZugelassen g ⟨2026, 8, 31⟩ s = .offen ∧
    zustimmungNoetig ⟨2010, 1, 1⟩ t false = .ja ∧ zustimmungNoetig ⟨2010, 1, 1⟩ t true = .nein ∧ zustimmungNoetig ⟨2008, 9, 1⟩ t false = .nein ∧
    zustimmungNoetig ⟨2008, 9, 2⟩ t false = .ja ∧ zustimmungNoetig ⟨2010, 1, 1⟩ ⟨2026, 8, 31⟩ false = .offen ∧
    ausbildungDarfBeginnen ⟨2011, 3, 1⟩ t = .ja ∧ ausbildungDarfBeginnen ⟨2011, 3, 2⟩ t = .nein := by
  decide +kernel

/-- Probezeit bis 21 nur, wenn B vor dem 18. Geburtstag erteilt wurde. -/
theorem fsg_l17_probezeit :
    probezeitLaeuft ⟨2009, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2030, 2, 28⟩ = true ∧ probezeitLaeuft ⟨2009, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2030, 3, 1⟩ = false ∧
    probezeitLaeuft ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = false ∧ probezeitLaeuft ⟨2009, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false := by
  decide +kernel

end AustrianLawLean.FSG.Vorgezogen19
