import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Kärntner Bienenwirtschaftsgesetz (K-BiWG): Belegstellen, Schutzgebiete und Reinzuchtgebiete (§ 12, § 13)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026, CC BY 4.0. Kärntner Bienenwirtschaftsgesetz (Gesetzesnummer
`20000208`, LGBl.Nr. 63/2007). Dokumentnummern: § 12 `LKT40009220`, § 13 `LKT40005226`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 12 Abs 4 Satz 3:** „Das Schutzgebiet umfasst den Umkreis der Belegstelle mit einem Radius von mindestens fünf
  Kilometern, ausgehend von der Belegstelle.“
* **§ 12 Abs 6 Satz 1:** „Der Betreiber der Belegstelle hat jeweils nach Ablauf von fünf Jahren nach Erteilung der Bewilligung
  gegenüber der Landesregierung nachzuweisen, dass die Belegstelle weiterhin in wirtschaftlich signifikanter Weise betrieben
  wird, oder glaubhaft zu machen, dass der Betrieb innerhalb eines Jahres wieder aufgenommen wird.“
* **§ 12 Abs 10:** „über Aufforderung der Bezirksverwaltungsbehörde bis spätestens 1. Mai des in Betracht kommenden Jahres aus
  dem Schutzgebiet zu entfernen. Wanderbienenstände dürfen in ein Schutzgebiet nicht eingebracht werden.“
* **§ 13 Abs 2 Satz 1:** „Ein Reinzuchtgebiet umfasst ein Gebiet mit einem Radius von mindestens zehn Kilometern, in
  geschützten Lagen, die durch Bergrücken von mindestens 500 m relativer Seehöhe entstehen, von mindestens sechs Kilometern.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Belegstelle‘ und ‚Bienenzucht‘; Vwgh, Lvwg, Justiz, Vfgh): Lvwg
KLVwG-1175/12/2021 nennt § 12 (nur Trefferliste, Entscheidung nicht gelesen); VfGH 26. 9. 2002, B1211/00, betrifft die
Vorgängergesetzgebung.

**Annahmen (Lesarten):** (1) Ein Stand genau am Radius liegt im Gebiet. (2) Bei geschützten Lagen und Talkesseln darf der
Radius unterschritten werden, wenn eine ordnungsgemäße Zuchtarbeit gewährleistet ist; wie weit, sagt § 12 nicht (Ergebnis
`offen`). (3) Die Frist von fünf Jahren läuft ab der Bewilligung und wiederholt sich. (4) Die Frist ‚bis spätestens 1. Mai‘
ist eine Höchstfrist; ob sie auf einem freien Tag rückt (der 1. Mai ist ein Feiertag), ist offen.

## Geltungsbeginn

§ 12 (`LKT40009220`) gilt seit 1. Jänner 2014, § 13 seit 1. Jänner 2008. Die Rechnungen zu § 12 antworten ab 1. Jänner 2014,
die zu § 13 ab 1. Jänner 2008; für frühere Tage `none`.
Rechnungen ohne Tag als Eingabe (Radius im Reinzuchtgebiet, Wanderstände, Nachweis) beschreiben die Fassung vom
25. Dezember 2026. Fristrechnungen antworten erst für Tage ab 2000 (`Grundlagen.Bienenfrist`),
auch wenn die Bestimmung länger gilt.

## Nicht modelliert

Die Bewilligung und ihre Voraussetzungen (§ 12 Abs 1 bis 3, Abs 2 lit. a bis c), die Kundmachung (Abs 5), die Körung (Abs 9
Satz 2), § 13 Abs 1 (Eignung des Gebiets) und die Übergangsfrist des § 13 Abs 3 (Verordnung; Eingabe), § 14 (Sachverständige).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12, 13 K-BiWG (Schutz- und Reinzuchtgebiete) | `ktn_schutzgebiet_fuenf_km`, `ktn_reinzuchtgebiet_radius`

namespace AustrianLawLean.KtnBiWG.Zucht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2014, 1, 1⟩

/-- § 12 Abs 4: Ist ein Radius in Metern für ein Schutzgebiet zulässig? Ab 5 000 m `ja`; darunter `nein`, außer in geschützten
Lagen oder Talkesseln mit gewährleisteter Zuchtarbeit, dann `offen` (die Untergrenze nennt das Gesetz nicht). -/
def schutzradiusZulaessig (stichtag : Datum) (meter : Nat) (geschuetzteLage zuchtarbeitGewaehrleistet : Bool) : Option Wertung :=
  if le geltungsbeginn stichtag then
    some (if 5000 ≤ meter then .ja else if geschuetzteLage && zuchtarbeitGewaehrleistet then .offen else .nein)
  else none

/-- § 13 Abs 2: Ist ein Radius für ein Reinzuchtgebiet zulässig? Mindestens 10 km, in geschützten Lagen mindestens 6 km. -/
def reinzuchtradiusZulaessig (meter : Nat) (geschuetzteLage : Bool) : Bool :=
  decide ((if geschuetzteLage then 6000 else 10000) ≤ meter)

/-- Wer im Schutzgebiet Völker hält. `betreiber`: die Völker gehören dem Betreiber der Belegstelle; `gekoert`: gekört;
`carnica`: Rasse Carnica. -/
structure Volk where
  betreiber : Bool
  carnica : Bool
  gekoert : Bool

/-- § 12 Abs 7 und 8: Darf das Volk im Schutzgebiet gehalten werden? `bienenfrei`: die Belegstelle wurde in einem bienenfreien
Gebiet bewilligt (dann nur die Völker des Betreibers, und im Schutzgebiet nur Carnica, § 2 lit i, § 12 Abs 1); sonst nur
gekörte Bienen der Rasse Carnica. `none` vor dem 1. Jänner
2014. -/
def haltenZulaessig (tag : Datum) (bienenfrei : Bool) (v : Volk) : Option Bool :=
  if le geltungsbeginn tag then some (if bienenfrei then v.betreiber && v.carnica else v.carnica && v.gekoert) else none

/-- § 12 Abs 10 (vorausgesetzt ist die Aufforderung der Bezirksverwaltungsbehörde): Ist die Entfernung am Tag `entfernt` bis 1. Mai des Jahres `jahr` erfolgt? -/
def entfernungRechtzeitig (jahr : Nat) (entfernt : Datum) : Option Wertung :=
  if le geltungsbeginn entfernt then bisW ⟨jahr, 5, 1⟩ entfernt else none

/-- § 12 Abs 10 Satz 2 und § 13 Abs 5 Satz 2: Wanderbienenstände dürfen nicht in das Schutzgebiet, in ein Reinzuchtgebiet nur
mit Bienen der Rasse Carnica. -/
def wanderstandEinbringen (schutzgebiet reinzuchtgebiet carnica : Bool) : Bool :=
  !schutzgebiet && (!reinzuchtgebiet || carnica)

/-- § 12 Abs 6: Der nächste Nachweis ist `n` mal fünf Jahre nach der Bewilligung fällig. -/
def nachweisFaellig (bewilligt : Datum) (n : Nat) : Datum := plusJahre bewilligt (5 * n)

/-- § 12 Abs 4: ab fünf Kilometern zulässig, darunter nur in geschützten Lagen offen. -/
theorem ktn_schutzgebiet_fuenf_km :
    schutzradiusZulaessig ⟨2027, 1, 1⟩ 5000 false false = some .ja ∧
    schutzradiusZulaessig ⟨2027, 1, 1⟩ 4999 false true = some .nein ∧
    schutzradiusZulaessig ⟨2027, 1, 1⟩ 4999 true true = some .offen ∧
    schutzradiusZulaessig ⟨2027, 1, 1⟩ 4999 true false = some .nein ∧
    schutzradiusZulaessig ⟨2013, 12, 31⟩ 5000 false false = none := by decide

/-- § 13 Abs 2: zehn Kilometer, in geschützten Lagen sechs. -/
theorem ktn_reinzuchtgebiet_radius :
    reinzuchtradiusZulaessig 10000 false = true ∧ reinzuchtradiusZulaessig 9999 false = false ∧
    reinzuchtradiusZulaessig 6000 true = true ∧ reinzuchtradiusZulaessig 5999 true = false := by decide

/-- § 13 Abs 2: Was außerhalb geschützter Lagen genügt, genügt auch innerhalb. -/
theorem ktn_reinzucht_monoton (m : Nat) (h : reinzuchtradiusZulaessig m false = true) :
    reinzuchtradiusZulaessig m true = true := by
  unfold reinzuchtradiusZulaessig at *
  simp only [Bool.false_eq_true, ite_false, ite_true, decide_eq_true_eq] at *
  omega

example : reinzuchtradiusZulaessig 11000 true = true := ktn_reinzucht_monoton _ (by decide)

/-- § 12 Abs 7 bis 10: In bienenfreien Gebieten nur Carnica des Betreibers, sonst gekörte Carnica; Wanderstände nie in ein
Schutzgebiet. -/
theorem ktn_halten_im_schutzgebiet :
    haltenZulaessig ⟨2027, 1, 1⟩ true ⟨true, true, false⟩ = some true ∧
    haltenZulaessig ⟨2027, 1, 1⟩ true ⟨true, false, false⟩ = some false ∧
    haltenZulaessig ⟨2027, 1, 1⟩ true ⟨false, true, true⟩ = some false ∧
    haltenZulaessig ⟨2027, 1, 1⟩ false ⟨false, true, true⟩ = some true ∧
    haltenZulaessig ⟨2027, 1, 1⟩ false ⟨false, true, false⟩ = some false ∧
    haltenZulaessig ⟨2027, 1, 1⟩ false ⟨false, false, true⟩ = some false ∧
    haltenZulaessig ⟨2013, 1, 1⟩ true ⟨true, true, true⟩ = none ∧
    wanderstandEinbringen true false true = false ∧ wanderstandEinbringen false true false = false ∧
    wanderstandEinbringen false true true = true ∧ wanderstandEinbringen false false false = true := by decide

/-- § 12 Abs 6 und 10: Nachweis alle fünf Jahre; Entfernen bis 1. Mai 2028 (ein Montag): am 2. Mai offen, weil der 1. Mai ein
Feiertag ist. -/
theorem ktn_fristen_belegstelle :
    nachweisFaellig ⟨2027, 3, 1⟩ 1 = ⟨2032, 3, 1⟩ ∧ nachweisFaellig ⟨2027, 3, 1⟩ 2 = ⟨2037, 3, 1⟩ ∧
    entfernungRechtzeitig 2028 ⟨2028, 5, 1⟩ = some .ja ∧ entfernungRechtzeitig 2028 ⟨2028, 5, 2⟩ = some .offen ∧
    entfernungRechtzeitig 2028 ⟨2028, 5, 3⟩ = some .nein := by decide +kernel

end AustrianLawLean.KtnBiWG.Zucht
