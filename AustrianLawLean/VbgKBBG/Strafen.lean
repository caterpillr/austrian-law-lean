import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberg KBBG § 46: Verwaltungsübertretungen und Strafrahmen

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS (Gesetzesnummer 20001711), CC BY 4.0. § 46 Dokumentnummer LVB40043048 (bis 31. Dezember 2026), ab
1. Jänner 2027 LVB40045914 (LGBl. Nr. 52/2026); § 29 LVB40043648, § 24 LVB40043026.

§ 46 Abs 1: „Eine Verwaltungsübertretung begeht, wer a) eine Kinderbildungs- und -betreuungseinrichtung ohne die erforderliche
Betriebsbewilligung nach § 9 oder § 32 Abs. 2 betreibt, b) gegen eine Verpflichtung nach § 14 Abs. 4, § 34 Abs. 3 oder §§ 37
iVm 34 Abs. 3 verstößt, c) als Erziehungsberechtigter gegen eine der Pflichten nach § 24 Abs. 2 zweiter Satz, § 29 Abs. 3,
Abs. 4 erster und dritter Satz oder Abs. 5 erster Satz verstößt, d) einen Modellversuch ohne die erforderliche Bewilligung nach
§ 30 durchführt,“ (bis 2026: „e) einer Verpflichtung zur Ermöglichung der Aufsicht nach § 38 Abs. 3 nicht nachkommt, f)
Anordnungen im Rahmen von Mängelbehebungsbescheiden nach § 40 nicht erfüllt, g) sonstigen in Bescheiden nach diesem Gesetz
enthaltenen Geboten oder Verboten zuwiderhandelt.“; ab 2027 steht davor „e) die Tätigkeit als Tageseltern ohne die
erforderliche Bewilligung nach § 37c ausübt“).

§ 46 Abs 2: „Verwaltungsübertretungen nach Abs. 1, ausgenommen solche nach lit. c, sind von der Bezirkshauptmannschaft mit einer
Geldstrafe bis zu 2.000 Euro zu bestrafen. Verwaltungsübertretungen nach Abs. 1 lit. c sind von der Bezirkshauptmannschaft mit
einer Geldstrafe bis zu 440 Euro zu bestrafen.“

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 2023 in Kraft; die Funktion `uebertretung` gibt davor `none`. Die Tageseltern-Ziffer gilt erst ab
1. Jänner 2027.

## Lesarten

* **Nur die genannten Sätze.** § 46 Abs 1 lit c zählt § 29 Abs 4 nur mit dem ersten und dritten Satz, Abs 5 nur mit dem
  ersten: Die Meldung einer Verhinderung (Abs 4 Satz 2), die Vereinbarung über elterliche Mitarbeit (Abs 5 Satz 2) und die
  Meldung ansteckender Krankheiten (Abs 7) sind dort nicht genannt. Ob ein Bescheid (lit g) sie auferlegt, ist Eingabe.
* **Versuch** ist im Gesetz nicht genannt.

## Rechtsprechung

Abgefragt am 26.12.2026 (LVwG, VwGH, Justiz; Suchworte ‚Kinderbetreuungsgesetz UND Vorarlberg‘): keine Entscheidung zu
diesem Gesetz.

## Nicht modelliert

* Verjährung (§ 31 VStG), Strafbemessung (§ 19 VStG) und die Voraussetzungen der Verpflichtungen im Einzelnen; `Tat` nennt, was
  geschehen ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 46 Vbg KBBG: welche Pflichtverstöße strafbar sind, 2.000 Euro und 440 Euro, Tageseltern ab 2027 | `uebertretung`, `strafrahmenEuro`

namespace AustrianLawLean.VbgKBBG.Strafen

open AustrianLawLean.Grundlagen

/-- Inkrafttreten (§ 47 Abs 1). -/
def inKraft : Datum := ⟨2023, 1, 1⟩

/-- Fassung LGBl. Nr. 52/2026. -/
def tageselternAb : Datum := ⟨2027, 1, 1⟩

/-- Was jemand getan oder unterlassen hat. -/
inductive Tat where
  /-- Lit a: Betrieb ohne Bewilligung. -/
  | ohneBewilligung
  /-- Lit b: Leitungspflichten nach § 14 Abs 4 oder § 34 Abs 3. -/
  | leitung
  /-- Lit c: Mehrfachanmeldung nicht mitgeteilt (§ 24 Abs 2 Satz 2). -/
  | mehrfachanmeldung
  /-- Lit c: Elterngespräch oder Sprachprüfung versäumt (§ 29 Abs 3). -/
  | elterngespraech
  /-- Lit c: besuchspflichtiges Kind nicht angemeldet oder nicht geschickt (§ 29 Abs 4 Satz 1). -/
  | besuchspflicht
  /-- § 29 Abs 4 Satz 2: Verhinderung nicht unverzüglich gemeldet (nicht in lit c). -/
  | verhinderungNichtGemeldet
  /-- Lit c: Betreuung nicht entsprechend dem geltend gemachten Ausnahmegrund (§ 29 Abs 4 Satz 3). -/
  | ausnahmeBetreuung
  /-- Lit c: Teilnahme an Entwicklungsfeststellung und Förderung nicht gesichert (§ 29 Abs 5 Satz 1). -/
  | entwicklungsfeststellung
  /-- § 29 Abs 5 Satz 2: keine Vereinbarung über elterliche Mitarbeit (nicht in lit c). -/
  | keineMitarbeitsvereinbarung
  /-- § 29 Abs 7: ansteckende Krankheit nicht gemeldet (nicht in lit c). -/
  | krankheitNichtGemeldet
  /-- Lit d: Modellversuch ohne Bewilligung. -/
  | modellversuch
  /-- Lit e (ab 2027): Tageseltern ohne Bewilligung. -/
  | tageseltern
  /-- Aufsicht nicht ermöglicht (§ 38 Abs 3). -/
  | aufsicht
  /-- Mängelbehebungsbescheid nicht erfüllt. -/
  | maengelbescheid
  /-- Sonstiges Gebot oder Verbot eines Bescheids. -/
  | sonstigerBescheid
  deriving DecidableEq, Repr

/-- § 46 Abs 1: Ist die Tat am Tag `stichtag` eine Verwaltungsübertretung? Vor 2023 `none`. -/
def uebertretung (stichtag : Datum) : Tat → Option Bool :=
  fun t =>
    if Datum.lt stichtag inKraft then none else
    some (match t with
      | .verhinderungNichtGemeldet | .keineMitarbeitsvereinbarung | .krankheitNichtGemeldet => false
      | .tageseltern => Datum.le tageselternAb stichtag
      | _ => true)

/-- Fällt die Tat unter lit c (Erziehungsberechtigte)? -/
def litC : Tat → Bool
  | .mehrfachanmeldung | .elterngespraech | .besuchspflicht | .ausnahmeBetreuung | .entwicklungsfeststellung => true
  | _ => false

/-- § 46 Abs 2: Höchststrafe in Euro, wenn die Tat eine Übertretung ist. -/
def strafrahmenEuro (stichtag : Datum) (t : Tat) : Option Nat :=
  match uebertretung stichtag t with
  | some true => some (if litC t then 440 else 2000)
  | _ => none

/-! ## Beispiele und Sätze -/

/-- § 46 Abs 1 lit c: Von den Pflichten des § 29 ist der Verstoß gegen Abs 4 Satz 1 strafbar, das Versäumnis, eine
Verhinderung zu melden, aber nicht. -/
theorem meldung_nicht_strafbar :
    uebertretung ⟨2026, 9, 1⟩ .besuchspflicht = some true ∧
    uebertretung ⟨2026, 9, 1⟩ .verhinderungNichtGemeldet = some false ∧
    uebertretung ⟨2026, 9, 1⟩ .keineMitarbeitsvereinbarung = some false ∧
    uebertretung ⟨2026, 9, 1⟩ .krankheitNichtGemeldet = some false := by decide

/-- § 46 Abs 2: 440 Euro für Erziehungsberechtigte, sonst 2.000 Euro. -/
theorem strafrahmen_beispiele :
    strafrahmenEuro ⟨2026, 9, 1⟩ .besuchspflicht = some 440 ∧
    strafrahmenEuro ⟨2026, 9, 1⟩ .ohneBewilligung = some 2000 ∧
    strafrahmenEuro ⟨2026, 9, 1⟩ .leitung = some 2000 ∧
    strafrahmenEuro ⟨2026, 9, 1⟩ .verhinderungNichtGemeldet = none ∧
    strafrahmenEuro ⟨2022, 12, 31⟩ .ohneBewilligung = none := by decide

/-- Lit e: Tageseltern ohne Bewilligung erst ab 1. Jänner 2027. -/
theorem tageseltern_ab_2027 :
    uebertretung ⟨2026, 12, 31⟩ .tageseltern = some false ∧ uebertretung ⟨2027, 1, 1⟩ .tageseltern = some true ∧
    strafrahmenEuro ⟨2027, 1, 1⟩ .tageseltern = some 2000 := by decide

/-- § 46 Abs 2: Der Rahmen ist nie höher als 2.000 Euro. -/
theorem hoechstens_2000 (s : Datum) (t : Tat) (e : Nat) (h : strafrahmenEuro s t = some e) : e ≤ 2000 := by
  unfold strafrahmenEuro at h
  split at h
  · injection h with h
    subst h
    split <;> omega
  · simp at h

example : (440 : Nat) ≤ 2000 := hoechstens_2000 ⟨2026, 9, 1⟩ .besuchspflicht 440 (by decide)

end AustrianLawLean.VbgKBBG.Strafen
